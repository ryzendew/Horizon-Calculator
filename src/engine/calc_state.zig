//! Calculator state shared by every mode: the popup's `Engine` (chain
//! calculation, unchanged) plus the Advanced extras - angle mode, 2nd layer,
//! memory, an expression note and a history list.
//!
//! Scientific keys are applied as unary functions on the current entry. Keys
//! that need an expression parser (parentheses, x^y) report
//! `.not_implemented`; that is milestone M3 in the spec and the one piece of
//! real engine work left in this skeleton.

const std = @import("std");
const engine = @import("engine");
const keys = @import("keys");
const parser_mod = @import("parser");
const Decimal = @import("decimal").Decimal;
pub const dates = @import("dates");
pub const timecalc = @import("timecalc");
pub const finance = @import("finance");
pub const stats = @import("stats");
pub const solve = @import("solve");
pub const notes = @import("notes");

pub const Key = engine.Key;
pub const SciKey = keys.SciKey;
pub const Angle = keys.Angle;

pub const hist_cap: usize = 32;

pub const HistEntry = struct {
    expr: [48]u8 = @splat(0),
    expr_len: u8 = 0,
    res: [48]u8 = @splat(0),
    res_len: u8 = 0,

    pub fn exprText(self: *const HistEntry) []const u8 {
        return self.expr[0..self.expr_len];
    }
    pub fn resText(self: *const HistEntry) []const u8 {
        return self.res[0..self.res_len];
    }
};

pub const Outcome = enum { ok, not_implemented, domain_error, syntax };

/// Programmer-mode operations (§8.7). Binary ops chain like the basic
/// engine; `eq`/`not`/`neg`/`bswap`/`clear` act immediately.
pub const ProgOp = enum { clear, neg, not, bswap, and_, or_, xor_, nand, nor, shl, shr, rol, ror, eq };

/// Notes-mode named variable (§8.9): Latin letter/digit name, Decimal value.
pub const Var = struct {
    name_len: u8 = 0,
    name: [16]u8 = @splat(0),
    value: Decimal = .{},

    pub fn nameText(self: *const Var) []const u8 {
        return self.name[0..self.name_len];
    }
};

/// Undo snapshot of the mutable calculator state (Ctrl+Z / Ctrl+Y, §6.2).
const Snapshot = struct {
    eng_buf: [48]u8 = @splat(0),
    eng_len: usize = 0,
    acc: Decimal = .{},
    pending: ?engine.Op = null,
    err: bool = false,
    err_kind: engine.ErrKind = .none,
    fresh: bool = true,
    expr_buf: [96]u8 = @splat(0),
    expr_len: usize = 0,
    expr_active: bool = false,
    note: [48]u8 = @splat(0),
    note_len: usize = 0,
    angle: Angle = .deg,
    second: bool = false,
    memory: f64 = 0,
    prog_val: u64 = 0,
    prog_bits: u8 = 32,
    prog_signed: bool = false,
    prog_base: u8 = 10,
    prog_acc: u64 = 0,
    prog_pending: ?ProgOp = null,
    prog_fresh: bool = true,
    prog_wrapped: bool = false,
};

/// Extract a JSON string field's raw (still-escaped) value: `key_pat`
/// includes the opening quote of the value, e.g. `"expr":"`. Escaped
/// quotes inside the value do not terminate it.
fn jsonField(line: []const u8, key_pat: []const u8) ?[]const u8 {
    const at = std.mem.indexOf(u8, line, key_pat) orelse return null;
    const start = at + key_pat.len;
    var i = start;
    while (i < line.len) {
        if (line[i] == '\\') {
            i += 2;
            continue;
        }
        if (line[i] == '"') return line[start..i];
        i += 1;
    }
    return null;
}

/// Unescape a JSON string field into `dst` (bounded). Writer escapes are
/// \", \\, \n, \r, \t and \u00XX for control chars; non-ASCII \uXXXX and
/// NUL become '?' so stored text stays printable single-byte.
fn jsonUnescape(dst: []u8, raw: []const u8) []const u8 {
    var n: usize = 0;
    var i: usize = 0;
    while (i < raw.len) {
        var ch = raw[i];
        i += 1;
        if (ch == '\\' and i < raw.len) {
            const e = raw[i];
            i += 1;
            ch = switch (e) {
                '"' => '"',
                '\\' => '\\',
                '/' => '/',
                'n' => '\n',
                'r' => '\r',
                't' => '\t',
                'b' => 8,
                'f' => 12,
                'u' => blk: {
                    if (i + 4 > raw.len) break :blk @as(u8, '?');
                    var val: u32 = 0;
                    var ok = true;
                    for (raw[i .. i + 4]) |h| {
                        const d: u32 = std.ascii.toLower(h);
                        const v: u32 = if (d >= '0' and d <= '9')
                            d - '0'
                        else if (d >= 'a' and d <= 'f')
                            d - 'a' + 10
                        else {
                            ok = false;
                            break;
                        };
                        val = val * 16 + v;
                    }
                    i += 4;
                    if (!ok or val == 0 or val >= 0x80) break :blk @as(u8, '?');
                    break :blk @as(u8, @intCast(val));
                },
                else => e,
            };
        }
        if (n >= dst.len) break;
        dst[n] = ch;
        n += 1;
    }
    return dst[0..n];
}

/// Days since 1970-01-01 for a `YYYY-MM-DD...` timestamp prefix, or null
/// when the date is malformed. Canonical implementation: `dates.zig`.
fn parseIsoDays(s: []const u8) ?i64 {
    return dates.parseIsoDays(s);
}

