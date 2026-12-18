//! Horizon Calculator — GUI entry point.
//!
//! A CPU-only (cairo software rendering) Wayland calculator window, matching
//! the "Event Horizon" desktop style: rounded glass card, traffic lights,
//! value display, history sidebar and a full simple + advanced keypad.

const std = @import("std");
const wl = @import("platform");
const app_mod = @import("app.zig");
const draw = @import("draw.zig");
const persist = @import("persist");
const theme_mod = @import("theme");

const c = wl.c;
const App = app_mod.App;

extern fn inotify_init1(flags: c_int) c_int;
extern fn inotify_add_watch(fd: c_int, pathname: [*:0]const u8, mask: c_uint) c_int;
extern fn inotify_rm_watch(fd: c_int, wd: c_int) c_int;

/// Event-driven DE palette watcher: the main loop sleeps in poll() until
/// Wayland or the palette directory changes instead of waking every second.
const PaletteWatch = struct {
    fd: c_int = -1,
    wd: c_int = -1,
    exact: bool = false,
    dir: [1200]u8 = undefined,
    dir_len: usize = 0,

    const mask: c_uint = 0x00000004 | 0x00000008 | 0x00000040 | 0x00000080 | 0x00000100 | 0x00000200;

    fn addWatch(self: *PaletteWatch, dir: []const u8, exact: bool) bool {
        if (self.fd < 0 or dir.len == 0 or dir.len >= self.dir.len) return false;
        @memcpy(self.dir[0..dir.len], dir);
        self.dir[dir.len] = 0;
        const wd = inotify_add_watch(self.fd, @ptrCast(&self.dir[0]), mask);
        if (wd < 0) return false;
        if (self.wd >= 0 and self.wd != wd) _ = inotify_rm_watch(self.fd, self.wd);
        self.wd = wd;
        self.dir_len = dir.len;
        self.exact = exact;
        return true;
    }

    fn refresh(self: *PaletteWatch) void {
        var pbuf: [1200]u8 = undefined;
        const ppath = persist.dePalettePath(&pbuf) orelse return;
        const slash = std.mem.lastIndexOfScalar(u8, ppath, '/') orelse return;
        const dir = ppath[0..slash];
        if (self.exact and self.dir_len == dir.len and std.mem.eql(u8, self.dir[0..self.dir_len], dir)) return;
        if (self.addWatch(dir, true)) return;
        const pslash = std.mem.lastIndexOfScalar(u8, dir, '/') orelse return;
        const parent = dir[0..pslash];
        if (self.exact or self.dir_len != parent.len or !std.mem.eql(u8, self.dir[0..self.dir_len], parent)) {
            _ = self.addWatch(parent, false);
        }
    }

    fn init(self: *PaletteWatch) void {
        const fd = inotify_init1(0o4000 | 0o2000000); // IN_NONBLOCK | IN_CLOEXEC
        if (fd < 0) return;
        self.fd = fd;
        self.refresh();
    }

    fn drain(self: *PaletteWatch) bool {
        if (self.fd < 0) return false;
        var buf: [2048]u8 = undefined;
        var got = false;
        while (true) {
            const n = c.read(self.fd, &buf, buf.len);
            if (n <= 0) break;
            got = true;
        }
        if (!self.exact) self.refresh();
        return got;
    }
};

fn cbPointerMove(ctx: *anyopaque, x: f64, y: f64) void {
    const app: *App = @ptrCast(@alignCast(ctx));
    app.onPointerMove(x, y);
}

fn cbPointerButton(ctx: *anyopaque, button: u32, pressed: bool) void {
    const app: *App = @ptrCast(@alignCast(ctx));
    app.onPointerButton(button, pressed);
}

