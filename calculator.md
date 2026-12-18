# Horizon Calculator — Specification

Status: M1–M9 implemented. M10–M19 below are planned phases, in order.
This file is the spec; code comments cite it as §n.

## 0. Global invariants (every phase)

- CPU-only. No GPU, Vulkan, or GL. GUI is Wayland + cairo software
  rendering with partial-damage repaints (target <0.1 ms/frame); idle
  windows do not redraw.
- Decimal core: 34-digit significand, half-even rounding. Transcendentals
  promote to `f64` with display snapping, as today. New numeric types
  (Rational, Complex) follow the same promotion pattern as parser `Value`.
- No-panic rule: adversarial input (paste, files, config) must produce a
  clean error or a documented fallback, never a crash, OOB access, or
  unbounded loop. Every new loop has an iteration cap (§3.4); every new
  buffer is bounded at the point of use, not by caller trust.
- Persistence: hand-parsed `config.toml`, atomic tmp+rename state writes,
  corrupt files quarantined to `.bad`. No telemetry; the only network use
  remains the opt-in currency-rate refresh.
- Diagnostics to `horizon-calc.log` next to the binary
  (`HORIZON_CALC_LOG=0` disables), truncated per launch.
- Unit tests run under `zig build test` (root module `calc`). New pure
  engine code goes in `src/engine/` modules imported by `calc` so its
  tests execute; GUI-only layout/drawing code is verified by build +
  manual/visual checks (application is not auto-launched by agents).

## 1. Architecture (existing, additions marked per phase)

```
src/app/calculator/   main.zig (entry, loop), app.zig (state/layout/input),
                      draw.zig (cairo rendering)
src/cli/              terminal REPL (shares engine state)
src/engine/           engine.zig (chain), decimal.zig, parser.zig (Pratt),
                      calc_state.zig (Calc: expr entry, RPN, programmer,
                      notes vars, undo), keys.zig, units.zig, persist.zig
src/theme/            palette types (+ DE matugen overlay)
src/platform/         Wayland/SHM/cairo, clipboard, IME, cursor
src/c/                generated C bindings
src/protocol/         Wayland protocol C sources
```

`build.zig` wires named modules (`decimal/engine/keys/units/parser/calc/
c/persist/theme/platform/gui/cli`). A new engine module follows the same
pattern: created in `build.zig`, imported by `calc` (and by `persist` only
where persistence needs its types), `link_libc` where it uses `c.*`.

## 2. Shipped modes (M1–M9)

| Phase | Mode | Notes |
|---|---|---|
| M1 | Basic (`simple`) | 300×510 fixed, chain ops, expression engine without preview |
| M2 | Scientific (`advanced`) | 5×5 sci grid, 2nd layer, angle Deg/Rad/Grad, memory, expression entry with live preview, history sidebar |
| M3 | Expression parser | precedence, implicit multiplication tighter than division, `-2^2=-4`, EE, unicode ops, postfix `! %`, `mod`, `log2` |
| M4 | Persistence (§9) | config/state/history/variables/notes/rates, DE matugen colours with live reload |
| M5 | Programmer | BIN/OCT/DEC/HEX, 8/16/32/64-bit, signed, bitwise/shift/rotate/swap, bit view |
| M6 | Convert | 12 linear/inverse unit categories + 7-currency rates (cache + opt-in refresh) |
| M7 | Platform | glass blur w/ opaque fallback, text-input-v3 IME, clipboard (§6.5), locale decimal comma |
| M8 | Appearance | light scheme, reduced motion, partial-damage rendering |
| M9 | Notes + RPN | line editor with variables (`rent = 1450`), RPN stack toggle in Scientific |

Error strings are distinct text (`Divide by zero`, `Not a real number`,
`Overflow`, `Invalid factorial`, `Too large`, `Unexpected token`, …).
New phases extend `ErrKind` only where a new distinct message is needed,
named in the phase.

## 3. Cross-cutting rules for M10+

### 3.1 Mode registry, sizes, shortcuts

Canonical mode order (segmented control + `Ctrl+digit`):