pub const Calc = struct {
    eng: engine.Engine = .{},
    angle: Angle = .deg,
    second: bool = false,
    percent_apple: bool = true,
    decimal_comma: bool = false,
    hist_ctx: ?*anyopaque = null,
    hist_fn: ?*const fn (*anyopaque, []const u8, []const u8) void = null,
    memory: f64 = 0,
    // Programmer mode state (§8.7).
    prog_val: u64 = 0,
    prog_bits: u8 = 32,
    prog_signed: bool = false,
    prog_base: u8 = 10,
    prog_acc: u64 = 0,
    prog_pending: ?ProgOp = null,
    prog_fresh: bool = true,
    prog_wrapped: bool = false,
    vars: [16]Var = @splat(.{}),
    vars_len: usize = 0,
    rpn_mode: bool = false,
    rpn_stack: [32]Decimal = @splat(.{}),
    rpn_len: usize = 0,
    undo_stack: [64]Snapshot = @splat(.{}),
    undo_len: usize = 0,
    redo_stack: [64]Snapshot = @splat(.{}),
    redo_len: usize = 0,
    note: [48]u8 = @splat(0),
    note_len: usize = 0,
    hist: [hist_cap]HistEntry = @splat(.{}),
    hist_len: usize = 0,
    /// Expression being built in Advanced mode (§6.3): buttons/keys append
    /// here instead of driving the chain engine; `=` evaluates it with the
    /// precedence parser. Inactive in Simple mode (chain behaviour).
    expr_buf: [96]u8 = @splat(0),
    expr_len: usize = 0,
    expr_active: bool = false,

    pub fn noteText(self: *const Calc) []const u8 {
        return self.note[0..self.note_len];
    }

    /// Show a transient note (e.g. paste failures, §6.5); cleared by the
    /// next entry key like other notes.
    pub fn showNote(self: *Calc, msg: []const u8) void {
        self.setNote("{s}", .{msg});
    }

    fn setNote(self: *Calc, comptime fmt: []const u8, args: anytype) void {
        const s = std.fmt.bufPrint(&self.note, fmt, args) catch {
            self.note_len = 0;
            return;
        };
        self.note_len = s.len;
    }

    fn pushHistory(self: *Calc, expr: []const u8, res: []const u8) void {
        var i: usize = @min(self.hist_len, hist_cap - 1);
        while (i > 0) : (i -= 1) self.hist[i] = self.hist[i - 1];
        var e = HistEntry{};
        e.expr_len = @intCast(@min(expr.len, e.expr.len));
        @memcpy(e.expr[0..e.expr_len], expr[0..e.expr_len]);
        e.res_len = @intCast(@min(res.len, e.res.len));
        @memcpy(e.res[0..e.res_len], res[0..e.res_len]);
        self.hist[0] = e;
        if (self.hist_len < hist_cap) self.hist_len += 1;
        if (self.hist_fn) |f| f(self.hist_ctx.?, expr, res);
    }

    pub fn clearHistory(self: *Calc) void {
        self.hist_len = 0;
    }

    /// Load a history entry's result as the current entry (popover taps).
    pub fn loadHistory(self: *Calc, idx: usize) bool {
        if (idx >= self.hist_len) return false;
        const d = Decimal.parse(self.hist[idx].resText()) orelse return false;
        self.eng.setErr(.none);
        self.eng.pending = null;
        self.eng.acc = d;
        self.eng.setEntry(d);
        self.eng.fresh = true;
        self.note_len = 0;
        return true;
    }

    /// Operator awaiting its right operand in chain mode, if any.
    /// Null while an expression is being built or RPN is active (the
    /// chain engine's pending op is not on screen then); the GUI uses
    /// this to highlight the pending operator button.
    pub fn pendingOp(self: *const Calc) ?engine.Op {
        if (self.expr_active or self.rpn_mode or self.eng.err) return null;
        return self.eng.pending;
    }

    /// Restore entries from `history.jsonl` content (§9.2): newest 32
    /// valid lines within 30 days of `now_days`, newest first. Scans
    /// backwards from the end of the file, so oversized files keep their
    /// newest lines. Malformed lines (no usable expr/res, or a present
    /// but unparsable timestamp) are skipped.
    pub fn loadHistoryJson(self: *Calc, content: []const u8, now_days: i64) void {
        var loaded: usize = 0;
        var end = content.len;
        while (loaded < hist_cap) {
            while (end > 0 and (content[end - 1] == '\n' or content[end - 1] == '\r')) end -= 1;
            if (end == 0) break;
            var start = end;
            while (start > 0 and content[start - 1] != '\n') start -= 1;
            const line = content[start..end];
            end = start;
            const expr = jsonField(line, "\"expr\":\"") orelse continue;
            const res = jsonField(line, "\"res\":\"") orelse continue;
            if (jsonField(line, "\"t\":\"")) |ts| {
                const days = parseIsoDays(ts) orelse continue;
                if (now_days - days > 30) continue;
            }
            var eb: [96]u8 = undefined;
            var rb: [48]u8 = undefined;
            const e = jsonUnescape(&eb, expr);
            const r = jsonUnescape(&rb, res);
            if (e.len == 0 or r.len == 0) continue;
            var entry = HistEntry{};
            entry.expr_len = @intCast(@min(e.len, entry.expr.len));
            @memcpy(entry.expr[0..entry.expr_len], e[0..entry.expr_len]);
            entry.res_len = @intCast(@min(r.len, entry.res.len));
            @memcpy(entry.res[0..entry.res_len], r[0..entry.res_len]);
            self.hist[loaded] = entry;
            loaded += 1;
        }
        self.hist_len = loaded;
    }

    // ── Notes variables (§8.9) ──────────────────────────────────────────

    pub fn validVarName(s: []const u8) bool {
        if (s.len == 0 or s.len > 16) return false;
        if (!std.ascii.isAlphabetic(s[0])) return false;
        for (s) |ch| {
            if (!std.ascii.isAlphanumeric(ch)) return false;
        }
        return true;
    }

    pub fn varSet(self: *Calc, name: []const u8, v: Decimal) void {
        for (self.vars[0..self.vars_len]) |*vr| {
            if (std.mem.eql(u8, vr.nameText(), name)) {
                vr.value = v;
                return;
            }
        }
        if (self.vars_len >= self.vars.len) return;
        const vr = &self.vars[self.vars_len];
        const n = @min(name.len, vr.name.len);
        @memcpy(vr.name[0..n], name[0..n]);
        vr.name_len = @intCast(n);
        vr.value = v;
        self.vars_len += 1;
    }

    pub fn varViews(self: *const Calc, buf: *[16]parser_mod.Var) []const parser_mod.Var {
        var n: usize = 0;
        for (self.vars[0..self.vars_len]) |*vr| {
            buf[n] = .{ .name = vr.nameText(), .value = vr.value };
            n += 1;
        }
        return buf[0..n];
    }

    /// Evaluate one Notes line: `name = expr` assigns, anything else is a
    /// plain expression. Result becomes the current entry (like evalText).
    pub fn evalLine(self: *Calc, text: []const u8) Outcome {
        const trimmed = std.mem.trim(u8, text, " \t");
        if (trimmed.len == 0) return .ok;
        self.pushUndo();
        var vbuf: [16]parser_mod.Var = undefined;
        const views = self.varViews(&vbuf);
        var expr_text = trimmed;
        var assign_name: ?[]const u8 = null;
        if (std.mem.indexOfScalar(u8, trimmed, '=')) |eq| {
            const lhs = std.mem.trim(u8, trimmed[0..eq], " \t");
            const rhs = std.mem.trim(u8, trimmed[eq + 1 ..], " \t");
            if (validVarName(lhs) and rhs.len > 0) {
                assign_name = lhs;
                expr_text = rhs;
            }
        }
        return switch (parser_mod.evalWithVars(expr_text, self.angle, self.percent_apple, views, self.decimal_comma)) {
            .value => |v| blk: {
                if (assign_name) |nm| self.varSet(nm, v);
                self.eng.setErr(.none);
                self.eng.setEntry(v);
                self.eng.pending = null;
                self.eng.fresh = true;
                self.setNote("{s}", .{trimmed});
                break :blk .ok;
            },
            .err => |k| blk: {
                self.eng.setErr(k);
                self.eng.fresh = true;
                self.note_len = 0;
                break :blk if (k == .syntax) .syntax else .domain_error;
            },
        };
    }

    pub fn loadVariablesJson(self: *Calc, content: []const u8) void {
        var i: usize = 0;
        while (i < content.len) {
            const q = std.mem.indexOfScalarPos(u8, content, i, '"') orelse break;
            const e = std.mem.indexOfScalarPos(u8, content, q + 1, '"') orelse break;
            const name = content[q + 1 .. e];
            i = e + 1;
            const colon_rel = std.mem.indexOfScalar(u8, content[i..], ':') orelse break;
            var j = i + colon_rel + 1;
            while (j < content.len and (content[j] == ' ' or content[j] == '\t')) j += 1;
            var k = j;
            while (k < content.len and (std.ascii.isDigit(content[k]) or content[k] == '-' or content[k] == '.' or content[k] == 'e' or content[k] == 'E' or content[k] == '+')) k += 1;
            if (k > j and validVarName(name)) {
                if (Decimal.parse(content[j..k])) |v| self.varSet(name, v);
            }
            i = k;
        }
    }

    pub fn variablesJson(self: *const Calc, buf: []u8) []const u8 {
        var n: usize = 0;
        if (buf.len < 2) return buf[0..0];
        buf[n] = '{';
        n += 1;
        for (self.vars[0..self.vars_len], 0..) |*vr, idx| {
            if (idx > 0) {
                if (n >= buf.len) break;
                buf[n] = ',';
                n += 1;
            }
            if (n >= buf.len) break;
            buf[n] = '"';
            n += 1;
            const nm = vr.nameText();
            if (n + nm.len >= buf.len) break;
            @memcpy(buf[n .. n + nm.len], nm);
            n += nm.len;
            if (n + 2 >= buf.len) break;
            buf[n] = '"';
            buf[n + 1] = ':';
            n += 2;
            var vb: [48]u8 = undefined;
            const vs = vr.value.format(&vb);
            if (n + vs.len >= buf.len) break;
            @memcpy(buf[n .. n + vs.len], vs);
            n += vs.len;
        }
        if (n < buf.len) {
            buf[n] = '}';
            n += 1;
        }
        return buf[0..n];
    }

    /// Evaluate a `solve <expr>[, <guess>]` / `solve <expr>, <a>, <b>`
    /// line (M13, Notes). The `solve` prefix is optional here. On a
    /// root the root becomes the current entry and the line is the note.
    pub fn evalSolveLine(self: *Calc, text: []const u8) Outcome {
        self.pushUndo();
        var rest = std.mem.trim(u8, text, " \t");
        if (std.mem.startsWith(u8, rest, "solve")) {
            rest = std.mem.trim(u8, rest[5..], " \t");
        }
        var vbuf: [16]parser_mod.Var = undefined;
        const views = self.varViews(&vbuf);
        const outcome = solve.evalSolveText(rest, self.angle, self.percent_apple, views, self.decimal_comma) orelse {
            self.eng.setErr(.syntax);
            self.eng.fresh = true;
            self.note_len = 0;
            return .syntax;
        };
        return switch (outcome) {
            .root => |root| blk: {
                const d = Decimal.fromFloat(root);
                self.eng.setErr(.none);
                self.eng.setEntry(d);
                self.eng.pending = null;
                self.eng.fresh = true;
                self.setNote("{s}", .{std.mem.trim(u8, text, " \t")});
                break :blk .ok;
            },
            .no_solution => blk: {
                self.eng.setErr(.no_solution);
                self.eng.fresh = true;
                self.note_len = 0;
                break :blk .domain_error;
            },
            .singular => blk: {
                self.eng.setErr(.singular);
                self.eng.fresh = true;
                self.note_len = 0;
                break :blk .domain_error;
            },
        };
    }

    // ── expression entry (Advanced, §6.3) ───────────────────────────────

    pub fn exprText(self: *const Calc) []const u8 {
        return self.expr_buf[0..self.expr_len];
    }

    pub fn exprAppend(self: *Calc, s: []const u8) void {
        for (s) |ch| {
            if (self.expr_len >= self.expr_buf.len) return;
            self.expr_buf[self.expr_len] = ch;
            self.expr_len += 1;
        }
    }

    /// Start expression entry, seeding from the current entry/accumulator.
    pub fn exprStart(self: *Calc) bool {
        if (self.expr_active) return true;
        if (self.eng.err) return false;
        self.expr_len = 0;
        if (self.eng.len > 0) {
            self.exprAppend(self.eng.text());
        } else if (self.eng.pending != null) {
            var tmp: [48]u8 = undefined;
            self.exprAppend(self.eng.accText(&tmp));
        }
        self.expr_active = true;
        return true;
    }

    pub fn exprBackspace(self: *Calc) void {
        if (self.expr_len > 0) self.expr_len -= 1;
    }

    pub fn exprClear(self: *Calc) void {
        self.expr_len = 0;
        self.expr_active = false;
    }

    /// Replace the expression buffer outright (demo hook, future paste §6.5).
    pub fn exprSet(self: *Calc, s: []const u8) void {
        self.expr_len = 0;
        self.exprAppend(s);
        self.expr_active = true;
    }

    fn exprRebuild(self: *Calc, prefix: []const u8, suffix: []const u8) void {
        var tmp: [96]u8 = undefined;
        var n: usize = 0;
        for (prefix) |ch| {
            if (n >= tmp.len) break;
            tmp[n] = ch;
            n += 1;
        }
        for (self.exprText()) |ch| {
            if (n >= tmp.len) break;
            tmp[n] = ch;
            n += 1;
        }
        for (suffix) |ch| {
            if (n >= tmp.len) break;
            tmp[n] = ch;
            n += 1;
        }
        @memcpy(self.expr_buf[0..n], tmp[0..n]);
        self.expr_len = n;
        self.expr_active = true;
    }

    pub fn exprWrapCall(self: *Calc, name: []const u8) void {
        var pre: [16]u8 = undefined;
        const p = std.fmt.bufPrint(&pre, "{s}(", .{name}) catch return;
        self.exprRebuild(p, ")");
    }

    pub fn exprWrapPreSuf(self: *Calc, prefix: []const u8, suffix: []const u8) void {
        self.exprRebuild(prefix, suffix);
    }

    /// Evaluate `text` with the precedence parser; on success the result
    /// becomes the current entry and a history entry is pushed.
    pub fn evalText(self: *Calc, text: []const u8) Outcome {
        self.pushUndo();
        switch (parser_mod.evalStyle(text, self.angle, self.percent_apple)) {
            .value => |v| {
                var eb: [48]u8 = undefined;
                const res = v.format(&eb);
                self.pushHistory(text, res);
                self.eng.setErr(.none);
                self.eng.setEntry(v);
                self.eng.pending = null;
                self.eng.fresh = true;
                self.setNote("{s}", .{text});
                self.second = false;
                return .ok;
            },
            .err => |k| {
                self.eng.setErr(k);
                self.eng.fresh = true;
                self.note_len = 0;
                return if (k == .syntax) .syntax else .domain_error;
            },
        }
    }

    pub fn evalExpr(self: *Calc) Outcome {
        const r = self.evalText(self.exprText());
        self.exprClear();
        return r;
    }

    // ── programmer mode (§8.7) ──────────────────────────────────────────

    fn progMask(self: *const Calc, v: u64) u64 {
        if (self.prog_bits >= 64) return v;
        return v & ((@as(u64, 1) << @intCast(self.prog_bits)) - 1);
    }

    fn progApply(op: ProgOp, a: u64, b: u64, bits: u8) u64 {
        const mask: u64 = if (bits >= 64) std.math.maxInt(u64) else ((@as(u64, 1) << @intCast(bits)) - 1);
        const count: u6 = @intCast(b % @as(u64, bits));
        return switch (op) {
            .and_ => (a & b) & mask,
            .or_ => (a | b) & mask,
            .xor_ => (a ^ b) & mask,
            .nand => (~(a & b)) & mask,
            .nor => (~(a | b)) & mask,
            .shl => (a << count) & mask,
            .shr => (a & mask) >> count,
            .rol => blk: {
                if (count == 0) break :blk a & mask;
                const c: u6 = count;
                const r: u6 = @intCast(@as(u32, bits) - @as(u32, c));
                break :blk ((a << c) | ((a & mask) >> r)) & mask;
            },
            .ror => blk: {
                if (count == 0) break :blk a & mask;
                const c: u6 = count;
                const r: u6 = @intCast(@as(u32, bits) - @as(u32, c));
                break :blk (((a & mask) >> c) | (a << r)) & mask;
            },
            else => a & mask,
        };
    }

    pub fn progDigit(self: *Calc, d: u64) void {
        if (d >= self.prog_base) return;
        self.prog_wrapped = false;
        if (self.prog_fresh) {
            self.prog_val = d;
            self.prog_fresh = false;
            return;
        }
        const wide: u128 = @as(u128, self.prog_val) * self.prog_base + d;
        const masked: u128 = if (self.prog_bits >= 64) wide else wide & ((@as(u128, 1) << @intCast(self.prog_bits)) - 1);
        self.prog_wrapped = masked != wide;
        self.prog_val = @truncate(masked);
    }

    pub fn progBackspace(self: *Calc) void {
        self.prog_val /= self.prog_base;
    }

    pub fn progClear(self: *Calc) void {
        self.prog_val = 0;
        self.prog_acc = 0;
        self.prog_pending = null;
        self.prog_fresh = true;
        self.prog_wrapped = false;
    }

    pub fn progBinary(self: *Calc, op: ProgOp) void {
        self.progEquals();
        self.prog_acc = self.prog_val;
        self.prog_pending = op;
        self.prog_fresh = true;
        self.prog_wrapped = false;
    }

    pub fn progEquals(self: *Calc) void {
        if (self.prog_pending) |op| {
            const before = self.prog_val;
            const r = progApply(op, self.prog_acc, before, self.prog_bits);
            if (op == .shl) {
                const c: u6 = @intCast(before % @as(u64, self.prog_bits));
                const bits: u32 = self.prog_bits;
                self.prog_wrapped = bits == 64 and c != 0 and (self.prog_acc >> @intCast(64 - @as(u32, c))) != 0;
                if (bits < 64) {
                    const cc: u32 = c;
                    self.prog_wrapped = cc != 0 and (self.prog_acc >> @intCast(bits - cc)) != 0;
                }
            }
            self.prog_val = r;
            self.prog_pending = null;
        }
        self.prog_fresh = true;
    }

    pub fn progNot(self: *Calc) void {
        self.prog_val = self.progMask(~self.prog_val);
    }

    pub fn progNegTwos(self: *Calc) void {
        const before = self.prog_val;
        const signbit: u64 = if (self.prog_bits >= 64) @as(u64, 1) << 63 else (@as(u64, 1) << @intCast(self.prog_bits - 1));
        self.prog_wrapped = before == signbit;
        self.prog_val = self.progMask(0 -% before);
    }

    pub fn progBswap(self: *Calc) void {
        const nbytes: u32 = @as(u32, self.prog_bits) / 8;
        var r: u64 = 0;
        var i: u32 = 0;
        while (i < nbytes) : (i += 1) {
            const byte: u64 = (self.prog_val >> @intCast(i * 8)) & 0xFF;
            r |= byte << @intCast((nbytes - 1 - i) * 8);
        }
        self.prog_val = r;
    }

    pub fn progToggleBit(self: *Calc, bit: u8) void {
        if (bit >= self.prog_bits or bit >= 64) return;
        self.prog_val ^= @as(u64, 1) << @intCast(bit);
        self.prog_fresh = false;
    }

    pub fn progSetWord(self: *Calc, bits: u8) void {
        self.prog_bits = bits;
        self.prog_val = self.progMask(self.prog_val);
        self.prog_acc = self.progMask(self.prog_acc);
    }

    pub fn progFormat(self: *const Calc, buf: []u8) []const u8 {
        return self.progFormatBase(buf, self.prog_base);
    }

    pub fn progFormatBase(self: *const Calc, buf: []u8, base: u8) []const u8 {
        if (base == 10 and self.prog_signed) {
            var v: i128 = self.prog_val;
            if (self.prog_bits < 64) {
                const signbit: u64 = @as(u64, 1) << @intCast(self.prog_bits - 1);
                if (self.prog_val & signbit != 0) v -= @as(i128, 1) << @intCast(self.prog_bits);
            } else if (self.prog_val > std.math.maxInt(i64)) {
                v = @as(i128, self.prog_val) - (@as(i128, 1) << 64);
            }
            return std.fmt.bufPrint(buf, "{d}", .{v}) catch "0";
        }
        if (self.prog_val == 0) {
            if (buf.len == 0) return "";
            buf[0] = '0';
            return buf[0..1];
        }
        var tmp: [64]u8 = undefined;
        var n: usize = 0;
        var v = self.prog_val;
        const hexd = "0123456789ABCDEF";
        while (v > 0) {
            tmp[n] = hexd[@intCast(v % base)];
            n += 1;
            v /= base;
        }
        var i: usize = 0;
        while (i < n) : (i += 1) {
            buf[i] = tmp[n - 1 - i];
        }
        return buf[0..n];
    }

    // ── undo/redo (§6.2 Ctrl+Z / Ctrl+Y) ────────────────────────────────

    fn snapshot(self: *const Calc) Snapshot {
        return .{
            .eng_buf = self.eng.buf,
            .eng_len = self.eng.len,
            .acc = self.eng.acc,
            .pending = self.eng.pending,
            .err = self.eng.err,
            .err_kind = self.eng.err_kind,
            .fresh = self.eng.fresh,
            .expr_buf = self.expr_buf,
            .expr_len = self.expr_len,
            .expr_active = self.expr_active,
            .note = self.note,
            .note_len = self.note_len,
            .angle = self.angle,
            .second = self.second,
            .memory = self.memory,
            .prog_val = self.prog_val,
            .prog_bits = self.prog_bits,
            .prog_signed = self.prog_signed,
            .prog_base = self.prog_base,
            .prog_acc = self.prog_acc,
            .prog_pending = self.prog_pending,
            .prog_fresh = self.prog_fresh,
            .prog_wrapped = self.prog_wrapped,
        };
    }

    fn restore(self: *Calc, s: Snapshot) void {
        self.eng.buf = s.eng_buf;
        self.eng.len = s.eng_len;
        self.eng.acc = s.acc;
        self.eng.pending = s.pending;
        self.eng.err = s.err;
        self.eng.err_kind = s.err_kind;
        self.eng.fresh = s.fresh;
        self.expr_buf = s.expr_buf;
        self.expr_len = s.expr_len;
        self.expr_active = s.expr_active;
        self.note = s.note;
        self.note_len = s.note_len;
        self.angle = s.angle;
        self.second = s.second;
        self.memory = s.memory;
        self.prog_val = s.prog_val;
        self.prog_bits = s.prog_bits;
        self.prog_signed = s.prog_signed;
        self.prog_base = s.prog_base;
        self.prog_acc = s.prog_acc;
        self.prog_pending = s.prog_pending;
        self.prog_fresh = s.prog_fresh;
        self.prog_wrapped = s.prog_wrapped;
    }

    pub fn pushUndo(self: *Calc) void {
        if (self.undo_len < self.undo_stack.len) {
            self.undo_stack[self.undo_len] = self.snapshot();
            self.undo_len += 1;
        } else {
            std.mem.copyForwards(Snapshot, self.undo_stack[0 .. self.undo_stack.len - 1], self.undo_stack[1..]);
            self.undo_stack[self.undo_stack.len - 1] = self.snapshot();
        }
        self.redo_len = 0;
    }

    pub fn undo(self: *Calc) bool {
        if (self.undo_len == 0) return false;
        if (self.redo_len < self.redo_stack.len) {
            self.redo_stack[self.redo_len] = self.snapshot();
            self.redo_len += 1;
        }
        self.undo_len -= 1;
        self.restore(self.undo_stack[self.undo_len]);
        return true;
    }

    pub fn redo(self: *Calc) bool {
        if (self.redo_len == 0) return false;
        if (self.undo_len < self.undo_stack.len) {
            self.undo_stack[self.undo_len] = self.snapshot();
            self.undo_len += 1;
        }
        self.redo_len -= 1;
        self.restore(self.redo_stack[self.redo_len]);
        return true;
    }

    // ── RPN mode (M9) ───────────────────────────────────────────────────

    fn rpnShowTop(self: *Calc) void {
        if (self.rpn_len == 0) {
            self.eng.setEntry(.{});
        } else {
            self.eng.setEntry(self.rpn_stack[self.rpn_len - 1]);
        }
        self.eng.fresh = true;
        self.setNote("stack: {d}", .{self.rpn_len});
    }

    fn rpnPush(self: *Calc, v: Decimal) void {
        if (self.rpn_len < self.rpn_stack.len) {
            self.rpn_stack[self.rpn_len] = v;
            self.rpn_len += 1;
        }
        self.rpnShowTop();
    }

    fn rpnPop(self: *Calc) ?Decimal {
        if (self.rpn_len == 0) return null;
        self.rpn_len -= 1;
        return self.rpn_stack[self.rpn_len];
    }

    fn rpnOperandB(self: *Calc) ?Decimal {
        if (!self.eng.fresh) {
            return Decimal.parse(self.eng.text()) orelse self.rpnPop();
        }
        return self.rpnPop();
    }

    fn rpnEnter(self: *Calc) void {
        if (self.eng.err) return;
        const d = Decimal.parse(self.eng.text()) orelse return;
        self.rpnPush(d);
    }

    fn rpnBinary(self: *Calc, op: engine.Op) void {
        const b = self.rpnOperandB() orelse {
            self.eng.setErr(.domain);
            self.eng.fresh = true;
            return;
        };
        const a = self.rpnPop() orelse {
            self.rpnPush(b);
            self.eng.setErr(.domain);
            return;
        };
        if (op == .div and b.isZero()) {
            self.rpnPush(a);
            self.rpnPush(b);
            self.eng.setErr(.div_zero);
            return;
        }
        const r = switch (op) {
            .add => a.add(b),
            .sub => a.sub(b),
            .mul => a.mul(b),
            .div => a.div(b),
        };
        self.rpnPush(r);
    }

    fn rpnUnary(self: *Calc, k: SciKey) Outcome {
        const x = self.rpnOperandB() orelse {
            self.eng.setErr(.domain);
            self.eng.fresh = true;
            return .domain_error;
        };
        const xf = x.toFloat();
        const r = self.unary(k, xf) orelse {
            self.rpnPush(x);
            self.eng.setErr(sciErrKind(k, xf));
            self.eng.fresh = true;
            return .domain_error;
        };
        if (!std.math.isFinite(r)) {
            self.rpnPush(x);
            self.eng.setErr(.overflow);
            self.eng.fresh = true;
            return .domain_error;
        }
        self.second = false;
        self.rpnPush(Decimal.fromFloat(r));
        self.noteFor(k, xf);
        return .ok;
    }

    fn rpnPow(self: *Calc) Outcome {
        const b = self.rpnOperandB() orelse {
            self.eng.setErr(.domain);
            self.eng.fresh = true;
            return .domain_error;
        };
        const a = self.rpnPop() orelse {
            self.rpnPush(b);
            self.eng.setErr(.domain);
            return .domain_error;
        };
        if (a.isZero() and b.toFloat() < 0) {
            self.rpnPush(a);
            self.rpnPush(b);
            self.eng.setErr(.div_zero);
            return .domain_error;
        }
        if (b.toInt64()) |n| {
            if (n >= -9999 and n <= 9999) {
                self.rpnPush(a.powInt(@intCast(n)));
                return .ok;
            }
        }
        const r = std.math.pow(f64, a.toFloat(), b.toFloat());
        if (r != r) {
            self.rpnPush(a);
            self.rpnPush(b);
            self.eng.setErr(.domain);
            return .domain_error;
        }
        if (!std.math.isFinite(r)) {
            self.rpnPush(a);
            self.rpnPush(b);
            self.eng.setErr(.overflow);
            return .domain_error;
        }
        self.rpnPush(Decimal.fromFloat(r));
        return .ok;
    }

    // ── standard keys ───────────────────────────────────────────────────

    pub fn pressStd(self: *Calc, k: Key) void {
        self.pushUndo();
        if (self.rpn_mode) {
            switch (k) {
                .eq => {
                    self.rpnEnter();
                    return;
                },
                .op => |o| {
                    self.rpnBinary(o);
                    return;
                },
                else => {},
            }
        }
        if (k == .eq and self.eng.pending != null and !self.eng.err) {
            var a: [48]u8 = undefined;
            const lhs = self.eng.accText(&a);
            var buf: [96]u8 = undefined;
            const expr = std.fmt.bufPrint(&buf, "{s} {s} {s}", .{
                lhs, opGlyph(self.eng.pending.?), self.eng.text(),
            }) catch "";
            self.eng.press(k);
            if (!self.eng.err) self.pushHistory(expr, self.eng.text());
            self.note_len = 0;
            return;
        }
        switch (k) {
            .digit, .dot, .clear, .backspace, .eq => self.note_len = 0,
            else => {},
        }
        self.eng.press(k);
    }

    // ── scientific keys ─────────────────────────────────────────────────

    pub fn pressSci(self: *Calc, k: SciKey) Outcome {
        self.pushUndo();
        if (self.rpn_mode) {
            switch (k) {
                .second, .angle, .mc, .mplus, .mminus => {}, // fall through to normal handling
                .mr => {
                    self.second = false;
                    self.rpnPush(Decimal.fromFloat(self.memory));
                    return .ok;
                },
                .pi => {
                    self.rpnPush(Decimal.parse("3.14159265358979323846264338327950288419716939937510582097494459").?);
                    return .ok;
                },
                .e_const => {
                    self.rpnPush(Decimal.parse("2.71828182845904523536028747135266249775724709369995957496696763").?);
                    return .ok;
                },
                .pow => return self.rpnPow(),
                .lparen, .rparen => return .not_implemented,
                else => return self.rpnUnary(k),
            }
        }
        switch (k) {
            .second => {
                self.second = !self.second;
                return .ok;
            },
            .angle => {
                self.angle = self.angle.next();
                return .ok;
            },
            .lparen => {
                if (!self.exprStart()) return .domain_error;
                self.exprAppend("(");
                return .ok;
            },
            .rparen => {
                if (!self.exprStart()) return .domain_error;
                self.exprAppend(")");
                return .ok;
            },
            .pow => {
                if (!self.exprStart()) return .domain_error;
                self.exprAppend("^");
                return .ok;
            },
            .mc => {
                self.memory = 0;
                self.second = false;
                return .ok;
            },
            .mr => {
                self.second = false;
                self.note_len = 0;
                return self.setResult(self.memory);
            },
            .mplus, .mminus => {
                const x = self.readEntry() orelse return .domain_error;
                self.memory += if (k == .mplus) x else -x;
                self.eng.fresh = true;
                return .ok;
            },
            .pi => {
                self.note_len = 0;
                return self.setResult(std.math.pi);
            },
            .e_const => {
                self.note_len = 0;
                return self.setResult(std.math.e);
            },
            else => {},
        }
        const x = self.readEntry() orelse return .domain_error;
        const r = self.unary(k, x) orelse {
            self.eng.setErr(sciErrKind(k, x));
            self.eng.fresh = true;
            self.note_len = 0;
            return .domain_error;
        };
        self.noteFor(k, x);
        self.second = false;
        return self.setResult(r);
    }

    fn readEntry(self: *const Calc) ?f64 {
        if (self.eng.err) return null;
        const d = Decimal.parse(self.eng.text()) orelse return null;
        return d.toFloat();
    }

    /// Mirrors how the engine's own `%` leaves the entry: the result stays
    /// editable and the pending operator keeps its left operand. A proper
    /// "result shown" state belongs with the parser in M3.
    fn setResult(self: *Calc, v: f64) Outcome {
        if (!std.math.isFinite(v)) {
            self.eng.setErr(.overflow);
            self.eng.fresh = true;
            return .domain_error;
        }
        self.eng.setErr(.none);
        self.eng.setEntryFloat(v);
        // A scientific/constant result is a committed value: the next digit
        // starts a brand new entry rather than appending to it.
        self.eng.fresh = true;
        return .ok;
    }

    fn toRad(self: *const Calc, x: f64) f64 {
        return switch (self.angle) {
            .rad => x,
            .deg => x * std.math.pi / 180.0,
            .grad => x * std.math.pi / 200.0,
        };
    }

    fn fromRad(self: *const Calc, x: f64) f64 {
        return switch (self.angle) {
            .rad => x,
            .deg => x * 180.0 / std.math.pi,
            .grad => x * 200.0 / std.math.pi,
        };
    }

    fn unary(self: *const Calc, k: SciKey, x: f64) ?f64 {
        return switch (k) {
            .sq => x * x,
            .cube => x * x * x,
            .sqrt => if (x < 0) null else @sqrt(x),
            .cbrt => std.math.cbrt(x),
            .recip => if (x == 0) null else 1.0 / x,
            .ln => if (x <= 0) null else @log(x),
            .log => if (x <= 0) null else @log10(x),
            .exp => @exp(x),
            .two_pow => std.math.pow(f64, 2.0, x),
            .fact => factorial(x),
            .sin => snap(@sin(self.toRad(x))),
            .cos => snap(@cos(self.toRad(x))),
            .tan => blk: {
                const r = self.toRad(x);
                const c = @cos(r);
                if (@abs(c) < 1e-12) break :blk null;
                break :blk snap(@sin(r) / c);
            },
            .asin => if (@abs(x) > 1) null else snap(self.fromRad(std.math.asin(x))),
            .acos => if (@abs(x) > 1) null else snap(self.fromRad(std.math.acos(x))),
            .atan => snap(self.fromRad(std.math.atan(x))),
            .sinh => std.math.sinh(x),
            .cosh => std.math.cosh(x),
            .tanh => std.math.tanh(x),
            .asinh => std.math.asinh(x),
            .acosh => if (x < 1) null else std.math.acosh(x),
            .atanh => if (@abs(x) >= 1) null else std.math.atanh(x),
            else => null,
        };
    }

    fn noteFor(self: *Calc, k: SciKey, x: f64) void {
        var vb: [32]u8 = undefined;
        const v = engine.fmtValue(&vb, x);
        const name: []const u8 = switch (k) {
            .sin => "sin",
            .cos => "cos",
            .tan => "tan",
            .asin => "asin",
            .acos => "acos",
            .atan => "atan",
            .sinh => "sinh",
            .cosh => "cosh",
            .tanh => "tanh",
            .asinh => "asinh",
            .acosh => "acosh",
            .atanh => "atanh",
            .sq => "sqr",
            .cube => "cube",
            .sqrt => "\u{221A}",
            .cbrt => "\u{221B}",
            .recip => "1/",
            .ln => "ln",
            .log => "log",
            .exp => "exp",
            .two_pow => "2^",
            .fact => "fact",
            else => "",
        };
        const unit: []const u8 = switch (k) {
            .sin, .cos, .tan => if (self.angle == .deg) "\u{00B0}" else "",
            else => "",
        };
        self.setNote("{s}({s}{s})", .{ name, v, unit });
    }
};

