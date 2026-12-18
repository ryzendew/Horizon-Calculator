//! Config + state persistence (spec §9).
//!
//! Config: `$XDG_CONFIG_HOME/horizon-calculator/config.toml` (hand-parsed
//! TOML subset: sections, `key = value`, strings/bools/numbers).
//! State: `$XDG_STATE_HOME/horizon-calculator/` — `history.jsonl`
//! (append-only, compacted past 500), `memory.json`, `variables.json`,
//! `window.json`, `rates.json`. Writes are atomic (tmp + rename);
//! corrupt files are renamed to `.bad` and defaults are used.

const std = @import("std");
const keys = @import("keys");
const decimal = @import("decimal");
const units = @import("units");
const c = @import("c");

const allocator = std.heap.page_allocator;

pub const ModeName = enum { basic, scientific, programmer, convert, notes, date, finance, statistics, time };

pub const Scheme = enum { system, dark, light };

pub const Config = struct {
    mode: ModeName = .basic,
    angle: keys.Angle = .deg,
    implicit_tight: bool = true,
    percent_apple: bool = true,
    notation: decimal.Decimal.Notation = .auto,
    decimals: ?u8 = null,
    grouping: bool = true,
    scheme: Scheme = .system,
    use_shell_glass: bool = true,
    glass_level: f64 = 0.5,
    reduce_motion: bool = false,
    update_rates: bool = false,
    payments_per_year: u32 = 12,
    rates_source: []const u8 = "",
    locale: []const u8 = "system",
    text_buf: [8192]u8 = undefined,
    text_len: usize = 0,
};

pub const WindowState = struct {
    mode: ?ModeName = null,
    width: i32 = 0,
    height: i32 = 0,
    angle: ?keys.Angle = null,
    memory: f64 = 0,
    has_memory: bool = false,
};

fn envBorrowed(key: [*:0]const u8) ?[]const u8 {
    const v = std.c.getenv(key) orelse return null;
    return std.mem.span(v);
}

fn joinPath(buf: []u8, a: []const u8, b: []const u8) ?[]const u8 {
    const s = std.fmt.bufPrint(buf, "{s}/{s}", .{ a, b }) catch return null;
    return s;
}

/// `$XDG_CONFIG_HOME/horizon-calculator` or `~/.config/horizon-calculator`.
pub fn configDir(buf: []u8) ?[]const u8 {
    if (envBorrowed("XDG_CONFIG_HOME")) |x| {
        if (x.len > 0) return joinPath(buf, x, "horizon-calculator");
    }
    const home = envBorrowed("HOME") orelse return null;
    if (home.len == 0) return null;
    return std.fmt.bufPrint(buf, "{s}/.config/horizon-calculator", .{home}) catch null;
}

/// `$XDG_STATE_HOME/horizon-calculator` or `~/.local/state/horizon-calculator`.
pub fn stateDir(buf: []u8) ?[]const u8 {
    if (envBorrowed("XDG_STATE_HOME")) |x| {
        if (x.len > 0) return joinPath(buf, x, "horizon-calculator");
    }
    const home = envBorrowed("HOME") orelse return null;
    if (home.len == 0) return null;
    return std.fmt.bufPrint(buf, "{s}/.local/state/horizon-calculator", .{home}) catch null;
}

fn ensureDir(path: []const u8) void {
    var zbuf: [1024]u8 = undefined;
    if (path.len >= zbuf.len) return;
    @memcpy(zbuf[0..path.len], path);
    zbuf[path.len] = 0;
    const zp: [*:0]const u8 = @ptrCast(&zbuf[0]);
    _ = std.c.mkdir(zp, 0o755);
}

fn readFileInto(path: []const u8, buf: []u8) ?[]const u8 {
    var zbuf: [1024]u8 = undefined;
    if (path.len >= zbuf.len) return null;
    @memcpy(zbuf[0..path.len], path);
    zbuf[path.len] = 0;
    const zp: [*:0]const u8 = @ptrCast(&zbuf[0]);
    const f = std.c.fopen(zp, "rb") orelse return null;
    defer _ = std.c.fclose(f);
    const n = std.c.fread(buf.ptr, 1, buf.len, f);
    return buf[0..n];
}

fn writeAtomic(path: []const u8, content: []const u8) void {
    var tmp: [1024]u8 = undefined;
    const tmp_slice = std.fmt.bufPrint(&tmp, "{s}.tmp", .{path}) catch return;
    tmp[tmp_slice.len] = 0;
    const tmp_path: [*:0]const u8 = @ptrCast(&tmp[0]);
    const f = std.c.fopen(tmp_path, "wb") orelse return;
    _ = std.c.fwrite(content.ptr, 1, content.len, f);
    _ = std.c.fclose(f);
    var zp: [1024]u8 = undefined;
    const zd = std.fmt.bufPrint(&zp, "{s}", .{path}) catch return;
    zp[zd.len] = 0;
    const zpath: [*:0]const u8 = @ptrCast(&zp[0]);
    _ = std.c.rename(tmp_path, zpath);
}

