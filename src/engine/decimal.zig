//! 34-digit decimal arithmetic (spec §8.1): sign + u128 significand +
//! base-10 exponent. Used for Basic mode and for Advanced expressions
//! containing only `+ - x / % ^(integer)` and parentheses, so `0.1+0.2`
//! is exactly `0.3` and percent/currency math is exact. Operations round
//! to 34 significant digits, half-even (§8.10).

const std = @import("std");

pub const Decimal = struct {
    neg: bool = false,
    sig: u128 = 0,
    exp: i32 = 0,

    pub const zero: Decimal = .{};

    pub fn isZero(self: Decimal) bool {
        return self.sig == 0;
    }

    pub fn negated(self: Decimal) Decimal {
        if (self.sig == 0) return self;
        return .{ .neg = !self.neg, .sig = self.sig, .exp = self.exp };
    }

    pub fn parse(text: []const u8) ?Decimal {
        var i: usize = 0;
        var neg = false;
        if (i < text.len and (text[i] == '-' or text[i] == '+')) {
            neg = text[i] == '-';
            i += 1;
        }
        var sig: u128 = 0;
        var sig_digits: usize = 0;
        var exp: i32 = 0;
        var seen_dot = false;
        var started = false;
        var dropped = false;
        var round_digit: u8 = 0;
        var sticky = false;
        var any_digit = false;
        while (i < text.len) : (i += 1) {
            const c = text[i];
            if (c == 'e' or c == 'E') break;
            if (c == '.') {
                if (seen_dot) return null;
                seen_dot = true;
                continue;
            }
            if (c < '0' or c > '9') return null;
            any_digit = true;
            const d: u128 = c - '0';
            if (!started and d == 0) {
                if (seen_dot) exp -= 1;
                continue;
            }
            started = true;
            if (!dropped and sig_digits < 34) {
                sig = sig * 10 + d;
                sig_digits += 1;
                if (seen_dot) exp -= 1;
            } else {
                if (!dropped) {
                    dropped = true;
                    round_digit = @intCast(d);
                } else if (d != 0) {
                    sticky = true;
                }
                if (!seen_dot) exp += 1;
            }
        }
        if (!any_digit) return null;
        if (dropped and (round_digit > 5 or (round_digit == 5 and (sticky or sig % 2 == 1)))) {
            sig += 1;
        }
        if (i < text.len and (text[i] == 'e' or text[i] == 'E')) {
            i += 1;
            var eneg = false;
            if (i < text.len and (text[i] == '+' or text[i] == '-')) {
                eneg = text[i] == '-';
                i += 1;
            }
            if (i >= text.len) return null;
            var e: i32 = 0;
            var any_e = false;
            while (i < text.len) : (i += 1) {
                if (text[i] < '0' or text[i] > '9') return null;
                any_e = true;
                e = e * 10 + @as(i32, text[i] - '0');
                if (e > 100000) return null;
            }
            if (!any_e) return null;
            exp += if (eneg) -e else e;
        }
        if (i != text.len) return null;
        return normalize(sig, exp, neg);
    }

    pub fn fromInt(v: i128) Decimal {
        if (v == 0) return zero;
        const mag: u128 = if (v < 0) @intCast(-v) else @intCast(v);
        return normalize(mag, 0, v < 0);
    }

    pub fn fromFloat(v: f64) Decimal {
        if (!std.math.isFinite(v) or v == 0) return zero;
        var buf: [64]u8 = undefined;
        const s = std.fmt.bufPrint(&buf, "{e}", .{v}) catch return zero;
        return parse(s) orelse zero;
    }

    pub fn toFloat(self: Decimal) f64 {
        if (self.sig == 0) return 0;
        var buf: [64]u8 = undefined;
        const s = self.format(&buf);
        return std.fmt.parseFloat(f64, s) catch (if (self.neg) -std.math.inf(f64) else std.math.inf(f64));
    }

    /// If integral and within i64 range, return it (pow/factorial checks).
    pub fn toInt64(self: Decimal) ?i64 {
        if (self.sig == 0) return 0;
        var sig = self.sig;
        var e = self.exp;
        while (e < 0) {
            if (sig % 10 != 0) return null;
            sig /= 10;
            e += 1;
        }
        while (e > 18) return null;
        if (digitCount(sig) + @as(usize, @intCast(e)) > 19) return null;
        var v: u128 = sig;
        var k: i32 = 0;
        while (k < e) : (k += 1) v *= 10;
        if (v > 9223372036854775807) return null;
        return if (self.neg) -@as(i64, @intCast(v)) else @intCast(v);
    }

    pub fn cmp(self: Decimal, other: Decimal) std.math.Order {
        if (self.neg != other.neg) return if (self.neg) .lt else .gt;
        const m = cmpMag(self, other);
        return if (self.neg) m.invert() else m;
    }

    fn cmpMag(a: Decimal, b: Decimal) std.math.Order {
        if (a.sig == 0 and b.sig == 0) return .eq;
        if (a.sig == 0) return .lt;
        if (b.sig == 0) return .gt;
        const da: i32 = @intCast(digitCount(a.sig));
        const db: i32 = @intCast(digitCount(b.sig));
        const ea = a.exp + da;
        const eb = b.exp + db;
        if (ea != eb) return std.math.order(ea, eb);
        // Same magnitude range: align digit counts and compare significands.
        var sa = a.sig;
        var sb = b.sig;
        if (da < db) {
            sa *= pow10u(@intCast(db - da));
        } else if (db < da) {
            sb *= pow10u(@intCast(da - db));
        }
        return std.math.order(sa, sb);
    }

    pub fn add(a: Decimal, b: Decimal) Decimal {
        return addImpl(a, b, false);
    }

    pub fn sub(a: Decimal, b: Decimal) Decimal {
        return addImpl(a, b, true);
    }

    fn addImpl(a: Decimal, b_in: Decimal, subtract: bool) Decimal {
        const b = if (subtract) b_in.negated() else b_in;
        if (a.sig == 0) return b;
        if (b.sig == 0) return a;
        if (a.neg == b.neg) {
            const m = addMag(a, b);
            return .{ .neg = a.neg, .sig = m.sig, .exp = m.exp };
        }
        return switch (cmpMag(a, b)) {
            .gt => blk: {
                const m = subMag(a, b);
                break :blk .{ .neg = a.neg, .sig = m.sig, .exp = m.exp };
            },
            .lt => blk: {
                const m = subMag(b, a);
                break :blk .{ .neg = b.neg, .sig = m.sig, .exp = m.exp };
            },
            .eq => zero,
        };
    }

    pub fn mul(a: Decimal, b: Decimal) Decimal {
        if (a.sig == 0 or b.sig == 0) return zero;
        var da: [40]u8 = undefined;
        var db: [40]u8 = undefined;
        const na = digitsLE(a.sig, &da);
        const nb = digitsLE(b.sig, &db);
        const n = na + nb;
        var out: [max_frame_digits]u32 = undefined;
        @memset(out[0 .. n + 2], 0);
        for (da[0..na], 0..) |x, i| {
            if (x == 0) continue;
            for (db[0..nb], 0..) |y, j| {
                out[i + j] += @as(u32, x) * @as(u32, y);
            }
        }
        for (0..n) |i| {
            out[i + 1] += out[i] / 10;
            out[i] %= 10;
        }
        return fromDigitsLE(out[0 .. n + 2], a.exp + b.exp, a.neg != b.neg);
    }

    pub fn mulInt(a: Decimal, m: u64) Decimal {
        if (m == 0 or a.sig == 0) return zero;
        return mul(a, fromInt(@intCast(m)));
    }

    pub fn div(a: Decimal, b: Decimal) Decimal {
        // b != 0 precondition (callers check, mapping to div_zero errors).
        // Long division one dividend digit at a time: rem < b.sig before
        // each step, so every quotient digit is 0..9 and q (≤36 digits)
        // and rem (< 10·b.sig + 9) can never overflow u128. (A chunked
        // first step overflowed for large quotients, e.g. 10^30 / 3.)
        if (a.sig == 0) return zero;
        const total_digits: usize = 36;
        const da = digitCount(a.sig);
        var dbuf: [40]u8 = undefined;
        {
            var t = a.sig;
            var i = da;
            while (i > 0) {
                i -= 1;
                dbuf[i] = @intCast(t % 10);
                t /= 10;
            }
        }
        var rem: u128 = 0;
        var q: u128 = 0;
        var qexp: i32 = a.exp - b.exp;
        var sig_digits: usize = 0; // significant digits emitted into q
        var started = false;
        // Integer phase: one emitted digit per dividend digit.
        for (dbuf[0..da]) |d| {
            rem = rem * 10 + d;
            const dig = rem / b.sig;
            rem %= b.sig;
            if (!started and dig == 0) continue;
            started = true;
            q = q * 10 + dig;
            sig_digits += 1;
        }
        // Fractional phase: emit until 36 significant digits or exact.
        while (rem != 0 and sig_digits < total_digits) {
            rem *= 10;
            const dig = rem / b.sig;
            rem %= b.sig;
            qexp -= 1;
            if (!started and dig == 0) continue;
            started = true;
            q = q * 10 + dig;
            sig_digits += 1;
        }
        const neg = a.neg != b.neg;
        // Round down to 34 significant digits, half-even. An exact quotient
        // longer than 34 digits still needs rounding; a nonzero remainder
        // past the dropped digits makes an exact tie round up.
        if (sig_digits > 34) {
            const drop: usize = sig_digits - 34;
            const divisor = pow10u(drop);
            const dropped_val = q % divisor;
            q /= divisor;
            qexp += @intCast(drop);
            const half = divisor / 2;
            if (dropped_val > half or (dropped_val == half and (rem != 0 or q % 2 == 1))) q += 1;
        }
        return normalize(q, qexp, neg);
    }

    pub fn powInt(a: Decimal, n: i32) Decimal {
        if (n == 0) return fromInt(1);
        std.debug.assert(!(a.sig == 0 and n < 0)); // callers map 0^negative to div_zero
        if (a.sig == 0) return zero;
        var e: u32 = @intCast(@abs(@as(i64, n)));
        var base = a;
        var result = fromInt(1);
        while (e > 0) {
            if (e & 1 == 1) result = mul(result, base);
            e >>= 1;
            if (e > 0) base = mul(base, base);
        }
        if (n < 0) return div(fromInt(1), result);
        return result;
    }

    pub fn factorial(n: u64) Decimal {
        var r = fromInt(1);
        var i: u64 = 2;
        while (i <= n) : (i += 1) r = r.mulInt(i);
        return r;
    }

    pub const Notation = enum { auto, fixed, scientific, engineering };

    pub const FmtOpts = struct {
        notation: Notation = .auto,
        decimals: ?u8 = null,
        grouping: bool = false,
        dec_sep: u8 = '.',
        grp_sep: u8 = ',',
    };

    pub fn format(self: Decimal, buf: []u8) []const u8 {
        return self.formatOpts(buf, .{});
    }

    fn roundToPlaces(d: Decimal, places: u8) Decimal {
        if (d.sig == 0) return d;
        const target: i32 = -@as(i32, places);
        if (d.exp >= target) return d;
        const drop: usize = @intCast(target - d.exp);
        if (drop >= 39) return .{};
        const divisor = pow10u(drop);
        var q = d.sig / divisor;
        const r = d.sig % divisor;
        if (r * 2 >= divisor) q += 1; // half-up for display (§8.10)
        return normalize(q, target, d.neg);
    }

    /// §8.10 formatting with notation / decimal places / grouping options.
    pub fn formatOpts(self: Decimal, buf: []u8, opts: FmtOpts) []const u8 {
        // Render into a generously-sized local buffer first, then copy out
        // bounded by the caller's buffer: no caller size is trusted.
        var tmp: [256]u8 = undefined;
        const s = self.formatOptsInner(&tmp, opts);
        const n = @min(s.len, buf.len);
        @memcpy(buf[0..n], s[0..n]);
        return buf[0..n];
    }

    fn formatOptsInner(self: Decimal, buf: []u8, opts: FmtOpts) []const u8 {
        std.debug.assert(buf.len >= 48); // formatted output is bounded by construction
        const d = if (opts.decimals) |dec| roundToPlaces(self, dec) else self;
        if (d.sig == 0) {
            if (opts.decimals) |dec| {
                if (dec == 0) return bufPrintZ(buf, "0");
                var n: usize = 0;
                buf[n] = '0';
                n += 1;
                buf[n] = opts.dec_sep;
                n += 1;
                var i: u8 = 0;
                while (i < dec) : (i += 1) {
                    buf[n] = '0';
                    n += 1;
                }
                return buf[0..n];
            }
            return bufPrintZ(buf, "0");
        }
        var digits: [40]u8 = undefined;
        const nd = digitCount(d.sig);
        var tmp_sig = d.sig;
        var k: usize = nd;
        while (k > 0) {
            k -= 1;
            digits[k] = @intCast('0' + tmp_sig % 10);
            tmp_sig /= 10;
        }
        const dec_exp: i64 = @as(i64, @intCast(nd)) - 1 + @as(i64, d.exp);
        var effective: Notation = switch (opts.notation) {
            .auto => if (dec_exp < -7 or dec_exp > 15) .scientific else .fixed,
            else => opts.notation,
        };
        var plain: [128]u8 = undefined;
        if (effective == .fixed) {
            // An explicit fixed-notation request for an astronomically large
            // or tiny magnitude can exceed the local buffer; fall back to
            // scientific rather than overflow or return a truncated number.
            const sign_len: i64 = if (d.neg) 1 else 0;
            const fixed_len: i64 = if (d.exp >= 0)
                sign_len + @as(i64, @intCast(nd)) + @as(i64, d.exp)
            else blk: {
                const point_pos: i64 = @as(i64, @intCast(nd)) + @as(i64, d.exp);
                break :blk if (point_pos > 0)
                    sign_len + @as(i64, @intCast(nd)) + 1
                else
                    sign_len + 2 - @as(i64, d.exp);
            };
            if (fixed_len > plain.len) effective = .scientific;
        }
        var pn: usize = 0;
        if (d.neg) {
            plain[pn] = '-';
            pn += 1;
        }
        switch (effective) {
            .scientific, .engineering => {
                const exp3: i64 = if (effective == .engineering) @divFloor(dec_exp, 3) * 3 else dec_exp;
                // Engineering keeps 1–3 digits before the decimal point.
                const int_digits: usize = if (effective == .engineering) @intCast(dec_exp - exp3 + 1) else 1;
                var di: usize = 0;
                while (di < int_digits) : (di += 1) {
                    plain[pn] = if (di < nd) digits[di] else '0';
                    pn += 1;
                }
                if (nd > int_digits) {
                    plain[pn] = '.';
                    pn += 1;
                    var i: usize = int_digits;
                    while (i < nd) : (i += 1) {
                        plain[pn] = digits[i];
                        pn += 1;
                    }
                }
                plain[pn] = 'e';
                pn += 1;
                if (exp3 < 0) {
                    plain[pn] = '-';
                    pn += 1;
                }
                var e: u64 = @intCast(@abs(exp3));
                var etmp: [16]u8 = undefined;
                var en: usize = 0;
                while (true) {
                    etmp[en] = @intCast('0' + e % 10);
                    en += 1;
                    e /= 10;
                    if (e == 0) break;
                }
                while (en > 0) {
                    en -= 1;
                    plain[pn] = etmp[en];
                    pn += 1;
                }
            },
            .fixed, .auto => {
                if (d.exp >= 0) {
                    @memcpy(plain[pn .. pn + nd], digits[0..nd]);
                    pn += nd;
                    const zcount: usize = @intCast(d.exp);
                    @memset(plain[pn .. pn + zcount], '0');
                    pn += zcount;
                } else {
                    const point_pos: i64 = @as(i64, @intCast(nd)) + d.exp;
                    if (point_pos > 0) {
                        const ip: usize = @intCast(point_pos);
                        @memcpy(plain[pn .. pn + ip], digits[0..ip]);
                        pn += ip;
                        plain[pn] = '.';
                        pn += 1;
                        @memcpy(plain[pn .. pn + (nd - ip)], digits[ip..nd]);
                        pn += nd - ip;
                    } else {
                        plain[pn] = '0';
                        pn += 1;
                        plain[pn] = '.';
                        pn += 1;
                        const zcount: usize = @intCast(-point_pos);
                        @memset(plain[pn .. pn + zcount], '0');
                        pn += zcount;
                        @memcpy(plain[pn .. pn + nd], digits[0..nd]);
                        pn += nd;
                    }
                }
            },
        }
        const plain_s = plain[0..pn];
        // Grouping + decimal-place padding transform into the caller's buf.
        var n: usize = 0;
        var i: usize = 0;
        var neg_sign = false;
        if (pn > 0 and plain_s[0] == '-') {
            neg_sign = true;
            i = 1;
        }
        if (neg_sign) {
            buf[n] = '-';
            n += 1;
        }
        const dot_pos = std.mem.indexOfScalar(u8, plain_s, '.') orelse plain_s.len;
        const int_len = dot_pos - i;
        var j: usize = 0;
        while (j < int_len) : (j += 1) {
            if (opts.grouping and effective == .fixed and j > 0 and (int_len - j) % 3 == 0) {
                buf[n] = opts.grp_sep;
                n += 1;
            }
            buf[n] = plain_s[i + j];
            n += 1;
        }
        var frac_digits: usize = 0;
        if (dot_pos < plain_s.len) {
            const frac_len = plain_s.len - dot_pos - 1;
            frac_digits = frac_len;
            buf[n] = opts.dec_sep;
            n += 1;
            @memcpy(buf[n .. n + frac_len], plain_s[dot_pos + 1 ..]);
            n += frac_len;
        }
        if (effective == .fixed) {
            if (opts.decimals) |dec| {
                if (frac_digits == 0 and dec > 0) {
                    buf[n] = opts.dec_sep;
                    n += 1;
                }
                while (frac_digits < dec) : (frac_digits += 1) {
                    buf[n] = '0';
                    n += 1;
                }
            }
        }
        return buf[0..n];
    }
};

