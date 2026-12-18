//! Lucide icon SVGs (https://lucide.dev, ISC license — see
//! src/resources/lucide/LICENSE) embedded at compile time and rendered as
//! cairo vector paths. Only the SVG subset used by Lucide is supported:
//! <path> (M/L/H/V/C/S/Q/T/A/Z), <circle>, <ellipse>, <rect>, <line>,
//! <polyline>, <polygon>, stroked with Lucide's defaults (24x24 viewBox,
//! stroke-width 2, round caps and joins, no fill). Malformed input is
//! ignored element-by-element: parsing never panics.

const std = @import("std");
const c = @import("platform").c;
const assets = @import("lucide");

pub const calculator: []const u8 = assets.calculator;
pub const sigma: []const u8 = assets.sigma;
pub const binary: []const u8 = assets.binary;
pub const arrow_left_right: []const u8 = assets.arrow_left_right;
pub const notebook_pen: []const u8 = assets.notebook_pen;
pub const calendar_days: []const u8 = assets.calendar_days;
pub const banknote: []const u8 = assets.banknote;
pub const chart_column: []const u8 = assets.chart_column;
pub const clock: []const u8 = assets.clock;
pub const delete_icon: []const u8 = assets.delete_icon;

/// Draw an embedded Lucide SVG centered at (cx, cy), `size` px square.
/// The stroke colour is the current cairo source; callers set it first.
pub fn draw(cr: *c.cairo_t, svg: []const u8, cx: f64, cy: f64, size: f64) void {
    if (size <= 0 or !std.math.isFinite(size)) return;
    const s = size / 24.0;
    c.cairo_save(cr);
    c.cairo_translate(cr, cx - size / 2.0, cy - size / 2.0);
    c.cairo_scale(cr, s, s);
    c.cairo_set_line_width(cr, 2.0);
    c.cairo_set_line_cap(cr, c.CAIRO_LINE_CAP_ROUND);
    c.cairo_set_line_join(cr, c.CAIRO_LINE_JOIN_ROUND);
    var pos: usize = 0;
    while (nextTag(svg, &pos)) |tag| {
        drawElement(cr, tag);
    }
    c.cairo_restore(cr);
}

// ── minimal XML tag scanner ─────────────────────────────────────────────

const Tag = struct { name: []const u8, attrs: []const u8 };

fn nextTag(svg: []const u8, pos: *usize) ?Tag {
    while (pos.* < svg.len) {
        const lt = std.mem.indexOfScalarPos(u8, svg, pos.*, '<') orelse {
            pos.* = svg.len;
            return null;
        };
        if (lt + 1 >= svg.len) {
            pos.* = svg.len;
            return null;
        }
        const first = svg[lt + 1];
        if (first == '!') {
            if (std.mem.startsWith(u8, svg[lt..], "<!--")) {
                const end = std.mem.indexOfPos(u8, svg, lt + 4, "-->") orelse {
                    pos.* = svg.len;
                    return null;
                };
                pos.* = end + 3;
            } else {
                const end = std.mem.indexOfScalarPos(u8, svg, lt + 2, '>') orelse {
                    pos.* = svg.len;
                    return null;
                };
                pos.* = end + 1;
            }
            continue;
        }
        if (first == '?' or first == '/') {
            const end = std.mem.indexOfScalarPos(u8, svg, lt + 2, '>') orelse {
                pos.* = svg.len;
                return null;
            };
            pos.* = end + 1;
            continue;
        }
        var j = lt + 1;
        var quote: u8 = 0;
        while (j < svg.len) : (j += 1) {
            const ch = svg[j];
            if (quote != 0) {
                if (ch == quote) quote = 0;
            } else if (ch == '"' or ch == '\'') {
                quote = ch;
            } else if (ch == '>') {
                break;
            }
        }
        if (j >= svg.len) {
            pos.* = svg.len;
            return null;
        }
        const body = svg[lt + 1 .. j];
        pos.* = j + 1;
        var k: usize = 0;
        while (k < body.len and !std.ascii.isWhitespace(body[k]) and body[k] != '/') k += 1;
        var attrs = body[k..];
        if (attrs.len > 0 and attrs[attrs.len - 1] == '/') attrs = attrs[0 .. attrs.len - 1];
        return .{ .name = body[0..k], .attrs = attrs };
    }
    return null;
}

