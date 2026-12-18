//! Time calculator engine: duration arithmetic (add/subtract/multiply/divide
//! HH:MM[:SS] values), time-of-day ("clock") arithmetic and unit formatting.
//! Pure integer/f64 math: no clock access, no allocation.

const std = @import("std");
const dates = @import("dates");
const c = @import("c");

pub const Op = enum { add, sub, mul, div };

pub const ClockResult = struct {
    /// Wall-clock time of day after applying the duration (0..86399).
    secs_of_day: u32,
    /// Whole days shifted relative to A's day (floor).
    day_offset: i64,
    /// Unwrapped A +/- B in seconds.
    total_secs: i64,
};

pub const Err = enum {
    invalid_duration,
    invalid_time,
    invalid_number,
    div_zero,
    overflow,
    clock_op,
};

pub fn errMessage(e: Err) []const u8 {
    return switch (e) {
        .invalid_duration => "Invalid duration",
        .invalid_time => "Invalid time (use HH:MM)",
        .invalid_number => "Invalid number",
        .div_zero => "Divide by zero",
        .overflow => "Overflow",
        .clock_op => "Clock supports + and \u{2212}",
    };
}

pub const Result = union(enum) {
    duration: i64,
    clock: ClockResult,
    err: Err,
};

// ── parsing ────────────────────────────────────────────────────────────

fn parsePart(s: []const u8, max_digits: usize) ?u64 {
    if (s.len == 0 or s.len > max_digits) return null;
    var v: u64 = 0;
    for (s) |ch| {
        if (!std.ascii.isDigit(ch)) return null;
        v = v * 10 + (ch - '0');
    }
    return v;
}

const ColonParts = struct { a: []const u8, b: []const u8, c: ?[]const u8 };

fn splitColon(s: []const u8) ?ColonParts {
    const c1 = std.mem.indexOfScalar(u8, s, ':') orelse return null;
    const rest = s[c1 + 1 ..];
    if (std.mem.indexOfScalar(u8, rest, ':')) |c2| {
        const tail = rest[c2 + 1 ..];
        if (std.mem.indexOfScalar(u8, tail, ':') != null) return null;
        return .{ .a = s[0..c1], .b = rest[0..c2], .c = tail };
    }
    return .{ .a = s[0..c1], .b = rest, .c = null };
}

/// Parse a duration: `[-]H:MM` or `[-]H:MM:SS`. Hours are unbounded
/// (1–15 digits); minutes/seconds are 0–59. Signed seconds, or null.
pub fn parseDuration(s: []const u8) ?i64 {
    var t = std.mem.trim(u8, s, " \t\r\n");
    if (t.len == 0) return null;
    var neg = false;
    if (t[0] == '-' or t[0] == '+') {
        neg = t[0] == '-';
        t = t[1..];
    }
    const parts = splitColon(t) orelse return null;
    const h = parsePart(parts.a, 15) orelse return null;
    const m = parsePart(parts.b, 2) orelse return null;
    if (m > 59) return null;
    var sec: u64 = 0;
    if (parts.c) |cs| {
        sec = parsePart(cs, 2) orelse return null;
        if (sec > 59) return null;
    }
    const total = std.math.mul(i64, @intCast(h), 3600) catch return null;
    const mins = std.math.mul(i64, @intCast(m), 60) catch return null;
    const rem = std.math.add(i64, mins, @intCast(sec)) catch return null;
    const sum = std.math.add(i64, total, rem) catch return null;
    return if (neg) -sum else sum;
}

/// Parse a 24-hour clock time: `H:MM` or `H:MM:SS` (0–23 h, 0–59 m/s).
/// Returns seconds since midnight (0..86399), or null.
pub fn parseClock(s: []const u8) ?u32 {
    const t = std.mem.trim(u8, s, " \t\r\n");
    if (t.len == 0) return null;
    const parts = splitColon(t) orelse return null;
    const h = parsePart(parts.a, 2) orelse return null;
    if (h > 23) return null;
    const m = parsePart(parts.b, 2) orelse return null;
    if (m > 59) return null;
    var sec: u64 = 0;
    if (parts.c) |cs| {
        sec = parsePart(cs, 2) orelse return null;
        if (sec > 59) return null;
    }
    return @intCast(h * 3600 + m * 60 + sec);
}

/// Parse a plain decimal scalar for multiply/divide. Rejects empty input,
/// extra dots, and non-finite values.
pub fn parseScalar(s: []const u8) ?f64 {
    const t = std.mem.trim(u8, s, " \t\r\n");
    if (t.len == 0) return null;
    var i: usize = 0;
    if (t[0] == '-' or t[0] == '+') i = 1;
    var digits: usize = 0;
    var dots: usize = 0;
    while (i < t.len) : (i += 1) {
        const ch = t[i];
        if (std.ascii.isDigit(ch)) {
            digits += 1;
        } else if (ch == '.') {
            dots += 1;
            if (dots > 1) return null;
        } else return null;
    }
    if (digits == 0) return null;
    const v = std.fmt.parseFloat(f64, t) catch return null;
    if (!std.math.isFinite(v)) return null;
    return v;
}

// ── evaluation ─────────────────────────────────────────────────────────

/// Evaluate `A op B`. In duration mode `+`/`-` take two durations and
/// `*`/`/` take a duration times/divided by a scalar. In clock mode A is a
/// time of day and B is a signed duration (only `+`/`-` are meaningful).
/// Multiply/divide results are rounded to the nearest second (half away
/// from zero).
pub fn evaluate(op: Op, clock_mode: bool, a_text: []const u8, b_text: []const u8) Result {
    if (clock_mode) {
        if (op == .mul or op == .div) return .{ .err = .clock_op };
        const a = parseClock(a_text) orelse return .{ .err = .invalid_time };
        const b = parseDuration(b_text) orelse return .{ .err = .invalid_duration };
        const total: i64 = if (op == .add)
            std.math.add(i64, @as(i64, a), b) catch return .{ .err = .overflow }
        else
            std.math.sub(i64, @as(i64, a), b) catch return .{ .err = .overflow };
        const day_offset = @divFloor(total, 86400);
        const of_day: u32 = @intCast(@mod(total, 86400));
        return .{ .clock = .{ .secs_of_day = of_day, .day_offset = day_offset, .total_secs = total } };
    }
    const a = parseDuration(a_text) orelse return .{ .err = .invalid_duration };
    switch (op) {
        .add, .sub => {
            const b = parseDuration(b_text) orelse return .{ .err = .invalid_duration };
            const r = if (op == .add)
                std.math.add(i64, a, b) catch return .{ .err = .overflow }
            else
                std.math.sub(i64, a, b) catch return .{ .err = .overflow };
            return .{ .duration = r };
        },
        .mul, .div => {
            const k = parseScalar(b_text) orelse return .{ .err = .invalid_number };
            if (op == .div and k == 0) return .{ .err = .div_zero };
            const af: f64 = @floatFromInt(a);
            const f = if (op == .mul) af * k else af / k;
            if (!std.math.isFinite(f)) return .{ .err = .overflow };
            const r = @round(f);
            // 2^63 is the first f64 above i64 max; reject it and its negative.
            if (!(r >= -9223372036854775808.0 and r < 9223372036854775808.0)) return .{ .err = .overflow };
            return .{ .duration = @intFromFloat(r) };
        },
    }
}

