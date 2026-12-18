//! Expression lexer + Pratt parser + evaluator (spec §8.2, §8.3, §13.3).
//!
//! Grammar (high to low precedence): call/parens, postfix `! % deg`, `^`
//! (right-assoc), unary `-`/`+`, implicit multiplication (binds tighter
//! than explicit division, per §8.3), `* / mod`, `+ -`. Unary minus binds
//! lower than `^`, so `-2^2 = -4`. Values are f64 (v1, per §8.1's
//! fallback recommendation) with display snapping for trig exactness.

const std = @import("std");
const engine = @import("engine");
const keys = @import("keys");
const decimal = @import("decimal");

const Decimal = decimal.Decimal;

pub const Result = union(enum) { value: Decimal, err: engine.ErrKind };

/// Named variable visible to the parser (Notes mode, §8.9).
pub const Var = struct { name: []const u8, value: Decimal };

/// Internal evaluator value (§13.4): exact Decimal, promoted to Float
/// only when a transcendental function or non-integer power intervenes.
const Value = union(enum) { dec: Decimal, flt: f64 };
const VResult = union(enum) { value: Value, err: engine.ErrKind };

const TokenKind = enum { num, ident, plus, minus, mul, div, pow, lparen, rparen, fact, percent, comma, eof };

const Token = struct {
    kind: TokenKind,
    num_buf: [64]u8 = undefined,
    num_len: u8 = 0,
    ident: []const u8 = "",
};

fn isDigit(c: u8) bool {
    return c >= '0' and c <= '9';
}

fn isAlpha(c: u8) bool {
    return (c >= 'a' and c <= 'z') or (c >= 'A' and c <= 'Z');
}

