//! Horizon Calculator — a standalone, CPU-only terminal calculator.
//!
//! Two layers share one `Calc` state:
//!   * simple: four-function arithmetic (digits, + - * /, %, ±, C, backspace)
//!   * advanced: scientific functions, memory, angle mode, 2nd layer, history
//!
//! Type tokens separated by spaces, e.g.  `2 + 3 =`  or  `30 sin`  or  `pi`.

const std = @import("std");
const calc = @import("calc");
const engine = @import("engine");
const persist = @import("persist");
const dates = @import("dates");
const timecalc = @import("timecalc");
const finance = @import("finance");
const stats = @import("stats");
const solve = @import("solve");

const Calc = calc.Calc;
const SciKey = calc.SciKey;
const Writer = std.Io.Writer;

pub fn main() !void {
    var threaded = std.Io.Threaded.init(std.heap.page_allocator, .{});
    const io = threaded.io();

    var wbuf: [4096]u8 = undefined;
    var out = std.Io.File.stdout().writer(io, &wbuf);
    const w = &out.interface;

    var rbuf: [4096]u8 = undefined;
    var in = std.Io.File.stdin().reader(io, &rbuf);
    const r = &in.interface;

    var calc_ = Calc{};

    // Share the GUI's history file (§9.2): restore recent entries and
    // append new ones. Best-effort — a missing/unreadable file just
    // starts with an empty history.
    var hist_log = persist.HistoryLog{};
    hist_log.open();
    hist_log.mode_name = "scientific";
    calc_.hist_ctx = &hist_log;
    calc_.hist_fn = persist.HistoryLog.sink;
    if (std.heap.page_allocator.alloc(u8, 1 << 18)) |hbuf| {
        defer std.heap.page_allocator.free(hbuf);
        if (persist.readNamed("history.jsonl", hbuf)) |content| {
            calc_.loadHistoryJson(content, persist.todayDays());
        }
    } else |_| {}

    try printBanner(w);
    try printStatus(w, &calc_);

    while (true) {
        try w.writeAll("> ");
        try w.flush();
        const line = (try r.takeDelimiter('\n')) orelse break;
        const trimmed = std.mem.trim(u8, line, " \t\r");
        if (trimmed.len == 0) continue;

        if (try handleLine(w, &calc_, trimmed)) |quit| {
            if (quit) break;
        }
        try printStatus(w, &calc_);
    }
    try w.writeAll("\n");
    try w.flush();
}

/// Returns true to quit.
fn handleLine(w: *Writer, c: *Calc, line: []const u8) !?bool {
    // A line containing an expression trigger is evaluated whole with
    // precedence (§6.3 typed expressions); other lines feed keys one by one.
    var body = std.mem.trim(u8, line, " \t\r");
    if (std.mem.endsWith(u8, body, "=")) body = std.mem.trim(u8, body[0 .. body.len - 1], " \t");
    // Date commands (M10): `date A B` diff, `date +30d A` shift.
    if (std.mem.startsWith(u8, body, "date ")) {
        try handleDateLine(w, body[5..]);
        return null;
    }
    // Time calculator: `time <A> <op> <B>` (durations), `clock <A> <op> <B>`.
    if (std.mem.startsWith(u8, body, "time ") or std.mem.eql(u8, body, "time")) {
        try handleTimeLine(w, if (body.len > 4) body[5..] else "", false);
        return null;
    }
    if (std.mem.startsWith(u8, body, "clock ") or std.mem.eql(u8, body, "clock")) {
        try handleTimeLine(w, if (body.len > 5) body[6..] else "", true);
        return null;
    }
    // Timezone conversion: `tz <time> <date> <from-zone> <to-zone>`.
    if (std.mem.startsWith(u8, body, "tz ") or std.mem.eql(u8, body, "tz")) {
        try handleTzLine(w, if (body.len > 2) body[3..] else "");
        return null;
    }
    if (std.mem.startsWith(u8, body, "timezone ") or std.mem.eql(u8, body, "timezone")) {
        try handleTzLine(w, if (body.len > 8) body[9..] else "");
        return null;
    }
    // Finance commands (M11): `npv <rate%> <flows...>`, `irr <flows...>`.
    if (std.mem.startsWith(u8, body, "npv ") or std.mem.eql(u8, body, "npv")) {
        try handleNpvLine(w, body[3..]);
        return null;
    }
    if (std.mem.startsWith(u8, body, "irr ") or std.mem.eql(u8, body, "irr")) {
        try handleIrrLine(w, body[3..]);
        return null;
    }
    if (std.mem.startsWith(u8, body, "stats ")) {
        try handleStatsLine(w, body[6..]);
        return null;
    }
    if (std.mem.startsWith(u8, body, "reg ")) {
        try handleRegLine(w, body[4..]);
        return null;
    }
    if (std.mem.startsWith(u8, body, "solve ")) {
        try handleSolveLine(w, body[6..]);
        return null;
    }
    if (body.len > 0 and (std.mem.indexOfAny(u8, body, "()^*") != null or
        std.mem.containsAtLeast(u8, body, 1, "pi") or
        std.mem.indexOfScalar(u8, body, 0xC3) != null))
    {
        switch (c.evalText(body)) {
            .ok => {},
            else => try w.print("{s}\n", .{c.eng.text()}),
        }
        return null;
    }
    var it = std.mem.tokenizeAny(u8, line, " \t");
    while (it.next()) |tok| {
        if (try handleToken(w, c, tok)) |quit| return quit;
    }
    return null;
}

