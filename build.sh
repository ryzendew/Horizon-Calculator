#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

# The local build cache regenerates from scratch and grows to several GB;
# keep it off the repo drive when a larger home is available.
export ZIG_LOCAL_CACHE_DIR="${ZIG_LOCAL_CACHE_DIR:-$HOME/.cache/zig-horizon-calculator}"

PREFIX="${PREFIX:-/usr}"
BIN_NAME="horizon-calc"
CLI_BIN_NAME="horizon-calc-cli"
BIN_PATH="zig-out/bin/${BIN_NAME}"
CLI_BIN_PATH="zig-out/bin/${CLI_BIN_NAME}"
DESKTOP_FILE="src/resources/horizon-calculator.desktop"
ICON_SRC="src/resources/Horizon-Calculator.svg"

# Required Zig series. The project builds only with this series (0.17.x).
ZIG_SERIES="${ZIG_SERIES:-0.17}"
ZIG_VERSION="${ZIG_VERSION:-0.17.1}"
ZIG_SHA256="${ZIG_SHA256:-3581863e3cbcfd0fce0efc682ce7e9e93da96668a977791d356a26d2a7e9b17a}"
TOOLCHAIN_DIR="${HT_TOOLCHAIN_DIR:-$ROOT_DIR/.toolchain}"
ZIG_BIN=""

usage() {
    cat <<'EOF'
Usage: ./build.sh [command]

Commands:
  deps           Install the minimal build tools for this distro
                 (Zig itself is managed by this script, see zig-toolchain)
  zig-toolchain  Download/update the Zig 0.17 toolchain into ./.toolchain
  build          Build Horizon Calculator (ReleaseFast, GUI + CLI)
  test           Run the unit tests (zig build test)
  run            Build and run Horizon Calculator
  install        Install the binaries, desktop file, and icon to PREFIX
                 (default: /usr)
  all            Check build tools, build, and offer system install (default)

Environment:
  PREFIX=/usr    Install prefix used by the install command (default: /usr)
  HT_CPU=LEVEL   x86-64 CPU level: v2, v3, v4, native, or baseline
                 (default: auto-detect highest supported level)
  ZIG=/path/zig  Use this Zig binary (must be the 0.17 series)
  ZIG_SERIES=0.17  Required Zig series (default: 0.17)
  ZIG_VERSION=VER  Pinned toolchain version (default: 0.17.1)
  ZIG_SHA256=SUM  Expected sha256 of the downloaded tarball
  HT_TOOLCHAIN_DIR=DIR  Where the downloaded toolchain is stored
                 (default: ./.toolchain)

Zig lookup order: $ZIG, ./.toolchain/current/zig, zig in PATH, then an
automatic download of ZIG_VERSION from ziglang.org.
EOF
}

log() {
    printf '[build.sh] %s\n' "$*"
}

die() {
    printf '[build.sh] error: %s\n' "$*" >&2
    exit 1
}

normalize_cpu() {
    local value="$1"
    case "$value" in
        v1|baseline|x86_64|x86_64_v1) printf 'baseline\n' ;;
        v2|v3|v4) printf 'x86_64_%s\n' "$value" ;;
        x86_64_v2|x86_64_v3|x86_64_v4) printf '%s\n' "$value" ;;
        native) printf 'native\n' ;;
        *) die "unknown CPU level: $value (use v2, v3, v4, native, or baseline)" ;;
    esac
}

# x86-64 microarchitecture levels as a rank, for override warnings.
level_rank() {
    case "$1" in
        baseline|x86_64) printf 1 ;;
        x86_64_v2) printf 2 ;;
        x86_64_v3) printf 3 ;;
        x86_64_v4) printf 4 ;;
        *) printf 0 ;;
    esac
}

detect_cpu_model() {
    local flags
    if [[ "$(uname -m)" != "x86_64" ]]; then
        printf '\n'
        return
    fi

    # Flags can span several lines on some kernels; gather them all.
    flags="$(awk '/^flags/{print}' /proc/cpuinfo 2>/dev/null || true)"
    if [[ -z "$flags" ]] && command -v lscpu >/dev/null 2>&1; then
        # Containers/VMs sometimes mask /proc/cpuinfo; lscpu still knows.
        flags="$(lscpu 2>/dev/null | awk -F: '/FLAGS|Flags/{print $0}' | head -1 || true)"
    fi
    if [[ -z "$flags" ]]; then
        printf 'baseline\n'
        return
    fi

    has_all() {
        local flag
        for flag in "$@"; do
            grep -qw -- "$flag" <<<"$flags" || return 1
        done
    }
    has_any() {
        local flag
        for flag in "$@"; do
            grep -qw -- "$flag" <<<"$flags" && return 0
        done
        return 1
    }

    if has_all avx512f avx512bw avx512cd avx512dq avx512vl; then
        printf 'x86_64_v4\n'
    elif has_all avx2 bmi1 bmi2 fma f16c movbe xsave && has_any lzcnt abm; then
        printf 'x86_64_v3\n'
    elif has_all ssse3 sse4_1 sse4_2 popcnt cx16 lahf_lm && has_any sse3 pni; then
        printf 'x86_64_v2\n'
    else
        printf 'baseline\n'
    fi
}