const Lexer = struct {
    text: []const u8,
    pos: usize = 0,
    syntax: bool = false,
    decimal_comma: bool = false,

    fn next(self: *Lexer) Token {
        const t = self.text;
        while (self.pos < t.len and (t[self.pos] == ' ' or t[self.pos] == '\t' or t[self.pos] == '\r' or t[self.pos] == '\n')) self.pos += 1;
        if (self.pos >= t.len) return .{ .kind = .eof };
        const c = t[self.pos];

        // Numbers first (also handles grouping commas and EE exponents).
        if (isDigit(c) or (c == '.' and self.pos + 1 < t.len and isDigit(t[self.pos + 1]))) {
            return self.number();
        }

        // Multi-byte operators/symbols.
        if (self.pos + 1 < t.len and c == 0xC3 and t[self.pos + 1] == 0x97) { // ×
            self.pos += 2;
            return .{ .kind = .mul };
        }
        if (self.pos + 1 < t.len and c == 0xC3 and t[self.pos + 1] == 0xB7) { // ÷
            self.pos += 2;
            return .{ .kind = .div };
        }
        if (self.pos + 2 < t.len and c == 0xE2 and t[self.pos + 1] == 0x88 and t[self.pos + 2] == 0x92) { // −
            self.pos += 3;
            return .{ .kind = .minus };
        }
        if (self.pos + 1 < t.len and c == 0xCF and t[self.pos + 1] == 0x80) { // π
            self.pos += 2;
            return .{ .kind = .ident, .ident = "pi" };
        }
        if (self.pos + 2 < t.len and c == 0xE2 and t[self.pos + 1] == 0x88 and t[self.pos + 2] == 0x9A) { // √
            self.pos += 3;
            return .{ .kind = .ident, .ident = "sqrt" };
        }

        self.pos += 1;
        return switch (c) {
            '+' => .{ .kind = .plus },
            '-' => .{ .kind = .minus },
            '*' => .{ .kind = .mul },
            '/' => .{ .kind = .div },
            '^' => .{ .kind = .pow },
            '(' => .{ .kind = .lparen },
            ')' => .{ .kind = .rparen },
            '!' => .{ .kind = .fact },
            '%' => .{ .kind = .percent },
            ',' => .{ .kind = .comma },
            else => blk: {
                if (isAlpha(c)) {
                    const start = self.pos - 1;
                    while (self.pos < t.len and isAlpha(t[self.pos])) self.pos += 1;
                    var name = t[start..self.pos];
                    // `log2` is one identifier; other digits start numbers
                    // (so `sin30` stays function + operand).
                    if (std.ascii.eqlIgnoreCase(name, "log") and self.pos < t.len and t[self.pos] == '2') {
                        self.pos += 1;
                        name = t[start..self.pos];
                    }
                    // §8.2: `x` normalizes to multiplication.
                    if (name.len == 1 and (name[0] == 'x' or name[0] == 'X')) {
                        break :blk .{ .kind = .mul };
                    }
                    break :blk .{ .kind = .ident, .ident = name };
                }
                self.syntax = true;
                break :blk .{ .kind = .comma };
            },
        };
    }

    fn number(self: *Lexer) Token {
        const t = self.text;
        var buf: [64]u8 = undefined;
        var n: usize = 0;
        var saw_dot = false;
        while (self.pos < t.len) {
            const c = t[self.pos];
            if (isDigit(c)) {
                if (n < buf.len) {
                    buf[n] = c;
                    n += 1;
                }
                self.pos += 1;
            } else if (c == ',' and self.pos + 1 < t.len and isDigit(t[self.pos + 1])) {
                if (self.decimal_comma and !saw_dot) {
                    if (n < buf.len) {
                        buf[n] = '.';
                        n += 1;
                    }
                    saw_dot = true;
                }
                self.pos += 1; // grouping separator ignored, or decimal comma (§8.10)
            } else if (c == '.' and !saw_dot) {
                if (n < buf.len) {
                    buf[n] = '.';
                    n += 1;
                }
                saw_dot = true;
                self.pos += 1;
            } else break;
        }
        // Exponent: `e`/`E`/`EE` followed by digits (optionally signed).
        // A lone `e` not followed by digits is the constant, handled by
        // implicit multiplication at the parser level.
        if (self.pos < t.len and (t[self.pos] == 'e' or t[self.pos] == 'E')) {
            var adv: usize = 0;
            const expAt = self.pos;
            if (expAt + 1 < t.len and isDigit(t[expAt + 1])) {
                adv = 1;
            } else if (expAt + 2 < t.len and (t[expAt + 1] == '+' or t[expAt + 1] == '-') and isDigit(t[expAt + 2])) {
                adv = 1;
            } else if (expAt + 2 < t.len and (t[expAt + 1] == 'e' or t[expAt + 1] == 'E')) {
                const a2 = expAt + 2;
                if (a2 < t.len and isDigit(t[a2])) {
                    adv = 2;
                } else if (a2 + 1 < t.len and (t[a2] == '+' or t[a2] == '-') and isDigit(t[a2 + 1])) {
                    adv = 2;
                }
            }
            if (adv > 0 and n < buf.len) {
                buf[n] = 'e';
                n += 1;
                self.pos += adv;
                if (self.pos < t.len and (t[self.pos] == '+' or t[self.pos] == '-')) {
                    if (n < buf.len) {
                        buf[n] = t[self.pos];
                        n += 1;
                    }
                    self.pos += 1;
                }
                while (self.pos < t.len and isDigit(t[self.pos])) {
                    if (n < buf.len) {
                        buf[n] = t[self.pos];
                        n += 1;
                    }
                    self.pos += 1;
                }
            }
        }
        var tok = Token{ .kind = .num };
        @memcpy(tok.num_buf[0..n], buf[0..n]);
        tok.num_len = @intCast(n);
        return tok;
    }
};

const Func = enum { sin, cos, tan, asin, acos, atan, sinh, cosh, tanh, asinh, acosh, atanh, ln, log, log2, sqrt, cbrt, exp_, abs };

fn funcFromName(s: []const u8) ?Func {
    const names = [_]struct { name: []const u8, f: Func }{
        .{ .name = "sin", .f = .sin },       .{ .name = "cos", .f = .cos },
        .{ .name = "tan", .f = .tan },       .{ .name = "asin", .f = .asin },
        .{ .name = "acos", .f = .acos },     .{ .name = "atan", .f = .atan },
        .{ .name = "sinh", .f = .sinh },     .{ .name = "cosh", .f = .cosh },
        .{ .name = "tanh", .f = .tanh },     .{ .name = "asinh", .f = .asinh },
        .{ .name = "acosh", .f = .acosh },   .{ .name = "atanh", .f = .atanh },
        .{ .name = "ln", .f = .ln },         .{ .name = "log", .f = .log },
        .{ .name = "log2", .f = .log2 },     .{ .name = "sqrt", .f = .sqrt },
        .{ .name = "cbrt", .f = .cbrt },     .{ .name = "exp", .f = .exp_ },
        .{ .name = "abs", .f = .abs },
    };
    for (names) |e| {
        if (std.ascii.eqlIgnoreCase(s, e.name)) return e.f;
    }
    return null;
}

