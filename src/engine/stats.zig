//! Statistics and probability (spec M12). Aggregates in Decimal;
//! standard deviations and `r` via f64 promotion (existing pattern).
//! Normal CDF uses libm `erf` through the generated C bindings so the
//! display carries ≥9 significant digits (Abramowitz–Stegun alone,
//! |ε| ≤ 7.5e−8, would not).

const std = @import("std");
const c = @import("c");
const Decimal = @import("decimal").Decimal;

pub const max_list: usize = 150;
pub const max_binomial_n: u32 = 10000;

pub const Summary = struct {
    n: usize = 0,
    sum: Decimal = .{},
    sum_sq: Decimal = .{},
    mean: Decimal = .{},
    median: Decimal = .{},
    min: Decimal = .{},
    max: Decimal = .{},
    range: Decimal = .{},
    q1: Decimal = .{},
    q3: Decimal = .{},
    iqr: Decimal = .{},
    pop_var: Decimal = .{},
    pop_sd: Decimal = .{},
    samp_var: ?Decimal = null,
    samp_sd: ?Decimal = null,
};

fn insertionSort(vals: []Decimal) void {
    var i: usize = 1;
    while (i < vals.len) : (i += 1) {
        var j = i;
        while (j > 0 and vals[j].cmp(vals[j - 1]) == .lt) : (j -= 1) {
            const tmp = vals[j];
            vals[j] = vals[j - 1];
            vals[j - 1] = tmp;
        }
    }
}

/// Type-7 percentile (linear interpolation): rank = p/100·(n−1).
/// `sorted` must be ascending, non-empty. p is clamped to 0..100.
pub fn percentile(sorted: []const Decimal, p: f64) Decimal {
    std.debug.assert(sorted.len > 0);
    if (sorted.len == 1) return sorted[0];
    const pc = std.math.clamp(p, 0, 100);
    const rank = pc / 100 * @as(f64, @floatFromInt(sorted.len - 1));
    const lo: usize = @intFromFloat(@floor(rank));
    const hi: usize = @min(lo + 1, sorted.len - 1);
    if (hi == lo) return sorted[lo];
    const frac = Decimal.fromFloat(rank - @as(f64, @floatFromInt(lo)));
    return sorted[lo].add(sorted[hi].sub(sorted[lo]).mul(frac));
}

/// One-variable summary. `sorted_out` (len ≥ values.len) receives the
/// sorted copy. Null for empty input.
pub fn summarize(values: []const Decimal, sorted_out: []Decimal) ?Summary {
    if (values.len == 0) return null;
    std.debug.assert(sorted_out.len >= values.len);
    @memcpy(sorted_out[0..values.len], values);
    const sorted = sorted_out[0..values.len];
    insertionSort(sorted);

    var sum = Decimal.zero;
    var sum_sq = Decimal.zero;
    for (values) |v| {
        sum = sum.add(v);
        sum_sq = sum_sq.add(v.mul(v));
    }
    const n_dec = Decimal.fromInt(@intCast(values.len));
    const mean = sum.div(n_dec);
    // Two-pass sum of squared deviations (Decimal-exact).
    var ss = Decimal.zero;
    for (values) |v| {
        const d = v.sub(mean);
        ss = ss.add(d.mul(d));
    }
    const pop_var = ss.div(n_dec);
    var samp_var: ?Decimal = null;
    var samp_sd: ?Decimal = null;
    if (values.len >= 2) {
        samp_var = ss.div(Decimal.fromInt(@intCast(values.len - 1)));
        samp_sd = Decimal.fromFloat(@sqrt(samp_var.?.toFloat()));
    }
    const q1 = percentile(sorted, 25);
    const q3 = percentile(sorted, 75);
    return .{
        .n = values.len,
        .sum = sum,
        .sum_sq = sum_sq,
        .mean = mean,
        .median = percentile(sorted, 50),
        .min = sorted[0],
        .max = sorted[sorted.len - 1],
        .range = sorted[sorted.len - 1].sub(sorted[0]),
        .q1 = q1,
        .q3 = q3,
        .iqr = q3.sub(q1),
        .pop_var = pop_var,
        .pop_sd = Decimal.fromFloat(@sqrt(pop_var.toFloat())),
        .samp_var = samp_var,
        .samp_sd = samp_sd,
    };
}