fn bufPrintZ(buf: []u8, s: []const u8) []const u8 {
    @memcpy(buf[0..s.len], s);
    return buf[0..s.len];
}

fn digitCount(sig: u128) usize {
    if (sig == 0) return 1;
    var n: usize = 1;
    var s = sig;
    while (s >= 10_000) {
        s /= 10_000;
        n += 4;
    }
    while (s >= 10) {
        s /= 10;
        n += 1;
    }
    return n;
}

const pow10_table: [39]u128 = blk: {
    var t: [39]u128 = undefined;
    t[0] = 1;
    for (1..t.len) |i| t[i] = t[i - 1] * 10;
    break :blk t;
};

fn pow10u(n: usize) u128 {
    std.debug.assert(n < pow10_table.len);
    return pow10_table[n];
}

fn normalize(sig_in: u128, exp_in: i32, neg: bool) Decimal {
    if (sig_in == 0) return .{};
    var sig = sig_in;
    var exp = exp_in;
    while (sig % 10 == 0) {
        sig /= 10;
        exp += 1;
    }
    return .{ .neg = neg, .sig = sig, .exp = exp };
}

fn digitsLE(sig: u128, out: *[40]u8) usize {
    if (sig == 0) {
        out[0] = 0;
        return 1;
    }
    var s = sig;
    var n: usize = 0;
    while (s > 0) {
        out[n] = @intCast(s % 10);
        s /= 10;
        n += 1;
    }
    return n;
}

