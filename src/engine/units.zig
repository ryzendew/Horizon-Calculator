//! Unit conversion tables and currency (spec §8.8). Linear categories
//! convert through a base unit with `base = v*factor + offset` (offset
//! only used by temperature). Fuel economy is inverse (km/L base).
//! Currency rates are USD-per-unit, overridable from the state cache.

const std = @import("std");

pub const Unit = struct {
    name: []const u8,
    symbol: []const u8,
    factor: f64,
    offset: f64 = 0,
};

pub const Category = struct {
    name: []const u8,
    units: []const Unit,
    inverse: bool = false,
};

pub const categories: []const Category = &.{
    .{
        .name = "Length",
        .units = &.{
            .{ .name = "Millimetre", .symbol = "mm", .factor = 0.001 },
            .{ .name = "Centimetre", .symbol = "cm", .factor = 0.01 },
            .{ .name = "Metre", .symbol = "m", .factor = 1 },
            .{ .name = "Kilometre", .symbol = "km", .factor = 1000 },
            .{ .name = "Inch", .symbol = "in", .factor = 0.0254 },
            .{ .name = "Foot", .symbol = "ft", .factor = 0.3048 },
            .{ .name = "Yard", .symbol = "yd", .factor = 0.9144 },
            .{ .name = "Mile", .symbol = "mi", .factor = 1609.344 },
        },
    },
    .{
        .name = "Area",
        .units = &.{
            .{ .name = "Square centimetre", .symbol = "cm²", .factor = 0.0001 },
            .{ .name = "Square metre", .symbol = "m²", .factor = 1 },
            .{ .name = "Hectare", .symbol = "ha", .factor = 10000 },
            .{ .name = "Square kilometre", .symbol = "km²", .factor = 1e6 },
            .{ .name = "Square inch", .symbol = "in²", .factor = 0.00064516 },
            .{ .name = "Square foot", .symbol = "ft²", .factor = 0.09290304 },
            .{ .name = "Acre", .symbol = "ac", .factor = 4046.8564224 },
        },
    },
    .{
        .name = "Volume",
        .units = &.{
            .{ .name = "Millilitre", .symbol = "mL", .factor = 1e-6 },
            .{ .name = "Litre", .symbol = "L", .factor = 1e-3 },
            .{ .name = "Cubic metre", .symbol = "m³", .factor = 1 },
            .{ .name = "Teaspoon", .symbol = "tsp", .factor = 4.92892159375e-6 },
            .{ .name = "Tablespoon", .symbol = "tbsp", .factor = 1.4786764375e-5 },
            .{ .name = "Cup", .symbol = "cup", .factor = 2.365882365e-4 },
            .{ .name = "US gallon", .symbol = "gal", .factor = 3.785411784e-3 },
        },
    },
    .{
        .name = "Mass",
        .units = &.{
            .{ .name = "Gram", .symbol = "g", .factor = 0.001 },
            .{ .name = "Kilogram", .symbol = "kg", .factor = 1 },
            .{ .name = "Tonne", .symbol = "t", .factor = 1000 },
            .{ .name = "Ounce", .symbol = "oz", .factor = 0.028349523125 },
            .{ .name = "Pound", .symbol = "lb", .factor = 0.45359237 },
        },
    },
    .{
        .name = "Temperature",
        .units = &.{
            .{ .name = "Celsius", .symbol = "°C", .factor = 1, .offset = 0 },
            .{ .name = "Fahrenheit", .symbol = "°F", .factor = 5.0 / 9.0, .offset = -32.0 * 5.0 / 9.0 },
            .{ .name = "Kelvin", .symbol = "K", .factor = 1, .offset = -273.15 },
        },
    },
    .{
        .name = "Speed",
        .units = &.{
            .{ .name = "Kilometres per hour", .symbol = "km/h", .factor = 1.0 / 3.6 },
            .{ .name = "Metres per second", .symbol = "m/s", .factor = 1 },
            .{ .name = "Miles per hour", .symbol = "mph", .factor = 0.44704 },
            .{ .name = "Knot", .symbol = "kn", .factor = 0.5144444444444445 },
        },
    },
    .{
        .name = "Time",
        .units = &.{
            .{ .name = "Millisecond", .symbol = "ms", .factor = 0.001 },
            .{ .name = "Second", .symbol = "s", .factor = 1 },
            .{ .name = "Minute", .symbol = "min", .factor = 60 },
            .{ .name = "Hour", .symbol = "h", .factor = 3600 },
            .{ .name = "Day", .symbol = "d", .factor = 86400 },
            .{ .name = "Week", .symbol = "wk", .factor = 604800 },
        },
    },
    .{
        .name = "Data",
        .units = &.{
            .{ .name = "Byte", .symbol = "B", .factor = 1 },
            .{ .name = "Kilobyte", .symbol = "KB", .factor = 1000 },
            .{ .name = "Megabyte", .symbol = "MB", .factor = 1e6 },
            .{ .name = "Gigabyte", .symbol = "GB", .factor = 1e9 },
            .{ .name = "Kibibyte", .symbol = "KiB", .factor = 1024 },
            .{ .name = "Mebibyte", .symbol = "MiB", .factor = 1024 * 1024 },
            .{ .name = "Gibibyte", .symbol = "GiB", .factor = 1024 * 1024 * 1024 },
        },
    },
    .{
        .name = "Energy",
        .units = &.{
            .{ .name = "Joule", .symbol = "J", .factor = 1 },
            .{ .name = "Kilojoule", .symbol = "kJ", .factor = 1000 },
            .{ .name = "Calorie", .symbol = "cal", .factor = 4.184 },
            .{ .name = "Kilocalorie", .symbol = "kcal", .factor = 4184 },
            .{ .name = "Watt-hour", .symbol = "Wh", .factor = 3600 },
            .{ .name = "Kilowatt-hour", .symbol = "kWh", .factor = 3.6e6 },
        },
    },
    .{
        .name = "Power",
        .units = &.{
            .{ .name = "Watt", .symbol = "W", .factor = 1 },
            .{ .name = "Kilowatt", .symbol = "kW", .factor = 1000 },
            .{ .name = "Horsepower", .symbol = "hp", .factor = 745.699872 },
        },
    },
    .{
        .name = "Pressure",
        .units = &.{
            .{ .name = "Pascal", .symbol = "Pa", .factor = 1 },
            .{ .name = "Kilopascal", .symbol = "kPa", .factor = 1000 },
            .{ .name = "Bar", .symbol = "bar", .factor = 1e5 },
            .{ .name = "Psi", .symbol = "psi", .factor = 6894.757293168361 },
            .{ .name = "Atmosphere", .symbol = "atm", .factor = 101325 },
        },
    },
    .{
        .name = "Angle",
        .units = &.{
            .{ .name = "Degree", .symbol = "°", .factor = 1 },
            .{ .name = "Radian", .symbol = "rad", .factor = 57.29577951308232 },
            .{ .name = "Gradian", .symbol = "grad", .factor = 0.9 },
        },
    },
    .{
        .name = "Fuel economy",
        .inverse = true,
        .units = &.{
            .{ .name = "Kilometres per litre", .symbol = "km/L", .factor = 1 },
            .{ .name = "Litres per 100 km", .symbol = "L/100km", .factor = 1 },
            .{ .name = "Miles per gallon (US)", .symbol = "mpg", .factor = 0.425143707 },
        },
    },
};

