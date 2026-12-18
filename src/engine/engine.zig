//! Standalone four-function calculator engine: a small string-entry display
//! plus a left-to-right chained operator pipeline. Scientific functions live
//! in calc_state.zig on top of this engine; this file stays tiny on purpose.

const std = @import("std");
const decimal = @import("decimal");

pub const Decimal = decimal.Decimal;

pub const Op = enum { add, sub, mul, div };

/// Distinct error conditions (spec §8.5), shown verbatim on the display.
pub const ErrKind = enum { none, div_zero, domain, overflow, factorial, too_large, syntax, no_solution, singular };

pub fn errMessage(k: ErrKind) []const u8 {
    return switch (k) {
        .none => "Error",
        .div_zero => "Divide by zero",
        .domain => "Not a real number",
        .overflow => "Overflow",
        .factorial => "Invalid factorial",
        .too_large => "Too large",
        .syntax => "Unexpected token",
        .no_solution => "No solution found",
        .singular => "Singular",
    };
}

pub const Key = union(enum) {
    digit: u8,
    dot,
    op: Op,
    clear,
    backspace,
    eq,
    neg,
    percent,
};

/// Maximum characters in the on-screen entry.
pub const max_len: usize = 48;

pub const Engine = struct {
    buf: [max_len]u8 = undefined,
    len: usize = 0,
    /// Accumulated left operand / running result (exact Decimal, §8.1).
    acc: Decimal = .{},
    /// Pending operator awaiting a right operand.
    pending: ?Op = null,
    err: bool = false,
    err_kind: ErrKind = .none,
    percent_apple: bool = true,
    notation: Decimal.Notation = .auto,
    decimals: ?u8 = null,
    grouping: bool = true,
    dec_sep: u8 = '.',
    grp_sep: u8 = ',',
    /// When true the next digit starts a brand new entry.
    fresh: bool = true,

    pub fn press(self: *Engine, k: Key) void {
        switch (k) {
            .digit => |d| self.digit(d),
            .dot => self.dot(),
            .op => |o| self.setOp(o),
            .clear => self.clear(),
            .backspace => self.backspace(),
            .eq => self.evaluate(),
            .neg => self.negate(),
            .percent => self.percent(),
        }
    }

    /// Current on-screen text.
    pub fn text(self: *const Engine) []const u8 {
        if (self.err) return errMessage(self.err_kind);
        if (self.len == 0) return "0";
        return self.buf[0..self.len];
    }

    pub fn setErr(self: *Engine, k: ErrKind) void {
        self.err = k != .none;
        self.err_kind = k;
    }

    /// Overwrite the entry with a Decimal value (parser results, §8.1).
    pub fn setEntry(self: *Engine, v: Decimal) void {
        self.setDisplay(v);
    }

    /// Overwrite the entry from an f64 (scientific function results).
    pub fn setEntryFloat(self: *Engine, v: f64) void {
        self.setDisplay(Decimal.fromFloat(v));
    }

    pub fn accText(self: *const Engine, buf: []u8) []const u8 {
        return self.acc.formatOpts(buf, self.fmtOpts());
    }

    fn fmtOpts(self: *const Engine) Decimal.FmtOpts {
        return .{ .notation = self.notation, .decimals = self.decimals, .grouping = self.grouping, .dec_sep = self.dec_sep, .grp_sep = self.grp_sep };
    }

    fn digit(self: *Engine, d: u8) void {
        if (self.err) self.clear();
        if (self.fresh) {
            self.len = 0;
            self.fresh = false;
        }
        if (self.len == 0) {
            self.buf[0] = '0' + d;
            self.len = 1;
            return;
        }
        if (self.len >= max_len) return;
        self.buf[self.len] = '0' + d;
        self.len += 1;
    }

    fn dot(self: *Engine) void {
        if (self.err) self.clear();
        if (self.fresh) {
            self.len = 0;
            self.fresh = false;
        }
        if (self.len == 0) {
            self.buf[0] = '0';
            self.buf[1] = '.';
            self.len = 2;
            return;
        }
        if (std.mem.indexOfScalar(u8, self.buf[0..self.len], '.') != null) return;
        if (self.len >= max_len) return;
        self.buf[self.len] = '.';
        self.len += 1;
    }

    fn setOp(self: *Engine, o: Op) void {
        if (self.err) return;
        if (self.pending) |p| {
            const rhs = self.entryValue();
            if (p == .div and rhs.isZero()) {
                self.setErr(.div_zero);
                self.fresh = true;
                return;
            }
            const r = apply(p, self.acc, rhs);
            self.acc = r;
            self.setDisplay(r);
        } else {
            self.acc = self.entryValue();
        }
        self.pending = o;
        self.fresh = true;
    }

    fn evaluate(self: *Engine) void {
        if (self.err) return;
        if (self.pending) |p| {
            const rhs = self.entryValue();
            if (p == .div and rhs.isZero()) {
                self.setErr(.div_zero);
                self.fresh = true;
                return;
            }
            const r = apply(p, self.acc, rhs);
            self.acc = r;
            self.setDisplay(r);
            self.pending = null;
            self.fresh = true;
        }
    }

    fn backspace(self: *Engine) void {
        if (self.err or self.fresh) {
            self.clear();
            return;
        }
        if (self.len > 0) self.len -= 1;
    }

    fn clear(self: *Engine) void {
        self.len = 0;
        self.acc = .{};
        self.pending = null;
        self.setErr(.none);
        self.fresh = true;
    }

    fn negate(self: *Engine) void {
        if (self.err) {
            self.clear();
            return;
        }
        if (self.fresh) {
            self.len = 0;
            self.fresh = false;
        }
        if (self.len == 0) {
            self.buf[0] = '0';
            self.len = 1;
        }
        if (self.buf[0] == '-') {
            std.mem.copyForwards(u8, self.buf[0 .. self.len - 1], self.buf[1..self.len]);
            self.len -= 1;
        } else {
            if (self.len >= max_len) return;
            std.mem.copyBackwards(u8, self.buf[1 .. self.len + 1], self.buf[0..self.len]);
            self.buf[0] = '-';
            self.len += 1;
        }
    }

    fn percent(self: *Engine) void {
        if (self.err) return;
        const x = self.entryValue();
        const hundredths: Decimal = if (x.sig == 0) .{} else .{ .neg = x.neg, .sig = x.sig, .exp = x.exp - 2 };
        const v: Decimal = blk: {
            if (self.pending) |p| {
                if (self.percent_apple) {
                    break :blk switch (p) {
                        .add, .sub => self.acc.mul(hundredths),
                        .mul, .div => hundredths,
                    };
                }
            }
            break :blk hundredths;
        };
        self.setDisplay(v);
        self.fresh = false;
    }

    fn entryValue(self: *const Engine) Decimal {
        if (self.len == 0) return .{};
        return Decimal.parse(self.buf[0..self.len]) orelse .{};
    }

    fn setDisplay(self: *Engine, v: Decimal) void {
        var tmp: [64]u8 = undefined;
        const s = v.formatOpts(&tmp, self.fmtOpts());
        self.len = @min(s.len, max_len);
        @memcpy(self.buf[0..self.len], s[0..self.len]);
    }
};