/// Build a rounded Decimal from mutable little-endian result digits (base
/// exp). `arr` must have one spare cell above the highest possible nonzero
/// digit so a rounding carry can be stored. Trims trailing zeros in place.
fn fromDigitsLE(arr: []u32, base_exp: i32, neg: bool) Decimal {
    var top: usize = arr.len;
    while (top > 0 and arr[top - 1] == 0) top -= 1;
    if (top == 0) return .{};
    const total = top;
    var exp = base_exp;
    var lo: usize = 0;
    if (total > 34) {
        const drop = total - 34;
        const round_digit = arr[drop - 1];
        var sticky = false;
        for (arr[0 .. drop - 1]) |d| {
            if (d != 0) sticky = true;
        }
        const round_up = round_digit > 5 or (round_digit == 5 and (sticky or arr[drop] % 2 == 1));
        lo = drop;
        exp += @intCast(drop);
        if (round_up) {
            // Increment kept digits from least significant upward.
            var i = lo;
            while (true) {
                if (i >= top) {
                    std.debug.assert(i < arr.len);
                    arr[i] = 1;
                    top = i + 1;
                    break;
                }
                arr[i] += 1;
                if (arr[i] < 10) break;
                arr[i] = 0;
                i += 1;
            }
        }
    }
    var sig: u128 = 0;
    var i: usize = top;
    while (i > lo) {
        i -= 1;
        sig = sig * 10 + arr[i];
    }
    return normalize(sig, exp, neg);
}

