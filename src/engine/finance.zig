//! Financial math (spec M11): TVM registers (BA II Plus sign
//! convention), cent-rounded amortization schedules, NPV/IRR.
//! Decimal throughout; `f64` only for the IRR root scan and the
//! numeric I/Y solve, as the spec states.

const std = @import("std");
const Decimal = @import("decimal").Decimal;
const solve = @import("solve");

pub const max_flows: usize = 100;
pub const max_periods: usize = 1200;

pub fn validPerYear(p: u32) bool {
    return switch (p) {
        1, 2, 4, 12, 24, 26, 52, 365 => true,
        else => false,
    };
}

const per_year_options = [_]u32{ 1, 2, 4, 12, 24, 26, 52, 365 };
pub fn perYearIndex(p: u32) usize {
    for (per_year_options, 0..) |v, i| {
        if (v == p) return i;
    }
    return 3; // 12
}
pub fn perYearAt(i: usize) u32 {
    return per_year_options[@min(i, per_year_options.len - 1)];
}
pub const per_year_count: usize = per_year_options.len;

/// Periodic rate from a nominal annual percentage.
fn periodicRate(iy_pct: Decimal, per_year: u32) Decimal {
    // iy_pct / 100 / per_year (divisors are never zero here)
    return iy_pct.div(Decimal.fromInt(100)).div(Decimal.fromInt(per_year));
}

/// `(1+r)^N` for Decimal N: exact integer power when N is integral,
/// f64 promotion otherwise.
fn powN(one_plus_r: Decimal, n: Decimal) ?Decimal {
    if (n.toInt64()) |ni| {
        if (ni >= -100000 and ni <= 100000) {
            return one_plus_r.powInt(@intCast(ni));
        }
    }
    const v = std.math.pow(f64, one_plus_r.toFloat(), n.toFloat());
    if (!std.math.isFinite(v)) return null;
    return Decimal.fromFloat(v);
}

/// Round to cents, half-up (away from zero on ties) — lender practice.
pub fn roundCents(v: Decimal) Decimal {
    if (v.sig == 0) return .{};
    var sig = v.sig;
    var exp = v.exp;
    if (exp < -2) {
        const drop: i64 = @as(i64, -2) - @as(i64, exp);
        if (drop >= 39) return .{}; // |v| < 0.005 at 34-digit magnitudes
        var divisor: u128 = 1;
        var i: i64 = 0;
        while (i < drop) : (i += 1) divisor *= 10;
        const rem = sig % divisor;
        sig /= divisor;
        exp = -2;
        if (rem * 2 >= divisor) sig += 1;
    }
    while (sig != 0 and sig % 10 == 0) {
        sig /= 10;
        exp += 1;
    }
    if (sig == 0) return .{};
    return .{ .neg = v.neg, .sig = sig, .exp = exp };
}

pub fn fmtMoney(v: Decimal, buf: []u8) []const u8 {
    return roundCents(v).format(buf);
}

// ── TVM ────────────────────────────────────────────────────────────────

pub const Tvm = struct {
    n: Decimal = .{},
    iy_pct: Decimal = .{},
    pv: Decimal = .{},
    pmt: Decimal = .{},
    fv: Decimal = .{},
    per_year: u32 = 12,
    due: bool = false,
};

pub const SolveVar = enum { n, iy, pv, pmt, fv };

const RateCtx = struct {
    pv: f64 = 0,
    pmt: f64 = 0,
    fv: f64 = 0,
    n: f64 = 0,
    due: bool = false,

    fn eval(_ctx: *anyopaque, rp: f64) ?f64 {
        const ctx: *RateCtx = @ptrCast(@alignCast(_ctx));
        const b: f64 = if (ctx.due) 1 else 0;
        if (@abs(rp) < 1e-15) return ctx.pv + ctx.pmt * ctx.n + ctx.fv;
        const g = std.math.pow(f64, 1 + rp, ctx.n);
        const v = ctx.pv * g + ctx.pmt * (1 + rp * b) * (g - 1) / rp + ctx.fv;
        return if (std.math.isFinite(v)) v else null;
    }
};