// ── formatting ─────────────────────────────────────────────────────────

/// `-?HH:MM:SS` with hours zero-padded to at least two digits.
pub fn formatDuration(buf: []u8, secs: i64) []const u8 {
    return dates.formatDuration(buf, secs);
}

/// `-?Dd HH:MM:SS` (whole days plus the 24-hour remainder).
pub fn formatDays(buf: []u8, secs: i64) []const u8 {
    const neg = secs < 0;
    const mag: u64 = if (neg) @as(u64, @intCast(-(secs + 1))) + 1 else @intCast(secs);
    const days = mag / 86400;
    const rem: i64 = @intCast(mag % 86400);
    var rb: [32]u8 = undefined;
    const rtxt = dates.formatDuration(&rb, rem);
    return std.fmt.bufPrint(buf, "{s}{d}d {s}", .{ if (neg) "-" else "", days, rtxt }) catch "";
}

fn formatScaled(buf: []u8, secs: i64, divisor: f64) []const u8 {
    const v = @as(f64, @floatFromInt(secs)) / divisor;
    var tmp: [80]u8 = undefined;
    const s = std.fmt.bufPrint(&tmp, "{d:.10}", .{v}) catch return "";
    var end = s.len;
    if (std.mem.indexOfScalar(u8, s, '.') != null) {
        while (end > 0 and s[end - 1] == '0') end -= 1;
        if (end > 0 and s[end - 1] == '.') end -= 1;
    }
    var start: usize = 0;
    if (end == 2 and s[0] == '-' and s[1] == '0') start = 1;
    const out = s[start..end];
    const n = @min(out.len, buf.len);
    @memcpy(buf[0..n], out[0..n]);
    return buf[0..n];
}

/// Decimal hours (`15300 s` -> `4.25`), up to 10 fractional digits.
pub fn formatDecimalHours(buf: []u8, secs: i64) []const u8 {
    return formatScaled(buf, secs, 3600.0);
}

/// Decimal minutes (`15300 s` -> `255`), up to 10 fractional digits.
pub fn formatDecimalMinutes(buf: []u8, secs: i64) []const u8 {
    return formatScaled(buf, secs, 60.0);
}

/// Exact whole seconds as text.
pub fn formatSeconds(buf: []u8, secs: i64) []const u8 {
    return std.fmt.bufPrint(buf, "{d}", .{secs}) catch "";
}

/// `HH:MM:SS` (24-hour clock) for a seconds-of-day value.
pub fn formatClock(buf: []u8, secs_of_day: u32) []const u8 {
    return dates.formatDuration(buf, @intCast(secs_of_day % 86400));
}

/// `hh:MM:SS AM/PM` (12-hour clock).
pub fn formatClock12(buf: []u8, secs_of_day: u32) []const u8 {
    const s = secs_of_day % 86400;
    const h24 = s / 3600;
    const rest = s % 3600;
    const h12: u32 = if (h24 % 12 == 0) 12 else h24 % 12;
    var tb: [16]u8 = undefined;
    const ts = dates.formatDuration(&tb, @intCast(h12 * 3600 + rest));
    return std.fmt.bufPrint(buf, "{s} {s}", .{ ts, if (h24 < 12) "AM" else "PM" }) catch "";
}

/// `same day`, `+1 day`, `-2 days`, ...
pub fn formatDayOffset(buf: []u8, offset: i64) []const u8 {
    if (offset == 0) return "same day";
    const neg = offset < 0;
    const mag: u64 = if (neg) @as(u64, @intCast(-(offset + 1))) + 1 else @intCast(offset);
    return std.fmt.bufPrint(buf, "{s}{d} {s}", .{
        if (neg) "-" else "+",
        mag,
        if (mag == 1) "day" else "days",
    }) catch "";
}

// ── timezones ──────────────────────────────────────────────────────────