| # | Mode | Phase | Window | `HORIZON_CALC_MODE` / config `mode` |
|---|---|---|---|---|
| 1 | Basic | M1 | 300×510 fixed | `simple` / `basic` |
| 2 | Sci | M2 | 840×560 | `advanced` / `scientific` |
| 3 | Prog | M5 | 840×560 | `programmer` |
| 4 | Conv | M6 | 840×560 | `convert` |
| 5 | Notes | M9 | 840×560 | `notes` |
| 6 | Date | M10 | 840×560 | `date` |
| 7 | Fin | M11 | 840×560 | `fin` / `finance` |
| 8 | Stats | M12 | 840×560 | `stats` / `statistics` |
| 9 | Graph | M14 | 960×640 | `graph` / `graphing` |
| 0 | Matrix | M17 | 840×560 | `matrix` |
| — | Life | M19 | 840×560 | `life` (More-menu only, no Ctrl digit) |

Startup resolution stays: env override > last `window.json` mode >
config `mode` > Basic. `ModeName` in persist grows by the config names
above; existing names (`basic`, `scientific`, …) are unchanged.

### 3.2 Segmented control overflow

With >5 wide modes the existing 54 px segments no longer fit beside the
centered title. Rule: visible segments are the first five
(Basic…Notes) plus a `More` pill (same 54×28 geometry). `More` opens a
popover menu in the style of the Simple history popover, listing the
remaining modes (Date, Fin, Stats, Graph, Matrix, Life). When the active
mode is not visible, `More` renders inverted (same active style as
`2nd`/pending-op). Layout (`app.zig`) and drawing (`draw.zig`) must share
one segment table; hit-testing uses the same rects. `Ctrl+1..9,0` works
regardless of visibility. F1 help gains a line per new mode family.

### 3.3 Form-field pattern (Date, Fin, Stats, Life)

New form modes reuse one interaction pattern, modelled on Notes entry:

- Fields are single-line text (`YYYY-MM-DD`, plain decimals, expressions
  where stated). Click or Tab/arrows focuses a field; typing edits it
  (keyboard + the mode keypad where present); IME preedit/commit applies.
- A field is validated on commit (Enter, focus loss, or any compute).
  Invalid input leaves all computed state untouched and shows the phase's
  error note (same contract as paste, §6.5).
- Results update on every valid commit; there is no separate Calculate
  button except where a phase states one (solver, IRR scan).

### 3.4 Bounded-work caps

| Work | Cap |
|---|---|
| Matrix dimension | 6×6 |
| Stats list length | 150 values per list, 3 lists |
| Cash-flow list | 100 flows |
| Amortization schedule | 1200 periods computed, paged 12 at a time |
| Solver iterations | 100 (hybrid Newton/bisection, §M13) |
| IRR scan | bracket scan −99.9%…1000% at 0.1% steps (f64), roots refined by Newton |
| Graph sampling | 1 evaluation per plot pixel column (≤ plot width) |
| Fraction | `i128` numerator/denominator; overflow promotes to Decimal |
| All text fields | existing buffer sizes (expr 96, entry 48) unless a phase states otherwise |

### 3.5 CLI parity

Each phase states its CLI surface. Rule: engine-only features get CLI
tokens; Graph gets a table printer only (no ASCII plots).

---

## M10 — Date & Duration

New mode `date` (segment 6). Engine module `src/engine/dates.zig`,
imported by `calc` and `persist` (`persist.todayDays` delegates to it;
the duplicates move here: `parseIsoDays` from `calc_state.zig`, civil
conversion from `persist`).

### Engine

Proleptic Gregorian calendar, years 1–9999.

- `daysFromCivil(y,m,d) i64` — days since 1970-01-01 (Hinnant algorithm),
  validating month/day against month length incl. leap years.
- `civilFromDays(days) (y,m,d)` — exact inverse.
- `weekday(days) 0..6` — Monday=0: `((days mod 7) + 3) mod 7`
  (1970-01-01 was Thursday).
- `addDays(date, n)`, `addMonths(date, n)` (day clamped to month end),
  `addYears` via `addMonths(12n)`.
- `diffDays(a, b) = days(b) − days(a)` (signed, Actual).
- `ageOn(birth, on) (y, m, d)` — decrement method: whole years, then
  whole months, then remaining days. `on < birth` → error.
- Duration type: `parseDuration("HH:MM:SS")` / `formatDuration` —
  hours unbounded (≥0, also signed form `-HH:MM:SS`), minutes/seconds
  must be 0–59. Add/subtract durations; result renormalizes
  (`01:30:00 + 02:45:00 = 04:15:00`); overflow of i64 seconds → `Overflow`.