pub const Currency = struct {
    code: []const u8,
    symbol: []const u8,
    name: []const u8,
};

pub const currencies = [_]Currency{
    .{ .code = "USD", .symbol = "$", .name = "US Dollar" },
    .{ .code = "EUR", .symbol = "€", .name = "Euro" },
    .{ .code = "GBP", .symbol = "£", .name = "Pound Sterling" },
    .{ .code = "JPY", .symbol = "¥", .name = "Yen" },
    .{ .code = "CHF", .symbol = "CHF", .name = "Swiss Franc" },
    .{ .code = "CAD", .symbol = "C$", .name = "Canadian Dollar" },
    .{ .code = "AUD", .symbol = "A$", .name = "Australian Dollar" },
};

/// Built-in rates (USD per unit), used until a cache file is present.
pub const builtin_rates = [_]f64{ 1.0, 1.08, 1.27, 0.0066, 1.13, 0.74, 0.66 };
pub const builtin_rates_date: []const u8 = "2026-01-01 (built-in)";

/// Category index of the currency pseudo-category.
pub const currency_cat: usize = categories.len;

pub fn categoryCount() usize {
    return categories.len + 1;
}

pub fn unitCount(cat: usize) usize {
    if (cat == currency_cat) return currencies.len;
    return categories[cat].units.len;
}

