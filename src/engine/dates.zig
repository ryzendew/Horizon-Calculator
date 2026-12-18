//! Proleptic Gregorian calendar arithmetic (spec M10) plus HH:MM:SS
//! durations. Pure integer math: no clock access here (persist owns
//! `todayDays`). Years are restricted to 1..9999 at parse time; the
//! civil conversions themselves are total over i64 days.

const std = @import("std");

pub const Date = struct {
    year: i64,
    month: i64,
    day: i64,

    pub fn days(self: Date) i64 {
        return daysFromCivil(self.year, self.month, self.day);
    }
    pub fn weekday(self: Date) u8 {
        return weekdayOfDays(self.days());
    }
};

pub const Age = struct { years: i64, months: i64, days: i64 };

pub fn isLeap(y: i64) bool {
    return @rem(y, 4) == 0 and (@rem(y, 100) != 0 or @rem(y, 400) == 0);
}

pub fn monthLength(y: i64, m: i64) i64 {
    return switch (m) {
        1, 3, 5, 7, 8, 10, 12 => 31,
        4, 6, 9, 11 => 30,
        2 => if (isLeap(y)) @as(i64, 29) else 28,
        else => 0,
    };
}

pub fn validDate(y: i64, m: i64, d: i64) bool {
    if (y < 1 or y > 9999 or m < 1 or m > 12) return false;
    return d >= 1 and d <= monthLength(y, m);
}

/// Days since 1970-01-01 (Hinnant days-from-civil). Caller validates.
pub fn daysFromCivil(y_in: i64, m: i64, d: i64) i64 {
    const y = if (m <= 2) y_in - 1 else y_in;
    const era = @divFloor(y, 400);
    const yoe = y - era * 400;
    const mp = if (m > 2) m - 3 else m + 9;
    const doy = @divTrunc(153 * mp + 2, 5) + d - 1;
    const doe = yoe * 365 + @divTrunc(yoe, 4) - @divTrunc(yoe, 100) + doy;
    return era * 146097 + doe - 719468;
}

/// Exact inverse of `daysFromCivil` (Hinnant civil-from-days).
pub fn civilFromDays(z_in: i64) Date {
    const z = z_in + 719468;
    const era = @divFloor(z, 146097);
    const doe = z - era * 146097;
    const yoe = @divTrunc(doe - @divTrunc(doe, 1460) + @divTrunc(doe, 36524) - @divTrunc(doe, 146096), 365);
    var y = yoe + era * 400;
    const doy = doe - (365 * yoe + @divTrunc(yoe, 4) - @divTrunc(yoe, 100));
    const mp = @divTrunc(5 * doy + 2, 153);
    const d = doy - @divTrunc(153 * mp + 2, 5) + 1;
    const m = mp + (if (mp < 10) @as(i64, 3) else -9);
    if (m <= 2) y += 1;
    return .{ .year = y, .month = m, .day = d };
}

/// Monday=0. 1970-01-01 (day 0) was Thursday (=3).
pub fn weekdayOfDays(days: i64) u8 {
    return @intCast(@mod(days + 3, 7));
}

pub fn addDays(dt: Date, n: i64) Date {
    return civilFromDays(dt.days() + n);
}

pub fn addMonths(dt: Date, n: i64) Date {
    const total = (dt.year * 12 + (dt.month - 1)) + n;
    const y = @divFloor(total, 12);
    const m = @mod(total, 12) + 1;
    return .{ .year = y, .month = m, .day = @min(dt.day, monthLength(y, m)) };
}

pub fn addYears(dt: Date, n: i64) Date {
    return addMonths(dt, n * 12);
}

pub fn diffDays(a: Date, b: Date) i64 {
    return b.days() - a.days();
}

pub fn dayOfYear(dt: Date) i64 {
    return dt.days() - daysFromCivil(dt.year, 1, 1) + 1;
}

/// Whole years/months/days from `birth` to `on` (decrement method).
/// Null when `on < birth`.
pub fn ageOn(birth: Date, on: Date) ?Age {
    if (on.days() < birth.days()) return null;
    var years = on.year - birth.year;
    var base = addYears(birth, years);
    if (base.days() > on.days()) {
        years -= 1;
        base = addYears(birth, years);
    }
    var months: i64 = 0;
    while (months < 11 and addMonths(base, months + 1).days() <= on.days()) months += 1;
    const cursor = addMonths(base, months);
    return .{ .years = years, .months = months, .days = on.days() - cursor.days() };
}

// ── text ───────────────────────────────────────────────────────────────

