//! Wayland + cairo platform layer for the calculator.
//!
//! Owns the connection, one xdg toplevel window, two SHM buffers (CPU
//! software rendering via cairo — no GPU/GL), the seat (pointer + keyboard +
//! xkbcommon) and fractional-scale handling. The UI layer only sees logical
//! window coordinates.

const std = @import("std");

pub const c = @import("c");

pub const Callbacks = struct {
    ctx: *anyopaque,
    pointer_move: *const fn (*anyopaque, f64, f64) void,
    pointer_button: *const fn (*anyopaque, u32, bool) void,
    key: *const fn (*anyopaque, u32, bool, u32, []const u8) void,
    paste: *const fn (*anyopaque, []const u8) void,
    text_input: *const fn (*anyopaque, []const u8) void,
    text_delete: *const fn (*anyopaque, u32, u32) void,
    preedit: *const fn (*anyopaque, []const u8) void,
    resize: *const fn (*anyopaque, i32, i32) void,
    redraw: *const fn (*anyopaque) void,
    close: *const fn (*anyopaque) void,
};

pub const PixRect = struct { x: i32 = 0, y: i32 = 0, w: i32 = 0, h: i32 = 0 };

pub const Buffer = struct {
    wl_buffer: ?*c.wl_buffer = null,
    surface: ?*c.cairo_surface_t = null,
    cr: ?*c.cairo_t = null,
    data: []u8 = &.{},
    busy: bool = false,
    index: u32 = 0,
    /// True once this buffer holds a complete frame (retained between
    /// frames, so partial repaints only need the damaged rects).
    painted: bool = false,
    /// Logical rects drawn into this buffer since its last full repaint;
    /// replayed (clipped) when the buffer is reused for a partial frame.
    damage_history: [8]PixRect = undefined,
    damage_count: usize = 0,
};

const window_corner_radius: f64 = 26.0;
const blur_radius: i32 = 26;
/// tessel_blur_manager_v1 radius: protocol maximum (0..40 logical px).
const blur_radius_px: u32 = 40;

/// ext-background-effect-v1 state for the main surface (M4 glass).
const BlurState = struct {
    effect: ?*c.ext_background_effect_surface_v1 = null,
    /// Optional tessel_blur_surface_v1: per-surface blur strength on tessel-wc.
    radius_surf: ?*c.tessel_blur_surface_v1 = null,
    w: i32 = 0,
    h: i32 = 0,
    rounded: bool = false,
};

const DataOffer = struct {
    owner: *Wayland,
    offer: *c.wl_data_offer,
    has_text: bool = false,

    fn destroy(self: *DataOffer) void {
        c.wl_data_offer_destroy(self.offer);
        self.owner.allocator.destroy(self);
    }
};