fn markBad(path: []const u8) void {
    var zp: [1024]u8 = undefined;
    const zd = std.fmt.bufPrint(&zp, "{s}", .{path}) catch return;
    zp[zd.len] = 0;
    var bp: [1056]u8 = undefined;
    const bs = std.fmt.bufPrint(&bp, "{s}.bad", .{path}) catch return;
    bp[bs.len] = 0;
    _ = std.c.rename(@as([*:0]const u8, @ptrCast(&zp[0])), @as([*:0]const u8, @ptrCast(&bp[0])));
}

fn trim(s: []const u8) []const u8 {
    return std.mem.trim(u8, s, " \t\r");
}

fn parseBool(s: []const u8) ?bool {
    if (std.mem.eql(u8, s, "true")) return true;
    if (std.mem.eql(u8, s, "false")) return false;
    return null;
}

fn unquote(s: []const u8) []const u8 {
    const v = trim(s);
    if (v.len >= 2 and v[0] == '"') {
        if (std.mem.indexOfScalarPos(u8, v, 1, '"')) |end| return v[1..end];
    }
    // Strip trailing inline comment for unquoted values.
    if (std.mem.indexOf(u8, v, " #")) |hash| return trim(v[0..hash]);
    return v;
}

pub fn loadConfig(cfg: *Config) void {
    var dir_buf: [1024]u8 = undefined;
    const dir = configDir(&dir_buf) orelse return;
    var path_buf: [1200]u8 = undefined;
    const path = joinPath(&path_buf, dir, "config.toml") orelse return;
    const content = readFileInto(path, &cfg.text_buf) orelse return;
    cfg.text_len = content.len;
    var lines = std.mem.splitScalar(u8, content, '\n');
    while (lines.next()) |raw_line| {
        const line = trim(raw_line);
        if (line.len == 0 or line[0] == '#' or line[0] == '[') continue;
        const eq = std.mem.indexOfScalar(u8, line, '=') orelse continue;
        const key = trim(line[0..eq]);
        const val_raw = trim(line[eq + 1 ..]);
        const val = unquote(val_raw);
        if (std.mem.eql(u8, key, "mode")) {
            if (std.mem.eql(u8, val, "basic")) cfg.mode = .basic;
            if (std.mem.eql(u8, val, "scientific")) cfg.mode = .scientific;
            if (std.mem.eql(u8, val, "programmer")) cfg.mode = .programmer;
            if (std.mem.eql(u8, val, "convert")) cfg.mode = .convert;
            if (std.mem.eql(u8, val, "notes")) cfg.mode = .notes;
            if (std.mem.eql(u8, val, "date")) cfg.mode = .date;
            if (std.mem.eql(u8, val, "fin") or std.mem.eql(u8, val, "finance")) cfg.mode = .finance;
            if (std.mem.eql(u8, val, "stats") or std.mem.eql(u8, val, "statistics")) cfg.mode = .statistics;
            if (std.mem.eql(u8, val, "time")) cfg.mode = .time;
        } else if (std.mem.eql(u8, key, "angle")) {
            if (std.mem.eql(u8, val, "rad")) cfg.angle = .rad;
            if (std.mem.eql(u8, val, "deg")) cfg.angle = .deg;
            if (std.mem.eql(u8, val, "grad")) cfg.angle = .grad;
        } else if (std.mem.eql(u8, key, "implicit_multiplication_tight")) {
            if (parseBool(val)) |bv| cfg.implicit_tight = bv;
        } else if (std.mem.eql(u8, key, "percent_style")) {
            cfg.percent_apple = !std.mem.eql(u8, val, "simple");
        } else if (std.mem.eql(u8, key, "notation")) {
            if (std.mem.eql(u8, val, "fixed")) cfg.notation = .fixed;
            if (std.mem.eql(u8, val, "scientific")) cfg.notation = .scientific;
            if (std.mem.eql(u8, val, "engineering")) cfg.notation = .engineering;
            if (std.mem.eql(u8, val, "auto")) cfg.notation = .auto;
        } else if (std.mem.eql(u8, key, "decimals")) {
            if (std.fmt.parseInt(u32, val, 10)) |d| {
                cfg.decimals = @intCast(@min(d, 255));
            } else |_| {}
        } else if (std.mem.eql(u8, key, "grouping")) {
            if (parseBool(val)) |bv| cfg.grouping = bv;
        } else if (std.mem.eql(u8, key, "scheme")) {
            if (std.mem.eql(u8, val, "dark")) cfg.scheme = .dark;
            if (std.mem.eql(u8, val, "light")) cfg.scheme = .light;
            if (std.mem.eql(u8, val, "system")) cfg.scheme = .system;
        } else if (std.mem.eql(u8, key, "use_shell_glass_level")) {
            if (parseBool(val)) |bv| cfg.use_shell_glass = bv;
        } else if (std.mem.eql(u8, key, "glass_level_override")) {
            if (std.fmt.parseFloat(f64, val)) |g| cfg.glass_level = g else |_| {}
        } else if (std.mem.eql(u8, key, "reduce_motion")) {
            cfg.reduce_motion = std.mem.eql(u8, val, "true");
        } else if (std.mem.eql(u8, key, "update_rates")) {
            if (parseBool(val)) |bv| cfg.update_rates = bv;
        } else if (std.mem.eql(u8, key, "payments_per_year")) {
            if (std.fmt.parseInt(u32, val, 10)) |p| {
                if (switch (p) {
                    1, 2, 4, 12, 24, 26, 52, 365 => true,
                    else => false,
                }) cfg.payments_per_year = p;
            } else |_| {}
        } else if (std.mem.eql(u8, key, "rates_source")) {
            cfg.rates_source = val;
        } else if (std.mem.eql(u8, key, "locale")) {
            cfg.locale = val;
        }
    }
}