fn opGlyph(op: engine.Op) []const u8 {
    return switch (op) {
        .add => "+",
        .sub => "\u{2212}",
        .mul => "\u{00D7}",
        .div => "\u{00F7}",
    };
}

/// Round to 14 significant digits so sin(30 deg) shows 0.5, not
/// 0.49999999999999994. Display-only in spirit: the value written back is the
/// snapped one, which is why exact decimal arithmetic is a v2 engine item.
pub fn snap(x: f64) f64 {
    if (x == 0 or !std.math.isFinite(x)) return x;
    if (@abs(x) < 1e-12) return 0;
    const mag = @floor(@log10(@abs(x)));
    const scale = std.math.pow(f64, 10.0, 14.0 - mag);
    const r = @round(x * scale) / scale;
    return if (@abs(r - x) <= @abs(x) * 1e-13) r else x;
}

fn sciErrKind(k: SciKey, x: f64) engine.ErrKind {
    return switch (k) {
        .fact => factorialKind(x),
        .recip => if (x == 0) .div_zero else .domain,
        else => .domain,
    };
}

fn factorialKind(x: f64) engine.ErrKind {
    if (x > 1000) return .too_large;
    if (x > 170) return .overflow;
    return .factorial;
}

fn factorial(x: f64) ?f64 {
    if (x < 0 or x != @floor(x) or x > 170) return null;
    var r: f64 = 1;
    var i: f64 = 2;
    while (i <= x) : (i += 1) r *= i;
    return r;
}