choose_cpu() {
    local request="${HT_CPU:-}"
    if [[ -n "$request" ]]; then
        if [[ "$(uname -m)" != "x86_64" ]]; then
            case "$request" in
                native|baseline) ;;
                *) die "CPU levels v2/v3/v4 only apply to x86_64; use HT_CPU=native on $(uname -m)" ;;
            esac
        fi
        local chosen
        chosen="$(normalize_cpu "$request")"
        # Warn when the forced level exceeds what this CPU supports: the
        # binary would fault with SIGILL on this very machine.
        if [[ "$(uname -m)" == "x86_64" && "$chosen" == x86_64_v* ]]; then
            local want have
            want="$(level_rank "$chosen")"
            have="$(level_rank "$(detect_cpu_model)")"
            if [[ "$want" -gt "$have" ]]; then
                log "warning: HT_CPU=$chosen exceeds this CPU (detected $(detect_cpu_model)); the binary may SIGILL here"
            fi
        fi
        printf '%s\n' "$chosen"
    else
        detect_cpu_model
    fi
}

detect_distro() {
    [[ -r /etc/os-release ]] || die "cannot read /etc/os-release"
    # shellcheck disable=SC1091
    . /etc/os-release
    DISTRO_ID="${ID:-unknown}"
    DISTRO_LIKE="${ID_LIKE:-}"
}

run_root() {
    if [[ "$(id -u)" -eq 0 ]]; then
        "$@"
    elif command -v sudo >/dev/null 2>&1; then
        sudo "$@"
    else
        die "need root privileges for: $*"
    fi
}

# Horizon Calculator links wayland-client/-cursor, xkbcommon and cairo,
# and compiles the Wayland protocol C sources, so their headers are
# needed at build time. Zig itself is fetched by this script.
install_deps() {
    detect_distro
    case " ${DISTRO_ID} ${DISTRO_LIKE} " in
        *" arch "*)
            log "Detected Arch Linux"
            run_root pacman -S --needed --noconfirm curl tar xz wayland libxkbcommon cairo
            ;;
        *" fedora "*|*" rhel "*|*" centos "*)
            log "Detected Fedora/RHEL-family distro (${DISTRO_ID})"
            run_root dnf install -y curl tar xz wayland-devel libxkbcommon-devel cairo-devel
            ;;
        *" debian "*|*" ubuntu "*)
            log "Detected Debian/Ubuntu-family distro (${DISTRO_ID})"
            run_root apt-get update
            run_root apt-get install -y curl tar xz-utils libwayland-dev libxkbcommon-dev libcairo2-dev
            ;;
        *)
            log "Unsupported distro '${DISTRO_ID}' (ID_LIKE='${DISTRO_LIKE}');"
            log "Horizon Calculator needs: curl, tar, xz, wayland/libxkbcommon/cairo development files (and sha256sum)."
            ;;
    esac
}

check_build_tools() {
    local tool
    for tool in curl tar sha256sum; do
        command -v "$tool" >/dev/null 2>&1 || die "'$tool' is required (run: ./build.sh deps)"
    done
}

# ---------------------------------------------------------------------------
# Zig toolchain management (requires the ${ZIG_SERIES}.x series)
# ---------------------------------------------------------------------------

zig_matches_series() {
    local bin="$1" ver
    [[ -x "$bin" ]] || return 1
    ver="$("$bin" version 2>/dev/null)" || return 1
    case "$ver" in
        "${ZIG_SERIES}".*|"${ZIG_SERIES}") return 0 ;;
        *) return 1 ;;
    esac
}