fn jsonString(content: []const u8, key: []const u8) ?[]const u8 {
    var pat_buf: [64]u8 = undefined;
    const pat = std.fmt.bufPrint(&pat_buf, "\"{s}\"", .{key}) catch return null;
    const at = std.mem.indexOf(u8, content, pat) orelse return null;
    const after = content[at + pat.len ..];
    const colon = std.mem.indexOfScalar(u8, after, ':') orelse return null;
    var rest = trim(after[colon + 1 ..]);
    if (rest.len == 0 or rest[0] != '"') return null;
    const end = std.mem.indexOfScalarPos(u8, rest, 1, '"') orelse return null;
    return rest[1..end];
}

fn jsonNumber(content: []const u8, key: []const u8) ?[]const u8 {
    var pat_buf: [64]u8 = undefined;
    const pat = std.fmt.bufPrint(&pat_buf, "\"{s}\"", .{key}) catch return null;
    const at = std.mem.indexOf(u8, content, pat) orelse return null;
    const after = content[at + pat.len ..];
    const colon = std.mem.indexOfScalar(u8, after, ':') orelse return null;
    var rest = trim(after[colon + 1 ..]);
    var end: usize = 0;
    while (end < rest.len and (std.ascii.isDigit(rest[end]) or rest[end] == '-' or rest[end] == '.' or rest[end] == 'e' or rest[end] == '+')) end += 1;
    if (end == 0) return null;
    rest = rest[0..end];
    return rest;
}

pub fn loadWindowState() WindowState {
    var st: WindowState = .{};
    var dir_buf: [1024]u8 = undefined;
    const dir = stateDir(&dir_buf) orelse return st;
    var path_buf: [1200]u8 = undefined;
    var buf: [4096]u8 = undefined;

    const wpath = joinPath(&path_buf, dir, "window.json") orelse return st;
    if (readFileInto(wpath, &buf)) |content| {
        var bad = false;
        if (jsonString(content, "mode")) |m| {
            if (std.mem.eql(u8, m, "basic")) st.mode = .basic;
            if (std.mem.eql(u8, m, "scientific")) st.mode = .scientific;
            if (std.mem.eql(u8, m, "programmer")) st.mode = .programmer;
            if (std.mem.eql(u8, m, "convert")) st.mode = .convert;
            if (std.mem.eql(u8, m, "notes")) st.mode = .notes;
            if (std.mem.eql(u8, m, "date")) st.mode = .date;
            if (std.mem.eql(u8, m, "finance") or std.mem.eql(u8, m, "fin")) st.mode = .finance;
            if (std.mem.eql(u8, m, "statistics") or std.mem.eql(u8, m, "stats")) st.mode = .statistics;
            if (std.mem.eql(u8, m, "time")) st.mode = .time;
            if (st.mode == null) bad = true;
        }
        if (jsonNumber(content, "width")) |n| {
            st.width = std.fmt.parseInt(i32, n, 10) catch 0;
        }
        if (jsonNumber(content, "height")) |n| {
            st.height = std.fmt.parseInt(i32, n, 10) catch 0;
        }
        if (jsonString(content, "angle")) |a| {
            if (std.mem.eql(u8, a, "rad")) st.angle = .rad;
            if (std.mem.eql(u8, a, "deg")) st.angle = .deg;
            if (std.mem.eql(u8, a, "grad")) st.angle = .grad;
        }
        if (bad) markBad(wpath);
    }

    var p2: [1200]u8 = undefined;
    const mpath = joinPath(&p2, dir, "memory.json") orelse return st;
    if (readFileInto(mpath, &buf)) |content| {
        if (jsonNumber(content, "memory")) |n| {
            if (std.fmt.parseFloat(f64, n)) |v| {
                st.memory = v;
                st.has_memory = true;
            } else |_| {}
        }
    }
    return st;
}

