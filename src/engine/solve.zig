//! Equation solver (spec M13): safeguarded Newton/bisection over
//! parser expressions in variable `x`. Pure numeric core takes an
//! eval callback so Finance (M11) can reuse the bracketed solver for
//! its I/Y solve; the expression layer wraps `evalWithVars`.

const std = @import("std");
const keys = @import("keys");
const parser = @import("parser");
const Decimal = @import("decimal").Decimal;

pub const EvalFn = *const fn (ctx: *anyopaque, x: f64) ?f64;

pub const Outcome = union(enum) {
    root: f64,
    no_solution,
    singular,
};

const max_iter: usize = 100;

fn derivative(eval: EvalFn, ctx: *anyopaque, x: f64, fx: f64) ?f64 {
    const h = 1e-6 * @max(1.0, @abs(x));
    const fp = eval(ctx, x + h) orelse return null;
    const fm = eval(ctx, x - h) orelse return null;
    _ = fx;
    const d = (fp - fm) / (2 * h);
    if (!std.math.isFinite(d)) return null;
    return d;
}

/// Newton from a guess. A zero derivative is probed at a perturbed
/// point: if f is unchanged there too, the equation is singular
/// (constant nonzero); otherwise the iteration simply fails.
pub fn solveGuess(eval: EvalFn, ctx: *anyopaque, guess: f64) Outcome {
    var x = guess;
    var f0: f64 = 0;
    var iter: usize = 0;
    while (iter < max_iter) : (iter += 1) {
        const fx = eval(ctx, x) orelse return .no_solution;
        if (iter == 0) f0 = @abs(fx);
        if (fx == 0) return .{ .root = x };
        var df = derivative(eval, ctx, x, fx);
        if (df == null or df.? == 0) {
            const probe = x + 1e-4 * (1 + @abs(x));
            const fp = eval(ctx, probe) orelse return .no_solution;
            if (fp == fx) {
                const dp = derivative(eval, ctx, probe, fp);
                if (dp == null or dp.? == 0) return .singular;
                x = probe;
                df = dp;
            } else {
                const dp = derivative(eval, ctx, probe, fp);
                if (dp == null or dp.? == 0) return .no_solution;
                x = probe;
                df = dp;
            }
        }
        const xn = x - eval(ctx, x).? / df.?;
        if (!std.math.isFinite(xn) or @abs(xn) > 1e15) return .no_solution;
        const step = @abs(xn - x);
        x = xn;
        if (step <= 1e-13 * (1 + @abs(x))) {
            const fx2 = eval(ctx, x) orelse return .no_solution;
            if (@abs(fx2) <= 1e-10 * (1 + f0)) return .{ .root = x };
            if (fx2 == 0) return .{ .root = x };
        }
    }
    return .no_solution;
}

/// Bracketed safeguarded Newton. Without a sign change (or with a
/// domain error at an endpoint) falls back to Newton from the midpoint.
pub fn solveBracket(eval: EvalFn, ctx: *anyopaque, a: f64, b: f64) Outcome {
    const fa = eval(ctx, a);
    const fb = eval(ctx, b);
    if (fa != null and fa.? == 0) return .{ .root = a };
    if (fb != null and fb.? == 0) return .{ .root = b };
    if (fa == null or fb == null or (fa.? > 0) == (fb.? > 0)) {
        return solveGuess(eval, ctx, a + (b - a) / 2);
    }
    var lo = a;
    var hi = b;
    var flo = fa.?;
    var x = a + (b - a) / 2;
    var iter: usize = 0;
    while (iter < max_iter) : (iter += 1) {
        const fx = eval(ctx, x) orelse {
            // Domain hole: bisect and retry; if the midpoint itself is
            // unevaluable the bracket cannot be narrowed this way.
            const mid = lo + (hi - lo) / 2;
            if (eval(ctx, mid) == null) return .no_solution;
            x = mid;
            continue;
        };
        if (fx == 0) return .{ .root = x };
        if ((fx > 0) == (flo > 0)) {
            lo = x;
            flo = fx;
        } else {
            hi = x;
        }
        if (hi - lo <= 1e-13 * (1 + @abs(x))) return .{ .root = lo + (hi - lo) / 2 };
        const df = derivative(eval, ctx, x, fx);
        var xn: f64 = undefined;
        if (df != null and df.? != 0) {
            xn = x - fx / df.?;
            if (!std.math.isFinite(xn) or xn <= lo or xn >= hi) xn = lo + (hi - lo) / 2;
        } else {
            xn = lo + (hi - lo) / 2;
        }
        x = xn;
    }
    return .no_solution;
}

// ── Expression layer ───────────────────────────────────────────────────

pub const Parsed = struct {
    expr_buf: [192]u8 = @splat(0),
    expr_len: usize = 0,
    guess: ?f64 = null,
    bracket: ?[2]f64 = null,

    pub fn exprText(self: *const Parsed) []const u8 {
        return self.expr_buf[0..self.expr_len];
    }
};