fetch_zig() {
    local tool
    for tool in curl tar sha256sum; do
        command -v "$tool" >/dev/null 2>&1 || die "'$tool' is required to download Zig (run: ./build.sh deps)"
    done

    local arch
    case "$(uname -m)" in
        x86_64) arch="x86_64" ;;
        aarch64|arm64) arch="aarch64" ;;
        *) die "no Zig download available for $(uname -m); set ZIG=/path/to/zig" ;;
    esac

    local ver="$ZIG_VERSION"
    case "$ver" in
        "${ZIG_SERIES}".*) ;;
        *) die "ZIG_VERSION=$ver is not the ${ZIG_SERIES} series; set ZIG=/path/to/zig or ZIG_VERSION=<version>" ;;
    esac

    # Release versions live under /download/<ver>/, dev builds under /builds/.
    local url
    case "$ver" in
        *-dev*) url="https://ziglang.org/builds/zig-${arch}-linux-${ver}.tar.xz" ;;
        *)      url="https://ziglang.org/download/${ver}/zig-${arch}-linux-${ver}.tar.xz" ;;
    esac
    local sum="$ZIG_SHA256"

    local dest="$TOOLCHAIN_DIR/zig-$ver"
    if [[ -x "$dest/zig" ]]; then
        log "Zig $ver already present"
    else
        local tmp
        tmp="$(mktemp -d)"
        # shellcheck disable=SC2064
        trap "rm -rf '$tmp'" RETURN
        log "Downloading Zig $ver"
        curl -fSL --progress-bar "$url" -o "$tmp/zig.tar.xz" || die "failed to download $url"
        if [[ -n "$sum" ]]; then
            local got
            got="$(sha256sum "$tmp/zig.tar.xz" | awk '{print $1}')"
            [[ "$got" == "$sum" ]] || die "checksum mismatch for $url (expected $sum, got $got)"
        fi
        mkdir -p "$tmp/extract"
        tar -xf "$tmp/zig.tar.xz" -C "$tmp/extract" --strip-components=1
        mkdir -p "$TOOLCHAIN_DIR"
        rm -rf "$dest"
        mv "$tmp/extract" "$dest"
    fi
    ln -sfn "zig-$ver" "$TOOLCHAIN_DIR/current"
    log "Zig toolchain: $TOOLCHAIN_DIR/current -> zig-$ver"
}

zig_matches_required() {
    local bin="$1" ver
    [[ -x "$bin" ]] || return 1
    ver="$("$bin" version 2>/dev/null)" || return 1
    if [[ -n "$ZIG_VERSION" ]]; then
        [[ "$ver" == "$ZIG_VERSION" ]]
    else
        zig_matches_series "$bin"
    fi
}

resolve_zig() {
    if [[ -n "${ZIG:-}" ]]; then
        zig_matches_series "$ZIG" || die "ZIG=$ZIG is not a ${ZIG_SERIES}.x compiler ($("$ZIG" version 2>/dev/null || echo 'not executable'))"
        ZIG_BIN="$ZIG"
        return
    fi
    if zig_matches_required "$TOOLCHAIN_DIR/current/zig"; then
        ZIG_BIN="$TOOLCHAIN_DIR/current/zig"
        return
    fi
    if command -v zig >/dev/null 2>&1 && zig_matches_required "$(command -v zig)"; then
        ZIG_BIN="$(command -v zig)"
        return
    fi
    if command -v zig >/dev/null 2>&1; then
        log "zig in PATH is $(zig version), need $ZIG_VERSION; fetching the pinned toolchain"
    else
        log "zig not found; fetching $ZIG_VERSION"
    fi
    fetch_zig
    zig_matches_required "$TOOLCHAIN_DIR/current/zig" || die "downloaded Zig does not match $ZIG_VERSION"
    ZIG_BIN="$TOOLCHAIN_DIR/current/zig"
}

check_zig() {
    resolve_zig
    log "Using Zig $("$ZIG_BIN" version) ($ZIG_BIN)"
}

update_zig() {
    fetch_zig
    resolve_zig
    log "Using Zig $("$ZIG_BIN" version) ($ZIG_BIN)"
}

build_zig() {
    if [[ "$(id -u)" -eq 0 ]]; then
        die "refusing to build as root: it poisons .zig-cache and zig-out with root-owned files. Run ./build.sh build as your user, then sudo ./build.sh install"
    fi
    check_zig
    local cpu_model
    cpu_model="$(choose_cpu)"
    local args=(build -Doptimize=ReleaseFast)
    if [[ -n "$cpu_model" ]]; then
        args+=("-Dcpu=$cpu_model")
        log "CPU target: $cpu_model"
    else
        log "CPU target: Zig default"
    fi
    log "Building Horizon Calculator (ReleaseFast)"
    "$ZIG_BIN" "${args[@]}"
    log "Build complete: $BIN_PATH (+ $CLI_BIN_PATH)"
}