pub const Wayland = struct {
    allocator: std.mem.Allocator,
    display: ?*c.wl_display = null,
    registry: ?*c.wl_registry = null,
    compositor: ?*c.wl_compositor = null,
    shm: ?*c.wl_shm = null,
    seat: ?*c.wl_seat = null,
    data_mgr: ?*c.wl_data_device_manager = null,
    data_device: ?*c.wl_data_device = null,
    data_source: ?*c.wl_data_source = null,
    selection_offer: ?*DataOffer = null,
    clipboard_text: std.ArrayList(u8) = .empty,
    paste_pending: bool = false,
    text_input_mgr: ?*c.zwp_text_input_manager_v3 = null,
    text_input: ?*c.zwp_text_input_v3 = null,
    text_input_wanted: bool = false,
    text_input_focused: bool = false,
    xdg_wm: ?*c.xdg_wm_base = null,
    deco_mgr: ?*c.zxdg_decoration_manager_v1 = null,
    main_deco: ?*c.zxdg_toplevel_decoration_v1 = null,
    viewporter_mgr: ?*c.wp_viewporter = null,
    frac_mgr: ?*c.wp_fractional_scale_manager_v1 = null,
    bg_effect_mgr: ?*c.ext_background_effect_manager_v1 = null,
    tessel_blur_mgr: ?*c.tessel_blur_manager_v1 = null,
    main_blur: BlurState = .{},

    surface: ?*c.wl_surface = null,
    xdg_surface: ?*c.xdg_surface = null,
    toplevel: ?*c.xdg_toplevel = null,
    viewport: ?*c.wp_viewport = null,
    frac_handle: ?*c.wp_fractional_scale_v1 = null,

    pointer: ?*c.wl_pointer = null,
    keyboard: ?*c.wl_keyboard = null,
    pointer_serial: u32 = 0,
    keyboard_focused: bool = false,
    /// wl_keyboard.repeat_info (rate keys/sec, delay ms). Rate 0 disables
    /// repeat per the Wayland protocol; these are only defaults until the
    /// compositor sends repeat_info.
    repeat_rate: i32 = 25,
    repeat_delay_ms: i32 = 600,
    cursor_theme: ?*c.wl_cursor_theme = null,
    cursor_surface: ?*c.wl_surface = null,
    cursor_name: []const u8 = "",

    xkb_ctx: ?*c.xkb_context = null,
    xkb_keymap: ?*c.xkb_keymap = null,
    xkb_state: ?*c.xkb_state = null,

    configured: bool = false,
    maximized: bool = false,
    fullscreen: bool = false,
    /// Fixed client size (all modes are fixed-size floating windows). While
    /// zero the window may animate between mode dimensions.
    fixed_w: i32 = 0,
    fixed_h: i32 = 0,
    width: i32 = 376,
    height: i32 = 510,
    scale: f64 = 1.0,

    // Mode-switch animation: while true, compositor configures are recorded
    // (reported_w/h) but do not resize buffers — the animation drives size.
    animating: bool = false,
    reported_w: i32 = 0,
    reported_h: i32 = 0,
    dest_w: i32 = 0,
    dest_h: i32 = 0,

    buffers: [2]Buffer = .{ .{}, .{} },
    buf_px_w: i32 = 0,
    buf_px_h: i32 = 0,

    cb: ?Callbacks = null,

    pub fn create(allocator: std.mem.Allocator) !*Wayland {
        const self = try allocator.create(Wayland);
        self.* = .{ .allocator = allocator };
        errdefer allocator.destroy(self);

        self.display = c.wl_display_connect(null);
        if (self.display == null) return error.WaylandConnectFailed;
        self.registry = c.wl_display_get_registry(self.display);
        if (self.registry == null) return error.WaylandRegistryFailed;
        _ = c.wl_registry_add_listener(self.registry, &registry_listener, self);
        _ = c.wl_display_roundtrip(self.display);
        _ = c.wl_display_roundtrip(self.display);
        if (self.compositor == null or self.shm == null or self.xdg_wm == null)
            return error.WaylandMissingGlobals;
        self.ensureDataDevice();

        self.xkb_ctx = c.xkb_context_new(c.XKB_CONTEXT_NO_FLAGS);
        return self;
    }

    pub fn destroy(self: *Wayland) void {
        if (self.pointer) |p| c.wl_pointer_destroy(p);
        if (self.keyboard) |k| c.wl_keyboard_destroy(k);
        self.destroyBuffers();
        if (self.frac_handle) |f| c.wp_fractional_scale_v1_destroy(f);
        if (self.viewport) |v| c.wp_viewport_destroy(v);
        blurDestroyState(&self.main_blur);
        if (self.main_deco) |d| c.zxdg_toplevel_decoration_v1_destroy(d);
        if (self.toplevel) |t| c.xdg_toplevel_destroy(t);
        if (self.xdg_surface) |x| c.xdg_surface_destroy(x);
        if (self.surface) |s| c.wl_surface_destroy(s);
        if (self.xkb_state) |s| c.xkb_state_unref(s);
        if (self.xkb_keymap) |k| c.xkb_keymap_unref(k);
        if (self.xkb_ctx) |x| c.xkb_context_unref(x);
        if (self.text_input) |ti| c.zwp_text_input_v3_destroy(ti);
        if (self.text_input_mgr) |m| c.zwp_text_input_manager_v3_destroy(m);
        if (self.seat) |s| c.wl_seat_destroy(s);
        if (self.xdg_wm) |x| c.xdg_wm_base_destroy(x);
        if (self.shm) |s| c.wl_shm_destroy(s);
        if (self.compositor) |co| c.wl_compositor_destroy(co);
        if (self.selection_offer) |o| o.destroy();
        if (self.data_source) |s| c.wl_data_source_destroy(s);
        if (self.data_device) |d| c.wl_data_device_destroy(d);
        self.clipboard_text.deinit(self.allocator);
        if (self.registry) |r| c.wl_registry_destroy(r);
        if (self.cursor_theme) |t| c.wl_cursor_theme_destroy(t);
        if (self.cursor_surface) |s| c.wl_surface_destroy(s);
        if (self.display) |d| c.wl_display_disconnect(d);
        self.allocator.destroy(self);
    }

    pub fn setCallbacks(self: *Wayland, cb: Callbacks) void {
        self.cb = cb;
    }

    pub fn createWindow(self: *Wayland, title: [:0]const u8, app_id: [:0]const u8, min_w: i32, min_h: i32) void {
        self.surface = c.wl_compositor_create_surface(self.compositor);
        self.xdg_surface = c.xdg_wm_base_get_xdg_surface(self.xdg_wm, self.surface);
        _ = c.xdg_surface_add_listener(self.xdg_surface, &xdg_surface_listener, self);
        self.toplevel = c.xdg_surface_get_toplevel(self.xdg_surface);
        _ = c.xdg_toplevel_add_listener(self.toplevel, &toplevel_listener, self);
        c.xdg_toplevel_set_title(self.toplevel, title.ptr);
        c.xdg_toplevel_set_app_id(self.toplevel, app_id.ptr);
        // Fixed size from map time: WMs treat fixed-size toplevels as
        // non-resizable floating windows/dialogs, and cannot tile them.
        c.xdg_toplevel_set_min_size(self.toplevel, min_w, min_h);
        c.xdg_toplevel_set_max_size(self.toplevel, min_w, min_h);
        self.fixed_w = min_w;
        self.fixed_h = min_h;
        if (self.deco_mgr) |mgr| {
            const deco = c.zxdg_decoration_manager_v1_get_toplevel_decoration(mgr, self.toplevel);
            c.zxdg_toplevel_decoration_v1_set_mode(deco, c.ZXDG_TOPLEVEL_DECORATION_V1_MODE_CLIENT_SIDE);
            self.main_deco = deco;
        }
        if (self.viewporter_mgr) |vm| {
            self.viewport = c.wp_viewporter_get_viewport(vm, self.surface);
        }
        if (self.frac_mgr) |fm| {
            self.frac_handle = c.wp_fractional_scale_manager_v1_get_fractional_scale(fm, self.surface);
            _ = c.wp_fractional_scale_v1_add_listener(self.frac_handle, &frac_listener, self);
        }
        if (self.surface) |s| self.blurAttach(&self.main_blur, s);
        c.wl_surface_commit(self.surface);
    }

    /// Recreate the toplevel at a new size. Some compositors (including
    /// tiling ones) ignore min-size/viewport resize on a mapped window but
    /// honor the size at map time, so a mode switch remaps instead.
    pub fn recreateWindow(self: *Wayland, title: [:0]const u8, app_id: [:0]const u8, w: i32, h: i32, fixed: bool) void {
        std.debug.print("[horizon-calc] recreateWindow {d}x{d} fixed={}\n", .{ w, h, fixed });
        self.destroyBuffers();
        if (self.frac_handle) |f| {
            c.wp_fractional_scale_v1_destroy(f);
            self.frac_handle = null;
        }
        if (self.viewport) |v| {
            c.wp_viewport_destroy(v);
            self.viewport = null;
        }
        blurDestroyState(&self.main_blur);
        // Decoration must be destroyed before its toplevel (protocol error
        // "xdg_toplevel destroyed before xdg_toplevel_decoration" otherwise).
        if (self.main_deco) |d| {
            c.zxdg_toplevel_decoration_v1_destroy(d);
            self.main_deco = null;
        }
        if (self.toplevel) |t| {
            c.xdg_toplevel_destroy(t);
            self.toplevel = null;
        }
        if (self.xdg_surface) |x| {
            c.xdg_surface_destroy(x);
            self.xdg_surface = null;
        }
        if (self.surface) |s| {
            c.wl_surface_destroy(s);
            self.surface = null;
        }
        self.configured = false;
        self.width = w;
        self.height = h;
        self.createWindow(title, app_id, w, h);
        std.debug.print("[horizon-calc] recreateWindow created, awaiting configure\n", .{});
        if (fixed) self.setFixedSize(w, h);
    }

    fn blurAttach(self: *Wayland, st: *BlurState, surf: *c.wl_surface) void {
        if (st.effect) |e| c.ext_background_effect_surface_v1_destroy(e);
        st.effect = null;
        if (self.bg_effect_mgr) |mgr| {
            st.effect = c.ext_background_effect_manager_v1_get_background_effect(mgr, surf);
        }
        if (st.radius_surf) |r| c.tessel_blur_surface_v1_destroy(r);
        st.radius_surf = null;
        if (self.tessel_blur_mgr) |mgr| {
            if (c.tessel_blur_manager_v1_get_surface(mgr, surf)) |rs| {
                st.radius_surf = rs;
                c.tessel_blur_surface_v1_set_radius(rs, blur_radius_px);
            }
        }
        st.w = 0;
        st.h = 0;
        st.rounded = false;
    }

    fn blurDestroyState(st: *BlurState) void {
        if (st.effect) |e| c.ext_background_effect_surface_v1_destroy(e);
        if (st.radius_surf) |r| c.tessel_blur_surface_v1_destroy(r);
        st.* = .{};
    }

    /// Full-window rounded blur + input region (surface-local logical
    /// units; the main surface is viewported). No-op early-out when the
    /// size/rounding state is unchanged (animation frames stay cheap).
    fn blurSetFull(self: *Wayland, st: *BlurState, surf: ?*c.wl_surface, w: i32, h: i32, rounded: bool) void {
        if (w <= 0 or h <= 0) return;
        if (st.w == w and st.h == h and st.rounded == rounded) return;
        st.w = w;
        st.h = h;
        st.rounded = rounded;
        const comp = self.compositor orelse return;
        if (st.radius_surf) |rs| c.tessel_blur_surface_v1_set_radius(rs, blur_radius_px);
        if (st.effect) |e| {
            const region = c.wl_compositor_create_region(comp) orelse return;
            defer c.wl_region_destroy(region);
            if (rounded) {
                addRoundedRectToRegion(region, 0, 0, w, h, blur_radius);
            } else {
                c.wl_region_add(region, 0, 0, w, h);
            }
            c.ext_background_effect_surface_v1_set_blur_region(e, region);
        }
        if (surf) |sf| {
            if (rounded) {
                const input = c.wl_compositor_create_region(comp) orelse return;
                defer c.wl_region_destroy(input);
                addRoundedRectToRegion(input, 0, 0, w, h, blur_radius);
                c.wl_surface_set_input_region(sf, input);
            } else {
                c.wl_surface_set_input_region(sf, null);
            }
        }
    }

    fn ensureDataDevice(self: *Wayland) void {
        const mgr = self.data_mgr orelse return;
        const seat = self.seat orelse return;
        if (self.data_device != null) return;
        self.data_device = c.wl_data_device_manager_get_data_device(mgr, seat);
        _ = c.wl_data_device_add_listener(self.data_device, &device_listener, self);
    }

    pub const Mods = struct { ctrl: bool = false, alt: bool = false, shift: bool = false, super: bool = false };

    pub fn keyboardFocused(self: *const Wayland) bool {
        return self.keyboard_focused;
    }

    pub fn repeatRate(self: *const Wayland) i32 {
        return self.repeat_rate;
    }

    pub fn repeatDelay(self: *const Wayland) i32 {
        return self.repeat_delay_ms;
    }

    pub const KeyInfo = struct { sym: u32, len: usize };

    /// Translate a raw Wayland keycode through the current xkb state. Used
    /// both for initial key events and for client-side key repeat, so a
    /// modifier change while a key is held produces the right symbol.
    pub fn translateKey(self: *const Wayland, key: u32, utf8: *[64]u8) KeyInfo {
        var sym: c.xkb_keysym_t = c.XKB_KEY_NoSymbol;
        var len: usize = 0;
        if (self.xkb_state) |st| {
            const kc: c.xkb_keycode_t = key + 8;
            sym = c.xkb_state_key_get_one_sym(st, kc);
            const n = c.xkb_state_key_get_utf8(st, kc, utf8, utf8.len);
            if (n > 0) len = @min(@as(usize, @intCast(n)), utf8.len);
        }
        return .{ .sym = @intCast(sym), .len = len };
    }

    pub fn mods(self: *Wayland) Mods {
        const st = self.xkb_state orelse return .{};
        return .{
            .ctrl = c.xkb_state_mod_name_is_active(st, "Control", c.XKB_STATE_MODS_EFFECTIVE) > 0,
            .alt = c.xkb_state_mod_name_is_active(st, "Alt", c.XKB_STATE_MODS_EFFECTIVE) > 0,
            .shift = c.xkb_state_mod_name_is_active(st, "Shift", c.XKB_STATE_MODS_EFFECTIVE) > 0,
            .super = c.xkb_state_mod_name_is_active(st, "Super", c.XKB_STATE_MODS_EFFECTIVE) > 0,
        };
    }

    /// Copy text to the Wayland selection (§6.5). Serial from the latest
    /// input event (keyboard/pointer) satisfies set_selection.
    pub fn copyText(self: *Wayland, text: []const u8) void {
        const mgr = self.data_mgr orelse return;
        const dev = self.data_device orelse return;
        self.clipboard_text.clearRetainingCapacity();
        self.clipboard_text.appendSlice(self.allocator, text) catch return;
        if (self.data_source) |s| c.wl_data_source_destroy(s);
        self.data_source = c.wl_data_device_manager_create_data_source(mgr);
        const src = self.data_source orelse return;
        _ = c.wl_data_source_add_listener(src, &source_listener, self);
        c.wl_data_source_offer(src, "text/plain;charset=utf-8");
        c.wl_data_device_set_selection(dev, src, self.pointer_serial);
    }

    /// Ask for the current selection contents; fulfilled in the main loop
    /// (outside event dispatch) via fulfillPaste().
    pub fn requestPaste(self: *Wayland) void {
        const o = self.selection_offer orelse return;
        if (!o.has_text) return;
        self.paste_pending = true;
    }

    pub fn fulfillPaste(self: *Wayland) void {
        const o = self.selection_offer orelse return;
        if (!o.has_text) return;
        c.wl_data_offer_accept(o.offer, self.pointer_serial, "text/plain;charset=utf-8");
        const fd = c.memfd_create("horizon-paste", 0);
        if (fd < 0) return;
        defer _ = c.close(fd);
        c.wl_data_offer_receive(o.offer, "text/plain;charset=utf-8", fd);
        _ = c.wl_display_roundtrip(self.display);
        _ = c.lseek(fd, 0, 0);
        var buf: [4096]u8 = undefined;
        var total: usize = 0;
        while (total < buf.len) {
            const n = c.read(fd, &buf[total], buf.len - total);
            if (n <= 0) break;
            total += @intCast(n);
        }
        if (total == 0) return;
        if (self.cb) |cb| cb.paste(cb.ctx, buf[0..total]);
    }

    fn ensureTextInput(self: *Wayland) void {
        const mgr = self.text_input_mgr orelse return;
        const seat = self.seat orelse return;
        if (self.text_input != null) return;
        self.text_input = c.zwp_text_input_manager_v3_get_text_input(mgr, seat);
        _ = c.zwp_text_input_v3_add_listener(self.text_input, &text_input_listener, self);
    }

    fn textInputEnable(self: *Wayland) void {
        self.text_input_focused = true;
        if (!self.text_input_wanted) return;
        self.ensureTextInput();
        if (self.text_input) |ti| {
            c.zwp_text_input_v3_enable(ti);
            // text-input-v3 state changes take effect on commit.
            c.zwp_text_input_v3_commit(ti);
        }
    }

    fn textInputDisable(self: *Wayland) void {
        self.text_input_focused = false;
        if (self.text_input) |ti| {
            c.zwp_text_input_v3_disable(ti);
            c.zwp_text_input_v3_commit(ti);
        }
    }

    /// Enable text-input-v3 only while the notebook editor has a caret, so
    /// compositors that emit commit_string do not interfere with calculator
    /// keys or form fields elsewhere.
    pub fn setTextInputWanted(self: *Wayland, on: bool) void {
        if (self.text_input_wanted == on) return;
        self.text_input_wanted = on;
        if (!self.text_input_focused) return;
        if (on) {
            self.ensureTextInput();
            if (self.text_input) |ti| {
                c.zwp_text_input_v3_enable(ti);
                c.zwp_text_input_v3_commit(ti);
            }
        } else if (self.text_input) |ti| {
            c.zwp_text_input_v3_disable(ti);
            c.zwp_text_input_v3_commit(ti);
        }
    }

    pub fn ready(self: *const Wayland) bool {
        return self.configured and self.buffers[0].wl_buffer != null;
    }

    /// Set the pointer cursor by theme name (e.g. "left_ptr", "pointer").
    pub fn setCursor(self: *Wayland, name: [*:0]const u8) void {
        const cur = std.mem.span(name);
        if (std.mem.eql(u8, self.cursor_name, cur)) return;
        const ptr = self.pointer orelse return;
        const shm = self.shm orelse return;
        if (self.cursor_theme == null) {
            const sz: i32 = @intFromFloat(@max(16.0, 24.0 * self.scale));
            self.cursor_theme = c.wl_cursor_theme_load(null, sz, shm);
        }
        const theme = self.cursor_theme orelse return;
        const cursor = c.wl_cursor_theme_get_cursor(theme, name);
        if (cursor == null) return;
        if (cursor[0].images == null or cursor[0].images[0] == null) return;
        const image = cursor[0].images[0];
        const buf = c.wl_cursor_image_get_buffer(image) orelse return;
        if (self.cursor_surface == null) {
            self.cursor_surface = c.wl_compositor_create_surface(self.compositor);
        }
        const surf = self.cursor_surface orelse return;
        c.wl_pointer_set_cursor(ptr, self.pointer_serial, surf, @intCast(image[0].hotspot_x), @intCast(image[0].hotspot_y));
        c.wl_surface_attach(surf, buf, 0, 0);
        c.wl_surface_damage(surf, 0, 0, @intCast(image[0].width), @intCast(image[0].height));
        c.wl_surface_commit(surf);
        self.cursor_name = cur;
    }

    /// Acquire a free back buffer with a cairo context scaled into logical
    /// window units. Buffers retain their last frame: unpainted buffers are
    /// cleared to transparent; painted ones are left intact for partial
    /// (clipped) repaints driven by the caller's damage rects.
    pub fn beginFrame(self: *Wayland) ?*Buffer {
        if (!self.ready()) return null;
        var pick: ?*Buffer = null;
        for (&self.buffers) |*b| {
            if (!b.busy) {
                pick = b;
                break;
            }
        }
        const b = pick orelse return null;
        const cr = b.cr orelse return null;
        if (!b.painted) {
            c.cairo_set_operator(cr, c.CAIRO_OPERATOR_CLEAR);
            c.cairo_paint(cr);
            c.cairo_set_operator(cr, c.CAIRO_OPERATOR_OVER);
        }
        c.cairo_save(cr);
        c.cairo_scale(cr, self.scale, self.scale);
        clipRounded(cr, self.width, self.height, window_corner_radius);
        return b;
    }

    /// Abandon a begun frame without committing (nothing to repaint).
    pub fn cancelFrame(self: *Wayland, b: *Buffer) void {
        _ = self;
        if (b.cr) |cr| c.cairo_restore(cr);
    }

    pub fn endFrame(self: *Wayland, b: *Buffer) void {
        if (b.cr) |cr| c.cairo_restore(cr);
        if (b.surface) |s| c.cairo_surface_flush(s);
        if (self.surface) |s| {
            c.wl_surface_attach(s, b.wl_buffer, 0, 0);
            c.wl_surface_damage_buffer(s, 0, 0, self.buf_px_w, self.buf_px_h);
            b.busy = true;
            c.wl_surface_commit(s);
        }
        b.painted = true;
        b.damage_count = 0;
        if (self.display) |d| _ = c.wl_display_flush(d);
    }

    /// Commit a partial frame: `rects` are the logical rects repainted in
    /// this buffer; recorded into its damage history for the next reuse.
    pub fn endFrameDamage(self: *Wayland, b: *Buffer, rects: []const PixRect) void {
        if (b.cr) |cr| c.cairo_restore(cr);
        if (b.surface) |s| c.cairo_surface_flush(s);
        if (self.surface) |s| {
            c.wl_surface_attach(s, b.wl_buffer, 0, 0);
            for (rects) |r| {
                if (r.w <= 0 or r.h <= 0) continue;
                const px: i32 = @intFromFloat(@round(@as(f64, @floatFromInt(r.x)) * self.scale));
                const py: i32 = @intFromFloat(@round(@as(f64, @floatFromInt(r.y)) * self.scale));
                const pw: i32 = @intFromFloat(@round(@as(f64, @floatFromInt(r.w)) * self.scale));
                const ph: i32 = @intFromFloat(@round(@as(f64, @floatFromInt(r.h)) * self.scale));
                c.wl_surface_damage_buffer(s, px, py, pw, ph);
            }
            b.busy = true;
            c.wl_surface_commit(s);
        }
        b.painted = true;
        for (rects) |r| {
            // Dedupe: hover ping-pong re-damages the same rects every frame.
            var dup = false;
            for (b.damage_history[0..b.damage_count]) |e| {
                if (e.x == r.x and e.y == r.y and e.w == r.w and e.h == r.h) {
                    dup = true;
                    break;
                }
            }
            if (dup) continue;
            if (b.damage_count >= b.damage_history.len) {
                // History overflow: force a full repaint next time.
                b.painted = false;
                b.damage_count = 0;
                break;
            }
            b.damage_history[b.damage_count] = r;
            b.damage_count += 1;
        }
        if (self.display) |d| _ = c.wl_display_flush(d);
    }

    pub fn flush(self: *Wayland) void {
        if (self.display) |d| _ = c.wl_display_flush(d);
    }

    pub fn getFd(self: *Wayland) i32 {
        return c.wl_display_get_fd(self.display);
    }

    pub fn prepareRead(self: *Wayland) bool {
        return c.wl_display_prepare_read(self.display) == 0;
    }

    pub fn readEvents(self: *Wayland) void {
        _ = c.wl_display_read_events(self.display);
    }

    pub fn cancelRead(self: *Wayland) void {
        c.wl_display_cancel_read(self.display);
    }

    pub fn dispatchPendingRaw(self: *Wayland) i32 {
        return c.wl_display_dispatch_pending(self.display);
    }

    pub fn dispatchPending(self: *Wayland) bool {
        return c.wl_display_dispatch_pending(self.display) > 0;
    }

    pub fn windowMove(self: *Wayland, serial: u32) void {
        const seat = self.seat orelse return;
        c.xdg_toplevel_move(self.toplevel, seat, serial);
        self.flush();
    }

    /// Pin the window to an exact size (min = max; compositor cannot resize).
    pub fn setFixedSize(self: *Wayland, w: i32, h: i32) void {
        self.fixed_w = w;
        self.fixed_h = h;
        if (self.toplevel) |tl| {
            c.xdg_toplevel_set_min_size(tl, w, h);
            c.xdg_toplevel_set_max_size(tl, w, h);
        }
        // No empty commit (see setMinMaxSize): applies on next buffer commit.
        self.flush();
    }

    /// Preferred size used when the compositor configures with 0x0
    /// ("client's choice within min/max"). The app updates this whenever it
    /// wants the window at a different size (mode switch).
    pub fn setPreferredSize(self: *Wayland, w: i32, h: i32) void {
        self.width = w;
        self.height = h;
    }

    pub fn setAnimating(self: *Wayland, on: bool) void {
        self.animating = on;
        if (on) {
            self.reported_w = 0;
            self.reported_h = 0;
        }
    }

    /// Resize buffers + viewport to an explicit size (animation frames and
    /// programmatic resizes). Fires the resize callback with the new size.
    pub fn applySize(self: *Wayland, w: i32, h: i32) void {
        self.resize(w, h);
    }

    pub fn setMinMaxSize(self: *Wayland, w: i32, h: i32, max_w: i32, max_h: i32) void {
        // Relaxes the fixed-size pin while a mode-switch animation resizes
        // the window; finishAnim pins the final size again.
        self.fixed_w = 0;
        self.fixed_h = 0;
        if (self.toplevel) |tl| {
            c.xdg_toplevel_set_min_size(tl, w, h);
            c.xdg_toplevel_set_max_size(tl, max_w, max_h);
        }
        // No empty commit here: hints take effect on the next buffer commit,
        // keeping geometry+buffer updates atomic (no stale-frame flash).
        self.flush();
    }

    /// Set the viewport destination (the surface's logical size) without
    /// touching buffers — used per-frame during resize animations so the
    /// compositor scales the final-size buffer smoothly.
    pub fn setViewportDest(self: *Wayland, w: i32, h: i32) void {
        if (w == self.dest_w and h == self.dest_h) return;
        self.dest_w = w;
        self.dest_h = h;
        std.debug.print("[size] viewport dest {d}x{d}\n", .{ w, h });
        if (self.viewport) |v| c.wp_viewport_set_destination(v, w, h);
    }

    /// Always floating: never request maximize/fullscreen; clear any state
    /// the compositor may have applied.
    pub fn ensureFloating(self: *Wayland) void {
        if (self.toplevel) |tl| {
            c.xdg_toplevel_unset_maximized(tl);
            c.xdg_toplevel_unset_fullscreen(tl);
        }
        self.maximized = false;
        self.fullscreen = false;
        self.flush();
    }

    fn resize(self: *Wayland, w: i32, h: i32) void {
        if (w <= 0 or h <= 0) return;
        self.width = w;
        self.height = h;
        const px_w: i32 = @intFromFloat(@ceil(@as(f64, @floatFromInt(w)) * self.scale));
        const px_h: i32 = @intFromFloat(@ceil(@as(f64, @floatFromInt(h)) * self.scale));
        if (px_w != self.buf_px_w or px_h != self.buf_px_h) {
            self.destroyBuffers();
            self.createBuffers(px_w, px_h);
        }
        if (self.viewport) |v| c.wp_viewport_set_destination(v, w, h);
        self.dest_w = w;
        self.dest_h = h;
        self.blurSetFull(&self.main_blur, self.surface, w, h, !self.maximized);
        std.debug.print("[size] resize {d}x{d} buf={d}x{d}px scale={d:.2}\n", .{ w, h, self.buf_px_w, self.buf_px_h, self.scale });
        if (self.cb) |cb| cb.resize(cb.ctx, w, h);
    }

    fn destroyBuffers(self: *Wayland) void {
        for (&self.buffers) |*b| {
            if (b.wl_buffer) |wb| c.wl_buffer_destroy(wb);
            if (b.cr) |cr| c.cairo_destroy(cr);
            if (b.surface) |s| c.cairo_surface_destroy(s);
            if (b.data.len > 0) _ = c.munmap(b.data.ptr, b.data.len);
            b.* = .{};
        }
        self.buf_px_w = 0;
        self.buf_px_h = 0;
    }

    fn createBuffers(self: *Wayland, px_w: i32, px_h: i32) void {
        const stride: i32 = px_w * 4;
        const size: usize = @intCast(@as(i64, stride) * @as(i64, px_h));
        for (&self.buffers, 0..) |*b, i| {
            const fd = c.memfd_create("horizon-calc-fb", 0);
            if (fd < 0) return;
            defer _ = c.close(fd);
            if (c.ftruncate(fd, @intCast(size)) != 0) return;
            const raw = c.mmap(null, size, c.PROT_READ | c.PROT_WRITE, c.MAP_SHARED, fd, 0);
            if (raw == c.MAP_FAILED) return;
            const data: []u8 = @as([*]u8, @ptrCast(raw))[0..size];
            const pool = c.wl_shm_create_pool(self.shm, fd, @intCast(size));
            const wb = c.wl_shm_pool_create_buffer(pool, 0, px_w, px_h, stride, c.WL_SHM_FORMAT_ARGB8888);
            c.wl_shm_pool_destroy(pool);
            b.* = .{
                .wl_buffer = wb,
                .data = data,
                .index = @intCast(i),
            };
            _ = c.wl_buffer_add_listener(wb, &buffer_listener, b);
            b.surface = c.cairo_image_surface_create_for_data(data.ptr, c.CAIRO_FORMAT_ARGB32, px_w, px_h, stride);
            b.cr = c.cairo_create(b.surface);
        }
        self.buf_px_w = px_w;
        self.buf_px_h = px_h;
    }
};