/// Solve the TVM equation for `which`. Null = no solution (including
/// invalid per_year or periodic rate ≤ −1).
pub fn solveTvm(regs: Tvm, which: SolveVar) ?Decimal {
    if (!validPerYear(regs.per_year)) return null;
    const r = periodicRate(regs.iy_pct, regs.per_year);
    const one_plus = Decimal.fromInt(1).add(r);
    // g = (1+r)^N and annuity factor S = ((1+r)^N − 1)/r  (S = N at r=0)
    if (which == .iy) return solveRate(regs);
    if (which == .n) {
        if (r.isZero()) {
            if (regs.pmt.isZero()) return null;
            return regs.pv.add(regs.fv).negated().div(regs.pmt);
        }
        if (one_plus.cmp(Decimal.zero) != .gt) return null;
        const rf = r.toFloat();
        const pmt = regs.pmt.toFloat();
        const b: f64 = if (regs.due) 1 else 0;
        const c = pmt * (1 + rf * b) / rf; // PMT(1+rB)/r
        const denom = regs.pv.toFloat() + c;
        if (denom == 0) return null;
        const g = (c - regs.fv.toFloat()) / denom;
        if (!(g > 0)) return null;
        const nn = @log(g) / @log(1 + rf);
        if (!std.math.isFinite(nn)) return null;
        return Decimal.fromFloat(nn);
    }
    const g = powN(one_plus, regs.n) orelse return null;
    var s: Decimal = undefined;
    if (r.isZero()) {
        s = regs.n;
    } else {
        s = g.sub(Decimal.fromInt(1)).div(r);
    }
    const due_factor = if (regs.due) one_plus else Decimal.fromInt(1);
    const ann = s.mul(due_factor); // (1+rB)·S
    switch (which) {
        .pv => {
            if (g.isZero()) return null;
            return regs.pmt.mul(ann).add(regs.fv).negated().div(g);
        },
        .fv => return regs.pv.mul(g).add(regs.pmt.mul(ann)).negated(),
        .pmt => {
            if (ann.isZero()) return null;
            return regs.pv.mul(g).add(regs.fv).negated().div(ann);
        },
        else => unreachable,
    }
}

fn solveRate(regs: Tvm) ?Decimal {
    // Safeguarded Newton/bisection on the periodic rate over
    // (−1, 10] via the shared solver (M13).
    var ctx = RateCtx{
        .pv = regs.pv.toFloat(),
        .pmt = regs.pmt.toFloat(),
        .fv = regs.fv.toFloat(),
        .n = regs.n.toFloat(),
        .due = regs.due,
    };
    return switch (solve.solveBracket(RateCtx.eval, &ctx, -0.999999, 10.0)) {
        .root => |rp| Decimal.fromFloat(rp * @as(f64, @floatFromInt(regs.per_year)) * 100),
        else => null,
    };
}

// ── Amortization ───────────────────────────────────────────────────────

pub const AmortRow = struct {
    period: u32 = 0,
    interest: Decimal = .{},
    principal: Decimal = .{},
    balance: Decimal = .{},
};

pub const AmortStatus = enum { ok, invalid, payment_too_small, too_many };

/// Scheduled level payment (positive magnitude), rounded half-up to
/// cents. Null on invalid input.
pub fn amortPayment(principal: Decimal, iy_pct: Decimal, periods: u32, per_year: u32) ?Decimal {
    if (!validPerYear(per_year) or periods == 0 or periods > max_periods) return null;
    if (principal.cmp(Decimal.zero) != .gt) return null;
    if (iy_pct.cmp(Decimal.zero) == .lt) return null;
    const r = periodicRate(iy_pct, per_year);
    if (r.isZero()) {
        return roundCents(principal.div(Decimal.fromInt(periods)));
    }
    const regs = Tvm{ .n = Decimal.fromInt(periods), .pv = principal, .per_year = per_year };
    var with_rate = regs;
    with_rate.iy_pct = iy_pct;
    const pmt = solveTvm(with_rate, .pmt) orelse return null;
    return roundCents(pmt.negated());
}

/// Build the schedule into `out` (caller sized ≤ max_periods). Returns
/// the row count via the out slice semantics of `AmortResult`.
pub const AmortResult = struct { status: AmortStatus, rows: usize = 0, payment: Decimal = .{} };