/// All IANA tzdata identifiers (tzdata 2026f: every Zone and Link, 598
/// names). Common zones come first so Up/Down starts with the usual
/// suspects; the remainder is alphabetical. Any other zone present in
/// the system tzdata can also be typed by hand.
pub const zones = [_][]const u8{
    "UTC",
    "Pacific/Honolulu",
    "America/Anchorage",
    "America/Los_Angeles",
    "America/Denver",
    "America/Phoenix",
    "America/Chicago",
    "America/New_York",
    "America/Toronto",
    "America/Halifax",
    "America/Mexico_City",
    "America/Bogota",
    "America/Lima",
    "America/Santiago",
    "America/Sao_Paulo",
    "America/Argentina/Buenos_Aires",
    "Europe/London",
    "Europe/Dublin",
    "Europe/Lisbon",
    "Europe/Paris",
    "Europe/Berlin",
    "Europe/Madrid",
    "Europe/Rome",
    "Europe/Amsterdam",
    "Europe/Stockholm",
    "Europe/Warsaw",
    "Europe/Kyiv",
    "Europe/Athens",
    "Europe/Istanbul",
    "Europe/Moscow",
    "Africa/Casablanca",
    "Africa/Lagos",
    "Africa/Cairo",
    "Africa/Johannesburg",
    "Africa/Nairobi",
    "Asia/Jerusalem",
    "Asia/Riyadh",
    "Asia/Dubai",
    "Asia/Tehran",
    "Asia/Karachi",
    "Asia/Kolkata",
    "Asia/Kathmandu",
    "Asia/Dhaka",
    "Asia/Bangkok",
    "Asia/Jakarta",
    "Asia/Singapore",
    "Asia/Hong_Kong",
    "Asia/Shanghai",
    "Asia/Taipei",
    "Asia/Seoul",
    "Asia/Tokyo",
    "Australia/Perth",
    "Australia/Adelaide",
    "Australia/Brisbane",
    "Australia/Sydney",
    "Pacific/Auckland",
    "Pacific/Fiji",
    "Africa/Abidjan",
    "Africa/Accra",
    "Africa/Addis_Ababa",
    "Africa/Algiers",
    "Africa/Asmara",
    "Africa/Asmera",
    "Africa/Bamako",
    "Africa/Bangui",
    "Africa/Banjul",
    "Africa/Bissau",
    "Africa/Blantyre",
    "Africa/Brazzaville",
    "Africa/Bujumbura",
    "Africa/Ceuta",
    "Africa/Conakry",
    "Africa/Dakar",
    "Africa/Dar_es_Salaam",
    "Africa/Djibouti",
    "Africa/Douala",
    "Africa/El_Aaiun",
    "Africa/Freetown",
    "Africa/Gaborone",
    "Africa/Harare",
    "Africa/Juba",
    "Africa/Kampala",
    "Africa/Khartoum",
    "Africa/Kigali",
    "Africa/Kinshasa",
    "Africa/Libreville",
    "Africa/Lome",
    "Africa/Luanda",
    "Africa/Lubumbashi",
    "Africa/Lusaka",
    "Africa/Malabo",
    "Africa/Maputo",
    "Africa/Maseru",
    "Africa/Mbabane",
    "Africa/Mogadishu",
    "Africa/Monrovia",
    "Africa/Ndjamena",
    "Africa/Niamey",
    "Africa/Nouakchott",
    "Africa/Ouagadougou",
    "Africa/Porto-Novo",
    "Africa/Sao_Tome",
    "Africa/Timbuktu",
    "Africa/Tripoli",
    "Africa/Tunis",
    "Africa/Windhoek",
    "America/Adak",
    "America/Anguilla",
    "America/Antigua",
    "America/Araguaina",
    "America/Argentina/Catamarca",
    "America/Argentina/ComodRivadavia",
    "America/Argentina/Cordoba",
    "America/Argentina/Jujuy",
    "America/Argentina/La_Rioja",
    "America/Argentina/Mendoza",
    "America/Argentina/Rio_Gallegos",
    "America/Argentina/Salta",
    "America/Argentina/San_Juan",
    "America/Argentina/San_Luis",
    "America/Argentina/Tucuman",
    "America/Argentina/Ushuaia",
    "America/Aruba",
    "America/Asuncion",
    "America/Atikokan",
    "America/Atka",
    "America/Bahia",
    "America/Bahia_Banderas",
    "America/Barbados",
    "America/Belem",
    "America/Belize",
    "America/Blanc-Sablon",
    "America/Boa_Vista",
    "America/Boise",
    "America/Buenos_Aires",
    "America/Cambridge_Bay",
    "America/Campo_Grande",
    "America/Cancun",
    "America/Caracas",
    "America/Catamarca",
    "America/Cayenne",
    "America/Cayman",
    "America/Chihuahua",
    "America/Ciudad_Juarez",
    "America/Coral_Harbour",
    "America/Cordoba",
    "America/Costa_Rica",
    "America/Coyhaique",
    "America/Creston",
    "America/Cuiaba",
    "America/Curacao",
    "America/Danmarkshavn",
    "America/Dawson",
    "America/Dawson_Creek",
    "America/Detroit",
    "America/Dominica",
    "America/Edmonton",
    "America/Eirunepe",
    "America/El_Salvador",
    "America/Ensenada",
    "America/Fort_Nelson",
    "America/Fort_Wayne",
    "America/Fortaleza",
    "America/Glace_Bay",
    "America/Godthab",
    "America/Goose_Bay",
    "America/Grand_Turk",
    "America/Grenada",
    "America/Guadeloupe",
    "America/Guatemala",
    "America/Guayaquil",
    "America/Guyana",
    "America/Havana",
    "America/Hermosillo",
    "America/Indiana/Indianapolis",
    "America/Indiana/Knox",
    "America/Indiana/Marengo",
    "America/Indiana/Petersburg",
    "America/Indiana/Tell_City",
    "America/Indiana/Vevay",
    "America/Indiana/Vincennes",
    "America/Indiana/Winamac",
    "America/Indianapolis",
    "America/Inuvik",
    "America/Iqaluit",
    "America/Jamaica",
    "America/Jujuy",
    "America/Juneau",
    "America/Kentucky/Louisville",
    "America/Kentucky/Monticello",
    "America/Knox_IN",
    "America/Kralendijk",
    "America/La_Paz",
    "America/Louisville",
    "America/Lower_Princes",
    "America/Maceio",
    "America/Managua",
    "America/Manaus",
    "America/Marigot",
    "America/Martinique",
    "America/Matamoros",
    "America/Mazatlan",
    "America/Mendoza",
    "America/Menominee",
    "America/Merida",
    "America/Metlakatla",
    "America/Miquelon",
    "America/Moncton",
    "America/Monterrey",
    "America/Montevideo",
    "America/Montreal",
    "America/Montserrat",
    "America/Nassau",
    "America/Nipigon",
    "America/Nome",
    "America/Noronha",
    "America/North_Dakota/Beulah",
    "America/North_Dakota/Center",
    "America/North_Dakota/New_Salem",
    "America/Nuuk",
    "America/Ojinaga",
    "America/Panama",
    "America/Pangnirtung",
    "America/Paramaribo",
    "America/Port-au-Prince",
    "America/Port_of_Spain",
    "America/Porto_Acre",
    "America/Porto_Velho",
    "America/Puerto_Rico",
    "America/Punta_Arenas",
    "America/Rainy_River",
    "America/Rankin_Inlet",
    "America/Recife",
    "America/Regina",
    "America/Resolute",
    "America/Rio_Branco",
    "America/Rosario",
    "America/Santa_Isabel",
    "America/Santarem",
    "America/Santo_Domingo",
    "America/Scoresbysund",
    "America/Shiprock",
    "America/Sitka",
    "America/St_Barthelemy",
    "America/St_Johns",
    "America/St_Kitts",
    "America/St_Lucia",
    "America/St_Thomas",
    "America/St_Vincent",
    "America/Swift_Current",
    "America/Tegucigalpa",
    "America/Thule",
    "America/Thunder_Bay",
    "America/Tijuana",
    "America/Tortola",
    "America/Vancouver",
    "America/Virgin",
    "America/Whitehorse",
    "America/Winnipeg",
    "America/Yakutat",
    "America/Yellowknife",
    "Antarctica/Casey",
    "Antarctica/Davis",
    "Antarctica/DumontDUrville",
    "Antarctica/Macquarie",
    "Antarctica/Mawson",
    "Antarctica/McMurdo",
    "Antarctica/Palmer",
    "Antarctica/Rothera",
    "Antarctica/South_Pole",
    "Antarctica/Syowa",
    "Antarctica/Troll",
    "Antarctica/Vostok",
    "Arctic/Longyearbyen",
    "Asia/Aden",
    "Asia/Almaty",
    "Asia/Amman",
    "Asia/Anadyr",
    "Asia/Aqtau",
    "Asia/Aqtobe",
    "Asia/Ashgabat",
    "Asia/Ashkhabad",
    "Asia/Atyrau",
    "Asia/Baghdad",
    "Asia/Bahrain",
    "Asia/Baku",
    "Asia/Barnaul",
    "Asia/Beirut",
    "Asia/Bishkek",
    "Asia/Brunei",
    "Asia/Calcutta",
    "Asia/Chita",
    "Asia/Choibalsan",
    "Asia/Chongqing",
    "Asia/Chungking",
    "Asia/Colombo",
    "Asia/Dacca",
    "Asia/Damascus",
    "Asia/Dili",
    "Asia/Dushanbe",
    "Asia/Famagusta",
    "Asia/Gaza",
    "Asia/Harbin",
    "Asia/Hebron",
    "Asia/Ho_Chi_Minh",
    "Asia/Hovd",
    "Asia/Irkutsk",
    "Asia/Istanbul",
    "Asia/Jayapura",
    "Asia/Kabul",
    "Asia/Kamchatka",
    "Asia/Kashgar",
    "Asia/Katmandu",
    "Asia/Khandyga",
    "Asia/Krasnoyarsk",
    "Asia/Kuala_Lumpur",
    "Asia/Kuching",
    "Asia/Kuwait",
    "Asia/Macao",
    "Asia/Macau",
    "Asia/Magadan",
    "Asia/Makassar",
    "Asia/Manila",
    "Asia/Muscat",
    "Asia/Nicosia",
    "Asia/Novokuznetsk",
    "Asia/Novosibirsk",
    "Asia/Omsk",
    "Asia/Oral",
    "Asia/Phnom_Penh",
    "Asia/Pontianak",
    "Asia/Pyongyang",
    "Asia/Qatar",
    "Asia/Qostanay",
    "Asia/Qyzylorda",
    "Asia/Rangoon",
    "Asia/Saigon",
    "Asia/Sakhalin",
    "Asia/Samarkand",
    "Asia/Srednekolymsk",
    "Asia/Tashkent",
    "Asia/Tbilisi",
    "Asia/Tel_Aviv",
    "Asia/Thimbu",
    "Asia/Thimphu",
    "Asia/Tomsk",
    "Asia/Ujung_Pandang",
    "Asia/Ulaanbaatar",
    "Asia/Ulan_Bator",
    "Asia/Urumqi",
    "Asia/Ust-Nera",
    "Asia/Vientiane",
    "Asia/Vladivostok",
    "Asia/Yakutsk",
    "Asia/Yangon",
    "Asia/Yekaterinburg",
    "Asia/Yerevan",
    "Atlantic/Azores",
    "Atlantic/Bermuda",
    "Atlantic/Canary",
    "Atlantic/Cape_Verde",
    "Atlantic/Faeroe",
    "Atlantic/Faroe",
    "Atlantic/Jan_Mayen",
    "Atlantic/Madeira",
    "Atlantic/Reykjavik",
    "Atlantic/South_Georgia",
    "Atlantic/St_Helena",
    "Atlantic/Stanley",
    "Australia/ACT",
    "Australia/Broken_Hill",
    "Australia/Canberra",
    "Australia/Currie",
    "Australia/Darwin",
    "Australia/Eucla",
    "Australia/Hobart",
    "Australia/LHI",
    "Australia/Lindeman",
    "Australia/Lord_Howe",
    "Australia/Melbourne",
    "Australia/NSW",
    "Australia/North",
    "Australia/Queensland",
    "Australia/South",
    "Australia/Tasmania",
    "Australia/Victoria",
    "Australia/West",
    "Australia/Yancowinna",
    "Brazil/Acre",
    "Brazil/DeNoronha",
    "Brazil/East",
    "Brazil/West",
    "CET",
    "CST6CDT",
    "Canada/Atlantic",
    "Canada/Central",
    "Canada/Eastern",
    "Canada/Mountain",
    "Canada/Newfoundland",
    "Canada/Pacific",
    "Canada/Saskatchewan",
    "Canada/Yukon",
    "Chile/Continental",
    "Chile/EasterIsland",
    "Cuba",
    "EET",
    "EST",
    "EST5EDT",
    "Egypt",
    "Eire",
    "Etc/GMT",
    "Etc/GMT+0",
    "Etc/GMT+1",
    "Etc/GMT+10",
    "Etc/GMT+11",
    "Etc/GMT+12",
    "Etc/GMT+2",
    "Etc/GMT+3",
    "Etc/GMT+4",
    "Etc/GMT+5",
    "Etc/GMT+6",
    "Etc/GMT+7",
    "Etc/GMT+8",
    "Etc/GMT+9",
    "Etc/GMT-0",
    "Etc/GMT-1",
    "Etc/GMT-10",
    "Etc/GMT-11",
    "Etc/GMT-12",
    "Etc/GMT-13",
    "Etc/GMT-14",
    "Etc/GMT-2",
    "Etc/GMT-3",
    "Etc/GMT-4",
    "Etc/GMT-5",
    "Etc/GMT-6",
    "Etc/GMT-7",
    "Etc/GMT-8",
    "Etc/GMT-9",
    "Etc/GMT0",
    "Etc/Greenwich",
    "Etc/UCT",
    "Etc/UTC",
    "Etc/Universal",
    "Etc/Zulu",
    "Europe/Andorra",
    "Europe/Astrakhan",
    "Europe/Belfast",
    "Europe/Belgrade",
    "Europe/Bratislava",
    "Europe/Brussels",
    "Europe/Bucharest",
    "Europe/Budapest",
    "Europe/Busingen",
    "Europe/Chisinau",
    "Europe/Copenhagen",
    "Europe/Gibraltar",
    "Europe/Guernsey",
    "Europe/Helsinki",
    "Europe/Isle_of_Man",
    "Europe/Jersey",
    "Europe/Kaliningrad",
    "Europe/Kiev",
    "Europe/Kirov",
    "Europe/Ljubljana",
    "Europe/Luxembourg",
    "Europe/Malta",
    "Europe/Mariehamn",
    "Europe/Minsk",
    "Europe/Monaco",
    "Europe/Nicosia",
    "Europe/Oslo",
    "Europe/Podgorica",
    "Europe/Prague",
    "Europe/Riga",
    "Europe/Samara",
    "Europe/San_Marino",
    "Europe/Sarajevo",
    "Europe/Saratov",
    "Europe/Simferopol",
    "Europe/Skopje",
    "Europe/Sofia",
    "Europe/Tallinn",
    "Europe/Tirane",
    "Europe/Tiraspol",
    "Europe/Ulyanovsk",
    "Europe/Uzhgorod",
    "Europe/Vaduz",
    "Europe/Vatican",
    "Europe/Vienna",
    "Europe/Vilnius",
    "Europe/Volgograd",
    "Europe/Zagreb",
    "Europe/Zaporozhye",
    "Europe/Zurich",
    "Factory",
    "GB",
    "GB-Eire",
    "GMT",
    "GMT+0",
    "GMT-0",
    "GMT0",
    "Greenwich",
    "HST",
    "Hongkong",
    "Iceland",
    "Indian/Antananarivo",
    "Indian/Chagos",
    "Indian/Christmas",
    "Indian/Cocos",
    "Indian/Comoro",
    "Indian/Kerguelen",
    "Indian/Mahe",
    "Indian/Maldives",
    "Indian/Mauritius",
    "Indian/Mayotte",
    "Indian/Reunion",
    "Iran",
    "Israel",
    "Jamaica",
    "Japan",
    "Kwajalein",
    "Libya",
    "MET",
    "MST",
    "MST7MDT",
    "Mexico/BajaNorte",
    "Mexico/BajaSur",
    "Mexico/General",
    "NZ",
    "NZ-CHAT",
    "Navajo",
    "PRC",
    "PST8PDT",
    "Pacific/Apia",
    "Pacific/Bougainville",
    "Pacific/Chatham",
    "Pacific/Chuuk",
    "Pacific/Easter",
    "Pacific/Efate",
    "Pacific/Enderbury",
    "Pacific/Fakaofo",
    "Pacific/Funafuti",
    "Pacific/Galapagos",
    "Pacific/Gambier",
    "Pacific/Guadalcanal",
    "Pacific/Guam",
    "Pacific/Johnston",
    "Pacific/Kanton",
    "Pacific/Kiritimati",
    "Pacific/Kosrae",
    "Pacific/Kwajalein",
    "Pacific/Majuro",
    "Pacific/Marquesas",
    "Pacific/Midway",
    "Pacific/Nauru",
    "Pacific/Niue",
    "Pacific/Norfolk",
    "Pacific/Noumea",
    "Pacific/Pago_Pago",
    "Pacific/Palau",
    "Pacific/Pitcairn",
    "Pacific/Pohnpei",
    "Pacific/Ponape",
    "Pacific/Port_Moresby",
    "Pacific/Rarotonga",
    "Pacific/Saipan",
    "Pacific/Samoa",
    "Pacific/Tahiti",
    "Pacific/Tarawa",
    "Pacific/Tongatapu",
    "Pacific/Truk",
    "Pacific/Wake",
    "Pacific/Wallis",
    "Pacific/Yap",
    "Poland",
    "Portugal",
    "ROC",
    "ROK",
    "Singapore",
    "Turkey",
    "UCT",
    "US/Alaska",
    "US/Aleutian",
    "US/Arizona",
    "US/Central",
    "US/East-Indiana",
    "US/Eastern",
    "US/Hawaii",
    "US/Indiana-Starke",
    "US/Michigan",
    "US/Mountain",
    "US/Pacific",
    "US/Samoa",
    "Universal",
    "W-SU",
    "WET",
    "Zulu",
};

