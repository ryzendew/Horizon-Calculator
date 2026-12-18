//! Calculator application state: owns the platform handle, the shared Calc
//! engine, the window layout (key rectangles + labels), hit-testing and input
//! routing (pointer + keyboard -> calc.pressStd / calc.pressSci).
//!
//! Layout is computed from the *actual* window size reported by the
//! compositor, then key sizes scale to fit — blocks can never overlap.

const std = @import("std");
pub const calc = @import("calc");
pub const engine = @import("engine");
const keys = @import("keys");
const theme = @import("theme");
const wl = @import("platform");
pub const parser = @import("parser");
const persist = @import("persist");
pub const units = @import("units");

pub const c = wl.c;

pub const Mode = enum { simple, advanced, programmer, convert, notes, date, fin, stats, time };

/// Left mode rail: width in logical px and the items shown top-to-bottom
/// (same order as Ctrl+1..9). All modes are directly reachable from the rail.
pub const rail_w: f64 = 76.0;
pub const rail_modes = [_]Mode{ .simple, .advanced, .programmer, .convert, .notes, .date, .fin, .stats, .time };

/// Basic mode window size (300px content + rail) and its notes-expanded
/// width: the drawer opens outward beside Basic instead of covering it.
pub const basic_w: i32 = 376;
pub const basic_h: i32 = 510;
pub const notes_drawer_w: f64 = 340.0;
pub const basic_notes_w: i32 = basic_w + 340 + 10;

pub fn modeLabel(m: Mode) []const u8 {
    return switch (m) {
        .simple => "Basic",
        .advanced => "Sci",
        .programmer => "Prog",
        .convert => "Conv",
        .notes => "Notes",
        .date => "Date",
        .fin => "Fin",
        .stats => "Stats",
        .time => "Time",
    };
}

pub const FocusDir = enum { left, right, up, down };

pub const ConvAction = enum { cat_next, from_next, to_next, swap };

/// Mode-switch window animation (280 ms ease-out, per spec §2.3/5.11):
/// buffers are pre-sized to the bounding box once, then only the viewport
/// destination animates — the compositor scales the final-size buffer.
pub const Anim = struct {
    active: bool = false,
    t0_ms: i64 = 0,
    dur_ms: i64 = 280,
    from_w: f64 = 376,
    from_h: f64 = 510,
    to_w: f64 = 376,
    to_h: f64 = 510,
    last_w: i32 = -1,
    last_h: i32 = -1,
    resized: bool = false,
};

fn modeDims(m: Mode) struct { w: i32, h: i32 } {
    return switch (m) {
        .simple => .{ .w = basic_w, .h = basic_h },
        else => .{ .w = 840, .h = 560 },
    };
}

fn easeOutCubic(t: f64) f64 {
    const u = 1.0 - t;
    return 1.0 - u * u * u;
}

pub const Id = union(enum) {
    std: engine.Key,
    sci: keys.SciKey,
    prog: calc.ProgOp,
    prog_digit: u8,
    conv: ConvAction,
    bit: u8,
    rail_mode: Mode,
    notes_btn,
    date_field_a,
    date_field_b,
    date_swap,
    date_dur_tog,
    date_add_d,
    date_add_m,
    date_add_y,
    time_field_a,
    time_field_b,
    time_swap,
    time_op: calc.timecalc.Op,
    time_clock_tog,
    time_zone_tog,
    time_zone_from,
    time_zone_to,
    fin_reg: u8,
    fin_flows,
    fin_disc,
    fin_amort: u8,
    fin_solve_cyc,
    fin_per_cyc,
    fin_due_tog,
    fin_page_prev,
    fin_page_next,
    stats_field: u8,
    stats_sel_cyc,
    stats_clear,
    word: u8,
    signed_tog,
    rpn_tog,
    base_sel: u8,
    close,
    minimize,
    zoom,
    drag, // title-bar drag area (not a key)
};

pub const Kind = enum { digit, op, func, misc, accent, traffic, disabled };

pub const Button = struct {
    id: Id,
    x: f64 = 0,
    y: f64 = 0,
    w: f64 = 0,
    h: f64 = 0,
    kind: Kind = .misc,
    label: []const u8 = "",
    // Cached text metrics (width at base size + extents at fitted size) so
    // hover/press frames don't re-measure with cairo_text_extents.
    tw: f64 = -1,
    tsize: f64 = 0,
    ex_size: f64 = 0,
    ex_bx: f64 = 0,
    ex_by: f64 = 0,
    ex_w: f64 = 0,
    ex_h: f64 = 0,
};

pub const DirtyRect = struct { x: f64, y: f64, w: f64, h: f64 };

pub const max_buttons = 160;

/// Compact header height (title-free, traffic lights only) and the
/// display-well height (shared with draw.zig).
pub const title_h_simple: f64 = 30.0;
pub const title_h_wide: f64 = 30.0;
pub const display_h: f64 = 112.0;

const digit_labels = [_][]const u8{ "0", "1", "2", "3", "4", "5", "6", "7", "8", "9" };

pub fn stdGlyph(k: engine.Key) []const u8 {
    return switch (k) {
        .digit => |d| digit_labels[d],
        .dot => ".",
        .op => |o| switch (o) {
            .add => "+",
            .sub => "\u{2212}",
            .mul => "\u{00D7}",
            .div => "\u{00F7}",
        },
        .clear => "C",
        .backspace => "\u{232B}",
        .eq => "=",
        .neg => "\u{00B1}",
        .percent => "%",
    };
}

fn kindOf(k: engine.Key) Kind {
    return switch (k) {
        .digit, .dot => .digit,
        .op, .eq => .op,
        .clear, .backspace, .neg, .percent => .func,
    };
}

fn kindOfSci(k: keys.SciKey) Kind {
    return switch (k) {
        .second, .angle => .accent,
        else => .func,
    };
}