### UI

Two date fields A and B plus a duration pair when toggle `Duration` is
selected (§3.3 pattern). Results panel: signed day difference and
`w weeks + d days`, weekday of each date, day-of-year, and
`A + N days / months / years` rows for the add field. Age sub-result
when both dates present: `36 y 6 m 27 d` style. Invalid date →
note `Invalid date`, previous results kept.

No day-count conventions: 30/360 and Actual/360 are explicitly out of
scope (bond accrued interest is finance, not calendar arithmetic).

### Persistence / CLI / tests

- No new state (mode only, via existing `window.json`).
- CLI: `date 2026-12-14 2024-02-28` prints diff + weekday;
  `date +30d 2026-01-31` prints the shifted date.
- Vectors: `days(1970-01-01)=0`; `days(2000-01-01)=10957`;
  `2024-02-28 + 1d = 2024-02-29`; `2024-02-28 → 2024-03-01 = 2 days`;
  weekday(2026-12-14) = Monday; `2026-01-31 + 1 month = 2026-02-28`;
  age: born 1990-05-17, on 2026-12-14 → `36 y, 6 m, 27 d`;
  `1970-01-01 → 2026-12-14 = 20801 days`;
  invalid `2023-02-29` rejected; round-trip `civilFromDays(daysFromCivil(d)) == d`
  for a fixed sample incl. 1900-02-28, 2000-02-29, 9999-12-31.

---

## M11 — Financial

New mode `fin` (segment 7). Engine module `src/engine/finance.zig`
(Decimal TVM + schedules; `f64` only where stated).

### Conventions (researched)

- TVM sign convention (TI BA II Plus): inflows positive, outflows
  negative. Equation, solved for any one variable:

  ```
  PV·(1+r)^N + PMT·(1 + r·B)·((1+r)^N − 1)/r + FV = 0
  r = nominal annual rate / periods-per-year,  B = 0 ordinary (end), 1 due (beginning)
  ```

- `r = 0` special cases by limit (`PMT = −(PV+FV)/N`, etc.).
- periods/year ∈ {1, 2, 4, 12, 24, 26, 52, 365}, default 12
  (config `payments_per_year`). Nominal-divided-by-periods is the
  mortgage convention; no effective-rate conversion in this phase.
- Money *display* rounds half-up to cents (lender practice). TVM
  registers keep full Decimal precision; only the amortization schedule
  rounds per period (below). Documented divergence from servicers:
  cents-level over a full schedule is not guaranteed identical.

### TVM panel

Registers `N, I/Y %, PV, PMT, FV`, periods/year selector, ordinary/due
toggle, Solve-for selector (the register being solved). Closed forms for
`PV`, `PMT`, `FV`, `N` (logarithmic `N`: `N = ln((PMT − r·FV)/(PMT + r·PV)) / ln(1+r)`
with `r≠0`); `I/Y` solved numerically (bisection on r ∈ (−1, 10] per
period, ≤200 iterations, per §3.4 spirit — extracted/reused by M13).
Unsolvable sign patterns → note `No solution`.

Vectors (ordinary, 12/yr):

- PV=350000, FV=0, N=360, I/Y=6.5 → `PMT = −2212.24` (register −2212.2380822254)
- PV=0, PMT=−500, N=300, I/Y=8 → `FV = 475513.20` (475513.1973…)
- PMT=−1000, N=5, I/Y=10, FV=0 → `PV = 3790.786769…`
- Annuity-due flag multiplies the PMT annuity factor by `(1+r)`.

### Amortization panel

Inputs: principal, annual %, term (periods), extra per period (≥0).
Payment = closed-form PMT rounded half-up to cents. Per period:
`interest = round_half_up(balance·r, 2)`, `principal = payment − interest`,
extra principal applied after interest in the same period; final period
pays `balance + interest` so the balance lands on exactly 0.00.
If the (rounded) payment ≤ first period interest and extra = 0 →
error `Payment does not cover interest` (negative amortization is not
scheduled). Schedule viewer pages 12 rows (§3.3), yearly subtotal rows;
cap 1200 periods.

Vectors (12/yr, half-up cents):