fn addRoundedRectToRegion(region: *c.wl_region, x: i32, y: i32, w: i32, h: i32, rad_in: i32) void {
    if (w <= 0 or h <= 0) return;
    const rf: f64 = @floatFromInt(@max(0, @min(@min(rad_in, @divTrunc(w, 2)), @divTrunc(h, 2))));
    if (rf <= 0.5) {
        c.wl_region_add(region, x, y, w, h);
        return;
    }
    const rad: i32 = @intFromFloat(@round(rf));
    // Central band plus the middle parts of top/bottom edges.
    c.wl_region_add(region, x, y + rad, w, h - 2 * rad);
    c.wl_region_add(region, x + rad, y, w - 2 * rad, rad);
    c.wl_region_add(region, x + rad, y + h - rad, w - 2 * rad, rad);
    var t: i32 = 0;
    while (t < rad) : (t += 1) {
        const dy: f64 = rf - @as(f64, @floatFromInt(t)) - 0.5;
        const dx: f64 = @sqrt(@max(0.0, rf * rf - dy * dy));
        const inset: i32 = @intFromFloat(@max(0.0, @round(rf - dx)));
        const cw: i32 = rad - inset;
        if (cw <= 0) continue;
        c.wl_region_add(region, x + inset, y + t, cw, 1);
        c.wl_region_add(region, x + w - rad, y + t, cw, 1);
        c.wl_region_add(region, x + inset, y + h - t - 1, cw, 1);
        c.wl_region_add(region, x + w - rad, y + h - t - 1, cw, 1);
    }
}