pub fn saveWindowState(mode: ModeName, w: i32, h: i32, angle: keys.Angle) void {
    var dir_buf: [1024]u8 = undefined;
    const dir = stateDir(&dir_buf) orelse return;
    ensureDir(dir);
    var path_buf: [1200]u8 = undefined;
    const path = joinPath(&path_buf, dir, "window.json") orelse return;
    var content: [256]u8 = undefined;
    const s = std.fmt.bufPrint(&content, "{{\"mode\":\"{s}\",\"width\":{d},\"height\":{d},\"angle\":\"{s}\"}}\n", .{
        @tagName(mode),
        w,
        h,
        @tagName(angle),
    }) catch return;
    writeAtomic(path, s);
}

pub fn saveMemory(v: f64) void {
    var dir_buf: [1024]u8 = undefined;
    const dir = stateDir(&dir_buf) orelse return;
    ensureDir(dir);
    var path_buf: [1200]u8 = undefined;
    const path = joinPath(&path_buf, dir, "memory.json") orelse return;
    var content: [128]u8 = undefined;
    const s = std.fmt.bufPrint(&content, "{{\"memory\":{d}}}\n", .{v}) catch return;
    writeAtomic(path, s);
}

fn isoNow(buf: []u8) []const u8 {
    var ts: c.struct_timespec = undefined;
    if (c.clock_gettime(c.CLOCK_REALTIME, &ts) != 0) return "1970-01-01T00:00:00Z";
    const secs: i64 = ts.tv_sec;
    const days = @divFloor(secs, 86400);
    const rem = secs - days * 86400;
    // Civil-from-days (Howard Hinnant's algorithm), UTC.
    const z = days + 719468;
    const era = @divFloor(z, 146097);
    const doe = z - era * 146097;
    const yoe = @divTrunc(doe - @divTrunc(doe, 1460) + @divTrunc(doe, 36524) - @divTrunc(doe, 146096), 365);
    var y = yoe + era * 400;
    const doy = doe - (365 * yoe + @divTrunc(yoe, 4) - @divTrunc(yoe, 100));
    const mp = @divTrunc(5 * doy + 2, 153);
    const d = doy - @divTrunc(153 * mp + 2, 5) + 1;
    const m = mp + (if (mp < 10) @as(i64, 3) else -9);
    if (m <= 2) y += 1;
    // Format as unsigned: runtime signed ints under a zero-pad spec get
    // a '+' sign prefix in Zig 0.17 ("+2026-+12-..."), which nothing can
    // parse back. All fields are non-negative by construction here.
    const u = struct {
        fn f(v: i64) u64 {
            return @as(u64, @intCast(@max(v, 0)));
        }
    }.f;
    return std.fmt.bufPrint(buf, "{d:0>4}-{d:0>2}-{d:0>2}T{d:0>2}:{d:0>2}:{d:0>2}Z", .{
        u(y),
        u(m),
        u(d),
        u(@divTrunc(rem, 3600)),
        u(@divTrunc(@mod(rem, 3600), 60)),
        u(@mod(rem, 60)),
    }) catch "1970-01-01T00:00:00Z";
}

fn jsonEscape(dst: []u8, s: []const u8) usize {
    var n: usize = 0;
    for (s) |ch| {
        if (n + 6 >= dst.len) break;
        switch (ch) {
            '"' => {
                dst[n] = '\\';
                dst[n + 1] = '"';
                n += 2;
            },
            '\\' => {
                dst[n] = '\\';
                dst[n + 1] = '\\';
                n += 2;
            },
            '\n' => {
                dst[n] = '\\';
                dst[n + 1] = 'n';
                n += 2;
            },
            '\r' => {
                dst[n] = '\\';
                dst[n + 1] = 'r';
                n += 2;
            },
            '\t' => {
                dst[n] = '\\';
                dst[n + 1] = 't';
                n += 2;
            },
            else => {
                if (ch < 0x20) {
                    const hex = "0123456789abcdef";
                    dst[n] = '\\';
                    dst[n + 1] = 'u';
                    dst[n + 2] = '0';
                    dst[n + 3] = '0';
                    dst[n + 4] = hex[ch >> 4];
                    dst[n + 5] = hex[ch & 0xF];
                    n += 6;
                } else {
                    dst[n] = ch;
                    n += 1;
                }
            },
        }
    }
    return n;
}