fn handleDateLine(w: *Writer, rest: []const u8) !void {
    var it = std.mem.tokenizeAny(u8, rest, " \t");
    const first = it.next() orelse {
        try w.writeAll("usage: date <A> <B> | date +<n>d <A>\n");
        return;
    };
    const weekday_names = [_][]const u8{ "Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun" };
    if (first.len > 2 and first[first.len - 1] == 'd' and (first[0] == '+' or first[0] == '-')) {
        const n = std.fmt.parseInt(i64, first[1 .. first.len - 1], 10) catch {
            try w.writeAll("Invalid date\n");
            return;
        };
        const signed_n = if (first[0] == '-') -n else n;
        const dtext = it.next() orelse {
            try w.writeAll("Invalid date\n");
            return;
        };
        const d = dates.parseDate(dtext) orelse {
            try w.writeAll("Invalid date\n");
            return;
        };
        var buf: [16]u8 = undefined;
        const shifted = dates.addDays(d, signed_n);
        try w.print("{s} ({s})\n", .{ dates.formatDate(&buf, shifted), weekday_names[shifted.weekday()] });
        return;
    }
    const a = dates.parseDate(first) orelse {
        try w.writeAll("Invalid date\n");
        return;
    };
    const btext = it.next() orelse {
        try w.writeAll("usage: date <A> <B> | date +<n>d <A>\n");
        return;
    };
    const b = dates.parseDate(btext) orelse {
        try w.writeAll("Invalid date\n");
        return;
    };
    const dd = dates.diffDays(a, b);
    try w.print("{d} days ({d} wk + {d} d)  A={s} B={s}\n", .{
        dd,
        @divFloor(dd, 7),
        @mod(dd, 7),
        weekday_names[a.weekday()],
        weekday_names[b.weekday()],
    });
}