const Op = enum { add, sub, mul, div, pow_, mod };

const Binary = struct { op: Op, l: usize, r: usize };

const Node = union(enum) {
    num: Value,
    neg: usize,
    fact: usize,
    percent: usize,
    deg: usize,
    call: struct { f: Func, arg: usize },
    binary: Binary,
};

const max_nodes = 256;

const Parser = struct {
    lex: Lexer,
    peeked: ?Token = null,
    nodes: [max_nodes]Node = undefined,
    count: usize = 0,
    angle: keys.Angle = .deg,
    percent_relative: bool = true,
    decimal_comma: bool = false,
    depth: usize = 0,
    vars: []const Var = &.{},
    err: ?engine.ErrKind = null,

    fn peek(self: *Parser) Token {
        if (self.peeked == null) self.peeked = self.lex.next();
        return self.peeked.?;
    }

    fn nextTok(self: *Parser) Token {
        if (self.peeked) |t| {
            self.peeked = null;
            return t;
        }
        return self.lex.next();
    }

    fn add(self: *Parser, nd: Node) usize {
        if (self.count >= max_nodes) {
            self.err = .syntax;
            return 0;
        }
        const i = self.count;
        self.nodes[i] = nd;
        self.count += 1;
        return i;
    }

    fn fail(self: *Parser) usize {
        if (self.err == null) self.err = .syntax;
        return self.add(.{ .num = .{ .dec = .{} } });
    }

    fn parsePrefix(self: *Parser) usize {
        const tok = self.nextTok();
        switch (tok.kind) {
            .num => {
                const d = Decimal.parse(tok.num_buf[0..tok.num_len]) orelse return self.fail();
                return self.add(.{ .num = .{ .dec = d } });
            },
            .minus => {
                const operand = self.parseExpr(6);
                return self.add(.{ .neg = operand });
            },
            .plus => return self.parseExpr(6),
            .lparen => {
                const inner = self.parseExpr(0);
                if (self.err != null) return inner;
                if (self.peek().kind != .rparen) return self.fail();
                _ = self.nextTok();
                return inner;
            },
            .ident => {
                const name = tok.ident;
                if (std.ascii.eqlIgnoreCase(name, "pi")) return self.add(.{ .num = .{ .dec = Decimal.parse("3.14159265358979323846264338327950288419716939937510582097494459").? } });
                if (name.len == 1 and (name[0] == 'e' or name[0] == 'E')) return self.add(.{ .num = .{ .dec = Decimal.parse("2.71828182845904523536028747135266249775724709369995957496696763").? } });
                for (self.vars) |v| {
                    if (std.mem.eql(u8, v.name, name)) return self.add(.{ .num = .{ .dec = v.value } });
                }
                const f = funcFromName(name) orelse return self.fail();
                var arg: usize = undefined;
                if (self.peek().kind == .lparen) {
                    _ = self.nextTok();
                    arg = self.parseExpr(0);
                    if (self.err != null) return arg;
                    if (self.peek().kind != .rparen) return self.fail();
                    _ = self.nextTok();
                } else {
                    arg = self.parseExpr(9);
                }
                return self.add(.{ .call = .{ .f = f, .arg = arg } });
            },
            else => return self.fail(),
        }
    }

    fn parseExpr(self: *Parser, min_bp: u32) usize {
        self.depth += 1;
        if (self.depth > 128) {
            self.depth -= 1;
            return self.fail();
        }
        defer self.depth -= 1;
        var lhs = self.parsePrefix();
        while (self.err == null) {
            const tok = self.peek();
            // Postfix: ! % deg at precedence 8.
            const is_postfix = tok.kind == .fact or tok.kind == .percent or
                (tok.kind == .ident and std.ascii.eqlIgnoreCase(tok.ident, "deg"));
            if (is_postfix) {
                if (8 < min_bp) break;
                _ = self.nextTok();
                lhs = self.add(switch (tok.kind) {
                    .fact => .{ .fact = lhs },
                    .percent => .{ .percent = lhs },
                    else => .{ .deg = lhs },
                });
                continue;
            }
            // Infix / implicit multiplication.
            var op: Op = undefined;
            var lbp: u32 = 0;
            var rbp: u32 = 0;
            var implicit = false;
            switch (tok.kind) {
                .plus => {
                    op = .add;
                    lbp = 3;
                    rbp = 4;
                },
                .minus => {
                    op = .sub;
                    lbp = 3;
                    rbp = 4;
                },
                .mul => {
                    op = .mul;
                    lbp = 4;
                    rbp = 5;
                },
                .div => {
                    op = .div;
                    lbp = 4;
                    rbp = 5;
                },
                .pow => {
                    op = .pow_;
                    lbp = 7;
                    rbp = 6;
                },
                .num, .lparen => { // implicit multiplication
                    op = .mul;
                    lbp = 5;
                    rbp = 6;
                    implicit = true;
                },
                .ident => {
                    if (std.ascii.eqlIgnoreCase(tok.ident, "mod")) {
                        op = .mod;
                        lbp = 4;
                        rbp = 5;
                    } else { // identifier starts a primary: implicit mult
                        op = .mul;
                        lbp = 5;
                        rbp = 6;
                        implicit = true;
                    }
                },
                else => break,
            }
            if (lbp < min_bp) break;
            // Implicit multiplication: the peeked token starts the RHS
            // primary, so leave it for parsePrefix to consume.
            if (!implicit) _ = self.nextTok();
            const rhs = self.parseExpr(rbp);
            if (self.err != null) break;
            lhs = self.add(.{ .binary = .{ .op = op, .l = lhs, .r = rhs } });
        }
        return lhs;
    }

    fn toRad(self: *const Parser, x: f64) f64 {
        return switch (self.angle) {
            .rad => x,
            .deg => x * std.math.pi / 180.0,
            .grad => x * std.math.pi / 200.0,
        };
    }

    fn fromRad(self: *const Parser, x: f64) f64 {
        return switch (self.angle) {
            .rad => x,
            .deg => x * 180.0 / std.math.pi,
            .grad => x * 200.0 / std.math.pi,
        };
    }

    fn vfin(r: f64) VResult {
        return if (std.math.isFinite(r)) .{ .value = .{ .flt = r } } else .{ .err = .overflow };
    }

    fn vfloat(v: Value) f64 {
        return switch (v) {
            .dec => |d| d.toFloat(),
            .flt => |x| x,
        };
    }

    fn pctShift(d: Decimal) Decimal {
        if (d.sig == 0) return d;
        return .{ .neg = d.neg, .sig = d.sig, .exp = d.exp - 2 };
    }

    fn degFactor(angle: keys.Angle) f64 {
        return switch (angle) {
            .rad => std.math.pi / 180.0,
            .deg => 1.0,
            .grad => 200.0 / 180.0,
        };
    }

    fn pow10u128(n: usize) u128 {
        var r: u128 = 1;
        var i: usize = 0;
        while (i < n) : (i += 1) r *= 10;
        return r;
    }

    fn decMod(a: Decimal, b: Decimal) VResult {
        if (b.isZero()) return .{ .err = .div_zero };
        const q = a.div(b);
        // Truncate quotient toward zero to an integer decimal.
        var qint: Decimal = .{};
        if (!q.isZero()) {
            if (q.exp >= 0) {
                qint = q;
            } else if (-q.exp < 39) {
                qint = .{ .neg = q.neg, .sig = q.sig / pow10u128(@intCast(-q.exp)), .exp = 0 };
                if (qint.sig == 0) qint = .{};
            }
        }
        return .{ .value = .{ .dec = a.sub(b.mul(qint)) } };
    }

    /// Float power with real odd-root semantics for negative bases
    /// (TI/Apple behaviour: (-8)^(1/3) = -2), and 0^negative = div_zero.
    fn floatPow(a: f64, b: f64) VResult {
        if (a == 0 and b < 0) return .{ .err = .div_zero };
        if (a < 0 and b != @floor(b) and @abs(b) < 1e6) {
            var qi: i64 = 1;
            while (qi <= 999) : (qi += 1) {
                if (@rem(qi, 2) == 0) continue;
                const p_real = b * @as(f64, @floatFromInt(qi));
                const p = @round(p_real);
                if (@abs(p_real - p) < 1e-9) {
                    const mag = std.math.pow(f64, -a, b);
                    const pi: i64 = @intFromFloat(p);
                    const signed = if (@rem(pi, 2) != 0) -mag else mag;
                    return vfin(snap(signed));
                }
            }
            return .{ .err = .domain };
        }
        const r = std.math.pow(f64, a, b);
        if (r != r) return .{ .err = .domain };
        return vfin(r);
    }

    /// Decimal exponents are i32; refuse magnitudes far beyond any
    /// practical result instead of letting exponent arithmetic overflow.
    const max_abs_exp: i64 = 500_000_000;

    fn expOverflow(a_exp: i32, b_exp: i32, add_exps: bool) bool {
        const v: i64 = if (add_exps) @as(i64, a_exp) + @as(i64, b_exp) else @as(i64, a_exp) - @as(i64, b_exp);
        return v > max_abs_exp or v < -max_abs_exp;
    }

    fn evalBinaryDec(op: Op, a: Decimal, b: Decimal) VResult {
        return switch (op) {
            .add => .{ .value = .{ .dec = a.add(b) } },
            .sub => .{ .value = .{ .dec = a.sub(b) } },
            .mul => if (a.sig != 0 and b.sig != 0 and expOverflow(a.exp, b.exp, true))
                .{ .err = .overflow }
            else
                .{ .value = .{ .dec = a.mul(b) } },
            .div => if (b.isZero())
                .{ .err = .div_zero }
            else if (a.sig != 0 and expOverflow(a.exp, b.exp, false))
                .{ .err = .overflow }
            else
                .{ .value = .{ .dec = a.div(b) } },
            .mod => decMod(a, b),
            .pow_ => blk: {
                if (a.isZero() and b.toFloat() < 0) break :blk .{ .err = .div_zero };
                if (b.toInt64()) |n| {
                    if (n >= -9999 and n <= 9999) {
                        const scaled: i64 = @as(i64, a.exp) * @as(i64, n);
                        if (scaled > max_abs_exp or scaled < -max_abs_exp) break :blk .{ .err = .overflow };
                        break :blk .{ .value = .{ .dec = a.powInt(@intCast(n)) } };
                    }
                }
                break :blk floatPow(a.toFloat(), b.toFloat());
            },
        };
    }

    fn evalNode(self: *Parser, idx: usize) VResult {
        return switch (self.nodes[idx]) {
            .num => |v| .{ .value = v },
            .neg => |child| switch (self.evalNode(child)) {
                .value => |v| .{ .value = switch (v) {
                    .dec => |d| .{ .dec = d.negated() },
                    .flt => |x| .{ .flt = -x },
                } },
                .err => |e| .{ .err = e },
            },
            .fact => |child| switch (self.evalNode(child)) {
                .value => |v| factorialValue(v),
                .err => |e| .{ .err = e },
            },
            .percent => |child| switch (self.evalNode(child)) {
                .value => |v| .{ .value = switch (v) {
                    .dec => |d| .{ .dec = pctShift(d) },
                    .flt => |x| .{ .flt = x / 100.0 },
                } },
                .err => |e| .{ .err = e },
            },
            .deg => |child| switch (self.evalNode(child)) {
                .value => |v| .{ .value = switch (v) {
                    .dec => |d| if (self.angle == .deg) Value{ .dec = d } else Value{ .flt = d.toFloat() * degFactor(self.angle) },
                    .flt => |x| .{ .flt = x * degFactor(self.angle) },
                } },
                .err => |e| .{ .err = e },
            },
            .call => |c| switch (self.evalNode(c.arg)) {
                .value => |v| self.applyFunc(c.f, vfloat(v)),
                .err => |e| .{ .err = e },
            },
            .binary => |b| self.evalBinary(b),
        };
    }

    fn evalBinary(self: *Parser, b: Binary) VResult {
        const lres = self.evalNode(b.l);
        if (lres == .err) return lres;
        const a = lres.value;

        // §8.4: a + b% / a - b% are relative to the left operand (Apple
        // style; the "simple" percent style skips this special case).
        if (self.percent_relative and (b.op == .add or b.op == .sub) and std.meta.activeTag(self.nodes[b.r]) == .percent) {
            const child = self.nodes[b.r].percent;
            const ires = self.evalNode(child);
            if (ires == .err) return ires;
            const inner = ires.value;
            if (a == .dec and inner == .dec) {
                const prod = pctShift(a.dec.mul(inner.dec));
                return .{ .value = .{ .dec = if (b.op == .add) a.dec.add(prod) else a.dec.sub(prod) } };
            }
            const af = vfloat(a);
            const inf = vfloat(inner);
            return vfin(if (b.op == .add) af + af * inf / 100.0 else af - af * inf / 100.0);
        }

        const rres = self.evalNode(b.r);
        if (rres == .err) return rres;
        const x = rres.value;

        if (a == .dec and x == .dec) {
            return evalBinaryDec(b.op, a.dec, x.dec);
        }
        const af = vfloat(a);
        const xf = vfloat(x);
        return switch (b.op) {
            .add => vfin(af + xf),
            .sub => vfin(af - xf),
            .mul => vfin(af * xf),
            .div => if (xf == 0) .{ .err = .div_zero } else vfin(af / xf),
            .mod => if (xf == 0) .{ .err = .div_zero } else vfin(@rem(af, xf)),
            .pow_ => floatPow(af, xf),
        };
    }

    fn applyFunc(self: *Parser, f: Func, v: f64) VResult {
        return switch (f) {
            .sin => vfin(snap(@sin(self.toRad(v)))),
            .cos => vfin(snap(@cos(self.toRad(v)))),
            .tan => blk: {
                const r = self.toRad(v);
                const c = @cos(r);
                if (@abs(c) < 1e-12) break :blk .{ .err = .domain };
                break :blk vfin(snap(@sin(r) / c));
            },
            .asin => if (@abs(v) > 1) .{ .err = .domain } else vfin(snap(self.fromRad(std.math.asin(v)))),
            .acos => if (@abs(v) > 1) .{ .err = .domain } else vfin(snap(self.fromRad(std.math.acos(v)))),
            .atan => vfin(snap(self.fromRad(std.math.atan(v)))),
            .sinh => vfin(std.math.sinh(v)),
            .cosh => vfin(std.math.cosh(v)),
            .tanh => vfin(std.math.tanh(v)),
            .asinh => vfin(std.math.asinh(v)),
            .acosh => if (v < 1) .{ .err = .domain } else vfin(std.math.acosh(v)),
            .atanh => if (@abs(v) >= 1) .{ .err = .domain } else vfin(std.math.atanh(v)),
            .ln => if (v <= 0) .{ .err = .domain } else vfin(snap(@log(v))),
            .log => if (v <= 0) .{ .err = .domain } else vfin(snap(@log10(v))),
            .log2 => if (v <= 0) .{ .err = .domain } else vfin(snap(@log2(v))),
            .sqrt => if (v < 0) .{ .err = .domain } else vfin(snap(@sqrt(v))),
            .cbrt => vfin(snap(std.math.cbrt(v))),
            .exp_ => vfin(snap(@exp(v))),
            .abs => vfin(@abs(v)),
        };
    }
};