/// Modes of a sorted list into `out`; 0 when every value is unique
/// (no mode) — frequency must be ≥ 2 to count.
pub fn modes(sorted: []const Decimal, out: []Decimal) usize {
    if (sorted.len == 0) return 0;
    var best: usize = 1;
    var run: usize = 1;
    var i: usize = 1;
    while (i < sorted.len) : (i += 1) {
        if (sorted[i].cmp(sorted[i - 1]) == .eq) {
            run += 1;
        } else {
            run = 1;
        }
        if (run > best) best = run;
    }
    if (best < 2) return 0;
    var count: usize = 0;
    run = 1;
    i = 1;
    while (i <= sorted.len) : (i += 1) {
        if (i < sorted.len and sorted[i].cmp(sorted[i - 1]) == .eq) {
            run += 1;
            continue;
        }
        if (run == best and count < out.len) {
            out[count] = sorted[i - 1];
            count += 1;
        }
        run = 1;
    }
    return count;
}

pub const Regression = struct {
    slope: Decimal = .{},
    intercept: Decimal = .{},
    r: f64 = 0,
    r2: f64 = 0,
};

pub fn regress(xs: []const Decimal, ys: []const Decimal) ?Regression {
    if (xs.len != ys.len or xs.len < 2) return null;
    var sx = Decimal.zero;
    var sy = Decimal.zero;
    var sxx = Decimal.zero;
    var sxy = Decimal.zero;
    for (xs, ys) |x, y| {
        sx = sx.add(x);
        sy = sy.add(y);
        sxx = sxx.add(x.mul(x));
        sxy = sxy.add(x.mul(y));
    }
    const n = Decimal.fromInt(@intCast(xs.len));
    const num = sxy.mul(n).sub(sx.mul(sy)); // nΣxy − ΣxΣy
    const den_x = sxx.mul(n).sub(sx.mul(sx)); // nΣx² − (Σx)²
    if (den_x.isZero()) return null;
    const slope = num.div(den_x);
    const mean_x = sx.div(n);
    const mean_y = sy.div(n);
    const intercept = mean_y.sub(slope.mul(mean_x));
    var syy = Decimal.zero;
    for (ys) |y| syy = syy.add(y.mul(y));
    const den_y = syy.mul(n).sub(sy.mul(sy));
    var r: f64 = 0;
    if (!den_y.isZero()) {
        const den = @sqrt(den_x.toFloat() * den_y.toFloat());
        if (den != 0) r = num.toFloat() / den;
    }
    return .{ .slope = slope, .intercept = intercept, .r = r, .r2 = r * r };
}

pub fn predict(reg: Regression, x: Decimal) Decimal {
    return reg.intercept.add(reg.slope.mul(x));
}

// ── Normal distribution ────────────────────────────────────────────────

pub fn phi(z: f64) f64 {
    // erfc keeps the lower tail accurate far below 1e-16; the common
    // 0.5*(1+erf) form cancels to zero for z < -5.8.
    return 0.5 * c.erfc(-z / std.math.sqrt(2.0));
}

pub fn phiInv(p: f64) ?f64 {
    if (!(p > 0 and p < 1)) return null;
    // Reflect above the median: 1-p is exact for p in [0.5, 1), and the
    // lower tail avoids the f64 plateau where phi(z) rounds to 1.
    if (p > 0.5) return -phiInv(1 - p).?;
    var lo: f64 = -8;
    var hi: f64 = 8;
    var step: f64 = 8;
    while (phi(lo) > p) {
        hi = lo;
        lo -= step;
        step *= 2;
    }
    var iter: usize = 0;
    while (iter < 200 and hi - lo > 1e-14) : (iter += 1) {
        const mid = lo + (hi - lo) / 2;
        if (phi(mid) < p) {
            lo = mid;
        } else {
            hi = mid;
        }
    }
    return lo + (hi - lo) / 2;
}

pub fn normalBetween(a: f64, b: f64, mu: f64, sigma: f64) ?f64 {
    if (!(sigma > 0) or !std.math.isFinite(sigma)) return null;
    return phi((b - mu) / sigma) - phi((a - mu) / sigma);
}

// ── Binomial ───────────────────────────────────────────────────────────

// Binomial probabilities are accumulated relative to the mode (the largest
// pmf term, set to 1) so nothing underflows for large n. Two lightweight
// passes over at most n terms avoid a scratch array entirely.