fn clipRounded(cr: *c.cairo_t, w: i32, h: i32, r: f64) void {
    if (w <= 0 or h <= 0) return;
    roundedRectPath(cr, 0, 0, @floatFromInt(w), @floatFromInt(h), r);
    c.cairo_clip(cr);
}

fn roundedRectPath(cr: *c.cairo_t, x: f64, y: f64, w: f64, h: f64, r: f64) void {
    const rr = @min(@min(r, w / 2), h / 2);
    if (rr <= 0.5) {
        c.cairo_rectangle(cr, x, y, w, h);
        return;
    }
    const pi = std.math.pi;
    const pi2 = std.math.pi * 0.5;
    c.cairo_new_sub_path(cr);
    c.cairo_arc(cr, x + w - rr, y + rr, rr, -pi2, 0);
    c.cairo_arc(cr, x + w - rr, y + h - rr, rr, 0, pi2);
    c.cairo_arc(cr, x + rr, y + h - rr, rr, pi2, pi);
    c.cairo_arc(cr, x + rr, y + rr, rr, pi, pi + pi2);
    c.cairo_close_path(cr);
}

// ── registry ────────────────────────────────────────────────────────────
fn registryGlobal(data: ?*anyopaque, reg: ?*c.wl_registry, name: u32, iface: ?[*:0]const u8, version: u32) callconv(.c) void {
    const self: *Wayland = @ptrCast(@alignCast(data.?));
    const iface_z = iface orelse return;
    const s = std.mem.span(iface_z);
    if (std.mem.eql(u8, s, "wl_compositor")) {
        self.compositor = @ptrCast(c.wl_registry_bind(reg, name, &c.wl_compositor_interface, @min(version, 4)));
    } else if (std.mem.eql(u8, s, "wl_shm")) {
        self.shm = @ptrCast(c.wl_registry_bind(reg, name, &c.wl_shm_interface, 1));
    } else if (std.mem.eql(u8, s, "xdg_wm_base")) {
        self.xdg_wm = @ptrCast(c.wl_registry_bind(reg, name, &c.xdg_wm_base_interface, @min(version, 6)));
        _ = c.xdg_wm_base_add_listener(self.xdg_wm, &wm_base_listener, null);
    } else if (std.mem.eql(u8, s, "wl_seat")) {
        self.seat = @ptrCast(c.wl_registry_bind(reg, name, &c.wl_seat_interface, @min(version, 7)));
        _ = c.wl_seat_add_listener(self.seat, &seat_listener, self);
    } else if (std.mem.eql(u8, s, "wl_data_device_manager")) {
        self.data_mgr = @ptrCast(c.wl_registry_bind(reg, name, &c.wl_data_device_manager_interface, @min(version, 3)));
    } else if (std.mem.eql(u8, s, "zxdg_decoration_manager_v1")) {
        self.deco_mgr = @ptrCast(c.wl_registry_bind(reg, name, &c.zxdg_decoration_manager_v1_interface, 1));
    } else if (std.mem.eql(u8, s, "wp_viewporter")) {
        self.viewporter_mgr = @ptrCast(c.wl_registry_bind(reg, name, &c.wp_viewporter_interface, 1));
    } else if (std.mem.eql(u8, s, "wp_fractional_scale_manager_v1")) {
        self.frac_mgr = @ptrCast(c.wl_registry_bind(reg, name, &c.wp_fractional_scale_manager_v1_interface, 1));
    } else if (std.mem.eql(u8, s, "zwp_text_input_manager_v3")) {
        self.text_input_mgr = @ptrCast(c.wl_registry_bind(reg, name, &c.zwp_text_input_manager_v3_interface, @min(version, 2)));
        std.debug.print("[horizon-calc] text-input-v3 bound (IME input supported)\n", .{});
    } else if (std.mem.eql(u8, s, "ext_background_effect_manager_v1")) {
        self.bg_effect_mgr = @ptrCast(c.wl_registry_bind(reg, name, &c.ext_background_effect_manager_v1_interface, 1));
        std.debug.print("[horizon-calc] ext-background-effect-v1 bound (blur supported)\n", .{});
    } else if (std.mem.eql(u8, s, "tessel_blur_manager_v1")) {
        self.tessel_blur_mgr = @ptrCast(c.wl_registry_bind(reg, name, &c.tessel_blur_manager_v1_interface, 1));
        std.debug.print("[horizon-calc] tessel-blur-v1 bound (blur radius {d}px)\n", .{blur_radius_px});
    }
}