test "calc: sin(30 deg) is exactly 0.5 after snapping" {
    var c = Calc{};
    c.pressStd(.{ .digit = 3 });
    c.pressStd(.{ .digit = 0 });
    try std.testing.expectEqual(Outcome.ok, c.pressSci(.sin));
    try std.testing.expectEqualStrings("0.5", c.eng.text());
}

test "calc: factorial and domain errors" {
    var c = Calc{};
    c.pressStd(.{ .digit = 5 });
    _ = c.pressSci(.fact);
    try std.testing.expectEqualStrings("120", c.eng.text());
    var d = Calc{};
    try std.testing.expectEqual(Outcome.domain_error, d.pressSci(.recip));
    try std.testing.expectEqualStrings("Divide by zero", d.eng.text());
}

test "calc: equals pushes history newest first" {
    var c = Calc{};
    for ([_]Key{ .{ .digit = 2 }, .{ .op = .add }, .{ .digit = 3 } }) |k| c.pressStd(k);
    c.pressStd(.eq);
    for ([_]Key{ .{ .op = .mul }, .{ .digit = 4 } }) |k| c.pressStd(k);
    c.pressStd(.eq);
    try std.testing.expectEqual(@as(usize, 2), c.hist_len);
    try std.testing.expectEqualStrings("20", c.hist[0].resText());
    try std.testing.expectEqualStrings("5", c.hist[1].resText());
}