pub fn amortize(
    principal: Decimal,
    iy_pct: Decimal,
    periods: u32,
    per_year: u32,
    extra_in: Decimal,
    out: []AmortRow,
) AmortResult {
    if (periods > max_periods) return .{ .status = .too_many };
    if (out.len < periods) return .{ .status = .too_many };
    if (extra_in.cmp(Decimal.zero) == .lt) return .{ .status = .invalid };
    const extra = roundCents(extra_in);
    const payment = amortPayment(principal, iy_pct, periods, per_year) orelse return .{ .status = .invalid };
    const r = periodicRate(iy_pct, per_year);
    var balance = principal;
    const first_interest = roundCents(balance.mul(r));
    if (extra.isZero() and payment.cmp(first_interest) != .gt) {
        return .{ .status = .payment_too_small, .payment = payment };
    }
    var rows: usize = 0;
    var k: u32 = 1;
    while (k <= periods) : (k += 1) {
        const interest = roundCents(balance.mul(r));
        const due = balance.add(interest);
        var pay = payment.add(extra);
        if (k == periods or pay.cmp(due) == .gt) pay = due;
        const princ = pay.sub(interest);
        balance = due.sub(pay);
        out[rows] = .{
            .period = k,
            .interest = interest,
            .principal = princ,
            .balance = balance,
        };
        rows += 1;
        if (balance.isZero()) break;
    }
    return .{ .status = .ok, .rows = rows, .payment = payment };
}

// ── NPV / IRR ──────────────────────────────────────────────────────────

/// NPV at per-period rate `rate_pct` percent. Caller ensures rate > −100.
pub fn npv(rate_pct: Decimal, flows: []const Decimal) Decimal {
    const one_plus = Decimal.fromInt(1).add(rate_pct.div(Decimal.fromInt(100)));
    var df = Decimal.fromInt(1);
    var sum = Decimal.zero;
    for (flows) |cf| {
        sum = sum.add(cf.mul(df));
        df = df.div(one_plus);
    }
    return sum;
}

fn npvF64(rate: f64, flows: []const f64) f64 {
    const df = 1.0 / (1 + rate);
    var f: f64 = 1;
    var sum: f64 = 0;
    for (flows) |cf| {
        sum += cf * f;
        f *= df;
    }
    return sum;
}

/// All IRR roots (as fractions, 0.10 = 10%) for r in (−1, 10], written
/// into `out`; returns the count. Scan at 0.1% steps, bisection refine.
pub fn irrRoots(flows_dec: []const Decimal, out: []f64) usize {
    if (flows_dec.len == 0 or out.len == 0) return 0;
    var flows: [max_flows]f64 = @splat(0);
    const n = @min(flows_dec.len, max_flows);
    for (flows_dec[0..n], 0..) |cf, i| flows[i] = cf.toFloat();
    // All-zero (or empty) flows: NPV is identically 0, no meaningful IRR.
    var any_nonzero = false;
    for (flows[0..n]) |cf| {
        if (cf != 0) any_nonzero = true;
    }
    if (!any_nonzero) return 0;

    var count: usize = 0;
    var prev_r: f64 = -0.999;
    var prev_f = npvF64(prev_r, flows[0..n]);
    var step: usize = 1;
    while (step <= 10999) : (step += 1) {
        const r: f64 = -0.999 + @as(f64, @floatFromInt(step)) * 0.001;
        const f = npvF64(r, flows[0..n]);
        var root: ?f64 = null;
        if (f == 0) {
            root = r;
        } else if (std.math.isFinite(f) and std.math.isFinite(prev_f) and (prev_f > 0) != (f > 0)) {
            var lo = prev_r;
            var hi = r;
            var flo = prev_f;
            var iter: usize = 0;
            while (iter < 200 and hi - lo > 1e-13) : (iter += 1) {
                const mid = lo + (hi - lo) / 2;
                const fm = npvF64(mid, flows[0..n]);
                if (fm == 0) {
                    lo = mid;
                    hi = mid;
                    break;
                }
                if ((fm > 0) == (flo > 0)) {
                    lo = mid;
                    flo = fm;
                } else {
                    hi = mid;
                }
            }
            root = lo + (hi - lo) / 2;
        }
        if (root) |rt| {
            var dup = false;
            for (out[0..count]) |seen| {
                if (@abs(seen - rt) < 1e-9) dup = true;
            }
            if (!dup and count < out.len) {
                out[count] = rt;
                count += 1;
            }
        }
        prev_r = r;
        prev_f = f;
    }
    return count;
}