fn cbKey(ctx: *anyopaque, key: u32, pressed: bool, sym: u32, text: []const u8) void {
    const app: *App = @ptrCast(@alignCast(ctx));
    if (!pressed) {
        app.notesKeyRepeatStop(key);
        return;
    }
    // A new press supersedes any held repeat; only the newest repeatable
    // notes key gets a repeat timer below.
    app.cancelKeyRepeat();
    if (sym == c.XKB_KEY_F1) {
        app.toggleHelp();
        return;
    }
    if (app.help_open and sym == c.XKB_KEY_Escape) {
        app.toggleHelp();
        return;
    }
    if (app.wl.mods().ctrl) {
        if (sym == c.XKB_KEY_c or sym == @as(c.xkb_keysym_t, c.XKB_KEY_C)) {
            if (!app.calc.eng.err) app.wl.copyText(app.calc.eng.text());
            return;
        }
        if (sym == c.XKB_KEY_v or sym == @as(c.xkb_keysym_t, c.XKB_KEY_V)) {
            app.wl.requestPaste();
            return;
        }
        if (sym == c.XKB_KEY_h or sym == @as(c.xkb_keysym_t, c.XKB_KEY_H)) {
            app.toggleHistPop();
            return;
        }
        if (sym == c.XKB_KEY_m or sym == @as(c.xkb_keysym_t, c.XKB_KEY_M)) {
            if (app.wl.mods().shift) {
                _ = app.calc.pressSci(.mc);
            } else {
                app.feedSci(.mr);
            }
            app.relayout();
            return;
        }
        if (sym == c.XKB_KEY_z or sym == @as(c.xkb_keysym_t, c.XKB_KEY_Z)) {
            if (app.wl.mods().shift) {
                _ = app.calc.redo();
            } else {
                _ = app.calc.undo();
            }
            app.relayout();
            return;
        }
        if (sym == c.XKB_KEY_y or sym == @as(c.xkb_keysym_t, c.XKB_KEY_Y)) {
            _ = app.calc.redo();
            app.relayout();
            return;
        }
        if (sym >= c.XKB_KEY_1 and sym <= c.XKB_KEY_9) {
            const modes = [_]app_mod.Mode{ .simple, .advanced, .programmer, .convert, .notes, .date, .fin, .stats, .time };
            app.gotoMode(modes[@intCast(sym - c.XKB_KEY_1)]);
            return;
        }
    }
    const handled = app.onKey(sym, text);
    if (handled and sym != c.XKB_KEY_Escape) app.notesKeyRepeatStart(key, sym);
}

fn cbPaste(ctx: *anyopaque, text: []const u8) void {
    const app: *App = @ptrCast(@alignCast(ctx));
    app.handlePaste(text);
}

fn cbTextInput(ctx: *anyopaque, text: []const u8) void {
    const app: *App = @ptrCast(@alignCast(ctx));
    app.handleTextInput(text);
}

fn cbTextDelete(ctx: *anyopaque, before: u32, after: u32) void {
    const app: *App = @ptrCast(@alignCast(ctx));
    app.handleTextDelete(before, after);
}

fn cbPreedit(ctx: *anyopaque, text: []const u8) void {
    const app: *App = @ptrCast(@alignCast(ctx));
    app.handlePreedit(text);
}

fn cbResize(ctx: *anyopaque, w: i32, h: i32) void {
    const app: *App = @ptrCast(@alignCast(ctx));
    app.width = w;
    app.height = h;
    app.relayout();
}

fn cbRedraw(ctx: *anyopaque) void {
    const app: *App = @ptrCast(@alignCast(ctx));
    app.requestRedraw();
}

fn cbClose(ctx: *anyopaque) void {
    const app: *App = @ptrCast(@alignCast(ctx));
    app.quit = true;
}

fn nowNs() i64 {
    var ts: c.struct_timespec = undefined;
    _ = c.clock_gettime(c.CLOCK_MONOTONIC, &ts);
    return @as(i64, @intCast(ts.tv_sec)) * 1_000_000_000 + @as(i64, @intCast(ts.tv_nsec));
}