- 1200 @ 12%, 12 mo → payment `106.62`, total interest `79.42`, final payment `106.60`
- Same + extra 10/mo → payoff month 11, total interest `72.68`, final `106.48`
- 350000 @ 6.5%, 360 mo → payment `2212.24`, total interest `446404.05`, 360 payments
- 0% rate: payment `principal/N`, interest 0 every period

### Cash-flow panel (NPV / IRR)

Flow list CF0…CFn entered per §3.3 (CF0 is t=0, undiscounted).

- `NPV = Σ CFt·(1+r)^−t` at entered discount %.
  Vector: Gerhardt flows `−50, 16, 16, 16, 16, 20` @10% → `13.1362736028` (display `13.14`).
- IRR: roots of NPV(r)=0 for r > −1. Scan per §3.4 (f64), refine each
  bracket by Newton, report **all** distinct roots found (sign changes
  bound the count; multiple/no IRR are real cases, researched):
  `(−100, 230, −132)` → `10%` and `20%`; Gerhardt → `19.5197%`;
  same-sign flows → `No IRR exists`. Display all roots, never silently pick one.

### Persistence / CLI / tests

- `finance.json`: TVM registers as strings, periods/year, due flag,
  flow list (≤100 strings). Config key `payments_per_year`.
- CLI: `npv 10 -50 16 16 16 16 20`, `irr -100 230 -132` (prints all roots).
- Tests: every vector above; `r=0` limits; due vs ordinary factor;
  schedule invariants (principal+interest=payment each row, final
  balance exactly 0, row count ≤ cap); invalid payments/yr rejected.

---

## M12 — Statistics & Probability

New mode `stats` (segment 8). Engine module `src/engine/stats.zig`.
Lists L1, L2, L3 (cap §3.4), entered as whitespace/comma numbers in an
§3.3 field or pasted (§6.5). Values stored as Decimal strings (exact
decimal input preserved); aggregates in Decimal, roots/`r` via the
existing f64 promotion + snapping.

### One-variable panel (list)

`n, Σx, Σx², mean, median, min, max, range, mode`, quartiles,
population `σ²/σ` (÷N) and sample `s²/s` (÷(n−1), Bessel; n≥2 else
line shows `—`). Definitions are fixed, not options:

- Median: middle of sorted list; even n → mean of the two middle values.
- Percentile/Q1/Q3: linear interpolation, type 7
  (`rank = p/100·(n−1)`, interpolate between neighbours — numpy/Excel
  PERCENTILE.INC semantics).
- Mode: most frequent value(s); if all values unique → `—`.

Vector `[2,4,4,4,5,5,7,9]`: n=8, Σx=40, mean=5, median=4.5, mode=4,
min=2, max=9, range=7, Q1=4, Q3=5.5, IQR=1.5, σ²=4, σ=2,
s²=32/7=4.5714285714, s=2.1380899353. Percentile check: P90 of 1..10 = 9.1.

### Two-variable panel (regression)

Paired lists (Lx, Ly same n). Least-squares line `y = a + b·x`:

```
b = (n·Σxy − Σx·Σy) / (n·Σx² − (Σx)²),   a = ȳ − b·x̄
r = (n·Σxy − Σx·Σy) / √((n·Σx²−(Σx)²)(n·Σy²−(Σy)²)),   r²
```

Σx² = (Σx)² in the denominator is computed in Decimal. ŷ(x0) for an
entered x0. `n<2` or zero denominator → `No regression` note.

Vector (x=2,3,5,7,9; y=4,5,7,10,15): b=1.5182926829, a=0.3048780488,
r=0.9795560971, r²=0.9595301473, ŷ(4)=6.3780487804.

### Probability panel

- Normal: `Φ(z)` standard-normal CDF; `P(a≤X≤b)` for entered μ,σ;
  inverse `Φ⁻¹(p)` for entered percentile. Accuracy: libm `erf` via `c`
  bindings where available (CDF display ≥9 significant digits);
  Abramowitz–Stegun 7.1.26 (|ε|≤7.5e−8 on erf) is *not* sufficient as
  the sole method. Inverse by bisection on Φ (≤200 iterations).
  Vectors: Φ(1)=0.8413447461, Φ(1.96)=0.9750021049,
  Φ⁻¹(0.975)=1.9599639845, P(−1≤Z≤1)=0.6826894921.