fn apply(op: Op, a: Decimal, b: Decimal) Decimal {
    return switch (op) {
        .add => a.add(b),
        .sub => a.sub(b),
        .mul => a.mul(b),
        .div => a.div(b), // zero divisor checked by callers (div_zero error)
    };
}

/// Round to `sig` significant decimal digits (display formatting, §8.10).
fn roundSig(v: f64, sig: u32) f64 {
    if (v == 0 or !std.math.isFinite(v)) return v;
    const mag = @floor(@log10(@abs(v)));
    if (mag > 300 or mag < -300) return v;
    const scale = std.math.pow(f64, 10.0, @as(f64, @floatFromInt(sig)) - 1.0 - mag);
    return @round(v * scale) / scale;
}

fn trimMantissaZeros(s: []const u8) []const u8 {
    const ei = std.mem.indexOfScalar(u8, s, 'e') orelse return s;
    var end = ei;
    while (end > 0 and s[end - 1] == '0') end -= 1;
    if (end > 0 and s[end - 1] == '.') end -= 1;
    const mut = @constCast(s);
    @memmove(mut[end..], s[ei..]);
    return mut[0 .. end + (s.len - ei)];
}

/// Format a value for the display (§8.10): up to 15 significant digits,
/// scientific notation when the decimal exponent is below -7 or above 15.
pub fn fmtValue(buf: []u8, v: f64) []const u8 {
    if (!std.math.isFinite(v)) return "Error";
    const a = @abs(v);
    const r = roundSig(v, 15);
    if (a != 0 and (a >= 1e16 or a < 1e-7)) {
        const s = std.fmt.bufPrint(buf, "{e:.14}", .{r}) catch return "Error";
        return trimMantissaZeros(s);
    }
    return std.fmt.bufPrint(buf, "{d}", .{r}) catch "Error";
}

test "engine: basic chained arithmetic left to right" {
    var e = Engine{};
    e.press(.{ .digit = 2 });
    e.press(.{ .op = .add });
    e.press(.{ .digit = 3 });
    e.press(.eq);
    try std.testing.expectEqualStrings("5", e.text());

    e.press(.{ .op = .mul });
    e.press(.{ .digit = 4 });
    e.press(.eq);
    try std.testing.expectEqualStrings("20", e.text());
}

test "engine: division by zero is an error" {
    var e = Engine{};
    e.press(.{ .digit = 1 });
    e.press(.{ .op = .div });
    e.press(.{ .digit = 0 });
    e.press(.eq);
    try std.testing.expectEqualStrings("Divide by zero", e.text());
}

test "engine: decimal entry and negate" {
    var e = Engine{};
    e.press(.{ .digit = 1 });
    e.press(.dot);
    e.press(.{ .digit = 5 });
    try std.testing.expectEqualStrings("1.5", e.text());
    e.press(.neg);
    try std.testing.expectEqualStrings("-1.5", e.text());
    e.press(.neg);
    try std.testing.expectEqualStrings("1.5", e.text());
}

test "engine: percent of accumulator" {
    var e = Engine{};
    e.press(.{ .digit = 2 });
    e.press(.{ .digit = 0 });
    e.press(.{ .op = .add });
    e.press(.{ .digit = 1 });
    e.press(.{ .digit = 0 });
    e.press(.percent);
    try std.testing.expectEqualStrings("2", e.text()); // 20 + 10% -> 20 + 2
    e.press(.eq);
    try std.testing.expectEqualStrings("22", e.text());
}