fn getAttr(tag: Tag, name: []const u8) ?[]const u8 {
    const s = tag.attrs;
    var i: usize = 0;
    while (i < s.len) {
        while (i < s.len and (std.ascii.isWhitespace(s[i]) or s[i] == '/')) i += 1;
        const k0 = i;
        while (i < s.len and !std.ascii.isWhitespace(s[i]) and s[i] != '=' and s[i] != '/') i += 1;
        const key = s[k0..i];
        while (i < s.len and std.ascii.isWhitespace(s[i])) i += 1;
        if (i < s.len and s[i] == '=') {
            i += 1;
            while (i < s.len and std.ascii.isWhitespace(s[i])) i += 1;
            if (i >= s.len) return null;
            const q = s[i];
            var val: []const u8 = undefined;
            if (q == '"' or q == '\'') {
                i += 1;
                const v0 = i;
                while (i < s.len and s[i] != q) i += 1;
                val = s[v0..i];
                if (i < s.len) i += 1;
            } else {
                const v0 = i;
                while (i < s.len and !std.ascii.isWhitespace(s[i]) and s[i] != '/') i += 1;
                val = s[v0..i];
            }
            if (std.mem.eql(u8, key, name)) return val;
        } else if (key.len == 0) {
            i += 1;
        }
    }
    return null;
}

fn optNumAttr(tag: Tag, name: []const u8) ?f64 {
    const raw = getAttr(tag, name) orelse return null;
    const t = std.mem.trim(u8, raw, " \t\r\n");
    const v = std.fmt.parseFloat(f64, t) catch return null;
    return if (std.math.isFinite(v)) v else null;
}

fn numAttr(tag: Tag, name: []const u8, default: f64) f64 {
    return optNumAttr(tag, name) orelse default;
}

// ── SVG shape elements ──────────────────────────────────────────────────

fn drawElement(cr: *c.cairo_t, tag: Tag) void {
    if (std.mem.eql(u8, tag.name, "path")) {
        const d = getAttr(tag, "d") orelse return;
        c.cairo_new_path(cr);
        renderPath(cr, d);
        c.cairo_stroke(cr);
    } else if (std.mem.eql(u8, tag.name, "circle")) {
        const cx = numAttr(tag, "cx", 0);
        const cy = numAttr(tag, "cy", 0);
        const r = numAttr(tag, "r", 0);
        if (r <= 0) return;
        c.cairo_new_path(cr);
        c.cairo_arc(cr, cx, cy, r, 0, 2 * std.math.pi);
        c.cairo_stroke(cr);
    } else if (std.mem.eql(u8, tag.name, "ellipse")) {
        const cx = numAttr(tag, "cx", 0);
        const cy = numAttr(tag, "cy", 0);
        const rx = numAttr(tag, "rx", 0);
        const ry = numAttr(tag, "ry", 0);
        if (rx <= 0 or ry <= 0) return;
        c.cairo_new_path(cr);
        c.cairo_move_to(cr, cx + rx, cy);
        ellipseArcCubics(cr, cx, cy, rx, ry, 0, 0, 2 * std.math.pi);
        c.cairo_close_path(cr);
        c.cairo_stroke(cr);
    } else if (std.mem.eql(u8, tag.name, "rect")) {
        const x = numAttr(tag, "x", 0);
        const y = numAttr(tag, "y", 0);
        const w = numAttr(tag, "width", 0);
        const h = numAttr(tag, "height", 0);
        if (w <= 0 or h <= 0) return;
        const rx_opt = optNumAttr(tag, "rx");
        const ry_opt = optNumAttr(tag, "ry");
        var rx = rx_opt orelse ry_opt orelse 0;
        var ry = ry_opt orelse rx_opt orelse 0;
        rx = std.math.clamp(rx, 0, w / 2);
        ry = std.math.clamp(ry, 0, h / 2);
        c.cairo_new_path(cr);
        if (rx <= 0 or ry <= 0) {
            c.cairo_rectangle(cr, x, y, w, h);
        } else {
            rectPath(cr, x, y, w, h, rx, ry);
        }
        c.cairo_stroke(cr);
    } else if (std.mem.eql(u8, tag.name, "line")) {
        const x1 = numAttr(tag, "x1", 0);
        const y1 = numAttr(tag, "y1", 0);
        const x2 = numAttr(tag, "x2", 0);
        const y2 = numAttr(tag, "y2", 0);
        c.cairo_new_path(cr);
        c.cairo_move_to(cr, x1, y1);
        c.cairo_line_to(cr, x2, y2);
        c.cairo_stroke(cr);
    } else if (std.mem.eql(u8, tag.name, "polyline") or std.mem.eql(u8, tag.name, "polygon")) {
        const pts = getAttr(tag, "points") orelse return;
        const close = std.mem.eql(u8, tag.name, "polygon");
        c.cairo_new_path(cr);
        if (renderPoints(cr, pts, close)) {
            c.cairo_stroke(cr);
        }
    }
}