fn splitTopLevel(text: []const u8, segs: *[3][]const u8) ?usize {
    var n: usize = 0;
    var depth: i32 = 0;
    var start: usize = 0;
    var i: usize = 0;
    while (i < text.len) : (i += 1) {
        switch (text[i]) {
            '(', '[' => depth += 1,
            ')', ']' => depth -= 1,
            ',' => {
                if (depth == 0) {
                    if (n >= segs.len) return null;
                    segs[n] = text[start..i];
                    n += 1;
                    start = i + 1;
                }
            },
            else => {},
        }
        if (depth < 0) return null;
    }
    if (depth != 0) return null;
    if (n >= segs.len) return null;
    segs[n] = text[start..];
    return n + 1;
}

fn topLevelEq(text: []const u8) ?usize {
    var depth: i32 = 0;
    for (text, 0..) |ch, i| {
        switch (ch) {
            '(', '[' => depth += 1,
            ')', ']' => depth -= 1,
            '=' => {
                if (depth == 0) return i;
            },
            else => {},
        }
    }
    return null;
}

fn trim(s: []const u8) []const u8 {
    return std.mem.trim(u8, s, " \t");
}

/// Replace standalone `x`/`X` identifiers (not letter-adjacent, so
/// `exp`/`sin` are untouched) with the placeholder name `solx`. The
/// parser lexes a bare `x` as multiplication (§8.2), so the solver
/// variable must travel under a multi-letter name. Null on overflow.
pub fn substituteVarX(text: []const u8, buf: []u8) ?[]const u8 {
    var n: usize = 0;
    var i: usize = 0;
    while (i < text.len) {
        const ch = text[i];
        const standalone = (ch == 'x' or ch == 'X') and
            (i == 0 or !std.ascii.isAlphabetic(text[i - 1])) and
            (i + 1 >= text.len or !std.ascii.isAlphabetic(text[i + 1]));
        if (standalone) {
            if (n + 4 > buf.len) return null;
            @memcpy(buf[n .. n + 4], "solx");
            n += 4;
        } else {
            if (n + 1 > buf.len) return null;
            buf[n] = ch;
            n += 1;
        }
        i += 1;
    }
    return buf[0..n];
}

const placeholder_name: []const u8 = "solx";

fn parseF64(s: []const u8) ?f64 {
    const v = std.fmt.parseFloat(f64, trim(s)) catch return null;
    if (!std.math.isFinite(v)) return null;
    return v;
}

/// Parse `<expr>[, <guess>]` or `<expr>, <a>, <b>` where expr is
/// `lhs=rhs` or a bare expression (= 0). False on syntax/shape errors.
pub fn parseSolve(text: []const u8, out: *Parsed) bool {
    var segs: [3][]const u8 = @splat("");
    const nseg = splitTopLevel(text, &segs) orelse return false;
    const expr_part = trim(segs[0]);
    if (expr_part.len == 0) return false;
    out.* = .{};
    if (topLevelEq(expr_part)) |eq| {
        const lhs = trim(expr_part[0..eq]);
        const rhs = trim(expr_part[eq + 1 ..]);
        if (lhs.len == 0 or rhs.len == 0) return false;
        // "(lhs)-(rhs)" — needs 5 extra chars beyond the trimmed parts.
        if (lhs.len + rhs.len + 5 > out.expr_buf.len) return false;
        var p: usize = 0;
        const put = struct {
            fn f(b: []u8, nn: *usize, s: []const u8) void {
                @memcpy(b[nn.* .. nn.* + s.len], s);
                nn.* += s.len;
            }
        }.f;
        put(&out.expr_buf, &p, "(");
        put(&out.expr_buf, &p, lhs);
        put(&out.expr_buf, &p, ")-(");
        put(&out.expr_buf, &p, rhs);
        put(&out.expr_buf, &p, ")");
        out.expr_len = p;
    } else {
        if (expr_part.len > out.expr_buf.len) return false;
        @memcpy(out.expr_buf[0..expr_part.len], expr_part);
        out.expr_len = expr_part.len;
    }
    {
        var tmp: [192]u8 = undefined;
        const subbed = substituteVarX(out.exprText(), &tmp) orelse return false;
        if (subbed.len > out.expr_buf.len) return false;
        @memcpy(out.expr_buf[0..subbed.len], subbed);
        out.expr_len = subbed.len;
    }
    if (nseg == 2) {
        out.guess = parseF64(segs[1]) orelse return false;
    } else if (nseg == 3) {
        const a = parseF64(segs[1]) orelse return false;
        const b = parseF64(segs[2]) orelse return false;
        out.bracket = .{ a, b };
    }
    return true;
}

const EvalCtx = struct {
    text: []const u8 = "",
    angle: keys.Angle = .deg,
    percent_apple: bool = true,
    comma: bool = false,
    vars: [17]parser.Var = @splat(.{ .name = "", .value = .{} }),
    nvars: usize = 0,

    fn eval(_ctx: *anyopaque, x: f64) ?f64 {
        const ctx: *EvalCtx = @ptrCast(@alignCast(_ctx));
        ctx.vars[0].value = Decimal.fromFloat(x);
        const r = parser.evalWithVars(ctx.text, ctx.angle, ctx.percent_apple, ctx.vars[0..ctx.nvars], ctx.comma);
        return switch (r) {
            .value => |v| blk: {
                const f = v.toFloat();
                break :blk if (std.math.isFinite(f)) f else null;
            },
            .err => null,
        };
    }
};