/// True when the smaller operand's leading digit is too far below the
/// larger's to affect a 34-digit rounded result (not even rounding).
fn dominatedMagnitude(a: Decimal, b: Decimal) bool {
    const ta = a.exp + @as(i32, @intCast(digitCount(a.sig))) - 1;
    const tb = b.exp + @as(i32, @intCast(digitCount(b.sig))) - 1;
    return @max(ta, tb) - @min(ta, tb) > 34;
}

const max_frame_digits: usize = 72;

fn addMag(a: Decimal, b: Decimal) Decimal {
    if (dominatedMagnitude(a, b)) {
        // Far smaller magnitude cannot change the 34-digit result.
        return if (Decimal.cmpMag(a, b) == .gt) normalize(a.sig, a.exp, false) else normalize(b.sig, b.exp, false);
    }
    const base = @min(a.exp, b.exp);
    const oa: usize = @intCast(a.exp - base);
    const ob: usize = @intCast(b.exp - base);
    const na = digitCount(a.sig);
    const nb = digitCount(b.sig);
    const n = @max(oa + na, ob + nb);
    var out: [max_frame_digits]u32 = @splat(0);
    // Shift into a shared little-endian frame based at `base`.
    var sa = a.sig;
    var i: usize = 0;
    while (sa > 0) : (i += 1) {
        out[oa + i] = @intCast(sa % 10);
        sa /= 10;
    }
    var sb = b.sig;
    var j: usize = 0;
    while (sb > 0) : (j += 1) {
        out[ob + j] += @intCast(sb % 10);
        sb /= 10;
    }
    var k: usize = 0;
    while (k < n) : (k += 1) {
        const v = out[k];
        out[k + 1] += v / 10;
        out[k] = v % 10;
    }
    return fromDigitsLE(out[0 .. n + 2], base, false);
}

