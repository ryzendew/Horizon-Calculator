//! Cairo rendering for the calculator window. CPU software rendering only:
//! rounded window, title bar with traffic lights, value display, history
//! sidebar and the keypad. Colours come from theme.zig.

const std = @import("std");
const app_mod = @import("app.zig");
const icons = @import("icons.zig");
const theme = @import("theme");
const persist = @import("persist");

const c = app_mod.c;
const App = app_mod.App;
const Rgb = theme.Rgb;

const display_h = app_mod.display_h;

const orange = Rgb{ .r = 1.0, .g = 0.59, .b = 0.0 };

/// Radius of the inner corner where the header/rail chrome meets the content.
const rail_inner_r: f64 = 18.0;

pub fn draw(app: *App, cr: *c.cairo_t) void {
    drawBackground(app, cr);
    drawRail(app, cr);
    if (app.mode == .notes and app.sidebar_w > 0) {
        drawVariablesPanel(app, cr);
    } else if (app.mode == .advanced and app.sidebar_w > 0) {
        drawHistory(app, cr);
    }
    drawDisplay(app, cr);
    drawTitleBar(app, cr);
    drawKeys(app, cr);
    if (app.mode == .date) drawDateFields(app, cr);
    if (app.mode == .fin) {
        drawFinFields(app, cr);
        drawFinPanel(app, cr);
    }
    if (app.mode == .stats) {
        drawStatsFields(app, cr);
        drawStatsPanel(app, cr);
    }
    if (app.mode == .time) {
        drawTimeFields(app, cr);
        if (app.time_zone) drawZoneFields(app, cr);
        drawTimePanel(app, cr);
    }
    if (app.mode == .notes and !app.notes_open) drawNotebook(app, cr, 0.0);
    drawNotesDrawer(app, cr);
    drawHistPop(app, cr);
    drawMenu(app, cr);
    drawHelp(app, cr);
    // Mid-transition dim mask: peaks at 60% black exactly at the midpoint
    // layout switch (t=0.5), hiding both the switch and any compositor
    // geometry lag/stale frame peeking at the edges while morphing.
    if (app.anim.active) {
        const s = @sin(std.math.pi * app.animT());
        const dim = 0.6 * s * s;
        if (dim > 0.01) {
            setRgb(cr, Rgb{ .r = 0, .g = 0, .b = 0 }, dim);
            fillRounded(cr, 0, 0, @floatFromInt(app.width), @floatFromInt(app.height), 26.0);
        }
    }
}

// ── helpers ─────────────────────────────────────────────────────────────

fn setRgb(cr: *c.cairo_t, col: Rgb, a: f64) void {
    c.cairo_set_source_rgba(cr, col.r, col.g, col.b, a);
}

fn mixRgb(a: Rgb, b: Rgb, t: f64) Rgb {
    const k = std.math.clamp(t, 0.0, 1.0);
    return .{
        .r = a.r + (b.r - a.r) * k,
        .g = a.g + (b.g - a.g) * k,
        .b = a.b + (b.b - a.b) * k,
    };
}

/// Opaque ink: the colour at alpha `a` composited over the panel fill.
/// Used for marks painted straight onto the translucent window plate so
/// glyphs stay solid while the plate behind them carries the opacity.
fn setInk(app: *const App, cr: *c.cairo_t, col: Rgb, a: f64) void {
    setRgb(cr, mixRgb(app.pal.panel, col, a), 1.0);
}

/// Opaque panel backing for surfaces drawn over the glass plate (keys,
/// display wells, side panels, popups): only the window background/gaps
/// between them carry the plate opacity; the surfaces themselves stay solid.
fn fillPanelBacking(app: *const App, cr: *c.cairo_t, x: f64, y: f64, w: f64, h: f64, r: f64) void {
    setRgb(cr, app.pal.panel, 1.0);
    fillRounded(cr, x, y, w, h, r);
}

/// Faint white hairline around a rounded panel (display wells).
fn strokePanelOutline(cr: *c.cairo_t, x: f64, y: f64, w: f64, h: f64, r: f64) void {
    setRgb(cr, Rgb{ .r = 1, .g = 1, .b = 1 }, theme.A.key_outline);
    c.cairo_set_line_width(cr, 1.0);
    roundedPath(cr, x + 0.5, y + 0.5, w - 1, h - 1, r - 0.5);
    c.cairo_stroke(cr);
}

/// Cached toy font faces: creating them per text call costs a fontconfig
/// lookup each time; faces stay valid for the process lifetime.
var face_normal: ?*c.cairo_font_face_t = null;
var face_bold: ?*c.cairo_font_face_t = null;

fn setFont(cr: *c.cairo_t, size: f64, bold: bool) void {
    if (bold) {
        if (face_bold == null) {
            face_bold = c.cairo_toy_font_face_create("DejaVu Sans", c.CAIRO_FONT_SLANT_NORMAL, c.CAIRO_FONT_WEIGHT_BOLD);
        }
        c.cairo_set_font_face(cr, face_bold);
    } else {
        if (face_normal == null) {
            face_normal = c.cairo_toy_font_face_create("DejaVu Sans", c.CAIRO_FONT_SLANT_NORMAL, c.CAIRO_FONT_WEIGHT_NORMAL);
        }
        c.cairo_set_font_face(cr, face_normal);
    }
    c.cairo_set_font_size(cr, size);
}

/// Copy a slice into a null-terminated scratch buffer (cairo's toy text API
/// needs NUL-terminated UTF-8).
fn z(buf: *[64]u8, s: []const u8) [*:0]const u8 {
    const n = @min(s.len, 63);
    @memcpy(buf[0..n], s[0..n]);
    buf[n] = 0;
    return @ptrCast(&buf[0]);
}

fn textWidth(cr: *c.cairo_t, s: []const u8) f64 {
    var buf: [64]u8 = undefined;
    var te: c.cairo_text_extents_t = undefined;
    c.cairo_text_extents(cr, z(&buf, s), &te);
    return te.x_advance;
}

fn roundedPath(cr: *c.cairo_t, x: f64, y: f64, w: f64, h: f64, r: f64) void {
    const rr = @min(@min(r, w / 2), h / 2);
    const pi = std.math.pi;
    const pi2 = std.math.pi * 0.5;
    c.cairo_new_sub_path(cr);
    c.cairo_arc(cr, x + w - rr, y + rr, rr, -pi2, 0);
    c.cairo_arc(cr, x + w - rr, y + h - rr, rr, 0, pi2);
    c.cairo_arc(cr, x + rr, y + h - rr, rr, pi2, pi);
    c.cairo_arc(cr, x + rr, y + rr, rr, pi, pi + pi2);
    c.cairo_close_path(cr);
}

fn fillRounded(cr: *c.cairo_t, x: f64, y: f64, w: f64, h: f64, r: f64) void {
    roundedPath(cr, x, y, w, h, r);
    c.cairo_fill(cr);
}

fn textCenter(cr: *c.cairo_t, s: []const u8, cx: f64, cy: f64, size: f64, bold: bool) void {
    var buf: [64]u8 = undefined;
    setFont(cr, size, bold);
    var te: c.cairo_text_extents_t = undefined;
    c.cairo_text_extents(cr, z(&buf, s), &te);
    c.cairo_move_to(cr, cx - te.x_bearing - te.width / 2, cy - te.y_bearing - te.height / 2);
    c.cairo_show_text(cr, z(&buf, s));
}

fn textRight(cr: *c.cairo_t, s: []const u8, x_right: f64, cy: f64, size: f64, bold: bool) void {
    var buf: [64]u8 = undefined;
    setFont(cr, size, bold);
    var te: c.cairo_text_extents_t = undefined;
    c.cairo_text_extents(cr, z(&buf, s), &te);
    c.cairo_move_to(cr, x_right - te.x_advance, cy - te.y_bearing - te.height / 2);
    c.cairo_show_text(cr, z(&buf, s));
}

fn textLeft(cr: *c.cairo_t, s: []const u8, x: f64, cy: f64, size: f64, bold: bool) void {
    var buf: [64]u8 = undefined;
    setFont(cr, size, bold);
    var te: c.cairo_text_extents_t = undefined;
    c.cairo_text_extents(cr, z(&buf, s), &te);
    c.cairo_move_to(cr, x, cy - te.y_bearing - te.height / 2);
    c.cairo_show_text(cr, z(&buf, s));
}

/// Longer text (up to 511 UTF-8 bytes) for notebook lines/cells; avoids the
/// 63-byte clamp of the short-key `textLeft` helper.
fn textWidthLong(cr: *c.cairo_t, s: []const u8) f64 {
    var buf: [512]u8 = undefined;
    var n = @min(s.len, 511);
    while (n > 0 and n < s.len and (s[n] & 0xC0) == 0x80) n -= 1;
    @memcpy(buf[0..n], s[0..n]);
    buf[n] = 0;
    var te: c.cairo_text_extents_t = undefined;
    c.cairo_text_extents(cr, @ptrCast(&buf[0]), &te);
    return te.x_advance;
}

fn textLeftLong(cr: *c.cairo_t, s: []const u8, x: f64, cy: f64, size: f64, bold: bool) void {
    var buf: [512]u8 = undefined;
    var n = @min(s.len, 511);
    while (n > 0 and n < s.len and (s[n] & 0xC0) == 0x80) n -= 1;
    @memcpy(buf[0..n], s[0..n]);
    buf[n] = 0;
    setFont(cr, size, bold);
    var te: c.cairo_text_extents_t = undefined;
    c.cairo_text_extents(cr, @ptrCast(&buf[0]), &te);
    c.cairo_move_to(cr, x, cy - te.y_bearing - te.height / 2);
    c.cairo_show_text(cr, @ptrCast(&buf[0]));
}

// ── background ───────────────────────────────────────────────────────────

var noise_surf: ?*c.cairo_surface_t = null;

/// 128x128 monochrome grain tile (generated once, §5.4 anti-banding).
fn noiseSurface() ?*c.cairo_surface_t {
    if (noise_surf != null) return noise_surf;
    const s = c.cairo_image_surface_create(c.CAIRO_FORMAT_ARGB32, 128, 128) orelse return null;
    const cr = c.cairo_create(s) orelse {
        c.cairo_surface_destroy(s);
        return null;
    };
    var state: u32 = 0x2545F491;
    var y: i32 = 0;
    while (y < 128) : (y += 1) {
        var x: i32 = 0;
        while (x < 128) : (x += 1) {
            state = state *% 1664525 +% 1013904223;
            const v: f64 = @as(f64, @floatFromInt((state >> 24) & 0xFF)) / 255.0;
            c.cairo_set_source_rgba(cr, v, v, v, 1);
            c.cairo_rectangle(cr, @floatFromInt(x), @floatFromInt(y), 1, 1);
            c.cairo_fill(cr);
        }
    }
    c.cairo_destroy(cr);
    c.cairo_surface_flush(s);
    noise_surf = s;
    return s;
}

fn drawBackground(app: *App, cr: *c.cairo_t) void {
    const w: f64 = @floatFromInt(app.width);
    const h: f64 = @floatFromInt(app.height);
    // Glass plate: translucent only when the compositor actually blurs
    // behind us (ext-background-effect bound); otherwise opaque fallback.
    // This plate is the only translucent layer — keys, display wells,
    // side panels and text are painted opaque on top of it.
    const plate_a: f64 = if (app.wl.bg_effect_mgr != null) app.pal.plate else 1.0;
    setRgb(cr, app.pal.panel, plate_a);
    fillRounded(cr, 0, 0, w, h, 26.0);
    // Noise grain (1.5%) over the tint to prevent banding (§5.4).
    if (noiseSurface()) |ns| {
        c.cairo_save(cr);
        c.cairo_set_source_surface(cr, ns, 0, 0);
        if (c.cairo_get_source(cr)) |pat| c.cairo_pattern_set_extend(pat, c.CAIRO_EXTEND_REPEAT);
        c.cairo_paint_with_alpha(cr, 0.015);
        c.cairo_restore(cr);
    }
}

// ── mode side rail ──────────────────────────────────────────────────────

/// Left vertical mode rail: opaque rail panel below the title bar with one
/// icon+label item per mode. Selected item gets an accent-tinted pill; all
/// labels stay bright white.
fn drawRail(app: *App, cr: *c.cairo_t) void {
    const hf: f64 = @floatFromInt(app.height);
    const rx: f64 = app_mod.rail_w;
    const y0 = app.titleH();
    if (app.clipHit(0, y0, rx, hf - y0)) {
        setRgb(cr, app.pal.panel, 1.0);
        c.cairo_rectangle(cr, 0, y0, rx, hf - y0);
        c.cairo_fill(cr);
        setRgb(cr, app.pal.text, theme.A.side_well);
        c.cairo_rectangle(cr, 0, y0, rx, hf - y0);
        c.cairo_fill(cr);
        // Subtle divider between rail and content (meets the rounded inner
        // corner drawn with the header).
        setRgb(cr, Rgb{ .r = 1, .g = 1, .b = 1 }, 0.10);
        c.cairo_set_line_width(cr, 1.0);
        c.cairo_move_to(cr, rx - 0.5, y0 + rail_inner_r);
        c.cairo_line_to(cr, rx - 0.5, hf);
        c.cairo_stroke(cr);
    }
    var i: usize = 0;
    while (i < app.button_count) : (i += 1) {
        const b = &app.buttons[i];
        const m: app_mod.Mode = switch (b.id) {
            .rail_mode => |mm| mm,
            else => continue,
        };
        if (!app.clipHit(b.x - 2, b.y - 2, b.w + 4, b.h + 4)) continue;
        const hover = i == app.hover;
        const pres = i == app.pressed;
        const active = app.mode == m;
        const rr = b.h * 0.24;
        if (active) {
            setRgb(cr, mixRgb(app.pal.panel, app.pal.accent, 0.22), 1.0);
            fillRounded(cr, b.x, b.y, b.w, b.h, rr);
        } else if (pres) {
            setRgb(cr, mixRgb(app.pal.panel, app.pal.text, 0.16), 1.0);
            fillRounded(cr, b.x, b.y, b.w, b.h, rr);
        } else if (hover) {
            setRgb(cr, mixRgb(app.pal.panel, app.pal.text, 0.10), 1.0);
            fillRounded(cr, b.x, b.y, b.w, b.h, rr);
        }
        if (i == app.focus) {
            setRgb(cr, app.pal.accent, 1.0);
            c.cairo_set_line_width(cr, 1.5);
            roundedPath(cr, b.x + 1, b.y + 1, b.w - 2, b.h - 2, rr);
            c.cairo_stroke(cr);
        }
        const cx = b.x + b.w / 2;
        const icon_col = if (active) app.pal.accent else app.pal.text;
        drawRailIcon(cr, m, cx, b.y + b.h * 0.36, icon_col);
        setRgb(cr, app.pal.text, 1.0);
        textCenter(cr, app_mod.modeLabel(m), cx, b.y + b.h * 0.75, 11, active);
    }
}