pub fn zoneIndex(id: []const u8) ?usize {
    for (zones, 0..) |z, i| {
        if (std.mem.eql(u8, z, id)) return i;
    }
    return null;
}

pub const ZoneState = enum { ok, unknown, no_data };

/// tzdata directory used by libc (`TZDIR` if set, else /usr/share/zoneinfo).
fn zoneDir(buf: []u8) []const u8 {
    if (buf.len < 4) return "";
    const env = c.getenv("TZDIR");
    if (env != null) {
        const p: [*]const u8 = @ptrCast(env);
        var n: usize = 0;
        while (n + 2 < buf.len and p[n] != 0) : (n += 1) buf[n] = p[n];
        if (n > 0) {
            if (buf[n - 1] == '/') return buf[0..n];
            buf[n] = '/';
            n += 1;
            return buf[0..n];
        }
    }
    const def = "/usr/share/zoneinfo/";
    const n = @min(def.len, buf.len);
    @memcpy(buf[0..n], def[0..n]);
    return buf[0..n];
}

/// Validate an IANA zone name and check that its tzdata file is readable.
/// `UTC` works even without tzdata (POSIX fixed zone in libc).
pub fn zoneState(zone: []const u8) ZoneState {
    if (zone.len == 0 or zone.len > 96) return .unknown;
    if (zone[0] == '/' or zone[0] == '.') return .unknown;
    if (std.mem.indexOf(u8, zone, "..") != null) return .unknown;
    for (zone) |ch| {
        if (!(std.ascii.isAlphanumeric(ch) or ch == '/' or ch == '_' or ch == '-' or ch == '+')) return .unknown;
    }
    if (std.mem.eql(u8, zone, "UTC")) return .ok;
    var dir_buf: [256]u8 = undefined;
    const dir = zoneDir(&dir_buf);
    if (dir.len == 0) return .unknown;
    var dbuf: [260]u8 = undefined;
    const dn = @min(dir.len, dbuf.len - 1);
    @memcpy(dbuf[0..dn], dir[0..dn]);
    dbuf[dn] = 0;
    if (c.access(@ptrCast(&dbuf[0]), c.F_OK) != 0) return .no_data;
    var pbuf: [400]u8 = undefined;
    const ps = std.fmt.bufPrint(pbuf[0 .. pbuf.len - 1], "{s}{s}", .{ dir, zone }) catch return .unknown;
    pbuf[ps.len] = 0;
    return if (c.access(@ptrCast(&pbuf[0]), c.R_OK) == 0) .ok else .unknown;
}