fn subMag(a: Decimal, b: Decimal) Decimal {
    // |a| >= |b| guaranteed by caller.
    if (dominatedMagnitude(a, b)) return normalize(a.sig, a.exp, false);
    const base = @min(a.exp, b.exp);
    const oa: usize = @intCast(a.exp - base);
    const ob: usize = @intCast(b.exp - base);
    const na = digitCount(a.sig);
    const nb = digitCount(b.sig);
    const n = @max(oa + na, ob + nb);
    var out: [max_frame_digits]u32 = @splat(0);
    var sa = a.sig;
    var i: usize = 0;
    while (sa > 0) : (i += 1) {
        out[oa + i] = @intCast(sa % 10);
        sa /= 10;
    }
    var sb = b.sig;
    var j: usize = 0;
    var borrow: u32 = 0;
    while (sb > 0 or borrow != 0) : (j += 1) {
        const d: u32 = if (sb > 0) blk: {
            const dg: u32 = @intCast(sb % 10);
            sb /= 10;
            break :blk dg;
        } else 0;
        const pos = ob + j;
        const sub = d + borrow;
        if (out[pos] >= sub) {
            out[pos] -= sub;
            borrow = 0;
        } else {
            out[pos] = out[pos] + 10 - sub;
            borrow = 1;
        }
    }
    return fromDigitsLE(out[0 .. n + 2], base, false);
}