test_zig() {
    if [[ "$(id -u)" -eq 0 ]]; then
        die "refusing to run tests as root: it poisons .zig-cache and zig-out with root-owned files"
    fi
    check_zig
    log "Running unit tests"
    "$ZIG_BIN" build test
    log "Tests passed"
}

run_zig() {
    if [[ "$(id -u)" -eq 0 ]]; then
        die "refusing to run as root: it poisons .zig-cache and zig-out with root-owned files"
    fi
    check_zig
    log "Building and running Horizon Calculator (debug)"
    exec "$ZIG_BIN" build run
}

install_bin() {
    if [[ ! -x "$BIN_PATH" || ! -x "$CLI_BIN_PATH" ]]; then
        if [[ "$(id -u)" -eq 0 ]]; then
            die "$BIN_PATH not found; build first: ./build.sh build (as your user), then sudo ./build.sh install"
        fi
        log "Binaries missing; building first (optimized for this CPU)"
        build_zig
    fi
    [[ -x "$BIN_PATH" ]] || die "$BIN_PATH not found; run ./build.sh build first"
    [[ -x "$CLI_BIN_PATH" ]] || die "$CLI_BIN_PATH not found; run ./build.sh build first"
    [[ -f "$DESKTOP_FILE" ]] || die "missing $DESKTOP_FILE"

    log "Installing Horizon Calculator to ${PREFIX}"
    run_root install -Dm755 "$BIN_PATH" "$PREFIX/bin/${BIN_NAME}"
    run_root install -Dm755 "$CLI_BIN_PATH" "$PREFIX/bin/${CLI_BIN_NAME}"
    run_root install -Dm644 "$DESKTOP_FILE" "$PREFIX/share/applications/horizon-calculator.desktop"
    # Drop the legacy reverse-DNS desktop entry so launchers show one icon.
    run_root rm -f "$PREFIX/share/applications/org.horizon.Calculator.desktop" \
        "$PREFIX/share/icons/hicolor/scalable/apps/org.horizon.Calculator.svg"

    if [[ -f "$ICON_SRC" ]]; then
        run_root install -Dm644 "$ICON_SRC" \
            "$PREFIX/share/icons/hicolor/scalable/apps/horizon-calculator.svg"
    else
        log "Warning: $ICON_SRC not found; skipping icon install"
    fi

    # Refresh shell caches so the icon/desktop entry show up immediately.
    if command -v gtk-update-icon-cache >/dev/null 2>&1; then
        run_root gtk-update-icon-cache -q "$PREFIX/share/icons/hicolor" || true
    fi
    if command -v update-desktop-database >/dev/null 2>&1; then
        run_root update-desktop-database "$PREFIX/share/applications" || true
    fi

    log "Install complete: $PREFIX/bin/${BIN_NAME}"
}

prompt_install() {
    if [[ ! -t 0 ]]; then
        log "Non-interactive shell; skipping install prompt (run: sudo ./build.sh install)"
        return 0
    fi
    printf 'Install Horizon Calculator to %s now? [y/N] ' "$PREFIX"
    local reply
    read -r reply || reply=""
    case "$reply" in
        y|Y|yes|YES)
            if [[ "$(id -u)" -eq 0 ]]; then
                install_bin
            elif command -v pkexec >/dev/null 2>&1; then
                pkexec env PREFIX="$PREFIX" bash "$ROOT_DIR/build.sh" install
            elif command -v sudo >/dev/null 2>&1; then
                sudo env PREFIX="$PREFIX" bash "$ROOT_DIR/build.sh" install
            else
                die "cannot elevate privileges to install; run as root: PREFIX=$PREFIX ./build.sh install"
            fi
            ;;
        *)
            log "Skipped install. To install later: sudo ./build.sh install"
            ;;
    esac
}

cmd="${1:-all}"
case "$cmd" in
    -h|--help|help)
        usage
        ;;
    deps)
        install_deps
        ;;
    cpu)
        level="$(choose_cpu)"
        if [[ -n "$level" ]]; then
            log "CPU level: $level"
        else
            log "CPU level: zig default ($(uname -m))"
        fi
        ;;
    zig-toolchain)
        update_zig
        ;;
    build)
        build_zig
        ;;
    test)
        test_zig
        ;;
    run)
        run_zig
        ;;
    install)
        install_bin
        ;;
    all)
        if [[ -t 0 ]]; then
            install_deps
        else
            log "Non-interactive shell; skipping dependency check"
        fi
        build_zig
        prompt_install
        ;;
    *)
        usage >&2
        die "unknown command: $cmd"
        ;;
esac
