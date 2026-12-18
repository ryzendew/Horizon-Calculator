# Horizon Calculator

A desktop calculator for Wayland, written in Zig. It uses exact 34-digit
decimal arithmetic for basic operations and Cairo software rendering for the
UI, so it runs without a GPU.

## Requirements

- Zig 0.17.1 (the build script can fetch the pinned toolchain)
- wayland-client and wayland-cursor
- xkbcommon
- cairo

`./build.sh deps` installs the build dependencies on Arch, Fedora and
Debian-based systems.

## Build

```sh
./build.sh build        # ReleaseFast build to zig-out/bin
./build.sh install      # install to /usr (uses sudo/pkexec)
./build.sh test         # run unit tests
```

Plain Zig commands work too:

```sh
zig build
zig build run
zig build run-cli
zig build test
```

The build produces `horizon-calc` and the terminal version `horizon-calc-cli`.

## Modes

The mode rail on the left switches between nine views:

- **Basic**: four-function calculator with percent and sign toggle.
- **Sci**: scientific keypad, live expression preview, history sidebar,
  angle modes, memory, 2nd layer and an RPN toggle.
- **Prog**: binary, octal, decimal and hexadecimal entry with 8/16/32/64-bit
  words, signed/unsigned modes, bitwise operations, shifts and a bit view.
- **Conv**: unit and currency conversion.
- **Notes**: a notebook-styled editor with click-to-place caret, arrow-key
  navigation and an optional variables sidebar. Lines can be arithmetic,
  variable assignments (`rent = 1450`), or solver commands (`solve x^2-2, 1`).
  Toolbar chips insert checkable todo items (`- [ ] task`, click the box to
  tick it off) and pipe tables (`| a | b |`, with `+Row`, `+Col` and `-Row`
  editing). Long lines word-wrap inside the page, and math results stay in a
  dedicated right-hand column so they never overlap the text. Notes can also
  be opened from the Notes button in the header as a notebook drawer; the
  window widens outward beside the current mode to make room for it instead
  of covering the calculator.
- **Date**: date difference, age, weekday, day of year and date shifts, plus
  duration arithmetic.
- **Fin**: TVM registers, amortization schedules, NPV and IRR.
- **Stats**: one-variable statistics, linear regression, normal and binomial
  distributions.
- **Time**: duration and clock arithmetic plus timezone conversion.

The window is fixed-size and floating. Maximize, tiling and fullscreen
requests are refused. Background blur is used when the compositor supports
`ext-background-effect-v1`, with the blur radius set through
`tessel_blur_manager_v1` when available.

## Keyboard

Digits and operators work as expected. Enter evaluates, Backspace deletes,
Escape clears.

- `Ctrl+1` to `Ctrl+9`: switch modes in rail order
- `Tab` / arrow keys, `Enter` or `Space`: focus and activate controls
- `Ctrl+C` / `Ctrl+V`: copy result / paste
- `Ctrl+Z` / `Ctrl+Y`: undo / redo
- `Ctrl+M`: recall memory (`Ctrl+Shift+M` clears it)
- `Ctrl+H`: history popover in Basic mode
- `F1`: shortcut help
- `s c t l n p r`: scientific shortcuts in Sci mode (`Shift` gives trig inverses)

## Terminal version

`horizon-calc-cli` shares the same calculation engine and accepts space
separated tokens:

```text
2 + 3 =
30 sin
pi
date 2026-12-14 2024-02-28
time 01:30:00 + 02:45:00
npv 10 -50 16 16 16 16 20
irr -100 230 -132
stats 2 4 4 4 5 5 7 9
solve x^2-2, 1
```

## Files

Configuration lives in `~/.config/horizon-calculator/` (or
`$XDG_CONFIG_HOME/horizon-calculator/`):

- `config.toml`: general settings such as mode, angle, notation, scheme,
  glass level and locale
- `notes.toml`: notes as a TOML `notes = [...]` array, one entry per note.
  First run seeds a starter set of notes.

Runtime state lives in `~/.local/state/horizon-calculator/`: `history.jsonl`,
`window.json`, `variables.json`, `finance.json`, `stats.json` and
`rates.json`.

Colors follow `~/.config/event-horizon/horizon-calculator-matugen.conf` when
present and reload automatically when the file changes.

Diagnostics are written to `horizon-calc.log` next to the binary. Set
`HORIZON_CALC_LOG=0` to keep them on stderr.

## Layout

```text
src/app/calculator/   GUI entry, state/layout/input, cairo drawing
src/cli/              terminal front end
src/engine/           decimal math, parser, calculator state, modes, persistence
src/platform/         Wayland, SHM buffers, cairo surface, input
src/theme/            palette and alpha tiers
src/protocol/         Wayland protocol bindings
src/resources/        desktop entry, icon and Lucide icons
```