test "decimal: exact small arithmetic" {
    const t = std.testing;
    const a = Decimal.parse("0.1").?;
    const b = Decimal.parse("0.2").?;
    var buf: [64]u8 = undefined;
    try t.expectEqualStrings("0.3", a.add(b).format(&buf));
    try t.expectEqualStrings("0.02", a.mul(b).format(&buf));
    try t.expectEqualStrings("0.5", Decimal.parse("1").?.div(Decimal.parse("2").?).format(&buf));
    try t.expectEqualStrings("-0.1", a.sub(b).format(&buf));
    // 1/3 to 34 digits, half-even (35th digit 3 -> rounds down)
    try t.expectEqualStrings("0.3333333333333333333333333333333333", Decimal.parse("1").?.div(Decimal.parse("3").?).format(&buf));
}

test "decimal: rounding, carries and tiny tails" {
    const t = std.testing;
    const D = Decimal.parse;
    const eq = std.math.Order.eq;
    var buf: [128]u8 = undefined;
    // Exact quotient longer than 34 digits still gets rounded (half-even).
    try t.expectEqual(eq, D("704649940864667856.267960436854225").?.div(D("-4e-30").?).cmp(D("-1.761624852161669640669901092135562e47").?));
    // A small addend within the rounding window must not be dropped.
    try t.expectEqualStrings("5000.000000000000000000000000000007", D("5e3").?.add(D("7.4595841539844543597749327372e-30").?).format(&buf));
    try t.expectEqualStrings("4999.999999999999999999999999999993", D("5e3").?.sub(D("7.4595841539844543597749327372e-30").?).format(&buf));
    // Addition carry can add a 35th digit before rounding.
    try t.expectEqualStrings("1832.884604837327413053483581701855", D("847.8846048373274130534835817018552").?.sub(D("-985").?).format(&buf));
    try t.expectEqual(eq, D("9999999999999999999999999999999999").?.add(D("1").?).cmp(D("1e34").?));
    // Values far beyond the rounding window leave the dominant operand.
    try t.expectEqual(eq, D("1e30").?.add(D("-1e-300").?).cmp(D("1e30").?));
    try t.expectEqual(eq, D("1e30").?.sub(D("1e-300").?).cmp(D("1e30").?));
    // Multiplication carry and 34x34-digit rounding.
    try t.expectEqual(eq, D("9999999999999999999999999999999999").?.mul(D("9999999999999999999999999999999999").?).cmp(D("9.999999999999999999999999999999998e67").?));
}

test "decimal: parse, format, exponents" {
    const t = std.testing;
    var buf: [64]u8 = undefined;
    try t.expectEqualStrings("1200", Decimal.parse("1.2e3").?.format(&buf));
    try t.expectEqualStrings("1e16", Decimal.parse("1e16").?.format(&buf)); // dec_exp 16 > 15 -> scientific
    try t.expectEqualStrings("0.0000001", Decimal.parse("1e-7").?.format(&buf));
    try t.expectEqualStrings("1.5e16", Decimal.parse("1.5e16").?.format(&buf));
    try t.expectEqual(Decimal.fromFloat(0.5), Decimal.parse("0.5").?);
    // Invalid inputs are rejected rather than coerced.
    try t.expect(Decimal.parse("") == null);
    try t.expect(Decimal.parse(".") == null);
    try t.expect(Decimal.parse("1e") == null);
    try t.expect(Decimal.parse("1e+") == null);
    try t.expect(Decimal.parse("1.2.3") == null);
    try t.expect(Decimal.parse("12a") == null);
    try t.expect(Decimal.parse(" 1") == null);
    // Scientific formatting from parsed extremes.
    try t.expectEqualStrings("1e100000", Decimal.parse("1e100000").?.format(&buf));
    try t.expectEqualStrings("1e-100000", Decimal.parse("1e-100000").?.format(&buf));
    // Rounding on parse (35th digit, half-even).
    try t.expectEqual(Decimal.parse("1.2345678901234567890123456789012345").?, Decimal.parse("1.234567890123456789012345678901234").?);
    try t.expectEqualStrings("1.234567890123456789012345678901235", Decimal.parse("1.2345678901234567890123456789012350").?.format(&buf));
    try t.expectEqualStrings("1.234567890123456789012345678901235", Decimal.parse("1.2345678901234567890123456789012351").?.format(&buf));
    // A 35-digit integer whose rounding carries into a new decade.
    try t.expectEqualStrings("1e35", Decimal.parse("99999999999999999999999999999999995").?.format(&buf));
}