test "calc: expression entry evaluates with precedence (§6.3)" {
    var c = Calc{};
    try std.testing.expectEqual(Outcome.ok, c.evalText("(27/3)^2"));
    try std.testing.expectEqualStrings("81", c.eng.text());
    try std.testing.expectEqual(@as(usize, 1), c.hist_len);
    try std.testing.expectEqual(Outcome.syntax, c.evalText("(2+3"));
    try std.testing.expectEqualStrings("Unexpected token", c.eng.text());
}

test "calc: paren buttons build an expression" {
    var c = Calc{};
    try std.testing.expectEqual(Outcome.ok, c.pressSci(.lparen));
    try std.testing.expect(c.expr_active);
    c.exprAppend("2+3");
    try std.testing.expectEqual(Outcome.ok, c.pressSci(.rparen));
    try std.testing.expectEqual(Outcome.ok, c.evalExpr());
    try std.testing.expectEqualStrings("5", c.eng.text());
    try std.testing.expect(!c.expr_active);
}

test "calc: programmer ops, bases, wrap (§8.7)" {
    var c = Calc{};
    c.progSetWord(8);
    c.prog_base = 16;
    c.progDigit(15); // F
    c.progDigit(15); // FF = 255
    try std.testing.expectEqual(@as(u64, 255), c.prog_val);
    c.progBinary(.and_);
    c.progDigit(15); // fresh operand F
    c.progEquals();
    try std.testing.expectEqual(@as(u64, 15), c.prog_val);
    // Rotate left within 8 bits: 0x81 rol 1 = 0x03.
    c.prog_base = 16;
    c.progClear();
    c.progDigit(8);
    c.progDigit(1);
    c.progBinary(.rol);
    c.progDigit(1);
    c.progEquals();
    try std.testing.expectEqual(@as(u64, 3), c.prog_val);
    // Signed decimal interpretation: 0xFF as i8 = -1.
    c.progClear();
    c.prog_base = 16;
    c.progDigit(15);
    c.progDigit(15);
    c.prog_signed = true;
    var buf: [32]u8 = undefined;
    try std.testing.expectEqualStrings("-1", c.progFormatBase(&buf, 10));
    // Digit append wraps at word size and flags it.
    c.prog_signed = false;
    c.prog_fresh = false;
    c.progDigit(15);
    try std.testing.expect(c.prog_wrapped);
    try std.testing.expectEqual(@as(u64, 255), c.prog_val);
}