/// Redirect stderr to `horizon-calc.log` next to the executable so size /
/// configure / transition diagnostics are in one easy-to-find file.
/// Disable with HORIZON_CALC_LOG=0. Failure leaves stderr untouched.
fn redirectLog() void {
    if (c.getenv("HORIZON_CALC_LOG")) |v| {
        if (std.mem.eql(u8, std.mem.span(v), "0")) return;
    }
    var exe_buf: [1024]u8 = undefined;
    const exe_len = c.readlink("/proc/self/exe", &exe_buf, exe_buf.len);
    if (exe_len <= 0) return;
    const exe_path = exe_buf[0..@intCast(exe_len)];
    const dir = std.fs.path.dirname(exe_path) orelse return;
    var path_buf: [1200]u8 = undefined;
    const path_slice = std.fmt.bufPrint(&path_buf, "{s}/horizon-calc.log", .{dir}) catch return;
    path_buf[path_slice.len] = 0;
    const path: [*:0]const u8 = @ptrCast(&path_buf[0]);
    const fd = c.open(path, c.O_WRONLY | c.O_CREAT | c.O_TRUNC, @as(c_int, 0o644));
    if (fd < 0) return;
    _ = c.dup2(fd, 2);
    _ = c.close(fd);
}

pub fn main() !void {
    redirectLog();
    var cfg = persist.Config{};
    persist.loadConfig(&cfg);
    const win_state = persist.loadWindowState();
    var hist_log = persist.HistoryLog{};
    hist_log.open();
    defer hist_log.close();
    const wayland = try wl.Wayland.create(std.heap.page_allocator);
    defer wayland.destroy();

    const app = App.init(wayland);
    defer app.deinit();

    // Startup mode (§9): env override > last window state > config.
    // Default mode is Simple; HORIZON_CALC_MODE=advanced starts in Advanced.
    const start_mode: app_mod.Mode = blk: {
        if (c.getenv("HORIZON_CALC_MODE")) |v| {
            if (std.mem.eql(u8, std.mem.span(v), "advanced")) break :blk .advanced;
            if (std.mem.eql(u8, std.mem.span(v), "simple")) break :blk .simple;
            if (std.mem.eql(u8, std.mem.span(v), "date")) break :blk .date;
            if (std.mem.eql(u8, std.mem.span(v), "fin") or std.mem.eql(u8, std.mem.span(v), "finance")) break :blk .fin;
            if (std.mem.eql(u8, std.mem.span(v), "stats") or std.mem.eql(u8, std.mem.span(v), "statistics")) break :blk .stats;
            if (std.mem.eql(u8, std.mem.span(v), "time")) break :blk .time;
        }
        const m = win_state.mode orelse cfg.mode;
        break :blk switch (m) {
            .basic => .simple,
            .scientific => .advanced,
            .programmer => .programmer,
            .convert => .convert,
            .notes => .notes,
            .date => .date,
            .finance => .fin,
            .statistics => .stats,
            .time => .time,
        };
    };
    if (start_mode != .simple) {
        app.mode = start_mode;
        app.width = 840;
        app.height = 560;
        wayland.setPreferredSize(840, 560);
    } else {
        app.width = 376;
        app.height = 510;
        wayland.setPreferredSize(376, 510);
    }
    // Config (§9.1) + restored state (§9.2).
    app.calc.percent_apple = cfg.percent_apple;
    app.calc.eng.percent_apple = cfg.percent_apple;
    app.calc.eng.notation = cfg.notation;
    app.calc.eng.decimals = cfg.decimals;
    app.calc.eng.grouping = cfg.grouping;
    if (win_state.angle) |a| {
        app.calc.angle = a;
    } else {
        app.calc.angle = cfg.angle;
    }
    if (win_state.has_memory) app.calc.memory = win_state.memory;
    app.calc.hist_ctx = &hist_log;
    app.calc.hist_fn = persist.HistoryLog.sink;
    {
        // Restore recent history (§9.2: newest entries within 30 days).
        // The file is compacted at 500 lines, so a bounded buffer covers
        // it; loadHistoryJson copies entries out, then we free.
        if (std.heap.page_allocator.alloc(u8, 1 << 18)) |hbuf| {
            defer std.heap.page_allocator.free(hbuf);
            if (persist.readNamed("history.jsonl", hbuf)) |content| {
                app.calc.loadHistoryJson(content, persist.todayDays());
            }
        } else |_| {}
    }
    if (cfg.scheme == .light) app.pal = theme_mod.Palette.light();
    if (!cfg.use_shell_glass) {
        app.pal.plate = 1.0 - std.math.clamp(cfg.glass_level, 0.0, 1.0) * 0.4;
    }
    app.reduce_motion = cfg.reduce_motion;
    {
        // Notes live in config/notes.toml; migrate legacy state/notes.txt
        // once, and seed a starter set on first run.
        var notes_loaded = false;
        if (std.heap.page_allocator.alloc(u8, 1 << 18)) |toml_buf| {
            defer std.heap.page_allocator.free(toml_buf);
            if (persist.readConfigNamed("notes.toml", toml_buf)) |content| {
                if (persist.parseNotesToml(content, &app.notes_buf)) |len| {
                    app.notes_len = len;
                }
                notes_loaded = true;
            }
        } else |_| {}
        if (!notes_loaded) {
            if (persist.readNamed("notes.txt", &app.notes_buf)) |content| {
                app.notes_len = content.len;
                notes_loaded = true;
                app.saveNotes();
            }
        }
        if (!notes_loaded) {
            app.seedDefaultNotes();
            app.saveNotes();
        }
        app.notes_caret = app.notes_len;
        app.notesCaretBlinkReset();
    }
    {
        var vbuf: [8192]u8 = undefined;
        if (persist.readNamed("variables.json", &vbuf)) |content| {
            app.calc.loadVariablesJson(content);
        }
    }
    {
        // Financial registers (M11): config periods/yr as default, then
        // the saved finance.json overrides if present.
        app.fin_per_index = app_mod.calc.finance.perYearIndex(cfg.payments_per_year);
        var fbuf: [8192]u8 = undefined;
        if (persist.readNamed("finance.json", &fbuf)) |content| {
            app.finLoadJson(content);
        }
    }
    {
        var sbuf: [8192]u8 = undefined;
        if (persist.readNamed("stats.json", &sbuf)) |content| {
            app.statsLoadJson(content);
        }
    }
    {
        // Locale (§8.10): decimal comma for common European locales, from
        // config or LC_ALL/LC_NUMERIC/LANG when locale = "system".
        const loc_env = c.getenv("LC_ALL") orelse c.getenv("LC_NUMERIC") orelse c.getenv("LANG");
        const loc_slice: []const u8 = if (loc_env) |e| std.mem.span(e) else "C";
        const eff_locale: []const u8 = if (std.mem.eql(u8, cfg.locale, "system")) loc_slice else cfg.locale;
        const comma_locales = [_][]const u8{ "de", "fr", "it", "es", "pt", "nl", "ru" };
        var dec_comma = false;
        if (eff_locale.len >= 2) {
            for (comma_locales) |p| {
                if (std.mem.eql(u8, eff_locale[0..2], p)) dec_comma = true;
            }
        }
        if (dec_comma) {
            app.calc.decimal_comma = true;
            app.calc.eng.dec_sep = ',';
            app.calc.eng.grp_sep = '.';
        }
        // System scheme: portal lookup first (color-scheme 2 = light),
        // GTK_THEME hint as fallback; reduced-motion via GNOME portal key.
        if (cfg.scheme == .system) {
            var pbuf: [512]u8 = undefined;
            var use_light = false;
            var portal_ok = false;
            if (persist.portalRead("org.freedesktop.appearance", "color-scheme", &pbuf)) |out| {
                portal_ok = true;
                use_light = std.mem.indexOf(u8, out, "uint32 2") != null;
            }
            if (!portal_ok) {
                if (c.getenv("GTK_THEME")) |g| {
                    use_light = std.mem.indexOf(u8, std.mem.span(g), "light") != null;
                }
            }
            if (use_light) app.pal = theme_mod.Palette.light();
            if (!app.reduce_motion) {
                var mbuf: [512]u8 = undefined;
                if (persist.portalRead("org.gnome.desktop.interface", "enable-animations", &mbuf)) |mout| {
                    if (std.mem.indexOf(u8, mout, "false") != null) app.reduce_motion = true;
                }
            }
        }
        // Shell glass slider integration point: env override (§9.1's
        // use_shell_glass_level follow-the-slider behaviour, standalone).
        if (cfg.use_shell_glass) {
            if (c.getenv("HORIZON_GLASS_LEVEL")) |g| {
                if (std.fmt.parseFloat(f64, std.mem.span(g))) |gl| {
                    app.pal.plate = 1.0 - std.math.clamp(gl, 0.0, 1.0) * 0.4;
                } else |_| {}
            }
        }
        if (c.getenv("HORIZON_REDUCED_MOTION")) |r| {
            if (std.mem.eql(u8, std.mem.span(r), "1")) app.reduce_motion = true;
        }
    }
    // DE color engine: snapshot the config-applied palette as the base,
    // then overlay the matugen-generated file when present (§9-adjacent).
    app.base_pal = app.pal;
    app.pollMatugenPalette();
    var palette_watch = PaletteWatch{};
    palette_watch.init();
    app.rates_date = persist.loadRates(&app.rates, &app.rates_date_buf);
    if (cfg.update_rates and cfg.rates_source.len > 0) {
        _ = persist.refreshRates(cfg.rates_source, &app.rates, &app.rates_date_buf);
        app.rates_date = persist.loadRates(&app.rates, &app.rates_date_buf);
    }
    app.relayout();

    wayland.setCallbacks(.{
        .ctx = app,
        .pointer_move = cbPointerMove,
        .pointer_button = cbPointerButton,
        .key = cbKey,
        .paste = cbPaste,
        .text_input = cbTextInput,
        .text_delete = cbTextDelete,
        .preedit = cbPreedit,
        .resize = cbResize,
        .redraw = cbRedraw,
        .close = cbClose,
    });
    if (start_mode != .simple) {
        wayland.createWindow("Calculator", "horizon-calculator", 840, 560);
        wayland.setFixedSize(840, 560);
    } else {
        wayland.createWindow("Calculator", "horizon-calculator", 376, 510);
        // Fixed-size floating window (300px content + 76px mode rail).
        wayland.setFixedSize(376, 510);
    }

    var fds = [_]c.struct_pollfd{
        .{ .fd = wayland.getFd(), .events = c.POLLIN, .revents = 0 },
        .{ .fd = palette_watch.fd, .events = c.POLLIN, .revents = 0 },
    };
    const poll_nfds: c_ulong = if (palette_watch.fd >= 0) 2 else 1;
    // Demo/self-test: HORIZON_CALC_DEMO=1 auto-toggles the mode once shortly
    // after startup (exercises the transition without any input devices).
    const demo = c.getenv("HORIZON_CALC_DEMO") != null;
    var demo_done = false;
    var demo2_done = false;
    var demo_hover = false;
    var demo_swap = false;
    const demo_t0 = if (demo) App.nowMs() else 0;
    const perf_on = c.getenv("HORIZON_CALC_PERF") != null;
    var perf_sum: i64 = 0;
    var perf_max: i64 = 0;
    var perf_frames: u64 = 0;

    while (!app.quit) {
        // Drain pending events before reading. A dispatch error (-1) means
        // the connection is dead: quit instead of spinning forever. The spin
        // cap guards against a wedged queue starving the animation tick.
        var spins: usize = 0;
        var dispatch_err = false;
        var prepared = wayland.prepareRead();
        while (!prepared) {
            if (wayland.dispatchPendingRaw() < 0) {
                dispatch_err = true;
                break;
            }
            spins += 1;
            if (spins > 10000) break;
            prepared = wayland.prepareRead();
        }
        if (dispatch_err) {
            std.debug.print("[horizon-calc] dispatch error, exiting loop\n", .{});
            break;
        }
        wayland.flush();
        const busy = app.anim.active or app.pressAnimActive() or app.releaseAnimActive() or app.notesAnimActive() or demo_hover or (demo and (!demo_done or !demo2_done));
        // With the inotify palette watch active the loop can sleep
        // indefinitely while idle (0% CPU); otherwise fall back to 1s.
        var timeout: i32 = if (busy) 16 else if (palette_watch.fd >= 0) -1 else 1000;
        if (!busy) {
            if (app.nextInputTimerInMs()) |due| {
                const wait: i32 = @intCast(@min(@max(due, 1), 60_000));
                if (timeout < 0 or wait < timeout) timeout = wait;
            }
        }
        _ = c.poll(&fds, poll_nfds, timeout);
        if (prepared and (fds[0].revents & c.POLLIN) != 0) {
            wayland.readEvents();
            while (wayland.dispatchPendingRaw() > 0) {}
        } else if (prepared) {
            // Poll timed out: release the reader lock from prepareRead, or
            // every later prepare/flush wedges on the display mutex.
            wayland.cancelRead();
        }
        if (palette_watch.fd >= 0 and (fds[1].revents & c.POLLIN) != 0) {
            _ = palette_watch.drain();
            app.pollMatugenPalette();
        }
        // Advance the mode-switch animation (also drives the demo toggle).
        app.tickAnim();
        app.tickNotesDrawer();
        app.tickKeyRepeat();
        app.tickNotesCaretBlink();
        if (app.pressAnimActive() or app.releaseAnimActive()) app.requestRedraw();
        if (palette_watch.fd < 0 and App.nowMs() - app.matugen_last_check >= 1000) {
            app.matugen_last_check = App.nowMs();
            app.pollMatugenPalette();
        }
        hist_log.mode_name = switch (app.mode) {
            .simple => "basic",
            .advanced => "scientific",
            .programmer => "programmer",
            .convert => "convert",
            .notes => "notes",
            .date => "date",
            .fin => "finance",
            .stats => "statistics",
            .time => "time",
        };
        hist_log.angle_name = @tagName(app.calc.angle);
        if (wayland.paste_pending) {
            wayland.paste_pending = false;
            wayland.fulfillPaste();
        }
        if (demo and !demo_done and App.nowMs() - demo_t0 > 800) {
            app.toggleMode();
            demo_done = true;
        }
        if (demo and !demo2_done and App.nowMs() - demo_t0 > 1600) {
            // Exercise Advanced expression entry + live preview.
            app.calc.exprSet("(27/3)^2");
            app.relayout();
            demo2_done = true;
        }
        if (demo and demo2_done) {
            // Exercise hover repaints (internal state only): alternate the
            // hovered button each frame so partial-damage frames are timed.
            demo_hover = true;
            demo_swap = !demo_swap;
            var bi: usize = 0;
            while (bi < app.button_count) : (bi += 1) {
                const want_id: app_mod.Id = if (demo_swap)
                    .{ .std = .{ .digit = 5 } }
                else
                    .{ .std = .{ .op = .add } };
                if (std.meta.eql(app.buttons[bi].id, want_id)) {
                    const b = app.buttons[bi];
                    app.onPointerMove(b.x + b.w / 2, b.y + b.h / 2);
                    break;
                }
            }
        }
        if (app.needs_redraw) {
            app.needs_redraw = false;
            if (wayland.beginFrame()) |b| {
                const ft0 = nowNs();
                const full = !b.painted or app.full_dirty;
                if (full) {
                    // Clear first: the glass plate is translucent, so painting
                    // over a retained buffer without clearing ghosts the
                    // previous frame through at (1 - plate_alpha).
                    c.cairo_set_operator(b.cr.?, c.CAIRO_OPERATOR_CLEAR);
                    c.cairo_paint(b.cr.?);
                    c.cairo_set_operator(b.cr.?, c.CAIRO_OPERATOR_OVER);
                    draw.draw(app, b.cr.?);
                    wayland.endFrame(b);
                } else if (app.dirty_count > 0 or b.damage_count > 0) {
                    // Partial repaint: clip to this buffer's damage history
                    // plus the app's fresh damage, redraw the scene per
                    // rect (cairo clips rasterization to each rect).
                    var clip_rects: [24]wl.PixRect = undefined;
                    var clip_n: usize = 0;
                    for (b.damage_history[0..b.damage_count]) |r| {
                        clip_rects[clip_n] = r;
                        clip_n += 1;
                    }
                    var new_rects: [16]wl.PixRect = undefined;
                    for (app.dirty[0..app.dirty_count], 0..) |d, di| {
                        const r = wl.PixRect{
                            .x = @intFromFloat(@floor(d.x)),
                            .y = @intFromFloat(@floor(d.y)),
                            .w = @intFromFloat(@ceil(d.w)),
                            .h = @intFromFloat(@ceil(d.h)),
                        };
                        new_rects[di] = r;
                        clip_rects[clip_n] = r;
                        clip_n += 1;
                    }
                    // One draw pass with a union clip; sections outside the
                    // damage bbox are skipped by clipHit checks in draw.zig.
                    var bx0: i32 = clip_rects[0].x;
                    var by0: i32 = clip_rects[0].y;
                    var bx1: i32 = clip_rects[0].x + clip_rects[0].w;
                    var by1: i32 = clip_rects[0].y + clip_rects[0].h;
                    for (clip_rects[0..clip_n]) |r| {
                        if (r.w <= 0 or r.h <= 0) continue;
                        bx0 = @min(bx0, r.x);
                        by0 = @min(by0, r.y);
                        bx1 = @max(bx1, r.x + r.w);
                        by1 = @max(by1, r.y + r.h);
                    }
                    app.clip_active = true;
                    app.clip_x0 = @floatFromInt(bx0);
                    app.clip_y0 = @floatFromInt(by0);
                    app.clip_x1 = @floatFromInt(bx1);
                    app.clip_y1 = @floatFromInt(by1);
                    c.cairo_save(b.cr.?);
                    c.cairo_new_path(b.cr.?);
                    for (clip_rects[0..clip_n]) |r| {
                        if (r.w <= 0 or r.h <= 0) continue;
                        c.cairo_rectangle(b.cr.?, @floatFromInt(r.x), @floatFromInt(r.y), @floatFromInt(r.w), @floatFromInt(r.h));
                    }
                    c.cairo_clip(b.cr.?);
                    // Reset damaged rects to transparent first (retained
                    // buffers + translucent fills would otherwise accumulate
                    // and ghost previous frames through).
                    c.cairo_set_operator(b.cr.?, c.CAIRO_OPERATOR_CLEAR);
                    c.cairo_paint(b.cr.?);
                    c.cairo_set_operator(b.cr.?, c.CAIRO_OPERATOR_OVER);
                    draw.draw(app, b.cr.?);
                    c.cairo_restore(b.cr.?);
                    app.clip_active = false;
                    wayland.endFrameDamage(b, new_rects[0..app.dirty_count]);
                } else {
                    wayland.cancelFrame(b);
                }
                app.clearDirty();
                const dt = nowNs() - ft0;
                perf_sum += dt;
                if (dt > perf_max) perf_max = dt;
                perf_frames += 1;
                if (perf_on and perf_frames % 120 == 0) {
                    std.debug.print("[perf] frames={d} avg={d}us max={d}us\n", .{
                        perf_frames,
                        @divTrunc(@divTrunc(perf_sum, @as(i64, @intCast(perf_frames))), 1000),
                        @divTrunc(perf_max, 1000),
                    });
                    perf_sum = 0;
                    perf_max = 0;
                    perf_frames = 0;
                }
            }
        }
    }
    persist.saveWindowState(switch (app.mode) {
        .simple => .basic,
        .advanced => .scientific,
        .programmer => .programmer,
        .convert => .convert,
        .notes => .notes,
        .date => .date,
        .fin => .finance,
        .stats => .statistics,
        .time => .time,
    }, app.width, app.height, app.calc.angle);
    persist.saveMemory(app.calc.memory);
    {
        var vbuf: [4096]u8 = undefined;
        persist.writeNamedAtomic("variables.json", app.calc.variablesJson(&vbuf));
    }
    {
        var fbuf: [4096]u8 = undefined;
        persist.writeNamedAtomic("finance.json", app.finSaveJson(&fbuf));
    }
    {
        var sbuf: [4096]u8 = undefined;
        persist.writeNamedAtomic("stats.json", app.statsSaveJson(&sbuf));
    }
}