- Binomial: `P(X≤k)`, `P(X=k)` for n≤10000, computed by pmf recurrence
  `p(k+1)=p(k)·(n−k)/(k+1)·p/(1−p)` from `p(0)=(1−p)^n` in f64 with
  rescaling if p(0) underflows (compute from mode instead). Vector:
  n=10, p=0.5 → P(X≤3)=0.171875.

### Persistence / CLI / tests

- `stats.json`: three lists (arrays of numeric strings, ≤150 each).
- CLI: `stats 2 4 4 4 5 5 7 9` prints the one-var readout;
  `reg x… | y…` same pairing syntax as the panel input (defined at
  implementation, tested).
- Tests: all vectors above; empty list; n=1 sample-variance `—`;
  constant list σ=0; regression zero-denominator; percentile edges
  p=0/p=100; binomial k<0/k>n = 0/1.

---

## M13 — Equation Solver

Engine module `src/engine/solve.zig`, used by Notes, CLI, Finance
(M11 `I/Y`, refactored to this), and Graph CALC (M14). Not a mode.

### Method

Solve `f(x)=0` where `f` is a parser expression in variable `x`
(parsed once, evaluated repeatedly via `evalWithVars` with `x` a Var).

- Bracket given and `f(a)·f(b) ≤ 0`: safeguarded Newton — Newton step
  from current iterate, falling back to bisection whenever the step
  leaves the bracket or the derivative is 0/non-finite; bracket updated
  by sign each iteration. Guaranteed to strand a root in the bracket.
- Guess only (default x=1): plain Newton, central-difference derivative
  `h = 1e-6·max(1,|x|)`. Divergence (|x| growth past 1e15, non-finite,
  or 100 iterations without convergence) → `No solution found`
  (a converged iterate is a candidate, never claimed unique).
- Stop when `|Δx| ≤ 1e-12·(1+|x|)` **and** `|f(x)| ≤ 1e-10·(1+|f|scale)`,
  or bracket width < 1e-13·(1+|x|).
- Zero derivative is probed at a perturbed point: f unchanged there
  too → `Singular` (constant nonzero f); otherwise the iteration is
  abandoned as `No solution found` (e.g. `x²+1` at guess 0).

### UI / CLI

- Notes line: `solve <expr> [, <guess>]` or `solve <expr>, <a>, <b>`,
  where `<expr>` is `lhs=rhs` or bare expr (=0). Result replaces the
  line result: `x = 1.4142135624`. Intercepted before `evalLine`
  assignment rules.
- CLI: `solve x^2-2` / `solve x^2-2, 0, 2` prints `x = …` or the error.
- Vectors: `x²−2=0, guess 1 → 1.4142135623730951`;
  `x³−x−2=0, guess 2 → 1.5213797068045676`;
  bracket `[0,2]` on x²−2 identical result; `x²+1=0, guess 0` →
  `No solution found` (real Newton diverges/oscillates — must not hang).
- Multiple roots are *not* enumerated in this phase (Graph CALC finds
  roots per bracket; a scan-roots command is deferred, §M14 note).

Tests: vectors above; linear `2x+4` exact in 1 iteration; bracket with
no sign change and no guess → falls back to Newton from midpoint.

---

## M14 — Graphing

New mode `graph` (segment 9, 960×640). Engine `src/engine/graph.zig`
(pure sampling/window math, unit-tested); `draw.zig` renders samples.
Depends on M13 for CALC roots.

### Functions & window

- Up to 4 functions f1–f4, each an expression string (≤96 chars, parser
  syntax with `x`, notes variables visible). Enable toggle per function.
  Colour order from palette tokens only: accent, orange, text@0.7,
  text@0.4 — no new hard-coded hues.
- Window `{xmin, xmax, ymin, ymax, xscl, yscl}`, default TI standard
  −10…10 both axes, scale 1 (researched TI-84 ZStandard). Editable via
  §3.3 numeric fields; `1 ≤ span` enforced per axis (reject degenerate).
  Tick labels use nice-number steps derived from xscl/yscl (given, not
  auto-scaled, in this phase). Buttons: `Std` (reset −10…10),
  `Fit` (y-range fit to finite samples at current x-range, padded 10%).