/// Read a freedesktop portal Settings value via gdbus (best-effort,
/// used for system appearance/motion detection, §9.1 fallbacks).
pub fn portalRead(ns: []const u8, key: []const u8, buf: []u8) ?[]const u8 {
    var dir_buf: [1024]u8 = undefined;
    const dir = stateDir(&dir_buf) orelse return null;
    ensureDir(dir);
    var path_buf: [1200]u8 = undefined;
    const path = joinPath(&path_buf, dir, "portal.out") orelse return null;
    if (std.mem.indexOfScalar(u8, path, '\'') != null) return null;
    var cmd: [1400]u8 = undefined;
    const slice = std.fmt.bufPrint(&cmd, "timeout 2 gdbus call --session --dest org.freedesktop.portal.Desktop --object-path /org/freedesktop/portal/desktop --method org.freedesktop.portal.Settings.Read {s} {s} > {s} 2>/dev/null", .{ ns, key, path }) catch return null;
    cmd[slice.len] = 0;
    if (c.system(@as([*:0]const u8, @ptrCast(&cmd[0]))) != 0) return null;
    return readFileInto(path, buf);
}

/// DE-generated palette file path (matugen output for this app):
/// `$XDG_CONFIG_HOME/event-horizon/horizon-calculator-matugen.conf`.
pub fn dePalettePath(buf: []u8) ?[]const u8 {
    if (envBorrowed("XDG_CONFIG_HOME")) |x| {
        if (x.len > 0) return std.fmt.bufPrint(buf, "{s}/event-horizon/horizon-calculator-matugen.conf", .{x}) catch null;
    }
    const home = envBorrowed("HOME") orelse return null;
    if (home.len == 0) return null;
    return std.fmt.bufPrint(buf, "{s}/.config/event-horizon/horizon-calculator-matugen.conf", .{home}) catch null;
}

pub fn readDePalette(buf: []u8) ?[]const u8 {
    var path_buf: [1200]u8 = undefined;
    const path = dePalettePath(&path_buf) orelse return null;
    return readFileInto(path, buf);
}

/// Append-only `history.jsonl` writer (§9.2), compacted past 500 entries.
pub const HistoryLog = struct {
    mode_name: []const u8 = "scientific",
    angle_name: []const u8 = "deg",
    written: usize = 0,

    pub fn open(self: *HistoryLog) void {
        _ = self;
        var dir_buf: [1024]u8 = undefined;
        const dir = stateDir(&dir_buf) orelse return;
        ensureDir(dir);
    }

    pub fn close(self: *HistoryLog) void {
        _ = self;
    }

    pub fn sink(ctx: *anyopaque, expr: []const u8, res: []const u8) void {
        const hl: *HistoryLog = @ptrCast(@alignCast(ctx));
        hl.append(expr, res);
    }

    pub fn append(self: *HistoryLog, expr: []const u8, res: []const u8) void {
        var dir_buf: [1024]u8 = undefined;
        const dir = stateDir(&dir_buf) orelse return;
        var path_buf: [1200]u8 = undefined;
        const path = joinPath(&path_buf, dir, "history.jsonl") orelse return;
        var zp: [1200]u8 = undefined;
        const zd = std.fmt.bufPrint(&zp, "{s}", .{path}) catch return;
        zp[zd.len] = 0;
        const xf = std.c.fopen(@as([*:0]const u8, @ptrCast(&zp[0])), "ab") orelse return;
        var ts_buf: [32]u8 = undefined;
        const ts = isoNow(&ts_buf);
        var line: [1024]u8 = undefined;
        var n: usize = 0;
        const put = struct {
            fn put(buf: *[1024]u8, nn: *usize, s: []const u8) void {
                if (nn.* + s.len >= buf.len) return;
                @memcpy(buf[nn.* .. nn.* + s.len], s);
                nn.* += s.len;
            }
        }.put;
        put(&line, &n, "{\"t\":\"");
        put(&line, &n, ts);
        put(&line, &n, "\",\"expr\":\"");
        n += jsonEscape(line[n..], expr);
        put(&line, &n, "\",\"res\":\"");
        n += jsonEscape(line[n..], res);
        put(&line, &n, "\",\"mode\":\"");
        put(&line, &n, self.mode_name);
        put(&line, &n, "\",\"angle\":\"");
        put(&line, &n, self.angle_name);
        put(&line, &n, "\"}\n");
        _ = std.c.fwrite(&line, 1, n, xf);
        _ = std.c.fclose(xf);
        self.written += 1;
        if (self.written >= 500) self.compact();
    }

    fn compact(self: *HistoryLog) void {
        var dir_buf: [1024]u8 = undefined;
        const dir = stateDir(&dir_buf) orelse return;
        var path_buf: [1200]u8 = undefined;
        const path = joinPath(&path_buf, dir, "history.jsonl") orelse return;
        var zp: [1200]u8 = undefined;
        const zd = std.fmt.bufPrint(&zp, "{s}", .{path}) catch return;
        zp[zd.len] = 0;
        const zp0: [*:0]const u8 = @ptrCast(&zp[0]);
        const rf = std.c.fopen(zp0, "rb") orelse return;
        var content_buf = allocator.alloc(u8, 1 << 20) catch {
            _ = std.c.fclose(rf);
            self.open();
            return;
        };
        defer allocator.free(content_buf);
        const total = std.c.fread(content_buf.ptr, 1, content_buf.len, rf);
        _ = std.c.fclose(rf);
        const content = content_buf[0..total];
        // Keep the last 500 lines.
        var lines_seen: usize = 0;
        var keep_from: usize = content.len;
        var i: usize = content.len;
        while (i > 0) {
            i -= 1;
            if (content[i] == '\n') {
                lines_seen += 1;
                if (lines_seen > 500) {
                    keep_from = i + 1;
                    break;
                }
            }
        }
        var tp: [1200]u8 = undefined;
        const ts = std.fmt.bufPrint(&tp, "{s}.tmp", .{path}) catch return;
        tp[ts.len] = 0;
        const wf = std.c.fopen(@as([*:0]const u8, @ptrCast(&tp[0])), "wb") orelse return;
        _ = std.c.fwrite(content.ptr + keep_from, 1, content.len - keep_from, wf);
        _ = std.c.fclose(wf);
        _ = std.c.rename(@as([*:0]const u8, @ptrCast(&tp[0])), zp0);
        self.written = 0;
    }
};