fn factorialValue(v: Value) VResult {
    return switch (v) {
        .flt => |x| blk: {
            if (x < 0 or x != @floor(x)) break :blk .{ .err = .factorial };
            if (x > 1000) break :blk .{ .err = .too_large };
            if (x > 170) break :blk .{ .err = .overflow };
            var r: f64 = 1;
            var i: f64 = 2;
            while (i <= x) : (i += 1) r *= i;
            break :blk .{ .value = .{ .flt = r } };
        },
        .dec => |d| blk: {
            if (d.neg or d.exp < 0) break :blk .{ .err = .factorial };
            if (d.cmp(Decimal.fromInt(1000)) == .gt) break :blk .{ .err = .too_large };
            const n = d.toInt64() orelse break :blk .{ .err = .too_large };
            break :blk .{ .value = .{ .dec = Decimal.factorial(@intCast(n)) } };
        },
    };
}

/// Round to 14 significant digits so sin(30 deg) shows 0.5 (§13.5 sketch).
fn snap(x: f64) f64 {
    if (x == 0 or !std.math.isFinite(x)) return x;
    if (@abs(x) < 1e-12) return 0;
    const mag = @floor(@log10(@abs(x)));
    const scale = std.math.pow(f64, 10.0, 14.0 - mag);
    const r = @round(x * scale) / scale;
    return if (@abs(r - x) <= @abs(x) * 1e-13) r else x;
}