fn binomialMode(n: u32, p: f64) u32 {
    const nf: f64 = @floatFromInt(n);
    var mode: u32 = @intFromFloat(@floor((nf + 1) * p));
    if (mode > n) mode = n;
    return mode;
}

fn binomialStepUp(n: u32, p: f64, k: u32) f64 {
    return @as(f64, @floatFromInt(n - k)) / @as(f64, @floatFromInt(k + 1)) * (p / (1 - p));
}

fn binomialStepDown(n: u32, p: f64, k: u32) f64 {
    return @as(f64, @floatFromInt(k)) / @as(f64, @floatFromInt(n - k + 1)) * ((1 - p) / p);
}

/// Sum of all pmf ratios relative to the mode.
fn binomialTotal(n: u32, p: f64, mode: u32) f64 {
    var total: f64 = 1;
    var rel: f64 = 1;
    var k = mode;
    while (k < n) {
        rel *= binomialStepUp(n, p, k);
        total += rel;
        k += 1;
    }
    rel = 1;
    k = mode;
    while (k > 0) {
        rel *= binomialStepDown(n, p, k);
        total += rel;
        k -= 1;
    }
    return total;
}

/// Ratio of pmf(k) to pmf(mode).
fn binomialRelAt(n: u32, p: f64, mode: u32, k: u32) f64 {
    var rel: f64 = 1;
    if (k >= mode) {
        var j = mode;
        while (j < k) : (j += 1) rel *= binomialStepUp(n, p, j);
    } else {
        var j = mode;
        while (j > k) : (j -= 1) rel *= binomialStepDown(n, p, j);
    }
    return rel;
}

pub fn binomialPmf(k: i64, n: u32, p: f64) f64 {
    if (k < 0 or k > @as(i64, n)) return 0;
    if (p <= 0) return if (k == 0) 1 else 0;
    if (p >= 1) return if (k == @as(i64, n)) 1 else 0;
    const ku: u32 = @intCast(k);
    const mode = binomialMode(n, p);
    var total: f64 = 1;
    var rel: f64 = 1;
    var target: f64 = if (ku == mode) 1 else 0;
    var j = mode;
    while (j < n) : (j += 1) {
        rel *= binomialStepUp(n, p, j);
        total += rel;
        if (j + 1 == ku) target = rel;
    }
    rel = 1;
    j = mode;
    while (j > 0) : (j -= 1) {
        rel *= binomialStepDown(n, p, j);
        total += rel;
        if (j - 1 == ku) target = rel;
    }
    if (!(total > 0) or !std.math.isFinite(total)) return 0;
    return target / total;
}

pub fn binomialCdf(k: i64, n: u32, p: f64) f64 {
    if (k < 0) return 0;
    if (k >= @as(i64, n)) return 1;
    if (p <= 0) return 1;
    if (p >= 1) return 0;
    const ku: u32 = @intCast(k);
    const mode = binomialMode(n, p);
    var total: f64 = 1;
    var sum: f64 = 0;
    var rel: f64 = 1;
    var j = mode;
    while (j > 0) : (j -= 1) {
        rel *= binomialStepDown(n, p, j);
        total += rel;
        if (j - 1 <= ku) sum += rel;
    }
    if (mode <= ku) sum += 1; // mode term
    rel = 1;
    j = mode;
    while (j < n) : (j += 1) {
        rel *= binomialStepUp(n, p, j);
        total += rel;
        if (j + 1 <= ku) sum += rel;
    }
    if (!(total > 0) or !std.math.isFinite(total)) return 0;
    return sum / total;
}