fn registryGlobalRemove(data: ?*anyopaque, reg: ?*c.wl_registry, name: u32) callconv(.c) void {
    _ = data;
    _ = reg;
    _ = name;
}

fn offerMime(data: ?*anyopaque, offer: ?*c.wl_data_offer, mime_type: [*c]const u8) callconv(.c) void {
    _ = offer;
    const o: *DataOffer = @ptrCast(@alignCast(data.?));
    if (std.mem.startsWith(u8, std.mem.span(mime_type), "text/plain")) o.has_text = true;
}

fn offerNoopA(data: ?*anyopaque, offer: ?*c.wl_data_offer, actions: u32) callconv(.c) void {
    _ = data;
    _ = offer;
    _ = actions;
}

fn offerNoopB(data: ?*anyopaque, offer: ?*c.wl_data_offer, action: u32) callconv(.c) void {
    _ = data;
    _ = offer;
    _ = action;
}

const offer_listener = c.wl_data_offer_listener{ .offer = offerMime, .source_actions = offerNoopA, .action = offerNoopB };

fn sourceSend(data: ?*anyopaque, src: ?*c.wl_data_source, mime_type: [*c]const u8, fd: i32) callconv(.c) void {
    _ = src;
    const self: *Wayland = @ptrCast(@alignCast(data.?));
    if (!std.mem.startsWith(u8, std.mem.span(mime_type), "text/plain")) {
        _ = c.close(fd);
        return;
    }
    var off: usize = 0;
    while (off < self.clipboard_text.items.len) {
        const n = c.write(fd, self.clipboard_text.items.ptr + off, self.clipboard_text.items.len - off);
        if (n <= 0) break;
        off += @intCast(n);
    }
    _ = c.close(fd);
}