pub const Zoned = struct {
    year: i64 = 1970,
    month: u8 = 1,
    day: u8 = 1,
    hour: u8 = 0,
    minute: u8 = 0,
    second: u8 = 0,
    offset_secs: i32 = 0,
    abbr_buf: [16]u8 = @splat(0),
    abbr_len: u8 = 0,

    pub fn abbr(self: *const Zoned) []const u8 {
        return self.abbr_buf[0..self.abbr_len];
    }
};

pub const ZoneConversion = struct {
    epoch: i64,
    src: Zoned,
    dst: Zoned,
    utc: Zoned,

    /// Target offset minus source offset, in seconds.
    pub fn shiftSecs(self: *const ZoneConversion) i32 {
        return self.dst.offset_secs - self.src.offset_secs;
    }
};

pub const ZoneErr = enum { invalid_time, invalid_date, unknown_zone, no_tzdata, overflow };

pub fn zoneErrMessage(e: ZoneErr) []const u8 {
    return switch (e) {
        .invalid_time => "Invalid time (use HH:MM)",
        .invalid_date => "Invalid date (use YYYY-MM-DD)",
        .unknown_zone => "Unknown timezone",
        .no_tzdata => "Timezone data not found",
        .overflow => "Date out of range",
    };
}

pub const ZoneOutcome = union(enum) {
    ok: ZoneConversion,
    err: ZoneErr,
};