/// Lucide SVG source for each rail mode.
fn railIconSvg(m: app_mod.Mode) []const u8 {
    return switch (m) {
        .simple => icons.calculator,
        .advanced => icons.sigma,
        .programmer => icons.binary,
        .convert => icons.arrow_left_right,
        .notes => icons.notebook_pen,
        .date => icons.calendar_days,
        .fin => icons.banknote,
        .stats => icons.chart_column,
        .time => icons.clock,
    };
}

/// 18px Lucide line icon for the rail items.
fn drawRailIcon(cr: *c.cairo_t, m: app_mod.Mode, cx: f64, cy: f64, col: Rgb) void {
    setRgb(cr, col, 1.0);
    icons.draw(cr, railIconSvg(m), cx, cy, 18.0);
}

// ── display ──────────────────────────────────────────────────────────────

fn drawProgDisplay(app: *App, cr: *c.cairo_t) void {
    const w: f64 = app.contentWidth();
    const rx: f64 = app_mod.rail_w;
    const dy0 = app.titleH();
    const dh = app.dispH();

    fillPanelBacking(app, cr, rx + 10, dy0 + 8, w - rx - 20, dh - 16, 12);
    setRgb(cr, app.pal.text, theme.A.well);
    fillRounded(cr, rx + 10, dy0 + 8, w - rx - 20, dh - 16, 12);
    strokePanelOutline(cr, rx + 10, dy0 + 8, w - rx - 20, dh - 16, 12);

    // Simultaneous bases strip (left).
    const blabels = [_][]const u8{ "BIN", "OCT", "DEC", "HEX" };
    const bases = [_]u8{ 2, 8, 10, 16 };
    var fbufs: [4][72]u8 = undefined;
    for (bases, blabels, 0..) |base, lab, i| {
        const y = dy0 + 26 + @as(f64, @floatFromInt(i)) * 18;
        setRgb(cr, app.pal.text, theme.A.label_faint);
        textLeft(cr, lab, rx + 24, y, 12, false);
        setRgb(cr, app.pal.text, theme.A.label_dim);
        textLeft(cr, app.calc.progFormatBase(&fbufs[i], base), rx + 64, y, 13, false);
    }

    // Current value in the entry base (right, auto-shrink).
    var vb: [72]u8 = undefined;
    const val = app.calc.progFormat(&vb);
    const avail = w - rx - 24 - 190;
    var size: f64 = 40;
    setFont(cr, size, false);
    const wd = textWidth(cr, val);
    if (wd > avail and wd > 0) size = @max(16, size * avail / wd);
    setRgb(cr, app.pal.text, theme.A.label);
    textRight(cr, val, w - 24, dy0 + 38, size, false);

    // ASCII / Unicode view of the low word + wrap indicator (right).
    var ab: [64]u8 = undefined;
    const lo: u64 = app.calc.prog_val & 0xFF;
    const uni: u64 = app.calc.prog_val & 0xFFFF;
    const note: []const u8 = if (lo >= 32 and lo < 127)
        std.fmt.bufPrint(&ab, "ASCII '{c}' · U+{X:0>4}", .{ @as(u8, @intCast(lo)), uni }) catch ""
    else
        std.fmt.bufPrint(&ab, "U+{X:0>4}", .{uni}) catch "";
    if (note.len > 0) {
        setRgb(cr, app.pal.text, theme.A.label_faint);
        textRight(cr, note, w - 24, dy0 + 96, 12, false);
    }
    if (app.calc.prog_wrapped) {
        setRgb(cr, orange, 0.9);
        textRight(cr, "wrap", w - 24, dy0 + 116, 12, true);
    }
}

fn drawConvertDisplay(app: *App, cr: *c.cairo_t) void {
    const w: f64 = app.contentWidth();
    const rx: f64 = app_mod.rail_w;
    const dy0 = app.titleH();
    const dh = app.dispH();
    if (!app.clipHit(rx + 10, dy0 + 8, w - rx - 20, dh - 16)) return;

    fillPanelBacking(app, cr, rx + 10, dy0 + 8, w - rx - 20, dh - 16, 12);
    setRgb(cr, app.pal.text, theme.A.well);
    fillRounded(cr, rx + 10, dy0 + 8, w - rx - 20, dh - 16, 12);
    strokePanelOutline(cr, rx + 10, dy0 + 8, w - rx - 20, dh - 16, 12);

    const left = rx + 24;
    const right = w - 24;

    // Category header.
    setRgb(cr, app.pal.text, theme.A.label);
    textLeft(cr, app_mod.units.categoryName(app.conv_cat), left, dy0 + 21, 12, true);
    if (app.conv_cat == app_mod.units.currency_cat) {
        var rb: [80]u8 = undefined;
        const rtxt = std.fmt.bufPrint(&rb, "Rates as of {s}", .{app.rates_date}) catch "";
        setRgb(cr, app.pal.text, theme.A.label_dim);
        textRight(cr, rtxt, right, dy0 + 21, 11, false);
    }

    // FROM row: label left, large input value right.
    setRgb(cr, app.pal.text, theme.A.label_dim);
    textLeft(cr, "FROM", left, dy0 + 52, 11, true);
    const from_val = app.convText();
    const from_disp = if (from_val.len == 0) "0" else from_val;
    var size: f64 = 34;
    setFont(cr, size, false);
    var avail = w - rx - 48 - 56;
    const wd = textWidth(cr, from_disp);
    if (wd > avail and wd > 0) size = @max(14, size * avail / wd);
    setRgb(cr, app.pal.text, theme.A.label);
    textRight(cr, from_disp, right, dy0 + 52, size, false);

    // TO row: label left, converted result right (kept inside the well).
    setRgb(cr, app.pal.text, theme.A.label_dim);
    textLeft(cr, "TO", left, dy0 + 82, 11, true);
    var vb: [48]u8 = undefined;
    const res = app_mod.engine.fmtValue(&vb, app.convResult());
    var cb: [96]u8 = undefined;
    const to_text = std.fmt.bufPrint(&cb, "{s} {s}", .{ res, app_mod.units.unitSymbol(app.conv_cat, app.conv_to) }) catch res;
    var tsize: f64 = 19;
    setFont(cr, tsize, false);
    avail = w - rx - 48 - 34;
    const tw = textWidth(cr, to_text);
    if (tw > avail and tw > 0) tsize = @max(12, tsize * avail / tw);
    setRgb(cr, app.pal.text, theme.A.label);
    textRight(cr, to_text, right, dy0 + 82, tsize, false);
}

fn drawDisplay(app: *App, cr: *c.cairo_t) void {
    const w: f64 = app.contentWidth();
    const dy0 = app.titleH();
    const dh = app.dispH();
    if (app.mode == .programmer) {
        drawProgDisplay(app, cr);
        return;
    }
    if (app.mode == .convert) {
        drawConvertDisplay(app, cr);
        return;
    }
    if (app.mode == .date) {
        drawDateDisplay(app, cr);
        return;
    }
    if (app.mode == .fin) {
        drawFinDisplay(app, cr);
        return;
    }
    if (app.mode == .stats) {
        drawStatsDisplay(app, cr);
        return;
    }
    if (app.mode == .time) {
        drawTimeDisplay(app, cr);
        return;
    }
    const rx: f64 = app_mod.rail_w;
    // Basic keeps its native 300px content width even when the window is
    // widened outward for the Notes drawer.
    const edge: f64 = if (app.mode == .simple) @min(w, @as(f64, @floatFromInt(app_mod.basic_w))) else w;
    if (!app.clipHit(rx + 10, dy0 + 8, edge - rx - 20, dh - 16)) return;

    // Well spans the content width (right of the mode rail).
    fillPanelBacking(app, cr, rx + 10, dy0 + 8, edge - rx - 20, dh - 16, 12);
    setRgb(cr, app.pal.text, theme.A.well);
    fillRounded(cr, rx + 10, dy0 + 8, edge - rx - 20, dh - 16, 12);
    strokePanelOutline(cr, rx + 10, dy0 + 8, edge - rx - 20, dh - 16, 12);

    // Indicators (angle + 2nd) — Advanced only; they mean nothing in Simple.
    if (app.mode == .advanced) {
        const ang = switch (app.calc.angle) {
            .deg => "DEG",
            .rad => "RAD",
            .grad => "GRAD",
        };
        setRgb(cr, app.pal.text, theme.A.label_faint);
        textLeft(cr, ang, rx + 24, dy0 + 30, 13, false);
        if (app.calc.second) {
            setRgb(cr, app.pal.text, theme.A.label_faint);
            textLeft(cr, "2nd", rx + 24, dy0 + 50, 13, false);
        }
    }

    // The value (or the expression being built), right-aligned, auto-shrink.
    var ime_val_buf: [176]u8 = undefined;
    const val = blk: {
        const base_val = if (app.calc.expr_active) app.calc.exprText() else app.calc.eng.text();
        if (app.calc.expr_active and app.ime_len > 0) {
            break :blk std.fmt.bufPrint(&ime_val_buf, "{s}{s}", .{ base_val, app.ime_buf[0..app.ime_len] }) catch base_val;
        }
        break :blk base_val;
    };
    const avail = edge - rx - 44;
    var size: f64 = 48;
    setFont(cr, size, false);
    const wd = textWidth(cr, val);
    if (wd > avail and wd > 0) size = @max(18, size * avail / wd);
    setRgb(cr, app.pal.text, theme.A.label);
    textRight(cr, val, edge - 24, dy0 + dh / 2 - 8, size, false);

    // Note/preview below the value. While an expression is being built the
    // note shows its live evaluated preview (§6.3 Advanced behaviour).
    if (app.calc.expr_active and app.mode == .advanced) {
        var vb: [48]u8 = undefined;
        var pb: [64]u8 = undefined;
        const ptxt: []const u8 = switch (app_mod.parser.evalStyle(app.calc.exprText(), app.calc.angle, app.calc.percent_apple)) {
            .value => |v| std.fmt.bufPrint(&pb, "= {s}", .{v.format(&vb)}) catch "",
            .err => |k| if (k == .syntax) "" else app_mod.engine.errMessage(k),
        };
        if (ptxt.len > 0) {
            setRgb(cr, app.pal.text, theme.A.label_dim);
            textRight(cr, ptxt, edge - 24, dy0 + dh - 26, 15, false);
        }
    } else {
        const note = app.calc.noteText();
        if (note.len > 0) {
            setRgb(cr, app.pal.text, theme.A.label_dim);
            textRight(cr, note, edge - 24, dy0 + dh - 26, 15, false);
        }
    }
}

// ── history ──────────────────────────────────────────────────────────────

fn drawEditableText(
    app: *App,
    cr: *c.cairo_t,
    s: []const u8,
    abs_start: usize,
    base_x: f64,
    cy: f64,
    size: f64,
    bold: bool,
    focused: bool,
    caret_abs: usize,
    alpha: f64,
) void {
    if (!focused) {
        setRgb(cr, app.pal.text, alpha);
        textLeftLong(cr, s, base_x, cy, size, bold);
        return;
    }
    const rel = if (caret_abs <= abs_start) 0 else @min(caret_abs - abs_start, s.len);
    const prefix = s[0..rel];
    const suffix = s[rel..];
    setRgb(cr, app.pal.text, alpha);
    textLeftLong(cr, prefix, base_x, cy, size, bold);
    const px = base_x + textWidthLong(cr, prefix);
    var cx = px;
    if (app.ime_len > 0) {
        setRgb(cr, app.pal.text, 0.55);
        textLeftLong(cr, app.ime_buf[0..app.ime_len], px + 2, cy, size, bold);
        const iw = textWidthLong(cr, app.ime_buf[0..app.ime_len]);
        setRgb(cr, app.pal.accent, 0.75);
        c.cairo_set_line_width(cr, 1.0);
        c.cairo_move_to(cr, px + 2, cy + size * 0.62);
        c.cairo_line_to(cr, px + 2 + iw, cy + size * 0.62);
        c.cairo_stroke(cr);
        cx = px + iw + 4;
    }
    setRgb(cr, app.pal.text, alpha);
    textLeftLong(cr, suffix, cx, cy, size, bold);
    if (app.notesCaretVisible()) {
        setRgb(cr, app.pal.accent, 0.9);
        fillRounded(cr, px - 1, cy - size * 0.55, 2.0, size * 1.12, 1.0);
    }
}