pub const App = struct {
    wl: *wl.Wayland,
    calc: calc.Calc = .{},
    pal: theme.Palette = .{},
    mode: Mode = .simple,

    width: i32 = 376,
    height: i32 = 510,

    /// History sidebar width in advanced mode (shared with draw.zig).
    sidebar_w: f64 = 180.0,

    anim: Anim = .{},
    hist_pop: bool = false,
    date_a_buf: [16]u8 = @splat(0),
    date_a_len: usize = 0,
    date_b_buf: [16]u8 = @splat(0),
    date_b_len: usize = 0,
    date_focus: u8 = 0, // 0 = A, 1 = B
    date_dur: bool = false,
    date_seeded: bool = false,
    date_a: ?calc.dates.Date = null,
    date_b: ?calc.dates.Date = null,
    date_a_secs: ?i64 = null,
    date_b_secs: ?i64 = null,
    // Time mode: duration / clock-of-day calculator. Focus: 0=A, 1=B,
    // 2=swap, 3..6=operator chips (+ - * /), 7=Clock toggle.
    time_a_buf: [20]u8 = @splat(0),
    time_a_len: usize = 0,
    time_b_buf: [20]u8 = @splat(0),
    time_b_len: usize = 0,
    time_focus: u8 = 0,
    time_op: calc.timecalc.Op = .add,
    time_clock: bool = false,
    time_zone: bool = false,
    time_seeded: bool = false,
    time_result: calc.timecalc.Result = .{ .err = .invalid_duration },
    time_note: [64]u8 = @splat(0),
    time_note_len: usize = 0,
    // Time-zone converter state (Zones submode): From/To IANA names + date.
    // Focus indices: 9 = From, 10 = To.
    zone_date_buf: [16]u8 = @splat(0),
    zone_date_len: usize = 0,
    zone_from_buf: [40]u8 = @splat(0),
    zone_from_len: usize = 0,
    zone_to_buf: [40]u8 = @splat(0),
    zone_to_len: usize = 0,
    zone_seeded: bool = false,
    zone_result: calc.timecalc.ZoneOutcome = .{ .err = .unknown_zone },
    help_open: bool = false,
    notes_open: bool = false,
    notes_anim_t0: i64 = 0,
    notes_anim_dur: i64 = 200,
    hist_hover: ?usize = null,
    last_click_ms: i64 = 0,
    last_click_x: f64 = 0,
    last_click_y: f64 = 0,
    pending_seen: ?engine.Op = null,
    pending_seen_valid: bool = false,
    press_t0: i64 = 0,
    release_idx: ?usize = null,
    release_t0: i64 = 0,
    focus: ?usize = null,
    menu_open: bool = false,
    menu_x: f64 = 0,
    menu_y: f64 = 0,
    conv_cat: usize = 0,
    conv_from: usize = 0,
    conv_to: usize = 1,
    conv_buf: [32]u8 = @splat(0),
    conv_len: usize = 0,
    rates: [7]f64 = units.builtin_rates,
    rates_date_buf: [64]u8 = @splat(0),
    rates_date: []const u8 = units.builtin_rates_date,
    // Financial mode (M11). Register order: N, I/Y, PV, PMT, FV.
    fin_reg_buf: [5][20]u8 = @splat(@splat(0)),
    fin_reg_len: [5]usize = @splat(0),
    fin_solve: calc.finance.SolveVar = .pmt,
    fin_per_index: usize = 3, // 12/yr
    fin_due: bool = false,
    fin_result: ?engine.Decimal = null,
    fin_result_ok: bool = false,
    fin_flows_buf: [256]u8 = @splat(0),
    fin_flows_len: usize = 0,
    fin_disc_buf: [20]u8 = @splat(0),
    fin_disc_len: usize = 0,
    fin_flows: [calc.finance.max_flows]engine.Decimal = @splat(.{}),
    fin_flows_count: usize = 0,
    fin_flows_ok: bool = true,
    fin_disc: engine.Decimal = .{},
    fin_disc_ok: bool = true,
    fin_npv: ?engine.Decimal = null,
    fin_irr_buf: [16]f64 = @splat(0),
    fin_irr_count: usize = 0,
    fin_irr_dirty: bool = true,
    fin_amort_buf: [4][20]u8 = @splat(@splat(0)), // principal, rate%, periods, extra
    fin_amort_len: [4]usize = @splat(0),
    /// Amortization schedule rows, allocated lazily on first Fin use so the
    /// base app footprint stays small.
    fin_rows: ?*[calc.finance.max_periods]calc.finance.AmortRow = null,
    fin_rows_count: usize = 0,
    fin_amort_total_interest: engine.Decimal = .{},
    fin_amort_payment: engine.Decimal = .{},
    fin_amort_status: calc.finance.AmortStatus = .ok,
    fin_page: usize = 0,
    fin_focus: u8 = 0, // 0..4 regs, 5 flows, 6 discount, 7..10 amort
    fin_seeded: bool = false,
    // Statistics mode (M12). Focus: 0..2 lists, 3..8 prob fields
    // (z, mu, sigma, a, b, pct), 9..11 binomial (n, p, k), 12 x0.
    stats_buf: [3][1024]u8 = @splat(@splat(0)),
    stats_len: [3]usize = @splat(0),
    stats_sel: u8 = 0,
    stats_vals: [3][calc.stats.max_list]engine.Decimal = @splat(@splat(.{})),
    stats_counts: [3]usize = @splat(0),
    stats_ok: [3]bool = @splat(true),
    stats_sorted: [calc.stats.max_list]engine.Decimal = @splat(.{}),
    stats_summary: ?calc.stats.Summary = null,
    stats_mode_vals: [16]engine.Decimal = @splat(.{}),
    stats_mode_count: usize = 0,
    stats_reg: ?calc.stats.Regression = null,
    stats_prob_buf: [6][20]u8 = @splat(@splat(0)),
    stats_prob_len: [6]usize = @splat(0),
    stats_bin_buf: [3][20]u8 = @splat(@splat(0)),
    stats_bin_len: [3]usize = @splat(0),
    stats_x0_buf: [20]u8 = @splat(0),
    stats_x0_len: usize = 0,
    stats_focus: u8 = 0,
    stats_seeded: bool = false,
    base_pal: theme.Palette = .{},
    de_palette: bool = false,
    matugen_cache: [4096]u8 = @splat(0),
    matugen_cache_len: usize = 0,
    matugen_last_check: i64 = 0,
    ime_buf: [128]u8 = @splat(0),
    ime_len: usize = 0,
    notes_buf: [16384]u8 = @splat(0),
    notes_len: usize = 0,
    reduce_motion: bool = false,

    /// Partial-damage repaint tracking (logical coords). Hover/press/value
    /// changes mark only the affected rects; resize/anim force full frames.
    dirty: [16]DirtyRect = undefined,
    dirty_count: usize = 0,
    full_dirty: bool = true,

    /// Bounding box of the current partial repaint (set by the frame loop);
    /// draw sections outside it are skipped entirely.
    clip_active: bool = false,
    clip_x0: f64 = 0,
    clip_y0: f64 = 0,
    clip_x1: f64 = 0,
    clip_y1: f64 = 0,

    mouse_x: f64 = 0,
    mouse_y: f64 = 0,
    hover: ?usize = null,
    pressed: ?usize = null,
    dragging: bool = false,

    needs_redraw: bool = true,
    quit: bool = false,

    buttons: [max_buttons]Button = undefined,
    button_count: usize = 0,

    pub fn pressAnimActive(self: *const App) bool {
        if (self.reduce_motion or self.pressed == null) return false;
        return nowMs() - self.press_t0 < 80;
    }

    pub fn releaseAnimActive(self: *const App) bool {
        if (self.reduce_motion or self.release_idx == null) return false;
        return nowMs() - self.release_t0 < 160;
    }

    pub fn clipHit(self: *const App, x: f64, y: f64, w: f64, h: f64) bool {
        if (!self.clip_active) return true;
        return x < self.clip_x1 and x + w > self.clip_x0 and y < self.clip_y1 and y + h > self.clip_y0;
    }

    pub fn init(wl_: *wl.Wayland) *App {
        const self = wl_.allocator.create(App) catch @panic("oom");
        self.* = .{ .wl = wl_ };
        return self;
    }

    pub fn deinit(self: *App) void {
        if (self.fin_rows) |rows| self.wl.allocator.destroy(rows);
        self.wl.allocator.destroy(self);
    }

    fn ensureFinRows(self: *App) ?*[calc.finance.max_periods]calc.finance.AmortRow {
        if (self.fin_rows) |rows| return rows;
        const rows = self.wl.allocator.create([calc.finance.max_periods]calc.finance.AmortRow) catch return null;
        self.fin_rows = rows;
        return rows;
    }

    pub fn requestRedraw(self: *App) void {
        self.needs_redraw = true;
    }

    pub fn markDirty(self: *App, x: f64, y: f64, w: f64, h: f64) void {
        if (w <= 0 or h <= 0) return;
        if (self.dirty_count >= self.dirty.len) {
            self.full_dirty = true;
            self.requestRedraw();
            return;
        }
        self.dirty[self.dirty_count] = .{ .x = x, .y = y, .w = w, .h = h };
        self.dirty_count += 1;
        self.requestRedraw();
    }

    fn markButton(self: *App, i: usize) void {
        const b = &self.buttons[i];
        self.markDirty(b.x - 4, b.y - 4, b.w + 8, b.h + 8);
    }

    fn markDisplay(self: *App) void {
        const wf: f64 = @floatFromInt(self.width);
        self.markDirty(rail_w + 8, self.titleH() + 6, wf - rail_w - 16, self.dispH() - 12);
    }

    fn markSidebar(self: *App) void {
        if (self.mode != .advanced or self.sidebar_w <= 0) return;
        const y0 = self.titleH() + self.dispH() + 12;
        const hf: f64 = @floatFromInt(self.height);
        self.markDirty(rail_w + 10, y0 - 2, self.sidebar_w, hf - y0 - 10);
    }

    pub fn clearDirty(self: *App) void {
        self.dirty_count = 0;
        self.full_dirty = false;
    }

    /// Display-well height: compact in Simple, taller in Advanced.
    pub fn dispH(self: *const App) f64 {
        return switch (self.mode) {
            .simple => 106.0,
            .programmer => 224.0,
            else => display_h,
        };
    }

    pub fn titleH(self: *const App) f64 {
        return if (self.mode == .simple) title_h_simple else title_h_wide;
    }

    fn add(self: *App, id: Id, x: f64, y: f64, w: f64, h: f64, kind: Kind, label: []const u8) void {
        if (self.button_count >= max_buttons) return;
        self.buttons[self.button_count] = .{ .id = id, .x = x, .y = y, .w = w, .h = h, .kind = kind, .label = label };
        self.button_count += 1;
    }

    fn addStd(self: *App, k: engine.Key, x: f64, y: f64, w: f64, h: f64) void {
        self.add(.{ .std = k }, x, y, w, h, kindOf(k), stdGlyph(k));
    }

    fn addSci(self: *App, k: keys.SciKey, x: f64, y: f64, w: f64, h: f64) void {
        self.add(.{ .sci = k }, x, y, w, h, kindOfSci(k), keys.label(k, self.calc.angle));
    }

    /// Recompute all key rectangles for the current mode and window size.
    pub fn relayout(self: *App) void {
        self.button_count = 0;
        self.hover = null;
        self.pressed = null;

        const wf: f64 = @floatFromInt(self.width);

        // Drag region first (hit-test prefers later buttons, so the traffic
        // lights and toggle added after it win inside the title bar).
        self.add(.drag, 0, 0, wf, self.titleH(), .traffic, "");

        // Traffic lights (always top-left). Mode navigation is the left
        // side rail below the title bar: every mode is directly visible.
        self.add(.close, 18, self.titleH() / 2 - 6, 12, 12, .traffic, "");
        self.add(.minimize, 36, self.titleH() / 2 - 6, 12, 12, .traffic, "");
        self.add(.zoom, 54, self.titleH() / 2 - 6, 12, 12, .traffic, "");
        for (rail_modes, 0..) |m, idx| {
            const r = self.railItemRect(idx);
            self.add(.{ .rail_mode = m }, r.x, r.y, r.w, r.h, .accent, modeLabel(m));
        }
        // Quick Notes shortcut in the header, visible in every mode.
        self.add(.notes_btn, wf - 12 - 66, self.titleH() / 2 - 10, 66, 20, .accent, "Notes");

        switch (self.mode) {
            .simple => self.layoutSimple(),
            .advanced => self.layoutAdvanced(),
            .programmer => self.layoutProgrammer(),
            .convert => self.layoutConvert(),
            .notes => self.layoutNotes(),
            .date => self.layoutDate(),
            .fin => self.layoutFin(),
            .stats => self.layoutStats(),
            .time => self.layoutTime(),
        }
        if (self.mode == .date and !self.date_seeded) self.seedDateFields();
        if (self.mode == .fin and !self.fin_seeded) self.seedFinFields();
        if (self.mode == .stats and !self.stats_seeded) self.seedStatsFields();
        if (self.mode == .time and !self.time_seeded) self.seedTimeFields();
        // Pending-operator highlight may have changed with this layout
        // (every key path funnels through relayout): dirty the old and
        // new operator buttons so partial repaints refresh both.
        const cur_pend = self.calc.pendingOp();
        if (!self.pending_seen_valid or self.pending_seen != cur_pend) {
            var i: usize = 0;
            while (i < self.button_count) : (i += 1) {
                const b = &self.buttons[i];
                if (b.id != .std) continue;
                const k = b.id.std;
                if (k != .op) continue;
                if (self.pending_seen_valid and k.op == self.pending_seen.?) self.markButton(i);
                if (cur_pend) |p| {
                    if (k.op == p) self.markButton(i);
                }
            }
            self.pending_seen = cur_pend;
            self.pending_seen_valid = true;
        }
        self.requestRedraw();
    }

    fn layoutSimple(self: *App) void {
        const wf: f64 = @floatFromInt(self.width);
        const hf: f64 = @floatFromInt(self.height);
        const rx: f64 = rail_w;
        // Keep the Basic calculator at its native 300px content width even
        // when the window expands outward for the Notes drawer.
        const aw: f64 = @min(wf - rx, 300.0);
        self.sidebar_w = 0;

        const gap: f64 = 10;
        const margin: f64 = 16;
        // Fit 4 columns inside the content area (right of the rail), cap the size.
        var kw: f64 = @min(84.0, (aw - 2 * margin - 3 * gap) / 4);
        kw = @max(kw, 40);
        const oy = self.titleH() + self.dispH() + 12;
        const avail_h = hf - oy - margin; // bottom margin matches the sides
        var kh: f64 = @min(kw, (avail_h - 4 * gap) / 5);
        kh = @max(kh, 36);

        const total_w = 4 * kw + 3 * gap;
        const ox = rx + (aw - total_w) / 2;
        const cw = kw + gap;
        const rh = kh + gap;

        const grid = [_]engine.Key{
            .clear, .neg, .percent, .{ .op = .div },
            .{ .digit = 7 }, .{ .digit = 8 }, .{ .digit = 9 }, .{ .op = .mul },
            .{ .digit = 4 }, .{ .digit = 5 }, .{ .digit = 6 }, .{ .op = .sub },
            .{ .digit = 1 }, .{ .digit = 2 }, .{ .digit = 3 }, .{ .op = .add },
        };
        var r: usize = 0;
        while (r < 4) : (r += 1) {
            var cc: usize = 0;
            while (cc < 4) : (cc += 1) {
                const k = grid[r * 4 + cc];
                self.addStd(k, ox + @as(f64, @floatFromInt(cc)) * cw, oy + @as(f64, @floatFromInt(r)) * rh, kw, kh);
            }
        }
        const by = oy + 4 * rh;
        self.addStd(.{ .digit = 0 }, ox, by, kw * 2 + gap, kh);
        self.addStd(.dot, ox + 2 * cw, by, kw, kh);
        self.addStd(.eq, ox + 3 * cw, by, kw, kh);
    }

    fn layoutProgrammer(self: *App) void {
        self.sidebar_w = 0;
        const wf: f64 = @floatFromInt(self.width);
        const hf: f64 = @floatFromInt(self.height);
        const rx: f64 = rail_w;
        const aw: f64 = wf - rx;
        const gap: f64 = 10;

        // Base selector pills (right, under the value).
        const base_y = self.titleH() + 64;
        const base_labels = [_][]const u8{ "BIN", "OCT", "DEC", "HEX" };
        const base_vals = [_]u8{ 2, 8, 10, 16 };
        var bx = wf - 16 - (4 * 44 + 3 * 6);
        for (base_vals, base_labels) |bv, bl| {
            const kind: Kind = if (self.calc.prog_base == bv) .op else .accent;
            self.add(.{ .base_sel = bv }, bx, base_y, 44, 24, kind, bl);
            bx += 44 + 6;
        }

        // Word-size + signed pills (left, above the bit view).
        const word_y = self.titleH() + 100;
        const word_vals = [_]u8{ 8, 16, 32, 64 };
        const word_labels = [_][]const u8{ "8", "16", "32", "64" };
        var wx: f64 = rx + 24;
        for (word_vals, word_labels) |wv, wlab| {
            const kind: Kind = if (self.calc.prog_bits == wv) .op else .accent;
            self.add(.{ .word = wv }, wx, word_y, 36, 24, kind, wlab);
            wx += 36 + 6;
        }
        self.add(.signed_tog, wx, word_y, 52, 24, if (self.calc.prog_signed) .op else .accent, if (self.calc.prog_signed) "SGN" else "UNS");

        // Bit view: 64 clickable cells, high bit first (§8.7).
        const bit_y0 = self.titleH() + 134;
        const pitch = (aw - 32) / 16;
        var row: usize = 0;
        while (row < 4) : (row += 1) {
            var col: usize = 0;
            while (col < 16) : (col += 1) {
                const bit: u8 = @intCast(63 - (row * 16 + col));
                self.add(.{ .bit = bit }, rx + 16 + @as(f64, @floatFromInt(col)) * pitch, bit_y0 + @as(f64, @floatFromInt(row)) * 18, pitch - 2, 16, .func, "");
            }
        }

        // Keypad grid (6 cols x 5 rows): digits (disabled above the base)
        // on the left/centre, bitwise ops on the right.
        const oy = self.titleH() + self.dispH() + 12;
        const avail_h = hf - oy - 16;
        const kw = (aw - 32 - 5 * gap) / 6;
        var kh: f64 = @min(64.0, (avail_h - 4 * gap) / 5);
        kh = @max(kh, 36);
        const rh = kh + gap;
        const GridKey = struct { id: Id, label: []const u8, kind: Kind };
        const rows = [_][6]GridKey{
            .{
                .{ .id = .{ .prog = .clear }, .label = "CLR", .kind = .accent },
                .{ .id = .{ .prog = .neg }, .label = "±", .kind = .func },
                .{ .id = .{ .prog = .not }, .label = "~", .kind = .func },
                .{ .id = .{ .prog = .bswap }, .label = "BSWAP", .kind = .func },
                .{ .id = .{ .prog = .and_ }, .label = "AND", .kind = .func },
                .{ .id = .{ .prog = .eq }, .label = "=", .kind = .op },
            },
            .{
                .{ .id = .{ .prog_digit = 7 }, .label = "7", .kind = .digit },
                .{ .id = .{ .prog_digit = 8 }, .label = "8", .kind = .digit },
                .{ .id = .{ .prog_digit = 9 }, .label = "9", .kind = .digit },
                .{ .id = .{ .prog_digit = 10 }, .label = "A", .kind = .digit },
                .{ .id = .{ .prog = .shl }, .label = "SHL", .kind = .func },
                .{ .id = .{ .prog = .or_ }, .label = "OR", .kind = .func },
            },
            .{
                .{ .id = .{ .prog_digit = 4 }, .label = "4", .kind = .digit },
                .{ .id = .{ .prog_digit = 5 }, .label = "5", .kind = .digit },
                .{ .id = .{ .prog_digit = 6 }, .label = "6", .kind = .digit },
                .{ .id = .{ .prog_digit = 11 }, .label = "B", .kind = .digit },
                .{ .id = .{ .prog = .shr }, .label = "SHR", .kind = .func },
                .{ .id = .{ .prog = .xor_ }, .label = "XOR", .kind = .func },
            },
            .{
                .{ .id = .{ .prog_digit = 1 }, .label = "1", .kind = .digit },
                .{ .id = .{ .prog_digit = 2 }, .label = "2", .kind = .digit },
                .{ .id = .{ .prog_digit = 3 }, .label = "3", .kind = .digit },
                .{ .id = .{ .prog_digit = 12 }, .label = "C", .kind = .digit },
                .{ .id = .{ .prog = .rol }, .label = "ROL", .kind = .func },
                .{ .id = .{ .prog = .nand }, .label = "NAND", .kind = .func },
            },
            .{
                .{ .id = .{ .prog_digit = 0 }, .label = "0", .kind = .digit },
                .{ .id = .{ .prog = .nor }, .label = "NOR", .kind = .func },
                .{ .id = .{ .prog_digit = 13 }, .label = "D", .kind = .digit },
                .{ .id = .{ .prog_digit = 14 }, .label = "E", .kind = .digit },
                .{ .id = .{ .prog_digit = 15 }, .label = "F", .kind = .digit },
                .{ .id = .{ .prog = .ror }, .label = "ROR", .kind = .func },
            },
        };
        for (rows, 0..) |row_keys, r| {
            for (row_keys, 0..) |gk, cc| {
                var kind = gk.kind;
                if (gk.id == .prog_digit and gk.id.prog_digit >= self.calc.prog_base) kind = .disabled;
                self.add(gk.id, rx + 16 + @as(f64, @floatFromInt(cc)) * (kw + gap), oy + @as(f64, @floatFromInt(r)) * rh, kw, kh, kind, gk.label);
            }
        }
    }

    fn layoutNotes(self: *App) void {
        // Keyboard-only editor (§8.9): no keypad buttons; the variables
        // sidebar replaces the history sidebar in draw.zig.
        self.sidebar_w = 210.0;
    }

    fn layoutDate(self: *App) void {
        self.sidebar_w = 0;
        const wf: f64 = @floatFromInt(self.width);
        const rx: f64 = rail_w;
        const aw: f64 = wf - rx;
        const gap: f64 = 10;
        // Field row: [A] [B] [Swap], like Convert's action row. Field
        // rects double as wells; their text is drawn by drawDateFields.
        const oy = self.titleH() + self.dispH() + 12;
        const swap_w: f64 = 52;
        const slot_w = (aw - 32 - swap_w - 3 * gap) / 3;
        const x0 = rx + 16;
        self.add(.date_field_a, x0, oy, slot_w, 38, .accent, "");
        self.add(.date_field_b, x0 + slot_w + gap, oy, slot_w, 38, .accent, "");
        self.add(.date_swap, x0 + 2 * (slot_w + gap), oy, swap_w, 38, .func, "Swap");
        // Second row: Duration toggle + add-to-A chips (date kind only
        // meaningful for +1d/+1mo/+1y; in duration kind they are inert
        // and rejected with a note).
        const cy = oy + 48;
        const chip_w = (aw - 32 - 3 * gap) / 4;
        self.add(.date_dur_tog, x0, cy, chip_w, 38, if (self.date_dur) .op else .accent, "Duration");
        self.add(.date_add_d, x0 + (chip_w + gap), cy, chip_w, 38, .func, "+1 day");
        self.add(.date_add_m, x0 + 2 * (chip_w + gap), cy, chip_w, 38, .func, "+1 month");
        self.add(.date_add_y, x0 + 3 * (chip_w + gap), cy, chip_w, 38, .func, "+1 year");
    }

    fn layoutTime(self: *App) void {
        self.sidebar_w = 0;
        const wf: f64 = @floatFromInt(self.width);
        const rx: f64 = rail_w;
        const aw: f64 = wf - rx;
        const gap: f64 = 10;
        // Field row: [A] [B] [Swap], same geometry as Date/Convert.
        const oy = self.titleH() + self.dispH() + 12;
        const swap_w: f64 = 52;
        const slot_w = (aw - 32 - swap_w - 3 * gap) / 3;
        const x0 = rx + 16;
        self.add(.time_field_a, x0, oy, slot_w, 38, .accent, "");
        self.add(.time_field_b, x0 + slot_w + gap, oy, slot_w, 38, .accent, "");
        self.add(.time_swap, x0 + 2 * (slot_w + gap), oy, swap_w, 38, .func, "Swap");
        // Operator chips (+ − × ÷) + Clock / Zones submode toggles.
        const cy = oy + 48;
        const chip_w = (aw - 32 - 5 * gap) / 6;
        const chips = [_]struct { op: calc.timecalc.Op, label: []const u8 }{
            .{ .op = .add, .label = "+ Add" },
            .{ .op = .sub, .label = "\u{2212} Sub" },
            .{ .op = .mul, .label = "\u{00D7} Mul" },
            .{ .op = .div, .label = "\u{00F7} Div" },
        };
        for (chips, 0..) |chip, i| {
            var kind: Kind = if (self.time_op == chip.op) .op else .accent;
            if (self.time_zone) {
                kind = .disabled;
            } else if (self.time_clock and (chip.op == .mul or chip.op == .div)) {
                kind = .disabled;
            }
            self.add(.{ .time_op = chip.op }, x0 + @as(f64, @floatFromInt(i)) * (chip_w + gap), cy, chip_w, 38, kind, chip.label);
        }
        self.add(.time_clock_tog, x0 + 4 * (chip_w + gap), cy, chip_w, 38, if (self.time_clock) .op else .accent, "Clock");
        self.add(.time_zone_tog, x0 + 5 * (chip_w + gap), cy, chip_w, 38, if (self.time_zone) .op else .accent, "Zones");
        // Zone selectors (Zones submode only): two editable IANA zone fields.
        if (self.time_zone) {
            const zy = cy + 48;
            const zw = (aw - 32 - gap) / 2;
            self.add(.time_zone_from, x0, zy, zw, 38, .accent, "");
            self.add(.time_zone_to, x0 + zw + gap, zy, zw, 38, .accent, "");
        }
    }

    fn layoutFin(self: *App) void {
        self.sidebar_w = 0;
        const wf: f64 = @floatFromInt(self.width);
        const rx: f64 = rail_w;
        const aw: f64 = wf - rx;
        const gap: f64 = 8;
        const oy = self.titleH() + self.dispH() + 12;
        const fh: f64 = 34;
        const x0 = rx + 16;
        // TVM register fields: N, I/Y, PV, PMT, FV
        const slot = (aw - 32 - 4 * gap) / 5;
        var i: usize = 0;
        while (i < 5) : (i += 1) {
            self.add(.{ .fin_reg = @intCast(i) }, x0 + @as(f64, @floatFromInt(i)) * (slot + gap), oy, slot, fh, .accent, "");
        }
        // Control row: Solve-for, periods/yr, due toggle, schedule pager.
        const cy = oy + fh + 6;
        const solve_labels = [_][]const u8{ "Solve N", "Solve I/Y", "Solve PV", "Solve PMT", "Solve FV" };
        const solve_idx: usize = @intFromEnum(self.fin_solve);
        self.add(.fin_solve_cyc, x0, cy, slot, fh, .func, solve_labels[solve_idx]);
        const per_labels = [_][]const u8{ "1/yr", "2/yr", "4/yr", "12/yr", "24/yr", "26/yr", "52/yr", "365/yr" };
        self.add(.fin_per_cyc, x0 + (slot + gap), cy, slot, fh, .func, per_labels[self.fin_per_index]);
        self.add(.fin_due_tog, x0 + 2 * (slot + gap), cy, slot, fh, if (self.fin_due) .op else .accent, "Due");
        self.add(.fin_page_prev, x0 + 3 * (slot + gap), cy, slot, fh, .func, "Prev");
        self.add(.fin_page_next, x0 + 4 * (slot + gap), cy, slot, fh, .func, "Next");
        // Cash-flow fields: flows (wide) + discount %.
        const fy = cy + fh + 6;
        const flows_w = (aw - 32 - gap) * 2 / 3;
        self.add(.fin_flows, x0, fy, flows_w, fh, .accent, "");
        self.add(.fin_disc, x0 + flows_w + gap, fy, aw - 32 - gap - flows_w, fh, .accent, "");
        // Amortization fields: principal, rate %, periods, extra.
        const ay = fy + fh + 6;
        const aslot = (aw - 32 - 3 * gap) / 4;
        var j: usize = 0;
        while (j < 4) : (j += 1) {
            self.add(.{ .fin_amort = @intCast(j) }, x0 + @as(f64, @floatFromInt(j)) * (aslot + gap), ay, aslot, fh, .accent, "");
        }
    }

    fn layoutStats(self: *App) void {
        self.sidebar_w = 0;
        const wf: f64 = @floatFromInt(self.width);
        const rx: f64 = rail_w;
        const aw: f64 = wf - rx;
        const gap: f64 = 8;
        const oy = self.titleH() + self.dispH() + 12;
        const fh: f64 = 34;
        const x0 = rx + 16;
        const slot3 = (aw - 32 - 2 * gap) / 3;
        var i: usize = 0;
        while (i < 3) : (i += 1) {
            self.add(.{ .stats_field = @intCast(i) }, x0 + @as(f64, @floatFromInt(i)) * (slot3 + gap), oy, slot3, fh, .accent, "");
        }
        const cy = oy + fh + 6;
        const sel_labels = [_][]const u8{ "One-var: L1", "One-var: L2", "One-var: L3" };
        const half = (aw - 32 - gap) / 2;
        self.add(.stats_sel_cyc, x0, cy, half, fh, .func, sel_labels[self.stats_sel]);
        self.add(.stats_clear, x0 + half + gap, cy, half, fh, .func, "Clear list");
        const py = cy + fh + 6;
        const slot6 = (aw - 32 - 5 * gap) / 6;
        i = 0;
        while (i < 6) : (i += 1) {
            self.add(.{ .stats_field = @intCast(3 + i) }, x0 + @as(f64, @floatFromInt(i)) * (slot6 + gap), py, slot6, fh, .accent, "");
        }
        const by = py + fh + 6;
        const slot4 = (aw - 32 - 3 * gap) / 4;
        i = 0;
        while (i < 4) : (i += 1) {
            self.add(.{ .stats_field = @intCast(9 + i) }, x0 + @as(f64, @floatFromInt(i)) * (slot4 + gap), by, slot4, fh, .accent, "");
        }
    }

    fn layoutConvert(self: *App) void {
        self.sidebar_w = 0;
        const wf: f64 = @floatFromInt(self.width);
        const hf: f64 = @floatFromInt(self.height);
        const rx: f64 = rail_w;
        const aw: f64 = wf - rx;
        const gap: f64 = 10;
        // Action row: [Category] [From] [Swap] [To] cycle buttons (§8.8).
        const oy = self.titleH() + self.dispH() + 12;
        const swap_w: f64 = 52;
        const slot_w = (aw - 32 - swap_w - 3 * gap) / 3;
        const x0 = rx + 16;
        self.add(.{ .conv = .cat_next }, x0, oy, slot_w, 38, .accent, units.categoryName(self.conv_cat));
        self.add(.{ .conv = .from_next }, x0 + slot_w + gap, oy, slot_w, 38, .func, units.unitSymbol(self.conv_cat, self.conv_from));
        self.add(.{ .conv = .swap }, x0 + 2 * (slot_w + gap), oy, swap_w, 38, .func, "Swap");
        self.add(.{ .conv = .to_next }, x0 + 2 * (slot_w + gap) + swap_w + gap, oy, slot_w, 38, .func, units.unitSymbol(self.conv_cat, self.conv_to));
        // Keypad (same keys as Simple; routed to convert entry in activate).
        const koy = oy + 50;
        var kw: f64 = @min(84.0, (aw - 32 - 3 * gap) / 4);
        kw = @max(kw, 40);
        const avail_h = hf - koy - 16;
        var kh: f64 = @min(kw, (avail_h - 4 * gap) / 5);
        kh = @max(kh, 36);
        const total_w = 4 * kw + 3 * gap;
        const ox = rx + (aw - total_w) / 2;
        const cw = kw + gap;
        const rh = kh + gap;
        const grid = [_]engine.Key{
            .clear, .neg, .percent, .{ .op = .div },
            .{ .digit = 7 }, .{ .digit = 8 }, .{ .digit = 9 }, .{ .op = .mul },
            .{ .digit = 4 }, .{ .digit = 5 }, .{ .digit = 6 }, .{ .op = .sub },
            .{ .digit = 1 }, .{ .digit = 2 }, .{ .digit = 3 }, .{ .op = .add },
        };
        var r: usize = 0;
        while (r < 4) : (r += 1) {
            var cc: usize = 0;
            while (cc < 4) : (cc += 1) {
                const k = grid[r * 4 + cc];
                self.addStd(k, ox + @as(f64, @floatFromInt(cc)) * cw, koy + @as(f64, @floatFromInt(r)) * rh, kw, kh);
            }
        }
        const by = koy + 4 * rh;
        self.addStd(.{ .digit = 0 }, ox, by, kw * 2 + gap, kh);
        self.addStd(.dot, ox + 2 * cw, by, kw, kh);
        self.addStd(.eq, ox + 3 * cw, by, kw, kh);
    }

    fn layoutAdvanced(self: *App) void {
        const wf: f64 = @floatFromInt(self.width);
        const hf: f64 = @floatFromInt(self.height);
        const rx: f64 = rail_w;

        // History sidebar (hidden if the window is very narrow).
        self.sidebar_w = if (wf >= 640) 210.0 else 0.0;

        const oy = self.titleH() + self.dispH() + 12;
        const avail_h = hf - oy - 16;

        // Blocks: scientific (5 cols) | gap | standard (4 cols), right-aligned
        // to the window edge. Everything (keys and gaps) scales to fit the
        // real width, so blocks can never overlap or clip at any size.
        var skw: f64 = 78;
        var fkw: f64 = 66;
        const content_w = wf - rx - self.sidebar_w - 12;
        const desired0 = 5 * fkw + 4 * 8 + 24 + 4 * skw + 3 * 10;
        const s: f64 = if (desired0 > content_w) content_w / desired0 else 1.0;
        skw = @max(18, skw * s);
        fkw = @max(16, fkw * s);
        const gap = @max(3, 10 * s);
        const fgap = @max(3, 8 * s);
        const between = @max(6, 24 * s);
        const std_w = 4 * skw + 3 * gap;
        const sci_w = 5 * fkw + 4 * fgap;
        const s_ox = wf - 12 - std_w;
        // Never start into the rail/sidebar, even in an undersized window.
        const f_ox = @max(rx + self.sidebar_w + 8, s_ox - between - sci_w);

        // Key height from the available vertical space.
        var kh: f64 = @min(66.0, (avail_h - 4 * gap) / 5);
        kh = @max(kh, 36);
        const rh = kh + gap;

        const grid = [_]engine.Key{
            .clear, .neg, .percent, .{ .op = .div },
            .{ .digit = 7 }, .{ .digit = 8 }, .{ .digit = 9 }, .{ .op = .mul },
            .{ .digit = 4 }, .{ .digit = 5 }, .{ .digit = 6 }, .{ .op = .sub },
            .{ .digit = 1 }, .{ .digit = 2 }, .{ .digit = 3 }, .{ .op = .add },
        };
        var r: usize = 0;
        while (r < 4) : (r += 1) {
            var cc: usize = 0;
            while (cc < 4) : (cc += 1) {
                const k = grid[r * 4 + cc];
                self.addStd(k, s_ox + @as(f64, @floatFromInt(cc)) * (skw + gap), oy + @as(f64, @floatFromInt(r)) * rh, skw, kh);
            }
        }
        const by = oy + 4 * rh;
        self.addStd(.{ .digit = 0 }, s_ox, by, skw * 2 + gap, kh);
        self.addStd(.dot, s_ox + 2 * (skw + gap), by, skw, kh);
        self.addStd(.eq, s_ox + 3 * (skw + gap), by, skw, kh);

        // Scientific 5x5 grid from keys.zig (2nd-layer aware).
        var sr: usize = 0;
        while (sr < 5) : (sr += 1) {
            var sc: usize = 0;
            while (sc < 5) : (sc += 1) {
                const sk = keys.sciAt(sc, sr, self.calc.second);
                self.addSci(sk, f_ox + @as(f64, @floatFromInt(sc)) * (fkw + fgap), oy + @as(f64, @floatFromInt(sr)) * rh, fkw, kh);
            }
        }
        // RPN mode toggle (bottom-left of the display well, with breathing
        // room above the well outline).
        self.add(.rpn_tog, rx + 24, self.titleH() + self.dispH() - 46, 60, 26, if (self.calc.rpn_mode) .op else .accent, "RPN");
    }

    /// Find the topmost button under a point (later buttons win).
    pub fn hitTest(self: *App, x: f64, y: f64) ?usize {
        var i: usize = self.button_count;
        while (i > 0) {
            i -= 1;
            const b = &self.buttons[i];
            if (x >= b.x and x < b.x + b.w and y >= b.y and y < b.y + b.h) return i;
        }
        return null;
    }

    pub fn onPointerMove(self: *App, x: f64, y: f64) void {
        self.mouse_x = x;
        self.mouse_y = y;
        if (self.focus) |f| {
            self.focus = null;
            if (f < self.button_count) self.markButton(f);
        }
        if (self.notes_open or self.notesAnimActive()) {
            // Slide-over notes panel: only header controls stay hoverable.
            const dh = self.hitTest(x, y);
            var keep: ?usize = null;
            if (dh) |hi| {
                const b = &self.buttons[hi];
                if (b.y < self.titleH()) {
                    switch (b.id) {
                        .notes_btn, .close, .minimize, .zoom => keep = hi,
                        else => {},
                    }
                }
            }
            if (keep != self.hover) {
                if (self.hover) |old| self.markButton(old);
                self.hover = keep;
                if (keep) |n| self.markButton(n);
                self.requestRedraw();
            }
            self.wl.setCursor(if (keep != null) "pointer" else "left_ptr");
            if (self.hist_hover != null) {
                self.hist_hover = null;
                self.markSidebar();
                self.requestRedraw();
            }
            return;
        }
        const h = self.hitTest(x, y);
        if (h != self.hover) {
            if (self.hover) |old| self.markButton(old);
            self.hover = h;
            if (h) |n| {
                self.markButton(n);
                self.wl.setCursor(if (self.buttons[n].id == .drag) "move" else "pointer");
            } else {
                self.wl.setCursor("left_ptr");
            }
            self.requestRedraw();
        }
        // History-sidebar rows are clickable areas, not buttons.
        const he = self.historyEntryAt(x, y);
        if (he != self.hist_hover) {
            self.hist_hover = he;
            self.markSidebar();
            if (he != null and self.hover == null) {
                self.wl.setCursor("pointer");
            } else if (he == null and self.hover == null) {
                self.wl.setCursor("left_ptr");
            }
            self.requestRedraw();
        }
    }

    fn menuAction(self: *App, idx: usize) void {
        switch (idx) {
            0 => { // Copy result (plain digits, §6.5)
                if (!self.calc.eng.err) self.wl.copyText(self.calc.eng.text());
            },
            1 => self.wl.requestPaste(),
            2 => { // Copy as LaTeX
                var buf: [256]u8 = undefined;
                self.wl.copyText(self.toLatex(&buf));
            },
            else => {},
        }
    }

    fn toLatex(self: *const App, buf: []u8) []const u8 {
        const src = if (self.calc.expr_active) self.calc.exprText() else self.calc.eng.text();
        var n: usize = 0;
        var depth: usize = 0;
        var sqrt_stack: [16]usize = undefined;
        var sqrt_n: usize = 0;
        const put = struct {
            fn f(b: []u8, nn: *usize, s: []const u8) void {
                if (nn.* + s.len >= b.len) return;
                @memcpy(b[nn.* .. nn.* + s.len], s);
                nn.* += s.len;
            }
        }.f;
        put(buf, &n, "$");
        var i: usize = 0;
        while (i < src.len) {
            if (std.mem.startsWith(u8, src[i..], "sqrt(")) {
                put(buf, &n, "\\sqrt{");
                depth += 1;
                if (sqrt_n < sqrt_stack.len) {
                    sqrt_stack[sqrt_n] = depth;
                    sqrt_n += 1;
                }
                i += 5;
                continue;
            }
            if (std.mem.startsWith(u8, src[i..], "pi") and (i + 2 >= src.len or !std.ascii.isAlphabetic(src[i + 2]))) {
                put(buf, &n, "\\pi");
                i += 2;
                continue;
            }
            switch (src[i]) {
                '(' => {
                    put(buf, &n, "(");
                    depth += 1;
                },
                ')' => {
                    if (sqrt_n > 0 and depth == sqrt_stack[sqrt_n - 1]) {
                        put(buf, &n, "}");
                        sqrt_n -= 1;
                    } else {
                        put(buf, &n, ")");
                    }
                    if (depth > 0) depth -= 1;
                },
                '*' => put(buf, &n, " \\times "),
                '/' => put(buf, &n, " / "),
                else => {
                    if (n < buf.len) {
                        buf[n] = src[i];
                        n += 1;
                    }
                },
            }
            i += 1;
        }
        put(buf, &n, "$");
        return buf[0..n];
    }

    pub fn onPointerButton(self: *App, button: u32, pressed: bool) void {
        if (button == 0x111) { // BTN_RIGHT: display context menu (§6.1)
            if (!pressed) return;
            if (self.notes_open or self.notesAnimActive()) return;
            const wf: f64 = @floatFromInt(self.width);
            const hf: f64 = @floatFromInt(self.height);
            const dy0 = self.titleH();
            const dh = self.dispH();
            if (self.mouse_x >= rail_w + 10 and self.mouse_x < wf - 10 and self.mouse_y >= dy0 + 8 and self.mouse_y < dy0 + dh - 8) {
                self.menu_x = @min(self.mouse_x, wf - 200);
                self.menu_y = @min(self.mouse_y, hf - 118);
                self.menu_open = true;
                self.full_dirty = true;
                self.requestRedraw();
            }
            return;
        }
        if (button != 0x110) return; // BTN_LEFT
        if (pressed) {
            if (self.help_open) {
                self.help_open = false;
                self.full_dirty = true;
                self.requestRedraw();
                return;
            }
            if (self.menu_open) {
                const mx = self.mouse_x;
                const my = self.mouse_y;
                if (mx >= self.menu_x and mx < self.menu_x + 190 and my >= self.menu_y and my < self.menu_y + 110) {
                    const idx: usize = @intFromFloat(@floor((my - self.menu_y - 4) / 34));
                    if (idx < 3) self.menuAction(idx);
                }
                self.menu_open = false;
                self.full_dirty = true;
                self.requestRedraw();
                return;
            }
            if (self.hist_pop and self.mode == .simple) {
                const r = self.histPopRect();
                const mx = self.mouse_x;
                const my = self.mouse_y;
                if (mx >= r.x and mx < r.x + r.w and my >= r.y and my < r.y + r.h) {
                    const rel_y = my - (r.y + 42);
                    if (rel_y >= 0) {
                        const idx: usize = @intFromFloat(@floor(rel_y / 36));
                        if (idx < self.calc.hist_len) {
                            self.calc.pushUndo();
                            _ = self.calc.loadHistory(idx);
                        }
                    }
                }
                self.hist_pop = false;
                self.full_dirty = true;
                self.markDisplay();
                self.requestRedraw();
                return;
            }
            if (self.notes_open or self.notesAnimActive()) {
                const nr = self.notesDrawerRect();
                const in_panel = self.mouse_x >= nr.x and self.mouse_x < nr.x + nr.w and self.mouse_y >= nr.y and self.mouse_y < nr.y + nr.h;
                var allow = false;
                if (self.hitTest(self.mouse_x, self.mouse_y)) |hi| {
                    const hb = &self.buttons[hi];
                    if (hb.y < self.titleH()) {
                        switch (hb.id) {
                            .notes_btn, .close, .minimize, .zoom => allow = true,
                            else => {},
                        }
                    }
                }
                if (!allow) {
                    if (!in_panel) self.setNotesDrawer(false);
                    return;
                }
            }
            // Advanced history sidebar: click a row to load its result.
            if (self.historyEntryAt(self.mouse_x, self.mouse_y)) |idx| {
                self.calc.pushUndo();
                _ = self.calc.loadHistory(idx);
                self.markDisplay();
                self.requestRedraw();
                return;
            }
            // Double-clicking the header never maximizes; the app stays
            // floating (clear any maximize/fullscreen state a WM applied).
            const click_now = nowMs();
            const cdx = self.mouse_x - self.last_click_x;
            const cdy = self.mouse_y - self.last_click_y;
            const dbl_click = self.last_click_ms != 0 and click_now - self.last_click_ms < 400 and
                cdx * cdx + cdy * cdy < 64;
            self.last_click_ms = click_now;
            self.last_click_x = self.mouse_x;
            self.last_click_y = self.mouse_y;
            if (dbl_click) {
                if (self.hitTest(self.mouse_x, self.mouse_y)) |ci| {
                    if (self.buttons[ci].id == .drag) {
                        self.last_click_ms = 0;
                        self.wl.ensureFloating();
                        return;
                    }
                }
            }
            if (self.hitTest(self.mouse_x, self.mouse_y)) |i| {
                const b = &self.buttons[i];
                if (b.id == .drag) {
                    self.dragging = true;
                    self.wl.windowMove(self.wl.pointer_serial);
                    return;
                }
                self.pressed = i;
                self.press_t0 = nowMs();
                self.markButton(i);
            }
        } else {
            if (self.pressed) |i| {
                const b = &self.buttons[i];
                self.activate(b.id);
                self.pressed = null;
                self.release_idx = i;
                self.release_t0 = nowMs();
                self.markButton(i);
            }
            self.dragging = false;
        }
    }

    fn activate(self: *App, id: Id) void {
        const hist_before = self.calc.hist_len;
        switch (id) {
            .prog, .prog_digit, .bit, .word, .signed_tog, .base_sel => self.calc.pushUndo(),
            else => {},
        }
        switch (id) {
            .std => |k| self.feedStdMode(k),
            .sci => |k| self.feedSci(k),
            .prog => |op| self.progOp(op),
            .prog_digit => |d| self.calc.progDigit(d),
            .conv => |a| self.convAction(a),
            .bit => |i| self.calc.progToggleBit(i),
            .rail_mode => |m| {
                self.gotoMode(m);
                return;
            },
            .notes_btn => {
                self.toggleNotesDrawer();
                return;
            },
            .date_field_a => self.date_focus = 0,
            .date_field_b => self.date_focus = 1,
            .date_swap => self.dateSwap(),
            .date_dur_tog => {
                self.date_dur = !self.date_dur;
                self.date_a_len = 0;
                self.date_b_len = 0;
                self.date_focus = 0;
                self.refreshDates();
            },
            .date_add_d => self.dateAddToA(.day),
            .date_add_m => self.dateAddToA(.month),
            .date_add_y => self.dateAddToA(.year),
            .time_field_a => self.time_focus = 0,
            .time_field_b => self.time_focus = 1,
            .time_swap => self.timeSwap(),
            .time_op => |op| {
                if (self.time_zone) {
                    self.setTimeNote("Turn off Zones to use operators");
                } else if (self.time_clock and (op == .mul or op == .div)) {
                    self.setTimeNote(calc.timecalc.errMessage(.clock_op));
                } else {
                    self.time_op = op;
                    self.refreshTime();
                }
            },
            .time_clock_tog => {
                self.time_clock = !self.time_clock;
                if (self.time_clock) {
                    self.time_zone = false;
                    if (self.time_op == .mul or self.time_op == .div) self.time_op = .add;
                }
                if (!self.timeFocusEnabled(self.time_focus)) self.time_focus = 0;
                self.refreshTime();
            },
            .time_zone_tog => {
                self.time_zone = !self.time_zone;
                if (self.time_zone) {
                    self.time_clock = false;
                    self.seedZoneFields();
                } else if (self.time_focus >= 9) {
                    self.time_focus = 0;
                }
                self.refreshTime();
            },
            .time_zone_from => self.time_focus = 9,
            .time_zone_to => self.time_focus = 10,
            .fin_reg => |i| self.fin_focus = i,
            .fin_flows => self.fin_focus = 5,
            .fin_disc => self.fin_focus = 6,
            .fin_amort => |i| self.fin_focus = 7 + i,
            .fin_solve_cyc => {
                self.fin_solve = @enumFromInt(@rem(@intFromEnum(self.fin_solve) + 1, 5));
                self.refreshFin();
            },
            .fin_per_cyc => {
                self.fin_per_index = @rem(self.fin_per_index + 1, calc.finance.per_year_count);
                self.fin_page = 0;
                self.refreshFin();
            },
            .fin_due_tog => {
                self.fin_due = !self.fin_due;
                self.refreshFin();
            },
            .fin_page_prev => {
                if (self.fin_page > 0) self.fin_page -= 1;
            },
            .fin_page_next => {
                if ((self.fin_page + 1) * 12 < self.fin_rows_count) self.fin_page += 1;
            },
            .stats_field => |i| self.stats_focus = i,
            .stats_sel_cyc => {
                self.stats_sel = @rem(self.stats_sel + 1, 3);
                self.refreshStats();
            },
            .stats_clear => {
                self.stats_len[self.stats_sel] = 0;
                self.refreshStats();
            },
            .word => |w| self.calc.progSetWord(w),
            .signed_tog => {
                self.calc.prog_signed = !self.calc.prog_signed;
            },
            .base_sel => |b| {
                self.calc.prog_base = b;
            },
            .rpn_tog => {
                self.calc.rpn_mode = !self.calc.rpn_mode;
                if (!self.calc.rpn_mode and self.calc.rpn_len > 0) {
                    const t = self.calc.rpn_stack[self.calc.rpn_len - 1];
                    self.calc.eng.setEntry(t);
                    self.calc.eng.fresh = true;
                }
            },
            .close => {
                self.quit = true;
                return;
            },
            .minimize => {
                if (self.wl.toplevel) |tl| c.xdg_toplevel_set_minimized(tl);
                self.wl.flush();
                return;
            },
            .zoom => {
                // Always floating: zoom never maximizes/fullscreens.
                self.wl.ensureFloating();
                return;
            },
            .drag => return,
        }
        // Key press changes the engine state; the 2nd layer or angle may have
        // toggled, so refresh labels + redraw.
        self.markDisplay();
        if (self.calc.hist_len != hist_before) self.markSidebar();
        self.relayout();
    }

    pub fn nowMs() i64 {
        var ts: c.struct_timespec = undefined;
        _ = c.clock_gettime(c.CLOCK_MONOTONIC, &ts);
        return @as(i64, @intCast(ts.tv_sec)) * 1000 + @divTrunc(@as(i64, @intCast(ts.tv_nsec)), 1_000_000);
    }

    fn animDims(self: *const App) struct { w: f64, h: f64 } {
        if (!self.anim.active) {
            return .{ .w = @floatFromInt(self.width), .h = @floatFromInt(self.height) };
        }
        const elapsed = @as(f64, @floatFromInt(nowMs() - self.anim.t0_ms));
        var t = elapsed / @as(f64, @floatFromInt(self.anim.dur_ms));
        t = @min(1, @max(0, t));
        const e = easeOutCubic(t);
        return .{
            .w = self.anim.from_w + (self.anim.to_w - self.anim.from_w) * e,
            .h = self.anim.from_h + (self.anim.to_h - self.anim.from_h) * e,
        };
    }

    pub fn animT(self: *const App) f64 {
        if (!self.anim.active) return 1;
        const elapsed = @as(f64, @floatFromInt(nowMs() - self.anim.t0_ms));
        const t = elapsed / @as(f64, @floatFromInt(self.anim.dur_ms));
        return @min(1, @max(0, t));
    }

    pub const PopRect = struct { x: f64, y: f64, w: f64, h: f64 };

    /// Simple-mode history popover geometry (§6.6: 260x300 under toolbar).
    pub fn histPopRect(self: *const App) PopRect {
        const wf: f64 = @floatFromInt(self.width);
        return .{ .x = wf - 276, .y = self.titleH() + 8, .w = 260, .h = 300 };
    }

    /// Left mode-rail item geometry: shared by layout/hit-testing and draw.zig.
    /// Items fill the space below the title bar evenly (gap 4px, capped 62px).
    pub fn railItemRect(self: *const App, idx: usize) PopRect {
        const top = self.titleH() + 12.0;
        const gap: f64 = 4.0;
        const hf: f64 = @floatFromInt(self.height);
        const avail = hf - top - 12.0;
        const count: f64 = @floatFromInt(rail_modes.len);
        var item_h: f64 = (avail - (count - 1.0) * gap) / count;
        item_h = @min(item_h, 62.0);
        return .{
            .x = 8.0,
            .y = top + @as(f64, @floatFromInt(idx)) * (item_h + gap),
            .w = rail_w - 16.0,
            .h = item_h,
        };
    }

    pub fn toggleHistPop(self: *App) void {
        if (self.mode != .simple) return;
        self.hist_pop = !self.hist_pop;
        self.full_dirty = true;
        self.requestRedraw();
    }

    pub fn toggleHelp(self: *App) void {
        self.help_open = !self.help_open;
        self.full_dirty = true;
        self.requestRedraw();
    }

    /// Notes side drawer geometry (right-hand slide-over panel).
    pub fn notesDrawerRect(self: *const App) PopRect {
        const wf: f64 = @floatFromInt(self.width);
        const hf: f64 = @floatFromInt(self.height);
        const dw = @min(notes_drawer_w, wf - rail_w - 20.0);
        return .{
            .x = wf - dw - 10.0,
            .y = self.titleH() + 10.0,
            .w = dw,
            .h = hf - self.titleH() - 20.0,
        };
    }

    pub fn notesAnimActive(self: *const App) bool {
        if (self.notes_anim_dur <= 0) return false;
        return nowMs() - self.notes_anim_t0 < self.notes_anim_dur;
    }

    /// 0 = closed, 1 = open, eased for the slide animation.
    pub fn notesDrawerProgress(self: *const App) f64 {
        if (self.notes_anim_dur <= 0) return if (self.notes_open) 1.0 else 0.0;
        const elapsed = @max(0, nowMs() - self.notes_anim_t0);
        const t = @min(1.0, @as(f64, @floatFromInt(elapsed)) / @as(f64, @floatFromInt(self.notes_anim_dur)));
        const e = 1.0 - (1.0 - t) * (1.0 - t) * (1.0 - t);
        return if (self.notes_open) e else 1.0 - e;
    }

    pub fn setNotesDrawer(self: *App, open: bool) void {
        if (self.notes_open == open) return;
        const dur: i64 = if (self.reduce_motion) 0 else 200;
        if (self.mode == .simple) {
            if (open) {
                // Basic opens the drawer outward: widen the window to make
                // room beside the calculator instead of covering it.
                self.wl.setFixedSize(basic_notes_w, basic_h);
                self.wl.applySize(basic_notes_w, basic_h);
            } else if (dur == 0) {
                self.wl.setFixedSize(basic_w, basic_h);
                self.wl.applySize(basic_w, basic_h);
            }
        }
        self.notes_open = open;
        self.notes_anim_t0 = nowMs();
        self.notes_anim_dur = dur;
        self.hover = null;
        self.full_dirty = true;
        self.requestRedraw();
    }

    pub fn toggleNotesDrawer(self: *App) void {
        self.setNotesDrawer(!self.notes_open);
    }

    /// Drive slide frames from the main loop; force one final frame after
    /// the animation completes so no sliver of the panel remains.
    pub fn tickNotesDrawer(self: *App) void {
        if (self.notesAnimActive()) {
            self.full_dirty = true;
            self.requestRedraw();
        } else if (self.notes_anim_dur > 0) {
            self.notes_anim_dur = 0;
            if (self.mode == .simple and !self.notes_open and self.width > basic_w) {
                // Panel finished sliding out: collapse the Basic window back.
                self.wl.setFixedSize(basic_w, basic_h);
                self.wl.applySize(basic_w, basic_h);
            }
            self.full_dirty = true;
            self.requestRedraw();
        }
    }

    /// Advanced history-sidebar geometry, shared by draw.zig (rows) and
    /// pointer handling (click/hover). Row i starts 30px below the panel
    /// top (header + first baseline offset) and is 42px tall; rows are
    /// clipped at the panel bottom in both places.
    pub fn histEntryRect(self: *const App, idx: usize) PopRect {
        const y0 = self.titleH() + self.dispH() + 12;
        return .{
            .x = rail_w + 16,
            .y = y0 + 30 + @as(f64, @floatFromInt(idx)) * 42,
            .w = self.sidebar_w - 32,
            .h = 42,
        };
    }

    pub fn historyEntryAt(self: *const App, x: f64, y: f64) ?usize {
        if (self.mode != .advanced or self.sidebar_w <= 0) return null;
        const y0 = self.titleH() + self.dispH() + 12;
        const panel_bottom = @as(f64, @floatFromInt(self.height)) - 12;
        if (y < y0 or y >= panel_bottom) return null;
        const rel = y - (y0 + 30);
        if (rel < 0) return null;
        const idx: usize = @intFromFloat(@floor(rel / 42));
        if (idx >= self.calc.hist_len) return null;
        const r = self.histEntryRect(idx);
        if (r.y + r.h > panel_bottom) return null;
        if (x < r.x or x >= r.x + r.w) return null;
        return idx;
    }

    pub fn gotoMode(self: *App, m: Mode) void {
        if (m == self.mode) return;
        self.startAnim(m);
    }

    pub fn toggleMode(self: *App) void {
        self.startAnim(if (self.mode == .simple) .advanced else .simple);
    }

    fn startAnim(self: *App, target: Mode) void {
        self.full_dirty = true;
        // Mode changes dismiss the slide-over notes panel.
        self.notes_open = false;
        self.notes_anim_dur = 0;
        self.notes_anim_t0 = nowMs();
        self.hover = null;
        const dims = modeDims(target);
        const cur = self.animDims();
        self.mode = target;
        if (target == .time) {
            self.time_note_len = 0;
            self.refreshTime();
        }
        if (target != .advanced and target != .simple) {
            if (self.calc.expr_active) _ = self.calc.evalExpr();
            self.calc.exprClear();
        }
        self.anim = .{
            .active = true,
            .t0_ms = nowMs(),
            .dur_ms = if (self.reduce_motion) 0 else 280,
            .from_w = cur.w,
            .from_h = cur.h,
            .to_w = @floatFromInt(dims.w),
            .to_h = @floatFromInt(dims.h),
        };
        self.wl.setAnimating(true);
        // Pre-size buffers to the bounding box of the whole animation once;
        // per-frame ticks then only move the viewport destination (no
        // buffer recreation -> no flicker, and the window keeps its place).
        const cur_iw: i32 = @intFromFloat(@round(cur.w));
        const cur_ih: i32 = @intFromFloat(@round(cur.h));
        // Allow only the animation's own bounding box; finishAnim pins the
        // final fixed size again so WMs never get a maximizable window.
        self.wl.setMinMaxSize(dims.w, dims.h, @max(cur_iw, dims.w), @max(cur_ih, dims.h));
        self.wl.applySize(@max(cur_iw, dims.w), @max(cur_ih, dims.h));
        self.wl.setViewportDest(cur_iw, cur_ih);
        self.anim.last_w = cur_iw;
        self.anim.last_h = cur_ih;
        std.debug.print("[horizon-calc] anim {s} {d:.0}x{d:.0} -> {d}x{d}\n", .{ @tagName(target), cur.w, cur.h, dims.w, dims.h });
        self.relayout();
    }

    /// Advance the mode-switch animation by one frame (called each loop).
    pub fn tickAnim(self: *App) void {
        if (!self.anim.active) return;
        const elapsed = nowMs() - self.anim.t0_ms;
        if (elapsed >= self.anim.dur_ms) {
            self.finishAnim();
            return;
        }
        const cur = self.animDims();
        const iw: i32 = @intFromFloat(@round(cur.w));
        const ih: i32 = @intFromFloat(@round(cur.h));
        if (!self.anim.resized and self.animT() >= 0.5) {
            // Mid-animation (dim mask at max): switch buffers/layout to the
            // final size now, so the end of the animation is a no-op settle
            // instead of a visible buffer-recreation pop. The deep dim at
            // the midpoint (draw.zig) hides the layout-geometry switch.
            self.anim.resized = true;
            self.wl.applySize(@intFromFloat(self.anim.to_w), @intFromFloat(self.anim.to_h));
            self.wl.setViewportDest(iw, ih);
        }
        if (iw != self.anim.last_w or ih != self.anim.last_h) {
            self.anim.last_w = iw;
            self.anim.last_h = ih;
            self.wl.setViewportDest(iw, ih);
            self.full_dirty = true;
            self.requestRedraw();
        }
    }

    fn finishAnim(self: *App) void {
        self.anim.active = false;
        self.wl.setAnimating(false);
        const dims = modeDims(self.mode);
        std.debug.print("[horizon-calc] anim finish {s} reported={d}x{d}\n", .{ @tagName(self.mode), self.wl.reported_w, self.wl.reported_h });
        self.wl.applySize(dims.w, dims.h);
        // Every mode is a fixed-size floating window; never leave max free.
        self.wl.setFixedSize(dims.w, dims.h);
        // Fallback: only if the compositor *explicitly* reported a size far
        // below target (it clamped us). Compositors that only send 0x0
        // configures delegate sizing to the viewport destination, which the
        // animation already drove to the target — remapping there would
        // flicker and jump position for no benefit.
        const rw = self.wl.reported_w;
        if (rw > 0 and rw < @divTrunc(dims.w * 9, 10)) {
            std.debug.print("[horizon-calc] compositor clamped at {d}px wide; remapping to {d}x{d}\n", .{ rw, dims.w, dims.h });
            self.wl.recreateWindow("Calculator", "horizon-calculator", dims.w, dims.h, true);
            self.width = dims.w;
            self.height = dims.h;
            self.relayout();
        }
    }

    /// Re-read the DE-generated palette file when it changes (wallpaper /
    /// theme switch in Event Horizon) and reapply it over the config base.
    pub fn pollMatugenPalette(self: *App) void {
        var buf: [4096]u8 = undefined;
        const content = persist.readDePalette(&buf) orelse return;
        if (content.len == self.matugen_cache_len and std.mem.eql(u8, content, self.matugen_cache[0..self.matugen_cache_len])) return;
        @memcpy(self.matugen_cache[0..content.len], content);
        self.matugen_cache_len = content.len;
        self.pal = theme.Palette.fromMatugen(content, self.base_pal);
        self.de_palette = true;
        self.full_dirty = true;
        self.requestRedraw();
        std.debug.print("[horizon-calc] DE palette applied ({d} bytes)\n", .{content.len});
    }

    /// Paste (§6.5): accept grouped numbers, currency prefixes and full
    /// expressions; anything invalid leaves state untouched with a note.
    pub fn handlePaste(self: *App, raw: []const u8) void {
        if (self.notes_open) {
            for (raw) |ch| {
                if (ch == '\n' or ch == '\t' or ch == '\r') continue;
                if (ch >= 0x20 and ch != 0x7f) self.notesAppendByte(ch);
            }
            self.saveNotes();
            self.full_dirty = true;
            self.requestRedraw();
            return;
        }
        if (self.mode == .time) {
            for (raw) |ch| {
                _ = self.timeAppend(ch);
            }
            self.full_dirty = true;
            self.requestRedraw();
            return;
        }
        if (self.mode == .stats) {
            // Append pasted numbers to the focused field (§3.3/M12).
            for (raw) |ch| {
                const ch2: u8 = if (ch == '\n' or ch == '\t') ' ' else ch;
                _ = self.statsFieldAppend(ch2);
            }
            self.full_dirty = true;
            self.requestRedraw();
            return;
        }
        var cleaned: [256]u8 = undefined;
        var n: usize = 0;
        var i: usize = 0;
        while (i < raw.len and n < cleaned.len) {
            const ch = raw[i];
            if (ch == '$') {
                i += 1;
                continue;
            }
            if (ch == 0xE2 and i + 2 < raw.len and raw[i + 1] == 0x82 and raw[i + 2] == 0xAC) {
                i += 3;
                continue;
            }
            if (ch == 0xC2 and i + 1 < raw.len and (raw[i + 1] == 0xA3 or raw[i + 1] == 0xA5)) {
                i += 2;
                continue;
            }
            cleaned[n] = ch;
            n += 1;
            i += 1;
        }
        const text = std.mem.trim(u8, cleaned[0..n], " \t\r\n");
        if (text.len == 0) return;
        const valid = switch (parser.evalStyle(text, self.calc.angle, self.calc.percent_apple)) {
            .value => true,
            .err => false,
        };
        if (!valid) {
            self.calc.showNote("Could not paste");
            self.markDisplay();
            self.requestRedraw();
            return;
        }
        if (self.calc.expr_active) {
            self.calc.exprAppend(text);
        } else {
            _ = self.calc.evalText(text);
        }
        self.markDisplay();
        self.relayout();
    }

    pub fn convText(self: *const App) []const u8 {
        return self.conv_buf[0..self.conv_len];
    }

    fn convValue(self: *const App) f64 {
        if (self.conv_len == 0) return 0;
        return std.fmt.parseFloat(f64, self.convText()) catch 0;
    }

    pub fn convResult(self: *const App) f64 {
        return units.convert(self.conv_cat, self.conv_from, self.conv_to, self.convValue(), &self.rates);
    }

    fn clampConv(self: *App) void {
        const n = units.unitCount(self.conv_cat);
        if (self.conv_from >= n) self.conv_from = 0;
        if (self.conv_to >= n or self.conv_to == self.conv_from) self.conv_to = (self.conv_from + 1) % n;
    }

    fn convAction(self: *App, a: ConvAction) void {
        switch (a) {
            .cat_next => {
                self.conv_cat = (self.conv_cat + 1) % units.categoryCount();
                self.clampConv();
            },
            .from_next => {
                const n = units.unitCount(self.conv_cat);
                self.conv_from = (self.conv_from + 1) % n;
                self.clampConv();
            },
            .to_next => {
                const n = units.unitCount(self.conv_cat);
                self.conv_to = (self.conv_to + 1) % n;
                self.clampConv();
            },
            .swap => {
                const t = self.conv_from;
                self.conv_from = self.conv_to;
                self.conv_to = t;
            },
        }
    }

    fn convStd(self: *App, k: engine.Key) void {
        switch (k) {
            .digit => |d| {
                if (self.conv_len < self.conv_buf.len) {
                    self.conv_buf[self.conv_len] = '0' + d;
                    self.conv_len += 1;
                }
            },
            .dot => {
                if (std.mem.indexOfScalar(u8, self.convText(), '.') == null and self.conv_len < self.conv_buf.len) {
                    self.conv_buf[self.conv_len] = '.';
                    self.conv_len += 1;
                }
            },
            .neg => {
                if (self.conv_len > 0 and self.conv_buf[0] == '-') {
                    std.mem.copyForwards(u8, self.conv_buf[0 .. self.conv_len - 1], self.conv_buf[1..self.conv_len]);
                    self.conv_len -= 1;
                } else if (self.conv_len < self.conv_buf.len) {
                    std.mem.copyBackwards(u8, self.conv_buf[1 .. self.conv_len + 1], self.conv_buf[0..self.conv_len]);
                    self.conv_buf[0] = '-';
                    self.conv_len += 1;
                }
            },
            .backspace => {
                if (self.conv_len > 0) self.conv_len -= 1;
            },
            .clear => self.conv_len = 0,
            .op, .eq, .percent => {},
        }
    }

    fn feedStdMode(self: *App, k: engine.Key) void {
        if (self.mode == .convert) {
            self.convStd(k);
            return;
        }
        self.feedStd(k);
    }

    fn onKeyConvert(self: *App, sym: u32) bool {
        const S = c.xkb_keysym_t;
        switch (sym) {
            @as(S, c.XKB_KEY_0)...@as(S, c.XKB_KEY_9) => self.convStd(.{ .digit = @intCast(sym - c.XKB_KEY_0) }),
            @as(S, c.XKB_KEY_period), @as(S, c.XKB_KEY_comma) => self.convStd(.dot),
            @as(S, c.XKB_KEY_minus) => self.convStd(.neg),
            @as(S, c.XKB_KEY_BackSpace) => self.convStd(.backspace),
            @as(S, c.XKB_KEY_Escape), @as(S, c.XKB_KEY_Delete) => self.convStd(.clear),
            else => return false,
        }
        self.markDisplay();
        self.relayout();
        return true;
    }

    // ── Date mode (M10) ───────────────────────────────────────────────

    pub fn dateAText(self: *const App) []const u8 {
        return self.date_a_buf[0..self.date_a_len];
    }
    pub fn dateBText(self: *const App) []const u8 {
        return self.date_b_buf[0..self.date_b_len];
    }

    fn seedDateFields(self: *App) void {
        self.date_seeded = true;
        if (self.date_a_len != 0 or self.date_dur) return;
        const today = calc.dates.civilFromDays(persist.todayDays());
        var buf: [16]u8 = undefined;
        const s = calc.dates.formatDate(&buf, today);
        @memcpy(self.date_a_buf[0..s.len], s);
        self.date_a_len = s.len;
        self.refreshDates();
    }

    fn refreshDates(self: *App) void {
        if (self.date_dur) {
            self.date_a = null;
            self.date_b = null;
            self.date_a_secs = calc.dates.parseDuration(self.dateAText());
            self.date_b_secs = calc.dates.parseDuration(self.dateBText());
        } else {
            self.date_a_secs = null;
            self.date_b_secs = null;
            self.date_a = calc.dates.parseDate(self.dateAText());
            self.date_b = calc.dates.parseDate(self.dateBText());
        }
    }

    fn dateFocusedBuf(self: *App) *[16]u8 {
        return if (self.date_focus == 0) &self.date_a_buf else &self.date_b_buf;
    }
    fn dateFocusedLen(self: *App) *usize {
        return if (self.date_focus == 0) &self.date_a_len else &self.date_b_len;
    }

    fn dateAppend(self: *App, ch: u8) bool {
        const buf = self.dateFocusedBuf();
        const len = self.dateFocusedLen();
        const ok = if (self.date_dur)
            std.ascii.isDigit(ch) or ch == ':' or (ch == '-' and len.* == 0)
        else
            std.ascii.isDigit(ch) or ch == '-';
        if (!ok or len.* >= buf.len) return false;
        buf.*[len.*] = ch;
        len.* += 1;
        self.refreshDates();
        return true;
    }

    fn dateAddToA(self: *App, kind: enum { day, month, year }) void {
        if (self.date_dur or self.date_a == null) {
            self.calc.showNote("Invalid date");
            return;
        }
        const cur = self.date_a.?;
        const next = switch (kind) {
            .day => calc.dates.addDays(cur, 1),
            .month => calc.dates.addMonths(cur, 1),
            .year => calc.dates.addYears(cur, 1),
        };
        if (!calc.dates.validDate(next.year, next.month, next.day)) {
            self.calc.showNote("Invalid date");
            return;
        }
        var buf: [16]u8 = undefined;
        const s = calc.dates.formatDate(&buf, next);
        @memcpy(self.date_a_buf[0..s.len], s);
        self.date_a_len = s.len;
        self.refreshDates();
    }

    fn dateSwap(self: *App) void {
        const tb: [16]u8 = self.date_a_buf;
        self.date_a_buf = self.date_b_buf;
        self.date_b_buf = tb;
        const tl = self.date_a_len;
        self.date_a_len = self.date_b_len;
        self.date_b_len = tl;
        self.refreshDates();
    }

    fn onKeyDate(self: *App, sym: u32, text: []const u8) bool {
        const S = c.xkb_keysym_t;
        switch (sym) {
            @as(S, c.XKB_KEY_Tab), @as(S, c.XKB_KEY_ISO_Left_Tab), @as(S, c.XKB_KEY_Right) => {
                self.date_focus = 1 - self.date_focus;
            },
            @as(S, c.XKB_KEY_Left) => {
                self.date_focus = 1 - self.date_focus;
            },
            @as(S, c.XKB_KEY_0)...@as(S, c.XKB_KEY_9) => {
                _ = self.dateAppend(@intCast('0' + (sym - c.XKB_KEY_0)));
            },
            @as(S, c.XKB_KEY_minus) => {
                _ = self.dateAppend('-');
            },
            @as(S, c.XKB_KEY_colon) => {
                _ = self.dateAppend(':');
            },
            @as(S, c.XKB_KEY_BackSpace) => {
                const len = self.dateFocusedLen();
                if (len.* > 0) len.* -= 1;
                self.refreshDates();
            },
            @as(S, c.XKB_KEY_Escape), @as(S, c.XKB_KEY_Delete) => {
                self.dateFocusedLen().* = 0;
                self.refreshDates();
            },
            @as(S, c.XKB_KEY_Return), @as(S, c.XKB_KEY_KP_Enter) => {
                self.refreshDates();
                const focused_text = self.dateFocusedText();
                const valid = if (self.date_dur)
                    calc.dates.parseDuration(focused_text) != null
                else
                    calc.dates.parseDate(focused_text) != null;
                if (focused_text.len > 0 and !valid) {
                    self.calc.showNote(if (self.date_dur) "Invalid duration" else "Invalid date");
                } else {
                    self.calc.note_len = 0;
                    self.date_focus = 1 - self.date_focus;
                }
            },
            else => {
                var any = false;
                for (text) |ch| {
                    if (self.dateAppend(ch)) any = true;
                }
                if (!any) return false;
            },
        }
        self.full_dirty = true;
        self.requestRedraw();
        return true;
    }

    fn dateFocusedText(self: *const App) []const u8 {
        return if (self.date_focus == 0) self.dateAText() else self.dateBText();
    }

    // ── Time mode ─────────────────────────────────────────────────────

    pub fn timeAText(self: *const App) []const u8 {
        return self.time_a_buf[0..self.time_a_len];
    }
    pub fn timeBText(self: *const App) []const u8 {
        return self.time_b_buf[0..self.time_b_len];
    }

    pub fn zoneDateText(self: *const App) []const u8 {
        return self.zone_date_buf[0..self.zone_date_len];
    }
    pub fn zoneFromText(self: *const App) []const u8 {
        return self.zone_from_buf[0..self.zone_from_len];
    }
    pub fn zoneToText(self: *const App) []const u8 {
        return self.zone_to_buf[0..self.zone_to_len];
    }

    fn seedTimeFields(self: *App) void {
        self.time_seeded = true;
        if (self.time_a_len != 0 or self.time_b_len != 0) return;
        finSetText(&self.time_a_buf, &self.time_a_len, "01:30:00");
        finSetText(&self.time_b_buf, &self.time_b_len, "02:45:00");
        self.refreshTime();
    }

    fn seedZoneFields(self: *App) void {
        if (self.zone_seeded) return;
        self.zone_seeded = true;
        if (self.zone_from_len == 0) finSetText(&self.zone_from_buf, &self.zone_from_len, "America/New_York");
        if (self.zone_to_len == 0) finSetText(&self.zone_to_buf, &self.zone_to_len, "Europe/London");
        if (self.zone_date_len == 0) {
            const today = calc.dates.civilFromDays(persist.todayDays());
            var buf: [16]u8 = undefined;
            const s = calc.dates.formatDate(&buf, today);
            finSetText(&self.zone_date_buf, &self.zone_date_len, s);
        }
    }

    pub fn timeNoteText(self: *const App) []const u8 {
        return self.time_note[0..self.time_note_len];
    }

    fn setTimeNote(self: *App, msg: []const u8) void {
        const n = @min(msg.len, self.time_note.len);
        @memcpy(self.time_note[0..n], msg[0..n]);
        self.time_note_len = n;
    }

    fn refreshTime(self: *App) void {
        self.time_note_len = 0;
        if (self.time_zone) {
            self.zone_result = calc.timecalc.convertZone(self.timeAText(), self.zoneDateText(), self.zoneFromText(), self.zoneToText());
            return;
        }
        self.time_result = calc.timecalc.evaluate(self.time_op, self.time_clock, self.timeAText(), self.timeBText());
    }

    fn timeAppend(self: *App, ch: u8) bool {
        switch (self.time_focus) {
            0 => {
                const ok = std.ascii.isDigit(ch) or ch == ':' or ch == '-' or ch == '.';
                if (!ok or self.time_a_len >= self.time_a_buf.len) return false;
                self.time_a_buf[self.time_a_len] = ch;
                self.time_a_len += 1;
            },
            1 => {
                if (self.time_zone) {
                    const ok = std.ascii.isDigit(ch) or ch == '-';
                    if (!ok or self.zone_date_len >= self.zone_date_buf.len) return false;
                    self.zone_date_buf[self.zone_date_len] = ch;
                    self.zone_date_len += 1;
                } else {
                    const ok = std.ascii.isDigit(ch) or ch == ':' or ch == '-' or ch == '.';
                    if (!ok or self.time_b_len >= self.time_b_buf.len) return false;
                    self.time_b_buf[self.time_b_len] = ch;
                    self.time_b_len += 1;
                }
            },
            9, 10 => {
                if (!self.time_zone) return false;
                const ok = std.ascii.isAlphanumeric(ch) or ch == '/' or ch == '_' or ch == '-' or ch == '+';
                if (!ok) return false;
                if (self.time_focus == 9) {
                    if (self.zone_from_len >= self.zone_from_buf.len) return false;
                    self.zone_from_buf[self.zone_from_len] = ch;
                    self.zone_from_len += 1;
                } else {
                    if (self.zone_to_len >= self.zone_to_buf.len) return false;
                    self.zone_to_buf[self.zone_to_len] = ch;
                    self.zone_to_len += 1;
                }
            },
            else => return false,
        }
        self.refreshTime();
        return true;
    }

    fn timeSwap(self: *App) void {
        if (self.time_zone) {
            const tb: [40]u8 = self.zone_from_buf;
            self.zone_from_buf = self.zone_to_buf;
            self.zone_to_buf = tb;
            const tl = self.zone_from_len;
            self.zone_from_len = self.zone_to_len;
            self.zone_to_len = tl;
            self.refreshTime();
            return;
        }
        const tb: [20]u8 = self.time_a_buf;
        self.time_a_buf = self.time_b_buf;
        self.time_b_buf = tb;
        const tl = self.time_a_len;
        self.time_a_len = self.time_b_len;
        self.time_b_len = tl;
        self.refreshTime();
    }

    fn timeZoneCyclePreset(self: *App, focus: u8, dir: i32) void {
        const cur = if (focus == 9) self.zoneFromText() else self.zoneToText();
        const n = calc.timecalc.zones.len;
        var idx: usize = 0;
        if (calc.timecalc.zoneIndex(cur)) |i| {
            idx = if (dir >= 0) (i + 1) % n else (i + n - 1) % n;
        } else {
            idx = if (dir >= 0) 0 else n - 1;
        }
        const z = calc.timecalc.zones[idx];
        if (focus == 9) {
            finSetText(&self.zone_from_buf, &self.zone_from_len, z);
        } else {
            finSetText(&self.zone_to_buf, &self.zone_to_len, z);
        }
        self.refreshTime();
    }

    fn timeFieldValid(self: *const App, idx: u8) bool {
        if (self.time_zone) {
            return switch (idx) {
                0 => calc.timecalc.parseClock(self.timeAText()) != null,
                1 => calc.dates.parseDate(self.zoneDateText()) != null,
                9 => calc.timecalc.zoneState(self.zoneFromText()) == .ok,
                10 => calc.timecalc.zoneState(self.zoneToText()) == .ok,
                else => true,
            };
        }
        const txt = if (idx == 0) self.timeAText() else self.timeBText();
        if (self.time_clock and idx == 0) return calc.timecalc.parseClock(txt) != null;
        if (idx == 1 and !self.time_clock and (self.time_op == .mul or self.time_op == .div)) {
            return calc.timecalc.parseScalar(txt) != null;
        }
        return calc.timecalc.parseDuration(txt) != null;
    }

    fn timeFieldError(self: *const App, idx: u8) []const u8 {
        if (self.time_zone) {
            return switch (idx) {
                0 => "Invalid time",
                1 => "Invalid date",
                9, 10 => blk: {
                    const txt = if (idx == 9) self.zoneFromText() else self.zoneToText();
                    break :blk switch (calc.timecalc.zoneState(txt)) {
                        .no_data => "Timezone data not found",
                        else => "Unknown timezone",
                    };
                },
                else => "",
            };
        }
        if (self.time_clock and idx == 0) return "Invalid time";
        if (idx == 1 and !self.time_clock and (self.time_op == .mul or self.time_op == .div)) return "Invalid number";
        return "Invalid duration";
    }

    fn timeFocusId(focus: u8) ?Id {
        return switch (focus) {
            2 => .time_swap,
            3 => .{ .time_op = .add },
            4 => .{ .time_op = .sub },
            5 => .{ .time_op = .mul },
            6 => .{ .time_op = .div },
            7 => .time_clock_tog,
            8 => .time_zone_tog,
            else => null,
        };
    }

    /// True when `id` is the Time-mode control currently focused by keyboard.
    pub fn timeFocusMatches(self: *const App, id: Id) bool {
        if (self.mode != .time) return false;
        const fid = timeFocusId(self.time_focus) orelse return false;
        return std.meta.eql(id, fid);
    }

    fn timeFocusEnabled(self: *const App, focus: u8) bool {
        if (focus <= 2) return true;
        if (focus <= 6) return !self.time_zone and !(self.time_clock and (focus == 5 or focus == 6));
        if (focus == 7 or focus == 8) return true;
        if (focus == 9 or focus == 10) return self.time_zone;
        return false;
    }

    fn timeFocusStep(self: *App, dir: i32) void {
        const count: i32 = 11;
        var f: i32 = self.time_focus;
        var tries: usize = 0;
        while (tries < 11) : (tries += 1) {
            f = @mod(f + dir + count, count);
            if (self.timeFocusEnabled(@intCast(f))) {
                self.time_focus = @intCast(f);
                return;
            }
        }
    }

    fn timeFocusLenPtr(self: *App) ?*usize {
        return switch (self.time_focus) {
            0 => &self.time_a_len,
            1 => if (self.time_zone) &self.zone_date_len else &self.time_b_len,
            9 => if (self.time_zone) &self.zone_from_len else null,
            10 => if (self.time_zone) &self.zone_to_len else null,
            else => null,
        };
    }

    fn onKeyTime(self: *App, sym: u32, text: []const u8) bool {
        const S = c.xkb_keysym_t;
        switch (sym) {
            @as(S, c.XKB_KEY_Tab), @as(S, c.XKB_KEY_ISO_Left_Tab), @as(S, c.XKB_KEY_Right) => {
                self.timeFocusStep(1);
            },
            @as(S, c.XKB_KEY_Left) => {
                self.timeFocusStep(-1);
            },
            @as(S, c.XKB_KEY_Up), @as(S, c.XKB_KEY_Down) => {
                if (!(self.time_zone and (self.time_focus == 9 or self.time_focus == 10))) return false;
                self.timeZoneCyclePreset(self.time_focus, if (sym == @as(S, c.XKB_KEY_Down)) @as(i32, 1) else @as(i32, -1));
                self.relayout();
            },
            @as(S, c.XKB_KEY_0)...@as(S, c.XKB_KEY_9) => {
                _ = self.timeAppend(@intCast('0' + (sym - c.XKB_KEY_0)));
            },
            @as(S, c.XKB_KEY_minus) => {
                _ = self.timeAppend('-');
            },
            @as(S, c.XKB_KEY_colon) => {
                _ = self.timeAppend(':');
            },
            @as(S, c.XKB_KEY_period), @as(S, c.XKB_KEY_comma) => {
                _ = self.timeAppend('.');
            },
            @as(S, c.XKB_KEY_BackSpace) => {
                if (self.timeFocusLenPtr()) |len| {
                    if (len.* > 0) len.* -= 1;
                    self.refreshTime();
                }
            },
            @as(S, c.XKB_KEY_Escape), @as(S, c.XKB_KEY_Delete) => {
                if (self.timeFocusLenPtr()) |len| {
                    len.* = 0;
                    self.refreshTime();
                }
            },
            @as(S, c.XKB_KEY_Return), @as(S, c.XKB_KEY_KP_Enter), @as(S, c.XKB_KEY_space) => {
                if (timeFocusId(self.time_focus)) |id| {
                    self.activate(id);
                    return true;
                }
                if (sym == @as(S, c.XKB_KEY_space)) return true;
                if (!self.timeFieldValid(self.time_focus)) {
                    self.setTimeNote(self.timeFieldError(self.time_focus));
                } else {
                    self.time_note_len = 0;
                    self.timeFocusStep(1);
                }
            },
            else => {
                var any = false;
                for (text) |ch| {
                    if (self.timeAppend(ch)) any = true;
                }
                if (!any) return false;
            },
        }
        self.full_dirty = true;
        self.requestRedraw();
        return true;
    }

    // ── Financial mode (M11) ──────────────────────────────────────────

    pub fn finRegText(self: *const App, i: usize) []const u8 {
        return self.fin_reg_buf[i][0..self.fin_reg_len[i]];
    }
    pub fn finAmortText(self: *const App, i: usize) []const u8 {
        return self.fin_amort_buf[i][0..self.fin_amort_len[i]];
    }
    pub fn finFlowsText(self: *const App) []const u8 {
        return self.fin_flows_buf[0..self.fin_flows_len];
    }
    pub fn finDiscText(self: *const App) []const u8 {
        return self.fin_disc_buf[0..self.fin_disc_len];
    }

    fn finSetText(dst: []u8, len: *usize, s: []const u8) void {
        const n = @min(s.len, dst.len);
        @memcpy(dst[0..n], s[0..n]);
        len.* = n;
    }

    fn seedFinFields(self: *App) void {
        self.fin_seeded = true;
        finSetText(&self.fin_reg_buf[0], &self.fin_reg_len[0], "360");
        finSetText(&self.fin_reg_buf[1], &self.fin_reg_len[1], "6.5");
        finSetText(&self.fin_reg_buf[2], &self.fin_reg_len[2], "350000");
        finSetText(&self.fin_flows_buf, &self.fin_flows_len, "-50 16 16 16 16 20");
        finSetText(&self.fin_disc_buf, &self.fin_disc_len, "10");
        finSetText(&self.fin_amort_buf[0], &self.fin_amort_len[0], "350000");
        finSetText(&self.fin_amort_buf[1], &self.fin_amort_len[1], "6.5");
        finSetText(&self.fin_amort_buf[2], &self.fin_amort_len[2], "360");
        finSetText(&self.fin_amort_buf[3], &self.fin_amort_len[3], "0");
        self.refreshFin();
    }

    fn finParseOrZero(s: []const u8) engine.Decimal {
        if (s.len == 0) return .{};
        return engine.Decimal.parse(s) orelse .{};
    }

    fn refreshFin(self: *App) void {
        const regs = calc.finance.Tvm{
            .n = finParseOrZero(self.finRegText(0)),
            .iy_pct = finParseOrZero(self.finRegText(1)),
            .pv = finParseOrZero(self.finRegText(2)),
            .pmt = finParseOrZero(self.finRegText(3)),
            .fv = finParseOrZero(self.finRegText(4)),
            .per_year = calc.finance.perYearAt(self.fin_per_index),
            .due = self.fin_due,
        };
        self.fin_result = calc.finance.solveTvm(regs, self.fin_solve);
        self.fin_result_ok = self.fin_result != null;

        // Cash flows.
        self.fin_flows_count = 0;
        self.fin_flows_ok = true;
        var it = std.mem.tokenizeAny(u8, self.finFlowsText(), ", \t");
        while (it.next()) |tok| {
            if (self.fin_flows_count >= self.fin_flows.len) {
                self.fin_flows_ok = false;
                break;
            }
            const v = engine.Decimal.parse(tok) orelse {
                self.fin_flows_ok = false;
                break;
            };
            self.fin_flows[self.fin_flows_count] = v;
            self.fin_flows_count += 1;
        }
        if (self.finDiscText().len == 0) {
            self.fin_disc = .{};
            self.fin_disc_ok = true;
        } else if (engine.Decimal.parse(self.finDiscText())) |dv| {
            self.fin_disc = dv;
            self.fin_disc_ok = true;
        } else {
            self.fin_disc_ok = false;
        }
        self.fin_npv = null;
        if (self.fin_flows_ok and self.fin_flows_count > 0 and self.fin_disc_ok and
            self.fin_disc.cmp(engine.Decimal.fromInt(-100)) == .gt)
        {
            self.fin_npv = calc.finance.npv(self.fin_disc, self.fin_flows[0..self.fin_flows_count]);
        }
        if (self.fin_irr_dirty) {
            self.fin_irr_dirty = false;
            self.fin_irr_count = 0;
            if (self.fin_flows_ok and self.fin_flows_count >= 2) {
                self.fin_irr_count = calc.finance.irrRoots(self.fin_flows[0..self.fin_flows_count], &self.fin_irr_buf);
            }
        }

        // Amortization.
        self.fin_rows_count = 0;
        self.fin_amort_total_interest = .{};
        const ptxt = self.finAmortText(0);
        const rtxt = self.finAmortText(1);
        const ntxt = self.finAmortText(2);
        const etxt = self.finAmortText(3);
        if (ptxt.len > 0 and rtxt.len > 0 and ntxt.len > 0) {
            if (engine.Decimal.parse(ptxt)) |principal| {
                if (engine.Decimal.parse(rtxt)) |rate| {
                    if (std.fmt.parseInt(u32, ntxt, 10)) |periods| {
                        const extra = if (etxt.len == 0) engine.Decimal.zero else finParseOrZero(etxt);
                        if (self.ensureFinRows()) |rows| {
                            const res = calc.finance.amortize(principal, rate, periods, calc.finance.perYearAt(self.fin_per_index), extra, rows[0..]);
                            self.fin_amort_status = res.status;
                            self.fin_amort_payment = res.payment;
                            if (res.status == .ok) {
                                self.fin_rows_count = res.rows;
                                for (rows[0..res.rows]) |row| {
                                    self.fin_amort_total_interest = self.fin_amort_total_interest.add(row.interest);
                                }
                            }
                        } else {
                            self.fin_amort_status = .invalid;
                        }
                    } else |_| {
                        self.fin_amort_status = .invalid;
                    }
                } else {
                    self.fin_amort_status = .invalid;
                }
            } else {
                self.fin_amort_status = .invalid;
            }
        } else {
            self.fin_amort_status = .invalid;
        }
        if (self.fin_rows_count > 0 and self.fin_page * 12 >= self.fin_rows_count) {
            self.fin_page = (self.fin_rows_count - 1) / 12;
        }
    }

    fn finFieldAppendTo(buf: []u8, len: *usize, ch: u8, flows: bool) bool {
        const ok = std.ascii.isDigit(ch) or ch == '-' or ch == '.' or
            (flows and (ch == ',' or ch == ' '));
        if (!ok or len.* >= buf.len) return false;
        buf[len.*] = ch;
        len.* += 1;
        return true;
    }

    fn finFieldAppend(self: *App, ch: u8) bool {
        var ok = false;
        switch (self.fin_focus) {
            0...4 => ok = finFieldAppendTo(&self.fin_reg_buf[self.fin_focus], &self.fin_reg_len[self.fin_focus], ch, false),
            5 => {
                ok = finFieldAppendTo(&self.fin_flows_buf, &self.fin_flows_len, ch, true);
                if (ok) self.fin_irr_dirty = true;
            },
            6 => ok = finFieldAppendTo(&self.fin_disc_buf, &self.fin_disc_len, ch, false),
            7...10 => ok = finFieldAppendTo(&self.fin_amort_buf[self.fin_focus - 7], &self.fin_amort_len[self.fin_focus - 7], ch, false),
            else => {},
        }
        if (ok) self.refreshFin();
        return ok;
    }

    fn finFieldBackspace(self: *App) void {
        switch (self.fin_focus) {
            0...4 => {
                const len = &self.fin_reg_len[self.fin_focus];
                if (len.* > 0) len.* -= 1;
            },
            5 => {
                if (self.fin_flows_len > 0) self.fin_flows_len -= 1;
                self.fin_irr_dirty = true;
            },
            6 => {
                if (self.fin_disc_len > 0) self.fin_disc_len -= 1;
            },
            7...10 => {
                const len = &self.fin_amort_len[self.fin_focus - 7];
                if (len.* > 0) len.* -= 1;
            },
            else => {},
        }
        self.refreshFin();
    }

    fn finFieldClear(self: *App) void {
        switch (self.fin_focus) {
            0...4 => self.fin_reg_len[self.fin_focus] = 0,
            5 => {
                self.fin_flows_len = 0;
                self.fin_irr_dirty = true;
            },
            6 => self.fin_disc_len = 0,
            7...10 => self.fin_amort_len[self.fin_focus - 7] = 0,
            else => {},
        }
        self.refreshFin();
    }

    fn finFocusedText(self: *const App) []const u8 {
        return switch (self.fin_focus) {
            0...4 => self.finRegText(self.fin_focus),
            5 => self.finFlowsText(),
            6 => self.finDiscText(),
            7...10 => self.finAmortText(self.fin_focus - 7),
            else => "",
        };
    }

    fn finFocusedValid(self: *const App) bool {
        const txt = self.finFocusedText();
        if (txt.len == 0) return true;
        if (self.fin_focus == 5) return self.fin_flows_ok;
        if (self.fin_focus == 9) {
            _ = std.fmt.parseInt(u32, txt, 10) catch return false;
            return true;
        }
        _ = engine.Decimal.parse(txt) orelse return false;
        return true;
    }

    fn onKeyFin(self: *App, sym: u32, text: []const u8) bool {
        const S = c.xkb_keysym_t;
        switch (sym) {
            @as(S, c.XKB_KEY_Tab), @as(S, c.XKB_KEY_ISO_Left_Tab), @as(S, c.XKB_KEY_Right) => {
                self.fin_focus = @rem(self.fin_focus + 1, 11);
            },
            @as(S, c.XKB_KEY_Left) => {
                self.fin_focus = @rem(self.fin_focus + 10, 11);
            },
            @as(S, c.XKB_KEY_0)...@as(S, c.XKB_KEY_9) => {
                _ = self.finFieldAppend(@intCast('0' + (sym - c.XKB_KEY_0)));
            },
            @as(S, c.XKB_KEY_minus) => {
                _ = self.finFieldAppend('-');
            },
            @as(S, c.XKB_KEY_period) => {
                _ = self.finFieldAppend('.');
            },
            @as(S, c.XKB_KEY_comma) => {
                _ = self.finFieldAppend(',');
            },
            @as(S, c.XKB_KEY_space) => {
                _ = self.finFieldAppend(' ');
            },
            @as(S, c.XKB_KEY_BackSpace) => self.finFieldBackspace(),
            @as(S, c.XKB_KEY_Escape), @as(S, c.XKB_KEY_Delete) => self.finFieldClear(),
            @as(S, c.XKB_KEY_Return), @as(S, c.XKB_KEY_KP_Enter) => {
                if (!self.finFocusedValid()) {
                    self.calc.showNote("Invalid number");
                } else {
                    self.calc.note_len = 0;
                    self.fin_focus = @rem(self.fin_focus + 1, 11);
                }
            },
            else => {
                var any = false;
                for (text) |ch| {
                    if (self.finFieldAppend(ch)) any = true;
                }
                if (!any) return false;
            },
        }
        self.full_dirty = true;
        self.requestRedraw();
        return true;
    }

    pub fn finSaveJson(self: *const App, buf: []u8) []const u8 {
        return std.fmt.bufPrint(buf, "{{\"n\":\"{s}\",\"iy\":\"{s}\",\"pv\":\"{s}\",\"pmt\":\"{s}\",\"fv\":\"{s}\",\"per\":{d},\"due\":{},\"disc\":\"{s}\",\"flows\":\"{s}\",\"amort0\":\"{s}\",\"amort1\":\"{s}\",\"amort2\":\"{s}\",\"amort3\":\"{s}\"}}\n", .{
            self.finRegText(0), self.finRegText(1), self.finRegText(2), self.finRegText(3), self.finRegText(4),
            calc.finance.perYearAt(self.fin_per_index), self.fin_due,
            self.finDiscText(), self.finFlowsText(),
            self.finAmortText(0), self.finAmortText(1), self.finAmortText(2), self.finAmortText(3),
        }) catch "";
    }

    fn finJsonField(content: []const u8, key_pat: []const u8) ?[]const u8 {
        const at = std.mem.indexOf(u8, content, key_pat) orelse return null;
        const start = at + key_pat.len;
        const end = std.mem.indexOfScalar(u8, content[start..], '"') orelse return null;
        return content[start .. start + end];
    }

    pub fn finLoadJson(self: *App, content: []const u8) void {
        const kpats = [_][]const u8{ "\"n\":\"", "\"iy\":\"", "\"pv\":\"", "\"pmt\":\"", "\"fv\":\"" };
        for (kpats, 0..) |k, i| {
            if (finJsonField(content, k)) |v| finSetText(&self.fin_reg_buf[i], &self.fin_reg_len[i], v);
        }
        if (finJsonField(content, "\"disc\":\"")) |v| finSetText(&self.fin_disc_buf, &self.fin_disc_len, v);
        if (finJsonField(content, "\"flows\":\"")) |v| finSetText(&self.fin_flows_buf, &self.fin_flows_len, v);
        const akeys = [_][]const u8{ "\"amort0\":\"", "\"amort1\":\"", "\"amort2\":\"", "\"amort3\":\"" };
        for (akeys, 0..) |k, i| {
            if (finJsonField(content, k)) |v| finSetText(&self.fin_amort_buf[i], &self.fin_amort_len[i], v);
        }
        if (std.mem.indexOf(u8, content, "\"per\":")) |at| {
            const rest = content[at + 6 ..];
            var end: usize = 0;
            while (end < rest.len and std.ascii.isDigit(rest[end])) end += 1;
            if (end > 0) {
                if (std.fmt.parseInt(u32, rest[0..end], 10)) |p| {
                    if (calc.finance.validPerYear(p)) self.fin_per_index = calc.finance.perYearIndex(p);
                } else |_| {}
            }
        }
        self.fin_due = std.mem.indexOf(u8, content, "\"due\":true") != null;
        self.fin_seeded = true;
        self.fin_irr_dirty = true;
        self.refreshFin();
    }

    // ── Statistics mode (M12) ─────────────────────────────────────────

    pub fn statsListText(self: *const App, i: usize) []const u8 {
        return self.stats_buf[i][0..self.stats_len[i]];
    }

    pub fn statsFieldText(self: *const App, focus: u8) []const u8 {
        return switch (focus) {
            0...2 => self.statsListText(focus),
            3...8 => self.stats_prob_buf[focus - 3][0..self.stats_prob_len[focus - 3]],
            9...11 => self.stats_bin_buf[focus - 9][0..self.stats_bin_len[focus - 9]],
            12 => self.stats_x0_buf[0..self.stats_x0_len],
            else => "",
        };
    }

    fn seedStatsFields(self: *App) void {
        self.stats_seeded = true;
        finSetText(&self.stats_buf[0], &self.stats_len[0], "2 4 4 4 5 5 7 9");
        finSetText(&self.stats_buf[1], &self.stats_len[1], "4 5 7 10 15");
        const prob_seeds = [_][]const u8{ "1", "0", "1", "-1", "1", "97.5" };
        for (prob_seeds, 0..) |s, i| finSetText(&self.stats_prob_buf[i], &self.stats_prob_len[i], s);
        finSetText(&self.stats_bin_buf[0], &self.stats_bin_len[0], "10");
        finSetText(&self.stats_bin_buf[1], &self.stats_bin_len[1], "0.5");
        finSetText(&self.stats_bin_buf[2], &self.stats_bin_len[2], "3");
        finSetText(&self.stats_x0_buf, &self.stats_x0_len, "4");
        self.refreshStats();
    }

    fn refreshStats(self: *App) void {
        for (0..3) |li| {
            self.stats_counts[li] = 0;
            self.stats_ok[li] = true;
            var it = std.mem.tokenizeAny(u8, self.statsListText(li), ", \t\n");
            while (it.next()) |tok| {
                if (self.stats_counts[li] >= calc.stats.max_list) {
                    self.stats_ok[li] = false;
                    break;
                }
                const v = engine.Decimal.parse(tok) orelse {
                    self.stats_ok[li] = false;
                    break;
                };
                self.stats_vals[li][self.stats_counts[li]] = v;
                self.stats_counts[li] += 1;
            }
        }
        const sel: usize = self.stats_sel;
        self.stats_summary = null;
        self.stats_mode_count = 0;
        if (self.stats_ok[sel] and self.stats_counts[sel] > 0) {
            self.stats_summary = calc.stats.summarize(self.stats_vals[sel][0..self.stats_counts[sel]], &self.stats_sorted);
            if (self.stats_summary != null) {
                self.stats_mode_count = calc.stats.modes(self.stats_sorted[0..self.stats_counts[sel]], &self.stats_mode_vals);
            }
        }
        self.stats_reg = null;
        if (self.stats_ok[0] and self.stats_ok[1] and self.stats_counts[0] == self.stats_counts[1] and self.stats_counts[0] >= 2) {
            self.stats_reg = calc.stats.regress(self.stats_vals[0][0..self.stats_counts[0]], self.stats_vals[1][0..self.stats_counts[1]]);
        }
    }

    fn statsAppendTo(buf: []u8, len: *usize, ch: u8, list: bool, int_only: bool) bool {
        const ok = std.ascii.isDigit(ch) or ch == '-' or (!int_only and ch == '.') or
            (list and (ch == ',' or ch == ' '));
        if (!ok or len.* >= buf.len) return false;
        buf[len.*] = ch;
        len.* += 1;
        return true;
    }

    fn statsFieldAppend(self: *App, ch: u8) bool {
        var ok = false;
        switch (self.stats_focus) {
            0...2 => ok = statsAppendTo(&self.stats_buf[self.stats_focus], &self.stats_len[self.stats_focus], ch, true, false),
            3...8 => ok = statsAppendTo(&self.stats_prob_buf[self.stats_focus - 3], &self.stats_prob_len[self.stats_focus - 3], ch, false, false),
            9 => ok = statsAppendTo(&self.stats_bin_buf[0], &self.stats_bin_len[0], ch, false, true),
            10 => ok = statsAppendTo(&self.stats_bin_buf[1], &self.stats_bin_len[1], ch, false, false),
            11 => ok = statsAppendTo(&self.stats_bin_buf[2], &self.stats_bin_len[2], ch, false, true),
            12 => ok = statsAppendTo(&self.stats_x0_buf, &self.stats_x0_len, ch, false, false),
            else => {},
        }
        if (ok) self.refreshStats();
        return ok;
    }

    fn statsFieldBackspace(self: *App) void {
        switch (self.stats_focus) {
            0...2 => {
                const len = &self.stats_len[self.stats_focus];
                if (len.* > 0) len.* -= 1;
            },
            3...8 => {
                const len = &self.stats_prob_len[self.stats_focus - 3];
                if (len.* > 0) len.* -= 1;
            },
            9...11 => {
                const len = &self.stats_bin_len[self.stats_focus - 9];
                if (len.* > 0) len.* -= 1;
            },
            12 => {
                if (self.stats_x0_len > 0) self.stats_x0_len -= 1;
            },
            else => {},
        }
        self.refreshStats();
    }

    fn statsFieldClear(self: *App) void {
        switch (self.stats_focus) {
            0...2 => self.stats_len[self.stats_focus] = 0,
            3...8 => self.stats_prob_len[self.stats_focus - 3] = 0,
            9...11 => self.stats_bin_len[self.stats_focus - 9] = 0,
            12 => self.stats_x0_len = 0,
            else => {},
        }
        self.refreshStats();
    }

    fn statsFocusedValid(self: *const App) bool {
        const txt = self.statsFieldText(self.stats_focus);
        if (txt.len == 0) return true;
        return switch (self.stats_focus) {
            0...2 => self.stats_ok[self.stats_focus],
            9 => blk: {
                const n = std.fmt.parseInt(u32, txt, 10) catch break :blk false;
                break :blk n <= calc.stats.max_binomial_n;
            },
            11 => blk: {
                _ = std.fmt.parseInt(i64, txt, 10) catch break :blk false;
                break :blk true;
            },
            else => blk: {
                _ = engine.Decimal.parse(txt) orelse break :blk false;
                break :blk true;
            },
        };
    }

    fn onKeyStats(self: *App, sym: u32, text: []const u8) bool {
        const S = c.xkb_keysym_t;
        switch (sym) {
            @as(S, c.XKB_KEY_Tab), @as(S, c.XKB_KEY_ISO_Left_Tab), @as(S, c.XKB_KEY_Right) => {
                self.stats_focus = @rem(self.stats_focus + 1, 13);
            },
            @as(S, c.XKB_KEY_Left) => {
                self.stats_focus = @rem(self.stats_focus + 12, 13);
            },
            @as(S, c.XKB_KEY_0)...@as(S, c.XKB_KEY_9) => {
                _ = self.statsFieldAppend(@intCast('0' + (sym - c.XKB_KEY_0)));
            },
            @as(S, c.XKB_KEY_minus) => {
                _ = self.statsFieldAppend('-');
            },
            @as(S, c.XKB_KEY_period) => {
                _ = self.statsFieldAppend('.');
            },
            @as(S, c.XKB_KEY_comma) => {
                _ = self.statsFieldAppend(',');
            },
            @as(S, c.XKB_KEY_space) => {
                _ = self.statsFieldAppend(' ');
            },
            @as(S, c.XKB_KEY_BackSpace) => self.statsFieldBackspace(),
            @as(S, c.XKB_KEY_Escape), @as(S, c.XKB_KEY_Delete) => self.statsFieldClear(),
            @as(S, c.XKB_KEY_Return), @as(S, c.XKB_KEY_KP_Enter) => {
                if (!self.statsFocusedValid()) {
                    self.calc.showNote("Invalid number");
                } else {
                    self.calc.note_len = 0;
                    self.stats_focus = @rem(self.stats_focus + 1, 13);
                }
            },
            else => {
                var any = false;
                for (text) |ch| {
                    if (self.statsFieldAppend(ch)) any = true;
                }
                if (!any) return false;
            },
        }
        self.full_dirty = true;
        self.requestRedraw();
        return true;
    }

    pub fn statsSaveJson(self: *const App, buf: []u8) []const u8 {
        return std.fmt.bufPrint(buf, "{{\"l1\":\"{s}\",\"l2\":\"{s}\",\"l3\":\"{s}\"}}\n", .{
            self.statsListText(0), self.statsListText(1), self.statsListText(2),
        }) catch "";
    }

    pub fn statsLoadJson(self: *App, content: []const u8) void {
        const pats = [_][]const u8{ "\"l1\":\"", "\"l2\":\"", "\"l3\":\"" };
        for (pats, 0..) |p, i| {
            if (finJsonField(content, p)) |v| finSetText(&self.stats_buf[i], &self.stats_len[i], v);
        }
        self.stats_seeded = true;
        self.refreshStats();
    }

    fn focusable(self: *const App, idx: usize) bool {
        return switch (self.buttons[idx].id) {
            .std, .sci, .prog, .prog_digit, .conv, .rail_mode, .notes_btn, .word, .signed_tog, .base_sel, .rpn_tog, .bit, .date_field_a, .date_field_b, .date_swap, .date_dur_tog, .date_add_d, .date_add_m, .date_add_y, .time_field_a, .time_field_b, .time_swap, .time_op, .time_clock_tog, .time_zone_tog, .time_zone_from, .time_zone_to, .fin_reg, .fin_flows, .fin_disc, .fin_amort, .fin_solve_cyc, .fin_per_cyc, .fin_due_tog, .fin_page_prev, .fin_page_next, .stats_field, .stats_sel_cyc, .stats_clear => true,
            else => false,
        };
    }

    fn setFocus(self: *App, next: ?usize) bool {
        const n = next orelse return false;
        if (!self.focusable(n)) return false;
        if (self.focus) |old| {
            if (old == n) return true;
            if (old < self.button_count) self.markButton(old);
        }
        self.focus = n;
        self.markButton(n);
        self.requestRedraw();
        return true;
    }

    fn focusCycle(self: *App, dir: i32) bool {
        if (self.button_count == 0) return false;
        var i: usize = 0;
        while (i < self.button_count) : (i += 1) {
            const idx: usize = if (dir >= 0)
                (if (self.focus) |f| (f + 1 + i) % self.button_count else i)
            else
                (if (self.focus) |f| (f + self.button_count - 1 - i) % self.button_count else self.button_count - 1 - i);
            if (self.focusable(idx)) return self.setFocus(idx);
        }
        return false;
    }

    fn focusStep(self: *App, dir: FocusDir) bool {
        var ox: f64 = @as(f64, @floatFromInt(self.width)) / 2;
        var oy: f64 = @as(f64, @floatFromInt(self.height)) / 2;
        if (self.focus) |f| {
            if (f < self.button_count) {
                const b = &self.buttons[f];
                ox = b.x + b.w / 2;
                oy = b.y + b.h / 2;
            }
        }
        var best: ?usize = null;
        var best_score: f64 = std.math.inf(f64);
        var i: usize = 0;
        while (i < self.button_count) : (i += 1) {
            if (!self.focusable(i)) continue;
            if (self.focus != null and i == self.focus.?) continue;
            const b = &self.buttons[i];
            const cx = b.x + b.w / 2;
            const cy = b.y + b.h / 2;
            const dx = cx - ox;
            const dy = cy - oy;
            const ok = switch (dir) {
                .right => dx > 4,
                .left => dx < -4,
                .down => dy > 4,
                .up => dy < -4,
            };
            if (!ok) continue;
            const score = switch (dir) {
                .right, .left => @abs(dx) + @abs(dy) * 3,
                .up, .down => @abs(dy) + @abs(dx) * 3,
            };
            if (score < best_score) {
                best_score = score;
                best = i;
            }
        }
        return self.setFocus(best);
    }

    fn progOp(self: *App, op: calc.ProgOp) void {
        switch (op) {
            .clear => self.calc.progClear(),
            .neg => self.calc.progNegTwos(),
            .not => self.calc.progNot(),
            .bswap => self.calc.progBswap(),
            .eq => self.calc.progEquals(),
            .and_, .or_, .xor_, .nand, .nor, .shl, .shr, .rol, .ror => self.calc.progBinary(op),
        }
    }

    pub fn notesText(self: *const App) []const u8 {
        return self.notes_buf[0..self.notes_len];
    }

    /// Persist notes as TOML in ~/.config/horizon-calculator/notes.toml.
    pub fn saveNotes(self: *const App) void {
        const cap = self.notesText().len * 6 + 512;
        const out = std.heap.page_allocator.alloc(u8, cap) catch return;
        defer std.heap.page_allocator.free(out);
        const toml = persist.saveNotesToml(self.notesText(), out);
        persist.writeConfigNamedAtomic("notes.toml", toml);
    }

    /// First-run starter notes (saved to notes.toml when no notes exist yet).
    pub fn seedDefaultNotes(self: *App) void {
        const seed =
            \\rent = 1450
            \\groceries = 86.40
            \\utilities = 120.75
            \\internet = 65
            \\phone = 45
            \\subscriptions = 32.99
            \\transport = 110
            \\savings = 500
            \\income = 3200
            \\rent + groceries + utilities + internet + phone + subscriptions + transport
            \\income - rent - groceries - utilities - internet - phone - subscriptions - transport - savings
            \\tip = 84.20 * 15%
            \\84.20 + tip
            \\(84.20 + tip) / 3
            \\sale = 129.99 * 20%
            \\129.99 - sale
            \\pi * 5^2
            \\sqrt(2)
            \\solve x^2 - 2, 1
        ;
        const n = @min(seed.len, self.notes_buf.len);
        @memcpy(self.notes_buf[0..n], seed[0..n]);
        self.notes_len = n;
        if (self.notes_len < self.notes_buf.len) {
            self.notes_buf[self.notes_len] = '\n';
            self.notes_len += 1;
        }
    }

    fn notesAppendByte(self: *App, ch: u8) void {
        if (self.notes_len < self.notes_buf.len) {
            self.notes_buf[self.notes_len] = ch;
            self.notes_len += 1;
        }
    }

    fn notesCurrentLineStart(self: *const App) usize {
        var i = self.notes_len;
        while (i > 0) {
            i -= 1;
            if (self.notes_buf[i] == '\n') return i + 1;
        }
        return 0;
    }

    fn onKeyNotes(self: *App, sym: u32, text: []const u8) bool {
        const S = c.xkb_keysym_t;
        switch (sym) {
            @as(S, c.XKB_KEY_Return), @as(S, c.XKB_KEY_KP_Enter) => {
                const line = self.notes_buf[self.notesCurrentLineStart()..self.notes_len];
                const trimmed_line = std.mem.trim(u8, line, " \t");
                if (std.mem.startsWith(u8, trimmed_line, "solve")) {
                    _ = self.calc.evalSolveLine(line);
                } else {
                    _ = self.calc.evalLine(line);
                }
                self.notesAppendByte('\n');
            },
            @as(S, c.XKB_KEY_BackSpace) => {
                if (self.notes_len > 0) self.notes_len -= 1;
            },
            @as(S, c.XKB_KEY_Escape), @as(S, c.XKB_KEY_Delete) => {
                self.notes_len = self.notesCurrentLineStart();
            },
            else => {
                var any = false;
                for (text) |ch| {
                    if (ch >= 0x20 and ch != 0x7f) {
                        self.notesAppendByte(ch);
                        any = true;
                    }
                }
                if (!any) return false;
            },
        }
        self.saveNotes();
        self.full_dirty = true;
        self.requestRedraw();
        return true;
    }

    /// IME preedit text (text-input-v3): shown inline at the caret,
    /// cleared when the IME commits.
    pub fn handlePreedit(self: *App, text: []const u8) void {
        const n = @min(text.len, self.ime_buf.len);
        @memcpy(self.ime_buf[0..n], text[0..n]);
        self.ime_len = n;
        self.full_dirty = true;
        self.requestRedraw();
    }

    /// IME-committed text (text-input-v3, §7.6): appends to the Notes
    /// editor or the active expression; ignored elsewhere.
    pub fn handleTextInput(self: *App, text: []const u8) void {
        if (self.mode == .notes or self.notes_open) {
            for (text) |ch| {
                if (ch >= 0x20 and ch != 0x7f) self.notesAppendByte(ch);
            }
            self.saveNotes();
            self.full_dirty = true;
            self.requestRedraw();
            return;
        }
        if (self.calc.expr_active) {
            self.calc.exprAppend(text);
            self.markDisplay();
            self.requestRedraw();
        }
    }

    fn onKeyProg(self: *App, sym: u32) bool {
        const S = c.xkb_keysym_t;
        const will_handle = switch (sym) {
            @as(S, c.XKB_KEY_0)...@as(S, c.XKB_KEY_9),
            @as(S, c.XKB_KEY_a), @as(S, c.XKB_KEY_A),
            @as(S, c.XKB_KEY_b), @as(S, c.XKB_KEY_B),
            @as(S, c.XKB_KEY_c), @as(S, c.XKB_KEY_C),
            @as(S, c.XKB_KEY_d), @as(S, c.XKB_KEY_D),
            @as(S, c.XKB_KEY_e), @as(S, c.XKB_KEY_E),
            @as(S, c.XKB_KEY_f), @as(S, c.XKB_KEY_F),
            @as(S, c.XKB_KEY_BackSpace),
            @as(S, c.XKB_KEY_Escape), @as(S, c.XKB_KEY_Delete),
            @as(S, c.XKB_KEY_Return), @as(S, c.XKB_KEY_KP_Enter), @as(S, c.XKB_KEY_equal),
            @as(S, c.XKB_KEY_minus) => true,
            else => false,
        };
        if (!will_handle) return false;
        self.calc.pushUndo();
        switch (sym) {
            @as(S, c.XKB_KEY_0)...@as(S, c.XKB_KEY_9) => self.calc.progDigit(@intCast(sym - c.XKB_KEY_0)),
            @as(S, c.XKB_KEY_a), @as(S, c.XKB_KEY_A) => self.calc.progDigit(10),
            @as(S, c.XKB_KEY_b), @as(S, c.XKB_KEY_B) => self.calc.progDigit(11),
            @as(S, c.XKB_KEY_c), @as(S, c.XKB_KEY_C) => self.calc.progDigit(12),
            @as(S, c.XKB_KEY_d), @as(S, c.XKB_KEY_D) => self.calc.progDigit(13),
            @as(S, c.XKB_KEY_e), @as(S, c.XKB_KEY_E) => self.calc.progDigit(14),
            @as(S, c.XKB_KEY_f), @as(S, c.XKB_KEY_F) => self.calc.progDigit(15),
            @as(S, c.XKB_KEY_BackSpace) => self.calc.progBackspace(),
            @as(S, c.XKB_KEY_Escape), @as(S, c.XKB_KEY_Delete) => self.calc.progClear(),
            @as(S, c.XKB_KEY_Return), @as(S, c.XKB_KEY_KP_Enter), @as(S, c.XKB_KEY_equal) => self.calc.progEquals(),
            @as(S, c.XKB_KEY_minus) => self.calc.progNegTwos(),
            else => unreachable,
        }
        self.markDisplay();
        self.relayout();
        return true;
    }

    /// Route a keyboard keysym to the engine. Returns true if handled.
    pub fn onKey(self: *App, sym: u32, text: []const u8) bool {
        const S = c.xkb_keysym_t;
        if (self.notes_open) {
            if (sym == @as(S, c.XKB_KEY_Escape)) {
                self.setNotesDrawer(false);
                return true;
            }
            return self.onKeyNotes(sym, text);
        }
        if (self.mode == .programmer) return self.onKeyProg(sym);
        if (self.mode == .convert) return self.onKeyConvert(sym);
        if (self.mode == .date) return self.onKeyDate(sym, text);
        if (self.mode == .time) return self.onKeyTime(sym, text);
        if (self.mode == .fin) return self.onKeyFin(sym, text);
        if (self.mode == .stats) return self.onKeyStats(sym, text);
        if (self.mode == .notes) return self.onKeyNotes(sym, text);
        // Keyboard focus navigation (§5.10/§6.2): Tab/arrows move,
        // Enter/Space activates the focused button.
        if (sym == @as(S, c.XKB_KEY_Tab) or sym == @as(S, c.XKB_KEY_ISO_Left_Tab)) {
            return self.focusCycle(if (sym == @as(S, c.XKB_KEY_Tab)) 1 else -1);
        }
        if (sym == @as(S, c.XKB_KEY_Left) or sym == @as(S, c.XKB_KEY_Right) or sym == @as(S, c.XKB_KEY_Up) or sym == @as(S, c.XKB_KEY_Down)) {
            const dir: FocusDir = switch (sym) {
                @as(S, c.XKB_KEY_Left) => .left,
                @as(S, c.XKB_KEY_Right) => .right,
                @as(S, c.XKB_KEY_Up) => .up,
                else => .down,
            };
            return self.focusStep(dir);
        }
        if (self.focus) |fidx| {
            if (sym == @as(S, c.XKB_KEY_Return) or sym == @as(S, c.XKB_KEY_KP_Enter) or sym == @as(S, c.XKB_KEY_space)) {
                if (fidx < self.button_count) {
                    const fid = self.buttons[fidx].id;
                    self.pressed = fidx;
                    self.press_t0 = nowMs();
                    self.markButton(fidx);
                    self.activate(fid);
                    self.pressed = null;
                    self.release_idx = fidx;
                    self.release_t0 = nowMs();
                    if (fidx < self.button_count) self.markButton(fidx);
                    return true;
                }
                return false;
            }
        }
        const adv = self.mode == .advanced;
        var handled = true;
        var sci_key: ?keys.SciKey = null;
        const hist_before = self.calc.hist_len;
        switch (sym) {
            @as(S, c.XKB_KEY_0)...@as(S, c.XKB_KEY_9) => self.feedStd(.{ .digit = @intCast(sym - c.XKB_KEY_0) }),
            @as(S, c.XKB_KEY_period), @as(S, c.XKB_KEY_comma) => self.feedStd(.dot),
            @as(S, c.XKB_KEY_plus) => self.feedStd(.{ .op = .add }),
            @as(S, c.XKB_KEY_minus) => self.feedStd(.{ .op = .sub }),
            @as(S, c.XKB_KEY_asterisk), @as(S, c.XKB_KEY_x), @as(S, c.XKB_KEY_X) => self.feedStd(.{ .op = .mul }),
            @as(S, c.XKB_KEY_slash) => self.feedStd(.{ .op = .div }),
            @as(S, c.XKB_KEY_equal), @as(S, c.XKB_KEY_Return), @as(S, c.XKB_KEY_KP_Enter) => self.feedStd(.eq),
            @as(S, c.XKB_KEY_BackSpace) => self.feedStd(.backspace),
            @as(S, c.XKB_KEY_Escape), @as(S, c.XKB_KEY_Delete) => self.feedStd(.clear),
            @as(S, c.XKB_KEY_percent) => self.feedStd(.percent),
            // Advanced-only shortcuts (§6.2): parens, power, factorial,
            // trig (+Shift inverses), log/ln, pi, angle cycle.
            @as(S, c.XKB_KEY_parenleft) => sci_key = .lparen,
            @as(S, c.XKB_KEY_parenright) => sci_key = .rparen,
            @as(S, c.XKB_KEY_asciicircum) => sci_key = .pow,
            @as(S, c.XKB_KEY_exclam) => sci_key = .fact,
            @as(S, c.XKB_KEY_s) => sci_key = .sin,
            @as(S, c.XKB_KEY_S) => sci_key = .asin,
            @as(S, c.XKB_KEY_c) => sci_key = .cos,
            @as(S, c.XKB_KEY_C) => sci_key = .acos,
            @as(S, c.XKB_KEY_t) => sci_key = .tan,
            @as(S, c.XKB_KEY_T) => sci_key = .atan,
            @as(S, c.XKB_KEY_l) => sci_key = .log,
            @as(S, c.XKB_KEY_n) => sci_key = .ln,
            @as(S, c.XKB_KEY_p), @as(S, c.XKB_KEY_P) => sci_key = .pi,
            @as(S, c.XKB_KEY_r), @as(S, c.XKB_KEY_R) => sci_key = .angle,
            @as(S, c.XKB_KEY_m) => self.toggleMode(),
            else => handled = false,
        }
        if (sci_key) |k| {
            if (adv) {
                self.feedSci(k);
            } else {
                handled = false;
            }
        }
        if (!handled) return false;
        self.markDisplay();
        if (self.calc.hist_len != hist_before) self.markSidebar();
        self.relayout();
        return true;
    }

    /// Feed a standard key: appends to the expression while one is being
    /// built (Advanced, §6.3), otherwise drives the chain engine.
    fn feedStd(self: *App, k: engine.Key) void {
        if (self.calc.rpn_mode) {
            self.calc.pressStd(k);
            return;
        }
        if (self.mode == .simple and !self.calc.expr_active and k != .eq) {
            // Simple mode runs the same expression engine (§6.4); only the
            // live preview is hidden. Start an expression on first key.
            if (!self.calc.exprStart()) {
                self.calc.pressStd(k);
                return;
            }
        }
        if (!self.calc.expr_active) {
            self.calc.pressStd(k);
            return;
        }
        self.calc.pushUndo();
        switch (k) {
            .digit => |d| self.calc.exprAppend(&[_]u8{ '0' + d }),
            .dot => self.calc.exprAppend("."),
            .op => |o| self.calc.exprAppend(switch (o) {
                .add => "+",
                .sub => "-",
                .mul => "*",
                .div => "/",
            }),
            .eq => _ = self.calc.evalExpr(),
            .clear => {
                self.calc.exprClear();
                self.calc.pressStd(.clear);
            },
            .backspace => self.calc.exprBackspace(),
            .neg => self.calc.exprWrapPreSuf("-(", ")"),
            .percent => self.calc.exprAppend("%"),
        }
    }

    /// Feed a scientific key: wraps/appends into the expression while one
    /// is being built, otherwise applies it to the current entry.
    pub fn feedSci(self: *App, k: keys.SciKey) void {
        if (self.calc.rpn_mode or !self.calc.expr_active) {
            _ = self.calc.pressSci(k);
            return;
        }
        self.calc.pushUndo();
        switch (k) {
            .second, .angle, .mc, .mr, .mplus, .mminus => {
                _ = self.calc.evalExpr();
                _ = self.calc.pressSci(k);
            },
            .lparen => self.calc.exprAppend("("),
            .rparen => self.calc.exprAppend(")"),
            .pow => self.calc.exprAppend("^"),
            .sq => self.calc.exprWrapPreSuf("(", ")^2"),
            .cube => self.calc.exprWrapPreSuf("(", ")^3"),
            .fact => self.calc.exprAppend("!"),
            .sqrt => self.calc.exprWrapCall("sqrt"),
            .cbrt => self.calc.exprWrapCall("cbrt"),
            .recip => self.calc.exprWrapPreSuf("1/(", ")"),
            .ln => self.calc.exprWrapCall("ln"),
            .log => self.calc.exprWrapCall("log"),
            .exp => self.calc.exprWrapPreSuf("e^(", ")"),
            .two_pow => self.calc.exprWrapPreSuf("2^(", ")"),
            .sin => self.calc.exprWrapCall("sin"),
            .cos => self.calc.exprWrapCall("cos"),
            .tan => self.calc.exprWrapCall("tan"),
            .asin => self.calc.exprWrapCall("asin"),
            .acos => self.calc.exprWrapCall("acos"),
            .atan => self.calc.exprWrapCall("atan"),
            .sinh => self.calc.exprWrapCall("sinh"),
            .cosh => self.calc.exprWrapCall("cosh"),
            .tanh => self.calc.exprWrapCall("tanh"),
            .asinh => self.calc.exprWrapCall("asinh"),
            .acosh => self.calc.exprWrapCall("acosh"),
            .atanh => self.calc.exprWrapCall("atanh"),
            .pi => self.calc.exprAppend("pi"),
            .e_const => self.calc.exprAppend("e"),
        }
    }
};