- Sampling: one evaluation per plot pixel column. Break the polyline on
  error, non-finite y, or `|Δy| > 2×plot_height` px between adjacent
  samples (asymptote detection always on — no false connector across a
  pole). Disabled/erroring functions draw nothing and show their parser
  error in the function list.

### Interaction

- Trace: pointer hover or ←/→ moves cursor to nearest sample on the
  topmost enabled function; readout `X=… Y=…`. Typing a value + Enter
  jumps the cursor to that x (clamped to window).
- Table: toggle shows `x, f1(x)…` rows from `xmin` step `xscl`, ≤40
  rows visible, scrollable; errors print the error text per cell.
- CALC (needs cursor x): `root` (M13 bracketed solve in
  `[x−step, x+step]`, step = window span/50), `min/max` (golden-section
  search on the same bracket, 60 iterations), `dy/dx` (central
  difference at cursor), `intersect` (M13 on fᵢ−fⱼ bracketed around
  cursor; needs 2 enabled functions).

### Persistence / CLI / tests

- `graph.json`: window fields + 4×{text, enabled}. Corrupt → defaults.
- CLI: `table <expr> <start> <step> <count>` (count ≤1000) prints rows.
  No ASCII graph.
- Tests (engine): window→pixel transform round-trip; sampling breaks at
  `1/x` pole and at `sqrt(x)` domain edge; `x²` on standard window
  sampled values at x=−10,0,10; Fit range for `x²` = [0,100] padded;
  expr error function yields zero samples, not a crash.

Deferred: parametric/polar/sequence plots, implicit equations,
scan-all-roots.

---

## M15 — Fractions (exact rational sub-mode)

Toggle pill `Frac` in Basic and Sci display wells (beside RPN), state in
`window.json` (`frac`), display style in config:

```
fraction_display = "improper"   # or "mixed" (default improper)
```

### Engine

New `src/engine/fraction.zig`: `Rational{ num: i128, den: i128 }`,
invariants `den > 0`, `gcd(|num|, den) = 1`, zero = `0/1`.
Ops `+ − × ÷`, integer powers (negative → reciprocal), comparison.
Parser `Value` gains `.frac` with promotion table:

| operands | result |
|---|---|
| frac ∘ frac | frac (overflow → Decimal, see below) |
| frac ∘ dec | Decimal (34-digit) |
| frac ∘ float (transcendental) | existing float→Decimal path |

Decimal inputs convert exactly (`0.1 → 1/10`; `1.25 → 5/4`) so
`0.1 + 0.2` in Frac mode is `3/10`. Division by zero rational → existing
`div_zero` error. `i128` overflow detected via `@mulWithOverflow` etc.
and promotes that operation to Decimal (value stays correct to 34
digits; display leaves fraction form). Mixed input `w_n/d` supported
(e.g. `1_1/2`), sign applies to the whole value.

Scope limit: fractions apply to the expression engine; the chain
fallback (when expression entry cannot start) stays Decimal, stated in
help text.

### Display

Improper: `p/q` (integers plain). Mixed: `w p/q` with sign outside
(`-7/3` → `-2 1/3`; `-1/3` → `-1/3`). A `≈` decimal line is *not*
auto-shown (toggle/digit entry shows Decimal normally).

Vectors: `1/3 + 1/6 = 1/2`; `(2/3)·(9/4) = 3/2` (mixed `1 1/2`);
`(1/2)^−2 = 4`; `0.1 = 1/10`; `355/113 ≈ 3.1415929203539825` as Decimal
promotion display; `1_1/2 + 1/2 = 2`.

### CLI / tests

- CLI: `frac on|off` toggles; expressions then print fractions.
- Tests: normalization (`2/4 → 1/2`, `-2/-4 → 1/2`), mixed formatting
  signs, decimal↔rational exactness, overflow promotion
  (`(10^20)²`-scale rationals), promotion table rows.

---

## M16 — Complex sub-mode

Toggle pill `i` in Sci display well (beside RPN/Frac), state in
`window.json` (`complex`). Not a top-level mode.

### Engine