fn drawNoteToolButton(app: *App, cr: *c.cairo_t, b: *const app_mod.Button, idx: usize, dx: f64) void {
    const x = b.x + dx;
    const y = b.y;
    const hov = idx == app.hover;
    const pres = idx == app.pressed;
    const disabled = b.kind == .disabled;
    const rr: f64 = 6.0;
    if (disabled) {
        setRgb(cr, mixRgb(app.pal.panel, app.pal.text, 0.04), 1.0);
    } else if (pres) {
        setRgb(cr, mixRgb(app.pal.panel, app.pal.text, 0.18), 1.0);
    } else if (hov) {
        setRgb(cr, mixRgb(app.pal.panel, app.pal.text, 0.13), 1.0);
    } else {
        setRgb(cr, mixRgb(app.pal.panel, app.pal.text, 0.08), 1.0);
    }
    fillRounded(cr, x, y, b.w, b.h, rr);
    setRgb(cr, app.pal.text, if (disabled) 0.10 else 0.20);
    c.cairo_set_line_width(cr, 1.0);
    roundedPath(cr, x + 0.5, y + 0.5, b.w - 1, b.h - 1, rr - 0.5);
    c.cairo_stroke(cr);
    const fs: f64 = if (b.w < 62.0) 10.0 else 11.0;
    setRgb(cr, app.pal.text, if (disabled) 0.35 else 0.95);
    textCenter(cr, b.label, x + b.w / 2, y + b.h / 2, fs, false);
}

fn drawNotebook(app: *App, cr: *c.cairo_t, dx: f64) void {
    const base = app.notesPageGeom();
    if (base.w < 40.0 or base.h < 70.0) return;
    const g = app_mod.NotesGeom{
        .x = base.x + dx,
        .y = base.y,
        .w = base.w,
        .h = base.h,
        .toolbar_x = base.toolbar_x + dx,
        .toolbar_y = base.toolbar_y,
        .toolbar_w = base.toolbar_w,
        .content_x = base.content_x + dx,
        .text_x = base.text_x + dx,
        .text_right = base.text_right + dx,
        .paper_y = base.paper_y,
        .paper_h = base.paper_h,
        .paper_bottom = base.paper_bottom,
    };
    if (!app.clipHit(g.toolbar_x - 2, g.toolbar_y - 2, g.toolbar_w + 4, (g.y + g.h) - g.toolbar_y + 4)) return;

    // Notebook toolbar chips above the page card (never over the text field).
    var bi: usize = 0;
    while (bi < app.button_count) : (bi += 1) {
        const b = &app.buttons[bi];
        if (app_mod.isNoteToolId(b.id)) drawNoteToolButton(app, cr, b, bi, dx);
    }

    const paper = mixRgb(app.pal.panel, app.pal.text, 0.045);
    fillPanelBacking(app, cr, g.x, g.y, g.w, g.h, 12);
    setRgb(cr, paper, 1.0);
    fillRounded(cr, g.x, g.y, g.w, g.h, 12);

    // Left spiral binding strip, clipped to the page card.
    c.cairo_save(cr);
    roundedPath(cr, g.x, g.y, g.w, g.h, 12);
    c.cairo_clip(cr);
    setRgb(cr, mixRgb(app.pal.panel, app.pal.text, 0.09), 1.0);
    c.cairo_rectangle(cr, g.x, g.y, app_mod.notes_binding_w, g.h);
    c.cairo_fill(cr);
    setRgb(cr, app.pal.text, 0.12);
    c.cairo_set_line_width(cr, 1.0);
    c.cairo_move_to(cr, g.content_x - 0.5, g.y);
    c.cairo_line_to(cr, g.content_x - 0.5, g.y + g.h);
    c.cairo_stroke(cr);
    // Red/accent notebook margin line.
    setRgb(cr, app.pal.accent, 0.38);
    c.cairo_set_line_width(cr, 1.0);
    c.cairo_move_to(cr, g.text_x - 9.5, g.paper_y + 2);
    c.cairo_line_to(cr, g.text_x - 9.5, g.paper_bottom);
    c.cairo_stroke(cr);
    // Spiral rings down the binding strip.
    const mid_x = g.x + app_mod.notes_binding_w * 0.5;
    var ry2 = g.y + 18.0;
    while (ry2 < g.y + g.h - 10.0) : (ry2 += 22.0) {
        setRgb(cr, app.pal.panel, 1.0);
        c.cairo_arc(cr, mid_x, ry2, 4.4, 0, 2 * std.math.pi);
        c.cairo_fill(cr);
        setRgb(cr, app.pal.accent, 0.62);
        c.cairo_set_line_width(cr, 1.4);
        c.cairo_arc(cr, mid_x, ry2, 4.4, 0, 2 * std.math.pi);
        c.cairo_stroke(cr);
    }
    c.cairo_restore(cr);

    // Page border hairline.
    setRgb(cr, Rgb{ .r = 1, .g = 1, .b = 1 }, theme.A.key_outline);
    c.cairo_set_line_width(cr, 1.0);
    roundedPath(cr, g.x + 0.5, g.y + 0.5, g.w - 1, g.h - 1, 11.5);
    c.cairo_stroke(cr);

    // Notebook header: title + date + todo progress.
    setRgb(cr, app.pal.text, 1.0);
    textLeftLong(cr, "Notebook", g.content_x + 6, g.y + 17, 15, true);
    {
        const dt = app_mod.calc.dates.civilFromDays(persist.todayDays());
        var hb: [128]u8 = undefined;
        const prog = app_mod.calc.notes.todoProgress(app.notesText());
        const header_txt = if (prog.total > 0)
            std.fmt.bufPrint(&hb, "{d:0>4}-{d:0>2}-{d:0>2}  \u{00B7}  {d}/{d} done", .{ dt.year, dt.month, dt.day, prog.done, prog.total }) catch ""
        else
            std.fmt.bufPrint(&hb, "{d:0>4}-{d:0>2}-{d:0>2}", .{ dt.year, dt.month, dt.day }) catch "";
        if (header_txt.len > 0) {
            setRgb(cr, app.pal.text, 0.62);
            textRight(cr, header_txt, g.x + g.w - 12, g.y + 17, 11, false);
        }
    }
    // Subtle header divider.
    setRgb(cr, app.pal.text, 0.09);
    c.cairo_set_line_width(cr, 1.0);
    c.cairo_move_to(cr, g.content_x, g.y + app_mod.notes_header_h - 0.5);
    c.cairo_line_to(cr, g.x + g.w - 8, g.y + app_mod.notes_header_h - 0.5);
    c.cairo_stroke(cr);

    // Paper content area.
    c.cairo_save(cr);
    c.cairo_rectangle(cr, g.content_x, g.paper_y, g.w - app_mod.notes_binding_w, g.paper_h);
    c.cairo_clip(cr);

    const text = app.notesText();
    const cnt = app_mod.calc.notes.lineCount(text);
    const caret_line = app_mod.calc.notes.lineIndexAt(text, @min(app.notes_caret, app.notes_len));
    const caret = @min(app.notes_caret, app.notes_len);
    var y = g.paper_y + 12.0 - app.notes_scroll;
    var i: usize = 0;
    while (i < cnt) : (i += 1) {
        const sp = app_mod.calc.notes.lineBounds(text, i);
        const line = text[sp.start..sp.end];
        var rbuf: [48]u8 = undefined;
        const lay = app.notesLineLayout(line, g, &rbuf);
        const h = lay.height;
        if (y + h >= g.paper_y and y <= g.paper_bottom) {
            const focused = i == caret_line;
            if (!app_mod.calc.notes.isTableLine(line)) {
                // Notebook ruled lines repeat under every wrapped visual row.
                setRgb(cr, app.pal.text, 0.075);
                c.cairo_set_line_width(cr, 1.0);
                var rr: usize = 0;
                while (rr < lay.rows) : (rr += 1) {
                    const ry = y + @as(f64, @floatFromInt(rr + 1)) * app_mod.notes_row_h - 3.0;
                    c.cairo_move_to(cr, g.content_x + 2, ry);
                    c.cairo_line_to(cr, g.x + g.w - 8, ry);
                }
                c.cairo_stroke(cr);
            }
            if (app_mod.calc.notes.isTableLine(line)) {
                if (app_mod.calc.notes.isTableSeparator(line)) {
                    if (app_mod.calc.notes.tableBlockAt(text, i)) |block| {
                        var widths: [32]f64 = undefined;
                        const ncols = app.notesTableWidths(block, &widths);
                        var tw: f64 = 0;
                        for (widths[0..ncols]) |ww| tw += ww;
                        setRgb(cr, app.pal.text, 0.26);
                        c.cairo_set_line_width(cr, 1.6);
                        c.cairo_move_to(cr, g.text_x, y + h / 2.0);
                        c.cairo_line_to(cr, @min(g.text_right, g.text_x + tw), y + h / 2.0);
                        c.cairo_stroke(cr);
                    }
                } else if (app_mod.calc.notes.tableBlockAt(text, i)) |block| {
                    const cy = y + h / 2.0;
                    var widths: [32]f64 = undefined;
                    const ncols = app.notesTableWidths(block, &widths);
                    const is_header = i == block.first;
                    var cells: [32]app_mod.calc.notes.Cell = undefined;
                    const n = app_mod.calc.notes.parseCells(line, &cells);
                    var cx = g.text_x;
                    // Row background for header / alternating body rows.
                    if (is_header) {
                        setRgb(cr, app.pal.text, 0.06);
                        c.cairo_rectangle(cr, g.text_x, y + 1, g.text_right - g.text_x, h - 2);
                        c.cairo_fill(cr);
                    }
                    var col: usize = 0;
                    while (col < ncols) : (col += 1) {
                        const cw = widths[col];
                        if (col < n) {
                            const cell = cells[col];
                            const abs_start = sp.start + cell.start;
                            const abs_end = sp.start + cell.end;
                            const cell_focused = focused and caret >= abs_start and caret <= abs_end;
                            if (cell_focused) {
                                setRgb(cr, app.pal.accent, 0.12);
                                c.cairo_rectangle(cr, cx + 1, y + 2, cw - 2, h - 4);
                                c.cairo_fill(cr);
                            }
                            c.cairo_save(cr);
                            c.cairo_rectangle(cr, cx + 1, y + 1, cw - 2, h - 2);
                            c.cairo_clip(cr);
                            const cell_txt = text[abs_start..abs_end];
                            drawEditableText(app, cr, cell_txt, abs_start, cx + 6, cy, 13, is_header, cell_focused, caret, 0.95);
                            c.cairo_restore(cr);
                        }
                        // Vertical grid line.
                        setRgb(cr, app.pal.text, 0.14);
                        c.cairo_set_line_width(cr, 1.0);
                        c.cairo_move_to(cr, cx + cw + 0.5, y + 1);
                        c.cairo_line_to(cr, cx + cw + 0.5, y + h - 1);
                        c.cairo_stroke(cr);
                        cx += cw;
                    }
                    // Row top/bottom grid lines.
                    setRgb(cr, app.pal.text, 0.14);
                    c.cairo_set_line_width(cr, 1.0);
                    c.cairo_move_to(cr, g.text_x, y + 0.5);
                    c.cairo_line_to(cr, cx, y + 0.5);
                    c.cairo_move_to(cr, g.text_x, y + h - 0.5);
                    c.cairo_line_to(cr, cx, y + h - 0.5);
                    c.cairo_stroke(cr);
                    // Left border.
                    setRgb(cr, app.pal.text, 0.18);
                    c.cairo_move_to(cr, g.text_x + 0.5, y + 0.5);
                    c.cairo_line_to(cr, g.text_x + 0.5, y + h - 0.5);
                    c.cairo_stroke(cr);
                }
            } else if (app_mod.calc.notes.parseTodo(line)) |info| {
                const done = info.done;
                const cb_x = g.text_x;
                const cb_y = y + app_mod.notes_row_h / 2.0 - app_mod.notes_checkbox_size / 2.0;
                const cs = app_mod.notes_checkbox_size;
                setRgb(cr, if (done) mixRgb(app.pal.panel, app.pal.accent, 0.22) else mixRgb(app.pal.panel, app.pal.text, 0.05), 1.0);
                fillRounded(cr, cb_x, cb_y, cs, cs, 4.0);
                setRgb(cr, if (done) app.pal.accent else app.pal.text, if (done) 0.85 else 0.42);
                c.cairo_set_line_width(cr, 1.4);
                roundedPath(cr, cb_x + 0.5, cb_y + 0.5, cs - 1, cs - 1, 3.5);
                c.cairo_stroke(cr);
                if (done) {
                    setRgb(cr, app.pal.accent, 1.0);
                    c.cairo_set_line_width(cr, 2.0);
                    c.cairo_set_line_cap(cr, c.CAIRO_LINE_CAP_ROUND);
                    c.cairo_move_to(cr, cb_x + 3.5, cb_y + 8.2);
                    c.cairo_line_to(cr, cb_x + 6.8, cb_y + 11.6);
                    c.cairo_line_to(cr, cb_x + 12.6, cb_y + 4.6);
                    c.cairo_stroke(cr);
                    c.cairo_set_line_cap(cr, c.CAIRO_LINE_CAP_BUTT);
                }
                const base_x = g.text_x + app_mod.notes_todo_text_dx;
                const content_off = @min(info.text_start, line.len);
                const content = line[content_off..];
                const content_start = sp.start + content_off;
                var seg_start: usize = 0;
                var row: usize = 0;
                while (true) {
                    const seg = app_mod.notesWrapNext(content, seg_start, lay.wrap_w, 14, false);
                    const row_y = y + @as(f64, @floatFromInt(row)) * app_mod.notes_row_h;
                    const cyr = row_y + app_mod.notes_row_h / 2.0;
                    const abs_seg = content_start + seg.start;
                    const seg_focused = focused and caret >= abs_seg and
                        (if (seg.last) caret <= content_start + seg.end else caret < content_start + seg.end);
                    c.cairo_save(cr);
                    c.cairo_rectangle(cr, base_x - 2, row_y, @max(0.0, g.text_right - base_x + 2), app_mod.notes_row_h);
                    c.cairo_clip(cr);
                    drawEditableText(app, cr, content[seg.start..seg.end], abs_seg, base_x, cyr, 14, false, seg_focused, caret, if (done) 0.55 else 0.95);
                    if (done and seg.end > seg.start) {
                        setRgb(cr, app.pal.text, 0.5);
                        c.cairo_set_line_width(cr, 1.0);
                        const tw = textWidthLong(cr, content[seg.start..seg.end]);
                        c.cairo_move_to(cr, base_x, cyr + 0.5);
                        c.cairo_line_to(cr, base_x + tw, cyr + 0.5);
                        c.cairo_stroke(cr);
                    }
                    c.cairo_restore(cr);
                    if (seg.last) break;
                    seg_start = seg.end;
                    row += 1;
                }
            } else {
                const res_opt: ?[]const u8 = if (lay.has_result) rbuf[0..lay.res_len] else null;
                var seg_start: usize = 0;
                var row: usize = 0;
                const wrap_clip_right = @min(g.text_right, lay.x0 + lay.wrap_w + 4.0);
                while (true) {
                    const seg = app_mod.notesWrapNext(line, seg_start, lay.wrap_w, 14, false);
                    const row_y = y + @as(f64, @floatFromInt(row)) * app_mod.notes_row_h;
                    const cyr = row_y + app_mod.notes_row_h / 2.0;
                    const abs_seg = sp.start + seg.start;
                    const seg_focused = focused and caret >= abs_seg and
                        (if (seg.last) caret <= sp.start + seg.end else caret < sp.start + seg.end);
                    c.cairo_save(cr);
                    c.cairo_rectangle(cr, lay.x0 - 2, row_y, @max(0.0, wrap_clip_right - lay.x0 + 2), app_mod.notes_row_h);
                    c.cairo_clip(cr);
                    drawEditableText(app, cr, line[seg.start..seg.end], abs_seg, lay.x0, cyr, 14, false, seg_focused, caret, 0.95);
                    c.cairo_restore(cr);
                    if (seg.last) break;
                    seg_start = seg.end;
                    row += 1;
                }
                if (res_opt) |res| {
                    setRgb(cr, app.pal.text, 0.66);
                    textRight(cr, res, g.text_right, y + app_mod.notes_row_h / 2.0, lay.res_size, false);
                }
            }
        }
        y += h;
        if (y > g.paper_bottom + 2) break;
    }

    if (app.notes_len == 0) {
        setRgb(cr, app.pal.text, 0.45);
        textLeftLong(cr, "Start writing\u{2026}", g.text_x, g.paper_y + 26, 13, false);
        setRgb(cr, app.pal.text, 0.35);
        textLeftLong(cr, "Enter evaluates math  \u{00B7}  - [ ] makes a todo  \u{00B7}  Table inserts a table", g.text_x, g.paper_y + 48, 11, false);
    }
    c.cairo_restore(cr);
}