fn handleTimeLine(w: *Writer, rest: []const u8, clock_mode: bool) !void {
    var it = std.mem.tokenizeAny(u8, rest, " \t");
    const a = it.next() orelse {
        try w.writeAll(if (clock_mode) "usage: clock <time> <+|-|*> <duration|number>\n" else "usage: time <A> <+|-|*|/> <B>\n");
        return;
    };
    const op_tok = it.next() orelse {
        try w.writeAll(if (clock_mode) "usage: clock <time> <+|-|*> <duration|number>\n" else "usage: time <A> <+|-|*|/> <B>\n");
        return;
    };
    const b = it.next() orelse {
        try w.writeAll(if (clock_mode) "usage: clock <time> <+|-|*> <duration|number>\n" else "usage: time <A> <+|-|*|/> <B>\n");
        return;
    };
    if (it.next() != null) {
        try w.writeAll("Too many arguments\n");
        return;
    }
    const op: timecalc.Op = if (std.mem.eql(u8, op_tok, "+") or std.mem.eql(u8, op_tok, "add"))
        .add
    else if (std.mem.eql(u8, op_tok, "-") or std.mem.eql(u8, op_tok, "\u{2212}") or std.mem.eql(u8, op_tok, "sub"))
        .sub
    else if (std.mem.eql(u8, op_tok, "*") or std.mem.eql(u8, op_tok, "x") or std.mem.eql(u8, op_tok, "\u{00D7}") or std.mem.eql(u8, op_tok, "mul"))
        .mul
    else if (std.mem.eql(u8, op_tok, "/") or std.mem.eql(u8, op_tok, "\u{00F7}") or std.mem.eql(u8, op_tok, "div"))
        .div
    else {
        try w.writeAll("Invalid operator (use +, -, * or /)\n");
        return;
    };
    switch (timecalc.evaluate(op, clock_mode, a, b)) {
        .duration => |secs| {
            var db: [32]u8 = undefined;
            var hb: [48]u8 = undefined;
            var mb: [48]u8 = undefined;
            var sb: [48]u8 = undefined;
            try w.print("{s}  ({s} h, {s} min, {s} s)\n", .{
                timecalc.formatDuration(&db, secs),
                timecalc.formatDecimalHours(&hb, secs),
                timecalc.formatDecimalMinutes(&mb, secs),
                timecalc.formatSeconds(&sb, secs),
            });
        },
        .clock => |cres| {
            var db: [32]u8 = undefined;
            var c12: [32]u8 = undefined;
            var day: [32]u8 = undefined;
            try w.print("{s}  ({s}, {s})\n", .{
                timecalc.formatClock(&db, cres.secs_of_day),
                timecalc.formatClock12(&c12, cres.secs_of_day),
                timecalc.formatDayOffset(&day, cres.day_offset),
            });
        },
        .err => |e| try w.print("{s}\n", .{timecalc.errMessage(e)}),
    }
}

fn handleTzLine(w: *Writer, rest: []const u8) !void {
    var it = std.mem.tokenizeAny(u8, rest, " \t");
    const time_tok = it.next() orelse {
        try w.writeAll("usage: tz <time> <date> <from-zone> <to-zone>\n");
        return;
    };
    const date_tok = it.next() orelse {
        try w.writeAll("usage: tz <time> <date> <from-zone> <to-zone>\n");
        return;
    };
    const from_tok = it.next() orelse {
        try w.writeAll("usage: tz <time> <date> <from-zone> <to-zone>\n");
        return;
    };
    const to_tok = it.next() orelse {
        try w.writeAll("usage: tz <time> <date> <from-zone> <to-zone>\n");
        return;
    };
    if (it.next() != null) {
        try w.writeAll("Too many arguments\n");
        return;
    }
    switch (timecalc.convertZone(time_tok, date_tok, from_tok, to_tok)) {
        .ok => |zc| {
            var tb: [16]u8 = undefined;
            var db: [16]u8 = undefined;
            var ob: [32]u8 = undefined;
            var tb2: [16]u8 = undefined;
            var db2: [16]u8 = undefined;
            var ob2: [32]u8 = undefined;
            var sb: [32]u8 = undefined;
            var tb3: [16]u8 = undefined;
            try w.print("{s} {s}  {s}  {s}  {s}\n", .{
                timecalc.formatZonedTime(&tb, zc.dst),
                zc.dst.abbr(),
                to_tok,
                timecalc.formatOffset(&ob, zc.dst.offset_secs),
                timecalc.formatZonedDate(&db, zc.dst),
            });
            try w.print("  from {s} {s}  {s}  {s}  shift {s}  UTC {s} {s}\n", .{
                timecalc.formatZonedTime(&tb2, zc.src),
                zc.src.abbr(),
                from_tok,
                timecalc.formatOffset(&ob2, zc.src.offset_secs),
                timecalc.formatOffsetDelta(&sb, zc.shiftSecs()),
                timecalc.formatZonedTime(&tb3, zc.utc),
                timecalc.formatZonedDate(&db2, zc.utc),
            });
        },
        .err => |e| try w.print("{s}\n", .{timecalc.zoneErrMessage(e)}),
    }
}