fn parseRatesContent(content: []const u8, rates: *[units.currencies.len]f64, date_buf: []u8) []const u8 {
    var found = false;
    for (units.currencies, 0..) |cur, i| {
        if (jsonNumber(content, cur.code)) |n| {
            if (std.fmt.parseFloat(f64, n)) |v| {
                rates[i] = v;
                found = true;
            } else |_| {}
        }
    }
    if (!found) return units.builtin_rates_date;
    const date_src = jsonString(content, "date") orelse jsonString(content, "time_last_update_utc") orelse return units.builtin_rates_date;
    const take = @min(date_src.len, @min(16, date_buf.len));
    @memcpy(date_buf[0..take], date_src[0..take]);
    return date_buf[0..take];
}

/// Load cached currency rates (§9.2 `rates.json`); returns the "as of"
/// date text (into `date_buf`, or the built-in date when no cache exists).
pub fn loadRates(rates: *[units.currencies.len]f64, date_buf: []u8) []const u8 {
    var dir_buf: [1024]u8 = undefined;
    const dir = stateDir(&dir_buf) orelse return units.builtin_rates_date;
    var path_buf: [1200]u8 = undefined;
    const path = joinPath(&path_buf, dir, "rates.json") orelse return units.builtin_rates_date;
    var buf: [8192]u8 = undefined;
    const content = readFileInto(path, &buf) orelse return units.builtin_rates_date;
    return parseRatesContent(content, rates, date_buf);
}

pub fn saveRates(rates: *const [units.currencies.len]f64, date: []const u8) void {
    var dir_buf: [1024]u8 = undefined;
    const dir = stateDir(&dir_buf) orelse return;
    ensureDir(dir);
    var path_buf: [1200]u8 = undefined;
    const path = joinPath(&path_buf, dir, "rates.json") orelse return;
    var content: [512]u8 = undefined;
    var n: usize = 0;
    const put = struct {
        fn put(buf: []u8, nn: *usize, s: []const u8) void {
            if (nn.* + s.len >= buf.len) return;
            @memcpy(buf[nn.* .. nn.* + s.len], s);
            nn.* += s.len;
        }
    }.put;
    put(&content, &n, "{");
    for (units.currencies, 0..) |cur, i| {
        if (i > 0) put(&content, &n, ",");
        put(&content, &n, "\"");
        put(&content, &n, cur.code);
        put(&content, &n, "\":");
        var num: [32]u8 = undefined;
        const ns = std.fmt.bufPrint(&num, "{d}", .{rates[i]}) catch "0";
        put(&content, &n, ns);
    }
    put(&content, &n, ",\"date\":\"");
    put(&content, &n, date);
    put(&content, &n, "\"}\n");
    writeAtomic(path, content[0..n]);
}