/// Right-hand slide-over Notes panel opened from the header button in any mode.
fn drawNotesDrawer(app: *App, cr: *c.cairo_t) void {
    const prog = app.notesDrawerProgress();
    if (prog <= 0.001) return;
    const r = app.notesDrawerRect();
    const px = r.x + (1.0 - prog) * (r.w + 20.0);
    const py = r.y;
    const pw = r.w;
    const ph = r.h;
    if (!app.clipHit(px - 2, py - 2, pw + 4, ph + 4)) return;

    // Panel card matching the app's opaque card design.
    fillPanelBacking(app, cr, px, py, pw, ph, 14);
    setRgb(cr, app.pal.text, theme.A.side_well);
    fillRounded(cr, px, py, pw, ph, 14);
    setRgb(cr, Rgb{ .r = 1, .g = 1, .b = 1 }, theme.A.key_outline);
    c.cairo_set_line_width(cr, 1.0);
    roundedPath(cr, px + 0.5, py + 0.5, pw - 1, ph - 1, 13.5);
    c.cairo_stroke(cr);
    drawNotebook(app, cr, px - r.x);
}

fn drawVariablesPanel(app: *App, cr: *c.cairo_t) void {
    const y0 = app.titleH() + app.dispH() + 12;
    const rx: f64 = app_mod.rail_w;
    const px = rx + 12;
    const panel_w = app.sidebar_w - 24;
    if (panel_w <= 0) return;
    const panel_h = @as(f64, @floatFromInt(app.height)) - y0 - 12;
    if (!app.clipHit(px, y0, panel_w, panel_h)) return;
    fillPanelBacking(app, cr, px, y0, panel_w, panel_h, 12);
    setRgb(cr, app.pal.text, theme.A.side_well);
    fillRounded(cr, px, y0, panel_w, panel_h, 12);
    setRgb(cr, app.pal.text, theme.A.label_faint);
    textLeft(cr, "Variables", px + 14, y0 + 22, 13, true);
    if (app.calc.vars_len == 0) {
        setRgb(cr, app.pal.text, theme.A.label_faint);
        textLeft(cr, "(none yet)", px + 14, y0 + 44, 12, false);
        return;
    }
    var y: f64 = y0 + 48;
    for (app.calc.vars[0..app.calc.vars_len]) |*vr| {
        if (y > y0 + panel_h - 16) break;
        var vb: [48]u8 = undefined;
        const vs = vr.value.format(&vb);
        var lb: [80]u8 = undefined;
        const line = std.fmt.bufPrint(&lb, "{s} = {s}", .{ vr.nameText(), vs }) catch "";
        setRgb(cr, app.pal.text, theme.A.label);
        textLeft(cr, line, px + 14, y, 13, false);
        y += 20;
    }
}

const weekday_names = [_][]const u8{ "Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun" };

fn drawDateDisplay(app: *App, cr: *c.cairo_t) void {
    const w: f64 = app.contentWidth();
    const rx: f64 = app_mod.rail_w;
    const dy0 = app.titleH();
    const dh = app.dispH();
    if (!app.clipHit(rx + 10, dy0 + 8, w - rx - 20, dh - 16)) return;
    fillPanelBacking(app, cr, rx + 10, dy0 + 8, w - rx - 20, dh - 16, 12);
    setRgb(cr, app.pal.text, theme.A.well);
    fillRounded(cr, rx + 10, dy0 + 8, w - rx - 20, dh - 16, 12);
    strokePanelOutline(cr, rx + 10, dy0 + 8, w - rx - 20, dh - 16, 12);

    const note = app.calc.noteText();
    if (note.len > 0) {
        setRgb(cr, app.pal.text, theme.A.label_dim);
        textRight(cr, note, w - 24, dy0 + 94, 11, false);
    }

    if (app.date_dur) {
        setRgb(cr, app.pal.text, theme.A.label_faint);
        textLeft(cr, "A + B", rx + 24, dy0 + 36, 12, false);
        textLeft(cr, "A - B", rx + 24, dy0 + 68, 12, false);
        var abb: [32]u8 = undefined;
        var dbb: [32]u8 = undefined;
        const sum = if (app.date_a_secs != null and app.date_b_secs != null)
            app_mod.calc.dates.formatDuration(&abb, app.date_a_secs.? + app.date_b_secs.?)
        else
            "—";
        const dif = if (app.date_a_secs != null and app.date_b_secs != null)
            app_mod.calc.dates.formatDuration(&dbb, app.date_a_secs.? - app.date_b_secs.?)
        else
            "—";
        setRgb(cr, app.pal.text, theme.A.label);
        textRight(cr, sum, w - 24, dy0 + 36, 20, false);
        textRight(cr, dif, w - 24, dy0 + 68, 20, false);
        return;
    }

    setRgb(cr, app.pal.text, theme.A.label_faint);
    textLeft(cr, "Difference", rx + 24, dy0 + 24, 12, false);
    textLeft(cr, "Age A to B", rx + 24, dy0 + 48, 12, false);
    textLeft(cr, "Day of year", rx + 24, dy0 + 72, 12, false);

    var db: [96]u8 = undefined;
    const diff_txt: []const u8 = if (app.date_a != null and app.date_b != null) blk: {
        const dd = app_mod.calc.dates.diffDays(app.date_a.?, app.date_b.?);
        const wk = @divFloor(dd, 7);
        const rem = @mod(dd, 7);
        break :blk std.fmt.bufPrint(&db, "{d} days ({d} wk + {d} d)", .{ dd, wk, rem }) catch "—";
    } else "—";
    setRgb(cr, app.pal.text, theme.A.label);
    textRight(cr, diff_txt, w - 24, dy0 + 24, 16, false);

    var ab: [64]u8 = undefined;
    const age_txt: []const u8 = blk: {
        if (app.date_a == null or app.date_b == null) break :blk "—";
        const age = app_mod.calc.dates.ageOn(app.date_a.?, app.date_b.?) orelse break :blk "—";
        break :blk std.fmt.bufPrint(&ab, "{d} y, {d} m, {d} d", .{ age.years, age.months, age.days }) catch "—";
    };
    textRight(cr, age_txt, w - 24, dy0 + 48, 16, false);

    // Day-of-year readout (built in one buffer to keep slices valid).
    var yb2: [96]u8 = undefined;
    const yt: []const u8 = blk: {
        var n: usize = 0;
        const put = struct {
            fn f(b: []u8, nn: *usize, s: []const u8) void {
                if (nn.* + s.len >= b.len) return;
                @memcpy(b[nn.* .. nn.* + s.len], s);
                nn.* += s.len;
            }
        }.f;
        if (app.date_a) |da| {
            var nb: [24]u8 = undefined;
            put(&yb2, &n, std.fmt.bufPrint(&nb, "A: {d}", .{app_mod.calc.dates.dayOfYear(da)}) catch "");
        }
        if (app.date_b) |dbb| {
            if (n > 0) put(&yb2, &n, "   ");
            var nb: [24]u8 = undefined;
            put(&yb2, &n, std.fmt.bufPrint(&nb, "B: {d}", .{app_mod.calc.dates.dayOfYear(dbb)}) catch "");
        }
        break :blk yb2[0..n];
    };
    textRight(cr, if (yt.len == 0) "—" else yt, w - 24, dy0 + 72, 16, false);
}

fn drawDateFields(app: *App, cr: *c.cairo_t) void {
    const labels = [_][]const u8{ "A", "B" };
    var i: usize = 0;
    while (i < app.button_count) : (i += 1) {
        const b = &app.buttons[i];
        const which: ?usize = if (b.id == .date_field_a) @as(?usize, 0) else if (b.id == .date_field_b) @as(?usize, 1) else null;
        const widx = which orelse continue;
        if (!app.clipHit(b.x, b.y, b.w, b.h)) continue;
        const focused = app.date_focus == @as(u8, @intCast(widx));
        const text = if (widx == 0) app.dateAText() else app.dateBText();
        const shown: []const u8 = if (text.len == 0)
            (if (app.date_dur) "HH:MM:SS" else "YYYY-MM-DD")
        else
            text;
        const cy = b.y + b.h / 2;
        setRgb(cr, app.pal.text, theme.A.label_faint);
        textLeft(cr, labels[widx], b.x + 10, cy, 12, true);
        setRgb(cr, app.pal.text, if (text.len == 0) theme.A.label_faint else theme.A.label);
        setFont(cr, 16, false);
        const tw = textWidth(cr, shown);
        textLeft(cr, shown, b.x + 34, cy, 16, false);
        if (focused) {
            setRgb(cr, app.pal.accent, 0.9);
            c.cairo_set_line_width(cr, 2);
            roundedPath(cr, b.x + 1, b.y + 1, b.w - 2, b.h - 2, b.h * 0.30);
            c.cairo_stroke(cr);
            setRgb(cr, app.pal.accent, 0.85);
            fillRounded(cr, b.x + 34 + tw + 3, cy - 8, 2, 16, 1);
        }
    }
}