fn clampI64(v: i64, lo: i64, hi: i64) i64 {
    return @min(@max(v, lo), hi);
}

fn zonedFromTm(tm: c.struct_tm, override_abbr: ?[]const u8) Zoned {
    var z = Zoned{};
    z.year = @as(i64, @intCast(tm.tm_year)) + 1900;
    z.month = @intCast(clampI64(@as(i64, tm.tm_mon) + 1, 1, 12));
    z.day = @intCast(clampI64(@as(i64, tm.tm_mday), 1, 31));
    z.hour = @intCast(clampI64(@as(i64, tm.tm_hour), 0, 23));
    z.minute = @intCast(clampI64(@as(i64, tm.tm_min), 0, 59));
    z.second = @intCast(clampI64(@as(i64, tm.tm_sec), 0, 59));
    z.offset_secs = @intCast(clampI64(@as(i64, tm.tm_gmtoff), -86400, 86400));
    if (override_abbr) |s| {
        const n = @min(s.len, z.abbr_buf.len);
        @memcpy(z.abbr_buf[0..n], s[0..n]);
        z.abbr_len = @intCast(n);
    } else if (tm.tm_zone != null) {
        const zp: [*]const u8 = @ptrCast(tm.tm_zone);
        var n: usize = 0;
        while (n < z.abbr_buf.len and zp[n] != 0) : (n += 1) {
            z.abbr_buf[n] = zp[n];
        }
        z.abbr_len = @intCast(n);
    }
    return z;
}

/// Point libc's timezone machinery at an IANA zone name. The app is
/// single-threaded and nothing else calls localtime()/mktime(), so using
/// the process TZ variable is safe; DST rules (including POSIX future
/// rules) come from the system tzdata.
fn applyZone(zone: []const u8) bool {
    if (zone.len >= 120) return false;
    var zbuf: [128]u8 = undefined;
    @memcpy(zbuf[0..zone.len], zone);
    zbuf[zone.len] = 0;
    const zname: [*:0]const u8 = @ptrCast(&zbuf[0]);
    if (c.setenv("TZ", zname, 1) != 0) return false;
    c.tzset();
    return true;
}

/// Convert a local wall-clock time on a date in `from_zone` to `to_zone`,
/// honoring DST rules from the system timezone database.
pub fn convertZone(time_text: []const u8, date_text: []const u8, from_zone: []const u8, to_zone: []const u8) ZoneOutcome {
    const secs = parseClock(time_text) orelse return .{ .err = .invalid_time };
    const dt = dates.parseDate(date_text) orelse return .{ .err = .invalid_date };
    switch (zoneState(from_zone)) {
        .ok => {},
        .unknown => return .{ .err = .unknown_zone },
        .no_data => return .{ .err = .no_tzdata },
    }
    switch (zoneState(to_zone)) {
        .ok => {},
        .unknown => return .{ .err = .unknown_zone },
        .no_data => return .{ .err = .no_tzdata },
    }
    if (!applyZone(from_zone)) return .{ .err = .no_tzdata };
    var tm: c.struct_tm = std.mem.zeroes(c.struct_tm);
    tm.tm_year = @intCast(dt.year - 1900);
    tm.tm_mon = @intCast(dt.month - 1);
    tm.tm_mday = @intCast(dt.day);
    tm.tm_hour = @intCast(secs / 3600);
    tm.tm_min = @intCast((secs % 3600) / 60);
    tm.tm_sec = @intCast(secs % 60);
    tm.tm_isdst = -1;
    const t = c.mktime(&tm);
    if (t == -1) return .{ .err = .overflow };
    var src_tm: c.struct_tm = undefined;
    if (c.localtime_r(&t, &src_tm) == null) return .{ .err = .overflow };
    var utc_tm: c.struct_tm = undefined;
    if (c.gmtime_r(&t, &utc_tm) == null) return .{ .err = .overflow };
    if (!applyZone(to_zone)) return .{ .err = .no_tzdata };
    var dst_tm: c.struct_tm = undefined;
    if (c.localtime_r(&t, &dst_tm) == null) return .{ .err = .overflow };
    return .{ .ok = .{
        .epoch = @intCast(t),
        .src = zonedFromTm(src_tm, null),
        .dst = zonedFromTm(dst_tm, null),
        .utc = zonedFromTm(utc_tm, "UTC"),
    } };
}

/// `UTC+05:30` / `UTC−05:00` (Unicode minus).
pub fn formatOffset(buf: []u8, offset_secs: i32) []const u8 {
    const neg = offset_secs < 0;
    const mag: u32 = @intCast(if (neg) -offset_secs else offset_secs);
    const h: u32 = mag / 3600;
    const m: u32 = (mag % 3600) / 60;
    const s: u32 = mag % 60;
    const sign: []const u8 = if (neg) "\u{2212}" else "+";
    if (s != 0) {
        return std.fmt.bufPrint(buf, "UTC{s}{d:0>2}:{d:0>2}:{d:0>2}", .{ sign, h, m, s }) catch "";
    }
    return std.fmt.bufPrint(buf, "UTC{s}{d:0>2}:{d:0>2}", .{ sign, h, m }) catch "";
}

/// Signed hour difference between zones: `same`, `+05:30`, `−03:00`.
pub fn formatOffsetDelta(buf: []u8, delta_secs: i32) []const u8 {
    if (delta_secs == 0) return "same";
    const neg = delta_secs < 0;
    const mag: u32 = @intCast(if (neg) -delta_secs else delta_secs);
    const h: u32 = mag / 3600;
    const m: u32 = (mag % 3600) / 60;
    const s: u32 = mag % 60;
    const sign: []const u8 = if (neg) "\u{2212}" else "+";
    if (s != 0) {
        return std.fmt.bufPrint(buf, "{s}{d:0>2}:{d:0>2}:{d:0>2}", .{ sign, h, m, s }) catch "";
    }
    return std.fmt.bufPrint(buf, "{s}{d:0>2}:{d:0>2}", .{ sign, h, m }) catch "";
}

/// `HH:MM:SS` for a zoned wall-clock time.
pub fn formatZonedTime(buf: []u8, z: Zoned) []const u8 {
    const secs: i64 = @as(i64, z.hour) * 3600 + @as(i64, z.minute) * 60 + @as(i64, z.second);
    return dates.formatDuration(buf, secs);
}

/// `YYYY-MM-DD` for a zoned wall-clock date.
pub fn formatZonedDate(buf: []u8, z: Zoned) []const u8 {
    return dates.formatDate(buf, .{ .year = z.year, .month = z.month, .day = z.day });
}