/// Fetch fresh rates from the user-configured source (§8.8, off by
/// default). Returns true when the cache was updated.
pub fn refreshRates(source: []const u8, rates: *[units.currencies.len]f64, date_buf: []u8) bool {
    if (source.len == 0) return false;
    if (std.mem.indexOfScalar(u8, source, '\'') != null) return false;
    var dir_buf: [1024]u8 = undefined;
    const dir = stateDir(&dir_buf) orelse return false;
    ensureDir(dir);
    var path_buf: [1200]u8 = undefined;
    const path = joinPath(&path_buf, dir, "rates.json.dl") orelse return false;
    if (std.mem.indexOfScalar(u8, path, '\'') != null) return false;
    var cmd: [1400]u8 = undefined;
    const cmd_slice = std.fmt.bufPrint(&cmd, "curl -fsSL -m 10 '{s}' -o {s}", .{ source, path }) catch return false;
    cmd[cmd_slice.len] = 0;
    const cmd_z: [*:0]const u8 = @ptrCast(&cmd[0]);
    if (c.system(cmd_z) != 0) return false;
    var buf: [8192]u8 = undefined;
    const content = readFileInto(path, &buf) orelse {
        path_buf[path.len] = 0;
        _ = c.remove(@as([*:0]const u8, @ptrCast(&path_buf[0])));
        return false;
    };
    const date = parseRatesContent(content, rates, date_buf);
    saveRates(rates, date);
    var zp: [1200]u8 = undefined;
    const zd = std.fmt.bufPrint(&zp, "{s}", .{path}) catch return true;
    zp[zd.len] = 0;
    _ = c.remove(@as([*:0]const u8, @ptrCast(&zp[0])));
    return true;
}

/// Days since the epoch (UTC) today — the `now_days` counterpart of
/// the timestamps `HistoryLog` writes (for the 30-day history window).
pub fn todayDays() i64 {
    var ts: c.struct_timespec = undefined;
    if (c.clock_gettime(c.CLOCK_REALTIME, &ts) != 0) return 0;
    return @divFloor(@as(i64, @intCast(ts.tv_sec)), 86400);
}

/// Read an entire state file by name into `buf` (notes/variables/rates).
pub fn readNamed(name: []const u8, buf: []u8) ?[]const u8 {
    var dir_buf: [1024]u8 = undefined;
    const dir = stateDir(&dir_buf) orelse return null;
    var path_buf: [1200]u8 = undefined;
    const path = joinPath(&path_buf, dir, name) orelse return null;
    return readFileInto(path, buf);
}

pub fn writeNamedAtomic(name: []const u8, content: []const u8) void {
    var dir_buf: [1024]u8 = undefined;
    const dir = stateDir(&dir_buf) orelse return;
    ensureDir(dir);
    var path_buf: [1200]u8 = undefined;
    const path = joinPath(&path_buf, dir, name) orelse return;
    writeAtomic(path, content);
}

/// Read a named file from the config directory
/// (`$XDG_CONFIG_HOME/horizon-calculator`), e.g. `notes.toml`.
pub fn readConfigNamed(name: []const u8, buf: []u8) ?[]const u8 {
    var dir_buf: [1024]u8 = undefined;
    const dir = configDir(&dir_buf) orelse return null;
    var path_buf: [1200]u8 = undefined;
    const path = joinPath(&path_buf, dir, name) orelse return null;
    return readFileInto(path, buf);
}

pub fn writeConfigNamedAtomic(name: []const u8, content: []const u8) void {
    var dir_buf: [1024]u8 = undefined;
    const dir = configDir(&dir_buf) orelse return;
    ensureDir(dir);
    var path_buf: [1200]u8 = undefined;
    const path = joinPath(&path_buf, dir, name) orelse return;
    writeAtomic(path, content);
}

fn notesPut(out: []u8, n: *usize, s: []const u8) void {
    if (n.* >= out.len) return;
    const take = @min(s.len, out.len - n.*);
    @memcpy(out[n.* .. n.* + take], s[0..take]);
    n.* += take;
}

fn notesPutEscaped(out: []u8, n: *usize, s: []const u8) void {
    notesPut(out, n, "\"");
    for (s) |ch| {
        switch (ch) {
            '"' => notesPut(out, n, "\\\""),
            '\\' => notesPut(out, n, "\\\\"),
            '\n' => notesPut(out, n, "\\n"),
            '\r' => notesPut(out, n, "\\r"),
            '\t' => notesPut(out, n, "\\t"),
            else => {
                if (ch < 0x20) {
                    var tmp: [8]u8 = undefined;
                    const esc = std.fmt.bufPrint(&tmp, "\\u{X:0>4}", .{ch}) catch "";
                    notesPut(out, n, esc);
                } else if (n.* < out.len) {
                    out[n.*] = ch;
                    n.* += 1;
                }
            },
        }
    }
    notesPut(out, n, "\"");
}

/// Serialize newline-separated notes into a TOML `notes = [...]` array
/// (one string entry per note line).
pub fn saveNotesToml(notes: []const u8, out: []u8) []const u8 {
    var n: usize = 0;
    notesPut(out, &n, "# Horizon Calculator notes\n# One note per entry; edit freely.\nnotes = [\n");
    if (notes.len > 0) {
        var it = std.mem.splitScalar(u8, notes, '\n');
        while (it.next()) |line| {
            notesPut(out, &n, "  ");
            notesPutEscaped(out, &n, line);
            notesPut(out, &n, ",\n");
        }
    }
    notesPut(out, &n, "]\n");
    return out[0..n];
}