/// Parse and evaluate a full expression. Trailing non-operator tokens or
/// any lexer/parser problem yield `.syntax`.
pub fn eval(text: []const u8, angle: keys.Angle) Result {
    return evalStyle(text, angle, true);
}

pub fn evalStyle(text: []const u8, angle: keys.Angle, percent_relative: bool) Result {
    return evalWithVars(text, angle, percent_relative, &.{}, false);
}

pub fn evalWithVars(text: []const u8, angle: keys.Angle, percent_relative: bool, vars: []const Var, decimal_comma: bool) Result {
    var p = Parser{ .lex = .{ .text = text, .decimal_comma = decimal_comma }, .angle = angle, .percent_relative = percent_relative, .decimal_comma = decimal_comma, .vars = vars };
    const root = p.parseExpr(0);
    if (p.err) |e| return .{ .err = e };
    if (p.lex.syntax) return .{ .err = .syntax };
    if (p.peek().kind != .eof) return .{ .err = .syntax };
    return switch (p.evalNode(root)) {
        .err => |e| .{ .err = e },
        .value => |v| switch (v) {
            .dec => |d| .{ .value = d },
            .flt => |x| .{ .value = Decimal.fromFloat(x) },
        },
    };
}

fn expectValue(text: []const u8, angle: keys.Angle, want: f64) !void {
    switch (eval(text, angle)) {
        .value => |v| try std.testing.expectApproxEqAbs(want, v.toFloat(), 1e-12),
        .err => |k| {
            std.debug.print("eval('{s}') unexpected error {s}\n", .{ text, engine.errMessage(k) });
            return error.TestUnexpectedResult;
        },
    }
}