test "calc: undo/redo restores engine state (§6.2)" {
    var c = Calc{};
    c.pressStd(.{ .digit = 2 });
    c.pressStd(.{ .op = .add });
    c.pressStd(.{ .digit = 3 });
    c.pressStd(.eq);
    try std.testing.expectEqualStrings("5", c.eng.text());
    try std.testing.expect(c.undo());
    try std.testing.expectEqualStrings("3", c.eng.text()); // before '='
    try std.testing.expect(c.undo());
    try std.testing.expectEqualStrings("2", c.eng.text()); // before typing 3 (acc display)
    try std.testing.expect(c.redo());
    try std.testing.expectEqualStrings("3", c.eng.text());
    try std.testing.expect(c.redo());
    try std.testing.expectEqualStrings("5", c.eng.text());
    try std.testing.expect(!c.redo());
}

test "calc: history.jsonl reload (order, escapes, 30-day cutoff)" {
    const t = std.testing;
    try t.expectEqual(@as(i64, 0), parseIsoDays("1970-01-01T00:00:00Z").?);
    try t.expectEqual(@as(i64, 10957), parseIsoDays("2000-01-01").?);
    try t.expect(parseIsoDays("2024-02-29") != null);
    try t.expect(parseIsoDays("2023-02-29") == null);
    try t.expect(parseIsoDays("2026-13-01") == null);

    var c = Calc{};
    const now = parseIsoDays("2026-12-14").?;
    const content =
        "{\"t\":\"2026-12-13T10:00:00Z\",\"expr\":\"2+3\",\"res\":\"5\",\"mode\":\"scientific\",\"angle\":\"deg\"}\n" ++
        "not json at all\n" ++
        "{\"t\":\"2026-11-01T10:00:00Z\",\"expr\":\"old\",\"res\":\"9\"}\n" ++
        "{\"t\":\"2026-12-14T09:00:00Z\",\"expr\":\"\\\"x\\\"\",\"res\":\"42\"}\n";
    c.loadHistoryJson(content, now);
    // Newest first; the November line is >30 days old and dropped.
    try t.expectEqual(@as(usize, 2), c.hist_len);
    try t.expectEqualStrings("\"x\"", c.hist[0].exprText());
    try t.expectEqualStrings("42", c.hist[0].resText());
    try t.expectEqualStrings("5", c.hist[1].resText());
    try t.expect(c.loadHistory(0));
    try t.expectEqualStrings("42", c.eng.text());
}