fn handleNpvLine(w: *Writer, rest: []const u8) !void {
    var it = std.mem.tokenizeAny(u8, rest, " \t,");
    const rate_tok = it.next() orelse {
        try w.writeAll("usage: npv <rate%> <flows...>\n");
        return;
    };
    const rate = engine.Decimal.parse(rate_tok) orelse {
        try w.writeAll("Invalid number\n");
        return;
    };
    var flows: [finance.max_flows]engine.Decimal = @splat(.{});
    var count: usize = 0;
    while (it.next()) |tok| {
        if (count >= flows.len) break;
        flows[count] = engine.Decimal.parse(tok) orelse {
            try w.writeAll("Invalid number\n");
            return;
        };
        count += 1;
    }
    if (count == 0) {
        try w.writeAll("usage: npv <rate%> <flows...>\n");
        return;
    }
    if (rate.cmp(engine.Decimal.fromInt(-100)) != .gt) {
        try w.writeAll("Invalid rate (must be over -100%)\n");
        return;
    }
    var buf: [64]u8 = undefined;
    const v = finance.npv(rate, flows[0..count]);
    try w.print("NPV = {s}\n", .{finance.fmtMoney(v, &buf)});
}

fn handleIrrLine(w: *Writer, rest: []const u8) !void {
    var it = std.mem.tokenizeAny(u8, rest, " \t,");
    var flows: [finance.max_flows]engine.Decimal = @splat(.{});
    var count: usize = 0;
    while (it.next()) |tok| {
        if (count >= flows.len) break;
        flows[count] = engine.Decimal.parse(tok) orelse {
            try w.writeAll("Invalid number\n");
            return;
        };
        count += 1;
    }
    if (count < 2) {
        try w.writeAll("usage: irr <flows...>\n");
        return;
    }
    var roots: [16]f64 = @splat(0);
    const n = finance.irrRoots(flows[0..count], &roots);
    if (n == 0) {
        try w.writeAll("No IRR exists\n");
        return;
    }
    var ri: usize = 0;
    while (ri < n) : (ri += 1) {
        try w.print("IRR = {d:.4}%\n", .{roots[ri] * 100});
    }
}

fn parseDecimalList(text: []const u8, out: []engine.Decimal) ?usize {
    var it = std.mem.tokenizeAny(u8, text, ", \t");
    var count: usize = 0;
    while (it.next()) |tok| {
        if (count >= out.len) return null;
        out[count] = engine.Decimal.parse(tok) orelse return null;
        count += 1;
    }
    return count;
}

fn handleStatsLine(w: *Writer, rest: []const u8) !void {
    var vals: [stats.max_list]engine.Decimal = @splat(.{});
    const count = parseDecimalList(rest, &vals) orelse {
        try w.writeAll("Invalid number\n");
        return;
    };
    if (count == 0) {
        try w.writeAll("usage: stats <numbers...>\n");
        return;
    }
    var sorted: [stats.max_list]engine.Decimal = @splat(.{});
    const s = stats.summarize(vals[0..count], &sorted).?;
    var b1: [64]u8 = undefined;
    var b2: [64]u8 = undefined;
    var b3: [64]u8 = undefined;
    var b4: [64]u8 = undefined;
    try w.print("n={d} mean={s} median={s} min={s} max={s}\n", .{
        s.n, s.mean.format(&b1), s.median.format(&b2), s.min.format(&b3), s.max.format(&b4),
    });
    var b5: [64]u8 = undefined;
    var b6: [64]u8 = undefined;
    var sv: [64]u8 = undefined;
    var ss2: [64]u8 = undefined;
    const sv_txt = if (s.samp_var) |v| v.format(&sv) else "—";
    const ss_txt = if (s.samp_sd) |v| v.format(&ss2) else "—";
    try w.print("popvar={s} popsd={s} sampvar={s} sampsd={s} q1={s} q3={s}\n", .{
        s.pop_var.format(&b5), s.pop_sd.format(&b6), sv_txt, ss_txt,
        s.q1.format(&b3), s.q3.format(&b4),
    });
}