test "decimal: formatting options and bounds" {
    const t = std.testing;
    const D = Decimal.parse;
    var buf: [128]u8 = undefined;
    try t.expectEqualStrings("1,234,567.89", D("1234567.891").?.formatOpts(&buf, .{ .decimals = 2, .grouping = true }));
    try t.expectEqualStrings("1.234.567,89", D("1234567.891").?.formatOpts(&buf, .{ .decimals = 2, .grouping = true, .dec_sep = ',', .grp_sep = '.' }));
    try t.expectEqualStrings("1.235", D("1.2345").?.formatOpts(&buf, .{ .decimals = 3 }));
    try t.expectEqualStrings("1.234", D("1.2344").?.formatOpts(&buf, .{ .decimals = 3 }));
    try t.expectEqualStrings("0.00", D("-0.0001").?.formatOpts(&buf, .{ .decimals = 2 }));
    try t.expectEqualStrings("7.00", D("7").?.formatOpts(&buf, .{ .decimals = 2 }));
    try t.expectEqualStrings("1.5", D("1.5000").?.formatOpts(&buf, .{}));
    try t.expectEqualStrings("1.2345e6", D("1234500").?.formatOpts(&buf, .{ .notation = .scientific }));
    try t.expectEqualStrings("12.345e6", D("12345000").?.formatOpts(&buf, .{ .notation = .engineering }));
    try t.expectEqualStrings("10e3", D("10000").?.formatOpts(&buf, .{ .notation = .engineering }));
    try t.expectEqualStrings("100e3", D("100000").?.formatOpts(&buf, .{ .notation = .engineering }));
    try t.expectEqualStrings("1.2345e-7", D("0.00000012345").?.formatOpts(&buf, .{ .notation = .scientific }));
    try t.expectEqualStrings("123.45e-9", D("0.00000012345").?.formatOpts(&buf, .{ .notation = .engineering }));
    // Explicit fixed notation on extreme exponents must not overflow the
    // internal buffer; it falls back to scientific.
    const huge = D("1e100000").?;
    const hs = huge.formatOpts(&buf, .{ .notation = .fixed });
    try t.expectEqualStrings("1e100000", hs);
    const tiny = D("1e-100000").?;
    const ts = tiny.formatOpts(&buf, .{ .notation = .fixed });
    try t.expectEqualStrings("1e-100000", ts);
    // Fixed fits up to the internal limit.
    const big = D("1e100").?;
    const bs = big.formatOpts(&buf, .{ .notation = .fixed });
    try t.expectEqual(@as(usize, 101), bs.len);
    try t.expect(bs[0] == '1' and bs[100] == '0' and bs[1] == '0');
    // Caller buffer truncation is bounded.
    var small: [4]u8 = undefined;
    try t.expectEqualStrings("123.", D("1234").?.formatOpts(&small, .{}));
}

fn decimalFromScaled(v: i128, scale: u32) Decimal {
    if (v == 0) return Decimal.zero;
    const neg = v < 0;
    const mag: u128 = @intCast(if (neg) -v else v);
    return normalize(mag, -@as(i32, @intCast(scale)), neg);
}

test "decimal: randomized exact arithmetic and division invariants" {
    const t = std.testing;
    const eq = std.math.Order.eq;
    var prng = std.Random.DefaultPrng.init(0x5eed_cafe);
    const rng = prng.random();
    const span: i64 = 1_000_000_000_000_000; // 16 digits max
    var i: usize = 0;
    while (i < 2000) : (i += 1) {
        const ia = rng.intRangeAtMost(i64, -span, span);
        const ib = rng.intRangeAtMost(i64, -span, span);
        const a = decimalFromScaled(ia, 2);
        const b = decimalFromScaled(ib, 2);
        try t.expectEqual(eq, a.add(b).cmp(decimalFromScaled(ia + ib, 2)));
        try t.expectEqual(eq, a.sub(b).cmp(decimalFromScaled(ia - ib, 2)));
        try t.expectEqual(eq, a.mul(b).cmp(decimalFromScaled(@as(i128, ia) * @as(i128, ib), 4)));
    }

    // Division: exact integer quotients, f64 agreement, and a 34-digit
    // relative-error bound verified against exact Decimal products.
    const limit = Decimal.parse("1e-32").?;
    i = 0;
    while (i < 1000) : (i += 1) {
        const k = rng.intRangeAtMost(i64, -1_000_000, 1_000_000);
        const d = rng.intRangeAtMost(i64, 1, 100_000) * (if (rng.intRangeLessThan(u2, 0, 2) == 0) @as(i64, 1) else -1);
        const n = k * d;
        const a = Decimal.fromInt(n);
        const b = Decimal.fromInt(d);
        const q = a.div(b);
        if (k == 0) {
            try t.expect(q.isZero());
        } else {
            try t.expectEqual(eq, q.cmp(Decimal.fromInt(k)));
        }
    }
    i = 0;
    while (i < 600) : (i += 1) {
        const sig_a: u128 = rng.intRangeAtMost(u128, 1, 9_999_999_999_999_999_999_999_999_999_999_999) + 1;
        const sig_b: u128 = rng.intRangeAtMost(u128, 1, 9_999_999_999_999_999_999_999_999_999_999_999) + 1;
        const a = normalize(sig_a, rng.intRangeAtMost(i32, -25, 25), rng.intRangeLessThan(u2, 0, 2) == 1);
        const b = normalize(sig_b, rng.intRangeAtMost(i32, -25, 25), rng.intRangeLessThan(u2, 0, 2) == 1);
        const q = a.div(b);
        try t.expect(q.sig != 0);
        try t.expect(digitCount(q.sig) <= 34);
        try t.expect(q.sig % 10 != 0);
        const af = a.toFloat();
        const bf = b.toFloat();
        const qf = q.toFloat();
        const want = af / bf;
        try t.expect(@abs(qf - want) <= @abs(want) * 1e-14);
        const residual = q.mul(b).sub(a);
        const bound = a.mul(limit);
        const abs_residual = if (residual.neg) residual.negated() else residual;
        try t.expect(abs_residual.cmp(bound) != .gt);
    }
}

