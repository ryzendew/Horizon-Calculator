//! Scientific key set. Standard keys reuse the popup's `engine.Key` and
//! `keypad.keyAtGrid`; only the 5x5 scientific block is new here.

pub const Angle = enum {
    rad,
    deg,
    grad,

    pub fn next(self: Angle) Angle {
        return switch (self) {
            .rad => .deg,
            .deg => .grad,
            .grad => .rad,
        };
    }
};

pub const SciKey = enum {
    lparen,
    rparen,
    mc,
    mr,
    mplus,
    mminus,
    second,
    sq,
    cube,
    pow,
    exp,
    two_pow,
    recip,
    sqrt,
    cbrt,
    ln,
    log,
    fact,
    sin,
    cos,
    tan,
    asin,
    acos,
    atan,
    e_const,
    angle,
    sinh,
    cosh,
    tanh,
    asinh,
    acosh,
    atanh,
    pi,
};

pub const sci_cols: usize = 5;
pub const sci_rows: usize = 5;

const base = [sci_cols * sci_rows]SciKey{
    .lparen, .rparen, .mc,   .mplus, .mminus,
    .second, .sq,     .cube, .pow,   .exp,
    .recip,  .sqrt,   .cbrt, .ln,    .log,
    .fact,   .sin,    .cos,  .tan,   .e_const,
    .angle,  .sinh,   .cosh, .tanh,  .pi,
};

/// Key at a grid cell for the current 2nd-layer state.
pub fn sciAt(col: usize, row: usize, second: bool) SciKey {
    const k = base[row * sci_cols + col];
    return if (second) alt(k) else k;
}

fn alt(k: SciKey) SciKey {
    return switch (k) {
        .mc => .mr,
        .exp => .two_pow,
        .sin => .asin,
        .cos => .acos,
        .tan => .atan,
        .sinh => .asinh,
        .cosh => .acosh,
        .tanh => .atanh,
        else => k,
    };
}

pub fn label(k: SciKey, angle: Angle) []const u8 {
    return switch (k) {
        .lparen => "(",
        .rparen => ")",
        .mc => "mc",
        .mr => "mr",
        .mplus => "m+",
        .mminus => "m\u{2212}",
        .second => "2nd",
        .sq => "x\u{00B2}",
        .cube => "x\u{00B3}",
        .pow => "x\u{02B8}",
        .exp => "e\u{02E3}",
        .two_pow => "2\u{02E3}",
        .recip => "1/x",
        .sqrt => "\u{00B2}\u{221A}x",
        .cbrt => "\u{00B3}\u{221A}x",
        .ln => "ln",
        .log => "log",
        .fact => "x!",
        .sin => "sin",
        .cos => "cos",
        .tan => "tan",
        .asin => "sin\u{207B}\u{00B9}",
        .acos => "cos\u{207B}\u{00B9}",
        .atan => "tan\u{207B}\u{00B9}",
        .e_const => "e",
        .angle => switch (angle) {
            .rad => "Rad",
            .deg => "Deg",
            .grad => "Grad",
        },
        .sinh => "sinh",
        .cosh => "cosh",
        .tanh => "tanh",
        .asinh => "sinh\u{207B}\u{00B9}",
        .acosh => "cosh\u{207B}\u{00B9}",
        .atanh => "tanh\u{207B}\u{00B9}",
        .pi => "\u{03C0}",
    };
}

test "keys: 2nd layer swaps exactly the documented keys" {
    const t = @import("std").testing;
    try t.expectEqual(SciKey.sin, sciAt(1, 3, false));
    try t.expectEqual(SciKey.asin, sciAt(1, 3, true));
    try t.expectEqual(SciKey.mr, sciAt(2, 0, true));
    try t.expectEqual(SciKey.sq, sciAt(1, 1, true));
}
