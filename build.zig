const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    // ── engine modules (shared by GUI and CLI) ─────────────────────────
    const decimal_mod = b.createModule(.{
        .root_source_file = b.path("src/engine/decimal.zig"),
        .target = target,
        .optimize = optimize,
    });
    const engine_mod = b.createModule(.{
        .root_source_file = b.path("src/engine/engine.zig"),
        .target = target,
        .optimize = optimize,
    });
    engine_mod.addImport("decimal", decimal_mod);

    const keys_mod = b.createModule(.{
        .root_source_file = b.path("src/engine/keys.zig"),
        .target = target,
        .optimize = optimize,
    });
    const units_mod = b.createModule(.{
        .root_source_file = b.path("src/engine/units.zig"),
        .target = target,
        .optimize = optimize,
    });

    const finance_mod = b.createModule(.{
        .root_source_file = b.path("src/engine/finance.zig"),
        .target = target,
        .optimize = optimize,
    });
    finance_mod.addImport("decimal", decimal_mod);

    const dates_mod = b.createModule(.{
        .root_source_file = b.path("src/engine/dates.zig"),
        .target = target,
        .optimize = optimize,
    });

    // C bindings (libc/POSIX + cairo declarations).
    const c_mod = b.createModule(.{
        .root_source_file = b.path("src/c/c.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    c_mod.addIncludePath(b.path("src/protocol"));
    c_mod.addIncludePath(b.path("src/c"));

    const timecalc_mod = b.createModule(.{
        .root_source_file = b.path("src/engine/timecalc.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    timecalc_mod.addImport("dates", dates_mod);
    timecalc_mod.addImport("c", c_mod);

    const parser_mod = b.createModule(.{
        .root_source_file = b.path("src/engine/parser.zig"),
        .target = target,
        .optimize = optimize,
    });
    parser_mod.addImport("engine", engine_mod);
    parser_mod.addImport("keys", keys_mod);
    parser_mod.addImport("decimal", decimal_mod);

    const solve_mod = b.createModule(.{
        .root_source_file = b.path("src/engine/solve.zig"),
        .target = target,
        .optimize = optimize,
    });
    solve_mod.addImport("keys", keys_mod);
    solve_mod.addImport("parser", parser_mod);
    solve_mod.addImport("decimal", decimal_mod);
    finance_mod.addImport("solve", solve_mod);

    const notes_mod = b.createModule(.{
        .root_source_file = b.path("src/engine/notes.zig"),
        .target = target,
        .optimize = optimize,
    });

    const calc_mod = b.createModule(.{
        .root_source_file = b.path("src/engine/calc_state.zig"),
        .target = target,
        .optimize = optimize,
    });
    calc_mod.addImport("engine", engine_mod);
    calc_mod.addImport("keys", keys_mod);
    calc_mod.addImport("parser", parser_mod);
    calc_mod.addImport("decimal", decimal_mod);
    calc_mod.addImport("dates", dates_mod);
    calc_mod.addImport("timecalc", timecalc_mod);
    calc_mod.addImport("finance", finance_mod);
    calc_mod.addImport("solve", solve_mod);
    calc_mod.addImport("notes", notes_mod);

    // ── persistence + theme ────────────────────────────────────────────
    const persist_mod = b.createModule(.{
        .root_source_file = b.path("src/engine/persist.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    const stats_mod = b.createModule(.{
        .root_source_file = b.path("src/engine/stats.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    stats_mod.addImport("decimal", decimal_mod);
    stats_mod.addImport("c", c_mod);
    calc_mod.addImport("stats", stats_mod);

    persist_mod.addImport("keys", keys_mod);
    persist_mod.addImport("decimal", decimal_mod);
    persist_mod.addImport("units", units_mod);
    persist_mod.addImport("c", c_mod);

    const theme_mod = b.createModule(.{
        .root_source_file = b.path("src/theme/theme.zig"),
        .target = target,
        .optimize = optimize,
    });

    // ── platform (Wayland + cairo, CPU-only) ───────────────────────────
    const platform_mod = b.createModule(.{
        .root_source_file = b.path("src/platform/wayland.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    platform_mod.addImport("c", c_mod);

    // ── GUI ────────────────────────────────────────────────────────────
    const gui_mod = b.createModule(.{
        .root_source_file = b.path("src/app/calculator/main.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    const lucide_mod = b.createModule(.{
        .root_source_file = b.path("src/resources/lucide/icons.zig"),
        .target = target,
        .optimize = optimize,
    });
    gui_mod.addImport("lucide", lucide_mod);
    gui_mod.addImport("platform", platform_mod);
    gui_mod.addImport("calc", calc_mod);
    gui_mod.addImport("engine", engine_mod);
    gui_mod.addImport("keys", keys_mod);
    gui_mod.addImport("parser", parser_mod);
    gui_mod.addImport("persist", persist_mod);
    gui_mod.addImport("theme", theme_mod);
    gui_mod.addImport("units", units_mod);
    gui_mod.addIncludePath(b.path("src/protocol"));
    gui_mod.addIncludePath(b.path("src/c"));
    gui_mod.addCSourceFiles(.{
        .files = &.{
            "src/protocol/xdg-shell-client-protocol.c",
            "src/protocol/xdg-decoration-unstable-v1-client-protocol.c",
            "src/protocol/fractional-scale-v1-client-protocol.c",
            "src/protocol/viewporter-client-protocol.c",
            "src/protocol/ext-background-effect-v1-client-protocol.c",
            "src/protocol/tessel-blur-v1-client-protocol.c",
            "src/protocol/text-input-unstable-v3-client-protocol.c",
        },
        .flags = &.{ "-std=c11", "-Wno-unused-function" },
    });
    gui_mod.linkSystemLibrary("wayland-client", .{});
    gui_mod.linkSystemLibrary("wayland-cursor", .{});
    gui_mod.linkSystemLibrary("xkbcommon", .{});
    gui_mod.linkSystemLibrary("cairo", .{});

    const gui_exe = b.addExecutable(.{
        .name = "horizon-calc",
        .root_module = gui_mod,
    });
    b.installArtifact(gui_exe);

    const gui_run = b.addRunArtifact(gui_exe);
    gui_run.step.dependOn(b.getInstallStep());
    const gui_run_step = b.step("run", "Run the calculator (GUI)");
    gui_run_step.dependOn(&gui_run.step);

    // ── CLI ────────────────────────────────────────────────────────────
    const cli_mod = b.createModule(.{
        .root_source_file = b.path("src/cli/main.zig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    cli_mod.addImport("calc", calc_mod);
    cli_mod.addImport("engine", engine_mod);
    cli_mod.addImport("persist", persist_mod);
    cli_mod.addImport("dates", dates_mod);
    cli_mod.addImport("timecalc", timecalc_mod);
    cli_mod.addImport("finance", finance_mod);
    cli_mod.addImport("stats", stats_mod);
    cli_mod.addImport("solve", solve_mod);

    const cli_exe = b.addExecutable(.{
        .name = "horizon-calc-cli",
        .root_module = cli_mod,
    });
    b.installArtifact(cli_exe);

    const cli_run = b.addRunArtifact(cli_exe);
    cli_run.step.dependOn(b.getInstallStep());
    const cli_run_step = b.step("run-cli", "Run the calculator (terminal)");
    cli_run_step.dependOn(&cli_run.step);

    // ── tests ──────────────────────────────────────────────────────────
    const tests = b.addTest(.{ .root_module = calc_mod });
    const run_tests = b.addRunArtifact(tests);
    const timecalc_tests = b.addTest(.{ .root_module = timecalc_mod });
    const run_timecalc_tests = b.addRunArtifact(timecalc_tests);
    const test_step = b.step("test", "Run unit tests");
    test_step.dependOn(&run_tests.step);
    test_step.dependOn(&run_timecalc_tests.step);
}