fn rectPath(cr: *c.cairo_t, x: f64, y: f64, w: f64, h: f64, rx: f64, ry: f64) void {
    const k: f64 = 0.5522847498307936;
    const kx = rx * k;
    const ky = ry * k;
    c.cairo_move_to(cr, x + rx, y);
    c.cairo_line_to(cr, x + w - rx, y);
    c.cairo_curve_to(cr, x + w - rx + kx, y, x + w, y + ry - ky, x + w, y + ry);
    c.cairo_line_to(cr, x + w, y + h - ry);
    c.cairo_curve_to(cr, x + w, y + h - ry + ky, x + w - rx + kx, y + h, x + w - rx, y + h);
    c.cairo_line_to(cr, x + rx, y + h);
    c.cairo_curve_to(cr, x + rx - kx, y + h, x, y + h - ry + ky, x, y + h - ry);
    c.cairo_line_to(cr, x, y + ry);
    c.cairo_curve_to(cr, x, y + ry - ky, x + rx - kx, y, x + rx, y);
    c.cairo_close_path(cr);
}

fn renderPoints(cr: *c.cairo_t, pts: []const u8, close: bool) bool {
    var it = NumIter{ .s = pts };
    var count: usize = 0;
    while (count < 4096) : (count += 1) {
        const x = it.num() orelse break;
        const y = it.num() orelse break;
        if (count == 0) {
            c.cairo_move_to(cr, x, y);
        } else {
            c.cairo_line_to(cr, x, y);
        }
    }
    if (count == 0) return false;
    if (close) c.cairo_close_path(cr);
    return true;
}

// ── SVG path data ───────────────────────────────────────────────────────

const NumIter = struct {
    s: []const u8,
    i: usize = 0,

    fn skipSep(self: *NumIter) void {
        while (self.i < self.s.len) {
            const ch = self.s[self.i];
            if (std.ascii.isWhitespace(ch) or ch == ',') {
                self.i += 1;
            } else break;
        }
    }

    fn num(self: *NumIter) ?f64 {
        self.skipSep();
        const start = self.i;
        if (self.i < self.s.len and (self.s[self.i] == '+' or self.s[self.i] == '-')) self.i += 1;
        var digits: usize = 0;
        while (self.i < self.s.len and std.ascii.isDigit(self.s[self.i])) : (self.i += 1) digits += 1;
        if (self.i < self.s.len and self.s[self.i] == '.') {
            self.i += 1;
            while (self.i < self.s.len and std.ascii.isDigit(self.s[self.i])) : (self.i += 1) digits += 1;
        }
        if (digits == 0) {
            self.i = start;
            return null;
        }
        if (self.i < self.s.len and (self.s[self.i] == 'e' or self.s[self.i] == 'E')) {
            const save = self.i;
            self.i += 1;
            if (self.i < self.s.len and (self.s[self.i] == '+' or self.s[self.i] == '-')) self.i += 1;
            var ed: usize = 0;
            while (self.i < self.s.len and std.ascii.isDigit(self.s[self.i])) : (self.i += 1) ed += 1;
            if (ed == 0) self.i = save;
        }
        const v = std.fmt.parseFloat(f64, self.s[start..self.i]) catch return null;
        return if (std.math.isFinite(v)) v else null;
    }
};

fn quadraticTo(cr: *c.cairo_t, x0: f64, y0: f64, qx: f64, qy: f64, x1: f64, y1: f64) void {
    const c1x = x0 + (2.0 / 3.0) * (qx - x0);
    const c1y = y0 + (2.0 / 3.0) * (qy - y0);
    const c2x = x1 + (2.0 / 3.0) * (qx - x1);
    const c2y = y1 + (2.0 / 3.0) * (qy - y1);
    c.cairo_curve_to(cr, c1x, c1y, c2x, c2y, x1, y1);
}