test "calc: pendingOp tracks chain engine, hidden in expr/RPN" {
    const t = std.testing;
    var c = Calc{};
    try t.expectEqual(@as(?engine.Op, null), c.pendingOp());
    c.pressStd(.{ .digit = 2 });
    c.pressStd(.{ .op = .mul });
    try t.expectEqual(@as(?engine.Op, engine.Op.mul), c.pendingOp());
    c.pressStd(.{ .digit = 3 });
    c.pressStd(.eq);
    try t.expectEqual(@as(?engine.Op, null), c.pendingOp());
    try t.expect(c.exprStart());
    c.pressStd(.{ .op = .add });
    try t.expectEqual(@as(?engine.Op, null), c.pendingOp());
}

test "calc: solve lines set the root as entry (M13)" {
    const t = std.testing;
    var buf: [64]u8 = undefined;
    var c = Calc{};
    try t.expectEqual(Outcome.ok, c.evalSolveLine("solve x^2-2, 1"));
    try t.expect(std.mem.startsWith(u8, c.eng.text(), "1.4142135623"));
    try t.expectEqualStrings("solve x^2-2, 1", c.noteText());
    try t.expectEqual(Outcome.ok, c.evalSolveLine("solve x^2 = 2, 0, 2"));
    try t.expectEqual(Outcome.domain_error, c.evalSolveLine("solve x^2+1, 0"));
    try t.expectEqualStrings("No solution found", c.eng.text());
    try t.expectEqual(Outcome.syntax, c.evalSolveLine("solve x^2, nope"));
    try t.expectEqualStrings("Unexpected token", c.eng.text());
    _ = &buf;
}