fn drawTimeDisplay(app: *App, cr: *c.cairo_t) void {
    const w: f64 = app.contentWidth();
    const rx: f64 = app_mod.rail_w;
    const dy0 = app.titleH();
    const dh = app.dispH();
    if (!app.clipHit(rx + 10, dy0 + 8, w - rx - 20, dh - 16)) return;
    fillPanelBacking(app, cr, rx + 10, dy0 + 8, w - rx - 20, dh - 16, 12);
    setRgb(cr, app.pal.text, theme.A.well);
    fillRounded(cr, rx + 10, dy0 + 8, w - rx - 20, dh - 16, 12);
    strokePanelOutline(cr, rx + 10, dy0 + 8, w - rx - 20, dh - 16, 12);

    var lb: [96]u8 = undefined;
    const label: []const u8 = if (app.time_zone)
        "Time zones"
    else blk: {
        const op_glyph: []const u8 = switch (app.time_op) {
            .add => "+",
            .sub => "\u{2212}",
            .mul => "\u{00D7}",
            .div => "\u{00F7}",
        };
        break :blk std.fmt.bufPrint(&lb, "{s} \u{00B7} A {s} B", .{
            if (app.time_clock) "Clock" else "Duration",
            op_glyph,
        }) catch "";
    };
    setRgb(cr, app.pal.text, theme.A.label_faint);
    textLeft(cr, label, rx + 24, dy0 + 26, 13, true);

    const tc = app_mod.calc.timecalc;
    var vb: [48]u8 = undefined;
    var hb: [64]u8 = undefined;
    var ab: [80]u8 = undefined;
    var dbuf: [20]u8 = undefined;
    var sub_buf: [160]u8 = undefined;
    var main_txt: []const u8 = "\u{2014}";
    var sub_txt: []const u8 = "";
    if (app.time_zone) {
        switch (app.zone_result) {
            .ok => |zc| {
                main_txt = tc.formatZonedTime(&vb, zc.dst);
                const off = tc.formatOffset(&hb, zc.dst.offset_secs);
                const dtxt = tc.formatZonedDate(&dbuf, zc.dst);
                const wd = weekday_names[tc.zonedWeekday(zc.dst)];
                sub_txt = std.fmt.bufPrint(&sub_buf, "{s} \u{00B7} {s} \u{00B7} {s} \u{00B7} {s} {s}", .{
                    zc.dst.abbr(), app.zoneToText(), off, wd, dtxt,
                }) catch "";
            },
            .err => |e| {
                main_txt = "\u{2014}";
                sub_txt = tc.zoneErrMessage(e);
            },
        }
    } else switch (app.time_result) {
        .duration => |secs| {
            main_txt = tc.formatDuration(&vb, secs);
            const hrs = tc.formatDecimalHours(&hb, secs);
            sub_txt = std.fmt.bufPrint(&sub_buf, "{s} hours", .{hrs}) catch "";
        },
        .clock => |cres| {
            main_txt = tc.formatClock(&vb, cres.secs_of_day);
            const c12 = tc.formatClock12(&hb, cres.secs_of_day);
            const day = tc.formatDayOffset(&ab, cres.day_offset);
            sub_txt = std.fmt.bufPrint(&sub_buf, "{s} \u{00B7} {s}", .{ c12, day }) catch "";
        },
        .err => |e| {
            main_txt = "\u{2014}";
            sub_txt = tc.errMessage(e);
        },
    }
    if (app.time_note_len > 0) sub_txt = app.timeNoteText();
    var size: f64 = 44;
    setFont(cr, size, false);
    const avail = w - rx - 44;
    const wd = textWidth(cr, main_txt);
    if (wd > avail and wd > 0) size = @max(16, size * avail / wd);
    setRgb(cr, app.pal.text, theme.A.label);
    textRight(cr, main_txt, w - 24, dy0 + dh / 2 - 6, size, false);
    if (sub_txt.len > 0) {
        setRgb(cr, app.pal.text, theme.A.label_dim);
        textRight(cr, sub_txt, w - 24, dy0 + dh - 26, 15, false);
    }
}

fn drawTimeFields(app: *App, cr: *c.cairo_t) void {
    const labels = [_][]const u8{ "A", "B" };
    var i: usize = 0;
    while (i < app.button_count) : (i += 1) {
        const b = &app.buttons[i];
        const widx: ?usize = if (b.id == .time_field_a) @as(?usize, 0) else if (b.id == .time_field_b) @as(?usize, 1) else null;
        const wi = widx orelse continue;
        if (!app.clipHit(b.x, b.y, b.w, b.h)) continue;
        const focused = app.time_focus == @as(u8, @intCast(wi));
        const text = if (wi == 0) app.timeAText() else if (app.time_zone) app.zoneDateText() else app.timeBText();
        const scalar_b = wi == 1 and !app.time_zone and !app.time_clock and (app.time_op == .mul or app.time_op == .div);
        const placeholder: []const u8 = if (wi == 1 and app.time_zone)
            "YYYY-MM-DD"
        else if (scalar_b)
            "number"
        else if (wi == 1 and app.time_clock)
            "\u{00B1}HH:MM:SS"
        else
            "HH:MM:SS";
        const shown: []const u8 = if (text.len == 0) placeholder else text;
        const cy = b.y + b.h / 2;
        setRgb(cr, app.pal.text, theme.A.label_faint);
        textLeft(cr, labels[wi], b.x + 10, cy, 12, true);
        setRgb(cr, app.pal.text, if (text.len == 0) theme.A.label_faint else theme.A.label);
        setFont(cr, 16, false);
        const tw = textWidth(cr, shown);
        textLeft(cr, shown, b.x + 34, cy, 16, false);
        if (focused) {
            setRgb(cr, app.pal.accent, 0.9);
            c.cairo_set_line_width(cr, 2);
            roundedPath(cr, b.x + 1, b.y + 1, b.w - 2, b.h - 2, b.h * 0.30);
            c.cairo_stroke(cr);
            setRgb(cr, app.pal.accent, 0.85);
            fillRounded(cr, b.x + 34 + tw + 3, cy - 8, 2, 16, 1);
        }
    }
}

fn drawZoneFields(app: *App, cr: *c.cairo_t) void {
    const labels = [_][]const u8{ "From", "To" };
    var i: usize = 0;
    while (i < app.button_count) : (i += 1) {
        const b = &app.buttons[i];
        const widx: ?usize = if (b.id == .time_zone_from) @as(?usize, 0) else if (b.id == .time_zone_to) @as(?usize, 1) else null;
        const wi = widx orelse continue;
        if (!app.clipHit(b.x, b.y, b.w, b.h)) continue;
        const focus_idx: u8 = if (wi == 0) 9 else 10;
        const focused = app.time_focus == focus_idx;
        const text = if (wi == 0) app.zoneFromText() else app.zoneToText();
        const cy = b.y + b.h / 2;
        setRgb(cr, app.pal.text, theme.A.label_faint);
        setFont(cr, 11, true);
        const lw = textWidth(cr, labels[wi]);
        textLeft(cr, labels[wi], b.x + 10, cy, 11, true);
        const shown: []const u8 = if (text.len == 0) "IANA zone, e.g. Europe/Paris" else text;
        setRgb(cr, app.pal.text, if (text.len == 0) theme.A.label_faint else theme.A.label);
        setFont(cr, 15, false);
        const tw = if (text.len == 0) 0 else textWidth(cr, shown);
        textLeft(cr, shown, b.x + 20 + lw, cy, 15, false);
        if (focused) {
            setRgb(cr, app.pal.accent, 0.9);
            c.cairo_set_line_width(cr, 2);
            roundedPath(cr, b.x + 1, b.y + 1, b.w - 2, b.h - 2, b.h * 0.30);
            c.cairo_stroke(cr);
            setRgb(cr, app.pal.accent, 0.85);
            fillRounded(cr, b.x + 20 + lw + tw + 3, cy - 7, 2, 14, 1);
        }
    }
}

fn drawTimePanel(app: *App, cr: *c.cairo_t) void {
    const w: f64 = app.contentWidth();
    const rx: f64 = app_mod.rail_w;
    const anchor = if (app.time_zone)
        (finButtonRect(app, .time_zone_from) orelse return)
    else
        (finButtonRect(app, .{ .time_op = .add }) orelse return);
    var y = anchor.y + anchor.h + 34;
    const tc = app_mod.calc.timecalc;
    const labels: [4][]const u8 = if (app.time_zone)
        .{ "From", "To", "UTC", "Difference" }
    else if (app.time_clock)
        .{ "12-hour", "Day offset", "Duration", "Hours" }
    else
        .{ "Hours", "Minutes", "Seconds", "Days" };
    var bufs: [4][96]u8 = undefined;
    var vals: [4][]const u8 = .{ "\u{2014}", "\u{2014}", "\u{2014}", "\u{2014}" };
    if (app.time_zone) {
        switch (app.zone_result) {
            .ok => |zc| {
                var t1: [16]u8 = undefined;
                var d1: [16]u8 = undefined;
                var o1: [32]u8 = undefined;
                var t2: [16]u8 = undefined;
                var d2: [16]u8 = undefined;
                var o2: [32]u8 = undefined;
                var t3: [16]u8 = undefined;
                var d3: [16]u8 = undefined;
                var t4: [32]u8 = undefined;
                vals[0] = std.fmt.bufPrint(&bufs[0], "{s} {s} \u{00B7} {s} \u{00B7} {s}", .{
                    tc.formatZonedTime(&t1, zc.src),
                    zc.src.abbr(),
                    tc.formatZonedDate(&d1, zc.src),
                    tc.formatOffset(&o1, zc.src.offset_secs),
                }) catch "";
                vals[1] = std.fmt.bufPrint(&bufs[1], "{s} {s} \u{00B7} {s} \u{00B7} {s}", .{
                    tc.formatZonedTime(&t2, zc.dst),
                    zc.dst.abbr(),
                    tc.formatZonedDate(&d2, zc.dst),
                    tc.formatOffset(&o2, zc.dst.offset_secs),
                }) catch "";
                vals[2] = std.fmt.bufPrint(&bufs[2], "{s} \u{00B7} {s}", .{
                    tc.formatZonedTime(&t3, zc.utc),
                    tc.formatZonedDate(&d3, zc.utc),
                }) catch "";
                vals[3] = std.fmt.bufPrint(&bufs[3], "{s}", .{tc.formatOffsetDelta(&t4, zc.shiftSecs())}) catch "";
            },
            .err => {},
        }
    } else switch (app.time_result) {
        .duration => |secs| {
            var t1: [48]u8 = undefined;
            var t2: [48]u8 = undefined;
            var t3: [48]u8 = undefined;
            vals[0] = std.fmt.bufPrint(&bufs[0], "{s} h", .{tc.formatDecimalHours(&t1, secs)}) catch "";
            vals[1] = std.fmt.bufPrint(&bufs[1], "{s} min", .{tc.formatDecimalMinutes(&t2, secs)}) catch "";
            vals[2] = std.fmt.bufPrint(&bufs[2], "{s} s", .{tc.formatSeconds(&t3, secs)}) catch "";
            vals[3] = std.fmt.bufPrint(&bufs[3], "{s}", .{tc.formatDays(&t1, secs)}) catch "";
        },
        .clock => |cres| {
            var t1: [48]u8 = undefined;
            var t2: [48]u8 = undefined;
            vals[0] = std.fmt.bufPrint(&bufs[0], "{s}", .{tc.formatClock12(&t1, cres.secs_of_day)}) catch "";
            vals[1] = std.fmt.bufPrint(&bufs[1], "{s}", .{tc.formatDayOffset(&t2, cres.day_offset)}) catch "";
            vals[2] = std.fmt.bufPrint(&bufs[2], "{s}", .{tc.formatDuration(&t1, cres.total_secs)}) catch "";
            vals[3] = std.fmt.bufPrint(&bufs[3], "{s} h", .{tc.formatDecimalHours(&t2, cres.total_secs)}) catch "";
        },
        .err => {},
    }
    const has_result = if (app.time_zone)
        (switch (app.zone_result) {
            .err => false,
            else => true,
        })
    else
        (switch (app.time_result) {
            .err => false,
            else => true,
        });
    var i: usize = 0;
    while (i < 4) : (i += 1) {
        if (app.clipHit(rx + 16, y - 14, w - rx - 32, 28)) {
            setInk(app, cr, app.pal.text, theme.A.label_faint);
            textLeft(cr, labels[i], rx + 24, y, 13, false);
            setInk(app, cr, app.pal.text, if (has_result) theme.A.label else theme.A.label_faint);
            textRight(cr, vals[i], w - 24, y, 18, false);
        }
        y += 30;
    }
    if (app.clipHit(rx + 16, y - 8, w - rx - 32, 24)) {
        const hint: []const u8 = if (app.time_zone)
            "A: time \u{00B7} B: date \u{00B7} From/To: IANA zone, Up/Down presets"
        else if (app.time_clock)
            "A: clock time (HH:MM) \u{00B7} B: signed duration (\u{00B1}HH:MM:SS)"
        else
            "A, B: HH:MM:SS or H:MM \u{00B7} \u{00D7} \u{00F7} use a number for B";
        setInk(app, cr, app.pal.text, theme.A.label_faint);
        textLeft(cr, hint, rx + 24, y + 8, 12, false);
    }
}

fn finButtonRect(app: *App, want: app_mod.Id) ?app_mod.Button {
    var i: usize = 0;
    while (i < app.button_count) : (i += 1) {
        if (std.meta.eql(app.buttons[i].id, want)) return app.buttons[i];
    }
    return null;
}

fn drawFinFieldText(app: *App, cr: *c.cairo_t, b: app_mod.Button, label: []const u8, text: []const u8, placeholder: []const u8, focused: bool) void {
    if (!app.clipHit(b.x, b.y, b.w, b.h)) return;
    const cy = b.y + b.h / 2;
    setRgb(cr, app.pal.text, theme.A.label_faint);
    setFont(cr, 11, true);
    const lw = textWidth(cr, label);
    textLeft(cr, label, b.x + 10, cy, 11, true);
    const shown: []const u8 = if (text.len == 0) placeholder else text;
    setRgb(cr, app.pal.text, if (text.len == 0) theme.A.label_faint else theme.A.label);
    setFont(cr, 15, false);
    const tw = if (text.len == 0) 0 else textWidth(cr, shown);
    textLeft(cr, shown, b.x + 14 + lw, cy, 15, false);
    if (focused) {
        setRgb(cr, app.pal.accent, 0.9);
        c.cairo_set_line_width(cr, 2);
        roundedPath(cr, b.x + 1, b.y + 1, b.w - 2, b.h - 2, b.h * 0.30);
        c.cairo_stroke(cr);
        setRgb(cr, app.pal.accent, 0.85);
        fillRounded(cr, b.x + 14 + lw + tw + 3, cy - 7, 2, 14, 1);
    }
}