/// Append an ellipse arc as cubic Béziers (≤90° per segment). `rot` is in
/// radians; `start` and `sweep` are ellipse parameter angles.
fn ellipseArcCubics(cr: *c.cairo_t, cx: f64, cy: f64, rx: f64, ry: f64, rot: f64, start: f64, sweep: f64) void {
    if (rx == 0 or ry == 0 or sweep == 0) return;
    const seg_f = @ceil(@abs(sweep) / (std.math.pi / 2.0));
    const n: usize = @intFromFloat(@max(1.0, @min(seg_f, 16.0)));
    const step = sweep / @as(f64, @floatFromInt(n));
    const cosr = @cos(rot);
    const sinr = @sin(rot);
    var t = start;
    var idx: usize = 0;
    while (idx < n) : (idx += 1) {
        const t2 = t + step;
        const a = (4.0 / 3.0) * @tan(step / 4.0);
        const c1 = @cos(t);
        const s1 = @sin(t);
        const c2 = @cos(t2);
        const s2 = @sin(t2);
        const p1x = c1 - a * s1;
        const p1y = s1 + a * c1;
        const p2x = c2 + a * s2;
        const p2y = s2 - a * c2;
        const q1x = cx + cosr * rx * p1x - sinr * ry * p1y;
        const q1y = cy + sinr * rx * p1x + cosr * ry * p1y;
        const q2x = cx + cosr * rx * p2x - sinr * ry * p2y;
        const q2y = cy + sinr * rx * p2x + cosr * ry * p2y;
        const ex = cx + cosr * rx * c2 - sinr * ry * s2;
        const ey = cy + sinr * rx * c2 + cosr * ry * s2;
        c.cairo_curve_to(cr, q1x, q1y, q2x, q2y, ex, ey);
        t = t2;
    }
}

/// SVG elliptical arc command (endpoint parameterization → center → cubics).
fn arcTo(cr: *c.cairo_t, x1: f64, y1: f64, rx_in: f64, ry_in: f64, phi_deg: f64, large: bool, sweep: bool, x2: f64, y2: f64) void {
    if (x1 == x2 and y1 == y2) return;
    var rx = @abs(rx_in);
    var ry = @abs(ry_in);
    if (rx == 0 or ry == 0) {
        c.cairo_line_to(cr, x2, y2);
        return;
    }
    const phi = phi_deg * std.math.pi / 180.0;
    const cosphi = @cos(phi);
    const sinphi = @sin(phi);
    const dx = (x1 - x2) / 2.0;
    const dy = (y1 - y2) / 2.0;
    const x1p = cosphi * dx + sinphi * dy;
    const y1p = -sinphi * dx + cosphi * dy;
    const lam = (x1p * x1p) / (rx * rx) + (y1p * y1p) / (ry * ry);
    if (lam > 1.0) {
        const sl = @sqrt(lam);
        rx *= sl;
        ry *= sl;
    }
    const rx2 = rx * rx;
    const ry2 = ry * ry;
    const x1p2 = x1p * x1p;
    const y1p2 = y1p * y1p;
    const den = rx2 * y1p2 + ry2 * x1p2;
    if (den == 0) {
        c.cairo_line_to(cr, x2, y2);
        return;
    }
    var coef = (rx2 * ry2 - rx2 * y1p2 - ry2 * x1p2) / den;
    if (coef < 0) coef = 0;
    coef = @sqrt(coef);
    if (large == sweep) coef = -coef;
    const cxp = coef * (rx * y1p / ry);
    const cyp = coef * (-ry * x1p / rx);
    const cx = cosphi * cxp - sinphi * cyp + (x1 + x2) / 2.0;
    const cy = sinphi * cxp + cosphi * cyp + (y1 + y2) / 2.0;
    const ux = (x1p - cxp) / rx;
    const uy = (y1p - cyp) / ry;
    const vx = (-x1p - cxp) / rx;
    const vy = (-y1p - cyp) / ry;
    const start = std.math.atan2(uy, ux);
    var delta = std.math.atan2(ux * vy - uy * vx, ux * vx + uy * vy);
    if (!sweep and delta > 0) delta -= 2 * std.math.pi;
    if (sweep and delta < 0) delta += 2 * std.math.pi;
    ellipseArcCubics(cr, cx, cy, rx, ry, phi, start, delta);
}