test "parser: precedence and parentheses (§6.3/§8.3)" {
    try expectValue("2 + 3 * 4", .deg, 14);
    try expectValue("(27/3)^2", .deg, 81);
    try expectValue("2^3^2", .deg, 512); // right-assoc power
    try expectValue("-2^2", .deg, -4); // unary minus below power
    try expectValue("(-2)^2", .deg, 4);
    try expectValue("3(4+1)", .deg, 15); // implicit multiplication
    try expectValue("(1+2)(3+4)", .deg, 21);
    try expectValue("2 + 10 mod 4", .deg, 4);
    try expectValue("10 mod 4 * 2", .deg, 4);
    try expectValue("1 - 2 - 3", .deg, -4); // left-assoc subtraction
    try expectValue("100 / 10 / 2", .deg, 5);
    try expectValue("2(3)^2", .deg, 18); // implicit mult vs power
    try expectValue("1,000.5 + 0.5", .deg, 1001);
}

test "parser: implicit multiplication binds tighter than division" {
    // 1/2pi = 1/(2pi) in RAD mode (§8.3)
    try expectValue("1/2pi", .rad, 1.0 / (2.0 * std.math.pi));
    try expectValue("2pi", .rad, 2.0 * std.math.pi);
}

test "parser: percent semantics (§8.4)" {
    try expectValue("200 + 10%", .deg, 220);
    try expectValue("200 - 10%", .deg, 180);
    try expectValue("50 * 10%", .deg, 5);
    try expectValue("50 / 10%", .deg, 500);
    try expectValue("25%", .deg, 0.25);
}