/// Monday=0..Sunday=6 for a zoned wall-clock date.
pub fn zonedWeekday(z: Zoned) u8 {
    return dates.weekdayOfDays(dates.daysFromCivil(z.year, z.month, z.day));
}

// ── tests ──────────────────────────────────────────────────────────────

test "timecalc: parse durations and clock times" {
    const t = std.testing;
    try t.expectEqual(@as(?i64, 9000), parseDuration("02:30:00"));
    try t.expectEqual(@as(?i64, 9000), parseDuration("2:30"));
    try t.expectEqual(@as(?i64, -4500), parseDuration("-1:15"));
    try t.expectEqual(@as(?i64, 93600), parseDuration("26:00:00"));
    try t.expectEqual(@as(?i64, 330), parseDuration(" +0:05:30 "));
    try t.expectEqual(@as(?i64, 3600), parseDuration("01:00"));
    try t.expect(parseDuration("01:60:00") == null);
    try t.expect(parseDuration("01:00:00:00") == null);
    try t.expect(parseDuration("01:00:60") == null);
    try t.expect(parseDuration("ab:00:00") == null);
    try t.expect(parseDuration("") == null);
    try t.expect(parseDuration(":00:00") == null);
    try t.expect(parseDuration("9999999999999999:00:00") == null);

    try t.expectEqual(@as(?u32, 0), parseClock("0:00"));
    try t.expectEqual(@as(?u32, 32700), parseClock("9:05"));
    try t.expectEqual(@as(?u32, 86399), parseClock("23:59:59"));
    try t.expectEqual(@as(?u32, 53400), parseClock("14:50"));
    try t.expect(parseClock("24:00") == null);
    try t.expect(parseClock("12:60") == null);
    try t.expect(parseClock("12:00:60") == null);
    try t.expect(parseClock("-1:00") == null);
    try t.expect(parseClock("noon") == null);
    try t.expect(parseClock("") == null);
}

test "timecalc: duration arithmetic and rounding" {
    const t = std.testing;
    const add = evaluate(.add, false, "01:30:00", "02:45:00");
    try t.expectEqual(@as(i64, 15300), add.duration);
    const sub = evaluate(.sub, false, "01:00:00", "02:30:00");
    try t.expectEqual(@as(i64, -5400), sub.duration);
    const mul = evaluate(.mul, false, "01:30:00", "2.5");
    try t.expectEqual(@as(i64, 13500), mul.duration);
    const div = evaluate(.div, false, "01:00:00", "4");
    try t.expectEqual(@as(i64, 900), div.duration);
    // Half-away-from-zero rounding on fractional seconds.
    try t.expectEqual(@as(i64, 2), evaluate(.mul, false, "00:00:01", "1.5").duration);
    try t.expectEqual(@as(i64, -2), evaluate(.mul, false, "00:00:01", "-1.5").duration);
    try t.expectEqual(@as(i64, -8), evaluate(.div, false, "00:00:01", "-0.125").duration);

    try t.expectEqual(Err.div_zero, evaluate(.div, false, "01:00:00", "0").err);
    try t.expectEqual(Err.invalid_number, evaluate(.mul, false, "01:00:00", "1:30").err);
    try t.expectEqual(Err.invalid_duration, evaluate(.add, false, "nope", "01:00:00").err);
    try t.expectEqual(Err.invalid_duration, evaluate(.add, false, "01:00:00", "1").err);
    try t.expectEqual(Err.overflow, evaluate(.mul, false, "01:00:00", "999999999999999999").err);
    try t.expectEqual(Err.invalid_number, evaluate(.mul, false, "01:00:00", "1e300").err);
}

test "timecalc: clock arithmetic with day offsets" {
    const t = std.testing;
    const r1 = evaluate(.add, true, "23:30:00", "01:00:00");
    try t.expectEqual(@as(u32, 1800), r1.clock.secs_of_day);
    try t.expectEqual(@as(i64, 1), r1.clock.day_offset);
    try t.expectEqual(@as(i64, 88200), r1.clock.total_secs);

    const r2 = evaluate(.sub, true, "01:00", "02:00");
    try t.expectEqual(@as(u32, 23 * 3600), r2.clock.secs_of_day);
    try t.expectEqual(@as(i64, -1), r2.clock.day_offset);
    try t.expectEqual(@as(i64, -3600), r2.clock.total_secs);

    const r3 = evaluate(.add, true, "09:30", "02:45:00");
    try t.expectEqual(@as(u32, 12 * 3600 + 15 * 60), r3.clock.secs_of_day);
    try t.expectEqual(@as(i64, 0), r3.clock.day_offset);

    try t.expectEqual(Err.clock_op, evaluate(.mul, true, "09:30", "2").err);
    try t.expectEqual(Err.invalid_time, evaluate(.add, true, "25:00", "01:00:00").err);
    try t.expectEqual(Err.invalid_duration, evaluate(.add, true, "09:30", "soon").err);
}

test "timecalc: formatting helpers" {
    const t = std.testing;
    var b: [80]u8 = undefined;
    try t.expectEqualStrings("04:15:00", formatDuration(&b, 15300));
    try t.expectEqualStrings("-01:30:00", formatDuration(&b, -5400));
    try t.expectEqualStrings("0d 04:15:00", formatDays(&b, 15300));
    try t.expectEqualStrings("1d 01:00:00", formatDays(&b, 90000));
    try t.expectEqualStrings("-1d 01:00:00", formatDays(&b, -90000));
    try t.expectEqualStrings("4.25", formatDecimalHours(&b, 15300));
    try t.expectEqualStrings("0", formatDecimalHours(&b, 0));
    try t.expectEqualStrings("0.0002777778", formatDecimalHours(&b, 1));
    try t.expectEqualStrings("-1.5", formatDecimalHours(&b, -5400));
    try t.expectEqualStrings("255", formatDecimalMinutes(&b, 15300));
    try t.expectEqualStrings("15300", formatSeconds(&b, 15300));
    try t.expectEqualStrings("23:59:59", formatClock(&b, 86399));
    try t.expectEqualStrings("12:00:00 AM", formatClock12(&b, 0));
    try t.expectEqualStrings("12:00:00 PM", formatClock12(&b, 12 * 3600));
    try t.expectEqualStrings("01:05:09 PM", formatClock12(&b, 13 * 3600 + 5 * 60 + 9));
    try t.expectEqualStrings("same day", formatDayOffset(&b, 0));
    try t.expectEqualStrings("+1 day", formatDayOffset(&b, 1));
    try t.expectEqualStrings("-2 days", formatDayOffset(&b, -2));
    try t.expectEqualStrings("UTC\u{2212}05:00", formatOffset(&b, -18000));
    try t.expectEqualStrings("UTC+05:30", formatOffset(&b, 19800));
    try t.expectEqualStrings("UTC+00:00", formatOffset(&b, 0));
    try t.expectEqualStrings("same", formatOffsetDelta(&b, 0));
    try t.expectEqualStrings("+05:30", formatOffsetDelta(&b, 19800));
    try t.expectEqualStrings("\u{2212}03:30", formatOffsetDelta(&b, -12600));
}

