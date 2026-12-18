//! Shared colour types for the calculator. Standalone version of the shell's
//! chrome_colors module: every fill is expressed as an RGB triple (0..1) so a
//! wallpaper / theme recolour can reach the window with no calculator-specific
//! colour code.

pub const Rgb = struct {
    r: f64,
    g: f64,
    b: f64,
};

pub const Chrome = struct {
    panel_fill: Rgb = .{ .r = 0.08, .g = 0.10, .b = 0.13 },
    text: Rgb = .{ .r = 0.92, .g = 0.92, .b = 0.95 },
    accent: Rgb = .{ .r = 0.90, .g = 0.90, .b = 0.90 },
};