pub fn unitSymbol(cat: usize, idx: usize) []const u8 {
    if (cat == currency_cat) return currencies[idx].symbol;
    return categories[cat].units[idx].symbol;
}

pub fn unitName(cat: usize, idx: usize) []const u8 {
    if (cat == currency_cat) return currencies[idx].name;
    return categories[cat].units[idx].name;
}

pub fn categoryName(cat: usize) []const u8 {
    if (cat == currency_cat) return "Currency";
    return categories[cat].name;
}

pub fn convert(cat: usize, from: usize, to: usize, v: f64, rates: *const [currencies.len]f64) f64 {
    if (cat == currency_cat) {
        return v * rates[from] / rates[to];
    }
    const c = categories[cat];
    if (c.inverse) {
        const base = fuelToBase(from, v);
        return fuelFromBase(to, base);
    }
    const fu = c.units[from];
    const tu = c.units[to];
    const base_val = v * fu.factor + fu.offset;
    return (base_val - tu.offset) / tu.factor;
}

fn fuelToBase(idx: usize, v: f64) f64 {
    return switch (idx) {
        0 => v, // km/L
        1 => if (v == 0) std.math.inf(f64) else 100.0 / v, // L/100km
        else => v * 0.425143707, // mpg
    };
}

fn fuelFromBase(idx: usize, base: f64) f64 {
    return switch (idx) {
        0 => base,
        1 => if (base == 0) std.math.inf(f64) else 100.0 / base,
        else => base / 0.425143707,
    };
}

test "units: spot checks (§10)" {
    const t = std.testing;
    const rates = builtin_rates;
    // Length: 1 mi = 1609.344 m (cat 0: mi idx7 -> m idx2)
    try t.expectApproxEqAbs(@as(f64, 1609.344), convert(0, 7, 2, 1, &rates), 1e-9);
    // Temperature: 100 C = 212 F (cat 4: C0 -> F1), 0 C = 273.15 K
    try t.expectApproxEqAbs(@as(f64, 212), convert(4, 0, 1, 100, &rates), 1e-9);
    try t.expectApproxEqAbs(@as(f64, 273.15), convert(4, 0, 2, 0, &rates), 1e-9);
    try t.expectApproxEqAbs(@as(f64, 0), convert(4, 2, 0, 273.15, &rates), 1e-9);
    // Data: 1 MiB = 1048576 B
    try t.expectApproxEqAbs(@as(f64, 1048576), convert(7, 5, 0, 1, &rates), 1e-6);
    // Fuel inverse: 10 L/100km = 10 km/L = ~23.52 mpg
    try t.expectApproxEqAbs(@as(f64, 10), convert(12, 1, 0, 10, &rates), 1e-9);
    // Currency via USD: 100 EUR at 1.08 -> 108 USD
    try t.expectApproxEqAbs(@as(f64, 108), convert(currency_cat, 1, 0, 100, &rates), 1e-9);
    // Round trip A->B->A within tolerance for every linear category.
    var cat: usize = 0;
    while (cat < categories.len) : (cat += 1) {
        if (categories[cat].inverse) continue;
        const back = convert(cat, 1, 0, convert(cat, 0, 1, 42.5, &rates), &rates);
        try t.expectApproxEqAbs(@as(f64, 42.5), back, 1e-6);
    }
}