fn handleRegLine(w: *Writer, rest: []const u8) !void {
    const bar = std.mem.indexOfScalar(u8, rest, '|') orelse {
        try w.writeAll("usage: reg <x...> | <y...>\n");
        return;
    };
    var xs: [stats.max_list]engine.Decimal = @splat(.{});
    var ys: [stats.max_list]engine.Decimal = @splat(.{});
    const nx = parseDecimalList(rest[0..bar], &xs) orelse {
        try w.writeAll("Invalid number\n");
        return;
    };
    const ny = parseDecimalList(rest[bar + 1 ..], &ys) orelse {
        try w.writeAll("Invalid number\n");
        return;
    };
    if (nx != ny) {
        try w.writeAll("Lists must have equal length\n");
        return;
    }
    const reg = stats.regress(xs[0..nx], ys[0..ny]) orelse {
        try w.writeAll("No regression\n");
        return;
    };
    var b1: [64]u8 = undefined;
    var b2: [64]u8 = undefined;
    try w.print("slope={s} intercept={s} r={d:.10} r2={d:.10}\n", .{
        reg.slope.format(&b1), reg.intercept.format(&b2), reg.r, reg.r2,
    });
}

fn handleSolveLine(w: *Writer, rest: []const u8) !void {
    const outcome = solve.evalSolveText(rest, .deg, true, &.{}, false) orelse {
        try w.writeAll("Unexpected token\n");
        return;
    };
    switch (outcome) {
        .root => |root| {
            var buf: [64]u8 = undefined;
            try w.print("x = {s}\n", .{engine.Decimal.fromFloat(root).format(&buf)});
        },
        .no_solution => try w.writeAll("No solution found\n"),
        .singular => try w.writeAll("Singular\n"),
    }
}

/// Returns true to quit, null to continue.
fn handleToken(w: *Writer, c: *Calc, tok: []const u8) !?bool {
    const t = std.mem.trim(u8, tok, " \t");

    if (std.mem.eql(u8, t, "q") or std.mem.eql(u8, t, "quit") or
        std.mem.eql(u8, t, "exit"))
    {
        return true;
    }
    if (std.mem.eql(u8, t, "help") or std.mem.eql(u8, t, "?")) {
        try printHelp(w);
        return null;
    }
    if (std.mem.eql(u8, t, "hist") or std.mem.eql(u8, t, "history")) {
        try printHistory(w, c);
        return null;
    }
    if (std.mem.eql(u8, t, "clr")) {
        c.clearHistory();
        persist.writeNamedAtomic("history.jsonl", "");
        try w.writeAll("history cleared\n");
        return null;
    }
    if (std.mem.eql(u8, t, "rpn")) {
        c.rpn_mode = !c.rpn_mode;
        try w.print("RPN {}\n", .{c.rpn_mode});
        return null;
    }
    if (std.mem.eql(u8, t, "enter")) {
        c.pressStd(.eq);
        return null;
    }
    if (std.mem.eql(u8, t, "2nd")) {
        _ = c.pressSci(.second);
        return null;
    }
    if (std.mem.eql(u8, t, "angle")) {
        _ = c.pressSci(.angle);
        return null;
    }
    if (std.mem.eql(u8, t, "deg")) {
        c.angle = .deg;
        return null;
    }
    if (std.mem.eql(u8, t, "rad")) {
        c.angle = .rad;
        return null;
    }
    if (std.mem.eql(u8, t, "grad")) {
        c.angle = .grad;
        return null;
    }
    if (std.mem.eql(u8, t, "mc")) {
        _ = c.pressSci(.mc);
        return null;
    }
    if (std.mem.eql(u8, t, "mr")) {
        _ = c.pressSci(.mr);
        return null;
    }
    if (std.mem.eql(u8, t, "m+")) {
        _ = c.pressSci(.mplus);
        return null;
    }
    if (std.mem.eql(u8, t, "m-")) {
        _ = c.pressSci(.mminus);
        return null;
    }

    // Single-character standard keys.
    if (t.len == 1 and try handleStdChar(c, t[0])) return null;

    // Numbers (possibly signed / with decimal point).
    if (try handleNumber(c, t)) return null;

    // Scientific function words.
    if (try handleSciWord(w, c, t)) return null;

    try w.print("unknown token: '{s}' (try 'help')\n", .{t});
    return null;
}