test "finance: amortization vectors" {
    const t = std.testing;
    const D = Decimal.parse;
    var buf: [64]u8 = undefined;
    var rows: [max_periods]AmortRow = undefined;

    var res = amortize(D("1200").?, D("12").?, 12, 12, D("0").?, &rows);
    try t.expectEqual(AmortStatus.ok, res.status);
    try t.expectEqualStrings("106.62", fmtMoney(res.payment, &buf));
    try t.expectEqual(@as(usize, 12), res.rows);
    var tot = Decimal.zero;
    for (rows[0..res.rows]) |row| tot = tot.add(row.interest);
    try t.expectEqualStrings("79.42", fmtMoney(tot, &buf));
    try t.expectEqualStrings("106.60", fmtMoney(rows[res.rows - 1].principal.add(rows[res.rows - 1].interest), &buf));
    try t.expect(rows[res.rows - 1].balance.isZero());
    // Invariants: principal + interest == payment every row, and balance
    // rolls forward from the previous balance.
    {
        var prev = D("1200").?;
        for (rows[0..res.rows]) |row| {
            const pay = row.principal.add(row.interest);
            if (row.period < res.rows) {
                try t.expectEqual(std.math.Order.eq, pay.cmp(res.payment));
            }
            try t.expectEqual(std.math.Order.eq, row.balance.cmp(prev.add(row.interest).sub(row.principal)));
            prev = row.balance;
        }
    }

    res = amortize(D("1200").?, D("12").?, 12, 12, D("10").?, &rows);
    try t.expectEqual(@as(usize, 11), res.rows);
    tot = Decimal.zero;
    for (rows[0..res.rows]) |row| tot = tot.add(row.interest);
    try t.expectEqualStrings("72.68", fmtMoney(tot, &buf));
    try t.expectEqualStrings("106.48", fmtMoney(rows[res.rows - 1].principal.add(rows[res.rows - 1].interest), &buf));

    res = amortize(D("350000").?, D("6.5").?, 360, 12, D("0").?, &rows);
    try t.expectEqual(@as(usize, 360), res.rows);
    try t.expectEqualStrings("2212.24", fmtMoney(res.payment, &buf));
    tot = Decimal.zero;
    for (rows[0..res.rows]) |row| tot = tot.add(row.interest);
    try t.expectEqualStrings("446404.05", fmtMoney(tot, &buf));
    try t.expect(rows[res.rows - 1].balance.isZero());

    res = amortize(D("1200").?, D("0").?, 12, 12, D("0").?, &rows);
    try t.expectEqual(@as(usize, 12), res.rows);
    tot = Decimal.zero;
    for (rows[0..res.rows]) |row| tot = tot.add(row.interest);
    try t.expect(tot.isZero());

    // Payment that cannot cover interest.
    res = amortize(D("3000").?, D("2400").?, 360, 12, D("0").?, &rows);
    try t.expectEqual(AmortStatus.payment_too_small, res.status);
    // Too many periods.
    res = amortize(D("1200").?, D("12").?, 1201, 12, D("0").?, &rows);
    try t.expectEqual(AmortStatus.too_many, res.status);
}

test "finance: NPV and IRR vectors" {
    const t = std.testing;
    const D = Decimal.parse;
    const gerhardt = [_]Decimal{ D("-50").?, D("16").?, D("16").?, D("16").?, D("16").?, D("20").? };
    var buf: [64]u8 = undefined;
    const v = npv(D("10").?, &gerhardt);
    try t.expect(std.mem.startsWith(u8, v.format(&buf), "13.1362736"));
    try t.expectEqualStrings("13.14", fmtMoney(v, &buf));

    var roots: [16]f64 = undefined;
    var n = irrRoots(&gerhardt, &roots);
    try t.expectEqual(@as(usize, 1), n);
    try t.expect(@abs(roots[0] - 0.1951972160) < 1e-7);

    const multi = [_]Decimal{ D("-100").?, D("230").?, D("-132").? };
    n = irrRoots(&multi, &roots);
    try t.expectEqual(@as(usize, 2), n);
    try t.expect(@abs(roots[0] - 0.10) < 1e-9);
    try t.expect(@abs(roots[1] - 0.20) < 1e-9);

    const same_sign = [_]Decimal{ D("100").?, D("200").? };
    try t.expectEqual(@as(usize, 0), irrRoots(&same_sign, &roots));
    const zeros = [_]Decimal{ D("0").?, D("0").? };
    try t.expectEqual(@as(usize, 0), irrRoots(&zeros, &roots));
}