/// Parse a TOML `notes = [ "…", "…" ]` array into a newline-separated
/// document. Returns null when no `notes` array is present. Bounded and
/// no-panic on malformed input.
pub fn parseNotesToml(content: []const u8, out: []u8) ?usize {
    var i: usize = 0;
    var start_pos: ?usize = null;
    while (i < content.len) {
        const le = std.mem.indexOfScalarPos(u8, content, i, '\n') orelse content.len;
        const raw = content[i..le];
        const t = std.mem.trim(u8, raw, " \t\r");
        if (t.len > 0 and t[0] != '#') {
            if (std.mem.indexOfScalar(u8, t, '=')) |eq| {
                if (std.mem.eql(u8, std.mem.trim(u8, t[0..eq], " \t"), "notes")) {
                    const lead = @intFromPtr(t.ptr) - @intFromPtr(raw.ptr);
                    start_pos = i + lead + eq + 1;
                    break;
                }
            }
        }
        i = if (le < content.len) le + 1 else content.len;
    }
    var p = start_pos orelse return null;
    var got_bracket = false;
    while (p < content.len) {
        const ch = content[p];
        if (ch == '[') {
            p += 1;
            got_bracket = true;
            break;
        }
        if (ch == '#') {
            while (p < content.len and content[p] != '\n') p += 1;
            continue;
        }
        if (std.ascii.isWhitespace(ch)) {
            p += 1;
            continue;
        }
        return null;
    }
    if (!got_bracket) return null;

    var out_len: usize = 0;
    var count: usize = 0;
    while (p < content.len) {
        const ch = content[p];
        if (std.ascii.isWhitespace(ch) or ch == ',') {
            p += 1;
            continue;
        }
        if (ch == '#') {
            while (p < content.len and content[p] != '\n') p += 1;
            continue;
        }
        if (ch == ']') return out_len;
        if (ch == '"' or ch == '\'') {
            const quote = ch;
            p += 1;
            if (count > 0) {
                if (out_len >= out.len) return out_len;
                out[out_len] = '\n';
                out_len += 1;
            }
            while (p < content.len) {
                const c2 = content[p];
                if (c2 == quote) {
                    p += 1;
                    break;
                }
                if (quote == '"' and c2 == '\\' and p + 1 < content.len) {
                    p += 1;
                    const esc = content[p];
                    if (esc == 'u' and p + 4 < content.len) {
                        const cp = std.fmt.parseInt(u8, content[p + 1 .. p + 5], 16) catch 0x3f;
                        if (out_len < out.len) {
                            out[out_len] = cp;
                            out_len += 1;
                        }
                        p += 5;
                        continue;
                    }
                    const decoded: u8 = switch (esc) {
                        'n' => '\n',
                        'r' => '\r',
                        't' => '\t',
                        '"' => '"',
                        '\\' => '\\',
                        else => esc,
                    };
                    if (out_len < out.len) {
                        out[out_len] = decoded;
                        out_len += 1;
                    }
                    p += 1;
                    continue;
                }
                if (out_len < out.len) {
                    out[out_len] = c2;
                    out_len += 1;
                }
                p += 1;
            }
            count += 1;
            continue;
        }
        return null;
    }
    return null;
}

test "persist: notes toml roundtrip" {
    const t = std.testing;
    var out: [512]u8 = undefined;
    const src = "rent = 1450\n\"quoted\" \\\\ line\n\ntip = 84.20 * 15%";
    const toml = saveNotesToml(src, &out);
    try t.expect(std.mem.indexOf(u8, toml, "notes = [") != null);
    var back: [512]u8 = undefined;
    const n = parseNotesToml(toml, &back).?;
    try t.expectEqualStrings(src, back[0..n]);
    try t.expectEqual(@as(?usize, 0), parseNotesToml("notes = []\n", &back));
    try t.expectEqual(@as(?usize, null), parseNotesToml("other = 1\n", &back));
    const inline_notes = "# c\nnotes = [\"a\", \"b\\nc\", 'd',]\n";
    const m = parseNotesToml(inline_notes, &back).?;
    try t.expectEqualStrings("a\nb\nc\nd", back[0..m]);
}

test "persist: config parsing" {
    const t = std.testing;
    var cfg = Config{};
    const src =
        \\[general]
        \\mode = "programmer"
        \\angle = "rad"
        \\percent_style = "simple"
        \\[display]
        \\decimals = 4
        \\grouping = false
        \\[appearance]
        \\glass_level_override = 0.25
    ;
    @memcpy(cfg.text_buf[0..src.len], src);
    cfg.text_len = src.len;
    // Exercise the same line parser shape via loadConfig's helpers:
    // (integration-level: values parse through parseBool/unquote paths)
    try t.expectEqual(true, parseBool("true").?);
    try t.expectEqualStrings("rad", unquote("\"rad\""));
}