test "timecalc: zone validation and errors" {
    const t = std.testing;
    try t.expectEqual(ZoneState.ok, zoneState("UTC"));
    try t.expectEqual(ZoneState.unknown, zoneState(""));
    try t.expectEqual(ZoneState.unknown, zoneState("../etc/passwd"));
    try t.expectEqual(ZoneState.unknown, zoneState("/etc/passwd"));
    try t.expectEqual(ZoneState.unknown, zoneState("Mars/Olympus"));
    try t.expectEqual(ZoneErr.invalid_time, convertZone("25:00", "2026-01-01", "UTC", "UTC").err);
    try t.expectEqual(ZoneErr.invalid_date, convertZone("12:00", "2026-02-30", "UTC", "UTC").err);
    try t.expectEqual(ZoneErr.unknown_zone, convertZone("12:00", "2026-01-01", "Not/AZone", "UTC").err);
    try t.expectEqual(ZoneErr.unknown_zone, convertZone("12:00", "2026-01-01", "UTC", "Not/AZone").err);
    // UTC works even without tzdata.
    const self = convertZone("12:00", "2026-01-01", "UTC", "UTC").ok;
    try t.expectEqual(@as(u8, 12), self.dst.hour);
    try t.expectEqual(@as(u8, 1), self.dst.day);
    try t.expectEqual(@as(i64, 2026), self.utc.year);
    try t.expectEqualStrings("UTC", self.dst.abbr());
    try t.expectEqual(@as(i32, 0), self.shiftSecs());
}

test "timecalc: full IANA zone list" {
    const t = std.testing;
    try t.expect(zones.len >= 590);
    const samples = [_][]const u8{
        "UTC",              "Pacific/Honolulu",
        "America/New_York", "Europe/London",
        "Europe/Kyiv",      "Asia/Kolkata",
        "Asia/Kathmandu",   "Asia/Tokyo",
        "Pacific/Chatham",  "America/Indiana/Indianapolis",
        "Antarctica/Troll", "US/Eastern",
        "Etc/GMT+5",        "GMT",
        "Factory",          "America/Argentina/ComodRivadavia",
    };
    for (samples) |z| try t.expect(zoneIndex(z) != null);
    // Every identifier is unique.
    for (zones, 0..) |a, i| {
        for (zones[i + 1 ..]) |b| {
            try t.expect(!std.mem.eql(u8, a, b));
        }
    }
}

test "timecalc: timezone conversion with DST" {
    const t = std.testing;
    const needed = [_][]const u8{
        "America/New_York",
        "Europe/London",
        "Asia/Kolkata",
        "Asia/Tokyo",
        "Pacific/Auckland",
        "America/Los_Angeles",
    };
    for (needed) |z| {
        if (zoneState(z) != .ok) return error.SkipZigTest;
    }
    // Winter: New York EST (UTC-5), London GMT (UTC+0).
    const winter = convertZone("12:00:00", "2026-01-15", "America/New_York", "Europe/London").ok;
    try t.expectEqual(@as(u8, 17), winter.dst.hour);
    try t.expectEqual(@as(i32, -18000), winter.src.offset_secs);
    try t.expectEqual(@as(i32, 0), winter.dst.offset_secs);
    try t.expectEqualStrings("EST", winter.src.abbr());
    try t.expectEqualStrings("GMT", winter.dst.abbr());
    try t.expectEqual(@as(i32, 18000), winter.shiftSecs());
    var db: [32]u8 = undefined;
    try t.expectEqualStrings("2026-01-15", formatZonedDate(&db, winter.dst));
    try t.expectEqualStrings("17:00:00", formatZonedTime(&db, winter.dst));

    // Summer: New York EDT (UTC-4), London BST (UTC+1) — same 5h shift.
    const summer = convertZone("12:00:00", "2026-07-15", "America/New_York", "Europe/London").ok;
    try t.expectEqual(@as(u8, 17), summer.dst.hour);
    try t.expectEqual(@as(i32, -14400), summer.src.offset_secs);
    try t.expectEqual(@as(i32, 3600), summer.dst.offset_secs);
    try t.expectEqualStrings("EDT", summer.src.abbr());
    try t.expectEqualStrings("BST", summer.dst.abbr());

    // Half-hour offsets: Kolkata IST (+5:30) -> Tokyo JST (+9).
    const india = convertZone("09:00:00", "2026-06-01", "Asia/Kolkata", "Asia/Tokyo").ok;
    try t.expectEqual(@as(u8, 12), india.dst.hour);
    try t.expectEqual(@as(u8, 30), india.dst.minute);
    try t.expectEqual(@as(i32, 19800), india.src.offset_secs);
    try t.expectEqual(@as(i32, 32400), india.dst.offset_secs);
    try t.expectEqual(@as(i32, 12600), india.shiftSecs());

    // Date line / day rollback: Auckland NZDT (+13) -> Los Angeles PST (-8).
    const akl = convertZone("09:00:00", "2026-12-18", "Pacific/Auckland", "America/Los_Angeles").ok;
    try t.expectEqual(@as(i64, 2026), akl.dst.year);
    try t.expectEqual(@as(u8, 12), akl.dst.month);
    try t.expectEqual(@as(u8, 17), akl.dst.day);
    try t.expectEqual(@as(u8, 12), akl.dst.hour);
    try t.expectEqual(@as(u8, 18), akl.src.day);
    try t.expectEqual(@as(u8, 20), akl.utc.hour);
    try t.expectEqual(@as(u8, 17), akl.utc.day);
    try t.expectEqual(@as(i32, 13 * 3600), akl.src.offset_secs);
    try t.expectEqual(@as(i32, -8 * 3600), akl.dst.offset_secs);

    // US DST starts 2026-03-08; UK DST starts 2026-03-29.
    const dst = convertZone("03:30:00", "2026-03-08", "America/New_York", "Europe/London").ok;
    try t.expectEqual(@as(i32, -14400), dst.src.offset_secs);
    try t.expectEqual(@as(i32, 0), dst.dst.offset_secs);
    try t.expectEqual(@as(u8, 7), dst.dst.hour);
    try t.expectEqual(@as(u8, 30), dst.dst.minute);
}