fn putPadded(buf: []u8, pos: *usize, v: u64, width_in: usize) void {
    var tmp: [20]u8 = undefined;
    var n: usize = 0;
    var x = v;
    if (x == 0) {
        tmp[n] = '0';
        n += 1;
    }
    while (x > 0) {
        tmp[n] = @intCast('0' + x % 10);
        n += 1;
        x /= 10;
    }
    var width = width_in;
    while (n < width) {
        if (pos.* >= buf.len) return;
        buf[pos.*] = '0';
        pos.* += 1;
        width -= 1;
    }
    var i = n;
    while (i > 0) {
        i -= 1;
        if (pos.* >= buf.len) return;
        buf[pos.*] = tmp[i];
        pos.* += 1;
    }
}

/// `YYYY-MM-DD` (year zero-padded to 4; years >9999 print wider).
pub fn formatDate(buf: []u8, dt: Date) []const u8 {
    var n: usize = 0;
    if (dt.year < 0) {
        if (n < buf.len) {
            buf[n] = '-';
            n += 1;
        }
        putPadded(buf, &n, @intCast(-dt.year), 4);
    } else {
        putPadded(buf, &n, @intCast(dt.year), 4);
    }
    if (n < buf.len) {
        buf[n] = '-';
        n += 1;
    }
    putPadded(buf, &n, @intCast(dt.month), 2);
    if (n < buf.len) {
        buf[n] = '-';
        n += 1;
    }
    putPadded(buf, &n, @intCast(dt.day), 2);
    return buf[0..n];
}

/// Days for a `YYYY-MM-DD…` prefix (histories timestamps), or null when
/// the date part is malformed. This is the canonical implementation;
/// `calc_state.parseIsoDays` delegates here.
pub fn parseIsoDays(s: []const u8) ?i64 {
    if (s.len < 10 or s[4] != '-' or s[7] != '-') return null;
    const y = std.fmt.parseInt(i64, s[0..4], 10) catch return null;
    const m = std.fmt.parseInt(i64, s[5..7], 10) catch return null;
    const d = std.fmt.parseInt(i64, s[8..10], 10) catch return null;
    if (!validDate(y, m, d)) return null;
    return daysFromCivil(y, m, d);
}

/// Strict whole-string `YYYY-MM-DD` parse (year 1..9999).
pub fn parseDate(s: []const u8) ?Date {
    if (s.len != 10) return null;
    const days = parseIsoDays(s) orelse return null;
    _ = days;
    return .{
        .year = std.fmt.parseInt(i64, s[0..4], 10) catch return null,
        .month = std.fmt.parseInt(i64, s[5..7], 10) catch return null,
        .day = std.fmt.parseInt(i64, s[8..10], 10) catch return null,
    };
}

// ── durations ──────────────────────────────────────────────────────────

/// Parse `-?H+:MM:SS` to seconds. Hours are 1+ digits; mm/ss 1–2 digits
/// and < 60. Trailing garbage, overflow, or wrong shape → null.
pub fn parseDuration(s: []const u8) ?i64 {
    var rest = s;
    var neg = false;
    if (rest.len > 0 and rest[0] == '-') {
        neg = true;
        rest = rest[1..];
    }
    const c1 = std.mem.indexOfScalar(u8, rest, ':') orelse return null;
    const c2_rel = std.mem.indexOfScalar(u8, rest[c1 + 1 ..], ':') orelse return null;
    const c2 = c1 + 1 + c2_rel;
    if (std.mem.indexOfScalar(u8, rest[c2 + 1 ..], ':') != null) return null;
    const hs = rest[0..c1];
    const ms = rest[c1 + 1 .. c2];
    const ss = rest[c2 + 1 ..];
    if (hs.len == 0 or hs.len > 15 or ms.len == 0 or ms.len > 2 or ss.len == 0 or ss.len > 2) return null;
    const h = std.fmt.parseInt(i64, hs, 10) catch return null;
    const m = std.fmt.parseInt(i64, ms, 10) catch return null;
    const sec = std.fmt.parseInt(i64, ss, 10) catch return null;
    if (m > 59 or sec > 59) return null;
    const total = std.math.mul(i64, h, 3600) catch return null;
    const total2 = std.math.add(i64, std.math.mul(i64, m, 60) catch return null, sec) catch return null;
    const sum = std.math.add(i64, total, total2) catch return null;
    return if (neg) -sum else sum;
}

/// Format seconds as `-?HH:MM:SS` (hours padded to ≥2 digits).
pub fn formatDuration(buf: []u8, total_secs: i64) []const u8 {
    var n: usize = 0;
    var v = total_secs;
    if (v < 0) {
        if (n < buf.len) {
            buf[n] = '-';
            n += 1;
        }
        v = -v;
    }
    putPadded(buf, &n, @intCast(@divTrunc(v, 3600)), 2);
    if (n < buf.len) {
        buf[n] = ':';
        n += 1;
    }
    putPadded(buf, &n, @intCast(@mod(@divTrunc(v, 60), 60)), 2);
    if (n < buf.len) {
        buf[n] = ':';
        n += 1;
    }
    putPadded(buf, &n, @intCast(@mod(v, 60)), 2);
    return buf[0..n];
}