fn renderPath(cr: *c.cairo_t, d: []const u8) void {
    var it = NumIter{ .s = d };
    var cmd: u8 = 0;
    var x: f64 = 0;
    var y: f64 = 0;
    var sx: f64 = 0;
    var sy: f64 = 0;
    var last_cmd: u8 = 0;
    var ctrl_x: f64 = 0;
    var ctrl_y: f64 = 0;
    var steps: usize = 0;
    while (steps < 2048) : (steps += 1) {
        it.skipSep();
        if (it.i >= d.len) break;
        const ch = d[it.i];
        var explicit = false;
        if (std.ascii.isAlphabetic(ch)) {
            cmd = ch;
            it.i += 1;
            explicit = true;
        } else if (cmd == 0) {
            break;
        }
        const u = std.ascii.toUpper(cmd);
        const rel = std.ascii.isLower(cmd);
        if (!explicit and u == 'Z') break;
        switch (u) {
            'M' => {
                const nx = it.num() orelse break;
                const ny = it.num() orelse break;
                const px = if (rel) x + nx else nx;
                const py = if (rel) y + ny else ny;
                c.cairo_move_to(cr, px, py);
                x = px;
                y = py;
                sx = px;
                sy = py;
                last_cmd = 'M';
                cmd = if (rel) 'l' else 'L';
            },
            'L' => {
                const nx = it.num() orelse break;
                const ny = it.num() orelse break;
                const px = if (rel) x + nx else nx;
                const py = if (rel) y + ny else ny;
                c.cairo_line_to(cr, px, py);
                x = px;
                y = py;
                last_cmd = 'L';
            },
            'H' => {
                const nx = it.num() orelse break;
                x = if (rel) x + nx else nx;
                c.cairo_line_to(cr, x, y);
                last_cmd = 'H';
            },
            'V' => {
                const ny = it.num() orelse break;
                y = if (rel) y + ny else ny;
                c.cairo_line_to(cr, x, y);
                last_cmd = 'V';
            },
            'C' => {
                const x1 = it.num() orelse break;
                const y1 = it.num() orelse break;
                const x2 = it.num() orelse break;
                const y2 = it.num() orelse break;
                const nx = it.num() orelse break;
                const ny = it.num() orelse break;
                const ax = if (rel) x + x1 else x1;
                const ay = if (rel) y + y1 else y1;
                const bx = if (rel) x + x2 else x2;
                const by = if (rel) y + y2 else y2;
                const px = if (rel) x + nx else nx;
                const py = if (rel) y + ny else ny;
                c.cairo_curve_to(cr, ax, ay, bx, by, px, py);
                ctrl_x = bx;
                ctrl_y = by;
                x = px;
                y = py;
                last_cmd = 'C';
            },
            'S' => {
                const x2 = it.num() orelse break;
                const y2 = it.num() orelse break;
                const nx = it.num() orelse break;
                const ny = it.num() orelse break;
                const ax = if (last_cmd == 'C' or last_cmd == 'S') 2 * x - ctrl_x else x;
                const ay = if (last_cmd == 'C' or last_cmd == 'S') 2 * y - ctrl_y else y;
                const bx = if (rel) x + x2 else x2;
                const by = if (rel) y + y2 else y2;
                const px = if (rel) x + nx else nx;
                const py = if (rel) y + ny else ny;
                c.cairo_curve_to(cr, ax, ay, bx, by, px, py);
                ctrl_x = bx;
                ctrl_y = by;
                x = px;
                y = py;
                last_cmd = 'S';
            },
            'Q' => {
                const qx = it.num() orelse break;
                const qy = it.num() orelse break;
                const nx = it.num() orelse break;
                const ny = it.num() orelse break;
                const aqx = if (rel) x + qx else qx;
                const aqy = if (rel) y + qy else qy;
                const px = if (rel) x + nx else nx;
                const py = if (rel) y + ny else ny;
                quadraticTo(cr, x, y, aqx, aqy, px, py);
                ctrl_x = aqx;
                ctrl_y = aqy;
                x = px;
                y = py;
                last_cmd = 'Q';
            },
            'T' => {
                const nx = it.num() orelse break;
                const ny = it.num() orelse break;
                const qx = if (last_cmd == 'Q' or last_cmd == 'T') 2 * x - ctrl_x else x;
                const qy = if (last_cmd == 'Q' or last_cmd == 'T') 2 * y - ctrl_y else y;
                const px = if (rel) x + nx else nx;
                const py = if (rel) y + ny else ny;
                quadraticTo(cr, x, y, qx, qy, px, py);
                ctrl_x = qx;
                ctrl_y = qy;
                x = px;
                y = py;
                last_cmd = 'T';
            },
            'A' => {
                const rx = it.num() orelse break;
                const ry = it.num() orelse break;
                const rot = it.num() orelse break;
                const large_f = it.num() orelse break;
                const sweep_f = it.num() orelse break;
                const nx = it.num() orelse break;
                const ny = it.num() orelse break;
                const px = if (rel) x + nx else nx;
                const py = if (rel) y + ny else ny;
                arcTo(cr, x, y, rx, ry, rot, large_f != 0, sweep_f != 0, px, py);
                x = px;
                y = py;
                last_cmd = 'A';
            },
            'Z' => {
                c.cairo_close_path(cr);
                x = sx;
                y = sy;
                last_cmd = 'Z';
            },
            else => break,
        }
    }
}