test "finance: TVM vectors" {
    const t = std.testing;
    const D = Decimal.parse;
    // PMT: PV=350000 FV=0 N=360 I/Y=6.5 → −2212.2380822254…
    var regs = Tvm{ .n = D("360").?, .iy_pct = D("6.5").?, .pv = D("350000").?, .fv = D("0").? };
    const pmt = solveTvm(regs, .pmt).?;
    var b1: [64]u8 = undefined;
    try t.expect(std.mem.startsWith(u8, pmt.format(&b1), "-2212.2380822"));
    try t.expectEqualStrings("-2212.24", fmtMoney(pmt, &b1));
    // FV: PV=0 PMT=−500 N=300 I/Y=8 → 475513.1973…
    regs = .{ .n = D("300").?, .iy_pct = D("8").?, .pmt = D("-500").? };
    const fv = solveTvm(regs, .fv).?;
    var b2: [64]u8 = undefined;
    try t.expect(std.mem.startsWith(u8, fv.format(&b2), "475513.197"));
    // PV: PMT=−1000 N=5 I/Y=10 FV=0 → 3790.786769…
    regs = .{ .n = D("5").?, .iy_pct = D("10").?, .pmt = D("-1000").? };
    const pv = solveTvm(regs, .pv).?;
    var b3: [64]u8 = undefined;
    try t.expect(std.mem.startsWith(u8, pv.format(&b3), "3790.786769"));
    // r=0 limit: PV=1200 N=12 PMT → −100
    regs = .{ .n = D("12").?, .pv = D("1200").? };
    try t.expectEqualStrings("-100", solveTvm(regs, .pmt).?.format(&b3));
    // N solve (r=0): PV=1200 PMT=−100 → N=12
    regs = .{ .n = D("0").?, .pv = D("1200").?, .pmt = D("-100").? };
    try t.expectEqualStrings("12", solveTvm(regs, .n).?.format(&b3));
    // Annuity due multiplies annuity factor by (1+r): PMT_due = PMT_ord/(1+r)
    regs = .{ .n = D("360").?, .iy_pct = D("6.5").?, .pv = D("350000").? };
    const pmt_ord = solveTvm(regs, .pmt).?;
    regs.due = true;
    const pmt_due = solveTvm(regs, .pmt).?;
    const ratio = pmt_ord.toFloat() / pmt_due.toFloat();
    try t.expect(@abs(ratio - (1 + 0.065 / 12)) < 1e-9);
    // Invalid per_year
    regs.per_year = 7;
    try t.expect(solveTvm(regs, .pmt) == null);
    // I/Y round-trip: solve PMT then solve I/Y back
    regs = .{ .n = D("360").?, .iy_pct = D("6.5").?, .pv = D("350000").? };
    regs.pmt = solveTvm(regs, .pmt).?;
    const iy_back = solveTvm(regs, .iy).?;
    try t.expect(@abs(iy_back.toFloat() - 6.5) < 1e-7);
}

test "finance: roundCents half-up" {
    const t = std.testing;
    const D = Decimal.parse;
    var buf: [64]u8 = undefined;
    try t.expectEqualStrings("1.01", roundCents(D("1.005").?).format(&buf)); // tie away from zero
    try t.expectEqualStrings("-1.01", roundCents(D("-1.005").?).format(&buf));
    try t.expectEqualStrings("1", roundCents(D("1.004").?).format(&buf));
    try t.expectEqualStrings("0", roundCents(D("0.0049").?).format(&buf));
    try t.expectEqualStrings("0", roundCents(D("0.00000000000000000001").?).format(&buf));
    try t.expectEqualStrings("1234567.89", roundCents(D("1234567.891").?).format(&buf));
}