/// Handle a single standard key character. Returns true if handled.
fn handleStdChar(c: *Calc, ch: u8) !bool {
    switch (ch) {
        '0'...'9' => {
            c.pressStd(.{ .digit = ch - '0' });
            return true;
        },
        '.' => {
            c.pressStd(.dot);
            return true;
        },
        '+' => {
            c.pressStd(.{ .op = .add });
            return true;
        },
        '-' => {
            c.pressStd(.{ .op = .sub });
            return true;
        },
        '*' => {
            c.pressStd(.{ .op = .mul });
            return true;
        },
        '/' => {
            c.pressStd(.{ .op = .div });
            return true;
        },
        '=' => {
            c.pressStd(.eq);
            return true;
        },
        'C', 'c' => {
            c.pressStd(.clear);
            return true;
        },
        'B', 'b' => {
            c.pressStd(.backspace);
            return true;
        },
        'n', 'N' => {
            c.pressStd(.neg);
            return true;
        },
        '%' => {
            c.pressStd(.percent);
            return true;
        },
        else => return false,
    }
}

/// If the token is a number, type its digits/dot into the engine. Validates
/// the whole token first so non-numbers (e.g. "2^") have no side effects.
fn handleNumber(c: *Calc, t: []const u8) !bool {
    if (t.len == 0) return false;
    var i: usize = 0;
    if (t[0] == '-') i = 1;
    if (i >= t.len) return false;
    var saw_digit = false;
    var dots: usize = 0;
    for (t[i..]) |ch| {
        switch (ch) {
            '0'...'9' => saw_digit = true,
            '.' => dots += 1,
            else => return false,
        }
    }
    if (!saw_digit or dots > 1) return false;
    // Valid number: type it.
    for (t[i..]) |ch| {
        switch (ch) {
            '0'...'9' => c.pressStd(.{ .digit = ch - '0' }),
            '.' => c.pressStd(.dot),
            else => unreachable,
        }
    }
    if (i == 1) c.pressStd(.neg);
    return true;
}

/// Scientific function words; returns true if handled.
fn handleSciWord(w: *Writer, c: *Calc, t: []const u8) !bool {
    const map = .{
        .{ "sin", SciKey.sin },   .{ "asin", SciKey.asin },
        .{ "cos", SciKey.cos },   .{ "acos", SciKey.acos },
        .{ "tan", SciKey.tan },   .{ "atan", SciKey.atan },
        .{ "sinh", SciKey.sinh }, .{ "asinh", SciKey.asinh },
        .{ "cosh", SciKey.cosh }, .{ "acosh", SciKey.acosh },
        .{ "tanh", SciKey.tanh }, .{ "atanh", SciKey.atanh },
        .{ "sqr", SciKey.sq },    .{ "sq", SciKey.sq },
        .{ "cube", SciKey.cube },
        .{ "sqrt", SciKey.sqrt }, .{ "cbrt", SciKey.cbrt },
        .{ "recip", SciKey.recip },
        .{ "ln", SciKey.ln },     .{ "log", SciKey.log },
        .{ "exp", SciKey.exp },   .{ "2^", SciKey.two_pow },
        .{ "fact", SciKey.fact }, .{ "!", SciKey.fact },
        .{ "pi", SciKey.pi },     .{ "e", SciKey.e_const },
        .{ "pow", SciKey.pow },   .{ "(", SciKey.lparen },
        .{ ")", SciKey.rparen },
    };
    inline for (map) |entry| {
        if (std.mem.eql(u8, t, entry[0])) {
            switch (c.pressSci(entry[1])) {
                .ok => return true,
                .not_implemented => {
                    try w.print("'{s}' is not implemented yet\n", .{entry[0]});
                    return true;
                },
                .domain_error, .syntax => {
                    try w.print("{s} ('{s}')\n", .{ c.eng.text(), entry[0] });
                    return true;
                },
            }
        }
    }
    return false;
}