fn sourceCancelled(data: ?*anyopaque, src: ?*c.wl_data_source) callconv(.c) void {
    const self: *Wayland = @ptrCast(@alignCast(data.?));
    if (self.data_source == src) {
        c.wl_data_source_destroy(src);
        self.data_source = null;
    }
}

fn sourceTarget(data: ?*anyopaque, src: ?*c.wl_data_source, mime_type: [*c]const u8) callconv(.c) void {
    _ = data;
    _ = src;
    _ = mime_type;
}

fn sourceDndNoop(data: ?*anyopaque, src: ?*c.wl_data_source) callconv(.c) void {
    _ = data;
    _ = src;
}

const source_listener = c.wl_data_source_listener{
    .target = sourceTarget,
    .send = sourceSend,
    .cancelled = sourceCancelled,
    .dnd_drop_performed = sourceDndNoop,
    .dnd_finished = sourceDndNoop,
};

fn deviceSelection(data: ?*anyopaque, dev: ?*c.wl_data_device, offer: ?*c.wl_data_offer) callconv(.c) void {
    _ = dev;
    const self: *Wayland = @ptrCast(@alignCast(data.?));
    if (self.selection_offer) |old| old.destroy();
    self.selection_offer = null;
    const off = offer orelse return;
    const o = self.allocator.create(DataOffer) catch {
        c.wl_data_offer_destroy(off);
        return;
    };
    o.* = .{ .owner = self, .offer = off };
    _ = c.wl_data_offer_add_listener(off, &offer_listener, o);
    self.selection_offer = o;
}

fn deviceDataOffer(data: ?*anyopaque, dev: ?*c.wl_data_device, offer: ?*c.wl_data_offer) callconv(.c) void {
    _ = data;
    _ = dev;
    // Drag-and-drop offers are not used (clipboard only): drop them so the
    // proxy does not leak. (Selection offers arrive via `selection`.)
    if (offer) |o| c.wl_data_offer_destroy(o);
}

fn deviceEnter(data: ?*anyopaque, dev: ?*c.wl_data_device, serial: u32, surf: ?*c.wl_surface, x: c.wl_fixed_t, y: c.wl_fixed_t, offer: ?*c.wl_data_offer) callconv(.c) void {
    _ = data;
    _ = dev;
    _ = serial;
    _ = surf;
    _ = x;
    _ = y;
    if (offer) |o| c.wl_data_offer_destroy(o);
}

fn deviceLeave(data: ?*anyopaque, dev: ?*c.wl_data_device) callconv(.c) void {
    _ = data;
    _ = dev;
}

fn deviceMotion(data: ?*anyopaque, dev: ?*c.wl_data_device, time: u32, x: c.wl_fixed_t, y: c.wl_fixed_t) callconv(.c) void {
    _ = data;
    _ = dev;
    _ = time;
    _ = x;
    _ = y;
}

fn deviceDrop(data: ?*anyopaque, dev: ?*c.wl_data_device) callconv(.c) void {
    _ = data;
    _ = dev;
}

const device_listener = c.wl_data_device_listener{
    .data_offer = deviceDataOffer,
    .enter = deviceEnter,
    .leave = deviceLeave,
    .motion = deviceMotion,
    .drop = deviceDrop,
    .selection = deviceSelection,
};

fn tiNoopEnter(data: ?*anyopaque, obj: ?*c.zwp_text_input_v3, surf: ?*c.wl_surface) callconv(.c) void {
    _ = data;
    _ = obj;
    _ = surf;
}

fn tiPreedit(data: ?*anyopaque, obj: ?*c.zwp_text_input_v3, text: [*c]const u8, begin: i32, end: i32) callconv(.c) void {
    _ = obj;
    _ = begin;
    _ = end;
    const self: *Wayland = @ptrCast(@alignCast(data.?));
    if (self.cb) |cb| cb.preedit(cb.ctx, std.mem.span(text));
}