test "decimal: formatting round-trips and pow/factorial bounds" {
    const t = std.testing;
    var prng = std.Random.DefaultPrng.init(0x1234_5678);
    const rng = prng.random();
    var buf: [128]u8 = undefined;
    var i: usize = 0;
    while (i < 1000) : (i += 1) {
        const sig: u128 = rng.intRangeAtMost(u128, 1, 9_999_999_999_999_999_999_999_999_999_999_999) + 1;
        const exp = rng.intRangeAtMost(i32, -30, 30);
        const neg = rng.intRangeLessThan(u2, 0, 2) == 1;
        const d = normalize(sig, exp, neg);
        const s = d.format(&buf);
        const back = Decimal.parse(s) orelse {
            std.debug.print("unparseable format '{s}' for sig={} exp={}\n", .{ s, sig, exp });
            return error.TestUnexpectedResult;
        };
        try t.expectEqual(std.math.Order.eq, d.cmp(back));
    }
    // Small integer powers are exact.
    i = 0;
    while (i < 100) : (i += 1) {
        const base = rng.intRangeAtMost(u32, 0, 20);
        const n = rng.intRangeAtMost(u32, 0, 10);
        var want: u64 = 1;
        var k: u32 = 0;
        while (k < n) : (k += 1) want *= base;
        try t.expectEqual(std.math.Order.eq, Decimal.fromInt(base).powInt(@intCast(n)).cmp(Decimal.fromInt(@intCast(want))));
    }
    try t.expectEqualStrings("0", Decimal.zero.powInt(-3).format(&buf));
    // Factorials: 20! exact and large factorials stay normalized.
    try t.expectEqualStrings("2432902008176640000", Decimal.factorial(20).format(&buf));
    var f = Decimal.factorial(1000);
    try t.expect(digitCount(f.sig) <= 34);
    try t.expect(f.exp > 2500);
    f = Decimal.factorial(0);
    try t.expectEqualStrings("1", f.format(&buf));
}

test "decimal: factorial and powers are exact" {
    const t = std.testing;
    var buf: [64]u8 = undefined;
    try t.expectEqualStrings("3628800", Decimal.factorial(10).format(&buf));
    try t.expectEqualStrings("1024", Decimal.parse("2").?.powInt(10).format(&buf));
    try t.expectEqualStrings("0.125", Decimal.parse("2").?.powInt(-3).format(&buf));
    try t.expectEqualStrings("0", Decimal.parse("0.0").?.format(&buf));
    try t.expectEqual(@as(?i64, 5), Decimal.parse("5.0").?.toInt64());
    try t.expectEqual(@as(?i64, null), Decimal.parse("5.5").?.toInt64());
}

test "decimal: div large quotients do not overflow (regression)" {
    const t = std.testing;
    var buf: [72]u8 = undefined;
    // 10^30 / 3: 34-digit rounded quotient, no u128 overflow panic.
    const big = Decimal.parse("1000000000000000000000000000000").?;
    const q = big.div(Decimal.fromInt(3));
    try t.expect(@abs(q.toFloat() - 1e30 / 3) < 1e14);
    // 1 / 1.1 repeated (discount factors, as in NPV) stays bounded.
    const df1 = Decimal.fromInt(1).div(Decimal.parse("1.1").?);
    try t.expect(@abs(df1.toFloat() - 1 / 1.1) < 1e-15);
    var acc = df1;
    var i: usize = 0;
    while (i < 30) : (i += 1) acc = acc.div(Decimal.parse("1.1").?);
    try t.expect(@abs(acc.toFloat() - std.math.pow(f64, 1 / 1.1, 31)) < 1e-18);
    // Exact cases still exact.
    try t.expectEqualStrings("0.125", Decimal.parse("1").?.div(Decimal.parse("8").?).format(&buf));
    try t.expectEqualStrings("2.5", Decimal.parse("10").?.div(Decimal.fromInt(4)).format(&buf));
    try t.expectEqualStrings("-0.3333333333333333333333333333333333", Decimal.parse("-1").?.div(Decimal.fromInt(3)).format(&buf));
    // Tie with sticky remainder rounds up: 0.12500000000000000000000000000000005-ish
    // via 2.5/… use 1/16 exactness instead; half-even tie: 5/2^35 to 34 digits.
    const tie = Decimal.parse("1").?.div(Decimal.fromInt(16));
    try t.expectEqualStrings("0.0625", tie.format(&buf));
}