Parser `Value` gains `.complex { re: Decimal, im: Decimal }`
(`src/engine/complex.zig`). `+ − × ÷` and integer powers are exact in
Decimal components; division by `(0,0)` → `div_zero`. Functions via
f64 pairs (`fromFloat` back, snapping as usual): `exp, ln, sqrt, ^`
(complex exponent), `sin/cos/tan, sinh/cosh/tanh, abs, arg, conj`.
Branch cuts are principal: `sqrt(−1) = i`; `ln` uses principal arg
`Arg ∈ (−π, π]`; non-integer powers are principal (`exp(w·ln z)`), so
in complex mode `(−8)^(1/3) = 1 + 1.7320508076i`, **not** the real-mode
odd root 2 — mode-dependent semantics, documented in help.

Entry: `i` is a built-in constant in complex mode (shadows a Notes
variable named `i` only while the toggle is on). GUI `i` pill appends
`i` to the expression. Angle mode applies to `arg` display and trig.

Display rect (default): `a + bi` / `a − bi`, zero parts omitted
(`3`, `4i`, `0`). Polar (config `complex_display = "polar"`):
`r∠θ`, θ in current angle mode.

Vectors: `(1+2i)(3−4i) = 11 + 2i`; `(1+2i)/(3−4i) = −0.2 + 0.4i`;
`|3+4i| = 5`; `arg(3+4i) = 53.1301023542°` (deg) `= 0.9272952180` (rad);
`conj(3+4i) = 3 − 4i`; `sqrt(−1) = i`;
`4e^(2πi/3) = −2 + 3.4641016151i` (rad input via `e^(…i)`).

### CLI / tests

- CLI: `complex on|off`; `i` tokens parse while on.
- Tests: vectors above; `z·conj(z) = |z|²` real; `1/i = −i`;
  branch-cut continuity either side of the negative real axis for `sqrt`.

---

## M17 — Matrix & Vector

New mode `matrix` (segment 0, Ctrl+0). Engine `src/engine/matrix.zig`:
`Matrix{ rows, cols: u8 (1…6), v: [36]Decimal }`, row-major.

### Operations

Add/subtract (same dims), multiply `A·B` (`A.cols == B.rows`), scalar
multiply, transpose, determinant, inverse. Determinant/inverse by
Gaussian elimination with partial pivoting in Decimal; a zero pivot
after search → `Singular matrix` error (distinct `ErrKind.singular`).
Dimension mismatches → note `Dimension mismatch`, results unchanged.
Vector cases are just shapes: dot = `(1×n)·(n×1) → 1×1`;
cross product offered only for 3×1 operands.

Vectors:

- `det[[1,2],[3,4]] = −2`; inverse `[[-2, 1], [1.5, -0.5]]`
- `[[1,2],[3,4]] · [[2,0],[1,3]] = [[4,6],[10,12]]`
- `det[[2,0,1],[1,3,2],[0,1,1]] = 3`
- `inv[[1,2],[2,4]]` → `Singular matrix`
- dot `[1,2,3]·[4,5,6] = 32`; cross `[1,2,3]×[4,5,6] = [−3, 6, −3]`
- `A · A⁻¹ = I` for the 2×2 and 3×3 cases (test invariant)

### UI / persistence / CLI

- Entry grid for A (dims selectors 1–6), B shown read-only unless
  swapped/computed; result grid separate. Cell focus + typing per §3.3;
  invalid cell text rejected without touching the matrix. Ops row:
  `A+B A−B A·B B·A k·A Aᵀ det` `A⁻¹` `Iₙ` `swap`, vector ops appear when
  shapes allow (`·` dot, `×` cross). Result becomes editable A via `→A`.
- `matrix.json`: A and B (dims + value strings), bounded by §3.4.
- CLI: `mdet 1,2;3,4`, `minv 1,2;3,4`, `mmul … | …`, `mtrn …` —
  rows separated by `;`, values by `,`; output one row per line,
  space-separated. Errors print the same strings as GUI.

---

## M18 — Convert II

Extends `units.zig`. Category `kind` flag grows from `inverse: bool`
to `enum{linear, inverse, decibel}` (colour handled below, not as a
category conversion).

### New linear categories (base unit first)

| Category | Units (factor to base) |
|---|---|
| Force (N) | kN 1000 · N 1 · dyn 1e−5 · kgf 9.80665 · lbf 4.4482216152605 · poundal 0.138254954376 |
| Torque (N·m) | kgf·m 9.80665 · lbf·ft 1.3558179483314 · lbf·in 0.1129848290276 · N·m 1 |
| Density (kg/m³) | lb/gal(US) 119.82642731689663 · lb/ft³ 16.01846337396014 · g/cm³ 1000 · kg/m³ 1 |
| Flow (m³/s) | gal/min(US) 6.30901964e−5 · m³/h 1/3600 · L/s 1e−3 · m³/s 1 |