fn drawFinFields(app: *App, cr: *c.cairo_t) void {
    const reg_labels = [_][]const u8{ "N", "I/Y %", "PV", "PMT", "FV" };
    var i: usize = 0;
    while (i < 5) : (i += 1) {
        if (finButtonRect(app, .{ .fin_reg = @intCast(i) })) |b| {
            drawFinFieldText(app, cr, b, reg_labels[i], app.finRegText(i), "0", app.fin_focus == @as(u8, @intCast(i)));
        }
    }
    if (finButtonRect(app, .fin_flows)) |b| {
        drawFinFieldText(app, cr, b, "CF", app.finFlowsText(), "-50 16 16 …", app.fin_focus == 5);
    }
    if (finButtonRect(app, .fin_disc)) |b| {
        drawFinFieldText(app, cr, b, "Disc %", app.finDiscText(), "0", app.fin_focus == 6);
    }
    const amort_labels = [_][]const u8{ "Principal", "Rate %", "Periods", "Extra" };
    i = 0;
    while (i < 4) : (i += 1) {
        if (finButtonRect(app, .{ .fin_amort = @intCast(i) })) |b| {
            drawFinFieldText(app, cr, b, amort_labels[i], app.finAmortText(i), "0", app.fin_focus == @as(u8, @intCast(7 + i)));
        }
    }
}

fn drawFinDisplay(app: *App, cr: *c.cairo_t) void {
    const w: f64 = app.contentWidth();
    const rx: f64 = app_mod.rail_w;
    const dy0 = app.titleH();
    const dh = app.dispH();
    if (!app.clipHit(rx + 10, dy0 + 8, w - rx - 20, dh - 16)) return;
    fillPanelBacking(app, cr, rx + 10, dy0 + 8, w - rx - 20, dh - 16, 12);
    setRgb(cr, app.pal.text, theme.A.well);
    fillRounded(cr, rx + 10, dy0 + 8, w - rx - 20, dh - 16, 12);
    strokePanelOutline(cr, rx + 10, dy0 + 8, w - rx - 20, dh - 16, 12);
    const names = [_][]const u8{ "N", "I/Y %", "PV", "PMT", "FV" };
    const solve_idx: usize = @intFromEnum(app.fin_solve);
    setRgb(cr, app.pal.text, theme.A.label_faint);
    textLeft(cr, names[solve_idx], rx + 24, dy0 + 30, 13, true);
    var vb: [64]u8 = undefined;
    const val_txt: []const u8 = if (app.fin_result) |v| blk: {
        break :blk switch (app.fin_solve) {
            .pv, .pmt, .fv => app_mod.calc.finance.fmtMoney(v, &vb),
            else => v.format(&vb),
        };
    } else "No solution";
    var size: f64 = 40;
    setFont(cr, size, false);
    const avail = w - rx - 44;
    const wd = textWidth(cr, val_txt);
    if (wd > avail and wd > 0) size = @max(16, size * avail / wd);
    setRgb(cr, app.pal.text, theme.A.label);
    textRight(cr, val_txt, w - 24, dy0 + dh / 2 - 4, size, false);
    const note = app.calc.noteText();
    if (note.len > 0) {
        setRgb(cr, app.pal.text, theme.A.label_dim);
        textRight(cr, note, w - 24, dy0 + dh - 26, 15, false);
    }
}

fn drawFinPanel(app: *App, cr: *c.cairo_t) void {
    const w: f64 = app.contentWidth();
    const rx: f64 = app_mod.rail_w;
    const amort0 = finButtonRect(app, .{ .fin_amort = 0 }) orelse return;
    // NPV/IRR line sits below all input rows (after amortization fields).
    const y_cf = amort0.y + amort0.h + 18;
    if (!app.clipHit(rx + 16, y_cf - 14, w - rx - 32, 20)) return;
    var line: [256]u8 = undefined;
    var n: usize = 0;
    const put = struct {
        fn f(b: []u8, nn: *usize, s: []const u8) void {
            if (nn.* + s.len >= b.len) return;
            @memcpy(b[nn.* .. nn.* + s.len], s);
            nn.* += s.len;
        }
    }.f;
    if (!app.fin_flows_ok) {
        put(&line, &n, "Invalid flows");
    } else if (!app.fin_disc_ok) {
        put(&line, &n, "Invalid discount %");
    } else {
        var mb: [64]u8 = undefined;
        put(&line, &n, "NPV ");
        if (app.fin_npv) |v| {
            put(&line, &n, app_mod.calc.finance.fmtMoney(v, &mb));
        } else {
            put(&line, &n, "—");
        }
        put(&line, &n, "    IRR ");
        if (app.fin_flows_count < 2) {
            put(&line, &n, "—");
        } else if (app.fin_irr_count == 0) {
            put(&line, &n, "No IRR exists");
        } else {
            var ri: usize = 0;
            while (ri < app.fin_irr_count) : (ri += 1) {
                if (ri > 0) put(&line, &n, ", ");
                var rb: [32]u8 = undefined;
                const rs = std.fmt.bufPrint(&rb, "{d:.4}%", .{app.fin_irr_buf[ri] * 100}) catch "";
                put(&line, &n, rs);
            }
        }
    }
    setInk(app, cr, app.pal.text, theme.A.label_dim);
    textLeft(cr, line[0..n], rx + 24, y_cf, 13, false);

    const y_sum = y_cf + 20;
    if (!app.clipHit(rx + 16, y_sum - 14, w - rx - 32, 20)) return;
    var sum_line: [192]u8 = undefined;
    var sn: usize = 0;
    switch (app.fin_amort_status) {
        .ok => {
            var pb: [64]u8 = undefined;
            var ib: [64]u8 = undefined;
            put(&sum_line, &sn, "Payment ");
            put(&sum_line, &sn, app_mod.calc.finance.fmtMoney(app.fin_amort_payment, &pb));
            var cb: [32]u8 = undefined;
            put(&sum_line, &sn, std.fmt.bufPrint(&cb, "  ·  {d} payments  ·  total interest ", .{app.fin_rows_count}) catch "");
            put(&sum_line, &sn, app_mod.calc.finance.fmtMoney(app.fin_amort_total_interest, &ib));
        },
        .payment_too_small => put(&sum_line, &sn, "Payment does not cover interest"),
        .too_many => put(&sum_line, &sn, "Term too long (max 1200)"),
        .invalid => put(&sum_line, &sn, "Enter principal, rate % and periods"),
    }
    setInk(app, cr, app.pal.text, theme.A.label);
    textLeft(cr, sum_line[0..sn], rx + 24, y_sum, 13, true);

    if (app.fin_amort_status != .ok or app.fin_rows_count == 0) return;
    const fin_rows = app.fin_rows orelse return;
    const start = app.fin_page * 12;
    const end = @min(app.fin_rows_count, start + 12);
    var r: usize = start;
    while (r < end) : (r += 1) {
        const row = fin_rows[r];
        const y = y_sum + 22 + @as(f64, @floatFromInt(r - start)) * 16;
        if (!app.clipHit(rx + 16, y - 12, w - rx - 32, 16)) continue;
        var ib: [48]u8 = undefined;
        var pb: [48]u8 = undefined;
        var bb: [48]u8 = undefined;
        var lb: [192]u8 = undefined;
        const lt = std.fmt.bufPrint(&lb, "{d}   int {s}   prin {s}   bal {s}", .{
            row.period,
            app_mod.calc.finance.fmtMoney(row.interest, &ib),
            app_mod.calc.finance.fmtMoney(row.principal, &pb),
            app_mod.calc.finance.fmtMoney(row.balance, &bb),
        }) catch "";
        setInk(app, cr, app.pal.text, theme.A.label_dim);
        textLeft(cr, lt, rx + 24, y, 12, false);
    }
}

fn statsParseF(s: []const u8) ?f64 {
    if (s.len == 0) return null;
    return std.fmt.parseFloat(f64, s) catch null;
}

fn drawStatsDisplay(app: *App, cr: *c.cairo_t) void {
    const w: f64 = app.contentWidth();
    const rx: f64 = app_mod.rail_w;
    const dy0 = app.titleH();
    const dh = app.dispH();
    if (!app.clipHit(rx + 10, dy0 + 8, w - rx - 20, dh - 16)) return;
    fillPanelBacking(app, cr, rx + 10, dy0 + 8, w - rx - 20, dh - 16, 12);
    setRgb(cr, app.pal.text, theme.A.well);
    fillRounded(cr, rx + 10, dy0 + 8, w - rx - 20, dh - 16, 12);
    strokePanelOutline(cr, rx + 10, dy0 + 8, w - rx - 20, dh - 16, 12);
    const sel: usize = app.stats_sel;
    const lnames = [_][]const u8{ "L1", "L2", "L3" };
    const lname = lnames[sel];
    setRgb(cr, app.pal.text, theme.A.label_faint);
    textLeft(cr, lname, rx + 24, dy0 + 22, 13, true);
    if (!app.stats_ok[sel]) {
        setRgb(cr, app.pal.text, theme.A.label_dim);
        textLeft(cr, "Invalid number in list", rx + 24, dy0 + 56, 15, false);
        return;
    }
    const s = app.stats_summary orelse {
        setRgb(cr, app.pal.text, theme.A.label_dim);
        textLeft(cr, "Enter numbers in a list below", rx + 24, dy0 + 56, 15, false);
        return;
    };
    var b1: [48]u8 = undefined;
    var b2: [48]u8 = undefined;
    var lb: [160]u8 = undefined;
    const l1 = std.fmt.bufPrint(&lb, "n = {d}   sum = {s}", .{ s.n, s.sum.format(&b1) }) catch "";
    setRgb(cr, app.pal.text, theme.A.label_dim);
    textLeft(cr, l1, rx + 24, dy0 + 46, 14, false);
    const l2 = std.fmt.bufPrint(&lb, "median = {s}   min = {s}   max = {s}", .{ s.median.format(&b1), s.min.format(&b2), s.max.format(&b1) }) catch "";
    textLeft(cr, l2, rx + 24, dy0 + 68, 14, false);
    var mb: [160]u8 = undefined;
    var mn: usize = 0;
    const mput = struct {
        fn f(b: []u8, nn: *usize, s2: []const u8) void {
            if (nn.* + s2.len >= b.len) return;
            @memcpy(b[nn.* .. nn.* + s2.len], s2);
            nn.* += s2.len;
        }
    }.f;
    mput(&mb, &mn, "mode = ");
    if (app.stats_mode_count == 0) {
        mput(&mb, &mn, "—");
    } else {
        var mi: usize = 0;
        while (mi < @min(app.stats_mode_count, 4)) : (mi += 1) {
            if (mi > 0) mput(&mb, &mn, ", ");
            var vb: [48]u8 = undefined;
            mput(&mb, &mn, app.stats_mode_vals[mi].format(&vb));
        }
        if (app.stats_mode_count > 4) mput(&mb, &mn, ", …");
    }
    textLeft(cr, mb[0..mn], rx + 24, dy0 + 90, 14, false);
    // Mean, large at right.
    var meanb: [64]u8 = undefined;
    const mean_txt = s.mean.format(&meanb);
    var size: f64 = 40;
    setFont(cr, size, false);
    const avail = w - rx - 24 - 300;
    const wd = textWidth(cr, mean_txt);
    if (wd > avail and wd > 0) size = @max(16, size * avail / wd);
    setRgb(cr, app.pal.text, theme.A.label);
    textRight(cr, mean_txt, w - 24, dy0 + 42, size, false);
    setRgb(cr, app.pal.text, theme.A.label_faint);
    textRight(cr, "mean", w - 24, dy0 + 72, 12, false);
}

fn drawStatsFields(app: *App, cr: *c.cairo_t) void {
    const labels = [_][]const u8{ "L1", "L2", "L3", "z", "mu", "sigma", "a", "b", "pct %", "n", "p", "k", "x0" };
    var fi: usize = 0;
    while (fi < 13) : (fi += 1) {
        const b = finButtonRect(app, .{ .stats_field = @intCast(fi) }) orelse continue;
        if (!app.clipHit(b.x, b.y, b.w, b.h)) continue;
        const text = app.statsFieldText(@intCast(fi));
        const focused = app.stats_focus == @as(u8, @intCast(fi));
        const cy = b.y + b.h / 2;
        setRgb(cr, app.pal.text, theme.A.label_faint);
        setFont(cr, 11, true);
        const lw = textWidth(cr, labels[fi]);
        textLeft(cr, labels[fi], b.x + 10, cy, 11, true);
        // Tail view for long list text (helpers truncate at 63 chars):
        // show the last ≤56 bytes starting at a token boundary.
        var shown = text;
        if (shown.len > 56) {
            var start = shown.len - 56;
            while (start < shown.len and shown[start - 1] != ' ' and shown[start - 1] != ',') start += 1;
            shown = shown[start..];
        }
        const fsize: f64 = if (fi < 3) 13 else 15;
        setRgb(cr, app.pal.text, theme.A.label);
        textLeft(cr, shown, b.x + 14 + lw, cy, fsize, false);
        if (focused) {
            setRgb(cr, app.pal.accent, 0.9);
            c.cairo_set_line_width(cr, 2);
            roundedPath(cr, b.x + 1, b.y + 1, b.w - 2, b.h - 2, b.h * 0.30);
            c.cairo_stroke(cr);
        }
        if (focused and text.len > 0) {
            setFont(cr, fsize, false);
            const tw = textWidth(cr, shown);
            setRgb(cr, app.pal.accent, 0.85);
            fillRounded(cr, b.x + 14 + lw + tw + 3, cy - 7, 2, 14, 1);
        }
    }
}