fn tiDelete(data: ?*anyopaque, obj: ?*c.zwp_text_input_v3, before: u32, after: u32) callconv(.c) void {
    _ = obj;
    const self: *Wayland = @ptrCast(@alignCast(data.?));
    if (self.cb) |cb| cb.text_delete(cb.ctx, before, after);
}

fn tiNoopDone(data: ?*anyopaque, obj: ?*c.zwp_text_input_v3, serial: u32) callconv(.c) void {
    _ = data;
    _ = obj;
    _ = serial;
}

fn tiCommit(data: ?*anyopaque, obj: ?*c.zwp_text_input_v3, text: [*c]const u8) callconv(.c) void {
    _ = obj;
    const self: *Wayland = @ptrCast(@alignCast(data.?));
    if (self.cb) |cb| {
        cb.preedit(cb.ctx, "");
        cb.text_input(cb.ctx, std.mem.span(text));
    }
}

const text_input_listener = c.zwp_text_input_v3_listener{
    .enter = tiNoopEnter,
    .leave = tiNoopEnter,
    .preedit_string = tiPreedit,
    .commit_string = tiCommit,
    .delete_surrounding_text = tiDelete,
    .done = tiNoopDone,
};

const registry_listener = c.wl_registry_listener{
    .global = registryGlobal,
    .global_remove = registryGlobalRemove,
};

fn wmPing(data: ?*anyopaque, wm: ?*c.xdg_wm_base, serial: u32) callconv(.c) void {
    _ = data;
    c.xdg_wm_base_pong(wm, serial);
}

const wm_base_listener = c.xdg_wm_base_listener{ .ping = wmPing };

// ── xdg surface / toplevel ──────────────────────────────────────────────
fn xdgSurfaceConfigure(data: ?*anyopaque, xdg_surface: ?*c.xdg_surface, serial: u32) callconv(.c) void {
    c.xdg_surface_ack_configure(xdg_surface, serial);
    const self: *Wayland = @ptrCast(@alignCast(data.?));
    if (self.cb) |cb| cb.redraw(cb.ctx);
}

const xdg_surface_listener = c.xdg_surface_listener{ .configure = xdgSurfaceConfigure };

fn toplevelConfigure(data: ?*anyopaque, tl: ?*c.xdg_toplevel, w: i32, h: i32, states: ?*c.wl_array) callconv(.c) void {
    const self: *Wayland = @ptrCast(@alignCast(data.?));
    var maxed = false;
    var full = false;
    var tiled = false;
    if (states) |arr| {
        if (arr.data) |d| {
            const items: [*]const u32 = @ptrCast(@alignCast(d));
            const n = arr.size / @sizeOf(u32);
            for (items[0..n]) |s| {
                switch (s) {
                    1 => maxed = true, // xdg_toplevel_state maximized
                    2 => full = true, // xdg_toplevel_state fullscreen
                    5, 6, 7, 8 => tiled = true, // tiled_left/right/top/bottom
                    else => {},
                }
            }
        }
    }
    // Always floating, on every WM: refuse maximize/fullscreen immediately
    // and ignore compositor-forced (maximized/fullscreen/tiled) sizes.
    if (maxed or full or tiled) {
        if (tl) |t| {
            if (maxed) c.xdg_toplevel_unset_maximized(t);
            if (full) c.xdg_toplevel_unset_fullscreen(t);
        }
    }
    self.maximized = false;
    self.fullscreen = false;
    self.configured = true;
    if (w > 0 and h > 0 and !(maxed or full or tiled)) {
        self.reported_w = w;
        self.reported_h = h;
    }
    std.debug.print("[horizon-calc] configure {d}x{d} (preferred {d}x{d} max={} full={} tiled={})\n", .{ w, h, self.width, self.height, maxed, full, tiled });
    // During a mode-switch animation the app drives the size itself;
    // record the compositor's size but don't resize buffers under it.
    if (self.animating) return;
    const want_w = if (self.fixed_w > 0) self.fixed_w else self.width;
    const want_h = if (self.fixed_h > 0) self.fixed_h else self.height;
    const mismatched = self.fixed_w > 0 and w > 0 and h > 0 and (w != self.fixed_w or h != self.fixed_h);
    if (maxed or full or tiled or mismatched) {
        if (self.width != want_w or self.height != want_h) self.resize(want_w, want_h);
        return;
    }
    if (w > 0 and h > 0) self.resize(w, h) else self.resize(want_w, want_h);
}

fn toplevelClose(data: ?*anyopaque, tl: ?*c.xdg_toplevel) callconv(.c) void {
    _ = tl;
    const self: *Wayland = @ptrCast(@alignCast(data.?));
    if (self.cb) |cb| cb.close(cb.ctx);
}

fn toplevelBounds(data: ?*anyopaque, tl: ?*c.xdg_toplevel, w: i32, h: i32) callconv(.c) void {
    _ = data;
    _ = tl;
    _ = w;
    _ = h;
}

fn toplevelCaps(data: ?*anyopaque, tl: ?*c.xdg_toplevel, caps: ?*c.wl_array) callconv(.c) void {
    _ = data;
    _ = tl;
    _ = caps;
}

const toplevel_listener = c.xdg_toplevel_listener{
    .configure = toplevelConfigure,
    .close = toplevelClose,
    .configure_bounds = toplevelBounds,
    .wm_capabilities = toplevelCaps,
};

// ── fractional scale ────────────────────────────────────────────────────
fn fracPreferred(data: ?*anyopaque, handle: ?*c.wp_fractional_scale_v1, scale: u32) callconv(.c) void {
    _ = handle;
    const self: *Wayland = @ptrCast(@alignCast(data.?));
    const s: f64 = @as(f64, @floatFromInt(scale)) / 120.0;
    if (s == self.scale) return;
    self.scale = s;
    self.resize(self.width, self.height);
}

const frac_listener = c.wp_fractional_scale_v1_listener{ .preferred_scale = fracPreferred };

fn bufferRelease(data: ?*anyopaque, wl_buffer: ?*c.wl_buffer) callconv(.c) void {
    _ = wl_buffer;
    const b: *Buffer = @ptrCast(@alignCast(data.?));
    b.busy = false;
}

const buffer_listener = c.wl_buffer_listener{ .release = bufferRelease };

// ── seat / pointer / keyboard ───────────────────────────────────────────
fn seatCapabilities(data: ?*anyopaque, seat: ?*c.wl_seat, caps: u32) callconv(.c) void {
    const self: *Wayland = @ptrCast(@alignCast(data.?));
    if ((caps & c.WL_SEAT_CAPABILITY_POINTER) != 0 and self.pointer == null) {
        self.pointer = c.wl_seat_get_pointer(seat);
        _ = c.wl_pointer_add_listener(self.pointer, &pointer_listener, self);
    } else if ((caps & c.WL_SEAT_CAPABILITY_POINTER) == 0 and self.pointer != null) {
        c.wl_pointer_destroy(self.pointer);
        self.pointer = null;
    }
    if ((caps & c.WL_SEAT_CAPABILITY_KEYBOARD) != 0 and self.keyboard == null) {
        self.keyboard = c.wl_seat_get_keyboard(seat);
        _ = c.wl_keyboard_add_listener(self.keyboard, &keyboard_listener, self);
    } else if ((caps & c.WL_SEAT_CAPABILITY_KEYBOARD) == 0 and self.keyboard != null) {
        c.wl_keyboard_destroy(self.keyboard);
        self.keyboard = null;
    }
    self.ensureDataDevice();
    self.ensureTextInput();
}