Round-trip tests per category + spot values: `1 lbf = 4.4482216152605 N`,
`1 lbf·ft = 1.3558179483314 N·m`, `1 lb/ft³ = 16.018463374 kg/m³`.

### Level (dB) — logarithmic category

Units mW (base), µW, W, kW, dBm, dBW. Conversion: `mW = 10^(dBm/10)`,
`W = 10^(dBW/10)`, linear units by factor. Vectors: `0 dBm = 1 mW`,
`30 dBm = 1000 mW = 1 W`, `0 dBW = 1000 mW`. Invalid (non-finite) input
rejected per §3.3.

### Colour — Convert special case

Category `Colour` bypasses scalar `convert()`: entry is a hex value
(programmer digit keys 0–9A–F reused) or `r,g,b` integers; display
lines show HEX, RGB, HSL, HSV like the Programmer bases strip.
Formulas are the standard max/min definitions; hue = 0 when
max==min (greys). Engine `src/engine/colour.zig`, pure + tested.

Vectors: `#FF8000` → RGB(255,128,0), HSL(30.1176°, 100%, 50%), HSV(30.1176°, 100%, 100%);
`#808080` → HSL(0°, 0%, 50.1961%); `#000000`, `#FFFFFF` edges.

### Currencies 7 → 12

Add NZD, SEK, NOK, DKK, PLN (codes/symbols/names). Built-in fallback
rates must be taken from a dated source at implementation time, with
the date + source in a code comment replacing the current
`builtin_rates_date`; the opt-in refresh path is unchanged.

---

## M19 — Everyday (Life)

New mode `life` (More-menu only, §3.1). Form fields per §3.3, keypad +
keyboard. Sections:

- **Tip & split:** bill, tip % (presets 10/15/18/20/25 + custom), tax %
  (default 0), people (≥1). Outputs: tip, tax, total, per-person
  (total/people, half-up cents for display; unrounded internally).
  Vector: bill 84.20, tip 15%, tax 0, 3 people → tip `12.63`,
  total `96.83`, per-person `32.28`. Tax vector: 8.25% of 84.20 = `6.9465`.
- **Percent scenarios:** % of, % change `(new−old)/old`, markup
  `(price−cost)/cost`, discount. Vectors: 80→100 = `+25%`;
  cost 50 → price 65 markup `30%`.
- **BMI:** metric (kg, cm) or imperial (lb, in; `703·lb/in²`).
  Vector: 70 kg / 175 cm = `22.8571`; 154 lb / 69 in = `22.7393`.
  Display with category word (<18.5 under, <25 normal, <30 over, ≥30 obese).
- **BMR (Mifflin–St Jeor):** sex toggle, age, height, weight, activity
  multiplier ∈ {1.2, 1.375, 1.55, 1.725, 1.9}. Men: `10w + 6.25h − 5a + 5`;
  women: `… − 161` (w kg, h cm, a years). Vector: man 70/175/30 → `1648.75`;
  woman same → `1482.75`; TDEE = BMR × multiplier shown beside.

No persistence beyond mode. CLI: none (form mode; engine formulas are
one-liners in expression entry, e.g. tip is just `84.20*15%`).

Tests: engine-side pure functions in `life.zig` (tip/split, pct-change,
bmi, bmr) with the vectors above; people=0 and negative amounts rejected.

---

## Appendix — deferred / non-goals

- CAS: symbolic simplify, exact differentiate/integrate, symbolic solve.
- Graphing: parametric, polar, sequences, implicit curves; scan-all-roots.
- Solver: systems of equations as a UI (linear systems go through M17 inverse).
- Stats: weighted samples/regression, correlation matrices, RNG/sampling,
  chart rendering (histograms) beyond the M12 readouts.
- Finance: bonds/day-count (30/360, Actual/360), fees/PMI/escrow,
  adjustable rates, irregular-period schedules.
- Units: auto metric prefixes, squared/cubed derived-unit composition.
- Any cloud sync, accounts, or network beyond the existing opt-in rates refresh.