/// Solve a parsed request. `vars` are additional named variables
/// (a user variable named `x` is shadowed by the built-in).
pub fn evalParsed(parsed: *const Parsed, angle: keys.Angle, percent_apple: bool, vars: []const parser.Var, comma: bool) Outcome {
    var ctx = EvalCtx{ .text = parsed.exprText(), .angle = angle, .percent_apple = percent_apple, .comma = comma };
    ctx.vars[0] = .{ .name = placeholder_name, .value = .{} };
    ctx.nvars = 1;
    for (vars) |v| {
        if (std.mem.eql(u8, v.name, "x") or std.mem.eql(u8, v.name, placeholder_name)) continue;
        if (ctx.nvars >= ctx.vars.len) break;
        ctx.vars[ctx.nvars] = v;
        ctx.nvars += 1;
    }
    if (parsed.bracket) |br| {
        return solveBracket(EvalCtx.eval, &ctx, br[0], br[1]);
    }
    return solveGuess(EvalCtx.eval, &ctx, parsed.guess orelse 1);
}

/// Convenience: parse + solve in one call (Notes/CLI/graph). Null on
/// parse failure; evaluation failures surface as `.no_solution`.
pub fn evalSolveText(text: []const u8, angle: keys.Angle, percent_apple: bool, vars: []const parser.Var, comma: bool) ?Outcome {
    var parsed_storage: Parsed = undefined;
    if (!parseSolve(text, &parsed_storage)) return null;
    return evalParsed(&parsed_storage, angle, percent_apple, vars, comma);
}

const TagCtx = struct { tag: u8 = 0 };

fn tagEval(_ctx: *anyopaque, x: f64) ?f64 {
    const ctx: *TagCtx = @ptrCast(@alignCast(_ctx));
    return switch (ctx.tag) {
        0 => x * x - 2,
        1 => x * x * x - x - 2,
        2 => x * x + 1,
        3 => 5,
        4 => x - 3,
        else => null,
    };
}

test "solve: numeric core vectors" {
    const t = std.testing;
    var c0 = TagCtx{ .tag = 0 };
    const r0 = solveGuess(tagEval, &c0, 1);
    try t.expect(@abs(r0.root - std.math.sqrt(2.0)) < 1e-12);
    const r0b = solveBracket(tagEval, &c0, 0, 2);
    try t.expect(@abs(r0b.root - std.math.sqrt(2.0)) < 1e-12);
    var c1 = TagCtx{ .tag = 1 };
    const r1 = solveGuess(tagEval, &c1, 2);
    try t.expect(@abs(r1.root - 1.5213797068045676) < 1e-11);
    var c2 = TagCtx{ .tag = 2 };
    try t.expectEqual(Outcome.no_solution, solveGuess(tagEval, &c2, 0));
    var c3 = TagCtx{ .tag = 3 };
    try t.expectEqual(Outcome.singular, solveGuess(tagEval, &c3, 0));
    // Bracket without sign change falls back to Newton from midpoint.
    var c4 = TagCtx{ .tag = 4 };
    const r4 = solveBracket(tagEval, &c4, 0, 1);
    try t.expect(@abs(r4.root - 3.0) < 1e-12);
}

test "solve: expression parsing and evaluation" {
    const t = std.testing;
    const no_vars: []const parser.Var = &.{};
    const o1 = evalSolveText("x^2-2, 1", .deg, true, no_vars, false).?;
    try t.expect(@abs(o1.root - std.math.sqrt(2.0)) < 1e-11);
    const o2 = evalSolveText("x^2 = 2, 0, 2", .deg, true, no_vars, false).?;
    try t.expect(@abs(o2.root - std.math.sqrt(2.0)) < 1e-11);
    const o3 = evalSolveText("x^3-x-2", .deg, true, no_vars, false);
    try t.expect(o3 != null and @abs(o3.?.root - 1.5213797068045676) < 1e-9);
    // Parse failures.
    try t.expect(evalSolveText("", .deg, true, no_vars, false) == null);
    try t.expect(evalSolveText("x^2-2, abc", .deg, true, no_vars, false) == null);
    try t.expect(evalSolveText("(x^2, 1", .deg, true, no_vars, false) == null);
    try t.expect(evalSolveText("x^2-2, 1, 2, 3", .deg, true, no_vars, false) == null);
    // User variable participates; built-in x shadows a user x.
    const vars = [_]parser.Var{
        .{ .name = "a", .value = Decimal.fromInt(5) },
        .{ .name = "x", .value = Decimal.fromInt(99) },
    };
    const o4 = evalSolveText("x+a", .deg, true, &vars, false).?;
    try t.expect(@abs(o4.root - (-5)) < 1e-9);
}