test "stats: one-variable vector" {
    const t = std.testing;
    const D = Decimal.parse;
    const vals = [_]Decimal{ D("2").?, D("4").?, D("4").?, D("4").?, D("5").?, D("5").?, D("7").?, D("9").? };
    var sorted: [max_list]Decimal = undefined;
    const s = summarize(&vals, &sorted).?;
    var buf: [72]u8 = undefined;
    try t.expectEqual(@as(usize, 8), s.n);
    try t.expectEqualStrings("40", s.sum.format(&buf));
    try t.expectEqualStrings("5", s.mean.format(&buf));
    try t.expectEqualStrings("4.5", s.median.format(&buf));
    try t.expectEqualStrings("2", s.min.format(&buf));
    try t.expectEqualStrings("9", s.max.format(&buf));
    try t.expectEqualStrings("7", s.range.format(&buf));
    try t.expectEqualStrings("4", s.q1.format(&buf));
    try t.expectEqualStrings("5.5", s.q3.format(&buf));
    try t.expectEqualStrings("1.5", s.iqr.format(&buf));
    try t.expectEqualStrings("4", s.pop_var.format(&buf));
    try t.expectEqualStrings("2", s.pop_sd.format(&buf));
    try t.expect(@abs(s.samp_var.?.toFloat() - 32.0 / 7.0) < 1e-12);
    try t.expect(@abs(s.samp_sd.?.toFloat() - 2.1380899353) < 1e-9);
    var mv: [16]Decimal = undefined;
    try t.expectEqual(@as(usize, 1), modes(sorted[0..s.n], &mv));
    try t.expectEqualStrings("4", mv[0].format(&buf));
}

test "stats: percentile edges and modes" {
    const t = std.testing;
    const D = Decimal.parse;
    var vals: [10]Decimal = undefined;
    for (&vals, 1..) |*v, i| v.* = D("0").?.add(Decimal.fromInt(@intCast(i)));
    var sorted: [max_list]Decimal = undefined;
    const s = summarize(&vals, &sorted).?;
    var buf: [72]u8 = undefined;
    try t.expect(@abs(percentile(sorted[0..s.n], 90).toFloat() - 9.1) < 1e-12);
    try t.expectEqualStrings("1", percentile(sorted[0..s.n], 0).format(&buf));
    try t.expectEqualStrings("10", percentile(sorted[0..s.n], 100).format(&buf));
    // All unique → no mode; constant list → σ = 0, s = 0.
    var mv: [16]Decimal = undefined;
    try t.expectEqual(@as(usize, 0), modes(sorted[0..s.n], &mv));
    const flat = [_]Decimal{ D("3").?, D("3").?, D("3").? };
    const sf = summarize(&flat, &sorted).?;
    try t.expect(sf.pop_sd.isZero());
    try t.expect(sf.samp_sd.?.isZero());
    // n = 1: sample statistics absent.
    const one = [_]Decimal{D("7").?};
    const s1 = summarize(&one, &sorted).?;
    try t.expect(s1.samp_var == null and s1.samp_sd == null);
    try t.expectEqualStrings("7", s1.median.format(&buf));
    // Empty input.
    try t.expect(summarize(&[_]Decimal{}, &sorted) == null);
}

test "stats: regression vector" {
    const t = std.testing;
    const D = Decimal.parse;
    const xs = [_]Decimal{ D("2").?, D("3").?, D("5").?, D("7").?, D("9").? };
    const ys = [_]Decimal{ D("4").?, D("5").?, D("7").?, D("10").?, D("15").? };
    const r = regress(&xs, &ys).?;
    try t.expect(@abs(r.slope.toFloat() - 1.5182926829) < 1e-9);
    try t.expect(@abs(r.intercept.toFloat() - 0.3048780488) < 1e-9);
    try t.expect(@abs(r.r - 0.9795560971) < 1e-9);
    try t.expect(@abs(r.r2 - 0.9595301473) < 1e-9);
    try t.expect(@abs(predict(r, D("4").?).toFloat() - 6.3780487804) < 1e-9);
    // Zero denominator: constant x.
    const cx = [_]Decimal{ D("1").?, D("1").? };
    const cy = [_]Decimal{ D("2").?, D("3").? };
    try t.expect(regress(&cx, &cy) == null);
    try t.expect(regress(&[_]Decimal{D("1").?}, &[_]Decimal{D("2").?}) == null);
}