fn drawStatsPanel(app: *App, cr: *c.cairo_t) void {
    const w: f64 = app.contentWidth();
    const rx: f64 = app_mod.rail_w;
    const last_row = finButtonRect(app, .{ .stats_field = 9 }) orelse return;
    var y = last_row.y + last_row.h + 24;
    const put = struct {
        fn f(b: []u8, nn: *usize, s: []const u8) void {
            if (nn.* + s.len >= b.len) return;
            @memcpy(b[nn.* .. nn.* + s.len], s);
            nn.* += s.len;
        }
    }.f;
    // One-variable second line.
    if (!app.clipHit(rx + 16, y - 14, w - rx - 32, 20)) return;
    var lb: [256]u8 = undefined;
    var n: usize = 0;
    if (app.stats_summary) |s| {
        var b1: [48]u8 = undefined;
        var b2: [48]u8 = undefined;
        var b3: [48]u8 = undefined;
        var b4: [48]u8 = undefined;
        put(&lb, &n, "σ² ");
        put(&lb, &n, s.pop_var.format(&b1));
        put(&lb, &n, "  σ ");
        put(&lb, &n, s.pop_sd.format(&b2));
        put(&lb, &n, "  s² ");
        if (s.samp_var) |v| {
            put(&lb, &n, v.format(&b3));
        } else {
            put(&lb, &n, "—");
        }
        put(&lb, &n, "  s ");
        if (s.samp_sd) |v| {
            put(&lb, &n, v.format(&b4));
        } else {
            put(&lb, &n, "—");
        }
        var b5: [48]u8 = undefined;
        var b6: [48]u8 = undefined;
        var b7: [48]u8 = undefined;
        put(&lb, &n, "  Q1 ");
        put(&lb, &n, s.q1.format(&b5));
        put(&lb, &n, "  Q3 ");
        put(&lb, &n, s.q3.format(&b6));
        put(&lb, &n, "  IQR ");
        put(&lb, &n, s.iqr.format(&b7));
    } else {
        put(&lb, &n, "—");
    }
    setInk(app, cr, app.pal.text, theme.A.label_dim);
    textLeft(cr, lb[0..n], rx + 24, y, 13, false);
    y += 22;
    // Regression line.
    if (!app.clipHit(rx + 16, y - 14, w - rx - 32, 20)) return;
    n = 0;
    if (app.stats_reg) |reg| {
        var b1: [48]u8 = undefined;
        var b2: [48]u8 = undefined;
        put(&lb, &n, "y = ");
        put(&lb, &n, reg.intercept.format(&b1));
        put(&lb, &n, " + ");
        put(&lb, &n, reg.slope.format(&b2));
        put(&lb, &n, " x");
        var rb: [96]u8 = undefined;
        put(&lb, &n, std.fmt.bufPrint(&rb, "   r = {d:.10}  r² = {d:.10}", .{ reg.r, reg.r2 }) catch "");
        if (app_mod.engine.Decimal.parse(app.statsFieldText(12))) |x0| {
            var pb: [48]u8 = undefined;
            var xb: [32]u8 = undefined;
            var yb: [64]u8 = undefined;
            put(&lb, &n, std.fmt.bufPrint(&yb, "   ŷ({s}) = {s}", .{ x0.format(&xb), app_mod.calc.stats.predict(reg, x0).format(&pb) }) catch "");
        }
    } else {
        put(&lb, &n, "No regression (pair L1,L2 with equal n ≥ 2)");
    }
    textLeft(cr, lb[0..n], rx + 24, y, 13, false);
    y += 22;
    // Normal panel: Φ(z), P(a≤X≤b), Φ⁻¹(p).
    if (!app.clipHit(rx + 16, y - 14, w - rx - 32, 20)) return;
    n = 0;
    const zt = statsParseF(app.statsFieldText(3));
    const mut = statsParseF(app.statsFieldText(4));
    const sigt = statsParseF(app.statsFieldText(5));
    const at = statsParseF(app.statsFieldText(6));
    const bt = statsParseF(app.statsFieldText(7));
    const pct = statsParseF(app.statsFieldText(8));
    var nb: [64]u8 = undefined;
    put(&lb, &n, "Φ(z) ");
    if (zt) |zv| {
        put(&lb, &n, std.fmt.bufPrint(&nb, "{d:.10}", .{app_mod.calc.stats.phi(zv)}) catch "—");
    } else {
        put(&lb, &n, "—");
    }
    put(&lb, &n, "   P(a≤X≤b) ");
    if (mut != null and sigt != null and at != null and bt != null) {
        if (app_mod.calc.stats.normalBetween(at.?, bt.?, mut.?, sigt.?)) |v| {
            put(&lb, &n, std.fmt.bufPrint(&nb, "{d:.10}", .{v}) catch "—");
        } else {
            put(&lb, &n, "—");
        }
    } else {
        put(&lb, &n, "—");
    }
    put(&lb, &n, "   Φ⁻¹(p) ");
    if (pct) |p| {
        if (app_mod.calc.stats.phiInv(p / 100)) |v| {
            put(&lb, &n, std.fmt.bufPrint(&nb, "{d:.10}", .{v}) catch "—");
        } else {
            put(&lb, &n, "—");
        }
    } else {
        put(&lb, &n, "—");
    }
    textLeft(cr, lb[0..n], rx + 24, y, 13, false);
    y += 22;
    // Binomial panel.
    if (!app.clipHit(rx + 16, y - 14, w - rx - 32, 20)) return;
    n = 0;
    const nt = app.statsFieldText(9);
    const pt = statsParseF(app.statsFieldText(10));
    const kt = app.statsFieldText(11);
    const nparsed = std.fmt.parseInt(u32, nt, 10) catch null;
    const kparsed = std.fmt.parseInt(i64, kt, 10) catch null;
    put(&lb, &n, "P(X≤k) ");
    if (nparsed != null and pt != null and kparsed != null and pt.? >= 0 and pt.? <= 1 and nparsed.? <= app_mod.calc.stats.max_binomial_n) {
        put(&lb, &n, std.fmt.bufPrint(&nb, "{d:.10}", .{app_mod.calc.stats.binomialCdf(kparsed.?, nparsed.?, pt.?)}) catch "—");
        put(&lb, &n, "   P(X=k) ");
        put(&lb, &n, std.fmt.bufPrint(&nb, "{d:.10}", .{app_mod.calc.stats.binomialPmf(kparsed.?, nparsed.?, pt.?)}) catch "—");
    } else {
        put(&lb, &n, "—   P(X=k) —");
    }
    textLeft(cr, lb[0..n], rx + 24, y, 13, false);
}

fn drawMenu(app: *App, cr: *c.cairo_t) void {
    if (!app.menu_open) return;
    const x = app.menu_x;
    const y = app.menu_y;
    const w = 190.0;
    const h = 110.0;
    if (!app.clipHit(x, y, w, h)) return;
    fillPanelBacking(app, cr, x, y, w, h, 10);
    setRgb(cr, app.pal.text, 0.16);
    fillRounded(cr, x, y, w, h, 10);
    setRgb(cr, app.pal.text, theme.A.border);
    c.cairo_set_line_width(cr, 1);
    roundedPath(cr, x, y, w, h, 10);
    c.cairo_stroke(cr);
    const items = [_][]const u8{ "Copy result", "Paste", "Copy as LaTeX" };
    for (items, 0..) |lab, i| {
        const ry = y + 4 + @as(f64, @floatFromInt(i)) * 34;
        const hov = app.mouse_x >= x and app.mouse_x < x + w and app.mouse_y >= ry and app.mouse_y < ry + 34;
        if (hov) {
            setRgb(cr, app.pal.text, 0.12);
            fillRounded(cr, x + 4, ry, w - 8, 34, 7);
        }
        setRgb(cr, app.pal.text, theme.A.label);
        textLeft(cr, lab, x + 14, ry + 22, 13, false);
    }
}

fn drawHelp(app: *App, cr: *c.cairo_t) void {
    if (!app.help_open) return;
    const wf: f64 = @floatFromInt(app.width);
    const hf: f64 = @floatFromInt(app.height);
    const w: f64 = @min(540, wf - 32);
    const h: f64 = @min(374, hf - 40);
    if (w < 200 or h < 160) return;
    const x = (wf - w) / 2;
    const y = (hf - h) / 2;
    if (!app.clipHit(x, y, w, h)) return;
    setRgb(cr, Rgb{ .r = 0, .g = 0, .b = 0 }, 0.35);
    fillRounded(cr, 0, 0, wf, hf, 26.0);
    fillPanelBacking(app, cr, x, y, w, h, 14);
    setRgb(cr, app.pal.text, 0.18);
    fillRounded(cr, x, y, w, h, 14);
    setRgb(cr, app.pal.text, theme.A.border);
    c.cairo_set_line_width(cr, 1);
    roundedPath(cr, x, y, w, h, 14);
    c.cairo_stroke(cr);
    setRgb(cr, app.pal.text, theme.A.label);
    textLeft(cr, "Keyboard shortcuts", x + 20, y + 30, 16, true);
    const lines = [_][]const u8{
        "Digits, + - * /, Enter =, Backspace, Esc clears",
        "Tab / arrows move focus, Enter or Space activates",
        "Ctrl+1..9  Basic Sci Prog Conv Notes Date Fin Stats Time",
        "Ctrl+C copy result      Ctrl+V paste",
        "Ctrl+Z undo      Ctrl+Y or Ctrl+Shift+Z redo",
        "Ctrl+M recall memory (Shift clears)",
        "Ctrl+H history popover (Basic mode)",
        "s c t trig (Shift = inverse)   l log   n ln   p pi",
        "Right-click display: Copy / Paste / Copy as LaTeX",
        "Notes: click to place caret, Esc clears line, - [ ] makes a todo",
    };
    setRgb(cr, app.pal.text, theme.A.label_dim);
    for (lines, 0..) |ln, i| {
        textLeft(cr, ln, x + 20, y + 62 + @as(f64, @floatFromInt(i)) * 24, 13, false);
    }
    setRgb(cr, app.pal.text, theme.A.label_faint);
    textLeft(cr, "F1 or Esc closes - click anywhere to dismiss", x + 20, y + h - 18, 12, false);
}

fn drawHistPop(app: *App, cr: *c.cairo_t) void {
    if (!app.hist_pop or app.mode != .simple) return;
    const r = app.histPopRect();
    fillPanelBacking(app, cr, r.x, r.y, r.w, r.h, 12);
    setRgb(cr, app.pal.text, 0.14);
    fillRounded(cr, r.x, r.y, r.w, r.h, 12);
    setRgb(cr, app.pal.text, theme.A.border);
    c.cairo_set_line_width(cr, 1);
    roundedPath(cr, r.x, r.y, r.w, r.h, 12);
    c.cairo_stroke(cr);
    setRgb(cr, app.pal.text, theme.A.label_dim);
    textLeft(cr, "History", r.x + 14, r.y + 20, 13, true);
    if (app.calc.hist_len == 0) {
        setRgb(cr, app.pal.text, theme.A.label_faint);
        textLeft(cr, "(no history yet)", r.x + 14, r.y + 48, 12, false);
        return;
    }
    var i: usize = 0;
    while (i < app.calc.hist_len and i < 7) : (i += 1) {
        const e = &app.calc.hist[i];
        const y = r.y + 44 + @as(f64, @floatFromInt(i)) * 36;
        setRgb(cr, app.pal.text, theme.A.label);
        textLeft(cr, e.resText(), r.x + 14, y + 14, 15, true);
        setRgb(cr, app.pal.text, theme.A.label_faint);
        textLeft(cr, e.exprText(), r.x + 14, y + 30, 11, false);
    }
}

fn drawHistory(app: *App, cr: *c.cairo_t) void {
    const y0 = app.titleH() + app.dispH() + 12;
    const rx: f64 = app_mod.rail_w;
    const px = rx + 12;
    const panel_w = app.sidebar_w - 24;
    if (panel_w <= 0) return;
    if (!app.clipHit(px, y0, panel_w, @as(f64, @floatFromInt(app.height)) - y0 - 12)) return;
    const panel_h = @as(f64, @floatFromInt(app.height)) - y0 - 12;

    fillPanelBacking(app, cr, px, y0, panel_w, panel_h, 12);
    setRgb(cr, app.pal.text, theme.A.side_well);
    fillRounded(cr, px, y0, panel_w, panel_h, 12);

    setRgb(cr, app.pal.text, theme.A.label_faint);
    textLeft(cr, "History", px + 14, y0 + 22, 13, true);

    if (app.calc.hist_len == 0) {
        setRgb(cr, app.pal.text, theme.A.label_faint);
        textLeft(cr, "(no history yet)", px + 14, y0 + 44, 12, false);
        return;
    }

    var y: f64 = y0 + 48;
    var i: usize = 0;
    while (i < app.calc.hist_len) : (i += 1) {
        const e = &app.calc.hist[i];
        if (app.hist_hover != null and app.hist_hover.? == i) {
            const r = app.histEntryRect(i);
            setRgb(cr, app.pal.text, 0.12);
            fillRounded(cr, r.x, r.y + 2, r.w, r.h - 4, 8);
        }
        setRgb(cr, app.pal.text, theme.A.label);
        textLeft(cr, e.resText(), px + 14, y, 16, true);
        setRgb(cr, app.pal.text, theme.A.label_dim);
        textLeft(cr, e.exprText(), px + 14, y + 18, 12, false);
        y += 42;
        if (y > y0 + panel_h - 24) break;
    }
}