test "parser: functions, constants, EE and grouping" {
    try expectValue("sin(30)", .deg, 0.5);
    try expectValue("cos(60)", .deg, 0.5);
    try expectValue("sin30", .deg, 0.5); // function application without parens
    try expectValue("sqrt(16)", .deg, 4);
    try expectValue("sqrt 16", .deg, 4);
    try expectValue("cbrt(-27)", .deg, -3);
    try expectValue("1.2EE3", .deg, 1200);
    try expectValue("1.2EE-3", .deg, 0.0012);
    try expectValue("1e3 + 2", .deg, 1002);
    try expectValue("2e", .deg, 2 * std.math.e); // lone e is Euler's number
    try expectValue("1,000 + 1", .deg, 1001);
    try expectValue("5!", .deg, 120);
    try expectValue("0!", .deg, 1);
    try expectValue("10 mod 3", .deg, 1);
    try expectValue("log2(8)", .deg, 3);
    try expectValue("log(1000)", .deg, 3);
    try expectValue("ln(e)", .deg, 1);
    try expectValue("abs(-7.5)", .deg, 7.5);
    try expectValue("sin(45)", .deg, std.math.sqrt(2.0) / 2);
    try expectValue("1e-3 + 2e-3", .deg, 0.003);
}

test "parser: errors are distinct (§8.5)" {
    try std.testing.expectEqual(engine.ErrKind.div_zero, eval("1/0", .deg).err);
    try std.testing.expectEqual(engine.ErrKind.domain, eval("sqrt(-1)", .deg).err);
    try std.testing.expectEqual(engine.ErrKind.factorial, eval("2.5!", .deg).err);
    try std.testing.expectEqual(engine.ErrKind.too_large, eval("2000!", .deg).err);
    try std.testing.expectEqual(engine.ErrKind.syntax, eval("(2+3", .deg).err);
    try std.testing.expectEqual(engine.ErrKind.syntax, eval("2 +", .deg).err);
    // More domain/limit/error cases.
    try std.testing.expectEqual(engine.ErrKind.factorial, eval("(-1)!", .deg).err);
    try std.testing.expectEqual(engine.ErrKind.factorial, eval("0.5!", .deg).err);
    try std.testing.expectEqual(engine.ErrKind.too_large, eval("1001!", .deg).err);
    try std.testing.expectEqual(engine.ErrKind.domain, eval("ln(0)", .deg).err);
    try std.testing.expectEqual(engine.ErrKind.domain, eval("log(-5)", .deg).err);
    try std.testing.expectEqual(engine.ErrKind.domain, eval("acos(2)", .deg).err);
    try std.testing.expectEqual(engine.ErrKind.domain, eval("atanh(1)", .deg).err);
    try std.testing.expectEqual(engine.ErrKind.domain, eval("tan(90)", .deg).err);
    try std.testing.expectEqual(engine.ErrKind.overflow, eval("exp(1000)", .deg).err);
    try std.testing.expectEqual(engine.ErrKind.div_zero, eval("5 mod 0", .deg).err);
    try std.testing.expectEqual(engine.ErrKind.syntax, eval("1 + * 2", .deg).err);
    try std.testing.expectEqual(engine.ErrKind.syntax, eval("()", .deg).err);
    // Exponent arithmetic that would overflow i32 is a clean overflow.
    try std.testing.expectEqual(engine.ErrKind.overflow, eval("(1e50000)^9999 * (1e50000)^9999", .deg).err);
    try std.testing.expectEqual(engine.ErrKind.overflow, eval("(1e50000)^9999 * 1e50000", .deg).err);
}

test "parser: decimal exactness (§8.1 regression list)" {
    const t = std.testing;
    var buf: [64]u8 = undefined;
    // Classic regression list (§10): 0.1+0.2, 1/3*3, sqrt(2)^2 via float.
    try t.expectEqualStrings("0.3", eval("0.1+0.2", .deg).value.format(&buf));
    // 1/3 rounds to 34 threes; ×3 is thus 0.999…9 (34 nines), correctly
    // rounded decimal arithmetic — not 1, and not f64's 0.9999999999999999.
    try t.expect(std.mem.startsWith(u8, eval("1/3*3", .deg).value.format(&buf), "0.999"));
    try expectValue("sqrt(2)^2", .deg, 2.0);
    // Decimal percent stays exact.
    try t.expectEqualStrings("220", eval("200+10%", .deg).value.format(&buf));
}

test "parser: power edge cases (0^-1, odd roots)" {
    const t = std.testing;
    try t.expectEqual(engine.ErrKind.div_zero, eval("0^-1", .deg).err);
    try expectValue("(-8)^(1/3)", .deg, -2.0);
    try expectValue("0^0", .deg, 1.0);
    try expectValue("(-8)^2", .deg, 64.0);
}