test "dates: civil round-trip and known days" {
    const t = std.testing;
    try t.expectEqual(@as(i64, 0), daysFromCivil(1970, 1, 1));
    try t.expectEqual(@as(i64, 10957), daysFromCivil(2000, 1, 1));
    try t.expectEqual(@as(i64, 20801), daysFromCivil(2026, 12, 14));
    const samples = [_]Date{
        .{ .year = 1900, .month = 2, .day = 28 },
        .{ .year = 2000, .month = 2, .day = 29 },
        .{ .year = 9999, .month = 12, .day = 31 },
        .{ .year = 1, .month = 1, .day = 1 },
        .{ .year = 2024, .month = 2, .day = 29 },
        .{ .year = 2100, .month = 3, .day = 1 },
    };
    for (samples) |d| {
        const back = civilFromDays(d.days());
        try t.expectEqual(d.year, back.year);
        try t.expectEqual(d.month, back.month);
        try t.expectEqual(d.day, back.day);
    }
}

test "dates: weekday, validity, arithmetic" {
    const t = std.testing;
    const mon = Date{ .year = 2026, .month = 12, .day = 14 };
    try t.expectEqual(@as(u8, 0), mon.weekday()); // Monday
    try t.expectEqual(@as(u8, 3), weekdayOfDays(0)); // epoch Thursday
    try t.expect(validDate(2000, 2, 29));
    try t.expect(!validDate(2023, 2, 29));
    try t.expect(!validDate(1900, 2, 29));
    try t.expect(!validDate(2026, 13, 1));
    try t.expect(!validDate(2026, 4, 31));
    try t.expect(!validDate(0, 1, 1));
    const leap = addDays(.{ .year = 2024, .month = 2, .day = 28 }, 1);
    try t.expectEqual(@as(i64, 29), leap.day);
    try t.expectEqual(@as(i64, 3), leap.month);
    const clamped = addMonths(.{ .year = 2026, .month = 1, .day = 31 }, 1);
    try t.expectEqual(@as(i64, 2), clamped.month);
    try t.expectEqual(@as(i64, 28), clamped.day);
    const a = Date{ .year = 1990, .month = 5, .day = 17 };
    const b = Date{ .year = 2026, .month = 12, .day = 14 };
    try t.expectEqual(@as(i64, 2), diffDays(.{ .year = 2024, .month = 2, .day = 28 }, .{ .year = 2024, .month = 3, .day = 1 }));
    const age = ageOn(a, b).?;
    try t.expectEqual(@as(i64, 36), age.years);
    try t.expectEqual(@as(i64, 6), age.months);
    try t.expectEqual(@as(i64, 27), age.days);
    try t.expect(ageOn(b, a) == null);
    try t.expectEqual(@as(i64, 348), dayOfYear(b));
}

test "dates: parse/format text" {
    const t = std.testing;
    var buf: [32]u8 = undefined;
    const d = parseDate("2026-12-14").?;
    try t.expectEqualStrings("2026-12-14", formatDate(&buf, d));
    try t.expect(parseDate("2023-02-29") == null);
    try t.expect(parseDate("2026-12-14T00") == null);
    try t.expect(parseDate("2026-2-14") == null);
    try t.expectEqual(@as(?i64, 0), parseIsoDays("1970-01-01T00:00:00Z"));
    try t.expect(parseIsoDays("+2026-12-14") == null); // legacy broken writer format is rejected
    const feb = parseDate("0001-01-05").?;
    try t.expectEqualStrings("0001-01-05", formatDate(&buf, feb));
}

test "dates: durations" {
    const t = std.testing;
    var buf: [32]u8 = undefined;
    try t.expectEqual(@as(?i64, 9000), parseDuration("02:30:00"));
    try t.expectEqual(@as(?i64, -4500), parseDuration("-1:15:00"));
    try t.expectEqualStrings("04:15:00", formatDuration(&buf, 9000 + 9900));
    try t.expectEqualStrings("-01:15:00", formatDuration(&buf, -4500));
    try t.expectEqualStrings("00:00:05", formatDuration(&buf, 5));
    try t.expectEqualStrings("26:00:00", formatDuration(&buf, 93600));
    try t.expect(parseDuration("01:60:00") == null);
    try t.expect(parseDuration("01:00") == null);
    try t.expect(parseDuration("01:00:00:00") == null);
    try t.expect(parseDuration("9999999999999999:00:00") == null);
    try t.expect(parseDuration("ab:00:00") == null);
}