// ── title bar ────────────────────────────────────────────────────────────

fn drawTitleBar(app: *App, cr: *c.cairo_t) void {
    const w: f64 = @floatFromInt(app.width);
    const rx: f64 = app_mod.rail_w;
    const th = app.titleH();
    if (!app.clipHit(0, 0, w, th) and !app.clipHit(rx - 2, th - 2, rail_inner_r + 4, rail_inner_r + 4)) return;

    // Flat opaque header bar continuous with the rail below (same panel +
    // side-well tint), no floating pill, outline or glare gradient.
    setRgb(cr, app.pal.panel, 1.0);
    c.cairo_rectangle(cr, 0, 0, w, th);
    c.cairo_fill(cr);
    setRgb(cr, app.pal.text, theme.A.side_well);
    c.cairo_rectangle(cr, 0, 0, w, th);
    c.cairo_fill(cr);
    // Inner glass corner where header meets the rail: fill the chrome
    // fillet so the content area has a rounded top-left corner.
    setRgb(cr, mixRgb(app.pal.panel, app.pal.text, theme.A.side_well), 1.0);
    c.cairo_move_to(cr, rx, th);
    c.cairo_line_to(cr, rx + rail_inner_r, th);
    c.cairo_arc_negative(cr, rx + rail_inner_r, th + rail_inner_r, rail_inner_r, -std.math.pi * 0.5, -std.math.pi);
    c.cairo_close_path(cr);
    c.cairo_fill(cr);
    // Hairlines: under the header on the content side and around the inner
    // corner, joining smoothly with the rail divider below.
    setRgb(cr, Rgb{ .r = 1, .g = 1, .b = 1 }, 0.10);
    c.cairo_set_line_width(cr, 1.0);
    c.cairo_move_to(cr, rx + rail_inner_r, th - 0.5);
    c.cairo_line_to(cr, w, th - 0.5);
    c.cairo_stroke(cr);
    c.cairo_new_path(cr);
    c.cairo_arc(cr, rx + rail_inner_r, th + rail_inner_r, rail_inner_r + 0.5, std.math.pi, std.math.pi * 1.5);
    c.cairo_stroke(cr);

    // Header Notes shortcut (present in every mode).
    var ni: usize = 0;
    while (ni < app.button_count) : (ni += 1) {
        switch (app.buttons[ni].id) {
            .notes_btn => {
                const b = &app.buttons[ni];
                const rr = b.h / 2.0;
                if (app.notes_open) {
                    setRgb(cr, mixRgb(app.pal.panel, app.pal.accent, 0.22), 1.0);
                } else if (ni == app.pressed) {
                    setRgb(cr, mixRgb(app.pal.panel, app.pal.text, 0.16), 1.0);
                } else if (ni == app.hover) {
                    setRgb(cr, mixRgb(app.pal.panel, app.pal.text, 0.12), 1.0);
                } else {
                    setRgb(cr, mixRgb(app.pal.panel, app.pal.text, 0.08), 1.0);
                }
                fillRounded(cr, b.x, b.y, b.w, b.h, rr);
                setRgb(cr, Rgb{ .r = 1, .g = 1, .b = 1 }, theme.A.key_outline);
                c.cairo_set_line_width(cr, 1.0);
                roundedPath(cr, b.x + 0.5, b.y + 0.5, b.w - 1, b.h - 1, rr - 0.5);
                c.cairo_stroke(cr);
                if (ni == app.focus) {
                    setRgb(cr, app.pal.accent, 1.0);
                    c.cairo_set_line_width(cr, 1.5);
                    roundedPath(cr, b.x + 1, b.y + 1, b.w - 2, b.h - 2, rr);
                    c.cairo_stroke(cr);
                }
                setRgb(cr, app.pal.text, 1.0);
                textCenter(cr, app_mod.modeLabel(.notes), b.x + b.w / 2, b.y + b.h / 2, 11, true);
                break;
            },
            else => {},
        }
    }

    drawTraffic(app, cr, .close, 18);
    drawTraffic(app, cr, .minimize, 36);
    drawTraffic(app, cr, .zoom, 54);
}

const TrafficKind = enum { close, minimize, zoom };

fn drawTraffic(app: *App, cr: *c.cairo_t, kind: TrafficKind, x: f64) void {
    const col: Rgb = switch (kind) {
        .close => theme.Traffic.close,
        .minimize => theme.Traffic.minimize,
        .zoom => theme.Traffic.zoom,
    };
    setRgb(cr, col, 1.0);
    c.cairo_arc(cr, x + 6, app.titleH() / 2, 6, 0, 2 * std.math.pi);
    c.cairo_fill(cr);
}

// ── keypad ───────────────────────────────────────────────────────────────

fn drawKeys(app: *App, cr: *c.cairo_t) void {
    var i: usize = 0;
    while (i < app.button_count) : (i += 1) {
        const b = &app.buttons[i];
        switch (b.id) {
            .rail_mode, .notes_btn, .close, .minimize, .zoom, .drag, .note_todo, .note_table, .note_row_add, .note_col_add, .note_row_del => continue,
            else => {},
        }
        if (!app.clipHit(b.x - 2, b.y - 2, b.w + 4, b.h + 4)) continue;
        drawKey(app, cr, b, i);
        if (i == app.focus or app.timeFocusMatches(b.id)) {
            setInk(app, cr, app.pal.accent, 0.9);
            c.cairo_set_line_width(cr, 2);
            roundedPath(cr, b.x - 3, b.y - 3, b.w + 6, b.h + 6, b.h * 0.30 + 3);
            c.cairo_stroke(cr);
        }
    }
}

/// Key press/release scale (§5.10: pressed scale 0.97 over 60 ms, release
/// springs back over 140 ms). 1.0 when idle or reduced-motion.
fn keyScale(app: *App, idx: usize) f64 {
    if (app.reduce_motion) return 1.0;
    const now = app_mod.App.nowMs();
    if (app.pressed) |p| {
        if (idx == p) {
            const t: f64 = @min(1, @max(0, @as(f64, @floatFromInt(now - app.press_t0)) / 60.0));
            const u = 1.0 - t;
            return 1.0 - 0.03 * (1.0 - u * u * u);
        }
    }
    if (app.release_idx) |ridx| {
        if (idx == ridx) {
            const t: f64 = @min(1, @max(0, @as(f64, @floatFromInt(now - app.release_t0)) / 140.0));
            const c1: f64 = 1.2;
            const c3: f64 = c1 + 1.0;
            const u = t - 1.0;
            const f = 1.0 + c3 * u * u * u + c1 * u * u; // easeOutBack (mild)
            return @min(1.02, 0.97 + 0.03 * f);
        }
    }
    return 1.0;
}

fn drawKey(app: *App, cr: *c.cairo_t, b: *app_mod.Button, idx: usize) void {
    const hover = idx == app.hover;
    const pres = idx == app.pressed;
    const kscale = keyScale(app, idx);
    var scaled = false;
    if (kscale != 1.0) {
        const cx = b.x + b.w / 2;
        const cy = b.y + b.h / 2;
        c.cairo_save(cr);
        c.cairo_translate(cr, cx, cy);
        c.cairo_scale(cr, kscale, kscale);
        c.cairo_translate(cr, -cx, -cy);
        scaled = true;
    }
    if (b.id == .bit) {
        const bit = b.id.bit;
        const enabled = bit < app.calc.prog_bits;
        const on = enabled and ((app.calc.prog_val >> @intCast(bit)) & 1) == 1;
        fillPanelBacking(app, cr, b.x, b.y, b.w, b.h, 3);
        if (on) {
            setRgb(cr, orange, 1.0);
        } else {
            setRgb(cr, app.pal.text, if (enabled) 0.16 else 0.05);
        }
        fillRounded(cr, b.x, b.y, b.w, b.h, 3);
        setRgb(cr, Rgb{ .r = 1, .g = 1, .b = 1 }, theme.A.key_outline);
        c.cairo_set_line_width(cr, 1.0);
        roundedPath(cr, b.x + 0.5, b.y + 0.5, b.w - 1, b.h - 1, 3);
        c.cairo_stroke(cr);
        if (hover) {
            setRgb(cr, app.pal.text, 0.38);
            c.cairo_set_line_width(cr, 1.5);
            roundedPath(cr, b.x + 1, b.y + 1, b.w - 2, b.h - 2, 3);
            c.cairo_stroke(cr);
        }
        if (scaled) c.cairo_restore(cr);
        return;
    }
    const radius = b.h * 0.30;

    // Fills: operators solid orange, functions lighter grey, digits dark grey.
    var fill_a: f64 = switch (b.kind) {
        .digit => 0.10,
        .func, .misc, .accent => 0.24,
        .op => 1.0,
        .traffic => 0.10,
        .disabled => 0.04,
    };
    if (hover) fill_a = @min(1.0, fill_a + 0.10);

    var fill = app.pal.text;
    if (b.kind == .op) fill = if (app.de_palette) app.pal.accent else orange;

    // Active-state inversion: the pending chain operator (§6.x) and the
    // toggled 2nd layer read as inverted keys (light fill, dark label).
    const is_pending = blk: {
        const p = app.calc.pendingOp() orelse break :blk false;
        if (b.id != .std) break :blk false;
        const k = b.id.std;
        break :blk k == .op and k.op == p;
    };
    const second_on = b.id == .sci and b.id.sci == .second and app.calc.second;
    const inverted = is_pending or second_on;
    if (inverted) {
        fill = app.pal.text;
        fill_a = 0.92;
    }

    fillPanelBacking(app, cr, b.x, b.y, b.w, b.h, radius);
    setRgb(cr, fill, fill_a);
    fillRounded(cr, b.x, b.y, b.w, b.h, radius);
    // Slight white outline around every button.
    setRgb(cr, Rgb{ .r = 1, .g = 1, .b = 1 }, theme.A.key_outline);
    c.cairo_set_line_width(cr, 1.0);
    roundedPath(cr, b.x + 0.5, b.y + 0.5, b.w - 1, b.h - 1, radius);
    c.cairo_stroke(cr);

    // Pressed: dark overlay so the key visibly depresses the instant the
    // button goes down (label also nudges down 1px below).
    if (pres) {
        setRgb(cr, Rgb{ .r = 0, .g = 0, .b = 0 }, 0.28);
        fillRounded(cr, b.x, b.y, b.w, b.h, radius);
    }
    // Hover: bright keyline around the key.
    if (hover) {
        setRgb(cr, app.pal.text, 0.38);
        c.cairo_set_line_width(cr, 1.5);
        roundedPath(cr, b.x + 1, b.y + 1, b.w - 2, b.h - 2, radius);
        c.cairo_stroke(cr);
    }

    // Label, shrunk to fit the key. Text metrics are cached on the button
    // (base-size width + fitted-size extents) so hover/press repaints —
    // the partial-damage hot path — don't re-measure with cairo.
    const bold = b.kind == .op;
    const base_size: f64 = switch (b.kind) {
        .digit => 24,
        .op => 24,
        else => 16,
    };
    if (b.tsize != base_size) {
        setFont(cr, base_size, bold);
        b.tw = textWidth(cr, b.label);
        b.tsize = base_size;
    }
    var size = base_size;
    const avail = b.w - 10;
    if (b.tw > avail and b.tw > 0) size = @max(9, base_size * avail / b.tw);
    if (b.ex_size != size) {
        var buf: [64]u8 = undefined;
        setFont(cr, size, bold);
        var te: c.cairo_text_extents_t = undefined;
        c.cairo_text_extents(cr, z(&buf, b.label), &te);
        b.ex_bx = te.x_bearing;
        b.ex_by = te.y_bearing;
        b.ex_w = te.width;
        b.ex_h = te.height;
        b.ex_size = size;
    }
    const yoff: f64 = if (pres) 1.0 else 0.0;
    const label_col = if (b.kind == .op or inverted) blk: {
        // Contrast-aware operator label: dark text on light fills (e.g. a
        // pale DE primary), white on saturated/dark fills.
        const lum = 0.2126 * fill.r + 0.7152 * fill.g + 0.0722 * fill.b;
        break :blk if (lum > 0.55) app.pal.panel else Rgb{ .r = 1, .g = 1, .b = 1 };
    } else app.pal.text;
    // Lucide SVG icons for icon-only keys (backspace, swap buttons).
    const key_svg: ?[]const u8 = switch (b.id) {
        .date_swap, .time_swap => icons.arrow_left_right,
        .conv => |a| if (a == .swap) icons.arrow_left_right else null,
        .std => |k| switch (k) {
            .backspace => icons.delete_icon,
            else => null,
        },
        else => null,
    };
    if (key_svg) |svg| {
        setRgb(cr, label_col, if (b.kind == .disabled) theme.A.disabled else theme.A.label);
        const isz = @min(22.0, @max(16.0, b.h * 0.48));
        icons.draw(cr, svg, b.x + b.w / 2, b.y + b.h / 2 + yoff, isz);
        if (scaled) c.cairo_restore(cr);
        return;
    }
    setRgb(cr, label_col, if (b.kind == .disabled) theme.A.disabled else theme.A.label);
    // Font state may have been changed by earlier text this frame; always
    // apply face+size before showing (cheap now faces are cached).
    setFont(cr, size, bold);
    var buf2: [64]u8 = undefined;
    c.cairo_move_to(cr, b.x + b.w / 2 - b.ex_bx - b.ex_w / 2, b.y + b.h / 2 - b.ex_by - b.ex_h / 2 + yoff);
    c.cairo_show_text(cr, z(&buf2, b.label));
    if (scaled) c.cairo_restore(cr);
}