test "stats: normal and binomial vectors" {
    const t = std.testing;
    try t.expect(@abs(phi(0) - 0.5) < 1e-12);
    try t.expect(@abs(phi(1) - 0.8413447461) < 1e-9);
    try t.expect(@abs(phi(1.96) - 0.9750021049) < 1e-9);
    try t.expect(@abs(phi(-1.5) - 0.0668072013) < 1e-9);
    try t.expect(@abs((phi(1) - phi(-1)) - 0.6826894921) < 1e-9);
    try t.expect(@abs(phiInv(0.975).? - 1.9599639845) < 1e-7);
    try t.expect(@abs(phiInv(0.95).? - 1.6448536270) < 1e-7);
    try t.expect(phiInv(0) == null and phiInv(1) == null and phiInv(-0.5) == null);
    try t.expect(@abs(normalBetween(-1, 1, 0, 1).? - 0.6826894921) < 1e-9);
    try t.expect(normalBetween(0, 1, 0, 0) == null);
    // Lower-tail accuracy from erfc (values far below f64 1-eps).
    try t.expect(@abs(phi(-10) - 7.619853024160595e-24) < 1e-36);
    try t.expect(@abs(phi(-8) - 6.22096057427182e-16) < 1e-28);
    try t.expect(@abs(phi(8) - (1.0 - 6.22096057427182e-16)) < 1e-15);
    // Inverse normal across moderate and extreme tails, with symmetry.
    const inv_cases = [_]struct { p: f64, z: f64 }{
        .{ .p = 0.001, .z = -3.090232306167813 },
        .{ .p = 1e-6, .z = -4.753424308822899 },
        .{ .p = 1e-9, .z = -5.9978070150076865 },
        .{ .p = 1e-12, .z = -7.034483825301132 },
        .{ .p = 1e-15, .z = -7.941345326170995 },
        .{ .p = 1e-100, .z = -21.27345356096532 },
        .{ .p = 1e-300, .z = -37.0470962993612 },
    };
    for (inv_cases) |ic| {
        const z = phiInv(ic.p).?;
        try t.expect(@abs(z - ic.z) < 1e-9);
        try t.expect(@abs(phiInv(1 - ic.p).? + ic.z) < 1e-9);
    }
    try t.expect(@abs(phiInv(0.5).?) < 1e-14);

    try t.expect(@abs(binomialCdf(3, 10, 0.5) - 0.171875) < 1e-12);
    try t.expect(@abs(binomialPmf(3, 10, 0.5) - 120.0 / 1024.0) < 1e-12);
    try t.expectEqual(@as(f64, 0), binomialCdf(-1, 10, 0.5));
    try t.expectEqual(@as(f64, 1), binomialCdf(10, 10, 0.5));
    try t.expectEqual(@as(f64, 1), binomialCdf(99, 10, 0.5));
    try t.expectEqual(@as(f64, 0), binomialPmf(11, 10, 0.5));
    try t.expectEqual(@as(f64, 1), binomialPmf(0, 10, 0));
    try t.expectEqual(@as(f64, 1), binomialPmf(10, 10, 1));
    // k below the mode and above the mode agree with the complement.
    try t.expect(@abs(binomialCdf(2, 10, 0.5) - 56.0 / 1024.0) < 1e-12);
    try t.expect(@abs(binomialCdf(7, 10, 0.5) - (1.0 - 56.0 / 1024.0)) < 1e-12);
    try t.expect(@abs(binomialCdf(1, 10, 0.2) - 0.3758096384) < 1e-10);
    try t.expect(@abs(binomialCdf(9, 10, 0.8) - (1.0 - 0.1073741824)) < 1e-10);
    // Skewed probabilities exercise both recurrence directions.
    try t.expect(@abs(binomialCdf(2, 10, 0.99) - 4.42036e-15) < 1e-26);
    try t.expect(@abs(binomialPmf(2, 10, 0.99) - 4.41045e-15) < 1e-26);
    try t.expect(@abs(binomialCdf(1, 10, 0.01) - 0.9957337997571688) < 1e-12);
    try t.expect(@abs(binomialCdf(100, 10000, 0.01) - 0.526562534053927) < 1e-9);
    try t.expect(@abs(binomialPmf(100, 10000, 0.01) - 0.0400618057740014) < 1e-12);
}

test "stats: binomial large n does not underflow" {
    const t = std.testing;
    const cdf = binomialCdf(5000, 10000, 0.5);
    try t.expect(cdf > 0.49 and cdf < 0.51);
    const pmf = binomialPmf(5000, 10000, 0.5);
    try t.expect(pmf > 0.0079 and pmf < 0.0081); // ~1/sqrt(2π·2500) ≈ 0.007978
    const tail = binomialPmf(9000, 10000, 0.5);
    try t.expect(tail >= 0 and tail < 1e-300);
    // Upper tail close to 1 and extreme lower tail.
    try t.expect(@abs(binomialCdf(9999, 10000, 0.5) - 0.9999999999891344) < 1e-12);
    try t.expectEqual(@as(f64, 0), binomialCdf(0, 10000, 0.5)); // underflows below f64 min
}