fn seatName(data: ?*anyopaque, seat: ?*c.wl_seat, name: ?[*:0]const u8) callconv(.c) void {
    _ = data;
    _ = seat;
    _ = name;
}

const seat_listener = c.wl_seat_listener{ .capabilities = seatCapabilities, .name = seatName };

fn ptrEnter(data: ?*anyopaque, p: ?*c.wl_pointer, serial: u32, surf: ?*c.wl_surface, sx: c.wl_fixed_t, sy: c.wl_fixed_t) callconv(.c) void {
    _ = p;
    _ = surf;
    const self: *Wayland = @ptrCast(@alignCast(data.?));
    self.pointer_serial = serial;
    self.setCursor("left_ptr");
    const cb = self.cb orelse return;
    cb.pointer_move(cb.ctx, c.wl_fixed_to_double(sx), c.wl_fixed_to_double(sy));
}

fn ptrLeave(data: ?*anyopaque, p: ?*c.wl_pointer, serial: u32, surf: ?*c.wl_surface) callconv(.c) void {
    _ = data;
    _ = p;
    _ = serial;
    _ = surf;
}

fn ptrMotion(data: ?*anyopaque, p: ?*c.wl_pointer, time: u32, sx: c.wl_fixed_t, sy: c.wl_fixed_t) callconv(.c) void {
    _ = p;
    _ = time;
    const self: *Wayland = @ptrCast(@alignCast(data.?));
    const cb = self.cb orelse return;
    cb.pointer_move(cb.ctx, c.wl_fixed_to_double(sx), c.wl_fixed_to_double(sy));
}

fn ptrButton(data: ?*anyopaque, p: ?*c.wl_pointer, serial: u32, time: u32, button: u32, state: u32) callconv(.c) void {
    _ = p;
    _ = time;
    const self: *Wayland = @ptrCast(@alignCast(data.?));
    self.pointer_serial = serial;
    const cb = self.cb orelse return;
    cb.pointer_button(cb.ctx, button, state == c.WL_POINTER_BUTTON_STATE_PRESSED);
}

fn ptrAxis(data: ?*anyopaque, p: ?*c.wl_pointer, time: u32, axis: u32, value: c.wl_fixed_t) callconv(.c) void {
    _ = data;
    _ = p;
    _ = time;
    _ = axis;
    _ = value;
}

fn ptrFrame(data: ?*anyopaque, p: ?*c.wl_pointer) callconv(.c) void {
    _ = data;
    _ = p;
}

fn ptrAxisSource(data: ?*anyopaque, p: ?*c.wl_pointer, source: u32) callconv(.c) void {
    _ = data;
    _ = p;
    _ = source;
}

fn ptrAxisStop(data: ?*anyopaque, p: ?*c.wl_pointer, time: u32, axis: u32) callconv(.c) void {
    _ = data;
    _ = p;
    _ = time;
    _ = axis;
}

fn ptrAxisDiscrete(data: ?*anyopaque, p: ?*c.wl_pointer, axis: u32, discrete: i32) callconv(.c) void {
    _ = data;
    _ = p;
    _ = axis;
    _ = discrete;
}

const pointer_listener = c.wl_pointer_listener{
    .enter = ptrEnter,
    .leave = ptrLeave,
    .motion = ptrMotion,
    .button = ptrButton,
    .axis = ptrAxis,
    .frame = ptrFrame,
    .axis_source = ptrAxisSource,
    .axis_stop = ptrAxisStop,
    .axis_discrete = ptrAxisDiscrete,
};

fn kbKeymap(data: ?*anyopaque, kbd: ?*c.wl_keyboard, format: u32, fd: i32, size: u32) callconv(.c) void {
    _ = kbd;
    const self: *Wayland = @ptrCast(@alignCast(data.?));
    defer _ = c.close(fd);
    if (format != c.WL_KEYBOARD_KEYMAP_FORMAT_XKB_V1) return;
    const raw = c.mmap(null, size, c.PROT_READ, c.MAP_PRIVATE, fd, 0);
    if (raw == c.MAP_FAILED) return;
    const map: []u8 = @as([*]u8, @ptrCast(raw))[0..size];
    defer _ = c.munmap(raw, size);
    const text: [*:0]const u8 = @ptrCast(map.ptr);
    const ctx = self.xkb_ctx orelse return;
    const keymap = c.xkb_keymap_new_from_string(ctx, text, c.XKB_KEYMAP_FORMAT_TEXT_V1, c.XKB_KEYMAP_COMPILE_NO_FLAGS) orelse return;
    const state = c.xkb_state_new(keymap) orelse {
        c.xkb_keymap_unref(keymap);
        return;
    };
    if (self.xkb_state) |old| c.xkb_state_unref(old);
    if (self.xkb_keymap) |old| c.xkb_keymap_unref(old);
    self.xkb_keymap = keymap;
    self.xkb_state = state;
}

fn kbEnter(data: ?*anyopaque, kbd: ?*c.wl_keyboard, serial: u32, surf: ?*c.wl_surface, keys: ?*c.wl_array) callconv(.c) void {
    _ = kbd;
    _ = serial;
    _ = surf;
    _ = keys;
    const self: *Wayland = @ptrCast(@alignCast(data.?));
    self.keyboard_focused = true;
    self.textInputEnable();
}

fn kbLeave(data: ?*anyopaque, kbd: ?*c.wl_keyboard, serial: u32, surf: ?*c.wl_surface) callconv(.c) void {
    _ = kbd;
    _ = serial;
    _ = surf;
    const self: *Wayland = @ptrCast(@alignCast(data.?));
    self.keyboard_focused = false;
    self.textInputDisable();
}

fn kbKey(data: ?*anyopaque, kbd: ?*c.wl_keyboard, serial: u32, time: u32, key: u32, state: u32) callconv(.c) void {
    _ = kbd;
    _ = time;
    const self: *Wayland = @ptrCast(@alignCast(data.?));
    const cb = self.cb orelse return;
    const pressed = state == c.WL_KEYBOARD_KEY_STATE_PRESSED;
    if (pressed) self.pointer_serial = serial;
    var utf8: [64]u8 = undefined;
    const info = self.translateKey(key, &utf8);
    cb.key(cb.ctx, key, pressed, info.sym, utf8[0..info.len]);
}

fn kbModifiers(data: ?*anyopaque, kbd: ?*c.wl_keyboard, serial: u32, dep: u32, lat: u32, lock: u32, group: u32) callconv(.c) void {
    _ = kbd;
    _ = serial;
    const self: *Wayland = @ptrCast(@alignCast(data.?));
    if (self.xkb_state) |st| _ = c.xkb_state_update_mask(st, dep, lat, lock, 0, 0, group);
}

fn kbRepeat(data: ?*anyopaque, kbd: ?*c.wl_keyboard, rate: i32, delay: i32) callconv(.c) void {
    _ = kbd;
    const self: *Wayland = @ptrCast(@alignCast(data.?));
    self.repeat_rate = @max(0, @min(rate, 1000));
    self.repeat_delay_ms = @max(0, @min(delay, 10_000));
}

const keyboard_listener = c.wl_keyboard_listener{
    .keymap = kbKeymap,
    .enter = kbEnter,
    .leave = kbLeave,
    .key = kbKey,
    .modifiers = kbModifiers,
    .repeat_info = kbRepeat,
};