fn printBanner(w: *Writer) !void {
    try w.writeAll(
        \\Horizon Calculator (CPU-only terminal edition)
        \\  simple  : 2 + 3 =   |   C   B   %   n(±)  .
        \\  advanced: 30 sin, 5 fact, pi, e, 2 sqrt, mc/mr/m+/m-, 2nd, angle
        \\  type 'help' for the full key list, 'q' to quit.
        \\
        \\
    );
}

fn printStatus(w: *Writer, c: *Calc) !void {
    const ang = switch (c.angle) {
        .deg => "DEG",
        .rad => "RAD",
        .grad => "GRAD",
    };
    const val = if (c.expr_active) c.exprText() else c.eng.text();
    if (c.eng.pending) |p| {
        var acc: [48]u8 = undefined;
        const lhs = c.eng.accText(&acc);
        try w.print("[{s}{s}] {s} | {s} {s} {s}\n", .{
            ang,             if (c.second) " 2nd" else "",
            val,             lhs,
            opGlyphStr(p),   c.noteText(),
        });
    } else {
        try w.print("[{s}{s}] {s} {s}\n", .{
            ang,             if (c.second) " 2nd" else "",
            val,             c.noteText(),
        });
    }
}

fn opGlyphStr(p: engine.Op) []const u8 {
    return switch (p) {
        .add => "+",
        .sub => "-",
        .mul => "*",
        .div => "/",
    };
}

fn printHistory(w: *Writer, c: *Calc) !void {
    if (c.hist_len == 0) {
        try w.writeAll("(no history)\n");
        return;
    }
    var i: usize = 0;
    while (i < c.hist_len) : (i += 1) {
        try w.print("{d}: {s} = {s}\n", .{
            i + 1,
            c.hist[i].exprText(),
            c.hist[i].resText(),
        });
    }
}

fn printHelp(w: *Writer) !void {
    try w.writeAll(
        \\── Simple keys ─────────────────────────────────────────
        \\  0-9 .        digits and decimal point
        \\  + - * /      operators (evaluated left to right)
        \\  =            evaluate
        \\  C            clear everything
        \\  B            backspace one character
        \\  n            negate (±) the current entry
        \\  %            percent
        \\── Advanced (apply to the number on screen) ───────────
        \\  sin cos tan asin acos atan        trig (see 'angle')
        \\  sinh cosh tanh asinh acosh atanh  hyperbolic
        \\  sqrt cbrt sqr cube recip ln log exp 2^
        \\  fact (!)     factorial
        \\  pi  e        constants
        \\  mc mr m+ m-  memory
        \\  2nd          toggle 2nd layer
        \\  angle        cycle DEG -> RAD -> GRAD (or 'deg'/'rad'/'grad')
        \\── Commands ────────────────────────────────────────────
        \\  hist         show history   |   clr   clear history
        \\  help         this list      |   q     quit
        \\  tz <time> <date> <from-zone> <to-zone>   timezone conversion
        \\  time <A> <+|-|*|/> <B>    clock <time> <+|-|*> <duration>
        \\Examples:
        \\  2 + 3 =
        \\  30 sin             (sin(30) in current angle mode)
        \\  45 cos
        \\  100 + 10 % =       (100 + 10% = 110)
        \\  rad  90 sin        (sin(90 rad))
        \\  (27/3)^2 =         typed expressions, with precedence
        \\  sin(30) =          function calls also work
        \\
    );
}
