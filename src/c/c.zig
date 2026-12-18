const __root = @This();
pub const __builtin = @import("std").zig.c_translation.builtins;
pub const __helpers = @import("std").zig.c_translation.helpers;
pub const __u_char = u8;
pub const __u_short = c_ushort;
pub const __u_int = c_uint;
pub const __u_long = c_ulong;
pub const __int8_t = i8;
pub const __uint8_t = u8;
pub const __int16_t = c_short;
pub const __uint16_t = c_ushort;
pub const __int32_t = c_int;
pub const __uint32_t = c_uint;
pub const __int64_t = c_long;
pub const __uint64_t = c_ulong;
pub const __int_least8_t = __int8_t;
pub const __uint_least8_t = __uint8_t;
pub const __int_least16_t = __int16_t;
pub const __uint_least16_t = __uint16_t;
pub const __int_least32_t = __int32_t;
pub const __uint_least32_t = __uint32_t;
pub const __int_least64_t = __int64_t;
pub const __uint_least64_t = __uint64_t;
pub const __quad_t = c_long;
pub const __u_quad_t = c_ulong;
pub const __intmax_t = c_long;
pub const __uintmax_t = c_ulong;
pub const __dev_t = c_ulong;
pub const __uid_t = c_uint;
pub const __gid_t = c_uint;
pub const __ino_t = c_ulong;
pub const __ino64_t = c_ulong;
pub const __mode_t = c_uint;
pub const __nlink_t = c_ulong;
pub const __off_t = c_long;
pub const __off64_t = c_long;
pub const __pid_t = c_int;
pub const __fsid_t = extern struct {
    __val: [2]c_int = @import("std").mem.zeroes([2]c_int),
};
pub const __clock_t = c_long;
pub const __rlim_t = c_ulong;
pub const __rlim64_t = c_ulong;
pub const __id_t = c_uint;
pub const __time_t = c_long;
pub const __useconds_t = c_uint;
pub const __suseconds_t = c_long;
pub const __suseconds64_t = c_long;
pub const __daddr_t = c_int;
pub const __key_t = c_int;
pub const __clockid_t = c_int;
pub const __timer_t = ?*anyopaque;
pub const __blksize_t = c_long;
pub const __blkcnt_t = c_long;
pub const __blkcnt64_t = c_long;
pub const __fsblkcnt_t = c_ulong;
pub const __fsblkcnt64_t = c_ulong;
pub const __fsfilcnt_t = c_ulong;
pub const __fsfilcnt64_t = c_ulong;
pub const __fsword_t = c_long;
pub const __ssize_t = c_long;
pub const __syscall_slong_t = c_long;
pub const __syscall_ulong_t = c_ulong;
pub const __loff_t = __off64_t;
pub const __caddr_t = [*c]u8;
pub const __intptr_t = c_long;
pub const __socklen_t = c_uint;
pub const __sig_atomic_t = c_int;
pub const int_least8_t = __int_least8_t;
pub const int_least16_t = __int_least16_t;
pub const int_least32_t = __int_least32_t;
pub const int_least64_t = __int_least64_t;
pub const uint_least8_t = __uint_least8_t;
pub const uint_least16_t = __uint_least16_t;
pub const uint_least32_t = __uint_least32_t;
pub const uint_least64_t = __uint_least64_t;
pub const int_fast8_t = i8;
pub const int_fast16_t = c_long;
pub const int_fast32_t = c_long;
pub const int_fast64_t = c_long;
pub const uint_fast8_t = u8;
pub const uint_fast16_t = c_ulong;
pub const uint_fast32_t = c_ulong;
pub const uint_fast64_t = c_ulong;
pub const intmax_t = __intmax_t;
pub const uintmax_t = __uintmax_t;
pub const float_t = f32;
pub const double_t = f64;
pub const long_double_t = c_longdouble;
pub const _Float32_t = f32;
pub const _Float64_t = f64;
pub const _Float128_t = f128;
pub const FP_INT_UPWARD: c_int = 0;
pub const FP_INT_DOWNWARD: c_int = 1;
pub const FP_INT_TOWARDZERO: c_int = 2;
pub const FP_INT_TONEARESTFROMZERO: c_int = 3;
pub const FP_INT_TONEAREST: c_int = 4;
const enum_unnamed_1 = c_uint;
pub extern fn __fpclassify(__value: f64) c_int;
pub extern fn __signbit(__value: f64) c_int;
pub extern fn __isinf(__value: f64) c_int;
pub extern fn __finite(__value: f64) c_int;
pub extern fn __isnan(__value: f64) c_int;
pub extern fn __iseqsig(__x: f64, __y: f64) c_int;
pub extern fn __issignaling(__value: f64) c_int;
pub extern fn acos(__x: f64) f64;
pub extern fn __acos(__x: f64) f64;
pub extern fn asin(__x: f64) f64;
pub extern fn __asin(__x: f64) f64;
pub extern fn atan(__x: f64) f64;
pub extern fn __atan(__x: f64) f64;
pub extern fn atan2(__y: f64, __x: f64) f64;
pub extern fn __atan2(__y: f64, __x: f64) f64;
pub extern fn cos(__x: f64) f64;
pub extern fn __cos(__x: f64) f64;
pub extern fn sin(__x: f64) f64;
pub extern fn __sin(__x: f64) f64;
pub extern fn tan(__x: f64) f64;
pub extern fn __tan(__x: f64) f64;
pub extern fn acospi(__x: f64) f64;
pub extern fn __acospi(__x: f64) f64;
pub extern fn asinpi(__x: f64) f64;
pub extern fn __asinpi(__x: f64) f64;
pub extern fn atanpi(__x: f64) f64;
pub extern fn __atanpi(__x: f64) f64;
pub extern fn atan2pi(__y: f64, __x: f64) f64;
pub extern fn __atan2pi(__y: f64, __x: f64) f64;
pub extern fn cospi(__x: f64) f64;
pub extern fn __cospi(__x: f64) f64;
pub extern fn sinpi(__x: f64) f64;
pub extern fn __sinpi(__x: f64) f64;
pub extern fn tanpi(__x: f64) f64;
pub extern fn __tanpi(__x: f64) f64;
pub extern fn cosh(__x: f64) f64;
pub extern fn __cosh(__x: f64) f64;
pub extern fn sinh(__x: f64) f64;
pub extern fn __sinh(__x: f64) f64;
pub extern fn tanh(__x: f64) f64;
pub extern fn __tanh(__x: f64) f64;
pub extern fn sincos(__x: f64, __sinx: [*c]f64, __cosx: [*c]f64) void;
pub extern fn __sincos(__x: f64, __sinx: [*c]f64, __cosx: [*c]f64) void;
pub extern fn acosh(__x: f64) f64;
pub extern fn __acosh(__x: f64) f64;
pub extern fn asinh(__x: f64) f64;
pub extern fn __asinh(__x: f64) f64;
pub extern fn atanh(__x: f64) f64;
pub extern fn __atanh(__x: f64) f64;
pub extern fn exp(__x: f64) f64;
pub extern fn __exp(__x: f64) f64;
pub extern fn frexp(__x: f64, __exponent: [*c]c_int) f64;
pub extern fn __frexp(__x: f64, __exponent: [*c]c_int) f64;
pub extern fn ldexp(__x: f64, __exponent: c_int) f64;
pub extern fn __ldexp(__x: f64, __exponent: c_int) f64;
pub extern fn log(__x: f64) f64;
pub extern fn __log(__x: f64) f64;
pub extern fn log10(__x: f64) f64;
pub extern fn __log10(__x: f64) f64;
pub extern fn modf(__x: f64, __iptr: [*c]f64) f64;
pub extern fn __modf(__x: f64, __iptr: [*c]f64) f64;
pub extern fn exp10(__x: f64) f64;
pub extern fn __exp10(__x: f64) f64;
pub extern fn exp2m1(__x: f64) f64;
pub extern fn __exp2m1(__x: f64) f64;
pub extern fn exp10m1(__x: f64) f64;
pub extern fn __exp10m1(__x: f64) f64;
pub extern fn log2p1(__x: f64) f64;
pub extern fn __log2p1(__x: f64) f64;
pub extern fn log10p1(__x: f64) f64;
pub extern fn __log10p1(__x: f64) f64;
pub extern fn logp1(__x: f64) f64;
pub extern fn __logp1(__x: f64) f64;
pub extern fn expm1(__x: f64) f64;
pub extern fn __expm1(__x: f64) f64;
pub extern fn log1p(__x: f64) f64;
pub extern fn __log1p(__x: f64) f64;
pub extern fn logb(__x: f64) f64;
pub extern fn __logb(__x: f64) f64;
pub extern fn exp2(__x: f64) f64;
pub extern fn __exp2(__x: f64) f64;
pub extern fn log2(__x: f64) f64;
pub extern fn __log2(__x: f64) f64;
pub extern fn pow(__x: f64, __y: f64) f64;
pub extern fn __pow(__x: f64, __y: f64) f64;
pub extern fn sqrt(__x: f64) f64;
pub extern fn __sqrt(__x: f64) f64;
pub extern fn hypot(__x: f64, __y: f64) f64;
pub extern fn __hypot(__x: f64, __y: f64) f64;
pub extern fn cbrt(__x: f64) f64;
pub extern fn __cbrt(__x: f64) f64;
pub extern fn compoundn(__x: f64, __y: c_longlong) f64;
pub extern fn __compoundn(__x: f64, __y: c_longlong) f64;
pub extern fn pown(__x: f64, __y: c_longlong) f64;
pub extern fn __pown(__x: f64, __y: c_longlong) f64;
pub extern fn powr(__x: f64, __y: f64) f64;
pub extern fn __powr(__x: f64, __y: f64) f64;
pub extern fn rootn(__x: f64, __y: c_longlong) f64;
pub extern fn __rootn(__x: f64, __y: c_longlong) f64;
pub extern fn rsqrt(__x: f64) f64;
pub extern fn __rsqrt(__x: f64) f64;
pub extern fn ceil(__x: f64) f64;
pub extern fn fabs(__x: f64) f64;
pub extern fn floor(__x: f64) f64;
pub extern fn fmod(__x: f64, __y: f64) f64;
pub extern fn __fmod(__x: f64, __y: f64) f64;
pub extern fn isinf(__value: f64) c_int;
pub extern fn finite(__value: f64) c_int;
pub extern fn drem(__x: f64, __y: f64) f64;
pub extern fn __drem(__x: f64, __y: f64) f64;
pub extern fn significand(__x: f64) f64;
pub extern fn __significand(__x: f64) f64;
pub extern fn copysign(__x: f64, __y: f64) f64;
pub extern fn nan(__tagb: [*c]const u8) f64;
pub extern fn __nan(__tagb: [*c]const u8) f64;
pub extern fn isnan(__value: f64) c_int;
pub extern fn j0(f64) f64;
pub extern fn __j0(f64) f64;
pub extern fn j1(f64) f64;
pub extern fn __j1(f64) f64;
pub extern fn jn(c_int, f64) f64;
pub extern fn __jn(c_int, f64) f64;
pub extern fn y0(f64) f64;
pub extern fn __y0(f64) f64;
pub extern fn y1(f64) f64;
pub extern fn __y1(f64) f64;
pub extern fn yn(c_int, f64) f64;
pub extern fn __yn(c_int, f64) f64;
pub extern fn erf(f64) f64;
pub extern fn __erf(f64) f64;
pub extern fn erfc(f64) f64;
pub extern fn __erfc(f64) f64;
pub extern fn lgamma(f64) f64;
pub extern fn __lgamma(f64) f64;
pub extern fn tgamma(f64) f64;
pub extern fn __tgamma(f64) f64;
pub extern fn gamma(f64) f64;
pub extern fn __gamma(f64) f64;
pub extern fn lgamma_r(f64, __signgamp: [*c]c_int) f64;
pub extern fn __lgamma_r(f64, __signgamp: [*c]c_int) f64;
pub extern fn rint(__x: f64) f64;
pub extern fn __rint(__x: f64) f64;
pub extern fn nextafter(__x: f64, __y: f64) f64;
pub extern fn __nextafter(__x: f64, __y: f64) f64;
pub extern fn nexttoward(__x: f64, __y: c_longdouble) f64;
pub extern fn __nexttoward(__x: f64, __y: c_longdouble) f64;
pub extern fn nextdown(__x: f64) f64;
pub extern fn __nextdown(__x: f64) f64;
pub extern fn nextup(__x: f64) f64;
pub extern fn __nextup(__x: f64) f64;
pub extern fn remainder(__x: f64, __y: f64) f64;
pub extern fn __remainder(__x: f64, __y: f64) f64;
pub extern fn scalbn(__x: f64, __n: c_int) f64;
pub extern fn __scalbn(__x: f64, __n: c_int) f64;
pub extern fn ilogb(__x: f64) c_int;
pub extern fn __ilogb(__x: f64) c_int;
pub extern fn llogb(__x: f64) c_long;
pub extern fn __llogb(__x: f64) c_long;
pub extern fn scalbln(__x: f64, __n: c_long) f64;
pub extern fn __scalbln(__x: f64, __n: c_long) f64;
pub extern fn nearbyint(__x: f64) f64;
pub extern fn __nearbyint(__x: f64) f64;
pub extern fn round(__x: f64) f64;
pub extern fn trunc(__x: f64) f64;
pub extern fn remquo(__x: f64, __y: f64, __quo: [*c]c_int) f64;
pub extern fn __remquo(__x: f64, __y: f64, __quo: [*c]c_int) f64;
pub extern fn lrint(__x: f64) c_long;
pub extern fn __lrint(__x: f64) c_long;
pub extern fn llrint(__x: f64) c_longlong;
pub extern fn __llrint(__x: f64) c_longlong;
pub extern fn lround(__x: f64) c_long;
pub extern fn __lround(__x: f64) c_long;
pub extern fn llround(__x: f64) c_longlong;
pub extern fn __llround(__x: f64) c_longlong;
pub extern fn fdim(__x: f64, __y: f64) f64;
pub extern fn __fdim(__x: f64, __y: f64) f64;
pub extern fn fmax(__x: f64, __y: f64) f64;
pub extern fn fmin(__x: f64, __y: f64) f64;
pub extern fn fma(__x: f64, __y: f64, __z: f64) f64;
pub extern fn __fma(__x: f64, __y: f64, __z: f64) f64;
pub extern fn roundeven(__x: f64) f64;
pub extern fn fromfp(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn __fromfp(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn ufromfp(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn __ufromfp(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn fromfpx(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn __fromfpx(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn ufromfpx(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn __ufromfpx(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn canonicalize(__cx: [*c]f64, __x: [*c]const f64) c_int;
pub extern fn fmaxmag(__x: f64, __y: f64) f64;
pub extern fn fminmag(__x: f64, __y: f64) f64;
pub extern fn fmaximum(__x: f64, __y: f64) f64;
pub extern fn fminimum(__x: f64, __y: f64) f64;
pub extern fn fmaximum_num(__x: f64, __y: f64) f64;
pub extern fn fminimum_num(__x: f64, __y: f64) f64;
pub extern fn fmaximum_mag(__x: f64, __y: f64) f64;
pub extern fn fminimum_mag(__x: f64, __y: f64) f64;
pub extern fn fmaximum_mag_num(__x: f64, __y: f64) f64;
pub extern fn fminimum_mag_num(__x: f64, __y: f64) f64;
pub extern fn totalorder(__x: [*c]const f64, __y: [*c]const f64) c_int;
pub extern fn totalordermag(__x: [*c]const f64, __y: [*c]const f64) c_int;
pub extern fn getpayload(__x: [*c]const f64) f64;
pub extern fn __getpayload(__x: [*c]const f64) f64;
pub extern fn setpayload(__x: [*c]f64, __payload: f64) c_int;
pub extern fn setpayloadsig(__x: [*c]f64, __payload: f64) c_int;
pub extern fn scalb(__x: f64, __n: f64) f64;
pub extern fn __scalb(__x: f64, __n: f64) f64;
pub extern fn __fpclassifyf(__value: f32) c_int;
pub extern fn __signbitf(__value: f32) c_int;
pub extern fn __isinff(__value: f32) c_int;
pub extern fn __finitef(__value: f32) c_int;
pub extern fn __isnanf(__value: f32) c_int;
pub extern fn __iseqsigf(__x: f32, __y: f32) c_int;
pub extern fn __issignalingf(__value: f32) c_int;
pub extern fn acosf(__x: f32) f32;
pub extern fn __acosf(__x: f32) f32;
pub extern fn asinf(__x: f32) f32;
pub extern fn __asinf(__x: f32) f32;
pub extern fn atanf(__x: f32) f32;
pub extern fn __atanf(__x: f32) f32;
pub extern fn atan2f(__y: f32, __x: f32) f32;
pub extern fn __atan2f(__y: f32, __x: f32) f32;
pub extern fn cosf(__x: f32) f32;
pub extern fn __cosf(__x: f32) f32;
pub extern fn sinf(__x: f32) f32;
pub extern fn __sinf(__x: f32) f32;
pub extern fn tanf(__x: f32) f32;
pub extern fn __tanf(__x: f32) f32;
pub extern fn acospif(__x: f32) f32;
pub extern fn __acospif(__x: f32) f32;
pub extern fn asinpif(__x: f32) f32;
pub extern fn __asinpif(__x: f32) f32;
pub extern fn atanpif(__x: f32) f32;
pub extern fn __atanpif(__x: f32) f32;
pub extern fn atan2pif(__y: f32, __x: f32) f32;
pub extern fn __atan2pif(__y: f32, __x: f32) f32;
pub extern fn cospif(__x: f32) f32;
pub extern fn __cospif(__x: f32) f32;
pub extern fn sinpif(__x: f32) f32;
pub extern fn __sinpif(__x: f32) f32;
pub extern fn tanpif(__x: f32) f32;
pub extern fn __tanpif(__x: f32) f32;
pub extern fn coshf(__x: f32) f32;
pub extern fn __coshf(__x: f32) f32;
pub extern fn sinhf(__x: f32) f32;
pub extern fn __sinhf(__x: f32) f32;
pub extern fn tanhf(__x: f32) f32;
pub extern fn __tanhf(__x: f32) f32;
pub extern fn sincosf(__x: f32, __sinx: [*c]f32, __cosx: [*c]f32) void;
pub extern fn __sincosf(__x: f32, __sinx: [*c]f32, __cosx: [*c]f32) void;
pub extern fn acoshf(__x: f32) f32;
pub extern fn __acoshf(__x: f32) f32;
pub extern fn asinhf(__x: f32) f32;
pub extern fn __asinhf(__x: f32) f32;
pub extern fn atanhf(__x: f32) f32;
pub extern fn __atanhf(__x: f32) f32;
pub extern fn expf(__x: f32) f32;
pub extern fn __expf(__x: f32) f32;
pub extern fn frexpf(__x: f32, __exponent: [*c]c_int) f32;
pub extern fn __frexpf(__x: f32, __exponent: [*c]c_int) f32;
pub extern fn ldexpf(__x: f32, __exponent: c_int) f32;
pub extern fn __ldexpf(__x: f32, __exponent: c_int) f32;
pub extern fn logf(__x: f32) f32;
pub extern fn __logf(__x: f32) f32;
pub extern fn log10f(__x: f32) f32;
pub extern fn __log10f(__x: f32) f32;
pub extern fn modff(__x: f32, __iptr: [*c]f32) f32;
pub extern fn __modff(__x: f32, __iptr: [*c]f32) f32;
pub extern fn exp10f(__x: f32) f32;
pub extern fn __exp10f(__x: f32) f32;
pub extern fn exp2m1f(__x: f32) f32;
pub extern fn __exp2m1f(__x: f32) f32;
pub extern fn exp10m1f(__x: f32) f32;
pub extern fn __exp10m1f(__x: f32) f32;
pub extern fn log2p1f(__x: f32) f32;
pub extern fn __log2p1f(__x: f32) f32;
pub extern fn log10p1f(__x: f32) f32;
pub extern fn __log10p1f(__x: f32) f32;
pub extern fn logp1f(__x: f32) f32;
pub extern fn __logp1f(__x: f32) f32;
pub extern fn expm1f(__x: f32) f32;
pub extern fn __expm1f(__x: f32) f32;
pub extern fn log1pf(__x: f32) f32;
pub extern fn __log1pf(__x: f32) f32;
pub extern fn logbf(__x: f32) f32;
pub extern fn __logbf(__x: f32) f32;
pub extern fn exp2f(__x: f32) f32;
pub extern fn __exp2f(__x: f32) f32;
pub extern fn log2f(__x: f32) f32;
pub extern fn __log2f(__x: f32) f32;
pub extern fn powf(__x: f32, __y: f32) f32;
pub extern fn __powf(__x: f32, __y: f32) f32;
pub extern fn sqrtf(__x: f32) f32;
pub extern fn __sqrtf(__x: f32) f32;
pub extern fn hypotf(__x: f32, __y: f32) f32;
pub extern fn __hypotf(__x: f32, __y: f32) f32;
pub extern fn cbrtf(__x: f32) f32;
pub extern fn __cbrtf(__x: f32) f32;
pub extern fn compoundnf(__x: f32, __y: c_longlong) f32;
pub extern fn __compoundnf(__x: f32, __y: c_longlong) f32;
pub extern fn pownf(__x: f32, __y: c_longlong) f32;
pub extern fn __pownf(__x: f32, __y: c_longlong) f32;
pub extern fn powrf(__x: f32, __y: f32) f32;
pub extern fn __powrf(__x: f32, __y: f32) f32;
pub extern fn rootnf(__x: f32, __y: c_longlong) f32;
pub extern fn __rootnf(__x: f32, __y: c_longlong) f32;
pub extern fn rsqrtf(__x: f32) f32;
pub extern fn __rsqrtf(__x: f32) f32;
pub extern fn ceilf(__x: f32) f32;
pub extern fn fabsf(__x: f32) f32;
pub extern fn floorf(__x: f32) f32;
pub extern fn fmodf(__x: f32, __y: f32) f32;
pub extern fn __fmodf(__x: f32, __y: f32) f32;
pub extern fn isinff(__value: f32) c_int;
pub extern fn finitef(__value: f32) c_int;
pub extern fn dremf(__x: f32, __y: f32) f32;
pub extern fn __dremf(__x: f32, __y: f32) f32;
pub extern fn significandf(__x: f32) f32;
pub extern fn __significandf(__x: f32) f32;
pub extern fn copysignf(__x: f32, __y: f32) f32;
pub extern fn nanf(__tagb: [*c]const u8) f32;
pub extern fn __nanf(__tagb: [*c]const u8) f32;
pub extern fn isnanf(__value: f32) c_int;
pub extern fn j0f(f32) f32;
pub extern fn __j0f(f32) f32;
pub extern fn j1f(f32) f32;
pub extern fn __j1f(f32) f32;
pub extern fn jnf(c_int, f32) f32;
pub extern fn __jnf(c_int, f32) f32;
pub extern fn y0f(f32) f32;
pub extern fn __y0f(f32) f32;
pub extern fn y1f(f32) f32;
pub extern fn __y1f(f32) f32;
pub extern fn ynf(c_int, f32) f32;
pub extern fn __ynf(c_int, f32) f32;
pub extern fn erff(f32) f32;
pub extern fn __erff(f32) f32;
pub extern fn erfcf(f32) f32;
pub extern fn __erfcf(f32) f32;
pub extern fn lgammaf(f32) f32;
pub extern fn __lgammaf(f32) f32;
pub extern fn tgammaf(f32) f32;
pub extern fn __tgammaf(f32) f32;
pub extern fn gammaf(f32) f32;
pub extern fn __gammaf(f32) f32;
pub extern fn lgammaf_r(f32, __signgamp: [*c]c_int) f32;
pub extern fn __lgammaf_r(f32, __signgamp: [*c]c_int) f32;
pub extern fn rintf(__x: f32) f32;
pub extern fn __rintf(__x: f32) f32;
pub extern fn nextafterf(__x: f32, __y: f32) f32;
pub extern fn __nextafterf(__x: f32, __y: f32) f32;
pub extern fn nexttowardf(__x: f32, __y: c_longdouble) f32;
pub extern fn __nexttowardf(__x: f32, __y: c_longdouble) f32;
pub extern fn nextdownf(__x: f32) f32;
pub extern fn __nextdownf(__x: f32) f32;
pub extern fn nextupf(__x: f32) f32;
pub extern fn __nextupf(__x: f32) f32;
pub extern fn remainderf(__x: f32, __y: f32) f32;
pub extern fn __remainderf(__x: f32, __y: f32) f32;
pub extern fn scalbnf(__x: f32, __n: c_int) f32;
pub extern fn __scalbnf(__x: f32, __n: c_int) f32;
pub extern fn ilogbf(__x: f32) c_int;
pub extern fn __ilogbf(__x: f32) c_int;
pub extern fn llogbf(__x: f32) c_long;
pub extern fn __llogbf(__x: f32) c_long;
pub extern fn scalblnf(__x: f32, __n: c_long) f32;
pub extern fn __scalblnf(__x: f32, __n: c_long) f32;
pub extern fn nearbyintf(__x: f32) f32;
pub extern fn __nearbyintf(__x: f32) f32;
pub extern fn roundf(__x: f32) f32;
pub extern fn truncf(__x: f32) f32;
pub extern fn remquof(__x: f32, __y: f32, __quo: [*c]c_int) f32;
pub extern fn __remquof(__x: f32, __y: f32, __quo: [*c]c_int) f32;
pub extern fn lrintf(__x: f32) c_long;
pub extern fn __lrintf(__x: f32) c_long;
pub extern fn llrintf(__x: f32) c_longlong;
pub extern fn __llrintf(__x: f32) c_longlong;
pub extern fn lroundf(__x: f32) c_long;
pub extern fn __lroundf(__x: f32) c_long;
pub extern fn llroundf(__x: f32) c_longlong;
pub extern fn __llroundf(__x: f32) c_longlong;
pub extern fn fdimf(__x: f32, __y: f32) f32;
pub extern fn __fdimf(__x: f32, __y: f32) f32;
pub extern fn fmaxf(__x: f32, __y: f32) f32;
pub extern fn fminf(__x: f32, __y: f32) f32;
pub extern fn fmaf(__x: f32, __y: f32, __z: f32) f32;
pub extern fn __fmaf(__x: f32, __y: f32, __z: f32) f32;
pub extern fn roundevenf(__x: f32) f32;
pub extern fn fromfpf(__x: f32, __round: c_int, __width: c_uint) f32;
pub extern fn __fromfpf(__x: f32, __round: c_int, __width: c_uint) f32;
pub extern fn ufromfpf(__x: f32, __round: c_int, __width: c_uint) f32;
pub extern fn __ufromfpf(__x: f32, __round: c_int, __width: c_uint) f32;
pub extern fn fromfpxf(__x: f32, __round: c_int, __width: c_uint) f32;
pub extern fn __fromfpxf(__x: f32, __round: c_int, __width: c_uint) f32;
pub extern fn ufromfpxf(__x: f32, __round: c_int, __width: c_uint) f32;
pub extern fn __ufromfpxf(__x: f32, __round: c_int, __width: c_uint) f32;
pub extern fn canonicalizef(__cx: [*c]f32, __x: [*c]const f32) c_int;
pub extern fn fmaxmagf(__x: f32, __y: f32) f32;
pub extern fn fminmagf(__x: f32, __y: f32) f32;
pub extern fn fmaximumf(__x: f32, __y: f32) f32;
pub extern fn fminimumf(__x: f32, __y: f32) f32;
pub extern fn fmaximum_numf(__x: f32, __y: f32) f32;
pub extern fn fminimum_numf(__x: f32, __y: f32) f32;
pub extern fn fmaximum_magf(__x: f32, __y: f32) f32;
pub extern fn fminimum_magf(__x: f32, __y: f32) f32;
pub extern fn fmaximum_mag_numf(__x: f32, __y: f32) f32;
pub extern fn fminimum_mag_numf(__x: f32, __y: f32) f32;
pub extern fn totalorderf(__x: [*c]const f32, __y: [*c]const f32) c_int;
pub extern fn totalordermagf(__x: [*c]const f32, __y: [*c]const f32) c_int;
pub extern fn getpayloadf(__x: [*c]const f32) f32;
pub extern fn __getpayloadf(__x: [*c]const f32) f32;
pub extern fn setpayloadf(__x: [*c]f32, __payload: f32) c_int;
pub extern fn setpayloadsigf(__x: [*c]f32, __payload: f32) c_int;
pub extern fn scalbf(__x: f32, __n: f32) f32;
pub extern fn __scalbf(__x: f32, __n: f32) f32;
pub extern fn __fpclassifyl(__value: c_longdouble) c_int;
pub extern fn __signbitl(__value: c_longdouble) c_int;
pub extern fn __isinfl(__value: c_longdouble) c_int;
pub extern fn __finitel(__value: c_longdouble) c_int;
pub extern fn __isnanl(__value: c_longdouble) c_int;
pub extern fn __iseqsigl(__x: c_longdouble, __y: c_longdouble) c_int;
pub extern fn __issignalingl(__value: c_longdouble) c_int;
pub extern fn acosl(__x: c_longdouble) c_longdouble;
pub extern fn __acosl(__x: c_longdouble) c_longdouble;
pub extern fn asinl(__x: c_longdouble) c_longdouble;
pub extern fn __asinl(__x: c_longdouble) c_longdouble;
pub extern fn atanl(__x: c_longdouble) c_longdouble;
pub extern fn __atanl(__x: c_longdouble) c_longdouble;
pub extern fn atan2l(__y: c_longdouble, __x: c_longdouble) c_longdouble;
pub extern fn __atan2l(__y: c_longdouble, __x: c_longdouble) c_longdouble;
pub extern fn cosl(__x: c_longdouble) c_longdouble;
pub extern fn __cosl(__x: c_longdouble) c_longdouble;
pub extern fn sinl(__x: c_longdouble) c_longdouble;
pub extern fn __sinl(__x: c_longdouble) c_longdouble;
pub extern fn tanl(__x: c_longdouble) c_longdouble;
pub extern fn __tanl(__x: c_longdouble) c_longdouble;
pub extern fn acospil(__x: c_longdouble) c_longdouble;
pub extern fn __acospil(__x: c_longdouble) c_longdouble;
pub extern fn asinpil(__x: c_longdouble) c_longdouble;
pub extern fn __asinpil(__x: c_longdouble) c_longdouble;
pub extern fn atanpil(__x: c_longdouble) c_longdouble;
pub extern fn __atanpil(__x: c_longdouble) c_longdouble;
pub extern fn atan2pil(__y: c_longdouble, __x: c_longdouble) c_longdouble;
pub extern fn __atan2pil(__y: c_longdouble, __x: c_longdouble) c_longdouble;
pub extern fn cospil(__x: c_longdouble) c_longdouble;
pub extern fn __cospil(__x: c_longdouble) c_longdouble;
pub extern fn sinpil(__x: c_longdouble) c_longdouble;
pub extern fn __sinpil(__x: c_longdouble) c_longdouble;
pub extern fn tanpil(__x: c_longdouble) c_longdouble;
pub extern fn __tanpil(__x: c_longdouble) c_longdouble;
pub extern fn coshl(__x: c_longdouble) c_longdouble;
pub extern fn __coshl(__x: c_longdouble) c_longdouble;
pub extern fn sinhl(__x: c_longdouble) c_longdouble;
pub extern fn __sinhl(__x: c_longdouble) c_longdouble;
pub extern fn tanhl(__x: c_longdouble) c_longdouble;
pub extern fn __tanhl(__x: c_longdouble) c_longdouble;
pub extern fn sincosl(__x: c_longdouble, __sinx: [*c]c_longdouble, __cosx: [*c]c_longdouble) void;
pub extern fn __sincosl(__x: c_longdouble, __sinx: [*c]c_longdouble, __cosx: [*c]c_longdouble) void;
pub extern fn acoshl(__x: c_longdouble) c_longdouble;
pub extern fn __acoshl(__x: c_longdouble) c_longdouble;
pub extern fn asinhl(__x: c_longdouble) c_longdouble;
pub extern fn __asinhl(__x: c_longdouble) c_longdouble;
pub extern fn atanhl(__x: c_longdouble) c_longdouble;
pub extern fn __atanhl(__x: c_longdouble) c_longdouble;
pub extern fn expl(__x: c_longdouble) c_longdouble;
pub extern fn __expl(__x: c_longdouble) c_longdouble;
pub extern fn frexpl(__x: c_longdouble, __exponent: [*c]c_int) c_longdouble;
pub extern fn __frexpl(__x: c_longdouble, __exponent: [*c]c_int) c_longdouble;
pub extern fn ldexpl(__x: c_longdouble, __exponent: c_int) c_longdouble;
pub extern fn __ldexpl(__x: c_longdouble, __exponent: c_int) c_longdouble;
pub extern fn logl(__x: c_longdouble) c_longdouble;
pub extern fn __logl(__x: c_longdouble) c_longdouble;
pub extern fn log10l(__x: c_longdouble) c_longdouble;
pub extern fn __log10l(__x: c_longdouble) c_longdouble;
pub extern fn modfl(__x: c_longdouble, __iptr: [*c]c_longdouble) c_longdouble;
pub extern fn __modfl(__x: c_longdouble, __iptr: [*c]c_longdouble) c_longdouble;
pub extern fn exp10l(__x: c_longdouble) c_longdouble;
pub extern fn __exp10l(__x: c_longdouble) c_longdouble;
pub extern fn exp2m1l(__x: c_longdouble) c_longdouble;
pub extern fn __exp2m1l(__x: c_longdouble) c_longdouble;
pub extern fn exp10m1l(__x: c_longdouble) c_longdouble;
pub extern fn __exp10m1l(__x: c_longdouble) c_longdouble;
pub extern fn log2p1l(__x: c_longdouble) c_longdouble;
pub extern fn __log2p1l(__x: c_longdouble) c_longdouble;
pub extern fn log10p1l(__x: c_longdouble) c_longdouble;
pub extern fn __log10p1l(__x: c_longdouble) c_longdouble;
pub extern fn logp1l(__x: c_longdouble) c_longdouble;
pub extern fn __logp1l(__x: c_longdouble) c_longdouble;
pub extern fn expm1l(__x: c_longdouble) c_longdouble;
pub extern fn __expm1l(__x: c_longdouble) c_longdouble;
pub extern fn log1pl(__x: c_longdouble) c_longdouble;
pub extern fn __log1pl(__x: c_longdouble) c_longdouble;
pub extern fn logbl(__x: c_longdouble) c_longdouble;
pub extern fn __logbl(__x: c_longdouble) c_longdouble;
pub extern fn exp2l(__x: c_longdouble) c_longdouble;
pub extern fn __exp2l(__x: c_longdouble) c_longdouble;
pub extern fn log2l(__x: c_longdouble) c_longdouble;
pub extern fn __log2l(__x: c_longdouble) c_longdouble;
pub extern fn powl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __powl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn sqrtl(__x: c_longdouble) c_longdouble;
pub extern fn __sqrtl(__x: c_longdouble) c_longdouble;
pub extern fn hypotl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __hypotl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn cbrtl(__x: c_longdouble) c_longdouble;
pub extern fn __cbrtl(__x: c_longdouble) c_longdouble;
pub extern fn compoundnl(__x: c_longdouble, __y: c_longlong) c_longdouble;
pub extern fn __compoundnl(__x: c_longdouble, __y: c_longlong) c_longdouble;
pub extern fn pownl(__x: c_longdouble, __y: c_longlong) c_longdouble;
pub extern fn __pownl(__x: c_longdouble, __y: c_longlong) c_longdouble;
pub extern fn powrl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __powrl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn rootnl(__x: c_longdouble, __y: c_longlong) c_longdouble;
pub extern fn __rootnl(__x: c_longdouble, __y: c_longlong) c_longdouble;
pub extern fn rsqrtl(__x: c_longdouble) c_longdouble;
pub extern fn __rsqrtl(__x: c_longdouble) c_longdouble;
pub extern fn ceill(__x: c_longdouble) c_longdouble;
pub extern fn fabsl(__x: c_longdouble) c_longdouble;
pub extern fn floorl(__x: c_longdouble) c_longdouble;
pub extern fn fmodl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __fmodl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn isinfl(__value: c_longdouble) c_int;
pub extern fn finitel(__value: c_longdouble) c_int;
pub extern fn dreml(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __dreml(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn significandl(__x: c_longdouble) c_longdouble;
pub extern fn __significandl(__x: c_longdouble) c_longdouble;
pub extern fn copysignl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn nanl(__tagb: [*c]const u8) c_longdouble;
pub extern fn __nanl(__tagb: [*c]const u8) c_longdouble;
pub extern fn isnanl(__value: c_longdouble) c_int;
pub extern fn j0l(c_longdouble) c_longdouble;
pub extern fn __j0l(c_longdouble) c_longdouble;
pub extern fn j1l(c_longdouble) c_longdouble;
pub extern fn __j1l(c_longdouble) c_longdouble;
pub extern fn jnl(c_int, c_longdouble) c_longdouble;
pub extern fn __jnl(c_int, c_longdouble) c_longdouble;
pub extern fn y0l(c_longdouble) c_longdouble;
pub extern fn __y0l(c_longdouble) c_longdouble;
pub extern fn y1l(c_longdouble) c_longdouble;
pub extern fn __y1l(c_longdouble) c_longdouble;
pub extern fn ynl(c_int, c_longdouble) c_longdouble;
pub extern fn __ynl(c_int, c_longdouble) c_longdouble;
pub extern fn erfl(c_longdouble) c_longdouble;
pub extern fn __erfl(c_longdouble) c_longdouble;
pub extern fn erfcl(c_longdouble) c_longdouble;
pub extern fn __erfcl(c_longdouble) c_longdouble;
pub extern fn lgammal(c_longdouble) c_longdouble;
pub extern fn __lgammal(c_longdouble) c_longdouble;
pub extern fn tgammal(c_longdouble) c_longdouble;
pub extern fn __tgammal(c_longdouble) c_longdouble;
pub extern fn gammal(c_longdouble) c_longdouble;
pub extern fn __gammal(c_longdouble) c_longdouble;
pub extern fn lgammal_r(c_longdouble, __signgamp: [*c]c_int) c_longdouble;
pub extern fn __lgammal_r(c_longdouble, __signgamp: [*c]c_int) c_longdouble;
pub extern fn rintl(__x: c_longdouble) c_longdouble;
pub extern fn __rintl(__x: c_longdouble) c_longdouble;
pub extern fn nextafterl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __nextafterl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn nexttowardl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __nexttowardl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn nextdownl(__x: c_longdouble) c_longdouble;
pub extern fn __nextdownl(__x: c_longdouble) c_longdouble;
pub extern fn nextupl(__x: c_longdouble) c_longdouble;
pub extern fn __nextupl(__x: c_longdouble) c_longdouble;
pub extern fn remainderl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __remainderl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn scalbnl(__x: c_longdouble, __n: c_int) c_longdouble;
pub extern fn __scalbnl(__x: c_longdouble, __n: c_int) c_longdouble;
pub extern fn ilogbl(__x: c_longdouble) c_int;
pub extern fn __ilogbl(__x: c_longdouble) c_int;
pub extern fn llogbl(__x: c_longdouble) c_long;
pub extern fn __llogbl(__x: c_longdouble) c_long;
pub extern fn scalblnl(__x: c_longdouble, __n: c_long) c_longdouble;
pub extern fn __scalblnl(__x: c_longdouble, __n: c_long) c_longdouble;
pub extern fn nearbyintl(__x: c_longdouble) c_longdouble;
pub extern fn __nearbyintl(__x: c_longdouble) c_longdouble;
pub extern fn roundl(__x: c_longdouble) c_longdouble;
pub extern fn truncl(__x: c_longdouble) c_longdouble;
pub extern fn remquol(__x: c_longdouble, __y: c_longdouble, __quo: [*c]c_int) c_longdouble;
pub extern fn __remquol(__x: c_longdouble, __y: c_longdouble, __quo: [*c]c_int) c_longdouble;
pub extern fn lrintl(__x: c_longdouble) c_long;
pub extern fn __lrintl(__x: c_longdouble) c_long;
pub extern fn llrintl(__x: c_longdouble) c_longlong;
pub extern fn __llrintl(__x: c_longdouble) c_longlong;
pub extern fn lroundl(__x: c_longdouble) c_long;
pub extern fn __lroundl(__x: c_longdouble) c_long;
pub extern fn llroundl(__x: c_longdouble) c_longlong;
pub extern fn __llroundl(__x: c_longdouble) c_longlong;
pub extern fn fdiml(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __fdiml(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fmaxl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fminl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fmal(__x: c_longdouble, __y: c_longdouble, __z: c_longdouble) c_longdouble;
pub extern fn __fmal(__x: c_longdouble, __y: c_longdouble, __z: c_longdouble) c_longdouble;
pub extern fn roundevenl(__x: c_longdouble) c_longdouble;
pub extern fn fromfpl(__x: c_longdouble, __round: c_int, __width: c_uint) c_longdouble;
pub extern fn __fromfpl(__x: c_longdouble, __round: c_int, __width: c_uint) c_longdouble;
pub extern fn ufromfpl(__x: c_longdouble, __round: c_int, __width: c_uint) c_longdouble;
pub extern fn __ufromfpl(__x: c_longdouble, __round: c_int, __width: c_uint) c_longdouble;
pub extern fn fromfpxl(__x: c_longdouble, __round: c_int, __width: c_uint) c_longdouble;
pub extern fn __fromfpxl(__x: c_longdouble, __round: c_int, __width: c_uint) c_longdouble;
pub extern fn ufromfpxl(__x: c_longdouble, __round: c_int, __width: c_uint) c_longdouble;
pub extern fn __ufromfpxl(__x: c_longdouble, __round: c_int, __width: c_uint) c_longdouble;
pub extern fn canonicalizel(__cx: [*c]c_longdouble, __x: [*c]const c_longdouble) c_int;
pub extern fn fmaxmagl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fminmagl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fmaximuml(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fminimuml(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fmaximum_numl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fminimum_numl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fmaximum_magl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fminimum_magl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fmaximum_mag_numl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fminimum_mag_numl(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn totalorderl(__x: [*c]const c_longdouble, __y: [*c]const c_longdouble) c_int;
pub extern fn totalordermagl(__x: [*c]const c_longdouble, __y: [*c]const c_longdouble) c_int;
pub extern fn getpayloadl(__x: [*c]const c_longdouble) c_longdouble;
pub extern fn __getpayloadl(__x: [*c]const c_longdouble) c_longdouble;
pub extern fn setpayloadl(__x: [*c]c_longdouble, __payload: c_longdouble) c_int;
pub extern fn setpayloadsigl(__x: [*c]c_longdouble, __payload: c_longdouble) c_int;
pub extern fn scalbl(__x: c_longdouble, __n: c_longdouble) c_longdouble;
pub extern fn __scalbl(__x: c_longdouble, __n: c_longdouble) c_longdouble;
pub extern fn acosf32(__x: f32) f32;
pub extern fn __acosf32(__x: f32) f32;
pub extern fn asinf32(__x: f32) f32;
pub extern fn __asinf32(__x: f32) f32;
pub extern fn atanf32(__x: f32) f32;
pub extern fn __atanf32(__x: f32) f32;
pub extern fn atan2f32(__y: f32, __x: f32) f32;
pub extern fn __atan2f32(__y: f32, __x: f32) f32;
pub extern fn cosf32(__x: f32) f32;
pub extern fn __cosf32(__x: f32) f32;
pub extern fn sinf32(__x: f32) f32;
pub extern fn __sinf32(__x: f32) f32;
pub extern fn tanf32(__x: f32) f32;
pub extern fn __tanf32(__x: f32) f32;
pub extern fn acospif32(__x: f32) f32;
pub extern fn __acospif32(__x: f32) f32;
pub extern fn asinpif32(__x: f32) f32;
pub extern fn __asinpif32(__x: f32) f32;
pub extern fn atanpif32(__x: f32) f32;
pub extern fn __atanpif32(__x: f32) f32;
pub extern fn atan2pif32(__y: f32, __x: f32) f32;
pub extern fn __atan2pif32(__y: f32, __x: f32) f32;
pub extern fn cospif32(__x: f32) f32;
pub extern fn __cospif32(__x: f32) f32;
pub extern fn sinpif32(__x: f32) f32;
pub extern fn __sinpif32(__x: f32) f32;
pub extern fn tanpif32(__x: f32) f32;
pub extern fn __tanpif32(__x: f32) f32;
pub extern fn coshf32(__x: f32) f32;
pub extern fn __coshf32(__x: f32) f32;
pub extern fn sinhf32(__x: f32) f32;
pub extern fn __sinhf32(__x: f32) f32;
pub extern fn tanhf32(__x: f32) f32;
pub extern fn __tanhf32(__x: f32) f32;
pub extern fn sincosf32(__x: f32, __sinx: [*c]f32, __cosx: [*c]f32) void;
pub extern fn __sincosf32(__x: f32, __sinx: [*c]f32, __cosx: [*c]f32) void;
pub extern fn acoshf32(__x: f32) f32;
pub extern fn __acoshf32(__x: f32) f32;
pub extern fn asinhf32(__x: f32) f32;
pub extern fn __asinhf32(__x: f32) f32;
pub extern fn atanhf32(__x: f32) f32;
pub extern fn __atanhf32(__x: f32) f32;
pub extern fn expf32(__x: f32) f32;
pub extern fn __expf32(__x: f32) f32;
pub extern fn frexpf32(__x: f32, __exponent: [*c]c_int) f32;
pub extern fn __frexpf32(__x: f32, __exponent: [*c]c_int) f32;
pub extern fn ldexpf32(__x: f32, __exponent: c_int) f32;
pub extern fn __ldexpf32(__x: f32, __exponent: c_int) f32;
pub extern fn logf32(__x: f32) f32;
pub extern fn __logf32(__x: f32) f32;
pub extern fn log10f32(__x: f32) f32;
pub extern fn __log10f32(__x: f32) f32;
pub extern fn modff32(__x: f32, __iptr: [*c]f32) f32;
pub extern fn __modff32(__x: f32, __iptr: [*c]f32) f32;
pub extern fn exp10f32(__x: f32) f32;
pub extern fn __exp10f32(__x: f32) f32;
pub extern fn exp2m1f32(__x: f32) f32;
pub extern fn __exp2m1f32(__x: f32) f32;
pub extern fn exp10m1f32(__x: f32) f32;
pub extern fn __exp10m1f32(__x: f32) f32;
pub extern fn log2p1f32(__x: f32) f32;
pub extern fn __log2p1f32(__x: f32) f32;
pub extern fn log10p1f32(__x: f32) f32;
pub extern fn __log10p1f32(__x: f32) f32;
pub extern fn logp1f32(__x: f32) f32;
pub extern fn __logp1f32(__x: f32) f32;
pub extern fn expm1f32(__x: f32) f32;
pub extern fn __expm1f32(__x: f32) f32;
pub extern fn log1pf32(__x: f32) f32;
pub extern fn __log1pf32(__x: f32) f32;
pub extern fn logbf32(__x: f32) f32;
pub extern fn __logbf32(__x: f32) f32;
pub extern fn exp2f32(__x: f32) f32;
pub extern fn __exp2f32(__x: f32) f32;
pub extern fn log2f32(__x: f32) f32;
pub extern fn __log2f32(__x: f32) f32;
pub extern fn powf32(__x: f32, __y: f32) f32;
pub extern fn __powf32(__x: f32, __y: f32) f32;
pub extern fn sqrtf32(__x: f32) f32;
pub extern fn __sqrtf32(__x: f32) f32;
pub extern fn hypotf32(__x: f32, __y: f32) f32;
pub extern fn __hypotf32(__x: f32, __y: f32) f32;
pub extern fn cbrtf32(__x: f32) f32;
pub extern fn __cbrtf32(__x: f32) f32;
pub extern fn compoundnf32(__x: f32, __y: c_longlong) f32;
pub extern fn __compoundnf32(__x: f32, __y: c_longlong) f32;
pub extern fn pownf32(__x: f32, __y: c_longlong) f32;
pub extern fn __pownf32(__x: f32, __y: c_longlong) f32;
pub extern fn powrf32(__x: f32, __y: f32) f32;
pub extern fn __powrf32(__x: f32, __y: f32) f32;
pub extern fn rootnf32(__x: f32, __y: c_longlong) f32;
pub extern fn __rootnf32(__x: f32, __y: c_longlong) f32;
pub extern fn rsqrtf32(__x: f32) f32;
pub extern fn __rsqrtf32(__x: f32) f32;
pub extern fn ceilf32(__x: f32) f32;
pub extern fn fabsf32(__x: f32) f32;
pub extern fn floorf32(__x: f32) f32;
pub extern fn fmodf32(__x: f32, __y: f32) f32;
pub extern fn __fmodf32(__x: f32, __y: f32) f32;
pub extern fn copysignf32(__x: f32, __y: f32) f32;
pub extern fn nanf32(__tagb: [*c]const u8) f32;
pub extern fn __nanf32(__tagb: [*c]const u8) f32;
pub extern fn j0f32(f32) f32;
pub extern fn __j0f32(f32) f32;
pub extern fn j1f32(f32) f32;
pub extern fn __j1f32(f32) f32;
pub extern fn jnf32(c_int, f32) f32;
pub extern fn __jnf32(c_int, f32) f32;
pub extern fn y0f32(f32) f32;
pub extern fn __y0f32(f32) f32;
pub extern fn y1f32(f32) f32;
pub extern fn __y1f32(f32) f32;
pub extern fn ynf32(c_int, f32) f32;
pub extern fn __ynf32(c_int, f32) f32;
pub extern fn erff32(f32) f32;
pub extern fn __erff32(f32) f32;
pub extern fn erfcf32(f32) f32;
pub extern fn __erfcf32(f32) f32;
pub extern fn lgammaf32(f32) f32;
pub extern fn __lgammaf32(f32) f32;
pub extern fn tgammaf32(f32) f32;
pub extern fn __tgammaf32(f32) f32;
pub extern fn lgammaf32_r(f32, __signgamp: [*c]c_int) f32;
pub extern fn __lgammaf32_r(f32, __signgamp: [*c]c_int) f32;
pub extern fn rintf32(__x: f32) f32;
pub extern fn __rintf32(__x: f32) f32;
pub extern fn nextafterf32(__x: f32, __y: f32) f32;
pub extern fn __nextafterf32(__x: f32, __y: f32) f32;
pub extern fn nextdownf32(__x: f32) f32;
pub extern fn __nextdownf32(__x: f32) f32;
pub extern fn nextupf32(__x: f32) f32;
pub extern fn __nextupf32(__x: f32) f32;
pub extern fn remainderf32(__x: f32, __y: f32) f32;
pub extern fn __remainderf32(__x: f32, __y: f32) f32;
pub extern fn scalbnf32(__x: f32, __n: c_int) f32;
pub extern fn __scalbnf32(__x: f32, __n: c_int) f32;
pub extern fn ilogbf32(__x: f32) c_int;
pub extern fn __ilogbf32(__x: f32) c_int;
pub extern fn llogbf32(__x: f32) c_long;
pub extern fn __llogbf32(__x: f32) c_long;
pub extern fn scalblnf32(__x: f32, __n: c_long) f32;
pub extern fn __scalblnf32(__x: f32, __n: c_long) f32;
pub extern fn nearbyintf32(__x: f32) f32;
pub extern fn __nearbyintf32(__x: f32) f32;
pub extern fn roundf32(__x: f32) f32;
pub extern fn truncf32(__x: f32) f32;
pub extern fn remquof32(__x: f32, __y: f32, __quo: [*c]c_int) f32;
pub extern fn __remquof32(__x: f32, __y: f32, __quo: [*c]c_int) f32;
pub extern fn lrintf32(__x: f32) c_long;
pub extern fn __lrintf32(__x: f32) c_long;
pub extern fn llrintf32(__x: f32) c_longlong;
pub extern fn __llrintf32(__x: f32) c_longlong;
pub extern fn lroundf32(__x: f32) c_long;
pub extern fn __lroundf32(__x: f32) c_long;
pub extern fn llroundf32(__x: f32) c_longlong;
pub extern fn __llroundf32(__x: f32) c_longlong;
pub extern fn fdimf32(__x: f32, __y: f32) f32;
pub extern fn __fdimf32(__x: f32, __y: f32) f32;
pub extern fn fmaxf32(__x: f32, __y: f32) f32;
pub extern fn fminf32(__x: f32, __y: f32) f32;
pub extern fn fmaf32(__x: f32, __y: f32, __z: f32) f32;
pub extern fn __fmaf32(__x: f32, __y: f32, __z: f32) f32;
pub extern fn roundevenf32(__x: f32) f32;
pub extern fn fromfpf32(__x: f32, __round: c_int, __width: c_uint) f32;
pub extern fn __fromfpf32(__x: f32, __round: c_int, __width: c_uint) f32;
pub extern fn ufromfpf32(__x: f32, __round: c_int, __width: c_uint) f32;
pub extern fn __ufromfpf32(__x: f32, __round: c_int, __width: c_uint) f32;
pub extern fn fromfpxf32(__x: f32, __round: c_int, __width: c_uint) f32;
pub extern fn __fromfpxf32(__x: f32, __round: c_int, __width: c_uint) f32;
pub extern fn ufromfpxf32(__x: f32, __round: c_int, __width: c_uint) f32;
pub extern fn __ufromfpxf32(__x: f32, __round: c_int, __width: c_uint) f32;
pub extern fn canonicalizef32(__cx: [*c]f32, __x: [*c]const f32) c_int;
pub extern fn fmaxmagf32(__x: f32, __y: f32) f32;
pub extern fn fminmagf32(__x: f32, __y: f32) f32;
pub extern fn fmaximumf32(__x: f32, __y: f32) f32;
pub extern fn fminimumf32(__x: f32, __y: f32) f32;
pub extern fn fmaximum_numf32(__x: f32, __y: f32) f32;
pub extern fn fminimum_numf32(__x: f32, __y: f32) f32;
pub extern fn fmaximum_magf32(__x: f32, __y: f32) f32;
pub extern fn fminimum_magf32(__x: f32, __y: f32) f32;
pub extern fn fmaximum_mag_numf32(__x: f32, __y: f32) f32;
pub extern fn fminimum_mag_numf32(__x: f32, __y: f32) f32;
pub extern fn totalorderf32(__x: [*c]const f32, __y: [*c]const f32) c_int;
pub extern fn totalordermagf32(__x: [*c]const f32, __y: [*c]const f32) c_int;
pub extern fn getpayloadf32(__x: [*c]const f32) f32;
pub extern fn __getpayloadf32(__x: [*c]const f32) f32;
pub extern fn setpayloadf32(__x: [*c]f32, __payload: f32) c_int;
pub extern fn setpayloadsigf32(__x: [*c]f32, __payload: f32) c_int;
pub extern fn acosf64(__x: f64) f64;
pub extern fn __acosf64(__x: f64) f64;
pub extern fn asinf64(__x: f64) f64;
pub extern fn __asinf64(__x: f64) f64;
pub extern fn atanf64(__x: f64) f64;
pub extern fn __atanf64(__x: f64) f64;
pub extern fn atan2f64(__y: f64, __x: f64) f64;
pub extern fn __atan2f64(__y: f64, __x: f64) f64;
pub extern fn cosf64(__x: f64) f64;
pub extern fn __cosf64(__x: f64) f64;
pub extern fn sinf64(__x: f64) f64;
pub extern fn __sinf64(__x: f64) f64;
pub extern fn tanf64(__x: f64) f64;
pub extern fn __tanf64(__x: f64) f64;
pub extern fn acospif64(__x: f64) f64;
pub extern fn __acospif64(__x: f64) f64;
pub extern fn asinpif64(__x: f64) f64;
pub extern fn __asinpif64(__x: f64) f64;
pub extern fn atanpif64(__x: f64) f64;
pub extern fn __atanpif64(__x: f64) f64;
pub extern fn atan2pif64(__y: f64, __x: f64) f64;
pub extern fn __atan2pif64(__y: f64, __x: f64) f64;
pub extern fn cospif64(__x: f64) f64;
pub extern fn __cospif64(__x: f64) f64;
pub extern fn sinpif64(__x: f64) f64;
pub extern fn __sinpif64(__x: f64) f64;
pub extern fn tanpif64(__x: f64) f64;
pub extern fn __tanpif64(__x: f64) f64;
pub extern fn coshf64(__x: f64) f64;
pub extern fn __coshf64(__x: f64) f64;
pub extern fn sinhf64(__x: f64) f64;
pub extern fn __sinhf64(__x: f64) f64;
pub extern fn tanhf64(__x: f64) f64;
pub extern fn __tanhf64(__x: f64) f64;
pub extern fn sincosf64(__x: f64, __sinx: [*c]f64, __cosx: [*c]f64) void;
pub extern fn __sincosf64(__x: f64, __sinx: [*c]f64, __cosx: [*c]f64) void;
pub extern fn acoshf64(__x: f64) f64;
pub extern fn __acoshf64(__x: f64) f64;
pub extern fn asinhf64(__x: f64) f64;
pub extern fn __asinhf64(__x: f64) f64;
pub extern fn atanhf64(__x: f64) f64;
pub extern fn __atanhf64(__x: f64) f64;
pub extern fn expf64(__x: f64) f64;
pub extern fn __expf64(__x: f64) f64;
pub extern fn frexpf64(__x: f64, __exponent: [*c]c_int) f64;
pub extern fn __frexpf64(__x: f64, __exponent: [*c]c_int) f64;
pub extern fn ldexpf64(__x: f64, __exponent: c_int) f64;
pub extern fn __ldexpf64(__x: f64, __exponent: c_int) f64;
pub extern fn logf64(__x: f64) f64;
pub extern fn __logf64(__x: f64) f64;
pub extern fn log10f64(__x: f64) f64;
pub extern fn __log10f64(__x: f64) f64;
pub extern fn modff64(__x: f64, __iptr: [*c]f64) f64;
pub extern fn __modff64(__x: f64, __iptr: [*c]f64) f64;
pub extern fn exp10f64(__x: f64) f64;
pub extern fn __exp10f64(__x: f64) f64;
pub extern fn exp2m1f64(__x: f64) f64;
pub extern fn __exp2m1f64(__x: f64) f64;
pub extern fn exp10m1f64(__x: f64) f64;
pub extern fn __exp10m1f64(__x: f64) f64;
pub extern fn log2p1f64(__x: f64) f64;
pub extern fn __log2p1f64(__x: f64) f64;
pub extern fn log10p1f64(__x: f64) f64;
pub extern fn __log10p1f64(__x: f64) f64;
pub extern fn logp1f64(__x: f64) f64;
pub extern fn __logp1f64(__x: f64) f64;
pub extern fn expm1f64(__x: f64) f64;
pub extern fn __expm1f64(__x: f64) f64;
pub extern fn log1pf64(__x: f64) f64;
pub extern fn __log1pf64(__x: f64) f64;
pub extern fn logbf64(__x: f64) f64;
pub extern fn __logbf64(__x: f64) f64;
pub extern fn exp2f64(__x: f64) f64;
pub extern fn __exp2f64(__x: f64) f64;
pub extern fn log2f64(__x: f64) f64;
pub extern fn __log2f64(__x: f64) f64;
pub extern fn powf64(__x: f64, __y: f64) f64;
pub extern fn __powf64(__x: f64, __y: f64) f64;
pub extern fn sqrtf64(__x: f64) f64;
pub extern fn __sqrtf64(__x: f64) f64;
pub extern fn hypotf64(__x: f64, __y: f64) f64;
pub extern fn __hypotf64(__x: f64, __y: f64) f64;
pub extern fn cbrtf64(__x: f64) f64;
pub extern fn __cbrtf64(__x: f64) f64;
pub extern fn compoundnf64(__x: f64, __y: c_longlong) f64;
pub extern fn __compoundnf64(__x: f64, __y: c_longlong) f64;
pub extern fn pownf64(__x: f64, __y: c_longlong) f64;
pub extern fn __pownf64(__x: f64, __y: c_longlong) f64;
pub extern fn powrf64(__x: f64, __y: f64) f64;
pub extern fn __powrf64(__x: f64, __y: f64) f64;
pub extern fn rootnf64(__x: f64, __y: c_longlong) f64;
pub extern fn __rootnf64(__x: f64, __y: c_longlong) f64;
pub extern fn rsqrtf64(__x: f64) f64;
pub extern fn __rsqrtf64(__x: f64) f64;
pub extern fn ceilf64(__x: f64) f64;
pub extern fn fabsf64(__x: f64) f64;
pub extern fn floorf64(__x: f64) f64;
pub extern fn fmodf64(__x: f64, __y: f64) f64;
pub extern fn __fmodf64(__x: f64, __y: f64) f64;
pub extern fn copysignf64(__x: f64, __y: f64) f64;
pub extern fn nanf64(__tagb: [*c]const u8) f64;
pub extern fn __nanf64(__tagb: [*c]const u8) f64;
pub extern fn j0f64(f64) f64;
pub extern fn __j0f64(f64) f64;
pub extern fn j1f64(f64) f64;
pub extern fn __j1f64(f64) f64;
pub extern fn jnf64(c_int, f64) f64;
pub extern fn __jnf64(c_int, f64) f64;
pub extern fn y0f64(f64) f64;
pub extern fn __y0f64(f64) f64;
pub extern fn y1f64(f64) f64;
pub extern fn __y1f64(f64) f64;
pub extern fn ynf64(c_int, f64) f64;
pub extern fn __ynf64(c_int, f64) f64;
pub extern fn erff64(f64) f64;
pub extern fn __erff64(f64) f64;
pub extern fn erfcf64(f64) f64;
pub extern fn __erfcf64(f64) f64;
pub extern fn lgammaf64(f64) f64;
pub extern fn __lgammaf64(f64) f64;
pub extern fn tgammaf64(f64) f64;
pub extern fn __tgammaf64(f64) f64;
pub extern fn lgammaf64_r(f64, __signgamp: [*c]c_int) f64;
pub extern fn __lgammaf64_r(f64, __signgamp: [*c]c_int) f64;
pub extern fn rintf64(__x: f64) f64;
pub extern fn __rintf64(__x: f64) f64;
pub extern fn nextafterf64(__x: f64, __y: f64) f64;
pub extern fn __nextafterf64(__x: f64, __y: f64) f64;
pub extern fn nextdownf64(__x: f64) f64;
pub extern fn __nextdownf64(__x: f64) f64;
pub extern fn nextupf64(__x: f64) f64;
pub extern fn __nextupf64(__x: f64) f64;
pub extern fn remainderf64(__x: f64, __y: f64) f64;
pub extern fn __remainderf64(__x: f64, __y: f64) f64;
pub extern fn scalbnf64(__x: f64, __n: c_int) f64;
pub extern fn __scalbnf64(__x: f64, __n: c_int) f64;
pub extern fn ilogbf64(__x: f64) c_int;
pub extern fn __ilogbf64(__x: f64) c_int;
pub extern fn llogbf64(__x: f64) c_long;
pub extern fn __llogbf64(__x: f64) c_long;
pub extern fn scalblnf64(__x: f64, __n: c_long) f64;
pub extern fn __scalblnf64(__x: f64, __n: c_long) f64;
pub extern fn nearbyintf64(__x: f64) f64;
pub extern fn __nearbyintf64(__x: f64) f64;
pub extern fn roundf64(__x: f64) f64;
pub extern fn truncf64(__x: f64) f64;
pub extern fn remquof64(__x: f64, __y: f64, __quo: [*c]c_int) f64;
pub extern fn __remquof64(__x: f64, __y: f64, __quo: [*c]c_int) f64;
pub extern fn lrintf64(__x: f64) c_long;
pub extern fn __lrintf64(__x: f64) c_long;
pub extern fn llrintf64(__x: f64) c_longlong;
pub extern fn __llrintf64(__x: f64) c_longlong;
pub extern fn lroundf64(__x: f64) c_long;
pub extern fn __lroundf64(__x: f64) c_long;
pub extern fn llroundf64(__x: f64) c_longlong;
pub extern fn __llroundf64(__x: f64) c_longlong;
pub extern fn fdimf64(__x: f64, __y: f64) f64;
pub extern fn __fdimf64(__x: f64, __y: f64) f64;
pub extern fn fmaxf64(__x: f64, __y: f64) f64;
pub extern fn fminf64(__x: f64, __y: f64) f64;
pub extern fn fmaf64(__x: f64, __y: f64, __z: f64) f64;
pub extern fn __fmaf64(__x: f64, __y: f64, __z: f64) f64;
pub extern fn roundevenf64(__x: f64) f64;
pub extern fn fromfpf64(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn __fromfpf64(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn ufromfpf64(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn __ufromfpf64(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn fromfpxf64(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn __fromfpxf64(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn ufromfpxf64(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn __ufromfpxf64(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn canonicalizef64(__cx: [*c]f64, __x: [*c]const f64) c_int;
pub extern fn fmaxmagf64(__x: f64, __y: f64) f64;
pub extern fn fminmagf64(__x: f64, __y: f64) f64;
pub extern fn fmaximumf64(__x: f64, __y: f64) f64;
pub extern fn fminimumf64(__x: f64, __y: f64) f64;
pub extern fn fmaximum_numf64(__x: f64, __y: f64) f64;
pub extern fn fminimum_numf64(__x: f64, __y: f64) f64;
pub extern fn fmaximum_magf64(__x: f64, __y: f64) f64;
pub extern fn fminimum_magf64(__x: f64, __y: f64) f64;
pub extern fn fmaximum_mag_numf64(__x: f64, __y: f64) f64;
pub extern fn fminimum_mag_numf64(__x: f64, __y: f64) f64;
pub extern fn totalorderf64(__x: [*c]const f64, __y: [*c]const f64) c_int;
pub extern fn totalordermagf64(__x: [*c]const f64, __y: [*c]const f64) c_int;
pub extern fn getpayloadf64(__x: [*c]const f64) f64;
pub extern fn __getpayloadf64(__x: [*c]const f64) f64;
pub extern fn setpayloadf64(__x: [*c]f64, __payload: f64) c_int;
pub extern fn setpayloadsigf64(__x: [*c]f64, __payload: f64) c_int;
pub extern fn __fpclassifyf128(__value: f128) c_int;
pub extern fn __signbitf128(__value: f128) c_int;
pub extern fn __isinff128(__value: f128) c_int;
pub extern fn __finitef128(__value: f128) c_int;
pub extern fn __isnanf128(__value: f128) c_int;
pub extern fn __iseqsigf128(__x: f128, __y: f128) c_int;
pub extern fn __issignalingf128(__value: f128) c_int;
pub extern fn acosf128(__x: f128) f128;
pub extern fn __acosf128(__x: f128) f128;
pub extern fn asinf128(__x: f128) f128;
pub extern fn __asinf128(__x: f128) f128;
pub extern fn atanf128(__x: f128) f128;
pub extern fn __atanf128(__x: f128) f128;
pub extern fn atan2f128(__y: f128, __x: f128) f128;
pub extern fn __atan2f128(__y: f128, __x: f128) f128;
pub extern fn cosf128(__x: f128) f128;
pub extern fn __cosf128(__x: f128) f128;
pub extern fn sinf128(__x: f128) f128;
pub extern fn __sinf128(__x: f128) f128;
pub extern fn tanf128(__x: f128) f128;
pub extern fn __tanf128(__x: f128) f128;
pub extern fn acospif128(__x: f128) f128;
pub extern fn __acospif128(__x: f128) f128;
pub extern fn asinpif128(__x: f128) f128;
pub extern fn __asinpif128(__x: f128) f128;
pub extern fn atanpif128(__x: f128) f128;
pub extern fn __atanpif128(__x: f128) f128;
pub extern fn atan2pif128(__y: f128, __x: f128) f128;
pub extern fn __atan2pif128(__y: f128, __x: f128) f128;
pub extern fn cospif128(__x: f128) f128;
pub extern fn __cospif128(__x: f128) f128;
pub extern fn sinpif128(__x: f128) f128;
pub extern fn __sinpif128(__x: f128) f128;
pub extern fn tanpif128(__x: f128) f128;
pub extern fn __tanpif128(__x: f128) f128;
pub extern fn coshf128(__x: f128) f128;
pub extern fn __coshf128(__x: f128) f128;
pub extern fn sinhf128(__x: f128) f128;
pub extern fn __sinhf128(__x: f128) f128;
pub extern fn tanhf128(__x: f128) f128;
pub extern fn __tanhf128(__x: f128) f128;
pub extern fn sincosf128(__x: f128, __sinx: [*c]f128, __cosx: [*c]f128) void;
pub extern fn __sincosf128(__x: f128, __sinx: [*c]f128, __cosx: [*c]f128) void;
pub extern fn acoshf128(__x: f128) f128;
pub extern fn __acoshf128(__x: f128) f128;
pub extern fn asinhf128(__x: f128) f128;
pub extern fn __asinhf128(__x: f128) f128;
pub extern fn atanhf128(__x: f128) f128;
pub extern fn __atanhf128(__x: f128) f128;
pub extern fn expf128(__x: f128) f128;
pub extern fn __expf128(__x: f128) f128;
pub extern fn frexpf128(__x: f128, __exponent: [*c]c_int) f128;
pub extern fn __frexpf128(__x: f128, __exponent: [*c]c_int) f128;
pub extern fn ldexpf128(__x: f128, __exponent: c_int) f128;
pub extern fn __ldexpf128(__x: f128, __exponent: c_int) f128;
pub extern fn logf128(__x: f128) f128;
pub extern fn __logf128(__x: f128) f128;
pub extern fn log10f128(__x: f128) f128;
pub extern fn __log10f128(__x: f128) f128;
pub extern fn modff128(__x: f128, __iptr: [*c]f128) f128;
pub extern fn __modff128(__x: f128, __iptr: [*c]f128) f128;
pub extern fn exp10f128(__x: f128) f128;
pub extern fn __exp10f128(__x: f128) f128;
pub extern fn exp2m1f128(__x: f128) f128;
pub extern fn __exp2m1f128(__x: f128) f128;
pub extern fn exp10m1f128(__x: f128) f128;
pub extern fn __exp10m1f128(__x: f128) f128;
pub extern fn log2p1f128(__x: f128) f128;
pub extern fn __log2p1f128(__x: f128) f128;
pub extern fn log10p1f128(__x: f128) f128;
pub extern fn __log10p1f128(__x: f128) f128;
pub extern fn logp1f128(__x: f128) f128;
pub extern fn __logp1f128(__x: f128) f128;
pub extern fn expm1f128(__x: f128) f128;
pub extern fn __expm1f128(__x: f128) f128;
pub extern fn log1pf128(__x: f128) f128;
pub extern fn __log1pf128(__x: f128) f128;
pub extern fn logbf128(__x: f128) f128;
pub extern fn __logbf128(__x: f128) f128;
pub extern fn exp2f128(__x: f128) f128;
pub extern fn __exp2f128(__x: f128) f128;
pub extern fn log2f128(__x: f128) f128;
pub extern fn __log2f128(__x: f128) f128;
pub extern fn powf128(__x: f128, __y: f128) f128;
pub extern fn __powf128(__x: f128, __y: f128) f128;
pub extern fn sqrtf128(__x: f128) f128;
pub extern fn __sqrtf128(__x: f128) f128;
pub extern fn hypotf128(__x: f128, __y: f128) f128;
pub extern fn __hypotf128(__x: f128, __y: f128) f128;
pub extern fn cbrtf128(__x: f128) f128;
pub extern fn __cbrtf128(__x: f128) f128;
pub extern fn compoundnf128(__x: f128, __y: c_longlong) f128;
pub extern fn __compoundnf128(__x: f128, __y: c_longlong) f128;
pub extern fn pownf128(__x: f128, __y: c_longlong) f128;
pub extern fn __pownf128(__x: f128, __y: c_longlong) f128;
pub extern fn powrf128(__x: f128, __y: f128) f128;
pub extern fn __powrf128(__x: f128, __y: f128) f128;
pub extern fn rootnf128(__x: f128, __y: c_longlong) f128;
pub extern fn __rootnf128(__x: f128, __y: c_longlong) f128;
pub extern fn rsqrtf128(__x: f128) f128;
pub extern fn __rsqrtf128(__x: f128) f128;
pub extern fn ceilf128(__x: f128) f128;
pub extern fn fabsf128(__x: f128) f128;
pub extern fn floorf128(__x: f128) f128;
pub extern fn fmodf128(__x: f128, __y: f128) f128;
pub extern fn __fmodf128(__x: f128, __y: f128) f128;
pub extern fn copysignf128(__x: f128, __y: f128) f128;
pub extern fn nanf128(__tagb: [*c]const u8) f128;
pub extern fn __nanf128(__tagb: [*c]const u8) f128;
pub extern fn j0f128(f128) f128;
pub extern fn __j0f128(f128) f128;
pub extern fn j1f128(f128) f128;
pub extern fn __j1f128(f128) f128;
pub extern fn jnf128(c_int, f128) f128;
pub extern fn __jnf128(c_int, f128) f128;
pub extern fn y0f128(f128) f128;
pub extern fn __y0f128(f128) f128;
pub extern fn y1f128(f128) f128;
pub extern fn __y1f128(f128) f128;
pub extern fn ynf128(c_int, f128) f128;
pub extern fn __ynf128(c_int, f128) f128;
pub extern fn erff128(f128) f128;
pub extern fn __erff128(f128) f128;
pub extern fn erfcf128(f128) f128;
pub extern fn __erfcf128(f128) f128;
pub extern fn lgammaf128(f128) f128;
pub extern fn __lgammaf128(f128) f128;
pub extern fn tgammaf128(f128) f128;
pub extern fn __tgammaf128(f128) f128;
pub extern fn lgammaf128_r(f128, __signgamp: [*c]c_int) f128;
pub extern fn __lgammaf128_r(f128, __signgamp: [*c]c_int) f128;
pub extern fn rintf128(__x: f128) f128;
pub extern fn __rintf128(__x: f128) f128;
pub extern fn nextafterf128(__x: f128, __y: f128) f128;
pub extern fn __nextafterf128(__x: f128, __y: f128) f128;
pub extern fn nextdownf128(__x: f128) f128;
pub extern fn __nextdownf128(__x: f128) f128;
pub extern fn nextupf128(__x: f128) f128;
pub extern fn __nextupf128(__x: f128) f128;
pub extern fn remainderf128(__x: f128, __y: f128) f128;
pub extern fn __remainderf128(__x: f128, __y: f128) f128;
pub extern fn scalbnf128(__x: f128, __n: c_int) f128;
pub extern fn __scalbnf128(__x: f128, __n: c_int) f128;
pub extern fn ilogbf128(__x: f128) c_int;
pub extern fn __ilogbf128(__x: f128) c_int;
pub extern fn llogbf128(__x: f128) c_long;
pub extern fn __llogbf128(__x: f128) c_long;
pub extern fn scalblnf128(__x: f128, __n: c_long) f128;
pub extern fn __scalblnf128(__x: f128, __n: c_long) f128;
pub extern fn nearbyintf128(__x: f128) f128;
pub extern fn __nearbyintf128(__x: f128) f128;
pub extern fn roundf128(__x: f128) f128;
pub extern fn truncf128(__x: f128) f128;
pub extern fn remquof128(__x: f128, __y: f128, __quo: [*c]c_int) f128;
pub extern fn __remquof128(__x: f128, __y: f128, __quo: [*c]c_int) f128;
pub extern fn lrintf128(__x: f128) c_long;
pub extern fn __lrintf128(__x: f128) c_long;
pub extern fn llrintf128(__x: f128) c_longlong;
pub extern fn __llrintf128(__x: f128) c_longlong;
pub extern fn lroundf128(__x: f128) c_long;
pub extern fn __lroundf128(__x: f128) c_long;
pub extern fn llroundf128(__x: f128) c_longlong;
pub extern fn __llroundf128(__x: f128) c_longlong;
pub extern fn fdimf128(__x: f128, __y: f128) f128;
pub extern fn __fdimf128(__x: f128, __y: f128) f128;
pub extern fn fmaxf128(__x: f128, __y: f128) f128;
pub extern fn fminf128(__x: f128, __y: f128) f128;
pub extern fn fmaf128(__x: f128, __y: f128, __z: f128) f128;
pub extern fn __fmaf128(__x: f128, __y: f128, __z: f128) f128;
pub extern fn roundevenf128(__x: f128) f128;
pub extern fn fromfpf128(__x: f128, __round: c_int, __width: c_uint) f128;
pub extern fn __fromfpf128(__x: f128, __round: c_int, __width: c_uint) f128;
pub extern fn ufromfpf128(__x: f128, __round: c_int, __width: c_uint) f128;
pub extern fn __ufromfpf128(__x: f128, __round: c_int, __width: c_uint) f128;
pub extern fn fromfpxf128(__x: f128, __round: c_int, __width: c_uint) f128;
pub extern fn __fromfpxf128(__x: f128, __round: c_int, __width: c_uint) f128;
pub extern fn ufromfpxf128(__x: f128, __round: c_int, __width: c_uint) f128;
pub extern fn __ufromfpxf128(__x: f128, __round: c_int, __width: c_uint) f128;
pub extern fn canonicalizef128(__cx: [*c]f128, __x: [*c]const f128) c_int;
pub extern fn fmaxmagf128(__x: f128, __y: f128) f128;
pub extern fn fminmagf128(__x: f128, __y: f128) f128;
pub extern fn fmaximumf128(__x: f128, __y: f128) f128;
pub extern fn fminimumf128(__x: f128, __y: f128) f128;
pub extern fn fmaximum_numf128(__x: f128, __y: f128) f128;
pub extern fn fminimum_numf128(__x: f128, __y: f128) f128;
pub extern fn fmaximum_magf128(__x: f128, __y: f128) f128;
pub extern fn fminimum_magf128(__x: f128, __y: f128) f128;
pub extern fn fmaximum_mag_numf128(__x: f128, __y: f128) f128;
pub extern fn fminimum_mag_numf128(__x: f128, __y: f128) f128;
pub extern fn totalorderf128(__x: [*c]const f128, __y: [*c]const f128) c_int;
pub extern fn totalordermagf128(__x: [*c]const f128, __y: [*c]const f128) c_int;
pub extern fn getpayloadf128(__x: [*c]const f128) f128;
pub extern fn __getpayloadf128(__x: [*c]const f128) f128;
pub extern fn setpayloadf128(__x: [*c]f128, __payload: f128) c_int;
pub extern fn setpayloadsigf128(__x: [*c]f128, __payload: f128) c_int;
pub extern fn acosf32x(__x: f64) f64;
pub extern fn __acosf32x(__x: f64) f64;
pub extern fn asinf32x(__x: f64) f64;
pub extern fn __asinf32x(__x: f64) f64;
pub extern fn atanf32x(__x: f64) f64;
pub extern fn __atanf32x(__x: f64) f64;
pub extern fn atan2f32x(__y: f64, __x: f64) f64;
pub extern fn __atan2f32x(__y: f64, __x: f64) f64;
pub extern fn cosf32x(__x: f64) f64;
pub extern fn __cosf32x(__x: f64) f64;
pub extern fn sinf32x(__x: f64) f64;
pub extern fn __sinf32x(__x: f64) f64;
pub extern fn tanf32x(__x: f64) f64;
pub extern fn __tanf32x(__x: f64) f64;
pub extern fn acospif32x(__x: f64) f64;
pub extern fn __acospif32x(__x: f64) f64;
pub extern fn asinpif32x(__x: f64) f64;
pub extern fn __asinpif32x(__x: f64) f64;
pub extern fn atanpif32x(__x: f64) f64;
pub extern fn __atanpif32x(__x: f64) f64;
pub extern fn atan2pif32x(__y: f64, __x: f64) f64;
pub extern fn __atan2pif32x(__y: f64, __x: f64) f64;
pub extern fn cospif32x(__x: f64) f64;
pub extern fn __cospif32x(__x: f64) f64;
pub extern fn sinpif32x(__x: f64) f64;
pub extern fn __sinpif32x(__x: f64) f64;
pub extern fn tanpif32x(__x: f64) f64;
pub extern fn __tanpif32x(__x: f64) f64;
pub extern fn coshf32x(__x: f64) f64;
pub extern fn __coshf32x(__x: f64) f64;
pub extern fn sinhf32x(__x: f64) f64;
pub extern fn __sinhf32x(__x: f64) f64;
pub extern fn tanhf32x(__x: f64) f64;
pub extern fn __tanhf32x(__x: f64) f64;
pub extern fn sincosf32x(__x: f64, __sinx: [*c]f64, __cosx: [*c]f64) void;
pub extern fn __sincosf32x(__x: f64, __sinx: [*c]f64, __cosx: [*c]f64) void;
pub extern fn acoshf32x(__x: f64) f64;
pub extern fn __acoshf32x(__x: f64) f64;
pub extern fn asinhf32x(__x: f64) f64;
pub extern fn __asinhf32x(__x: f64) f64;
pub extern fn atanhf32x(__x: f64) f64;
pub extern fn __atanhf32x(__x: f64) f64;
pub extern fn expf32x(__x: f64) f64;
pub extern fn __expf32x(__x: f64) f64;
pub extern fn frexpf32x(__x: f64, __exponent: [*c]c_int) f64;
pub extern fn __frexpf32x(__x: f64, __exponent: [*c]c_int) f64;
pub extern fn ldexpf32x(__x: f64, __exponent: c_int) f64;
pub extern fn __ldexpf32x(__x: f64, __exponent: c_int) f64;
pub extern fn logf32x(__x: f64) f64;
pub extern fn __logf32x(__x: f64) f64;
pub extern fn log10f32x(__x: f64) f64;
pub extern fn __log10f32x(__x: f64) f64;
pub extern fn modff32x(__x: f64, __iptr: [*c]f64) f64;
pub extern fn __modff32x(__x: f64, __iptr: [*c]f64) f64;
pub extern fn exp10f32x(__x: f64) f64;
pub extern fn __exp10f32x(__x: f64) f64;
pub extern fn exp2m1f32x(__x: f64) f64;
pub extern fn __exp2m1f32x(__x: f64) f64;
pub extern fn exp10m1f32x(__x: f64) f64;
pub extern fn __exp10m1f32x(__x: f64) f64;
pub extern fn log2p1f32x(__x: f64) f64;
pub extern fn __log2p1f32x(__x: f64) f64;
pub extern fn log10p1f32x(__x: f64) f64;
pub extern fn __log10p1f32x(__x: f64) f64;
pub extern fn logp1f32x(__x: f64) f64;
pub extern fn __logp1f32x(__x: f64) f64;
pub extern fn expm1f32x(__x: f64) f64;
pub extern fn __expm1f32x(__x: f64) f64;
pub extern fn log1pf32x(__x: f64) f64;
pub extern fn __log1pf32x(__x: f64) f64;
pub extern fn logbf32x(__x: f64) f64;
pub extern fn __logbf32x(__x: f64) f64;
pub extern fn exp2f32x(__x: f64) f64;
pub extern fn __exp2f32x(__x: f64) f64;
pub extern fn log2f32x(__x: f64) f64;
pub extern fn __log2f32x(__x: f64) f64;
pub extern fn powf32x(__x: f64, __y: f64) f64;
pub extern fn __powf32x(__x: f64, __y: f64) f64;
pub extern fn sqrtf32x(__x: f64) f64;
pub extern fn __sqrtf32x(__x: f64) f64;
pub extern fn hypotf32x(__x: f64, __y: f64) f64;
pub extern fn __hypotf32x(__x: f64, __y: f64) f64;
pub extern fn cbrtf32x(__x: f64) f64;
pub extern fn __cbrtf32x(__x: f64) f64;
pub extern fn compoundnf32x(__x: f64, __y: c_longlong) f64;
pub extern fn __compoundnf32x(__x: f64, __y: c_longlong) f64;
pub extern fn pownf32x(__x: f64, __y: c_longlong) f64;
pub extern fn __pownf32x(__x: f64, __y: c_longlong) f64;
pub extern fn powrf32x(__x: f64, __y: f64) f64;
pub extern fn __powrf32x(__x: f64, __y: f64) f64;
pub extern fn rootnf32x(__x: f64, __y: c_longlong) f64;
pub extern fn __rootnf32x(__x: f64, __y: c_longlong) f64;
pub extern fn rsqrtf32x(__x: f64) f64;
pub extern fn __rsqrtf32x(__x: f64) f64;
pub extern fn ceilf32x(__x: f64) f64;
pub extern fn fabsf32x(__x: f64) f64;
pub extern fn floorf32x(__x: f64) f64;
pub extern fn fmodf32x(__x: f64, __y: f64) f64;
pub extern fn __fmodf32x(__x: f64, __y: f64) f64;
pub extern fn copysignf32x(__x: f64, __y: f64) f64;
pub extern fn nanf32x(__tagb: [*c]const u8) f64;
pub extern fn __nanf32x(__tagb: [*c]const u8) f64;
pub extern fn j0f32x(f64) f64;
pub extern fn __j0f32x(f64) f64;
pub extern fn j1f32x(f64) f64;
pub extern fn __j1f32x(f64) f64;
pub extern fn jnf32x(c_int, f64) f64;
pub extern fn __jnf32x(c_int, f64) f64;
pub extern fn y0f32x(f64) f64;
pub extern fn __y0f32x(f64) f64;
pub extern fn y1f32x(f64) f64;
pub extern fn __y1f32x(f64) f64;
pub extern fn ynf32x(c_int, f64) f64;
pub extern fn __ynf32x(c_int, f64) f64;
pub extern fn erff32x(f64) f64;
pub extern fn __erff32x(f64) f64;
pub extern fn erfcf32x(f64) f64;
pub extern fn __erfcf32x(f64) f64;
pub extern fn lgammaf32x(f64) f64;
pub extern fn __lgammaf32x(f64) f64;
pub extern fn tgammaf32x(f64) f64;
pub extern fn __tgammaf32x(f64) f64;
pub extern fn lgammaf32x_r(f64, __signgamp: [*c]c_int) f64;
pub extern fn __lgammaf32x_r(f64, __signgamp: [*c]c_int) f64;
pub extern fn rintf32x(__x: f64) f64;
pub extern fn __rintf32x(__x: f64) f64;
pub extern fn nextafterf32x(__x: f64, __y: f64) f64;
pub extern fn __nextafterf32x(__x: f64, __y: f64) f64;
pub extern fn nextdownf32x(__x: f64) f64;
pub extern fn __nextdownf32x(__x: f64) f64;
pub extern fn nextupf32x(__x: f64) f64;
pub extern fn __nextupf32x(__x: f64) f64;
pub extern fn remainderf32x(__x: f64, __y: f64) f64;
pub extern fn __remainderf32x(__x: f64, __y: f64) f64;
pub extern fn scalbnf32x(__x: f64, __n: c_int) f64;
pub extern fn __scalbnf32x(__x: f64, __n: c_int) f64;
pub extern fn ilogbf32x(__x: f64) c_int;
pub extern fn __ilogbf32x(__x: f64) c_int;
pub extern fn llogbf32x(__x: f64) c_long;
pub extern fn __llogbf32x(__x: f64) c_long;
pub extern fn scalblnf32x(__x: f64, __n: c_long) f64;
pub extern fn __scalblnf32x(__x: f64, __n: c_long) f64;
pub extern fn nearbyintf32x(__x: f64) f64;
pub extern fn __nearbyintf32x(__x: f64) f64;
pub extern fn roundf32x(__x: f64) f64;
pub extern fn truncf32x(__x: f64) f64;
pub extern fn remquof32x(__x: f64, __y: f64, __quo: [*c]c_int) f64;
pub extern fn __remquof32x(__x: f64, __y: f64, __quo: [*c]c_int) f64;
pub extern fn lrintf32x(__x: f64) c_long;
pub extern fn __lrintf32x(__x: f64) c_long;
pub extern fn llrintf32x(__x: f64) c_longlong;
pub extern fn __llrintf32x(__x: f64) c_longlong;
pub extern fn lroundf32x(__x: f64) c_long;
pub extern fn __lroundf32x(__x: f64) c_long;
pub extern fn llroundf32x(__x: f64) c_longlong;
pub extern fn __llroundf32x(__x: f64) c_longlong;
pub extern fn fdimf32x(__x: f64, __y: f64) f64;
pub extern fn __fdimf32x(__x: f64, __y: f64) f64;
pub extern fn fmaxf32x(__x: f64, __y: f64) f64;
pub extern fn fminf32x(__x: f64, __y: f64) f64;
pub extern fn fmaf32x(__x: f64, __y: f64, __z: f64) f64;
pub extern fn __fmaf32x(__x: f64, __y: f64, __z: f64) f64;
pub extern fn roundevenf32x(__x: f64) f64;
pub extern fn fromfpf32x(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn __fromfpf32x(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn ufromfpf32x(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn __ufromfpf32x(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn fromfpxf32x(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn __fromfpxf32x(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn ufromfpxf32x(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn __ufromfpxf32x(__x: f64, __round: c_int, __width: c_uint) f64;
pub extern fn canonicalizef32x(__cx: [*c]f64, __x: [*c]const f64) c_int;
pub extern fn fmaxmagf32x(__x: f64, __y: f64) f64;
pub extern fn fminmagf32x(__x: f64, __y: f64) f64;
pub extern fn fmaximumf32x(__x: f64, __y: f64) f64;
pub extern fn fminimumf32x(__x: f64, __y: f64) f64;
pub extern fn fmaximum_numf32x(__x: f64, __y: f64) f64;
pub extern fn fminimum_numf32x(__x: f64, __y: f64) f64;
pub extern fn fmaximum_magf32x(__x: f64, __y: f64) f64;
pub extern fn fminimum_magf32x(__x: f64, __y: f64) f64;
pub extern fn fmaximum_mag_numf32x(__x: f64, __y: f64) f64;
pub extern fn fminimum_mag_numf32x(__x: f64, __y: f64) f64;
pub extern fn totalorderf32x(__x: [*c]const f64, __y: [*c]const f64) c_int;
pub extern fn totalordermagf32x(__x: [*c]const f64, __y: [*c]const f64) c_int;
pub extern fn getpayloadf32x(__x: [*c]const f64) f64;
pub extern fn __getpayloadf32x(__x: [*c]const f64) f64;
pub extern fn setpayloadf32x(__x: [*c]f64, __payload: f64) c_int;
pub extern fn setpayloadsigf32x(__x: [*c]f64, __payload: f64) c_int;
pub extern fn acosf64x(__x: c_longdouble) c_longdouble;
pub extern fn __acosf64x(__x: c_longdouble) c_longdouble;
pub extern fn asinf64x(__x: c_longdouble) c_longdouble;
pub extern fn __asinf64x(__x: c_longdouble) c_longdouble;
pub extern fn atanf64x(__x: c_longdouble) c_longdouble;
pub extern fn __atanf64x(__x: c_longdouble) c_longdouble;
pub extern fn atan2f64x(__y: c_longdouble, __x: c_longdouble) c_longdouble;
pub extern fn __atan2f64x(__y: c_longdouble, __x: c_longdouble) c_longdouble;
pub extern fn cosf64x(__x: c_longdouble) c_longdouble;
pub extern fn __cosf64x(__x: c_longdouble) c_longdouble;
pub extern fn sinf64x(__x: c_longdouble) c_longdouble;
pub extern fn __sinf64x(__x: c_longdouble) c_longdouble;
pub extern fn tanf64x(__x: c_longdouble) c_longdouble;
pub extern fn __tanf64x(__x: c_longdouble) c_longdouble;
pub extern fn acospif64x(__x: c_longdouble) c_longdouble;
pub extern fn __acospif64x(__x: c_longdouble) c_longdouble;
pub extern fn asinpif64x(__x: c_longdouble) c_longdouble;
pub extern fn __asinpif64x(__x: c_longdouble) c_longdouble;
pub extern fn atanpif64x(__x: c_longdouble) c_longdouble;
pub extern fn __atanpif64x(__x: c_longdouble) c_longdouble;
pub extern fn atan2pif64x(__y: c_longdouble, __x: c_longdouble) c_longdouble;
pub extern fn __atan2pif64x(__y: c_longdouble, __x: c_longdouble) c_longdouble;
pub extern fn cospif64x(__x: c_longdouble) c_longdouble;
pub extern fn __cospif64x(__x: c_longdouble) c_longdouble;
pub extern fn sinpif64x(__x: c_longdouble) c_longdouble;
pub extern fn __sinpif64x(__x: c_longdouble) c_longdouble;
pub extern fn tanpif64x(__x: c_longdouble) c_longdouble;
pub extern fn __tanpif64x(__x: c_longdouble) c_longdouble;
pub extern fn coshf64x(__x: c_longdouble) c_longdouble;
pub extern fn __coshf64x(__x: c_longdouble) c_longdouble;
pub extern fn sinhf64x(__x: c_longdouble) c_longdouble;
pub extern fn __sinhf64x(__x: c_longdouble) c_longdouble;
pub extern fn tanhf64x(__x: c_longdouble) c_longdouble;
pub extern fn __tanhf64x(__x: c_longdouble) c_longdouble;
pub extern fn sincosf64x(__x: c_longdouble, __sinx: [*c]c_longdouble, __cosx: [*c]c_longdouble) void;
pub extern fn __sincosf64x(__x: c_longdouble, __sinx: [*c]c_longdouble, __cosx: [*c]c_longdouble) void;
pub extern fn acoshf64x(__x: c_longdouble) c_longdouble;
pub extern fn __acoshf64x(__x: c_longdouble) c_longdouble;
pub extern fn asinhf64x(__x: c_longdouble) c_longdouble;
pub extern fn __asinhf64x(__x: c_longdouble) c_longdouble;
pub extern fn atanhf64x(__x: c_longdouble) c_longdouble;
pub extern fn __atanhf64x(__x: c_longdouble) c_longdouble;
pub extern fn expf64x(__x: c_longdouble) c_longdouble;
pub extern fn __expf64x(__x: c_longdouble) c_longdouble;
pub extern fn frexpf64x(__x: c_longdouble, __exponent: [*c]c_int) c_longdouble;
pub extern fn __frexpf64x(__x: c_longdouble, __exponent: [*c]c_int) c_longdouble;
pub extern fn ldexpf64x(__x: c_longdouble, __exponent: c_int) c_longdouble;
pub extern fn __ldexpf64x(__x: c_longdouble, __exponent: c_int) c_longdouble;
pub extern fn logf64x(__x: c_longdouble) c_longdouble;
pub extern fn __logf64x(__x: c_longdouble) c_longdouble;
pub extern fn log10f64x(__x: c_longdouble) c_longdouble;
pub extern fn __log10f64x(__x: c_longdouble) c_longdouble;
pub extern fn modff64x(__x: c_longdouble, __iptr: [*c]c_longdouble) c_longdouble;
pub extern fn __modff64x(__x: c_longdouble, __iptr: [*c]c_longdouble) c_longdouble;
pub extern fn exp10f64x(__x: c_longdouble) c_longdouble;
pub extern fn __exp10f64x(__x: c_longdouble) c_longdouble;
pub extern fn exp2m1f64x(__x: c_longdouble) c_longdouble;
pub extern fn __exp2m1f64x(__x: c_longdouble) c_longdouble;
pub extern fn exp10m1f64x(__x: c_longdouble) c_longdouble;
pub extern fn __exp10m1f64x(__x: c_longdouble) c_longdouble;
pub extern fn log2p1f64x(__x: c_longdouble) c_longdouble;
pub extern fn __log2p1f64x(__x: c_longdouble) c_longdouble;
pub extern fn log10p1f64x(__x: c_longdouble) c_longdouble;
pub extern fn __log10p1f64x(__x: c_longdouble) c_longdouble;
pub extern fn logp1f64x(__x: c_longdouble) c_longdouble;
pub extern fn __logp1f64x(__x: c_longdouble) c_longdouble;
pub extern fn expm1f64x(__x: c_longdouble) c_longdouble;
pub extern fn __expm1f64x(__x: c_longdouble) c_longdouble;
pub extern fn log1pf64x(__x: c_longdouble) c_longdouble;
pub extern fn __log1pf64x(__x: c_longdouble) c_longdouble;
pub extern fn logbf64x(__x: c_longdouble) c_longdouble;
pub extern fn __logbf64x(__x: c_longdouble) c_longdouble;
pub extern fn exp2f64x(__x: c_longdouble) c_longdouble;
pub extern fn __exp2f64x(__x: c_longdouble) c_longdouble;
pub extern fn log2f64x(__x: c_longdouble) c_longdouble;
pub extern fn __log2f64x(__x: c_longdouble) c_longdouble;
pub extern fn powf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __powf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn sqrtf64x(__x: c_longdouble) c_longdouble;
pub extern fn __sqrtf64x(__x: c_longdouble) c_longdouble;
pub extern fn hypotf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __hypotf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn cbrtf64x(__x: c_longdouble) c_longdouble;
pub extern fn __cbrtf64x(__x: c_longdouble) c_longdouble;
pub extern fn compoundnf64x(__x: c_longdouble, __y: c_longlong) c_longdouble;
pub extern fn __compoundnf64x(__x: c_longdouble, __y: c_longlong) c_longdouble;
pub extern fn pownf64x(__x: c_longdouble, __y: c_longlong) c_longdouble;
pub extern fn __pownf64x(__x: c_longdouble, __y: c_longlong) c_longdouble;
pub extern fn powrf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __powrf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn rootnf64x(__x: c_longdouble, __y: c_longlong) c_longdouble;
pub extern fn __rootnf64x(__x: c_longdouble, __y: c_longlong) c_longdouble;
pub extern fn rsqrtf64x(__x: c_longdouble) c_longdouble;
pub extern fn __rsqrtf64x(__x: c_longdouble) c_longdouble;
pub extern fn ceilf64x(__x: c_longdouble) c_longdouble;
pub extern fn fabsf64x(__x: c_longdouble) c_longdouble;
pub extern fn floorf64x(__x: c_longdouble) c_longdouble;
pub extern fn fmodf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __fmodf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn copysignf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn nanf64x(__tagb: [*c]const u8) c_longdouble;
pub extern fn __nanf64x(__tagb: [*c]const u8) c_longdouble;
pub extern fn j0f64x(c_longdouble) c_longdouble;
pub extern fn __j0f64x(c_longdouble) c_longdouble;
pub extern fn j1f64x(c_longdouble) c_longdouble;
pub extern fn __j1f64x(c_longdouble) c_longdouble;
pub extern fn jnf64x(c_int, c_longdouble) c_longdouble;
pub extern fn __jnf64x(c_int, c_longdouble) c_longdouble;
pub extern fn y0f64x(c_longdouble) c_longdouble;
pub extern fn __y0f64x(c_longdouble) c_longdouble;
pub extern fn y1f64x(c_longdouble) c_longdouble;
pub extern fn __y1f64x(c_longdouble) c_longdouble;
pub extern fn ynf64x(c_int, c_longdouble) c_longdouble;
pub extern fn __ynf64x(c_int, c_longdouble) c_longdouble;
pub extern fn erff64x(c_longdouble) c_longdouble;
pub extern fn __erff64x(c_longdouble) c_longdouble;
pub extern fn erfcf64x(c_longdouble) c_longdouble;
pub extern fn __erfcf64x(c_longdouble) c_longdouble;
pub extern fn lgammaf64x(c_longdouble) c_longdouble;
pub extern fn __lgammaf64x(c_longdouble) c_longdouble;
pub extern fn tgammaf64x(c_longdouble) c_longdouble;
pub extern fn __tgammaf64x(c_longdouble) c_longdouble;
pub extern fn lgammaf64x_r(c_longdouble, __signgamp: [*c]c_int) c_longdouble;
pub extern fn __lgammaf64x_r(c_longdouble, __signgamp: [*c]c_int) c_longdouble;
pub extern fn rintf64x(__x: c_longdouble) c_longdouble;
pub extern fn __rintf64x(__x: c_longdouble) c_longdouble;
pub extern fn nextafterf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __nextafterf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn nextdownf64x(__x: c_longdouble) c_longdouble;
pub extern fn __nextdownf64x(__x: c_longdouble) c_longdouble;
pub extern fn nextupf64x(__x: c_longdouble) c_longdouble;
pub extern fn __nextupf64x(__x: c_longdouble) c_longdouble;
pub extern fn remainderf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __remainderf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn scalbnf64x(__x: c_longdouble, __n: c_int) c_longdouble;
pub extern fn __scalbnf64x(__x: c_longdouble, __n: c_int) c_longdouble;
pub extern fn ilogbf64x(__x: c_longdouble) c_int;
pub extern fn __ilogbf64x(__x: c_longdouble) c_int;
pub extern fn llogbf64x(__x: c_longdouble) c_long;
pub extern fn __llogbf64x(__x: c_longdouble) c_long;
pub extern fn scalblnf64x(__x: c_longdouble, __n: c_long) c_longdouble;
pub extern fn __scalblnf64x(__x: c_longdouble, __n: c_long) c_longdouble;
pub extern fn nearbyintf64x(__x: c_longdouble) c_longdouble;
pub extern fn __nearbyintf64x(__x: c_longdouble) c_longdouble;
pub extern fn roundf64x(__x: c_longdouble) c_longdouble;
pub extern fn truncf64x(__x: c_longdouble) c_longdouble;
pub extern fn remquof64x(__x: c_longdouble, __y: c_longdouble, __quo: [*c]c_int) c_longdouble;
pub extern fn __remquof64x(__x: c_longdouble, __y: c_longdouble, __quo: [*c]c_int) c_longdouble;
pub extern fn lrintf64x(__x: c_longdouble) c_long;
pub extern fn __lrintf64x(__x: c_longdouble) c_long;
pub extern fn llrintf64x(__x: c_longdouble) c_longlong;
pub extern fn __llrintf64x(__x: c_longdouble) c_longlong;
pub extern fn lroundf64x(__x: c_longdouble) c_long;
pub extern fn __lroundf64x(__x: c_longdouble) c_long;
pub extern fn llroundf64x(__x: c_longdouble) c_longlong;
pub extern fn __llroundf64x(__x: c_longdouble) c_longlong;
pub extern fn fdimf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn __fdimf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fmaxf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fminf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fmaf64x(__x: c_longdouble, __y: c_longdouble, __z: c_longdouble) c_longdouble;
pub extern fn __fmaf64x(__x: c_longdouble, __y: c_longdouble, __z: c_longdouble) c_longdouble;
pub extern fn roundevenf64x(__x: c_longdouble) c_longdouble;
pub extern fn fromfpf64x(__x: c_longdouble, __round: c_int, __width: c_uint) c_longdouble;
pub extern fn __fromfpf64x(__x: c_longdouble, __round: c_int, __width: c_uint) c_longdouble;
pub extern fn ufromfpf64x(__x: c_longdouble, __round: c_int, __width: c_uint) c_longdouble;
pub extern fn __ufromfpf64x(__x: c_longdouble, __round: c_int, __width: c_uint) c_longdouble;
pub extern fn fromfpxf64x(__x: c_longdouble, __round: c_int, __width: c_uint) c_longdouble;
pub extern fn __fromfpxf64x(__x: c_longdouble, __round: c_int, __width: c_uint) c_longdouble;
pub extern fn ufromfpxf64x(__x: c_longdouble, __round: c_int, __width: c_uint) c_longdouble;
pub extern fn __ufromfpxf64x(__x: c_longdouble, __round: c_int, __width: c_uint) c_longdouble;
pub extern fn canonicalizef64x(__cx: [*c]c_longdouble, __x: [*c]const c_longdouble) c_int;
pub extern fn fmaxmagf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fminmagf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fmaximumf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fminimumf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fmaximum_numf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fminimum_numf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fmaximum_magf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fminimum_magf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fmaximum_mag_numf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn fminimum_mag_numf64x(__x: c_longdouble, __y: c_longdouble) c_longdouble;
pub extern fn totalorderf64x(__x: [*c]const c_longdouble, __y: [*c]const c_longdouble) c_int;
pub extern fn totalordermagf64x(__x: [*c]const c_longdouble, __y: [*c]const c_longdouble) c_int;
pub extern fn getpayloadf64x(__x: [*c]const c_longdouble) c_longdouble;
pub extern fn __getpayloadf64x(__x: [*c]const c_longdouble) c_longdouble;
pub extern fn setpayloadf64x(__x: [*c]c_longdouble, __payload: c_longdouble) c_int;
pub extern fn setpayloadsigf64x(__x: [*c]c_longdouble, __payload: c_longdouble) c_int;
pub extern fn fadd(__x: f64, __y: f64) f32;
pub extern fn fdiv(__x: f64, __y: f64) f32;
pub extern fn ffma(__x: f64, __y: f64, __z: f64) f32;
pub extern fn fmul(__x: f64, __y: f64) f32;
pub extern fn fsqrt(__x: f64) f32;
pub extern fn fsub(__x: f64, __y: f64) f32;
pub extern fn faddl(__x: c_longdouble, __y: c_longdouble) f32;
pub extern fn fdivl(__x: c_longdouble, __y: c_longdouble) f32;
pub extern fn ffmal(__x: c_longdouble, __y: c_longdouble, __z: c_longdouble) f32;
pub extern fn fmull(__x: c_longdouble, __y: c_longdouble) f32;
pub extern fn fsqrtl(__x: c_longdouble) f32;
pub extern fn fsubl(__x: c_longdouble, __y: c_longdouble) f32;
pub extern fn daddl(__x: c_longdouble, __y: c_longdouble) f64;
pub extern fn ddivl(__x: c_longdouble, __y: c_longdouble) f64;
pub extern fn dfmal(__x: c_longdouble, __y: c_longdouble, __z: c_longdouble) f64;
pub extern fn dmull(__x: c_longdouble, __y: c_longdouble) f64;
pub extern fn dsqrtl(__x: c_longdouble) f64;
pub extern fn dsubl(__x: c_longdouble, __y: c_longdouble) f64;
pub extern fn f32addf32x(__x: f64, __y: f64) f32;
pub extern fn f32divf32x(__x: f64, __y: f64) f32;
pub extern fn f32fmaf32x(__x: f64, __y: f64, __z: f64) f32;
pub extern fn f32mulf32x(__x: f64, __y: f64) f32;
pub extern fn f32sqrtf32x(__x: f64) f32;
pub extern fn f32subf32x(__x: f64, __y: f64) f32;
pub extern fn f32addf64(__x: f64, __y: f64) f32;
pub extern fn f32divf64(__x: f64, __y: f64) f32;
pub extern fn f32fmaf64(__x: f64, __y: f64, __z: f64) f32;
pub extern fn f32mulf64(__x: f64, __y: f64) f32;
pub extern fn f32sqrtf64(__x: f64) f32;
pub extern fn f32subf64(__x: f64, __y: f64) f32;
pub extern fn f32addf64x(__x: c_longdouble, __y: c_longdouble) f32;
pub extern fn f32divf64x(__x: c_longdouble, __y: c_longdouble) f32;
pub extern fn f32fmaf64x(__x: c_longdouble, __y: c_longdouble, __z: c_longdouble) f32;
pub extern fn f32mulf64x(__x: c_longdouble, __y: c_longdouble) f32;
pub extern fn f32sqrtf64x(__x: c_longdouble) f32;
pub extern fn f32subf64x(__x: c_longdouble, __y: c_longdouble) f32;
pub extern fn f32addf128(__x: f128, __y: f128) f32;
pub extern fn f32divf128(__x: f128, __y: f128) f32;
pub extern fn f32fmaf128(__x: f128, __y: f128, __z: f128) f32;
pub extern fn f32mulf128(__x: f128, __y: f128) f32;
pub extern fn f32sqrtf128(__x: f128) f32;
pub extern fn f32subf128(__x: f128, __y: f128) f32;
pub extern fn f32xaddf64(__x: f64, __y: f64) f64;
pub extern fn f32xdivf64(__x: f64, __y: f64) f64;
pub extern fn f32xfmaf64(__x: f64, __y: f64, __z: f64) f64;
pub extern fn f32xmulf64(__x: f64, __y: f64) f64;
pub extern fn f32xsqrtf64(__x: f64) f64;
pub extern fn f32xsubf64(__x: f64, __y: f64) f64;
pub extern fn f32xaddf64x(__x: c_longdouble, __y: c_longdouble) f64;
pub extern fn f32xdivf64x(__x: c_longdouble, __y: c_longdouble) f64;
pub extern fn f32xfmaf64x(__x: c_longdouble, __y: c_longdouble, __z: c_longdouble) f64;
pub extern fn f32xmulf64x(__x: c_longdouble, __y: c_longdouble) f64;
pub extern fn f32xsqrtf64x(__x: c_longdouble) f64;
pub extern fn f32xsubf64x(__x: c_longdouble, __y: c_longdouble) f64;
pub extern fn f32xaddf128(__x: f128, __y: f128) f64;
pub extern fn f32xdivf128(__x: f128, __y: f128) f64;
pub extern fn f32xfmaf128(__x: f128, __y: f128, __z: f128) f64;
pub extern fn f32xmulf128(__x: f128, __y: f128) f64;
pub extern fn f32xsqrtf128(__x: f128) f64;
pub extern fn f32xsubf128(__x: f128, __y: f128) f64;
pub extern fn f64addf64x(__x: c_longdouble, __y: c_longdouble) f64;
pub extern fn f64divf64x(__x: c_longdouble, __y: c_longdouble) f64;
pub extern fn f64fmaf64x(__x: c_longdouble, __y: c_longdouble, __z: c_longdouble) f64;
pub extern fn f64mulf64x(__x: c_longdouble, __y: c_longdouble) f64;
pub extern fn f64sqrtf64x(__x: c_longdouble) f64;
pub extern fn f64subf64x(__x: c_longdouble, __y: c_longdouble) f64;
pub extern fn f64addf128(__x: f128, __y: f128) f64;
pub extern fn f64divf128(__x: f128, __y: f128) f64;
pub extern fn f64fmaf128(__x: f128, __y: f128, __z: f128) f64;
pub extern fn f64mulf128(__x: f128, __y: f128) f64;
pub extern fn f64sqrtf128(__x: f128) f64;
pub extern fn f64subf128(__x: f128, __y: f128) f64;
pub extern fn f64xaddf128(__x: f128, __y: f128) c_longdouble;
pub extern fn f64xdivf128(__x: f128, __y: f128) c_longdouble;
pub extern fn f64xfmaf128(__x: f128, __y: f128, __z: f128) c_longdouble;
pub extern fn f64xmulf128(__x: f128, __y: f128) c_longdouble;
pub extern fn f64xsqrtf128(__x: f128) c_longdouble;
pub extern fn f64xsubf128(__x: f128, __y: f128) c_longdouble;
pub extern var signgam: c_int;
pub const FP_NAN: c_int = 0;
pub const FP_INFINITE: c_int = 1;
pub const FP_ZERO: c_int = 2;
pub const FP_SUBNORMAL: c_int = 3;
pub const FP_NORMAL: c_int = 4;
const enum_unnamed_2 = c_uint;
pub extern fn __iscanonicall(__x: c_longdouble) c_int;
pub const ptrdiff_t = c_long;
pub const wchar_t = c_int;
pub const max_align_t = extern struct {
    __aro_max_align_ll: c_longlong = 0,
    __aro_max_align_ld: c_longdouble = 0,
};
pub const __gwchar_t = c_int;
pub const imaxdiv_t = extern struct {
    quot: c_long = 0,
    rem: c_long = 0,
};
pub extern fn imaxabs(__n: intmax_t) intmax_t;
pub extern fn umaxabs(__n: intmax_t) uintmax_t;
pub extern fn imaxdiv(__numer: intmax_t, __denom: intmax_t) imaxdiv_t;
pub extern fn strtoimax(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __base: c_int) intmax_t;
pub extern fn strtoumax(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __base: c_int) uintmax_t;
pub extern fn wcstoimax(noalias __nptr: [*c]const __gwchar_t, noalias __endptr: [*c][*c]__gwchar_t, __base: c_int) intmax_t;
pub extern fn wcstoumax(noalias __nptr: [*c]const __gwchar_t, noalias __endptr: [*c][*c]__gwchar_t, __base: c_int) uintmax_t;
pub const struct___va_list_tag_3 = extern struct {
    unnamed_0: c_uint = 0,
    unnamed_1: c_uint = 0,
    unnamed_2: ?*anyopaque = null,
    unnamed_3: ?*anyopaque = null,
};
pub const __builtin_va_list = [1]struct___va_list_tag_3;
pub const va_list = __builtin_va_list;
pub const __gnuc_va_list = __builtin_va_list;
pub const struct_wl_object = opaque {};
pub const struct_wl_interface = extern struct {
    name: [*c]const u8 = null,
    version: c_int = 0,
    method_count: c_int = 0,
    methods: [*c]const struct_wl_message = null,
    event_count: c_int = 0,
    events: [*c]const struct_wl_message = null,
};
pub const struct_wl_message = extern struct {
    name: [*c]const u8 = null,
    signature: [*c]const u8 = null,
    types: [*c][*c]const struct_wl_interface = null,
};
pub const struct_wl_list = extern struct {
    prev: [*c]struct_wl_list = null,
    next: [*c]struct_wl_list = null,
    pub const wl_list_init = __root.wl_list_init;
    pub const wl_list_insert = __root.wl_list_insert;
    pub const wl_list_remove = __root.wl_list_remove;
    pub const wl_list_length = __root.wl_list_length;
    pub const wl_list_empty = __root.wl_list_empty;
    pub const wl_list_insert_list = __root.wl_list_insert_list;
    pub const init = __root.wl_list_init;
    pub const insert = __root.wl_list_insert;
    pub const length = __root.wl_list_length;
    pub const empty = __root.wl_list_empty;
    pub const insert_list = __root.wl_list_insert_list;
};
pub extern fn wl_list_init(list: [*c]struct_wl_list) void;
pub extern fn wl_list_insert(list: [*c]struct_wl_list, elm: [*c]struct_wl_list) void;
pub extern fn wl_list_remove(elm: [*c]struct_wl_list) void;
pub extern fn wl_list_length(list: [*c]const struct_wl_list) c_int;
pub extern fn wl_list_empty(list: [*c]const struct_wl_list) c_int;
pub extern fn wl_list_insert_list(list: [*c]struct_wl_list, other: [*c]struct_wl_list) void;
pub const struct_wl_array = extern struct {
    size: usize = 0,
    alloc: usize = 0,
    data: ?*anyopaque = null,
    pub const wl_array_init = __root.wl_array_init;
    pub const wl_array_release = __root.wl_array_release;
    pub const wl_array_add = __root.wl_array_add;
    pub const wl_array_copy = __root.wl_array_copy;
    pub const init = __root.wl_array_init;
    pub const release = __root.wl_array_release;
    pub const add = __root.wl_array_add;
    pub const copy = __root.wl_array_copy;
};
pub extern fn wl_array_init(array: [*c]struct_wl_array) void;
pub extern fn wl_array_release(array: [*c]struct_wl_array) void;
pub extern fn wl_array_add(array: [*c]struct_wl_array, size: usize) ?*anyopaque;
pub extern fn wl_array_copy(array: [*c]struct_wl_array, source: [*c]struct_wl_array) c_int;
pub const wl_fixed_t = i32;
pub fn wl_fixed_to_double(arg_f: wl_fixed_t) callconv(.c) f64 {
    var f = arg_f;
    _ = &f;
    return @as(f64, @floatFromInt(f)) / @as(f64, 256.0);
}
pub fn wl_fixed_from_double(arg_d: f64) callconv(.c) wl_fixed_t {
    var d = arg_d;
    _ = &d;
    return @intFromFloat(round(d * @as(f64, 256.0)));
}
pub fn wl_fixed_to_int(arg_f: wl_fixed_t) callconv(.c) c_int {
    var f = arg_f;
    _ = &f;
    return @divTrunc(f, @as(c_int, 256));
}
pub fn wl_fixed_from_int(arg_i: c_int) callconv(.c) wl_fixed_t {
    var i = arg_i;
    _ = &i;
    return i * @as(c_int, 256);
}
pub const union_wl_argument = extern union {
    i: i32,
    u: u32,
    f: wl_fixed_t,
    s: [*c]const u8,
    o: ?*struct_wl_object,
    n: u32,
    a: [*c]struct_wl_array,
    h: i32,
};
pub const wl_dispatcher_func_t = ?*const fn (user_data: ?*const anyopaque, target: ?*anyopaque, opcode: u32, msg: [*c]const struct_wl_message, args: [*c]union_wl_argument) callconv(.c) c_int;
pub const wl_log_func_t = ?*const fn (fmt: [*c]const u8, args: [*c]struct___va_list_tag_3) callconv(.c) void;
pub const WL_ITERATOR_STOP: c_int = 0;
pub const WL_ITERATOR_CONTINUE: c_int = 1;
pub const enum_wl_iterator_result = c_uint;
pub const struct_timespec = extern struct {
    tv_sec: __time_t = 0,
    tv_nsec: __syscall_slong_t = 0,
    pub const nanosleep = __root.nanosleep;
    pub const timespec_get = __root.timespec_get;
    pub const timespec_getres = __root.timespec_getres;
    pub const get = __root.timespec_get;
    pub const getres = __root.timespec_getres;
};
pub const struct_wl_proxy = opaque {
    pub const wl_proxy_marshal_flags = __root.wl_proxy_marshal_flags;
    pub const wl_proxy_marshal_array_flags = __root.wl_proxy_marshal_array_flags;
    pub const wl_proxy_marshal = __root.wl_proxy_marshal;
    pub const wl_proxy_marshal_array = __root.wl_proxy_marshal_array;
    pub const wl_proxy_create = __root.wl_proxy_create;
    pub const wl_proxy_marshal_constructor = __root.wl_proxy_marshal_constructor;
    pub const wl_proxy_marshal_constructor_versioned = __root.wl_proxy_marshal_constructor_versioned;
    pub const wl_proxy_marshal_array_constructor = __root.wl_proxy_marshal_array_constructor;
    pub const wl_proxy_marshal_array_constructor_versioned = __root.wl_proxy_marshal_array_constructor_versioned;
    pub const wl_proxy_destroy = __root.wl_proxy_destroy;
    pub const wl_proxy_add_listener = __root.wl_proxy_add_listener;
    pub const wl_proxy_get_listener = __root.wl_proxy_get_listener;
    pub const wl_proxy_add_dispatcher = __root.wl_proxy_add_dispatcher;
    pub const wl_proxy_set_user_data = __root.wl_proxy_set_user_data;
    pub const wl_proxy_get_user_data = __root.wl_proxy_get_user_data;
    pub const wl_proxy_get_version = __root.wl_proxy_get_version;
    pub const wl_proxy_get_id = __root.wl_proxy_get_id;
    pub const wl_proxy_set_tag = __root.wl_proxy_set_tag;
    pub const wl_proxy_get_tag = __root.wl_proxy_get_tag;
    pub const wl_proxy_get_class = __root.wl_proxy_get_class;
    pub const wl_proxy_get_interface = __root.wl_proxy_get_interface;
    pub const wl_proxy_get_display = __root.wl_proxy_get_display;
    pub const wl_proxy_set_queue = __root.wl_proxy_set_queue;
    pub const wl_proxy_get_queue = __root.wl_proxy_get_queue;
    pub const marshal_flags = __root.wl_proxy_marshal_flags;
    pub const marshal_array_flags = __root.wl_proxy_marshal_array_flags;
    pub const marshal = __root.wl_proxy_marshal;
    pub const marshal_array = __root.wl_proxy_marshal_array;
    pub const create = __root.wl_proxy_create;
    pub const marshal_constructor = __root.wl_proxy_marshal_constructor;
    pub const marshal_constructor_versioned = __root.wl_proxy_marshal_constructor_versioned;
    pub const marshal_array_constructor = __root.wl_proxy_marshal_array_constructor;
    pub const marshal_array_constructor_versioned = __root.wl_proxy_marshal_array_constructor_versioned;
    pub const destroy = __root.wl_proxy_destroy;
    pub const add_listener = __root.wl_proxy_add_listener;
    pub const get_listener = __root.wl_proxy_get_listener;
    pub const add_dispatcher = __root.wl_proxy_add_dispatcher;
    pub const set_user_data = __root.wl_proxy_set_user_data;
    pub const get_user_data = __root.wl_proxy_get_user_data;
    pub const get_version = __root.wl_proxy_get_version;
    pub const get_id = __root.wl_proxy_get_id;
    pub const set_tag = __root.wl_proxy_set_tag;
    pub const get_tag = __root.wl_proxy_get_tag;
    pub const get_class = __root.wl_proxy_get_class;
    pub const get_interface = __root.wl_proxy_get_interface;
    pub const get_display = __root.wl_proxy_get_display;
    pub const set_queue = __root.wl_proxy_set_queue;
    pub const get_queue = __root.wl_proxy_get_queue;
};
pub const struct_wl_display = opaque {
    pub const wl_display_disconnect = __root.wl_display_disconnect;
    pub const wl_display_get_fd = __root.wl_display_get_fd;
    pub const wl_display_dispatch = __root.wl_display_dispatch;
    pub const wl_display_dispatch_queue = __root.wl_display_dispatch_queue;
    pub const wl_display_dispatch_timeout = __root.wl_display_dispatch_timeout;
    pub const wl_display_dispatch_queue_timeout = __root.wl_display_dispatch_queue_timeout;
    pub const wl_display_dispatch_queue_pending = __root.wl_display_dispatch_queue_pending;
    pub const wl_display_dispatch_queue_pending_single = __root.wl_display_dispatch_queue_pending_single;
    pub const wl_display_dispatch_pending = __root.wl_display_dispatch_pending;
    pub const wl_display_dispatch_pending_single = __root.wl_display_dispatch_pending_single;
    pub const wl_display_get_error = __root.wl_display_get_error;
    pub const wl_display_get_protocol_error = __root.wl_display_get_protocol_error;
    pub const wl_display_flush = __root.wl_display_flush;
    pub const wl_display_roundtrip_queue = __root.wl_display_roundtrip_queue;
    pub const wl_display_roundtrip = __root.wl_display_roundtrip;
    pub const wl_display_create_queue = __root.wl_display_create_queue;
    pub const wl_display_create_queue_with_name = __root.wl_display_create_queue_with_name;
    pub const wl_display_prepare_read_queue = __root.wl_display_prepare_read_queue;
    pub const wl_display_prepare_read = __root.wl_display_prepare_read;
    pub const wl_display_cancel_read = __root.wl_display_cancel_read;
    pub const wl_display_read_events = __root.wl_display_read_events;
    pub const wl_display_set_max_buffer_size = __root.wl_display_set_max_buffer_size;
    pub const wl_display_add_listener = __root.wl_display_add_listener;
    pub const wl_display_set_user_data = __root.wl_display_set_user_data;
    pub const wl_display_get_user_data = __root.wl_display_get_user_data;
    pub const wl_display_get_version = __root.wl_display_get_version;
    pub const wl_display_sync = __root.wl_display_sync;
    pub const wl_display_get_registry = __root.wl_display_get_registry;
    pub const disconnect = __root.wl_display_disconnect;
    pub const get_fd = __root.wl_display_get_fd;
    pub const dispatch = __root.wl_display_dispatch;
    pub const dispatch_queue = __root.wl_display_dispatch_queue;
    pub const dispatch_timeout = __root.wl_display_dispatch_timeout;
    pub const dispatch_queue_timeout = __root.wl_display_dispatch_queue_timeout;
    pub const dispatch_queue_pending = __root.wl_display_dispatch_queue_pending;
    pub const dispatch_queue_pending_single = __root.wl_display_dispatch_queue_pending_single;
    pub const dispatch_pending = __root.wl_display_dispatch_pending;
    pub const dispatch_pending_single = __root.wl_display_dispatch_pending_single;
    pub const get_error = __root.wl_display_get_error;
    pub const get_protocol_error = __root.wl_display_get_protocol_error;
    pub const flush = __root.wl_display_flush;
    pub const roundtrip_queue = __root.wl_display_roundtrip_queue;
    pub const roundtrip = __root.wl_display_roundtrip;
    pub const create_queue = __root.wl_display_create_queue;
    pub const create_queue_with_name = __root.wl_display_create_queue_with_name;
    pub const prepare_read_queue = __root.wl_display_prepare_read_queue;
    pub const prepare_read = __root.wl_display_prepare_read;
    pub const cancel_read = __root.wl_display_cancel_read;
    pub const read_events = __root.wl_display_read_events;
    pub const set_max_buffer_size = __root.wl_display_set_max_buffer_size;
    pub const add_listener = __root.wl_display_add_listener;
    pub const set_user_data = __root.wl_display_set_user_data;
    pub const get_user_data = __root.wl_display_get_user_data;
    pub const get_version = __root.wl_display_get_version;
    pub const get_registry = __root.wl_display_get_registry;
};
pub const struct_wl_event_queue = opaque {
    pub const wl_event_queue_destroy = __root.wl_event_queue_destroy;
    pub const wl_event_queue_get_name = __root.wl_event_queue_get_name;
    pub const destroy = __root.wl_event_queue_destroy;
    pub const get_name = __root.wl_event_queue_get_name;
};
pub extern fn wl_event_queue_destroy(queue: ?*struct_wl_event_queue) void;
pub extern fn wl_proxy_marshal_flags(proxy: ?*struct_wl_proxy, opcode: u32, interface: [*c]const struct_wl_interface, version: u32, flags: u32, ...) ?*struct_wl_proxy;
pub extern fn wl_proxy_marshal_array_flags(proxy: ?*struct_wl_proxy, opcode: u32, interface: [*c]const struct_wl_interface, version: u32, flags: u32, args: [*c]union_wl_argument) ?*struct_wl_proxy;
pub extern fn wl_proxy_marshal(p: ?*struct_wl_proxy, opcode: u32, ...) void;
pub extern fn wl_proxy_marshal_array(p: ?*struct_wl_proxy, opcode: u32, args: [*c]union_wl_argument) void;
pub extern fn wl_proxy_create(factory: ?*struct_wl_proxy, interface: [*c]const struct_wl_interface) ?*struct_wl_proxy;
pub extern fn wl_proxy_create_wrapper(proxy: ?*anyopaque) ?*anyopaque;
pub extern fn wl_proxy_wrapper_destroy(proxy_wrapper: ?*anyopaque) void;
pub extern fn wl_proxy_marshal_constructor(proxy: ?*struct_wl_proxy, opcode: u32, interface: [*c]const struct_wl_interface, ...) ?*struct_wl_proxy;
pub extern fn wl_proxy_marshal_constructor_versioned(proxy: ?*struct_wl_proxy, opcode: u32, interface: [*c]const struct_wl_interface, version: u32, ...) ?*struct_wl_proxy;
pub extern fn wl_proxy_marshal_array_constructor(proxy: ?*struct_wl_proxy, opcode: u32, args: [*c]union_wl_argument, interface: [*c]const struct_wl_interface) ?*struct_wl_proxy;
pub extern fn wl_proxy_marshal_array_constructor_versioned(proxy: ?*struct_wl_proxy, opcode: u32, args: [*c]union_wl_argument, interface: [*c]const struct_wl_interface, version: u32) ?*struct_wl_proxy;
pub extern fn wl_proxy_destroy(proxy: ?*struct_wl_proxy) void;
pub extern fn wl_proxy_add_listener(proxy: ?*struct_wl_proxy, implementation: [*c]?*const fn () callconv(.c) void, data: ?*anyopaque) c_int;
pub extern fn wl_proxy_get_listener(proxy: ?*struct_wl_proxy) ?*const anyopaque;
pub extern fn wl_proxy_add_dispatcher(proxy: ?*struct_wl_proxy, dispatcher_func: wl_dispatcher_func_t, dispatcher_data: ?*const anyopaque, data: ?*anyopaque) c_int;
pub extern fn wl_proxy_set_user_data(proxy: ?*struct_wl_proxy, user_data: ?*anyopaque) void;
pub extern fn wl_proxy_get_user_data(proxy: ?*struct_wl_proxy) ?*anyopaque;
pub extern fn wl_proxy_get_version(proxy: ?*struct_wl_proxy) u32;
pub extern fn wl_proxy_get_id(proxy: ?*struct_wl_proxy) u32;
pub extern fn wl_proxy_set_tag(proxy: ?*struct_wl_proxy, tag: [*c]const [*c]const u8) void;
pub extern fn wl_proxy_get_tag(proxy: ?*struct_wl_proxy) [*c]const [*c]const u8;
pub extern fn wl_proxy_get_class(proxy: ?*struct_wl_proxy) [*c]const u8;
pub extern fn wl_proxy_get_interface(proxy: ?*struct_wl_proxy) [*c]const struct_wl_interface;
pub extern fn wl_proxy_get_display(proxy: ?*struct_wl_proxy) ?*struct_wl_display;
pub extern fn wl_proxy_set_queue(proxy: ?*struct_wl_proxy, queue: ?*struct_wl_event_queue) void;
pub extern fn wl_proxy_get_queue(proxy: ?*const struct_wl_proxy) ?*struct_wl_event_queue;
pub extern fn wl_event_queue_get_name(queue: ?*const struct_wl_event_queue) [*c]const u8;
pub extern fn wl_display_connect(name: [*c]const u8) ?*struct_wl_display;
pub extern fn wl_display_connect_to_fd(fd: c_int) ?*struct_wl_display;
pub extern fn wl_display_disconnect(display: ?*struct_wl_display) void;
pub extern fn wl_display_get_fd(display: ?*struct_wl_display) c_int;
pub extern fn wl_display_dispatch(display: ?*struct_wl_display) c_int;
pub extern fn wl_display_dispatch_queue(display: ?*struct_wl_display, queue: ?*struct_wl_event_queue) c_int;
pub extern fn wl_display_dispatch_timeout(display: ?*struct_wl_display, timeout: [*c]const struct_timespec) c_int;
pub extern fn wl_display_dispatch_queue_timeout(display: ?*struct_wl_display, queue: ?*struct_wl_event_queue, timeout: [*c]const struct_timespec) c_int;
pub extern fn wl_display_dispatch_queue_pending(display: ?*struct_wl_display, queue: ?*struct_wl_event_queue) c_int;
pub extern fn wl_display_dispatch_queue_pending_single(display: ?*struct_wl_display, queue: ?*struct_wl_event_queue) c_int;
pub extern fn wl_display_dispatch_pending(display: ?*struct_wl_display) c_int;
pub extern fn wl_display_dispatch_pending_single(display: ?*struct_wl_display) c_int;
pub extern fn wl_display_get_error(display: ?*struct_wl_display) c_int;
pub extern fn wl_display_get_protocol_error(display: ?*struct_wl_display, interface: [*c][*c]const struct_wl_interface, id: [*c]u32) u32;
pub extern fn wl_display_flush(display: ?*struct_wl_display) c_int;
pub extern fn wl_display_roundtrip_queue(display: ?*struct_wl_display, queue: ?*struct_wl_event_queue) c_int;
pub extern fn wl_display_roundtrip(display: ?*struct_wl_display) c_int;
pub extern fn wl_display_create_queue(display: ?*struct_wl_display) ?*struct_wl_event_queue;
pub extern fn wl_display_create_queue_with_name(display: ?*struct_wl_display, name: [*c]const u8) ?*struct_wl_event_queue;
pub extern fn wl_display_prepare_read_queue(display: ?*struct_wl_display, queue: ?*struct_wl_event_queue) c_int;
pub extern fn wl_display_prepare_read(display: ?*struct_wl_display) c_int;
pub extern fn wl_display_cancel_read(display: ?*struct_wl_display) void;
pub extern fn wl_display_read_events(display: ?*struct_wl_display) c_int;
pub extern fn wl_log_set_handler_client(handler: wl_log_func_t) void;
pub extern fn wl_display_set_max_buffer_size(display: ?*struct_wl_display, max_buffer_size: usize) void;
pub const struct_wl_buffer = opaque {
    pub const wl_buffer_add_listener = __root.wl_buffer_add_listener;
    pub const wl_buffer_set_user_data = __root.wl_buffer_set_user_data;
    pub const wl_buffer_get_user_data = __root.wl_buffer_get_user_data;
    pub const wl_buffer_get_version = __root.wl_buffer_get_version;
    pub const wl_buffer_destroy = __root.wl_buffer_destroy;
    pub const add_listener = __root.wl_buffer_add_listener;
    pub const set_user_data = __root.wl_buffer_set_user_data;
    pub const get_user_data = __root.wl_buffer_get_user_data;
    pub const get_version = __root.wl_buffer_get_version;
    pub const destroy = __root.wl_buffer_destroy;
};
pub const struct_wl_callback = opaque {
    pub const wl_callback_add_listener = __root.wl_callback_add_listener;
    pub const wl_callback_set_user_data = __root.wl_callback_set_user_data;
    pub const wl_callback_get_user_data = __root.wl_callback_get_user_data;
    pub const wl_callback_get_version = __root.wl_callback_get_version;
    pub const wl_callback_destroy = __root.wl_callback_destroy;
    pub const add_listener = __root.wl_callback_add_listener;
    pub const set_user_data = __root.wl_callback_set_user_data;
    pub const get_user_data = __root.wl_callback_get_user_data;
    pub const get_version = __root.wl_callback_get_version;
    pub const destroy = __root.wl_callback_destroy;
};
pub const struct_wl_compositor = opaque {
    pub const wl_compositor_set_user_data = __root.wl_compositor_set_user_data;
    pub const wl_compositor_get_user_data = __root.wl_compositor_get_user_data;
    pub const wl_compositor_get_version = __root.wl_compositor_get_version;
    pub const wl_compositor_destroy = __root.wl_compositor_destroy;
    pub const wl_compositor_create_surface = __root.wl_compositor_create_surface;
    pub const wl_compositor_create_region = __root.wl_compositor_create_region;
    pub const wl_compositor_release = __root.wl_compositor_release;
    pub const set_user_data = __root.wl_compositor_set_user_data;
    pub const get_user_data = __root.wl_compositor_get_user_data;
    pub const get_version = __root.wl_compositor_get_version;
    pub const destroy = __root.wl_compositor_destroy;
    pub const create_surface = __root.wl_compositor_create_surface;
    pub const create_region = __root.wl_compositor_create_region;
    pub const release = __root.wl_compositor_release;
};
pub const struct_wl_data_device = opaque {
    pub const wl_data_device_add_listener = __root.wl_data_device_add_listener;
    pub const wl_data_device_set_user_data = __root.wl_data_device_set_user_data;
    pub const wl_data_device_get_user_data = __root.wl_data_device_get_user_data;
    pub const wl_data_device_get_version = __root.wl_data_device_get_version;
    pub const wl_data_device_destroy = __root.wl_data_device_destroy;
    pub const wl_data_device_start_drag = __root.wl_data_device_start_drag;
    pub const wl_data_device_set_selection = __root.wl_data_device_set_selection;
    pub const wl_data_device_release = __root.wl_data_device_release;
    pub const add_listener = __root.wl_data_device_add_listener;
    pub const set_user_data = __root.wl_data_device_set_user_data;
    pub const get_user_data = __root.wl_data_device_get_user_data;
    pub const get_version = __root.wl_data_device_get_version;
    pub const destroy = __root.wl_data_device_destroy;
    pub const start_drag = __root.wl_data_device_start_drag;
    pub const set_selection = __root.wl_data_device_set_selection;
    pub const release = __root.wl_data_device_release;
};
pub const struct_wl_data_device_manager = opaque {
    pub const wl_data_device_manager_set_user_data = __root.wl_data_device_manager_set_user_data;
    pub const wl_data_device_manager_get_user_data = __root.wl_data_device_manager_get_user_data;
    pub const wl_data_device_manager_get_version = __root.wl_data_device_manager_get_version;
    pub const wl_data_device_manager_destroy = __root.wl_data_device_manager_destroy;
    pub const wl_data_device_manager_create_data_source = __root.wl_data_device_manager_create_data_source;
    pub const wl_data_device_manager_get_data_device = __root.wl_data_device_manager_get_data_device;
    pub const wl_data_device_manager_release = __root.wl_data_device_manager_release;
    pub const set_user_data = __root.wl_data_device_manager_set_user_data;
    pub const get_user_data = __root.wl_data_device_manager_get_user_data;
    pub const get_version = __root.wl_data_device_manager_get_version;
    pub const destroy = __root.wl_data_device_manager_destroy;
    pub const create_data_source = __root.wl_data_device_manager_create_data_source;
    pub const get_data_device = __root.wl_data_device_manager_get_data_device;
    pub const release = __root.wl_data_device_manager_release;
};
pub const struct_wl_data_offer = opaque {
    pub const wl_data_offer_add_listener = __root.wl_data_offer_add_listener;
    pub const wl_data_offer_set_user_data = __root.wl_data_offer_set_user_data;
    pub const wl_data_offer_get_user_data = __root.wl_data_offer_get_user_data;
    pub const wl_data_offer_get_version = __root.wl_data_offer_get_version;
    pub const wl_data_offer_accept = __root.wl_data_offer_accept;
    pub const wl_data_offer_receive = __root.wl_data_offer_receive;
    pub const wl_data_offer_destroy = __root.wl_data_offer_destroy;
    pub const wl_data_offer_finish = __root.wl_data_offer_finish;
    pub const wl_data_offer_set_actions = __root.wl_data_offer_set_actions;
    pub const add_listener = __root.wl_data_offer_add_listener;
    pub const set_user_data = __root.wl_data_offer_set_user_data;
    pub const get_user_data = __root.wl_data_offer_get_user_data;
    pub const get_version = __root.wl_data_offer_get_version;
    pub const accept = __root.wl_data_offer_accept;
    pub const receive = __root.wl_data_offer_receive;
    pub const destroy = __root.wl_data_offer_destroy;
    pub const finish = __root.wl_data_offer_finish;
    pub const set_actions = __root.wl_data_offer_set_actions;
};
pub const struct_wl_data_source = opaque {
    pub const wl_data_source_add_listener = __root.wl_data_source_add_listener;
    pub const wl_data_source_set_user_data = __root.wl_data_source_set_user_data;
    pub const wl_data_source_get_user_data = __root.wl_data_source_get_user_data;
    pub const wl_data_source_get_version = __root.wl_data_source_get_version;
    pub const wl_data_source_offer = __root.wl_data_source_offer;
    pub const wl_data_source_destroy = __root.wl_data_source_destroy;
    pub const wl_data_source_set_actions = __root.wl_data_source_set_actions;
    pub const add_listener = __root.wl_data_source_add_listener;
    pub const set_user_data = __root.wl_data_source_set_user_data;
    pub const get_user_data = __root.wl_data_source_get_user_data;
    pub const get_version = __root.wl_data_source_get_version;
    pub const offer = __root.wl_data_source_offer;
    pub const destroy = __root.wl_data_source_destroy;
    pub const set_actions = __root.wl_data_source_set_actions;
};
pub const struct_wl_fixes = opaque {
    pub const wl_fixes_set_user_data = __root.wl_fixes_set_user_data;
    pub const wl_fixes_get_user_data = __root.wl_fixes_get_user_data;
    pub const wl_fixes_get_version = __root.wl_fixes_get_version;
    pub const wl_fixes_destroy = __root.wl_fixes_destroy;
    pub const wl_fixes_destroy_registry = __root.wl_fixes_destroy_registry;
    pub const wl_fixes_ack_global_remove = __root.wl_fixes_ack_global_remove;
    pub const set_user_data = __root.wl_fixes_set_user_data;
    pub const get_user_data = __root.wl_fixes_get_user_data;
    pub const get_version = __root.wl_fixes_get_version;
    pub const destroy = __root.wl_fixes_destroy;
    pub const destroy_registry = __root.wl_fixes_destroy_registry;
    pub const ack_global_remove = __root.wl_fixes_ack_global_remove;
};
pub const struct_wl_keyboard = opaque {
    pub const wl_keyboard_add_listener = __root.wl_keyboard_add_listener;
    pub const wl_keyboard_set_user_data = __root.wl_keyboard_set_user_data;
    pub const wl_keyboard_get_user_data = __root.wl_keyboard_get_user_data;
    pub const wl_keyboard_get_version = __root.wl_keyboard_get_version;
    pub const wl_keyboard_destroy = __root.wl_keyboard_destroy;
    pub const wl_keyboard_release = __root.wl_keyboard_release;
    pub const add_listener = __root.wl_keyboard_add_listener;
    pub const set_user_data = __root.wl_keyboard_set_user_data;
    pub const get_user_data = __root.wl_keyboard_get_user_data;
    pub const get_version = __root.wl_keyboard_get_version;
    pub const destroy = __root.wl_keyboard_destroy;
    pub const release = __root.wl_keyboard_release;
};
pub const struct_wl_output = opaque {
    pub const wl_output_add_listener = __root.wl_output_add_listener;
    pub const wl_output_set_user_data = __root.wl_output_set_user_data;
    pub const wl_output_get_user_data = __root.wl_output_get_user_data;
    pub const wl_output_get_version = __root.wl_output_get_version;
    pub const wl_output_destroy = __root.wl_output_destroy;
    pub const wl_output_release = __root.wl_output_release;
    pub const add_listener = __root.wl_output_add_listener;
    pub const set_user_data = __root.wl_output_set_user_data;
    pub const get_user_data = __root.wl_output_get_user_data;
    pub const get_version = __root.wl_output_get_version;
    pub const destroy = __root.wl_output_destroy;
    pub const release = __root.wl_output_release;
};
pub const struct_wl_pointer = opaque {
    pub const wl_pointer_add_listener = __root.wl_pointer_add_listener;
    pub const wl_pointer_set_user_data = __root.wl_pointer_set_user_data;
    pub const wl_pointer_get_user_data = __root.wl_pointer_get_user_data;
    pub const wl_pointer_get_version = __root.wl_pointer_get_version;
    pub const wl_pointer_destroy = __root.wl_pointer_destroy;
    pub const wl_pointer_set_cursor = __root.wl_pointer_set_cursor;
    pub const wl_pointer_release = __root.wl_pointer_release;
    pub const add_listener = __root.wl_pointer_add_listener;
    pub const set_user_data = __root.wl_pointer_set_user_data;
    pub const get_user_data = __root.wl_pointer_get_user_data;
    pub const get_version = __root.wl_pointer_get_version;
    pub const destroy = __root.wl_pointer_destroy;
    pub const set_cursor = __root.wl_pointer_set_cursor;
    pub const release = __root.wl_pointer_release;
};
pub const struct_wl_region = opaque {
    pub const wl_region_set_user_data = __root.wl_region_set_user_data;
    pub const wl_region_get_user_data = __root.wl_region_get_user_data;
    pub const wl_region_get_version = __root.wl_region_get_version;
    pub const wl_region_destroy = __root.wl_region_destroy;
    pub const wl_region_add = __root.wl_region_add;
    pub const wl_region_subtract = __root.wl_region_subtract;
    pub const set_user_data = __root.wl_region_set_user_data;
    pub const get_user_data = __root.wl_region_get_user_data;
    pub const get_version = __root.wl_region_get_version;
    pub const destroy = __root.wl_region_destroy;
    pub const add = __root.wl_region_add;
    pub const subtract = __root.wl_region_subtract;
};
pub const struct_wl_registry = opaque {
    pub const wl_registry_add_listener = __root.wl_registry_add_listener;
    pub const wl_registry_set_user_data = __root.wl_registry_set_user_data;
    pub const wl_registry_get_user_data = __root.wl_registry_get_user_data;
    pub const wl_registry_get_version = __root.wl_registry_get_version;
    pub const wl_registry_destroy = __root.wl_registry_destroy;
    pub const wl_registry_bind = __root.wl_registry_bind;
    pub const add_listener = __root.wl_registry_add_listener;
    pub const set_user_data = __root.wl_registry_set_user_data;
    pub const get_user_data = __root.wl_registry_get_user_data;
    pub const get_version = __root.wl_registry_get_version;
    pub const destroy = __root.wl_registry_destroy;
    pub const bind = __root.wl_registry_bind;
};
pub const struct_wl_seat = opaque {
    pub const wl_seat_add_listener = __root.wl_seat_add_listener;
    pub const wl_seat_set_user_data = __root.wl_seat_set_user_data;
    pub const wl_seat_get_user_data = __root.wl_seat_get_user_data;
    pub const wl_seat_get_version = __root.wl_seat_get_version;
    pub const wl_seat_destroy = __root.wl_seat_destroy;
    pub const wl_seat_get_pointer = __root.wl_seat_get_pointer;
    pub const wl_seat_get_keyboard = __root.wl_seat_get_keyboard;
    pub const wl_seat_get_touch = __root.wl_seat_get_touch;
    pub const wl_seat_release = __root.wl_seat_release;
    pub const add_listener = __root.wl_seat_add_listener;
    pub const set_user_data = __root.wl_seat_set_user_data;
    pub const get_user_data = __root.wl_seat_get_user_data;
    pub const get_version = __root.wl_seat_get_version;
    pub const destroy = __root.wl_seat_destroy;
    pub const get_pointer = __root.wl_seat_get_pointer;
    pub const get_keyboard = __root.wl_seat_get_keyboard;
    pub const get_touch = __root.wl_seat_get_touch;
    pub const release = __root.wl_seat_release;
};
pub const struct_wl_shell = opaque {
    pub const wl_shell_set_user_data = __root.wl_shell_set_user_data;
    pub const wl_shell_get_user_data = __root.wl_shell_get_user_data;
    pub const wl_shell_get_version = __root.wl_shell_get_version;
    pub const wl_shell_destroy = __root.wl_shell_destroy;
    pub const wl_shell_get_shell_surface = __root.wl_shell_get_shell_surface;
    pub const set_user_data = __root.wl_shell_set_user_data;
    pub const get_user_data = __root.wl_shell_get_user_data;
    pub const get_version = __root.wl_shell_get_version;
    pub const destroy = __root.wl_shell_destroy;
    pub const get_shell_surface = __root.wl_shell_get_shell_surface;
};
pub const struct_wl_shell_surface = opaque {
    pub const wl_shell_surface_add_listener = __root.wl_shell_surface_add_listener;
    pub const wl_shell_surface_set_user_data = __root.wl_shell_surface_set_user_data;
    pub const wl_shell_surface_get_user_data = __root.wl_shell_surface_get_user_data;
    pub const wl_shell_surface_get_version = __root.wl_shell_surface_get_version;
    pub const wl_shell_surface_destroy = __root.wl_shell_surface_destroy;
    pub const wl_shell_surface_pong = __root.wl_shell_surface_pong;
    pub const wl_shell_surface_move = __root.wl_shell_surface_move;
    pub const wl_shell_surface_resize = __root.wl_shell_surface_resize;
    pub const wl_shell_surface_set_toplevel = __root.wl_shell_surface_set_toplevel;
    pub const wl_shell_surface_set_transient = __root.wl_shell_surface_set_transient;
    pub const wl_shell_surface_set_fullscreen = __root.wl_shell_surface_set_fullscreen;
    pub const wl_shell_surface_set_popup = __root.wl_shell_surface_set_popup;
    pub const wl_shell_surface_set_maximized = __root.wl_shell_surface_set_maximized;
    pub const wl_shell_surface_set_title = __root.wl_shell_surface_set_title;
    pub const wl_shell_surface_set_class = __root.wl_shell_surface_set_class;
    pub const add_listener = __root.wl_shell_surface_add_listener;
    pub const set_user_data = __root.wl_shell_surface_set_user_data;
    pub const get_user_data = __root.wl_shell_surface_get_user_data;
    pub const get_version = __root.wl_shell_surface_get_version;
    pub const destroy = __root.wl_shell_surface_destroy;
    pub const pong = __root.wl_shell_surface_pong;
    pub const move = __root.wl_shell_surface_move;
    pub const resize = __root.wl_shell_surface_resize;
    pub const set_toplevel = __root.wl_shell_surface_set_toplevel;
    pub const set_transient = __root.wl_shell_surface_set_transient;
    pub const set_fullscreen = __root.wl_shell_surface_set_fullscreen;
    pub const set_popup = __root.wl_shell_surface_set_popup;
    pub const set_maximized = __root.wl_shell_surface_set_maximized;
    pub const set_title = __root.wl_shell_surface_set_title;
    pub const set_class = __root.wl_shell_surface_set_class;
};
pub const struct_wl_shm = opaque {
    pub const wl_shm_add_listener = __root.wl_shm_add_listener;
    pub const wl_shm_set_user_data = __root.wl_shm_set_user_data;
    pub const wl_shm_get_user_data = __root.wl_shm_get_user_data;
    pub const wl_shm_get_version = __root.wl_shm_get_version;
    pub const wl_shm_destroy = __root.wl_shm_destroy;
    pub const wl_shm_create_pool = __root.wl_shm_create_pool;
    pub const wl_shm_release = __root.wl_shm_release;
    pub const add_listener = __root.wl_shm_add_listener;
    pub const set_user_data = __root.wl_shm_set_user_data;
    pub const get_user_data = __root.wl_shm_get_user_data;
    pub const get_version = __root.wl_shm_get_version;
    pub const destroy = __root.wl_shm_destroy;
    pub const create_pool = __root.wl_shm_create_pool;
    pub const release = __root.wl_shm_release;
};
pub const struct_wl_shm_pool = opaque {
    pub const wl_shm_pool_set_user_data = __root.wl_shm_pool_set_user_data;
    pub const wl_shm_pool_get_user_data = __root.wl_shm_pool_get_user_data;
    pub const wl_shm_pool_get_version = __root.wl_shm_pool_get_version;
    pub const wl_shm_pool_create_buffer = __root.wl_shm_pool_create_buffer;
    pub const wl_shm_pool_destroy = __root.wl_shm_pool_destroy;
    pub const wl_shm_pool_resize = __root.wl_shm_pool_resize;
    pub const set_user_data = __root.wl_shm_pool_set_user_data;
    pub const get_user_data = __root.wl_shm_pool_get_user_data;
    pub const get_version = __root.wl_shm_pool_get_version;
    pub const create_buffer = __root.wl_shm_pool_create_buffer;
    pub const destroy = __root.wl_shm_pool_destroy;
    pub const resize = __root.wl_shm_pool_resize;
};
pub const struct_wl_subcompositor = opaque {
    pub const wl_subcompositor_set_user_data = __root.wl_subcompositor_set_user_data;
    pub const wl_subcompositor_get_user_data = __root.wl_subcompositor_get_user_data;
    pub const wl_subcompositor_get_version = __root.wl_subcompositor_get_version;
    pub const wl_subcompositor_destroy = __root.wl_subcompositor_destroy;
    pub const wl_subcompositor_get_subsurface = __root.wl_subcompositor_get_subsurface;
    pub const set_user_data = __root.wl_subcompositor_set_user_data;
    pub const get_user_data = __root.wl_subcompositor_get_user_data;
    pub const get_version = __root.wl_subcompositor_get_version;
    pub const destroy = __root.wl_subcompositor_destroy;
    pub const get_subsurface = __root.wl_subcompositor_get_subsurface;
};
pub const struct_wl_subsurface = opaque {
    pub const wl_subsurface_set_user_data = __root.wl_subsurface_set_user_data;
    pub const wl_subsurface_get_user_data = __root.wl_subsurface_get_user_data;
    pub const wl_subsurface_get_version = __root.wl_subsurface_get_version;
    pub const wl_subsurface_destroy = __root.wl_subsurface_destroy;
    pub const wl_subsurface_set_position = __root.wl_subsurface_set_position;
    pub const wl_subsurface_place_above = __root.wl_subsurface_place_above;
    pub const wl_subsurface_place_below = __root.wl_subsurface_place_below;
    pub const wl_subsurface_set_sync = __root.wl_subsurface_set_sync;
    pub const wl_subsurface_set_desync = __root.wl_subsurface_set_desync;
    pub const set_user_data = __root.wl_subsurface_set_user_data;
    pub const get_user_data = __root.wl_subsurface_get_user_data;
    pub const get_version = __root.wl_subsurface_get_version;
    pub const destroy = __root.wl_subsurface_destroy;
    pub const set_position = __root.wl_subsurface_set_position;
    pub const place_above = __root.wl_subsurface_place_above;
    pub const place_below = __root.wl_subsurface_place_below;
    pub const set_sync = __root.wl_subsurface_set_sync;
    pub const set_desync = __root.wl_subsurface_set_desync;
};
pub const struct_wl_surface = opaque {
    pub const wl_surface_add_listener = __root.wl_surface_add_listener;
    pub const wl_surface_set_user_data = __root.wl_surface_set_user_data;
    pub const wl_surface_get_user_data = __root.wl_surface_get_user_data;
    pub const wl_surface_get_version = __root.wl_surface_get_version;
    pub const wl_surface_destroy = __root.wl_surface_destroy;
    pub const wl_surface_attach = __root.wl_surface_attach;
    pub const wl_surface_damage = __root.wl_surface_damage;
    pub const wl_surface_frame = __root.wl_surface_frame;
    pub const wl_surface_set_opaque_region = __root.wl_surface_set_opaque_region;
    pub const wl_surface_set_input_region = __root.wl_surface_set_input_region;
    pub const wl_surface_commit = __root.wl_surface_commit;
    pub const wl_surface_set_buffer_transform = __root.wl_surface_set_buffer_transform;
    pub const wl_surface_set_buffer_scale = __root.wl_surface_set_buffer_scale;
    pub const wl_surface_damage_buffer = __root.wl_surface_damage_buffer;
    pub const wl_surface_offset = __root.wl_surface_offset;
    pub const wl_surface_get_release = __root.wl_surface_get_release;
    pub const add_listener = __root.wl_surface_add_listener;
    pub const set_user_data = __root.wl_surface_set_user_data;
    pub const get_user_data = __root.wl_surface_get_user_data;
    pub const get_version = __root.wl_surface_get_version;
    pub const destroy = __root.wl_surface_destroy;
    pub const attach = __root.wl_surface_attach;
    pub const damage = __root.wl_surface_damage;
    pub const frame = __root.wl_surface_frame;
    pub const set_opaque_region = __root.wl_surface_set_opaque_region;
    pub const set_input_region = __root.wl_surface_set_input_region;
    pub const commit = __root.wl_surface_commit;
    pub const set_buffer_transform = __root.wl_surface_set_buffer_transform;
    pub const set_buffer_scale = __root.wl_surface_set_buffer_scale;
    pub const damage_buffer = __root.wl_surface_damage_buffer;
    pub const offset = __root.wl_surface_offset;
    pub const get_release = __root.wl_surface_get_release;
};
pub const struct_wl_touch = opaque {
    pub const wl_touch_add_listener = __root.wl_touch_add_listener;
    pub const wl_touch_set_user_data = __root.wl_touch_set_user_data;
    pub const wl_touch_get_user_data = __root.wl_touch_get_user_data;
    pub const wl_touch_get_version = __root.wl_touch_get_version;
    pub const wl_touch_destroy = __root.wl_touch_destroy;
    pub const wl_touch_release = __root.wl_touch_release;
    pub const add_listener = __root.wl_touch_add_listener;
    pub const set_user_data = __root.wl_touch_set_user_data;
    pub const get_user_data = __root.wl_touch_get_user_data;
    pub const get_version = __root.wl_touch_get_version;
    pub const destroy = __root.wl_touch_destroy;
    pub const release = __root.wl_touch_release;
};
pub extern const wl_display_interface: struct_wl_interface;
pub extern const wl_registry_interface: struct_wl_interface;
pub extern const wl_callback_interface: struct_wl_interface;
pub extern const wl_compositor_interface: struct_wl_interface;
pub extern const wl_shm_pool_interface: struct_wl_interface;
pub extern const wl_shm_interface: struct_wl_interface;
pub extern const wl_buffer_interface: struct_wl_interface;
pub extern const wl_data_offer_interface: struct_wl_interface;
pub extern const wl_data_source_interface: struct_wl_interface;
pub extern const wl_data_device_interface: struct_wl_interface;
pub extern const wl_data_device_manager_interface: struct_wl_interface;
pub extern const wl_shell_interface: struct_wl_interface;
pub extern const wl_shell_surface_interface: struct_wl_interface;
pub extern const wl_surface_interface: struct_wl_interface;
pub extern const wl_seat_interface: struct_wl_interface;
pub extern const wl_pointer_interface: struct_wl_interface;
pub extern const wl_keyboard_interface: struct_wl_interface;
pub extern const wl_touch_interface: struct_wl_interface;
pub extern const wl_output_interface: struct_wl_interface;
pub extern const wl_region_interface: struct_wl_interface;
pub extern const wl_subcompositor_interface: struct_wl_interface;
pub extern const wl_subsurface_interface: struct_wl_interface;
pub extern const wl_fixes_interface: struct_wl_interface;
pub const WL_DISPLAY_ERROR_INVALID_OBJECT: c_int = 0;
pub const WL_DISPLAY_ERROR_INVALID_METHOD: c_int = 1;
pub const WL_DISPLAY_ERROR_NO_MEMORY: c_int = 2;
pub const WL_DISPLAY_ERROR_IMPLEMENTATION: c_int = 3;
pub const enum_wl_display_error = c_uint;
pub const struct_wl_display_listener = extern struct {
    @"error": ?*const fn (data: ?*anyopaque, wl_display: ?*struct_wl_display, object_id: ?*anyopaque, code: u32, message: [*c]const u8) callconv(.c) void = null,
    delete_id: ?*const fn (data: ?*anyopaque, wl_display: ?*struct_wl_display, id: u32) callconv(.c) void = null,
};
pub fn wl_display_add_listener(arg_wl_display_1: ?*struct_wl_display, arg_listener: [*c]const struct_wl_display_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_display_1 = arg_wl_display_1;
    _ = &wl_display_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_display_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn wl_display_set_user_data(arg_wl_display_1: ?*struct_wl_display, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_display_1 = arg_wl_display_1;
    _ = &wl_display_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_display_1)), user_data);
}
pub fn wl_display_get_user_data(arg_wl_display_1: ?*struct_wl_display) callconv(.c) ?*anyopaque {
    var wl_display_1 = arg_wl_display_1;
    _ = &wl_display_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_display_1)));
}
pub fn wl_display_get_version(arg_wl_display_1: ?*struct_wl_display) callconv(.c) u32 {
    var wl_display_1 = arg_wl_display_1;
    _ = &wl_display_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_display_1)));
}
pub fn wl_display_sync(arg_wl_display_1: ?*struct_wl_display) callconv(.c) ?*struct_wl_callback {
    var wl_display_1 = arg_wl_display_1;
    _ = &wl_display_1;
    var callback: ?*struct_wl_proxy = undefined;
    _ = &callback;
    callback = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_display_1)), WL_DISPLAY_SYNC, &wl_callback_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_display_1))), 0, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(callback));
}
pub fn wl_display_get_registry(arg_wl_display_1: ?*struct_wl_display) callconv(.c) ?*struct_wl_registry {
    var wl_display_1 = arg_wl_display_1;
    _ = &wl_display_1;
    var registry: ?*struct_wl_proxy = undefined;
    _ = &registry;
    registry = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_display_1)), WL_DISPLAY_GET_REGISTRY, &wl_registry_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_display_1))), 0, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(registry));
}
pub const struct_wl_registry_listener = extern struct {
    global: ?*const fn (data: ?*anyopaque, wl_registry: ?*struct_wl_registry, name: u32, interface: [*c]const u8, version: u32) callconv(.c) void = null,
    global_remove: ?*const fn (data: ?*anyopaque, wl_registry: ?*struct_wl_registry, name: u32) callconv(.c) void = null,
};
pub fn wl_registry_add_listener(arg_wl_registry_1: ?*struct_wl_registry, arg_listener: [*c]const struct_wl_registry_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_registry_1 = arg_wl_registry_1;
    _ = &wl_registry_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_registry_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn wl_registry_set_user_data(arg_wl_registry_1: ?*struct_wl_registry, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_registry_1 = arg_wl_registry_1;
    _ = &wl_registry_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_registry_1)), user_data);
}
pub fn wl_registry_get_user_data(arg_wl_registry_1: ?*struct_wl_registry) callconv(.c) ?*anyopaque {
    var wl_registry_1 = arg_wl_registry_1;
    _ = &wl_registry_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_registry_1)));
}
pub fn wl_registry_get_version(arg_wl_registry_1: ?*struct_wl_registry) callconv(.c) u32 {
    var wl_registry_1 = arg_wl_registry_1;
    _ = &wl_registry_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_registry_1)));
}
pub fn wl_registry_destroy(arg_wl_registry_1: ?*struct_wl_registry) callconv(.c) void {
    var wl_registry_1 = arg_wl_registry_1;
    _ = &wl_registry_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_registry_1)));
}
pub fn wl_registry_bind(arg_wl_registry_1: ?*struct_wl_registry, arg_name: u32, arg_interface: [*c]const struct_wl_interface, arg_version: u32) callconv(.c) ?*anyopaque {
    var wl_registry_1 = arg_wl_registry_1;
    _ = &wl_registry_1;
    var name = arg_name;
    _ = &name;
    var interface = arg_interface;
    _ = &interface;
    var version = arg_version;
    _ = &version;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_registry_1)), WL_REGISTRY_BIND, interface, version, 0, name, interface.*.name, version, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(id));
}
pub const struct_wl_callback_listener = extern struct {
    done: ?*const fn (data: ?*anyopaque, wl_callback: ?*struct_wl_callback, callback_data: u32) callconv(.c) void = null,
};
pub fn wl_callback_add_listener(arg_wl_callback_1: ?*struct_wl_callback, arg_listener: [*c]const struct_wl_callback_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_callback_1 = arg_wl_callback_1;
    _ = &wl_callback_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_callback_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn wl_callback_set_user_data(arg_wl_callback_1: ?*struct_wl_callback, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_callback_1 = arg_wl_callback_1;
    _ = &wl_callback_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_callback_1)), user_data);
}
pub fn wl_callback_get_user_data(arg_wl_callback_1: ?*struct_wl_callback) callconv(.c) ?*anyopaque {
    var wl_callback_1 = arg_wl_callback_1;
    _ = &wl_callback_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_callback_1)));
}
pub fn wl_callback_get_version(arg_wl_callback_1: ?*struct_wl_callback) callconv(.c) u32 {
    var wl_callback_1 = arg_wl_callback_1;
    _ = &wl_callback_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_callback_1)));
}
pub fn wl_callback_destroy(arg_wl_callback_1: ?*struct_wl_callback) callconv(.c) void {
    var wl_callback_1 = arg_wl_callback_1;
    _ = &wl_callback_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_callback_1)));
}
pub fn wl_compositor_set_user_data(arg_wl_compositor_1: ?*struct_wl_compositor, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_compositor_1 = arg_wl_compositor_1;
    _ = &wl_compositor_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_compositor_1)), user_data);
}
pub fn wl_compositor_get_user_data(arg_wl_compositor_1: ?*struct_wl_compositor) callconv(.c) ?*anyopaque {
    var wl_compositor_1 = arg_wl_compositor_1;
    _ = &wl_compositor_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_compositor_1)));
}
pub fn wl_compositor_get_version(arg_wl_compositor_1: ?*struct_wl_compositor) callconv(.c) u32 {
    var wl_compositor_1 = arg_wl_compositor_1;
    _ = &wl_compositor_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_compositor_1)));
}
pub fn wl_compositor_destroy(arg_wl_compositor_1: ?*struct_wl_compositor) callconv(.c) void {
    var wl_compositor_1 = arg_wl_compositor_1;
    _ = &wl_compositor_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_compositor_1)));
}
pub fn wl_compositor_create_surface(arg_wl_compositor_1: ?*struct_wl_compositor) callconv(.c) ?*struct_wl_surface {
    var wl_compositor_1 = arg_wl_compositor_1;
    _ = &wl_compositor_1;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_compositor_1)), WL_COMPOSITOR_CREATE_SURFACE, &wl_surface_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_compositor_1))), 0, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(id));
}
pub fn wl_compositor_create_region(arg_wl_compositor_1: ?*struct_wl_compositor) callconv(.c) ?*struct_wl_region {
    var wl_compositor_1 = arg_wl_compositor_1;
    _ = &wl_compositor_1;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_compositor_1)), WL_COMPOSITOR_CREATE_REGION, &wl_region_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_compositor_1))), 0, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(id));
}
pub fn wl_compositor_release(arg_wl_compositor_1: ?*struct_wl_compositor) callconv(.c) void {
    var wl_compositor_1 = arg_wl_compositor_1;
    _ = &wl_compositor_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_compositor_1)), WL_COMPOSITOR_RELEASE, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_compositor_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub const WL_SHM_POOL_ERROR_INVALID_FORMAT: c_int = 0;
pub const WL_SHM_POOL_ERROR_INVALID_STRIDE: c_int = 1;
pub const enum_wl_shm_pool_error = c_uint;
pub fn wl_shm_pool_set_user_data(arg_wl_shm_pool_1: ?*struct_wl_shm_pool, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_shm_pool_1 = arg_wl_shm_pool_1;
    _ = &wl_shm_pool_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_shm_pool_1)), user_data);
}
pub fn wl_shm_pool_get_user_data(arg_wl_shm_pool_1: ?*struct_wl_shm_pool) callconv(.c) ?*anyopaque {
    var wl_shm_pool_1 = arg_wl_shm_pool_1;
    _ = &wl_shm_pool_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_shm_pool_1)));
}
pub fn wl_shm_pool_get_version(arg_wl_shm_pool_1: ?*struct_wl_shm_pool) callconv(.c) u32 {
    var wl_shm_pool_1 = arg_wl_shm_pool_1;
    _ = &wl_shm_pool_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_shm_pool_1)));
}
pub fn wl_shm_pool_create_buffer(arg_wl_shm_pool_1: ?*struct_wl_shm_pool, arg_offset: i32, arg_width: i32, arg_height: i32, arg_stride: i32, arg_format: u32) callconv(.c) ?*struct_wl_buffer {
    var wl_shm_pool_1 = arg_wl_shm_pool_1;
    _ = &wl_shm_pool_1;
    var offset = arg_offset;
    _ = &offset;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    var stride = arg_stride;
    _ = &stride;
    var format = arg_format;
    _ = &format;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shm_pool_1)), WL_SHM_POOL_CREATE_BUFFER, &wl_buffer_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_shm_pool_1))), 0, @as(?*anyopaque, null), offset, width, height, stride, format);
    return @ptrCast(@alignCast(id));
}
pub fn wl_shm_pool_destroy(arg_wl_shm_pool_1: ?*struct_wl_shm_pool) callconv(.c) void {
    var wl_shm_pool_1 = arg_wl_shm_pool_1;
    _ = &wl_shm_pool_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shm_pool_1)), WL_SHM_POOL_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_shm_pool_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn wl_shm_pool_resize(arg_wl_shm_pool_1: ?*struct_wl_shm_pool, arg_size: i32) callconv(.c) void {
    var wl_shm_pool_1 = arg_wl_shm_pool_1;
    _ = &wl_shm_pool_1;
    var size = arg_size;
    _ = &size;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shm_pool_1)), WL_SHM_POOL_RESIZE, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_shm_pool_1))), 0, size);
}
pub const WL_SHM_ERROR_INVALID_FORMAT: c_int = 0;
pub const WL_SHM_ERROR_INVALID_STRIDE: c_int = 1;
pub const WL_SHM_ERROR_INVALID_FD: c_int = 2;
pub const enum_wl_shm_error = c_uint;
pub const WL_SHM_FORMAT_ARGB8888: c_int = 0;
pub const WL_SHM_FORMAT_XRGB8888: c_int = 1;
pub const WL_SHM_FORMAT_C8: c_int = 538982467;
pub const WL_SHM_FORMAT_RGB332: c_int = 943867730;
pub const WL_SHM_FORMAT_BGR233: c_int = 944916290;
pub const WL_SHM_FORMAT_XRGB4444: c_int = 842093144;
pub const WL_SHM_FORMAT_XBGR4444: c_int = 842089048;
pub const WL_SHM_FORMAT_RGBX4444: c_int = 842094674;
pub const WL_SHM_FORMAT_BGRX4444: c_int = 842094658;
pub const WL_SHM_FORMAT_ARGB4444: c_int = 842093121;
pub const WL_SHM_FORMAT_ABGR4444: c_int = 842089025;
pub const WL_SHM_FORMAT_RGBA4444: c_int = 842088786;
pub const WL_SHM_FORMAT_BGRA4444: c_int = 842088770;
pub const WL_SHM_FORMAT_XRGB1555: c_int = 892424792;
pub const WL_SHM_FORMAT_XBGR1555: c_int = 892420696;
pub const WL_SHM_FORMAT_RGBX5551: c_int = 892426322;
pub const WL_SHM_FORMAT_BGRX5551: c_int = 892426306;
pub const WL_SHM_FORMAT_ARGB1555: c_int = 892424769;
pub const WL_SHM_FORMAT_ABGR1555: c_int = 892420673;
pub const WL_SHM_FORMAT_RGBA5551: c_int = 892420434;
pub const WL_SHM_FORMAT_BGRA5551: c_int = 892420418;
pub const WL_SHM_FORMAT_RGB565: c_int = 909199186;
pub const WL_SHM_FORMAT_BGR565: c_int = 909199170;
pub const WL_SHM_FORMAT_RGB888: c_int = 875710290;
pub const WL_SHM_FORMAT_BGR888: c_int = 875710274;
pub const WL_SHM_FORMAT_XBGR8888: c_int = 875709016;
pub const WL_SHM_FORMAT_RGBX8888: c_int = 875714642;
pub const WL_SHM_FORMAT_BGRX8888: c_int = 875714626;
pub const WL_SHM_FORMAT_ABGR8888: c_int = 875708993;
pub const WL_SHM_FORMAT_RGBA8888: c_int = 875708754;
pub const WL_SHM_FORMAT_BGRA8888: c_int = 875708738;
pub const WL_SHM_FORMAT_XRGB2101010: c_int = 808669784;
pub const WL_SHM_FORMAT_XBGR2101010: c_int = 808665688;
pub const WL_SHM_FORMAT_RGBX1010102: c_int = 808671314;
pub const WL_SHM_FORMAT_BGRX1010102: c_int = 808671298;
pub const WL_SHM_FORMAT_ARGB2101010: c_int = 808669761;
pub const WL_SHM_FORMAT_ABGR2101010: c_int = 808665665;
pub const WL_SHM_FORMAT_RGBA1010102: c_int = 808665426;
pub const WL_SHM_FORMAT_BGRA1010102: c_int = 808665410;
pub const WL_SHM_FORMAT_YUYV: c_int = 1448695129;
pub const WL_SHM_FORMAT_YVYU: c_int = 1431918169;
pub const WL_SHM_FORMAT_UYVY: c_int = 1498831189;
pub const WL_SHM_FORMAT_VYUY: c_int = 1498765654;
pub const WL_SHM_FORMAT_AYUV: c_int = 1448433985;
pub const WL_SHM_FORMAT_NV12: c_int = 842094158;
pub const WL_SHM_FORMAT_NV21: c_int = 825382478;
pub const WL_SHM_FORMAT_NV16: c_int = 909203022;
pub const WL_SHM_FORMAT_NV61: c_int = 825644622;
pub const WL_SHM_FORMAT_YUV410: c_int = 961959257;
pub const WL_SHM_FORMAT_YVU410: c_int = 961893977;
pub const WL_SHM_FORMAT_YUV411: c_int = 825316697;
pub const WL_SHM_FORMAT_YVU411: c_int = 825316953;
pub const WL_SHM_FORMAT_YUV420: c_int = 842093913;
pub const WL_SHM_FORMAT_YVU420: c_int = 842094169;
pub const WL_SHM_FORMAT_YUV422: c_int = 909202777;
pub const WL_SHM_FORMAT_YVU422: c_int = 909203033;
pub const WL_SHM_FORMAT_YUV444: c_int = 875713881;
pub const WL_SHM_FORMAT_YVU444: c_int = 875714137;
pub const WL_SHM_FORMAT_R8: c_int = 538982482;
pub const WL_SHM_FORMAT_R16: c_int = 540422482;
pub const WL_SHM_FORMAT_RG88: c_int = 943212370;
pub const WL_SHM_FORMAT_GR88: c_int = 943215175;
pub const WL_SHM_FORMAT_RG1616: c_int = 842221394;
pub const WL_SHM_FORMAT_GR1616: c_int = 842224199;
pub const WL_SHM_FORMAT_XRGB16161616F: c_int = 1211388504;
pub const WL_SHM_FORMAT_XBGR16161616F: c_int = 1211384408;
pub const WL_SHM_FORMAT_ARGB16161616F: c_int = 1211388481;
pub const WL_SHM_FORMAT_ABGR16161616F: c_int = 1211384385;
pub const WL_SHM_FORMAT_XYUV8888: c_int = 1448434008;
pub const WL_SHM_FORMAT_VUY888: c_int = 875713878;
pub const WL_SHM_FORMAT_VUY101010: c_int = 808670550;
pub const WL_SHM_FORMAT_Y210: c_int = 808530521;
pub const WL_SHM_FORMAT_Y212: c_int = 842084953;
pub const WL_SHM_FORMAT_Y216: c_int = 909193817;
pub const WL_SHM_FORMAT_Y410: c_int = 808531033;
pub const WL_SHM_FORMAT_Y412: c_int = 842085465;
pub const WL_SHM_FORMAT_Y416: c_int = 909194329;
pub const WL_SHM_FORMAT_XVYU2101010: c_int = 808670808;
pub const WL_SHM_FORMAT_XVYU12_16161616: c_int = 909334104;
pub const WL_SHM_FORMAT_XVYU16161616: c_int = 942954072;
pub const WL_SHM_FORMAT_Y0L0: c_int = 810299481;
pub const WL_SHM_FORMAT_X0L0: c_int = 810299480;
pub const WL_SHM_FORMAT_Y0L2: c_int = 843853913;
pub const WL_SHM_FORMAT_X0L2: c_int = 843853912;
pub const WL_SHM_FORMAT_YUV420_8BIT: c_int = 942691673;
pub const WL_SHM_FORMAT_YUV420_10BIT: c_int = 808539481;
pub const WL_SHM_FORMAT_XRGB8888_A8: c_int = 943805016;
pub const WL_SHM_FORMAT_XBGR8888_A8: c_int = 943800920;
pub const WL_SHM_FORMAT_RGBX8888_A8: c_int = 943806546;
pub const WL_SHM_FORMAT_BGRX8888_A8: c_int = 943806530;
pub const WL_SHM_FORMAT_RGB888_A8: c_int = 943798354;
pub const WL_SHM_FORMAT_BGR888_A8: c_int = 943798338;
pub const WL_SHM_FORMAT_RGB565_A8: c_int = 943797586;
pub const WL_SHM_FORMAT_BGR565_A8: c_int = 943797570;
pub const WL_SHM_FORMAT_NV24: c_int = 875714126;
pub const WL_SHM_FORMAT_NV42: c_int = 842290766;
pub const WL_SHM_FORMAT_P210: c_int = 808530512;
pub const WL_SHM_FORMAT_P010: c_int = 808530000;
pub const WL_SHM_FORMAT_P012: c_int = 842084432;
pub const WL_SHM_FORMAT_P016: c_int = 909193296;
pub const WL_SHM_FORMAT_AXBXGXRX106106106106: c_int = 808534593;
pub const WL_SHM_FORMAT_NV15: c_int = 892425806;
pub const WL_SHM_FORMAT_Q410: c_int = 808531025;
pub const WL_SHM_FORMAT_Q401: c_int = 825242705;
pub const WL_SHM_FORMAT_XRGB16161616: c_int = 942953048;
pub const WL_SHM_FORMAT_XBGR16161616: c_int = 942948952;
pub const WL_SHM_FORMAT_ARGB16161616: c_int = 942953025;
pub const WL_SHM_FORMAT_ABGR16161616: c_int = 942948929;
pub const WL_SHM_FORMAT_C1: c_int = 538980675;
pub const WL_SHM_FORMAT_C2: c_int = 538980931;
pub const WL_SHM_FORMAT_C4: c_int = 538981443;
pub const WL_SHM_FORMAT_D1: c_int = 538980676;
pub const WL_SHM_FORMAT_D2: c_int = 538980932;
pub const WL_SHM_FORMAT_D4: c_int = 538981444;
pub const WL_SHM_FORMAT_D8: c_int = 538982468;
pub const WL_SHM_FORMAT_R1: c_int = 538980690;
pub const WL_SHM_FORMAT_R2: c_int = 538980946;
pub const WL_SHM_FORMAT_R4: c_int = 538981458;
pub const WL_SHM_FORMAT_R10: c_int = 540029266;
pub const WL_SHM_FORMAT_R12: c_int = 540160338;
pub const WL_SHM_FORMAT_AVUY8888: c_int = 1498764865;
pub const WL_SHM_FORMAT_XVUY8888: c_int = 1498764888;
pub const WL_SHM_FORMAT_P030: c_int = 808661072;
pub const WL_SHM_FORMAT_RGB161616: c_int = 942950226;
pub const WL_SHM_FORMAT_BGR161616: c_int = 942950210;
pub const WL_SHM_FORMAT_R16F: c_int = 1210064978;
pub const WL_SHM_FORMAT_GR1616F: c_int = 1210077767;
pub const WL_SHM_FORMAT_BGR161616F: c_int = 1213351746;
pub const WL_SHM_FORMAT_R32F: c_int = 1176510546;
pub const WL_SHM_FORMAT_GR3232F: c_int = 1176523335;
pub const WL_SHM_FORMAT_BGR323232F: c_int = 1179797314;
pub const WL_SHM_FORMAT_ABGR32323232F: c_int = 1178092097;
pub const WL_SHM_FORMAT_NV20: c_int = 808605262;
pub const WL_SHM_FORMAT_NV30: c_int = 808670798;
pub const WL_SHM_FORMAT_S010: c_int = 808530003;
pub const WL_SHM_FORMAT_S210: c_int = 808530515;
pub const WL_SHM_FORMAT_S410: c_int = 808531027;
pub const WL_SHM_FORMAT_S012: c_int = 842084435;
pub const WL_SHM_FORMAT_S212: c_int = 842084947;
pub const WL_SHM_FORMAT_S412: c_int = 842085459;
pub const WL_SHM_FORMAT_S016: c_int = 909193299;
pub const WL_SHM_FORMAT_S216: c_int = 909193811;
pub const WL_SHM_FORMAT_S416: c_int = 909194323;
pub const WL_SHM_FORMAT_XVUY2101010: c_int = 808671576;
pub const WL_SHM_FORMAT_P230: c_int = 808661584;
pub const WL_SHM_FORMAT_T430: c_int = 808662100;
pub const WL_SHM_FORMAT_Y8: c_int = 1497715271;
pub const WL_SHM_FORMAT_XYYY2101010: c_int = 876695641;
pub const enum_wl_shm_format = c_uint;
pub const struct_wl_shm_listener = extern struct {
    format: ?*const fn (data: ?*anyopaque, wl_shm: ?*struct_wl_shm, format: u32) callconv(.c) void = null,
};
pub fn wl_shm_add_listener(arg_wl_shm_1: ?*struct_wl_shm, arg_listener: [*c]const struct_wl_shm_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_shm_1 = arg_wl_shm_1;
    _ = &wl_shm_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_shm_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn wl_shm_set_user_data(arg_wl_shm_1: ?*struct_wl_shm, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_shm_1 = arg_wl_shm_1;
    _ = &wl_shm_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_shm_1)), user_data);
}
pub fn wl_shm_get_user_data(arg_wl_shm_1: ?*struct_wl_shm) callconv(.c) ?*anyopaque {
    var wl_shm_1 = arg_wl_shm_1;
    _ = &wl_shm_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_shm_1)));
}
pub fn wl_shm_get_version(arg_wl_shm_1: ?*struct_wl_shm) callconv(.c) u32 {
    var wl_shm_1 = arg_wl_shm_1;
    _ = &wl_shm_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_shm_1)));
}
pub fn wl_shm_destroy(arg_wl_shm_1: ?*struct_wl_shm) callconv(.c) void {
    var wl_shm_1 = arg_wl_shm_1;
    _ = &wl_shm_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_shm_1)));
}
pub fn wl_shm_create_pool(arg_wl_shm_1: ?*struct_wl_shm, arg_fd: i32, arg_size: i32) callconv(.c) ?*struct_wl_shm_pool {
    var wl_shm_1 = arg_wl_shm_1;
    _ = &wl_shm_1;
    var fd = arg_fd;
    _ = &fd;
    var size = arg_size;
    _ = &size;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shm_1)), WL_SHM_CREATE_POOL, &wl_shm_pool_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_shm_1))), 0, @as(?*anyopaque, null), fd, size);
    return @ptrCast(@alignCast(id));
}
pub fn wl_shm_release(arg_wl_shm_1: ?*struct_wl_shm) callconv(.c) void {
    var wl_shm_1 = arg_wl_shm_1;
    _ = &wl_shm_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shm_1)), WL_SHM_RELEASE, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_shm_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub const struct_wl_buffer_listener = extern struct {
    release: ?*const fn (data: ?*anyopaque, wl_buffer: ?*struct_wl_buffer) callconv(.c) void = null,
};
pub fn wl_buffer_add_listener(arg_wl_buffer_1: ?*struct_wl_buffer, arg_listener: [*c]const struct_wl_buffer_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_buffer_1 = arg_wl_buffer_1;
    _ = &wl_buffer_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_buffer_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn wl_buffer_set_user_data(arg_wl_buffer_1: ?*struct_wl_buffer, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_buffer_1 = arg_wl_buffer_1;
    _ = &wl_buffer_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_buffer_1)), user_data);
}
pub fn wl_buffer_get_user_data(arg_wl_buffer_1: ?*struct_wl_buffer) callconv(.c) ?*anyopaque {
    var wl_buffer_1 = arg_wl_buffer_1;
    _ = &wl_buffer_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_buffer_1)));
}
pub fn wl_buffer_get_version(arg_wl_buffer_1: ?*struct_wl_buffer) callconv(.c) u32 {
    var wl_buffer_1 = arg_wl_buffer_1;
    _ = &wl_buffer_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_buffer_1)));
}
pub fn wl_buffer_destroy(arg_wl_buffer_1: ?*struct_wl_buffer) callconv(.c) void {
    var wl_buffer_1 = arg_wl_buffer_1;
    _ = &wl_buffer_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_buffer_1)), WL_BUFFER_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_buffer_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub const WL_DATA_OFFER_ERROR_INVALID_FINISH: c_int = 0;
pub const WL_DATA_OFFER_ERROR_INVALID_ACTION_MASK: c_int = 1;
pub const WL_DATA_OFFER_ERROR_INVALID_ACTION: c_int = 2;
pub const WL_DATA_OFFER_ERROR_INVALID_OFFER: c_int = 3;
pub const enum_wl_data_offer_error = c_uint;
pub const struct_wl_data_offer_listener = extern struct {
    offer: ?*const fn (data: ?*anyopaque, wl_data_offer: ?*struct_wl_data_offer, mime_type: [*c]const u8) callconv(.c) void = null,
    source_actions: ?*const fn (data: ?*anyopaque, wl_data_offer: ?*struct_wl_data_offer, source_actions: u32) callconv(.c) void = null,
    action: ?*const fn (data: ?*anyopaque, wl_data_offer: ?*struct_wl_data_offer, dnd_action: u32) callconv(.c) void = null,
};
pub fn wl_data_offer_add_listener(arg_wl_data_offer_1: ?*struct_wl_data_offer, arg_listener: [*c]const struct_wl_data_offer_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_data_offer_1 = arg_wl_data_offer_1;
    _ = &wl_data_offer_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_data_offer_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn wl_data_offer_set_user_data(arg_wl_data_offer_1: ?*struct_wl_data_offer, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_data_offer_1 = arg_wl_data_offer_1;
    _ = &wl_data_offer_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_data_offer_1)), user_data);
}
pub fn wl_data_offer_get_user_data(arg_wl_data_offer_1: ?*struct_wl_data_offer) callconv(.c) ?*anyopaque {
    var wl_data_offer_1 = arg_wl_data_offer_1;
    _ = &wl_data_offer_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_data_offer_1)));
}
pub fn wl_data_offer_get_version(arg_wl_data_offer_1: ?*struct_wl_data_offer) callconv(.c) u32 {
    var wl_data_offer_1 = arg_wl_data_offer_1;
    _ = &wl_data_offer_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_data_offer_1)));
}
pub fn wl_data_offer_accept(arg_wl_data_offer_1: ?*struct_wl_data_offer, arg_serial: u32, arg_mime_type: [*c]const u8) callconv(.c) void {
    var wl_data_offer_1 = arg_wl_data_offer_1;
    _ = &wl_data_offer_1;
    var serial = arg_serial;
    _ = &serial;
    var mime_type = arg_mime_type;
    _ = &mime_type;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_data_offer_1)), WL_DATA_OFFER_ACCEPT, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_data_offer_1))), 0, serial, mime_type);
}
pub fn wl_data_offer_receive(arg_wl_data_offer_1: ?*struct_wl_data_offer, arg_mime_type: [*c]const u8, arg_fd: i32) callconv(.c) void {
    var wl_data_offer_1 = arg_wl_data_offer_1;
    _ = &wl_data_offer_1;
    var mime_type = arg_mime_type;
    _ = &mime_type;
    var fd = arg_fd;
    _ = &fd;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_data_offer_1)), WL_DATA_OFFER_RECEIVE, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_data_offer_1))), 0, mime_type, fd);
}
pub fn wl_data_offer_destroy(arg_wl_data_offer_1: ?*struct_wl_data_offer) callconv(.c) void {
    var wl_data_offer_1 = arg_wl_data_offer_1;
    _ = &wl_data_offer_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_data_offer_1)), WL_DATA_OFFER_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_data_offer_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn wl_data_offer_finish(arg_wl_data_offer_1: ?*struct_wl_data_offer) callconv(.c) void {
    var wl_data_offer_1 = arg_wl_data_offer_1;
    _ = &wl_data_offer_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_data_offer_1)), WL_DATA_OFFER_FINISH, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_data_offer_1))), 0);
}
pub fn wl_data_offer_set_actions(arg_wl_data_offer_1: ?*struct_wl_data_offer, arg_dnd_actions: u32, arg_preferred_action: u32) callconv(.c) void {
    var wl_data_offer_1 = arg_wl_data_offer_1;
    _ = &wl_data_offer_1;
    var dnd_actions = arg_dnd_actions;
    _ = &dnd_actions;
    var preferred_action = arg_preferred_action;
    _ = &preferred_action;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_data_offer_1)), WL_DATA_OFFER_SET_ACTIONS, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_data_offer_1))), 0, dnd_actions, preferred_action);
}
pub const WL_DATA_SOURCE_ERROR_INVALID_ACTION_MASK: c_int = 0;
pub const WL_DATA_SOURCE_ERROR_INVALID_SOURCE: c_int = 1;
pub const enum_wl_data_source_error = c_uint;
pub const struct_wl_data_source_listener = extern struct {
    target: ?*const fn (data: ?*anyopaque, wl_data_source: ?*struct_wl_data_source, mime_type: [*c]const u8) callconv(.c) void = null,
    send: ?*const fn (data: ?*anyopaque, wl_data_source: ?*struct_wl_data_source, mime_type: [*c]const u8, fd: i32) callconv(.c) void = null,
    cancelled: ?*const fn (data: ?*anyopaque, wl_data_source: ?*struct_wl_data_source) callconv(.c) void = null,
    dnd_drop_performed: ?*const fn (data: ?*anyopaque, wl_data_source: ?*struct_wl_data_source) callconv(.c) void = null,
    dnd_finished: ?*const fn (data: ?*anyopaque, wl_data_source: ?*struct_wl_data_source) callconv(.c) void = null,
    action: ?*const fn (data: ?*anyopaque, wl_data_source: ?*struct_wl_data_source, dnd_action: u32) callconv(.c) void = null,
};
pub fn wl_data_source_add_listener(arg_wl_data_source_1: ?*struct_wl_data_source, arg_listener: [*c]const struct_wl_data_source_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_data_source_1 = arg_wl_data_source_1;
    _ = &wl_data_source_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_data_source_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn wl_data_source_set_user_data(arg_wl_data_source_1: ?*struct_wl_data_source, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_data_source_1 = arg_wl_data_source_1;
    _ = &wl_data_source_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_data_source_1)), user_data);
}
pub fn wl_data_source_get_user_data(arg_wl_data_source_1: ?*struct_wl_data_source) callconv(.c) ?*anyopaque {
    var wl_data_source_1 = arg_wl_data_source_1;
    _ = &wl_data_source_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_data_source_1)));
}
pub fn wl_data_source_get_version(arg_wl_data_source_1: ?*struct_wl_data_source) callconv(.c) u32 {
    var wl_data_source_1 = arg_wl_data_source_1;
    _ = &wl_data_source_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_data_source_1)));
}
pub fn wl_data_source_offer(arg_wl_data_source_1: ?*struct_wl_data_source, arg_mime_type: [*c]const u8) callconv(.c) void {
    var wl_data_source_1 = arg_wl_data_source_1;
    _ = &wl_data_source_1;
    var mime_type = arg_mime_type;
    _ = &mime_type;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_data_source_1)), WL_DATA_SOURCE_OFFER, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_data_source_1))), 0, mime_type);
}
pub fn wl_data_source_destroy(arg_wl_data_source_1: ?*struct_wl_data_source) callconv(.c) void {
    var wl_data_source_1 = arg_wl_data_source_1;
    _ = &wl_data_source_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_data_source_1)), WL_DATA_SOURCE_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_data_source_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn wl_data_source_set_actions(arg_wl_data_source_1: ?*struct_wl_data_source, arg_dnd_actions: u32) callconv(.c) void {
    var wl_data_source_1 = arg_wl_data_source_1;
    _ = &wl_data_source_1;
    var dnd_actions = arg_dnd_actions;
    _ = &dnd_actions;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_data_source_1)), WL_DATA_SOURCE_SET_ACTIONS, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_data_source_1))), 0, dnd_actions);
}
pub const WL_DATA_DEVICE_ERROR_ROLE: c_int = 0;
pub const WL_DATA_DEVICE_ERROR_USED_SOURCE: c_int = 1;
pub const enum_wl_data_device_error = c_uint;
pub const struct_wl_data_device_listener = extern struct {
    data_offer: ?*const fn (data: ?*anyopaque, wl_data_device: ?*struct_wl_data_device, id: ?*struct_wl_data_offer) callconv(.c) void = null,
    enter: ?*const fn (data: ?*anyopaque, wl_data_device: ?*struct_wl_data_device, serial: u32, surface: ?*struct_wl_surface, x: wl_fixed_t, y: wl_fixed_t, id: ?*struct_wl_data_offer) callconv(.c) void = null,
    leave: ?*const fn (data: ?*anyopaque, wl_data_device: ?*struct_wl_data_device) callconv(.c) void = null,
    motion: ?*const fn (data: ?*anyopaque, wl_data_device: ?*struct_wl_data_device, time: u32, x: wl_fixed_t, y: wl_fixed_t) callconv(.c) void = null,
    drop: ?*const fn (data: ?*anyopaque, wl_data_device: ?*struct_wl_data_device) callconv(.c) void = null,
    selection: ?*const fn (data: ?*anyopaque, wl_data_device: ?*struct_wl_data_device, id: ?*struct_wl_data_offer) callconv(.c) void = null,
};
pub fn wl_data_device_add_listener(arg_wl_data_device_1: ?*struct_wl_data_device, arg_listener: [*c]const struct_wl_data_device_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_data_device_1 = arg_wl_data_device_1;
    _ = &wl_data_device_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_data_device_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn wl_data_device_set_user_data(arg_wl_data_device_1: ?*struct_wl_data_device, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_data_device_1 = arg_wl_data_device_1;
    _ = &wl_data_device_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_data_device_1)), user_data);
}
pub fn wl_data_device_get_user_data(arg_wl_data_device_1: ?*struct_wl_data_device) callconv(.c) ?*anyopaque {
    var wl_data_device_1 = arg_wl_data_device_1;
    _ = &wl_data_device_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_data_device_1)));
}
pub fn wl_data_device_get_version(arg_wl_data_device_1: ?*struct_wl_data_device) callconv(.c) u32 {
    var wl_data_device_1 = arg_wl_data_device_1;
    _ = &wl_data_device_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_data_device_1)));
}
pub fn wl_data_device_destroy(arg_wl_data_device_1: ?*struct_wl_data_device) callconv(.c) void {
    var wl_data_device_1 = arg_wl_data_device_1;
    _ = &wl_data_device_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_data_device_1)));
}
pub fn wl_data_device_start_drag(arg_wl_data_device_1: ?*struct_wl_data_device, arg_source: ?*struct_wl_data_source, arg_origin: ?*struct_wl_surface, arg_icon: ?*struct_wl_surface, arg_serial: u32) callconv(.c) void {
    var wl_data_device_1 = arg_wl_data_device_1;
    _ = &wl_data_device_1;
    var source = arg_source;
    _ = &source;
    var origin = arg_origin;
    _ = &origin;
    var icon = arg_icon;
    _ = &icon;
    var serial = arg_serial;
    _ = &serial;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_data_device_1)), WL_DATA_DEVICE_START_DRAG, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_data_device_1))), 0, source, origin, icon, serial);
}
pub fn wl_data_device_set_selection(arg_wl_data_device_1: ?*struct_wl_data_device, arg_source: ?*struct_wl_data_source, arg_serial: u32) callconv(.c) void {
    var wl_data_device_1 = arg_wl_data_device_1;
    _ = &wl_data_device_1;
    var source = arg_source;
    _ = &source;
    var serial = arg_serial;
    _ = &serial;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_data_device_1)), WL_DATA_DEVICE_SET_SELECTION, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_data_device_1))), 0, source, serial);
}
pub fn wl_data_device_release(arg_wl_data_device_1: ?*struct_wl_data_device) callconv(.c) void {
    var wl_data_device_1 = arg_wl_data_device_1;
    _ = &wl_data_device_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_data_device_1)), WL_DATA_DEVICE_RELEASE, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_data_device_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub const WL_DATA_DEVICE_MANAGER_DND_ACTION_NONE: c_int = 0;
pub const WL_DATA_DEVICE_MANAGER_DND_ACTION_COPY: c_int = 1;
pub const WL_DATA_DEVICE_MANAGER_DND_ACTION_MOVE: c_int = 2;
pub const WL_DATA_DEVICE_MANAGER_DND_ACTION_ASK: c_int = 4;
pub const enum_wl_data_device_manager_dnd_action = c_uint;
pub fn wl_data_device_manager_set_user_data(arg_wl_data_device_manager_1: ?*struct_wl_data_device_manager, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_data_device_manager_1 = arg_wl_data_device_manager_1;
    _ = &wl_data_device_manager_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_data_device_manager_1)), user_data);
}
pub fn wl_data_device_manager_get_user_data(arg_wl_data_device_manager_1: ?*struct_wl_data_device_manager) callconv(.c) ?*anyopaque {
    var wl_data_device_manager_1 = arg_wl_data_device_manager_1;
    _ = &wl_data_device_manager_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_data_device_manager_1)));
}
pub fn wl_data_device_manager_get_version(arg_wl_data_device_manager_1: ?*struct_wl_data_device_manager) callconv(.c) u32 {
    var wl_data_device_manager_1 = arg_wl_data_device_manager_1;
    _ = &wl_data_device_manager_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_data_device_manager_1)));
}
pub fn wl_data_device_manager_destroy(arg_wl_data_device_manager_1: ?*struct_wl_data_device_manager) callconv(.c) void {
    var wl_data_device_manager_1 = arg_wl_data_device_manager_1;
    _ = &wl_data_device_manager_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_data_device_manager_1)));
}
pub fn wl_data_device_manager_create_data_source(arg_wl_data_device_manager_1: ?*struct_wl_data_device_manager) callconv(.c) ?*struct_wl_data_source {
    var wl_data_device_manager_1 = arg_wl_data_device_manager_1;
    _ = &wl_data_device_manager_1;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_data_device_manager_1)), WL_DATA_DEVICE_MANAGER_CREATE_DATA_SOURCE, &wl_data_source_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_data_device_manager_1))), 0, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(id));
}
pub fn wl_data_device_manager_get_data_device(arg_wl_data_device_manager_1: ?*struct_wl_data_device_manager, arg_seat: ?*struct_wl_seat) callconv(.c) ?*struct_wl_data_device {
    var wl_data_device_manager_1 = arg_wl_data_device_manager_1;
    _ = &wl_data_device_manager_1;
    var seat = arg_seat;
    _ = &seat;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_data_device_manager_1)), WL_DATA_DEVICE_MANAGER_GET_DATA_DEVICE, &wl_data_device_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_data_device_manager_1))), 0, @as(?*anyopaque, null), seat);
    return @ptrCast(@alignCast(id));
}
pub fn wl_data_device_manager_release(arg_wl_data_device_manager_1: ?*struct_wl_data_device_manager) callconv(.c) void {
    var wl_data_device_manager_1 = arg_wl_data_device_manager_1;
    _ = &wl_data_device_manager_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_data_device_manager_1)), WL_DATA_DEVICE_MANAGER_RELEASE, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_data_device_manager_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub const WL_SHELL_ERROR_ROLE: c_int = 0;
pub const enum_wl_shell_error = c_uint;
pub fn wl_shell_set_user_data(arg_wl_shell_1: ?*struct_wl_shell, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_shell_1 = arg_wl_shell_1;
    _ = &wl_shell_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_shell_1)), user_data);
}
pub fn wl_shell_get_user_data(arg_wl_shell_1: ?*struct_wl_shell) callconv(.c) ?*anyopaque {
    var wl_shell_1 = arg_wl_shell_1;
    _ = &wl_shell_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_shell_1)));
}
pub fn wl_shell_get_version(arg_wl_shell_1: ?*struct_wl_shell) callconv(.c) u32 {
    var wl_shell_1 = arg_wl_shell_1;
    _ = &wl_shell_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_shell_1)));
}
pub fn wl_shell_destroy(arg_wl_shell_1: ?*struct_wl_shell) callconv(.c) void {
    var wl_shell_1 = arg_wl_shell_1;
    _ = &wl_shell_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_shell_1)));
}
pub fn wl_shell_get_shell_surface(arg_wl_shell_1: ?*struct_wl_shell, arg_surface: ?*struct_wl_surface) callconv(.c) ?*struct_wl_shell_surface {
    var wl_shell_1 = arg_wl_shell_1;
    _ = &wl_shell_1;
    var surface = arg_surface;
    _ = &surface;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shell_1)), WL_SHELL_GET_SHELL_SURFACE, &wl_shell_surface_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_shell_1))), 0, @as(?*anyopaque, null), surface);
    return @ptrCast(@alignCast(id));
}
pub const WL_SHELL_SURFACE_RESIZE_NONE: c_int = 0;
pub const WL_SHELL_SURFACE_RESIZE_TOP: c_int = 1;
pub const WL_SHELL_SURFACE_RESIZE_BOTTOM: c_int = 2;
pub const WL_SHELL_SURFACE_RESIZE_LEFT: c_int = 4;
pub const WL_SHELL_SURFACE_RESIZE_TOP_LEFT: c_int = 5;
pub const WL_SHELL_SURFACE_RESIZE_BOTTOM_LEFT: c_int = 6;
pub const WL_SHELL_SURFACE_RESIZE_RIGHT: c_int = 8;
pub const WL_SHELL_SURFACE_RESIZE_TOP_RIGHT: c_int = 9;
pub const WL_SHELL_SURFACE_RESIZE_BOTTOM_RIGHT: c_int = 10;
pub const enum_wl_shell_surface_resize = c_uint;
pub const WL_SHELL_SURFACE_TRANSIENT_INACTIVE: c_int = 1;
pub const enum_wl_shell_surface_transient = c_uint;
pub const WL_SHELL_SURFACE_FULLSCREEN_METHOD_DEFAULT: c_int = 0;
pub const WL_SHELL_SURFACE_FULLSCREEN_METHOD_SCALE: c_int = 1;
pub const WL_SHELL_SURFACE_FULLSCREEN_METHOD_DRIVER: c_int = 2;
pub const WL_SHELL_SURFACE_FULLSCREEN_METHOD_FILL: c_int = 3;
pub const enum_wl_shell_surface_fullscreen_method = c_uint;
pub const struct_wl_shell_surface_listener = extern struct {
    ping: ?*const fn (data: ?*anyopaque, wl_shell_surface: ?*struct_wl_shell_surface, serial: u32) callconv(.c) void = null,
    configure: ?*const fn (data: ?*anyopaque, wl_shell_surface: ?*struct_wl_shell_surface, edges: u32, width: i32, height: i32) callconv(.c) void = null,
    popup_done: ?*const fn (data: ?*anyopaque, wl_shell_surface: ?*struct_wl_shell_surface) callconv(.c) void = null,
};
pub fn wl_shell_surface_add_listener(arg_wl_shell_surface_1: ?*struct_wl_shell_surface, arg_listener: [*c]const struct_wl_shell_surface_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_shell_surface_1 = arg_wl_shell_surface_1;
    _ = &wl_shell_surface_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_shell_surface_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn wl_shell_surface_set_user_data(arg_wl_shell_surface_1: ?*struct_wl_shell_surface, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_shell_surface_1 = arg_wl_shell_surface_1;
    _ = &wl_shell_surface_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_shell_surface_1)), user_data);
}
pub fn wl_shell_surface_get_user_data(arg_wl_shell_surface_1: ?*struct_wl_shell_surface) callconv(.c) ?*anyopaque {
    var wl_shell_surface_1 = arg_wl_shell_surface_1;
    _ = &wl_shell_surface_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_shell_surface_1)));
}
pub fn wl_shell_surface_get_version(arg_wl_shell_surface_1: ?*struct_wl_shell_surface) callconv(.c) u32 {
    var wl_shell_surface_1 = arg_wl_shell_surface_1;
    _ = &wl_shell_surface_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_shell_surface_1)));
}
pub fn wl_shell_surface_destroy(arg_wl_shell_surface_1: ?*struct_wl_shell_surface) callconv(.c) void {
    var wl_shell_surface_1 = arg_wl_shell_surface_1;
    _ = &wl_shell_surface_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_shell_surface_1)));
}
pub fn wl_shell_surface_pong(arg_wl_shell_surface_1: ?*struct_wl_shell_surface, arg_serial: u32) callconv(.c) void {
    var wl_shell_surface_1 = arg_wl_shell_surface_1;
    _ = &wl_shell_surface_1;
    var serial = arg_serial;
    _ = &serial;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shell_surface_1)), WL_SHELL_SURFACE_PONG, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_shell_surface_1))), 0, serial);
}
pub fn wl_shell_surface_move(arg_wl_shell_surface_1: ?*struct_wl_shell_surface, arg_seat: ?*struct_wl_seat, arg_serial: u32) callconv(.c) void {
    var wl_shell_surface_1 = arg_wl_shell_surface_1;
    _ = &wl_shell_surface_1;
    var seat = arg_seat;
    _ = &seat;
    var serial = arg_serial;
    _ = &serial;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shell_surface_1)), WL_SHELL_SURFACE_MOVE, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_shell_surface_1))), 0, seat, serial);
}
pub fn wl_shell_surface_resize(arg_wl_shell_surface_1: ?*struct_wl_shell_surface, arg_seat: ?*struct_wl_seat, arg_serial: u32, arg_edges: u32) callconv(.c) void {
    var wl_shell_surface_1 = arg_wl_shell_surface_1;
    _ = &wl_shell_surface_1;
    var seat = arg_seat;
    _ = &seat;
    var serial = arg_serial;
    _ = &serial;
    var edges = arg_edges;
    _ = &edges;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shell_surface_1)), WL_SHELL_SURFACE_RESIZE, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_shell_surface_1))), 0, seat, serial, edges);
}
pub fn wl_shell_surface_set_toplevel(arg_wl_shell_surface_1: ?*struct_wl_shell_surface) callconv(.c) void {
    var wl_shell_surface_1 = arg_wl_shell_surface_1;
    _ = &wl_shell_surface_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shell_surface_1)), WL_SHELL_SURFACE_SET_TOPLEVEL, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_shell_surface_1))), 0);
}
pub fn wl_shell_surface_set_transient(arg_wl_shell_surface_1: ?*struct_wl_shell_surface, arg_parent: ?*struct_wl_surface, arg_x: i32, arg_y: i32, arg_flags: u32) callconv(.c) void {
    var wl_shell_surface_1 = arg_wl_shell_surface_1;
    _ = &wl_shell_surface_1;
    var parent = arg_parent;
    _ = &parent;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var flags = arg_flags;
    _ = &flags;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shell_surface_1)), WL_SHELL_SURFACE_SET_TRANSIENT, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_shell_surface_1))), 0, parent, x, y, flags);
}
pub fn wl_shell_surface_set_fullscreen(arg_wl_shell_surface_1: ?*struct_wl_shell_surface, arg_method: u32, arg_framerate: u32, arg_output: ?*struct_wl_output) callconv(.c) void {
    var wl_shell_surface_1 = arg_wl_shell_surface_1;
    _ = &wl_shell_surface_1;
    var method = arg_method;
    _ = &method;
    var framerate = arg_framerate;
    _ = &framerate;
    var output = arg_output;
    _ = &output;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shell_surface_1)), WL_SHELL_SURFACE_SET_FULLSCREEN, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_shell_surface_1))), 0, method, framerate, output);
}
pub fn wl_shell_surface_set_popup(arg_wl_shell_surface_1: ?*struct_wl_shell_surface, arg_seat: ?*struct_wl_seat, arg_serial: u32, arg_parent: ?*struct_wl_surface, arg_x: i32, arg_y: i32, arg_flags: u32) callconv(.c) void {
    var wl_shell_surface_1 = arg_wl_shell_surface_1;
    _ = &wl_shell_surface_1;
    var seat = arg_seat;
    _ = &seat;
    var serial = arg_serial;
    _ = &serial;
    var parent = arg_parent;
    _ = &parent;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var flags = arg_flags;
    _ = &flags;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shell_surface_1)), WL_SHELL_SURFACE_SET_POPUP, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_shell_surface_1))), 0, seat, serial, parent, x, y, flags);
}
pub fn wl_shell_surface_set_maximized(arg_wl_shell_surface_1: ?*struct_wl_shell_surface, arg_output: ?*struct_wl_output) callconv(.c) void {
    var wl_shell_surface_1 = arg_wl_shell_surface_1;
    _ = &wl_shell_surface_1;
    var output = arg_output;
    _ = &output;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shell_surface_1)), WL_SHELL_SURFACE_SET_MAXIMIZED, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_shell_surface_1))), 0, output);
}
pub fn wl_shell_surface_set_title(arg_wl_shell_surface_1: ?*struct_wl_shell_surface, arg_title: [*c]const u8) callconv(.c) void {
    var wl_shell_surface_1 = arg_wl_shell_surface_1;
    _ = &wl_shell_surface_1;
    var title = arg_title;
    _ = &title;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shell_surface_1)), WL_SHELL_SURFACE_SET_TITLE, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_shell_surface_1))), 0, title);
}
pub fn wl_shell_surface_set_class(arg_wl_shell_surface_1: ?*struct_wl_shell_surface, arg_class_: [*c]const u8) callconv(.c) void {
    var wl_shell_surface_1 = arg_wl_shell_surface_1;
    _ = &wl_shell_surface_1;
    var class_ = arg_class_;
    _ = &class_;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_shell_surface_1)), WL_SHELL_SURFACE_SET_CLASS, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_shell_surface_1))), 0, class_);
}
pub const WL_SURFACE_ERROR_INVALID_SCALE: c_int = 0;
pub const WL_SURFACE_ERROR_INVALID_TRANSFORM: c_int = 1;
pub const WL_SURFACE_ERROR_INVALID_SIZE: c_int = 2;
pub const WL_SURFACE_ERROR_INVALID_OFFSET: c_int = 3;
pub const WL_SURFACE_ERROR_DEFUNCT_ROLE_OBJECT: c_int = 4;
pub const WL_SURFACE_ERROR_NO_BUFFER: c_int = 5;
pub const enum_wl_surface_error = c_uint;
pub const struct_wl_surface_listener = extern struct {
    enter: ?*const fn (data: ?*anyopaque, wl_surface: ?*struct_wl_surface, output: ?*struct_wl_output) callconv(.c) void = null,
    leave: ?*const fn (data: ?*anyopaque, wl_surface: ?*struct_wl_surface, output: ?*struct_wl_output) callconv(.c) void = null,
    preferred_buffer_scale: ?*const fn (data: ?*anyopaque, wl_surface: ?*struct_wl_surface, factor: i32) callconv(.c) void = null,
    preferred_buffer_transform: ?*const fn (data: ?*anyopaque, wl_surface: ?*struct_wl_surface, transform: u32) callconv(.c) void = null,
};
pub fn wl_surface_add_listener(arg_wl_surface_1: ?*struct_wl_surface, arg_listener: [*c]const struct_wl_surface_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_surface_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn wl_surface_set_user_data(arg_wl_surface_1: ?*struct_wl_surface, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_surface_1)), user_data);
}
pub fn wl_surface_get_user_data(arg_wl_surface_1: ?*struct_wl_surface) callconv(.c) ?*anyopaque {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_surface_1)));
}
pub fn wl_surface_get_version(arg_wl_surface_1: ?*struct_wl_surface) callconv(.c) u32 {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1)));
}
pub fn wl_surface_destroy(arg_wl_surface_1: ?*struct_wl_surface) callconv(.c) void {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn wl_surface_attach(arg_wl_surface_1: ?*struct_wl_surface, arg_buffer: ?*struct_wl_buffer, arg_x: i32, arg_y: i32) callconv(.c) void {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    var buffer = arg_buffer;
    _ = &buffer;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_ATTACH, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), 0, buffer, x, y);
}
pub fn wl_surface_damage(arg_wl_surface_1: ?*struct_wl_surface, arg_x: i32, arg_y: i32, arg_width: i32, arg_height: i32) callconv(.c) void {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_DAMAGE, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), 0, x, y, width, height);
}
pub fn wl_surface_frame(arg_wl_surface_1: ?*struct_wl_surface) callconv(.c) ?*struct_wl_callback {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    var callback: ?*struct_wl_proxy = undefined;
    _ = &callback;
    callback = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_FRAME, &wl_callback_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), 0, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(callback));
}
pub fn wl_surface_set_opaque_region(arg_wl_surface_1: ?*struct_wl_surface, arg_region: ?*struct_wl_region) callconv(.c) void {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    var region = arg_region;
    _ = &region;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_SET_OPAQUE_REGION, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), 0, region);
}
pub fn wl_surface_set_input_region(arg_wl_surface_1: ?*struct_wl_surface, arg_region: ?*struct_wl_region) callconv(.c) void {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    var region = arg_region;
    _ = &region;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_SET_INPUT_REGION, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), 0, region);
}
pub fn wl_surface_commit(arg_wl_surface_1: ?*struct_wl_surface) callconv(.c) void {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_COMMIT, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), 0);
}
pub fn wl_surface_set_buffer_transform(arg_wl_surface_1: ?*struct_wl_surface, arg_transform: i32) callconv(.c) void {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    var transform = arg_transform;
    _ = &transform;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_SET_BUFFER_TRANSFORM, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), 0, transform);
}
pub fn wl_surface_set_buffer_scale(arg_wl_surface_1: ?*struct_wl_surface, arg_scale: i32) callconv(.c) void {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    var scale = arg_scale;
    _ = &scale;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_SET_BUFFER_SCALE, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), 0, scale);
}
pub fn wl_surface_damage_buffer(arg_wl_surface_1: ?*struct_wl_surface, arg_x: i32, arg_y: i32, arg_width: i32, arg_height: i32) callconv(.c) void {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_DAMAGE_BUFFER, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), 0, x, y, width, height);
}
pub fn wl_surface_offset(arg_wl_surface_1: ?*struct_wl_surface, arg_x: i32, arg_y: i32) callconv(.c) void {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_OFFSET, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), 0, x, y);
}
pub fn wl_surface_get_release(arg_wl_surface_1: ?*struct_wl_surface) callconv(.c) ?*struct_wl_callback {
    var wl_surface_1 = arg_wl_surface_1;
    _ = &wl_surface_1;
    var callback: ?*struct_wl_proxy = undefined;
    _ = &callback;
    callback = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_surface_1)), WL_SURFACE_GET_RELEASE, &wl_callback_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_surface_1))), 0, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(callback));
}
pub const WL_SEAT_CAPABILITY_POINTER: c_int = 1;
pub const WL_SEAT_CAPABILITY_KEYBOARD: c_int = 2;
pub const WL_SEAT_CAPABILITY_TOUCH: c_int = 4;
pub const enum_wl_seat_capability = c_uint;
pub const WL_SEAT_ERROR_MISSING_CAPABILITY: c_int = 0;
pub const enum_wl_seat_error = c_uint;
pub const struct_wl_seat_listener = extern struct {
    capabilities: ?*const fn (data: ?*anyopaque, wl_seat: ?*struct_wl_seat, capabilities: u32) callconv(.c) void = null,
    name: ?*const fn (data: ?*anyopaque, wl_seat: ?*struct_wl_seat, name: [*c]const u8) callconv(.c) void = null,
};
pub fn wl_seat_add_listener(arg_wl_seat_1: ?*struct_wl_seat, arg_listener: [*c]const struct_wl_seat_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_seat_1 = arg_wl_seat_1;
    _ = &wl_seat_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_seat_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn wl_seat_set_user_data(arg_wl_seat_1: ?*struct_wl_seat, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_seat_1 = arg_wl_seat_1;
    _ = &wl_seat_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_seat_1)), user_data);
}
pub fn wl_seat_get_user_data(arg_wl_seat_1: ?*struct_wl_seat) callconv(.c) ?*anyopaque {
    var wl_seat_1 = arg_wl_seat_1;
    _ = &wl_seat_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_seat_1)));
}
pub fn wl_seat_get_version(arg_wl_seat_1: ?*struct_wl_seat) callconv(.c) u32 {
    var wl_seat_1 = arg_wl_seat_1;
    _ = &wl_seat_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_seat_1)));
}
pub fn wl_seat_destroy(arg_wl_seat_1: ?*struct_wl_seat) callconv(.c) void {
    var wl_seat_1 = arg_wl_seat_1;
    _ = &wl_seat_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_seat_1)));
}
pub fn wl_seat_get_pointer(arg_wl_seat_1: ?*struct_wl_seat) callconv(.c) ?*struct_wl_pointer {
    var wl_seat_1 = arg_wl_seat_1;
    _ = &wl_seat_1;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_seat_1)), WL_SEAT_GET_POINTER, &wl_pointer_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_seat_1))), 0, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(id));
}
pub fn wl_seat_get_keyboard(arg_wl_seat_1: ?*struct_wl_seat) callconv(.c) ?*struct_wl_keyboard {
    var wl_seat_1 = arg_wl_seat_1;
    _ = &wl_seat_1;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_seat_1)), WL_SEAT_GET_KEYBOARD, &wl_keyboard_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_seat_1))), 0, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(id));
}
pub fn wl_seat_get_touch(arg_wl_seat_1: ?*struct_wl_seat) callconv(.c) ?*struct_wl_touch {
    var wl_seat_1 = arg_wl_seat_1;
    _ = &wl_seat_1;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_seat_1)), WL_SEAT_GET_TOUCH, &wl_touch_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_seat_1))), 0, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(id));
}
pub fn wl_seat_release(arg_wl_seat_1: ?*struct_wl_seat) callconv(.c) void {
    var wl_seat_1 = arg_wl_seat_1;
    _ = &wl_seat_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_seat_1)), WL_SEAT_RELEASE, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_seat_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub const WL_POINTER_ERROR_ROLE: c_int = 0;
pub const enum_wl_pointer_error = c_uint;
pub const WL_POINTER_BUTTON_STATE_RELEASED: c_int = 0;
pub const WL_POINTER_BUTTON_STATE_PRESSED: c_int = 1;
pub const enum_wl_pointer_button_state = c_uint;
pub const WL_POINTER_AXIS_VERTICAL_SCROLL: c_int = 0;
pub const WL_POINTER_AXIS_HORIZONTAL_SCROLL: c_int = 1;
pub const enum_wl_pointer_axis = c_uint;
pub const WL_POINTER_AXIS_SOURCE_WHEEL: c_int = 0;
pub const WL_POINTER_AXIS_SOURCE_FINGER: c_int = 1;
pub const WL_POINTER_AXIS_SOURCE_CONTINUOUS: c_int = 2;
pub const WL_POINTER_AXIS_SOURCE_WHEEL_TILT: c_int = 3;
pub const enum_wl_pointer_axis_source = c_uint;
pub const WL_POINTER_AXIS_RELATIVE_DIRECTION_IDENTICAL: c_int = 0;
pub const WL_POINTER_AXIS_RELATIVE_DIRECTION_INVERTED: c_int = 1;
pub const enum_wl_pointer_axis_relative_direction = c_uint;
pub const struct_wl_pointer_listener = extern struct {
    enter: ?*const fn (data: ?*anyopaque, wl_pointer: ?*struct_wl_pointer, serial: u32, surface: ?*struct_wl_surface, surface_x: wl_fixed_t, surface_y: wl_fixed_t) callconv(.c) void = null,
    leave: ?*const fn (data: ?*anyopaque, wl_pointer: ?*struct_wl_pointer, serial: u32, surface: ?*struct_wl_surface) callconv(.c) void = null,
    motion: ?*const fn (data: ?*anyopaque, wl_pointer: ?*struct_wl_pointer, time: u32, surface_x: wl_fixed_t, surface_y: wl_fixed_t) callconv(.c) void = null,
    button: ?*const fn (data: ?*anyopaque, wl_pointer: ?*struct_wl_pointer, serial: u32, time: u32, button: u32, state: u32) callconv(.c) void = null,
    axis: ?*const fn (data: ?*anyopaque, wl_pointer: ?*struct_wl_pointer, time: u32, axis: u32, value: wl_fixed_t) callconv(.c) void = null,
    frame: ?*const fn (data: ?*anyopaque, wl_pointer: ?*struct_wl_pointer) callconv(.c) void = null,
    axis_source: ?*const fn (data: ?*anyopaque, wl_pointer: ?*struct_wl_pointer, axis_source: u32) callconv(.c) void = null,
    axis_stop: ?*const fn (data: ?*anyopaque, wl_pointer: ?*struct_wl_pointer, time: u32, axis: u32) callconv(.c) void = null,
    axis_discrete: ?*const fn (data: ?*anyopaque, wl_pointer: ?*struct_wl_pointer, axis: u32, discrete: i32) callconv(.c) void = null,
    axis_value120: ?*const fn (data: ?*anyopaque, wl_pointer: ?*struct_wl_pointer, axis: u32, value120: i32) callconv(.c) void = null,
    axis_relative_direction: ?*const fn (data: ?*anyopaque, wl_pointer: ?*struct_wl_pointer, axis: u32, direction: u32) callconv(.c) void = null,
    warp: ?*const fn (data: ?*anyopaque, wl_pointer: ?*struct_wl_pointer, surface_x: wl_fixed_t, surface_y: wl_fixed_t) callconv(.c) void = null,
};
pub fn wl_pointer_add_listener(arg_wl_pointer_1: ?*struct_wl_pointer, arg_listener: [*c]const struct_wl_pointer_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_pointer_1 = arg_wl_pointer_1;
    _ = &wl_pointer_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_pointer_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn wl_pointer_set_user_data(arg_wl_pointer_1: ?*struct_wl_pointer, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_pointer_1 = arg_wl_pointer_1;
    _ = &wl_pointer_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_pointer_1)), user_data);
}
pub fn wl_pointer_get_user_data(arg_wl_pointer_1: ?*struct_wl_pointer) callconv(.c) ?*anyopaque {
    var wl_pointer_1 = arg_wl_pointer_1;
    _ = &wl_pointer_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_pointer_1)));
}
pub fn wl_pointer_get_version(arg_wl_pointer_1: ?*struct_wl_pointer) callconv(.c) u32 {
    var wl_pointer_1 = arg_wl_pointer_1;
    _ = &wl_pointer_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_pointer_1)));
}
pub fn wl_pointer_destroy(arg_wl_pointer_1: ?*struct_wl_pointer) callconv(.c) void {
    var wl_pointer_1 = arg_wl_pointer_1;
    _ = &wl_pointer_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_pointer_1)));
}
pub fn wl_pointer_set_cursor(arg_wl_pointer_1: ?*struct_wl_pointer, arg_serial: u32, arg_surface: ?*struct_wl_surface, arg_hotspot_x: i32, arg_hotspot_y: i32) callconv(.c) void {
    var wl_pointer_1 = arg_wl_pointer_1;
    _ = &wl_pointer_1;
    var serial = arg_serial;
    _ = &serial;
    var surface = arg_surface;
    _ = &surface;
    var hotspot_x = arg_hotspot_x;
    _ = &hotspot_x;
    var hotspot_y = arg_hotspot_y;
    _ = &hotspot_y;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_pointer_1)), WL_POINTER_SET_CURSOR, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_pointer_1))), 0, serial, surface, hotspot_x, hotspot_y);
}
pub fn wl_pointer_release(arg_wl_pointer_1: ?*struct_wl_pointer) callconv(.c) void {
    var wl_pointer_1 = arg_wl_pointer_1;
    _ = &wl_pointer_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_pointer_1)), WL_POINTER_RELEASE, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_pointer_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub const WL_KEYBOARD_KEYMAP_FORMAT_NO_KEYMAP: c_int = 0;
pub const WL_KEYBOARD_KEYMAP_FORMAT_XKB_V1: c_int = 1;
pub const enum_wl_keyboard_keymap_format = c_uint;
pub const WL_KEYBOARD_KEY_STATE_RELEASED: c_int = 0;
pub const WL_KEYBOARD_KEY_STATE_PRESSED: c_int = 1;
pub const WL_KEYBOARD_KEY_STATE_REPEATED: c_int = 2;
pub const enum_wl_keyboard_key_state = c_uint;
pub const struct_wl_keyboard_listener = extern struct {
    keymap: ?*const fn (data: ?*anyopaque, wl_keyboard: ?*struct_wl_keyboard, format: u32, fd: i32, size: u32) callconv(.c) void = null,
    enter: ?*const fn (data: ?*anyopaque, wl_keyboard: ?*struct_wl_keyboard, serial: u32, surface: ?*struct_wl_surface, keys: [*c]struct_wl_array) callconv(.c) void = null,
    leave: ?*const fn (data: ?*anyopaque, wl_keyboard: ?*struct_wl_keyboard, serial: u32, surface: ?*struct_wl_surface) callconv(.c) void = null,
    key: ?*const fn (data: ?*anyopaque, wl_keyboard: ?*struct_wl_keyboard, serial: u32, time: u32, key: u32, state: u32) callconv(.c) void = null,
    modifiers: ?*const fn (data: ?*anyopaque, wl_keyboard: ?*struct_wl_keyboard, serial: u32, mods_depressed: u32, mods_latched: u32, mods_locked: u32, group: u32) callconv(.c) void = null,
    repeat_info: ?*const fn (data: ?*anyopaque, wl_keyboard: ?*struct_wl_keyboard, rate: i32, delay: i32) callconv(.c) void = null,
};
pub fn wl_keyboard_add_listener(arg_wl_keyboard_1: ?*struct_wl_keyboard, arg_listener: [*c]const struct_wl_keyboard_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_keyboard_1 = arg_wl_keyboard_1;
    _ = &wl_keyboard_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_keyboard_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn wl_keyboard_set_user_data(arg_wl_keyboard_1: ?*struct_wl_keyboard, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_keyboard_1 = arg_wl_keyboard_1;
    _ = &wl_keyboard_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_keyboard_1)), user_data);
}
pub fn wl_keyboard_get_user_data(arg_wl_keyboard_1: ?*struct_wl_keyboard) callconv(.c) ?*anyopaque {
    var wl_keyboard_1 = arg_wl_keyboard_1;
    _ = &wl_keyboard_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_keyboard_1)));
}
pub fn wl_keyboard_get_version(arg_wl_keyboard_1: ?*struct_wl_keyboard) callconv(.c) u32 {
    var wl_keyboard_1 = arg_wl_keyboard_1;
    _ = &wl_keyboard_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_keyboard_1)));
}
pub fn wl_keyboard_destroy(arg_wl_keyboard_1: ?*struct_wl_keyboard) callconv(.c) void {
    var wl_keyboard_1 = arg_wl_keyboard_1;
    _ = &wl_keyboard_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_keyboard_1)));
}
pub fn wl_keyboard_release(arg_wl_keyboard_1: ?*struct_wl_keyboard) callconv(.c) void {
    var wl_keyboard_1 = arg_wl_keyboard_1;
    _ = &wl_keyboard_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_keyboard_1)), WL_KEYBOARD_RELEASE, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_keyboard_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub const struct_wl_touch_listener = extern struct {
    down: ?*const fn (data: ?*anyopaque, wl_touch: ?*struct_wl_touch, serial: u32, time: u32, surface: ?*struct_wl_surface, id: i32, x: wl_fixed_t, y: wl_fixed_t) callconv(.c) void = null,
    up: ?*const fn (data: ?*anyopaque, wl_touch: ?*struct_wl_touch, serial: u32, time: u32, id: i32) callconv(.c) void = null,
    motion: ?*const fn (data: ?*anyopaque, wl_touch: ?*struct_wl_touch, time: u32, id: i32, x: wl_fixed_t, y: wl_fixed_t) callconv(.c) void = null,
    frame: ?*const fn (data: ?*anyopaque, wl_touch: ?*struct_wl_touch) callconv(.c) void = null,
    cancel: ?*const fn (data: ?*anyopaque, wl_touch: ?*struct_wl_touch) callconv(.c) void = null,
    shape: ?*const fn (data: ?*anyopaque, wl_touch: ?*struct_wl_touch, id: i32, major: wl_fixed_t, minor: wl_fixed_t) callconv(.c) void = null,
    orientation: ?*const fn (data: ?*anyopaque, wl_touch: ?*struct_wl_touch, id: i32, orientation: wl_fixed_t) callconv(.c) void = null,
};
pub fn wl_touch_add_listener(arg_wl_touch_1: ?*struct_wl_touch, arg_listener: [*c]const struct_wl_touch_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_touch_1 = arg_wl_touch_1;
    _ = &wl_touch_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_touch_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn wl_touch_set_user_data(arg_wl_touch_1: ?*struct_wl_touch, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_touch_1 = arg_wl_touch_1;
    _ = &wl_touch_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_touch_1)), user_data);
}
pub fn wl_touch_get_user_data(arg_wl_touch_1: ?*struct_wl_touch) callconv(.c) ?*anyopaque {
    var wl_touch_1 = arg_wl_touch_1;
    _ = &wl_touch_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_touch_1)));
}
pub fn wl_touch_get_version(arg_wl_touch_1: ?*struct_wl_touch) callconv(.c) u32 {
    var wl_touch_1 = arg_wl_touch_1;
    _ = &wl_touch_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_touch_1)));
}
pub fn wl_touch_destroy(arg_wl_touch_1: ?*struct_wl_touch) callconv(.c) void {
    var wl_touch_1 = arg_wl_touch_1;
    _ = &wl_touch_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_touch_1)));
}
pub fn wl_touch_release(arg_wl_touch_1: ?*struct_wl_touch) callconv(.c) void {
    var wl_touch_1 = arg_wl_touch_1;
    _ = &wl_touch_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_touch_1)), WL_TOUCH_RELEASE, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_touch_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub const WL_OUTPUT_SUBPIXEL_UNKNOWN: c_int = 0;
pub const WL_OUTPUT_SUBPIXEL_NONE: c_int = 1;
pub const WL_OUTPUT_SUBPIXEL_HORIZONTAL_RGB: c_int = 2;
pub const WL_OUTPUT_SUBPIXEL_HORIZONTAL_BGR: c_int = 3;
pub const WL_OUTPUT_SUBPIXEL_VERTICAL_RGB: c_int = 4;
pub const WL_OUTPUT_SUBPIXEL_VERTICAL_BGR: c_int = 5;
pub const enum_wl_output_subpixel = c_uint;
pub const WL_OUTPUT_TRANSFORM_NORMAL: c_int = 0;
pub const WL_OUTPUT_TRANSFORM_90: c_int = 1;
pub const WL_OUTPUT_TRANSFORM_180: c_int = 2;
pub const WL_OUTPUT_TRANSFORM_270: c_int = 3;
pub const WL_OUTPUT_TRANSFORM_FLIPPED: c_int = 4;
pub const WL_OUTPUT_TRANSFORM_FLIPPED_90: c_int = 5;
pub const WL_OUTPUT_TRANSFORM_FLIPPED_180: c_int = 6;
pub const WL_OUTPUT_TRANSFORM_FLIPPED_270: c_int = 7;
pub const enum_wl_output_transform = c_uint;
pub const WL_OUTPUT_MODE_CURRENT: c_int = 1;
pub const WL_OUTPUT_MODE_PREFERRED: c_int = 2;
pub const enum_wl_output_mode = c_uint;
pub const struct_wl_output_listener = extern struct {
    geometry: ?*const fn (data: ?*anyopaque, wl_output: ?*struct_wl_output, x: i32, y: i32, physical_width: i32, physical_height: i32, subpixel: i32, make: [*c]const u8, model: [*c]const u8, transform: i32) callconv(.c) void = null,
    mode: ?*const fn (data: ?*anyopaque, wl_output: ?*struct_wl_output, flags: u32, width: i32, height: i32, refresh: i32) callconv(.c) void = null,
    done: ?*const fn (data: ?*anyopaque, wl_output: ?*struct_wl_output) callconv(.c) void = null,
    scale: ?*const fn (data: ?*anyopaque, wl_output: ?*struct_wl_output, factor: i32) callconv(.c) void = null,
    name: ?*const fn (data: ?*anyopaque, wl_output: ?*struct_wl_output, name: [*c]const u8) callconv(.c) void = null,
    description: ?*const fn (data: ?*anyopaque, wl_output: ?*struct_wl_output, description: [*c]const u8) callconv(.c) void = null,
};
pub fn wl_output_add_listener(arg_wl_output_1: ?*struct_wl_output, arg_listener: [*c]const struct_wl_output_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wl_output_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn wl_output_set_user_data(arg_wl_output_1: ?*struct_wl_output, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_output_1)), user_data);
}
pub fn wl_output_get_user_data(arg_wl_output_1: ?*struct_wl_output) callconv(.c) ?*anyopaque {
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_output_1)));
}
pub fn wl_output_get_version(arg_wl_output_1: ?*struct_wl_output) callconv(.c) u32 {
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_output_1)));
}
pub fn wl_output_destroy(arg_wl_output_1: ?*struct_wl_output) callconv(.c) void {
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    wl_proxy_destroy(@ptrCast(@alignCast(wl_output_1)));
}
pub fn wl_output_release(arg_wl_output_1: ?*struct_wl_output) callconv(.c) void {
    var wl_output_1 = arg_wl_output_1;
    _ = &wl_output_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_output_1)), WL_OUTPUT_RELEASE, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_output_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn wl_region_set_user_data(arg_wl_region_1: ?*struct_wl_region, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_region_1 = arg_wl_region_1;
    _ = &wl_region_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_region_1)), user_data);
}
pub fn wl_region_get_user_data(arg_wl_region_1: ?*struct_wl_region) callconv(.c) ?*anyopaque {
    var wl_region_1 = arg_wl_region_1;
    _ = &wl_region_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_region_1)));
}
pub fn wl_region_get_version(arg_wl_region_1: ?*struct_wl_region) callconv(.c) u32 {
    var wl_region_1 = arg_wl_region_1;
    _ = &wl_region_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_region_1)));
}
pub fn wl_region_destroy(arg_wl_region_1: ?*struct_wl_region) callconv(.c) void {
    var wl_region_1 = arg_wl_region_1;
    _ = &wl_region_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_region_1)), WL_REGION_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_region_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn wl_region_add(arg_wl_region_1: ?*struct_wl_region, arg_x: i32, arg_y: i32, arg_width: i32, arg_height: i32) callconv(.c) void {
    var wl_region_1 = arg_wl_region_1;
    _ = &wl_region_1;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_region_1)), WL_REGION_ADD, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_region_1))), 0, x, y, width, height);
}
pub fn wl_region_subtract(arg_wl_region_1: ?*struct_wl_region, arg_x: i32, arg_y: i32, arg_width: i32, arg_height: i32) callconv(.c) void {
    var wl_region_1 = arg_wl_region_1;
    _ = &wl_region_1;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_region_1)), WL_REGION_SUBTRACT, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_region_1))), 0, x, y, width, height);
}
pub const WL_SUBCOMPOSITOR_ERROR_BAD_SURFACE: c_int = 0;
pub const WL_SUBCOMPOSITOR_ERROR_BAD_PARENT: c_int = 1;
pub const enum_wl_subcompositor_error = c_uint;
pub fn wl_subcompositor_set_user_data(arg_wl_subcompositor_1: ?*struct_wl_subcompositor, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_subcompositor_1 = arg_wl_subcompositor_1;
    _ = &wl_subcompositor_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_subcompositor_1)), user_data);
}
pub fn wl_subcompositor_get_user_data(arg_wl_subcompositor_1: ?*struct_wl_subcompositor) callconv(.c) ?*anyopaque {
    var wl_subcompositor_1 = arg_wl_subcompositor_1;
    _ = &wl_subcompositor_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_subcompositor_1)));
}
pub fn wl_subcompositor_get_version(arg_wl_subcompositor_1: ?*struct_wl_subcompositor) callconv(.c) u32 {
    var wl_subcompositor_1 = arg_wl_subcompositor_1;
    _ = &wl_subcompositor_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_subcompositor_1)));
}
pub fn wl_subcompositor_destroy(arg_wl_subcompositor_1: ?*struct_wl_subcompositor) callconv(.c) void {
    var wl_subcompositor_1 = arg_wl_subcompositor_1;
    _ = &wl_subcompositor_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_subcompositor_1)), WL_SUBCOMPOSITOR_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_subcompositor_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn wl_subcompositor_get_subsurface(arg_wl_subcompositor_1: ?*struct_wl_subcompositor, arg_surface: ?*struct_wl_surface, arg_parent: ?*struct_wl_surface) callconv(.c) ?*struct_wl_subsurface {
    var wl_subcompositor_1 = arg_wl_subcompositor_1;
    _ = &wl_subcompositor_1;
    var surface = arg_surface;
    _ = &surface;
    var parent = arg_parent;
    _ = &parent;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_subcompositor_1)), WL_SUBCOMPOSITOR_GET_SUBSURFACE, &wl_subsurface_interface, wl_proxy_get_version(@ptrCast(@alignCast(wl_subcompositor_1))), 0, @as(?*anyopaque, null), surface, parent);
    return @ptrCast(@alignCast(id));
}
pub const WL_SUBSURFACE_ERROR_BAD_SURFACE: c_int = 0;
pub const enum_wl_subsurface_error = c_uint;
pub fn wl_subsurface_set_user_data(arg_wl_subsurface_1: ?*struct_wl_subsurface, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_subsurface_1 = arg_wl_subsurface_1;
    _ = &wl_subsurface_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_subsurface_1)), user_data);
}
pub fn wl_subsurface_get_user_data(arg_wl_subsurface_1: ?*struct_wl_subsurface) callconv(.c) ?*anyopaque {
    var wl_subsurface_1 = arg_wl_subsurface_1;
    _ = &wl_subsurface_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_subsurface_1)));
}
pub fn wl_subsurface_get_version(arg_wl_subsurface_1: ?*struct_wl_subsurface) callconv(.c) u32 {
    var wl_subsurface_1 = arg_wl_subsurface_1;
    _ = &wl_subsurface_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_subsurface_1)));
}
pub fn wl_subsurface_destroy(arg_wl_subsurface_1: ?*struct_wl_subsurface) callconv(.c) void {
    var wl_subsurface_1 = arg_wl_subsurface_1;
    _ = &wl_subsurface_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_subsurface_1)), WL_SUBSURFACE_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_subsurface_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn wl_subsurface_set_position(arg_wl_subsurface_1: ?*struct_wl_subsurface, arg_x: i32, arg_y: i32) callconv(.c) void {
    var wl_subsurface_1 = arg_wl_subsurface_1;
    _ = &wl_subsurface_1;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_subsurface_1)), WL_SUBSURFACE_SET_POSITION, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_subsurface_1))), 0, x, y);
}
pub fn wl_subsurface_place_above(arg_wl_subsurface_1: ?*struct_wl_subsurface, arg_sibling: ?*struct_wl_surface) callconv(.c) void {
    var wl_subsurface_1 = arg_wl_subsurface_1;
    _ = &wl_subsurface_1;
    var sibling = arg_sibling;
    _ = &sibling;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_subsurface_1)), WL_SUBSURFACE_PLACE_ABOVE, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_subsurface_1))), 0, sibling);
}
pub fn wl_subsurface_place_below(arg_wl_subsurface_1: ?*struct_wl_subsurface, arg_sibling: ?*struct_wl_surface) callconv(.c) void {
    var wl_subsurface_1 = arg_wl_subsurface_1;
    _ = &wl_subsurface_1;
    var sibling = arg_sibling;
    _ = &sibling;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_subsurface_1)), WL_SUBSURFACE_PLACE_BELOW, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_subsurface_1))), 0, sibling);
}
pub fn wl_subsurface_set_sync(arg_wl_subsurface_1: ?*struct_wl_subsurface) callconv(.c) void {
    var wl_subsurface_1 = arg_wl_subsurface_1;
    _ = &wl_subsurface_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_subsurface_1)), WL_SUBSURFACE_SET_SYNC, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_subsurface_1))), 0);
}
pub fn wl_subsurface_set_desync(arg_wl_subsurface_1: ?*struct_wl_subsurface) callconv(.c) void {
    var wl_subsurface_1 = arg_wl_subsurface_1;
    _ = &wl_subsurface_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_subsurface_1)), WL_SUBSURFACE_SET_DESYNC, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_subsurface_1))), 0);
}
pub const WL_FIXES_ERROR_INVALID_ACK_REMOVE: c_int = 0;
pub const enum_wl_fixes_error = c_uint;
pub fn wl_fixes_set_user_data(arg_wl_fixes_1: ?*struct_wl_fixes, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wl_fixes_1 = arg_wl_fixes_1;
    _ = &wl_fixes_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wl_fixes_1)), user_data);
}
pub fn wl_fixes_get_user_data(arg_wl_fixes_1: ?*struct_wl_fixes) callconv(.c) ?*anyopaque {
    var wl_fixes_1 = arg_wl_fixes_1;
    _ = &wl_fixes_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wl_fixes_1)));
}
pub fn wl_fixes_get_version(arg_wl_fixes_1: ?*struct_wl_fixes) callconv(.c) u32 {
    var wl_fixes_1 = arg_wl_fixes_1;
    _ = &wl_fixes_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wl_fixes_1)));
}
pub fn wl_fixes_destroy(arg_wl_fixes_1: ?*struct_wl_fixes) callconv(.c) void {
    var wl_fixes_1 = arg_wl_fixes_1;
    _ = &wl_fixes_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_fixes_1)), WL_FIXES_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_fixes_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn wl_fixes_destroy_registry(arg_wl_fixes_1: ?*struct_wl_fixes, arg_registry: ?*struct_wl_registry) callconv(.c) void {
    var wl_fixes_1 = arg_wl_fixes_1;
    _ = &wl_fixes_1;
    var registry = arg_registry;
    _ = &registry;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_fixes_1)), WL_FIXES_DESTROY_REGISTRY, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_fixes_1))), 0, registry);
}
pub fn wl_fixes_ack_global_remove(arg_wl_fixes_1: ?*struct_wl_fixes, arg_registry: ?*struct_wl_registry, arg_name: u32) callconv(.c) void {
    var wl_fixes_1 = arg_wl_fixes_1;
    _ = &wl_fixes_1;
    var registry = arg_registry;
    _ = &registry;
    var name = arg_name;
    _ = &name;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wl_fixes_1)), WL_FIXES_ACK_GLOBAL_REMOVE, null, wl_proxy_get_version(@ptrCast(@alignCast(wl_fixes_1))), 0, registry, name);
}
pub const struct_wl_cursor_theme = opaque {
    pub const wl_cursor_theme_destroy = __root.wl_cursor_theme_destroy;
    pub const wl_cursor_theme_get_cursor = __root.wl_cursor_theme_get_cursor;
    pub const destroy = __root.wl_cursor_theme_destroy;
    pub const get_cursor = __root.wl_cursor_theme_get_cursor;
};
pub const struct_wl_cursor_image = extern struct {
    width: u32 = 0,
    height: u32 = 0,
    hotspot_x: u32 = 0,
    hotspot_y: u32 = 0,
    delay: u32 = 0,
    pub const wl_cursor_image_get_buffer = __root.wl_cursor_image_get_buffer;
    pub const get_buffer = __root.wl_cursor_image_get_buffer;
};
pub const struct_wl_cursor = extern struct {
    image_count: c_uint = 0,
    images: [*c][*c]struct_wl_cursor_image = null,
    name: [*c]u8 = null,
    pub const wl_cursor_frame = __root.wl_cursor_frame;
    pub const wl_cursor_frame_and_duration = __root.wl_cursor_frame_and_duration;
    pub const frame = __root.wl_cursor_frame;
    pub const frame_and_duration = __root.wl_cursor_frame_and_duration;
};
pub extern fn wl_cursor_theme_load(name: [*c]const u8, size: c_int, shm: ?*struct_wl_shm) ?*struct_wl_cursor_theme;
pub extern fn wl_cursor_theme_destroy(theme: ?*struct_wl_cursor_theme) void;
pub extern fn wl_cursor_theme_get_cursor(theme: ?*struct_wl_cursor_theme, name: [*c]const u8) [*c]struct_wl_cursor;
pub extern fn wl_cursor_image_get_buffer(image: [*c]struct_wl_cursor_image) ?*struct_wl_buffer;
pub extern fn wl_cursor_frame(cursor: [*c]struct_wl_cursor, time: u32) c_int;
pub extern fn wl_cursor_frame_and_duration(cursor: [*c]struct_wl_cursor, time: u32, duration: [*c]u32) c_int;
const union_unnamed_4 = extern union {
    __wch: c_uint,
    __wchb: [4]u8,
};
pub const __mbstate_t = extern struct {
    __count: c_int = 0,
    __value: union_unnamed_4 = @import("std").mem.zeroes(union_unnamed_4),
};
pub const struct__G_fpos_t = extern struct {
    __pos: __off_t = 0,
    __state: __mbstate_t = @import("std").mem.zeroes(__mbstate_t),
};
pub const __fpos_t = struct__G_fpos_t;
pub const struct__G_fpos64_t = extern struct {
    __pos: __off64_t = 0,
    __state: __mbstate_t = @import("std").mem.zeroes(__mbstate_t),
};
pub const __fpos64_t = struct__G_fpos64_t;
pub const struct__IO_marker = opaque {};
// /usr/include/bits/types/struct_FILE.h:75:7: warning: struct demoted to opaque type - has bitfield
pub const struct__IO_FILE = opaque {
    pub const fclose = __root.fclose;
    pub const fflush = __root.fflush;
    pub const fflush_unlocked = __root.fflush_unlocked;
    pub const setbuf = __root.setbuf;
    pub const setvbuf = __root.setvbuf;
    pub const setbuffer = __root.setbuffer;
    pub const setlinebuf = __root.setlinebuf;
    pub const fprintf = __root.fprintf;
    pub const vfprintf = __root.vfprintf;
    pub const fscanf = __root.fscanf;
    pub const vfscanf = __root.vfscanf;
    pub const fgetc = __root.fgetc;
    pub const getc = __root.getc;
    pub const getc_unlocked = __root.getc_unlocked;
    pub const fgetc_unlocked = __root.fgetc_unlocked;
    pub const getw = __root.getw;
    pub const fseek = __root.fseek;
    pub const ftell = __root.ftell;
    pub const rewind = __root.rewind;
    pub const fseeko = __root.fseeko;
    pub const ftello = __root.ftello;
    pub const fgetpos = __root.fgetpos;
    pub const fsetpos = __root.fsetpos;
    pub const fseeko64 = __root.fseeko64;
    pub const ftello64 = __root.ftello64;
    pub const fgetpos64 = __root.fgetpos64;
    pub const fsetpos64 = __root.fsetpos64;
    pub const clearerr = __root.clearerr;
    pub const feof = __root.feof;
    pub const ferror = __root.ferror;
    pub const clearerr_unlocked = __root.clearerr_unlocked;
    pub const feof_unlocked = __root.feof_unlocked;
    pub const ferror_unlocked = __root.ferror_unlocked;
    pub const fileno = __root.fileno;
    pub const fileno_unlocked = __root.fileno_unlocked;
    pub const pclose = __root.pclose;
    pub const flockfile = __root.flockfile;
    pub const ftrylockfile = __root.ftrylockfile;
    pub const funlockfile = __root.funlockfile;
    pub const __uflow = __root.__uflow;
    pub const __overflow = __root.__overflow;
    pub const unlocked = __root.fflush_unlocked;
    pub const uflow = __root.__uflow;
    pub const overflow = __root.__overflow;
};
pub const __FILE = struct__IO_FILE;
pub const FILE = struct__IO_FILE;
pub const struct__IO_codecvt = opaque {};
pub const struct__IO_wide_data = opaque {};
pub const _IO_lock_t = anyopaque;
pub const cookie_read_function_t = fn (__cookie: ?*anyopaque, __buf: [*c]u8, __nbytes: usize) callconv(.c) __ssize_t;
pub const cookie_write_function_t = fn (__cookie: ?*anyopaque, __buf: [*c]const u8, __nbytes: usize) callconv(.c) __ssize_t;
pub const cookie_seek_function_t = fn (__cookie: ?*anyopaque, __pos: [*c]__off64_t, __w: c_int) callconv(.c) c_int;
pub const cookie_close_function_t = fn (__cookie: ?*anyopaque) callconv(.c) c_int;
pub const struct__IO_cookie_io_functions_t = extern struct {
    read: ?*const cookie_read_function_t = null,
    write: ?*const cookie_write_function_t = null,
    seek: ?*const cookie_seek_function_t = null,
    close: ?*const cookie_close_function_t = null,
};
pub const cookie_io_functions_t = struct__IO_cookie_io_functions_t;
pub const off_t = __off_t;
pub const off64_t = __off64_t;
pub const fpos_t = __fpos_t;
pub const fpos64_t = __fpos64_t;
pub extern var stdin: ?*FILE;
pub extern var stdout: ?*FILE;
pub extern var stderr: ?*FILE;
pub extern fn remove(__filename: [*c]const u8) c_int;
pub extern fn rename(__old: [*c]const u8, __new: [*c]const u8) c_int;
pub extern fn renameat(__oldfd: c_int, __old: [*c]const u8, __newfd: c_int, __new: [*c]const u8) c_int;
pub extern fn renameat2(__oldfd: c_int, __old: [*c]const u8, __newfd: c_int, __new: [*c]const u8, __flags: c_uint) c_int;
pub extern fn fclose(__stream: ?*FILE) c_int;
pub extern fn tmpfile() ?*FILE;
pub extern fn tmpfile64() ?*FILE;
pub extern fn tmpnam([*c]u8) [*c]u8;
pub extern fn tmpnam_r(__s: [*c]u8) [*c]u8;
pub extern fn tempnam(__dir: [*c]const u8, __pfx: [*c]const u8) [*c]u8;
pub extern fn fflush(__stream: ?*FILE) c_int;
pub extern fn fflush_unlocked(__stream: ?*FILE) c_int;
pub extern fn fcloseall() c_int;
pub extern fn fopen(noalias __filename: [*c]const u8, noalias __modes: [*c]const u8) ?*FILE;
pub extern fn freopen(noalias __filename: [*c]const u8, noalias __modes: [*c]const u8, noalias __stream: ?*FILE) ?*FILE;
pub extern fn fopen64(noalias __filename: [*c]const u8, noalias __modes: [*c]const u8) ?*FILE;
pub extern fn freopen64(noalias __filename: [*c]const u8, noalias __modes: [*c]const u8, noalias __stream: ?*FILE) ?*FILE;
pub extern fn fdopen(__fd: c_int, __modes: [*c]const u8) ?*FILE;
pub extern fn fopencookie(noalias __magic_cookie: ?*anyopaque, noalias __modes: [*c]const u8, __io_funcs: cookie_io_functions_t) ?*FILE;
pub extern fn fmemopen(__s: ?*anyopaque, __len: usize, __modes: [*c]const u8) ?*FILE;
pub extern fn open_memstream(__bufloc: [*c][*c]u8, __sizeloc: [*c]usize) ?*FILE;
pub extern fn setbuf(noalias __stream: ?*FILE, noalias __buf: [*c]u8) void;
pub extern fn setvbuf(noalias __stream: ?*FILE, noalias __buf: [*c]u8, __modes: c_int, __n: usize) c_int;
pub extern fn setbuffer(noalias __stream: ?*FILE, noalias __buf: [*c]u8, __size: usize) void;
pub extern fn setlinebuf(__stream: ?*FILE) void;
pub extern fn fprintf(noalias __stream: ?*FILE, noalias __format: [*c]const u8, ...) c_int;
pub extern fn printf(noalias __format: [*c]const u8, ...) c_int;
pub extern fn sprintf(noalias __s: [*c]u8, noalias __format: [*c]const u8, ...) c_int;
pub extern fn vfprintf(noalias __s: ?*FILE, noalias __format: [*c]const u8, __arg: [*c]struct___va_list_tag_3) c_int;
pub extern fn vprintf(noalias __format: [*c]const u8, __arg: [*c]struct___va_list_tag_3) c_int;
pub extern fn vsprintf(noalias __s: [*c]u8, noalias __format: [*c]const u8, __arg: [*c]struct___va_list_tag_3) c_int;
pub extern fn snprintf(noalias __s: [*c]u8, __maxlen: usize, noalias __format: [*c]const u8, ...) c_int;
pub extern fn vsnprintf(noalias __s: [*c]u8, __maxlen: usize, noalias __format: [*c]const u8, __arg: [*c]struct___va_list_tag_3) c_int;
pub extern fn vasprintf(noalias __ptr: [*c][*c]u8, noalias __f: [*c]const u8, __arg: [*c]struct___va_list_tag_3) c_int;
pub extern fn __asprintf(noalias __ptr: [*c][*c]u8, noalias __fmt: [*c]const u8, ...) c_int;
pub extern fn asprintf(noalias __ptr: [*c][*c]u8, noalias __fmt: [*c]const u8, ...) c_int;
pub extern fn vdprintf(__fd: c_int, noalias __fmt: [*c]const u8, __arg: [*c]struct___va_list_tag_3) c_int;
pub extern fn dprintf(__fd: c_int, noalias __fmt: [*c]const u8, ...) c_int;
pub extern fn fscanf(noalias __stream: ?*FILE, noalias __format: [*c]const u8, ...) c_int;
pub extern fn scanf(noalias __format: [*c]const u8, ...) c_int;
pub extern fn sscanf(noalias __s: [*c]const u8, noalias __format: [*c]const u8, ...) c_int;
pub extern fn vfscanf(noalias __s: ?*FILE, noalias __format: [*c]const u8, __arg: [*c]struct___va_list_tag_3) c_int;
pub extern fn vscanf(noalias __format: [*c]const u8, __arg: [*c]struct___va_list_tag_3) c_int;
pub extern fn vsscanf(noalias __s: [*c]const u8, noalias __format: [*c]const u8, __arg: [*c]struct___va_list_tag_3) c_int;
pub extern fn fgetc(__stream: ?*FILE) c_int;
pub extern fn getc(__stream: ?*FILE) c_int;
pub extern fn getchar() c_int;
pub extern fn getc_unlocked(__stream: ?*FILE) c_int;
pub extern fn getchar_unlocked() c_int;
pub extern fn fgetc_unlocked(__stream: ?*FILE) c_int;
pub extern fn fputc(__c: c_int, __stream: ?*FILE) c_int;
pub extern fn putc(__c: c_int, __stream: ?*FILE) c_int;
pub extern fn putchar(__c: c_int) c_int;
pub extern fn fputc_unlocked(__c: c_int, __stream: ?*FILE) c_int;
pub extern fn putc_unlocked(__c: c_int, __stream: ?*FILE) c_int;
pub extern fn putchar_unlocked(__c: c_int) c_int;
pub extern fn getw(__stream: ?*FILE) c_int;
pub extern fn putw(__w: c_int, __stream: ?*FILE) c_int;
pub extern fn fgets(noalias __s: [*c]u8, __n: c_int, noalias __stream: ?*FILE) [*c]u8;
pub extern fn fgets_unlocked(noalias __s: [*c]u8, __n: c_int, noalias __stream: ?*FILE) [*c]u8;
pub extern fn __getdelim(noalias __lineptr: [*c][*c]u8, noalias __n: [*c]usize, __delimiter: c_int, noalias __stream: ?*FILE) __ssize_t;
pub extern fn getdelim(noalias __lineptr: [*c][*c]u8, noalias __n: [*c]usize, __delimiter: c_int, noalias __stream: ?*FILE) __ssize_t;
pub extern fn getline(noalias __lineptr: [*c][*c]u8, noalias __n: [*c]usize, noalias __stream: ?*FILE) __ssize_t;
pub extern fn fputs(noalias __s: [*c]const u8, noalias __stream: ?*FILE) c_int;
pub extern fn puts(__s: [*c]const u8) c_int;
pub extern fn ungetc(__c: c_int, __stream: ?*FILE) c_int;
pub extern fn fread(noalias __ptr: ?*anyopaque, __size: usize, __n: usize, noalias __stream: ?*FILE) usize;
pub extern fn fwrite(noalias __ptr: ?*const anyopaque, __size: usize, __n: usize, noalias __s: ?*FILE) usize;
pub extern fn fputs_unlocked(noalias __s: [*c]const u8, noalias __stream: ?*FILE) c_int;
pub extern fn fread_unlocked(noalias __ptr: ?*anyopaque, __size: usize, __n: usize, noalias __stream: ?*FILE) usize;
pub extern fn fwrite_unlocked(noalias __ptr: ?*const anyopaque, __size: usize, __n: usize, noalias __stream: ?*FILE) usize;
pub extern fn fseek(__stream: ?*FILE, __off: c_long, __whence: c_int) c_int;
pub extern fn ftell(__stream: ?*FILE) c_long;
pub extern fn rewind(__stream: ?*FILE) void;
pub extern fn fseeko(__stream: ?*FILE, __off: __off_t, __whence: c_int) c_int;
pub extern fn ftello(__stream: ?*FILE) __off_t;
pub extern fn fgetpos(noalias __stream: ?*FILE, noalias __pos: [*c]fpos_t) c_int;
pub extern fn fsetpos(__stream: ?*FILE, __pos: [*c]const fpos_t) c_int;
pub extern fn fseeko64(__stream: ?*FILE, __off: __off64_t, __whence: c_int) c_int;
pub extern fn ftello64(__stream: ?*FILE) __off64_t;
pub extern fn fgetpos64(noalias __stream: ?*FILE, noalias __pos: [*c]fpos64_t) c_int;
pub extern fn fsetpos64(__stream: ?*FILE, __pos: [*c]const fpos64_t) c_int;
pub extern fn clearerr(__stream: ?*FILE) void;
pub extern fn feof(__stream: ?*FILE) c_int;
pub extern fn ferror(__stream: ?*FILE) c_int;
pub extern fn clearerr_unlocked(__stream: ?*FILE) void;
pub extern fn feof_unlocked(__stream: ?*FILE) c_int;
pub extern fn ferror_unlocked(__stream: ?*FILE) c_int;
pub extern fn perror(__s: [*c]const u8) void;
pub extern fn fileno(__stream: ?*FILE) c_int;
pub extern fn fileno_unlocked(__stream: ?*FILE) c_int;
pub extern fn pclose(__stream: ?*FILE) c_int;
pub extern fn popen(__command: [*c]const u8, __modes: [*c]const u8) ?*FILE;
pub extern fn ctermid(__s: [*c]u8) [*c]u8;
pub extern fn cuserid(__s: [*c]u8) [*c]u8;
pub const struct_obstack = opaque {
    pub const obstack_printf = __root.obstack_printf;
    pub const obstack_vprintf = __root.obstack_vprintf;
};
pub extern fn obstack_printf(noalias __obstack: ?*struct_obstack, noalias __format: [*c]const u8, ...) c_int;
pub extern fn obstack_vprintf(noalias __obstack: ?*struct_obstack, noalias __format: [*c]const u8, __args: [*c]struct___va_list_tag_3) c_int;
pub extern fn flockfile(__stream: ?*FILE) void;
pub extern fn ftrylockfile(__stream: ?*FILE) c_int;
pub extern fn funlockfile(__stream: ?*FILE) void;
pub extern fn __uflow(?*FILE) c_int;
pub extern fn __overflow(?*FILE, c_int) c_int;
pub const struct_xkb_context = opaque {
    pub const xkb_rmlvo_builder_new = __root.xkb_rmlvo_builder_new;
    pub const xkb_components_names_from_rules = __root.xkb_components_names_from_rules;
    pub const xkb_context_ref = __root.xkb_context_ref;
    pub const xkb_context_unref = __root.xkb_context_unref;
    pub const xkb_context_set_user_data = __root.xkb_context_set_user_data;
    pub const xkb_context_get_user_data = __root.xkb_context_get_user_data;
    pub const xkb_context_include_path_append = __root.xkb_context_include_path_append;
    pub const xkb_context_include_path_append_default = __root.xkb_context_include_path_append_default;
    pub const xkb_context_include_path_reset_defaults = __root.xkb_context_include_path_reset_defaults;
    pub const xkb_context_include_path_clear = __root.xkb_context_include_path_clear;
    pub const xkb_context_num_include_paths = __root.xkb_context_num_include_paths;
    pub const xkb_context_include_path_get = __root.xkb_context_include_path_get;
    pub const xkb_context_set_log_level = __root.xkb_context_set_log_level;
    pub const xkb_context_get_log_level = __root.xkb_context_get_log_level;
    pub const xkb_context_set_log_verbosity = __root.xkb_context_set_log_verbosity;
    pub const xkb_context_get_log_verbosity = __root.xkb_context_get_log_verbosity;
    pub const xkb_context_set_log_fn = __root.xkb_context_set_log_fn;
    pub const xkb_keymap_new_from_names = __root.xkb_keymap_new_from_names;
    pub const xkb_keymap_new_from_names2 = __root.xkb_keymap_new_from_names2;
    pub const xkb_keymap_new_from_file = __root.xkb_keymap_new_from_file;
    pub const xkb_keymap_new_from_string = __root.xkb_keymap_new_from_string;
    pub const xkb_keymap_new_from_buffer = __root.xkb_keymap_new_from_buffer;
    pub const new = __root.xkb_rmlvo_builder_new;
    pub const rules = __root.xkb_components_names_from_rules;
    pub const ref = __root.xkb_context_ref;
    pub const unref = __root.xkb_context_unref;
    pub const set_user_data = __root.xkb_context_set_user_data;
    pub const get_user_data = __root.xkb_context_get_user_data;
    pub const include_path_append = __root.xkb_context_include_path_append;
    pub const include_path_append_default = __root.xkb_context_include_path_append_default;
    pub const include_path_reset_defaults = __root.xkb_context_include_path_reset_defaults;
    pub const include_path_clear = __root.xkb_context_include_path_clear;
    pub const num_include_paths = __root.xkb_context_num_include_paths;
    pub const include_path_get = __root.xkb_context_include_path_get;
    pub const set_log_level = __root.xkb_context_set_log_level;
    pub const get_log_level = __root.xkb_context_get_log_level;
    pub const set_log_verbosity = __root.xkb_context_set_log_verbosity;
    pub const get_log_verbosity = __root.xkb_context_get_log_verbosity;
    pub const set_log_fn = __root.xkb_context_set_log_fn;
    pub const names = __root.xkb_keymap_new_from_names;
    pub const names2 = __root.xkb_keymap_new_from_names2;
    pub const file = __root.xkb_keymap_new_from_file;
    pub const string = __root.xkb_keymap_new_from_string;
    pub const buffer = __root.xkb_keymap_new_from_buffer;
};
pub const struct_xkb_keymap = opaque {
    pub const xkb_keymap_ref = __root.xkb_keymap_ref;
    pub const xkb_keymap_unref = __root.xkb_keymap_unref;
    pub const xkb_keymap_get_as_string = __root.xkb_keymap_get_as_string;
    pub const xkb_keymap_get_as_string2 = __root.xkb_keymap_get_as_string2;
    pub const xkb_keymap_min_keycode = __root.xkb_keymap_min_keycode;
    pub const xkb_keymap_max_keycode = __root.xkb_keymap_max_keycode;
    pub const xkb_keymap_key_for_each = __root.xkb_keymap_key_for_each;
    pub const xkb_keymap_key_get_name = __root.xkb_keymap_key_get_name;
    pub const xkb_keymap_key_by_name = __root.xkb_keymap_key_by_name;
    pub const xkb_keymap_num_mods = __root.xkb_keymap_num_mods;
    pub const xkb_keymap_mod_get_name = __root.xkb_keymap_mod_get_name;
    pub const xkb_keymap_mod_get_index = __root.xkb_keymap_mod_get_index;
    pub const xkb_keymap_mod_get_mask = __root.xkb_keymap_mod_get_mask;
    pub const xkb_keymap_mod_get_mask2 = __root.xkb_keymap_mod_get_mask2;
    pub const xkb_keymap_num_layouts = __root.xkb_keymap_num_layouts;
    pub const xkb_keymap_layout_get_name = __root.xkb_keymap_layout_get_name;
    pub const xkb_keymap_layout_get_index = __root.xkb_keymap_layout_get_index;
    pub const xkb_keymap_num_leds = __root.xkb_keymap_num_leds;
    pub const xkb_keymap_led_get_name = __root.xkb_keymap_led_get_name;
    pub const xkb_keymap_led_get_index = __root.xkb_keymap_led_get_index;
    pub const xkb_keymap_num_layouts_for_key = __root.xkb_keymap_num_layouts_for_key;
    pub const xkb_keymap_num_levels_for_key = __root.xkb_keymap_num_levels_for_key;
    pub const xkb_keymap_key_get_mods_for_level = __root.xkb_keymap_key_get_mods_for_level;
    pub const xkb_keymap_key_get_syms_by_level = __root.xkb_keymap_key_get_syms_by_level;
    pub const xkb_keymap_key_repeats = __root.xkb_keymap_key_repeats;
    pub const xkb_state_new = __root.xkb_state_new;
    pub const ref = __root.xkb_keymap_ref;
    pub const unref = __root.xkb_keymap_unref;
    pub const get_as_string = __root.xkb_keymap_get_as_string;
    pub const get_as_string2 = __root.xkb_keymap_get_as_string2;
    pub const min_keycode = __root.xkb_keymap_min_keycode;
    pub const max_keycode = __root.xkb_keymap_max_keycode;
    pub const key_for_each = __root.xkb_keymap_key_for_each;
    pub const key_get_name = __root.xkb_keymap_key_get_name;
    pub const key_by_name = __root.xkb_keymap_key_by_name;
    pub const num_mods = __root.xkb_keymap_num_mods;
    pub const mod_get_name = __root.xkb_keymap_mod_get_name;
    pub const mod_get_index = __root.xkb_keymap_mod_get_index;
    pub const mod_get_mask = __root.xkb_keymap_mod_get_mask;
    pub const mod_get_mask2 = __root.xkb_keymap_mod_get_mask2;
    pub const num_layouts = __root.xkb_keymap_num_layouts;
    pub const layout_get_name = __root.xkb_keymap_layout_get_name;
    pub const layout_get_index = __root.xkb_keymap_layout_get_index;
    pub const num_leds = __root.xkb_keymap_num_leds;
    pub const led_get_name = __root.xkb_keymap_led_get_name;
    pub const led_get_index = __root.xkb_keymap_led_get_index;
    pub const num_layouts_for_key = __root.xkb_keymap_num_layouts_for_key;
    pub const num_levels_for_key = __root.xkb_keymap_num_levels_for_key;
    pub const key_get_mods_for_level = __root.xkb_keymap_key_get_mods_for_level;
    pub const key_get_syms_by_level = __root.xkb_keymap_key_get_syms_by_level;
    pub const key_repeats = __root.xkb_keymap_key_repeats;
    pub const new = __root.xkb_state_new;
};
pub const struct_xkb_state = opaque {
    pub const xkb_state_ref = __root.xkb_state_ref;
    pub const xkb_state_unref = __root.xkb_state_unref;
    pub const xkb_state_get_keymap = __root.xkb_state_get_keymap;
    pub const xkb_state_update_key = __root.xkb_state_update_key;
    pub const xkb_state_update_latched_locked = __root.xkb_state_update_latched_locked;
    pub const xkb_state_update_mask = __root.xkb_state_update_mask;
    pub const xkb_state_key_get_syms = __root.xkb_state_key_get_syms;
    pub const xkb_state_key_get_utf8 = __root.xkb_state_key_get_utf8;
    pub const xkb_state_key_get_utf32 = __root.xkb_state_key_get_utf32;
    pub const xkb_state_key_get_one_sym = __root.xkb_state_key_get_one_sym;
    pub const xkb_state_key_get_layout = __root.xkb_state_key_get_layout;
    pub const xkb_state_key_get_level = __root.xkb_state_key_get_level;
    pub const xkb_state_serialize_mods = __root.xkb_state_serialize_mods;
    pub const xkb_state_serialize_layout = __root.xkb_state_serialize_layout;
    pub const xkb_state_mod_name_is_active = __root.xkb_state_mod_name_is_active;
    pub const xkb_state_mod_names_are_active = __root.xkb_state_mod_names_are_active;
    pub const xkb_state_mod_index_is_active = __root.xkb_state_mod_index_is_active;
    pub const xkb_state_mod_indices_are_active = __root.xkb_state_mod_indices_are_active;
    pub const xkb_state_key_get_consumed_mods2 = __root.xkb_state_key_get_consumed_mods2;
    pub const xkb_state_key_get_consumed_mods = __root.xkb_state_key_get_consumed_mods;
    pub const xkb_state_mod_index_is_consumed2 = __root.xkb_state_mod_index_is_consumed2;
    pub const xkb_state_mod_index_is_consumed = __root.xkb_state_mod_index_is_consumed;
    pub const xkb_state_mod_mask_remove_consumed = __root.xkb_state_mod_mask_remove_consumed;
    pub const xkb_state_layout_name_is_active = __root.xkb_state_layout_name_is_active;
    pub const xkb_state_layout_index_is_active = __root.xkb_state_layout_index_is_active;
    pub const xkb_state_led_name_is_active = __root.xkb_state_led_name_is_active;
    pub const xkb_state_led_index_is_active = __root.xkb_state_led_index_is_active;
    pub const ref = __root.xkb_state_ref;
    pub const unref = __root.xkb_state_unref;
    pub const get_keymap = __root.xkb_state_get_keymap;
    pub const update_key = __root.xkb_state_update_key;
    pub const update_latched_locked = __root.xkb_state_update_latched_locked;
    pub const update_mask = __root.xkb_state_update_mask;
    pub const key_get_syms = __root.xkb_state_key_get_syms;
    pub const key_get_utf8 = __root.xkb_state_key_get_utf8;
    pub const key_get_utf32 = __root.xkb_state_key_get_utf32;
    pub const key_get_one_sym = __root.xkb_state_key_get_one_sym;
    pub const key_get_layout = __root.xkb_state_key_get_layout;
    pub const key_get_level = __root.xkb_state_key_get_level;
    pub const serialize_mods = __root.xkb_state_serialize_mods;
    pub const serialize_layout = __root.xkb_state_serialize_layout;
    pub const mod_name_is_active = __root.xkb_state_mod_name_is_active;
    pub const mod_names_are_active = __root.xkb_state_mod_names_are_active;
    pub const mod_index_is_active = __root.xkb_state_mod_index_is_active;
    pub const mod_indices_are_active = __root.xkb_state_mod_indices_are_active;
    pub const key_get_consumed_mods2 = __root.xkb_state_key_get_consumed_mods2;
    pub const key_get_consumed_mods = __root.xkb_state_key_get_consumed_mods;
    pub const mod_index_is_consumed2 = __root.xkb_state_mod_index_is_consumed2;
    pub const mod_index_is_consumed = __root.xkb_state_mod_index_is_consumed;
    pub const mod_mask_remove_consumed = __root.xkb_state_mod_mask_remove_consumed;
    pub const layout_name_is_active = __root.xkb_state_layout_name_is_active;
    pub const layout_index_is_active = __root.xkb_state_layout_index_is_active;
    pub const led_name_is_active = __root.xkb_state_led_name_is_active;
    pub const led_index_is_active = __root.xkb_state_led_index_is_active;
};
pub const xkb_keycode_t = u32;
pub const xkb_keysym_t = u32;
pub const xkb_layout_index_t = u32;
pub const xkb_layout_mask_t = u32;
pub const xkb_level_index_t = u32;
pub const xkb_mod_index_t = u32;
pub const xkb_mod_mask_t = u32;
pub const xkb_led_index_t = u32;
pub const xkb_led_mask_t = u32;
pub const struct_xkb_rmlvo_builder = opaque {
    pub const xkb_rmlvo_builder_append_layout = __root.xkb_rmlvo_builder_append_layout;
    pub const xkb_rmlvo_builder_append_option = __root.xkb_rmlvo_builder_append_option;
    pub const xkb_rmlvo_builder_ref = __root.xkb_rmlvo_builder_ref;
    pub const xkb_rmlvo_builder_unref = __root.xkb_rmlvo_builder_unref;
    pub const xkb_keymap_new_from_rmlvo = __root.xkb_keymap_new_from_rmlvo;
    pub const append_layout = __root.xkb_rmlvo_builder_append_layout;
    pub const append_option = __root.xkb_rmlvo_builder_append_option;
    pub const ref = __root.xkb_rmlvo_builder_ref;
    pub const unref = __root.xkb_rmlvo_builder_unref;
    pub const rmlvo = __root.xkb_keymap_new_from_rmlvo;
};
pub const XKB_RMLVO_BUILDER_NO_FLAGS: c_int = 0;
pub const enum_xkb_rmlvo_builder_flags = c_uint;
pub extern fn xkb_rmlvo_builder_new(context: ?*struct_xkb_context, rules: [*c]const u8, model: [*c]const u8, flags: enum_xkb_rmlvo_builder_flags) ?*struct_xkb_rmlvo_builder;
pub extern fn xkb_rmlvo_builder_append_layout(rmlvo: ?*struct_xkb_rmlvo_builder, layout: [*c]const u8, variant: [*c]const u8, options: [*c]const [*c]const u8, options_len: usize) bool;
pub extern fn xkb_rmlvo_builder_append_option(rmlvo: ?*struct_xkb_rmlvo_builder, option: [*c]const u8) bool;
pub extern fn xkb_rmlvo_builder_ref(rmlvo: ?*struct_xkb_rmlvo_builder) ?*struct_xkb_rmlvo_builder;
pub extern fn xkb_rmlvo_builder_unref(rmlvo: ?*struct_xkb_rmlvo_builder) void;
pub const struct_xkb_rule_names = extern struct {
    rules: [*c]const u8 = null,
    model: [*c]const u8 = null,
    layout: [*c]const u8 = null,
    variant: [*c]const u8 = null,
    options: [*c]const u8 = null,
};
pub const struct_xkb_component_names = extern struct {
    keycodes: [*c]u8 = null,
    compatibility: [*c]u8 = null,
    geometry: [*c]u8 = null,
    symbols: [*c]u8 = null,
    types: [*c]u8 = null,
};
pub extern fn xkb_components_names_from_rules(context: ?*struct_xkb_context, rmlvo_in: [*c]const struct_xkb_rule_names, rmlvo_out: [*c]struct_xkb_rule_names, components_out: [*c]struct_xkb_component_names) bool;
pub extern fn xkb_keysym_get_name(keysym: xkb_keysym_t, buffer: [*c]u8, size: usize) c_int;
pub const XKB_KEYSYM_NO_FLAGS: c_int = 0;
pub const XKB_KEYSYM_CASE_INSENSITIVE: c_int = 1;
pub const enum_xkb_keysym_flags = c_uint;
pub extern fn xkb_keysym_from_name(name: [*c]const u8, flags: enum_xkb_keysym_flags) xkb_keysym_t;
pub extern fn xkb_keysym_to_utf8(keysym: xkb_keysym_t, buffer: [*c]u8, size: usize) c_int;
pub extern fn xkb_keysym_to_utf32(keysym: xkb_keysym_t) u32;
pub extern fn xkb_utf32_to_keysym(ucs: u32) xkb_keysym_t;
pub extern fn xkb_keysym_to_upper(ks: xkb_keysym_t) xkb_keysym_t;
pub extern fn xkb_keysym_to_lower(ks: xkb_keysym_t) xkb_keysym_t;
pub const XKB_CONTEXT_NO_FLAGS: c_int = 0;
pub const XKB_CONTEXT_NO_DEFAULT_INCLUDES: c_int = 1;
pub const XKB_CONTEXT_NO_ENVIRONMENT_NAMES: c_int = 2;
pub const XKB_CONTEXT_NO_SECURE_GETENV: c_int = 4;
pub const enum_xkb_context_flags = c_uint;
pub extern fn xkb_context_new(flags: enum_xkb_context_flags) ?*struct_xkb_context;
pub extern fn xkb_context_ref(context: ?*struct_xkb_context) ?*struct_xkb_context;
pub extern fn xkb_context_unref(context: ?*struct_xkb_context) void;
pub extern fn xkb_context_set_user_data(context: ?*struct_xkb_context, user_data: ?*anyopaque) void;
pub extern fn xkb_context_get_user_data(context: ?*struct_xkb_context) ?*anyopaque;
pub extern fn xkb_context_include_path_append(context: ?*struct_xkb_context, path: [*c]const u8) c_int;
pub extern fn xkb_context_include_path_append_default(context: ?*struct_xkb_context) c_int;
pub extern fn xkb_context_include_path_reset_defaults(context: ?*struct_xkb_context) c_int;
pub extern fn xkb_context_include_path_clear(context: ?*struct_xkb_context) void;
pub extern fn xkb_context_num_include_paths(context: ?*struct_xkb_context) c_uint;
pub extern fn xkb_context_include_path_get(context: ?*struct_xkb_context, index: c_uint) [*c]const u8;
pub const XKB_LOG_LEVEL_CRITICAL: c_int = 10;
pub const XKB_LOG_LEVEL_ERROR: c_int = 20;
pub const XKB_LOG_LEVEL_WARNING: c_int = 30;
pub const XKB_LOG_LEVEL_INFO: c_int = 40;
pub const XKB_LOG_LEVEL_DEBUG: c_int = 50;
pub const enum_xkb_log_level = c_uint;
pub extern fn xkb_context_set_log_level(context: ?*struct_xkb_context, level: enum_xkb_log_level) void;
pub extern fn xkb_context_get_log_level(context: ?*struct_xkb_context) enum_xkb_log_level;
pub extern fn xkb_context_set_log_verbosity(context: ?*struct_xkb_context, verbosity: c_int) void;
pub extern fn xkb_context_get_log_verbosity(context: ?*struct_xkb_context) c_int;
pub extern fn xkb_context_set_log_fn(context: ?*struct_xkb_context, log_fn: ?*const fn (context: ?*struct_xkb_context, level: enum_xkb_log_level, format: [*c]const u8, args: [*c]struct___va_list_tag_3) callconv(.c) void) void;
pub const XKB_KEYMAP_COMPILE_NO_FLAGS: c_int = 0;
pub const enum_xkb_keymap_compile_flags = c_uint;
pub const XKB_KEYMAP_FORMAT_TEXT_V1: c_int = 1;
pub const XKB_KEYMAP_FORMAT_TEXT_V2: c_int = 2;
pub const enum_xkb_keymap_format = c_uint;
pub extern fn xkb_keymap_new_from_rmlvo(rmlvo: ?*const struct_xkb_rmlvo_builder, format: enum_xkb_keymap_format, flags: enum_xkb_keymap_compile_flags) ?*struct_xkb_keymap;
pub extern fn xkb_keymap_new_from_names(context: ?*struct_xkb_context, names: [*c]const struct_xkb_rule_names, flags: enum_xkb_keymap_compile_flags) ?*struct_xkb_keymap;
pub extern fn xkb_keymap_new_from_names2(context: ?*struct_xkb_context, names: [*c]const struct_xkb_rule_names, format: enum_xkb_keymap_format, flags: enum_xkb_keymap_compile_flags) ?*struct_xkb_keymap;
pub extern fn xkb_keymap_new_from_file(context: ?*struct_xkb_context, file: ?*FILE, format: enum_xkb_keymap_format, flags: enum_xkb_keymap_compile_flags) ?*struct_xkb_keymap;
pub extern fn xkb_keymap_new_from_string(context: ?*struct_xkb_context, string: [*c]const u8, format: enum_xkb_keymap_format, flags: enum_xkb_keymap_compile_flags) ?*struct_xkb_keymap;
pub extern fn xkb_keymap_new_from_buffer(context: ?*struct_xkb_context, buffer: [*c]const u8, length: usize, format: enum_xkb_keymap_format, flags: enum_xkb_keymap_compile_flags) ?*struct_xkb_keymap;
pub extern fn xkb_keymap_ref(keymap: ?*struct_xkb_keymap) ?*struct_xkb_keymap;
pub extern fn xkb_keymap_unref(keymap: ?*struct_xkb_keymap) void;
pub const XKB_KEYMAP_SERIALIZE_NO_FLAGS: c_int = 0;
pub const XKB_KEYMAP_SERIALIZE_PRETTY: c_int = 1;
pub const XKB_KEYMAP_SERIALIZE_KEEP_UNUSED: c_int = 2;
pub const enum_xkb_keymap_serialize_flags = c_uint;
pub extern fn xkb_keymap_get_as_string(keymap: ?*struct_xkb_keymap, format: enum_xkb_keymap_format) [*c]u8;
pub extern fn xkb_keymap_get_as_string2(keymap: ?*struct_xkb_keymap, format: enum_xkb_keymap_format, flags: enum_xkb_keymap_serialize_flags) [*c]u8;
pub extern fn xkb_keymap_min_keycode(keymap: ?*struct_xkb_keymap) xkb_keycode_t;
pub extern fn xkb_keymap_max_keycode(keymap: ?*struct_xkb_keymap) xkb_keycode_t;
pub const xkb_keymap_key_iter_t = ?*const fn (keymap: ?*struct_xkb_keymap, key: xkb_keycode_t, data: ?*anyopaque) callconv(.c) void;
pub extern fn xkb_keymap_key_for_each(keymap: ?*struct_xkb_keymap, iter: xkb_keymap_key_iter_t, data: ?*anyopaque) void;
pub extern fn xkb_keymap_key_get_name(keymap: ?*struct_xkb_keymap, key: xkb_keycode_t) [*c]const u8;
pub extern fn xkb_keymap_key_by_name(keymap: ?*struct_xkb_keymap, name: [*c]const u8) xkb_keycode_t;
pub extern fn xkb_keymap_num_mods(keymap: ?*struct_xkb_keymap) xkb_mod_index_t;
pub extern fn xkb_keymap_mod_get_name(keymap: ?*struct_xkb_keymap, idx: xkb_mod_index_t) [*c]const u8;
pub extern fn xkb_keymap_mod_get_index(keymap: ?*struct_xkb_keymap, name: [*c]const u8) xkb_mod_index_t;
pub extern fn xkb_keymap_mod_get_mask(keymap: ?*struct_xkb_keymap, name: [*c]const u8) xkb_mod_mask_t;
pub extern fn xkb_keymap_mod_get_mask2(keymap: ?*struct_xkb_keymap, idx: xkb_mod_index_t) xkb_mod_mask_t;
pub extern fn xkb_keymap_num_layouts(keymap: ?*struct_xkb_keymap) xkb_layout_index_t;
pub extern fn xkb_keymap_layout_get_name(keymap: ?*struct_xkb_keymap, idx: xkb_layout_index_t) [*c]const u8;
pub extern fn xkb_keymap_layout_get_index(keymap: ?*struct_xkb_keymap, name: [*c]const u8) xkb_layout_index_t;
pub extern fn xkb_keymap_num_leds(keymap: ?*struct_xkb_keymap) xkb_led_index_t;
pub extern fn xkb_keymap_led_get_name(keymap: ?*struct_xkb_keymap, idx: xkb_led_index_t) [*c]const u8;
pub extern fn xkb_keymap_led_get_index(keymap: ?*struct_xkb_keymap, name: [*c]const u8) xkb_led_index_t;
pub extern fn xkb_keymap_num_layouts_for_key(keymap: ?*struct_xkb_keymap, key: xkb_keycode_t) xkb_layout_index_t;
pub extern fn xkb_keymap_num_levels_for_key(keymap: ?*struct_xkb_keymap, key: xkb_keycode_t, layout: xkb_layout_index_t) xkb_level_index_t;
pub extern fn xkb_keymap_key_get_mods_for_level(keymap: ?*struct_xkb_keymap, key: xkb_keycode_t, layout: xkb_layout_index_t, level: xkb_level_index_t, masks_out: [*c]xkb_mod_mask_t, masks_size: usize) usize;
pub extern fn xkb_keymap_key_get_syms_by_level(keymap: ?*struct_xkb_keymap, key: xkb_keycode_t, layout: xkb_layout_index_t, level: xkb_level_index_t, syms_out: [*c][*c]const xkb_keysym_t) c_int;
pub extern fn xkb_keymap_key_repeats(keymap: ?*struct_xkb_keymap, key: xkb_keycode_t) c_int;
pub extern fn xkb_state_new(keymap: ?*struct_xkb_keymap) ?*struct_xkb_state;
pub extern fn xkb_state_ref(state: ?*struct_xkb_state) ?*struct_xkb_state;
pub extern fn xkb_state_unref(state: ?*struct_xkb_state) void;
pub extern fn xkb_state_get_keymap(state: ?*struct_xkb_state) ?*struct_xkb_keymap;
pub const XKB_KEY_UP: c_int = 0;
pub const XKB_KEY_DOWN: c_int = 1;
pub const enum_xkb_key_direction = c_uint;
pub const XKB_STATE_MODS_DEPRESSED: c_int = 1;
pub const XKB_STATE_MODS_LATCHED: c_int = 2;
pub const XKB_STATE_MODS_LOCKED: c_int = 4;
pub const XKB_STATE_MODS_EFFECTIVE: c_int = 8;
pub const XKB_STATE_LAYOUT_DEPRESSED: c_int = 16;
pub const XKB_STATE_LAYOUT_LATCHED: c_int = 32;
pub const XKB_STATE_LAYOUT_LOCKED: c_int = 64;
pub const XKB_STATE_LAYOUT_EFFECTIVE: c_int = 128;
pub const XKB_STATE_LEDS: c_int = 256;
pub const enum_xkb_state_component = c_uint;
pub extern fn xkb_state_update_key(state: ?*struct_xkb_state, key: xkb_keycode_t, direction: enum_xkb_key_direction) enum_xkb_state_component;
pub extern fn xkb_state_update_latched_locked(state: ?*struct_xkb_state, affect_latched_mods: xkb_mod_mask_t, latched_mods: xkb_mod_mask_t, affect_latched_layout: bool, latched_layout: i32, affect_locked_mods: xkb_mod_mask_t, locked_mods: xkb_mod_mask_t, affect_locked_layout: bool, locked_layout: i32) enum_xkb_state_component;
pub extern fn xkb_state_update_mask(state: ?*struct_xkb_state, depressed_mods: xkb_mod_mask_t, latched_mods: xkb_mod_mask_t, locked_mods: xkb_mod_mask_t, depressed_layout: xkb_layout_index_t, latched_layout: xkb_layout_index_t, locked_layout: xkb_layout_index_t) enum_xkb_state_component;
pub extern fn xkb_state_key_get_syms(state: ?*struct_xkb_state, key: xkb_keycode_t, syms_out: [*c][*c]const xkb_keysym_t) c_int;
pub extern fn xkb_state_key_get_utf8(state: ?*struct_xkb_state, key: xkb_keycode_t, buffer: [*c]u8, size: usize) c_int;
pub extern fn xkb_state_key_get_utf32(state: ?*struct_xkb_state, key: xkb_keycode_t) u32;
pub extern fn xkb_state_key_get_one_sym(state: ?*struct_xkb_state, key: xkb_keycode_t) xkb_keysym_t;
pub extern fn xkb_state_key_get_layout(state: ?*struct_xkb_state, key: xkb_keycode_t) xkb_layout_index_t;
pub extern fn xkb_state_key_get_level(state: ?*struct_xkb_state, key: xkb_keycode_t, layout: xkb_layout_index_t) xkb_level_index_t;
pub const XKB_STATE_MATCH_ANY: c_int = 1;
pub const XKB_STATE_MATCH_ALL: c_int = 2;
pub const XKB_STATE_MATCH_NON_EXCLUSIVE: c_int = 65536;
pub const enum_xkb_state_match = c_uint;
pub extern fn xkb_state_serialize_mods(state: ?*struct_xkb_state, components: enum_xkb_state_component) xkb_mod_mask_t;
pub extern fn xkb_state_serialize_layout(state: ?*struct_xkb_state, components: enum_xkb_state_component) xkb_layout_index_t;
pub extern fn xkb_state_mod_name_is_active(state: ?*struct_xkb_state, name: [*c]const u8, @"type": enum_xkb_state_component) c_int;
pub extern fn xkb_state_mod_names_are_active(state: ?*struct_xkb_state, @"type": enum_xkb_state_component, match: enum_xkb_state_match, ...) c_int;
pub extern fn xkb_state_mod_index_is_active(state: ?*struct_xkb_state, idx: xkb_mod_index_t, @"type": enum_xkb_state_component) c_int;
pub extern fn xkb_state_mod_indices_are_active(state: ?*struct_xkb_state, @"type": enum_xkb_state_component, match: enum_xkb_state_match, ...) c_int;
pub const XKB_CONSUMED_MODE_XKB: c_int = 0;
pub const XKB_CONSUMED_MODE_GTK: c_int = 1;
pub const enum_xkb_consumed_mode = c_uint;
pub extern fn xkb_state_key_get_consumed_mods2(state: ?*struct_xkb_state, key: xkb_keycode_t, mode: enum_xkb_consumed_mode) xkb_mod_mask_t;
pub extern fn xkb_state_key_get_consumed_mods(state: ?*struct_xkb_state, key: xkb_keycode_t) xkb_mod_mask_t;
pub extern fn xkb_state_mod_index_is_consumed2(state: ?*struct_xkb_state, key: xkb_keycode_t, idx: xkb_mod_index_t, mode: enum_xkb_consumed_mode) c_int;
pub extern fn xkb_state_mod_index_is_consumed(state: ?*struct_xkb_state, key: xkb_keycode_t, idx: xkb_mod_index_t) c_int;
pub extern fn xkb_state_mod_mask_remove_consumed(state: ?*struct_xkb_state, key: xkb_keycode_t, mask: xkb_mod_mask_t) xkb_mod_mask_t;
pub extern fn xkb_state_layout_name_is_active(state: ?*struct_xkb_state, name: [*c]const u8, @"type": enum_xkb_state_component) c_int;
pub extern fn xkb_state_layout_index_is_active(state: ?*struct_xkb_state, idx: xkb_layout_index_t, @"type": enum_xkb_state_component) c_int;
pub extern fn xkb_state_led_name_is_active(state: ?*struct_xkb_state, name: [*c]const u8) c_int;
pub extern fn xkb_state_led_index_is_active(state: ?*struct_xkb_state, idx: xkb_led_index_t) c_int;
pub extern fn cairo_version() c_int;
pub extern fn cairo_version_string() [*c]const u8;
pub const cairo_bool_t = c_int;
pub const struct__cairo = opaque {
    pub const cairo_reference = __root.cairo_reference;
    pub const cairo_destroy = __root.cairo_destroy;
    pub const cairo_get_reference_count = __root.cairo_get_reference_count;
    pub const cairo_get_user_data = __root.cairo_get_user_data;
    pub const cairo_set_user_data = __root.cairo_set_user_data;
    pub const cairo_save = __root.cairo_save;
    pub const cairo_restore = __root.cairo_restore;
    pub const cairo_push_group = __root.cairo_push_group;
    pub const cairo_push_group_with_content = __root.cairo_push_group_with_content;
    pub const cairo_pop_group = __root.cairo_pop_group;
    pub const cairo_pop_group_to_source = __root.cairo_pop_group_to_source;
    pub const cairo_set_operator = __root.cairo_set_operator;
    pub const cairo_set_source = __root.cairo_set_source;
    pub const cairo_set_source_rgb = __root.cairo_set_source_rgb;
    pub const cairo_set_source_rgba = __root.cairo_set_source_rgba;
    pub const cairo_set_source_surface = __root.cairo_set_source_surface;
    pub const cairo_set_tolerance = __root.cairo_set_tolerance;
    pub const cairo_set_antialias = __root.cairo_set_antialias;
    pub const cairo_set_fill_rule = __root.cairo_set_fill_rule;
    pub const cairo_set_line_width = __root.cairo_set_line_width;
    pub const cairo_set_hairline = __root.cairo_set_hairline;
    pub const cairo_set_line_cap = __root.cairo_set_line_cap;
    pub const cairo_set_line_join = __root.cairo_set_line_join;
    pub const cairo_set_dash = __root.cairo_set_dash;
    pub const cairo_set_miter_limit = __root.cairo_set_miter_limit;
    pub const cairo_translate = __root.cairo_translate;
    pub const cairo_scale = __root.cairo_scale;
    pub const cairo_rotate = __root.cairo_rotate;
    pub const cairo_transform = __root.cairo_transform;
    pub const cairo_set_matrix = __root.cairo_set_matrix;
    pub const cairo_identity_matrix = __root.cairo_identity_matrix;
    pub const cairo_user_to_device = __root.cairo_user_to_device;
    pub const cairo_user_to_device_distance = __root.cairo_user_to_device_distance;
    pub const cairo_device_to_user = __root.cairo_device_to_user;
    pub const cairo_device_to_user_distance = __root.cairo_device_to_user_distance;
    pub const cairo_new_path = __root.cairo_new_path;
    pub const cairo_move_to = __root.cairo_move_to;
    pub const cairo_new_sub_path = __root.cairo_new_sub_path;
    pub const cairo_line_to = __root.cairo_line_to;
    pub const cairo_curve_to = __root.cairo_curve_to;
    pub const cairo_arc = __root.cairo_arc;
    pub const cairo_arc_negative = __root.cairo_arc_negative;
    pub const cairo_rel_move_to = __root.cairo_rel_move_to;
    pub const cairo_rel_line_to = __root.cairo_rel_line_to;
    pub const cairo_rel_curve_to = __root.cairo_rel_curve_to;
    pub const cairo_rectangle = __root.cairo_rectangle;
    pub const cairo_close_path = __root.cairo_close_path;
    pub const cairo_path_extents = __root.cairo_path_extents;
    pub const cairo_paint = __root.cairo_paint;
    pub const cairo_paint_with_alpha = __root.cairo_paint_with_alpha;
    pub const cairo_mask = __root.cairo_mask;
    pub const cairo_mask_surface = __root.cairo_mask_surface;
    pub const cairo_stroke = __root.cairo_stroke;
    pub const cairo_stroke_preserve = __root.cairo_stroke_preserve;
    pub const cairo_fill = __root.cairo_fill;
    pub const cairo_fill_preserve = __root.cairo_fill_preserve;
    pub const cairo_copy_page = __root.cairo_copy_page;
    pub const cairo_show_page = __root.cairo_show_page;
    pub const cairo_in_stroke = __root.cairo_in_stroke;
    pub const cairo_in_fill = __root.cairo_in_fill;
    pub const cairo_in_clip = __root.cairo_in_clip;
    pub const cairo_stroke_extents = __root.cairo_stroke_extents;
    pub const cairo_fill_extents = __root.cairo_fill_extents;
    pub const cairo_reset_clip = __root.cairo_reset_clip;
    pub const cairo_clip = __root.cairo_clip;
    pub const cairo_clip_preserve = __root.cairo_clip_preserve;
    pub const cairo_clip_extents = __root.cairo_clip_extents;
    pub const cairo_copy_clip_rectangle_list = __root.cairo_copy_clip_rectangle_list;
    pub const cairo_tag_begin = __root.cairo_tag_begin;
    pub const cairo_tag_end = __root.cairo_tag_end;
    pub const cairo_select_font_face = __root.cairo_select_font_face;
    pub const cairo_set_font_size = __root.cairo_set_font_size;
    pub const cairo_set_font_matrix = __root.cairo_set_font_matrix;
    pub const cairo_get_font_matrix = __root.cairo_get_font_matrix;
    pub const cairo_set_font_options = __root.cairo_set_font_options;
    pub const cairo_get_font_options = __root.cairo_get_font_options;
    pub const cairo_set_font_face = __root.cairo_set_font_face;
    pub const cairo_get_font_face = __root.cairo_get_font_face;
    pub const cairo_set_scaled_font = __root.cairo_set_scaled_font;
    pub const cairo_get_scaled_font = __root.cairo_get_scaled_font;
    pub const cairo_show_text = __root.cairo_show_text;
    pub const cairo_show_glyphs = __root.cairo_show_glyphs;
    pub const cairo_show_text_glyphs = __root.cairo_show_text_glyphs;
    pub const cairo_text_path = __root.cairo_text_path;
    pub const cairo_glyph_path = __root.cairo_glyph_path;
    pub const cairo_text_extents = __root.cairo_text_extents;
    pub const cairo_glyph_extents = __root.cairo_glyph_extents;
    pub const cairo_font_extents = __root.cairo_font_extents;
    pub const cairo_get_operator = __root.cairo_get_operator;
    pub const cairo_get_source = __root.cairo_get_source;
    pub const cairo_get_tolerance = __root.cairo_get_tolerance;
    pub const cairo_get_antialias = __root.cairo_get_antialias;
    pub const cairo_has_current_point = __root.cairo_has_current_point;
    pub const cairo_get_current_point = __root.cairo_get_current_point;
    pub const cairo_get_fill_rule = __root.cairo_get_fill_rule;
    pub const cairo_get_line_width = __root.cairo_get_line_width;
    pub const cairo_get_hairline = __root.cairo_get_hairline;
    pub const cairo_get_line_cap = __root.cairo_get_line_cap;
    pub const cairo_get_line_join = __root.cairo_get_line_join;
    pub const cairo_get_miter_limit = __root.cairo_get_miter_limit;
    pub const cairo_get_dash_count = __root.cairo_get_dash_count;
    pub const cairo_get_dash = __root.cairo_get_dash;
    pub const cairo_get_matrix = __root.cairo_get_matrix;
    pub const cairo_get_target = __root.cairo_get_target;
    pub const cairo_get_group_target = __root.cairo_get_group_target;
    pub const cairo_copy_path = __root.cairo_copy_path;
    pub const cairo_copy_path_flat = __root.cairo_copy_path_flat;
    pub const cairo_append_path = __root.cairo_append_path;
    pub const cairo_status = __root.cairo_status;
    pub const reference = __root.cairo_reference;
    pub const destroy = __root.cairo_destroy;
    pub const get_reference_count = __root.cairo_get_reference_count;
    pub const get_user_data = __root.cairo_get_user_data;
    pub const set_user_data = __root.cairo_set_user_data;
    pub const save = __root.cairo_save;
    pub const restore = __root.cairo_restore;
    pub const push_group = __root.cairo_push_group;
    pub const push_group_with_content = __root.cairo_push_group_with_content;
    pub const pop_group = __root.cairo_pop_group;
    pub const pop_group_to_source = __root.cairo_pop_group_to_source;
    pub const set_operator = __root.cairo_set_operator;
    pub const set_source = __root.cairo_set_source;
    pub const set_source_rgb = __root.cairo_set_source_rgb;
    pub const set_source_rgba = __root.cairo_set_source_rgba;
    pub const set_source_surface = __root.cairo_set_source_surface;
    pub const set_tolerance = __root.cairo_set_tolerance;
    pub const set_antialias = __root.cairo_set_antialias;
    pub const set_fill_rule = __root.cairo_set_fill_rule;
    pub const set_line_width = __root.cairo_set_line_width;
    pub const set_hairline = __root.cairo_set_hairline;
    pub const set_line_cap = __root.cairo_set_line_cap;
    pub const set_line_join = __root.cairo_set_line_join;
    pub const set_dash = __root.cairo_set_dash;
    pub const set_miter_limit = __root.cairo_set_miter_limit;
    pub const translate = __root.cairo_translate;
    pub const scale = __root.cairo_scale;
    pub const rotate = __root.cairo_rotate;
    pub const transform = __root.cairo_transform;
    pub const set_matrix = __root.cairo_set_matrix;
    pub const identity_matrix = __root.cairo_identity_matrix;
    pub const user_to_device = __root.cairo_user_to_device;
    pub const user_to_device_distance = __root.cairo_user_to_device_distance;
    pub const device_to_user = __root.cairo_device_to_user;
    pub const device_to_user_distance = __root.cairo_device_to_user_distance;
    pub const new_path = __root.cairo_new_path;
    pub const move_to = __root.cairo_move_to;
    pub const new_sub_path = __root.cairo_new_sub_path;
    pub const line_to = __root.cairo_line_to;
    pub const curve_to = __root.cairo_curve_to;
    pub const arc = __root.cairo_arc;
    pub const arc_negative = __root.cairo_arc_negative;
    pub const rel_move_to = __root.cairo_rel_move_to;
    pub const rel_line_to = __root.cairo_rel_line_to;
    pub const rel_curve_to = __root.cairo_rel_curve_to;
    pub const rectangle = __root.cairo_rectangle;
    pub const close_path = __root.cairo_close_path;
    pub const path_extents = __root.cairo_path_extents;
    pub const paint = __root.cairo_paint;
    pub const paint_with_alpha = __root.cairo_paint_with_alpha;
    pub const mask = __root.cairo_mask;
    pub const mask_surface = __root.cairo_mask_surface;
    pub const stroke = __root.cairo_stroke;
    pub const stroke_preserve = __root.cairo_stroke_preserve;
    pub const fill = __root.cairo_fill;
    pub const fill_preserve = __root.cairo_fill_preserve;
    pub const copy_page = __root.cairo_copy_page;
    pub const show_page = __root.cairo_show_page;
    pub const in_stroke = __root.cairo_in_stroke;
    pub const in_fill = __root.cairo_in_fill;
    pub const in_clip = __root.cairo_in_clip;
    pub const stroke_extents = __root.cairo_stroke_extents;
    pub const fill_extents = __root.cairo_fill_extents;
    pub const reset_clip = __root.cairo_reset_clip;
    pub const clip = __root.cairo_clip;
    pub const clip_preserve = __root.cairo_clip_preserve;
    pub const clip_extents = __root.cairo_clip_extents;
    pub const copy_clip_rectangle_list = __root.cairo_copy_clip_rectangle_list;
    pub const tag_begin = __root.cairo_tag_begin;
    pub const tag_end = __root.cairo_tag_end;
    pub const select_font_face = __root.cairo_select_font_face;
    pub const set_font_size = __root.cairo_set_font_size;
    pub const set_font_matrix = __root.cairo_set_font_matrix;
    pub const get_font_matrix = __root.cairo_get_font_matrix;
    pub const set_font_options = __root.cairo_set_font_options;
    pub const get_font_options = __root.cairo_get_font_options;
    pub const set_font_face = __root.cairo_set_font_face;
    pub const get_font_face = __root.cairo_get_font_face;
    pub const set_scaled_font = __root.cairo_set_scaled_font;
    pub const get_scaled_font = __root.cairo_get_scaled_font;
    pub const show_text = __root.cairo_show_text;
    pub const show_glyphs = __root.cairo_show_glyphs;
    pub const show_text_glyphs = __root.cairo_show_text_glyphs;
    pub const text_path = __root.cairo_text_path;
    pub const glyph_path = __root.cairo_glyph_path;
    pub const text_extents = __root.cairo_text_extents;
    pub const glyph_extents = __root.cairo_glyph_extents;
    pub const font_extents = __root.cairo_font_extents;
    pub const get_operator = __root.cairo_get_operator;
    pub const get_source = __root.cairo_get_source;
    pub const get_tolerance = __root.cairo_get_tolerance;
    pub const get_antialias = __root.cairo_get_antialias;
    pub const has_current_point = __root.cairo_has_current_point;
    pub const get_current_point = __root.cairo_get_current_point;
    pub const get_fill_rule = __root.cairo_get_fill_rule;
    pub const get_line_width = __root.cairo_get_line_width;
    pub const get_hairline = __root.cairo_get_hairline;
    pub const get_line_cap = __root.cairo_get_line_cap;
    pub const get_line_join = __root.cairo_get_line_join;
    pub const get_miter_limit = __root.cairo_get_miter_limit;
    pub const get_dash_count = __root.cairo_get_dash_count;
    pub const get_dash = __root.cairo_get_dash;
    pub const get_matrix = __root.cairo_get_matrix;
    pub const get_target = __root.cairo_get_target;
    pub const get_group_target = __root.cairo_get_group_target;
    pub const copy_path = __root.cairo_copy_path;
    pub const copy_path_flat = __root.cairo_copy_path_flat;
    pub const append_path = __root.cairo_append_path;
    pub const status = __root.cairo_status;
};
pub const cairo_t = struct__cairo;
pub const struct__cairo_surface = opaque {
    pub const cairo_create = __root.cairo_create;
    pub const cairo_surface_create_similar = __root.cairo_surface_create_similar;
    pub const cairo_surface_create_similar_image = __root.cairo_surface_create_similar_image;
    pub const cairo_surface_map_to_image = __root.cairo_surface_map_to_image;
    pub const cairo_surface_unmap_image = __root.cairo_surface_unmap_image;
    pub const cairo_surface_create_for_rectangle = __root.cairo_surface_create_for_rectangle;
    pub const cairo_surface_create_observer = __root.cairo_surface_create_observer;
    pub const cairo_surface_observer_add_paint_callback = __root.cairo_surface_observer_add_paint_callback;
    pub const cairo_surface_observer_add_mask_callback = __root.cairo_surface_observer_add_mask_callback;
    pub const cairo_surface_observer_add_fill_callback = __root.cairo_surface_observer_add_fill_callback;
    pub const cairo_surface_observer_add_stroke_callback = __root.cairo_surface_observer_add_stroke_callback;
    pub const cairo_surface_observer_add_glyphs_callback = __root.cairo_surface_observer_add_glyphs_callback;
    pub const cairo_surface_observer_add_flush_callback = __root.cairo_surface_observer_add_flush_callback;
    pub const cairo_surface_observer_add_finish_callback = __root.cairo_surface_observer_add_finish_callback;
    pub const cairo_surface_observer_print = __root.cairo_surface_observer_print;
    pub const cairo_surface_observer_elapsed = __root.cairo_surface_observer_elapsed;
    pub const cairo_surface_reference = __root.cairo_surface_reference;
    pub const cairo_surface_finish = __root.cairo_surface_finish;
    pub const cairo_surface_destroy = __root.cairo_surface_destroy;
    pub const cairo_surface_get_device = __root.cairo_surface_get_device;
    pub const cairo_surface_get_reference_count = __root.cairo_surface_get_reference_count;
    pub const cairo_surface_status = __root.cairo_surface_status;
    pub const cairo_surface_get_type = __root.cairo_surface_get_type;
    pub const cairo_surface_get_content = __root.cairo_surface_get_content;
    pub const cairo_surface_write_to_png = __root.cairo_surface_write_to_png;
    pub const cairo_surface_write_to_png_stream = __root.cairo_surface_write_to_png_stream;
    pub const cairo_surface_get_user_data = __root.cairo_surface_get_user_data;
    pub const cairo_surface_set_user_data = __root.cairo_surface_set_user_data;
    pub const cairo_surface_get_mime_data = __root.cairo_surface_get_mime_data;
    pub const cairo_surface_set_mime_data = __root.cairo_surface_set_mime_data;
    pub const cairo_surface_supports_mime_type = __root.cairo_surface_supports_mime_type;
    pub const cairo_surface_get_font_options = __root.cairo_surface_get_font_options;
    pub const cairo_surface_flush = __root.cairo_surface_flush;
    pub const cairo_surface_mark_dirty = __root.cairo_surface_mark_dirty;
    pub const cairo_surface_mark_dirty_rectangle = __root.cairo_surface_mark_dirty_rectangle;
    pub const cairo_surface_set_device_scale = __root.cairo_surface_set_device_scale;
    pub const cairo_surface_get_device_scale = __root.cairo_surface_get_device_scale;
    pub const cairo_surface_set_device_offset = __root.cairo_surface_set_device_offset;
    pub const cairo_surface_get_device_offset = __root.cairo_surface_get_device_offset;
    pub const cairo_surface_set_fallback_resolution = __root.cairo_surface_set_fallback_resolution;
    pub const cairo_surface_get_fallback_resolution = __root.cairo_surface_get_fallback_resolution;
    pub const cairo_surface_copy_page = __root.cairo_surface_copy_page;
    pub const cairo_surface_show_page = __root.cairo_surface_show_page;
    pub const cairo_surface_has_show_text_glyphs = __root.cairo_surface_has_show_text_glyphs;
    pub const cairo_image_surface_get_data = __root.cairo_image_surface_get_data;
    pub const cairo_image_surface_get_format = __root.cairo_image_surface_get_format;
    pub const cairo_image_surface_get_width = __root.cairo_image_surface_get_width;
    pub const cairo_image_surface_get_height = __root.cairo_image_surface_get_height;
    pub const cairo_image_surface_get_stride = __root.cairo_image_surface_get_stride;
    pub const cairo_recording_surface_ink_extents = __root.cairo_recording_surface_ink_extents;
    pub const cairo_recording_surface_get_extents = __root.cairo_recording_surface_get_extents;
    pub const cairo_pattern_create_for_surface = __root.cairo_pattern_create_for_surface;
    pub const create = __root.cairo_create;
    pub const create_similar = __root.cairo_surface_create_similar;
    pub const create_similar_image = __root.cairo_surface_create_similar_image;
    pub const map_to_image = __root.cairo_surface_map_to_image;
    pub const unmap_image = __root.cairo_surface_unmap_image;
    pub const create_for_rectangle = __root.cairo_surface_create_for_rectangle;
    pub const create_observer = __root.cairo_surface_create_observer;
    pub const observer_add_paint_callback = __root.cairo_surface_observer_add_paint_callback;
    pub const observer_add_mask_callback = __root.cairo_surface_observer_add_mask_callback;
    pub const observer_add_fill_callback = __root.cairo_surface_observer_add_fill_callback;
    pub const observer_add_stroke_callback = __root.cairo_surface_observer_add_stroke_callback;
    pub const observer_add_glyphs_callback = __root.cairo_surface_observer_add_glyphs_callback;
    pub const observer_add_flush_callback = __root.cairo_surface_observer_add_flush_callback;
    pub const observer_add_finish_callback = __root.cairo_surface_observer_add_finish_callback;
    pub const observer_print = __root.cairo_surface_observer_print;
    pub const observer_elapsed = __root.cairo_surface_observer_elapsed;
    pub const reference = __root.cairo_surface_reference;
    pub const finish = __root.cairo_surface_finish;
    pub const destroy = __root.cairo_surface_destroy;
    pub const get_device = __root.cairo_surface_get_device;
    pub const get_reference_count = __root.cairo_surface_get_reference_count;
    pub const status = __root.cairo_surface_status;
    pub const get_type = __root.cairo_surface_get_type;
    pub const get_content = __root.cairo_surface_get_content;
    pub const write_to_png = __root.cairo_surface_write_to_png;
    pub const write_to_png_stream = __root.cairo_surface_write_to_png_stream;
    pub const get_user_data = __root.cairo_surface_get_user_data;
    pub const set_user_data = __root.cairo_surface_set_user_data;
    pub const get_mime_data = __root.cairo_surface_get_mime_data;
    pub const set_mime_data = __root.cairo_surface_set_mime_data;
    pub const supports_mime_type = __root.cairo_surface_supports_mime_type;
    pub const get_font_options = __root.cairo_surface_get_font_options;
    pub const flush = __root.cairo_surface_flush;
    pub const mark_dirty = __root.cairo_surface_mark_dirty;
    pub const mark_dirty_rectangle = __root.cairo_surface_mark_dirty_rectangle;
    pub const set_device_scale = __root.cairo_surface_set_device_scale;
    pub const get_device_scale = __root.cairo_surface_get_device_scale;
    pub const set_device_offset = __root.cairo_surface_set_device_offset;
    pub const get_device_offset = __root.cairo_surface_get_device_offset;
    pub const set_fallback_resolution = __root.cairo_surface_set_fallback_resolution;
    pub const get_fallback_resolution = __root.cairo_surface_get_fallback_resolution;
    pub const copy_page = __root.cairo_surface_copy_page;
    pub const show_page = __root.cairo_surface_show_page;
    pub const has_show_text_glyphs = __root.cairo_surface_has_show_text_glyphs;
    pub const data = __root.cairo_image_surface_get_data;
    pub const format = __root.cairo_image_surface_get_format;
    pub const width = __root.cairo_image_surface_get_width;
    pub const height = __root.cairo_image_surface_get_height;
    pub const stride = __root.cairo_image_surface_get_stride;
    pub const extents = __root.cairo_recording_surface_ink_extents;
    pub const surface = __root.cairo_pattern_create_for_surface;
};
pub const cairo_surface_t = struct__cairo_surface;
pub const struct__cairo_device = opaque {
    pub const cairo_device_reference = __root.cairo_device_reference;
    pub const cairo_device_get_type = __root.cairo_device_get_type;
    pub const cairo_device_status = __root.cairo_device_status;
    pub const cairo_device_acquire = __root.cairo_device_acquire;
    pub const cairo_device_release = __root.cairo_device_release;
    pub const cairo_device_flush = __root.cairo_device_flush;
    pub const cairo_device_finish = __root.cairo_device_finish;
    pub const cairo_device_destroy = __root.cairo_device_destroy;
    pub const cairo_device_get_reference_count = __root.cairo_device_get_reference_count;
    pub const cairo_device_get_user_data = __root.cairo_device_get_user_data;
    pub const cairo_device_set_user_data = __root.cairo_device_set_user_data;
    pub const cairo_device_observer_print = __root.cairo_device_observer_print;
    pub const cairo_device_observer_elapsed = __root.cairo_device_observer_elapsed;
    pub const cairo_device_observer_paint_elapsed = __root.cairo_device_observer_paint_elapsed;
    pub const cairo_device_observer_mask_elapsed = __root.cairo_device_observer_mask_elapsed;
    pub const cairo_device_observer_fill_elapsed = __root.cairo_device_observer_fill_elapsed;
    pub const cairo_device_observer_stroke_elapsed = __root.cairo_device_observer_stroke_elapsed;
    pub const cairo_device_observer_glyphs_elapsed = __root.cairo_device_observer_glyphs_elapsed;
    pub const reference = __root.cairo_device_reference;
    pub const get_type = __root.cairo_device_get_type;
    pub const status = __root.cairo_device_status;
    pub const acquire = __root.cairo_device_acquire;
    pub const release = __root.cairo_device_release;
    pub const flush = __root.cairo_device_flush;
    pub const finish = __root.cairo_device_finish;
    pub const destroy = __root.cairo_device_destroy;
    pub const get_reference_count = __root.cairo_device_get_reference_count;
    pub const get_user_data = __root.cairo_device_get_user_data;
    pub const set_user_data = __root.cairo_device_set_user_data;
    pub const observer_print = __root.cairo_device_observer_print;
    pub const observer_elapsed = __root.cairo_device_observer_elapsed;
    pub const observer_paint_elapsed = __root.cairo_device_observer_paint_elapsed;
    pub const observer_mask_elapsed = __root.cairo_device_observer_mask_elapsed;
    pub const observer_fill_elapsed = __root.cairo_device_observer_fill_elapsed;
    pub const observer_stroke_elapsed = __root.cairo_device_observer_stroke_elapsed;
    pub const observer_glyphs_elapsed = __root.cairo_device_observer_glyphs_elapsed;
};
pub const cairo_device_t = struct__cairo_device;
pub const struct__cairo_matrix = extern struct {
    xx: f64 = 0,
    yx: f64 = 0,
    xy: f64 = 0,
    yy: f64 = 0,
    x0: f64 = 0,
    y0: f64 = 0,
    pub const cairo_matrix_init = __root.cairo_matrix_init;
    pub const cairo_matrix_init_identity = __root.cairo_matrix_init_identity;
    pub const cairo_matrix_init_translate = __root.cairo_matrix_init_translate;
    pub const cairo_matrix_init_scale = __root.cairo_matrix_init_scale;
    pub const cairo_matrix_init_rotate = __root.cairo_matrix_init_rotate;
    pub const cairo_matrix_translate = __root.cairo_matrix_translate;
    pub const cairo_matrix_scale = __root.cairo_matrix_scale;
    pub const cairo_matrix_rotate = __root.cairo_matrix_rotate;
    pub const cairo_matrix_invert = __root.cairo_matrix_invert;
    pub const cairo_matrix_multiply = __root.cairo_matrix_multiply;
    pub const cairo_matrix_transform_distance = __root.cairo_matrix_transform_distance;
    pub const cairo_matrix_transform_point = __root.cairo_matrix_transform_point;
    pub const init = __root.cairo_matrix_init;
    pub const init_identity = __root.cairo_matrix_init_identity;
    pub const init_translate = __root.cairo_matrix_init_translate;
    pub const init_scale = __root.cairo_matrix_init_scale;
    pub const init_rotate = __root.cairo_matrix_init_rotate;
    pub const translate = __root.cairo_matrix_translate;
    pub const scale = __root.cairo_matrix_scale;
    pub const rotate = __root.cairo_matrix_rotate;
    pub const invert = __root.cairo_matrix_invert;
    pub const multiply = __root.cairo_matrix_multiply;
    pub const transform_distance = __root.cairo_matrix_transform_distance;
    pub const transform_point = __root.cairo_matrix_transform_point;
};
pub const cairo_matrix_t = struct__cairo_matrix;
pub const struct__cairo_pattern = opaque {
    pub const cairo_pattern_set_dither = __root.cairo_pattern_set_dither;
    pub const cairo_pattern_get_dither = __root.cairo_pattern_get_dither;
    pub const cairo_raster_source_pattern_set_callback_data = __root.cairo_raster_source_pattern_set_callback_data;
    pub const cairo_raster_source_pattern_get_callback_data = __root.cairo_raster_source_pattern_get_callback_data;
    pub const cairo_raster_source_pattern_set_acquire = __root.cairo_raster_source_pattern_set_acquire;
    pub const cairo_raster_source_pattern_get_acquire = __root.cairo_raster_source_pattern_get_acquire;
    pub const cairo_raster_source_pattern_set_snapshot = __root.cairo_raster_source_pattern_set_snapshot;
    pub const cairo_raster_source_pattern_get_snapshot = __root.cairo_raster_source_pattern_get_snapshot;
    pub const cairo_raster_source_pattern_set_copy = __root.cairo_raster_source_pattern_set_copy;
    pub const cairo_raster_source_pattern_get_copy = __root.cairo_raster_source_pattern_get_copy;
    pub const cairo_raster_source_pattern_set_finish = __root.cairo_raster_source_pattern_set_finish;
    pub const cairo_raster_source_pattern_get_finish = __root.cairo_raster_source_pattern_get_finish;
    pub const cairo_pattern_reference = __root.cairo_pattern_reference;
    pub const cairo_pattern_destroy = __root.cairo_pattern_destroy;
    pub const cairo_pattern_get_reference_count = __root.cairo_pattern_get_reference_count;
    pub const cairo_pattern_status = __root.cairo_pattern_status;
    pub const cairo_pattern_get_user_data = __root.cairo_pattern_get_user_data;
    pub const cairo_pattern_set_user_data = __root.cairo_pattern_set_user_data;
    pub const cairo_pattern_get_type = __root.cairo_pattern_get_type;
    pub const cairo_pattern_add_color_stop_rgb = __root.cairo_pattern_add_color_stop_rgb;
    pub const cairo_pattern_add_color_stop_rgba = __root.cairo_pattern_add_color_stop_rgba;
    pub const cairo_mesh_pattern_begin_patch = __root.cairo_mesh_pattern_begin_patch;
    pub const cairo_mesh_pattern_end_patch = __root.cairo_mesh_pattern_end_patch;
    pub const cairo_mesh_pattern_curve_to = __root.cairo_mesh_pattern_curve_to;
    pub const cairo_mesh_pattern_line_to = __root.cairo_mesh_pattern_line_to;
    pub const cairo_mesh_pattern_move_to = __root.cairo_mesh_pattern_move_to;
    pub const cairo_mesh_pattern_set_control_point = __root.cairo_mesh_pattern_set_control_point;
    pub const cairo_mesh_pattern_set_corner_color_rgb = __root.cairo_mesh_pattern_set_corner_color_rgb;
    pub const cairo_mesh_pattern_set_corner_color_rgba = __root.cairo_mesh_pattern_set_corner_color_rgba;
    pub const cairo_pattern_set_matrix = __root.cairo_pattern_set_matrix;
    pub const cairo_pattern_get_matrix = __root.cairo_pattern_get_matrix;
    pub const cairo_pattern_set_extend = __root.cairo_pattern_set_extend;
    pub const cairo_pattern_get_extend = __root.cairo_pattern_get_extend;
    pub const cairo_pattern_set_filter = __root.cairo_pattern_set_filter;
    pub const cairo_pattern_get_filter = __root.cairo_pattern_get_filter;
    pub const cairo_pattern_get_rgba = __root.cairo_pattern_get_rgba;
    pub const cairo_pattern_get_surface = __root.cairo_pattern_get_surface;
    pub const cairo_pattern_get_color_stop_rgba = __root.cairo_pattern_get_color_stop_rgba;
    pub const cairo_pattern_get_color_stop_count = __root.cairo_pattern_get_color_stop_count;
    pub const cairo_pattern_get_linear_points = __root.cairo_pattern_get_linear_points;
    pub const cairo_pattern_get_radial_circles = __root.cairo_pattern_get_radial_circles;
    pub const cairo_mesh_pattern_get_patch_count = __root.cairo_mesh_pattern_get_patch_count;
    pub const cairo_mesh_pattern_get_path = __root.cairo_mesh_pattern_get_path;
    pub const cairo_mesh_pattern_get_corner_color_rgba = __root.cairo_mesh_pattern_get_corner_color_rgba;
    pub const cairo_mesh_pattern_get_control_point = __root.cairo_mesh_pattern_get_control_point;
    pub const set_dither = __root.cairo_pattern_set_dither;
    pub const get_dither = __root.cairo_pattern_get_dither;
    pub const data = __root.cairo_raster_source_pattern_set_callback_data;
    pub const acquire = __root.cairo_raster_source_pattern_set_acquire;
    pub const snapshot = __root.cairo_raster_source_pattern_set_snapshot;
    pub const copy = __root.cairo_raster_source_pattern_set_copy;
    pub const finish = __root.cairo_raster_source_pattern_set_finish;
    pub const reference = __root.cairo_pattern_reference;
    pub const destroy = __root.cairo_pattern_destroy;
    pub const get_reference_count = __root.cairo_pattern_get_reference_count;
    pub const status = __root.cairo_pattern_status;
    pub const get_user_data = __root.cairo_pattern_get_user_data;
    pub const set_user_data = __root.cairo_pattern_set_user_data;
    pub const get_type = __root.cairo_pattern_get_type;
    pub const add_color_stop_rgb = __root.cairo_pattern_add_color_stop_rgb;
    pub const add_color_stop_rgba = __root.cairo_pattern_add_color_stop_rgba;
    pub const patch = __root.cairo_mesh_pattern_begin_patch;
    pub const to = __root.cairo_mesh_pattern_curve_to;
    pub const point = __root.cairo_mesh_pattern_set_control_point;
    pub const rgb = __root.cairo_mesh_pattern_set_corner_color_rgb;
    pub const rgba = __root.cairo_mesh_pattern_set_corner_color_rgba;
    pub const set_matrix = __root.cairo_pattern_set_matrix;
    pub const get_matrix = __root.cairo_pattern_get_matrix;
    pub const set_extend = __root.cairo_pattern_set_extend;
    pub const get_extend = __root.cairo_pattern_get_extend;
    pub const set_filter = __root.cairo_pattern_set_filter;
    pub const get_filter = __root.cairo_pattern_get_filter;
    pub const get_rgba = __root.cairo_pattern_get_rgba;
    pub const get_surface = __root.cairo_pattern_get_surface;
    pub const get_color_stop_rgba = __root.cairo_pattern_get_color_stop_rgba;
    pub const get_color_stop_count = __root.cairo_pattern_get_color_stop_count;
    pub const get_linear_points = __root.cairo_pattern_get_linear_points;
    pub const get_radial_circles = __root.cairo_pattern_get_radial_circles;
    pub const count = __root.cairo_mesh_pattern_get_patch_count;
    pub const path = __root.cairo_mesh_pattern_get_path;
};
pub const cairo_pattern_t = struct__cairo_pattern;
pub const cairo_destroy_func_t = ?*const fn (data: ?*anyopaque) callconv(.c) void;
pub const struct__cairo_user_data_key = extern struct {
    unused: c_int = 0,
};
pub const cairo_user_data_key_t = struct__cairo_user_data_key;
pub const CAIRO_STATUS_SUCCESS: c_int = 0;
pub const CAIRO_STATUS_NO_MEMORY: c_int = 1;
pub const CAIRO_STATUS_INVALID_RESTORE: c_int = 2;
pub const CAIRO_STATUS_INVALID_POP_GROUP: c_int = 3;
pub const CAIRO_STATUS_NO_CURRENT_POINT: c_int = 4;
pub const CAIRO_STATUS_INVALID_MATRIX: c_int = 5;
pub const CAIRO_STATUS_INVALID_STATUS: c_int = 6;
pub const CAIRO_STATUS_NULL_POINTER: c_int = 7;
pub const CAIRO_STATUS_INVALID_STRING: c_int = 8;
pub const CAIRO_STATUS_INVALID_PATH_DATA: c_int = 9;
pub const CAIRO_STATUS_READ_ERROR: c_int = 10;
pub const CAIRO_STATUS_WRITE_ERROR: c_int = 11;
pub const CAIRO_STATUS_SURFACE_FINISHED: c_int = 12;
pub const CAIRO_STATUS_SURFACE_TYPE_MISMATCH: c_int = 13;
pub const CAIRO_STATUS_PATTERN_TYPE_MISMATCH: c_int = 14;
pub const CAIRO_STATUS_INVALID_CONTENT: c_int = 15;
pub const CAIRO_STATUS_INVALID_FORMAT: c_int = 16;
pub const CAIRO_STATUS_INVALID_VISUAL: c_int = 17;
pub const CAIRO_STATUS_FILE_NOT_FOUND: c_int = 18;
pub const CAIRO_STATUS_INVALID_DASH: c_int = 19;
pub const CAIRO_STATUS_INVALID_DSC_COMMENT: c_int = 20;
pub const CAIRO_STATUS_INVALID_INDEX: c_int = 21;
pub const CAIRO_STATUS_CLIP_NOT_REPRESENTABLE: c_int = 22;
pub const CAIRO_STATUS_TEMP_FILE_ERROR: c_int = 23;
pub const CAIRO_STATUS_INVALID_STRIDE: c_int = 24;
pub const CAIRO_STATUS_FONT_TYPE_MISMATCH: c_int = 25;
pub const CAIRO_STATUS_USER_FONT_IMMUTABLE: c_int = 26;
pub const CAIRO_STATUS_USER_FONT_ERROR: c_int = 27;
pub const CAIRO_STATUS_NEGATIVE_COUNT: c_int = 28;
pub const CAIRO_STATUS_INVALID_CLUSTERS: c_int = 29;
pub const CAIRO_STATUS_INVALID_SLANT: c_int = 30;
pub const CAIRO_STATUS_INVALID_WEIGHT: c_int = 31;
pub const CAIRO_STATUS_INVALID_SIZE: c_int = 32;
pub const CAIRO_STATUS_USER_FONT_NOT_IMPLEMENTED: c_int = 33;
pub const CAIRO_STATUS_DEVICE_TYPE_MISMATCH: c_int = 34;
pub const CAIRO_STATUS_DEVICE_ERROR: c_int = 35;
pub const CAIRO_STATUS_INVALID_MESH_CONSTRUCTION: c_int = 36;
pub const CAIRO_STATUS_DEVICE_FINISHED: c_int = 37;
pub const CAIRO_STATUS_JBIG2_GLOBAL_MISSING: c_int = 38;
pub const CAIRO_STATUS_PNG_ERROR: c_int = 39;
pub const CAIRO_STATUS_FREETYPE_ERROR: c_int = 40;
pub const CAIRO_STATUS_WIN32_GDI_ERROR: c_int = 41;
pub const CAIRO_STATUS_TAG_ERROR: c_int = 42;
pub const CAIRO_STATUS_DWRITE_ERROR: c_int = 43;
pub const CAIRO_STATUS_SVG_FONT_ERROR: c_int = 44;
pub const CAIRO_STATUS_LAST_STATUS: c_int = 45;
pub const enum__cairo_status = c_uint;
pub const cairo_status_t = enum__cairo_status;
pub const CAIRO_CONTENT_COLOR: c_int = 4096;
pub const CAIRO_CONTENT_ALPHA: c_int = 8192;
pub const CAIRO_CONTENT_COLOR_ALPHA: c_int = 12288;
pub const enum__cairo_content = c_uint;
pub const cairo_content_t = enum__cairo_content;
pub const CAIRO_FORMAT_INVALID: c_int = -1;
pub const CAIRO_FORMAT_ARGB32: c_int = 0;
pub const CAIRO_FORMAT_RGB24: c_int = 1;
pub const CAIRO_FORMAT_A8: c_int = 2;
pub const CAIRO_FORMAT_A1: c_int = 3;
pub const CAIRO_FORMAT_RGB16_565: c_int = 4;
pub const CAIRO_FORMAT_RGB30: c_int = 5;
pub const CAIRO_FORMAT_RGB96F: c_int = 6;
pub const CAIRO_FORMAT_RGBA128F: c_int = 7;
pub const enum__cairo_format = c_int;
pub const cairo_format_t = enum__cairo_format;
pub const CAIRO_DITHER_NONE: c_int = 0;
pub const CAIRO_DITHER_DEFAULT: c_int = 1;
pub const CAIRO_DITHER_FAST: c_int = 2;
pub const CAIRO_DITHER_GOOD: c_int = 3;
pub const CAIRO_DITHER_BEST: c_int = 4;
pub const enum__cairo_dither = c_uint;
pub const cairo_dither_t = enum__cairo_dither;
pub extern fn cairo_pattern_set_dither(pattern: ?*cairo_pattern_t, dither: cairo_dither_t) void;
pub extern fn cairo_pattern_get_dither(pattern: ?*cairo_pattern_t) cairo_dither_t;
pub const cairo_write_func_t = ?*const fn (closure: ?*anyopaque, data: [*c]const u8, length: c_uint) callconv(.c) cairo_status_t;
pub const cairo_read_func_t = ?*const fn (closure: ?*anyopaque, data: [*c]u8, length: c_uint) callconv(.c) cairo_status_t;
pub const struct__cairo_rectangle_int = extern struct {
    x: c_int = 0,
    y: c_int = 0,
    width: c_int = 0,
    height: c_int = 0,
    pub const cairo_region_create_rectangle = __root.cairo_region_create_rectangle;
    pub const cairo_region_create_rectangles = __root.cairo_region_create_rectangles;
    pub const rectangle = __root.cairo_region_create_rectangle;
    pub const rectangles = __root.cairo_region_create_rectangles;
};
pub const cairo_rectangle_int_t = struct__cairo_rectangle_int;
pub extern fn cairo_create(target: ?*cairo_surface_t) ?*cairo_t;
pub extern fn cairo_reference(cr: ?*cairo_t) ?*cairo_t;
pub extern fn cairo_destroy(cr: ?*cairo_t) void;
pub extern fn cairo_get_reference_count(cr: ?*cairo_t) c_uint;
pub extern fn cairo_get_user_data(cr: ?*cairo_t, key: [*c]const cairo_user_data_key_t) ?*anyopaque;
pub extern fn cairo_set_user_data(cr: ?*cairo_t, key: [*c]const cairo_user_data_key_t, user_data: ?*anyopaque, destroy: cairo_destroy_func_t) cairo_status_t;
pub extern fn cairo_save(cr: ?*cairo_t) void;
pub extern fn cairo_restore(cr: ?*cairo_t) void;
pub extern fn cairo_push_group(cr: ?*cairo_t) void;
pub extern fn cairo_push_group_with_content(cr: ?*cairo_t, content: cairo_content_t) void;
pub extern fn cairo_pop_group(cr: ?*cairo_t) ?*cairo_pattern_t;
pub extern fn cairo_pop_group_to_source(cr: ?*cairo_t) void;
pub const CAIRO_OPERATOR_CLEAR: c_int = 0;
pub const CAIRO_OPERATOR_SOURCE: c_int = 1;
pub const CAIRO_OPERATOR_OVER: c_int = 2;
pub const CAIRO_OPERATOR_IN: c_int = 3;
pub const CAIRO_OPERATOR_OUT: c_int = 4;
pub const CAIRO_OPERATOR_ATOP: c_int = 5;
pub const CAIRO_OPERATOR_DEST: c_int = 6;
pub const CAIRO_OPERATOR_DEST_OVER: c_int = 7;
pub const CAIRO_OPERATOR_DEST_IN: c_int = 8;
pub const CAIRO_OPERATOR_DEST_OUT: c_int = 9;
pub const CAIRO_OPERATOR_DEST_ATOP: c_int = 10;
pub const CAIRO_OPERATOR_XOR: c_int = 11;
pub const CAIRO_OPERATOR_ADD: c_int = 12;
pub const CAIRO_OPERATOR_SATURATE: c_int = 13;
pub const CAIRO_OPERATOR_MULTIPLY: c_int = 14;
pub const CAIRO_OPERATOR_SCREEN: c_int = 15;
pub const CAIRO_OPERATOR_OVERLAY: c_int = 16;
pub const CAIRO_OPERATOR_DARKEN: c_int = 17;
pub const CAIRO_OPERATOR_LIGHTEN: c_int = 18;
pub const CAIRO_OPERATOR_COLOR_DODGE: c_int = 19;
pub const CAIRO_OPERATOR_COLOR_BURN: c_int = 20;
pub const CAIRO_OPERATOR_HARD_LIGHT: c_int = 21;
pub const CAIRO_OPERATOR_SOFT_LIGHT: c_int = 22;
pub const CAIRO_OPERATOR_DIFFERENCE: c_int = 23;
pub const CAIRO_OPERATOR_EXCLUSION: c_int = 24;
pub const CAIRO_OPERATOR_HSL_HUE: c_int = 25;
pub const CAIRO_OPERATOR_HSL_SATURATION: c_int = 26;
pub const CAIRO_OPERATOR_HSL_COLOR: c_int = 27;
pub const CAIRO_OPERATOR_HSL_LUMINOSITY: c_int = 28;
pub const enum__cairo_operator = c_uint;
pub const cairo_operator_t = enum__cairo_operator;
pub extern fn cairo_set_operator(cr: ?*cairo_t, op: cairo_operator_t) void;
pub extern fn cairo_set_source(cr: ?*cairo_t, source: ?*cairo_pattern_t) void;
pub extern fn cairo_set_source_rgb(cr: ?*cairo_t, red: f64, green: f64, blue: f64) void;
pub extern fn cairo_set_source_rgba(cr: ?*cairo_t, red: f64, green: f64, blue: f64, alpha: f64) void;
pub extern fn cairo_set_source_surface(cr: ?*cairo_t, surface: ?*cairo_surface_t, x: f64, y: f64) void;
pub extern fn cairo_set_tolerance(cr: ?*cairo_t, tolerance: f64) void;
pub const CAIRO_ANTIALIAS_DEFAULT: c_int = 0;
pub const CAIRO_ANTIALIAS_NONE: c_int = 1;
pub const CAIRO_ANTIALIAS_GRAY: c_int = 2;
pub const CAIRO_ANTIALIAS_SUBPIXEL: c_int = 3;
pub const CAIRO_ANTIALIAS_FAST: c_int = 4;
pub const CAIRO_ANTIALIAS_GOOD: c_int = 5;
pub const CAIRO_ANTIALIAS_BEST: c_int = 6;
pub const enum__cairo_antialias = c_uint;
pub const cairo_antialias_t = enum__cairo_antialias;
pub extern fn cairo_set_antialias(cr: ?*cairo_t, antialias: cairo_antialias_t) void;
pub const CAIRO_FILL_RULE_WINDING: c_int = 0;
pub const CAIRO_FILL_RULE_EVEN_ODD: c_int = 1;
pub const enum__cairo_fill_rule = c_uint;
pub const cairo_fill_rule_t = enum__cairo_fill_rule;
pub extern fn cairo_set_fill_rule(cr: ?*cairo_t, fill_rule: cairo_fill_rule_t) void;
pub extern fn cairo_set_line_width(cr: ?*cairo_t, width: f64) void;
pub extern fn cairo_set_hairline(cr: ?*cairo_t, set_hairline: cairo_bool_t) void;
pub const CAIRO_LINE_CAP_BUTT: c_int = 0;
pub const CAIRO_LINE_CAP_ROUND: c_int = 1;
pub const CAIRO_LINE_CAP_SQUARE: c_int = 2;
pub const enum__cairo_line_cap = c_uint;
pub const cairo_line_cap_t = enum__cairo_line_cap;
pub extern fn cairo_set_line_cap(cr: ?*cairo_t, line_cap: cairo_line_cap_t) void;
pub const CAIRO_LINE_JOIN_MITER: c_int = 0;
pub const CAIRO_LINE_JOIN_ROUND: c_int = 1;
pub const CAIRO_LINE_JOIN_BEVEL: c_int = 2;
pub const enum__cairo_line_join = c_uint;
pub const cairo_line_join_t = enum__cairo_line_join;
pub extern fn cairo_set_line_join(cr: ?*cairo_t, line_join: cairo_line_join_t) void;
pub extern fn cairo_set_dash(cr: ?*cairo_t, dashes: [*c]const f64, num_dashes: c_int, offset: f64) void;
pub extern fn cairo_set_miter_limit(cr: ?*cairo_t, limit: f64) void;
pub extern fn cairo_translate(cr: ?*cairo_t, tx: f64, ty: f64) void;
pub extern fn cairo_scale(cr: ?*cairo_t, sx: f64, sy: f64) void;
pub extern fn cairo_rotate(cr: ?*cairo_t, angle: f64) void;
pub extern fn cairo_transform(cr: ?*cairo_t, matrix: [*c]const cairo_matrix_t) void;
pub extern fn cairo_set_matrix(cr: ?*cairo_t, matrix: [*c]const cairo_matrix_t) void;
pub extern fn cairo_identity_matrix(cr: ?*cairo_t) void;
pub extern fn cairo_user_to_device(cr: ?*cairo_t, x: [*c]f64, y: [*c]f64) void;
pub extern fn cairo_user_to_device_distance(cr: ?*cairo_t, dx: [*c]f64, dy: [*c]f64) void;
pub extern fn cairo_device_to_user(cr: ?*cairo_t, x: [*c]f64, y: [*c]f64) void;
pub extern fn cairo_device_to_user_distance(cr: ?*cairo_t, dx: [*c]f64, dy: [*c]f64) void;
pub extern fn cairo_new_path(cr: ?*cairo_t) void;
pub extern fn cairo_move_to(cr: ?*cairo_t, x: f64, y: f64) void;
pub extern fn cairo_new_sub_path(cr: ?*cairo_t) void;
pub extern fn cairo_line_to(cr: ?*cairo_t, x: f64, y: f64) void;
pub extern fn cairo_curve_to(cr: ?*cairo_t, x1: f64, y1: f64, x2: f64, y2: f64, x3: f64, y3: f64) void;
pub extern fn cairo_arc(cr: ?*cairo_t, xc: f64, yc: f64, radius: f64, angle1: f64, angle2: f64) void;
pub extern fn cairo_arc_negative(cr: ?*cairo_t, xc: f64, yc: f64, radius: f64, angle1: f64, angle2: f64) void;
pub extern fn cairo_rel_move_to(cr: ?*cairo_t, dx: f64, dy: f64) void;
pub extern fn cairo_rel_line_to(cr: ?*cairo_t, dx: f64, dy: f64) void;
pub extern fn cairo_rel_curve_to(cr: ?*cairo_t, dx1: f64, dy1: f64, dx2: f64, dy2: f64, dx3: f64, dy3: f64) void;
pub extern fn cairo_rectangle(cr: ?*cairo_t, x: f64, y: f64, width: f64, height: f64) void;
pub extern fn cairo_close_path(cr: ?*cairo_t) void;
pub extern fn cairo_path_extents(cr: ?*cairo_t, x1: [*c]f64, y1: [*c]f64, x2: [*c]f64, y2: [*c]f64) void;
pub extern fn cairo_paint(cr: ?*cairo_t) void;
pub extern fn cairo_paint_with_alpha(cr: ?*cairo_t, alpha: f64) void;
pub extern fn cairo_mask(cr: ?*cairo_t, pattern: ?*cairo_pattern_t) void;
pub extern fn cairo_mask_surface(cr: ?*cairo_t, surface: ?*cairo_surface_t, surface_x: f64, surface_y: f64) void;
pub extern fn cairo_stroke(cr: ?*cairo_t) void;
pub extern fn cairo_stroke_preserve(cr: ?*cairo_t) void;
pub extern fn cairo_fill(cr: ?*cairo_t) void;
pub extern fn cairo_fill_preserve(cr: ?*cairo_t) void;
pub extern fn cairo_copy_page(cr: ?*cairo_t) void;
pub extern fn cairo_show_page(cr: ?*cairo_t) void;
pub extern fn cairo_in_stroke(cr: ?*cairo_t, x: f64, y: f64) cairo_bool_t;
pub extern fn cairo_in_fill(cr: ?*cairo_t, x: f64, y: f64) cairo_bool_t;
pub extern fn cairo_in_clip(cr: ?*cairo_t, x: f64, y: f64) cairo_bool_t;
pub extern fn cairo_stroke_extents(cr: ?*cairo_t, x1: [*c]f64, y1: [*c]f64, x2: [*c]f64, y2: [*c]f64) void;
pub extern fn cairo_fill_extents(cr: ?*cairo_t, x1: [*c]f64, y1: [*c]f64, x2: [*c]f64, y2: [*c]f64) void;
pub extern fn cairo_reset_clip(cr: ?*cairo_t) void;
pub extern fn cairo_clip(cr: ?*cairo_t) void;
pub extern fn cairo_clip_preserve(cr: ?*cairo_t) void;
pub extern fn cairo_clip_extents(cr: ?*cairo_t, x1: [*c]f64, y1: [*c]f64, x2: [*c]f64, y2: [*c]f64) void;
pub const struct__cairo_rectangle = extern struct {
    x: f64 = 0,
    y: f64 = 0,
    width: f64 = 0,
    height: f64 = 0,
};
pub const cairo_rectangle_t = struct__cairo_rectangle;
pub const struct__cairo_rectangle_list = extern struct {
    status: cairo_status_t = @import("std").mem.zeroes(cairo_status_t),
    rectangles: [*c]cairo_rectangle_t = null,
    num_rectangles: c_int = 0,
    pub const cairo_rectangle_list_destroy = __root.cairo_rectangle_list_destroy;
    pub const destroy = __root.cairo_rectangle_list_destroy;
};
pub const cairo_rectangle_list_t = struct__cairo_rectangle_list;
pub extern fn cairo_copy_clip_rectangle_list(cr: ?*cairo_t) [*c]cairo_rectangle_list_t;
pub extern fn cairo_rectangle_list_destroy(rectangle_list: [*c]cairo_rectangle_list_t) void;
pub extern fn cairo_tag_begin(cr: ?*cairo_t, tag_name: [*c]const u8, attributes: [*c]const u8) void;
pub extern fn cairo_tag_end(cr: ?*cairo_t, tag_name: [*c]const u8) void;
pub const struct__cairo_scaled_font = opaque {
    pub const cairo_scaled_font_reference = __root.cairo_scaled_font_reference;
    pub const cairo_scaled_font_destroy = __root.cairo_scaled_font_destroy;
    pub const cairo_scaled_font_get_reference_count = __root.cairo_scaled_font_get_reference_count;
    pub const cairo_scaled_font_status = __root.cairo_scaled_font_status;
    pub const cairo_scaled_font_get_type = __root.cairo_scaled_font_get_type;
    pub const cairo_scaled_font_get_user_data = __root.cairo_scaled_font_get_user_data;
    pub const cairo_scaled_font_set_user_data = __root.cairo_scaled_font_set_user_data;
    pub const cairo_scaled_font_extents = __root.cairo_scaled_font_extents;
    pub const cairo_scaled_font_text_extents = __root.cairo_scaled_font_text_extents;
    pub const cairo_scaled_font_glyph_extents = __root.cairo_scaled_font_glyph_extents;
    pub const cairo_scaled_font_text_to_glyphs = __root.cairo_scaled_font_text_to_glyphs;
    pub const cairo_scaled_font_get_font_face = __root.cairo_scaled_font_get_font_face;
    pub const cairo_scaled_font_get_font_matrix = __root.cairo_scaled_font_get_font_matrix;
    pub const cairo_scaled_font_get_ctm = __root.cairo_scaled_font_get_ctm;
    pub const cairo_scaled_font_get_scale_matrix = __root.cairo_scaled_font_get_scale_matrix;
    pub const cairo_scaled_font_get_font_options = __root.cairo_scaled_font_get_font_options;
    pub const cairo_user_scaled_font_get_foreground_marker = __root.cairo_user_scaled_font_get_foreground_marker;
    pub const cairo_user_scaled_font_get_foreground_source = __root.cairo_user_scaled_font_get_foreground_source;
    pub const reference = __root.cairo_scaled_font_reference;
    pub const destroy = __root.cairo_scaled_font_destroy;
    pub const get_reference_count = __root.cairo_scaled_font_get_reference_count;
    pub const status = __root.cairo_scaled_font_status;
    pub const get_type = __root.cairo_scaled_font_get_type;
    pub const get_user_data = __root.cairo_scaled_font_get_user_data;
    pub const set_user_data = __root.cairo_scaled_font_set_user_data;
    pub const extents = __root.cairo_scaled_font_extents;
    pub const text_extents = __root.cairo_scaled_font_text_extents;
    pub const glyph_extents = __root.cairo_scaled_font_glyph_extents;
    pub const text_to_glyphs = __root.cairo_scaled_font_text_to_glyphs;
    pub const get_font_face = __root.cairo_scaled_font_get_font_face;
    pub const get_font_matrix = __root.cairo_scaled_font_get_font_matrix;
    pub const get_ctm = __root.cairo_scaled_font_get_ctm;
    pub const get_scale_matrix = __root.cairo_scaled_font_get_scale_matrix;
    pub const get_font_options = __root.cairo_scaled_font_get_font_options;
    pub const marker = __root.cairo_user_scaled_font_get_foreground_marker;
    pub const source = __root.cairo_user_scaled_font_get_foreground_source;
};
pub const cairo_scaled_font_t = struct__cairo_scaled_font;
pub const struct__cairo_font_face = opaque {
    pub const cairo_font_face_reference = __root.cairo_font_face_reference;
    pub const cairo_font_face_destroy = __root.cairo_font_face_destroy;
    pub const cairo_font_face_get_reference_count = __root.cairo_font_face_get_reference_count;
    pub const cairo_font_face_status = __root.cairo_font_face_status;
    pub const cairo_font_face_get_type = __root.cairo_font_face_get_type;
    pub const cairo_font_face_get_user_data = __root.cairo_font_face_get_user_data;
    pub const cairo_font_face_set_user_data = __root.cairo_font_face_set_user_data;
    pub const cairo_scaled_font_create = __root.cairo_scaled_font_create;
    pub const cairo_toy_font_face_get_family = __root.cairo_toy_font_face_get_family;
    pub const cairo_toy_font_face_get_slant = __root.cairo_toy_font_face_get_slant;
    pub const cairo_toy_font_face_get_weight = __root.cairo_toy_font_face_get_weight;
    pub const cairo_user_font_face_set_init_func = __root.cairo_user_font_face_set_init_func;
    pub const cairo_user_font_face_set_render_glyph_func = __root.cairo_user_font_face_set_render_glyph_func;
    pub const cairo_user_font_face_set_render_color_glyph_func = __root.cairo_user_font_face_set_render_color_glyph_func;
    pub const cairo_user_font_face_set_text_to_glyphs_func = __root.cairo_user_font_face_set_text_to_glyphs_func;
    pub const cairo_user_font_face_set_unicode_to_glyph_func = __root.cairo_user_font_face_set_unicode_to_glyph_func;
    pub const cairo_user_font_face_get_init_func = __root.cairo_user_font_face_get_init_func;
    pub const cairo_user_font_face_get_render_glyph_func = __root.cairo_user_font_face_get_render_glyph_func;
    pub const cairo_user_font_face_get_render_color_glyph_func = __root.cairo_user_font_face_get_render_color_glyph_func;
    pub const cairo_user_font_face_get_text_to_glyphs_func = __root.cairo_user_font_face_get_text_to_glyphs_func;
    pub const cairo_user_font_face_get_unicode_to_glyph_func = __root.cairo_user_font_face_get_unicode_to_glyph_func;
    pub const reference = __root.cairo_font_face_reference;
    pub const destroy = __root.cairo_font_face_destroy;
    pub const get_reference_count = __root.cairo_font_face_get_reference_count;
    pub const status = __root.cairo_font_face_status;
    pub const get_type = __root.cairo_font_face_get_type;
    pub const get_user_data = __root.cairo_font_face_get_user_data;
    pub const set_user_data = __root.cairo_font_face_set_user_data;
    pub const create = __root.cairo_scaled_font_create;
    pub const family = __root.cairo_toy_font_face_get_family;
    pub const slant = __root.cairo_toy_font_face_get_slant;
    pub const weight = __root.cairo_toy_font_face_get_weight;
    pub const func = __root.cairo_user_font_face_set_init_func;
};
pub const cairo_font_face_t = struct__cairo_font_face;
pub const cairo_glyph_t = extern struct {
    index: c_ulong = 0,
    x: f64 = 0,
    y: f64 = 0,
    pub const cairo_glyph_free = __root.cairo_glyph_free;
};
pub extern fn cairo_glyph_allocate(num_glyphs: c_int) [*c]cairo_glyph_t;
pub extern fn cairo_glyph_free(glyphs: [*c]cairo_glyph_t) void;
pub const cairo_text_cluster_t = extern struct {
    num_bytes: c_int = 0,
    num_glyphs: c_int = 0,
    pub const cairo_text_cluster_free = __root.cairo_text_cluster_free;
};
pub extern fn cairo_text_cluster_allocate(num_clusters: c_int) [*c]cairo_text_cluster_t;
pub extern fn cairo_text_cluster_free(clusters: [*c]cairo_text_cluster_t) void;
pub const CAIRO_TEXT_CLUSTER_FLAG_BACKWARD: c_int = 1;
pub const enum__cairo_text_cluster_flags = c_uint;
pub const cairo_text_cluster_flags_t = enum__cairo_text_cluster_flags;
pub const cairo_text_extents_t = extern struct {
    x_bearing: f64 = 0,
    y_bearing: f64 = 0,
    width: f64 = 0,
    height: f64 = 0,
    x_advance: f64 = 0,
    y_advance: f64 = 0,
};
pub const cairo_font_extents_t = extern struct {
    ascent: f64 = 0,
    descent: f64 = 0,
    height: f64 = 0,
    max_x_advance: f64 = 0,
    max_y_advance: f64 = 0,
};
pub const CAIRO_FONT_SLANT_NORMAL: c_int = 0;
pub const CAIRO_FONT_SLANT_ITALIC: c_int = 1;
pub const CAIRO_FONT_SLANT_OBLIQUE: c_int = 2;
pub const enum__cairo_font_slant = c_uint;
pub const cairo_font_slant_t = enum__cairo_font_slant;
pub const CAIRO_FONT_WEIGHT_NORMAL: c_int = 0;
pub const CAIRO_FONT_WEIGHT_BOLD: c_int = 1;
pub const enum__cairo_font_weight = c_uint;
pub const cairo_font_weight_t = enum__cairo_font_weight;
pub const CAIRO_SUBPIXEL_ORDER_DEFAULT: c_int = 0;
pub const CAIRO_SUBPIXEL_ORDER_RGB: c_int = 1;
pub const CAIRO_SUBPIXEL_ORDER_BGR: c_int = 2;
pub const CAIRO_SUBPIXEL_ORDER_VRGB: c_int = 3;
pub const CAIRO_SUBPIXEL_ORDER_VBGR: c_int = 4;
pub const enum__cairo_subpixel_order = c_uint;
pub const cairo_subpixel_order_t = enum__cairo_subpixel_order;
pub const CAIRO_HINT_STYLE_DEFAULT: c_int = 0;
pub const CAIRO_HINT_STYLE_NONE: c_int = 1;
pub const CAIRO_HINT_STYLE_SLIGHT: c_int = 2;
pub const CAIRO_HINT_STYLE_MEDIUM: c_int = 3;
pub const CAIRO_HINT_STYLE_FULL: c_int = 4;
pub const enum__cairo_hint_style = c_uint;
pub const cairo_hint_style_t = enum__cairo_hint_style;
pub const CAIRO_HINT_METRICS_DEFAULT: c_int = 0;
pub const CAIRO_HINT_METRICS_OFF: c_int = 1;
pub const CAIRO_HINT_METRICS_ON: c_int = 2;
pub const enum__cairo_hint_metrics = c_uint;
pub const cairo_hint_metrics_t = enum__cairo_hint_metrics;
pub const CAIRO_COLOR_MODE_DEFAULT: c_int = 0;
pub const CAIRO_COLOR_MODE_NO_COLOR: c_int = 1;
pub const CAIRO_COLOR_MODE_COLOR: c_int = 2;
pub const enum__cairo_color_mode = c_uint;
pub const cairo_color_mode_t = enum__cairo_color_mode;
pub const struct__cairo_font_options = opaque {
    pub const cairo_font_options_copy = __root.cairo_font_options_copy;
    pub const cairo_font_options_destroy = __root.cairo_font_options_destroy;
    pub const cairo_font_options_status = __root.cairo_font_options_status;
    pub const cairo_font_options_merge = __root.cairo_font_options_merge;
    pub const cairo_font_options_equal = __root.cairo_font_options_equal;
    pub const cairo_font_options_hash = __root.cairo_font_options_hash;
    pub const cairo_font_options_set_antialias = __root.cairo_font_options_set_antialias;
    pub const cairo_font_options_get_antialias = __root.cairo_font_options_get_antialias;
    pub const cairo_font_options_set_subpixel_order = __root.cairo_font_options_set_subpixel_order;
    pub const cairo_font_options_get_subpixel_order = __root.cairo_font_options_get_subpixel_order;
    pub const cairo_font_options_set_hint_style = __root.cairo_font_options_set_hint_style;
    pub const cairo_font_options_get_hint_style = __root.cairo_font_options_get_hint_style;
    pub const cairo_font_options_set_hint_metrics = __root.cairo_font_options_set_hint_metrics;
    pub const cairo_font_options_get_hint_metrics = __root.cairo_font_options_get_hint_metrics;
    pub const cairo_font_options_get_variations = __root.cairo_font_options_get_variations;
    pub const cairo_font_options_set_variations = __root.cairo_font_options_set_variations;
    pub const cairo_font_options_set_color_mode = __root.cairo_font_options_set_color_mode;
    pub const cairo_font_options_get_color_mode = __root.cairo_font_options_get_color_mode;
    pub const cairo_font_options_get_color_palette = __root.cairo_font_options_get_color_palette;
    pub const cairo_font_options_set_color_palette = __root.cairo_font_options_set_color_palette;
    pub const cairo_font_options_set_custom_palette_color = __root.cairo_font_options_set_custom_palette_color;
    pub const cairo_font_options_get_custom_palette_color = __root.cairo_font_options_get_custom_palette_color;
    pub const copy = __root.cairo_font_options_copy;
    pub const destroy = __root.cairo_font_options_destroy;
    pub const status = __root.cairo_font_options_status;
    pub const merge = __root.cairo_font_options_merge;
    pub const equal = __root.cairo_font_options_equal;
    pub const hash = __root.cairo_font_options_hash;
    pub const set_antialias = __root.cairo_font_options_set_antialias;
    pub const get_antialias = __root.cairo_font_options_get_antialias;
    pub const set_subpixel_order = __root.cairo_font_options_set_subpixel_order;
    pub const get_subpixel_order = __root.cairo_font_options_get_subpixel_order;
    pub const set_hint_style = __root.cairo_font_options_set_hint_style;
    pub const get_hint_style = __root.cairo_font_options_get_hint_style;
    pub const set_hint_metrics = __root.cairo_font_options_set_hint_metrics;
    pub const get_hint_metrics = __root.cairo_font_options_get_hint_metrics;
    pub const get_variations = __root.cairo_font_options_get_variations;
    pub const set_variations = __root.cairo_font_options_set_variations;
    pub const set_color_mode = __root.cairo_font_options_set_color_mode;
    pub const get_color_mode = __root.cairo_font_options_get_color_mode;
    pub const get_color_palette = __root.cairo_font_options_get_color_palette;
    pub const set_color_palette = __root.cairo_font_options_set_color_palette;
    pub const set_custom_palette_color = __root.cairo_font_options_set_custom_palette_color;
    pub const get_custom_palette_color = __root.cairo_font_options_get_custom_palette_color;
};
pub const cairo_font_options_t = struct__cairo_font_options;
pub extern fn cairo_font_options_create() ?*cairo_font_options_t;
pub extern fn cairo_font_options_copy(original: ?*const cairo_font_options_t) ?*cairo_font_options_t;
pub extern fn cairo_font_options_destroy(options: ?*cairo_font_options_t) void;
pub extern fn cairo_font_options_status(options: ?*cairo_font_options_t) cairo_status_t;
pub extern fn cairo_font_options_merge(options: ?*cairo_font_options_t, other: ?*const cairo_font_options_t) void;
pub extern fn cairo_font_options_equal(options: ?*const cairo_font_options_t, other: ?*const cairo_font_options_t) cairo_bool_t;
pub extern fn cairo_font_options_hash(options: ?*const cairo_font_options_t) c_ulong;
pub extern fn cairo_font_options_set_antialias(options: ?*cairo_font_options_t, antialias: cairo_antialias_t) void;
pub extern fn cairo_font_options_get_antialias(options: ?*const cairo_font_options_t) cairo_antialias_t;
pub extern fn cairo_font_options_set_subpixel_order(options: ?*cairo_font_options_t, subpixel_order: cairo_subpixel_order_t) void;
pub extern fn cairo_font_options_get_subpixel_order(options: ?*const cairo_font_options_t) cairo_subpixel_order_t;
pub extern fn cairo_font_options_set_hint_style(options: ?*cairo_font_options_t, hint_style: cairo_hint_style_t) void;
pub extern fn cairo_font_options_get_hint_style(options: ?*const cairo_font_options_t) cairo_hint_style_t;
pub extern fn cairo_font_options_set_hint_metrics(options: ?*cairo_font_options_t, hint_metrics: cairo_hint_metrics_t) void;
pub extern fn cairo_font_options_get_hint_metrics(options: ?*const cairo_font_options_t) cairo_hint_metrics_t;
pub extern fn cairo_font_options_get_variations(options: ?*cairo_font_options_t) [*c]const u8;
pub extern fn cairo_font_options_set_variations(options: ?*cairo_font_options_t, variations: [*c]const u8) void;
pub extern fn cairo_font_options_set_color_mode(options: ?*cairo_font_options_t, color_mode: cairo_color_mode_t) void;
pub extern fn cairo_font_options_get_color_mode(options: ?*const cairo_font_options_t) cairo_color_mode_t;
pub extern fn cairo_font_options_get_color_palette(options: ?*const cairo_font_options_t) c_uint;
pub extern fn cairo_font_options_set_color_palette(options: ?*cairo_font_options_t, palette_index: c_uint) void;
pub extern fn cairo_font_options_set_custom_palette_color(options: ?*cairo_font_options_t, index: c_uint, red: f64, green: f64, blue: f64, alpha: f64) void;
pub extern fn cairo_font_options_get_custom_palette_color(options: ?*cairo_font_options_t, index: c_uint, red: [*c]f64, green: [*c]f64, blue: [*c]f64, alpha: [*c]f64) cairo_status_t;
pub extern fn cairo_select_font_face(cr: ?*cairo_t, family: [*c]const u8, slant: cairo_font_slant_t, weight: cairo_font_weight_t) void;
pub extern fn cairo_set_font_size(cr: ?*cairo_t, size: f64) void;
pub extern fn cairo_set_font_matrix(cr: ?*cairo_t, matrix: [*c]const cairo_matrix_t) void;
pub extern fn cairo_get_font_matrix(cr: ?*cairo_t, matrix: [*c]cairo_matrix_t) void;
pub extern fn cairo_set_font_options(cr: ?*cairo_t, options: ?*const cairo_font_options_t) void;
pub extern fn cairo_get_font_options(cr: ?*cairo_t, options: ?*cairo_font_options_t) void;
pub extern fn cairo_set_font_face(cr: ?*cairo_t, font_face: ?*cairo_font_face_t) void;
pub extern fn cairo_get_font_face(cr: ?*cairo_t) ?*cairo_font_face_t;
pub extern fn cairo_set_scaled_font(cr: ?*cairo_t, scaled_font: ?*const cairo_scaled_font_t) void;
pub extern fn cairo_get_scaled_font(cr: ?*cairo_t) ?*cairo_scaled_font_t;
pub extern fn cairo_show_text(cr: ?*cairo_t, utf8: [*c]const u8) void;
pub extern fn cairo_show_glyphs(cr: ?*cairo_t, glyphs: [*c]const cairo_glyph_t, num_glyphs: c_int) void;
pub extern fn cairo_show_text_glyphs(cr: ?*cairo_t, utf8: [*c]const u8, utf8_len: c_int, glyphs: [*c]const cairo_glyph_t, num_glyphs: c_int, clusters: [*c]const cairo_text_cluster_t, num_clusters: c_int, cluster_flags: cairo_text_cluster_flags_t) void;
pub extern fn cairo_text_path(cr: ?*cairo_t, utf8: [*c]const u8) void;
pub extern fn cairo_glyph_path(cr: ?*cairo_t, glyphs: [*c]const cairo_glyph_t, num_glyphs: c_int) void;
pub extern fn cairo_text_extents(cr: ?*cairo_t, utf8: [*c]const u8, extents: [*c]cairo_text_extents_t) void;
pub extern fn cairo_glyph_extents(cr: ?*cairo_t, glyphs: [*c]const cairo_glyph_t, num_glyphs: c_int, extents: [*c]cairo_text_extents_t) void;
pub extern fn cairo_font_extents(cr: ?*cairo_t, extents: [*c]cairo_font_extents_t) void;
pub extern fn cairo_font_face_reference(font_face: ?*cairo_font_face_t) ?*cairo_font_face_t;
pub extern fn cairo_font_face_destroy(font_face: ?*cairo_font_face_t) void;
pub extern fn cairo_font_face_get_reference_count(font_face: ?*cairo_font_face_t) c_uint;
pub extern fn cairo_font_face_status(font_face: ?*cairo_font_face_t) cairo_status_t;
pub const CAIRO_FONT_TYPE_TOY: c_int = 0;
pub const CAIRO_FONT_TYPE_FT: c_int = 1;
pub const CAIRO_FONT_TYPE_WIN32: c_int = 2;
pub const CAIRO_FONT_TYPE_QUARTZ: c_int = 3;
pub const CAIRO_FONT_TYPE_USER: c_int = 4;
pub const CAIRO_FONT_TYPE_DWRITE: c_int = 5;
pub const enum__cairo_font_type = c_uint;
pub const cairo_font_type_t = enum__cairo_font_type;
pub extern fn cairo_font_face_get_type(font_face: ?*cairo_font_face_t) cairo_font_type_t;
pub extern fn cairo_font_face_get_user_data(font_face: ?*cairo_font_face_t, key: [*c]const cairo_user_data_key_t) ?*anyopaque;
pub extern fn cairo_font_face_set_user_data(font_face: ?*cairo_font_face_t, key: [*c]const cairo_user_data_key_t, user_data: ?*anyopaque, destroy: cairo_destroy_func_t) cairo_status_t;
pub extern fn cairo_scaled_font_create(font_face: ?*cairo_font_face_t, font_matrix: [*c]const cairo_matrix_t, ctm: [*c]const cairo_matrix_t, options: ?*const cairo_font_options_t) ?*cairo_scaled_font_t;
pub extern fn cairo_scaled_font_reference(scaled_font: ?*cairo_scaled_font_t) ?*cairo_scaled_font_t;
pub extern fn cairo_scaled_font_destroy(scaled_font: ?*cairo_scaled_font_t) void;
pub extern fn cairo_scaled_font_get_reference_count(scaled_font: ?*cairo_scaled_font_t) c_uint;
pub extern fn cairo_scaled_font_status(scaled_font: ?*cairo_scaled_font_t) cairo_status_t;
pub extern fn cairo_scaled_font_get_type(scaled_font: ?*cairo_scaled_font_t) cairo_font_type_t;
pub extern fn cairo_scaled_font_get_user_data(scaled_font: ?*cairo_scaled_font_t, key: [*c]const cairo_user_data_key_t) ?*anyopaque;
pub extern fn cairo_scaled_font_set_user_data(scaled_font: ?*cairo_scaled_font_t, key: [*c]const cairo_user_data_key_t, user_data: ?*anyopaque, destroy: cairo_destroy_func_t) cairo_status_t;
pub extern fn cairo_scaled_font_extents(scaled_font: ?*cairo_scaled_font_t, extents: [*c]cairo_font_extents_t) void;
pub extern fn cairo_scaled_font_text_extents(scaled_font: ?*cairo_scaled_font_t, utf8: [*c]const u8, extents: [*c]cairo_text_extents_t) void;
pub extern fn cairo_scaled_font_glyph_extents(scaled_font: ?*cairo_scaled_font_t, glyphs: [*c]const cairo_glyph_t, num_glyphs: c_int, extents: [*c]cairo_text_extents_t) void;
pub extern fn cairo_scaled_font_text_to_glyphs(scaled_font: ?*cairo_scaled_font_t, x: f64, y: f64, utf8: [*c]const u8, utf8_len: c_int, glyphs: [*c][*c]cairo_glyph_t, num_glyphs: [*c]c_int, clusters: [*c][*c]cairo_text_cluster_t, num_clusters: [*c]c_int, cluster_flags: [*c]cairo_text_cluster_flags_t) cairo_status_t;
pub extern fn cairo_scaled_font_get_font_face(scaled_font: ?*cairo_scaled_font_t) ?*cairo_font_face_t;
pub extern fn cairo_scaled_font_get_font_matrix(scaled_font: ?*cairo_scaled_font_t, font_matrix: [*c]cairo_matrix_t) void;
pub extern fn cairo_scaled_font_get_ctm(scaled_font: ?*cairo_scaled_font_t, ctm: [*c]cairo_matrix_t) void;
pub extern fn cairo_scaled_font_get_scale_matrix(scaled_font: ?*cairo_scaled_font_t, scale_matrix: [*c]cairo_matrix_t) void;
pub extern fn cairo_scaled_font_get_font_options(scaled_font: ?*cairo_scaled_font_t, options: ?*cairo_font_options_t) void;
pub extern fn cairo_toy_font_face_create(family: [*c]const u8, slant: cairo_font_slant_t, weight: cairo_font_weight_t) ?*cairo_font_face_t;
pub extern fn cairo_toy_font_face_get_family(font_face: ?*cairo_font_face_t) [*c]const u8;
pub extern fn cairo_toy_font_face_get_slant(font_face: ?*cairo_font_face_t) cairo_font_slant_t;
pub extern fn cairo_toy_font_face_get_weight(font_face: ?*cairo_font_face_t) cairo_font_weight_t;
pub extern fn cairo_user_font_face_create() ?*cairo_font_face_t;
pub const cairo_user_scaled_font_init_func_t = ?*const fn (scaled_font: ?*cairo_scaled_font_t, cr: ?*cairo_t, extents: [*c]cairo_font_extents_t) callconv(.c) cairo_status_t;
pub const cairo_user_scaled_font_render_glyph_func_t = ?*const fn (scaled_font: ?*cairo_scaled_font_t, glyph: c_ulong, cr: ?*cairo_t, extents: [*c]cairo_text_extents_t) callconv(.c) cairo_status_t;
pub const cairo_user_scaled_font_text_to_glyphs_func_t = ?*const fn (scaled_font: ?*cairo_scaled_font_t, utf8: [*c]const u8, utf8_len: c_int, glyphs: [*c][*c]cairo_glyph_t, num_glyphs: [*c]c_int, clusters: [*c][*c]cairo_text_cluster_t, num_clusters: [*c]c_int, cluster_flags: [*c]cairo_text_cluster_flags_t) callconv(.c) cairo_status_t;
pub const cairo_user_scaled_font_unicode_to_glyph_func_t = ?*const fn (scaled_font: ?*cairo_scaled_font_t, unicode: c_ulong, glyph_index: [*c]c_ulong) callconv(.c) cairo_status_t;
pub extern fn cairo_user_font_face_set_init_func(font_face: ?*cairo_font_face_t, init_func: cairo_user_scaled_font_init_func_t) void;
pub extern fn cairo_user_font_face_set_render_glyph_func(font_face: ?*cairo_font_face_t, render_glyph_func: cairo_user_scaled_font_render_glyph_func_t) void;
pub extern fn cairo_user_font_face_set_render_color_glyph_func(font_face: ?*cairo_font_face_t, render_glyph_func: cairo_user_scaled_font_render_glyph_func_t) void;
pub extern fn cairo_user_font_face_set_text_to_glyphs_func(font_face: ?*cairo_font_face_t, text_to_glyphs_func: cairo_user_scaled_font_text_to_glyphs_func_t) void;
pub extern fn cairo_user_font_face_set_unicode_to_glyph_func(font_face: ?*cairo_font_face_t, unicode_to_glyph_func: cairo_user_scaled_font_unicode_to_glyph_func_t) void;
pub extern fn cairo_user_font_face_get_init_func(font_face: ?*cairo_font_face_t) cairo_user_scaled_font_init_func_t;
pub extern fn cairo_user_font_face_get_render_glyph_func(font_face: ?*cairo_font_face_t) cairo_user_scaled_font_render_glyph_func_t;
pub extern fn cairo_user_font_face_get_render_color_glyph_func(font_face: ?*cairo_font_face_t) cairo_user_scaled_font_render_glyph_func_t;
pub extern fn cairo_user_font_face_get_text_to_glyphs_func(font_face: ?*cairo_font_face_t) cairo_user_scaled_font_text_to_glyphs_func_t;
pub extern fn cairo_user_font_face_get_unicode_to_glyph_func(font_face: ?*cairo_font_face_t) cairo_user_scaled_font_unicode_to_glyph_func_t;
pub extern fn cairo_user_scaled_font_get_foreground_marker(scaled_font: ?*cairo_scaled_font_t) ?*cairo_pattern_t;
pub extern fn cairo_user_scaled_font_get_foreground_source(scaled_font: ?*cairo_scaled_font_t) ?*cairo_pattern_t;
pub extern fn cairo_get_operator(cr: ?*cairo_t) cairo_operator_t;
pub extern fn cairo_get_source(cr: ?*cairo_t) ?*cairo_pattern_t;
pub extern fn cairo_get_tolerance(cr: ?*cairo_t) f64;
pub extern fn cairo_get_antialias(cr: ?*cairo_t) cairo_antialias_t;
pub extern fn cairo_has_current_point(cr: ?*cairo_t) cairo_bool_t;
pub extern fn cairo_get_current_point(cr: ?*cairo_t, x: [*c]f64, y: [*c]f64) void;
pub extern fn cairo_get_fill_rule(cr: ?*cairo_t) cairo_fill_rule_t;
pub extern fn cairo_get_line_width(cr: ?*cairo_t) f64;
pub extern fn cairo_get_hairline(cr: ?*cairo_t) cairo_bool_t;
pub extern fn cairo_get_line_cap(cr: ?*cairo_t) cairo_line_cap_t;
pub extern fn cairo_get_line_join(cr: ?*cairo_t) cairo_line_join_t;
pub extern fn cairo_get_miter_limit(cr: ?*cairo_t) f64;
pub extern fn cairo_get_dash_count(cr: ?*cairo_t) c_int;
pub extern fn cairo_get_dash(cr: ?*cairo_t, dashes: [*c]f64, offset: [*c]f64) void;
pub extern fn cairo_get_matrix(cr: ?*cairo_t, matrix: [*c]cairo_matrix_t) void;
pub extern fn cairo_get_target(cr: ?*cairo_t) ?*cairo_surface_t;
pub extern fn cairo_get_group_target(cr: ?*cairo_t) ?*cairo_surface_t;
pub const CAIRO_PATH_MOVE_TO: c_int = 0;
pub const CAIRO_PATH_LINE_TO: c_int = 1;
pub const CAIRO_PATH_CURVE_TO: c_int = 2;
pub const CAIRO_PATH_CLOSE_PATH: c_int = 3;
pub const enum__cairo_path_data_type = c_uint;
pub const cairo_path_data_type_t = enum__cairo_path_data_type;
const struct_unnamed_5 = extern struct {
    type: cairo_path_data_type_t = @import("std").mem.zeroes(cairo_path_data_type_t),
    length: c_int = 0,
};
const struct_unnamed_6 = extern struct {
    x: f64 = 0,
    y: f64 = 0,
};
pub const union__cairo_path_data_t = extern union {
    header: struct_unnamed_5,
    point: struct_unnamed_6,
};
pub const cairo_path_data_t = union__cairo_path_data_t;
pub const struct_cairo_path = extern struct {
    status: cairo_status_t = @import("std").mem.zeroes(cairo_status_t),
    data: [*c]cairo_path_data_t = null,
    num_data: c_int = 0,
    pub const cairo_path_destroy = __root.cairo_path_destroy;
    pub const destroy = __root.cairo_path_destroy;
};
pub const cairo_path_t = struct_cairo_path;
pub extern fn cairo_copy_path(cr: ?*cairo_t) [*c]cairo_path_t;
pub extern fn cairo_copy_path_flat(cr: ?*cairo_t) [*c]cairo_path_t;
pub extern fn cairo_append_path(cr: ?*cairo_t, path: [*c]const cairo_path_t) void;
pub extern fn cairo_path_destroy(path: [*c]cairo_path_t) void;
pub extern fn cairo_status(cr: ?*cairo_t) cairo_status_t;
pub extern fn cairo_status_to_string(status: cairo_status_t) [*c]const u8;
pub extern fn cairo_device_reference(device: ?*cairo_device_t) ?*cairo_device_t;
pub const CAIRO_DEVICE_TYPE_DRM: c_int = 0;
pub const CAIRO_DEVICE_TYPE_GL: c_int = 1;
pub const CAIRO_DEVICE_TYPE_SCRIPT: c_int = 2;
pub const CAIRO_DEVICE_TYPE_XCB: c_int = 3;
pub const CAIRO_DEVICE_TYPE_XLIB: c_int = 4;
pub const CAIRO_DEVICE_TYPE_XML: c_int = 5;
pub const CAIRO_DEVICE_TYPE_COGL: c_int = 6;
pub const CAIRO_DEVICE_TYPE_WIN32: c_int = 7;
pub const CAIRO_DEVICE_TYPE_INVALID: c_int = -1;
pub const enum__cairo_device_type = c_int;
pub const cairo_device_type_t = enum__cairo_device_type;
pub extern fn cairo_device_get_type(device: ?*cairo_device_t) cairo_device_type_t;
pub extern fn cairo_device_status(device: ?*cairo_device_t) cairo_status_t;
pub extern fn cairo_device_acquire(device: ?*cairo_device_t) cairo_status_t;
pub extern fn cairo_device_release(device: ?*cairo_device_t) void;
pub extern fn cairo_device_flush(device: ?*cairo_device_t) void;
pub extern fn cairo_device_finish(device: ?*cairo_device_t) void;
pub extern fn cairo_device_destroy(device: ?*cairo_device_t) void;
pub extern fn cairo_device_get_reference_count(device: ?*cairo_device_t) c_uint;
pub extern fn cairo_device_get_user_data(device: ?*cairo_device_t, key: [*c]const cairo_user_data_key_t) ?*anyopaque;
pub extern fn cairo_device_set_user_data(device: ?*cairo_device_t, key: [*c]const cairo_user_data_key_t, user_data: ?*anyopaque, destroy: cairo_destroy_func_t) cairo_status_t;
pub extern fn cairo_surface_create_similar(other: ?*cairo_surface_t, content: cairo_content_t, width: c_int, height: c_int) ?*cairo_surface_t;
pub extern fn cairo_surface_create_similar_image(other: ?*cairo_surface_t, format: cairo_format_t, width: c_int, height: c_int) ?*cairo_surface_t;
pub extern fn cairo_surface_map_to_image(surface: ?*cairo_surface_t, extents: [*c]const cairo_rectangle_int_t) ?*cairo_surface_t;
pub extern fn cairo_surface_unmap_image(surface: ?*cairo_surface_t, image: ?*cairo_surface_t) void;
pub extern fn cairo_surface_create_for_rectangle(target: ?*cairo_surface_t, x: f64, y: f64, width: f64, height: f64) ?*cairo_surface_t;
pub const CAIRO_SURFACE_OBSERVER_NORMAL: c_int = 0;
pub const CAIRO_SURFACE_OBSERVER_RECORD_OPERATIONS: c_int = 1;
pub const cairo_surface_observer_mode_t = c_uint;
pub extern fn cairo_surface_create_observer(target: ?*cairo_surface_t, mode: cairo_surface_observer_mode_t) ?*cairo_surface_t;
pub const cairo_surface_observer_callback_t = ?*const fn (observer: ?*cairo_surface_t, target: ?*cairo_surface_t, data: ?*anyopaque) callconv(.c) void;
pub extern fn cairo_surface_observer_add_paint_callback(abstract_surface: ?*cairo_surface_t, func: cairo_surface_observer_callback_t, data: ?*anyopaque) cairo_status_t;
pub extern fn cairo_surface_observer_add_mask_callback(abstract_surface: ?*cairo_surface_t, func: cairo_surface_observer_callback_t, data: ?*anyopaque) cairo_status_t;
pub extern fn cairo_surface_observer_add_fill_callback(abstract_surface: ?*cairo_surface_t, func: cairo_surface_observer_callback_t, data: ?*anyopaque) cairo_status_t;
pub extern fn cairo_surface_observer_add_stroke_callback(abstract_surface: ?*cairo_surface_t, func: cairo_surface_observer_callback_t, data: ?*anyopaque) cairo_status_t;
pub extern fn cairo_surface_observer_add_glyphs_callback(abstract_surface: ?*cairo_surface_t, func: cairo_surface_observer_callback_t, data: ?*anyopaque) cairo_status_t;
pub extern fn cairo_surface_observer_add_flush_callback(abstract_surface: ?*cairo_surface_t, func: cairo_surface_observer_callback_t, data: ?*anyopaque) cairo_status_t;
pub extern fn cairo_surface_observer_add_finish_callback(abstract_surface: ?*cairo_surface_t, func: cairo_surface_observer_callback_t, data: ?*anyopaque) cairo_status_t;
pub extern fn cairo_surface_observer_print(abstract_surface: ?*cairo_surface_t, write_func: cairo_write_func_t, closure: ?*anyopaque) cairo_status_t;
pub extern fn cairo_surface_observer_elapsed(abstract_surface: ?*cairo_surface_t) f64;
pub extern fn cairo_device_observer_print(abstract_device: ?*cairo_device_t, write_func: cairo_write_func_t, closure: ?*anyopaque) cairo_status_t;
pub extern fn cairo_device_observer_elapsed(abstract_device: ?*cairo_device_t) f64;
pub extern fn cairo_device_observer_paint_elapsed(abstract_device: ?*cairo_device_t) f64;
pub extern fn cairo_device_observer_mask_elapsed(abstract_device: ?*cairo_device_t) f64;
pub extern fn cairo_device_observer_fill_elapsed(abstract_device: ?*cairo_device_t) f64;
pub extern fn cairo_device_observer_stroke_elapsed(abstract_device: ?*cairo_device_t) f64;
pub extern fn cairo_device_observer_glyphs_elapsed(abstract_device: ?*cairo_device_t) f64;
pub extern fn cairo_surface_reference(surface: ?*cairo_surface_t) ?*cairo_surface_t;
pub extern fn cairo_surface_finish(surface: ?*cairo_surface_t) void;
pub extern fn cairo_surface_destroy(surface: ?*cairo_surface_t) void;
pub extern fn cairo_surface_get_device(surface: ?*cairo_surface_t) ?*cairo_device_t;
pub extern fn cairo_surface_get_reference_count(surface: ?*cairo_surface_t) c_uint;
pub extern fn cairo_surface_status(surface: ?*cairo_surface_t) cairo_status_t;
pub const CAIRO_SURFACE_TYPE_IMAGE: c_int = 0;
pub const CAIRO_SURFACE_TYPE_PDF: c_int = 1;
pub const CAIRO_SURFACE_TYPE_PS: c_int = 2;
pub const CAIRO_SURFACE_TYPE_XLIB: c_int = 3;
pub const CAIRO_SURFACE_TYPE_XCB: c_int = 4;
pub const CAIRO_SURFACE_TYPE_GLITZ: c_int = 5;
pub const CAIRO_SURFACE_TYPE_QUARTZ: c_int = 6;
pub const CAIRO_SURFACE_TYPE_WIN32: c_int = 7;
pub const CAIRO_SURFACE_TYPE_BEOS: c_int = 8;
pub const CAIRO_SURFACE_TYPE_DIRECTFB: c_int = 9;
pub const CAIRO_SURFACE_TYPE_SVG: c_int = 10;
pub const CAIRO_SURFACE_TYPE_OS2: c_int = 11;
pub const CAIRO_SURFACE_TYPE_WIN32_PRINTING: c_int = 12;
pub const CAIRO_SURFACE_TYPE_QUARTZ_IMAGE: c_int = 13;
pub const CAIRO_SURFACE_TYPE_SCRIPT: c_int = 14;
pub const CAIRO_SURFACE_TYPE_QT: c_int = 15;
pub const CAIRO_SURFACE_TYPE_RECORDING: c_int = 16;
pub const CAIRO_SURFACE_TYPE_VG: c_int = 17;
pub const CAIRO_SURFACE_TYPE_GL: c_int = 18;
pub const CAIRO_SURFACE_TYPE_DRM: c_int = 19;
pub const CAIRO_SURFACE_TYPE_TEE: c_int = 20;
pub const CAIRO_SURFACE_TYPE_XML: c_int = 21;
pub const CAIRO_SURFACE_TYPE_SKIA: c_int = 22;
pub const CAIRO_SURFACE_TYPE_SUBSURFACE: c_int = 23;
pub const CAIRO_SURFACE_TYPE_COGL: c_int = 24;
pub const enum__cairo_surface_type = c_uint;
pub const cairo_surface_type_t = enum__cairo_surface_type;
pub extern fn cairo_surface_get_type(surface: ?*cairo_surface_t) cairo_surface_type_t;
pub extern fn cairo_surface_get_content(surface: ?*cairo_surface_t) cairo_content_t;
pub extern fn cairo_surface_write_to_png(surface: ?*cairo_surface_t, filename: [*c]const u8) cairo_status_t;
pub extern fn cairo_surface_write_to_png_stream(surface: ?*cairo_surface_t, write_func: cairo_write_func_t, closure: ?*anyopaque) cairo_status_t;
pub extern fn cairo_surface_get_user_data(surface: ?*cairo_surface_t, key: [*c]const cairo_user_data_key_t) ?*anyopaque;
pub extern fn cairo_surface_set_user_data(surface: ?*cairo_surface_t, key: [*c]const cairo_user_data_key_t, user_data: ?*anyopaque, destroy: cairo_destroy_func_t) cairo_status_t;
pub extern fn cairo_surface_get_mime_data(surface: ?*cairo_surface_t, mime_type: [*c]const u8, data: [*c][*c]const u8, length: [*c]c_ulong) void;
pub extern fn cairo_surface_set_mime_data(surface: ?*cairo_surface_t, mime_type: [*c]const u8, data: [*c]const u8, length: c_ulong, destroy: cairo_destroy_func_t, closure: ?*anyopaque) cairo_status_t;
pub extern fn cairo_surface_supports_mime_type(surface: ?*cairo_surface_t, mime_type: [*c]const u8) cairo_bool_t;
pub extern fn cairo_surface_get_font_options(surface: ?*cairo_surface_t, options: ?*cairo_font_options_t) void;
pub extern fn cairo_surface_flush(surface: ?*cairo_surface_t) void;
pub extern fn cairo_surface_mark_dirty(surface: ?*cairo_surface_t) void;
pub extern fn cairo_surface_mark_dirty_rectangle(surface: ?*cairo_surface_t, x: c_int, y: c_int, width: c_int, height: c_int) void;
pub extern fn cairo_surface_set_device_scale(surface: ?*cairo_surface_t, x_scale: f64, y_scale: f64) void;
pub extern fn cairo_surface_get_device_scale(surface: ?*cairo_surface_t, x_scale: [*c]f64, y_scale: [*c]f64) void;
pub extern fn cairo_surface_set_device_offset(surface: ?*cairo_surface_t, x_offset: f64, y_offset: f64) void;
pub extern fn cairo_surface_get_device_offset(surface: ?*cairo_surface_t, x_offset: [*c]f64, y_offset: [*c]f64) void;
pub extern fn cairo_surface_set_fallback_resolution(surface: ?*cairo_surface_t, x_pixels_per_inch: f64, y_pixels_per_inch: f64) void;
pub extern fn cairo_surface_get_fallback_resolution(surface: ?*cairo_surface_t, x_pixels_per_inch: [*c]f64, y_pixels_per_inch: [*c]f64) void;
pub extern fn cairo_surface_copy_page(surface: ?*cairo_surface_t) void;
pub extern fn cairo_surface_show_page(surface: ?*cairo_surface_t) void;
pub extern fn cairo_surface_has_show_text_glyphs(surface: ?*cairo_surface_t) cairo_bool_t;
pub extern fn cairo_image_surface_create(format: cairo_format_t, width: c_int, height: c_int) ?*cairo_surface_t;
pub extern fn cairo_format_stride_for_width(format: cairo_format_t, width: c_int) c_int;
pub extern fn cairo_image_surface_create_for_data(data: [*c]u8, format: cairo_format_t, width: c_int, height: c_int, stride: c_int) ?*cairo_surface_t;
pub extern fn cairo_image_surface_get_data(surface: ?*cairo_surface_t) [*c]u8;
pub extern fn cairo_image_surface_get_format(surface: ?*cairo_surface_t) cairo_format_t;
pub extern fn cairo_image_surface_get_width(surface: ?*cairo_surface_t) c_int;
pub extern fn cairo_image_surface_get_height(surface: ?*cairo_surface_t) c_int;
pub extern fn cairo_image_surface_get_stride(surface: ?*cairo_surface_t) c_int;
pub extern fn cairo_image_surface_create_from_png(filename: [*c]const u8) ?*cairo_surface_t;
pub extern fn cairo_image_surface_create_from_png_stream(read_func: cairo_read_func_t, closure: ?*anyopaque) ?*cairo_surface_t;
pub extern fn cairo_recording_surface_create(content: cairo_content_t, extents: [*c]const cairo_rectangle_t) ?*cairo_surface_t;
pub extern fn cairo_recording_surface_ink_extents(surface: ?*cairo_surface_t, x0: [*c]f64, y0: [*c]f64, width: [*c]f64, height: [*c]f64) void;
pub extern fn cairo_recording_surface_get_extents(surface: ?*cairo_surface_t, extents: [*c]cairo_rectangle_t) cairo_bool_t;
pub const cairo_raster_source_acquire_func_t = ?*const fn (pattern: ?*cairo_pattern_t, callback_data: ?*anyopaque, target: ?*cairo_surface_t, extents: [*c]const cairo_rectangle_int_t) callconv(.c) ?*cairo_surface_t;
pub const cairo_raster_source_release_func_t = ?*const fn (pattern: ?*cairo_pattern_t, callback_data: ?*anyopaque, surface: ?*cairo_surface_t) callconv(.c) void;
pub const cairo_raster_source_snapshot_func_t = ?*const fn (pattern: ?*cairo_pattern_t, callback_data: ?*anyopaque) callconv(.c) cairo_status_t;
pub const cairo_raster_source_copy_func_t = ?*const fn (pattern: ?*cairo_pattern_t, callback_data: ?*anyopaque, other: ?*const cairo_pattern_t) callconv(.c) cairo_status_t;
pub const cairo_raster_source_finish_func_t = ?*const fn (pattern: ?*cairo_pattern_t, callback_data: ?*anyopaque) callconv(.c) void;
pub extern fn cairo_pattern_create_raster_source(user_data: ?*anyopaque, content: cairo_content_t, width: c_int, height: c_int) ?*cairo_pattern_t;
pub extern fn cairo_raster_source_pattern_set_callback_data(pattern: ?*cairo_pattern_t, data: ?*anyopaque) void;
pub extern fn cairo_raster_source_pattern_get_callback_data(pattern: ?*cairo_pattern_t) ?*anyopaque;
pub extern fn cairo_raster_source_pattern_set_acquire(pattern: ?*cairo_pattern_t, acquire: cairo_raster_source_acquire_func_t, release: cairo_raster_source_release_func_t) void;
pub extern fn cairo_raster_source_pattern_get_acquire(pattern: ?*cairo_pattern_t, acquire: [*c]cairo_raster_source_acquire_func_t, release: [*c]cairo_raster_source_release_func_t) void;
pub extern fn cairo_raster_source_pattern_set_snapshot(pattern: ?*cairo_pattern_t, snapshot: cairo_raster_source_snapshot_func_t) void;
pub extern fn cairo_raster_source_pattern_get_snapshot(pattern: ?*cairo_pattern_t) cairo_raster_source_snapshot_func_t;
pub extern fn cairo_raster_source_pattern_set_copy(pattern: ?*cairo_pattern_t, copy: cairo_raster_source_copy_func_t) void;
pub extern fn cairo_raster_source_pattern_get_copy(pattern: ?*cairo_pattern_t) cairo_raster_source_copy_func_t;
pub extern fn cairo_raster_source_pattern_set_finish(pattern: ?*cairo_pattern_t, finish: cairo_raster_source_finish_func_t) void;
pub extern fn cairo_raster_source_pattern_get_finish(pattern: ?*cairo_pattern_t) cairo_raster_source_finish_func_t;
pub extern fn cairo_pattern_create_rgb(red: f64, green: f64, blue: f64) ?*cairo_pattern_t;
pub extern fn cairo_pattern_create_rgba(red: f64, green: f64, blue: f64, alpha: f64) ?*cairo_pattern_t;
pub extern fn cairo_pattern_create_for_surface(surface: ?*cairo_surface_t) ?*cairo_pattern_t;
pub extern fn cairo_pattern_create_linear(x0: f64, y0: f64, x1: f64, y1: f64) ?*cairo_pattern_t;
pub extern fn cairo_pattern_create_radial(cx0: f64, cy0: f64, radius0: f64, cx1: f64, cy1: f64, radius1: f64) ?*cairo_pattern_t;
pub extern fn cairo_pattern_create_mesh() ?*cairo_pattern_t;
pub extern fn cairo_pattern_reference(pattern: ?*cairo_pattern_t) ?*cairo_pattern_t;
pub extern fn cairo_pattern_destroy(pattern: ?*cairo_pattern_t) void;
pub extern fn cairo_pattern_get_reference_count(pattern: ?*cairo_pattern_t) c_uint;
pub extern fn cairo_pattern_status(pattern: ?*cairo_pattern_t) cairo_status_t;
pub extern fn cairo_pattern_get_user_data(pattern: ?*cairo_pattern_t, key: [*c]const cairo_user_data_key_t) ?*anyopaque;
pub extern fn cairo_pattern_set_user_data(pattern: ?*cairo_pattern_t, key: [*c]const cairo_user_data_key_t, user_data: ?*anyopaque, destroy: cairo_destroy_func_t) cairo_status_t;
pub const CAIRO_PATTERN_TYPE_SOLID: c_int = 0;
pub const CAIRO_PATTERN_TYPE_SURFACE: c_int = 1;
pub const CAIRO_PATTERN_TYPE_LINEAR: c_int = 2;
pub const CAIRO_PATTERN_TYPE_RADIAL: c_int = 3;
pub const CAIRO_PATTERN_TYPE_MESH: c_int = 4;
pub const CAIRO_PATTERN_TYPE_RASTER_SOURCE: c_int = 5;
pub const enum__cairo_pattern_type = c_uint;
pub const cairo_pattern_type_t = enum__cairo_pattern_type;
pub extern fn cairo_pattern_get_type(pattern: ?*cairo_pattern_t) cairo_pattern_type_t;
pub extern fn cairo_pattern_add_color_stop_rgb(pattern: ?*cairo_pattern_t, offset: f64, red: f64, green: f64, blue: f64) void;
pub extern fn cairo_pattern_add_color_stop_rgba(pattern: ?*cairo_pattern_t, offset: f64, red: f64, green: f64, blue: f64, alpha: f64) void;
pub extern fn cairo_mesh_pattern_begin_patch(pattern: ?*cairo_pattern_t) void;
pub extern fn cairo_mesh_pattern_end_patch(pattern: ?*cairo_pattern_t) void;
pub extern fn cairo_mesh_pattern_curve_to(pattern: ?*cairo_pattern_t, x1: f64, y1: f64, x2: f64, y2: f64, x3: f64, y3: f64) void;
pub extern fn cairo_mesh_pattern_line_to(pattern: ?*cairo_pattern_t, x: f64, y: f64) void;
pub extern fn cairo_mesh_pattern_move_to(pattern: ?*cairo_pattern_t, x: f64, y: f64) void;
pub extern fn cairo_mesh_pattern_set_control_point(pattern: ?*cairo_pattern_t, point_num: c_uint, x: f64, y: f64) void;
pub extern fn cairo_mesh_pattern_set_corner_color_rgb(pattern: ?*cairo_pattern_t, corner_num: c_uint, red: f64, green: f64, blue: f64) void;
pub extern fn cairo_mesh_pattern_set_corner_color_rgba(pattern: ?*cairo_pattern_t, corner_num: c_uint, red: f64, green: f64, blue: f64, alpha: f64) void;
pub extern fn cairo_pattern_set_matrix(pattern: ?*cairo_pattern_t, matrix: [*c]const cairo_matrix_t) void;
pub extern fn cairo_pattern_get_matrix(pattern: ?*cairo_pattern_t, matrix: [*c]cairo_matrix_t) void;
pub const CAIRO_EXTEND_NONE: c_int = 0;
pub const CAIRO_EXTEND_REPEAT: c_int = 1;
pub const CAIRO_EXTEND_REFLECT: c_int = 2;
pub const CAIRO_EXTEND_PAD: c_int = 3;
pub const enum__cairo_extend = c_uint;
pub const cairo_extend_t = enum__cairo_extend;
pub extern fn cairo_pattern_set_extend(pattern: ?*cairo_pattern_t, extend: cairo_extend_t) void;
pub extern fn cairo_pattern_get_extend(pattern: ?*cairo_pattern_t) cairo_extend_t;
pub const CAIRO_FILTER_FAST: c_int = 0;
pub const CAIRO_FILTER_GOOD: c_int = 1;
pub const CAIRO_FILTER_BEST: c_int = 2;
pub const CAIRO_FILTER_NEAREST: c_int = 3;
pub const CAIRO_FILTER_BILINEAR: c_int = 4;
pub const CAIRO_FILTER_GAUSSIAN: c_int = 5;
pub const enum__cairo_filter = c_uint;
pub const cairo_filter_t = enum__cairo_filter;
pub extern fn cairo_pattern_set_filter(pattern: ?*cairo_pattern_t, filter: cairo_filter_t) void;
pub extern fn cairo_pattern_get_filter(pattern: ?*cairo_pattern_t) cairo_filter_t;
pub extern fn cairo_pattern_get_rgba(pattern: ?*cairo_pattern_t, red: [*c]f64, green: [*c]f64, blue: [*c]f64, alpha: [*c]f64) cairo_status_t;
pub extern fn cairo_pattern_get_surface(pattern: ?*cairo_pattern_t, surface: [*c]?*cairo_surface_t) cairo_status_t;
pub extern fn cairo_pattern_get_color_stop_rgba(pattern: ?*cairo_pattern_t, index: c_int, offset: [*c]f64, red: [*c]f64, green: [*c]f64, blue: [*c]f64, alpha: [*c]f64) cairo_status_t;
pub extern fn cairo_pattern_get_color_stop_count(pattern: ?*cairo_pattern_t, count: [*c]c_int) cairo_status_t;
pub extern fn cairo_pattern_get_linear_points(pattern: ?*cairo_pattern_t, x0: [*c]f64, y0: [*c]f64, x1: [*c]f64, y1: [*c]f64) cairo_status_t;
pub extern fn cairo_pattern_get_radial_circles(pattern: ?*cairo_pattern_t, x0: [*c]f64, y0: [*c]f64, r0: [*c]f64, x1: [*c]f64, y1: [*c]f64, r1: [*c]f64) cairo_status_t;
pub extern fn cairo_mesh_pattern_get_patch_count(pattern: ?*cairo_pattern_t, count: [*c]c_uint) cairo_status_t;
pub extern fn cairo_mesh_pattern_get_path(pattern: ?*cairo_pattern_t, patch_num: c_uint) [*c]cairo_path_t;
pub extern fn cairo_mesh_pattern_get_corner_color_rgba(pattern: ?*cairo_pattern_t, patch_num: c_uint, corner_num: c_uint, red: [*c]f64, green: [*c]f64, blue: [*c]f64, alpha: [*c]f64) cairo_status_t;
pub extern fn cairo_mesh_pattern_get_control_point(pattern: ?*cairo_pattern_t, patch_num: c_uint, point_num: c_uint, x: [*c]f64, y: [*c]f64) cairo_status_t;
pub extern fn cairo_matrix_init(matrix: [*c]cairo_matrix_t, xx: f64, yx: f64, xy: f64, yy: f64, x0: f64, y0: f64) void;
pub extern fn cairo_matrix_init_identity(matrix: [*c]cairo_matrix_t) void;
pub extern fn cairo_matrix_init_translate(matrix: [*c]cairo_matrix_t, tx: f64, ty: f64) void;
pub extern fn cairo_matrix_init_scale(matrix: [*c]cairo_matrix_t, sx: f64, sy: f64) void;
pub extern fn cairo_matrix_init_rotate(matrix: [*c]cairo_matrix_t, radians: f64) void;
pub extern fn cairo_matrix_translate(matrix: [*c]cairo_matrix_t, tx: f64, ty: f64) void;
pub extern fn cairo_matrix_scale(matrix: [*c]cairo_matrix_t, sx: f64, sy: f64) void;
pub extern fn cairo_matrix_rotate(matrix: [*c]cairo_matrix_t, radians: f64) void;
pub extern fn cairo_matrix_invert(matrix: [*c]cairo_matrix_t) cairo_status_t;
pub extern fn cairo_matrix_multiply(result: [*c]cairo_matrix_t, a: [*c]const cairo_matrix_t, b: [*c]const cairo_matrix_t) void;
pub extern fn cairo_matrix_transform_distance(matrix: [*c]const cairo_matrix_t, dx: [*c]f64, dy: [*c]f64) void;
pub extern fn cairo_matrix_transform_point(matrix: [*c]const cairo_matrix_t, x: [*c]f64, y: [*c]f64) void;
pub const struct__cairo_region = opaque {
    pub const cairo_region_copy = __root.cairo_region_copy;
    pub const cairo_region_reference = __root.cairo_region_reference;
    pub const cairo_region_destroy = __root.cairo_region_destroy;
    pub const cairo_region_equal = __root.cairo_region_equal;
    pub const cairo_region_status = __root.cairo_region_status;
    pub const cairo_region_get_extents = __root.cairo_region_get_extents;
    pub const cairo_region_num_rectangles = __root.cairo_region_num_rectangles;
    pub const cairo_region_get_rectangle = __root.cairo_region_get_rectangle;
    pub const cairo_region_is_empty = __root.cairo_region_is_empty;
    pub const cairo_region_contains_rectangle = __root.cairo_region_contains_rectangle;
    pub const cairo_region_contains_point = __root.cairo_region_contains_point;
    pub const cairo_region_translate = __root.cairo_region_translate;
    pub const cairo_region_subtract = __root.cairo_region_subtract;
    pub const cairo_region_subtract_rectangle = __root.cairo_region_subtract_rectangle;
    pub const cairo_region_intersect = __root.cairo_region_intersect;
    pub const cairo_region_intersect_rectangle = __root.cairo_region_intersect_rectangle;
    pub const cairo_region_union = __root.cairo_region_union;
    pub const cairo_region_union_rectangle = __root.cairo_region_union_rectangle;
    pub const cairo_region_xor = __root.cairo_region_xor;
    pub const cairo_region_xor_rectangle = __root.cairo_region_xor_rectangle;
    pub const copy = __root.cairo_region_copy;
    pub const reference = __root.cairo_region_reference;
    pub const destroy = __root.cairo_region_destroy;
    pub const equal = __root.cairo_region_equal;
    pub const status = __root.cairo_region_status;
    pub const get_extents = __root.cairo_region_get_extents;
    pub const num_rectangles = __root.cairo_region_num_rectangles;
    pub const get_rectangle = __root.cairo_region_get_rectangle;
    pub const is_empty = __root.cairo_region_is_empty;
    pub const contains_rectangle = __root.cairo_region_contains_rectangle;
    pub const contains_point = __root.cairo_region_contains_point;
    pub const translate = __root.cairo_region_translate;
    pub const subtract = __root.cairo_region_subtract;
    pub const subtract_rectangle = __root.cairo_region_subtract_rectangle;
    pub const intersect = __root.cairo_region_intersect;
    pub const intersect_rectangle = __root.cairo_region_intersect_rectangle;
    pub const @"union" = __root.cairo_region_union;
    pub const union_rectangle = __root.cairo_region_union_rectangle;
    pub const xor = __root.cairo_region_xor;
    pub const xor_rectangle = __root.cairo_region_xor_rectangle;
};
pub const cairo_region_t = struct__cairo_region;
pub const CAIRO_REGION_OVERLAP_IN: c_int = 0;
pub const CAIRO_REGION_OVERLAP_OUT: c_int = 1;
pub const CAIRO_REGION_OVERLAP_PART: c_int = 2;
pub const enum__cairo_region_overlap = c_uint;
pub const cairo_region_overlap_t = enum__cairo_region_overlap;
pub extern fn cairo_region_create() ?*cairo_region_t;
pub extern fn cairo_region_create_rectangle(rectangle: [*c]const cairo_rectangle_int_t) ?*cairo_region_t;
pub extern fn cairo_region_create_rectangles(rects: [*c]const cairo_rectangle_int_t, count: c_int) ?*cairo_region_t;
pub extern fn cairo_region_copy(original: ?*const cairo_region_t) ?*cairo_region_t;
pub extern fn cairo_region_reference(region: ?*cairo_region_t) ?*cairo_region_t;
pub extern fn cairo_region_destroy(region: ?*cairo_region_t) void;
pub extern fn cairo_region_equal(a: ?*const cairo_region_t, b: ?*const cairo_region_t) cairo_bool_t;
pub extern fn cairo_region_status(region: ?*const cairo_region_t) cairo_status_t;
pub extern fn cairo_region_get_extents(region: ?*const cairo_region_t, extents: [*c]cairo_rectangle_int_t) void;
pub extern fn cairo_region_num_rectangles(region: ?*const cairo_region_t) c_int;
pub extern fn cairo_region_get_rectangle(region: ?*const cairo_region_t, nth: c_int, rectangle: [*c]cairo_rectangle_int_t) void;
pub extern fn cairo_region_is_empty(region: ?*const cairo_region_t) cairo_bool_t;
pub extern fn cairo_region_contains_rectangle(region: ?*const cairo_region_t, rectangle: [*c]const cairo_rectangle_int_t) cairo_region_overlap_t;
pub extern fn cairo_region_contains_point(region: ?*const cairo_region_t, x: c_int, y: c_int) cairo_bool_t;
pub extern fn cairo_region_translate(region: ?*cairo_region_t, dx: c_int, dy: c_int) void;
pub extern fn cairo_region_subtract(dst: ?*cairo_region_t, other: ?*const cairo_region_t) cairo_status_t;
pub extern fn cairo_region_subtract_rectangle(dst: ?*cairo_region_t, rectangle: [*c]const cairo_rectangle_int_t) cairo_status_t;
pub extern fn cairo_region_intersect(dst: ?*cairo_region_t, other: ?*const cairo_region_t) cairo_status_t;
pub extern fn cairo_region_intersect_rectangle(dst: ?*cairo_region_t, rectangle: [*c]const cairo_rectangle_int_t) cairo_status_t;
pub extern fn cairo_region_union(dst: ?*cairo_region_t, other: ?*const cairo_region_t) cairo_status_t;
pub extern fn cairo_region_union_rectangle(dst: ?*cairo_region_t, rectangle: [*c]const cairo_rectangle_int_t) cairo_status_t;
pub extern fn cairo_region_xor(dst: ?*cairo_region_t, other: ?*const cairo_region_t) cairo_status_t;
pub extern fn cairo_region_xor_rectangle(dst: ?*cairo_region_t, rectangle: [*c]const cairo_rectangle_int_t) cairo_status_t;
pub extern fn cairo_debug_reset_static_data() void;
pub const struct_xdg_popup = opaque {
    pub const xdg_popup_add_listener = __root.xdg_popup_add_listener;
    pub const xdg_popup_set_user_data = __root.xdg_popup_set_user_data;
    pub const xdg_popup_get_user_data = __root.xdg_popup_get_user_data;
    pub const xdg_popup_get_version = __root.xdg_popup_get_version;
    pub const xdg_popup_destroy = __root.xdg_popup_destroy;
    pub const xdg_popup_grab = __root.xdg_popup_grab;
    pub const xdg_popup_reposition = __root.xdg_popup_reposition;
    pub const add_listener = __root.xdg_popup_add_listener;
    pub const set_user_data = __root.xdg_popup_set_user_data;
    pub const get_user_data = __root.xdg_popup_get_user_data;
    pub const get_version = __root.xdg_popup_get_version;
    pub const destroy = __root.xdg_popup_destroy;
    pub const grab = __root.xdg_popup_grab;
    pub const reposition = __root.xdg_popup_reposition;
};
pub const struct_xdg_positioner = opaque {
    pub const xdg_positioner_set_user_data = __root.xdg_positioner_set_user_data;
    pub const xdg_positioner_get_user_data = __root.xdg_positioner_get_user_data;
    pub const xdg_positioner_get_version = __root.xdg_positioner_get_version;
    pub const xdg_positioner_destroy = __root.xdg_positioner_destroy;
    pub const xdg_positioner_set_size = __root.xdg_positioner_set_size;
    pub const xdg_positioner_set_anchor_rect = __root.xdg_positioner_set_anchor_rect;
    pub const xdg_positioner_set_anchor = __root.xdg_positioner_set_anchor;
    pub const xdg_positioner_set_gravity = __root.xdg_positioner_set_gravity;
    pub const xdg_positioner_set_constraint_adjustment = __root.xdg_positioner_set_constraint_adjustment;
    pub const xdg_positioner_set_offset = __root.xdg_positioner_set_offset;
    pub const xdg_positioner_set_reactive = __root.xdg_positioner_set_reactive;
    pub const xdg_positioner_set_parent_size = __root.xdg_positioner_set_parent_size;
    pub const xdg_positioner_set_parent_configure = __root.xdg_positioner_set_parent_configure;
    pub const set_user_data = __root.xdg_positioner_set_user_data;
    pub const get_user_data = __root.xdg_positioner_get_user_data;
    pub const get_version = __root.xdg_positioner_get_version;
    pub const destroy = __root.xdg_positioner_destroy;
    pub const set_size = __root.xdg_positioner_set_size;
    pub const set_anchor_rect = __root.xdg_positioner_set_anchor_rect;
    pub const set_anchor = __root.xdg_positioner_set_anchor;
    pub const set_gravity = __root.xdg_positioner_set_gravity;
    pub const set_constraint_adjustment = __root.xdg_positioner_set_constraint_adjustment;
    pub const set_offset = __root.xdg_positioner_set_offset;
    pub const set_reactive = __root.xdg_positioner_set_reactive;
    pub const set_parent_size = __root.xdg_positioner_set_parent_size;
    pub const set_parent_configure = __root.xdg_positioner_set_parent_configure;
};
pub const struct_xdg_surface = opaque {
    pub const xdg_surface_add_listener = __root.xdg_surface_add_listener;
    pub const xdg_surface_set_user_data = __root.xdg_surface_set_user_data;
    pub const xdg_surface_get_user_data = __root.xdg_surface_get_user_data;
    pub const xdg_surface_get_version = __root.xdg_surface_get_version;
    pub const xdg_surface_destroy = __root.xdg_surface_destroy;
    pub const xdg_surface_get_toplevel = __root.xdg_surface_get_toplevel;
    pub const xdg_surface_get_popup = __root.xdg_surface_get_popup;
    pub const xdg_surface_set_window_geometry = __root.xdg_surface_set_window_geometry;
    pub const xdg_surface_ack_configure = __root.xdg_surface_ack_configure;
    pub const add_listener = __root.xdg_surface_add_listener;
    pub const set_user_data = __root.xdg_surface_set_user_data;
    pub const get_user_data = __root.xdg_surface_get_user_data;
    pub const get_version = __root.xdg_surface_get_version;
    pub const destroy = __root.xdg_surface_destroy;
    pub const get_toplevel = __root.xdg_surface_get_toplevel;
    pub const get_popup = __root.xdg_surface_get_popup;
    pub const set_window_geometry = __root.xdg_surface_set_window_geometry;
    pub const ack_configure = __root.xdg_surface_ack_configure;
};
pub const struct_xdg_toplevel = opaque {
    pub const xdg_toplevel_add_listener = __root.xdg_toplevel_add_listener;
    pub const xdg_toplevel_set_user_data = __root.xdg_toplevel_set_user_data;
    pub const xdg_toplevel_get_user_data = __root.xdg_toplevel_get_user_data;
    pub const xdg_toplevel_get_version = __root.xdg_toplevel_get_version;
    pub const xdg_toplevel_destroy = __root.xdg_toplevel_destroy;
    pub const xdg_toplevel_set_parent = __root.xdg_toplevel_set_parent;
    pub const xdg_toplevel_set_title = __root.xdg_toplevel_set_title;
    pub const xdg_toplevel_set_app_id = __root.xdg_toplevel_set_app_id;
    pub const xdg_toplevel_show_window_menu = __root.xdg_toplevel_show_window_menu;
    pub const xdg_toplevel_move = __root.xdg_toplevel_move;
    pub const xdg_toplevel_resize = __root.xdg_toplevel_resize;
    pub const xdg_toplevel_set_max_size = __root.xdg_toplevel_set_max_size;
    pub const xdg_toplevel_set_min_size = __root.xdg_toplevel_set_min_size;
    pub const xdg_toplevel_set_maximized = __root.xdg_toplevel_set_maximized;
    pub const xdg_toplevel_unset_maximized = __root.xdg_toplevel_unset_maximized;
    pub const xdg_toplevel_set_fullscreen = __root.xdg_toplevel_set_fullscreen;
    pub const xdg_toplevel_unset_fullscreen = __root.xdg_toplevel_unset_fullscreen;
    pub const xdg_toplevel_set_minimized = __root.xdg_toplevel_set_minimized;
    pub const add_listener = __root.xdg_toplevel_add_listener;
    pub const set_user_data = __root.xdg_toplevel_set_user_data;
    pub const get_user_data = __root.xdg_toplevel_get_user_data;
    pub const get_version = __root.xdg_toplevel_get_version;
    pub const destroy = __root.xdg_toplevel_destroy;
    pub const set_parent = __root.xdg_toplevel_set_parent;
    pub const set_title = __root.xdg_toplevel_set_title;
    pub const set_app_id = __root.xdg_toplevel_set_app_id;
    pub const show_window_menu = __root.xdg_toplevel_show_window_menu;
    pub const move = __root.xdg_toplevel_move;
    pub const resize = __root.xdg_toplevel_resize;
    pub const set_max_size = __root.xdg_toplevel_set_max_size;
    pub const set_min_size = __root.xdg_toplevel_set_min_size;
    pub const set_maximized = __root.xdg_toplevel_set_maximized;
    pub const unset_maximized = __root.xdg_toplevel_unset_maximized;
    pub const set_fullscreen = __root.xdg_toplevel_set_fullscreen;
    pub const unset_fullscreen = __root.xdg_toplevel_unset_fullscreen;
    pub const set_minimized = __root.xdg_toplevel_set_minimized;
};
pub const struct_xdg_wm_base = opaque {
    pub const xdg_wm_base_add_listener = __root.xdg_wm_base_add_listener;
    pub const xdg_wm_base_set_user_data = __root.xdg_wm_base_set_user_data;
    pub const xdg_wm_base_get_user_data = __root.xdg_wm_base_get_user_data;
    pub const xdg_wm_base_get_version = __root.xdg_wm_base_get_version;
    pub const xdg_wm_base_destroy = __root.xdg_wm_base_destroy;
    pub const xdg_wm_base_create_positioner = __root.xdg_wm_base_create_positioner;
    pub const xdg_wm_base_get_xdg_surface = __root.xdg_wm_base_get_xdg_surface;
    pub const xdg_wm_base_pong = __root.xdg_wm_base_pong;
    pub const add_listener = __root.xdg_wm_base_add_listener;
    pub const set_user_data = __root.xdg_wm_base_set_user_data;
    pub const get_user_data = __root.xdg_wm_base_get_user_data;
    pub const get_version = __root.xdg_wm_base_get_version;
    pub const destroy = __root.xdg_wm_base_destroy;
    pub const create_positioner = __root.xdg_wm_base_create_positioner;
    pub const get_xdg_surface = __root.xdg_wm_base_get_xdg_surface;
    pub const pong = __root.xdg_wm_base_pong;
};
pub extern const xdg_wm_base_interface: struct_wl_interface;
pub extern const xdg_positioner_interface: struct_wl_interface;
pub extern const xdg_surface_interface: struct_wl_interface;
pub extern const xdg_toplevel_interface: struct_wl_interface;
pub extern const xdg_popup_interface: struct_wl_interface;
pub const XDG_WM_BASE_ERROR_ROLE: c_int = 0;
pub const XDG_WM_BASE_ERROR_DEFUNCT_SURFACES: c_int = 1;
pub const XDG_WM_BASE_ERROR_NOT_THE_TOPMOST_POPUP: c_int = 2;
pub const XDG_WM_BASE_ERROR_INVALID_POPUP_PARENT: c_int = 3;
pub const XDG_WM_BASE_ERROR_INVALID_SURFACE_STATE: c_int = 4;
pub const XDG_WM_BASE_ERROR_INVALID_POSITIONER: c_int = 5;
pub const XDG_WM_BASE_ERROR_UNRESPONSIVE: c_int = 6;
pub const enum_xdg_wm_base_error = c_uint;
pub const struct_xdg_wm_base_listener = extern struct {
    ping: ?*const fn (data: ?*anyopaque, xdg_wm_base: ?*struct_xdg_wm_base, serial: u32) callconv(.c) void = null,
};
pub fn xdg_wm_base_add_listener(arg_xdg_wm_base_1: ?*struct_xdg_wm_base, arg_listener: [*c]const struct_xdg_wm_base_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var xdg_wm_base_1 = arg_xdg_wm_base_1;
    _ = &xdg_wm_base_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(xdg_wm_base_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn xdg_wm_base_set_user_data(arg_xdg_wm_base_1: ?*struct_xdg_wm_base, arg_user_data: ?*anyopaque) callconv(.c) void {
    var xdg_wm_base_1 = arg_xdg_wm_base_1;
    _ = &xdg_wm_base_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(xdg_wm_base_1)), user_data);
}
pub fn xdg_wm_base_get_user_data(arg_xdg_wm_base_1: ?*struct_xdg_wm_base) callconv(.c) ?*anyopaque {
    var xdg_wm_base_1 = arg_xdg_wm_base_1;
    _ = &xdg_wm_base_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(xdg_wm_base_1)));
}
pub fn xdg_wm_base_get_version(arg_xdg_wm_base_1: ?*struct_xdg_wm_base) callconv(.c) u32 {
    var xdg_wm_base_1 = arg_xdg_wm_base_1;
    _ = &xdg_wm_base_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(xdg_wm_base_1)));
}
pub fn xdg_wm_base_destroy(arg_xdg_wm_base_1: ?*struct_xdg_wm_base) callconv(.c) void {
    var xdg_wm_base_1 = arg_xdg_wm_base_1;
    _ = &xdg_wm_base_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_wm_base_1)), XDG_WM_BASE_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_wm_base_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn xdg_wm_base_create_positioner(arg_xdg_wm_base_1: ?*struct_xdg_wm_base) callconv(.c) ?*struct_xdg_positioner {
    var xdg_wm_base_1 = arg_xdg_wm_base_1;
    _ = &xdg_wm_base_1;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_wm_base_1)), XDG_WM_BASE_CREATE_POSITIONER, &xdg_positioner_interface, wl_proxy_get_version(@ptrCast(@alignCast(xdg_wm_base_1))), 0, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(id));
}
pub fn xdg_wm_base_get_xdg_surface(arg_xdg_wm_base_1: ?*struct_xdg_wm_base, arg_surface: ?*struct_wl_surface) callconv(.c) ?*struct_xdg_surface {
    var xdg_wm_base_1 = arg_xdg_wm_base_1;
    _ = &xdg_wm_base_1;
    var surface = arg_surface;
    _ = &surface;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_wm_base_1)), XDG_WM_BASE_GET_XDG_SURFACE, &xdg_surface_interface, wl_proxy_get_version(@ptrCast(@alignCast(xdg_wm_base_1))), 0, @as(?*anyopaque, null), surface);
    return @ptrCast(@alignCast(id));
}
pub fn xdg_wm_base_pong(arg_xdg_wm_base_1: ?*struct_xdg_wm_base, arg_serial: u32) callconv(.c) void {
    var xdg_wm_base_1 = arg_xdg_wm_base_1;
    _ = &xdg_wm_base_1;
    var serial = arg_serial;
    _ = &serial;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_wm_base_1)), XDG_WM_BASE_PONG, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_wm_base_1))), 0, serial);
}
pub const XDG_POSITIONER_ERROR_INVALID_INPUT: c_int = 0;
pub const enum_xdg_positioner_error = c_uint;
pub const XDG_POSITIONER_ANCHOR_NONE: c_int = 0;
pub const XDG_POSITIONER_ANCHOR_TOP: c_int = 1;
pub const XDG_POSITIONER_ANCHOR_BOTTOM: c_int = 2;
pub const XDG_POSITIONER_ANCHOR_LEFT: c_int = 3;
pub const XDG_POSITIONER_ANCHOR_RIGHT: c_int = 4;
pub const XDG_POSITIONER_ANCHOR_TOP_LEFT: c_int = 5;
pub const XDG_POSITIONER_ANCHOR_BOTTOM_LEFT: c_int = 6;
pub const XDG_POSITIONER_ANCHOR_TOP_RIGHT: c_int = 7;
pub const XDG_POSITIONER_ANCHOR_BOTTOM_RIGHT: c_int = 8;
pub const enum_xdg_positioner_anchor = c_uint;
pub const XDG_POSITIONER_GRAVITY_NONE: c_int = 0;
pub const XDG_POSITIONER_GRAVITY_TOP: c_int = 1;
pub const XDG_POSITIONER_GRAVITY_BOTTOM: c_int = 2;
pub const XDG_POSITIONER_GRAVITY_LEFT: c_int = 3;
pub const XDG_POSITIONER_GRAVITY_RIGHT: c_int = 4;
pub const XDG_POSITIONER_GRAVITY_TOP_LEFT: c_int = 5;
pub const XDG_POSITIONER_GRAVITY_BOTTOM_LEFT: c_int = 6;
pub const XDG_POSITIONER_GRAVITY_TOP_RIGHT: c_int = 7;
pub const XDG_POSITIONER_GRAVITY_BOTTOM_RIGHT: c_int = 8;
pub const enum_xdg_positioner_gravity = c_uint;
pub const XDG_POSITIONER_CONSTRAINT_ADJUSTMENT_NONE: c_int = 0;
pub const XDG_POSITIONER_CONSTRAINT_ADJUSTMENT_SLIDE_X: c_int = 1;
pub const XDG_POSITIONER_CONSTRAINT_ADJUSTMENT_SLIDE_Y: c_int = 2;
pub const XDG_POSITIONER_CONSTRAINT_ADJUSTMENT_FLIP_X: c_int = 4;
pub const XDG_POSITIONER_CONSTRAINT_ADJUSTMENT_FLIP_Y: c_int = 8;
pub const XDG_POSITIONER_CONSTRAINT_ADJUSTMENT_RESIZE_X: c_int = 16;
pub const XDG_POSITIONER_CONSTRAINT_ADJUSTMENT_RESIZE_Y: c_int = 32;
pub const enum_xdg_positioner_constraint_adjustment = c_uint;
pub fn xdg_positioner_set_user_data(arg_xdg_positioner_1: ?*struct_xdg_positioner, arg_user_data: ?*anyopaque) callconv(.c) void {
    var xdg_positioner_1 = arg_xdg_positioner_1;
    _ = &xdg_positioner_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(xdg_positioner_1)), user_data);
}
pub fn xdg_positioner_get_user_data(arg_xdg_positioner_1: ?*struct_xdg_positioner) callconv(.c) ?*anyopaque {
    var xdg_positioner_1 = arg_xdg_positioner_1;
    _ = &xdg_positioner_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(xdg_positioner_1)));
}
pub fn xdg_positioner_get_version(arg_xdg_positioner_1: ?*struct_xdg_positioner) callconv(.c) u32 {
    var xdg_positioner_1 = arg_xdg_positioner_1;
    _ = &xdg_positioner_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(xdg_positioner_1)));
}
pub fn xdg_positioner_destroy(arg_xdg_positioner_1: ?*struct_xdg_positioner) callconv(.c) void {
    var xdg_positioner_1 = arg_xdg_positioner_1;
    _ = &xdg_positioner_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_positioner_1)), XDG_POSITIONER_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_positioner_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn xdg_positioner_set_size(arg_xdg_positioner_1: ?*struct_xdg_positioner, arg_width: i32, arg_height: i32) callconv(.c) void {
    var xdg_positioner_1 = arg_xdg_positioner_1;
    _ = &xdg_positioner_1;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_positioner_1)), XDG_POSITIONER_SET_SIZE, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_positioner_1))), 0, width, height);
}
pub fn xdg_positioner_set_anchor_rect(arg_xdg_positioner_1: ?*struct_xdg_positioner, arg_x: i32, arg_y: i32, arg_width: i32, arg_height: i32) callconv(.c) void {
    var xdg_positioner_1 = arg_xdg_positioner_1;
    _ = &xdg_positioner_1;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_positioner_1)), XDG_POSITIONER_SET_ANCHOR_RECT, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_positioner_1))), 0, x, y, width, height);
}
pub fn xdg_positioner_set_anchor(arg_xdg_positioner_1: ?*struct_xdg_positioner, arg_anchor: u32) callconv(.c) void {
    var xdg_positioner_1 = arg_xdg_positioner_1;
    _ = &xdg_positioner_1;
    var anchor = arg_anchor;
    _ = &anchor;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_positioner_1)), XDG_POSITIONER_SET_ANCHOR, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_positioner_1))), 0, anchor);
}
pub fn xdg_positioner_set_gravity(arg_xdg_positioner_1: ?*struct_xdg_positioner, arg_gravity: u32) callconv(.c) void {
    var xdg_positioner_1 = arg_xdg_positioner_1;
    _ = &xdg_positioner_1;
    var gravity = arg_gravity;
    _ = &gravity;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_positioner_1)), XDG_POSITIONER_SET_GRAVITY, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_positioner_1))), 0, gravity);
}
pub fn xdg_positioner_set_constraint_adjustment(arg_xdg_positioner_1: ?*struct_xdg_positioner, arg_constraint_adjustment: u32) callconv(.c) void {
    var xdg_positioner_1 = arg_xdg_positioner_1;
    _ = &xdg_positioner_1;
    var constraint_adjustment = arg_constraint_adjustment;
    _ = &constraint_adjustment;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_positioner_1)), XDG_POSITIONER_SET_CONSTRAINT_ADJUSTMENT, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_positioner_1))), 0, constraint_adjustment);
}
pub fn xdg_positioner_set_offset(arg_xdg_positioner_1: ?*struct_xdg_positioner, arg_x: i32, arg_y: i32) callconv(.c) void {
    var xdg_positioner_1 = arg_xdg_positioner_1;
    _ = &xdg_positioner_1;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_positioner_1)), XDG_POSITIONER_SET_OFFSET, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_positioner_1))), 0, x, y);
}
pub fn xdg_positioner_set_reactive(arg_xdg_positioner_1: ?*struct_xdg_positioner) callconv(.c) void {
    var xdg_positioner_1 = arg_xdg_positioner_1;
    _ = &xdg_positioner_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_positioner_1)), XDG_POSITIONER_SET_REACTIVE, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_positioner_1))), 0);
}
pub fn xdg_positioner_set_parent_size(arg_xdg_positioner_1: ?*struct_xdg_positioner, arg_parent_width: i32, arg_parent_height: i32) callconv(.c) void {
    var xdg_positioner_1 = arg_xdg_positioner_1;
    _ = &xdg_positioner_1;
    var parent_width = arg_parent_width;
    _ = &parent_width;
    var parent_height = arg_parent_height;
    _ = &parent_height;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_positioner_1)), XDG_POSITIONER_SET_PARENT_SIZE, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_positioner_1))), 0, parent_width, parent_height);
}
pub fn xdg_positioner_set_parent_configure(arg_xdg_positioner_1: ?*struct_xdg_positioner, arg_serial: u32) callconv(.c) void {
    var xdg_positioner_1 = arg_xdg_positioner_1;
    _ = &xdg_positioner_1;
    var serial = arg_serial;
    _ = &serial;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_positioner_1)), XDG_POSITIONER_SET_PARENT_CONFIGURE, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_positioner_1))), 0, serial);
}
pub const XDG_SURFACE_ERROR_NOT_CONSTRUCTED: c_int = 1;
pub const XDG_SURFACE_ERROR_ALREADY_CONSTRUCTED: c_int = 2;
pub const XDG_SURFACE_ERROR_UNCONFIGURED_BUFFER: c_int = 3;
pub const XDG_SURFACE_ERROR_INVALID_SERIAL: c_int = 4;
pub const XDG_SURFACE_ERROR_INVALID_SIZE: c_int = 5;
pub const XDG_SURFACE_ERROR_DEFUNCT_ROLE_OBJECT: c_int = 6;
pub const enum_xdg_surface_error = c_uint;
pub const struct_xdg_surface_listener = extern struct {
    configure: ?*const fn (data: ?*anyopaque, xdg_surface: ?*struct_xdg_surface, serial: u32) callconv(.c) void = null,
};
pub fn xdg_surface_add_listener(arg_xdg_surface_1: ?*struct_xdg_surface, arg_listener: [*c]const struct_xdg_surface_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var xdg_surface_1 = arg_xdg_surface_1;
    _ = &xdg_surface_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(xdg_surface_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn xdg_surface_set_user_data(arg_xdg_surface_1: ?*struct_xdg_surface, arg_user_data: ?*anyopaque) callconv(.c) void {
    var xdg_surface_1 = arg_xdg_surface_1;
    _ = &xdg_surface_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(xdg_surface_1)), user_data);
}
pub fn xdg_surface_get_user_data(arg_xdg_surface_1: ?*struct_xdg_surface) callconv(.c) ?*anyopaque {
    var xdg_surface_1 = arg_xdg_surface_1;
    _ = &xdg_surface_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(xdg_surface_1)));
}
pub fn xdg_surface_get_version(arg_xdg_surface_1: ?*struct_xdg_surface) callconv(.c) u32 {
    var xdg_surface_1 = arg_xdg_surface_1;
    _ = &xdg_surface_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(xdg_surface_1)));
}
pub fn xdg_surface_destroy(arg_xdg_surface_1: ?*struct_xdg_surface) callconv(.c) void {
    var xdg_surface_1 = arg_xdg_surface_1;
    _ = &xdg_surface_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_surface_1)), XDG_SURFACE_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_surface_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn xdg_surface_get_toplevel(arg_xdg_surface_1: ?*struct_xdg_surface) callconv(.c) ?*struct_xdg_toplevel {
    var xdg_surface_1 = arg_xdg_surface_1;
    _ = &xdg_surface_1;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_surface_1)), XDG_SURFACE_GET_TOPLEVEL, &xdg_toplevel_interface, wl_proxy_get_version(@ptrCast(@alignCast(xdg_surface_1))), 0, @as(?*anyopaque, null));
    return @ptrCast(@alignCast(id));
}
pub fn xdg_surface_get_popup(arg_xdg_surface_1: ?*struct_xdg_surface, arg_parent: ?*struct_xdg_surface, arg_positioner: ?*struct_xdg_positioner) callconv(.c) ?*struct_xdg_popup {
    var xdg_surface_1 = arg_xdg_surface_1;
    _ = &xdg_surface_1;
    var parent = arg_parent;
    _ = &parent;
    var positioner = arg_positioner;
    _ = &positioner;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_surface_1)), XDG_SURFACE_GET_POPUP, &xdg_popup_interface, wl_proxy_get_version(@ptrCast(@alignCast(xdg_surface_1))), 0, @as(?*anyopaque, null), parent, positioner);
    return @ptrCast(@alignCast(id));
}
pub fn xdg_surface_set_window_geometry(arg_xdg_surface_1: ?*struct_xdg_surface, arg_x: i32, arg_y: i32, arg_width: i32, arg_height: i32) callconv(.c) void {
    var xdg_surface_1 = arg_xdg_surface_1;
    _ = &xdg_surface_1;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_surface_1)), XDG_SURFACE_SET_WINDOW_GEOMETRY, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_surface_1))), 0, x, y, width, height);
}
pub fn xdg_surface_ack_configure(arg_xdg_surface_1: ?*struct_xdg_surface, arg_serial: u32) callconv(.c) void {
    var xdg_surface_1 = arg_xdg_surface_1;
    _ = &xdg_surface_1;
    var serial = arg_serial;
    _ = &serial;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_surface_1)), XDG_SURFACE_ACK_CONFIGURE, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_surface_1))), 0, serial);
}
pub const XDG_TOPLEVEL_ERROR_INVALID_RESIZE_EDGE: c_int = 0;
pub const XDG_TOPLEVEL_ERROR_INVALID_PARENT: c_int = 1;
pub const XDG_TOPLEVEL_ERROR_INVALID_SIZE: c_int = 2;
pub const enum_xdg_toplevel_error = c_uint;
pub const XDG_TOPLEVEL_RESIZE_EDGE_NONE: c_int = 0;
pub const XDG_TOPLEVEL_RESIZE_EDGE_TOP: c_int = 1;
pub const XDG_TOPLEVEL_RESIZE_EDGE_BOTTOM: c_int = 2;
pub const XDG_TOPLEVEL_RESIZE_EDGE_LEFT: c_int = 4;
pub const XDG_TOPLEVEL_RESIZE_EDGE_TOP_LEFT: c_int = 5;
pub const XDG_TOPLEVEL_RESIZE_EDGE_BOTTOM_LEFT: c_int = 6;
pub const XDG_TOPLEVEL_RESIZE_EDGE_RIGHT: c_int = 8;
pub const XDG_TOPLEVEL_RESIZE_EDGE_TOP_RIGHT: c_int = 9;
pub const XDG_TOPLEVEL_RESIZE_EDGE_BOTTOM_RIGHT: c_int = 10;
pub const enum_xdg_toplevel_resize_edge = c_uint;
pub const XDG_TOPLEVEL_STATE_MAXIMIZED: c_int = 1;
pub const XDG_TOPLEVEL_STATE_FULLSCREEN: c_int = 2;
pub const XDG_TOPLEVEL_STATE_RESIZING: c_int = 3;
pub const XDG_TOPLEVEL_STATE_ACTIVATED: c_int = 4;
pub const XDG_TOPLEVEL_STATE_TILED_LEFT: c_int = 5;
pub const XDG_TOPLEVEL_STATE_TILED_RIGHT: c_int = 6;
pub const XDG_TOPLEVEL_STATE_TILED_TOP: c_int = 7;
pub const XDG_TOPLEVEL_STATE_TILED_BOTTOM: c_int = 8;
pub const XDG_TOPLEVEL_STATE_SUSPENDED: c_int = 9;
pub const XDG_TOPLEVEL_STATE_CONSTRAINED_LEFT: c_int = 10;
pub const XDG_TOPLEVEL_STATE_CONSTRAINED_RIGHT: c_int = 11;
pub const XDG_TOPLEVEL_STATE_CONSTRAINED_TOP: c_int = 12;
pub const XDG_TOPLEVEL_STATE_CONSTRAINED_BOTTOM: c_int = 13;
pub const enum_xdg_toplevel_state = c_uint;
pub const XDG_TOPLEVEL_WM_CAPABILITIES_WINDOW_MENU: c_int = 1;
pub const XDG_TOPLEVEL_WM_CAPABILITIES_MAXIMIZE: c_int = 2;
pub const XDG_TOPLEVEL_WM_CAPABILITIES_FULLSCREEN: c_int = 3;
pub const XDG_TOPLEVEL_WM_CAPABILITIES_MINIMIZE: c_int = 4;
pub const enum_xdg_toplevel_wm_capabilities = c_uint;
pub const struct_xdg_toplevel_listener = extern struct {
    configure: ?*const fn (data: ?*anyopaque, xdg_toplevel: ?*struct_xdg_toplevel, width: i32, height: i32, states: [*c]struct_wl_array) callconv(.c) void = null,
    close: ?*const fn (data: ?*anyopaque, xdg_toplevel: ?*struct_xdg_toplevel) callconv(.c) void = null,
    configure_bounds: ?*const fn (data: ?*anyopaque, xdg_toplevel: ?*struct_xdg_toplevel, width: i32, height: i32) callconv(.c) void = null,
    wm_capabilities: ?*const fn (data: ?*anyopaque, xdg_toplevel: ?*struct_xdg_toplevel, capabilities: [*c]struct_wl_array) callconv(.c) void = null,
};
pub fn xdg_toplevel_add_listener(arg_xdg_toplevel_1: ?*struct_xdg_toplevel, arg_listener: [*c]const struct_xdg_toplevel_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var xdg_toplevel_1 = arg_xdg_toplevel_1;
    _ = &xdg_toplevel_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(xdg_toplevel_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn xdg_toplevel_set_user_data(arg_xdg_toplevel_1: ?*struct_xdg_toplevel, arg_user_data: ?*anyopaque) callconv(.c) void {
    var xdg_toplevel_1 = arg_xdg_toplevel_1;
    _ = &xdg_toplevel_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(xdg_toplevel_1)), user_data);
}
pub fn xdg_toplevel_get_user_data(arg_xdg_toplevel_1: ?*struct_xdg_toplevel) callconv(.c) ?*anyopaque {
    var xdg_toplevel_1 = arg_xdg_toplevel_1;
    _ = &xdg_toplevel_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(xdg_toplevel_1)));
}
pub fn xdg_toplevel_get_version(arg_xdg_toplevel_1: ?*struct_xdg_toplevel) callconv(.c) u32 {
    var xdg_toplevel_1 = arg_xdg_toplevel_1;
    _ = &xdg_toplevel_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(xdg_toplevel_1)));
}
pub fn xdg_toplevel_destroy(arg_xdg_toplevel_1: ?*struct_xdg_toplevel) callconv(.c) void {
    var xdg_toplevel_1 = arg_xdg_toplevel_1;
    _ = &xdg_toplevel_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_toplevel_1)), XDG_TOPLEVEL_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_toplevel_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn xdg_toplevel_set_parent(arg_xdg_toplevel_1: ?*struct_xdg_toplevel, arg_parent: ?*struct_xdg_toplevel) callconv(.c) void {
    var xdg_toplevel_1 = arg_xdg_toplevel_1;
    _ = &xdg_toplevel_1;
    var parent = arg_parent;
    _ = &parent;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_toplevel_1)), XDG_TOPLEVEL_SET_PARENT, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_toplevel_1))), 0, parent);
}
pub fn xdg_toplevel_set_title(arg_xdg_toplevel_1: ?*struct_xdg_toplevel, arg_title: [*c]const u8) callconv(.c) void {
    var xdg_toplevel_1 = arg_xdg_toplevel_1;
    _ = &xdg_toplevel_1;
    var title = arg_title;
    _ = &title;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_toplevel_1)), XDG_TOPLEVEL_SET_TITLE, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_toplevel_1))), 0, title);
}
pub fn xdg_toplevel_set_app_id(arg_xdg_toplevel_1: ?*struct_xdg_toplevel, arg_app_id: [*c]const u8) callconv(.c) void {
    var xdg_toplevel_1 = arg_xdg_toplevel_1;
    _ = &xdg_toplevel_1;
    var app_id = arg_app_id;
    _ = &app_id;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_toplevel_1)), XDG_TOPLEVEL_SET_APP_ID, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_toplevel_1))), 0, app_id);
}
pub fn xdg_toplevel_show_window_menu(arg_xdg_toplevel_1: ?*struct_xdg_toplevel, arg_seat: ?*struct_wl_seat, arg_serial: u32, arg_x: i32, arg_y: i32) callconv(.c) void {
    var xdg_toplevel_1 = arg_xdg_toplevel_1;
    _ = &xdg_toplevel_1;
    var seat = arg_seat;
    _ = &seat;
    var serial = arg_serial;
    _ = &serial;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_toplevel_1)), XDG_TOPLEVEL_SHOW_WINDOW_MENU, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_toplevel_1))), 0, seat, serial, x, y);
}
pub fn xdg_toplevel_move(arg_xdg_toplevel_1: ?*struct_xdg_toplevel, arg_seat: ?*struct_wl_seat, arg_serial: u32) callconv(.c) void {
    var xdg_toplevel_1 = arg_xdg_toplevel_1;
    _ = &xdg_toplevel_1;
    var seat = arg_seat;
    _ = &seat;
    var serial = arg_serial;
    _ = &serial;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_toplevel_1)), XDG_TOPLEVEL_MOVE, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_toplevel_1))), 0, seat, serial);
}
pub fn xdg_toplevel_resize(arg_xdg_toplevel_1: ?*struct_xdg_toplevel, arg_seat: ?*struct_wl_seat, arg_serial: u32, arg_edges: u32) callconv(.c) void {
    var xdg_toplevel_1 = arg_xdg_toplevel_1;
    _ = &xdg_toplevel_1;
    var seat = arg_seat;
    _ = &seat;
    var serial = arg_serial;
    _ = &serial;
    var edges = arg_edges;
    _ = &edges;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_toplevel_1)), XDG_TOPLEVEL_RESIZE, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_toplevel_1))), 0, seat, serial, edges);
}
pub fn xdg_toplevel_set_max_size(arg_xdg_toplevel_1: ?*struct_xdg_toplevel, arg_width: i32, arg_height: i32) callconv(.c) void {
    var xdg_toplevel_1 = arg_xdg_toplevel_1;
    _ = &xdg_toplevel_1;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_toplevel_1)), XDG_TOPLEVEL_SET_MAX_SIZE, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_toplevel_1))), 0, width, height);
}
pub fn xdg_toplevel_set_min_size(arg_xdg_toplevel_1: ?*struct_xdg_toplevel, arg_width: i32, arg_height: i32) callconv(.c) void {
    var xdg_toplevel_1 = arg_xdg_toplevel_1;
    _ = &xdg_toplevel_1;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_toplevel_1)), XDG_TOPLEVEL_SET_MIN_SIZE, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_toplevel_1))), 0, width, height);
}
pub fn xdg_toplevel_set_maximized(arg_xdg_toplevel_1: ?*struct_xdg_toplevel) callconv(.c) void {
    var xdg_toplevel_1 = arg_xdg_toplevel_1;
    _ = &xdg_toplevel_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_toplevel_1)), XDG_TOPLEVEL_SET_MAXIMIZED, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_toplevel_1))), 0);
}
pub fn xdg_toplevel_unset_maximized(arg_xdg_toplevel_1: ?*struct_xdg_toplevel) callconv(.c) void {
    var xdg_toplevel_1 = arg_xdg_toplevel_1;
    _ = &xdg_toplevel_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_toplevel_1)), XDG_TOPLEVEL_UNSET_MAXIMIZED, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_toplevel_1))), 0);
}
pub fn xdg_toplevel_set_fullscreen(arg_xdg_toplevel_1: ?*struct_xdg_toplevel, arg_output: ?*struct_wl_output) callconv(.c) void {
    var xdg_toplevel_1 = arg_xdg_toplevel_1;
    _ = &xdg_toplevel_1;
    var output = arg_output;
    _ = &output;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_toplevel_1)), XDG_TOPLEVEL_SET_FULLSCREEN, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_toplevel_1))), 0, output);
}
pub fn xdg_toplevel_unset_fullscreen(arg_xdg_toplevel_1: ?*struct_xdg_toplevel) callconv(.c) void {
    var xdg_toplevel_1 = arg_xdg_toplevel_1;
    _ = &xdg_toplevel_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_toplevel_1)), XDG_TOPLEVEL_UNSET_FULLSCREEN, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_toplevel_1))), 0);
}
pub fn xdg_toplevel_set_minimized(arg_xdg_toplevel_1: ?*struct_xdg_toplevel) callconv(.c) void {
    var xdg_toplevel_1 = arg_xdg_toplevel_1;
    _ = &xdg_toplevel_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_toplevel_1)), XDG_TOPLEVEL_SET_MINIMIZED, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_toplevel_1))), 0);
}
pub const XDG_POPUP_ERROR_INVALID_GRAB: c_int = 0;
pub const enum_xdg_popup_error = c_uint;
pub const struct_xdg_popup_listener = extern struct {
    configure: ?*const fn (data: ?*anyopaque, xdg_popup: ?*struct_xdg_popup, x: i32, y: i32, width: i32, height: i32) callconv(.c) void = null,
    popup_done: ?*const fn (data: ?*anyopaque, xdg_popup: ?*struct_xdg_popup) callconv(.c) void = null,
    repositioned: ?*const fn (data: ?*anyopaque, xdg_popup: ?*struct_xdg_popup, token: u32) callconv(.c) void = null,
};
pub fn xdg_popup_add_listener(arg_xdg_popup_1: ?*struct_xdg_popup, arg_listener: [*c]const struct_xdg_popup_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var xdg_popup_1 = arg_xdg_popup_1;
    _ = &xdg_popup_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(xdg_popup_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn xdg_popup_set_user_data(arg_xdg_popup_1: ?*struct_xdg_popup, arg_user_data: ?*anyopaque) callconv(.c) void {
    var xdg_popup_1 = arg_xdg_popup_1;
    _ = &xdg_popup_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(xdg_popup_1)), user_data);
}
pub fn xdg_popup_get_user_data(arg_xdg_popup_1: ?*struct_xdg_popup) callconv(.c) ?*anyopaque {
    var xdg_popup_1 = arg_xdg_popup_1;
    _ = &xdg_popup_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(xdg_popup_1)));
}
pub fn xdg_popup_get_version(arg_xdg_popup_1: ?*struct_xdg_popup) callconv(.c) u32 {
    var xdg_popup_1 = arg_xdg_popup_1;
    _ = &xdg_popup_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(xdg_popup_1)));
}
pub fn xdg_popup_destroy(arg_xdg_popup_1: ?*struct_xdg_popup) callconv(.c) void {
    var xdg_popup_1 = arg_xdg_popup_1;
    _ = &xdg_popup_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_popup_1)), XDG_POPUP_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_popup_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn xdg_popup_grab(arg_xdg_popup_1: ?*struct_xdg_popup, arg_seat: ?*struct_wl_seat, arg_serial: u32) callconv(.c) void {
    var xdg_popup_1 = arg_xdg_popup_1;
    _ = &xdg_popup_1;
    var seat = arg_seat;
    _ = &seat;
    var serial = arg_serial;
    _ = &serial;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_popup_1)), XDG_POPUP_GRAB, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_popup_1))), 0, seat, serial);
}
pub fn xdg_popup_reposition(arg_xdg_popup_1: ?*struct_xdg_popup, arg_positioner: ?*struct_xdg_positioner, arg_token: u32) callconv(.c) void {
    var xdg_popup_1 = arg_xdg_popup_1;
    _ = &xdg_popup_1;
    var positioner = arg_positioner;
    _ = &positioner;
    var token = arg_token;
    _ = &token;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(xdg_popup_1)), XDG_POPUP_REPOSITION, null, wl_proxy_get_version(@ptrCast(@alignCast(xdg_popup_1))), 0, positioner, token);
}
pub const struct_zxdg_decoration_manager_v1 = opaque {
    pub const zxdg_decoration_manager_v1_set_user_data = __root.zxdg_decoration_manager_v1_set_user_data;
    pub const zxdg_decoration_manager_v1_get_user_data = __root.zxdg_decoration_manager_v1_get_user_data;
    pub const zxdg_decoration_manager_v1_get_version = __root.zxdg_decoration_manager_v1_get_version;
    pub const zxdg_decoration_manager_v1_destroy = __root.zxdg_decoration_manager_v1_destroy;
    pub const zxdg_decoration_manager_v1_get_toplevel_decoration = __root.zxdg_decoration_manager_v1_get_toplevel_decoration;
    pub const set_user_data = __root.zxdg_decoration_manager_v1_set_user_data;
    pub const get_user_data = __root.zxdg_decoration_manager_v1_get_user_data;
    pub const get_version = __root.zxdg_decoration_manager_v1_get_version;
    pub const destroy = __root.zxdg_decoration_manager_v1_destroy;
    pub const get_toplevel_decoration = __root.zxdg_decoration_manager_v1_get_toplevel_decoration;
};
pub const struct_zxdg_toplevel_decoration_v1 = opaque {
    pub const zxdg_toplevel_decoration_v1_add_listener = __root.zxdg_toplevel_decoration_v1_add_listener;
    pub const zxdg_toplevel_decoration_v1_set_user_data = __root.zxdg_toplevel_decoration_v1_set_user_data;
    pub const zxdg_toplevel_decoration_v1_get_user_data = __root.zxdg_toplevel_decoration_v1_get_user_data;
    pub const zxdg_toplevel_decoration_v1_get_version = __root.zxdg_toplevel_decoration_v1_get_version;
    pub const zxdg_toplevel_decoration_v1_destroy = __root.zxdg_toplevel_decoration_v1_destroy;
    pub const zxdg_toplevel_decoration_v1_set_mode = __root.zxdg_toplevel_decoration_v1_set_mode;
    pub const zxdg_toplevel_decoration_v1_unset_mode = __root.zxdg_toplevel_decoration_v1_unset_mode;
    pub const add_listener = __root.zxdg_toplevel_decoration_v1_add_listener;
    pub const set_user_data = __root.zxdg_toplevel_decoration_v1_set_user_data;
    pub const get_user_data = __root.zxdg_toplevel_decoration_v1_get_user_data;
    pub const get_version = __root.zxdg_toplevel_decoration_v1_get_version;
    pub const destroy = __root.zxdg_toplevel_decoration_v1_destroy;
    pub const set_mode = __root.zxdg_toplevel_decoration_v1_set_mode;
    pub const unset_mode = __root.zxdg_toplevel_decoration_v1_unset_mode;
};
pub extern const zxdg_decoration_manager_v1_interface: struct_wl_interface;
pub extern const zxdg_toplevel_decoration_v1_interface: struct_wl_interface;
pub fn zxdg_decoration_manager_v1_set_user_data(arg_zxdg_decoration_manager_v1_1: ?*struct_zxdg_decoration_manager_v1, arg_user_data: ?*anyopaque) callconv(.c) void {
    var zxdg_decoration_manager_v1_1 = arg_zxdg_decoration_manager_v1_1;
    _ = &zxdg_decoration_manager_v1_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(zxdg_decoration_manager_v1_1)), user_data);
}
pub fn zxdg_decoration_manager_v1_get_user_data(arg_zxdg_decoration_manager_v1_1: ?*struct_zxdg_decoration_manager_v1) callconv(.c) ?*anyopaque {
    var zxdg_decoration_manager_v1_1 = arg_zxdg_decoration_manager_v1_1;
    _ = &zxdg_decoration_manager_v1_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(zxdg_decoration_manager_v1_1)));
}
pub fn zxdg_decoration_manager_v1_get_version(arg_zxdg_decoration_manager_v1_1: ?*struct_zxdg_decoration_manager_v1) callconv(.c) u32 {
    var zxdg_decoration_manager_v1_1 = arg_zxdg_decoration_manager_v1_1;
    _ = &zxdg_decoration_manager_v1_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(zxdg_decoration_manager_v1_1)));
}
pub fn zxdg_decoration_manager_v1_destroy(arg_zxdg_decoration_manager_v1_1: ?*struct_zxdg_decoration_manager_v1) callconv(.c) void {
    var zxdg_decoration_manager_v1_1 = arg_zxdg_decoration_manager_v1_1;
    _ = &zxdg_decoration_manager_v1_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zxdg_decoration_manager_v1_1)), ZXDG_DECORATION_MANAGER_V1_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(zxdg_decoration_manager_v1_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn zxdg_decoration_manager_v1_get_toplevel_decoration(arg_zxdg_decoration_manager_v1_1: ?*struct_zxdg_decoration_manager_v1, arg_toplevel: ?*struct_xdg_toplevel) callconv(.c) ?*struct_zxdg_toplevel_decoration_v1 {
    var zxdg_decoration_manager_v1_1 = arg_zxdg_decoration_manager_v1_1;
    _ = &zxdg_decoration_manager_v1_1;
    var toplevel = arg_toplevel;
    _ = &toplevel;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(zxdg_decoration_manager_v1_1)), ZXDG_DECORATION_MANAGER_V1_GET_TOPLEVEL_DECORATION, &zxdg_toplevel_decoration_v1_interface, wl_proxy_get_version(@ptrCast(@alignCast(zxdg_decoration_manager_v1_1))), 0, @as(?*anyopaque, null), toplevel);
    return @ptrCast(@alignCast(id));
}
pub const ZXDG_TOPLEVEL_DECORATION_V1_ERROR_UNCONFIGURED_BUFFER: c_int = 0;
pub const ZXDG_TOPLEVEL_DECORATION_V1_ERROR_ALREADY_CONSTRUCTED: c_int = 1;
pub const ZXDG_TOPLEVEL_DECORATION_V1_ERROR_ORPHANED: c_int = 2;
pub const ZXDG_TOPLEVEL_DECORATION_V1_ERROR_INVALID_MODE: c_int = 3;
pub const enum_zxdg_toplevel_decoration_v1_error = c_uint;
pub const ZXDG_TOPLEVEL_DECORATION_V1_MODE_CLIENT_SIDE: c_int = 1;
pub const ZXDG_TOPLEVEL_DECORATION_V1_MODE_SERVER_SIDE: c_int = 2;
pub const enum_zxdg_toplevel_decoration_v1_mode = c_uint;
pub const struct_zxdg_toplevel_decoration_v1_listener = extern struct {
    configure: ?*const fn (data: ?*anyopaque, zxdg_toplevel_decoration_v1: ?*struct_zxdg_toplevel_decoration_v1, mode: u32) callconv(.c) void = null,
};
pub fn zxdg_toplevel_decoration_v1_add_listener(arg_zxdg_toplevel_decoration_v1_1: ?*struct_zxdg_toplevel_decoration_v1, arg_listener: [*c]const struct_zxdg_toplevel_decoration_v1_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var zxdg_toplevel_decoration_v1_1 = arg_zxdg_toplevel_decoration_v1_1;
    _ = &zxdg_toplevel_decoration_v1_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(zxdg_toplevel_decoration_v1_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn zxdg_toplevel_decoration_v1_set_user_data(arg_zxdg_toplevel_decoration_v1_1: ?*struct_zxdg_toplevel_decoration_v1, arg_user_data: ?*anyopaque) callconv(.c) void {
    var zxdg_toplevel_decoration_v1_1 = arg_zxdg_toplevel_decoration_v1_1;
    _ = &zxdg_toplevel_decoration_v1_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(zxdg_toplevel_decoration_v1_1)), user_data);
}
pub fn zxdg_toplevel_decoration_v1_get_user_data(arg_zxdg_toplevel_decoration_v1_1: ?*struct_zxdg_toplevel_decoration_v1) callconv(.c) ?*anyopaque {
    var zxdg_toplevel_decoration_v1_1 = arg_zxdg_toplevel_decoration_v1_1;
    _ = &zxdg_toplevel_decoration_v1_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(zxdg_toplevel_decoration_v1_1)));
}
pub fn zxdg_toplevel_decoration_v1_get_version(arg_zxdg_toplevel_decoration_v1_1: ?*struct_zxdg_toplevel_decoration_v1) callconv(.c) u32 {
    var zxdg_toplevel_decoration_v1_1 = arg_zxdg_toplevel_decoration_v1_1;
    _ = &zxdg_toplevel_decoration_v1_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(zxdg_toplevel_decoration_v1_1)));
}
pub fn zxdg_toplevel_decoration_v1_destroy(arg_zxdg_toplevel_decoration_v1_1: ?*struct_zxdg_toplevel_decoration_v1) callconv(.c) void {
    var zxdg_toplevel_decoration_v1_1 = arg_zxdg_toplevel_decoration_v1_1;
    _ = &zxdg_toplevel_decoration_v1_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zxdg_toplevel_decoration_v1_1)), ZXDG_TOPLEVEL_DECORATION_V1_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(zxdg_toplevel_decoration_v1_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn zxdg_toplevel_decoration_v1_set_mode(arg_zxdg_toplevel_decoration_v1_1: ?*struct_zxdg_toplevel_decoration_v1, arg_mode: u32) callconv(.c) void {
    var zxdg_toplevel_decoration_v1_1 = arg_zxdg_toplevel_decoration_v1_1;
    _ = &zxdg_toplevel_decoration_v1_1;
    var mode = arg_mode;
    _ = &mode;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zxdg_toplevel_decoration_v1_1)), ZXDG_TOPLEVEL_DECORATION_V1_SET_MODE, null, wl_proxy_get_version(@ptrCast(@alignCast(zxdg_toplevel_decoration_v1_1))), 0, mode);
}
pub fn zxdg_toplevel_decoration_v1_unset_mode(arg_zxdg_toplevel_decoration_v1_1: ?*struct_zxdg_toplevel_decoration_v1) callconv(.c) void {
    var zxdg_toplevel_decoration_v1_1 = arg_zxdg_toplevel_decoration_v1_1;
    _ = &zxdg_toplevel_decoration_v1_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zxdg_toplevel_decoration_v1_1)), ZXDG_TOPLEVEL_DECORATION_V1_UNSET_MODE, null, wl_proxy_get_version(@ptrCast(@alignCast(zxdg_toplevel_decoration_v1_1))), 0);
}
pub const struct_wp_fractional_scale_manager_v1 = opaque {
    pub const wp_fractional_scale_manager_v1_set_user_data = __root.wp_fractional_scale_manager_v1_set_user_data;
    pub const wp_fractional_scale_manager_v1_get_user_data = __root.wp_fractional_scale_manager_v1_get_user_data;
    pub const wp_fractional_scale_manager_v1_get_version = __root.wp_fractional_scale_manager_v1_get_version;
    pub const wp_fractional_scale_manager_v1_destroy = __root.wp_fractional_scale_manager_v1_destroy;
    pub const wp_fractional_scale_manager_v1_get_fractional_scale = __root.wp_fractional_scale_manager_v1_get_fractional_scale;
    pub const set_user_data = __root.wp_fractional_scale_manager_v1_set_user_data;
    pub const get_user_data = __root.wp_fractional_scale_manager_v1_get_user_data;
    pub const get_version = __root.wp_fractional_scale_manager_v1_get_version;
    pub const destroy = __root.wp_fractional_scale_manager_v1_destroy;
    pub const get_fractional_scale = __root.wp_fractional_scale_manager_v1_get_fractional_scale;
};
pub const struct_wp_fractional_scale_v1 = opaque {
    pub const wp_fractional_scale_v1_add_listener = __root.wp_fractional_scale_v1_add_listener;
    pub const wp_fractional_scale_v1_set_user_data = __root.wp_fractional_scale_v1_set_user_data;
    pub const wp_fractional_scale_v1_get_user_data = __root.wp_fractional_scale_v1_get_user_data;
    pub const wp_fractional_scale_v1_get_version = __root.wp_fractional_scale_v1_get_version;
    pub const wp_fractional_scale_v1_destroy = __root.wp_fractional_scale_v1_destroy;
    pub const add_listener = __root.wp_fractional_scale_v1_add_listener;
    pub const set_user_data = __root.wp_fractional_scale_v1_set_user_data;
    pub const get_user_data = __root.wp_fractional_scale_v1_get_user_data;
    pub const get_version = __root.wp_fractional_scale_v1_get_version;
    pub const destroy = __root.wp_fractional_scale_v1_destroy;
};
pub extern const wp_fractional_scale_manager_v1_interface: struct_wl_interface;
pub extern const wp_fractional_scale_v1_interface: struct_wl_interface;
pub const WP_FRACTIONAL_SCALE_MANAGER_V1_ERROR_FRACTIONAL_SCALE_EXISTS: c_int = 0;
pub const enum_wp_fractional_scale_manager_v1_error = c_uint;
pub fn wp_fractional_scale_manager_v1_set_user_data(arg_wp_fractional_scale_manager_v1_1: ?*struct_wp_fractional_scale_manager_v1, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wp_fractional_scale_manager_v1_1 = arg_wp_fractional_scale_manager_v1_1;
    _ = &wp_fractional_scale_manager_v1_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wp_fractional_scale_manager_v1_1)), user_data);
}
pub fn wp_fractional_scale_manager_v1_get_user_data(arg_wp_fractional_scale_manager_v1_1: ?*struct_wp_fractional_scale_manager_v1) callconv(.c) ?*anyopaque {
    var wp_fractional_scale_manager_v1_1 = arg_wp_fractional_scale_manager_v1_1;
    _ = &wp_fractional_scale_manager_v1_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wp_fractional_scale_manager_v1_1)));
}
pub fn wp_fractional_scale_manager_v1_get_version(arg_wp_fractional_scale_manager_v1_1: ?*struct_wp_fractional_scale_manager_v1) callconv(.c) u32 {
    var wp_fractional_scale_manager_v1_1 = arg_wp_fractional_scale_manager_v1_1;
    _ = &wp_fractional_scale_manager_v1_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wp_fractional_scale_manager_v1_1)));
}
pub fn wp_fractional_scale_manager_v1_destroy(arg_wp_fractional_scale_manager_v1_1: ?*struct_wp_fractional_scale_manager_v1) callconv(.c) void {
    var wp_fractional_scale_manager_v1_1 = arg_wp_fractional_scale_manager_v1_1;
    _ = &wp_fractional_scale_manager_v1_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wp_fractional_scale_manager_v1_1)), WP_FRACTIONAL_SCALE_MANAGER_V1_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(wp_fractional_scale_manager_v1_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn wp_fractional_scale_manager_v1_get_fractional_scale(arg_wp_fractional_scale_manager_v1_1: ?*struct_wp_fractional_scale_manager_v1, arg_surface: ?*struct_wl_surface) callconv(.c) ?*struct_wp_fractional_scale_v1 {
    var wp_fractional_scale_manager_v1_1 = arg_wp_fractional_scale_manager_v1_1;
    _ = &wp_fractional_scale_manager_v1_1;
    var surface = arg_surface;
    _ = &surface;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wp_fractional_scale_manager_v1_1)), WP_FRACTIONAL_SCALE_MANAGER_V1_GET_FRACTIONAL_SCALE, &wp_fractional_scale_v1_interface, wl_proxy_get_version(@ptrCast(@alignCast(wp_fractional_scale_manager_v1_1))), 0, @as(?*anyopaque, null), surface);
    return @ptrCast(@alignCast(id));
}
pub const struct_wp_fractional_scale_v1_listener = extern struct {
    preferred_scale: ?*const fn (data: ?*anyopaque, wp_fractional_scale_v1: ?*struct_wp_fractional_scale_v1, scale: u32) callconv(.c) void = null,
};
pub fn wp_fractional_scale_v1_add_listener(arg_wp_fractional_scale_v1_1: ?*struct_wp_fractional_scale_v1, arg_listener: [*c]const struct_wp_fractional_scale_v1_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var wp_fractional_scale_v1_1 = arg_wp_fractional_scale_v1_1;
    _ = &wp_fractional_scale_v1_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(wp_fractional_scale_v1_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn wp_fractional_scale_v1_set_user_data(arg_wp_fractional_scale_v1_1: ?*struct_wp_fractional_scale_v1, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wp_fractional_scale_v1_1 = arg_wp_fractional_scale_v1_1;
    _ = &wp_fractional_scale_v1_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wp_fractional_scale_v1_1)), user_data);
}
pub fn wp_fractional_scale_v1_get_user_data(arg_wp_fractional_scale_v1_1: ?*struct_wp_fractional_scale_v1) callconv(.c) ?*anyopaque {
    var wp_fractional_scale_v1_1 = arg_wp_fractional_scale_v1_1;
    _ = &wp_fractional_scale_v1_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wp_fractional_scale_v1_1)));
}
pub fn wp_fractional_scale_v1_get_version(arg_wp_fractional_scale_v1_1: ?*struct_wp_fractional_scale_v1) callconv(.c) u32 {
    var wp_fractional_scale_v1_1 = arg_wp_fractional_scale_v1_1;
    _ = &wp_fractional_scale_v1_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wp_fractional_scale_v1_1)));
}
pub fn wp_fractional_scale_v1_destroy(arg_wp_fractional_scale_v1_1: ?*struct_wp_fractional_scale_v1) callconv(.c) void {
    var wp_fractional_scale_v1_1 = arg_wp_fractional_scale_v1_1;
    _ = &wp_fractional_scale_v1_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wp_fractional_scale_v1_1)), WP_FRACTIONAL_SCALE_V1_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(wp_fractional_scale_v1_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub const struct_wp_viewport = opaque {
    pub const wp_viewport_set_user_data = __root.wp_viewport_set_user_data;
    pub const wp_viewport_get_user_data = __root.wp_viewport_get_user_data;
    pub const wp_viewport_get_version = __root.wp_viewport_get_version;
    pub const wp_viewport_destroy = __root.wp_viewport_destroy;
    pub const wp_viewport_set_source = __root.wp_viewport_set_source;
    pub const wp_viewport_set_destination = __root.wp_viewport_set_destination;
    pub const set_user_data = __root.wp_viewport_set_user_data;
    pub const get_user_data = __root.wp_viewport_get_user_data;
    pub const get_version = __root.wp_viewport_get_version;
    pub const destroy = __root.wp_viewport_destroy;
    pub const set_source = __root.wp_viewport_set_source;
    pub const set_destination = __root.wp_viewport_set_destination;
};
pub const struct_wp_viewporter = opaque {
    pub const wp_viewporter_set_user_data = __root.wp_viewporter_set_user_data;
    pub const wp_viewporter_get_user_data = __root.wp_viewporter_get_user_data;
    pub const wp_viewporter_get_version = __root.wp_viewporter_get_version;
    pub const wp_viewporter_destroy = __root.wp_viewporter_destroy;
    pub const wp_viewporter_get_viewport = __root.wp_viewporter_get_viewport;
    pub const set_user_data = __root.wp_viewporter_set_user_data;
    pub const get_user_data = __root.wp_viewporter_get_user_data;
    pub const get_version = __root.wp_viewporter_get_version;
    pub const destroy = __root.wp_viewporter_destroy;
    pub const get_viewport = __root.wp_viewporter_get_viewport;
};
pub extern const wp_viewporter_interface: struct_wl_interface;
pub extern const wp_viewport_interface: struct_wl_interface;
pub const WP_VIEWPORTER_ERROR_VIEWPORT_EXISTS: c_int = 0;
pub const enum_wp_viewporter_error = c_uint;
pub fn wp_viewporter_set_user_data(arg_wp_viewporter_1: ?*struct_wp_viewporter, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wp_viewporter_1 = arg_wp_viewporter_1;
    _ = &wp_viewporter_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wp_viewporter_1)), user_data);
}
pub fn wp_viewporter_get_user_data(arg_wp_viewporter_1: ?*struct_wp_viewporter) callconv(.c) ?*anyopaque {
    var wp_viewporter_1 = arg_wp_viewporter_1;
    _ = &wp_viewporter_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wp_viewporter_1)));
}
pub fn wp_viewporter_get_version(arg_wp_viewporter_1: ?*struct_wp_viewporter) callconv(.c) u32 {
    var wp_viewporter_1 = arg_wp_viewporter_1;
    _ = &wp_viewporter_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wp_viewporter_1)));
}
pub fn wp_viewporter_destroy(arg_wp_viewporter_1: ?*struct_wp_viewporter) callconv(.c) void {
    var wp_viewporter_1 = arg_wp_viewporter_1;
    _ = &wp_viewporter_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wp_viewporter_1)), WP_VIEWPORTER_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(wp_viewporter_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn wp_viewporter_get_viewport(arg_wp_viewporter_1: ?*struct_wp_viewporter, arg_surface: ?*struct_wl_surface) callconv(.c) ?*struct_wp_viewport {
    var wp_viewporter_1 = arg_wp_viewporter_1;
    _ = &wp_viewporter_1;
    var surface = arg_surface;
    _ = &surface;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(wp_viewporter_1)), WP_VIEWPORTER_GET_VIEWPORT, &wp_viewport_interface, wl_proxy_get_version(@ptrCast(@alignCast(wp_viewporter_1))), 0, @as(?*anyopaque, null), surface);
    return @ptrCast(@alignCast(id));
}
pub const WP_VIEWPORT_ERROR_BAD_VALUE: c_int = 0;
pub const WP_VIEWPORT_ERROR_BAD_SIZE: c_int = 1;
pub const WP_VIEWPORT_ERROR_OUT_OF_BUFFER: c_int = 2;
pub const WP_VIEWPORT_ERROR_NO_SURFACE: c_int = 3;
pub const enum_wp_viewport_error = c_uint;
pub fn wp_viewport_set_user_data(arg_wp_viewport_1: ?*struct_wp_viewport, arg_user_data: ?*anyopaque) callconv(.c) void {
    var wp_viewport_1 = arg_wp_viewport_1;
    _ = &wp_viewport_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(wp_viewport_1)), user_data);
}
pub fn wp_viewport_get_user_data(arg_wp_viewport_1: ?*struct_wp_viewport) callconv(.c) ?*anyopaque {
    var wp_viewport_1 = arg_wp_viewport_1;
    _ = &wp_viewport_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(wp_viewport_1)));
}
pub fn wp_viewport_get_version(arg_wp_viewport_1: ?*struct_wp_viewport) callconv(.c) u32 {
    var wp_viewport_1 = arg_wp_viewport_1;
    _ = &wp_viewport_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(wp_viewport_1)));
}
pub fn wp_viewport_destroy(arg_wp_viewport_1: ?*struct_wp_viewport) callconv(.c) void {
    var wp_viewport_1 = arg_wp_viewport_1;
    _ = &wp_viewport_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wp_viewport_1)), WP_VIEWPORT_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(wp_viewport_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn wp_viewport_set_source(arg_wp_viewport_1: ?*struct_wp_viewport, arg_x: wl_fixed_t, arg_y: wl_fixed_t, arg_width: wl_fixed_t, arg_height: wl_fixed_t) callconv(.c) void {
    var wp_viewport_1 = arg_wp_viewport_1;
    _ = &wp_viewport_1;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wp_viewport_1)), WP_VIEWPORT_SET_SOURCE, null, wl_proxy_get_version(@ptrCast(@alignCast(wp_viewport_1))), 0, x, y, width, height);
}
pub fn wp_viewport_set_destination(arg_wp_viewport_1: ?*struct_wp_viewport, arg_width: i32, arg_height: i32) callconv(.c) void {
    var wp_viewport_1 = arg_wp_viewport_1;
    _ = &wp_viewport_1;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(wp_viewport_1)), WP_VIEWPORT_SET_DESTINATION, null, wl_proxy_get_version(@ptrCast(@alignCast(wp_viewport_1))), 0, width, height);
}
pub const struct_ext_background_effect_manager_v1 = opaque {
    pub const ext_background_effect_manager_v1_add_listener = __root.ext_background_effect_manager_v1_add_listener;
    pub const ext_background_effect_manager_v1_set_user_data = __root.ext_background_effect_manager_v1_set_user_data;
    pub const ext_background_effect_manager_v1_get_user_data = __root.ext_background_effect_manager_v1_get_user_data;
    pub const ext_background_effect_manager_v1_get_version = __root.ext_background_effect_manager_v1_get_version;
    pub const ext_background_effect_manager_v1_destroy = __root.ext_background_effect_manager_v1_destroy;
    pub const ext_background_effect_manager_v1_get_background_effect = __root.ext_background_effect_manager_v1_get_background_effect;
    pub const add_listener = __root.ext_background_effect_manager_v1_add_listener;
    pub const set_user_data = __root.ext_background_effect_manager_v1_set_user_data;
    pub const get_user_data = __root.ext_background_effect_manager_v1_get_user_data;
    pub const get_version = __root.ext_background_effect_manager_v1_get_version;
    pub const destroy = __root.ext_background_effect_manager_v1_destroy;
    pub const get_background_effect = __root.ext_background_effect_manager_v1_get_background_effect;
};
pub const struct_ext_background_effect_surface_v1 = opaque {
    pub const ext_background_effect_surface_v1_set_user_data = __root.ext_background_effect_surface_v1_set_user_data;
    pub const ext_background_effect_surface_v1_get_user_data = __root.ext_background_effect_surface_v1_get_user_data;
    pub const ext_background_effect_surface_v1_get_version = __root.ext_background_effect_surface_v1_get_version;
    pub const ext_background_effect_surface_v1_destroy = __root.ext_background_effect_surface_v1_destroy;
    pub const ext_background_effect_surface_v1_set_blur_region = __root.ext_background_effect_surface_v1_set_blur_region;
    pub const set_user_data = __root.ext_background_effect_surface_v1_set_user_data;
    pub const get_user_data = __root.ext_background_effect_surface_v1_get_user_data;
    pub const get_version = __root.ext_background_effect_surface_v1_get_version;
    pub const destroy = __root.ext_background_effect_surface_v1_destroy;
    pub const set_blur_region = __root.ext_background_effect_surface_v1_set_blur_region;
};
pub extern const ext_background_effect_manager_v1_interface: struct_wl_interface;
pub extern const ext_background_effect_surface_v1_interface: struct_wl_interface;
pub const EXT_BACKGROUND_EFFECT_MANAGER_V1_ERROR_BACKGROUND_EFFECT_EXISTS: c_int = 0;
pub const enum_ext_background_effect_manager_v1_error = c_uint;
pub const EXT_BACKGROUND_EFFECT_MANAGER_V1_CAPABILITY_BLUR: c_int = 1;
pub const enum_ext_background_effect_manager_v1_capability = c_uint;
pub const struct_ext_background_effect_manager_v1_listener = extern struct {
    capabilities: ?*const fn (data: ?*anyopaque, ext_background_effect_manager_v1: ?*struct_ext_background_effect_manager_v1, flags: u32) callconv(.c) void = null,
};
pub fn ext_background_effect_manager_v1_add_listener(arg_ext_background_effect_manager_v1_1: ?*struct_ext_background_effect_manager_v1, arg_listener: [*c]const struct_ext_background_effect_manager_v1_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var ext_background_effect_manager_v1_1 = arg_ext_background_effect_manager_v1_1;
    _ = &ext_background_effect_manager_v1_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(ext_background_effect_manager_v1_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn ext_background_effect_manager_v1_set_user_data(arg_ext_background_effect_manager_v1_1: ?*struct_ext_background_effect_manager_v1, arg_user_data: ?*anyopaque) callconv(.c) void {
    var ext_background_effect_manager_v1_1 = arg_ext_background_effect_manager_v1_1;
    _ = &ext_background_effect_manager_v1_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(ext_background_effect_manager_v1_1)), user_data);
}
pub fn ext_background_effect_manager_v1_get_user_data(arg_ext_background_effect_manager_v1_1: ?*struct_ext_background_effect_manager_v1) callconv(.c) ?*anyopaque {
    var ext_background_effect_manager_v1_1 = arg_ext_background_effect_manager_v1_1;
    _ = &ext_background_effect_manager_v1_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(ext_background_effect_manager_v1_1)));
}
pub fn ext_background_effect_manager_v1_get_version(arg_ext_background_effect_manager_v1_1: ?*struct_ext_background_effect_manager_v1) callconv(.c) u32 {
    var ext_background_effect_manager_v1_1 = arg_ext_background_effect_manager_v1_1;
    _ = &ext_background_effect_manager_v1_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(ext_background_effect_manager_v1_1)));
}
pub fn ext_background_effect_manager_v1_destroy(arg_ext_background_effect_manager_v1_1: ?*struct_ext_background_effect_manager_v1) callconv(.c) void {
    var ext_background_effect_manager_v1_1 = arg_ext_background_effect_manager_v1_1;
    _ = &ext_background_effect_manager_v1_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(ext_background_effect_manager_v1_1)), EXT_BACKGROUND_EFFECT_MANAGER_V1_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(ext_background_effect_manager_v1_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn ext_background_effect_manager_v1_get_background_effect(arg_ext_background_effect_manager_v1_1: ?*struct_ext_background_effect_manager_v1, arg_surface: ?*struct_wl_surface) callconv(.c) ?*struct_ext_background_effect_surface_v1 {
    var ext_background_effect_manager_v1_1 = arg_ext_background_effect_manager_v1_1;
    _ = &ext_background_effect_manager_v1_1;
    var surface = arg_surface;
    _ = &surface;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(ext_background_effect_manager_v1_1)), EXT_BACKGROUND_EFFECT_MANAGER_V1_GET_BACKGROUND_EFFECT, &ext_background_effect_surface_v1_interface, wl_proxy_get_version(@ptrCast(@alignCast(ext_background_effect_manager_v1_1))), 0, @as(?*anyopaque, null), surface);
    return @ptrCast(@alignCast(id));
}
pub const EXT_BACKGROUND_EFFECT_SURFACE_V1_ERROR_SURFACE_DESTROYED: c_int = 0;
pub const enum_ext_background_effect_surface_v1_error = c_uint;
pub fn ext_background_effect_surface_v1_set_user_data(arg_ext_background_effect_surface_v1_1: ?*struct_ext_background_effect_surface_v1, arg_user_data: ?*anyopaque) callconv(.c) void {
    var ext_background_effect_surface_v1_1 = arg_ext_background_effect_surface_v1_1;
    _ = &ext_background_effect_surface_v1_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(ext_background_effect_surface_v1_1)), user_data);
}
pub fn ext_background_effect_surface_v1_get_user_data(arg_ext_background_effect_surface_v1_1: ?*struct_ext_background_effect_surface_v1) callconv(.c) ?*anyopaque {
    var ext_background_effect_surface_v1_1 = arg_ext_background_effect_surface_v1_1;
    _ = &ext_background_effect_surface_v1_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(ext_background_effect_surface_v1_1)));
}
pub fn ext_background_effect_surface_v1_get_version(arg_ext_background_effect_surface_v1_1: ?*struct_ext_background_effect_surface_v1) callconv(.c) u32 {
    var ext_background_effect_surface_v1_1 = arg_ext_background_effect_surface_v1_1;
    _ = &ext_background_effect_surface_v1_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(ext_background_effect_surface_v1_1)));
}
pub fn ext_background_effect_surface_v1_destroy(arg_ext_background_effect_surface_v1_1: ?*struct_ext_background_effect_surface_v1) callconv(.c) void {
    var ext_background_effect_surface_v1_1 = arg_ext_background_effect_surface_v1_1;
    _ = &ext_background_effect_surface_v1_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(ext_background_effect_surface_v1_1)), EXT_BACKGROUND_EFFECT_SURFACE_V1_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(ext_background_effect_surface_v1_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn ext_background_effect_surface_v1_set_blur_region(arg_ext_background_effect_surface_v1_1: ?*struct_ext_background_effect_surface_v1, arg_region: ?*struct_wl_region) callconv(.c) void {
    var ext_background_effect_surface_v1_1 = arg_ext_background_effect_surface_v1_1;
    _ = &ext_background_effect_surface_v1_1;
    var region = arg_region;
    _ = &region;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(ext_background_effect_surface_v1_1)), EXT_BACKGROUND_EFFECT_SURFACE_V1_SET_BLUR_REGION, null, wl_proxy_get_version(@ptrCast(@alignCast(ext_background_effect_surface_v1_1))), 0, region);
}
pub const struct_tessel_blur_manager_v1 = opaque {
    pub const tessel_blur_manager_v1_set_user_data = __root.tessel_blur_manager_v1_set_user_data;
    pub const tessel_blur_manager_v1_get_user_data = __root.tessel_blur_manager_v1_get_user_data;
    pub const tessel_blur_manager_v1_get_version = __root.tessel_blur_manager_v1_get_version;
    pub const tessel_blur_manager_v1_destroy = __root.tessel_blur_manager_v1_destroy;
    pub const tessel_blur_manager_v1_get_surface = __root.tessel_blur_manager_v1_get_surface;
    pub const set_user_data = __root.tessel_blur_manager_v1_set_user_data;
    pub const get_user_data = __root.tessel_blur_manager_v1_get_user_data;
    pub const get_version = __root.tessel_blur_manager_v1_get_version;
    pub const destroy = __root.tessel_blur_manager_v1_destroy;
    pub const get_surface = __root.tessel_blur_manager_v1_get_surface;
};
pub const struct_tessel_blur_surface_v1 = opaque {
    pub const tessel_blur_surface_v1_set_user_data = __root.tessel_blur_surface_v1_set_user_data;
    pub const tessel_blur_surface_v1_get_user_data = __root.tessel_blur_surface_v1_get_user_data;
    pub const tessel_blur_surface_v1_get_version = __root.tessel_blur_surface_v1_get_version;
    pub const tessel_blur_surface_v1_destroy = __root.tessel_blur_surface_v1_destroy;
    pub const tessel_blur_surface_v1_set_radius = __root.tessel_blur_surface_v1_set_radius;
    pub const set_user_data = __root.tessel_blur_surface_v1_set_user_data;
    pub const get_user_data = __root.tessel_blur_surface_v1_get_user_data;
    pub const get_version = __root.tessel_blur_surface_v1_get_version;
    pub const destroy = __root.tessel_blur_surface_v1_destroy;
    pub const set_radius = __root.tessel_blur_surface_v1_set_radius;
};
pub extern const tessel_blur_manager_v1_interface: struct_wl_interface;
pub extern const tessel_blur_surface_v1_interface: struct_wl_interface;
pub const TESSEL_BLUR_MANAGER_V1_ERROR_SURFACE_EXISTS: c_int = 0;
pub const enum_tessel_blur_manager_v1_error = c_uint;
pub fn tessel_blur_manager_v1_set_user_data(arg_tessel_blur_manager_v1_1: ?*struct_tessel_blur_manager_v1, arg_user_data: ?*anyopaque) callconv(.c) void {
    var tessel_blur_manager_v1_1 = arg_tessel_blur_manager_v1_1;
    _ = &tessel_blur_manager_v1_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(tessel_blur_manager_v1_1)), user_data);
}
pub fn tessel_blur_manager_v1_get_user_data(arg_tessel_blur_manager_v1_1: ?*struct_tessel_blur_manager_v1) callconv(.c) ?*anyopaque {
    var tessel_blur_manager_v1_1 = arg_tessel_blur_manager_v1_1;
    _ = &tessel_blur_manager_v1_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(tessel_blur_manager_v1_1)));
}
pub fn tessel_blur_manager_v1_get_version(arg_tessel_blur_manager_v1_1: ?*struct_tessel_blur_manager_v1) callconv(.c) u32 {
    var tessel_blur_manager_v1_1 = arg_tessel_blur_manager_v1_1;
    _ = &tessel_blur_manager_v1_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(tessel_blur_manager_v1_1)));
}
pub fn tessel_blur_manager_v1_destroy(arg_tessel_blur_manager_v1_1: ?*struct_tessel_blur_manager_v1) callconv(.c) void {
    var tessel_blur_manager_v1_1 = arg_tessel_blur_manager_v1_1;
    _ = &tessel_blur_manager_v1_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(tessel_blur_manager_v1_1)), TESSEL_BLUR_MANAGER_V1_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(tessel_blur_manager_v1_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn tessel_blur_manager_v1_get_surface(arg_tessel_blur_manager_v1_1: ?*struct_tessel_blur_manager_v1, arg_surface: ?*struct_wl_surface) callconv(.c) ?*struct_tessel_blur_surface_v1 {
    var tessel_blur_manager_v1_1 = arg_tessel_blur_manager_v1_1;
    _ = &tessel_blur_manager_v1_1;
    var surface = arg_surface;
    _ = &surface;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(tessel_blur_manager_v1_1)), TESSEL_BLUR_MANAGER_V1_GET_SURFACE, &tessel_blur_surface_v1_interface, wl_proxy_get_version(@ptrCast(@alignCast(tessel_blur_manager_v1_1))), 0, @as(?*anyopaque, null), surface);
    return @ptrCast(@alignCast(id));
}
pub const TESSEL_BLUR_SURFACE_V1_ERROR_SURFACE_DESTROYED: c_int = 0;
pub const TESSEL_BLUR_SURFACE_V1_ERROR_INVALID_RADIUS: c_int = 1;
pub const enum_tessel_blur_surface_v1_error = c_uint;
pub fn tessel_blur_surface_v1_set_user_data(arg_tessel_blur_surface_v1_1: ?*struct_tessel_blur_surface_v1, arg_user_data: ?*anyopaque) callconv(.c) void {
    var tessel_blur_surface_v1_1 = arg_tessel_blur_surface_v1_1;
    _ = &tessel_blur_surface_v1_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(tessel_blur_surface_v1_1)), user_data);
}
pub fn tessel_blur_surface_v1_get_user_data(arg_tessel_blur_surface_v1_1: ?*struct_tessel_blur_surface_v1) callconv(.c) ?*anyopaque {
    var tessel_blur_surface_v1_1 = arg_tessel_blur_surface_v1_1;
    _ = &tessel_blur_surface_v1_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(tessel_blur_surface_v1_1)));
}
pub fn tessel_blur_surface_v1_get_version(arg_tessel_blur_surface_v1_1: ?*struct_tessel_blur_surface_v1) callconv(.c) u32 {
    var tessel_blur_surface_v1_1 = arg_tessel_blur_surface_v1_1;
    _ = &tessel_blur_surface_v1_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(tessel_blur_surface_v1_1)));
}
pub fn tessel_blur_surface_v1_destroy(arg_tessel_blur_surface_v1_1: ?*struct_tessel_blur_surface_v1) callconv(.c) void {
    var tessel_blur_surface_v1_1 = arg_tessel_blur_surface_v1_1;
    _ = &tessel_blur_surface_v1_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(tessel_blur_surface_v1_1)), TESSEL_BLUR_SURFACE_V1_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(tessel_blur_surface_v1_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn tessel_blur_surface_v1_set_radius(arg_tessel_blur_surface_v1_1: ?*struct_tessel_blur_surface_v1, arg_radius: u32) callconv(.c) void {
    var tessel_blur_surface_v1_1 = arg_tessel_blur_surface_v1_1;
    _ = &tessel_blur_surface_v1_1;
    var radius = arg_radius;
    _ = &radius;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(tessel_blur_surface_v1_1)), TESSEL_BLUR_SURFACE_V1_SET_RADIUS, null, wl_proxy_get_version(@ptrCast(@alignCast(tessel_blur_surface_v1_1))), 0, radius);
}
pub const struct_zwp_text_input_manager_v3 = opaque {
    pub const zwp_text_input_manager_v3_set_user_data = __root.zwp_text_input_manager_v3_set_user_data;
    pub const zwp_text_input_manager_v3_get_user_data = __root.zwp_text_input_manager_v3_get_user_data;
    pub const zwp_text_input_manager_v3_get_version = __root.zwp_text_input_manager_v3_get_version;
    pub const zwp_text_input_manager_v3_destroy = __root.zwp_text_input_manager_v3_destroy;
    pub const zwp_text_input_manager_v3_get_text_input = __root.zwp_text_input_manager_v3_get_text_input;
    pub const set_user_data = __root.zwp_text_input_manager_v3_set_user_data;
    pub const get_user_data = __root.zwp_text_input_manager_v3_get_user_data;
    pub const get_version = __root.zwp_text_input_manager_v3_get_version;
    pub const destroy = __root.zwp_text_input_manager_v3_destroy;
    pub const get_text_input = __root.zwp_text_input_manager_v3_get_text_input;
};
pub const struct_zwp_text_input_v3 = opaque {
    pub const zwp_text_input_v3_add_listener = __root.zwp_text_input_v3_add_listener;
    pub const zwp_text_input_v3_set_user_data = __root.zwp_text_input_v3_set_user_data;
    pub const zwp_text_input_v3_get_user_data = __root.zwp_text_input_v3_get_user_data;
    pub const zwp_text_input_v3_get_version = __root.zwp_text_input_v3_get_version;
    pub const zwp_text_input_v3_destroy = __root.zwp_text_input_v3_destroy;
    pub const zwp_text_input_v3_enable = __root.zwp_text_input_v3_enable;
    pub const zwp_text_input_v3_disable = __root.zwp_text_input_v3_disable;
    pub const zwp_text_input_v3_set_surrounding_text = __root.zwp_text_input_v3_set_surrounding_text;
    pub const zwp_text_input_v3_set_text_change_cause = __root.zwp_text_input_v3_set_text_change_cause;
    pub const zwp_text_input_v3_set_content_type = __root.zwp_text_input_v3_set_content_type;
    pub const zwp_text_input_v3_set_cursor_rectangle = __root.zwp_text_input_v3_set_cursor_rectangle;
    pub const zwp_text_input_v3_commit = __root.zwp_text_input_v3_commit;
    pub const zwp_text_input_v3_set_available_actions = __root.zwp_text_input_v3_set_available_actions;
    pub const zwp_text_input_v3_show_input_panel = __root.zwp_text_input_v3_show_input_panel;
    pub const zwp_text_input_v3_hide_input_panel = __root.zwp_text_input_v3_hide_input_panel;
    pub const add_listener = __root.zwp_text_input_v3_add_listener;
    pub const set_user_data = __root.zwp_text_input_v3_set_user_data;
    pub const get_user_data = __root.zwp_text_input_v3_get_user_data;
    pub const get_version = __root.zwp_text_input_v3_get_version;
    pub const destroy = __root.zwp_text_input_v3_destroy;
    pub const enable = __root.zwp_text_input_v3_enable;
    pub const disable = __root.zwp_text_input_v3_disable;
    pub const set_surrounding_text = __root.zwp_text_input_v3_set_surrounding_text;
    pub const set_text_change_cause = __root.zwp_text_input_v3_set_text_change_cause;
    pub const set_content_type = __root.zwp_text_input_v3_set_content_type;
    pub const set_cursor_rectangle = __root.zwp_text_input_v3_set_cursor_rectangle;
    pub const commit = __root.zwp_text_input_v3_commit;
    pub const set_available_actions = __root.zwp_text_input_v3_set_available_actions;
    pub const show_input_panel = __root.zwp_text_input_v3_show_input_panel;
    pub const hide_input_panel = __root.zwp_text_input_v3_hide_input_panel;
};
pub extern const zwp_text_input_v3_interface: struct_wl_interface;
pub extern const zwp_text_input_manager_v3_interface: struct_wl_interface;
pub const ZWP_TEXT_INPUT_V3_CHANGE_CAUSE_INPUT_METHOD: c_int = 0;
pub const ZWP_TEXT_INPUT_V3_CHANGE_CAUSE_OTHER: c_int = 1;
pub const enum_zwp_text_input_v3_change_cause = c_uint;
pub const ZWP_TEXT_INPUT_V3_CONTENT_HINT_NONE: c_int = 0;
pub const ZWP_TEXT_INPUT_V3_CONTENT_HINT_COMPLETION: c_int = 1;
pub const ZWP_TEXT_INPUT_V3_CONTENT_HINT_SPELLCHECK: c_int = 2;
pub const ZWP_TEXT_INPUT_V3_CONTENT_HINT_AUTO_CAPITALIZATION: c_int = 4;
pub const ZWP_TEXT_INPUT_V3_CONTENT_HINT_LOWERCASE: c_int = 8;
pub const ZWP_TEXT_INPUT_V3_CONTENT_HINT_UPPERCASE: c_int = 16;
pub const ZWP_TEXT_INPUT_V3_CONTENT_HINT_TITLECASE: c_int = 32;
pub const ZWP_TEXT_INPUT_V3_CONTENT_HINT_HIDDEN_TEXT: c_int = 64;
pub const ZWP_TEXT_INPUT_V3_CONTENT_HINT_SENSITIVE_DATA: c_int = 128;
pub const ZWP_TEXT_INPUT_V3_CONTENT_HINT_LATIN: c_int = 256;
pub const ZWP_TEXT_INPUT_V3_CONTENT_HINT_MULTILINE: c_int = 512;
pub const ZWP_TEXT_INPUT_V3_CONTENT_HINT_ON_SCREEN_INPUT_PROVIDED: c_int = 1024;
pub const ZWP_TEXT_INPUT_V3_CONTENT_HINT_NO_EMOJI: c_int = 2048;
pub const ZWP_TEXT_INPUT_V3_CONTENT_HINT_PREEDIT_SHOWN: c_int = 4096;
pub const enum_zwp_text_input_v3_content_hint = c_uint;
pub const ZWP_TEXT_INPUT_V3_CONTENT_PURPOSE_NORMAL: c_int = 0;
pub const ZWP_TEXT_INPUT_V3_CONTENT_PURPOSE_ALPHA: c_int = 1;
pub const ZWP_TEXT_INPUT_V3_CONTENT_PURPOSE_DIGITS: c_int = 2;
pub const ZWP_TEXT_INPUT_V3_CONTENT_PURPOSE_NUMBER: c_int = 3;
pub const ZWP_TEXT_INPUT_V3_CONTENT_PURPOSE_PHONE: c_int = 4;
pub const ZWP_TEXT_INPUT_V3_CONTENT_PURPOSE_URL: c_int = 5;
pub const ZWP_TEXT_INPUT_V3_CONTENT_PURPOSE_EMAIL: c_int = 6;
pub const ZWP_TEXT_INPUT_V3_CONTENT_PURPOSE_NAME: c_int = 7;
pub const ZWP_TEXT_INPUT_V3_CONTENT_PURPOSE_PASSWORD: c_int = 8;
pub const ZWP_TEXT_INPUT_V3_CONTENT_PURPOSE_PIN: c_int = 9;
pub const ZWP_TEXT_INPUT_V3_CONTENT_PURPOSE_DATE: c_int = 10;
pub const ZWP_TEXT_INPUT_V3_CONTENT_PURPOSE_TIME: c_int = 11;
pub const ZWP_TEXT_INPUT_V3_CONTENT_PURPOSE_DATETIME: c_int = 12;
pub const ZWP_TEXT_INPUT_V3_CONTENT_PURPOSE_TERMINAL: c_int = 13;
pub const enum_zwp_text_input_v3_content_purpose = c_uint;
pub const ZWP_TEXT_INPUT_V3_ERROR_INVALID_ACTION: c_int = 0;
pub const enum_zwp_text_input_v3_error = c_uint;
pub const ZWP_TEXT_INPUT_V3_ACTION_NONE: c_int = 0;
pub const ZWP_TEXT_INPUT_V3_ACTION_SUBMIT: c_int = 1;
pub const enum_zwp_text_input_v3_action = c_uint;
pub const ZWP_TEXT_INPUT_V3_PREEDIT_HINT_WHOLE: c_int = 1;
pub const ZWP_TEXT_INPUT_V3_PREEDIT_HINT_SELECTION: c_int = 2;
pub const ZWP_TEXT_INPUT_V3_PREEDIT_HINT_PREDICTION: c_int = 3;
pub const ZWP_TEXT_INPUT_V3_PREEDIT_HINT_PREFIX: c_int = 4;
pub const ZWP_TEXT_INPUT_V3_PREEDIT_HINT_SUFFIX: c_int = 5;
pub const ZWP_TEXT_INPUT_V3_PREEDIT_HINT_SPELLING_ERROR: c_int = 6;
pub const ZWP_TEXT_INPUT_V3_PREEDIT_HINT_COMPOSE_ERROR: c_int = 7;
pub const enum_zwp_text_input_v3_preedit_hint = c_uint;
pub const struct_zwp_text_input_v3_listener = extern struct {
    enter: ?*const fn (data: ?*anyopaque, zwp_text_input_v3: ?*struct_zwp_text_input_v3, surface: ?*struct_wl_surface) callconv(.c) void = null,
    leave: ?*const fn (data: ?*anyopaque, zwp_text_input_v3: ?*struct_zwp_text_input_v3, surface: ?*struct_wl_surface) callconv(.c) void = null,
    preedit_string: ?*const fn (data: ?*anyopaque, zwp_text_input_v3: ?*struct_zwp_text_input_v3, text: [*c]const u8, cursor_begin: i32, cursor_end: i32) callconv(.c) void = null,
    commit_string: ?*const fn (data: ?*anyopaque, zwp_text_input_v3: ?*struct_zwp_text_input_v3, text: [*c]const u8) callconv(.c) void = null,
    delete_surrounding_text: ?*const fn (data: ?*anyopaque, zwp_text_input_v3: ?*struct_zwp_text_input_v3, before_length: u32, after_length: u32) callconv(.c) void = null,
    done: ?*const fn (data: ?*anyopaque, zwp_text_input_v3: ?*struct_zwp_text_input_v3, serial: u32) callconv(.c) void = null,
    action: ?*const fn (data: ?*anyopaque, zwp_text_input_v3: ?*struct_zwp_text_input_v3, action: u32, serial: u32) callconv(.c) void = null,
    language: ?*const fn (data: ?*anyopaque, zwp_text_input_v3: ?*struct_zwp_text_input_v3, language: [*c]const u8) callconv(.c) void = null,
    preedit_hint: ?*const fn (data: ?*anyopaque, zwp_text_input_v3: ?*struct_zwp_text_input_v3, start: u32, end: u32, hint: u32) callconv(.c) void = null,
};
pub fn zwp_text_input_v3_add_listener(arg_zwp_text_input_v3_1: ?*struct_zwp_text_input_v3, arg_listener: [*c]const struct_zwp_text_input_v3_listener, arg_data: ?*anyopaque) callconv(.c) c_int {
    var zwp_text_input_v3_1 = arg_zwp_text_input_v3_1;
    _ = &zwp_text_input_v3_1;
    var listener = arg_listener;
    _ = &listener;
    var data = arg_data;
    _ = &data;
    return wl_proxy_add_listener(@ptrCast(@alignCast(zwp_text_input_v3_1)), @ptrCast(@alignCast(@constCast(listener))), data);
}
pub fn zwp_text_input_v3_set_user_data(arg_zwp_text_input_v3_1: ?*struct_zwp_text_input_v3, arg_user_data: ?*anyopaque) callconv(.c) void {
    var zwp_text_input_v3_1 = arg_zwp_text_input_v3_1;
    _ = &zwp_text_input_v3_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(zwp_text_input_v3_1)), user_data);
}
pub fn zwp_text_input_v3_get_user_data(arg_zwp_text_input_v3_1: ?*struct_zwp_text_input_v3) callconv(.c) ?*anyopaque {
    var zwp_text_input_v3_1 = arg_zwp_text_input_v3_1;
    _ = &zwp_text_input_v3_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(zwp_text_input_v3_1)));
}
pub fn zwp_text_input_v3_get_version(arg_zwp_text_input_v3_1: ?*struct_zwp_text_input_v3) callconv(.c) u32 {
    var zwp_text_input_v3_1 = arg_zwp_text_input_v3_1;
    _ = &zwp_text_input_v3_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(zwp_text_input_v3_1)));
}
pub fn zwp_text_input_v3_destroy(arg_zwp_text_input_v3_1: ?*struct_zwp_text_input_v3) callconv(.c) void {
    var zwp_text_input_v3_1 = arg_zwp_text_input_v3_1;
    _ = &zwp_text_input_v3_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwp_text_input_v3_1)), ZWP_TEXT_INPUT_V3_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(zwp_text_input_v3_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn zwp_text_input_v3_enable(arg_zwp_text_input_v3_1: ?*struct_zwp_text_input_v3) callconv(.c) void {
    var zwp_text_input_v3_1 = arg_zwp_text_input_v3_1;
    _ = &zwp_text_input_v3_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwp_text_input_v3_1)), ZWP_TEXT_INPUT_V3_ENABLE, null, wl_proxy_get_version(@ptrCast(@alignCast(zwp_text_input_v3_1))), 0);
}
pub fn zwp_text_input_v3_disable(arg_zwp_text_input_v3_1: ?*struct_zwp_text_input_v3) callconv(.c) void {
    var zwp_text_input_v3_1 = arg_zwp_text_input_v3_1;
    _ = &zwp_text_input_v3_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwp_text_input_v3_1)), ZWP_TEXT_INPUT_V3_DISABLE, null, wl_proxy_get_version(@ptrCast(@alignCast(zwp_text_input_v3_1))), 0);
}
pub fn zwp_text_input_v3_set_surrounding_text(arg_zwp_text_input_v3_1: ?*struct_zwp_text_input_v3, arg_text: [*c]const u8, arg_cursor: i32, arg_anchor: i32) callconv(.c) void {
    var zwp_text_input_v3_1 = arg_zwp_text_input_v3_1;
    _ = &zwp_text_input_v3_1;
    var text = arg_text;
    _ = &text;
    var cursor = arg_cursor;
    _ = &cursor;
    var anchor = arg_anchor;
    _ = &anchor;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwp_text_input_v3_1)), ZWP_TEXT_INPUT_V3_SET_SURROUNDING_TEXT, null, wl_proxy_get_version(@ptrCast(@alignCast(zwp_text_input_v3_1))), 0, text, cursor, anchor);
}
pub fn zwp_text_input_v3_set_text_change_cause(arg_zwp_text_input_v3_1: ?*struct_zwp_text_input_v3, arg_cause: u32) callconv(.c) void {
    var zwp_text_input_v3_1 = arg_zwp_text_input_v3_1;
    _ = &zwp_text_input_v3_1;
    var cause = arg_cause;
    _ = &cause;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwp_text_input_v3_1)), ZWP_TEXT_INPUT_V3_SET_TEXT_CHANGE_CAUSE, null, wl_proxy_get_version(@ptrCast(@alignCast(zwp_text_input_v3_1))), 0, cause);
}
pub fn zwp_text_input_v3_set_content_type(arg_zwp_text_input_v3_1: ?*struct_zwp_text_input_v3, arg_hint: u32, arg_purpose: u32) callconv(.c) void {
    var zwp_text_input_v3_1 = arg_zwp_text_input_v3_1;
    _ = &zwp_text_input_v3_1;
    var hint = arg_hint;
    _ = &hint;
    var purpose = arg_purpose;
    _ = &purpose;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwp_text_input_v3_1)), ZWP_TEXT_INPUT_V3_SET_CONTENT_TYPE, null, wl_proxy_get_version(@ptrCast(@alignCast(zwp_text_input_v3_1))), 0, hint, purpose);
}
pub fn zwp_text_input_v3_set_cursor_rectangle(arg_zwp_text_input_v3_1: ?*struct_zwp_text_input_v3, arg_x: i32, arg_y: i32, arg_width: i32, arg_height: i32) callconv(.c) void {
    var zwp_text_input_v3_1 = arg_zwp_text_input_v3_1;
    _ = &zwp_text_input_v3_1;
    var x = arg_x;
    _ = &x;
    var y = arg_y;
    _ = &y;
    var width = arg_width;
    _ = &width;
    var height = arg_height;
    _ = &height;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwp_text_input_v3_1)), ZWP_TEXT_INPUT_V3_SET_CURSOR_RECTANGLE, null, wl_proxy_get_version(@ptrCast(@alignCast(zwp_text_input_v3_1))), 0, x, y, width, height);
}
pub fn zwp_text_input_v3_commit(arg_zwp_text_input_v3_1: ?*struct_zwp_text_input_v3) callconv(.c) void {
    var zwp_text_input_v3_1 = arg_zwp_text_input_v3_1;
    _ = &zwp_text_input_v3_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwp_text_input_v3_1)), ZWP_TEXT_INPUT_V3_COMMIT, null, wl_proxy_get_version(@ptrCast(@alignCast(zwp_text_input_v3_1))), 0);
}
pub fn zwp_text_input_v3_set_available_actions(arg_zwp_text_input_v3_1: ?*struct_zwp_text_input_v3, arg_available_actions: [*c]struct_wl_array) callconv(.c) void {
    var zwp_text_input_v3_1 = arg_zwp_text_input_v3_1;
    _ = &zwp_text_input_v3_1;
    var available_actions = arg_available_actions;
    _ = &available_actions;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwp_text_input_v3_1)), ZWP_TEXT_INPUT_V3_SET_AVAILABLE_ACTIONS, null, wl_proxy_get_version(@ptrCast(@alignCast(zwp_text_input_v3_1))), 0, available_actions);
}
pub fn zwp_text_input_v3_show_input_panel(arg_zwp_text_input_v3_1: ?*struct_zwp_text_input_v3) callconv(.c) void {
    var zwp_text_input_v3_1 = arg_zwp_text_input_v3_1;
    _ = &zwp_text_input_v3_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwp_text_input_v3_1)), ZWP_TEXT_INPUT_V3_SHOW_INPUT_PANEL, null, wl_proxy_get_version(@ptrCast(@alignCast(zwp_text_input_v3_1))), 0);
}
pub fn zwp_text_input_v3_hide_input_panel(arg_zwp_text_input_v3_1: ?*struct_zwp_text_input_v3) callconv(.c) void {
    var zwp_text_input_v3_1 = arg_zwp_text_input_v3_1;
    _ = &zwp_text_input_v3_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwp_text_input_v3_1)), ZWP_TEXT_INPUT_V3_HIDE_INPUT_PANEL, null, wl_proxy_get_version(@ptrCast(@alignCast(zwp_text_input_v3_1))), 0);
}
pub fn zwp_text_input_manager_v3_set_user_data(arg_zwp_text_input_manager_v3_1: ?*struct_zwp_text_input_manager_v3, arg_user_data: ?*anyopaque) callconv(.c) void {
    var zwp_text_input_manager_v3_1 = arg_zwp_text_input_manager_v3_1;
    _ = &zwp_text_input_manager_v3_1;
    var user_data = arg_user_data;
    _ = &user_data;
    wl_proxy_set_user_data(@ptrCast(@alignCast(zwp_text_input_manager_v3_1)), user_data);
}
pub fn zwp_text_input_manager_v3_get_user_data(arg_zwp_text_input_manager_v3_1: ?*struct_zwp_text_input_manager_v3) callconv(.c) ?*anyopaque {
    var zwp_text_input_manager_v3_1 = arg_zwp_text_input_manager_v3_1;
    _ = &zwp_text_input_manager_v3_1;
    return wl_proxy_get_user_data(@ptrCast(@alignCast(zwp_text_input_manager_v3_1)));
}
pub fn zwp_text_input_manager_v3_get_version(arg_zwp_text_input_manager_v3_1: ?*struct_zwp_text_input_manager_v3) callconv(.c) u32 {
    var zwp_text_input_manager_v3_1 = arg_zwp_text_input_manager_v3_1;
    _ = &zwp_text_input_manager_v3_1;
    return wl_proxy_get_version(@ptrCast(@alignCast(zwp_text_input_manager_v3_1)));
}
pub fn zwp_text_input_manager_v3_destroy(arg_zwp_text_input_manager_v3_1: ?*struct_zwp_text_input_manager_v3) callconv(.c) void {
    var zwp_text_input_manager_v3_1 = arg_zwp_text_input_manager_v3_1;
    _ = &zwp_text_input_manager_v3_1;
    _ = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwp_text_input_manager_v3_1)), ZWP_TEXT_INPUT_MANAGER_V3_DESTROY, null, wl_proxy_get_version(@ptrCast(@alignCast(zwp_text_input_manager_v3_1))), @bitCast(@as(c_int, @as(c_int, 1) << @intCast(@as(c_int, 0)))));
}
pub fn zwp_text_input_manager_v3_get_text_input(arg_zwp_text_input_manager_v3_1: ?*struct_zwp_text_input_manager_v3, arg_seat: ?*struct_wl_seat) callconv(.c) ?*struct_zwp_text_input_v3 {
    var zwp_text_input_manager_v3_1 = arg_zwp_text_input_manager_v3_1;
    _ = &zwp_text_input_manager_v3_1;
    var seat = arg_seat;
    _ = &seat;
    var id: ?*struct_wl_proxy = undefined;
    _ = &id;
    id = wl_proxy_marshal_flags(@ptrCast(@alignCast(zwp_text_input_manager_v3_1)), ZWP_TEXT_INPUT_MANAGER_V3_GET_TEXT_INPUT, &zwp_text_input_v3_interface, wl_proxy_get_version(@ptrCast(@alignCast(zwp_text_input_manager_v3_1))), 0, @as(?*anyopaque, null), seat);
    return @ptrCast(@alignCast(id));
}
pub const mode_t = __mode_t;
pub extern fn memfd_create(__name: [*c]const u8, __flags: c_uint) c_int;
pub extern fn mlock2(__addr: ?*const anyopaque, __length: usize, __flags: c_uint) c_int;
pub extern fn pkey_alloc(__flags: c_uint, __access_restrictions: c_uint) c_int;
pub extern fn pkey_set(__key: c_int, __access_restrictions: c_uint) c_int;
pub extern fn pkey_get(__key: c_int) c_int;
pub extern fn pkey_free(__key: c_int) c_int;
pub extern fn pkey_mprotect(__addr: ?*anyopaque, __len: usize, __prot: c_int, __pkey: c_int) c_int;
pub extern fn mseal(__addr: ?*anyopaque, __len: usize, flags: c_ulong) c_int;
pub extern fn mmap(__addr: ?*anyopaque, __len: usize, __prot: c_int, __flags: c_int, __fd: c_int, __offset: __off_t) ?*anyopaque;
pub extern fn mmap64(__addr: ?*anyopaque, __len: usize, __prot: c_int, __flags: c_int, __fd: c_int, __offset: __off64_t) ?*anyopaque;
pub extern fn munmap(__addr: ?*anyopaque, __len: usize) c_int;
pub extern fn mprotect(__addr: ?*anyopaque, __len: usize, __prot: c_int) c_int;
pub extern fn msync(__addr: ?*anyopaque, __len: usize, __flags: c_int) c_int;
pub extern fn madvise(__addr: ?*anyopaque, __len: usize, __advice: c_int) c_int;
pub extern fn posix_madvise(__addr: ?*anyopaque, __len: usize, __advice: c_int) c_int;
pub extern fn mlock(__addr: ?*const anyopaque, __len: usize) c_int;
pub extern fn munlock(__addr: ?*const anyopaque, __len: usize) c_int;
pub extern fn mlockall(__flags: c_int) c_int;
pub extern fn munlockall() c_int;
pub extern fn mincore(__start: ?*anyopaque, __len: usize, __vec: [*c]u8) c_int;
pub extern fn mremap(__addr: ?*anyopaque, __old_len: usize, __new_len: usize, __flags: c_int, ...) ?*anyopaque;
pub extern fn remap_file_pages(__start: ?*anyopaque, __size: usize, __prot: c_int, __pgoff: usize, __flags: c_int) c_int;
pub extern fn shm_open(__name: [*c]const u8, __oflag: c_int, __mode: mode_t) c_int;
pub extern fn shm_unlink(__name: [*c]const u8) c_int;
pub const struct_iovec = extern struct {
    iov_base: ?*anyopaque = null,
    iov_len: usize = 0,
};
pub extern fn process_madvise(__pid_fd: c_int, __iov: [*c]const struct_iovec, __count: usize, __advice: c_int, __flags: c_uint) __ssize_t;
pub extern fn process_mrelease(pidfd: c_int, flags: c_uint) c_int;
pub const gid_t = __gid_t;
pub const uid_t = __uid_t;
pub const useconds_t = __useconds_t;
pub const pid_t = __pid_t;
pub const socklen_t = __socklen_t;
pub extern fn access(__name: [*c]const u8, __type: c_int) c_int;
pub extern fn euidaccess(__name: [*c]const u8, __type: c_int) c_int;
pub extern fn eaccess(__name: [*c]const u8, __type: c_int) c_int;
pub extern fn execveat(__fd: c_int, __path: [*c]const u8, __argv: [*c]const [*c]u8, __envp: [*c]const [*c]u8, __flags: c_int) c_int;
pub extern fn faccessat(__fd: c_int, __file: [*c]const u8, __type: c_int, __flag: c_int) c_int;
pub extern fn lseek(__fd: c_int, __offset: __off_t, __whence: c_int) __off_t;
pub extern fn lseek64(__fd: c_int, __offset: __off64_t, __whence: c_int) __off64_t;
pub extern fn close(__fd: c_int) c_int;
pub extern fn closefrom(__lowfd: c_int) void;
pub extern fn read(__fd: c_int, __buf: ?*anyopaque, __nbytes: usize) isize;
pub extern fn write(__fd: c_int, __buf: ?*const anyopaque, __n: usize) isize;
pub extern fn pread(__fd: c_int, __buf: ?*anyopaque, __nbytes: usize, __offset: __off_t) isize;
pub extern fn pwrite(__fd: c_int, __buf: ?*const anyopaque, __n: usize, __offset: __off_t) isize;
pub extern fn pread64(__fd: c_int, __buf: ?*anyopaque, __nbytes: usize, __offset: __off64_t) isize;
pub extern fn pwrite64(__fd: c_int, __buf: ?*const anyopaque, __n: usize, __offset: __off64_t) isize;
pub extern fn pipe(__pipedes: [*c]c_int) c_int;
pub extern fn pipe2(__pipedes: [*c]c_int, __flags: c_int) c_int;
pub extern fn alarm(__seconds: c_uint) c_uint;
pub extern fn sleep(__seconds: c_uint) c_uint;
pub extern fn ualarm(__value: __useconds_t, __interval: __useconds_t) __useconds_t;
pub extern fn usleep(__useconds: __useconds_t) c_int;
pub extern fn pause() c_int;
pub extern fn chown(__file: [*c]const u8, __owner: __uid_t, __group: __gid_t) c_int;
pub extern fn fchown(__fd: c_int, __owner: __uid_t, __group: __gid_t) c_int;
pub extern fn lchown(__file: [*c]const u8, __owner: __uid_t, __group: __gid_t) c_int;
pub extern fn fchownat(__fd: c_int, __file: [*c]const u8, __owner: __uid_t, __group: __gid_t, __flag: c_int) c_int;
pub extern fn chdir(__path: [*c]const u8) c_int;
pub extern fn fchdir(__fd: c_int) c_int;
pub extern fn getcwd(__buf: [*c]u8, __size: usize) [*c]u8;
pub extern fn get_current_dir_name() [*c]u8;
pub extern fn getwd(__buf: [*c]u8) [*c]u8;
pub extern fn dup(__fd: c_int) c_int;
pub extern fn dup2(__fd: c_int, __fd2: c_int) c_int;
pub extern fn dup3(__fd: c_int, __fd2: c_int, __flags: c_int) c_int;
pub extern var __environ: [*c][*c]u8;
pub extern var environ: [*c][*c]u8;
pub extern fn execve(__path: [*c]const u8, __argv: [*c]const [*c]u8, __envp: [*c]const [*c]u8) c_int;
pub extern fn fexecve(__fd: c_int, __argv: [*c]const [*c]u8, __envp: [*c]const [*c]u8) c_int;
pub extern fn execv(__path: [*c]const u8, __argv: [*c]const [*c]u8) c_int;
pub extern fn execle(__path: [*c]const u8, __arg: [*c]const u8, ...) c_int;
pub extern fn execl(__path: [*c]const u8, __arg: [*c]const u8, ...) c_int;
pub extern fn execvp(__file: [*c]const u8, __argv: [*c]const [*c]u8) c_int;
pub extern fn execlp(__file: [*c]const u8, __arg: [*c]const u8, ...) c_int;
pub extern fn execvpe(__file: [*c]const u8, __argv: [*c]const [*c]u8, __envp: [*c]const [*c]u8) c_int;
pub extern fn nice(__inc: c_int) c_int;
pub extern fn _exit(__status: c_int) noreturn;
pub const _PC_LINK_MAX: c_int = 0;
pub const _PC_MAX_CANON: c_int = 1;
pub const _PC_MAX_INPUT: c_int = 2;
pub const _PC_NAME_MAX: c_int = 3;
pub const _PC_PATH_MAX: c_int = 4;
pub const _PC_PIPE_BUF: c_int = 5;
pub const _PC_CHOWN_RESTRICTED: c_int = 6;
pub const _PC_NO_TRUNC: c_int = 7;
pub const _PC_VDISABLE: c_int = 8;
pub const _PC_SYNC_IO: c_int = 9;
pub const _PC_ASYNC_IO: c_int = 10;
pub const _PC_PRIO_IO: c_int = 11;
pub const _PC_SOCK_MAXBUF: c_int = 12;
pub const _PC_FILESIZEBITS: c_int = 13;
pub const _PC_REC_INCR_XFER_SIZE: c_int = 14;
pub const _PC_REC_MAX_XFER_SIZE: c_int = 15;
pub const _PC_REC_MIN_XFER_SIZE: c_int = 16;
pub const _PC_REC_XFER_ALIGN: c_int = 17;
pub const _PC_ALLOC_SIZE_MIN: c_int = 18;
pub const _PC_SYMLINK_MAX: c_int = 19;
pub const _PC_2_SYMLINKS: c_int = 20;
const enum_unnamed_7 = c_uint;
pub const _SC_ARG_MAX: c_int = 0;
pub const _SC_CHILD_MAX: c_int = 1;
pub const _SC_CLK_TCK: c_int = 2;
pub const _SC_NGROUPS_MAX: c_int = 3;
pub const _SC_OPEN_MAX: c_int = 4;
pub const _SC_STREAM_MAX: c_int = 5;
pub const _SC_TZNAME_MAX: c_int = 6;
pub const _SC_JOB_CONTROL: c_int = 7;
pub const _SC_SAVED_IDS: c_int = 8;
pub const _SC_REALTIME_SIGNALS: c_int = 9;
pub const _SC_PRIORITY_SCHEDULING: c_int = 10;
pub const _SC_TIMERS: c_int = 11;
pub const _SC_ASYNCHRONOUS_IO: c_int = 12;
pub const _SC_PRIORITIZED_IO: c_int = 13;
pub const _SC_SYNCHRONIZED_IO: c_int = 14;
pub const _SC_FSYNC: c_int = 15;
pub const _SC_MAPPED_FILES: c_int = 16;
pub const _SC_MEMLOCK: c_int = 17;
pub const _SC_MEMLOCK_RANGE: c_int = 18;
pub const _SC_MEMORY_PROTECTION: c_int = 19;
pub const _SC_MESSAGE_PASSING: c_int = 20;
pub const _SC_SEMAPHORES: c_int = 21;
pub const _SC_SHARED_MEMORY_OBJECTS: c_int = 22;
pub const _SC_AIO_LISTIO_MAX: c_int = 23;
pub const _SC_AIO_MAX: c_int = 24;
pub const _SC_AIO_PRIO_DELTA_MAX: c_int = 25;
pub const _SC_DELAYTIMER_MAX: c_int = 26;
pub const _SC_MQ_OPEN_MAX: c_int = 27;
pub const _SC_MQ_PRIO_MAX: c_int = 28;
pub const _SC_VERSION: c_int = 29;
pub const _SC_PAGESIZE: c_int = 30;
pub const _SC_RTSIG_MAX: c_int = 31;
pub const _SC_SEM_NSEMS_MAX: c_int = 32;
pub const _SC_SEM_VALUE_MAX: c_int = 33;
pub const _SC_SIGQUEUE_MAX: c_int = 34;
pub const _SC_TIMER_MAX: c_int = 35;
pub const _SC_BC_BASE_MAX: c_int = 36;
pub const _SC_BC_DIM_MAX: c_int = 37;
pub const _SC_BC_SCALE_MAX: c_int = 38;
pub const _SC_BC_STRING_MAX: c_int = 39;
pub const _SC_COLL_WEIGHTS_MAX: c_int = 40;
pub const _SC_EQUIV_CLASS_MAX: c_int = 41;
pub const _SC_EXPR_NEST_MAX: c_int = 42;
pub const _SC_LINE_MAX: c_int = 43;
pub const _SC_RE_DUP_MAX: c_int = 44;
pub const _SC_CHARCLASS_NAME_MAX: c_int = 45;
pub const _SC_2_VERSION: c_int = 46;
pub const _SC_2_C_BIND: c_int = 47;
pub const _SC_2_C_DEV: c_int = 48;
pub const _SC_2_FORT_DEV: c_int = 49;
pub const _SC_2_FORT_RUN: c_int = 50;
pub const _SC_2_SW_DEV: c_int = 51;
pub const _SC_2_LOCALEDEF: c_int = 52;
pub const _SC_PII: c_int = 53;
pub const _SC_PII_XTI: c_int = 54;
pub const _SC_PII_SOCKET: c_int = 55;
pub const _SC_PII_INTERNET: c_int = 56;
pub const _SC_PII_OSI: c_int = 57;
pub const _SC_POLL: c_int = 58;
pub const _SC_SELECT: c_int = 59;
pub const _SC_UIO_MAXIOV: c_int = 60;
pub const _SC_IOV_MAX: c_int = 60;
pub const _SC_PII_INTERNET_STREAM: c_int = 61;
pub const _SC_PII_INTERNET_DGRAM: c_int = 62;
pub const _SC_PII_OSI_COTS: c_int = 63;
pub const _SC_PII_OSI_CLTS: c_int = 64;
pub const _SC_PII_OSI_M: c_int = 65;
pub const _SC_T_IOV_MAX: c_int = 66;
pub const _SC_THREADS: c_int = 67;
pub const _SC_THREAD_SAFE_FUNCTIONS: c_int = 68;
pub const _SC_GETGR_R_SIZE_MAX: c_int = 69;
pub const _SC_GETPW_R_SIZE_MAX: c_int = 70;
pub const _SC_LOGIN_NAME_MAX: c_int = 71;
pub const _SC_TTY_NAME_MAX: c_int = 72;
pub const _SC_THREAD_DESTRUCTOR_ITERATIONS: c_int = 73;
pub const _SC_THREAD_KEYS_MAX: c_int = 74;
pub const _SC_THREAD_STACK_MIN: c_int = 75;
pub const _SC_THREAD_THREADS_MAX: c_int = 76;
pub const _SC_THREAD_ATTR_STACKADDR: c_int = 77;
pub const _SC_THREAD_ATTR_STACKSIZE: c_int = 78;
pub const _SC_THREAD_PRIORITY_SCHEDULING: c_int = 79;
pub const _SC_THREAD_PRIO_INHERIT: c_int = 80;
pub const _SC_THREAD_PRIO_PROTECT: c_int = 81;
pub const _SC_THREAD_PROCESS_SHARED: c_int = 82;
pub const _SC_NPROCESSORS_CONF: c_int = 83;
pub const _SC_NPROCESSORS_ONLN: c_int = 84;
pub const _SC_PHYS_PAGES: c_int = 85;
pub const _SC_AVPHYS_PAGES: c_int = 86;
pub const _SC_ATEXIT_MAX: c_int = 87;
pub const _SC_PASS_MAX: c_int = 88;
pub const _SC_XOPEN_VERSION: c_int = 89;
pub const _SC_XOPEN_XCU_VERSION: c_int = 90;
pub const _SC_XOPEN_UNIX: c_int = 91;
pub const _SC_XOPEN_CRYPT: c_int = 92;
pub const _SC_XOPEN_ENH_I18N: c_int = 93;
pub const _SC_XOPEN_SHM: c_int = 94;
pub const _SC_2_CHAR_TERM: c_int = 95;
pub const _SC_2_C_VERSION: c_int = 96;
pub const _SC_2_UPE: c_int = 97;
pub const _SC_XOPEN_XPG2: c_int = 98;
pub const _SC_XOPEN_XPG3: c_int = 99;
pub const _SC_XOPEN_XPG4: c_int = 100;
pub const _SC_CHAR_BIT: c_int = 101;
pub const _SC_CHAR_MAX: c_int = 102;
pub const _SC_CHAR_MIN: c_int = 103;
pub const _SC_INT_MAX: c_int = 104;
pub const _SC_INT_MIN: c_int = 105;
pub const _SC_LONG_BIT: c_int = 106;
pub const _SC_WORD_BIT: c_int = 107;
pub const _SC_MB_LEN_MAX: c_int = 108;
pub const _SC_NZERO: c_int = 109;
pub const _SC_SSIZE_MAX: c_int = 110;
pub const _SC_SCHAR_MAX: c_int = 111;
pub const _SC_SCHAR_MIN: c_int = 112;
pub const _SC_SHRT_MAX: c_int = 113;
pub const _SC_SHRT_MIN: c_int = 114;
pub const _SC_UCHAR_MAX: c_int = 115;
pub const _SC_UINT_MAX: c_int = 116;
pub const _SC_ULONG_MAX: c_int = 117;
pub const _SC_USHRT_MAX: c_int = 118;
pub const _SC_NL_ARGMAX: c_int = 119;
pub const _SC_NL_LANGMAX: c_int = 120;
pub const _SC_NL_MSGMAX: c_int = 121;
pub const _SC_NL_NMAX: c_int = 122;
pub const _SC_NL_SETMAX: c_int = 123;
pub const _SC_NL_TEXTMAX: c_int = 124;
pub const _SC_XBS5_ILP32_OFF32: c_int = 125;
pub const _SC_XBS5_ILP32_OFFBIG: c_int = 126;
pub const _SC_XBS5_LP64_OFF64: c_int = 127;
pub const _SC_XBS5_LPBIG_OFFBIG: c_int = 128;
pub const _SC_XOPEN_LEGACY: c_int = 129;
pub const _SC_XOPEN_REALTIME: c_int = 130;
pub const _SC_XOPEN_REALTIME_THREADS: c_int = 131;
pub const _SC_ADVISORY_INFO: c_int = 132;
pub const _SC_BARRIERS: c_int = 133;
pub const _SC_BASE: c_int = 134;
pub const _SC_C_LANG_SUPPORT: c_int = 135;
pub const _SC_C_LANG_SUPPORT_R: c_int = 136;
pub const _SC_CLOCK_SELECTION: c_int = 137;
pub const _SC_CPUTIME: c_int = 138;
pub const _SC_THREAD_CPUTIME: c_int = 139;
pub const _SC_DEVICE_IO: c_int = 140;
pub const _SC_DEVICE_SPECIFIC: c_int = 141;
pub const _SC_DEVICE_SPECIFIC_R: c_int = 142;
pub const _SC_FD_MGMT: c_int = 143;
pub const _SC_FIFO: c_int = 144;
pub const _SC_PIPE: c_int = 145;
pub const _SC_FILE_ATTRIBUTES: c_int = 146;
pub const _SC_FILE_LOCKING: c_int = 147;
pub const _SC_FILE_SYSTEM: c_int = 148;
pub const _SC_MONOTONIC_CLOCK: c_int = 149;
pub const _SC_MULTI_PROCESS: c_int = 150;
pub const _SC_SINGLE_PROCESS: c_int = 151;
pub const _SC_NETWORKING: c_int = 152;
pub const _SC_READER_WRITER_LOCKS: c_int = 153;
pub const _SC_SPIN_LOCKS: c_int = 154;
pub const _SC_REGEXP: c_int = 155;
pub const _SC_REGEX_VERSION: c_int = 156;
pub const _SC_SHELL: c_int = 157;
pub const _SC_SIGNALS: c_int = 158;
pub const _SC_SPAWN: c_int = 159;
pub const _SC_SPORADIC_SERVER: c_int = 160;
pub const _SC_THREAD_SPORADIC_SERVER: c_int = 161;
pub const _SC_SYSTEM_DATABASE: c_int = 162;
pub const _SC_SYSTEM_DATABASE_R: c_int = 163;
pub const _SC_TIMEOUTS: c_int = 164;
pub const _SC_TYPED_MEMORY_OBJECTS: c_int = 165;
pub const _SC_USER_GROUPS: c_int = 166;
pub const _SC_USER_GROUPS_R: c_int = 167;
pub const _SC_2_PBS: c_int = 168;
pub const _SC_2_PBS_ACCOUNTING: c_int = 169;
pub const _SC_2_PBS_LOCATE: c_int = 170;
pub const _SC_2_PBS_MESSAGE: c_int = 171;
pub const _SC_2_PBS_TRACK: c_int = 172;
pub const _SC_SYMLOOP_MAX: c_int = 173;
pub const _SC_STREAMS: c_int = 174;
pub const _SC_2_PBS_CHECKPOINT: c_int = 175;
pub const _SC_V6_ILP32_OFF32: c_int = 176;
pub const _SC_V6_ILP32_OFFBIG: c_int = 177;
pub const _SC_V6_LP64_OFF64: c_int = 178;
pub const _SC_V6_LPBIG_OFFBIG: c_int = 179;
pub const _SC_HOST_NAME_MAX: c_int = 180;
pub const _SC_TRACE: c_int = 181;
pub const _SC_TRACE_EVENT_FILTER: c_int = 182;
pub const _SC_TRACE_INHERIT: c_int = 183;
pub const _SC_TRACE_LOG: c_int = 184;
pub const _SC_LEVEL1_ICACHE_SIZE: c_int = 185;
pub const _SC_LEVEL1_ICACHE_ASSOC: c_int = 186;
pub const _SC_LEVEL1_ICACHE_LINESIZE: c_int = 187;
pub const _SC_LEVEL1_DCACHE_SIZE: c_int = 188;
pub const _SC_LEVEL1_DCACHE_ASSOC: c_int = 189;
pub const _SC_LEVEL1_DCACHE_LINESIZE: c_int = 190;
pub const _SC_LEVEL2_CACHE_SIZE: c_int = 191;
pub const _SC_LEVEL2_CACHE_ASSOC: c_int = 192;
pub const _SC_LEVEL2_CACHE_LINESIZE: c_int = 193;
pub const _SC_LEVEL3_CACHE_SIZE: c_int = 194;
pub const _SC_LEVEL3_CACHE_ASSOC: c_int = 195;
pub const _SC_LEVEL3_CACHE_LINESIZE: c_int = 196;
pub const _SC_LEVEL4_CACHE_SIZE: c_int = 197;
pub const _SC_LEVEL4_CACHE_ASSOC: c_int = 198;
pub const _SC_LEVEL4_CACHE_LINESIZE: c_int = 199;
pub const _SC_IPV6: c_int = 235;
pub const _SC_RAW_SOCKETS: c_int = 236;
pub const _SC_V7_ILP32_OFF32: c_int = 237;
pub const _SC_V7_ILP32_OFFBIG: c_int = 238;
pub const _SC_V7_LP64_OFF64: c_int = 239;
pub const _SC_V7_LPBIG_OFFBIG: c_int = 240;
pub const _SC_SS_REPL_MAX: c_int = 241;
pub const _SC_TRACE_EVENT_NAME_MAX: c_int = 242;
pub const _SC_TRACE_NAME_MAX: c_int = 243;
pub const _SC_TRACE_SYS_MAX: c_int = 244;
pub const _SC_TRACE_USER_EVENT_MAX: c_int = 245;
pub const _SC_XOPEN_STREAMS: c_int = 246;
pub const _SC_THREAD_ROBUST_PRIO_INHERIT: c_int = 247;
pub const _SC_THREAD_ROBUST_PRIO_PROTECT: c_int = 248;
pub const _SC_MINSIGSTKSZ: c_int = 249;
pub const _SC_SIGSTKSZ: c_int = 250;
const enum_unnamed_8 = c_uint;
pub const _CS_PATH: c_int = 0;
pub const _CS_V6_WIDTH_RESTRICTED_ENVS: c_int = 1;
pub const _CS_GNU_LIBC_VERSION: c_int = 2;
pub const _CS_GNU_LIBPTHREAD_VERSION: c_int = 3;
pub const _CS_V5_WIDTH_RESTRICTED_ENVS: c_int = 4;
pub const _CS_V7_WIDTH_RESTRICTED_ENVS: c_int = 5;
pub const _CS_LFS_CFLAGS: c_int = 1000;
pub const _CS_LFS_LDFLAGS: c_int = 1001;
pub const _CS_LFS_LIBS: c_int = 1002;
pub const _CS_LFS_LINTFLAGS: c_int = 1003;
pub const _CS_LFS64_CFLAGS: c_int = 1004;
pub const _CS_LFS64_LDFLAGS: c_int = 1005;
pub const _CS_LFS64_LIBS: c_int = 1006;
pub const _CS_LFS64_LINTFLAGS: c_int = 1007;
pub const _CS_XBS5_ILP32_OFF32_CFLAGS: c_int = 1100;
pub const _CS_XBS5_ILP32_OFF32_LDFLAGS: c_int = 1101;
pub const _CS_XBS5_ILP32_OFF32_LIBS: c_int = 1102;
pub const _CS_XBS5_ILP32_OFF32_LINTFLAGS: c_int = 1103;
pub const _CS_XBS5_ILP32_OFFBIG_CFLAGS: c_int = 1104;
pub const _CS_XBS5_ILP32_OFFBIG_LDFLAGS: c_int = 1105;
pub const _CS_XBS5_ILP32_OFFBIG_LIBS: c_int = 1106;
pub const _CS_XBS5_ILP32_OFFBIG_LINTFLAGS: c_int = 1107;
pub const _CS_XBS5_LP64_OFF64_CFLAGS: c_int = 1108;
pub const _CS_XBS5_LP64_OFF64_LDFLAGS: c_int = 1109;
pub const _CS_XBS5_LP64_OFF64_LIBS: c_int = 1110;
pub const _CS_XBS5_LP64_OFF64_LINTFLAGS: c_int = 1111;
pub const _CS_XBS5_LPBIG_OFFBIG_CFLAGS: c_int = 1112;
pub const _CS_XBS5_LPBIG_OFFBIG_LDFLAGS: c_int = 1113;
pub const _CS_XBS5_LPBIG_OFFBIG_LIBS: c_int = 1114;
pub const _CS_XBS5_LPBIG_OFFBIG_LINTFLAGS: c_int = 1115;
pub const _CS_POSIX_V6_ILP32_OFF32_CFLAGS: c_int = 1116;
pub const _CS_POSIX_V6_ILP32_OFF32_LDFLAGS: c_int = 1117;
pub const _CS_POSIX_V6_ILP32_OFF32_LIBS: c_int = 1118;
pub const _CS_POSIX_V6_ILP32_OFF32_LINTFLAGS: c_int = 1119;
pub const _CS_POSIX_V6_ILP32_OFFBIG_CFLAGS: c_int = 1120;
pub const _CS_POSIX_V6_ILP32_OFFBIG_LDFLAGS: c_int = 1121;
pub const _CS_POSIX_V6_ILP32_OFFBIG_LIBS: c_int = 1122;
pub const _CS_POSIX_V6_ILP32_OFFBIG_LINTFLAGS: c_int = 1123;
pub const _CS_POSIX_V6_LP64_OFF64_CFLAGS: c_int = 1124;
pub const _CS_POSIX_V6_LP64_OFF64_LDFLAGS: c_int = 1125;
pub const _CS_POSIX_V6_LP64_OFF64_LIBS: c_int = 1126;
pub const _CS_POSIX_V6_LP64_OFF64_LINTFLAGS: c_int = 1127;
pub const _CS_POSIX_V6_LPBIG_OFFBIG_CFLAGS: c_int = 1128;
pub const _CS_POSIX_V6_LPBIG_OFFBIG_LDFLAGS: c_int = 1129;
pub const _CS_POSIX_V6_LPBIG_OFFBIG_LIBS: c_int = 1130;
pub const _CS_POSIX_V6_LPBIG_OFFBIG_LINTFLAGS: c_int = 1131;
pub const _CS_POSIX_V7_ILP32_OFF32_CFLAGS: c_int = 1132;
pub const _CS_POSIX_V7_ILP32_OFF32_LDFLAGS: c_int = 1133;
pub const _CS_POSIX_V7_ILP32_OFF32_LIBS: c_int = 1134;
pub const _CS_POSIX_V7_ILP32_OFF32_LINTFLAGS: c_int = 1135;
pub const _CS_POSIX_V7_ILP32_OFFBIG_CFLAGS: c_int = 1136;
pub const _CS_POSIX_V7_ILP32_OFFBIG_LDFLAGS: c_int = 1137;
pub const _CS_POSIX_V7_ILP32_OFFBIG_LIBS: c_int = 1138;
pub const _CS_POSIX_V7_ILP32_OFFBIG_LINTFLAGS: c_int = 1139;
pub const _CS_POSIX_V7_LP64_OFF64_CFLAGS: c_int = 1140;
pub const _CS_POSIX_V7_LP64_OFF64_LDFLAGS: c_int = 1141;
pub const _CS_POSIX_V7_LP64_OFF64_LIBS: c_int = 1142;
pub const _CS_POSIX_V7_LP64_OFF64_LINTFLAGS: c_int = 1143;
pub const _CS_POSIX_V7_LPBIG_OFFBIG_CFLAGS: c_int = 1144;
pub const _CS_POSIX_V7_LPBIG_OFFBIG_LDFLAGS: c_int = 1145;
pub const _CS_POSIX_V7_LPBIG_OFFBIG_LIBS: c_int = 1146;
pub const _CS_POSIX_V7_LPBIG_OFFBIG_LINTFLAGS: c_int = 1147;
pub const _CS_V6_ENV: c_int = 1148;
pub const _CS_V7_ENV: c_int = 1149;
const enum_unnamed_9 = c_uint;
pub extern fn pathconf(__path: [*c]const u8, __name: c_int) c_long;
pub extern fn fpathconf(__fd: c_int, __name: c_int) c_long;
pub extern fn sysconf(__name: c_int) c_long;
pub extern fn confstr(__name: c_int, __buf: [*c]u8, __len: usize) usize;
pub extern fn getpid() __pid_t;
pub extern fn getppid() __pid_t;
pub extern fn getpgrp() __pid_t;
pub extern fn __getpgid(__pid: __pid_t) __pid_t;
pub extern fn getpgid(__pid: __pid_t) __pid_t;
pub extern fn setpgid(__pid: __pid_t, __pgid: __pid_t) c_int;
pub extern fn setpgrp() c_int;
pub extern fn setsid() __pid_t;
pub extern fn getsid(__pid: __pid_t) __pid_t;
pub extern fn getuid() __uid_t;
pub extern fn geteuid() __uid_t;
pub extern fn getgid() __gid_t;
pub extern fn getegid() __gid_t;
pub extern fn getgroups(__size: c_int, __list: [*c]__gid_t) c_int;
pub extern fn group_member(__gid: __gid_t) c_int;
pub extern fn setuid(__uid: __uid_t) c_int;
pub extern fn setreuid(__ruid: __uid_t, __euid: __uid_t) c_int;
pub extern fn seteuid(__uid: __uid_t) c_int;
pub extern fn setgid(__gid: __gid_t) c_int;
pub extern fn setregid(__rgid: __gid_t, __egid: __gid_t) c_int;
pub extern fn setegid(__gid: __gid_t) c_int;
pub extern fn getresuid(__ruid: [*c]__uid_t, __euid: [*c]__uid_t, __suid: [*c]__uid_t) c_int;
pub extern fn getresgid(__rgid: [*c]__gid_t, __egid: [*c]__gid_t, __sgid: [*c]__gid_t) c_int;
pub extern fn setresuid(__ruid: __uid_t, __euid: __uid_t, __suid: __uid_t) c_int;
pub extern fn setresgid(__rgid: __gid_t, __egid: __gid_t, __sgid: __gid_t) c_int;
pub extern fn fork() __pid_t;
pub extern fn vfork() __pid_t;
pub extern fn _Fork() __pid_t;
pub extern fn ttyname(__fd: c_int) [*c]u8;
pub extern fn ttyname_r(__fd: c_int, __buf: [*c]u8, __buflen: usize) c_int;
pub extern fn isatty(__fd: c_int) c_int;
pub extern fn ttyslot() c_int;
pub extern fn link(__from: [*c]const u8, __to: [*c]const u8) c_int;
pub extern fn linkat(__fromfd: c_int, __from: [*c]const u8, __tofd: c_int, __to: [*c]const u8, __flags: c_int) c_int;
pub extern fn symlink(__from: [*c]const u8, __to: [*c]const u8) c_int;
pub extern fn readlink(noalias __path: [*c]const u8, noalias __buf: [*c]u8, __len: usize) isize;
pub extern fn symlinkat(__from: [*c]const u8, __tofd: c_int, __to: [*c]const u8) c_int;
pub extern fn readlinkat(__fd: c_int, noalias __path: [*c]const u8, noalias __buf: [*c]u8, __len: usize) isize;
pub extern fn unlink(__name: [*c]const u8) c_int;
pub extern fn unlinkat(__fd: c_int, __name: [*c]const u8, __flag: c_int) c_int;
pub extern fn rmdir(__path: [*c]const u8) c_int;
pub extern fn tcgetpgrp(__fd: c_int) __pid_t;
pub extern fn tcsetpgrp(__fd: c_int, __pgrp_id: __pid_t) c_int;
pub extern fn getlogin() [*c]u8;
pub extern fn getlogin_r(__name: [*c]u8, __name_len: usize) c_int;
pub extern fn setlogin(__name: [*c]const u8) c_int;
pub extern var optarg: [*c]u8;
pub extern var optind: c_int;
pub extern var opterr: c_int;
pub extern var optopt: c_int;
pub extern fn getopt(___argc: c_int, ___argv: [*c]const [*c]u8, __shortopts: [*c]const u8) c_int;
pub extern fn gethostname(__name: [*c]u8, __len: usize) c_int;
pub extern fn sethostname(__name: [*c]const u8, __len: usize) c_int;
pub extern fn sethostid(__id: c_long) c_int;
pub extern fn getdomainname(__name: [*c]u8, __len: usize) c_int;
pub extern fn setdomainname(__name: [*c]const u8, __len: usize) c_int;
pub extern fn vhangup() c_int;
pub extern fn revoke(__file: [*c]const u8) c_int;
pub extern fn profil(__sample_buffer: [*c]c_ushort, __size: usize, __offset: usize, __scale: c_uint) c_int;
pub extern fn acct(__name: [*c]const u8) c_int;
pub extern fn getusershell() [*c]u8;
pub extern fn endusershell() void;
pub extern fn setusershell() void;
pub extern fn daemon(__nochdir: c_int, __noclose: c_int) c_int;
pub extern fn chroot(__path: [*c]const u8) c_int;
pub extern fn getpass(__prompt: [*c]const u8) [*c]u8;
pub extern fn fsync(__fd: c_int) c_int;
pub extern fn syncfs(__fd: c_int) c_int;
pub extern fn gethostid() c_long;
pub extern fn sync() void;
pub extern fn getpagesize() c_int;
pub extern fn getdtablesize() c_int;
pub extern fn truncate(__file: [*c]const u8, __length: __off_t) c_int;
pub extern fn truncate64(__file: [*c]const u8, __length: __off64_t) c_int;
pub extern fn ftruncate(__fd: c_int, __length: __off_t) c_int;
pub extern fn ftruncate64(__fd: c_int, __length: __off64_t) c_int;
pub extern fn brk(__addr: ?*anyopaque) c_int;
pub extern fn sbrk(__delta: isize) ?*anyopaque;
pub extern fn syscall(__sysno: c_long, ...) c_long;
pub extern fn lockf(__fd: c_int, __cmd: c_int, __len: __off_t) c_int;
pub extern fn lockf64(__fd: c_int, __cmd: c_int, __len: __off64_t) c_int;
pub extern fn copy_file_range(__infd: c_int, __pinoff: [*c]__off64_t, __outfd: c_int, __poutoff: [*c]__off64_t, __length: usize, __flags: c_uint) isize;
pub extern fn fdatasync(__fildes: c_int) c_int;
pub extern fn crypt(__key: [*c]const u8, __salt: [*c]const u8) [*c]u8;
pub extern fn swab(noalias __from: ?*const anyopaque, noalias __to: ?*anyopaque, __n: isize) void;
pub extern fn getentropy(__buffer: ?*anyopaque, __length: usize) c_int;
pub extern fn close_range(__fd: c_uint, __max_fd: c_uint, __flags: c_int) c_int;
pub extern fn gettid() __pid_t;
pub const struct_flock = extern struct {
    l_type: c_short = 0,
    l_whence: c_short = 0,
    l_start: __off_t = 0,
    l_len: __off_t = 0,
    l_pid: __pid_t = 0,
};
pub const struct_flock64 = extern struct {
    l_type: c_short = 0,
    l_whence: c_short = 0,
    l_start: __off64_t = 0,
    l_len: __off64_t = 0,
    l_pid: __pid_t = 0,
};
pub const F_OWNER_TID: c_int = 0;
pub const F_OWNER_PID: c_int = 1;
pub const F_OWNER_PGRP: c_int = 2;
pub const F_OWNER_GID: c_int = 2;
pub const enum___pid_type = c_uint;
pub const struct_f_owner_ex = extern struct {
    type: enum___pid_type = @import("std").mem.zeroes(enum___pid_type),
    pid: __pid_t = 0,
};
pub const struct_file_handle = extern struct {
    handle_bytes: c_uint = 0,
    handle_type: c_int = 0,
    _f_handle: [0]u8 = @import("std").mem.zeroes([0]u8),
    pub fn f_handle(_self: anytype) __helpers.FlexibleArrayType(@TypeOf(_self), @typeInfo(@TypeOf(_self.*._f_handle)).array.child) {
        return @ptrCast(@alignCast(&_self.*._f_handle));
    }
};
pub extern fn readahead(__fd: c_int, __offset: __off64_t, __count: usize) __ssize_t;
pub extern fn sync_file_range(__fd: c_int, __offset: __off64_t, __count: __off64_t, __flags: c_uint) c_int;
pub extern fn vmsplice(__fdout: c_int, __iov: [*c]const struct_iovec, __count: usize, __flags: c_uint) __ssize_t;
pub extern fn splice(__fdin: c_int, __offin: [*c]__off64_t, __fdout: c_int, __offout: [*c]__off64_t, __len: usize, __flags: c_uint) __ssize_t;
pub extern fn tee(__fdin: c_int, __fdout: c_int, __len: usize, __flags: c_uint) __ssize_t;
pub extern fn fallocate(__fd: c_int, __mode: c_int, __offset: __off_t, __len: __off_t) c_int;
pub extern fn fallocate64(__fd: c_int, __mode: c_int, __offset: __off64_t, __len: __off64_t) c_int;
pub extern fn name_to_handle_at(__dfd: c_int, __name: [*c]const u8, __handle: [*c]struct_file_handle, __mnt_id: [*c]c_int, __flags: c_int) c_int;
pub extern fn open_by_handle_at(__mountdirfd: c_int, __handle: [*c]struct_file_handle, __flags: c_int) c_int;
pub const __s8 = i8;
pub const __u8 = u8;
pub const __s16 = c_short;
pub const __u16 = c_ushort;
pub const __s32 = c_int;
pub const __u32 = c_uint;
pub const __s64 = c_longlong;
pub const __u64 = c_ulonglong;
pub const __kernel_fd_set = extern struct {
    fds_bits: [16]c_ulong = @import("std").mem.zeroes([16]c_ulong),
};
pub const __kernel_sighandler_t = ?*const fn (c_int) callconv(.c) void;
pub const __kernel_key_t = c_int;
pub const __kernel_mqd_t = c_int;
pub const __kernel_old_uid_t = c_ushort;
pub const __kernel_old_gid_t = c_ushort;
pub const __kernel_old_dev_t = c_ulong;
pub const __kernel_long_t = c_long;
pub const __kernel_ulong_t = c_ulong;
pub const __kernel_ino_t = __kernel_ulong_t;
pub const __kernel_mode_t = c_uint;
pub const __kernel_pid_t = c_int;
pub const __kernel_ipc_pid_t = c_int;
pub const __kernel_uid_t = c_uint;
pub const __kernel_gid_t = c_uint;
pub const __kernel_suseconds_t = __kernel_long_t;
pub const __kernel_daddr_t = c_int;
pub const __kernel_uid32_t = c_uint;
pub const __kernel_gid32_t = c_uint;
pub const __kernel_size_t = __kernel_ulong_t;
pub const __kernel_ssize_t = __kernel_long_t;
pub const __kernel_ptrdiff_t = __kernel_long_t;
pub const __kernel_fsid_t = extern struct {
    val: [2]c_int = @import("std").mem.zeroes([2]c_int),
};
pub const __kernel_off_t = __kernel_long_t;
pub const __kernel_loff_t = c_longlong;
pub const __kernel_uoff_t = c_ulonglong;
pub const __kernel_old_time_t = __kernel_long_t;
pub const __kernel_time_t = __kernel_long_t;
pub const __kernel_time64_t = c_longlong;
pub const __kernel_clock_t = __kernel_long_t;
pub const __kernel_timer_t = c_int;
pub const __kernel_clockid_t = c_int;
pub const __kernel_caddr_t = [*c]u8;
pub const __kernel_uid16_t = c_ushort;
pub const __kernel_gid16_t = c_ushort;
pub const __s128 = i128;
pub const __u128 = u128;
pub const __le16 = __u16;
pub const __be16 = __u16;
pub const __le32 = __u32;
pub const __be32 = __u32;
pub const __le64 = __u64;
pub const __be64 = __u64;
pub const __sum16 = __u16;
pub const __wsum = __u32;
pub const __poll_t = c_uint;
pub const struct_open_how = extern struct {
    flags: __u64 = 0,
    mode: __u64 = 0,
    resolve: __u64 = 0,
};
pub extern fn openat2(__dfd: c_int, __filename: [*c]const u8, __how: [*c]const struct_open_how, __usize: c_ulong) c_int;
pub const time_t = __time_t;
pub const struct_stat = extern struct {
    st_dev: __dev_t = 0,
    st_ino: __ino_t = 0,
    st_nlink: __nlink_t = 0,
    st_mode: __mode_t = 0,
    st_uid: __uid_t = 0,
    st_gid: __gid_t = 0,
    __pad0: c_int = 0,
    st_rdev: __dev_t = 0,
    st_size: __off_t = 0,
    st_blksize: __blksize_t = 0,
    st_blocks: __blkcnt_t = 0,
    st_atim: struct_timespec = @import("std").mem.zeroes(struct_timespec),
    st_mtim: struct_timespec = @import("std").mem.zeroes(struct_timespec),
    st_ctim: struct_timespec = @import("std").mem.zeroes(struct_timespec),
    __glibc_reserved: [3]__syscall_slong_t = @import("std").mem.zeroes([3]__syscall_slong_t),
};
pub const struct_stat64 = extern struct {
    st_dev: __dev_t = 0,
    st_ino: __ino64_t = 0,
    st_nlink: __nlink_t = 0,
    st_mode: __mode_t = 0,
    st_uid: __uid_t = 0,
    st_gid: __gid_t = 0,
    __pad0: c_int = 0,
    st_rdev: __dev_t = 0,
    st_size: __off_t = 0,
    st_blksize: __blksize_t = 0,
    st_blocks: __blkcnt64_t = 0,
    st_atim: struct_timespec = @import("std").mem.zeroes(struct_timespec),
    st_mtim: struct_timespec = @import("std").mem.zeroes(struct_timespec),
    st_ctim: struct_timespec = @import("std").mem.zeroes(struct_timespec),
    __glibc_reserved: [3]__syscall_slong_t = @import("std").mem.zeroes([3]__syscall_slong_t),
};
pub extern fn fcntl(__fd: c_int, __cmd: c_int, ...) c_int;
pub extern fn fcntl64(__fd: c_int, __cmd: c_int, ...) c_int;
pub extern fn open(__file: [*c]const u8, __oflag: c_int, ...) c_int;
pub extern fn open64(__file: [*c]const u8, __oflag: c_int, ...) c_int;
pub extern fn openat(__fd: c_int, __file: [*c]const u8, __oflag: c_int, ...) c_int;
pub extern fn openat64(__fd: c_int, __file: [*c]const u8, __oflag: c_int, ...) c_int;
pub extern fn creat(__file: [*c]const u8, __mode: mode_t) c_int;
pub extern fn creat64(__file: [*c]const u8, __mode: mode_t) c_int;
pub extern fn posix_fadvise(__fd: c_int, __offset: off_t, __len: off_t, __advise: c_int) c_int;
pub extern fn posix_fadvise64(__fd: c_int, __offset: off64_t, __len: off64_t, __advise: c_int) c_int;
pub extern fn posix_fallocate(__fd: c_int, __offset: off_t, __len: off_t) c_int;
pub extern fn posix_fallocate64(__fd: c_int, __offset: off64_t, __len: off64_t) c_int;
pub const __sigset_t = extern struct {
    __val: [16]c_ulong = @import("std").mem.zeroes([16]c_ulong),
};
pub const nfds_t = c_ulong;
pub const struct_pollfd = extern struct {
    fd: c_int = 0,
    events: c_short = 0,
    revents: c_short = 0,
    pub const poll = __root.poll;
    pub const ppoll = __root.ppoll;
};
pub extern fn poll(__fds: [*c]struct_pollfd, __nfds: nfds_t, __timeout: c_int) c_int;
pub extern fn ppoll(__fds: [*c]struct_pollfd, __nfds: nfds_t, __timeout: [*c]const struct_timespec, __ss: [*c]const __sigset_t) c_int;
pub extern fn __errno_location() [*c]c_int;
pub extern var program_invocation_name: [*c]u8;
pub extern var program_invocation_short_name: [*c]u8;
pub const error_t = c_int;
pub const div_t = extern struct {
    quot: c_int = 0,
    rem: c_int = 0,
};
pub const ldiv_t = extern struct {
    quot: c_long = 0,
    rem: c_long = 0,
};
pub const lldiv_t = extern struct {
    quot: c_longlong = 0,
    rem: c_longlong = 0,
};
pub extern fn __ctype_get_mb_cur_max() usize;
pub extern fn atof(__nptr: [*c]const u8) f64;
pub extern fn atoi(__nptr: [*c]const u8) c_int;
pub extern fn atol(__nptr: [*c]const u8) c_long;
pub extern fn atoll(__nptr: [*c]const u8) c_longlong;
pub extern fn strtod(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8) f64;
pub extern fn strtof(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8) f32;
pub extern fn strtold(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8) c_longdouble;
pub extern fn strtof32(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8) f32;
pub extern fn strtof64(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8) f64;
pub extern fn strtof128(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8) f128;
pub extern fn strtof32x(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8) f64;
pub extern fn strtof64x(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8) c_longdouble;
pub extern fn strtol(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __base: c_int) c_long;
pub extern fn strtoul(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __base: c_int) c_ulong;
pub extern fn strtoq(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __base: c_int) c_longlong;
pub extern fn strtouq(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __base: c_int) c_ulonglong;
pub extern fn strtoll(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __base: c_int) c_longlong;
pub extern fn strtoull(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __base: c_int) c_ulonglong;
pub extern fn strfromd(__dest: [*c]u8, __size: usize, __format: [*c]const u8, __f: f64) c_int;
pub extern fn strfromf(__dest: [*c]u8, __size: usize, __format: [*c]const u8, __f: f32) c_int;
pub extern fn strfroml(__dest: [*c]u8, __size: usize, __format: [*c]const u8, __f: c_longdouble) c_int;
pub extern fn strfromf32(__dest: [*c]u8, __size: usize, __format: [*c]const u8, __f: f32) c_int;
pub extern fn strfromf64(__dest: [*c]u8, __size: usize, __format: [*c]const u8, __f: f64) c_int;
pub extern fn strfromf128(__dest: [*c]u8, __size: usize, __format: [*c]const u8, __f: f128) c_int;
pub extern fn strfromf32x(__dest: [*c]u8, __size: usize, __format: [*c]const u8, __f: f64) c_int;
pub extern fn strfromf64x(__dest: [*c]u8, __size: usize, __format: [*c]const u8, __f: c_longdouble) c_int;
pub const struct___locale_data_10 = opaque {};
pub const struct___locale_struct = extern struct {
    __locales: [13]?*struct___locale_data_10 = @import("std").mem.zeroes([13]?*struct___locale_data_10),
    __ctype_b: [*c]const c_ushort = null,
    __ctype_tolower: [*c]const c_int = null,
    __ctype_toupper: [*c]const c_int = null,
    __names: [13][*c]const u8 = @import("std").mem.zeroes([13][*c]const u8),
};
pub const __locale_t = [*c]struct___locale_struct;
pub const locale_t = __locale_t;
pub extern fn strtol_l(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __base: c_int, __loc: locale_t) c_long;
pub extern fn strtoul_l(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __base: c_int, __loc: locale_t) c_ulong;
pub extern fn strtoll_l(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __base: c_int, __loc: locale_t) c_longlong;
pub extern fn strtoull_l(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __base: c_int, __loc: locale_t) c_ulonglong;
pub extern fn strtod_l(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __loc: locale_t) f64;
pub extern fn strtof_l(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __loc: locale_t) f32;
pub extern fn strtold_l(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __loc: locale_t) c_longdouble;
pub extern fn strtof32_l(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __loc: locale_t) f32;
pub extern fn strtof64_l(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __loc: locale_t) f64;
pub extern fn strtof128_l(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __loc: locale_t) f128;
pub extern fn strtof32x_l(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __loc: locale_t) f64;
pub extern fn strtof64x_l(noalias __nptr: [*c]const u8, noalias __endptr: [*c][*c]u8, __loc: locale_t) c_longdouble;
pub extern fn l64a(__n: c_long) [*c]u8;
pub extern fn a64l(__s: [*c]const u8) c_long;
pub const u_char = __u_char;
pub const u_short = __u_short;
pub const u_int = __u_int;
pub const u_long = __u_long;
pub const quad_t = __quad_t;
pub const u_quad_t = __u_quad_t;
pub const fsid_t = __fsid_t;
pub const loff_t = __loff_t;
pub const ino_t = __ino_t;
pub const ino64_t = __ino64_t;
pub const dev_t = __dev_t;
pub const nlink_t = __nlink_t;
pub const id_t = __id_t;
pub const daddr_t = __daddr_t;
pub const caddr_t = __caddr_t;
pub const key_t = __key_t;
pub const clock_t = __clock_t;
pub const clockid_t = __clockid_t;
pub const timer_t = __timer_t;
pub const suseconds_t = __suseconds_t;
pub const ulong = c_ulong;
pub const ushort = c_ushort;
pub const uint = c_uint;
pub const u_int8_t = __uint8_t;
pub const u_int16_t = __uint16_t;
pub const u_int32_t = __uint32_t;
pub const u_int64_t = __uint64_t;
pub const register_t = c_int;
pub fn __bswap_16(arg___bsx: __uint16_t) callconv(.c) __uint16_t {
    var __bsx = arg___bsx;
    _ = &__bsx;
    return @byteSwap(@as(__uint16_t, __bsx));
}
pub fn __bswap_32(arg___bsx: __uint32_t) callconv(.c) __uint32_t {
    var __bsx = arg___bsx;
    _ = &__bsx;
    return @byteSwap(@as(__uint32_t, __bsx));
}
pub fn __bswap_64(arg___bsx: __uint64_t) callconv(.c) __uint64_t {
    var __bsx = arg___bsx;
    _ = &__bsx;
    return @byteSwap(@as(__uint64_t, __bsx));
}
pub fn __uint16_identity(arg___x: __uint16_t) callconv(.c) __uint16_t {
    var __x = arg___x;
    _ = &__x;
    return __x;
}
pub fn __uint32_identity(arg___x: __uint32_t) callconv(.c) __uint32_t {
    var __x = arg___x;
    _ = &__x;
    return __x;
}
pub fn __uint64_identity(arg___x: __uint64_t) callconv(.c) __uint64_t {
    var __x = arg___x;
    _ = &__x;
    return __x;
}
pub const sigset_t = __sigset_t;
pub const struct_timeval = extern struct {
    tv_sec: __time_t = 0,
    tv_usec: __suseconds_t = 0,
};
pub const __fd_mask = c_long;
pub const fd_set = extern struct {
    fds_bits: [16]__fd_mask = @import("std").mem.zeroes([16]__fd_mask),
};
pub const fd_mask = __fd_mask;
pub extern fn select(__nfds: c_int, noalias __readfds: [*c]fd_set, noalias __writefds: [*c]fd_set, noalias __exceptfds: [*c]fd_set, noalias __timeout: [*c]struct_timeval) c_int;
pub extern fn pselect(__nfds: c_int, noalias __readfds: [*c]fd_set, noalias __writefds: [*c]fd_set, noalias __exceptfds: [*c]fd_set, noalias __timeout: [*c]const struct_timespec, noalias __sigmask: [*c]const __sigset_t) c_int;
pub const blksize_t = __blksize_t;
pub const blkcnt_t = __blkcnt_t;
pub const fsblkcnt_t = __fsblkcnt_t;
pub const fsfilcnt_t = __fsfilcnt_t;
pub const blkcnt64_t = __blkcnt64_t;
pub const fsblkcnt64_t = __fsblkcnt64_t;
pub const fsfilcnt64_t = __fsfilcnt64_t;
const struct_unnamed_11 = extern struct {
    __low: c_uint = 0,
    __high: c_uint = 0,
};
pub const __atomic_wide_counter = extern union {
    __value64: c_ulonglong,
    __value32: struct_unnamed_11,
};
pub const struct___pthread_internal_list = extern struct {
    __prev: [*c]struct___pthread_internal_list = null,
    __next: [*c]struct___pthread_internal_list = null,
};
pub const __pthread_list_t = struct___pthread_internal_list;
pub const struct___pthread_internal_slist = extern struct {
    __next: [*c]struct___pthread_internal_slist = null,
};
pub const __pthread_slist_t = struct___pthread_internal_slist;
pub const struct___pthread_mutex_s = extern struct {
    __lock: c_int = 0,
    __count: c_uint = 0,
    __owner: c_int = 0,
    __nusers: c_uint = 0,
    __kind: c_int = 0,
    __spins: c_short = 0,
    __glibc_reserved: c_short = 0,
    __list: __pthread_list_t = @import("std").mem.zeroes(__pthread_list_t),
};
pub const struct___pthread_rwlock_arch_t = extern struct {
    __readers: c_uint = 0,
    __writers: c_uint = 0,
    __wrphase_futex: c_uint = 0,
    __writers_futex: c_uint = 0,
    __pad3: c_uint = 0,
    __pad4: c_uint = 0,
    __cur_writer: c_int = 0,
    __shared: c_int = 0,
    __pad1: c_ulong = 0,
    __pad2: c_ulong = 0,
    __flags: c_uint = 0,
};
pub const struct___pthread_cond_s = extern struct {
    __wseq: __atomic_wide_counter = @import("std").mem.zeroes(__atomic_wide_counter),
    __g1_start: __atomic_wide_counter = @import("std").mem.zeroes(__atomic_wide_counter),
    __g_size: [2]c_uint = @import("std").mem.zeroes([2]c_uint),
    __g1_orig_size: c_uint = 0,
    __wrefs: c_uint = 0,
    __g_signals: [2]c_uint = @import("std").mem.zeroes([2]c_uint),
    __unused_initialized_1: c_uint = 0,
    __unused_initialized_2: c_uint = 0,
};
pub const __tss_t = c_uint;
pub const __thrd_t = c_ulong;
pub const __once_flag = extern struct {
    __data: c_int = 0,
    pub const call_once = __root.call_once;
    pub const once = __root.call_once;
};
pub const pthread_t = c_ulong;
pub const pthread_mutexattr_t = extern union {
    __size: [4]u8,
    __align: c_int,
};
pub const pthread_condattr_t = extern union {
    __size: [4]u8,
    __align: c_int,
};
pub const pthread_key_t = c_uint;
pub const pthread_once_t = c_int;
pub const union_pthread_attr_t = extern union {
    __size: [56]u8,
    __align: c_long,
};
pub const pthread_attr_t = union_pthread_attr_t;
pub const pthread_mutex_t = extern union {
    __data: struct___pthread_mutex_s,
    __size: [40]u8,
    __align: c_long,
};
pub const pthread_cond_t = extern union {
    __data: struct___pthread_cond_s,
    __size: [48]u8,
    __align: c_longlong,
};
pub const pthread_rwlock_t = extern union {
    __data: struct___pthread_rwlock_arch_t,
    __size: [56]u8,
    __align: c_long,
};
pub const pthread_rwlockattr_t = extern union {
    __size: [8]u8,
    __align: c_long,
};
pub const pthread_spinlock_t = c_int;
pub const pthread_barrier_t = extern union {
    __size: [32]u8,
    __align: c_long,
};
pub const pthread_barrierattr_t = extern union {
    __size: [4]u8,
    __align: c_int,
};
pub extern fn random() c_long;
pub extern fn srandom(__seed: c_uint) void;
pub extern fn initstate(__seed: c_uint, __statebuf: [*c]u8, __statelen: usize) [*c]u8;
pub extern fn setstate(__statebuf: [*c]u8) [*c]u8;
pub const struct_random_data = extern struct {
    fptr: [*c]i32 = null,
    rptr: [*c]i32 = null,
    state: [*c]i32 = null,
    rand_type: c_int = 0,
    rand_deg: c_int = 0,
    rand_sep: c_int = 0,
    end_ptr: [*c]i32 = null,
    pub const random_r = __root.random_r;
    pub const r = __root.random_r;
};
pub extern fn random_r(noalias __buf: [*c]struct_random_data, noalias __result: [*c]i32) c_int;
pub extern fn srandom_r(__seed: c_uint, __buf: [*c]struct_random_data) c_int;
pub extern fn initstate_r(__seed: c_uint, noalias __statebuf: [*c]u8, __statelen: usize, noalias __buf: [*c]struct_random_data) c_int;
pub extern fn setstate_r(noalias __statebuf: [*c]u8, noalias __buf: [*c]struct_random_data) c_int;
pub extern fn rand() c_int;
pub extern fn srand(__seed: c_uint) void;
pub extern fn rand_r(__seed: [*c]c_uint) c_int;
pub extern fn drand48() f64;
pub extern fn erand48(__xsubi: [*c]c_ushort) f64;
pub extern fn lrand48() c_long;
pub extern fn nrand48(__xsubi: [*c]c_ushort) c_long;
pub extern fn mrand48() c_long;
pub extern fn jrand48(__xsubi: [*c]c_ushort) c_long;
pub extern fn srand48(__seedval: c_long) void;
pub extern fn seed48(__seed16v: [*c]c_ushort) [*c]c_ushort;
pub extern fn lcong48(__param: [*c]c_ushort) void;
pub const struct_drand48_data = extern struct {
    __x: [3]c_ushort = @import("std").mem.zeroes([3]c_ushort),
    __old_x: [3]c_ushort = @import("std").mem.zeroes([3]c_ushort),
    __c: c_ushort = 0,
    __init: c_ushort = 0,
    __a: c_ulonglong = 0,
    pub const drand48_r = __root.drand48_r;
    pub const lrand48_r = __root.lrand48_r;
    pub const mrand48_r = __root.mrand48_r;
    pub const r = __root.drand48_r;
};
pub extern fn drand48_r(noalias __buffer: [*c]struct_drand48_data, noalias __result: [*c]f64) c_int;
pub extern fn erand48_r(__xsubi: [*c]c_ushort, noalias __buffer: [*c]struct_drand48_data, noalias __result: [*c]f64) c_int;
pub extern fn lrand48_r(noalias __buffer: [*c]struct_drand48_data, noalias __result: [*c]c_long) c_int;
pub extern fn nrand48_r(__xsubi: [*c]c_ushort, noalias __buffer: [*c]struct_drand48_data, noalias __result: [*c]c_long) c_int;
pub extern fn mrand48_r(noalias __buffer: [*c]struct_drand48_data, noalias __result: [*c]c_long) c_int;
pub extern fn jrand48_r(__xsubi: [*c]c_ushort, noalias __buffer: [*c]struct_drand48_data, noalias __result: [*c]c_long) c_int;
pub extern fn srand48_r(__seedval: c_long, __buffer: [*c]struct_drand48_data) c_int;
pub extern fn seed48_r(__seed16v: [*c]c_ushort, __buffer: [*c]struct_drand48_data) c_int;
pub extern fn lcong48_r(__param: [*c]c_ushort, __buffer: [*c]struct_drand48_data) c_int;
pub extern fn arc4random() __uint32_t;
pub extern fn arc4random_buf(__buf: ?*anyopaque, __size: usize) void;
pub extern fn arc4random_uniform(__upper_bound: __uint32_t) __uint32_t;
pub extern fn malloc(__size: usize) ?*anyopaque;
pub extern fn calloc(__nmemb: usize, __size: usize) ?*anyopaque;
pub extern fn realloc(__ptr: ?*anyopaque, __size: usize) ?*anyopaque;
pub extern fn free(__ptr: ?*anyopaque) void;
pub extern fn free_sized(__ptr: ?*anyopaque, __size: usize) void;
pub extern fn free_aligned_sized(__ptr: ?*anyopaque, __alignment: usize, __size: usize) void;
pub extern fn reallocarray(__ptr: ?*anyopaque, __nmemb: usize, __size: usize) ?*anyopaque;
pub extern fn alloca(__size: usize) ?*anyopaque;
pub extern fn valloc(__size: usize) ?*anyopaque;
pub extern fn posix_memalign(__memptr: [*c]?*anyopaque, __alignment: usize, __size: usize) c_int;
pub extern fn aligned_alloc(__alignment: usize, __size: usize) ?*anyopaque;
pub extern fn abort() noreturn;
pub extern fn atexit(__func: ?*const fn () callconv(.c) void) c_int;
pub extern fn at_quick_exit(__func: ?*const fn () callconv(.c) void) c_int;
pub extern fn on_exit(__func: ?*const fn (__status: c_int, __arg: ?*anyopaque) callconv(.c) void, __arg: ?*anyopaque) c_int;
pub extern fn exit(__status: c_int) noreturn;
pub extern fn quick_exit(__status: c_int) noreturn;
pub extern fn _Exit(__status: c_int) noreturn;
pub extern fn getenv(__name: [*c]const u8) [*c]u8;
pub extern fn secure_getenv(__name: [*c]const u8) [*c]u8;
pub extern fn putenv(__string: [*c]u8) c_int;
pub extern fn setenv(__name: [*c]const u8, __value: [*c]const u8, __replace: c_int) c_int;
pub extern fn unsetenv(__name: [*c]const u8) c_int;
pub extern fn clearenv() c_int;
pub extern fn mktemp(__template: [*c]u8) [*c]u8;
pub extern fn mkstemp(__template: [*c]u8) c_int;
pub extern fn mkstemp64(__template: [*c]u8) c_int;
pub extern fn mkstemps(__template: [*c]u8, __suffixlen: c_int) c_int;
pub extern fn mkstemps64(__template: [*c]u8, __suffixlen: c_int) c_int;
pub extern fn mkdtemp(__template: [*c]u8) [*c]u8;
pub extern fn mkostemp(__template: [*c]u8, __flags: c_int) c_int;
pub extern fn mkostemp64(__template: [*c]u8, __flags: c_int) c_int;
pub extern fn mkostemps(__template: [*c]u8, __suffixlen: c_int, __flags: c_int) c_int;
pub extern fn mkostemps64(__template: [*c]u8, __suffixlen: c_int, __flags: c_int) c_int;
pub extern fn system(__command: [*c]const u8) c_int;
pub extern fn canonicalize_file_name(__name: [*c]const u8) [*c]u8;
pub extern fn realpath(noalias __name: [*c]const u8, noalias __resolved: [*c]u8) [*c]u8;
pub const __compar_fn_t = ?*const fn (?*const anyopaque, ?*const anyopaque) callconv(.c) c_int;
pub const comparison_fn_t = __compar_fn_t;
pub const __compar_d_fn_t = ?*const fn (?*const anyopaque, ?*const anyopaque, ?*anyopaque) callconv(.c) c_int;
pub extern fn bsearch(__key: ?*const anyopaque, __base: ?*const anyopaque, __nmemb: usize, __size: usize, __compar: __compar_fn_t) ?*anyopaque;
pub extern fn qsort(__base: ?*anyopaque, __nmemb: usize, __size: usize, __compar: __compar_fn_t) void;
pub extern fn qsort_r(__base: ?*anyopaque, __nmemb: usize, __size: usize, __compar: __compar_d_fn_t, __arg: ?*anyopaque) void;
pub extern fn abs(__x: c_int) c_int;
pub extern fn labs(__x: c_long) c_long;
pub extern fn llabs(__x: c_longlong) c_longlong;
pub extern fn uabs(__x: c_int) c_uint;
pub extern fn ulabs(__x: c_long) c_ulong;
pub extern fn ullabs(__x: c_longlong) c_ulonglong;
pub extern fn div(__numer: c_int, __denom: c_int) div_t;
pub extern fn ldiv(__numer: c_long, __denom: c_long) ldiv_t;
pub extern fn lldiv(__numer: c_longlong, __denom: c_longlong) lldiv_t;
pub extern fn ecvt(__value: f64, __ndigit: c_int, noalias __decpt: [*c]c_int, noalias __sign: [*c]c_int) [*c]u8;
pub extern fn fcvt(__value: f64, __ndigit: c_int, noalias __decpt: [*c]c_int, noalias __sign: [*c]c_int) [*c]u8;
pub extern fn gcvt(__value: f64, __ndigit: c_int, __buf: [*c]u8) [*c]u8;
pub extern fn qecvt(__value: c_longdouble, __ndigit: c_int, noalias __decpt: [*c]c_int, noalias __sign: [*c]c_int) [*c]u8;
pub extern fn qfcvt(__value: c_longdouble, __ndigit: c_int, noalias __decpt: [*c]c_int, noalias __sign: [*c]c_int) [*c]u8;
pub extern fn qgcvt(__value: c_longdouble, __ndigit: c_int, __buf: [*c]u8) [*c]u8;
pub extern fn ecvt_r(__value: f64, __ndigit: c_int, noalias __decpt: [*c]c_int, noalias __sign: [*c]c_int, noalias __buf: [*c]u8, __len: usize) c_int;
pub extern fn fcvt_r(__value: f64, __ndigit: c_int, noalias __decpt: [*c]c_int, noalias __sign: [*c]c_int, noalias __buf: [*c]u8, __len: usize) c_int;
pub extern fn qecvt_r(__value: c_longdouble, __ndigit: c_int, noalias __decpt: [*c]c_int, noalias __sign: [*c]c_int, noalias __buf: [*c]u8, __len: usize) c_int;
pub extern fn qfcvt_r(__value: c_longdouble, __ndigit: c_int, noalias __decpt: [*c]c_int, noalias __sign: [*c]c_int, noalias __buf: [*c]u8, __len: usize) c_int;
pub extern fn mblen(__s: [*c]const u8, __n: usize) c_int;
pub extern fn mbtowc(noalias __pwc: [*c]wchar_t, noalias __s: [*c]const u8, __n: usize) c_int;
pub extern fn wctomb(__s: [*c]u8, __wchar: wchar_t) c_int;
pub extern fn mbstowcs(noalias __pwcs: [*c]wchar_t, noalias __s: [*c]const u8, __n: usize) usize;
pub extern fn wcstombs(noalias __s: [*c]u8, noalias __pwcs: [*c]const wchar_t, __n: usize) usize;
pub extern fn rpmatch(__response: [*c]const u8) c_int;
pub extern fn getsubopt(noalias __optionp: [*c][*c]u8, noalias __tokens: [*c]const [*c]u8, noalias __valuep: [*c][*c]u8) c_int;
pub extern fn posix_openpt(__oflag: c_int) c_int;
pub extern fn grantpt(__fd: c_int) c_int;
pub extern fn unlockpt(__fd: c_int) c_int;
pub extern fn ptsname(__fd: c_int) [*c]u8;
pub extern fn ptsname_r(__fd: c_int, __buf: [*c]u8, __buflen: usize) c_int;
pub extern fn getpt() c_int;
pub extern fn getloadavg(__loadavg: [*c]f64, __nelem: c_int) c_int;
pub const once_flag = __once_flag;
pub extern fn call_once(__flag: [*c]once_flag, __func: ?*const fn () callconv(.c) void) void;
pub extern fn memalignment(__p: ?*const anyopaque) usize;
pub extern fn memcpy(noalias __dest: ?*anyopaque, noalias __src: ?*const anyopaque, __n: usize) ?*anyopaque;
pub extern fn memmove(__dest: ?*anyopaque, __src: ?*const anyopaque, __n: usize) ?*anyopaque;
pub extern fn memccpy(noalias __dest: ?*anyopaque, noalias __src: ?*const anyopaque, __c: c_int, __n: usize) ?*anyopaque;
pub extern fn memset(__s: ?*anyopaque, __c: c_int, __n: usize) ?*anyopaque;
pub extern fn memset_explicit(__s: ?*anyopaque, __c: c_int, __n: usize) ?*anyopaque;
pub extern fn memcmp(__s1: ?*const anyopaque, __s2: ?*const anyopaque, __n: usize) c_int;
pub extern fn __memcmpeq(__s1: ?*const anyopaque, __s2: ?*const anyopaque, __n: usize) c_int;
pub extern fn memchr(__s: ?*const anyopaque, __c: c_int, __n: usize) ?*anyopaque;
pub extern fn rawmemchr(__s: ?*const anyopaque, __c: c_int) ?*anyopaque;
pub extern fn memrchr(__s: ?*const anyopaque, __c: c_int, __n: usize) ?*anyopaque;
pub extern fn strcpy(noalias __dest: [*c]u8, noalias __src: [*c]const u8) [*c]u8;
pub extern fn strncpy(noalias __dest: [*c]u8, noalias __src: [*c]const u8, __n: usize) [*c]u8;
pub extern fn strcat(noalias __dest: [*c]u8, noalias __src: [*c]const u8) [*c]u8;
pub extern fn strncat(noalias __dest: [*c]u8, noalias __src: [*c]const u8, __n: usize) [*c]u8;
pub extern fn strcmp(__s1: [*c]const u8, __s2: [*c]const u8) c_int;
pub extern fn strncmp(__s1: [*c]const u8, __s2: [*c]const u8, __n: usize) c_int;
pub extern fn strcoll(__s1: [*c]const u8, __s2: [*c]const u8) c_int;
pub extern fn strxfrm(noalias __dest: [*c]u8, noalias __src: [*c]const u8, __n: usize) usize;
pub extern fn strcoll_l(__s1: [*c]const u8, __s2: [*c]const u8, __l: locale_t) c_int;
pub extern fn strxfrm_l(__dest: [*c]u8, __src: [*c]const u8, __n: usize, __l: locale_t) usize;
pub extern fn strdup(__s: [*c]const u8) [*c]u8;
pub extern fn strndup(__string: [*c]const u8, __n: usize) [*c]u8;
pub extern fn strchr(__s: [*c]const u8, __c: c_int) [*c]u8;
pub extern fn strrchr(__s: [*c]const u8, __c: c_int) [*c]u8;
pub extern fn strchrnul(__s: [*c]const u8, __c: c_int) [*c]u8;
pub extern fn strcspn(__s: [*c]const u8, __reject: [*c]const u8) usize;
pub extern fn strspn(__s: [*c]const u8, __accept: [*c]const u8) usize;
pub extern fn strpbrk(__s: [*c]const u8, __accept: [*c]const u8) [*c]u8;
pub extern fn strstr(__haystack: [*c]const u8, __needle: [*c]const u8) [*c]u8;
pub extern fn strtok(noalias __s: [*c]u8, noalias __delim: [*c]const u8) [*c]u8;
pub extern fn __strtok_r(noalias __s: [*c]u8, noalias __delim: [*c]const u8, noalias __save_ptr: [*c][*c]u8) [*c]u8;
pub extern fn strtok_r(noalias __s: [*c]u8, noalias __delim: [*c]const u8, noalias __save_ptr: [*c][*c]u8) [*c]u8;
pub extern fn strcasestr(__haystack: [*c]const u8, __needle: [*c]const u8) [*c]u8;
pub extern fn memmem(__haystack: ?*const anyopaque, __haystacklen: usize, __needle: ?*const anyopaque, __needlelen: usize) ?*anyopaque;
pub extern fn __mempcpy(noalias __dest: ?*anyopaque, noalias __src: ?*const anyopaque, __n: usize) ?*anyopaque;
pub extern fn mempcpy(noalias __dest: ?*anyopaque, noalias __src: ?*const anyopaque, __n: usize) ?*anyopaque;
pub extern fn strlen(__s: [*c]const u8) usize;
pub extern fn strnlen(__string: [*c]const u8, __maxlen: usize) usize;
pub extern fn strerror(__errnum: c_int) [*c]u8;
pub extern fn strerror_r(__errnum: c_int, __buf: [*c]u8, __buflen: usize) [*c]u8;
pub extern fn strerrordesc_np(__err: c_int) [*c]const u8;
pub extern fn strerrorname_np(__err: c_int) [*c]const u8;
pub extern fn strerror_l(__errnum: c_int, __l: locale_t) [*c]u8;
pub extern fn bcmp(__s1: ?*const anyopaque, __s2: ?*const anyopaque, __n: usize) c_int;
pub extern fn bcopy(__src: ?*const anyopaque, __dest: ?*anyopaque, __n: usize) void;
pub extern fn bzero(__s: ?*anyopaque, __n: usize) void;
pub extern fn index(__s: [*c]const u8, __c: c_int) [*c]u8;
pub extern fn rindex(__s: [*c]const u8, __c: c_int) [*c]u8;
pub extern fn ffs(__i: c_int) c_int;
pub extern fn ffsl(__l: c_long) c_int;
pub extern fn ffsll(__ll: c_longlong) c_int;
pub extern fn strcasecmp(__s1: [*c]const u8, __s2: [*c]const u8) c_int;
pub extern fn strncasecmp(__s1: [*c]const u8, __s2: [*c]const u8, __n: usize) c_int;
pub extern fn strcasecmp_l(__s1: [*c]const u8, __s2: [*c]const u8, __loc: locale_t) c_int;
pub extern fn strncasecmp_l(__s1: [*c]const u8, __s2: [*c]const u8, __n: usize, __loc: locale_t) c_int;
pub extern fn explicit_bzero(__s: ?*anyopaque, __n: usize) void;
pub extern fn strsep(noalias __stringp: [*c][*c]u8, noalias __delim: [*c]const u8) [*c]u8;
pub extern fn strsignal(__sig: c_int) [*c]u8;
pub extern fn sigabbrev_np(__sig: c_int) [*c]const u8;
pub extern fn sigdescr_np(__sig: c_int) [*c]const u8;
pub extern fn __stpcpy(noalias __dest: [*c]u8, noalias __src: [*c]const u8) [*c]u8;
pub extern fn stpcpy(noalias __dest: [*c]u8, noalias __src: [*c]const u8) [*c]u8;
pub extern fn __stpncpy(noalias __dest: [*c]u8, noalias __src: [*c]const u8, __n: usize) [*c]u8;
pub extern fn stpncpy(noalias __dest: [*c]u8, noalias __src: [*c]const u8, __n: usize) [*c]u8;
pub extern fn strlcpy(noalias __dest: [*c]u8, noalias __src: [*c]const u8, __n: usize) usize;
pub extern fn strlcat(noalias __dest: [*c]u8, noalias __src: [*c]const u8, __n: usize) usize;
pub extern fn strverscmp(__s1: [*c]const u8, __s2: [*c]const u8) c_int;
pub extern fn strfry(__string: [*c]u8) [*c]u8;
pub extern fn memfrob(__s: ?*anyopaque, __n: usize) ?*anyopaque;
pub extern fn basename(__filename: [*c]const u8) [*c]u8;
// /home/matt/.local/zig/lib/compiler/aro/include/stdint.h:3:2: warning: struct demoted to opaque type - has bitfield
pub const struct_timex = opaque {};
pub extern fn clock_adjtime(__clock_id: __clockid_t, __utx: ?*struct_timex) c_int;
pub const struct_tm = extern struct {
    tm_sec: c_int = 0,
    tm_min: c_int = 0,
    tm_hour: c_int = 0,
    tm_mday: c_int = 0,
    tm_mon: c_int = 0,
    tm_year: c_int = 0,
    tm_wday: c_int = 0,
    tm_yday: c_int = 0,
    tm_isdst: c_int = 0,
    tm_gmtoff: c_long = 0,
    tm_zone: [*c]const u8 = null,
    pub const mktime = __root.mktime;
    pub const asctime = __root.asctime;
    pub const asctime_r = __root.asctime_r;
    pub const timegm = __root.timegm;
    pub const timelocal = __root.timelocal;
    pub const r = __root.asctime_r;
};
pub const struct_itimerspec = extern struct {
    it_interval: struct_timespec = @import("std").mem.zeroes(struct_timespec),
    it_value: struct_timespec = @import("std").mem.zeroes(struct_timespec),
};
pub const struct_sigevent = opaque {};
pub extern fn clock() clock_t;
pub extern fn time(__timer: [*c]time_t) time_t;
pub extern fn difftime(__time1: time_t, __time0: time_t) f64;
pub extern fn mktime(__tp: [*c]struct_tm) time_t;
pub extern fn strftime(noalias __s: [*c]u8, __maxsize: usize, noalias __format: [*c]const u8, noalias __tp: [*c]const struct_tm) usize;
pub extern fn strptime(noalias __s: [*c]const u8, noalias __fmt: [*c]const u8, __tp: [*c]struct_tm) [*c]u8;
pub extern fn strftime_l(noalias __s: [*c]u8, __maxsize: usize, noalias __format: [*c]const u8, noalias __tp: [*c]const struct_tm, __loc: locale_t) usize;
pub extern fn strptime_l(noalias __s: [*c]const u8, noalias __fmt: [*c]const u8, __tp: [*c]struct_tm, __loc: locale_t) [*c]u8;
pub extern fn gmtime(__timer: [*c]const time_t) [*c]struct_tm;
pub extern fn localtime(__timer: [*c]const time_t) [*c]struct_tm;
pub extern fn gmtime_r(noalias __timer: [*c]const time_t, noalias __tp: [*c]struct_tm) [*c]struct_tm;
pub extern fn localtime_r(noalias __timer: [*c]const time_t, noalias __tp: [*c]struct_tm) [*c]struct_tm;
pub extern fn asctime(__tp: [*c]const struct_tm) [*c]u8;
pub extern fn ctime(__timer: [*c]const time_t) [*c]u8;
pub extern fn asctime_r(noalias __tp: [*c]const struct_tm, noalias __buf: [*c]u8) [*c]u8;
pub extern fn ctime_r(noalias __timer: [*c]const time_t, noalias __buf: [*c]u8) [*c]u8;
pub extern var __tzname: [2][*c]u8;
pub extern var __daylight: c_int;
pub extern var __timezone: c_long;
pub extern var tzname: [2][*c]u8;
pub extern fn tzset() void;
pub extern var daylight: c_int;
pub extern var timezone: c_long;
pub extern fn timegm(__tp: [*c]struct_tm) time_t;
pub extern fn timelocal(__tp: [*c]struct_tm) time_t;
pub extern fn dysize(__year: c_int) c_int;
pub extern fn nanosleep(__requested_time: [*c]const struct_timespec, __remaining: [*c]struct_timespec) c_int;
pub extern fn clock_getres(__clock_id: clockid_t, __res: [*c]struct_timespec) c_int;
pub extern fn clock_gettime(__clock_id: clockid_t, __tp: [*c]struct_timespec) c_int;
pub extern fn clock_settime(__clock_id: clockid_t, __tp: [*c]const struct_timespec) c_int;
pub extern fn clock_nanosleep(__clock_id: clockid_t, __flags: c_int, __req: [*c]const struct_timespec, __rem: [*c]struct_timespec) c_int;
pub extern fn clock_getcpuclockid(__pid: pid_t, __clock_id: [*c]clockid_t) c_int;
pub extern fn timer_create(__clock_id: clockid_t, noalias __evp: ?*struct_sigevent, noalias __timerid: [*c]timer_t) c_int;
pub extern fn timer_delete(__timerid: timer_t) c_int;
pub extern fn timer_settime(__timerid: timer_t, __flags: c_int, noalias __value: [*c]const struct_itimerspec, noalias __ovalue: [*c]struct_itimerspec) c_int;
pub extern fn timer_gettime(__timerid: timer_t, __value: [*c]struct_itimerspec) c_int;
pub extern fn timer_getoverrun(__timerid: timer_t) c_int;
pub extern fn timespec_get(__ts: [*c]struct_timespec, __base: c_int) c_int;
pub extern fn timespec_getres(__ts: [*c]struct_timespec, __base: c_int) c_int;
pub extern var getdate_err: c_int;
pub extern fn getdate(__string: [*c]const u8) [*c]struct_tm;
pub extern fn getdate_r(noalias __string: [*c]const u8, noalias __resbufp: [*c]struct_tm) c_int;

pub const __VERSION__ = "Aro aro-zig";
pub const __Aro__ = "";
pub const __STDC__ = @as(c_int, 1);
pub const __STDC_HOSTED__ = @as(c_int, 1);
pub const __STDC_UTF_16__ = @as(c_int, 1);
pub const __STDC_UTF_32__ = @as(c_int, 1);
pub const __STDC_EMBED_NOT_FOUND__ = @as(c_int, 0);
pub const __STDC_EMBED_FOUND__ = @as(c_int, 1);
pub const __STDC_EMBED_EMPTY__ = @as(c_int, 2);
pub const __STDC_VERSION__ = @as(c_long, 201710);
pub const __GNUC__ = @as(c_int, 7);
pub const __GNUC_MINOR__ = @as(c_int, 1);
pub const __GNUC_PATCHLEVEL__ = @as(c_int, 0);
pub const __ARO_EMULATE_NO__ = @as(c_int, 0);
pub const __ARO_EMULATE_CLANG__ = @as(c_int, 1);
pub const __ARO_EMULATE_GCC__ = @as(c_int, 2);
pub const __ARO_EMULATE_MSVC__ = @as(c_int, 3);
pub const __ARO_EMULATE__ = __ARO_EMULATE_GCC__;
pub inline fn __building_module(x: anytype) @TypeOf(@as(c_int, 0)) {
    _ = &x;
    return @as(c_int, 0);
}
pub const linux = @as(c_int, 1);
pub const __linux = @as(c_int, 1);
pub const __linux__ = @as(c_int, 1);
pub const unix = @as(c_int, 1);
pub const __unix = @as(c_int, 1);
pub const __unix__ = @as(c_int, 1);
pub const __code_model_small__ = @as(c_int, 1);
pub const __amd64__ = @as(c_int, 1);
pub const __amd64 = @as(c_int, 1);
pub const __x86_64__ = @as(c_int, 1);
pub const __x86_64 = @as(c_int, 1);
pub const __SEG_GS = @as(c_int, 1);
pub const __SEG_FS = @as(c_int, 1);
pub const __seg_gs = @compileError("unable to translate macro: undefined identifier `address_space`");
// <builtin>:33:9
pub const __seg_fs = @compileError("unable to translate macro: undefined identifier `address_space`");
// <builtin>:34:9
pub const __LAHF_SAHF__ = @as(c_int, 1);
pub const __AES__ = @as(c_int, 1);
pub const __VAES__ = @as(c_int, 1);
pub const __PCLMUL__ = @as(c_int, 1);
pub const __VPCLMULQDQ__ = @as(c_int, 1);
pub const __LZCNT__ = @as(c_int, 1);
pub const __RDRND__ = @as(c_int, 1);
pub const __FSGSBASE__ = @as(c_int, 1);
pub const __BMI__ = @as(c_int, 1);
pub const __BMI2__ = @as(c_int, 1);
pub const __POPCNT__ = @as(c_int, 1);
pub const __PRFCHW__ = @as(c_int, 1);
pub const __RDSEED__ = @as(c_int, 1);
pub const __ADX__ = @as(c_int, 1);
pub const __MWAITX__ = @as(c_int, 1);
pub const __MOVBE__ = @as(c_int, 1);
pub const __SSE4A__ = @as(c_int, 1);
pub const __FMA__ = @as(c_int, 1);
pub const __F16C__ = @as(c_int, 1);
pub const __GFNI__ = @as(c_int, 1);
pub const __AVX512CD__ = @as(c_int, 1);
pub const __AVX512VPOPCNTDQ__ = @as(c_int, 1);
pub const __AVX512VNNI__ = @as(c_int, 1);
pub const __AVX512BF16__ = @as(c_int, 1);
pub const __AVX512DQ__ = @as(c_int, 1);
pub const __AVX512BITALG__ = @as(c_int, 1);
pub const __AVX512BW__ = @as(c_int, 1);
pub const __AVX512VL__ = @as(c_int, 1);
pub const __EVEX256__ = @as(c_int, 1);
pub const __AVX512VBMI__ = @as(c_int, 1);
pub const __AVX512VBMI2__ = @as(c_int, 1);
pub const __AVX512IFMA__ = @as(c_int, 1);
pub const __AVX512VP2INTERSECT__ = @as(c_int, 1);
pub const __SHA__ = @as(c_int, 1);
pub const __FXSR__ = @as(c_int, 1);
pub const __XSAVE__ = @as(c_int, 1);
pub const __XSAVEOPT__ = @as(c_int, 1);
pub const __XSAVEC__ = @as(c_int, 1);
pub const __XSAVES__ = @as(c_int, 1);
pub const __PKU__ = @as(c_int, 1);
pub const __CLFLUSHOPT__ = @as(c_int, 1);
pub const __CLWB__ = @as(c_int, 1);
pub const __WBNOINVD__ = @as(c_int, 1);
pub const __SHSTK__ = @as(c_int, 1);
pub const __PREFETCHI__ = @as(c_int, 1);
pub const __CLZERO__ = @as(c_int, 1);
pub const __RDPID__ = @as(c_int, 1);
pub const __RDPRU__ = @as(c_int, 1);
pub const __MOVDIRI__ = @as(c_int, 1);
pub const __MOVDIR64B__ = @as(c_int, 1);
pub const __INVPCID__ = @as(c_int, 1);
pub const __AVXVNNI__ = @as(c_int, 1);
pub const __CRC32__ = @as(c_int, 1);
pub const __AVX512F__ = @as(c_int, 1);
pub const __AVX2__ = @as(c_int, 1);
pub const __AVX__ = @as(c_int, 1);
pub const __SSE4_2__ = @as(c_int, 1);
pub const __SSE4_1__ = @as(c_int, 1);
pub const __SSSE3__ = @as(c_int, 1);
pub const __SSE3__ = @as(c_int, 1);
pub const __SSE2__ = @as(c_int, 1);
pub const __SSE__ = @as(c_int, 1);
pub const __SSE_MATH__ = @as(c_int, 1);
pub const __MMX__ = @as(c_int, 1);
pub const __GCC_HAVE_SYNC_COMPARE_AND_SWAP_8 = @as(c_int, 1);
pub const __SIZEOF_FLOAT128__ = @as(c_int, 16);
pub const _LP64 = @as(c_int, 1);
pub const __LP64__ = @as(c_int, 1);
pub const __FLOAT128__ = @as(c_int, 1);
pub const __ORDER_LITTLE_ENDIAN__ = @as(c_int, 1234);
pub const __ORDER_BIG_ENDIAN__ = @as(c_int, 4321);
pub const __ORDER_PDP_ENDIAN__ = @as(c_int, 3412);
pub const __BYTE_ORDER__ = __ORDER_LITTLE_ENDIAN__;
pub const __LITTLE_ENDIAN__ = @as(c_int, 1);
pub const __ELF__ = @as(c_int, 1);
pub const __ATOMIC_RELAXED = @as(c_int, 0);
pub const __ATOMIC_CONSUME = @as(c_int, 1);
pub const __ATOMIC_ACQUIRE = @as(c_int, 2);
pub const __ATOMIC_RELEASE = @as(c_int, 3);
pub const __ATOMIC_ACQ_REL = @as(c_int, 4);
pub const __ATOMIC_SEQ_CST = @as(c_int, 5);
pub const __ATOMIC_BOOL_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR16_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_CHAR32_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_WCHAR_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_WINT_T_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_SHORT_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_INT_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_LONG_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_LLONG_LOCK_FREE = @as(c_int, 1);
pub const __ATOMIC_POINTER_LOCK_FREE = @as(c_int, 1);
pub const __WINT_UNSIGNED__ = @as(c_int, 1);
pub const __CHAR_BIT__ = @as(c_int, 8);
pub const __BOOL_WIDTH__ = @as(c_int, 8);
pub const __SCHAR_MAX__ = @as(c_int, 127);
pub const __SCHAR_WIDTH__ = @as(c_int, 8);
pub const __SHRT_MAX__ = @as(c_int, 32767);
pub const __SHRT_WIDTH__ = @as(c_int, 16);
pub const __INT_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_WIDTH__ = @as(c_int, 32);
pub const __LONG_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __LONG_WIDTH__ = @as(c_int, 64);
pub const __LONG_LONG_MAX__ = @as(c_longlong, 9223372036854775807);
pub const __LONG_LONG_WIDTH__ = @as(c_int, 64);
pub const __WCHAR_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __WCHAR_WIDTH__ = @as(c_int, 32);
pub const __WINT_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const __WINT_WIDTH__ = @as(c_int, 32);
pub const __INTMAX_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INTMAX_WIDTH__ = @as(c_int, 64);
pub const __SIZE_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __SIZE_WIDTH__ = @as(c_int, 64);
pub const __UINTMAX_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __UINTMAX_WIDTH__ = @as(c_int, 64);
pub const __PTRDIFF_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __PTRDIFF_WIDTH__ = @as(c_int, 64);
pub const __INTPTR_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INTPTR_WIDTH__ = @as(c_int, 64);
pub const __UINTPTR_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __UINTPTR_WIDTH__ = @as(c_int, 64);
pub const __SIG_ATOMIC_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __SIG_ATOMIC_WIDTH__ = @as(c_int, 32);
pub const __BITINT_MAXWIDTH__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const __SIZEOF_FLOAT__ = @as(c_int, 4);
pub const __SIZEOF_DOUBLE__ = @as(c_int, 8);
pub const __SIZEOF_LONG_DOUBLE__ = @as(c_int, 10);
pub const __SIZEOF_SHORT__ = @as(c_int, 2);
pub const __SIZEOF_INT__ = @as(c_int, 4);
pub const __SIZEOF_LONG__ = @as(c_int, 8);
pub const __SIZEOF_LONG_LONG__ = @as(c_int, 8);
pub const __SIZEOF_POINTER__ = @as(c_int, 8);
pub const __SIZEOF_PTRDIFF_T__ = @as(c_int, 8);
pub const __SIZEOF_SIZE_T__ = @as(c_int, 8);
pub const __SIZEOF_WCHAR_T__ = @as(c_int, 4);
pub const __SIZEOF_WINT_T__ = @as(c_int, 4);
pub const __SIZEOF_INT128__ = @as(c_int, 16);
pub const __INTPTR_TYPE__ = c_long;
pub const __UINTPTR_TYPE__ = c_ulong;
pub const __INTMAX_TYPE__ = c_long;
pub const __INTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `L`");
// <builtin>:176:9
pub const __INTMAX_C = __helpers.L_SUFFIX;
pub const __UINTMAX_TYPE__ = c_ulong;
pub const __UINTMAX_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `UL`");
// <builtin>:179:9
pub const __UINTMAX_C = __helpers.UL_SUFFIX;
pub const __PTRDIFF_TYPE__ = c_long;
pub const __SIZE_TYPE__ = c_ulong;
pub const __WCHAR_TYPE__ = c_int;
pub const __WINT_TYPE__ = c_uint;
pub const __CHAR16_TYPE__ = c_ushort;
pub const __CHAR32_TYPE__ = c_uint;
pub const __INT8_TYPE__ = i8;
pub const __INT8_FMTd__ = "hhd";
pub const __INT8_FMTi__ = "hhi";
pub const __INT8_C_SUFFIX__ = "";
pub inline fn __INT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT16_TYPE__ = c_short;
pub const __INT16_FMTd__ = "hd";
pub const __INT16_FMTi__ = "hi";
pub const __INT16_C_SUFFIX__ = "";
pub inline fn __INT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT32_TYPE__ = c_int;
pub const __INT32_FMTd__ = "d";
pub const __INT32_FMTi__ = "i";
pub const __INT32_C_SUFFIX__ = "";
pub inline fn __INT32_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __INT64_TYPE__ = c_long;
pub const __INT64_FMTd__ = "ld";
pub const __INT64_FMTi__ = "li";
pub const __INT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `L`");
// <builtin>:205:9
pub const __UINT8_TYPE__ = u8;
pub const __UINT8_FMTo__ = "hho";
pub const __UINT8_FMTu__ = "hhu";
pub const __UINT8_FMTx__ = "hhx";
pub const __UINT8_FMTX__ = "hhX";
pub const __UINT8_C_SUFFIX__ = "";
pub inline fn __UINT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __UINT8_MAX__ = @as(c_int, 255);
pub const __INT8_MAX__ = @as(c_int, 127);
pub const __UINT16_TYPE__ = c_ushort;
pub const __UINT16_FMTo__ = "ho";
pub const __UINT16_FMTu__ = "hu";
pub const __UINT16_FMTx__ = "hx";
pub const __UINT16_FMTX__ = "hX";
pub const __UINT16_C_SUFFIX__ = "";
pub inline fn __UINT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const __UINT16_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const __INT16_MAX__ = @as(c_int, 32767);
pub const __UINT32_TYPE__ = c_uint;
pub const __UINT32_FMTo__ = "o";
pub const __UINT32_FMTu__ = "u";
pub const __UINT32_FMTx__ = "x";
pub const __UINT32_FMTX__ = "X";
pub const __UINT32_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `U`");
// <builtin>:230:9
pub const __UINT32_C = __helpers.U_SUFFIX;
pub const __UINT32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const __INT32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __UINT64_TYPE__ = c_ulong;
pub const __UINT64_FMTo__ = "lo";
pub const __UINT64_FMTu__ = "lu";
pub const __UINT64_FMTx__ = "lx";
pub const __UINT64_FMTX__ = "lX";
pub const __UINT64_C_SUFFIX__ = @compileError("unable to translate macro: undefined identifier `UL`");
// <builtin>:239:9
pub const __UINT64_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const __INT64_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INT_LEAST8_TYPE__ = i8;
pub const __INT_LEAST8_MAX__ = @as(c_int, 127);
pub const __INT_LEAST8_WIDTH__ = @as(c_int, 8);
pub const INT_LEAST8_FMTd__ = "hhd";
pub const INT_LEAST8_FMTi__ = "hhi";
pub const __UINT_LEAST8_TYPE__ = u8;
pub const __UINT_LEAST8_MAX__ = @as(c_int, 255);
pub const UINT_LEAST8_FMTo__ = "hho";
pub const UINT_LEAST8_FMTu__ = "hhu";
pub const UINT_LEAST8_FMTx__ = "hhx";
pub const UINT_LEAST8_FMTX__ = "hhX";
pub const __INT_FAST8_TYPE__ = i8;
pub const __INT_FAST8_MAX__ = @as(c_int, 127);
pub const __INT_FAST8_WIDTH__ = @as(c_int, 8);
pub const INT_FAST8_FMTd__ = "hhd";
pub const INT_FAST8_FMTi__ = "hhi";
pub const __UINT_FAST8_TYPE__ = u8;
pub const __UINT_FAST8_MAX__ = @as(c_int, 255);
pub const UINT_FAST8_FMTo__ = "hho";
pub const UINT_FAST8_FMTu__ = "hhu";
pub const UINT_FAST8_FMTx__ = "hhx";
pub const UINT_FAST8_FMTX__ = "hhX";
pub const __INT_LEAST16_TYPE__ = c_short;
pub const __INT_LEAST16_MAX__ = @as(c_int, 32767);
pub const __INT_LEAST16_WIDTH__ = @as(c_int, 16);
pub const INT_LEAST16_FMTd__ = "hd";
pub const INT_LEAST16_FMTi__ = "hi";
pub const __UINT_LEAST16_TYPE__ = c_ushort;
pub const __UINT_LEAST16_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const UINT_LEAST16_FMTo__ = "ho";
pub const UINT_LEAST16_FMTu__ = "hu";
pub const UINT_LEAST16_FMTx__ = "hx";
pub const UINT_LEAST16_FMTX__ = "hX";
pub const __INT_FAST16_TYPE__ = c_short;
pub const __INT_FAST16_MAX__ = @as(c_int, 32767);
pub const __INT_FAST16_WIDTH__ = @as(c_int, 16);
pub const INT_FAST16_FMTd__ = "hd";
pub const INT_FAST16_FMTi__ = "hi";
pub const __UINT_FAST16_TYPE__ = c_ushort;
pub const __UINT_FAST16_MAX__ = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const UINT_FAST16_FMTo__ = "ho";
pub const UINT_FAST16_FMTu__ = "hu";
pub const UINT_FAST16_FMTx__ = "hx";
pub const UINT_FAST16_FMTX__ = "hX";
pub const __INT_LEAST32_TYPE__ = c_int;
pub const __INT_LEAST32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_LEAST32_WIDTH__ = @as(c_int, 32);
pub const INT_LEAST32_FMTd__ = "d";
pub const INT_LEAST32_FMTi__ = "i";
pub const __UINT_LEAST32_TYPE__ = c_uint;
pub const __UINT_LEAST32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const UINT_LEAST32_FMTo__ = "o";
pub const UINT_LEAST32_FMTu__ = "u";
pub const UINT_LEAST32_FMTx__ = "x";
pub const UINT_LEAST32_FMTX__ = "X";
pub const __INT_FAST32_TYPE__ = c_int;
pub const __INT_FAST32_MAX__ = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const __INT_FAST32_WIDTH__ = @as(c_int, 32);
pub const INT_FAST32_FMTd__ = "d";
pub const INT_FAST32_FMTi__ = "i";
pub const __UINT_FAST32_TYPE__ = c_uint;
pub const __UINT_FAST32_MAX__ = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const UINT_FAST32_FMTo__ = "o";
pub const UINT_FAST32_FMTu__ = "u";
pub const UINT_FAST32_FMTx__ = "x";
pub const UINT_FAST32_FMTX__ = "X";
pub const __INT_LEAST64_TYPE__ = c_long;
pub const __INT_LEAST64_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INT_LEAST64_WIDTH__ = @as(c_int, 64);
pub const INT_LEAST64_FMTd__ = "ld";
pub const INT_LEAST64_FMTi__ = "li";
pub const __UINT_LEAST64_TYPE__ = c_ulong;
pub const __UINT_LEAST64_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const UINT_LEAST64_FMTo__ = "lo";
pub const UINT_LEAST64_FMTu__ = "lu";
pub const UINT_LEAST64_FMTx__ = "lx";
pub const UINT_LEAST64_FMTX__ = "lX";
pub const __INT_FAST64_TYPE__ = c_long;
pub const __INT_FAST64_MAX__ = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const __INT_FAST64_WIDTH__ = @as(c_int, 64);
pub const INT_FAST64_FMTd__ = "ld";
pub const INT_FAST64_FMTi__ = "li";
pub const __UINT_FAST64_TYPE__ = c_ulong;
pub const __UINT_FAST64_MAX__ = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const UINT_FAST64_FMTo__ = "lo";
pub const UINT_FAST64_FMTu__ = "lu";
pub const UINT_FAST64_FMTx__ = "lx";
pub const UINT_FAST64_FMTX__ = "lX";
pub const __FLT16_DENORM_MIN__ = @as(f16, 5.9604644775390625e-8);
pub const __FLT16_HAS_DENORM__ = "";
pub const __FLT16_DIG__ = @as(c_int, 3);
pub const __FLT16_DECIMAL_DIG__ = @as(c_int, 5);
pub const __FLT16_EPSILON__ = @as(f16, 9.765625e-4);
pub const __FLT16_HAS_INFINITY__ = "";
pub const __FLT16_HAS_QUIET_NAN__ = "";
pub const __FLT16_MANT_DIG__ = @as(c_int, 11);
pub const __FLT16_MAX_10_EXP__ = @as(c_int, 4);
pub const __FLT16_MAX_EXP__ = @as(c_int, 16);
pub const __FLT16_MAX__ = @as(f16, 6.5504e+4);
pub const __FLT16_MIN_10_EXP__ = -@as(c_int, 4);
pub const __FLT16_MIN_EXP__ = -@as(c_int, 13);
pub const __FLT16_MIN__ = @as(f16, 6.103515625e-5);
pub const __FLT_DENORM_MIN__ = @as(f32, 1.40129846e-45);
pub const __FLT_HAS_DENORM__ = "";
pub const __FLT_DIG__ = @as(c_int, 6);
pub const __FLT_DECIMAL_DIG__ = @as(c_int, 9);
pub const __FLT_EPSILON__ = @as(f32, 1.19209290e-7);
pub const __FLT_HAS_INFINITY__ = "";
pub const __FLT_HAS_QUIET_NAN__ = "";
pub const __FLT_MANT_DIG__ = @as(c_int, 24);
pub const __FLT_MAX_10_EXP__ = @as(c_int, 38);
pub const __FLT_MAX_EXP__ = @as(c_int, 128);
pub const __FLT_MAX__ = @as(f32, 3.40282347e+38);
pub const __FLT_MIN_10_EXP__ = -@as(c_int, 37);
pub const __FLT_MIN_EXP__ = -@as(c_int, 125);
pub const __FLT_MIN__ = @as(f32, 1.17549435e-38);
pub const __DBL_DENORM_MIN__ = @as(f64, 4.9406564584124654e-324);
pub const __DBL_HAS_DENORM__ = "";
pub const __DBL_DIG__ = @as(c_int, 15);
pub const __DBL_DECIMAL_DIG__ = @as(c_int, 17);
pub const __DBL_EPSILON__ = @as(f64, 2.2204460492503131e-16);
pub const __DBL_HAS_INFINITY__ = "";
pub const __DBL_HAS_QUIET_NAN__ = "";
pub const __DBL_MANT_DIG__ = @as(c_int, 53);
pub const __DBL_MAX_10_EXP__ = @as(c_int, 308);
pub const __DBL_MAX_EXP__ = @as(c_int, 1024);
pub const __DBL_MAX__ = @as(f64, 1.7976931348623157e+308);
pub const __DBL_MIN_10_EXP__ = -@as(c_int, 307);
pub const __DBL_MIN_EXP__ = -@as(c_int, 1021);
pub const __DBL_MIN__ = @as(f64, 2.2250738585072014e-308);
pub const __LDBL_DENORM_MIN__ = @as(c_longdouble, 3.64519953188247460253e-4951);
pub const __LDBL_HAS_DENORM__ = "";
pub const __LDBL_DIG__ = @as(c_int, 18);
pub const __LDBL_DECIMAL_DIG__ = @as(c_int, 21);
pub const __LDBL_EPSILON__ = @as(c_longdouble, 1.08420217248550443401e-19);
pub const __LDBL_HAS_INFINITY__ = "";
pub const __LDBL_HAS_QUIET_NAN__ = "";
pub const __LDBL_MANT_DIG__ = @as(c_int, 64);
pub const __LDBL_MAX_10_EXP__ = @as(c_int, 4932);
pub const __LDBL_MAX_EXP__ = @as(c_int, 16384);
pub const __LDBL_MAX__ = @as(c_longdouble, 1.18973149535723176502e+4932);
pub const __LDBL_MIN_10_EXP__ = -@as(c_int, 4931);
pub const __LDBL_MIN_EXP__ = -@as(c_int, 16381);
pub const __LDBL_MIN__ = @as(c_longdouble, 3.36210314311209350626e-4932);
pub const __FLT_EVAL_METHOD__ = @as(c_int, 0);
pub const __FLT_RADIX__ = @as(c_int, 2);
pub const __DECIMAL_DIG__ = __LDBL_DECIMAL_DIG__;
pub const __pic__ = @as(c_int, 2);
pub const __PIC__ = @as(c_int, 2);
pub const __GLIBC_MINOR__ = @as(c_int, 44);
pub const WITH_GZFILEOP = @as(c_int, 1);
pub const HZ_CALC_H = "";
pub const _GNU_SOURCE = @as(c_int, 1);
pub const WAYLAND_CLIENT_H = "";
pub const WAYLAND_CLIENT_CORE_H = "";
pub const __CLANG_STDINT_H = "";
pub const _STDINT_H = @as(c_int, 1);
pub const _FEATURES_H = @as(c_int, 1);
pub const __KERNEL_STRICT_NAMES = "";
pub inline fn __GNUC_PREREQ(maj: anytype, min: anytype) @TypeOf(((__GNUC__ << @as(c_int, 16)) + __GNUC_MINOR__) >= ((maj << @as(c_int, 16)) + min)) {
    _ = &maj;
    _ = &min;
    return ((__GNUC__ << @as(c_int, 16)) + __GNUC_MINOR__) >= ((maj << @as(c_int, 16)) + min);
}
pub inline fn __glibc_clang_prereq(maj: anytype, min: anytype) @TypeOf(@as(c_int, 0)) {
    _ = &maj;
    _ = &min;
    return @as(c_int, 0);
}
pub const __GLIBC_USE = @compileError("unable to translate macro: undefined identifier `__GLIBC_USE_`");
// /usr/include/features.h:197:9
pub const _ISOC95_SOURCE = @as(c_int, 1);
pub const _ISOC99_SOURCE = @as(c_int, 1);
pub const _ISOC11_SOURCE = @as(c_int, 1);
pub const _ISOC23_SOURCE = @as(c_int, 1);
pub const _ISOC2Y_SOURCE = @as(c_int, 1);
pub const _XOPEN_SOURCE = @as(c_int, 800);
pub const _XOPEN_SOURCE_EXTENDED = @as(c_int, 1);
pub const _LARGEFILE64_SOURCE = @as(c_int, 1);
pub const _DYNAMIC_STACK_SIZE_SOURCE = @as(c_int, 1);
pub const _DEFAULT_SOURCE = @as(c_int, 1);
pub const __GLIBC_USE_ISOC2Y = @as(c_int, 1);
pub const __GLIBC_USE_ISOC23 = @as(c_int, 1);
pub const __USE_ISOC11 = @as(c_int, 1);
pub const _POSIX_SOURCE = @as(c_int, 1);
pub const _POSIX_C_SOURCE = @as(c_long, 202405);
pub const __USE_POSIX = @as(c_int, 1);
pub const __USE_POSIX2 = @as(c_int, 1);
pub const __USE_POSIX199309 = @as(c_int, 1);
pub const __USE_POSIX199506 = @as(c_int, 1);
pub const __USE_XOPEN2K = @as(c_int, 1);
pub const __USE_XOPEN2K8 = @as(c_int, 1);
pub const _ATFILE_SOURCE = @as(c_int, 1);
pub const __USE_XOPEN2K24 = @as(c_int, 1);
pub const __USE_XOPEN = @as(c_int, 1);
pub const __USE_XOPEN_EXTENDED = @as(c_int, 1);
pub const __USE_UNIX98 = @as(c_int, 1);
pub const _LARGEFILE_SOURCE = @as(c_int, 1);
pub const __USE_XOPEN2K8XSI = @as(c_int, 1);
pub const __USE_XOPEN2K24XSI = @as(c_int, 1);
pub const __USE_XOPEN2KXSI = @as(c_int, 1);
pub const __USE_ISOC95 = @as(c_int, 1);
pub const __USE_ISOC99 = @as(c_int, 1);
pub const __USE_LARGEFILE = @as(c_int, 1);
pub const __USE_LARGEFILE64 = @as(c_int, 1);
pub const __WORDSIZE = @as(c_int, 64);
pub const __WORDSIZE_TIME64_COMPAT32 = @as(c_int, 1);
pub const __SYSCALL_WORDSIZE = @as(c_int, 64);
pub const __TIMESIZE = __WORDSIZE;
pub const __USE_TIME_BITS64 = @as(c_int, 1);
pub const __USE_MISC = @as(c_int, 1);
pub const __USE_ATFILE = @as(c_int, 1);
pub const __USE_DYNAMIC_STACK_SIZE = @as(c_int, 1);
pub const __USE_GNU = @as(c_int, 1);
pub const __USE_FORTIFY_LEVEL = @as(c_int, 0);
pub const __GLIBC_USE_DEPRECATED_GETS = @as(c_int, 0);
pub const __GLIBC_USE_DEPRECATED_SCANF = @as(c_int, 0);
pub const __GLIBC_USE_C23_STRTOL = @as(c_int, 1);
pub const _STDC_PREDEF_H = @as(c_int, 1);
pub const __STDC_IEC_559__ = @as(c_int, 1);
pub const __STDC_IEC_60559_BFP__ = @as(c_long, 201404);
pub const __STDC_IEC_559_COMPLEX__ = @as(c_int, 1);
pub const __STDC_IEC_60559_COMPLEX__ = @as(c_long, 201404);
pub const __STDC_ISO_10646__ = @as(c_long, 201706);
pub const __GNU_LIBRARY__ = @as(c_int, 6);
pub const __GLIBC__ = @as(c_int, 2);
pub inline fn __GLIBC_PREREQ(maj: anytype, min: anytype) @TypeOf(((__GLIBC__ << @as(c_int, 16)) + __GLIBC_MINOR__) >= ((maj << @as(c_int, 16)) + min)) {
    _ = &maj;
    _ = &min;
    return ((__GLIBC__ << @as(c_int, 16)) + __GLIBC_MINOR__) >= ((maj << @as(c_int, 16)) + min);
}
pub const _SYS_CDEFS_H = @as(c_int, 1);
pub const __glibc_has_attribute = @compileError("unable to translate macro: undefined identifier `__has_attribute`");
// /usr/include/sys/cdefs.h:45:10
pub inline fn __glibc_has_builtin(name: anytype) @TypeOf(__builtin.has_builtin(name)) {
    _ = &name;
    return __builtin.has_builtin(name);
}
pub const __glibc_has_extension = @compileError("unable to translate macro: undefined identifier `__has_extension`");
// /usr/include/sys/cdefs.h:55:10
pub const __LEAF = @compileError("unable to translate macro: undefined identifier `__leaf__`");
// /usr/include/sys/cdefs.h:65:11
pub const __LEAF_ATTR = @compileError("unable to translate macro: undefined identifier `__leaf__`");
// /usr/include/sys/cdefs.h:66:11
pub const __THROW = @compileError("unable to translate macro: undefined identifier `__nothrow__`");
// /usr/include/sys/cdefs.h:79:11
pub const __THROWNL = @compileError("unable to translate macro: undefined identifier `__nothrow__`");
// /usr/include/sys/cdefs.h:80:11
pub const __NTH = @compileError("unable to translate macro: undefined identifier `__nothrow__`");
// /usr/include/sys/cdefs.h:81:11
pub const __NTHNL = @compileError("unable to translate macro: undefined identifier `__nothrow__`");
// /usr/include/sys/cdefs.h:82:11
pub const __COLD = @compileError("unable to translate macro: undefined identifier `__cold__`");
// /usr/include/sys/cdefs.h:102:11
pub inline fn __P(args: anytype) @TypeOf(args) {
    _ = &args;
    return args;
}
pub inline fn __PMT(args: anytype) @TypeOf(args) {
    _ = &args;
    return args;
}
pub const __CONCAT = @compileError("unable to translate C expr: unexpected token '##'");
// /usr/include/sys/cdefs.h:131:9
pub const __STRING = @compileError("unable to translate C expr: unexpected token ''");
// /usr/include/sys/cdefs.h:132:9
pub const __ptr_t = ?*anyopaque;
pub const __BEGIN_DECLS = "";
pub const __END_DECLS = "";
pub const __attribute_overloadable__ = "";
pub inline fn __bos(ptr: anytype) @TypeOf(__builtin.object_size(ptr, __USE_FORTIFY_LEVEL > @as(c_int, 1))) {
    _ = &ptr;
    return __builtin.object_size(ptr, __USE_FORTIFY_LEVEL > @as(c_int, 1));
}
pub inline fn __bos0(ptr: anytype) @TypeOf(__builtin.object_size(ptr, @as(c_int, 0))) {
    _ = &ptr;
    return __builtin.object_size(ptr, @as(c_int, 0));
}
pub inline fn __glibc_objsize0(__o: anytype) @TypeOf(__bos0(__o)) {
    _ = &__o;
    return __bos0(__o);
}
pub inline fn __glibc_objsize(__o: anytype) @TypeOf(__bos(__o)) {
    _ = &__o;
    return __bos(__o);
}
pub const __warnattr = @compileError("unable to translate macro: undefined identifier `__warning__`");
// /usr/include/sys/cdefs.h:366:10
pub const __errordecl = @compileError("unable to translate macro: undefined identifier `__error__`");
// /usr/include/sys/cdefs.h:367:10
pub const __flexarr = @compileError("unable to translate C expr: unexpected token '['");
// /usr/include/sys/cdefs.h:379:10
pub const __glibc_c99_flexarr_available = @as(c_int, 1);
pub const __REDIRECT = @compileError("unable to translate C expr: unexpected token '__asm__'");
// /usr/include/sys/cdefs.h:410:10
pub const __REDIRECT_NTH = @compileError("unable to translate C expr: unexpected token '__asm__'");
// /usr/include/sys/cdefs.h:417:11
pub const __REDIRECT_NTHNL = @compileError("unable to translate C expr: unexpected token '__asm__'");
// /usr/include/sys/cdefs.h:419:11
pub const __ASMNAME = @compileError("unable to translate macro: undefined identifier `__USER_LABEL_PREFIX__`");
// /usr/include/sys/cdefs.h:422:10
pub inline fn __ASMNAME2(prefix: anytype, cname: anytype) @TypeOf(__STRING(prefix) ++ cname) {
    _ = &prefix;
    _ = &cname;
    return __STRING(prefix) ++ cname;
}
pub const __REDIRECT_FORTIFY = __REDIRECT;
pub const __REDIRECT_FORTIFY_NTH = __REDIRECT_NTH;
pub const __attribute_malloc__ = @compileError("unable to translate macro: undefined identifier `__malloc__`");
// /usr/include/sys/cdefs.h:452:10
pub const __attribute_alloc_size__ = @compileError("unable to translate macro: undefined identifier `__alloc_size__`");
// /usr/include/sys/cdefs.h:460:10
pub const __attribute_alloc_align__ = @compileError("unable to translate macro: undefined identifier `__alloc_align__`");
// /usr/include/sys/cdefs.h:469:10
pub const __attribute_pure__ = @compileError("unable to translate macro: undefined identifier `__pure__`");
// /usr/include/sys/cdefs.h:479:10
pub const __attribute_const__ = @compileError("unable to translate C expr: unexpected token '__attribute__'");
// /usr/include/sys/cdefs.h:486:10
pub const __attribute_maybe_unused__ = @compileError("unable to translate macro: undefined identifier `__unused__`");
// /usr/include/sys/cdefs.h:492:10
pub const __attribute_used__ = @compileError("unable to translate macro: undefined identifier `__used__`");
// /usr/include/sys/cdefs.h:501:10
pub const __attribute_noinline__ = @compileError("unable to translate macro: undefined identifier `__noinline__`");
// /usr/include/sys/cdefs.h:502:10
pub const __attribute_deprecated__ = @compileError("unable to translate macro: undefined identifier `__deprecated__`");
// /usr/include/sys/cdefs.h:510:10
pub const __attribute_deprecated_msg__ = @compileError("unable to translate macro: undefined identifier `__deprecated__`");
// /usr/include/sys/cdefs.h:520:10
pub const __attribute_format_arg__ = @compileError("unable to translate macro: undefined identifier `__format_arg__`");
// /usr/include/sys/cdefs.h:533:10
pub const __attribute_format_strfmon__ = @compileError("unable to translate macro: undefined identifier `__format__`");
// /usr/include/sys/cdefs.h:543:10
pub const __attribute_nonnull__ = @compileError("unable to translate macro: undefined identifier `__nonnull__`");
// /usr/include/sys/cdefs.h:555:11
pub inline fn __nonnull(params: anytype) @TypeOf(__attribute_nonnull__(params)) {
    _ = &params;
    return __attribute_nonnull__(params);
}
pub const __returns_nonnull = @compileError("unable to translate macro: undefined identifier `__returns_nonnull__`");
// /usr/include/sys/cdefs.h:568:10
pub const __attribute_warn_unused_result__ = @compileError("unable to translate macro: undefined identifier `__warn_unused_result__`");
// /usr/include/sys/cdefs.h:577:10
pub const __wur = "";
pub const __always_inline = @compileError("unable to translate macro: undefined identifier `__always_inline__`");
// /usr/include/sys/cdefs.h:595:10
pub const __attribute_artificial__ = @compileError("unable to translate macro: undefined identifier `__artificial__`");
// /usr/include/sys/cdefs.h:604:10
pub const __extern_inline = @compileError("unable to translate C expr: unexpected token 'extern'");
// /usr/include/sys/cdefs.h:626:11
pub const __extern_always_inline = @compileError("unable to translate C expr: unexpected token 'extern'");
// /usr/include/sys/cdefs.h:627:11
pub const __fortify_function = __extern_always_inline ++ __attribute_artificial__;
pub const __va_arg_pack = @compileError("unable to translate macro: undefined identifier `__builtin_va_arg_pack`");
// /usr/include/sys/cdefs.h:638:10
pub const __va_arg_pack_len = @compileError("unable to translate macro: undefined identifier `__builtin_va_arg_pack_len`");
// /usr/include/sys/cdefs.h:639:10
pub const __restrict_arr = @compileError("unable to translate C expr: unexpected token '__restrict'");
// /usr/include/sys/cdefs.h:666:10
pub inline fn __glibc_unlikely(cond: anytype) @TypeOf(__builtin.expect(cond, @as(c_int, 0))) {
    _ = &cond;
    return __builtin.expect(cond, @as(c_int, 0));
}
pub inline fn __glibc_likely(cond: anytype) @TypeOf(__builtin.expect(cond, @as(c_int, 1))) {
    _ = &cond;
    return __builtin.expect(cond, @as(c_int, 1));
}
pub const __attribute_nonstring__ = "";
pub inline fn __attribute_copy__(arg: anytype) void {
    _ = &arg;
    return;
}
pub const __LDOUBLE_REDIRECTS_TO_FLOAT128_ABI = @as(c_int, 0);
pub inline fn __LDBL_REDIR1(name: anytype, proto: anytype, alias: anytype) @TypeOf(name ++ proto) {
    _ = &name;
    _ = &proto;
    _ = &alias;
    return name ++ proto;
}
pub inline fn __LDBL_REDIR(name: anytype, proto: anytype) @TypeOf(name ++ proto) {
    _ = &name;
    _ = &proto;
    return name ++ proto;
}
pub inline fn __LDBL_REDIR1_NTH(name: anytype, proto: anytype, alias: anytype) @TypeOf(name ++ proto ++ __THROW) {
    _ = &name;
    _ = &proto;
    _ = &alias;
    return name ++ proto ++ __THROW;
}
pub inline fn __LDBL_REDIR_NTH(name: anytype, proto: anytype) @TypeOf(name ++ proto ++ __THROW) {
    _ = &name;
    _ = &proto;
    return name ++ proto ++ __THROW;
}
pub inline fn __LDBL_REDIR2_DECL(name: anytype) void {
    _ = &name;
    return;
}
pub inline fn __LDBL_REDIR_DECL(name: anytype) void {
    _ = &name;
    return;
}
pub inline fn __REDIRECT_LDBL(name: anytype, proto: anytype, alias: anytype) @TypeOf(__REDIRECT(name, proto, alias)) {
    _ = &name;
    _ = &proto;
    _ = &alias;
    return __REDIRECT(name, proto, alias);
}
pub inline fn __REDIRECT_NTH_LDBL(name: anytype, proto: anytype, alias: anytype) @TypeOf(__REDIRECT_NTH(name, proto, alias)) {
    _ = &name;
    _ = &proto;
    _ = &alias;
    return __REDIRECT_NTH(name, proto, alias);
}
pub const __glibc_macro_warning1 = @compileError("unable to translate macro: undefined identifier `_Pragma`");
// /usr/include/sys/cdefs.h:807:10
pub const __glibc_macro_warning = @compileError("unable to translate macro: undefined identifier `GCC`");
// /usr/include/sys/cdefs.h:808:10
pub const __HAVE_GENERIC_SELECTION = @as(c_int, 1);
pub const __glibc_const_generic = @compileError("unable to translate C expr: expected type instead got 'const'");
// /usr/include/sys/cdefs.h:837:10
pub inline fn __fortified_attr_access(a: anytype, o: anytype, s: anytype) void {
    _ = &a;
    _ = &o;
    _ = &s;
    return;
}
pub inline fn __attr_access(x: anytype) void {
    _ = &x;
    return;
}
pub inline fn __attr_access_none(argno: anytype) void {
    _ = &argno;
    return;
}
pub inline fn __attr_dealloc(dealloc: anytype, argno: anytype) void {
    _ = &dealloc;
    _ = &argno;
    return;
}
pub const __attr_dealloc_free = "";
pub const __attribute_returns_twice__ = @compileError("unable to translate macro: undefined identifier `__returns_twice__`");
// /usr/include/sys/cdefs.h:884:10
pub const __attribute_struct_may_alias__ = @compileError("unable to translate macro: undefined identifier `__may_alias__`");
// /usr/include/sys/cdefs.h:893:10
pub const __stub___compat_bdflush = "";
pub const __stub_chflags = "";
pub const __stub_fchflags = "";
pub const __stub_gtty = "";
pub const __stub_revoke = "";
pub const __stub_setlogin = "";
pub const __stub_sigreturn = "";
pub const __stub_stty = "";
pub const _BITS_TYPES_H = @as(c_int, 1);
pub const __S16_TYPE = c_short;
pub const __U16_TYPE = c_ushort;
pub const __S32_TYPE = c_int;
pub const __U32_TYPE = c_uint;
pub const __SLONGWORD_TYPE = c_long;
pub const __ULONGWORD_TYPE = c_ulong;
pub const __SQUAD_TYPE = c_long;
pub const __UQUAD_TYPE = c_ulong;
pub const __SWORD_TYPE = c_long;
pub const __UWORD_TYPE = c_ulong;
pub const __SLONG32_TYPE = c_int;
pub const __ULONG32_TYPE = c_uint;
pub const __S64_TYPE = c_long;
pub const __U64_TYPE = c_ulong;
pub const _BITS_TYPESIZES_H = @as(c_int, 1);
pub const __SYSCALL_SLONG_TYPE = __SLONGWORD_TYPE;
pub const __SYSCALL_ULONG_TYPE = __ULONGWORD_TYPE;
pub const __DEV_T_TYPE = __UQUAD_TYPE;
pub const __UID_T_TYPE = __U32_TYPE;
pub const __GID_T_TYPE = __U32_TYPE;
pub const __INO_T_TYPE = __SYSCALL_ULONG_TYPE;
pub const __INO64_T_TYPE = __UQUAD_TYPE;
pub const __MODE_T_TYPE = __U32_TYPE;
pub const __NLINK_T_TYPE = __SYSCALL_ULONG_TYPE;
pub const __FSWORD_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __OFF_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __OFF64_T_TYPE = __SQUAD_TYPE;
pub const __PID_T_TYPE = __S32_TYPE;
pub const __RLIM_T_TYPE = __SYSCALL_ULONG_TYPE;
pub const __RLIM64_T_TYPE = __UQUAD_TYPE;
pub const __BLKCNT_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __BLKCNT64_T_TYPE = __SQUAD_TYPE;
pub const __FSBLKCNT_T_TYPE = __SYSCALL_ULONG_TYPE;
pub const __FSBLKCNT64_T_TYPE = __UQUAD_TYPE;
pub const __FSFILCNT_T_TYPE = __SYSCALL_ULONG_TYPE;
pub const __FSFILCNT64_T_TYPE = __UQUAD_TYPE;
pub const __ID_T_TYPE = __U32_TYPE;
pub const __CLOCK_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __TIME_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __USECONDS_T_TYPE = __U32_TYPE;
pub const __SUSECONDS_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __SUSECONDS64_T_TYPE = __SQUAD_TYPE;
pub const __DADDR_T_TYPE = __S32_TYPE;
pub const __KEY_T_TYPE = __S32_TYPE;
pub const __CLOCKID_T_TYPE = __S32_TYPE;
pub const __TIMER_T_TYPE = ?*anyopaque;
pub const __BLKSIZE_T_TYPE = __SYSCALL_SLONG_TYPE;
pub const __FSID_T_TYPE = @compileError("unable to translate macro: undefined identifier `__val`");
// /usr/include/bits/typesizes.h:73:9
pub const __SSIZE_T_TYPE = __SWORD_TYPE;
pub const __CPU_MASK_TYPE = __SYSCALL_ULONG_TYPE;
pub const __OFF_T_MATCHES_OFF64_T = @as(c_int, 1);
pub const __INO_T_MATCHES_INO64_T = @as(c_int, 1);
pub const __RLIM_T_MATCHES_RLIM64_T = @as(c_int, 1);
pub const __STATFS_MATCHES_STATFS64 = @as(c_int, 1);
pub const __KERNEL_OLD_TIMEVAL_MATCHES_TIMEVAL64 = @as(c_int, 1);
pub const _BITS_TIME64_H = @as(c_int, 1);
pub const __TIME64_T_TYPE = __TIME_T_TYPE;
pub const _BITS_WCHAR_H = @as(c_int, 1);
pub const __WCHAR_MAX = __WCHAR_MAX__;
pub const __WCHAR_MIN = -__WCHAR_MAX - @as(c_int, 1);
pub const __STDC_VERSION_STDINT_H__ = @as(c_long, 202311);
pub const _BITS_STDINT_INTN_H = @as(c_int, 1);
pub const _BITS_STDINT_UINTN_H = @as(c_int, 1);
pub const _BITS_STDINT_LEAST_H = @as(c_int, 1);
pub const __intptr_t_defined = "";
pub const __INT64_C = __helpers.L_SUFFIX;
pub const __UINT64_C = __helpers.UL_SUFFIX;
pub const INT8_MIN = -@as(c_int, 128);
pub const INT16_MIN = -@as(c_int, 32767) - @as(c_int, 1);
pub const INT32_MIN = -__helpers.promoteIntLiteral(c_int, 2147483647, .decimal) - @as(c_int, 1);
pub const INT64_MIN = -__INT64_C(__helpers.promoteIntLiteral(c_int, 9223372036854775807, .decimal)) - @as(c_int, 1);
pub const INT8_MAX = @as(c_int, 127);
pub const INT16_MAX = @as(c_int, 32767);
pub const INT32_MAX = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const INT64_MAX = __INT64_C(__helpers.promoteIntLiteral(c_int, 9223372036854775807, .decimal));
pub const UINT8_MAX = @as(c_int, 255);
pub const UINT16_MAX = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const UINT32_MAX = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const UINT64_MAX = __UINT64_C(__helpers.promoteIntLiteral(c_int, 18446744073709551615, .decimal));
pub const INT_LEAST8_MIN = -@as(c_int, 128);
pub const INT_LEAST16_MIN = -@as(c_int, 32767) - @as(c_int, 1);
pub const INT_LEAST32_MIN = -__helpers.promoteIntLiteral(c_int, 2147483647, .decimal) - @as(c_int, 1);
pub const INT_LEAST64_MIN = -__INT64_C(__helpers.promoteIntLiteral(c_int, 9223372036854775807, .decimal)) - @as(c_int, 1);
pub const INT_LEAST8_MAX = @as(c_int, 127);
pub const INT_LEAST16_MAX = @as(c_int, 32767);
pub const INT_LEAST32_MAX = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const INT_LEAST64_MAX = __INT64_C(__helpers.promoteIntLiteral(c_int, 9223372036854775807, .decimal));
pub const UINT_LEAST8_MAX = @as(c_int, 255);
pub const UINT_LEAST16_MAX = __helpers.promoteIntLiteral(c_int, 65535, .decimal);
pub const UINT_LEAST32_MAX = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub const UINT_LEAST64_MAX = __UINT64_C(__helpers.promoteIntLiteral(c_int, 18446744073709551615, .decimal));
pub const INT_FAST8_MIN = -@as(c_int, 128);
pub const INT_FAST16_MIN = -__helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal) - @as(c_int, 1);
pub const INT_FAST32_MIN = -__helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal) - @as(c_int, 1);
pub const INT_FAST64_MIN = -__INT64_C(__helpers.promoteIntLiteral(c_int, 9223372036854775807, .decimal)) - @as(c_int, 1);
pub const INT_FAST8_MAX = @as(c_int, 127);
pub const INT_FAST16_MAX = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const INT_FAST32_MAX = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const INT_FAST64_MAX = __INT64_C(__helpers.promoteIntLiteral(c_int, 9223372036854775807, .decimal));
pub const UINT_FAST8_MAX = @as(c_int, 255);
pub const UINT_FAST16_MAX = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const UINT_FAST32_MAX = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const UINT_FAST64_MAX = __UINT64_C(__helpers.promoteIntLiteral(c_int, 18446744073709551615, .decimal));
pub const INTPTR_MIN = -__helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal) - @as(c_int, 1);
pub const INTPTR_MAX = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const UINTPTR_MAX = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const INTMAX_MIN = -__INT64_C(__helpers.promoteIntLiteral(c_int, 9223372036854775807, .decimal)) - @as(c_int, 1);
pub const INTMAX_MAX = __INT64_C(__helpers.promoteIntLiteral(c_int, 9223372036854775807, .decimal));
pub const UINTMAX_MAX = __UINT64_C(__helpers.promoteIntLiteral(c_int, 18446744073709551615, .decimal));
pub const PTRDIFF_MIN = -__helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal) - @as(c_int, 1);
pub const PTRDIFF_MAX = __helpers.promoteIntLiteral(c_long, 9223372036854775807, .decimal);
pub const SIG_ATOMIC_MIN = -__helpers.promoteIntLiteral(c_int, 2147483647, .decimal) - @as(c_int, 1);
pub const SIG_ATOMIC_MAX = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const SIZE_MAX = __helpers.promoteIntLiteral(c_ulong, 18446744073709551615, .decimal);
pub const WCHAR_MIN = __WCHAR_MIN;
pub const WCHAR_MAX = __WCHAR_MAX;
pub const WINT_MIN = @as(c_uint, 0);
pub const WINT_MAX = __helpers.promoteIntLiteral(c_uint, 4294967295, .decimal);
pub inline fn INT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub inline fn INT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub inline fn INT32_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const INT64_C = __helpers.L_SUFFIX;
pub inline fn UINT8_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub inline fn UINT16_C(c: anytype) @TypeOf(c) {
    _ = &c;
    return c;
}
pub const UINT32_C = __helpers.U_SUFFIX;
pub const UINT64_C = __helpers.UL_SUFFIX;
pub const INTMAX_C = __helpers.L_SUFFIX;
pub const UINTMAX_C = __helpers.UL_SUFFIX;
pub const INT8_WIDTH = @as(c_int, 8);
pub const UINT8_WIDTH = @as(c_int, 8);
pub const INT16_WIDTH = @as(c_int, 16);
pub const UINT16_WIDTH = @as(c_int, 16);
pub const INT32_WIDTH = @as(c_int, 32);
pub const UINT32_WIDTH = @as(c_int, 32);
pub const INT64_WIDTH = @as(c_int, 64);
pub const UINT64_WIDTH = @as(c_int, 64);
pub const INT_LEAST8_WIDTH = @as(c_int, 8);
pub const UINT_LEAST8_WIDTH = @as(c_int, 8);
pub const INT_LEAST16_WIDTH = @as(c_int, 16);
pub const UINT_LEAST16_WIDTH = @as(c_int, 16);
pub const INT_LEAST32_WIDTH = @as(c_int, 32);
pub const UINT_LEAST32_WIDTH = @as(c_int, 32);
pub const INT_LEAST64_WIDTH = @as(c_int, 64);
pub const UINT_LEAST64_WIDTH = @as(c_int, 64);
pub const INT_FAST8_WIDTH = @as(c_int, 8);
pub const UINT_FAST8_WIDTH = @as(c_int, 8);
pub const INT_FAST16_WIDTH = __WORDSIZE;
pub const UINT_FAST16_WIDTH = __WORDSIZE;
pub const INT_FAST32_WIDTH = __WORDSIZE;
pub const UINT_FAST32_WIDTH = __WORDSIZE;
pub const INT_FAST64_WIDTH = @as(c_int, 64);
pub const UINT_FAST64_WIDTH = @as(c_int, 64);
pub const INTPTR_WIDTH = __WORDSIZE;
pub const UINTPTR_WIDTH = __WORDSIZE;
pub const INTMAX_WIDTH = @as(c_int, 64);
pub const UINTMAX_WIDTH = @as(c_int, 64);
pub const PTRDIFF_WIDTH = __WORDSIZE;
pub const SIG_ATOMIC_WIDTH = @as(c_int, 32);
pub const SIZE_WIDTH = __WORDSIZE;
pub const WCHAR_WIDTH = @as(c_int, 32);
pub const WINT_WIDTH = @as(c_int, 32);
pub const WAYLAND_UTIL_H = "";
pub const _MATH_H = @as(c_int, 1);
pub const _BITS_LIBM_SIMD_DECL_STUBS_H = @as(c_int, 1);
pub const __DECL_SIMD_cos = "";
pub const __DECL_SIMD_cosf = "";
pub const __DECL_SIMD_cosl = "";
pub const __DECL_SIMD_cosf16 = "";
pub const __DECL_SIMD_cosf32 = "";
pub const __DECL_SIMD_cosf64 = "";
pub const __DECL_SIMD_cosf128 = "";
pub const __DECL_SIMD_cosf32x = "";
pub const __DECL_SIMD_cosf64x = "";
pub const __DECL_SIMD_cosf128x = "";
pub const __DECL_SIMD_sin = "";
pub const __DECL_SIMD_sinf = "";
pub const __DECL_SIMD_sinl = "";
pub const __DECL_SIMD_sinf16 = "";
pub const __DECL_SIMD_sinf32 = "";
pub const __DECL_SIMD_sinf64 = "";
pub const __DECL_SIMD_sinf128 = "";
pub const __DECL_SIMD_sinf32x = "";
pub const __DECL_SIMD_sinf64x = "";
pub const __DECL_SIMD_sinf128x = "";
pub const __DECL_SIMD_sincos = "";
pub const __DECL_SIMD_sincosf = "";
pub const __DECL_SIMD_sincosl = "";
pub const __DECL_SIMD_sincosf16 = "";
pub const __DECL_SIMD_sincosf32 = "";
pub const __DECL_SIMD_sincosf64 = "";
pub const __DECL_SIMD_sincosf128 = "";
pub const __DECL_SIMD_sincosf32x = "";
pub const __DECL_SIMD_sincosf64x = "";
pub const __DECL_SIMD_sincosf128x = "";
pub const __DECL_SIMD_log = "";
pub const __DECL_SIMD_logf = "";
pub const __DECL_SIMD_logl = "";
pub const __DECL_SIMD_logf16 = "";
pub const __DECL_SIMD_logf32 = "";
pub const __DECL_SIMD_logf64 = "";
pub const __DECL_SIMD_logf128 = "";
pub const __DECL_SIMD_logf32x = "";
pub const __DECL_SIMD_logf64x = "";
pub const __DECL_SIMD_logf128x = "";
pub const __DECL_SIMD_exp = "";
pub const __DECL_SIMD_expf = "";
pub const __DECL_SIMD_expl = "";
pub const __DECL_SIMD_expf16 = "";
pub const __DECL_SIMD_expf32 = "";
pub const __DECL_SIMD_expf64 = "";
pub const __DECL_SIMD_expf128 = "";
pub const __DECL_SIMD_expf32x = "";
pub const __DECL_SIMD_expf64x = "";
pub const __DECL_SIMD_expf128x = "";
pub const __DECL_SIMD_pow = "";
pub const __DECL_SIMD_powf = "";
pub const __DECL_SIMD_powl = "";
pub const __DECL_SIMD_powf16 = "";
pub const __DECL_SIMD_powf32 = "";
pub const __DECL_SIMD_powf64 = "";
pub const __DECL_SIMD_powf128 = "";
pub const __DECL_SIMD_powf32x = "";
pub const __DECL_SIMD_powf64x = "";
pub const __DECL_SIMD_powf128x = "";
pub const __DECL_SIMD_powr = "";
pub const __DECL_SIMD_powrf = "";
pub const __DECL_SIMD_powrl = "";
pub const __DECL_SIMD_powrf16 = "";
pub const __DECL_SIMD_powrf32 = "";
pub const __DECL_SIMD_powrf64 = "";
pub const __DECL_SIMD_powrf128 = "";
pub const __DECL_SIMD_powrf32x = "";
pub const __DECL_SIMD_powrf64x = "";
pub const __DECL_SIMD_powrf128x = "";
pub const __DECL_SIMD_acos = "";
pub const __DECL_SIMD_acosf = "";
pub const __DECL_SIMD_acosl = "";
pub const __DECL_SIMD_acosf16 = "";
pub const __DECL_SIMD_acosf32 = "";
pub const __DECL_SIMD_acosf64 = "";
pub const __DECL_SIMD_acosf128 = "";
pub const __DECL_SIMD_acosf32x = "";
pub const __DECL_SIMD_acosf64x = "";
pub const __DECL_SIMD_acosf128x = "";
pub const __DECL_SIMD_atan = "";
pub const __DECL_SIMD_atanf = "";
pub const __DECL_SIMD_atanl = "";
pub const __DECL_SIMD_atanf16 = "";
pub const __DECL_SIMD_atanf32 = "";
pub const __DECL_SIMD_atanf64 = "";
pub const __DECL_SIMD_atanf128 = "";
pub const __DECL_SIMD_atanf32x = "";
pub const __DECL_SIMD_atanf64x = "";
pub const __DECL_SIMD_atanf128x = "";
pub const __DECL_SIMD_asin = "";
pub const __DECL_SIMD_asinf = "";
pub const __DECL_SIMD_asinl = "";
pub const __DECL_SIMD_asinf16 = "";
pub const __DECL_SIMD_asinf32 = "";
pub const __DECL_SIMD_asinf64 = "";
pub const __DECL_SIMD_asinf128 = "";
pub const __DECL_SIMD_asinf32x = "";
pub const __DECL_SIMD_asinf64x = "";
pub const __DECL_SIMD_asinf128x = "";
pub const __DECL_SIMD_hypot = "";
pub const __DECL_SIMD_hypotf = "";
pub const __DECL_SIMD_hypotl = "";
pub const __DECL_SIMD_hypotf16 = "";
pub const __DECL_SIMD_hypotf32 = "";
pub const __DECL_SIMD_hypotf64 = "";
pub const __DECL_SIMD_hypotf128 = "";
pub const __DECL_SIMD_hypotf32x = "";
pub const __DECL_SIMD_hypotf64x = "";
pub const __DECL_SIMD_hypotf128x = "";
pub const __DECL_SIMD_exp2 = "";
pub const __DECL_SIMD_exp2f = "";
pub const __DECL_SIMD_exp2l = "";
pub const __DECL_SIMD_exp2f16 = "";
pub const __DECL_SIMD_exp2f32 = "";
pub const __DECL_SIMD_exp2f64 = "";
pub const __DECL_SIMD_exp2f128 = "";
pub const __DECL_SIMD_exp2f32x = "";
pub const __DECL_SIMD_exp2f64x = "";
pub const __DECL_SIMD_exp2f128x = "";
pub const __DECL_SIMD_exp10 = "";
pub const __DECL_SIMD_exp10f = "";
pub const __DECL_SIMD_exp10l = "";
pub const __DECL_SIMD_exp10f16 = "";
pub const __DECL_SIMD_exp10f32 = "";
pub const __DECL_SIMD_exp10f64 = "";
pub const __DECL_SIMD_exp10f128 = "";
pub const __DECL_SIMD_exp10f32x = "";
pub const __DECL_SIMD_exp10f64x = "";
pub const __DECL_SIMD_exp10f128x = "";
pub const __DECL_SIMD_cosh = "";
pub const __DECL_SIMD_coshf = "";
pub const __DECL_SIMD_coshl = "";
pub const __DECL_SIMD_coshf16 = "";
pub const __DECL_SIMD_coshf32 = "";
pub const __DECL_SIMD_coshf64 = "";
pub const __DECL_SIMD_coshf128 = "";
pub const __DECL_SIMD_coshf32x = "";
pub const __DECL_SIMD_coshf64x = "";
pub const __DECL_SIMD_coshf128x = "";
pub const __DECL_SIMD_expm1 = "";
pub const __DECL_SIMD_expm1f = "";
pub const __DECL_SIMD_expm1l = "";
pub const __DECL_SIMD_expm1f16 = "";
pub const __DECL_SIMD_expm1f32 = "";
pub const __DECL_SIMD_expm1f64 = "";
pub const __DECL_SIMD_expm1f128 = "";
pub const __DECL_SIMD_expm1f32x = "";
pub const __DECL_SIMD_expm1f64x = "";
pub const __DECL_SIMD_expm1f128x = "";
pub const __DECL_SIMD_exp2m1 = "";
pub const __DECL_SIMD_exp2m1f = "";
pub const __DECL_SIMD_exp2m1l = "";
pub const __DECL_SIMD_exp2m1f16 = "";
pub const __DECL_SIMD_exp2m1f32 = "";
pub const __DECL_SIMD_exp2m1f64 = "";
pub const __DECL_SIMD_exp2m1f128 = "";
pub const __DECL_SIMD_exp2m1f32x = "";
pub const __DECL_SIMD_exp2m1f64x = "";
pub const __DECL_SIMD_exp2m1f128x = "";
pub const __DECL_SIMD_exp10m1 = "";
pub const __DECL_SIMD_exp10m1f = "";
pub const __DECL_SIMD_exp10m1l = "";
pub const __DECL_SIMD_exp10m1f16 = "";
pub const __DECL_SIMD_exp10m1f32 = "";
pub const __DECL_SIMD_exp10m1f64 = "";
pub const __DECL_SIMD_exp10m1f128 = "";
pub const __DECL_SIMD_exp10m1f32x = "";
pub const __DECL_SIMD_exp10m1f64x = "";
pub const __DECL_SIMD_exp10m1f128x = "";
pub const __DECL_SIMD_sinh = "";
pub const __DECL_SIMD_sinhf = "";
pub const __DECL_SIMD_sinhl = "";
pub const __DECL_SIMD_sinhf16 = "";
pub const __DECL_SIMD_sinhf32 = "";
pub const __DECL_SIMD_sinhf64 = "";
pub const __DECL_SIMD_sinhf128 = "";
pub const __DECL_SIMD_sinhf32x = "";
pub const __DECL_SIMD_sinhf64x = "";
pub const __DECL_SIMD_sinhf128x = "";
pub const __DECL_SIMD_cbrt = "";
pub const __DECL_SIMD_cbrtf = "";
pub const __DECL_SIMD_cbrtl = "";
pub const __DECL_SIMD_cbrtf16 = "";
pub const __DECL_SIMD_cbrtf32 = "";
pub const __DECL_SIMD_cbrtf64 = "";
pub const __DECL_SIMD_cbrtf128 = "";
pub const __DECL_SIMD_cbrtf32x = "";
pub const __DECL_SIMD_cbrtf64x = "";
pub const __DECL_SIMD_cbrtf128x = "";
pub const __DECL_SIMD_atan2 = "";
pub const __DECL_SIMD_atan2f = "";
pub const __DECL_SIMD_atan2l = "";
pub const __DECL_SIMD_atan2f16 = "";
pub const __DECL_SIMD_atan2f32 = "";
pub const __DECL_SIMD_atan2f64 = "";
pub const __DECL_SIMD_atan2f128 = "";
pub const __DECL_SIMD_atan2f32x = "";
pub const __DECL_SIMD_atan2f64x = "";
pub const __DECL_SIMD_atan2f128x = "";
pub const __DECL_SIMD_rsqrt = "";
pub const __DECL_SIMD_rsqrtf = "";
pub const __DECL_SIMD_rsqrtl = "";
pub const __DECL_SIMD_rsqrtf16 = "";
pub const __DECL_SIMD_rsqrtf32 = "";
pub const __DECL_SIMD_rsqrtf64 = "";
pub const __DECL_SIMD_rsqrtf128 = "";
pub const __DECL_SIMD_rsqrtf32x = "";
pub const __DECL_SIMD_rsqrtf64x = "";
pub const __DECL_SIMD_rsqrtf128x = "";
pub const __DECL_SIMD_log10 = "";
pub const __DECL_SIMD_log10f = "";
pub const __DECL_SIMD_log10l = "";
pub const __DECL_SIMD_log10f16 = "";
pub const __DECL_SIMD_log10f32 = "";
pub const __DECL_SIMD_log10f64 = "";
pub const __DECL_SIMD_log10f128 = "";
pub const __DECL_SIMD_log10f32x = "";
pub const __DECL_SIMD_log10f64x = "";
pub const __DECL_SIMD_log10f128x = "";
pub const __DECL_SIMD_log10p1 = "";
pub const __DECL_SIMD_log10p1f = "";
pub const __DECL_SIMD_log10p1l = "";
pub const __DECL_SIMD_log10p1f16 = "";
pub const __DECL_SIMD_log10p1f32 = "";
pub const __DECL_SIMD_log10p1f64 = "";
pub const __DECL_SIMD_log10p1f128 = "";
pub const __DECL_SIMD_log10p1f32x = "";
pub const __DECL_SIMD_log10p1f64x = "";
pub const __DECL_SIMD_log10p1f128x = "";
pub const __DECL_SIMD_log2 = "";
pub const __DECL_SIMD_log2f = "";
pub const __DECL_SIMD_log2l = "";
pub const __DECL_SIMD_log2f16 = "";
pub const __DECL_SIMD_log2f32 = "";
pub const __DECL_SIMD_log2f64 = "";
pub const __DECL_SIMD_log2f128 = "";
pub const __DECL_SIMD_log2f32x = "";
pub const __DECL_SIMD_log2f64x = "";
pub const __DECL_SIMD_log2f128x = "";
pub const __DECL_SIMD_log2p1 = "";
pub const __DECL_SIMD_log2p1f = "";
pub const __DECL_SIMD_log2p1l = "";
pub const __DECL_SIMD_log2p1f16 = "";
pub const __DECL_SIMD_log2p1f32 = "";
pub const __DECL_SIMD_log2p1f64 = "";
pub const __DECL_SIMD_log2p1f128 = "";
pub const __DECL_SIMD_log2p1f32x = "";
pub const __DECL_SIMD_log2p1f64x = "";
pub const __DECL_SIMD_log2p1f128x = "";
pub const __DECL_SIMD_log1p = "";
pub const __DECL_SIMD_log1pf = "";
pub const __DECL_SIMD_log1pl = "";
pub const __DECL_SIMD_log1pf16 = "";
pub const __DECL_SIMD_log1pf32 = "";
pub const __DECL_SIMD_log1pf64 = "";
pub const __DECL_SIMD_log1pf128 = "";
pub const __DECL_SIMD_log1pf32x = "";
pub const __DECL_SIMD_log1pf64x = "";
pub const __DECL_SIMD_log1pf128x = "";
pub const __DECL_SIMD_logp1 = "";
pub const __DECL_SIMD_logp1f = "";
pub const __DECL_SIMD_logp1l = "";
pub const __DECL_SIMD_logp1f16 = "";
pub const __DECL_SIMD_logp1f32 = "";
pub const __DECL_SIMD_logp1f64 = "";
pub const __DECL_SIMD_logp1f128 = "";
pub const __DECL_SIMD_logp1f32x = "";
pub const __DECL_SIMD_logp1f64x = "";
pub const __DECL_SIMD_logp1f128x = "";
pub const __DECL_SIMD_atanh = "";
pub const __DECL_SIMD_atanhf = "";
pub const __DECL_SIMD_atanhl = "";
pub const __DECL_SIMD_atanhf16 = "";
pub const __DECL_SIMD_atanhf32 = "";
pub const __DECL_SIMD_atanhf64 = "";
pub const __DECL_SIMD_atanhf128 = "";
pub const __DECL_SIMD_atanhf32x = "";
pub const __DECL_SIMD_atanhf64x = "";
pub const __DECL_SIMD_atanhf128x = "";
pub const __DECL_SIMD_acosh = "";
pub const __DECL_SIMD_acoshf = "";
pub const __DECL_SIMD_acoshl = "";
pub const __DECL_SIMD_acoshf16 = "";
pub const __DECL_SIMD_acoshf32 = "";
pub const __DECL_SIMD_acoshf64 = "";
pub const __DECL_SIMD_acoshf128 = "";
pub const __DECL_SIMD_acoshf32x = "";
pub const __DECL_SIMD_acoshf64x = "";
pub const __DECL_SIMD_acoshf128x = "";
pub const __DECL_SIMD_erf = "";
pub const __DECL_SIMD_erff = "";
pub const __DECL_SIMD_erfl = "";
pub const __DECL_SIMD_erff16 = "";
pub const __DECL_SIMD_erff32 = "";
pub const __DECL_SIMD_erff64 = "";
pub const __DECL_SIMD_erff128 = "";
pub const __DECL_SIMD_erff32x = "";
pub const __DECL_SIMD_erff64x = "";
pub const __DECL_SIMD_erff128x = "";
pub const __DECL_SIMD_tanh = "";
pub const __DECL_SIMD_tanhf = "";
pub const __DECL_SIMD_tanhl = "";
pub const __DECL_SIMD_tanhf16 = "";
pub const __DECL_SIMD_tanhf32 = "";
pub const __DECL_SIMD_tanhf64 = "";
pub const __DECL_SIMD_tanhf128 = "";
pub const __DECL_SIMD_tanhf32x = "";
pub const __DECL_SIMD_tanhf64x = "";
pub const __DECL_SIMD_tanhf128x = "";
pub const __DECL_SIMD_asinh = "";
pub const __DECL_SIMD_asinhf = "";
pub const __DECL_SIMD_asinhl = "";
pub const __DECL_SIMD_asinhf16 = "";
pub const __DECL_SIMD_asinhf32 = "";
pub const __DECL_SIMD_asinhf64 = "";
pub const __DECL_SIMD_asinhf128 = "";
pub const __DECL_SIMD_asinhf32x = "";
pub const __DECL_SIMD_asinhf64x = "";
pub const __DECL_SIMD_asinhf128x = "";
pub const __DECL_SIMD_erfc = "";
pub const __DECL_SIMD_erfcf = "";
pub const __DECL_SIMD_erfcl = "";
pub const __DECL_SIMD_erfcf16 = "";
pub const __DECL_SIMD_erfcf32 = "";
pub const __DECL_SIMD_erfcf64 = "";
pub const __DECL_SIMD_erfcf128 = "";
pub const __DECL_SIMD_erfcf32x = "";
pub const __DECL_SIMD_erfcf64x = "";
pub const __DECL_SIMD_erfcf128x = "";
pub const __DECL_SIMD_tan = "";
pub const __DECL_SIMD_tanf = "";
pub const __DECL_SIMD_tanl = "";
pub const __DECL_SIMD_tanf16 = "";
pub const __DECL_SIMD_tanf32 = "";
pub const __DECL_SIMD_tanf64 = "";
pub const __DECL_SIMD_tanf128 = "";
pub const __DECL_SIMD_tanf32x = "";
pub const __DECL_SIMD_tanf64x = "";
pub const __DECL_SIMD_tanf128x = "";
pub const __DECL_SIMD_sinpi = "";
pub const __DECL_SIMD_sinpif = "";
pub const __DECL_SIMD_sinpil = "";
pub const __DECL_SIMD_sinpif16 = "";
pub const __DECL_SIMD_sinpif32 = "";
pub const __DECL_SIMD_sinpif64 = "";
pub const __DECL_SIMD_sinpif128 = "";
pub const __DECL_SIMD_sinpif32x = "";
pub const __DECL_SIMD_sinpif64x = "";
pub const __DECL_SIMD_sinpif128x = "";
pub const __DECL_SIMD_cospi = "";
pub const __DECL_SIMD_cospif = "";
pub const __DECL_SIMD_cospil = "";
pub const __DECL_SIMD_cospif16 = "";
pub const __DECL_SIMD_cospif32 = "";
pub const __DECL_SIMD_cospif64 = "";
pub const __DECL_SIMD_cospif128 = "";
pub const __DECL_SIMD_cospif32x = "";
pub const __DECL_SIMD_cospif64x = "";
pub const __DECL_SIMD_cospif128x = "";
pub const __DECL_SIMD_tanpi = "";
pub const __DECL_SIMD_tanpif = "";
pub const __DECL_SIMD_tanpil = "";
pub const __DECL_SIMD_tanpif16 = "";
pub const __DECL_SIMD_tanpif32 = "";
pub const __DECL_SIMD_tanpif64 = "";
pub const __DECL_SIMD_tanpif128 = "";
pub const __DECL_SIMD_tanpif32x = "";
pub const __DECL_SIMD_tanpif64x = "";
pub const __DECL_SIMD_tanpif128x = "";
pub const __DECL_SIMD_acospi = "";
pub const __DECL_SIMD_acospif = "";
pub const __DECL_SIMD_acospil = "";
pub const __DECL_SIMD_acospif16 = "";
pub const __DECL_SIMD_acospif32 = "";
pub const __DECL_SIMD_acospif64 = "";
pub const __DECL_SIMD_acospif128 = "";
pub const __DECL_SIMD_acospif32x = "";
pub const __DECL_SIMD_acospif64x = "";
pub const __DECL_SIMD_acospif128x = "";
pub const __DECL_SIMD_asinpi = "";
pub const __DECL_SIMD_asinpif = "";
pub const __DECL_SIMD_asinpil = "";
pub const __DECL_SIMD_asinpif16 = "";
pub const __DECL_SIMD_asinpif32 = "";
pub const __DECL_SIMD_asinpif64 = "";
pub const __DECL_SIMD_asinpif128 = "";
pub const __DECL_SIMD_asinpif32x = "";
pub const __DECL_SIMD_asinpif64x = "";
pub const __DECL_SIMD_asinpif128x = "";
pub const __DECL_SIMD_atanpi = "";
pub const __DECL_SIMD_atanpif = "";
pub const __DECL_SIMD_atanpil = "";
pub const __DECL_SIMD_atanpif16 = "";
pub const __DECL_SIMD_atanpif32 = "";
pub const __DECL_SIMD_atanpif64 = "";
pub const __DECL_SIMD_atanpif128 = "";
pub const __DECL_SIMD_atanpif32x = "";
pub const __DECL_SIMD_atanpif64x = "";
pub const __DECL_SIMD_atanpif128x = "";
pub const __DECL_SIMD_atan2pi = "";
pub const __DECL_SIMD_atan2pif = "";
pub const __DECL_SIMD_atan2pil = "";
pub const __DECL_SIMD_atan2pif16 = "";
pub const __DECL_SIMD_atan2pif32 = "";
pub const __DECL_SIMD_atan2pif64 = "";
pub const __DECL_SIMD_atan2pif128 = "";
pub const __DECL_SIMD_atan2pif32x = "";
pub const __DECL_SIMD_atan2pif64x = "";
pub const __DECL_SIMD_atan2pif128x = "";
pub const _BITS_FLOATN_H = "";
pub const __HAVE_FLOAT128 = @as(c_int, 1);
pub const __HAVE_DISTINCT_FLOAT128 = @as(c_int, 1);
pub const __HAVE_FLOAT64X = @as(c_int, 1);
pub const __HAVE_FLOAT64X_LONG_DOUBLE = @as(c_int, 1);
pub const __f128 = @compileError("unable to translate macro: undefined identifier `f128`");
// /usr/include/bits/floatn.h:72:12
pub const __CFLOAT128 = @compileError("unable to translate: invalid numeric type");
// /usr/include/bits/floatn.h:86:12
pub const _BITS_FLOATN_COMMON_H = "";
pub const __HAVE_FLOAT16 = @as(c_int, 0);
pub const __HAVE_FLOAT32 = @as(c_int, 1);
pub const __HAVE_FLOAT64 = @as(c_int, 1);
pub const __HAVE_FLOAT32X = @as(c_int, 1);
pub const __HAVE_FLOAT128X = @as(c_int, 0);
pub const __HAVE_DISTINCT_FLOAT16 = __HAVE_FLOAT16;
pub const __HAVE_DISTINCT_FLOAT32 = @as(c_int, 0);
pub const __HAVE_DISTINCT_FLOAT64 = @as(c_int, 0);
pub const __HAVE_DISTINCT_FLOAT32X = @as(c_int, 0);
pub const __HAVE_DISTINCT_FLOAT64X = @as(c_int, 0);
pub const __HAVE_DISTINCT_FLOAT128X = __HAVE_FLOAT128X;
pub const __HAVE_FLOAT128_UNLIKE_LDBL = (__HAVE_DISTINCT_FLOAT128 != 0) and (__LDBL_MANT_DIG__ != @as(c_int, 113));
pub const __HAVE_FLOATN_NOT_TYPEDEF = @as(c_int, 1);
pub const __f32 = @compileError("unable to translate macro: undefined identifier `f32`");
// /usr/include/bits/floatn-common.h:93:12
pub const __f64 = @compileError("unable to translate macro: undefined identifier `f64`");
// /usr/include/bits/floatn-common.h:105:12
pub const __f32x = @compileError("unable to translate macro: undefined identifier `f32x`");
// /usr/include/bits/floatn-common.h:113:12
pub const __f64x = @compileError("unable to translate macro: undefined identifier `f64x`");
// /usr/include/bits/floatn-common.h:125:12
pub const __CFLOAT32 = @compileError("unable to translate: invalid numeric type");
// /usr/include/bits/floatn-common.h:151:12
pub const __CFLOAT64 = @compileError("unable to translate: invalid numeric type");
// /usr/include/bits/floatn-common.h:163:12
pub const __CFLOAT32X = @compileError("unable to translate: invalid numeric type");
// /usr/include/bits/floatn-common.h:171:12
pub const __CFLOAT64X = @compileError("unable to translate: invalid numeric type");
// /usr/include/bits/floatn-common.h:183:12
pub const __STDC_VERSION_MATH_H__ = @as(c_long, 202311);
pub const HUGE_VAL = @compileError("unable to translate macro: undefined identifier `__builtin_huge_val`");
// /usr/include/math.h:49:10
pub const HUGE_VALF = __builtin.huge_valf();
pub const HUGE_VALL = @compileError("unable to translate macro: undefined identifier `__builtin_huge_vall`");
// /usr/include/math.h:61:11
pub const HUGE_VAL_F32 = @compileError("unable to translate macro: undefined identifier `__builtin_huge_valf32`");
// /usr/include/math.h:71:10
pub const HUGE_VAL_F64 = @compileError("unable to translate macro: undefined identifier `__builtin_huge_valf64`");
// /usr/include/math.h:74:10
pub const HUGE_VAL_F128 = @compileError("unable to translate macro: undefined identifier `__builtin_huge_valf128`");
// /usr/include/math.h:77:10
pub const HUGE_VAL_F32X = @compileError("unable to translate macro: undefined identifier `__builtin_huge_valf32x`");
// /usr/include/math.h:80:10
pub const HUGE_VAL_F64X = @compileError("unable to translate macro: undefined identifier `__builtin_huge_valf64x`");
// /usr/include/math.h:83:10
pub const INFINITY = __builtin.inff();
pub const NAN = __builtin.nanf("");
pub const SNANF = @compileError("unable to translate macro: undefined identifier `__builtin_nansf`");
// /usr/include/math.h:115:11
pub const SNAN = @compileError("unable to translate macro: undefined identifier `__builtin_nans`");
// /usr/include/math.h:116:11
pub const SNANL = @compileError("unable to translate macro: undefined identifier `__builtin_nansl`");
// /usr/include/math.h:117:11
pub const SNANF32 = @compileError("unable to translate macro: undefined identifier `__builtin_nansf32`");
// /usr/include/math.h:128:10
pub const SNANF64 = @compileError("unable to translate macro: undefined identifier `__builtin_nansf64`");
// /usr/include/math.h:133:10
pub const SNANF128 = @compileError("unable to translate macro: undefined identifier `__builtin_nansf128`");
// /usr/include/math.h:138:10
pub const SNANF32X = @compileError("unable to translate macro: undefined identifier `__builtin_nansf32x`");
// /usr/include/math.h:143:10
pub const SNANF64X = @compileError("unable to translate macro: undefined identifier `__builtin_nansf64x`");
// /usr/include/math.h:148:10
pub const __GLIBC_FLT_EVAL_METHOD = __FLT_EVAL_METHOD__;
pub const __FP_LOGB0_IS_MIN = @as(c_int, 1);
pub const __FP_LOGBNAN_IS_MIN = @as(c_int, 1);
pub const FP_ILOGB0 = -__helpers.promoteIntLiteral(c_int, 2147483647, .decimal) - @as(c_int, 1);
pub const FP_ILOGBNAN = -__helpers.promoteIntLiteral(c_int, 2147483647, .decimal) - @as(c_int, 1);
pub const __FP_LONG_MAX = __helpers.promoteIntLiteral(c_long, 0x7fffffffffffffff, .hex);
pub const FP_LLOGB0 = -__FP_LONG_MAX - @as(c_int, 1);
pub const FP_LLOGBNAN = -__FP_LONG_MAX - @as(c_int, 1);
pub const __SIMD_DECL = @compileError("unable to translate macro: undefined identifier `__DECL_SIMD_`");
// /usr/include/bits/mathcalls-macros.h:19:9
pub const __MATHCALL_VEC = @compileError("unable to translate macro: undefined identifier `__MATH_PRECNAME`");
// /usr/include/bits/mathcalls-macros.h:21:9
pub const __MATHDECL_VEC = @compileError("unable to translate macro: undefined identifier `__MATH_PRECNAME`");
// /usr/include/bits/mathcalls-macros.h:25:9
pub const __MATHCALLX = @compileError("unable to translate macro: undefined identifier `_Mdouble_`");
// /usr/include/bits/mathcalls-macros.h:34:9
pub const __MATHDECLX = @compileError("unable to translate macro: undefined identifier `__MATHDECL_1`");
// /usr/include/bits/mathcalls-macros.h:36:9
pub const __MATHREDIR = @compileError("unable to translate macro: undefined identifier `__MATH_PRECNAME`");
// /usr/include/bits/mathcalls-macros.h:47:9
pub const __MATH_DECLARE_LDOUBLE = @as(c_int, 1);
pub const __MATH_TG_F32 = @compileError("unable to translate macro: undefined identifier `f`");
// /usr/include/math.h:1021:12
pub const __MATH_TG_F64X = @compileError("unable to translate macro: undefined identifier `l`");
// /usr/include/math.h:1027:13
pub const __MATH_TG = @compileError("unable to translate macro: undefined identifier `f`");
// /usr/include/math.h:1034:11
pub const fpclassify = @compileError("unable to translate macro: undefined identifier `__builtin_fpclassify`");
// /usr/include/math.h:1104:11
pub inline fn signbit(x: anytype) @TypeOf(__builtin.signbit(x)) {
    _ = &x;
    return __builtin.signbit(x);
}
pub const isfinite = @compileError("unable to translate macro: undefined identifier `__builtin_isfinite`");
// /usr/include/math.h:1131:11
pub const isnormal = @compileError("unable to translate macro: undefined identifier `__builtin_isnormal`");
// /usr/include/math.h:1139:11
pub const MATH_ERRNO = @as(c_int, 1);
pub const MATH_ERREXCEPT = @as(c_int, 2);
pub const math_errhandling = MATH_ERRNO | MATH_ERREXCEPT;
pub const __iscanonicalf = @compileError("unable to translate C expr: unexpected token '__typeof'");
// /usr/include/bits/iscanonical.h:25:9
pub const __iscanonical = @compileError("unable to translate C expr: unexpected token '__typeof'");
// /usr/include/bits/iscanonical.h:26:9
pub const __iscanonicalf128 = @compileError("unable to translate C expr: unexpected token '__typeof'");
// /usr/include/bits/iscanonical.h:28:10
pub inline fn iscanonical(x: anytype) @TypeOf(__MATH_TG(x, __iscanonical, x)) {
    _ = &x;
    return __MATH_TG(x, __iscanonical, x);
}
pub inline fn issignaling(x: anytype) @TypeOf(__MATH_TG(x, __issignaling, x)) {
    _ = &x;
    return __MATH_TG(x, __issignaling, x);
}
pub inline fn issubnormal(x: anytype) @TypeOf(fpclassify(x) == FP_SUBNORMAL) {
    _ = &x;
    return fpclassify(x) == FP_SUBNORMAL;
}
pub const iszero = @compileError("unable to translate C expr: unexpected token '__typeof'");
// /usr/include/math.h:1232:12
pub const MAXFLOAT = @as(f32, 3.40282347e+38);
pub const M_E = @as(f64, 2.7182818284590452354);
pub const M_LOG2E = @as(f64, 1.4426950408889634074);
pub const M_LOG10E = @as(f64, 0.43429448190325182765);
pub const M_LN2 = @as(f64, 0.69314718055994530942);
pub const M_LN10 = @as(f64, 2.30258509299404568402);
pub const M_PI = @as(f64, 3.14159265358979323846);
pub const M_PI_2 = @as(f64, 1.57079632679489661923);
pub const M_PI_4 = @as(f64, 0.78539816339744830962);
pub const M_1_PI = @as(f64, 0.31830988618379067154);
pub const M_2_PI = @as(f64, 0.63661977236758134308);
pub const M_2_SQRTPI = @as(f64, 1.12837916709551257390);
pub const M_SQRT2 = @as(f64, 1.41421356237309504880);
pub const M_SQRT1_2 = @as(f64, 0.70710678118654752440);
pub const M_Ef = @as(f32, 2.7182818284590452354);
pub const M_LOG2Ef = @as(f32, 1.4426950408889634074);
pub const M_LOG10Ef = @as(f32, 0.43429448190325182765);
pub const M_LN2f = @as(f32, 0.69314718055994530942);
pub const M_LN10f = @as(f32, 2.30258509299404568402);
pub const M_PIf = @as(f32, 3.14159265358979323846);
pub const M_PI_2f = @as(f32, 1.57079632679489661923);
pub const M_PI_4f = @as(f32, 0.78539816339744830962);
pub const M_1_PIf = @as(f32, 0.31830988618379067154);
pub const M_2_PIf = @as(f32, 0.63661977236758134308);
pub const M_2_SQRTPIf = @as(f32, 1.12837916709551257390);
pub const M_SQRT2f = @as(f32, 1.41421356237309504880);
pub const M_SQRT1_2f = @as(f32, 0.70710678118654752440);
pub const M_El = @as(c_longdouble, 2.718281828459045235360287471352662498);
pub const M_LOG2El = @as(c_longdouble, 1.442695040888963407359924681001892137);
pub const M_LOG10El = @as(c_longdouble, 0.434294481903251827651128918916605082);
pub const M_LN2l = @as(c_longdouble, 0.693147180559945309417232121458176568);
pub const M_LN10l = @as(c_longdouble, 2.302585092994045684017991454684364208);
pub const M_PIl = @as(c_longdouble, 3.141592653589793238462643383279502884);
pub const M_PI_2l = @as(c_longdouble, 1.570796326794896619231321691639751442);
pub const M_PI_4l = @as(c_longdouble, 0.785398163397448309615660845819875721);
pub const M_1_PIl = @as(c_longdouble, 0.318309886183790671537767526745028724);
pub const M_2_PIl = @as(c_longdouble, 0.636619772367581343075535053490057448);
pub const M_2_SQRTPIl = @as(c_longdouble, 1.128379167095512573896158903121545172);
pub const M_SQRT2l = @as(c_longdouble, 1.414213562373095048801688724209698079);
pub const M_SQRT1_2l = @as(c_longdouble, 0.707106781186547524400844362104849039);
pub const M_Ef32 = __f32(@as(f64, 2.718281828459045235360287471352662498));
pub const M_LOG2Ef32 = __f32(@as(f64, 1.442695040888963407359924681001892137));
pub const M_LOG10Ef32 = __f32(@as(f64, 0.434294481903251827651128918916605082));
pub const M_LN2f32 = __f32(@as(f64, 0.693147180559945309417232121458176568));
pub const M_LN10f32 = __f32(@as(f64, 2.302585092994045684017991454684364208));
pub const M_PIf32 = __f32(@as(f64, 3.141592653589793238462643383279502884));
pub const M_PI_2f32 = __f32(@as(f64, 1.570796326794896619231321691639751442));
pub const M_PI_4f32 = __f32(@as(f64, 0.785398163397448309615660845819875721));
pub const M_1_PIf32 = __f32(@as(f64, 0.318309886183790671537767526745028724));
pub const M_2_PIf32 = __f32(@as(f64, 0.636619772367581343075535053490057448));
pub const M_2_SQRTPIf32 = __f32(@as(f64, 1.128379167095512573896158903121545172));
pub const M_SQRT2f32 = __f32(@as(f64, 1.414213562373095048801688724209698079));
pub const M_SQRT1_2f32 = __f32(@as(f64, 0.707106781186547524400844362104849039));
pub const M_Ef64 = __f64(@as(f64, 2.718281828459045235360287471352662498));
pub const M_LOG2Ef64 = __f64(@as(f64, 1.442695040888963407359924681001892137));
pub const M_LOG10Ef64 = __f64(@as(f64, 0.434294481903251827651128918916605082));
pub const M_LN2f64 = __f64(@as(f64, 0.693147180559945309417232121458176568));
pub const M_LN10f64 = __f64(@as(f64, 2.302585092994045684017991454684364208));
pub const M_PIf64 = __f64(@as(f64, 3.141592653589793238462643383279502884));
pub const M_PI_2f64 = __f64(@as(f64, 1.570796326794896619231321691639751442));
pub const M_PI_4f64 = __f64(@as(f64, 0.785398163397448309615660845819875721));
pub const M_1_PIf64 = __f64(@as(f64, 0.318309886183790671537767526745028724));
pub const M_2_PIf64 = __f64(@as(f64, 0.636619772367581343075535053490057448));
pub const M_2_SQRTPIf64 = __f64(@as(f64, 1.128379167095512573896158903121545172));
pub const M_SQRT2f64 = __f64(@as(f64, 1.414213562373095048801688724209698079));
pub const M_SQRT1_2f64 = __f64(@as(f64, 0.707106781186547524400844362104849039));
pub const M_Ef128 = __f128(@as(f64, 2.718281828459045235360287471352662498));
pub const M_LOG2Ef128 = __f128(@as(f64, 1.442695040888963407359924681001892137));
pub const M_LOG10Ef128 = __f128(@as(f64, 0.434294481903251827651128918916605082));
pub const M_LN2f128 = __f128(@as(f64, 0.693147180559945309417232121458176568));
pub const M_LN10f128 = __f128(@as(f64, 2.302585092994045684017991454684364208));
pub const M_PIf128 = __f128(@as(f64, 3.141592653589793238462643383279502884));
pub const M_PI_2f128 = __f128(@as(f64, 1.570796326794896619231321691639751442));
pub const M_PI_4f128 = __f128(@as(f64, 0.785398163397448309615660845819875721));
pub const M_1_PIf128 = __f128(@as(f64, 0.318309886183790671537767526745028724));
pub const M_2_PIf128 = __f128(@as(f64, 0.636619772367581343075535053490057448));
pub const M_2_SQRTPIf128 = __f128(@as(f64, 1.128379167095512573896158903121545172));
pub const M_SQRT2f128 = __f128(@as(f64, 1.414213562373095048801688724209698079));
pub const M_SQRT1_2f128 = __f128(@as(f64, 0.707106781186547524400844362104849039));
pub const M_Ef32x = __f32x(@as(f64, 2.718281828459045235360287471352662498));
pub const M_LOG2Ef32x = __f32x(@as(f64, 1.442695040888963407359924681001892137));
pub const M_LOG10Ef32x = __f32x(@as(f64, 0.434294481903251827651128918916605082));
pub const M_LN2f32x = __f32x(@as(f64, 0.693147180559945309417232121458176568));
pub const M_LN10f32x = __f32x(@as(f64, 2.302585092994045684017991454684364208));
pub const M_PIf32x = __f32x(@as(f64, 3.141592653589793238462643383279502884));
pub const M_PI_2f32x = __f32x(@as(f64, 1.570796326794896619231321691639751442));
pub const M_PI_4f32x = __f32x(@as(f64, 0.785398163397448309615660845819875721));
pub const M_1_PIf32x = __f32x(@as(f64, 0.318309886183790671537767526745028724));
pub const M_2_PIf32x = __f32x(@as(f64, 0.636619772367581343075535053490057448));
pub const M_2_SQRTPIf32x = __f32x(@as(f64, 1.128379167095512573896158903121545172));
pub const M_SQRT2f32x = __f32x(@as(f64, 1.414213562373095048801688724209698079));
pub const M_SQRT1_2f32x = __f32x(@as(f64, 0.707106781186547524400844362104849039));
pub const M_Ef64x = __f64x(@as(f64, 2.718281828459045235360287471352662498));
pub const M_LOG2Ef64x = __f64x(@as(f64, 1.442695040888963407359924681001892137));
pub const M_LOG10Ef64x = __f64x(@as(f64, 0.434294481903251827651128918916605082));
pub const M_LN2f64x = __f64x(@as(f64, 0.693147180559945309417232121458176568));
pub const M_LN10f64x = __f64x(@as(f64, 2.302585092994045684017991454684364208));
pub const M_PIf64x = __f64x(@as(f64, 3.141592653589793238462643383279502884));
pub const M_PI_2f64x = __f64x(@as(f64, 1.570796326794896619231321691639751442));
pub const M_PI_4f64x = __f64x(@as(f64, 0.785398163397448309615660845819875721));
pub const M_1_PIf64x = __f64x(@as(f64, 0.318309886183790671537767526745028724));
pub const M_2_PIf64x = __f64x(@as(f64, 0.636619772367581343075535053490057448));
pub const M_2_SQRTPIf64x = __f64x(@as(f64, 1.128379167095512573896158903121545172));
pub const M_SQRT2f64x = __f64x(@as(f64, 1.414213562373095048801688724209698079));
pub const M_SQRT1_2f64x = __f64x(@as(f64, 0.707106781186547524400844362104849039));
pub const isgreater = @compileError("unable to translate macro: undefined identifier `__builtin_isgreater`");
// /usr/include/math.h:1443:11
pub const isgreaterequal = @compileError("unable to translate macro: undefined identifier `__builtin_isgreaterequal`");
// /usr/include/math.h:1444:11
pub const isless = @compileError("unable to translate macro: undefined identifier `__builtin_isless`");
// /usr/include/math.h:1445:11
pub const islessequal = @compileError("unable to translate macro: undefined identifier `__builtin_islessequal`");
// /usr/include/math.h:1446:11
pub const islessgreater = @compileError("unable to translate macro: undefined identifier `__builtin_islessgreater`");
// /usr/include/math.h:1447:11
pub const isunordered = @compileError("unable to translate macro: undefined identifier `__builtin_isunordered`");
// /usr/include/math.h:1448:11
pub inline fn __MATH_EVAL_FMT2(x: anytype, y: anytype) @TypeOf((x + y) + @as(f32, 0.0)) {
    _ = &x;
    _ = &y;
    return (x + y) + @as(f32, 0.0);
}
pub inline fn iseqsig(x: anytype, y: anytype) @TypeOf(__MATH_TG(__MATH_EVAL_FMT2(x, y), __iseqsig, blk_1: {
    _ = &x;
    break :blk_1 y;
})) {
    _ = &x;
    _ = &y;
    return __MATH_TG(__MATH_EVAL_FMT2(x, y), __iseqsig, blk_1: {
        _ = &x;
        break :blk_1 y;
    });
}
pub const __STDC_VERSION_STDDEF_H__ = @as(c_long, 202311);
pub const NULL = __helpers.cast(?*anyopaque, @as(c_int, 0));
pub const offsetof = @compileError("unable to translate macro: undefined identifier `__builtin_offsetof`");
// /home/matt/.local/zig/lib/compiler/aro/include/stddef.h:18:9
pub const __CLANG_INTTYPES_H = "";
pub const _INTTYPES_H = @as(c_int, 1);
pub const __STDC_VERSION_INTTYPES_H__ = @as(c_long, 202311);
pub const ____gwchar_t_defined = @as(c_int, 1);
pub const __PRI64_PREFIX = "l";
pub const __PRIPTR_PREFIX = "l";
pub const PRId8 = "hhd";
pub const PRId16 = "hd";
pub const PRId32 = "d";
pub const PRId64 = __PRI64_PREFIX ++ "d";
pub const PRIdLEAST8 = "hhd";
pub const PRIdLEAST16 = "hd";
pub const PRIdLEAST32 = "d";
pub const PRIdLEAST64 = __PRI64_PREFIX ++ "d";
pub const PRIdFAST8 = "hhd";
pub const PRIdFAST16 = __PRIPTR_PREFIX ++ "d";
pub const PRIdFAST32 = __PRIPTR_PREFIX ++ "d";
pub const PRIdFAST64 = __PRI64_PREFIX ++ "d";
pub const PRIi8 = "hhi";
pub const PRIi16 = "hi";
pub const PRIi32 = "i";
pub const PRIi64 = __PRI64_PREFIX ++ "i";
pub const PRIiLEAST8 = "hhi";
pub const PRIiLEAST16 = "hi";
pub const PRIiLEAST32 = "i";
pub const PRIiLEAST64 = __PRI64_PREFIX ++ "i";
pub const PRIiFAST8 = "hhi";
pub const PRIiFAST16 = __PRIPTR_PREFIX ++ "i";
pub const PRIiFAST32 = __PRIPTR_PREFIX ++ "i";
pub const PRIiFAST64 = __PRI64_PREFIX ++ "i";
pub const PRIo8 = "hho";
pub const PRIo16 = "ho";
pub const PRIo32 = "o";
pub const PRIo64 = __PRI64_PREFIX ++ "o";
pub const PRIoLEAST8 = "hho";
pub const PRIoLEAST16 = "ho";
pub const PRIoLEAST32 = "o";
pub const PRIoLEAST64 = __PRI64_PREFIX ++ "o";
pub const PRIoFAST8 = "hho";
pub const PRIoFAST16 = __PRIPTR_PREFIX ++ "o";
pub const PRIoFAST32 = __PRIPTR_PREFIX ++ "o";
pub const PRIoFAST64 = __PRI64_PREFIX ++ "o";
pub const PRIu8 = "hhu";
pub const PRIu16 = "hu";
pub const PRIu32 = "u";
pub const PRIu64 = __PRI64_PREFIX ++ "u";
pub const PRIuLEAST8 = "hhu";
pub const PRIuLEAST16 = "hu";
pub const PRIuLEAST32 = "u";
pub const PRIuLEAST64 = __PRI64_PREFIX ++ "u";
pub const PRIuFAST8 = "hhu";
pub const PRIuFAST16 = __PRIPTR_PREFIX ++ "u";
pub const PRIuFAST32 = __PRIPTR_PREFIX ++ "u";
pub const PRIuFAST64 = __PRI64_PREFIX ++ "u";
pub const PRIx8 = "hhx";
pub const PRIx16 = "hx";
pub const PRIx32 = "x";
pub const PRIx64 = __PRI64_PREFIX ++ "x";
pub const PRIxLEAST8 = "hhx";
pub const PRIxLEAST16 = "hx";
pub const PRIxLEAST32 = "x";
pub const PRIxLEAST64 = __PRI64_PREFIX ++ "x";
pub const PRIxFAST8 = "hhx";
pub const PRIxFAST16 = __PRIPTR_PREFIX ++ "x";
pub const PRIxFAST32 = __PRIPTR_PREFIX ++ "x";
pub const PRIxFAST64 = __PRI64_PREFIX ++ "x";
pub const PRIX8 = "hhX";
pub const PRIX16 = "hX";
pub const PRIX32 = "X";
pub const PRIX64 = __PRI64_PREFIX ++ "X";
pub const PRIXLEAST8 = "hhX";
pub const PRIXLEAST16 = "hX";
pub const PRIXLEAST32 = "X";
pub const PRIXLEAST64 = __PRI64_PREFIX ++ "X";
pub const PRIXFAST8 = "hhX";
pub const PRIXFAST16 = __PRIPTR_PREFIX ++ "X";
pub const PRIXFAST32 = __PRIPTR_PREFIX ++ "X";
pub const PRIXFAST64 = __PRI64_PREFIX ++ "X";
pub const PRIdMAX = __PRI64_PREFIX ++ "d";
pub const PRIiMAX = __PRI64_PREFIX ++ "i";
pub const PRIoMAX = __PRI64_PREFIX ++ "o";
pub const PRIuMAX = __PRI64_PREFIX ++ "u";
pub const PRIxMAX = __PRI64_PREFIX ++ "x";
pub const PRIXMAX = __PRI64_PREFIX ++ "X";
pub const PRIdPTR = __PRIPTR_PREFIX ++ "d";
pub const PRIiPTR = __PRIPTR_PREFIX ++ "i";
pub const PRIoPTR = __PRIPTR_PREFIX ++ "o";
pub const PRIuPTR = __PRIPTR_PREFIX ++ "u";
pub const PRIxPTR = __PRIPTR_PREFIX ++ "x";
pub const PRIXPTR = __PRIPTR_PREFIX ++ "X";
pub const PRIb8 = "hhb";
pub const PRIb16 = "hb";
pub const PRIb32 = "b";
pub const PRIb64 = __PRI64_PREFIX ++ "b";
pub const PRIbLEAST8 = "hhb";
pub const PRIbLEAST16 = "hb";
pub const PRIbLEAST32 = "b";
pub const PRIbLEAST64 = __PRI64_PREFIX ++ "b";
pub const PRIbFAST8 = "hhb";
pub const PRIbFAST16 = __PRIPTR_PREFIX ++ "b";
pub const PRIbFAST32 = __PRIPTR_PREFIX ++ "b";
pub const PRIbFAST64 = __PRI64_PREFIX ++ "b";
pub const PRIbMAX = __PRI64_PREFIX ++ "b";
pub const PRIbPTR = __PRIPTR_PREFIX ++ "b";
pub const PRIB8 = "hhB";
pub const PRIB16 = "hB";
pub const PRIB32 = "B";
pub const PRIB64 = __PRI64_PREFIX ++ "B";
pub const PRIBLEAST8 = "hhB";
pub const PRIBLEAST16 = "hB";
pub const PRIBLEAST32 = "B";
pub const PRIBLEAST64 = __PRI64_PREFIX ++ "B";
pub const PRIBFAST8 = "hhB";
pub const PRIBFAST16 = __PRIPTR_PREFIX ++ "B";
pub const PRIBFAST32 = __PRIPTR_PREFIX ++ "B";
pub const PRIBFAST64 = __PRI64_PREFIX ++ "B";
pub const PRIBMAX = __PRI64_PREFIX ++ "B";
pub const PRIBPTR = __PRIPTR_PREFIX ++ "B";
pub const SCNd8 = "hhd";
pub const SCNd16 = "hd";
pub const SCNd32 = "d";
pub const SCNd64 = __PRI64_PREFIX ++ "d";
pub const SCNdLEAST8 = "hhd";
pub const SCNdLEAST16 = "hd";
pub const SCNdLEAST32 = "d";
pub const SCNdLEAST64 = __PRI64_PREFIX ++ "d";
pub const SCNdFAST8 = "hhd";
pub const SCNdFAST16 = __PRIPTR_PREFIX ++ "d";
pub const SCNdFAST32 = __PRIPTR_PREFIX ++ "d";
pub const SCNdFAST64 = __PRI64_PREFIX ++ "d";
pub const SCNi8 = "hhi";
pub const SCNi16 = "hi";
pub const SCNi32 = "i";
pub const SCNi64 = __PRI64_PREFIX ++ "i";
pub const SCNiLEAST8 = "hhi";
pub const SCNiLEAST16 = "hi";
pub const SCNiLEAST32 = "i";
pub const SCNiLEAST64 = __PRI64_PREFIX ++ "i";
pub const SCNiFAST8 = "hhi";
pub const SCNiFAST16 = __PRIPTR_PREFIX ++ "i";
pub const SCNiFAST32 = __PRIPTR_PREFIX ++ "i";
pub const SCNiFAST64 = __PRI64_PREFIX ++ "i";
pub const SCNu8 = "hhu";
pub const SCNu16 = "hu";
pub const SCNu32 = "u";
pub const SCNu64 = __PRI64_PREFIX ++ "u";
pub const SCNuLEAST8 = "hhu";
pub const SCNuLEAST16 = "hu";
pub const SCNuLEAST32 = "u";
pub const SCNuLEAST64 = __PRI64_PREFIX ++ "u";
pub const SCNuFAST8 = "hhu";
pub const SCNuFAST16 = __PRIPTR_PREFIX ++ "u";
pub const SCNuFAST32 = __PRIPTR_PREFIX ++ "u";
pub const SCNuFAST64 = __PRI64_PREFIX ++ "u";
pub const SCNo8 = "hho";
pub const SCNo16 = "ho";
pub const SCNo32 = "o";
pub const SCNo64 = __PRI64_PREFIX ++ "o";
pub const SCNoLEAST8 = "hho";
pub const SCNoLEAST16 = "ho";
pub const SCNoLEAST32 = "o";
pub const SCNoLEAST64 = __PRI64_PREFIX ++ "o";
pub const SCNoFAST8 = "hho";
pub const SCNoFAST16 = __PRIPTR_PREFIX ++ "o";
pub const SCNoFAST32 = __PRIPTR_PREFIX ++ "o";
pub const SCNoFAST64 = __PRI64_PREFIX ++ "o";
pub const SCNx8 = "hhx";
pub const SCNx16 = "hx";
pub const SCNx32 = "x";
pub const SCNx64 = __PRI64_PREFIX ++ "x";
pub const SCNxLEAST8 = "hhx";
pub const SCNxLEAST16 = "hx";
pub const SCNxLEAST32 = "x";
pub const SCNxLEAST64 = __PRI64_PREFIX ++ "x";
pub const SCNxFAST8 = "hhx";
pub const SCNxFAST16 = __PRIPTR_PREFIX ++ "x";
pub const SCNxFAST32 = __PRIPTR_PREFIX ++ "x";
pub const SCNxFAST64 = __PRI64_PREFIX ++ "x";
pub const SCNdMAX = __PRI64_PREFIX ++ "d";
pub const SCNiMAX = __PRI64_PREFIX ++ "i";
pub const SCNoMAX = __PRI64_PREFIX ++ "o";
pub const SCNuMAX = __PRI64_PREFIX ++ "u";
pub const SCNxMAX = __PRI64_PREFIX ++ "x";
pub const SCNdPTR = __PRIPTR_PREFIX ++ "d";
pub const SCNiPTR = __PRIPTR_PREFIX ++ "i";
pub const SCNoPTR = __PRIPTR_PREFIX ++ "o";
pub const SCNuPTR = __PRIPTR_PREFIX ++ "u";
pub const SCNxPTR = __PRIPTR_PREFIX ++ "x";
pub const SCNb8 = "hhb";
pub const SCNb16 = "hb";
pub const SCNb32 = "b";
pub const SCNb64 = __PRI64_PREFIX ++ "b";
pub const SCNbLEAST8 = "hhb";
pub const SCNbLEAST16 = "hb";
pub const SCNbLEAST32 = "b";
pub const SCNbLEAST64 = __PRI64_PREFIX ++ "b";
pub const SCNbFAST8 = "hhb";
pub const SCNbFAST16 = __PRIPTR_PREFIX ++ "b";
pub const SCNbFAST32 = __PRIPTR_PREFIX ++ "b";
pub const SCNbFAST64 = __PRI64_PREFIX ++ "b";
pub const SCNbMAX = __PRI64_PREFIX ++ "b";
pub const SCNbPTR = __PRIPTR_PREFIX ++ "b";
pub const __STDC_VERSION_STDARG_H__ = @as(c_int, 0);
pub const va_start = @compileError("unable to translate macro: undefined identifier `__builtin_va_start`");
// /home/matt/.local/zig/lib/compiler/aro/include/stdarg.h:12:9
pub const va_end = @compileError("unable to translate macro: undefined identifier `__builtin_va_end`");
// /home/matt/.local/zig/lib/compiler/aro/include/stdarg.h:14:9
pub const va_arg = @compileError("unable to translate macro: undefined identifier `__builtin_va_arg`");
// /home/matt/.local/zig/lib/compiler/aro/include/stdarg.h:15:9
pub const __va_copy = @compileError("unable to translate macro: undefined identifier `__builtin_va_copy`");
// /home/matt/.local/zig/lib/compiler/aro/include/stdarg.h:18:9
pub const va_copy = @compileError("unable to translate macro: undefined identifier `__builtin_va_copy`");
// /home/matt/.local/zig/lib/compiler/aro/include/stdarg.h:22:9
pub const __GNUC_VA_LIST = @as(c_int, 1);
pub const WL_EXPORT = @compileError("unable to translate macro: undefined identifier `visibility`");
// /usr/include/wayland-util.h:45:9
pub const WL_DEPRECATED = @compileError("unable to translate macro: undefined identifier `deprecated`");
// /usr/include/wayland-util.h:54:9
pub const WL_PRINTF = @compileError("unable to translate macro: undefined identifier `__format__`");
// /usr/include/wayland-util.h:68:9
pub const WL_TYPEOF = @compileError("unable to translate C expr: unexpected token '__typeof__'");
// /usr/include/wayland-util.h:76:9
pub const WL_MAX_MESSAGE_SIZE = @as(c_int, 4096);
pub inline fn wl_container_of(ptr: anytype, sample: anytype, member: anytype) @TypeOf(WL_TYPEOF(sample)(__helpers.cast([*c]u8, ptr) - offsetof(WL_TYPEOF(sample.*), member))) {
    _ = &ptr;
    _ = &sample;
    _ = &member;
    return WL_TYPEOF(sample)(__helpers.cast([*c]u8, ptr) - offsetof(WL_TYPEOF(sample.*), member));
}
pub const wl_list_for_each = @compileError("unable to translate C expr: unexpected token 'for'");
// /usr/include/wayland-util.h:458:9
pub const wl_list_for_each_safe = @compileError("unable to translate C expr: unexpected token 'for'");
// /usr/include/wayland-util.h:478:9
pub const wl_list_for_each_reverse = @compileError("unable to translate C expr: unexpected token 'for'");
// /usr/include/wayland-util.h:496:9
pub const wl_list_for_each_reverse_safe = @compileError("unable to translate C expr: unexpected token 'for'");
// /usr/include/wayland-util.h:516:9
pub const wl_array_for_each = @compileError("unable to translate C expr: unexpected token 'for'");
// /usr/include/wayland-util.h:607:9
pub const WAYLAND_VERSION_H = "";
pub const WAYLAND_VERSION_MAJOR = @as(c_int, 1);
pub const WAYLAND_VERSION_MINOR = @as(c_int, 26);
pub const WAYLAND_VERSION_MICRO = @as(c_int, 0);
pub const WAYLAND_VERSION = "1.26.0";
pub const WL_MARSHAL_FLAG_DESTROY = @as(c_int, 1) << @as(c_int, 0);
pub const WAYLAND_CLIENT_PROTOCOL_H = "";
pub const WL_DISPLAY_INTERFACE = "";
pub const WL_REGISTRY_INTERFACE = "";
pub const WL_CALLBACK_INTERFACE = "";
pub const WL_COMPOSITOR_INTERFACE = "";
pub const WL_SHM_POOL_INTERFACE = "";
pub const WL_SHM_INTERFACE = "";
pub const WL_BUFFER_INTERFACE = "";
pub const WL_DATA_OFFER_INTERFACE = "";
pub const WL_DATA_SOURCE_INTERFACE = "";
pub const WL_DATA_DEVICE_INTERFACE = "";
pub const WL_DATA_DEVICE_MANAGER_INTERFACE = "";
pub const WL_SHELL_INTERFACE = "";
pub const WL_SHELL_SURFACE_INTERFACE = "";
pub const WL_SURFACE_INTERFACE = "";
pub const WL_SEAT_INTERFACE = "";
pub const WL_POINTER_INTERFACE = "";
pub const WL_KEYBOARD_INTERFACE = "";
pub const WL_TOUCH_INTERFACE = "";
pub const WL_OUTPUT_INTERFACE = "";
pub const WL_REGION_INTERFACE = "";
pub const WL_SUBCOMPOSITOR_INTERFACE = "";
pub const WL_SUBSURFACE_INTERFACE = "";
pub const WL_FIXES_INTERFACE = "";
pub const WL_DISPLAY_ERROR_ENUM = "";
pub const WL_DISPLAY_SYNC = @as(c_int, 0);
pub const WL_DISPLAY_GET_REGISTRY = @as(c_int, 1);
pub const WL_DISPLAY_ERROR_SINCE_VERSION = @as(c_int, 1);
pub const WL_DISPLAY_DELETE_ID_SINCE_VERSION = @as(c_int, 1);
pub const WL_DISPLAY_SYNC_SINCE_VERSION = @as(c_int, 1);
pub const WL_DISPLAY_GET_REGISTRY_SINCE_VERSION = @as(c_int, 1);
pub const WL_REGISTRY_BIND = @as(c_int, 0);
pub const WL_REGISTRY_GLOBAL_SINCE_VERSION = @as(c_int, 1);
pub const WL_REGISTRY_GLOBAL_REMOVE_SINCE_VERSION = @as(c_int, 1);
pub const WL_REGISTRY_BIND_SINCE_VERSION = @as(c_int, 1);
pub const WL_CALLBACK_DONE_SINCE_VERSION = @as(c_int, 1);
pub const WL_COMPOSITOR_CREATE_SURFACE = @as(c_int, 0);
pub const WL_COMPOSITOR_CREATE_REGION = @as(c_int, 1);
pub const WL_COMPOSITOR_RELEASE = @as(c_int, 2);
pub const WL_COMPOSITOR_CREATE_SURFACE_SINCE_VERSION = @as(c_int, 1);
pub const WL_COMPOSITOR_CREATE_REGION_SINCE_VERSION = @as(c_int, 1);
pub const WL_COMPOSITOR_RELEASE_SINCE_VERSION = @as(c_int, 7);
pub const WL_SHM_POOL_ERROR_ENUM = "";
pub const WL_SHM_POOL_CREATE_BUFFER = @as(c_int, 0);
pub const WL_SHM_POOL_DESTROY = @as(c_int, 1);
pub const WL_SHM_POOL_RESIZE = @as(c_int, 2);
pub const WL_SHM_POOL_CREATE_BUFFER_SINCE_VERSION = @as(c_int, 1);
pub const WL_SHM_POOL_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const WL_SHM_POOL_RESIZE_SINCE_VERSION = @as(c_int, 1);
pub const WL_SHM_ERROR_ENUM = "";
pub const WL_SHM_FORMAT_ENUM = "";
pub const WL_SHM_CREATE_POOL = @as(c_int, 0);
pub const WL_SHM_RELEASE = @as(c_int, 1);
pub const WL_SHM_FORMAT_SINCE_VERSION = @as(c_int, 1);
pub const WL_SHM_CREATE_POOL_SINCE_VERSION = @as(c_int, 1);
pub const WL_SHM_RELEASE_SINCE_VERSION = @as(c_int, 2);
pub const WL_BUFFER_DESTROY = @as(c_int, 0);
pub const WL_BUFFER_RELEASE_SINCE_VERSION = @as(c_int, 1);
pub const WL_BUFFER_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const WL_DATA_OFFER_ERROR_ENUM = "";
pub const WL_DATA_OFFER_ACCEPT = @as(c_int, 0);
pub const WL_DATA_OFFER_RECEIVE = @as(c_int, 1);
pub const WL_DATA_OFFER_DESTROY = @as(c_int, 2);
pub const WL_DATA_OFFER_FINISH = @as(c_int, 3);
pub const WL_DATA_OFFER_SET_ACTIONS = @as(c_int, 4);
pub const WL_DATA_OFFER_OFFER_SINCE_VERSION = @as(c_int, 1);
pub const WL_DATA_OFFER_SOURCE_ACTIONS_SINCE_VERSION = @as(c_int, 3);
pub const WL_DATA_OFFER_ACTION_SINCE_VERSION = @as(c_int, 3);
pub const WL_DATA_OFFER_ACCEPT_SINCE_VERSION = @as(c_int, 1);
pub const WL_DATA_OFFER_RECEIVE_SINCE_VERSION = @as(c_int, 1);
pub const WL_DATA_OFFER_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const WL_DATA_OFFER_FINISH_SINCE_VERSION = @as(c_int, 3);
pub const WL_DATA_OFFER_SET_ACTIONS_SINCE_VERSION = @as(c_int, 3);
pub const WL_DATA_SOURCE_ERROR_ENUM = "";
pub const WL_DATA_SOURCE_OFFER = @as(c_int, 0);
pub const WL_DATA_SOURCE_DESTROY = @as(c_int, 1);
pub const WL_DATA_SOURCE_SET_ACTIONS = @as(c_int, 2);
pub const WL_DATA_SOURCE_TARGET_SINCE_VERSION = @as(c_int, 1);
pub const WL_DATA_SOURCE_SEND_SINCE_VERSION = @as(c_int, 1);
pub const WL_DATA_SOURCE_CANCELLED_SINCE_VERSION = @as(c_int, 1);
pub const WL_DATA_SOURCE_DND_DROP_PERFORMED_SINCE_VERSION = @as(c_int, 3);
pub const WL_DATA_SOURCE_DND_FINISHED_SINCE_VERSION = @as(c_int, 3);
pub const WL_DATA_SOURCE_ACTION_SINCE_VERSION = @as(c_int, 3);
pub const WL_DATA_SOURCE_OFFER_SINCE_VERSION = @as(c_int, 1);
pub const WL_DATA_SOURCE_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const WL_DATA_SOURCE_SET_ACTIONS_SINCE_VERSION = @as(c_int, 3);
pub const WL_DATA_DEVICE_ERROR_ENUM = "";
pub const WL_DATA_DEVICE_START_DRAG = @as(c_int, 0);
pub const WL_DATA_DEVICE_SET_SELECTION = @as(c_int, 1);
pub const WL_DATA_DEVICE_RELEASE = @as(c_int, 2);
pub const WL_DATA_DEVICE_DATA_OFFER_SINCE_VERSION = @as(c_int, 1);
pub const WL_DATA_DEVICE_ENTER_SINCE_VERSION = @as(c_int, 1);
pub const WL_DATA_DEVICE_LEAVE_SINCE_VERSION = @as(c_int, 1);
pub const WL_DATA_DEVICE_MOTION_SINCE_VERSION = @as(c_int, 1);
pub const WL_DATA_DEVICE_DROP_SINCE_VERSION = @as(c_int, 1);
pub const WL_DATA_DEVICE_SELECTION_SINCE_VERSION = @as(c_int, 1);
pub const WL_DATA_DEVICE_START_DRAG_SINCE_VERSION = @as(c_int, 1);
pub const WL_DATA_DEVICE_SET_SELECTION_SINCE_VERSION = @as(c_int, 1);
pub const WL_DATA_DEVICE_RELEASE_SINCE_VERSION = @as(c_int, 2);
pub const WL_DATA_DEVICE_MANAGER_DND_ACTION_ENUM = "";
pub const WL_DATA_DEVICE_MANAGER_CREATE_DATA_SOURCE = @as(c_int, 0);
pub const WL_DATA_DEVICE_MANAGER_GET_DATA_DEVICE = @as(c_int, 1);
pub const WL_DATA_DEVICE_MANAGER_RELEASE = @as(c_int, 2);
pub const WL_DATA_DEVICE_MANAGER_CREATE_DATA_SOURCE_SINCE_VERSION = @as(c_int, 1);
pub const WL_DATA_DEVICE_MANAGER_GET_DATA_DEVICE_SINCE_VERSION = @as(c_int, 1);
pub const WL_DATA_DEVICE_MANAGER_RELEASE_SINCE_VERSION = @as(c_int, 4);
pub const WL_SHELL_ERROR_ENUM = "";
pub const WL_SHELL_GET_SHELL_SURFACE = @as(c_int, 0);
pub const WL_SHELL_GET_SHELL_SURFACE_SINCE_VERSION = @as(c_int, 1);
pub const WL_SHELL_SURFACE_RESIZE_ENUM = "";
pub const WL_SHELL_SURFACE_TRANSIENT_ENUM = "";
pub const WL_SHELL_SURFACE_FULLSCREEN_METHOD_ENUM = "";
pub const WL_SHELL_SURFACE_PONG = @as(c_int, 0);
pub const WL_SHELL_SURFACE_MOVE = @as(c_int, 1);
pub const WL_SHELL_SURFACE_RESIZE = @as(c_int, 2);
pub const WL_SHELL_SURFACE_SET_TOPLEVEL = @as(c_int, 3);
pub const WL_SHELL_SURFACE_SET_TRANSIENT = @as(c_int, 4);
pub const WL_SHELL_SURFACE_SET_FULLSCREEN = @as(c_int, 5);
pub const WL_SHELL_SURFACE_SET_POPUP = @as(c_int, 6);
pub const WL_SHELL_SURFACE_SET_MAXIMIZED = @as(c_int, 7);
pub const WL_SHELL_SURFACE_SET_TITLE = @as(c_int, 8);
pub const WL_SHELL_SURFACE_SET_CLASS = @as(c_int, 9);
pub const WL_SHELL_SURFACE_PING_SINCE_VERSION = @as(c_int, 1);
pub const WL_SHELL_SURFACE_CONFIGURE_SINCE_VERSION = @as(c_int, 1);
pub const WL_SHELL_SURFACE_POPUP_DONE_SINCE_VERSION = @as(c_int, 1);
pub const WL_SHELL_SURFACE_PONG_SINCE_VERSION = @as(c_int, 1);
pub const WL_SHELL_SURFACE_MOVE_SINCE_VERSION = @as(c_int, 1);
pub const WL_SHELL_SURFACE_RESIZE_SINCE_VERSION = @as(c_int, 1);
pub const WL_SHELL_SURFACE_SET_TOPLEVEL_SINCE_VERSION = @as(c_int, 1);
pub const WL_SHELL_SURFACE_SET_TRANSIENT_SINCE_VERSION = @as(c_int, 1);
pub const WL_SHELL_SURFACE_SET_FULLSCREEN_SINCE_VERSION = @as(c_int, 1);
pub const WL_SHELL_SURFACE_SET_POPUP_SINCE_VERSION = @as(c_int, 1);
pub const WL_SHELL_SURFACE_SET_MAXIMIZED_SINCE_VERSION = @as(c_int, 1);
pub const WL_SHELL_SURFACE_SET_TITLE_SINCE_VERSION = @as(c_int, 1);
pub const WL_SHELL_SURFACE_SET_CLASS_SINCE_VERSION = @as(c_int, 1);
pub const WL_SURFACE_ERROR_ENUM = "";
pub const WL_SURFACE_DESTROY = @as(c_int, 0);
pub const WL_SURFACE_ATTACH = @as(c_int, 1);
pub const WL_SURFACE_DAMAGE = @as(c_int, 2);
pub const WL_SURFACE_FRAME = @as(c_int, 3);
pub const WL_SURFACE_SET_OPAQUE_REGION = @as(c_int, 4);
pub const WL_SURFACE_SET_INPUT_REGION = @as(c_int, 5);
pub const WL_SURFACE_COMMIT = @as(c_int, 6);
pub const WL_SURFACE_SET_BUFFER_TRANSFORM = @as(c_int, 7);
pub const WL_SURFACE_SET_BUFFER_SCALE = @as(c_int, 8);
pub const WL_SURFACE_DAMAGE_BUFFER = @as(c_int, 9);
pub const WL_SURFACE_OFFSET = @as(c_int, 10);
pub const WL_SURFACE_GET_RELEASE = @as(c_int, 11);
pub const WL_SURFACE_ENTER_SINCE_VERSION = @as(c_int, 1);
pub const WL_SURFACE_LEAVE_SINCE_VERSION = @as(c_int, 1);
pub const WL_SURFACE_PREFERRED_BUFFER_SCALE_SINCE_VERSION = @as(c_int, 6);
pub const WL_SURFACE_PREFERRED_BUFFER_TRANSFORM_SINCE_VERSION = @as(c_int, 6);
pub const WL_SURFACE_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const WL_SURFACE_ATTACH_SINCE_VERSION = @as(c_int, 1);
pub const WL_SURFACE_DAMAGE_SINCE_VERSION = @as(c_int, 1);
pub const WL_SURFACE_FRAME_SINCE_VERSION = @as(c_int, 1);
pub const WL_SURFACE_SET_OPAQUE_REGION_SINCE_VERSION = @as(c_int, 1);
pub const WL_SURFACE_SET_INPUT_REGION_SINCE_VERSION = @as(c_int, 1);
pub const WL_SURFACE_COMMIT_SINCE_VERSION = @as(c_int, 1);
pub const WL_SURFACE_SET_BUFFER_TRANSFORM_SINCE_VERSION = @as(c_int, 2);
pub const WL_SURFACE_SET_BUFFER_SCALE_SINCE_VERSION = @as(c_int, 3);
pub const WL_SURFACE_DAMAGE_BUFFER_SINCE_VERSION = @as(c_int, 4);
pub const WL_SURFACE_OFFSET_SINCE_VERSION = @as(c_int, 5);
pub const WL_SURFACE_GET_RELEASE_SINCE_VERSION = @as(c_int, 7);
pub const WL_SEAT_CAPABILITY_ENUM = "";
pub const WL_SEAT_ERROR_ENUM = "";
pub const WL_SEAT_GET_POINTER = @as(c_int, 0);
pub const WL_SEAT_GET_KEYBOARD = @as(c_int, 1);
pub const WL_SEAT_GET_TOUCH = @as(c_int, 2);
pub const WL_SEAT_RELEASE = @as(c_int, 3);
pub const WL_SEAT_CAPABILITIES_SINCE_VERSION = @as(c_int, 1);
pub const WL_SEAT_NAME_SINCE_VERSION = @as(c_int, 2);
pub const WL_SEAT_GET_POINTER_SINCE_VERSION = @as(c_int, 1);
pub const WL_SEAT_GET_KEYBOARD_SINCE_VERSION = @as(c_int, 1);
pub const WL_SEAT_GET_TOUCH_SINCE_VERSION = @as(c_int, 1);
pub const WL_SEAT_RELEASE_SINCE_VERSION = @as(c_int, 5);
pub const WL_POINTER_ERROR_ENUM = "";
pub const WL_POINTER_BUTTON_STATE_ENUM = "";
pub const WL_POINTER_AXIS_ENUM = "";
pub const WL_POINTER_AXIS_SOURCE_ENUM = "";
pub const WL_POINTER_AXIS_SOURCE_WHEEL_TILT_SINCE_VERSION = @as(c_int, 6);
pub const WL_POINTER_AXIS_RELATIVE_DIRECTION_ENUM = "";
pub const WL_POINTER_SET_CURSOR = @as(c_int, 0);
pub const WL_POINTER_RELEASE = @as(c_int, 1);
pub const WL_POINTER_ENTER_SINCE_VERSION = @as(c_int, 1);
pub const WL_POINTER_LEAVE_SINCE_VERSION = @as(c_int, 1);
pub const WL_POINTER_MOTION_SINCE_VERSION = @as(c_int, 1);
pub const WL_POINTER_BUTTON_SINCE_VERSION = @as(c_int, 1);
pub const WL_POINTER_AXIS_SINCE_VERSION = @as(c_int, 1);
pub const WL_POINTER_FRAME_SINCE_VERSION = @as(c_int, 5);
pub const WL_POINTER_AXIS_SOURCE_SINCE_VERSION = @as(c_int, 5);
pub const WL_POINTER_AXIS_STOP_SINCE_VERSION = @as(c_int, 5);
pub const WL_POINTER_AXIS_DISCRETE_SINCE_VERSION = @as(c_int, 5);
pub const WL_POINTER_AXIS_VALUE120_SINCE_VERSION = @as(c_int, 8);
pub const WL_POINTER_AXIS_RELATIVE_DIRECTION_SINCE_VERSION = @as(c_int, 9);
pub const WL_POINTER_WARP_SINCE_VERSION = @as(c_int, 11);
pub const WL_POINTER_SET_CURSOR_SINCE_VERSION = @as(c_int, 1);
pub const WL_POINTER_RELEASE_SINCE_VERSION = @as(c_int, 3);
pub const WL_KEYBOARD_KEYMAP_FORMAT_ENUM = "";
pub const WL_KEYBOARD_KEY_STATE_ENUM = "";
pub const WL_KEYBOARD_KEY_STATE_REPEATED_SINCE_VERSION = @as(c_int, 10);
pub const WL_KEYBOARD_RELEASE = @as(c_int, 0);
pub const WL_KEYBOARD_KEYMAP_SINCE_VERSION = @as(c_int, 1);
pub const WL_KEYBOARD_ENTER_SINCE_VERSION = @as(c_int, 1);
pub const WL_KEYBOARD_LEAVE_SINCE_VERSION = @as(c_int, 1);
pub const WL_KEYBOARD_KEY_SINCE_VERSION = @as(c_int, 1);
pub const WL_KEYBOARD_MODIFIERS_SINCE_VERSION = @as(c_int, 1);
pub const WL_KEYBOARD_REPEAT_INFO_SINCE_VERSION = @as(c_int, 4);
pub const WL_KEYBOARD_RELEASE_SINCE_VERSION = @as(c_int, 3);
pub const WL_TOUCH_RELEASE = @as(c_int, 0);
pub const WL_TOUCH_DOWN_SINCE_VERSION = @as(c_int, 1);
pub const WL_TOUCH_UP_SINCE_VERSION = @as(c_int, 1);
pub const WL_TOUCH_MOTION_SINCE_VERSION = @as(c_int, 1);
pub const WL_TOUCH_FRAME_SINCE_VERSION = @as(c_int, 1);
pub const WL_TOUCH_CANCEL_SINCE_VERSION = @as(c_int, 1);
pub const WL_TOUCH_SHAPE_SINCE_VERSION = @as(c_int, 6);
pub const WL_TOUCH_ORIENTATION_SINCE_VERSION = @as(c_int, 6);
pub const WL_TOUCH_RELEASE_SINCE_VERSION = @as(c_int, 3);
pub const WL_OUTPUT_SUBPIXEL_ENUM = "";
pub const WL_OUTPUT_TRANSFORM_ENUM = "";
pub const WL_OUTPUT_MODE_ENUM = "";
pub const WL_OUTPUT_RELEASE = @as(c_int, 0);
pub const WL_OUTPUT_GEOMETRY_SINCE_VERSION = @as(c_int, 1);
pub const WL_OUTPUT_MODE_SINCE_VERSION = @as(c_int, 1);
pub const WL_OUTPUT_DONE_SINCE_VERSION = @as(c_int, 2);
pub const WL_OUTPUT_SCALE_SINCE_VERSION = @as(c_int, 2);
pub const WL_OUTPUT_NAME_SINCE_VERSION = @as(c_int, 4);
pub const WL_OUTPUT_DESCRIPTION_SINCE_VERSION = @as(c_int, 4);
pub const WL_OUTPUT_RELEASE_SINCE_VERSION = @as(c_int, 3);
pub const WL_REGION_DESTROY = @as(c_int, 0);
pub const WL_REGION_ADD = @as(c_int, 1);
pub const WL_REGION_SUBTRACT = @as(c_int, 2);
pub const WL_REGION_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const WL_REGION_ADD_SINCE_VERSION = @as(c_int, 1);
pub const WL_REGION_SUBTRACT_SINCE_VERSION = @as(c_int, 1);
pub const WL_SUBCOMPOSITOR_ERROR_ENUM = "";
pub const WL_SUBCOMPOSITOR_DESTROY = @as(c_int, 0);
pub const WL_SUBCOMPOSITOR_GET_SUBSURFACE = @as(c_int, 1);
pub const WL_SUBCOMPOSITOR_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const WL_SUBCOMPOSITOR_GET_SUBSURFACE_SINCE_VERSION = @as(c_int, 1);
pub const WL_SUBSURFACE_ERROR_ENUM = "";
pub const WL_SUBSURFACE_DESTROY = @as(c_int, 0);
pub const WL_SUBSURFACE_SET_POSITION = @as(c_int, 1);
pub const WL_SUBSURFACE_PLACE_ABOVE = @as(c_int, 2);
pub const WL_SUBSURFACE_PLACE_BELOW = @as(c_int, 3);
pub const WL_SUBSURFACE_SET_SYNC = @as(c_int, 4);
pub const WL_SUBSURFACE_SET_DESYNC = @as(c_int, 5);
pub const WL_SUBSURFACE_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const WL_SUBSURFACE_SET_POSITION_SINCE_VERSION = @as(c_int, 1);
pub const WL_SUBSURFACE_PLACE_ABOVE_SINCE_VERSION = @as(c_int, 1);
pub const WL_SUBSURFACE_PLACE_BELOW_SINCE_VERSION = @as(c_int, 1);
pub const WL_SUBSURFACE_SET_SYNC_SINCE_VERSION = @as(c_int, 1);
pub const WL_SUBSURFACE_SET_DESYNC_SINCE_VERSION = @as(c_int, 1);
pub const WL_FIXES_ERROR_ENUM = "";
pub const WL_FIXES_DESTROY = @as(c_int, 0);
pub const WL_FIXES_DESTROY_REGISTRY = @as(c_int, 1);
pub const WL_FIXES_ACK_GLOBAL_REMOVE = @as(c_int, 2);
pub const WL_FIXES_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const WL_FIXES_DESTROY_REGISTRY_SINCE_VERSION = @as(c_int, 1);
pub const WL_FIXES_ACK_GLOBAL_REMOVE_SINCE_VERSION = @as(c_int, 2);
pub const WAYLAND_CURSOR_H = "";
pub const _XKBCOMMON_H_ = "";
pub const @"bool" = bool;
pub const @"true" = @as(c_int, 1);
pub const @"false" = @as(c_int, 0);
pub const __bool_true_false_are_defined = @as(c_int, 1);
pub const _STDIO_H = @as(c_int, 1);
pub const __STDC_VERSION_STDIO_H__ = @as(c_long, 202311);
pub const __need_size_t = "";
pub const __need_NULL = "";
pub const __need___va_list = "";
pub const _____fpos_t_defined = @as(c_int, 1);
pub const ____mbstate_t_defined = @as(c_int, 1);
pub const _____fpos64_t_defined = @as(c_int, 1);
pub const ____FILE_defined = @as(c_int, 1);
pub const __FILE_defined = @as(c_int, 1);
pub const __struct_FILE_defined = @as(c_int, 1);
pub const __getc_unlocked_body = @compileError("TODO postfix inc/dec expr");
// /usr/include/bits/types/struct_FILE.h:113:9
pub const __putc_unlocked_body = @compileError("TODO postfix inc/dec expr");
// /usr/include/bits/types/struct_FILE.h:117:9
pub const _IO_EOF_SEEN = @as(c_int, 0x0010);
pub inline fn __feof_unlocked_body(_fp: anytype) @TypeOf((_fp.*._flags & _IO_EOF_SEEN) != @as(c_int, 0)) {
    _ = &_fp;
    return (_fp.*._flags & _IO_EOF_SEEN) != @as(c_int, 0);
}
pub const _IO_ERR_SEEN = @as(c_int, 0x0020);
pub inline fn __ferror_unlocked_body(_fp: anytype) @TypeOf((_fp.*._flags & _IO_ERR_SEEN) != @as(c_int, 0)) {
    _ = &_fp;
    return (_fp.*._flags & _IO_ERR_SEEN) != @as(c_int, 0);
}
pub const _IO_USER_LOCK = __helpers.promoteIntLiteral(c_int, 0x8000, .hex);
pub const __cookie_io_functions_t_defined = @as(c_int, 1);
pub const _VA_LIST_DEFINED = "";
pub const __off_t_defined = "";
pub const __off64_t_defined = "";
pub const __ssize_t_defined = "";
pub const _IOFBF = @as(c_int, 0);
pub const _IOLBF = @as(c_int, 1);
pub const _IONBF = @as(c_int, 2);
pub const BUFSIZ = @as(c_int, 8192);
pub const EOF = -@as(c_int, 1);
pub const SEEK_SET = @as(c_int, 0);
pub const SEEK_CUR = @as(c_int, 1);
pub const SEEK_END = @as(c_int, 2);
pub const SEEK_DATA = @as(c_int, 3);
pub const SEEK_HOLE = @as(c_int, 4);
pub const P_tmpdir = "/tmp";
pub const L_tmpnam = @as(c_int, 20);
pub const TMP_MAX = __helpers.promoteIntLiteral(c_int, 238328, .decimal);
pub const _BITS_STDIO_LIM_H = @as(c_int, 1);
pub const FILENAME_MAX = @as(c_int, 4096);
pub const L_ctermid = @as(c_int, 9);
pub const L_cuserid = @as(c_int, 9);
pub const FOPEN_MAX = @as(c_int, 16);
pub const _PRINTF_NAN_LEN_MAX = @as(c_int, 4);
pub const RENAME_NOREPLACE = @as(c_int, 1) << @as(c_int, 0);
pub const AT_RENAME_NOREPLACE = @as(c_int, 0x0001);
pub const RENAME_EXCHANGE = @as(c_int, 1) << @as(c_int, 1);
pub const AT_RENAME_EXCHANGE = @as(c_int, 0x0002);
pub const RENAME_WHITEOUT = @as(c_int, 1) << @as(c_int, 2);
pub const AT_RENAME_WHITEOUT = @as(c_int, 0x0004);
pub const __attr_dealloc_fclose = __attr_dealloc(fclose, @as(c_int, 1));
pub const _XKBCOMMON_NAMES_H = "";
pub const XKB_MOD_NAME_SHIFT = "Shift";
pub const XKB_MOD_NAME_CAPS = "Lock";
pub const XKB_MOD_NAME_CTRL = "Control";
pub const XKB_MOD_NAME_MOD1 = "Mod1";
pub const XKB_MOD_NAME_MOD2 = "Mod2";
pub const XKB_MOD_NAME_MOD3 = "Mod3";
pub const XKB_MOD_NAME_MOD4 = "Mod4";
pub const XKB_MOD_NAME_MOD5 = "Mod5";
pub const XKB_VMOD_NAME_ALT = "Alt";
pub const XKB_VMOD_NAME_HYPER = "Hyper";
pub const XKB_VMOD_NAME_LEVEL3 = "LevelThree";
pub const XKB_VMOD_NAME_LEVEL5 = "LevelFive";
pub const XKB_VMOD_NAME_META = "Meta";
pub const XKB_VMOD_NAME_NUM = "NumLock";
pub const XKB_VMOD_NAME_SCROLL = "ScrollLock";
pub const XKB_VMOD_NAME_SUPER = "Super";
pub const XKB_MOD_NAME_ALT = "Mod1";
pub const XKB_MOD_NAME_LOGO = "Mod4";
pub const XKB_MOD_NAME_NUM = "Mod2";
pub const XKB_LED_NAME_NUM = "Num Lock";
pub const XKB_LED_NAME_CAPS = "Caps Lock";
pub const XKB_LED_NAME_SCROLL = "Scroll Lock";
pub const XKB_LED_NAME_COMPOSE = "Compose";
pub const XKB_LED_NAME_KANA = "Kana";
pub const _XKBCOMMON_KEYSYMS_H = "";
pub const XKB_KEY_NoSymbol = @as(c_int, 0x000000);
pub const XKB_KEY_VoidSymbol = __helpers.promoteIntLiteral(c_int, 0xffffff, .hex);
pub const XKB_KEY_BackSpace = __helpers.promoteIntLiteral(c_int, 0xff08, .hex);
pub const XKB_KEY_Tab = __helpers.promoteIntLiteral(c_int, 0xff09, .hex);
pub const XKB_KEY_Linefeed = __helpers.promoteIntLiteral(c_int, 0xff0a, .hex);
pub const XKB_KEY_Clear = __helpers.promoteIntLiteral(c_int, 0xff0b, .hex);
pub const XKB_KEY_Return = __helpers.promoteIntLiteral(c_int, 0xff0d, .hex);
pub const XKB_KEY_Pause = __helpers.promoteIntLiteral(c_int, 0xff13, .hex);
pub const XKB_KEY_Scroll_Lock = __helpers.promoteIntLiteral(c_int, 0xff14, .hex);
pub const XKB_KEY_Sys_Req = __helpers.promoteIntLiteral(c_int, 0xff15, .hex);
pub const XKB_KEY_Escape = __helpers.promoteIntLiteral(c_int, 0xff1b, .hex);
pub const XKB_KEY_Delete = __helpers.promoteIntLiteral(c_int, 0xffff, .hex);
pub const XKB_KEY_Multi_key = __helpers.promoteIntLiteral(c_int, 0xff20, .hex);
pub const XKB_KEY_Codeinput = __helpers.promoteIntLiteral(c_int, 0xff37, .hex);
pub const XKB_KEY_SingleCandidate = __helpers.promoteIntLiteral(c_int, 0xff3c, .hex);
pub const XKB_KEY_MultipleCandidate = __helpers.promoteIntLiteral(c_int, 0xff3d, .hex);
pub const XKB_KEY_PreviousCandidate = __helpers.promoteIntLiteral(c_int, 0xff3e, .hex);
pub const XKB_KEY_Kanji = __helpers.promoteIntLiteral(c_int, 0xff21, .hex);
pub const XKB_KEY_Muhenkan = __helpers.promoteIntLiteral(c_int, 0xff22, .hex);
pub const XKB_KEY_Henkan_Mode = __helpers.promoteIntLiteral(c_int, 0xff23, .hex);
pub const XKB_KEY_Henkan = __helpers.promoteIntLiteral(c_int, 0xff23, .hex);
pub const XKB_KEY_Romaji = __helpers.promoteIntLiteral(c_int, 0xff24, .hex);
pub const XKB_KEY_Hiragana = __helpers.promoteIntLiteral(c_int, 0xff25, .hex);
pub const XKB_KEY_Katakana = __helpers.promoteIntLiteral(c_int, 0xff26, .hex);
pub const XKB_KEY_Hiragana_Katakana = __helpers.promoteIntLiteral(c_int, 0xff27, .hex);
pub const XKB_KEY_Zenkaku = __helpers.promoteIntLiteral(c_int, 0xff28, .hex);
pub const XKB_KEY_Hankaku = __helpers.promoteIntLiteral(c_int, 0xff29, .hex);
pub const XKB_KEY_Zenkaku_Hankaku = __helpers.promoteIntLiteral(c_int, 0xff2a, .hex);
pub const XKB_KEY_Touroku = __helpers.promoteIntLiteral(c_int, 0xff2b, .hex);
pub const XKB_KEY_Massyo = __helpers.promoteIntLiteral(c_int, 0xff2c, .hex);
pub const XKB_KEY_Kana_Lock = __helpers.promoteIntLiteral(c_int, 0xff2d, .hex);
pub const XKB_KEY_Kana_Shift = __helpers.promoteIntLiteral(c_int, 0xff2e, .hex);
pub const XKB_KEY_Eisu_Shift = __helpers.promoteIntLiteral(c_int, 0xff2f, .hex);
pub const XKB_KEY_Eisu_toggle = __helpers.promoteIntLiteral(c_int, 0xff30, .hex);
pub const XKB_KEY_Kanji_Bangou = __helpers.promoteIntLiteral(c_int, 0xff37, .hex);
pub const XKB_KEY_Zen_Koho = __helpers.promoteIntLiteral(c_int, 0xff3d, .hex);
pub const XKB_KEY_Mae_Koho = __helpers.promoteIntLiteral(c_int, 0xff3e, .hex);
pub const XKB_KEY_Home = __helpers.promoteIntLiteral(c_int, 0xff50, .hex);
pub const XKB_KEY_Left = __helpers.promoteIntLiteral(c_int, 0xff51, .hex);
pub const XKB_KEY_Up = __helpers.promoteIntLiteral(c_int, 0xff52, .hex);
pub const XKB_KEY_Right = __helpers.promoteIntLiteral(c_int, 0xff53, .hex);
pub const XKB_KEY_Down = __helpers.promoteIntLiteral(c_int, 0xff54, .hex);
pub const XKB_KEY_Prior = __helpers.promoteIntLiteral(c_int, 0xff55, .hex);
pub const XKB_KEY_Page_Up = __helpers.promoteIntLiteral(c_int, 0xff55, .hex);
pub const XKB_KEY_Next = __helpers.promoteIntLiteral(c_int, 0xff56, .hex);
pub const XKB_KEY_Page_Down = __helpers.promoteIntLiteral(c_int, 0xff56, .hex);
pub const XKB_KEY_End = __helpers.promoteIntLiteral(c_int, 0xff57, .hex);
pub const XKB_KEY_Begin = __helpers.promoteIntLiteral(c_int, 0xff58, .hex);
pub const XKB_KEY_Select = __helpers.promoteIntLiteral(c_int, 0xff60, .hex);
pub const XKB_KEY_Print = __helpers.promoteIntLiteral(c_int, 0xff61, .hex);
pub const XKB_KEY_Execute = __helpers.promoteIntLiteral(c_int, 0xff62, .hex);
pub const XKB_KEY_Insert = __helpers.promoteIntLiteral(c_int, 0xff63, .hex);
pub const XKB_KEY_Undo = __helpers.promoteIntLiteral(c_int, 0xff65, .hex);
pub const XKB_KEY_Redo = __helpers.promoteIntLiteral(c_int, 0xff66, .hex);
pub const XKB_KEY_Menu = __helpers.promoteIntLiteral(c_int, 0xff67, .hex);
pub const XKB_KEY_Find = __helpers.promoteIntLiteral(c_int, 0xff68, .hex);
pub const XKB_KEY_Cancel = __helpers.promoteIntLiteral(c_int, 0xff69, .hex);
pub const XKB_KEY_Help = __helpers.promoteIntLiteral(c_int, 0xff6a, .hex);
pub const XKB_KEY_Break = __helpers.promoteIntLiteral(c_int, 0xff6b, .hex);
pub const XKB_KEY_ISO_Group_Shift = __helpers.promoteIntLiteral(c_int, 0xff7e, .hex);
pub const XKB_KEY_Mode_switch = __helpers.promoteIntLiteral(c_int, 0xff7e, .hex);
pub const XKB_KEY_script_switch = __helpers.promoteIntLiteral(c_int, 0xff7e, .hex);
pub const XKB_KEY_Num_Lock = __helpers.promoteIntLiteral(c_int, 0xff7f, .hex);
pub const XKB_KEY_KP_Space = __helpers.promoteIntLiteral(c_int, 0xff80, .hex);
pub const XKB_KEY_KP_Tab = __helpers.promoteIntLiteral(c_int, 0xff89, .hex);
pub const XKB_KEY_KP_Enter = __helpers.promoteIntLiteral(c_int, 0xff8d, .hex);
pub const XKB_KEY_KP_F1 = __helpers.promoteIntLiteral(c_int, 0xff91, .hex);
pub const XKB_KEY_KP_F2 = __helpers.promoteIntLiteral(c_int, 0xff92, .hex);
pub const XKB_KEY_KP_F3 = __helpers.promoteIntLiteral(c_int, 0xff93, .hex);
pub const XKB_KEY_KP_F4 = __helpers.promoteIntLiteral(c_int, 0xff94, .hex);
pub const XKB_KEY_KP_Home = __helpers.promoteIntLiteral(c_int, 0xff95, .hex);
pub const XKB_KEY_KP_Left = __helpers.promoteIntLiteral(c_int, 0xff96, .hex);
pub const XKB_KEY_KP_Up = __helpers.promoteIntLiteral(c_int, 0xff97, .hex);
pub const XKB_KEY_KP_Right = __helpers.promoteIntLiteral(c_int, 0xff98, .hex);
pub const XKB_KEY_KP_Down = __helpers.promoteIntLiteral(c_int, 0xff99, .hex);
pub const XKB_KEY_KP_Prior = __helpers.promoteIntLiteral(c_int, 0xff9a, .hex);
pub const XKB_KEY_KP_Page_Up = __helpers.promoteIntLiteral(c_int, 0xff9a, .hex);
pub const XKB_KEY_KP_Next = __helpers.promoteIntLiteral(c_int, 0xff9b, .hex);
pub const XKB_KEY_KP_Page_Down = __helpers.promoteIntLiteral(c_int, 0xff9b, .hex);
pub const XKB_KEY_KP_End = __helpers.promoteIntLiteral(c_int, 0xff9c, .hex);
pub const XKB_KEY_KP_Begin = __helpers.promoteIntLiteral(c_int, 0xff9d, .hex);
pub const XKB_KEY_KP_Insert = __helpers.promoteIntLiteral(c_int, 0xff9e, .hex);
pub const XKB_KEY_KP_Delete = __helpers.promoteIntLiteral(c_int, 0xff9f, .hex);
pub const XKB_KEY_KP_Equal = __helpers.promoteIntLiteral(c_int, 0xffbd, .hex);
pub const XKB_KEY_KP_Multiply = __helpers.promoteIntLiteral(c_int, 0xffaa, .hex);
pub const XKB_KEY_KP_Add = __helpers.promoteIntLiteral(c_int, 0xffab, .hex);
pub const XKB_KEY_KP_Separator = __helpers.promoteIntLiteral(c_int, 0xffac, .hex);
pub const XKB_KEY_KP_Subtract = __helpers.promoteIntLiteral(c_int, 0xffad, .hex);
pub const XKB_KEY_KP_Decimal = __helpers.promoteIntLiteral(c_int, 0xffae, .hex);
pub const XKB_KEY_KP_Divide = __helpers.promoteIntLiteral(c_int, 0xffaf, .hex);
pub const XKB_KEY_KP_0 = __helpers.promoteIntLiteral(c_int, 0xffb0, .hex);
pub const XKB_KEY_KP_1 = __helpers.promoteIntLiteral(c_int, 0xffb1, .hex);
pub const XKB_KEY_KP_2 = __helpers.promoteIntLiteral(c_int, 0xffb2, .hex);
pub const XKB_KEY_KP_3 = __helpers.promoteIntLiteral(c_int, 0xffb3, .hex);
pub const XKB_KEY_KP_4 = __helpers.promoteIntLiteral(c_int, 0xffb4, .hex);
pub const XKB_KEY_KP_5 = __helpers.promoteIntLiteral(c_int, 0xffb5, .hex);
pub const XKB_KEY_KP_6 = __helpers.promoteIntLiteral(c_int, 0xffb6, .hex);
pub const XKB_KEY_KP_7 = __helpers.promoteIntLiteral(c_int, 0xffb7, .hex);
pub const XKB_KEY_KP_8 = __helpers.promoteIntLiteral(c_int, 0xffb8, .hex);
pub const XKB_KEY_KP_9 = __helpers.promoteIntLiteral(c_int, 0xffb9, .hex);
pub const XKB_KEY_F1 = __helpers.promoteIntLiteral(c_int, 0xffbe, .hex);
pub const XKB_KEY_F2 = __helpers.promoteIntLiteral(c_int, 0xffbf, .hex);
pub const XKB_KEY_F3 = __helpers.promoteIntLiteral(c_int, 0xffc0, .hex);
pub const XKB_KEY_F4 = __helpers.promoteIntLiteral(c_int, 0xffc1, .hex);
pub const XKB_KEY_F5 = __helpers.promoteIntLiteral(c_int, 0xffc2, .hex);
pub const XKB_KEY_F6 = __helpers.promoteIntLiteral(c_int, 0xffc3, .hex);
pub const XKB_KEY_F7 = __helpers.promoteIntLiteral(c_int, 0xffc4, .hex);
pub const XKB_KEY_F8 = __helpers.promoteIntLiteral(c_int, 0xffc5, .hex);
pub const XKB_KEY_F9 = __helpers.promoteIntLiteral(c_int, 0xffc6, .hex);
pub const XKB_KEY_F10 = __helpers.promoteIntLiteral(c_int, 0xffc7, .hex);
pub const XKB_KEY_F11 = __helpers.promoteIntLiteral(c_int, 0xffc8, .hex);
pub const XKB_KEY_L1 = __helpers.promoteIntLiteral(c_int, 0xffc8, .hex);
pub const XKB_KEY_F12 = __helpers.promoteIntLiteral(c_int, 0xffc9, .hex);
pub const XKB_KEY_L2 = __helpers.promoteIntLiteral(c_int, 0xffc9, .hex);
pub const XKB_KEY_F13 = __helpers.promoteIntLiteral(c_int, 0xffca, .hex);
pub const XKB_KEY_L3 = __helpers.promoteIntLiteral(c_int, 0xffca, .hex);
pub const XKB_KEY_F14 = __helpers.promoteIntLiteral(c_int, 0xffcb, .hex);
pub const XKB_KEY_L4 = __helpers.promoteIntLiteral(c_int, 0xffcb, .hex);
pub const XKB_KEY_F15 = __helpers.promoteIntLiteral(c_int, 0xffcc, .hex);
pub const XKB_KEY_L5 = __helpers.promoteIntLiteral(c_int, 0xffcc, .hex);
pub const XKB_KEY_F16 = __helpers.promoteIntLiteral(c_int, 0xffcd, .hex);
pub const XKB_KEY_L6 = __helpers.promoteIntLiteral(c_int, 0xffcd, .hex);
pub const XKB_KEY_F17 = __helpers.promoteIntLiteral(c_int, 0xffce, .hex);
pub const XKB_KEY_L7 = __helpers.promoteIntLiteral(c_int, 0xffce, .hex);
pub const XKB_KEY_F18 = __helpers.promoteIntLiteral(c_int, 0xffcf, .hex);
pub const XKB_KEY_L8 = __helpers.promoteIntLiteral(c_int, 0xffcf, .hex);
pub const XKB_KEY_F19 = __helpers.promoteIntLiteral(c_int, 0xffd0, .hex);
pub const XKB_KEY_L9 = __helpers.promoteIntLiteral(c_int, 0xffd0, .hex);
pub const XKB_KEY_F20 = __helpers.promoteIntLiteral(c_int, 0xffd1, .hex);
pub const XKB_KEY_L10 = __helpers.promoteIntLiteral(c_int, 0xffd1, .hex);
pub const XKB_KEY_F21 = __helpers.promoteIntLiteral(c_int, 0xffd2, .hex);
pub const XKB_KEY_R1 = __helpers.promoteIntLiteral(c_int, 0xffd2, .hex);
pub const XKB_KEY_F22 = __helpers.promoteIntLiteral(c_int, 0xffd3, .hex);
pub const XKB_KEY_R2 = __helpers.promoteIntLiteral(c_int, 0xffd3, .hex);
pub const XKB_KEY_F23 = __helpers.promoteIntLiteral(c_int, 0xffd4, .hex);
pub const XKB_KEY_R3 = __helpers.promoteIntLiteral(c_int, 0xffd4, .hex);
pub const XKB_KEY_F24 = __helpers.promoteIntLiteral(c_int, 0xffd5, .hex);
pub const XKB_KEY_R4 = __helpers.promoteIntLiteral(c_int, 0xffd5, .hex);
pub const XKB_KEY_F25 = __helpers.promoteIntLiteral(c_int, 0xffd6, .hex);
pub const XKB_KEY_R5 = __helpers.promoteIntLiteral(c_int, 0xffd6, .hex);
pub const XKB_KEY_F26 = __helpers.promoteIntLiteral(c_int, 0xffd7, .hex);
pub const XKB_KEY_R6 = __helpers.promoteIntLiteral(c_int, 0xffd7, .hex);
pub const XKB_KEY_F27 = __helpers.promoteIntLiteral(c_int, 0xffd8, .hex);
pub const XKB_KEY_R7 = __helpers.promoteIntLiteral(c_int, 0xffd8, .hex);
pub const XKB_KEY_F28 = __helpers.promoteIntLiteral(c_int, 0xffd9, .hex);
pub const XKB_KEY_R8 = __helpers.promoteIntLiteral(c_int, 0xffd9, .hex);
pub const XKB_KEY_F29 = __helpers.promoteIntLiteral(c_int, 0xffda, .hex);
pub const XKB_KEY_R9 = __helpers.promoteIntLiteral(c_int, 0xffda, .hex);
pub const XKB_KEY_F30 = __helpers.promoteIntLiteral(c_int, 0xffdb, .hex);
pub const XKB_KEY_R10 = __helpers.promoteIntLiteral(c_int, 0xffdb, .hex);
pub const XKB_KEY_F31 = __helpers.promoteIntLiteral(c_int, 0xffdc, .hex);
pub const XKB_KEY_R11 = __helpers.promoteIntLiteral(c_int, 0xffdc, .hex);
pub const XKB_KEY_F32 = __helpers.promoteIntLiteral(c_int, 0xffdd, .hex);
pub const XKB_KEY_R12 = __helpers.promoteIntLiteral(c_int, 0xffdd, .hex);
pub const XKB_KEY_F33 = __helpers.promoteIntLiteral(c_int, 0xffde, .hex);
pub const XKB_KEY_R13 = __helpers.promoteIntLiteral(c_int, 0xffde, .hex);
pub const XKB_KEY_F34 = __helpers.promoteIntLiteral(c_int, 0xffdf, .hex);
pub const XKB_KEY_R14 = __helpers.promoteIntLiteral(c_int, 0xffdf, .hex);
pub const XKB_KEY_F35 = __helpers.promoteIntLiteral(c_int, 0xffe0, .hex);
pub const XKB_KEY_R15 = __helpers.promoteIntLiteral(c_int, 0xffe0, .hex);
pub const XKB_KEY_Shift_L = __helpers.promoteIntLiteral(c_int, 0xffe1, .hex);
pub const XKB_KEY_Shift_R = __helpers.promoteIntLiteral(c_int, 0xffe2, .hex);
pub const XKB_KEY_Control_L = __helpers.promoteIntLiteral(c_int, 0xffe3, .hex);
pub const XKB_KEY_Control_R = __helpers.promoteIntLiteral(c_int, 0xffe4, .hex);
pub const XKB_KEY_Caps_Lock = __helpers.promoteIntLiteral(c_int, 0xffe5, .hex);
pub const XKB_KEY_Shift_Lock = __helpers.promoteIntLiteral(c_int, 0xffe6, .hex);
pub const XKB_KEY_Meta_L = __helpers.promoteIntLiteral(c_int, 0xffe7, .hex);
pub const XKB_KEY_Meta_R = __helpers.promoteIntLiteral(c_int, 0xffe8, .hex);
pub const XKB_KEY_Alt_L = __helpers.promoteIntLiteral(c_int, 0xffe9, .hex);
pub const XKB_KEY_Alt_R = __helpers.promoteIntLiteral(c_int, 0xffea, .hex);
pub const XKB_KEY_Super_L = __helpers.promoteIntLiteral(c_int, 0xffeb, .hex);
pub const XKB_KEY_Super_R = __helpers.promoteIntLiteral(c_int, 0xffec, .hex);
pub const XKB_KEY_Hyper_L = __helpers.promoteIntLiteral(c_int, 0xffed, .hex);
pub const XKB_KEY_Hyper_R = __helpers.promoteIntLiteral(c_int, 0xffee, .hex);
pub const XKB_KEY_ISO_Lock = __helpers.promoteIntLiteral(c_int, 0xfe01, .hex);
pub const XKB_KEY_ISO_Level2_Latch = __helpers.promoteIntLiteral(c_int, 0xfe02, .hex);
pub const XKB_KEY_ISO_Level3_Shift = __helpers.promoteIntLiteral(c_int, 0xfe03, .hex);
pub const XKB_KEY_ISO_Level3_Latch = __helpers.promoteIntLiteral(c_int, 0xfe04, .hex);
pub const XKB_KEY_ISO_Level3_Lock = __helpers.promoteIntLiteral(c_int, 0xfe05, .hex);
pub const XKB_KEY_ISO_Level5_Shift = __helpers.promoteIntLiteral(c_int, 0xfe11, .hex);
pub const XKB_KEY_ISO_Level5_Latch = __helpers.promoteIntLiteral(c_int, 0xfe12, .hex);
pub const XKB_KEY_ISO_Level5_Lock = __helpers.promoteIntLiteral(c_int, 0xfe13, .hex);
pub const XKB_KEY_ISO_Group_Latch = __helpers.promoteIntLiteral(c_int, 0xfe06, .hex);
pub const XKB_KEY_ISO_Group_Lock = __helpers.promoteIntLiteral(c_int, 0xfe07, .hex);
pub const XKB_KEY_ISO_Next_Group = __helpers.promoteIntLiteral(c_int, 0xfe08, .hex);
pub const XKB_KEY_ISO_Next_Group_Lock = __helpers.promoteIntLiteral(c_int, 0xfe09, .hex);
pub const XKB_KEY_ISO_Prev_Group = __helpers.promoteIntLiteral(c_int, 0xfe0a, .hex);
pub const XKB_KEY_ISO_Prev_Group_Lock = __helpers.promoteIntLiteral(c_int, 0xfe0b, .hex);
pub const XKB_KEY_ISO_First_Group = __helpers.promoteIntLiteral(c_int, 0xfe0c, .hex);
pub const XKB_KEY_ISO_First_Group_Lock = __helpers.promoteIntLiteral(c_int, 0xfe0d, .hex);
pub const XKB_KEY_ISO_Last_Group = __helpers.promoteIntLiteral(c_int, 0xfe0e, .hex);
pub const XKB_KEY_ISO_Last_Group_Lock = __helpers.promoteIntLiteral(c_int, 0xfe0f, .hex);
pub const XKB_KEY_ISO_Left_Tab = __helpers.promoteIntLiteral(c_int, 0xfe20, .hex);
pub const XKB_KEY_ISO_Move_Line_Up = __helpers.promoteIntLiteral(c_int, 0xfe21, .hex);
pub const XKB_KEY_ISO_Move_Line_Down = __helpers.promoteIntLiteral(c_int, 0xfe22, .hex);
pub const XKB_KEY_ISO_Partial_Line_Up = __helpers.promoteIntLiteral(c_int, 0xfe23, .hex);
pub const XKB_KEY_ISO_Partial_Line_Down = __helpers.promoteIntLiteral(c_int, 0xfe24, .hex);
pub const XKB_KEY_ISO_Partial_Space_Left = __helpers.promoteIntLiteral(c_int, 0xfe25, .hex);
pub const XKB_KEY_ISO_Partial_Space_Right = __helpers.promoteIntLiteral(c_int, 0xfe26, .hex);
pub const XKB_KEY_ISO_Set_Margin_Left = __helpers.promoteIntLiteral(c_int, 0xfe27, .hex);
pub const XKB_KEY_ISO_Set_Margin_Right = __helpers.promoteIntLiteral(c_int, 0xfe28, .hex);
pub const XKB_KEY_ISO_Release_Margin_Left = __helpers.promoteIntLiteral(c_int, 0xfe29, .hex);
pub const XKB_KEY_ISO_Release_Margin_Right = __helpers.promoteIntLiteral(c_int, 0xfe2a, .hex);
pub const XKB_KEY_ISO_Release_Both_Margins = __helpers.promoteIntLiteral(c_int, 0xfe2b, .hex);
pub const XKB_KEY_ISO_Fast_Cursor_Left = __helpers.promoteIntLiteral(c_int, 0xfe2c, .hex);
pub const XKB_KEY_ISO_Fast_Cursor_Right = __helpers.promoteIntLiteral(c_int, 0xfe2d, .hex);
pub const XKB_KEY_ISO_Fast_Cursor_Up = __helpers.promoteIntLiteral(c_int, 0xfe2e, .hex);
pub const XKB_KEY_ISO_Fast_Cursor_Down = __helpers.promoteIntLiteral(c_int, 0xfe2f, .hex);
pub const XKB_KEY_ISO_Continuous_Underline = __helpers.promoteIntLiteral(c_int, 0xfe30, .hex);
pub const XKB_KEY_ISO_Discontinuous_Underline = __helpers.promoteIntLiteral(c_int, 0xfe31, .hex);
pub const XKB_KEY_ISO_Emphasize = __helpers.promoteIntLiteral(c_int, 0xfe32, .hex);
pub const XKB_KEY_ISO_Center_Object = __helpers.promoteIntLiteral(c_int, 0xfe33, .hex);
pub const XKB_KEY_ISO_Enter = __helpers.promoteIntLiteral(c_int, 0xfe34, .hex);
pub const XKB_KEY_dead_grave = __helpers.promoteIntLiteral(c_int, 0xfe50, .hex);
pub const XKB_KEY_dead_acute = __helpers.promoteIntLiteral(c_int, 0xfe51, .hex);
pub const XKB_KEY_dead_circumflex = __helpers.promoteIntLiteral(c_int, 0xfe52, .hex);
pub const XKB_KEY_dead_tilde = __helpers.promoteIntLiteral(c_int, 0xfe53, .hex);
pub const XKB_KEY_dead_perispomeni = __helpers.promoteIntLiteral(c_int, 0xfe53, .hex);
pub const XKB_KEY_dead_macron = __helpers.promoteIntLiteral(c_int, 0xfe54, .hex);
pub const XKB_KEY_dead_breve = __helpers.promoteIntLiteral(c_int, 0xfe55, .hex);
pub const XKB_KEY_dead_abovedot = __helpers.promoteIntLiteral(c_int, 0xfe56, .hex);
pub const XKB_KEY_dead_diaeresis = __helpers.promoteIntLiteral(c_int, 0xfe57, .hex);
pub const XKB_KEY_dead_abovering = __helpers.promoteIntLiteral(c_int, 0xfe58, .hex);
pub const XKB_KEY_dead_doubleacute = __helpers.promoteIntLiteral(c_int, 0xfe59, .hex);
pub const XKB_KEY_dead_caron = __helpers.promoteIntLiteral(c_int, 0xfe5a, .hex);
pub const XKB_KEY_dead_cedilla = __helpers.promoteIntLiteral(c_int, 0xfe5b, .hex);
pub const XKB_KEY_dead_ogonek = __helpers.promoteIntLiteral(c_int, 0xfe5c, .hex);
pub const XKB_KEY_dead_iota = __helpers.promoteIntLiteral(c_int, 0xfe5d, .hex);
pub const XKB_KEY_dead_voiced_sound = __helpers.promoteIntLiteral(c_int, 0xfe5e, .hex);
pub const XKB_KEY_dead_semivoiced_sound = __helpers.promoteIntLiteral(c_int, 0xfe5f, .hex);
pub const XKB_KEY_dead_belowdot = __helpers.promoteIntLiteral(c_int, 0xfe60, .hex);
pub const XKB_KEY_dead_hook = __helpers.promoteIntLiteral(c_int, 0xfe61, .hex);
pub const XKB_KEY_dead_horn = __helpers.promoteIntLiteral(c_int, 0xfe62, .hex);
pub const XKB_KEY_dead_stroke = __helpers.promoteIntLiteral(c_int, 0xfe63, .hex);
pub const XKB_KEY_dead_abovecomma = __helpers.promoteIntLiteral(c_int, 0xfe64, .hex);
pub const XKB_KEY_dead_psili = __helpers.promoteIntLiteral(c_int, 0xfe64, .hex);
pub const XKB_KEY_dead_abovereversedcomma = __helpers.promoteIntLiteral(c_int, 0xfe65, .hex);
pub const XKB_KEY_dead_dasia = __helpers.promoteIntLiteral(c_int, 0xfe65, .hex);
pub const XKB_KEY_dead_doublegrave = __helpers.promoteIntLiteral(c_int, 0xfe66, .hex);
pub const XKB_KEY_dead_belowring = __helpers.promoteIntLiteral(c_int, 0xfe67, .hex);
pub const XKB_KEY_dead_belowmacron = __helpers.promoteIntLiteral(c_int, 0xfe68, .hex);
pub const XKB_KEY_dead_belowcircumflex = __helpers.promoteIntLiteral(c_int, 0xfe69, .hex);
pub const XKB_KEY_dead_belowtilde = __helpers.promoteIntLiteral(c_int, 0xfe6a, .hex);
pub const XKB_KEY_dead_belowbreve = __helpers.promoteIntLiteral(c_int, 0xfe6b, .hex);
pub const XKB_KEY_dead_belowdiaeresis = __helpers.promoteIntLiteral(c_int, 0xfe6c, .hex);
pub const XKB_KEY_dead_invertedbreve = __helpers.promoteIntLiteral(c_int, 0xfe6d, .hex);
pub const XKB_KEY_dead_belowcomma = __helpers.promoteIntLiteral(c_int, 0xfe6e, .hex);
pub const XKB_KEY_dead_currency = __helpers.promoteIntLiteral(c_int, 0xfe6f, .hex);
pub const XKB_KEY_dead_lowline = __helpers.promoteIntLiteral(c_int, 0xfe90, .hex);
pub const XKB_KEY_dead_aboveverticalline = __helpers.promoteIntLiteral(c_int, 0xfe91, .hex);
pub const XKB_KEY_dead_belowverticalline = __helpers.promoteIntLiteral(c_int, 0xfe92, .hex);
pub const XKB_KEY_dead_longsolidusoverlay = __helpers.promoteIntLiteral(c_int, 0xfe93, .hex);
pub const XKB_KEY_dead_a = __helpers.promoteIntLiteral(c_int, 0xfe80, .hex);
pub const XKB_KEY_dead_A = __helpers.promoteIntLiteral(c_int, 0xfe81, .hex);
pub const XKB_KEY_dead_e = __helpers.promoteIntLiteral(c_int, 0xfe82, .hex);
pub const XKB_KEY_dead_E = __helpers.promoteIntLiteral(c_int, 0xfe83, .hex);
pub const XKB_KEY_dead_i = __helpers.promoteIntLiteral(c_int, 0xfe84, .hex);
pub const XKB_KEY_dead_I = __helpers.promoteIntLiteral(c_int, 0xfe85, .hex);
pub const XKB_KEY_dead_o = __helpers.promoteIntLiteral(c_int, 0xfe86, .hex);
pub const XKB_KEY_dead_O = __helpers.promoteIntLiteral(c_int, 0xfe87, .hex);
pub const XKB_KEY_dead_u = __helpers.promoteIntLiteral(c_int, 0xfe88, .hex);
pub const XKB_KEY_dead_U = __helpers.promoteIntLiteral(c_int, 0xfe89, .hex);
pub const XKB_KEY_dead_small_schwa = __helpers.promoteIntLiteral(c_int, 0xfe8a, .hex);
pub const XKB_KEY_dead_schwa = __helpers.promoteIntLiteral(c_int, 0xfe8a, .hex);
pub const XKB_KEY_dead_capital_schwa = __helpers.promoteIntLiteral(c_int, 0xfe8b, .hex);
pub const XKB_KEY_dead_SCHWA = __helpers.promoteIntLiteral(c_int, 0xfe8b, .hex);
pub const XKB_KEY_dead_greek = __helpers.promoteIntLiteral(c_int, 0xfe8c, .hex);
pub const XKB_KEY_dead_hamza = __helpers.promoteIntLiteral(c_int, 0xfe8d, .hex);
pub const XKB_KEY_dead_apostrophe = __helpers.promoteIntLiteral(c_int, 0xfe8e, .hex);
pub const XKB_KEY_First_Virtual_Screen = __helpers.promoteIntLiteral(c_int, 0xfed0, .hex);
pub const XKB_KEY_Prev_Virtual_Screen = __helpers.promoteIntLiteral(c_int, 0xfed1, .hex);
pub const XKB_KEY_Next_Virtual_Screen = __helpers.promoteIntLiteral(c_int, 0xfed2, .hex);
pub const XKB_KEY_Last_Virtual_Screen = __helpers.promoteIntLiteral(c_int, 0xfed4, .hex);
pub const XKB_KEY_Terminate_Server = __helpers.promoteIntLiteral(c_int, 0xfed5, .hex);
pub const XKB_KEY_AccessX_Enable = __helpers.promoteIntLiteral(c_int, 0xfe70, .hex);
pub const XKB_KEY_AccessX_Feedback_Enable = __helpers.promoteIntLiteral(c_int, 0xfe71, .hex);
pub const XKB_KEY_RepeatKeys_Enable = __helpers.promoteIntLiteral(c_int, 0xfe72, .hex);
pub const XKB_KEY_SlowKeys_Enable = __helpers.promoteIntLiteral(c_int, 0xfe73, .hex);
pub const XKB_KEY_BounceKeys_Enable = __helpers.promoteIntLiteral(c_int, 0xfe74, .hex);
pub const XKB_KEY_StickyKeys_Enable = __helpers.promoteIntLiteral(c_int, 0xfe75, .hex);
pub const XKB_KEY_MouseKeys_Enable = __helpers.promoteIntLiteral(c_int, 0xfe76, .hex);
pub const XKB_KEY_MouseKeys_Accel_Enable = __helpers.promoteIntLiteral(c_int, 0xfe77, .hex);
pub const XKB_KEY_Overlay1_Enable = __helpers.promoteIntLiteral(c_int, 0xfe78, .hex);
pub const XKB_KEY_Overlay2_Enable = __helpers.promoteIntLiteral(c_int, 0xfe79, .hex);
pub const XKB_KEY_AudibleBell_Enable = __helpers.promoteIntLiteral(c_int, 0xfe7a, .hex);
pub const XKB_KEY_Pointer_Left = __helpers.promoteIntLiteral(c_int, 0xfee0, .hex);
pub const XKB_KEY_Pointer_Right = __helpers.promoteIntLiteral(c_int, 0xfee1, .hex);
pub const XKB_KEY_Pointer_Up = __helpers.promoteIntLiteral(c_int, 0xfee2, .hex);
pub const XKB_KEY_Pointer_Down = __helpers.promoteIntLiteral(c_int, 0xfee3, .hex);
pub const XKB_KEY_Pointer_UpLeft = __helpers.promoteIntLiteral(c_int, 0xfee4, .hex);
pub const XKB_KEY_Pointer_UpRight = __helpers.promoteIntLiteral(c_int, 0xfee5, .hex);
pub const XKB_KEY_Pointer_DownLeft = __helpers.promoteIntLiteral(c_int, 0xfee6, .hex);
pub const XKB_KEY_Pointer_DownRight = __helpers.promoteIntLiteral(c_int, 0xfee7, .hex);
pub const XKB_KEY_Pointer_Button_Dflt = __helpers.promoteIntLiteral(c_int, 0xfee8, .hex);
pub const XKB_KEY_Pointer_Button1 = __helpers.promoteIntLiteral(c_int, 0xfee9, .hex);
pub const XKB_KEY_Pointer_Button2 = __helpers.promoteIntLiteral(c_int, 0xfeea, .hex);
pub const XKB_KEY_Pointer_Button3 = __helpers.promoteIntLiteral(c_int, 0xfeeb, .hex);
pub const XKB_KEY_Pointer_Button4 = __helpers.promoteIntLiteral(c_int, 0xfeec, .hex);
pub const XKB_KEY_Pointer_Button5 = __helpers.promoteIntLiteral(c_int, 0xfeed, .hex);
pub const XKB_KEY_Pointer_DblClick_Dflt = __helpers.promoteIntLiteral(c_int, 0xfeee, .hex);
pub const XKB_KEY_Pointer_DblClick1 = __helpers.promoteIntLiteral(c_int, 0xfeef, .hex);
pub const XKB_KEY_Pointer_DblClick2 = __helpers.promoteIntLiteral(c_int, 0xfef0, .hex);
pub const XKB_KEY_Pointer_DblClick3 = __helpers.promoteIntLiteral(c_int, 0xfef1, .hex);
pub const XKB_KEY_Pointer_DblClick4 = __helpers.promoteIntLiteral(c_int, 0xfef2, .hex);
pub const XKB_KEY_Pointer_DblClick5 = __helpers.promoteIntLiteral(c_int, 0xfef3, .hex);
pub const XKB_KEY_Pointer_Drag_Dflt = __helpers.promoteIntLiteral(c_int, 0xfef4, .hex);
pub const XKB_KEY_Pointer_Drag1 = __helpers.promoteIntLiteral(c_int, 0xfef5, .hex);
pub const XKB_KEY_Pointer_Drag2 = __helpers.promoteIntLiteral(c_int, 0xfef6, .hex);
pub const XKB_KEY_Pointer_Drag3 = __helpers.promoteIntLiteral(c_int, 0xfef7, .hex);
pub const XKB_KEY_Pointer_Drag4 = __helpers.promoteIntLiteral(c_int, 0xfef8, .hex);
pub const XKB_KEY_Pointer_Drag5 = __helpers.promoteIntLiteral(c_int, 0xfefd, .hex);
pub const XKB_KEY_Pointer_EnableKeys = __helpers.promoteIntLiteral(c_int, 0xfef9, .hex);
pub const XKB_KEY_Pointer_Accelerate = __helpers.promoteIntLiteral(c_int, 0xfefa, .hex);
pub const XKB_KEY_Pointer_DfltBtnNext = __helpers.promoteIntLiteral(c_int, 0xfefb, .hex);
pub const XKB_KEY_Pointer_DfltBtnPrev = __helpers.promoteIntLiteral(c_int, 0xfefc, .hex);
pub const XKB_KEY_ch = __helpers.promoteIntLiteral(c_int, 0xfea0, .hex);
pub const XKB_KEY_Ch = __helpers.promoteIntLiteral(c_int, 0xfea1, .hex);
pub const XKB_KEY_CH = __helpers.promoteIntLiteral(c_int, 0xfea2, .hex);
pub const XKB_KEY_c_h = __helpers.promoteIntLiteral(c_int, 0xfea3, .hex);
pub const XKB_KEY_C_h = __helpers.promoteIntLiteral(c_int, 0xfea4, .hex);
pub const XKB_KEY_C_H = __helpers.promoteIntLiteral(c_int, 0xfea5, .hex);
pub const XKB_KEY_3270_Duplicate = __helpers.promoteIntLiteral(c_int, 0xfd01, .hex);
pub const XKB_KEY_3270_FieldMark = __helpers.promoteIntLiteral(c_int, 0xfd02, .hex);
pub const XKB_KEY_3270_Right2 = __helpers.promoteIntLiteral(c_int, 0xfd03, .hex);
pub const XKB_KEY_3270_Left2 = __helpers.promoteIntLiteral(c_int, 0xfd04, .hex);
pub const XKB_KEY_3270_BackTab = __helpers.promoteIntLiteral(c_int, 0xfd05, .hex);
pub const XKB_KEY_3270_EraseEOF = __helpers.promoteIntLiteral(c_int, 0xfd06, .hex);
pub const XKB_KEY_3270_EraseInput = __helpers.promoteIntLiteral(c_int, 0xfd07, .hex);
pub const XKB_KEY_3270_Reset = __helpers.promoteIntLiteral(c_int, 0xfd08, .hex);
pub const XKB_KEY_3270_Quit = __helpers.promoteIntLiteral(c_int, 0xfd09, .hex);
pub const XKB_KEY_3270_PA1 = __helpers.promoteIntLiteral(c_int, 0xfd0a, .hex);
pub const XKB_KEY_3270_PA2 = __helpers.promoteIntLiteral(c_int, 0xfd0b, .hex);
pub const XKB_KEY_3270_PA3 = __helpers.promoteIntLiteral(c_int, 0xfd0c, .hex);
pub const XKB_KEY_3270_Test = __helpers.promoteIntLiteral(c_int, 0xfd0d, .hex);
pub const XKB_KEY_3270_Attn = __helpers.promoteIntLiteral(c_int, 0xfd0e, .hex);
pub const XKB_KEY_3270_CursorBlink = __helpers.promoteIntLiteral(c_int, 0xfd0f, .hex);
pub const XKB_KEY_3270_AltCursor = __helpers.promoteIntLiteral(c_int, 0xfd10, .hex);
pub const XKB_KEY_3270_KeyClick = __helpers.promoteIntLiteral(c_int, 0xfd11, .hex);
pub const XKB_KEY_3270_Jump = __helpers.promoteIntLiteral(c_int, 0xfd12, .hex);
pub const XKB_KEY_3270_Ident = __helpers.promoteIntLiteral(c_int, 0xfd13, .hex);
pub const XKB_KEY_3270_Rule = __helpers.promoteIntLiteral(c_int, 0xfd14, .hex);
pub const XKB_KEY_3270_Copy = __helpers.promoteIntLiteral(c_int, 0xfd15, .hex);
pub const XKB_KEY_3270_Play = __helpers.promoteIntLiteral(c_int, 0xfd16, .hex);
pub const XKB_KEY_3270_Setup = __helpers.promoteIntLiteral(c_int, 0xfd17, .hex);
pub const XKB_KEY_3270_Record = __helpers.promoteIntLiteral(c_int, 0xfd18, .hex);
pub const XKB_KEY_3270_ChangeScreen = __helpers.promoteIntLiteral(c_int, 0xfd19, .hex);
pub const XKB_KEY_3270_DeleteWord = __helpers.promoteIntLiteral(c_int, 0xfd1a, .hex);
pub const XKB_KEY_3270_ExSelect = __helpers.promoteIntLiteral(c_int, 0xfd1b, .hex);
pub const XKB_KEY_3270_CursorSelect = __helpers.promoteIntLiteral(c_int, 0xfd1c, .hex);
pub const XKB_KEY_3270_PrintScreen = __helpers.promoteIntLiteral(c_int, 0xfd1d, .hex);
pub const XKB_KEY_3270_Enter = __helpers.promoteIntLiteral(c_int, 0xfd1e, .hex);
pub const XKB_KEY_space = @as(c_int, 0x0020);
pub const XKB_KEY_exclam = @as(c_int, 0x0021);
pub const XKB_KEY_quotedbl = @as(c_int, 0x0022);
pub const XKB_KEY_numbersign = @as(c_int, 0x0023);
pub const XKB_KEY_dollar = @as(c_int, 0x0024);
pub const XKB_KEY_percent = @as(c_int, 0x0025);
pub const XKB_KEY_ampersand = @as(c_int, 0x0026);
pub const XKB_KEY_apostrophe = @as(c_int, 0x0027);
pub const XKB_KEY_quoteright = @as(c_int, 0x0027);
pub const XKB_KEY_parenleft = @as(c_int, 0x0028);
pub const XKB_KEY_parenright = @as(c_int, 0x0029);
pub const XKB_KEY_asterisk = @as(c_int, 0x002a);
pub const XKB_KEY_plus = @as(c_int, 0x002b);
pub const XKB_KEY_comma = @as(c_int, 0x002c);
pub const XKB_KEY_minus = @as(c_int, 0x002d);
pub const XKB_KEY_period = @as(c_int, 0x002e);
pub const XKB_KEY_slash = @as(c_int, 0x002f);
pub const XKB_KEY_0 = @as(c_int, 0x0030);
pub const XKB_KEY_1 = @as(c_int, 0x0031);
pub const XKB_KEY_2 = @as(c_int, 0x0032);
pub const XKB_KEY_3 = @as(c_int, 0x0033);
pub const XKB_KEY_4 = @as(c_int, 0x0034);
pub const XKB_KEY_5 = @as(c_int, 0x0035);
pub const XKB_KEY_6 = @as(c_int, 0x0036);
pub const XKB_KEY_7 = @as(c_int, 0x0037);
pub const XKB_KEY_8 = @as(c_int, 0x0038);
pub const XKB_KEY_9 = @as(c_int, 0x0039);
pub const XKB_KEY_colon = @as(c_int, 0x003a);
pub const XKB_KEY_semicolon = @as(c_int, 0x003b);
pub const XKB_KEY_less = @as(c_int, 0x003c);
pub const XKB_KEY_equal = @as(c_int, 0x003d);
pub const XKB_KEY_greater = @as(c_int, 0x003e);
pub const XKB_KEY_question = @as(c_int, 0x003f);
pub const XKB_KEY_at = @as(c_int, 0x0040);
pub const XKB_KEY_A = @as(c_int, 0x0041);
pub const XKB_KEY_B = @as(c_int, 0x0042);
pub const XKB_KEY_C = @as(c_int, 0x0043);
pub const XKB_KEY_D = @as(c_int, 0x0044);
pub const XKB_KEY_E = @as(c_int, 0x0045);
pub const XKB_KEY_F = @as(c_int, 0x0046);
pub const XKB_KEY_G = @as(c_int, 0x0047);
pub const XKB_KEY_H = @as(c_int, 0x0048);
pub const XKB_KEY_I = @as(c_int, 0x0049);
pub const XKB_KEY_J = @as(c_int, 0x004a);
pub const XKB_KEY_K = @as(c_int, 0x004b);
pub const XKB_KEY_L = @as(c_int, 0x004c);
pub const XKB_KEY_M = @as(c_int, 0x004d);
pub const XKB_KEY_N = @as(c_int, 0x004e);
pub const XKB_KEY_O = @as(c_int, 0x004f);
pub const XKB_KEY_P = @as(c_int, 0x0050);
pub const XKB_KEY_Q = @as(c_int, 0x0051);
pub const XKB_KEY_R = @as(c_int, 0x0052);
pub const XKB_KEY_S = @as(c_int, 0x0053);
pub const XKB_KEY_T = @as(c_int, 0x0054);
pub const XKB_KEY_U = @as(c_int, 0x0055);
pub const XKB_KEY_V = @as(c_int, 0x0056);
pub const XKB_KEY_W = @as(c_int, 0x0057);
pub const XKB_KEY_X = @as(c_int, 0x0058);
pub const XKB_KEY_Y = @as(c_int, 0x0059);
pub const XKB_KEY_Z = @as(c_int, 0x005a);
pub const XKB_KEY_bracketleft = @as(c_int, 0x005b);
pub const XKB_KEY_backslash = @as(c_int, 0x005c);
pub const XKB_KEY_bracketright = @as(c_int, 0x005d);
pub const XKB_KEY_asciicircum = @as(c_int, 0x005e);
pub const XKB_KEY_underscore = @as(c_int, 0x005f);
pub const XKB_KEY_grave = @as(c_int, 0x0060);
pub const XKB_KEY_quoteleft = @as(c_int, 0x0060);
pub const XKB_KEY_a = @as(c_int, 0x0061);
pub const XKB_KEY_b = @as(c_int, 0x0062);
pub const XKB_KEY_c = @as(c_int, 0x0063);
pub const XKB_KEY_d = @as(c_int, 0x0064);
pub const XKB_KEY_e = @as(c_int, 0x0065);
pub const XKB_KEY_f = @as(c_int, 0x0066);
pub const XKB_KEY_g = @as(c_int, 0x0067);
pub const XKB_KEY_h = @as(c_int, 0x0068);
pub const XKB_KEY_i = @as(c_int, 0x0069);
pub const XKB_KEY_j = @as(c_int, 0x006a);
pub const XKB_KEY_k = @as(c_int, 0x006b);
pub const XKB_KEY_l = @as(c_int, 0x006c);
pub const XKB_KEY_m = @as(c_int, 0x006d);
pub const XKB_KEY_n = @as(c_int, 0x006e);
pub const XKB_KEY_o = @as(c_int, 0x006f);
pub const XKB_KEY_p = @as(c_int, 0x0070);
pub const XKB_KEY_q = @as(c_int, 0x0071);
pub const XKB_KEY_r = @as(c_int, 0x0072);
pub const XKB_KEY_s = @as(c_int, 0x0073);
pub const XKB_KEY_t = @as(c_int, 0x0074);
pub const XKB_KEY_u = @as(c_int, 0x0075);
pub const XKB_KEY_v = @as(c_int, 0x0076);
pub const XKB_KEY_w = @as(c_int, 0x0077);
pub const XKB_KEY_x = @as(c_int, 0x0078);
pub const XKB_KEY_y = @as(c_int, 0x0079);
pub const XKB_KEY_z = @as(c_int, 0x007a);
pub const XKB_KEY_braceleft = @as(c_int, 0x007b);
pub const XKB_KEY_bar = @as(c_int, 0x007c);
pub const XKB_KEY_braceright = @as(c_int, 0x007d);
pub const XKB_KEY_asciitilde = @as(c_int, 0x007e);
pub const XKB_KEY_nobreakspace = @as(c_int, 0x00a0);
pub const XKB_KEY_exclamdown = @as(c_int, 0x00a1);
pub const XKB_KEY_cent = @as(c_int, 0x00a2);
pub const XKB_KEY_sterling = @as(c_int, 0x00a3);
pub const XKB_KEY_currency = @as(c_int, 0x00a4);
pub const XKB_KEY_yen = @as(c_int, 0x00a5);
pub const XKB_KEY_brokenbar = @as(c_int, 0x00a6);
pub const XKB_KEY_section = @as(c_int, 0x00a7);
pub const XKB_KEY_diaeresis = @as(c_int, 0x00a8);
pub const XKB_KEY_copyright = @as(c_int, 0x00a9);
pub const XKB_KEY_ordfeminine = @as(c_int, 0x00aa);
pub const XKB_KEY_guillemotleft = @as(c_int, 0x00ab);
pub const XKB_KEY_guillemetleft = @as(c_int, 0x00ab);
pub const XKB_KEY_notsign = @as(c_int, 0x00ac);
pub const XKB_KEY_hyphen = @as(c_int, 0x00ad);
pub const XKB_KEY_registered = @as(c_int, 0x00ae);
pub const XKB_KEY_macron = @as(c_int, 0x00af);
pub const XKB_KEY_degree = @as(c_int, 0x00b0);
pub const XKB_KEY_plusminus = @as(c_int, 0x00b1);
pub const XKB_KEY_twosuperior = @as(c_int, 0x00b2);
pub const XKB_KEY_threesuperior = @as(c_int, 0x00b3);
pub const XKB_KEY_acute = @as(c_int, 0x00b4);
pub const XKB_KEY_mu = @as(c_int, 0x00b5);
pub const XKB_KEY_paragraph = @as(c_int, 0x00b6);
pub const XKB_KEY_periodcentered = @as(c_int, 0x00b7);
pub const XKB_KEY_cedilla = @as(c_int, 0x00b8);
pub const XKB_KEY_onesuperior = @as(c_int, 0x00b9);
pub const XKB_KEY_masculine = @as(c_int, 0x00ba);
pub const XKB_KEY_ordmasculine = @as(c_int, 0x00ba);
pub const XKB_KEY_guillemotright = @as(c_int, 0x00bb);
pub const XKB_KEY_guillemetright = @as(c_int, 0x00bb);
pub const XKB_KEY_onequarter = @as(c_int, 0x00bc);
pub const XKB_KEY_onehalf = @as(c_int, 0x00bd);
pub const XKB_KEY_threequarters = @as(c_int, 0x00be);
pub const XKB_KEY_questiondown = @as(c_int, 0x00bf);
pub const XKB_KEY_Agrave = @as(c_int, 0x00c0);
pub const XKB_KEY_Aacute = @as(c_int, 0x00c1);
pub const XKB_KEY_Acircumflex = @as(c_int, 0x00c2);
pub const XKB_KEY_Atilde = @as(c_int, 0x00c3);
pub const XKB_KEY_Adiaeresis = @as(c_int, 0x00c4);
pub const XKB_KEY_Aring = @as(c_int, 0x00c5);
pub const XKB_KEY_AE = @as(c_int, 0x00c6);
pub const XKB_KEY_Ccedilla = @as(c_int, 0x00c7);
pub const XKB_KEY_Egrave = @as(c_int, 0x00c8);
pub const XKB_KEY_Eacute = @as(c_int, 0x00c9);
pub const XKB_KEY_Ecircumflex = @as(c_int, 0x00ca);
pub const XKB_KEY_Ediaeresis = @as(c_int, 0x00cb);
pub const XKB_KEY_Igrave = @as(c_int, 0x00cc);
pub const XKB_KEY_Iacute = @as(c_int, 0x00cd);
pub const XKB_KEY_Icircumflex = @as(c_int, 0x00ce);
pub const XKB_KEY_Idiaeresis = @as(c_int, 0x00cf);
pub const XKB_KEY_ETH = @as(c_int, 0x00d0);
pub const XKB_KEY_Eth = @as(c_int, 0x00d0);
pub const XKB_KEY_Ntilde = @as(c_int, 0x00d1);
pub const XKB_KEY_Ograve = @as(c_int, 0x00d2);
pub const XKB_KEY_Oacute = @as(c_int, 0x00d3);
pub const XKB_KEY_Ocircumflex = @as(c_int, 0x00d4);
pub const XKB_KEY_Otilde = @as(c_int, 0x00d5);
pub const XKB_KEY_Odiaeresis = @as(c_int, 0x00d6);
pub const XKB_KEY_multiply = @as(c_int, 0x00d7);
pub const XKB_KEY_Oslash = @as(c_int, 0x00d8);
pub const XKB_KEY_Ooblique = @as(c_int, 0x00d8);
pub const XKB_KEY_Ugrave = @as(c_int, 0x00d9);
pub const XKB_KEY_Uacute = @as(c_int, 0x00da);
pub const XKB_KEY_Ucircumflex = @as(c_int, 0x00db);
pub const XKB_KEY_Udiaeresis = @as(c_int, 0x00dc);
pub const XKB_KEY_Yacute = @as(c_int, 0x00dd);
pub const XKB_KEY_THORN = @as(c_int, 0x00de);
pub const XKB_KEY_Thorn = @as(c_int, 0x00de);
pub const XKB_KEY_ssharp = @as(c_int, 0x00df);
pub const XKB_KEY_agrave = @as(c_int, 0x00e0);
pub const XKB_KEY_aacute = @as(c_int, 0x00e1);
pub const XKB_KEY_acircumflex = @as(c_int, 0x00e2);
pub const XKB_KEY_atilde = @as(c_int, 0x00e3);
pub const XKB_KEY_adiaeresis = @as(c_int, 0x00e4);
pub const XKB_KEY_aring = @as(c_int, 0x00e5);
pub const XKB_KEY_ae = @as(c_int, 0x00e6);
pub const XKB_KEY_ccedilla = @as(c_int, 0x00e7);
pub const XKB_KEY_egrave = @as(c_int, 0x00e8);
pub const XKB_KEY_eacute = @as(c_int, 0x00e9);
pub const XKB_KEY_ecircumflex = @as(c_int, 0x00ea);
pub const XKB_KEY_ediaeresis = @as(c_int, 0x00eb);
pub const XKB_KEY_igrave = @as(c_int, 0x00ec);
pub const XKB_KEY_iacute = @as(c_int, 0x00ed);
pub const XKB_KEY_icircumflex = @as(c_int, 0x00ee);
pub const XKB_KEY_idiaeresis = @as(c_int, 0x00ef);
pub const XKB_KEY_eth = @as(c_int, 0x00f0);
pub const XKB_KEY_ntilde = @as(c_int, 0x00f1);
pub const XKB_KEY_ograve = @as(c_int, 0x00f2);
pub const XKB_KEY_oacute = @as(c_int, 0x00f3);
pub const XKB_KEY_ocircumflex = @as(c_int, 0x00f4);
pub const XKB_KEY_otilde = @as(c_int, 0x00f5);
pub const XKB_KEY_odiaeresis = @as(c_int, 0x00f6);
pub const XKB_KEY_division = @as(c_int, 0x00f7);
pub const XKB_KEY_oslash = @as(c_int, 0x00f8);
pub const XKB_KEY_ooblique = @as(c_int, 0x00f8);
pub const XKB_KEY_ugrave = @as(c_int, 0x00f9);
pub const XKB_KEY_uacute = @as(c_int, 0x00fa);
pub const XKB_KEY_ucircumflex = @as(c_int, 0x00fb);
pub const XKB_KEY_udiaeresis = @as(c_int, 0x00fc);
pub const XKB_KEY_yacute = @as(c_int, 0x00fd);
pub const XKB_KEY_thorn = @as(c_int, 0x00fe);
pub const XKB_KEY_ydiaeresis = @as(c_int, 0x00ff);
pub const XKB_KEY_Aogonek = @as(c_int, 0x01a1);
pub const XKB_KEY_breve = @as(c_int, 0x01a2);
pub const XKB_KEY_Lstroke = @as(c_int, 0x01a3);
pub const XKB_KEY_Lcaron = @as(c_int, 0x01a5);
pub const XKB_KEY_Sacute = @as(c_int, 0x01a6);
pub const XKB_KEY_Scaron = @as(c_int, 0x01a9);
pub const XKB_KEY_Scedilla = @as(c_int, 0x01aa);
pub const XKB_KEY_Tcaron = @as(c_int, 0x01ab);
pub const XKB_KEY_Zacute = @as(c_int, 0x01ac);
pub const XKB_KEY_Zcaron = @as(c_int, 0x01ae);
pub const XKB_KEY_Zabovedot = @as(c_int, 0x01af);
pub const XKB_KEY_aogonek = @as(c_int, 0x01b1);
pub const XKB_KEY_ogonek = @as(c_int, 0x01b2);
pub const XKB_KEY_lstroke = @as(c_int, 0x01b3);
pub const XKB_KEY_lcaron = @as(c_int, 0x01b5);
pub const XKB_KEY_sacute = @as(c_int, 0x01b6);
pub const XKB_KEY_caron = @as(c_int, 0x01b7);
pub const XKB_KEY_scaron = @as(c_int, 0x01b9);
pub const XKB_KEY_scedilla = @as(c_int, 0x01ba);
pub const XKB_KEY_tcaron = @as(c_int, 0x01bb);
pub const XKB_KEY_zacute = @as(c_int, 0x01bc);
pub const XKB_KEY_doubleacute = @as(c_int, 0x01bd);
pub const XKB_KEY_zcaron = @as(c_int, 0x01be);
pub const XKB_KEY_zabovedot = @as(c_int, 0x01bf);
pub const XKB_KEY_Racute = @as(c_int, 0x01c0);
pub const XKB_KEY_Abreve = @as(c_int, 0x01c3);
pub const XKB_KEY_Lacute = @as(c_int, 0x01c5);
pub const XKB_KEY_Cacute = @as(c_int, 0x01c6);
pub const XKB_KEY_Ccaron = @as(c_int, 0x01c8);
pub const XKB_KEY_Eogonek = @as(c_int, 0x01ca);
pub const XKB_KEY_Ecaron = @as(c_int, 0x01cc);
pub const XKB_KEY_Dcaron = @as(c_int, 0x01cf);
pub const XKB_KEY_Dstroke = @as(c_int, 0x01d0);
pub const XKB_KEY_Nacute = @as(c_int, 0x01d1);
pub const XKB_KEY_Ncaron = @as(c_int, 0x01d2);
pub const XKB_KEY_Odoubleacute = @as(c_int, 0x01d5);
pub const XKB_KEY_Rcaron = @as(c_int, 0x01d8);
pub const XKB_KEY_Uring = @as(c_int, 0x01d9);
pub const XKB_KEY_Udoubleacute = @as(c_int, 0x01db);
pub const XKB_KEY_Tcedilla = @as(c_int, 0x01de);
pub const XKB_KEY_racute = @as(c_int, 0x01e0);
pub const XKB_KEY_abreve = @as(c_int, 0x01e3);
pub const XKB_KEY_lacute = @as(c_int, 0x01e5);
pub const XKB_KEY_cacute = @as(c_int, 0x01e6);
pub const XKB_KEY_ccaron = @as(c_int, 0x01e8);
pub const XKB_KEY_eogonek = @as(c_int, 0x01ea);
pub const XKB_KEY_ecaron = @as(c_int, 0x01ec);
pub const XKB_KEY_dcaron = @as(c_int, 0x01ef);
pub const XKB_KEY_dstroke = @as(c_int, 0x01f0);
pub const XKB_KEY_nacute = @as(c_int, 0x01f1);
pub const XKB_KEY_ncaron = @as(c_int, 0x01f2);
pub const XKB_KEY_odoubleacute = @as(c_int, 0x01f5);
pub const XKB_KEY_rcaron = @as(c_int, 0x01f8);
pub const XKB_KEY_uring = @as(c_int, 0x01f9);
pub const XKB_KEY_udoubleacute = @as(c_int, 0x01fb);
pub const XKB_KEY_tcedilla = @as(c_int, 0x01fe);
pub const XKB_KEY_abovedot = @as(c_int, 0x01ff);
pub const XKB_KEY_Hstroke = @as(c_int, 0x02a1);
pub const XKB_KEY_Hcircumflex = @as(c_int, 0x02a6);
pub const XKB_KEY_Iabovedot = @as(c_int, 0x02a9);
pub const XKB_KEY_Gbreve = @as(c_int, 0x02ab);
pub const XKB_KEY_Jcircumflex = @as(c_int, 0x02ac);
pub const XKB_KEY_hstroke = @as(c_int, 0x02b1);
pub const XKB_KEY_hcircumflex = @as(c_int, 0x02b6);
pub const XKB_KEY_idotless = @as(c_int, 0x02b9);
pub const XKB_KEY_gbreve = @as(c_int, 0x02bb);
pub const XKB_KEY_jcircumflex = @as(c_int, 0x02bc);
pub const XKB_KEY_Cabovedot = @as(c_int, 0x02c5);
pub const XKB_KEY_Ccircumflex = @as(c_int, 0x02c6);
pub const XKB_KEY_Gabovedot = @as(c_int, 0x02d5);
pub const XKB_KEY_Gcircumflex = @as(c_int, 0x02d8);
pub const XKB_KEY_Ubreve = @as(c_int, 0x02dd);
pub const XKB_KEY_Scircumflex = @as(c_int, 0x02de);
pub const XKB_KEY_cabovedot = @as(c_int, 0x02e5);
pub const XKB_KEY_ccircumflex = @as(c_int, 0x02e6);
pub const XKB_KEY_gabovedot = @as(c_int, 0x02f5);
pub const XKB_KEY_gcircumflex = @as(c_int, 0x02f8);
pub const XKB_KEY_ubreve = @as(c_int, 0x02fd);
pub const XKB_KEY_scircumflex = @as(c_int, 0x02fe);
pub const XKB_KEY_kra = @as(c_int, 0x03a2);
pub const XKB_KEY_kappa = @as(c_int, 0x03a2);
pub const XKB_KEY_Rcedilla = @as(c_int, 0x03a3);
pub const XKB_KEY_Itilde = @as(c_int, 0x03a5);
pub const XKB_KEY_Lcedilla = @as(c_int, 0x03a6);
pub const XKB_KEY_Emacron = @as(c_int, 0x03aa);
pub const XKB_KEY_Gcedilla = @as(c_int, 0x03ab);
pub const XKB_KEY_Tslash = @as(c_int, 0x03ac);
pub const XKB_KEY_rcedilla = @as(c_int, 0x03b3);
pub const XKB_KEY_itilde = @as(c_int, 0x03b5);
pub const XKB_KEY_lcedilla = @as(c_int, 0x03b6);
pub const XKB_KEY_emacron = @as(c_int, 0x03ba);
pub const XKB_KEY_gcedilla = @as(c_int, 0x03bb);
pub const XKB_KEY_tslash = @as(c_int, 0x03bc);
pub const XKB_KEY_ENG = @as(c_int, 0x03bd);
pub const XKB_KEY_eng = @as(c_int, 0x03bf);
pub const XKB_KEY_Amacron = @as(c_int, 0x03c0);
pub const XKB_KEY_Iogonek = @as(c_int, 0x03c7);
pub const XKB_KEY_Eabovedot = @as(c_int, 0x03cc);
pub const XKB_KEY_Imacron = @as(c_int, 0x03cf);
pub const XKB_KEY_Ncedilla = @as(c_int, 0x03d1);
pub const XKB_KEY_Omacron = @as(c_int, 0x03d2);
pub const XKB_KEY_Kcedilla = @as(c_int, 0x03d3);
pub const XKB_KEY_Uogonek = @as(c_int, 0x03d9);
pub const XKB_KEY_Utilde = @as(c_int, 0x03dd);
pub const XKB_KEY_Umacron = @as(c_int, 0x03de);
pub const XKB_KEY_amacron = @as(c_int, 0x03e0);
pub const XKB_KEY_iogonek = @as(c_int, 0x03e7);
pub const XKB_KEY_eabovedot = @as(c_int, 0x03ec);
pub const XKB_KEY_imacron = @as(c_int, 0x03ef);
pub const XKB_KEY_ncedilla = @as(c_int, 0x03f1);
pub const XKB_KEY_omacron = @as(c_int, 0x03f2);
pub const XKB_KEY_kcedilla = @as(c_int, 0x03f3);
pub const XKB_KEY_uogonek = @as(c_int, 0x03f9);
pub const XKB_KEY_utilde = @as(c_int, 0x03fd);
pub const XKB_KEY_umacron = @as(c_int, 0x03fe);
pub const XKB_KEY_Wcircumflex = __helpers.promoteIntLiteral(c_int, 0x1000174, .hex);
pub const XKB_KEY_wcircumflex = __helpers.promoteIntLiteral(c_int, 0x1000175, .hex);
pub const XKB_KEY_Ycircumflex = __helpers.promoteIntLiteral(c_int, 0x1000176, .hex);
pub const XKB_KEY_ycircumflex = __helpers.promoteIntLiteral(c_int, 0x1000177, .hex);
pub const XKB_KEY_Babovedot = __helpers.promoteIntLiteral(c_int, 0x1001e02, .hex);
pub const XKB_KEY_babovedot = __helpers.promoteIntLiteral(c_int, 0x1001e03, .hex);
pub const XKB_KEY_Dabovedot = __helpers.promoteIntLiteral(c_int, 0x1001e0a, .hex);
pub const XKB_KEY_dabovedot = __helpers.promoteIntLiteral(c_int, 0x1001e0b, .hex);
pub const XKB_KEY_Fabovedot = __helpers.promoteIntLiteral(c_int, 0x1001e1e, .hex);
pub const XKB_KEY_fabovedot = __helpers.promoteIntLiteral(c_int, 0x1001e1f, .hex);
pub const XKB_KEY_Mabovedot = __helpers.promoteIntLiteral(c_int, 0x1001e40, .hex);
pub const XKB_KEY_mabovedot = __helpers.promoteIntLiteral(c_int, 0x1001e41, .hex);
pub const XKB_KEY_Pabovedot = __helpers.promoteIntLiteral(c_int, 0x1001e56, .hex);
pub const XKB_KEY_pabovedot = __helpers.promoteIntLiteral(c_int, 0x1001e57, .hex);
pub const XKB_KEY_Sabovedot = __helpers.promoteIntLiteral(c_int, 0x1001e60, .hex);
pub const XKB_KEY_sabovedot = __helpers.promoteIntLiteral(c_int, 0x1001e61, .hex);
pub const XKB_KEY_Tabovedot = __helpers.promoteIntLiteral(c_int, 0x1001e6a, .hex);
pub const XKB_KEY_tabovedot = __helpers.promoteIntLiteral(c_int, 0x1001e6b, .hex);
pub const XKB_KEY_Wgrave = __helpers.promoteIntLiteral(c_int, 0x1001e80, .hex);
pub const XKB_KEY_wgrave = __helpers.promoteIntLiteral(c_int, 0x1001e81, .hex);
pub const XKB_KEY_Wacute = __helpers.promoteIntLiteral(c_int, 0x1001e82, .hex);
pub const XKB_KEY_wacute = __helpers.promoteIntLiteral(c_int, 0x1001e83, .hex);
pub const XKB_KEY_Wdiaeresis = __helpers.promoteIntLiteral(c_int, 0x1001e84, .hex);
pub const XKB_KEY_wdiaeresis = __helpers.promoteIntLiteral(c_int, 0x1001e85, .hex);
pub const XKB_KEY_Ygrave = __helpers.promoteIntLiteral(c_int, 0x1001ef2, .hex);
pub const XKB_KEY_ygrave = __helpers.promoteIntLiteral(c_int, 0x1001ef3, .hex);
pub const XKB_KEY_OE = @as(c_int, 0x13bc);
pub const XKB_KEY_oe = @as(c_int, 0x13bd);
pub const XKB_KEY_Ydiaeresis = @as(c_int, 0x13be);
pub const XKB_KEY_overline = @as(c_int, 0x047e);
pub const XKB_KEY_kana_fullstop = @as(c_int, 0x04a1);
pub const XKB_KEY_kana_openingbracket = @as(c_int, 0x04a2);
pub const XKB_KEY_kana_closingbracket = @as(c_int, 0x04a3);
pub const XKB_KEY_kana_comma = @as(c_int, 0x04a4);
pub const XKB_KEY_kana_conjunctive = @as(c_int, 0x04a5);
pub const XKB_KEY_kana_middledot = @as(c_int, 0x04a5);
pub const XKB_KEY_kana_WO = @as(c_int, 0x04a6);
pub const XKB_KEY_kana_a = @as(c_int, 0x04a7);
pub const XKB_KEY_kana_i = @as(c_int, 0x04a8);
pub const XKB_KEY_kana_u = @as(c_int, 0x04a9);
pub const XKB_KEY_kana_e = @as(c_int, 0x04aa);
pub const XKB_KEY_kana_o = @as(c_int, 0x04ab);
pub const XKB_KEY_kana_ya = @as(c_int, 0x04ac);
pub const XKB_KEY_kana_yu = @as(c_int, 0x04ad);
pub const XKB_KEY_kana_yo = @as(c_int, 0x04ae);
pub const XKB_KEY_kana_tsu = @as(c_int, 0x04af);
pub const XKB_KEY_kana_tu = @as(c_int, 0x04af);
pub const XKB_KEY_prolongedsound = @as(c_int, 0x04b0);
pub const XKB_KEY_kana_A = @as(c_int, 0x04b1);
pub const XKB_KEY_kana_I = @as(c_int, 0x04b2);
pub const XKB_KEY_kana_U = @as(c_int, 0x04b3);
pub const XKB_KEY_kana_E = @as(c_int, 0x04b4);
pub const XKB_KEY_kana_O = @as(c_int, 0x04b5);
pub const XKB_KEY_kana_KA = @as(c_int, 0x04b6);
pub const XKB_KEY_kana_KI = @as(c_int, 0x04b7);
pub const XKB_KEY_kana_KU = @as(c_int, 0x04b8);
pub const XKB_KEY_kana_KE = @as(c_int, 0x04b9);
pub const XKB_KEY_kana_KO = @as(c_int, 0x04ba);
pub const XKB_KEY_kana_SA = @as(c_int, 0x04bb);
pub const XKB_KEY_kana_SHI = @as(c_int, 0x04bc);
pub const XKB_KEY_kana_SU = @as(c_int, 0x04bd);
pub const XKB_KEY_kana_SE = @as(c_int, 0x04be);
pub const XKB_KEY_kana_SO = @as(c_int, 0x04bf);
pub const XKB_KEY_kana_TA = @as(c_int, 0x04c0);
pub const XKB_KEY_kana_CHI = @as(c_int, 0x04c1);
pub const XKB_KEY_kana_TI = @as(c_int, 0x04c1);
pub const XKB_KEY_kana_TSU = @as(c_int, 0x04c2);
pub const XKB_KEY_kana_TU = @as(c_int, 0x04c2);
pub const XKB_KEY_kana_TE = @as(c_int, 0x04c3);
pub const XKB_KEY_kana_TO = @as(c_int, 0x04c4);
pub const XKB_KEY_kana_NA = @as(c_int, 0x04c5);
pub const XKB_KEY_kana_NI = @as(c_int, 0x04c6);
pub const XKB_KEY_kana_NU = @as(c_int, 0x04c7);
pub const XKB_KEY_kana_NE = @as(c_int, 0x04c8);
pub const XKB_KEY_kana_NO = @as(c_int, 0x04c9);
pub const XKB_KEY_kana_HA = @as(c_int, 0x04ca);
pub const XKB_KEY_kana_HI = @as(c_int, 0x04cb);
pub const XKB_KEY_kana_FU = @as(c_int, 0x04cc);
pub const XKB_KEY_kana_HU = @as(c_int, 0x04cc);
pub const XKB_KEY_kana_HE = @as(c_int, 0x04cd);
pub const XKB_KEY_kana_HO = @as(c_int, 0x04ce);
pub const XKB_KEY_kana_MA = @as(c_int, 0x04cf);
pub const XKB_KEY_kana_MI = @as(c_int, 0x04d0);
pub const XKB_KEY_kana_MU = @as(c_int, 0x04d1);
pub const XKB_KEY_kana_ME = @as(c_int, 0x04d2);
pub const XKB_KEY_kana_MO = @as(c_int, 0x04d3);
pub const XKB_KEY_kana_YA = @as(c_int, 0x04d4);
pub const XKB_KEY_kana_YU = @as(c_int, 0x04d5);
pub const XKB_KEY_kana_YO = @as(c_int, 0x04d6);
pub const XKB_KEY_kana_RA = @as(c_int, 0x04d7);
pub const XKB_KEY_kana_RI = @as(c_int, 0x04d8);
pub const XKB_KEY_kana_RU = @as(c_int, 0x04d9);
pub const XKB_KEY_kana_RE = @as(c_int, 0x04da);
pub const XKB_KEY_kana_RO = @as(c_int, 0x04db);
pub const XKB_KEY_kana_WA = @as(c_int, 0x04dc);
pub const XKB_KEY_kana_N = @as(c_int, 0x04dd);
pub const XKB_KEY_voicedsound = @as(c_int, 0x04de);
pub const XKB_KEY_semivoicedsound = @as(c_int, 0x04df);
pub const XKB_KEY_kana_switch = __helpers.promoteIntLiteral(c_int, 0xff7e, .hex);
pub const XKB_KEY_Farsi_0 = __helpers.promoteIntLiteral(c_int, 0x10006f0, .hex);
pub const XKB_KEY_Farsi_1 = __helpers.promoteIntLiteral(c_int, 0x10006f1, .hex);
pub const XKB_KEY_Farsi_2 = __helpers.promoteIntLiteral(c_int, 0x10006f2, .hex);
pub const XKB_KEY_Farsi_3 = __helpers.promoteIntLiteral(c_int, 0x10006f3, .hex);
pub const XKB_KEY_Farsi_4 = __helpers.promoteIntLiteral(c_int, 0x10006f4, .hex);
pub const XKB_KEY_Farsi_5 = __helpers.promoteIntLiteral(c_int, 0x10006f5, .hex);
pub const XKB_KEY_Farsi_6 = __helpers.promoteIntLiteral(c_int, 0x10006f6, .hex);
pub const XKB_KEY_Farsi_7 = __helpers.promoteIntLiteral(c_int, 0x10006f7, .hex);
pub const XKB_KEY_Farsi_8 = __helpers.promoteIntLiteral(c_int, 0x10006f8, .hex);
pub const XKB_KEY_Farsi_9 = __helpers.promoteIntLiteral(c_int, 0x10006f9, .hex);
pub const XKB_KEY_Arabic_percent = __helpers.promoteIntLiteral(c_int, 0x100066a, .hex);
pub const XKB_KEY_Arabic_superscript_alef = __helpers.promoteIntLiteral(c_int, 0x1000670, .hex);
pub const XKB_KEY_Arabic_tteh = __helpers.promoteIntLiteral(c_int, 0x1000679, .hex);
pub const XKB_KEY_Arabic_peh = __helpers.promoteIntLiteral(c_int, 0x100067e, .hex);
pub const XKB_KEY_Arabic_tcheh = __helpers.promoteIntLiteral(c_int, 0x1000686, .hex);
pub const XKB_KEY_Arabic_ddal = __helpers.promoteIntLiteral(c_int, 0x1000688, .hex);
pub const XKB_KEY_Arabic_rreh = __helpers.promoteIntLiteral(c_int, 0x1000691, .hex);
pub const XKB_KEY_Arabic_comma = @as(c_int, 0x05ac);
pub const XKB_KEY_Arabic_fullstop = __helpers.promoteIntLiteral(c_int, 0x10006d4, .hex);
pub const XKB_KEY_Arabic_0 = __helpers.promoteIntLiteral(c_int, 0x1000660, .hex);
pub const XKB_KEY_Arabic_1 = __helpers.promoteIntLiteral(c_int, 0x1000661, .hex);
pub const XKB_KEY_Arabic_2 = __helpers.promoteIntLiteral(c_int, 0x1000662, .hex);
pub const XKB_KEY_Arabic_3 = __helpers.promoteIntLiteral(c_int, 0x1000663, .hex);
pub const XKB_KEY_Arabic_4 = __helpers.promoteIntLiteral(c_int, 0x1000664, .hex);
pub const XKB_KEY_Arabic_5 = __helpers.promoteIntLiteral(c_int, 0x1000665, .hex);
pub const XKB_KEY_Arabic_6 = __helpers.promoteIntLiteral(c_int, 0x1000666, .hex);
pub const XKB_KEY_Arabic_7 = __helpers.promoteIntLiteral(c_int, 0x1000667, .hex);
pub const XKB_KEY_Arabic_8 = __helpers.promoteIntLiteral(c_int, 0x1000668, .hex);
pub const XKB_KEY_Arabic_9 = __helpers.promoteIntLiteral(c_int, 0x1000669, .hex);
pub const XKB_KEY_Arabic_semicolon = @as(c_int, 0x05bb);
pub const XKB_KEY_Arabic_question_mark = @as(c_int, 0x05bf);
pub const XKB_KEY_Arabic_hamza = @as(c_int, 0x05c1);
pub const XKB_KEY_Arabic_maddaonalef = @as(c_int, 0x05c2);
pub const XKB_KEY_Arabic_hamzaonalef = @as(c_int, 0x05c3);
pub const XKB_KEY_Arabic_hamzaonwaw = @as(c_int, 0x05c4);
pub const XKB_KEY_Arabic_hamzaunderalef = @as(c_int, 0x05c5);
pub const XKB_KEY_Arabic_hamzaonyeh = @as(c_int, 0x05c6);
pub const XKB_KEY_Arabic_alef = @as(c_int, 0x05c7);
pub const XKB_KEY_Arabic_beh = @as(c_int, 0x05c8);
pub const XKB_KEY_Arabic_tehmarbuta = @as(c_int, 0x05c9);
pub const XKB_KEY_Arabic_teh = @as(c_int, 0x05ca);
pub const XKB_KEY_Arabic_theh = @as(c_int, 0x05cb);
pub const XKB_KEY_Arabic_jeem = @as(c_int, 0x05cc);
pub const XKB_KEY_Arabic_hah = @as(c_int, 0x05cd);
pub const XKB_KEY_Arabic_khah = @as(c_int, 0x05ce);
pub const XKB_KEY_Arabic_dal = @as(c_int, 0x05cf);
pub const XKB_KEY_Arabic_thal = @as(c_int, 0x05d0);
pub const XKB_KEY_Arabic_ra = @as(c_int, 0x05d1);
pub const XKB_KEY_Arabic_zain = @as(c_int, 0x05d2);
pub const XKB_KEY_Arabic_seen = @as(c_int, 0x05d3);
pub const XKB_KEY_Arabic_sheen = @as(c_int, 0x05d4);
pub const XKB_KEY_Arabic_sad = @as(c_int, 0x05d5);
pub const XKB_KEY_Arabic_dad = @as(c_int, 0x05d6);
pub const XKB_KEY_Arabic_tah = @as(c_int, 0x05d7);
pub const XKB_KEY_Arabic_zah = @as(c_int, 0x05d8);
pub const XKB_KEY_Arabic_ain = @as(c_int, 0x05d9);
pub const XKB_KEY_Arabic_ghain = @as(c_int, 0x05da);
pub const XKB_KEY_Arabic_tatweel = @as(c_int, 0x05e0);
pub const XKB_KEY_Arabic_feh = @as(c_int, 0x05e1);
pub const XKB_KEY_Arabic_qaf = @as(c_int, 0x05e2);
pub const XKB_KEY_Arabic_kaf = @as(c_int, 0x05e3);
pub const XKB_KEY_Arabic_lam = @as(c_int, 0x05e4);
pub const XKB_KEY_Arabic_meem = @as(c_int, 0x05e5);
pub const XKB_KEY_Arabic_noon = @as(c_int, 0x05e6);
pub const XKB_KEY_Arabic_ha = @as(c_int, 0x05e7);
pub const XKB_KEY_Arabic_heh = @as(c_int, 0x05e7);
pub const XKB_KEY_Arabic_waw = @as(c_int, 0x05e8);
pub const XKB_KEY_Arabic_alefmaksura = @as(c_int, 0x05e9);
pub const XKB_KEY_Arabic_yeh = @as(c_int, 0x05ea);
pub const XKB_KEY_Arabic_fathatan = @as(c_int, 0x05eb);
pub const XKB_KEY_Arabic_dammatan = @as(c_int, 0x05ec);
pub const XKB_KEY_Arabic_kasratan = @as(c_int, 0x05ed);
pub const XKB_KEY_Arabic_fatha = @as(c_int, 0x05ee);
pub const XKB_KEY_Arabic_damma = @as(c_int, 0x05ef);
pub const XKB_KEY_Arabic_kasra = @as(c_int, 0x05f0);
pub const XKB_KEY_Arabic_shadda = @as(c_int, 0x05f1);
pub const XKB_KEY_Arabic_sukun = @as(c_int, 0x05f2);
pub const XKB_KEY_Arabic_madda_above = __helpers.promoteIntLiteral(c_int, 0x1000653, .hex);
pub const XKB_KEY_Arabic_hamza_above = __helpers.promoteIntLiteral(c_int, 0x1000654, .hex);
pub const XKB_KEY_Arabic_hamza_below = __helpers.promoteIntLiteral(c_int, 0x1000655, .hex);
pub const XKB_KEY_Arabic_jeh = __helpers.promoteIntLiteral(c_int, 0x1000698, .hex);
pub const XKB_KEY_Arabic_veh = __helpers.promoteIntLiteral(c_int, 0x10006a4, .hex);
pub const XKB_KEY_Arabic_keheh = __helpers.promoteIntLiteral(c_int, 0x10006a9, .hex);
pub const XKB_KEY_Arabic_gaf = __helpers.promoteIntLiteral(c_int, 0x10006af, .hex);
pub const XKB_KEY_Arabic_noon_ghunna = __helpers.promoteIntLiteral(c_int, 0x10006ba, .hex);
pub const XKB_KEY_Arabic_heh_doachashmee = __helpers.promoteIntLiteral(c_int, 0x10006be, .hex);
pub const XKB_KEY_Farsi_yeh = __helpers.promoteIntLiteral(c_int, 0x10006cc, .hex);
pub const XKB_KEY_Arabic_farsi_yeh = __helpers.promoteIntLiteral(c_int, 0x10006cc, .hex);
pub const XKB_KEY_Arabic_yeh_baree = __helpers.promoteIntLiteral(c_int, 0x10006d2, .hex);
pub const XKB_KEY_Arabic_heh_goal = __helpers.promoteIntLiteral(c_int, 0x10006c1, .hex);
pub const XKB_KEY_Arabic_switch = __helpers.promoteIntLiteral(c_int, 0xff7e, .hex);
pub const XKB_KEY_Cyrillic_GHE_bar = __helpers.promoteIntLiteral(c_int, 0x1000492, .hex);
pub const XKB_KEY_Cyrillic_ghe_bar = __helpers.promoteIntLiteral(c_int, 0x1000493, .hex);
pub const XKB_KEY_Cyrillic_ZHE_descender = __helpers.promoteIntLiteral(c_int, 0x1000496, .hex);
pub const XKB_KEY_Cyrillic_zhe_descender = __helpers.promoteIntLiteral(c_int, 0x1000497, .hex);
pub const XKB_KEY_Cyrillic_KA_descender = __helpers.promoteIntLiteral(c_int, 0x100049a, .hex);
pub const XKB_KEY_Cyrillic_ka_descender = __helpers.promoteIntLiteral(c_int, 0x100049b, .hex);
pub const XKB_KEY_Cyrillic_KA_vertstroke = __helpers.promoteIntLiteral(c_int, 0x100049c, .hex);
pub const XKB_KEY_Cyrillic_ka_vertstroke = __helpers.promoteIntLiteral(c_int, 0x100049d, .hex);
pub const XKB_KEY_Cyrillic_EN_descender = __helpers.promoteIntLiteral(c_int, 0x10004a2, .hex);
pub const XKB_KEY_Cyrillic_en_descender = __helpers.promoteIntLiteral(c_int, 0x10004a3, .hex);
pub const XKB_KEY_Cyrillic_U_straight = __helpers.promoteIntLiteral(c_int, 0x10004ae, .hex);
pub const XKB_KEY_Cyrillic_u_straight = __helpers.promoteIntLiteral(c_int, 0x10004af, .hex);
pub const XKB_KEY_Cyrillic_U_straight_bar = __helpers.promoteIntLiteral(c_int, 0x10004b0, .hex);
pub const XKB_KEY_Cyrillic_u_straight_bar = __helpers.promoteIntLiteral(c_int, 0x10004b1, .hex);
pub const XKB_KEY_Cyrillic_HA_descender = __helpers.promoteIntLiteral(c_int, 0x10004b2, .hex);
pub const XKB_KEY_Cyrillic_ha_descender = __helpers.promoteIntLiteral(c_int, 0x10004b3, .hex);
pub const XKB_KEY_Cyrillic_CHE_descender = __helpers.promoteIntLiteral(c_int, 0x10004b6, .hex);
pub const XKB_KEY_Cyrillic_che_descender = __helpers.promoteIntLiteral(c_int, 0x10004b7, .hex);
pub const XKB_KEY_Cyrillic_CHE_vertstroke = __helpers.promoteIntLiteral(c_int, 0x10004b8, .hex);
pub const XKB_KEY_Cyrillic_che_vertstroke = __helpers.promoteIntLiteral(c_int, 0x10004b9, .hex);
pub const XKB_KEY_Cyrillic_SHHA = __helpers.promoteIntLiteral(c_int, 0x10004ba, .hex);
pub const XKB_KEY_Cyrillic_shha = __helpers.promoteIntLiteral(c_int, 0x10004bb, .hex);
pub const XKB_KEY_Cyrillic_SCHWA = __helpers.promoteIntLiteral(c_int, 0x10004d8, .hex);
pub const XKB_KEY_Cyrillic_schwa = __helpers.promoteIntLiteral(c_int, 0x10004d9, .hex);
pub const XKB_KEY_Cyrillic_I_macron = __helpers.promoteIntLiteral(c_int, 0x10004e2, .hex);
pub const XKB_KEY_Cyrillic_i_macron = __helpers.promoteIntLiteral(c_int, 0x10004e3, .hex);
pub const XKB_KEY_Cyrillic_O_bar = __helpers.promoteIntLiteral(c_int, 0x10004e8, .hex);
pub const XKB_KEY_Cyrillic_o_bar = __helpers.promoteIntLiteral(c_int, 0x10004e9, .hex);
pub const XKB_KEY_Cyrillic_U_macron = __helpers.promoteIntLiteral(c_int, 0x10004ee, .hex);
pub const XKB_KEY_Cyrillic_u_macron = __helpers.promoteIntLiteral(c_int, 0x10004ef, .hex);
pub const XKB_KEY_Serbian_dje = @as(c_int, 0x06a1);
pub const XKB_KEY_Macedonia_gje = @as(c_int, 0x06a2);
pub const XKB_KEY_Cyrillic_io = @as(c_int, 0x06a3);
pub const XKB_KEY_Ukrainian_ie = @as(c_int, 0x06a4);
pub const XKB_KEY_Ukranian_je = @as(c_int, 0x06a4);
pub const XKB_KEY_Macedonia_dse = @as(c_int, 0x06a5);
pub const XKB_KEY_Ukrainian_i = @as(c_int, 0x06a6);
pub const XKB_KEY_Ukranian_i = @as(c_int, 0x06a6);
pub const XKB_KEY_Ukrainian_yi = @as(c_int, 0x06a7);
pub const XKB_KEY_Ukranian_yi = @as(c_int, 0x06a7);
pub const XKB_KEY_Cyrillic_je = @as(c_int, 0x06a8);
pub const XKB_KEY_Serbian_je = @as(c_int, 0x06a8);
pub const XKB_KEY_Cyrillic_lje = @as(c_int, 0x06a9);
pub const XKB_KEY_Serbian_lje = @as(c_int, 0x06a9);
pub const XKB_KEY_Cyrillic_nje = @as(c_int, 0x06aa);
pub const XKB_KEY_Serbian_nje = @as(c_int, 0x06aa);
pub const XKB_KEY_Serbian_tshe = @as(c_int, 0x06ab);
pub const XKB_KEY_Macedonia_kje = @as(c_int, 0x06ac);
pub const XKB_KEY_Ukrainian_ghe_with_upturn = @as(c_int, 0x06ad);
pub const XKB_KEY_Byelorussian_shortu = @as(c_int, 0x06ae);
pub const XKB_KEY_Cyrillic_dzhe = @as(c_int, 0x06af);
pub const XKB_KEY_Serbian_dze = @as(c_int, 0x06af);
pub const XKB_KEY_numerosign = @as(c_int, 0x06b0);
pub const XKB_KEY_Serbian_DJE = @as(c_int, 0x06b1);
pub const XKB_KEY_Macedonia_GJE = @as(c_int, 0x06b2);
pub const XKB_KEY_Cyrillic_IO = @as(c_int, 0x06b3);
pub const XKB_KEY_Ukrainian_IE = @as(c_int, 0x06b4);
pub const XKB_KEY_Ukranian_JE = @as(c_int, 0x06b4);
pub const XKB_KEY_Macedonia_DSE = @as(c_int, 0x06b5);
pub const XKB_KEY_Ukrainian_I = @as(c_int, 0x06b6);
pub const XKB_KEY_Ukranian_I = @as(c_int, 0x06b6);
pub const XKB_KEY_Ukrainian_YI = @as(c_int, 0x06b7);
pub const XKB_KEY_Ukranian_YI = @as(c_int, 0x06b7);
pub const XKB_KEY_Cyrillic_JE = @as(c_int, 0x06b8);
pub const XKB_KEY_Serbian_JE = @as(c_int, 0x06b8);
pub const XKB_KEY_Cyrillic_LJE = @as(c_int, 0x06b9);
pub const XKB_KEY_Serbian_LJE = @as(c_int, 0x06b9);
pub const XKB_KEY_Cyrillic_NJE = @as(c_int, 0x06ba);
pub const XKB_KEY_Serbian_NJE = @as(c_int, 0x06ba);
pub const XKB_KEY_Serbian_TSHE = @as(c_int, 0x06bb);
pub const XKB_KEY_Macedonia_KJE = @as(c_int, 0x06bc);
pub const XKB_KEY_Ukrainian_GHE_WITH_UPTURN = @as(c_int, 0x06bd);
pub const XKB_KEY_Byelorussian_SHORTU = @as(c_int, 0x06be);
pub const XKB_KEY_Cyrillic_DZHE = @as(c_int, 0x06bf);
pub const XKB_KEY_Serbian_DZE = @as(c_int, 0x06bf);
pub const XKB_KEY_Cyrillic_yu = @as(c_int, 0x06c0);
pub const XKB_KEY_Cyrillic_a = @as(c_int, 0x06c1);
pub const XKB_KEY_Cyrillic_be = @as(c_int, 0x06c2);
pub const XKB_KEY_Cyrillic_tse = @as(c_int, 0x06c3);
pub const XKB_KEY_Cyrillic_de = @as(c_int, 0x06c4);
pub const XKB_KEY_Cyrillic_ie = @as(c_int, 0x06c5);
pub const XKB_KEY_Cyrillic_ef = @as(c_int, 0x06c6);
pub const XKB_KEY_Cyrillic_ghe = @as(c_int, 0x06c7);
pub const XKB_KEY_Cyrillic_ha = @as(c_int, 0x06c8);
pub const XKB_KEY_Cyrillic_i = @as(c_int, 0x06c9);
pub const XKB_KEY_Cyrillic_shorti = @as(c_int, 0x06ca);
pub const XKB_KEY_Cyrillic_ka = @as(c_int, 0x06cb);
pub const XKB_KEY_Cyrillic_el = @as(c_int, 0x06cc);
pub const XKB_KEY_Cyrillic_em = @as(c_int, 0x06cd);
pub const XKB_KEY_Cyrillic_en = @as(c_int, 0x06ce);
pub const XKB_KEY_Cyrillic_o = @as(c_int, 0x06cf);
pub const XKB_KEY_Cyrillic_pe = @as(c_int, 0x06d0);
pub const XKB_KEY_Cyrillic_ya = @as(c_int, 0x06d1);
pub const XKB_KEY_Cyrillic_er = @as(c_int, 0x06d2);
pub const XKB_KEY_Cyrillic_es = @as(c_int, 0x06d3);
pub const XKB_KEY_Cyrillic_te = @as(c_int, 0x06d4);
pub const XKB_KEY_Cyrillic_u = @as(c_int, 0x06d5);
pub const XKB_KEY_Cyrillic_zhe = @as(c_int, 0x06d6);
pub const XKB_KEY_Cyrillic_ve = @as(c_int, 0x06d7);
pub const XKB_KEY_Cyrillic_softsign = @as(c_int, 0x06d8);
pub const XKB_KEY_Cyrillic_yeru = @as(c_int, 0x06d9);
pub const XKB_KEY_Cyrillic_ze = @as(c_int, 0x06da);
pub const XKB_KEY_Cyrillic_sha = @as(c_int, 0x06db);
pub const XKB_KEY_Cyrillic_e = @as(c_int, 0x06dc);
pub const XKB_KEY_Cyrillic_shcha = @as(c_int, 0x06dd);
pub const XKB_KEY_Cyrillic_che = @as(c_int, 0x06de);
pub const XKB_KEY_Cyrillic_hardsign = @as(c_int, 0x06df);
pub const XKB_KEY_Cyrillic_YU = @as(c_int, 0x06e0);
pub const XKB_KEY_Cyrillic_A = @as(c_int, 0x06e1);
pub const XKB_KEY_Cyrillic_BE = @as(c_int, 0x06e2);
pub const XKB_KEY_Cyrillic_TSE = @as(c_int, 0x06e3);
pub const XKB_KEY_Cyrillic_DE = @as(c_int, 0x06e4);
pub const XKB_KEY_Cyrillic_IE = @as(c_int, 0x06e5);
pub const XKB_KEY_Cyrillic_EF = @as(c_int, 0x06e6);
pub const XKB_KEY_Cyrillic_GHE = @as(c_int, 0x06e7);
pub const XKB_KEY_Cyrillic_HA = @as(c_int, 0x06e8);
pub const XKB_KEY_Cyrillic_I = @as(c_int, 0x06e9);
pub const XKB_KEY_Cyrillic_SHORTI = @as(c_int, 0x06ea);
pub const XKB_KEY_Cyrillic_KA = @as(c_int, 0x06eb);
pub const XKB_KEY_Cyrillic_EL = @as(c_int, 0x06ec);
pub const XKB_KEY_Cyrillic_EM = @as(c_int, 0x06ed);
pub const XKB_KEY_Cyrillic_EN = @as(c_int, 0x06ee);
pub const XKB_KEY_Cyrillic_O = @as(c_int, 0x06ef);
pub const XKB_KEY_Cyrillic_PE = @as(c_int, 0x06f0);
pub const XKB_KEY_Cyrillic_YA = @as(c_int, 0x06f1);
pub const XKB_KEY_Cyrillic_ER = @as(c_int, 0x06f2);
pub const XKB_KEY_Cyrillic_ES = @as(c_int, 0x06f3);
pub const XKB_KEY_Cyrillic_TE = @as(c_int, 0x06f4);
pub const XKB_KEY_Cyrillic_U = @as(c_int, 0x06f5);
pub const XKB_KEY_Cyrillic_ZHE = @as(c_int, 0x06f6);
pub const XKB_KEY_Cyrillic_VE = @as(c_int, 0x06f7);
pub const XKB_KEY_Cyrillic_SOFTSIGN = @as(c_int, 0x06f8);
pub const XKB_KEY_Cyrillic_YERU = @as(c_int, 0x06f9);
pub const XKB_KEY_Cyrillic_ZE = @as(c_int, 0x06fa);
pub const XKB_KEY_Cyrillic_SHA = @as(c_int, 0x06fb);
pub const XKB_KEY_Cyrillic_E = @as(c_int, 0x06fc);
pub const XKB_KEY_Cyrillic_SHCHA = @as(c_int, 0x06fd);
pub const XKB_KEY_Cyrillic_CHE = @as(c_int, 0x06fe);
pub const XKB_KEY_Cyrillic_HARDSIGN = @as(c_int, 0x06ff);
pub const XKB_KEY_Greek_ALPHAaccent = @as(c_int, 0x07a1);
pub const XKB_KEY_Greek_EPSILONaccent = @as(c_int, 0x07a2);
pub const XKB_KEY_Greek_ETAaccent = @as(c_int, 0x07a3);
pub const XKB_KEY_Greek_IOTAaccent = @as(c_int, 0x07a4);
pub const XKB_KEY_Greek_IOTAdieresis = @as(c_int, 0x07a5);
pub const XKB_KEY_Greek_IOTAdiaeresis = @as(c_int, 0x07a5);
pub const XKB_KEY_Greek_OMICRONaccent = @as(c_int, 0x07a7);
pub const XKB_KEY_Greek_UPSILONaccent = @as(c_int, 0x07a8);
pub const XKB_KEY_Greek_UPSILONdieresis = @as(c_int, 0x07a9);
pub const XKB_KEY_Greek_OMEGAaccent = @as(c_int, 0x07ab);
pub const XKB_KEY_Greek_accentdieresis = @as(c_int, 0x07ae);
pub const XKB_KEY_Greek_horizbar = @as(c_int, 0x07af);
pub const XKB_KEY_Greek_alphaaccent = @as(c_int, 0x07b1);
pub const XKB_KEY_Greek_epsilonaccent = @as(c_int, 0x07b2);
pub const XKB_KEY_Greek_etaaccent = @as(c_int, 0x07b3);
pub const XKB_KEY_Greek_iotaaccent = @as(c_int, 0x07b4);
pub const XKB_KEY_Greek_iotadieresis = @as(c_int, 0x07b5);
pub const XKB_KEY_Greek_iotaaccentdieresis = @as(c_int, 0x07b6);
pub const XKB_KEY_Greek_omicronaccent = @as(c_int, 0x07b7);
pub const XKB_KEY_Greek_upsilonaccent = @as(c_int, 0x07b8);
pub const XKB_KEY_Greek_upsilondieresis = @as(c_int, 0x07b9);
pub const XKB_KEY_Greek_upsilonaccentdieresis = @as(c_int, 0x07ba);
pub const XKB_KEY_Greek_omegaaccent = @as(c_int, 0x07bb);
pub const XKB_KEY_Greek_ALPHA = @as(c_int, 0x07c1);
pub const XKB_KEY_Greek_BETA = @as(c_int, 0x07c2);
pub const XKB_KEY_Greek_GAMMA = @as(c_int, 0x07c3);
pub const XKB_KEY_Greek_DELTA = @as(c_int, 0x07c4);
pub const XKB_KEY_Greek_EPSILON = @as(c_int, 0x07c5);
pub const XKB_KEY_Greek_ZETA = @as(c_int, 0x07c6);
pub const XKB_KEY_Greek_ETA = @as(c_int, 0x07c7);
pub const XKB_KEY_Greek_THETA = @as(c_int, 0x07c8);
pub const XKB_KEY_Greek_IOTA = @as(c_int, 0x07c9);
pub const XKB_KEY_Greek_KAPPA = @as(c_int, 0x07ca);
pub const XKB_KEY_Greek_LAMDA = @as(c_int, 0x07cb);
pub const XKB_KEY_Greek_LAMBDA = @as(c_int, 0x07cb);
pub const XKB_KEY_Greek_MU = @as(c_int, 0x07cc);
pub const XKB_KEY_Greek_NU = @as(c_int, 0x07cd);
pub const XKB_KEY_Greek_XI = @as(c_int, 0x07ce);
pub const XKB_KEY_Greek_OMICRON = @as(c_int, 0x07cf);
pub const XKB_KEY_Greek_PI = @as(c_int, 0x07d0);
pub const XKB_KEY_Greek_RHO = @as(c_int, 0x07d1);
pub const XKB_KEY_Greek_SIGMA = @as(c_int, 0x07d2);
pub const XKB_KEY_Greek_TAU = @as(c_int, 0x07d4);
pub const XKB_KEY_Greek_UPSILON = @as(c_int, 0x07d5);
pub const XKB_KEY_Greek_PHI = @as(c_int, 0x07d6);
pub const XKB_KEY_Greek_CHI = @as(c_int, 0x07d7);
pub const XKB_KEY_Greek_PSI = @as(c_int, 0x07d8);
pub const XKB_KEY_Greek_OMEGA = @as(c_int, 0x07d9);
pub const XKB_KEY_Greek_alpha = @as(c_int, 0x07e1);
pub const XKB_KEY_Greek_beta = @as(c_int, 0x07e2);
pub const XKB_KEY_Greek_gamma = @as(c_int, 0x07e3);
pub const XKB_KEY_Greek_delta = @as(c_int, 0x07e4);
pub const XKB_KEY_Greek_epsilon = @as(c_int, 0x07e5);
pub const XKB_KEY_Greek_zeta = @as(c_int, 0x07e6);
pub const XKB_KEY_Greek_eta = @as(c_int, 0x07e7);
pub const XKB_KEY_Greek_theta = @as(c_int, 0x07e8);
pub const XKB_KEY_Greek_iota = @as(c_int, 0x07e9);
pub const XKB_KEY_Greek_kappa = @as(c_int, 0x07ea);
pub const XKB_KEY_Greek_lamda = @as(c_int, 0x07eb);
pub const XKB_KEY_Greek_lambda = @as(c_int, 0x07eb);
pub const XKB_KEY_Greek_mu = @as(c_int, 0x07ec);
pub const XKB_KEY_Greek_nu = @as(c_int, 0x07ed);
pub const XKB_KEY_Greek_xi = @as(c_int, 0x07ee);
pub const XKB_KEY_Greek_omicron = @as(c_int, 0x07ef);
pub const XKB_KEY_Greek_pi = @as(c_int, 0x07f0);
pub const XKB_KEY_Greek_rho = @as(c_int, 0x07f1);
pub const XKB_KEY_Greek_sigma = @as(c_int, 0x07f2);
pub const XKB_KEY_Greek_finalsmallsigma = @as(c_int, 0x07f3);
pub const XKB_KEY_Greek_tau = @as(c_int, 0x07f4);
pub const XKB_KEY_Greek_upsilon = @as(c_int, 0x07f5);
pub const XKB_KEY_Greek_phi = @as(c_int, 0x07f6);
pub const XKB_KEY_Greek_chi = @as(c_int, 0x07f7);
pub const XKB_KEY_Greek_psi = @as(c_int, 0x07f8);
pub const XKB_KEY_Greek_omega = @as(c_int, 0x07f9);
pub const XKB_KEY_Greek_switch = __helpers.promoteIntLiteral(c_int, 0xff7e, .hex);
pub const XKB_KEY_leftradical = @as(c_int, 0x08a1);
pub const XKB_KEY_topleftradical = @as(c_int, 0x08a2);
pub const XKB_KEY_horizconnector = @as(c_int, 0x08a3);
pub const XKB_KEY_topintegral = @as(c_int, 0x08a4);
pub const XKB_KEY_botintegral = @as(c_int, 0x08a5);
pub const XKB_KEY_vertconnector = @as(c_int, 0x08a6);
pub const XKB_KEY_topleftsqbracket = @as(c_int, 0x08a7);
pub const XKB_KEY_botleftsqbracket = @as(c_int, 0x08a8);
pub const XKB_KEY_toprightsqbracket = @as(c_int, 0x08a9);
pub const XKB_KEY_botrightsqbracket = @as(c_int, 0x08aa);
pub const XKB_KEY_topleftparens = @as(c_int, 0x08ab);
pub const XKB_KEY_botleftparens = @as(c_int, 0x08ac);
pub const XKB_KEY_toprightparens = @as(c_int, 0x08ad);
pub const XKB_KEY_botrightparens = @as(c_int, 0x08ae);
pub const XKB_KEY_leftmiddlecurlybrace = @as(c_int, 0x08af);
pub const XKB_KEY_rightmiddlecurlybrace = @as(c_int, 0x08b0);
pub const XKB_KEY_topleftsummation = @as(c_int, 0x08b1);
pub const XKB_KEY_botleftsummation = @as(c_int, 0x08b2);
pub const XKB_KEY_topvertsummationconnector = @as(c_int, 0x08b3);
pub const XKB_KEY_botvertsummationconnector = @as(c_int, 0x08b4);
pub const XKB_KEY_toprightsummation = @as(c_int, 0x08b5);
pub const XKB_KEY_botrightsummation = @as(c_int, 0x08b6);
pub const XKB_KEY_rightmiddlesummation = @as(c_int, 0x08b7);
pub const XKB_KEY_lessthanequal = @as(c_int, 0x08bc);
pub const XKB_KEY_notequal = @as(c_int, 0x08bd);
pub const XKB_KEY_greaterthanequal = @as(c_int, 0x08be);
pub const XKB_KEY_integral = @as(c_int, 0x08bf);
pub const XKB_KEY_therefore = @as(c_int, 0x08c0);
pub const XKB_KEY_variation = @as(c_int, 0x08c1);
pub const XKB_KEY_infinity = @as(c_int, 0x08c2);
pub const XKB_KEY_nabla = @as(c_int, 0x08c5);
pub const XKB_KEY_approximate = @as(c_int, 0x08c8);
pub const XKB_KEY_similarequal = @as(c_int, 0x08c9);
pub const XKB_KEY_ifonlyif = @as(c_int, 0x08cd);
pub const XKB_KEY_implies = @as(c_int, 0x08ce);
pub const XKB_KEY_identical = @as(c_int, 0x08cf);
pub const XKB_KEY_radical = @as(c_int, 0x08d6);
pub const XKB_KEY_includedin = @as(c_int, 0x08da);
pub const XKB_KEY_includes = @as(c_int, 0x08db);
pub const XKB_KEY_intersection = @as(c_int, 0x08dc);
pub const XKB_KEY_union = @as(c_int, 0x08dd);
pub const XKB_KEY_logicaland = @as(c_int, 0x08de);
pub const XKB_KEY_logicalor = @as(c_int, 0x08df);
pub const XKB_KEY_partialderivative = @as(c_int, 0x08ef);
pub const XKB_KEY_function = @as(c_int, 0x08f6);
pub const XKB_KEY_leftarrow = @as(c_int, 0x08fb);
pub const XKB_KEY_uparrow = @as(c_int, 0x08fc);
pub const XKB_KEY_rightarrow = @as(c_int, 0x08fd);
pub const XKB_KEY_downarrow = @as(c_int, 0x08fe);
pub const XKB_KEY_blank = @as(c_int, 0x09df);
pub const XKB_KEY_soliddiamond = @as(c_int, 0x09e0);
pub const XKB_KEY_checkerboard = @as(c_int, 0x09e1);
pub const XKB_KEY_ht = @as(c_int, 0x09e2);
pub const XKB_KEY_ff = @as(c_int, 0x09e3);
pub const XKB_KEY_cr = @as(c_int, 0x09e4);
pub const XKB_KEY_lf = @as(c_int, 0x09e5);
pub const XKB_KEY_nl = @as(c_int, 0x09e8);
pub const XKB_KEY_vt = @as(c_int, 0x09e9);
pub const XKB_KEY_lowrightcorner = @as(c_int, 0x09ea);
pub const XKB_KEY_uprightcorner = @as(c_int, 0x09eb);
pub const XKB_KEY_upleftcorner = @as(c_int, 0x09ec);
pub const XKB_KEY_lowleftcorner = @as(c_int, 0x09ed);
pub const XKB_KEY_crossinglines = @as(c_int, 0x09ee);
pub const XKB_KEY_horizlinescan1 = @as(c_int, 0x09ef);
pub const XKB_KEY_horizlinescan3 = @as(c_int, 0x09f0);
pub const XKB_KEY_horizlinescan5 = @as(c_int, 0x09f1);
pub const XKB_KEY_horizlinescan7 = @as(c_int, 0x09f2);
pub const XKB_KEY_horizlinescan9 = @as(c_int, 0x09f3);
pub const XKB_KEY_leftt = @as(c_int, 0x09f4);
pub const XKB_KEY_rightt = @as(c_int, 0x09f5);
pub const XKB_KEY_bott = @as(c_int, 0x09f6);
pub const XKB_KEY_topt = @as(c_int, 0x09f7);
pub const XKB_KEY_vertbar = @as(c_int, 0x09f8);
pub const XKB_KEY_emspace = @as(c_int, 0x0aa1);
pub const XKB_KEY_enspace = @as(c_int, 0x0aa2);
pub const XKB_KEY_em3space = @as(c_int, 0x0aa3);
pub const XKB_KEY_em4space = @as(c_int, 0x0aa4);
pub const XKB_KEY_digitspace = @as(c_int, 0x0aa5);
pub const XKB_KEY_punctspace = @as(c_int, 0x0aa6);
pub const XKB_KEY_thinspace = @as(c_int, 0x0aa7);
pub const XKB_KEY_hairspace = @as(c_int, 0x0aa8);
pub const XKB_KEY_emdash = @as(c_int, 0x0aa9);
pub const XKB_KEY_endash = @as(c_int, 0x0aaa);
pub const XKB_KEY_signifblank = @as(c_int, 0x0aac);
pub const XKB_KEY_ellipsis = @as(c_int, 0x0aae);
pub const XKB_KEY_doubbaselinedot = @as(c_int, 0x0aaf);
pub const XKB_KEY_onethird = @as(c_int, 0x0ab0);
pub const XKB_KEY_twothirds = @as(c_int, 0x0ab1);
pub const XKB_KEY_onefifth = @as(c_int, 0x0ab2);
pub const XKB_KEY_twofifths = @as(c_int, 0x0ab3);
pub const XKB_KEY_threefifths = @as(c_int, 0x0ab4);
pub const XKB_KEY_fourfifths = @as(c_int, 0x0ab5);
pub const XKB_KEY_onesixth = @as(c_int, 0x0ab6);
pub const XKB_KEY_fivesixths = @as(c_int, 0x0ab7);
pub const XKB_KEY_careof = @as(c_int, 0x0ab8);
pub const XKB_KEY_figdash = @as(c_int, 0x0abb);
pub const XKB_KEY_leftanglebracket = @as(c_int, 0x0abc);
pub const XKB_KEY_decimalpoint = @as(c_int, 0x0abd);
pub const XKB_KEY_rightanglebracket = @as(c_int, 0x0abe);
pub const XKB_KEY_marker = @as(c_int, 0x0abf);
pub const XKB_KEY_oneeighth = @as(c_int, 0x0ac3);
pub const XKB_KEY_threeeighths = @as(c_int, 0x0ac4);
pub const XKB_KEY_fiveeighths = @as(c_int, 0x0ac5);
pub const XKB_KEY_seveneighths = @as(c_int, 0x0ac6);
pub const XKB_KEY_trademark = @as(c_int, 0x0ac9);
pub const XKB_KEY_signaturemark = @as(c_int, 0x0aca);
pub const XKB_KEY_trademarkincircle = @as(c_int, 0x0acb);
pub const XKB_KEY_leftopentriangle = @as(c_int, 0x0acc);
pub const XKB_KEY_rightopentriangle = @as(c_int, 0x0acd);
pub const XKB_KEY_emopencircle = @as(c_int, 0x0ace);
pub const XKB_KEY_emopenrectangle = @as(c_int, 0x0acf);
pub const XKB_KEY_leftsinglequotemark = @as(c_int, 0x0ad0);
pub const XKB_KEY_rightsinglequotemark = @as(c_int, 0x0ad1);
pub const XKB_KEY_leftdoublequotemark = @as(c_int, 0x0ad2);
pub const XKB_KEY_rightdoublequotemark = @as(c_int, 0x0ad3);
pub const XKB_KEY_prescription = @as(c_int, 0x0ad4);
pub const XKB_KEY_permille = @as(c_int, 0x0ad5);
pub const XKB_KEY_minutes = @as(c_int, 0x0ad6);
pub const XKB_KEY_seconds = @as(c_int, 0x0ad7);
pub const XKB_KEY_latincross = @as(c_int, 0x0ad9);
pub const XKB_KEY_hexagram = @as(c_int, 0x0ada);
pub const XKB_KEY_filledrectbullet = @as(c_int, 0x0adb);
pub const XKB_KEY_filledlefttribullet = @as(c_int, 0x0adc);
pub const XKB_KEY_filledrighttribullet = @as(c_int, 0x0add);
pub const XKB_KEY_emfilledcircle = @as(c_int, 0x0ade);
pub const XKB_KEY_emfilledrect = @as(c_int, 0x0adf);
pub const XKB_KEY_enopencircbullet = @as(c_int, 0x0ae0);
pub const XKB_KEY_enopensquarebullet = @as(c_int, 0x0ae1);
pub const XKB_KEY_openrectbullet = @as(c_int, 0x0ae2);
pub const XKB_KEY_opentribulletup = @as(c_int, 0x0ae3);
pub const XKB_KEY_opentribulletdown = @as(c_int, 0x0ae4);
pub const XKB_KEY_openstar = @as(c_int, 0x0ae5);
pub const XKB_KEY_enfilledcircbullet = @as(c_int, 0x0ae6);
pub const XKB_KEY_enfilledsqbullet = @as(c_int, 0x0ae7);
pub const XKB_KEY_filledtribulletup = @as(c_int, 0x0ae8);
pub const XKB_KEY_filledtribulletdown = @as(c_int, 0x0ae9);
pub const XKB_KEY_leftpointer = @as(c_int, 0x0aea);
pub const XKB_KEY_rightpointer = @as(c_int, 0x0aeb);
pub const XKB_KEY_club = @as(c_int, 0x0aec);
pub const XKB_KEY_diamond = @as(c_int, 0x0aed);
pub const XKB_KEY_heart = @as(c_int, 0x0aee);
pub const XKB_KEY_maltesecross = @as(c_int, 0x0af0);
pub const XKB_KEY_dagger = @as(c_int, 0x0af1);
pub const XKB_KEY_doubledagger = @as(c_int, 0x0af2);
pub const XKB_KEY_checkmark = @as(c_int, 0x0af3);
pub const XKB_KEY_ballotcross = @as(c_int, 0x0af4);
pub const XKB_KEY_musicalsharp = @as(c_int, 0x0af5);
pub const XKB_KEY_musicalflat = @as(c_int, 0x0af6);
pub const XKB_KEY_malesymbol = @as(c_int, 0x0af7);
pub const XKB_KEY_femalesymbol = @as(c_int, 0x0af8);
pub const XKB_KEY_telephone = @as(c_int, 0x0af9);
pub const XKB_KEY_telephonerecorder = @as(c_int, 0x0afa);
pub const XKB_KEY_phonographcopyright = @as(c_int, 0x0afb);
pub const XKB_KEY_caret = @as(c_int, 0x0afc);
pub const XKB_KEY_singlelowquotemark = @as(c_int, 0x0afd);
pub const XKB_KEY_doublelowquotemark = @as(c_int, 0x0afe);
pub const XKB_KEY_cursor = @as(c_int, 0x0aff);
pub const XKB_KEY_leftcaret = @as(c_int, 0x0ba3);
pub const XKB_KEY_rightcaret = @as(c_int, 0x0ba6);
pub const XKB_KEY_downcaret = @as(c_int, 0x0ba8);
pub const XKB_KEY_upcaret = @as(c_int, 0x0ba9);
pub const XKB_KEY_overbar = @as(c_int, 0x0bc0);
pub const XKB_KEY_downtack = @as(c_int, 0x0bc2);
pub const XKB_KEY_upshoe = @as(c_int, 0x0bc3);
pub const XKB_KEY_downstile = @as(c_int, 0x0bc4);
pub const XKB_KEY_underbar = @as(c_int, 0x0bc6);
pub const XKB_KEY_jot = @as(c_int, 0x0bca);
pub const XKB_KEY_quad = @as(c_int, 0x0bcc);
pub const XKB_KEY_uptack = @as(c_int, 0x0bce);
pub const XKB_KEY_circle = @as(c_int, 0x0bcf);
pub const XKB_KEY_upstile = @as(c_int, 0x0bd3);
pub const XKB_KEY_downshoe = @as(c_int, 0x0bd6);
pub const XKB_KEY_rightshoe = @as(c_int, 0x0bd8);
pub const XKB_KEY_leftshoe = @as(c_int, 0x0bda);
pub const XKB_KEY_lefttack = @as(c_int, 0x0bdc);
pub const XKB_KEY_righttack = @as(c_int, 0x0bfc);
pub const XKB_KEY_hebrew_doublelowline = @as(c_int, 0x0cdf);
pub const XKB_KEY_hebrew_aleph = @as(c_int, 0x0ce0);
pub const XKB_KEY_hebrew_bet = @as(c_int, 0x0ce1);
pub const XKB_KEY_hebrew_beth = @as(c_int, 0x0ce1);
pub const XKB_KEY_hebrew_gimel = @as(c_int, 0x0ce2);
pub const XKB_KEY_hebrew_gimmel = @as(c_int, 0x0ce2);
pub const XKB_KEY_hebrew_dalet = @as(c_int, 0x0ce3);
pub const XKB_KEY_hebrew_daleth = @as(c_int, 0x0ce3);
pub const XKB_KEY_hebrew_he = @as(c_int, 0x0ce4);
pub const XKB_KEY_hebrew_waw = @as(c_int, 0x0ce5);
pub const XKB_KEY_hebrew_zain = @as(c_int, 0x0ce6);
pub const XKB_KEY_hebrew_zayin = @as(c_int, 0x0ce6);
pub const XKB_KEY_hebrew_chet = @as(c_int, 0x0ce7);
pub const XKB_KEY_hebrew_het = @as(c_int, 0x0ce7);
pub const XKB_KEY_hebrew_tet = @as(c_int, 0x0ce8);
pub const XKB_KEY_hebrew_teth = @as(c_int, 0x0ce8);
pub const XKB_KEY_hebrew_yod = @as(c_int, 0x0ce9);
pub const XKB_KEY_hebrew_finalkaph = @as(c_int, 0x0cea);
pub const XKB_KEY_hebrew_kaph = @as(c_int, 0x0ceb);
pub const XKB_KEY_hebrew_lamed = @as(c_int, 0x0cec);
pub const XKB_KEY_hebrew_finalmem = @as(c_int, 0x0ced);
pub const XKB_KEY_hebrew_mem = @as(c_int, 0x0cee);
pub const XKB_KEY_hebrew_finalnun = @as(c_int, 0x0cef);
pub const XKB_KEY_hebrew_nun = @as(c_int, 0x0cf0);
pub const XKB_KEY_hebrew_samech = @as(c_int, 0x0cf1);
pub const XKB_KEY_hebrew_samekh = @as(c_int, 0x0cf1);
pub const XKB_KEY_hebrew_ayin = @as(c_int, 0x0cf2);
pub const XKB_KEY_hebrew_finalpe = @as(c_int, 0x0cf3);
pub const XKB_KEY_hebrew_pe = @as(c_int, 0x0cf4);
pub const XKB_KEY_hebrew_finalzade = @as(c_int, 0x0cf5);
pub const XKB_KEY_hebrew_finalzadi = @as(c_int, 0x0cf5);
pub const XKB_KEY_hebrew_zade = @as(c_int, 0x0cf6);
pub const XKB_KEY_hebrew_zadi = @as(c_int, 0x0cf6);
pub const XKB_KEY_hebrew_qoph = @as(c_int, 0x0cf7);
pub const XKB_KEY_hebrew_kuf = @as(c_int, 0x0cf7);
pub const XKB_KEY_hebrew_resh = @as(c_int, 0x0cf8);
pub const XKB_KEY_hebrew_shin = @as(c_int, 0x0cf9);
pub const XKB_KEY_hebrew_taw = @as(c_int, 0x0cfa);
pub const XKB_KEY_hebrew_taf = @as(c_int, 0x0cfa);
pub const XKB_KEY_Hebrew_switch = __helpers.promoteIntLiteral(c_int, 0xff7e, .hex);
pub const XKB_KEY_Thai_kokai = @as(c_int, 0x0da1);
pub const XKB_KEY_Thai_khokhai = @as(c_int, 0x0da2);
pub const XKB_KEY_Thai_khokhuat = @as(c_int, 0x0da3);
pub const XKB_KEY_Thai_khokhwai = @as(c_int, 0x0da4);
pub const XKB_KEY_Thai_khokhon = @as(c_int, 0x0da5);
pub const XKB_KEY_Thai_khorakhang = @as(c_int, 0x0da6);
pub const XKB_KEY_Thai_ngongu = @as(c_int, 0x0da7);
pub const XKB_KEY_Thai_chochan = @as(c_int, 0x0da8);
pub const XKB_KEY_Thai_choching = @as(c_int, 0x0da9);
pub const XKB_KEY_Thai_chochang = @as(c_int, 0x0daa);
pub const XKB_KEY_Thai_soso = @as(c_int, 0x0dab);
pub const XKB_KEY_Thai_chochoe = @as(c_int, 0x0dac);
pub const XKB_KEY_Thai_yoying = @as(c_int, 0x0dad);
pub const XKB_KEY_Thai_dochada = @as(c_int, 0x0dae);
pub const XKB_KEY_Thai_topatak = @as(c_int, 0x0daf);
pub const XKB_KEY_Thai_thothan = @as(c_int, 0x0db0);
pub const XKB_KEY_Thai_thonangmontho = @as(c_int, 0x0db1);
pub const XKB_KEY_Thai_thophuthao = @as(c_int, 0x0db2);
pub const XKB_KEY_Thai_nonen = @as(c_int, 0x0db3);
pub const XKB_KEY_Thai_dodek = @as(c_int, 0x0db4);
pub const XKB_KEY_Thai_totao = @as(c_int, 0x0db5);
pub const XKB_KEY_Thai_thothung = @as(c_int, 0x0db6);
pub const XKB_KEY_Thai_thothahan = @as(c_int, 0x0db7);
pub const XKB_KEY_Thai_thothong = @as(c_int, 0x0db8);
pub const XKB_KEY_Thai_nonu = @as(c_int, 0x0db9);
pub const XKB_KEY_Thai_bobaimai = @as(c_int, 0x0dba);
pub const XKB_KEY_Thai_popla = @as(c_int, 0x0dbb);
pub const XKB_KEY_Thai_phophung = @as(c_int, 0x0dbc);
pub const XKB_KEY_Thai_fofa = @as(c_int, 0x0dbd);
pub const XKB_KEY_Thai_phophan = @as(c_int, 0x0dbe);
pub const XKB_KEY_Thai_fofan = @as(c_int, 0x0dbf);
pub const XKB_KEY_Thai_phosamphao = @as(c_int, 0x0dc0);
pub const XKB_KEY_Thai_moma = @as(c_int, 0x0dc1);
pub const XKB_KEY_Thai_yoyak = @as(c_int, 0x0dc2);
pub const XKB_KEY_Thai_rorua = @as(c_int, 0x0dc3);
pub const XKB_KEY_Thai_ru = @as(c_int, 0x0dc4);
pub const XKB_KEY_Thai_loling = @as(c_int, 0x0dc5);
pub const XKB_KEY_Thai_lu = @as(c_int, 0x0dc6);
pub const XKB_KEY_Thai_wowaen = @as(c_int, 0x0dc7);
pub const XKB_KEY_Thai_sosala = @as(c_int, 0x0dc8);
pub const XKB_KEY_Thai_sorusi = @as(c_int, 0x0dc9);
pub const XKB_KEY_Thai_sosua = @as(c_int, 0x0dca);
pub const XKB_KEY_Thai_hohip = @as(c_int, 0x0dcb);
pub const XKB_KEY_Thai_lochula = @as(c_int, 0x0dcc);
pub const XKB_KEY_Thai_oang = @as(c_int, 0x0dcd);
pub const XKB_KEY_Thai_honokhuk = @as(c_int, 0x0dce);
pub const XKB_KEY_Thai_paiyannoi = @as(c_int, 0x0dcf);
pub const XKB_KEY_Thai_saraa = @as(c_int, 0x0dd0);
pub const XKB_KEY_Thai_maihanakat = @as(c_int, 0x0dd1);
pub const XKB_KEY_Thai_saraaa = @as(c_int, 0x0dd2);
pub const XKB_KEY_Thai_saraam = @as(c_int, 0x0dd3);
pub const XKB_KEY_Thai_sarai = @as(c_int, 0x0dd4);
pub const XKB_KEY_Thai_saraii = @as(c_int, 0x0dd5);
pub const XKB_KEY_Thai_saraue = @as(c_int, 0x0dd6);
pub const XKB_KEY_Thai_sarauee = @as(c_int, 0x0dd7);
pub const XKB_KEY_Thai_sarau = @as(c_int, 0x0dd8);
pub const XKB_KEY_Thai_sarauu = @as(c_int, 0x0dd9);
pub const XKB_KEY_Thai_phinthu = @as(c_int, 0x0dda);
pub const XKB_KEY_Thai_maihanakat_maitho = @as(c_int, 0x0dde);
pub const XKB_KEY_Thai_baht = @as(c_int, 0x0ddf);
pub const XKB_KEY_Thai_sarae = @as(c_int, 0x0de0);
pub const XKB_KEY_Thai_saraae = @as(c_int, 0x0de1);
pub const XKB_KEY_Thai_sarao = @as(c_int, 0x0de2);
pub const XKB_KEY_Thai_saraaimaimuan = @as(c_int, 0x0de3);
pub const XKB_KEY_Thai_saraaimaimalai = @as(c_int, 0x0de4);
pub const XKB_KEY_Thai_lakkhangyao = @as(c_int, 0x0de5);
pub const XKB_KEY_Thai_maiyamok = @as(c_int, 0x0de6);
pub const XKB_KEY_Thai_maitaikhu = @as(c_int, 0x0de7);
pub const XKB_KEY_Thai_maiek = @as(c_int, 0x0de8);
pub const XKB_KEY_Thai_maitho = @as(c_int, 0x0de9);
pub const XKB_KEY_Thai_maitri = @as(c_int, 0x0dea);
pub const XKB_KEY_Thai_maichattawa = @as(c_int, 0x0deb);
pub const XKB_KEY_Thai_thanthakhat = @as(c_int, 0x0dec);
pub const XKB_KEY_Thai_nikhahit = @as(c_int, 0x0ded);
pub const XKB_KEY_Thai_leksun = @as(c_int, 0x0df0);
pub const XKB_KEY_Thai_leknung = @as(c_int, 0x0df1);
pub const XKB_KEY_Thai_leksong = @as(c_int, 0x0df2);
pub const XKB_KEY_Thai_leksam = @as(c_int, 0x0df3);
pub const XKB_KEY_Thai_leksi = @as(c_int, 0x0df4);
pub const XKB_KEY_Thai_lekha = @as(c_int, 0x0df5);
pub const XKB_KEY_Thai_lekhok = @as(c_int, 0x0df6);
pub const XKB_KEY_Thai_lekchet = @as(c_int, 0x0df7);
pub const XKB_KEY_Thai_lekpaet = @as(c_int, 0x0df8);
pub const XKB_KEY_Thai_lekkao = @as(c_int, 0x0df9);
pub const XKB_KEY_Hangul = __helpers.promoteIntLiteral(c_int, 0xff31, .hex);
pub const XKB_KEY_Hangul_Start = __helpers.promoteIntLiteral(c_int, 0xff32, .hex);
pub const XKB_KEY_Hangul_End = __helpers.promoteIntLiteral(c_int, 0xff33, .hex);
pub const XKB_KEY_Hangul_Hanja = __helpers.promoteIntLiteral(c_int, 0xff34, .hex);
pub const XKB_KEY_Hangul_Jamo = __helpers.promoteIntLiteral(c_int, 0xff35, .hex);
pub const XKB_KEY_Hangul_Romaja = __helpers.promoteIntLiteral(c_int, 0xff36, .hex);
pub const XKB_KEY_Hangul_Codeinput = __helpers.promoteIntLiteral(c_int, 0xff37, .hex);
pub const XKB_KEY_Hangul_Jeonja = __helpers.promoteIntLiteral(c_int, 0xff38, .hex);
pub const XKB_KEY_Hangul_Banja = __helpers.promoteIntLiteral(c_int, 0xff39, .hex);
pub const XKB_KEY_Hangul_PreHanja = __helpers.promoteIntLiteral(c_int, 0xff3a, .hex);
pub const XKB_KEY_Hangul_PostHanja = __helpers.promoteIntLiteral(c_int, 0xff3b, .hex);
pub const XKB_KEY_Hangul_SingleCandidate = __helpers.promoteIntLiteral(c_int, 0xff3c, .hex);
pub const XKB_KEY_Hangul_MultipleCandidate = __helpers.promoteIntLiteral(c_int, 0xff3d, .hex);
pub const XKB_KEY_Hangul_PreviousCandidate = __helpers.promoteIntLiteral(c_int, 0xff3e, .hex);
pub const XKB_KEY_Hangul_Special = __helpers.promoteIntLiteral(c_int, 0xff3f, .hex);
pub const XKB_KEY_Hangul_switch = __helpers.promoteIntLiteral(c_int, 0xff7e, .hex);
pub const XKB_KEY_Hangul_Kiyeog = @as(c_int, 0x0ea1);
pub const XKB_KEY_Hangul_SsangKiyeog = @as(c_int, 0x0ea2);
pub const XKB_KEY_Hangul_KiyeogSios = @as(c_int, 0x0ea3);
pub const XKB_KEY_Hangul_Nieun = @as(c_int, 0x0ea4);
pub const XKB_KEY_Hangul_NieunJieuj = @as(c_int, 0x0ea5);
pub const XKB_KEY_Hangul_NieunHieuh = @as(c_int, 0x0ea6);
pub const XKB_KEY_Hangul_Dikeud = @as(c_int, 0x0ea7);
pub const XKB_KEY_Hangul_SsangDikeud = @as(c_int, 0x0ea8);
pub const XKB_KEY_Hangul_Rieul = @as(c_int, 0x0ea9);
pub const XKB_KEY_Hangul_RieulKiyeog = @as(c_int, 0x0eaa);
pub const XKB_KEY_Hangul_RieulMieum = @as(c_int, 0x0eab);
pub const XKB_KEY_Hangul_RieulPieub = @as(c_int, 0x0eac);
pub const XKB_KEY_Hangul_RieulSios = @as(c_int, 0x0ead);
pub const XKB_KEY_Hangul_RieulTieut = @as(c_int, 0x0eae);
pub const XKB_KEY_Hangul_RieulPhieuf = @as(c_int, 0x0eaf);
pub const XKB_KEY_Hangul_RieulHieuh = @as(c_int, 0x0eb0);
pub const XKB_KEY_Hangul_Mieum = @as(c_int, 0x0eb1);
pub const XKB_KEY_Hangul_Pieub = @as(c_int, 0x0eb2);
pub const XKB_KEY_Hangul_SsangPieub = @as(c_int, 0x0eb3);
pub const XKB_KEY_Hangul_PieubSios = @as(c_int, 0x0eb4);
pub const XKB_KEY_Hangul_Sios = @as(c_int, 0x0eb5);
pub const XKB_KEY_Hangul_SsangSios = @as(c_int, 0x0eb6);
pub const XKB_KEY_Hangul_Ieung = @as(c_int, 0x0eb7);
pub const XKB_KEY_Hangul_Jieuj = @as(c_int, 0x0eb8);
pub const XKB_KEY_Hangul_SsangJieuj = @as(c_int, 0x0eb9);
pub const XKB_KEY_Hangul_Cieuc = @as(c_int, 0x0eba);
pub const XKB_KEY_Hangul_Khieuq = @as(c_int, 0x0ebb);
pub const XKB_KEY_Hangul_Tieut = @as(c_int, 0x0ebc);
pub const XKB_KEY_Hangul_Phieuf = @as(c_int, 0x0ebd);
pub const XKB_KEY_Hangul_Hieuh = @as(c_int, 0x0ebe);
pub const XKB_KEY_Hangul_A = @as(c_int, 0x0ebf);
pub const XKB_KEY_Hangul_AE = @as(c_int, 0x0ec0);
pub const XKB_KEY_Hangul_YA = @as(c_int, 0x0ec1);
pub const XKB_KEY_Hangul_YAE = @as(c_int, 0x0ec2);
pub const XKB_KEY_Hangul_EO = @as(c_int, 0x0ec3);
pub const XKB_KEY_Hangul_E = @as(c_int, 0x0ec4);
pub const XKB_KEY_Hangul_YEO = @as(c_int, 0x0ec5);
pub const XKB_KEY_Hangul_YE = @as(c_int, 0x0ec6);
pub const XKB_KEY_Hangul_O = @as(c_int, 0x0ec7);
pub const XKB_KEY_Hangul_WA = @as(c_int, 0x0ec8);
pub const XKB_KEY_Hangul_WAE = @as(c_int, 0x0ec9);
pub const XKB_KEY_Hangul_OE = @as(c_int, 0x0eca);
pub const XKB_KEY_Hangul_YO = @as(c_int, 0x0ecb);
pub const XKB_KEY_Hangul_U = @as(c_int, 0x0ecc);
pub const XKB_KEY_Hangul_WEO = @as(c_int, 0x0ecd);
pub const XKB_KEY_Hangul_WE = @as(c_int, 0x0ece);
pub const XKB_KEY_Hangul_WI = @as(c_int, 0x0ecf);
pub const XKB_KEY_Hangul_YU = @as(c_int, 0x0ed0);
pub const XKB_KEY_Hangul_EU = @as(c_int, 0x0ed1);
pub const XKB_KEY_Hangul_YI = @as(c_int, 0x0ed2);
pub const XKB_KEY_Hangul_I = @as(c_int, 0x0ed3);
pub const XKB_KEY_Hangul_J_Kiyeog = @as(c_int, 0x0ed4);
pub const XKB_KEY_Hangul_J_SsangKiyeog = @as(c_int, 0x0ed5);
pub const XKB_KEY_Hangul_J_KiyeogSios = @as(c_int, 0x0ed6);
pub const XKB_KEY_Hangul_J_Nieun = @as(c_int, 0x0ed7);
pub const XKB_KEY_Hangul_J_NieunJieuj = @as(c_int, 0x0ed8);
pub const XKB_KEY_Hangul_J_NieunHieuh = @as(c_int, 0x0ed9);
pub const XKB_KEY_Hangul_J_Dikeud = @as(c_int, 0x0eda);
pub const XKB_KEY_Hangul_J_Rieul = @as(c_int, 0x0edb);
pub const XKB_KEY_Hangul_J_RieulKiyeog = @as(c_int, 0x0edc);
pub const XKB_KEY_Hangul_J_RieulMieum = @as(c_int, 0x0edd);
pub const XKB_KEY_Hangul_J_RieulPieub = @as(c_int, 0x0ede);
pub const XKB_KEY_Hangul_J_RieulSios = @as(c_int, 0x0edf);
pub const XKB_KEY_Hangul_J_RieulTieut = @as(c_int, 0x0ee0);
pub const XKB_KEY_Hangul_J_RieulPhieuf = @as(c_int, 0x0ee1);
pub const XKB_KEY_Hangul_J_RieulHieuh = @as(c_int, 0x0ee2);
pub const XKB_KEY_Hangul_J_Mieum = @as(c_int, 0x0ee3);
pub const XKB_KEY_Hangul_J_Pieub = @as(c_int, 0x0ee4);
pub const XKB_KEY_Hangul_J_PieubSios = @as(c_int, 0x0ee5);
pub const XKB_KEY_Hangul_J_Sios = @as(c_int, 0x0ee6);
pub const XKB_KEY_Hangul_J_SsangSios = @as(c_int, 0x0ee7);
pub const XKB_KEY_Hangul_J_Ieung = @as(c_int, 0x0ee8);
pub const XKB_KEY_Hangul_J_Jieuj = @as(c_int, 0x0ee9);
pub const XKB_KEY_Hangul_J_Cieuc = @as(c_int, 0x0eea);
pub const XKB_KEY_Hangul_J_Khieuq = @as(c_int, 0x0eeb);
pub const XKB_KEY_Hangul_J_Tieut = @as(c_int, 0x0eec);
pub const XKB_KEY_Hangul_J_Phieuf = @as(c_int, 0x0eed);
pub const XKB_KEY_Hangul_J_Hieuh = @as(c_int, 0x0eee);
pub const XKB_KEY_Hangul_RieulYeorinHieuh = @as(c_int, 0x0eef);
pub const XKB_KEY_Hangul_SunkyeongeumMieum = @as(c_int, 0x0ef0);
pub const XKB_KEY_Hangul_SunkyeongeumPieub = @as(c_int, 0x0ef1);
pub const XKB_KEY_Hangul_PanSios = @as(c_int, 0x0ef2);
pub const XKB_KEY_Hangul_KkogjiDalrinIeung = @as(c_int, 0x0ef3);
pub const XKB_KEY_Hangul_SunkyeongeumPhieuf = @as(c_int, 0x0ef4);
pub const XKB_KEY_Hangul_YeorinHieuh = @as(c_int, 0x0ef5);
pub const XKB_KEY_Hangul_AraeA = @as(c_int, 0x0ef6);
pub const XKB_KEY_Hangul_AraeAE = @as(c_int, 0x0ef7);
pub const XKB_KEY_Hangul_J_PanSios = @as(c_int, 0x0ef8);
pub const XKB_KEY_Hangul_J_KkogjiDalrinIeung = @as(c_int, 0x0ef9);
pub const XKB_KEY_Hangul_J_YeorinHieuh = @as(c_int, 0x0efa);
pub const XKB_KEY_Korean_Won = @as(c_int, 0x0eff);
pub const XKB_KEY_Armenian_ligature_ew = __helpers.promoteIntLiteral(c_int, 0x1000587, .hex);
pub const XKB_KEY_Armenian_full_stop = __helpers.promoteIntLiteral(c_int, 0x1000589, .hex);
pub const XKB_KEY_Armenian_verjaket = __helpers.promoteIntLiteral(c_int, 0x1000589, .hex);
pub const XKB_KEY_Armenian_separation_mark = __helpers.promoteIntLiteral(c_int, 0x100055d, .hex);
pub const XKB_KEY_Armenian_but = __helpers.promoteIntLiteral(c_int, 0x100055d, .hex);
pub const XKB_KEY_Armenian_hyphen = __helpers.promoteIntLiteral(c_int, 0x100058a, .hex);
pub const XKB_KEY_Armenian_yentamna = __helpers.promoteIntLiteral(c_int, 0x100058a, .hex);
pub const XKB_KEY_Armenian_exclam = __helpers.promoteIntLiteral(c_int, 0x100055c, .hex);
pub const XKB_KEY_Armenian_amanak = __helpers.promoteIntLiteral(c_int, 0x100055c, .hex);
pub const XKB_KEY_Armenian_accent = __helpers.promoteIntLiteral(c_int, 0x100055b, .hex);
pub const XKB_KEY_Armenian_shesht = __helpers.promoteIntLiteral(c_int, 0x100055b, .hex);
pub const XKB_KEY_Armenian_question = __helpers.promoteIntLiteral(c_int, 0x100055e, .hex);
pub const XKB_KEY_Armenian_paruyk = __helpers.promoteIntLiteral(c_int, 0x100055e, .hex);
pub const XKB_KEY_Armenian_AYB = __helpers.promoteIntLiteral(c_int, 0x1000531, .hex);
pub const XKB_KEY_Armenian_ayb = __helpers.promoteIntLiteral(c_int, 0x1000561, .hex);
pub const XKB_KEY_Armenian_BEN = __helpers.promoteIntLiteral(c_int, 0x1000532, .hex);
pub const XKB_KEY_Armenian_ben = __helpers.promoteIntLiteral(c_int, 0x1000562, .hex);
pub const XKB_KEY_Armenian_GIM = __helpers.promoteIntLiteral(c_int, 0x1000533, .hex);
pub const XKB_KEY_Armenian_gim = __helpers.promoteIntLiteral(c_int, 0x1000563, .hex);
pub const XKB_KEY_Armenian_DA = __helpers.promoteIntLiteral(c_int, 0x1000534, .hex);
pub const XKB_KEY_Armenian_da = __helpers.promoteIntLiteral(c_int, 0x1000564, .hex);
pub const XKB_KEY_Armenian_YECH = __helpers.promoteIntLiteral(c_int, 0x1000535, .hex);
pub const XKB_KEY_Armenian_yech = __helpers.promoteIntLiteral(c_int, 0x1000565, .hex);
pub const XKB_KEY_Armenian_ZA = __helpers.promoteIntLiteral(c_int, 0x1000536, .hex);
pub const XKB_KEY_Armenian_za = __helpers.promoteIntLiteral(c_int, 0x1000566, .hex);
pub const XKB_KEY_Armenian_E = __helpers.promoteIntLiteral(c_int, 0x1000537, .hex);
pub const XKB_KEY_Armenian_e = __helpers.promoteIntLiteral(c_int, 0x1000567, .hex);
pub const XKB_KEY_Armenian_AT = __helpers.promoteIntLiteral(c_int, 0x1000538, .hex);
pub const XKB_KEY_Armenian_at = __helpers.promoteIntLiteral(c_int, 0x1000568, .hex);
pub const XKB_KEY_Armenian_TO = __helpers.promoteIntLiteral(c_int, 0x1000539, .hex);
pub const XKB_KEY_Armenian_to = __helpers.promoteIntLiteral(c_int, 0x1000569, .hex);
pub const XKB_KEY_Armenian_ZHE = __helpers.promoteIntLiteral(c_int, 0x100053a, .hex);
pub const XKB_KEY_Armenian_zhe = __helpers.promoteIntLiteral(c_int, 0x100056a, .hex);
pub const XKB_KEY_Armenian_INI = __helpers.promoteIntLiteral(c_int, 0x100053b, .hex);
pub const XKB_KEY_Armenian_ini = __helpers.promoteIntLiteral(c_int, 0x100056b, .hex);
pub const XKB_KEY_Armenian_LYUN = __helpers.promoteIntLiteral(c_int, 0x100053c, .hex);
pub const XKB_KEY_Armenian_lyun = __helpers.promoteIntLiteral(c_int, 0x100056c, .hex);
pub const XKB_KEY_Armenian_KHE = __helpers.promoteIntLiteral(c_int, 0x100053d, .hex);
pub const XKB_KEY_Armenian_khe = __helpers.promoteIntLiteral(c_int, 0x100056d, .hex);
pub const XKB_KEY_Armenian_TSA = __helpers.promoteIntLiteral(c_int, 0x100053e, .hex);
pub const XKB_KEY_Armenian_tsa = __helpers.promoteIntLiteral(c_int, 0x100056e, .hex);
pub const XKB_KEY_Armenian_KEN = __helpers.promoteIntLiteral(c_int, 0x100053f, .hex);
pub const XKB_KEY_Armenian_ken = __helpers.promoteIntLiteral(c_int, 0x100056f, .hex);
pub const XKB_KEY_Armenian_HO = __helpers.promoteIntLiteral(c_int, 0x1000540, .hex);
pub const XKB_KEY_Armenian_ho = __helpers.promoteIntLiteral(c_int, 0x1000570, .hex);
pub const XKB_KEY_Armenian_DZA = __helpers.promoteIntLiteral(c_int, 0x1000541, .hex);
pub const XKB_KEY_Armenian_dza = __helpers.promoteIntLiteral(c_int, 0x1000571, .hex);
pub const XKB_KEY_Armenian_GHAT = __helpers.promoteIntLiteral(c_int, 0x1000542, .hex);
pub const XKB_KEY_Armenian_ghat = __helpers.promoteIntLiteral(c_int, 0x1000572, .hex);
pub const XKB_KEY_Armenian_TCHE = __helpers.promoteIntLiteral(c_int, 0x1000543, .hex);
pub const XKB_KEY_Armenian_tche = __helpers.promoteIntLiteral(c_int, 0x1000573, .hex);
pub const XKB_KEY_Armenian_MEN = __helpers.promoteIntLiteral(c_int, 0x1000544, .hex);
pub const XKB_KEY_Armenian_men = __helpers.promoteIntLiteral(c_int, 0x1000574, .hex);
pub const XKB_KEY_Armenian_HI = __helpers.promoteIntLiteral(c_int, 0x1000545, .hex);
pub const XKB_KEY_Armenian_hi = __helpers.promoteIntLiteral(c_int, 0x1000575, .hex);
pub const XKB_KEY_Armenian_NU = __helpers.promoteIntLiteral(c_int, 0x1000546, .hex);
pub const XKB_KEY_Armenian_nu = __helpers.promoteIntLiteral(c_int, 0x1000576, .hex);
pub const XKB_KEY_Armenian_SHA = __helpers.promoteIntLiteral(c_int, 0x1000547, .hex);
pub const XKB_KEY_Armenian_sha = __helpers.promoteIntLiteral(c_int, 0x1000577, .hex);
pub const XKB_KEY_Armenian_VO = __helpers.promoteIntLiteral(c_int, 0x1000548, .hex);
pub const XKB_KEY_Armenian_vo = __helpers.promoteIntLiteral(c_int, 0x1000578, .hex);
pub const XKB_KEY_Armenian_CHA = __helpers.promoteIntLiteral(c_int, 0x1000549, .hex);
pub const XKB_KEY_Armenian_cha = __helpers.promoteIntLiteral(c_int, 0x1000579, .hex);
pub const XKB_KEY_Armenian_PE = __helpers.promoteIntLiteral(c_int, 0x100054a, .hex);
pub const XKB_KEY_Armenian_pe = __helpers.promoteIntLiteral(c_int, 0x100057a, .hex);
pub const XKB_KEY_Armenian_JE = __helpers.promoteIntLiteral(c_int, 0x100054b, .hex);
pub const XKB_KEY_Armenian_je = __helpers.promoteIntLiteral(c_int, 0x100057b, .hex);
pub const XKB_KEY_Armenian_RA = __helpers.promoteIntLiteral(c_int, 0x100054c, .hex);
pub const XKB_KEY_Armenian_ra = __helpers.promoteIntLiteral(c_int, 0x100057c, .hex);
pub const XKB_KEY_Armenian_SE = __helpers.promoteIntLiteral(c_int, 0x100054d, .hex);
pub const XKB_KEY_Armenian_se = __helpers.promoteIntLiteral(c_int, 0x100057d, .hex);
pub const XKB_KEY_Armenian_VEV = __helpers.promoteIntLiteral(c_int, 0x100054e, .hex);
pub const XKB_KEY_Armenian_vev = __helpers.promoteIntLiteral(c_int, 0x100057e, .hex);
pub const XKB_KEY_Armenian_TYUN = __helpers.promoteIntLiteral(c_int, 0x100054f, .hex);
pub const XKB_KEY_Armenian_tyun = __helpers.promoteIntLiteral(c_int, 0x100057f, .hex);
pub const XKB_KEY_Armenian_RE = __helpers.promoteIntLiteral(c_int, 0x1000550, .hex);
pub const XKB_KEY_Armenian_re = __helpers.promoteIntLiteral(c_int, 0x1000580, .hex);
pub const XKB_KEY_Armenian_TSO = __helpers.promoteIntLiteral(c_int, 0x1000551, .hex);
pub const XKB_KEY_Armenian_tso = __helpers.promoteIntLiteral(c_int, 0x1000581, .hex);
pub const XKB_KEY_Armenian_VYUN = __helpers.promoteIntLiteral(c_int, 0x1000552, .hex);
pub const XKB_KEY_Armenian_vyun = __helpers.promoteIntLiteral(c_int, 0x1000582, .hex);
pub const XKB_KEY_Armenian_PYUR = __helpers.promoteIntLiteral(c_int, 0x1000553, .hex);
pub const XKB_KEY_Armenian_pyur = __helpers.promoteIntLiteral(c_int, 0x1000583, .hex);
pub const XKB_KEY_Armenian_KE = __helpers.promoteIntLiteral(c_int, 0x1000554, .hex);
pub const XKB_KEY_Armenian_ke = __helpers.promoteIntLiteral(c_int, 0x1000584, .hex);
pub const XKB_KEY_Armenian_O = __helpers.promoteIntLiteral(c_int, 0x1000555, .hex);
pub const XKB_KEY_Armenian_o = __helpers.promoteIntLiteral(c_int, 0x1000585, .hex);
pub const XKB_KEY_Armenian_FE = __helpers.promoteIntLiteral(c_int, 0x1000556, .hex);
pub const XKB_KEY_Armenian_fe = __helpers.promoteIntLiteral(c_int, 0x1000586, .hex);
pub const XKB_KEY_Armenian_apostrophe = __helpers.promoteIntLiteral(c_int, 0x100055a, .hex);
pub const XKB_KEY_Georgian_an = __helpers.promoteIntLiteral(c_int, 0x10010d0, .hex);
pub const XKB_KEY_Georgian_ban = __helpers.promoteIntLiteral(c_int, 0x10010d1, .hex);
pub const XKB_KEY_Georgian_gan = __helpers.promoteIntLiteral(c_int, 0x10010d2, .hex);
pub const XKB_KEY_Georgian_don = __helpers.promoteIntLiteral(c_int, 0x10010d3, .hex);
pub const XKB_KEY_Georgian_en = __helpers.promoteIntLiteral(c_int, 0x10010d4, .hex);
pub const XKB_KEY_Georgian_vin = __helpers.promoteIntLiteral(c_int, 0x10010d5, .hex);
pub const XKB_KEY_Georgian_zen = __helpers.promoteIntLiteral(c_int, 0x10010d6, .hex);
pub const XKB_KEY_Georgian_tan = __helpers.promoteIntLiteral(c_int, 0x10010d7, .hex);
pub const XKB_KEY_Georgian_in = __helpers.promoteIntLiteral(c_int, 0x10010d8, .hex);
pub const XKB_KEY_Georgian_kan = __helpers.promoteIntLiteral(c_int, 0x10010d9, .hex);
pub const XKB_KEY_Georgian_las = __helpers.promoteIntLiteral(c_int, 0x10010da, .hex);
pub const XKB_KEY_Georgian_man = __helpers.promoteIntLiteral(c_int, 0x10010db, .hex);
pub const XKB_KEY_Georgian_nar = __helpers.promoteIntLiteral(c_int, 0x10010dc, .hex);
pub const XKB_KEY_Georgian_on = __helpers.promoteIntLiteral(c_int, 0x10010dd, .hex);
pub const XKB_KEY_Georgian_par = __helpers.promoteIntLiteral(c_int, 0x10010de, .hex);
pub const XKB_KEY_Georgian_zhar = __helpers.promoteIntLiteral(c_int, 0x10010df, .hex);
pub const XKB_KEY_Georgian_rae = __helpers.promoteIntLiteral(c_int, 0x10010e0, .hex);
pub const XKB_KEY_Georgian_san = __helpers.promoteIntLiteral(c_int, 0x10010e1, .hex);
pub const XKB_KEY_Georgian_tar = __helpers.promoteIntLiteral(c_int, 0x10010e2, .hex);
pub const XKB_KEY_Georgian_un = __helpers.promoteIntLiteral(c_int, 0x10010e3, .hex);
pub const XKB_KEY_Georgian_phar = __helpers.promoteIntLiteral(c_int, 0x10010e4, .hex);
pub const XKB_KEY_Georgian_khar = __helpers.promoteIntLiteral(c_int, 0x10010e5, .hex);
pub const XKB_KEY_Georgian_ghan = __helpers.promoteIntLiteral(c_int, 0x10010e6, .hex);
pub const XKB_KEY_Georgian_qar = __helpers.promoteIntLiteral(c_int, 0x10010e7, .hex);
pub const XKB_KEY_Georgian_shin = __helpers.promoteIntLiteral(c_int, 0x10010e8, .hex);
pub const XKB_KEY_Georgian_chin = __helpers.promoteIntLiteral(c_int, 0x10010e9, .hex);
pub const XKB_KEY_Georgian_can = __helpers.promoteIntLiteral(c_int, 0x10010ea, .hex);
pub const XKB_KEY_Georgian_jil = __helpers.promoteIntLiteral(c_int, 0x10010eb, .hex);
pub const XKB_KEY_Georgian_cil = __helpers.promoteIntLiteral(c_int, 0x10010ec, .hex);
pub const XKB_KEY_Georgian_char = __helpers.promoteIntLiteral(c_int, 0x10010ed, .hex);
pub const XKB_KEY_Georgian_xan = __helpers.promoteIntLiteral(c_int, 0x10010ee, .hex);
pub const XKB_KEY_Georgian_jhan = __helpers.promoteIntLiteral(c_int, 0x10010ef, .hex);
pub const XKB_KEY_Georgian_hae = __helpers.promoteIntLiteral(c_int, 0x10010f0, .hex);
pub const XKB_KEY_Georgian_he = __helpers.promoteIntLiteral(c_int, 0x10010f1, .hex);
pub const XKB_KEY_Georgian_hie = __helpers.promoteIntLiteral(c_int, 0x10010f2, .hex);
pub const XKB_KEY_Georgian_we = __helpers.promoteIntLiteral(c_int, 0x10010f3, .hex);
pub const XKB_KEY_Georgian_har = __helpers.promoteIntLiteral(c_int, 0x10010f4, .hex);
pub const XKB_KEY_Georgian_hoe = __helpers.promoteIntLiteral(c_int, 0x10010f5, .hex);
pub const XKB_KEY_Georgian_fi = __helpers.promoteIntLiteral(c_int, 0x10010f6, .hex);
pub const XKB_KEY_Xabovedot = __helpers.promoteIntLiteral(c_int, 0x1001e8a, .hex);
pub const XKB_KEY_Ibreve = __helpers.promoteIntLiteral(c_int, 0x100012c, .hex);
pub const XKB_KEY_Zstroke = __helpers.promoteIntLiteral(c_int, 0x10001b5, .hex);
pub const XKB_KEY_Gcaron = __helpers.promoteIntLiteral(c_int, 0x10001e6, .hex);
pub const XKB_KEY_Ocaron = __helpers.promoteIntLiteral(c_int, 0x10001d1, .hex);
pub const XKB_KEY_Obarred = __helpers.promoteIntLiteral(c_int, 0x100019f, .hex);
pub const XKB_KEY_xabovedot = __helpers.promoteIntLiteral(c_int, 0x1001e8b, .hex);
pub const XKB_KEY_ibreve = __helpers.promoteIntLiteral(c_int, 0x100012d, .hex);
pub const XKB_KEY_zstroke = __helpers.promoteIntLiteral(c_int, 0x10001b6, .hex);
pub const XKB_KEY_gcaron = __helpers.promoteIntLiteral(c_int, 0x10001e7, .hex);
pub const XKB_KEY_ocaron = __helpers.promoteIntLiteral(c_int, 0x10001d2, .hex);
pub const XKB_KEY_obarred = __helpers.promoteIntLiteral(c_int, 0x1000275, .hex);
pub const XKB_KEY_SCHWA = __helpers.promoteIntLiteral(c_int, 0x100018f, .hex);
pub const XKB_KEY_schwa = __helpers.promoteIntLiteral(c_int, 0x1000259, .hex);
pub const XKB_KEY_EZH = __helpers.promoteIntLiteral(c_int, 0x10001b7, .hex);
pub const XKB_KEY_ezh = __helpers.promoteIntLiteral(c_int, 0x1000292, .hex);
pub const XKB_KEY_Lbelowdot = __helpers.promoteIntLiteral(c_int, 0x1001e36, .hex);
pub const XKB_KEY_lbelowdot = __helpers.promoteIntLiteral(c_int, 0x1001e37, .hex);
pub const XKB_KEY_Abelowdot = __helpers.promoteIntLiteral(c_int, 0x1001ea0, .hex);
pub const XKB_KEY_abelowdot = __helpers.promoteIntLiteral(c_int, 0x1001ea1, .hex);
pub const XKB_KEY_Ahook = __helpers.promoteIntLiteral(c_int, 0x1001ea2, .hex);
pub const XKB_KEY_ahook = __helpers.promoteIntLiteral(c_int, 0x1001ea3, .hex);
pub const XKB_KEY_Acircumflexacute = __helpers.promoteIntLiteral(c_int, 0x1001ea4, .hex);
pub const XKB_KEY_acircumflexacute = __helpers.promoteIntLiteral(c_int, 0x1001ea5, .hex);
pub const XKB_KEY_Acircumflexgrave = __helpers.promoteIntLiteral(c_int, 0x1001ea6, .hex);
pub const XKB_KEY_acircumflexgrave = __helpers.promoteIntLiteral(c_int, 0x1001ea7, .hex);
pub const XKB_KEY_Acircumflexhook = __helpers.promoteIntLiteral(c_int, 0x1001ea8, .hex);
pub const XKB_KEY_acircumflexhook = __helpers.promoteIntLiteral(c_int, 0x1001ea9, .hex);
pub const XKB_KEY_Acircumflextilde = __helpers.promoteIntLiteral(c_int, 0x1001eaa, .hex);
pub const XKB_KEY_acircumflextilde = __helpers.promoteIntLiteral(c_int, 0x1001eab, .hex);
pub const XKB_KEY_Acircumflexbelowdot = __helpers.promoteIntLiteral(c_int, 0x1001eac, .hex);
pub const XKB_KEY_acircumflexbelowdot = __helpers.promoteIntLiteral(c_int, 0x1001ead, .hex);
pub const XKB_KEY_Abreveacute = __helpers.promoteIntLiteral(c_int, 0x1001eae, .hex);
pub const XKB_KEY_abreveacute = __helpers.promoteIntLiteral(c_int, 0x1001eaf, .hex);
pub const XKB_KEY_Abrevegrave = __helpers.promoteIntLiteral(c_int, 0x1001eb0, .hex);
pub const XKB_KEY_abrevegrave = __helpers.promoteIntLiteral(c_int, 0x1001eb1, .hex);
pub const XKB_KEY_Abrevehook = __helpers.promoteIntLiteral(c_int, 0x1001eb2, .hex);
pub const XKB_KEY_abrevehook = __helpers.promoteIntLiteral(c_int, 0x1001eb3, .hex);
pub const XKB_KEY_Abrevetilde = __helpers.promoteIntLiteral(c_int, 0x1001eb4, .hex);
pub const XKB_KEY_abrevetilde = __helpers.promoteIntLiteral(c_int, 0x1001eb5, .hex);
pub const XKB_KEY_Abrevebelowdot = __helpers.promoteIntLiteral(c_int, 0x1001eb6, .hex);
pub const XKB_KEY_abrevebelowdot = __helpers.promoteIntLiteral(c_int, 0x1001eb7, .hex);
pub const XKB_KEY_Ebelowdot = __helpers.promoteIntLiteral(c_int, 0x1001eb8, .hex);
pub const XKB_KEY_ebelowdot = __helpers.promoteIntLiteral(c_int, 0x1001eb9, .hex);
pub const XKB_KEY_Ehook = __helpers.promoteIntLiteral(c_int, 0x1001eba, .hex);
pub const XKB_KEY_ehook = __helpers.promoteIntLiteral(c_int, 0x1001ebb, .hex);
pub const XKB_KEY_Etilde = __helpers.promoteIntLiteral(c_int, 0x1001ebc, .hex);
pub const XKB_KEY_etilde = __helpers.promoteIntLiteral(c_int, 0x1001ebd, .hex);
pub const XKB_KEY_Ecircumflexacute = __helpers.promoteIntLiteral(c_int, 0x1001ebe, .hex);
pub const XKB_KEY_ecircumflexacute = __helpers.promoteIntLiteral(c_int, 0x1001ebf, .hex);
pub const XKB_KEY_Ecircumflexgrave = __helpers.promoteIntLiteral(c_int, 0x1001ec0, .hex);
pub const XKB_KEY_ecircumflexgrave = __helpers.promoteIntLiteral(c_int, 0x1001ec1, .hex);
pub const XKB_KEY_Ecircumflexhook = __helpers.promoteIntLiteral(c_int, 0x1001ec2, .hex);
pub const XKB_KEY_ecircumflexhook = __helpers.promoteIntLiteral(c_int, 0x1001ec3, .hex);
pub const XKB_KEY_Ecircumflextilde = __helpers.promoteIntLiteral(c_int, 0x1001ec4, .hex);
pub const XKB_KEY_ecircumflextilde = __helpers.promoteIntLiteral(c_int, 0x1001ec5, .hex);
pub const XKB_KEY_Ecircumflexbelowdot = __helpers.promoteIntLiteral(c_int, 0x1001ec6, .hex);
pub const XKB_KEY_ecircumflexbelowdot = __helpers.promoteIntLiteral(c_int, 0x1001ec7, .hex);
pub const XKB_KEY_Ihook = __helpers.promoteIntLiteral(c_int, 0x1001ec8, .hex);
pub const XKB_KEY_ihook = __helpers.promoteIntLiteral(c_int, 0x1001ec9, .hex);
pub const XKB_KEY_Ibelowdot = __helpers.promoteIntLiteral(c_int, 0x1001eca, .hex);
pub const XKB_KEY_ibelowdot = __helpers.promoteIntLiteral(c_int, 0x1001ecb, .hex);
pub const XKB_KEY_Obelowdot = __helpers.promoteIntLiteral(c_int, 0x1001ecc, .hex);
pub const XKB_KEY_obelowdot = __helpers.promoteIntLiteral(c_int, 0x1001ecd, .hex);
pub const XKB_KEY_Ohook = __helpers.promoteIntLiteral(c_int, 0x1001ece, .hex);
pub const XKB_KEY_ohook = __helpers.promoteIntLiteral(c_int, 0x1001ecf, .hex);
pub const XKB_KEY_Ocircumflexacute = __helpers.promoteIntLiteral(c_int, 0x1001ed0, .hex);
pub const XKB_KEY_ocircumflexacute = __helpers.promoteIntLiteral(c_int, 0x1001ed1, .hex);
pub const XKB_KEY_Ocircumflexgrave = __helpers.promoteIntLiteral(c_int, 0x1001ed2, .hex);
pub const XKB_KEY_ocircumflexgrave = __helpers.promoteIntLiteral(c_int, 0x1001ed3, .hex);
pub const XKB_KEY_Ocircumflexhook = __helpers.promoteIntLiteral(c_int, 0x1001ed4, .hex);
pub const XKB_KEY_ocircumflexhook = __helpers.promoteIntLiteral(c_int, 0x1001ed5, .hex);
pub const XKB_KEY_Ocircumflextilde = __helpers.promoteIntLiteral(c_int, 0x1001ed6, .hex);
pub const XKB_KEY_ocircumflextilde = __helpers.promoteIntLiteral(c_int, 0x1001ed7, .hex);
pub const XKB_KEY_Ocircumflexbelowdot = __helpers.promoteIntLiteral(c_int, 0x1001ed8, .hex);
pub const XKB_KEY_ocircumflexbelowdot = __helpers.promoteIntLiteral(c_int, 0x1001ed9, .hex);
pub const XKB_KEY_Ohornacute = __helpers.promoteIntLiteral(c_int, 0x1001eda, .hex);
pub const XKB_KEY_ohornacute = __helpers.promoteIntLiteral(c_int, 0x1001edb, .hex);
pub const XKB_KEY_Ohorngrave = __helpers.promoteIntLiteral(c_int, 0x1001edc, .hex);
pub const XKB_KEY_ohorngrave = __helpers.promoteIntLiteral(c_int, 0x1001edd, .hex);
pub const XKB_KEY_Ohornhook = __helpers.promoteIntLiteral(c_int, 0x1001ede, .hex);
pub const XKB_KEY_ohornhook = __helpers.promoteIntLiteral(c_int, 0x1001edf, .hex);
pub const XKB_KEY_Ohorntilde = __helpers.promoteIntLiteral(c_int, 0x1001ee0, .hex);
pub const XKB_KEY_ohorntilde = __helpers.promoteIntLiteral(c_int, 0x1001ee1, .hex);
pub const XKB_KEY_Ohornbelowdot = __helpers.promoteIntLiteral(c_int, 0x1001ee2, .hex);
pub const XKB_KEY_ohornbelowdot = __helpers.promoteIntLiteral(c_int, 0x1001ee3, .hex);
pub const XKB_KEY_Ubelowdot = __helpers.promoteIntLiteral(c_int, 0x1001ee4, .hex);
pub const XKB_KEY_ubelowdot = __helpers.promoteIntLiteral(c_int, 0x1001ee5, .hex);
pub const XKB_KEY_Uhook = __helpers.promoteIntLiteral(c_int, 0x1001ee6, .hex);
pub const XKB_KEY_uhook = __helpers.promoteIntLiteral(c_int, 0x1001ee7, .hex);
pub const XKB_KEY_Uhornacute = __helpers.promoteIntLiteral(c_int, 0x1001ee8, .hex);
pub const XKB_KEY_uhornacute = __helpers.promoteIntLiteral(c_int, 0x1001ee9, .hex);
pub const XKB_KEY_Uhorngrave = __helpers.promoteIntLiteral(c_int, 0x1001eea, .hex);
pub const XKB_KEY_uhorngrave = __helpers.promoteIntLiteral(c_int, 0x1001eeb, .hex);
pub const XKB_KEY_Uhornhook = __helpers.promoteIntLiteral(c_int, 0x1001eec, .hex);
pub const XKB_KEY_uhornhook = __helpers.promoteIntLiteral(c_int, 0x1001eed, .hex);
pub const XKB_KEY_Uhorntilde = __helpers.promoteIntLiteral(c_int, 0x1001eee, .hex);
pub const XKB_KEY_uhorntilde = __helpers.promoteIntLiteral(c_int, 0x1001eef, .hex);
pub const XKB_KEY_Uhornbelowdot = __helpers.promoteIntLiteral(c_int, 0x1001ef0, .hex);
pub const XKB_KEY_uhornbelowdot = __helpers.promoteIntLiteral(c_int, 0x1001ef1, .hex);
pub const XKB_KEY_Ybelowdot = __helpers.promoteIntLiteral(c_int, 0x1001ef4, .hex);
pub const XKB_KEY_ybelowdot = __helpers.promoteIntLiteral(c_int, 0x1001ef5, .hex);
pub const XKB_KEY_Yhook = __helpers.promoteIntLiteral(c_int, 0x1001ef6, .hex);
pub const XKB_KEY_yhook = __helpers.promoteIntLiteral(c_int, 0x1001ef7, .hex);
pub const XKB_KEY_Ytilde = __helpers.promoteIntLiteral(c_int, 0x1001ef8, .hex);
pub const XKB_KEY_ytilde = __helpers.promoteIntLiteral(c_int, 0x1001ef9, .hex);
pub const XKB_KEY_Ohorn = __helpers.promoteIntLiteral(c_int, 0x10001a0, .hex);
pub const XKB_KEY_ohorn = __helpers.promoteIntLiteral(c_int, 0x10001a1, .hex);
pub const XKB_KEY_Uhorn = __helpers.promoteIntLiteral(c_int, 0x10001af, .hex);
pub const XKB_KEY_uhorn = __helpers.promoteIntLiteral(c_int, 0x10001b0, .hex);
pub const XKB_KEY_combining_tilde = __helpers.promoteIntLiteral(c_int, 0x1000303, .hex);
pub const XKB_KEY_combining_grave = __helpers.promoteIntLiteral(c_int, 0x1000300, .hex);
pub const XKB_KEY_combining_acute = __helpers.promoteIntLiteral(c_int, 0x1000301, .hex);
pub const XKB_KEY_combining_hook = __helpers.promoteIntLiteral(c_int, 0x1000309, .hex);
pub const XKB_KEY_combining_belowdot = __helpers.promoteIntLiteral(c_int, 0x1000323, .hex);
pub const XKB_KEY_EcuSign = __helpers.promoteIntLiteral(c_int, 0x10020a0, .hex);
pub const XKB_KEY_ColonSign = __helpers.promoteIntLiteral(c_int, 0x10020a1, .hex);
pub const XKB_KEY_CruzeiroSign = __helpers.promoteIntLiteral(c_int, 0x10020a2, .hex);
pub const XKB_KEY_FFrancSign = __helpers.promoteIntLiteral(c_int, 0x10020a3, .hex);
pub const XKB_KEY_LiraSign = __helpers.promoteIntLiteral(c_int, 0x10020a4, .hex);
pub const XKB_KEY_MillSign = __helpers.promoteIntLiteral(c_int, 0x10020a5, .hex);
pub const XKB_KEY_NairaSign = __helpers.promoteIntLiteral(c_int, 0x10020a6, .hex);
pub const XKB_KEY_PesetaSign = __helpers.promoteIntLiteral(c_int, 0x10020a7, .hex);
pub const XKB_KEY_RupeeSign = __helpers.promoteIntLiteral(c_int, 0x10020a8, .hex);
pub const XKB_KEY_WonSign = __helpers.promoteIntLiteral(c_int, 0x10020a9, .hex);
pub const XKB_KEY_NewSheqelSign = __helpers.promoteIntLiteral(c_int, 0x10020aa, .hex);
pub const XKB_KEY_DongSign = __helpers.promoteIntLiteral(c_int, 0x10020ab, .hex);
pub const XKB_KEY_EuroSign = @as(c_int, 0x20ac);
pub const XKB_KEY_zerosuperior = __helpers.promoteIntLiteral(c_int, 0x1002070, .hex);
pub const XKB_KEY_foursuperior = __helpers.promoteIntLiteral(c_int, 0x1002074, .hex);
pub const XKB_KEY_fivesuperior = __helpers.promoteIntLiteral(c_int, 0x1002075, .hex);
pub const XKB_KEY_sixsuperior = __helpers.promoteIntLiteral(c_int, 0x1002076, .hex);
pub const XKB_KEY_sevensuperior = __helpers.promoteIntLiteral(c_int, 0x1002077, .hex);
pub const XKB_KEY_eightsuperior = __helpers.promoteIntLiteral(c_int, 0x1002078, .hex);
pub const XKB_KEY_ninesuperior = __helpers.promoteIntLiteral(c_int, 0x1002079, .hex);
pub const XKB_KEY_zerosubscript = __helpers.promoteIntLiteral(c_int, 0x1002080, .hex);
pub const XKB_KEY_onesubscript = __helpers.promoteIntLiteral(c_int, 0x1002081, .hex);
pub const XKB_KEY_twosubscript = __helpers.promoteIntLiteral(c_int, 0x1002082, .hex);
pub const XKB_KEY_threesubscript = __helpers.promoteIntLiteral(c_int, 0x1002083, .hex);
pub const XKB_KEY_foursubscript = __helpers.promoteIntLiteral(c_int, 0x1002084, .hex);
pub const XKB_KEY_fivesubscript = __helpers.promoteIntLiteral(c_int, 0x1002085, .hex);
pub const XKB_KEY_sixsubscript = __helpers.promoteIntLiteral(c_int, 0x1002086, .hex);
pub const XKB_KEY_sevensubscript = __helpers.promoteIntLiteral(c_int, 0x1002087, .hex);
pub const XKB_KEY_eightsubscript = __helpers.promoteIntLiteral(c_int, 0x1002088, .hex);
pub const XKB_KEY_ninesubscript = __helpers.promoteIntLiteral(c_int, 0x1002089, .hex);
pub const XKB_KEY_partdifferential = __helpers.promoteIntLiteral(c_int, 0x1002202, .hex);
pub const XKB_KEY_emptyset = __helpers.promoteIntLiteral(c_int, 0x1002205, .hex);
pub const XKB_KEY_elementof = __helpers.promoteIntLiteral(c_int, 0x1002208, .hex);
pub const XKB_KEY_notelementof = __helpers.promoteIntLiteral(c_int, 0x1002209, .hex);
pub const XKB_KEY_containsas = __helpers.promoteIntLiteral(c_int, 0x100220b, .hex);
pub const XKB_KEY_squareroot = __helpers.promoteIntLiteral(c_int, 0x100221a, .hex);
pub const XKB_KEY_cuberoot = __helpers.promoteIntLiteral(c_int, 0x100221b, .hex);
pub const XKB_KEY_fourthroot = __helpers.promoteIntLiteral(c_int, 0x100221c, .hex);
pub const XKB_KEY_dintegral = __helpers.promoteIntLiteral(c_int, 0x100222c, .hex);
pub const XKB_KEY_tintegral = __helpers.promoteIntLiteral(c_int, 0x100222d, .hex);
pub const XKB_KEY_because = __helpers.promoteIntLiteral(c_int, 0x1002235, .hex);
pub const XKB_KEY_approxeq = __helpers.promoteIntLiteral(c_int, 0x1002248, .hex);
pub const XKB_KEY_notapproxeq = __helpers.promoteIntLiteral(c_int, 0x1002247, .hex);
pub const XKB_KEY_notidentical = __helpers.promoteIntLiteral(c_int, 0x1002262, .hex);
pub const XKB_KEY_stricteq = __helpers.promoteIntLiteral(c_int, 0x1002263, .hex);
pub const XKB_KEY_braille_dot_1 = __helpers.promoteIntLiteral(c_int, 0xfff1, .hex);
pub const XKB_KEY_braille_dot_2 = __helpers.promoteIntLiteral(c_int, 0xfff2, .hex);
pub const XKB_KEY_braille_dot_3 = __helpers.promoteIntLiteral(c_int, 0xfff3, .hex);
pub const XKB_KEY_braille_dot_4 = __helpers.promoteIntLiteral(c_int, 0xfff4, .hex);
pub const XKB_KEY_braille_dot_5 = __helpers.promoteIntLiteral(c_int, 0xfff5, .hex);
pub const XKB_KEY_braille_dot_6 = __helpers.promoteIntLiteral(c_int, 0xfff6, .hex);
pub const XKB_KEY_braille_dot_7 = __helpers.promoteIntLiteral(c_int, 0xfff7, .hex);
pub const XKB_KEY_braille_dot_8 = __helpers.promoteIntLiteral(c_int, 0xfff8, .hex);
pub const XKB_KEY_braille_dot_9 = __helpers.promoteIntLiteral(c_int, 0xfff9, .hex);
pub const XKB_KEY_braille_dot_10 = __helpers.promoteIntLiteral(c_int, 0xfffa, .hex);
pub const XKB_KEY_braille_blank = __helpers.promoteIntLiteral(c_int, 0x1002800, .hex);
pub const XKB_KEY_braille_dots_1 = __helpers.promoteIntLiteral(c_int, 0x1002801, .hex);
pub const XKB_KEY_braille_dots_2 = __helpers.promoteIntLiteral(c_int, 0x1002802, .hex);
pub const XKB_KEY_braille_dots_12 = __helpers.promoteIntLiteral(c_int, 0x1002803, .hex);
pub const XKB_KEY_braille_dots_3 = __helpers.promoteIntLiteral(c_int, 0x1002804, .hex);
pub const XKB_KEY_braille_dots_13 = __helpers.promoteIntLiteral(c_int, 0x1002805, .hex);
pub const XKB_KEY_braille_dots_23 = __helpers.promoteIntLiteral(c_int, 0x1002806, .hex);
pub const XKB_KEY_braille_dots_123 = __helpers.promoteIntLiteral(c_int, 0x1002807, .hex);
pub const XKB_KEY_braille_dots_4 = __helpers.promoteIntLiteral(c_int, 0x1002808, .hex);
pub const XKB_KEY_braille_dots_14 = __helpers.promoteIntLiteral(c_int, 0x1002809, .hex);
pub const XKB_KEY_braille_dots_24 = __helpers.promoteIntLiteral(c_int, 0x100280a, .hex);
pub const XKB_KEY_braille_dots_124 = __helpers.promoteIntLiteral(c_int, 0x100280b, .hex);
pub const XKB_KEY_braille_dots_34 = __helpers.promoteIntLiteral(c_int, 0x100280c, .hex);
pub const XKB_KEY_braille_dots_134 = __helpers.promoteIntLiteral(c_int, 0x100280d, .hex);
pub const XKB_KEY_braille_dots_234 = __helpers.promoteIntLiteral(c_int, 0x100280e, .hex);
pub const XKB_KEY_braille_dots_1234 = __helpers.promoteIntLiteral(c_int, 0x100280f, .hex);
pub const XKB_KEY_braille_dots_5 = __helpers.promoteIntLiteral(c_int, 0x1002810, .hex);
pub const XKB_KEY_braille_dots_15 = __helpers.promoteIntLiteral(c_int, 0x1002811, .hex);
pub const XKB_KEY_braille_dots_25 = __helpers.promoteIntLiteral(c_int, 0x1002812, .hex);
pub const XKB_KEY_braille_dots_125 = __helpers.promoteIntLiteral(c_int, 0x1002813, .hex);
pub const XKB_KEY_braille_dots_35 = __helpers.promoteIntLiteral(c_int, 0x1002814, .hex);
pub const XKB_KEY_braille_dots_135 = __helpers.promoteIntLiteral(c_int, 0x1002815, .hex);
pub const XKB_KEY_braille_dots_235 = __helpers.promoteIntLiteral(c_int, 0x1002816, .hex);
pub const XKB_KEY_braille_dots_1235 = __helpers.promoteIntLiteral(c_int, 0x1002817, .hex);
pub const XKB_KEY_braille_dots_45 = __helpers.promoteIntLiteral(c_int, 0x1002818, .hex);
pub const XKB_KEY_braille_dots_145 = __helpers.promoteIntLiteral(c_int, 0x1002819, .hex);
pub const XKB_KEY_braille_dots_245 = __helpers.promoteIntLiteral(c_int, 0x100281a, .hex);
pub const XKB_KEY_braille_dots_1245 = __helpers.promoteIntLiteral(c_int, 0x100281b, .hex);
pub const XKB_KEY_braille_dots_345 = __helpers.promoteIntLiteral(c_int, 0x100281c, .hex);
pub const XKB_KEY_braille_dots_1345 = __helpers.promoteIntLiteral(c_int, 0x100281d, .hex);
pub const XKB_KEY_braille_dots_2345 = __helpers.promoteIntLiteral(c_int, 0x100281e, .hex);
pub const XKB_KEY_braille_dots_12345 = __helpers.promoteIntLiteral(c_int, 0x100281f, .hex);
pub const XKB_KEY_braille_dots_6 = __helpers.promoteIntLiteral(c_int, 0x1002820, .hex);
pub const XKB_KEY_braille_dots_16 = __helpers.promoteIntLiteral(c_int, 0x1002821, .hex);
pub const XKB_KEY_braille_dots_26 = __helpers.promoteIntLiteral(c_int, 0x1002822, .hex);
pub const XKB_KEY_braille_dots_126 = __helpers.promoteIntLiteral(c_int, 0x1002823, .hex);
pub const XKB_KEY_braille_dots_36 = __helpers.promoteIntLiteral(c_int, 0x1002824, .hex);
pub const XKB_KEY_braille_dots_136 = __helpers.promoteIntLiteral(c_int, 0x1002825, .hex);
pub const XKB_KEY_braille_dots_236 = __helpers.promoteIntLiteral(c_int, 0x1002826, .hex);
pub const XKB_KEY_braille_dots_1236 = __helpers.promoteIntLiteral(c_int, 0x1002827, .hex);
pub const XKB_KEY_braille_dots_46 = __helpers.promoteIntLiteral(c_int, 0x1002828, .hex);
pub const XKB_KEY_braille_dots_146 = __helpers.promoteIntLiteral(c_int, 0x1002829, .hex);
pub const XKB_KEY_braille_dots_246 = __helpers.promoteIntLiteral(c_int, 0x100282a, .hex);
pub const XKB_KEY_braille_dots_1246 = __helpers.promoteIntLiteral(c_int, 0x100282b, .hex);
pub const XKB_KEY_braille_dots_346 = __helpers.promoteIntLiteral(c_int, 0x100282c, .hex);
pub const XKB_KEY_braille_dots_1346 = __helpers.promoteIntLiteral(c_int, 0x100282d, .hex);
pub const XKB_KEY_braille_dots_2346 = __helpers.promoteIntLiteral(c_int, 0x100282e, .hex);
pub const XKB_KEY_braille_dots_12346 = __helpers.promoteIntLiteral(c_int, 0x100282f, .hex);
pub const XKB_KEY_braille_dots_56 = __helpers.promoteIntLiteral(c_int, 0x1002830, .hex);
pub const XKB_KEY_braille_dots_156 = __helpers.promoteIntLiteral(c_int, 0x1002831, .hex);
pub const XKB_KEY_braille_dots_256 = __helpers.promoteIntLiteral(c_int, 0x1002832, .hex);
pub const XKB_KEY_braille_dots_1256 = __helpers.promoteIntLiteral(c_int, 0x1002833, .hex);
pub const XKB_KEY_braille_dots_356 = __helpers.promoteIntLiteral(c_int, 0x1002834, .hex);
pub const XKB_KEY_braille_dots_1356 = __helpers.promoteIntLiteral(c_int, 0x1002835, .hex);
pub const XKB_KEY_braille_dots_2356 = __helpers.promoteIntLiteral(c_int, 0x1002836, .hex);
pub const XKB_KEY_braille_dots_12356 = __helpers.promoteIntLiteral(c_int, 0x1002837, .hex);
pub const XKB_KEY_braille_dots_456 = __helpers.promoteIntLiteral(c_int, 0x1002838, .hex);
pub const XKB_KEY_braille_dots_1456 = __helpers.promoteIntLiteral(c_int, 0x1002839, .hex);
pub const XKB_KEY_braille_dots_2456 = __helpers.promoteIntLiteral(c_int, 0x100283a, .hex);
pub const XKB_KEY_braille_dots_12456 = __helpers.promoteIntLiteral(c_int, 0x100283b, .hex);
pub const XKB_KEY_braille_dots_3456 = __helpers.promoteIntLiteral(c_int, 0x100283c, .hex);
pub const XKB_KEY_braille_dots_13456 = __helpers.promoteIntLiteral(c_int, 0x100283d, .hex);
pub const XKB_KEY_braille_dots_23456 = __helpers.promoteIntLiteral(c_int, 0x100283e, .hex);
pub const XKB_KEY_braille_dots_123456 = __helpers.promoteIntLiteral(c_int, 0x100283f, .hex);
pub const XKB_KEY_braille_dots_7 = __helpers.promoteIntLiteral(c_int, 0x1002840, .hex);
pub const XKB_KEY_braille_dots_17 = __helpers.promoteIntLiteral(c_int, 0x1002841, .hex);
pub const XKB_KEY_braille_dots_27 = __helpers.promoteIntLiteral(c_int, 0x1002842, .hex);
pub const XKB_KEY_braille_dots_127 = __helpers.promoteIntLiteral(c_int, 0x1002843, .hex);
pub const XKB_KEY_braille_dots_37 = __helpers.promoteIntLiteral(c_int, 0x1002844, .hex);
pub const XKB_KEY_braille_dots_137 = __helpers.promoteIntLiteral(c_int, 0x1002845, .hex);
pub const XKB_KEY_braille_dots_237 = __helpers.promoteIntLiteral(c_int, 0x1002846, .hex);
pub const XKB_KEY_braille_dots_1237 = __helpers.promoteIntLiteral(c_int, 0x1002847, .hex);
pub const XKB_KEY_braille_dots_47 = __helpers.promoteIntLiteral(c_int, 0x1002848, .hex);
pub const XKB_KEY_braille_dots_147 = __helpers.promoteIntLiteral(c_int, 0x1002849, .hex);
pub const XKB_KEY_braille_dots_247 = __helpers.promoteIntLiteral(c_int, 0x100284a, .hex);
pub const XKB_KEY_braille_dots_1247 = __helpers.promoteIntLiteral(c_int, 0x100284b, .hex);
pub const XKB_KEY_braille_dots_347 = __helpers.promoteIntLiteral(c_int, 0x100284c, .hex);
pub const XKB_KEY_braille_dots_1347 = __helpers.promoteIntLiteral(c_int, 0x100284d, .hex);
pub const XKB_KEY_braille_dots_2347 = __helpers.promoteIntLiteral(c_int, 0x100284e, .hex);
pub const XKB_KEY_braille_dots_12347 = __helpers.promoteIntLiteral(c_int, 0x100284f, .hex);
pub const XKB_KEY_braille_dots_57 = __helpers.promoteIntLiteral(c_int, 0x1002850, .hex);
pub const XKB_KEY_braille_dots_157 = __helpers.promoteIntLiteral(c_int, 0x1002851, .hex);
pub const XKB_KEY_braille_dots_257 = __helpers.promoteIntLiteral(c_int, 0x1002852, .hex);
pub const XKB_KEY_braille_dots_1257 = __helpers.promoteIntLiteral(c_int, 0x1002853, .hex);
pub const XKB_KEY_braille_dots_357 = __helpers.promoteIntLiteral(c_int, 0x1002854, .hex);
pub const XKB_KEY_braille_dots_1357 = __helpers.promoteIntLiteral(c_int, 0x1002855, .hex);
pub const XKB_KEY_braille_dots_2357 = __helpers.promoteIntLiteral(c_int, 0x1002856, .hex);
pub const XKB_KEY_braille_dots_12357 = __helpers.promoteIntLiteral(c_int, 0x1002857, .hex);
pub const XKB_KEY_braille_dots_457 = __helpers.promoteIntLiteral(c_int, 0x1002858, .hex);
pub const XKB_KEY_braille_dots_1457 = __helpers.promoteIntLiteral(c_int, 0x1002859, .hex);
pub const XKB_KEY_braille_dots_2457 = __helpers.promoteIntLiteral(c_int, 0x100285a, .hex);
pub const XKB_KEY_braille_dots_12457 = __helpers.promoteIntLiteral(c_int, 0x100285b, .hex);
pub const XKB_KEY_braille_dots_3457 = __helpers.promoteIntLiteral(c_int, 0x100285c, .hex);
pub const XKB_KEY_braille_dots_13457 = __helpers.promoteIntLiteral(c_int, 0x100285d, .hex);
pub const XKB_KEY_braille_dots_23457 = __helpers.promoteIntLiteral(c_int, 0x100285e, .hex);
pub const XKB_KEY_braille_dots_123457 = __helpers.promoteIntLiteral(c_int, 0x100285f, .hex);
pub const XKB_KEY_braille_dots_67 = __helpers.promoteIntLiteral(c_int, 0x1002860, .hex);
pub const XKB_KEY_braille_dots_167 = __helpers.promoteIntLiteral(c_int, 0x1002861, .hex);
pub const XKB_KEY_braille_dots_267 = __helpers.promoteIntLiteral(c_int, 0x1002862, .hex);
pub const XKB_KEY_braille_dots_1267 = __helpers.promoteIntLiteral(c_int, 0x1002863, .hex);
pub const XKB_KEY_braille_dots_367 = __helpers.promoteIntLiteral(c_int, 0x1002864, .hex);
pub const XKB_KEY_braille_dots_1367 = __helpers.promoteIntLiteral(c_int, 0x1002865, .hex);
pub const XKB_KEY_braille_dots_2367 = __helpers.promoteIntLiteral(c_int, 0x1002866, .hex);
pub const XKB_KEY_braille_dots_12367 = __helpers.promoteIntLiteral(c_int, 0x1002867, .hex);
pub const XKB_KEY_braille_dots_467 = __helpers.promoteIntLiteral(c_int, 0x1002868, .hex);
pub const XKB_KEY_braille_dots_1467 = __helpers.promoteIntLiteral(c_int, 0x1002869, .hex);
pub const XKB_KEY_braille_dots_2467 = __helpers.promoteIntLiteral(c_int, 0x100286a, .hex);
pub const XKB_KEY_braille_dots_12467 = __helpers.promoteIntLiteral(c_int, 0x100286b, .hex);
pub const XKB_KEY_braille_dots_3467 = __helpers.promoteIntLiteral(c_int, 0x100286c, .hex);
pub const XKB_KEY_braille_dots_13467 = __helpers.promoteIntLiteral(c_int, 0x100286d, .hex);
pub const XKB_KEY_braille_dots_23467 = __helpers.promoteIntLiteral(c_int, 0x100286e, .hex);
pub const XKB_KEY_braille_dots_123467 = __helpers.promoteIntLiteral(c_int, 0x100286f, .hex);
pub const XKB_KEY_braille_dots_567 = __helpers.promoteIntLiteral(c_int, 0x1002870, .hex);
pub const XKB_KEY_braille_dots_1567 = __helpers.promoteIntLiteral(c_int, 0x1002871, .hex);
pub const XKB_KEY_braille_dots_2567 = __helpers.promoteIntLiteral(c_int, 0x1002872, .hex);
pub const XKB_KEY_braille_dots_12567 = __helpers.promoteIntLiteral(c_int, 0x1002873, .hex);
pub const XKB_KEY_braille_dots_3567 = __helpers.promoteIntLiteral(c_int, 0x1002874, .hex);
pub const XKB_KEY_braille_dots_13567 = __helpers.promoteIntLiteral(c_int, 0x1002875, .hex);
pub const XKB_KEY_braille_dots_23567 = __helpers.promoteIntLiteral(c_int, 0x1002876, .hex);
pub const XKB_KEY_braille_dots_123567 = __helpers.promoteIntLiteral(c_int, 0x1002877, .hex);
pub const XKB_KEY_braille_dots_4567 = __helpers.promoteIntLiteral(c_int, 0x1002878, .hex);
pub const XKB_KEY_braille_dots_14567 = __helpers.promoteIntLiteral(c_int, 0x1002879, .hex);
pub const XKB_KEY_braille_dots_24567 = __helpers.promoteIntLiteral(c_int, 0x100287a, .hex);
pub const XKB_KEY_braille_dots_124567 = __helpers.promoteIntLiteral(c_int, 0x100287b, .hex);
pub const XKB_KEY_braille_dots_34567 = __helpers.promoteIntLiteral(c_int, 0x100287c, .hex);
pub const XKB_KEY_braille_dots_134567 = __helpers.promoteIntLiteral(c_int, 0x100287d, .hex);
pub const XKB_KEY_braille_dots_234567 = __helpers.promoteIntLiteral(c_int, 0x100287e, .hex);
pub const XKB_KEY_braille_dots_1234567 = __helpers.promoteIntLiteral(c_int, 0x100287f, .hex);
pub const XKB_KEY_braille_dots_8 = __helpers.promoteIntLiteral(c_int, 0x1002880, .hex);
pub const XKB_KEY_braille_dots_18 = __helpers.promoteIntLiteral(c_int, 0x1002881, .hex);
pub const XKB_KEY_braille_dots_28 = __helpers.promoteIntLiteral(c_int, 0x1002882, .hex);
pub const XKB_KEY_braille_dots_128 = __helpers.promoteIntLiteral(c_int, 0x1002883, .hex);
pub const XKB_KEY_braille_dots_38 = __helpers.promoteIntLiteral(c_int, 0x1002884, .hex);
pub const XKB_KEY_braille_dots_138 = __helpers.promoteIntLiteral(c_int, 0x1002885, .hex);
pub const XKB_KEY_braille_dots_238 = __helpers.promoteIntLiteral(c_int, 0x1002886, .hex);
pub const XKB_KEY_braille_dots_1238 = __helpers.promoteIntLiteral(c_int, 0x1002887, .hex);
pub const XKB_KEY_braille_dots_48 = __helpers.promoteIntLiteral(c_int, 0x1002888, .hex);
pub const XKB_KEY_braille_dots_148 = __helpers.promoteIntLiteral(c_int, 0x1002889, .hex);
pub const XKB_KEY_braille_dots_248 = __helpers.promoteIntLiteral(c_int, 0x100288a, .hex);
pub const XKB_KEY_braille_dots_1248 = __helpers.promoteIntLiteral(c_int, 0x100288b, .hex);
pub const XKB_KEY_braille_dots_348 = __helpers.promoteIntLiteral(c_int, 0x100288c, .hex);
pub const XKB_KEY_braille_dots_1348 = __helpers.promoteIntLiteral(c_int, 0x100288d, .hex);
pub const XKB_KEY_braille_dots_2348 = __helpers.promoteIntLiteral(c_int, 0x100288e, .hex);
pub const XKB_KEY_braille_dots_12348 = __helpers.promoteIntLiteral(c_int, 0x100288f, .hex);
pub const XKB_KEY_braille_dots_58 = __helpers.promoteIntLiteral(c_int, 0x1002890, .hex);
pub const XKB_KEY_braille_dots_158 = __helpers.promoteIntLiteral(c_int, 0x1002891, .hex);
pub const XKB_KEY_braille_dots_258 = __helpers.promoteIntLiteral(c_int, 0x1002892, .hex);
pub const XKB_KEY_braille_dots_1258 = __helpers.promoteIntLiteral(c_int, 0x1002893, .hex);
pub const XKB_KEY_braille_dots_358 = __helpers.promoteIntLiteral(c_int, 0x1002894, .hex);
pub const XKB_KEY_braille_dots_1358 = __helpers.promoteIntLiteral(c_int, 0x1002895, .hex);
pub const XKB_KEY_braille_dots_2358 = __helpers.promoteIntLiteral(c_int, 0x1002896, .hex);
pub const XKB_KEY_braille_dots_12358 = __helpers.promoteIntLiteral(c_int, 0x1002897, .hex);
pub const XKB_KEY_braille_dots_458 = __helpers.promoteIntLiteral(c_int, 0x1002898, .hex);
pub const XKB_KEY_braille_dots_1458 = __helpers.promoteIntLiteral(c_int, 0x1002899, .hex);
pub const XKB_KEY_braille_dots_2458 = __helpers.promoteIntLiteral(c_int, 0x100289a, .hex);
pub const XKB_KEY_braille_dots_12458 = __helpers.promoteIntLiteral(c_int, 0x100289b, .hex);
pub const XKB_KEY_braille_dots_3458 = __helpers.promoteIntLiteral(c_int, 0x100289c, .hex);
pub const XKB_KEY_braille_dots_13458 = __helpers.promoteIntLiteral(c_int, 0x100289d, .hex);
pub const XKB_KEY_braille_dots_23458 = __helpers.promoteIntLiteral(c_int, 0x100289e, .hex);
pub const XKB_KEY_braille_dots_123458 = __helpers.promoteIntLiteral(c_int, 0x100289f, .hex);
pub const XKB_KEY_braille_dots_68 = __helpers.promoteIntLiteral(c_int, 0x10028a0, .hex);
pub const XKB_KEY_braille_dots_168 = __helpers.promoteIntLiteral(c_int, 0x10028a1, .hex);
pub const XKB_KEY_braille_dots_268 = __helpers.promoteIntLiteral(c_int, 0x10028a2, .hex);
pub const XKB_KEY_braille_dots_1268 = __helpers.promoteIntLiteral(c_int, 0x10028a3, .hex);
pub const XKB_KEY_braille_dots_368 = __helpers.promoteIntLiteral(c_int, 0x10028a4, .hex);
pub const XKB_KEY_braille_dots_1368 = __helpers.promoteIntLiteral(c_int, 0x10028a5, .hex);
pub const XKB_KEY_braille_dots_2368 = __helpers.promoteIntLiteral(c_int, 0x10028a6, .hex);
pub const XKB_KEY_braille_dots_12368 = __helpers.promoteIntLiteral(c_int, 0x10028a7, .hex);
pub const XKB_KEY_braille_dots_468 = __helpers.promoteIntLiteral(c_int, 0x10028a8, .hex);
pub const XKB_KEY_braille_dots_1468 = __helpers.promoteIntLiteral(c_int, 0x10028a9, .hex);
pub const XKB_KEY_braille_dots_2468 = __helpers.promoteIntLiteral(c_int, 0x10028aa, .hex);
pub const XKB_KEY_braille_dots_12468 = __helpers.promoteIntLiteral(c_int, 0x10028ab, .hex);
pub const XKB_KEY_braille_dots_3468 = __helpers.promoteIntLiteral(c_int, 0x10028ac, .hex);
pub const XKB_KEY_braille_dots_13468 = __helpers.promoteIntLiteral(c_int, 0x10028ad, .hex);
pub const XKB_KEY_braille_dots_23468 = __helpers.promoteIntLiteral(c_int, 0x10028ae, .hex);
pub const XKB_KEY_braille_dots_123468 = __helpers.promoteIntLiteral(c_int, 0x10028af, .hex);
pub const XKB_KEY_braille_dots_568 = __helpers.promoteIntLiteral(c_int, 0x10028b0, .hex);
pub const XKB_KEY_braille_dots_1568 = __helpers.promoteIntLiteral(c_int, 0x10028b1, .hex);
pub const XKB_KEY_braille_dots_2568 = __helpers.promoteIntLiteral(c_int, 0x10028b2, .hex);
pub const XKB_KEY_braille_dots_12568 = __helpers.promoteIntLiteral(c_int, 0x10028b3, .hex);
pub const XKB_KEY_braille_dots_3568 = __helpers.promoteIntLiteral(c_int, 0x10028b4, .hex);
pub const XKB_KEY_braille_dots_13568 = __helpers.promoteIntLiteral(c_int, 0x10028b5, .hex);
pub const XKB_KEY_braille_dots_23568 = __helpers.promoteIntLiteral(c_int, 0x10028b6, .hex);
pub const XKB_KEY_braille_dots_123568 = __helpers.promoteIntLiteral(c_int, 0x10028b7, .hex);
pub const XKB_KEY_braille_dots_4568 = __helpers.promoteIntLiteral(c_int, 0x10028b8, .hex);
pub const XKB_KEY_braille_dots_14568 = __helpers.promoteIntLiteral(c_int, 0x10028b9, .hex);
pub const XKB_KEY_braille_dots_24568 = __helpers.promoteIntLiteral(c_int, 0x10028ba, .hex);
pub const XKB_KEY_braille_dots_124568 = __helpers.promoteIntLiteral(c_int, 0x10028bb, .hex);
pub const XKB_KEY_braille_dots_34568 = __helpers.promoteIntLiteral(c_int, 0x10028bc, .hex);
pub const XKB_KEY_braille_dots_134568 = __helpers.promoteIntLiteral(c_int, 0x10028bd, .hex);
pub const XKB_KEY_braille_dots_234568 = __helpers.promoteIntLiteral(c_int, 0x10028be, .hex);
pub const XKB_KEY_braille_dots_1234568 = __helpers.promoteIntLiteral(c_int, 0x10028bf, .hex);
pub const XKB_KEY_braille_dots_78 = __helpers.promoteIntLiteral(c_int, 0x10028c0, .hex);
pub const XKB_KEY_braille_dots_178 = __helpers.promoteIntLiteral(c_int, 0x10028c1, .hex);
pub const XKB_KEY_braille_dots_278 = __helpers.promoteIntLiteral(c_int, 0x10028c2, .hex);
pub const XKB_KEY_braille_dots_1278 = __helpers.promoteIntLiteral(c_int, 0x10028c3, .hex);
pub const XKB_KEY_braille_dots_378 = __helpers.promoteIntLiteral(c_int, 0x10028c4, .hex);
pub const XKB_KEY_braille_dots_1378 = __helpers.promoteIntLiteral(c_int, 0x10028c5, .hex);
pub const XKB_KEY_braille_dots_2378 = __helpers.promoteIntLiteral(c_int, 0x10028c6, .hex);
pub const XKB_KEY_braille_dots_12378 = __helpers.promoteIntLiteral(c_int, 0x10028c7, .hex);
pub const XKB_KEY_braille_dots_478 = __helpers.promoteIntLiteral(c_int, 0x10028c8, .hex);
pub const XKB_KEY_braille_dots_1478 = __helpers.promoteIntLiteral(c_int, 0x10028c9, .hex);
pub const XKB_KEY_braille_dots_2478 = __helpers.promoteIntLiteral(c_int, 0x10028ca, .hex);
pub const XKB_KEY_braille_dots_12478 = __helpers.promoteIntLiteral(c_int, 0x10028cb, .hex);
pub const XKB_KEY_braille_dots_3478 = __helpers.promoteIntLiteral(c_int, 0x10028cc, .hex);
pub const XKB_KEY_braille_dots_13478 = __helpers.promoteIntLiteral(c_int, 0x10028cd, .hex);
pub const XKB_KEY_braille_dots_23478 = __helpers.promoteIntLiteral(c_int, 0x10028ce, .hex);
pub const XKB_KEY_braille_dots_123478 = __helpers.promoteIntLiteral(c_int, 0x10028cf, .hex);
pub const XKB_KEY_braille_dots_578 = __helpers.promoteIntLiteral(c_int, 0x10028d0, .hex);
pub const XKB_KEY_braille_dots_1578 = __helpers.promoteIntLiteral(c_int, 0x10028d1, .hex);
pub const XKB_KEY_braille_dots_2578 = __helpers.promoteIntLiteral(c_int, 0x10028d2, .hex);
pub const XKB_KEY_braille_dots_12578 = __helpers.promoteIntLiteral(c_int, 0x10028d3, .hex);
pub const XKB_KEY_braille_dots_3578 = __helpers.promoteIntLiteral(c_int, 0x10028d4, .hex);
pub const XKB_KEY_braille_dots_13578 = __helpers.promoteIntLiteral(c_int, 0x10028d5, .hex);
pub const XKB_KEY_braille_dots_23578 = __helpers.promoteIntLiteral(c_int, 0x10028d6, .hex);
pub const XKB_KEY_braille_dots_123578 = __helpers.promoteIntLiteral(c_int, 0x10028d7, .hex);
pub const XKB_KEY_braille_dots_4578 = __helpers.promoteIntLiteral(c_int, 0x10028d8, .hex);
pub const XKB_KEY_braille_dots_14578 = __helpers.promoteIntLiteral(c_int, 0x10028d9, .hex);
pub const XKB_KEY_braille_dots_24578 = __helpers.promoteIntLiteral(c_int, 0x10028da, .hex);
pub const XKB_KEY_braille_dots_124578 = __helpers.promoteIntLiteral(c_int, 0x10028db, .hex);
pub const XKB_KEY_braille_dots_34578 = __helpers.promoteIntLiteral(c_int, 0x10028dc, .hex);
pub const XKB_KEY_braille_dots_134578 = __helpers.promoteIntLiteral(c_int, 0x10028dd, .hex);
pub const XKB_KEY_braille_dots_234578 = __helpers.promoteIntLiteral(c_int, 0x10028de, .hex);
pub const XKB_KEY_braille_dots_1234578 = __helpers.promoteIntLiteral(c_int, 0x10028df, .hex);
pub const XKB_KEY_braille_dots_678 = __helpers.promoteIntLiteral(c_int, 0x10028e0, .hex);
pub const XKB_KEY_braille_dots_1678 = __helpers.promoteIntLiteral(c_int, 0x10028e1, .hex);
pub const XKB_KEY_braille_dots_2678 = __helpers.promoteIntLiteral(c_int, 0x10028e2, .hex);
pub const XKB_KEY_braille_dots_12678 = __helpers.promoteIntLiteral(c_int, 0x10028e3, .hex);
pub const XKB_KEY_braille_dots_3678 = __helpers.promoteIntLiteral(c_int, 0x10028e4, .hex);
pub const XKB_KEY_braille_dots_13678 = __helpers.promoteIntLiteral(c_int, 0x10028e5, .hex);
pub const XKB_KEY_braille_dots_23678 = __helpers.promoteIntLiteral(c_int, 0x10028e6, .hex);
pub const XKB_KEY_braille_dots_123678 = __helpers.promoteIntLiteral(c_int, 0x10028e7, .hex);
pub const XKB_KEY_braille_dots_4678 = __helpers.promoteIntLiteral(c_int, 0x10028e8, .hex);
pub const XKB_KEY_braille_dots_14678 = __helpers.promoteIntLiteral(c_int, 0x10028e9, .hex);
pub const XKB_KEY_braille_dots_24678 = __helpers.promoteIntLiteral(c_int, 0x10028ea, .hex);
pub const XKB_KEY_braille_dots_124678 = __helpers.promoteIntLiteral(c_int, 0x10028eb, .hex);
pub const XKB_KEY_braille_dots_34678 = __helpers.promoteIntLiteral(c_int, 0x10028ec, .hex);
pub const XKB_KEY_braille_dots_134678 = __helpers.promoteIntLiteral(c_int, 0x10028ed, .hex);
pub const XKB_KEY_braille_dots_234678 = __helpers.promoteIntLiteral(c_int, 0x10028ee, .hex);
pub const XKB_KEY_braille_dots_1234678 = __helpers.promoteIntLiteral(c_int, 0x10028ef, .hex);
pub const XKB_KEY_braille_dots_5678 = __helpers.promoteIntLiteral(c_int, 0x10028f0, .hex);
pub const XKB_KEY_braille_dots_15678 = __helpers.promoteIntLiteral(c_int, 0x10028f1, .hex);
pub const XKB_KEY_braille_dots_25678 = __helpers.promoteIntLiteral(c_int, 0x10028f2, .hex);
pub const XKB_KEY_braille_dots_125678 = __helpers.promoteIntLiteral(c_int, 0x10028f3, .hex);
pub const XKB_KEY_braille_dots_35678 = __helpers.promoteIntLiteral(c_int, 0x10028f4, .hex);
pub const XKB_KEY_braille_dots_135678 = __helpers.promoteIntLiteral(c_int, 0x10028f5, .hex);
pub const XKB_KEY_braille_dots_235678 = __helpers.promoteIntLiteral(c_int, 0x10028f6, .hex);
pub const XKB_KEY_braille_dots_1235678 = __helpers.promoteIntLiteral(c_int, 0x10028f7, .hex);
pub const XKB_KEY_braille_dots_45678 = __helpers.promoteIntLiteral(c_int, 0x10028f8, .hex);
pub const XKB_KEY_braille_dots_145678 = __helpers.promoteIntLiteral(c_int, 0x10028f9, .hex);
pub const XKB_KEY_braille_dots_245678 = __helpers.promoteIntLiteral(c_int, 0x10028fa, .hex);
pub const XKB_KEY_braille_dots_1245678 = __helpers.promoteIntLiteral(c_int, 0x10028fb, .hex);
pub const XKB_KEY_braille_dots_345678 = __helpers.promoteIntLiteral(c_int, 0x10028fc, .hex);
pub const XKB_KEY_braille_dots_1345678 = __helpers.promoteIntLiteral(c_int, 0x10028fd, .hex);
pub const XKB_KEY_braille_dots_2345678 = __helpers.promoteIntLiteral(c_int, 0x10028fe, .hex);
pub const XKB_KEY_braille_dots_12345678 = __helpers.promoteIntLiteral(c_int, 0x10028ff, .hex);
pub const XKB_KEY_Sinh_ng = __helpers.promoteIntLiteral(c_int, 0x1000d82, .hex);
pub const XKB_KEY_Sinh_h2 = __helpers.promoteIntLiteral(c_int, 0x1000d83, .hex);
pub const XKB_KEY_Sinh_a = __helpers.promoteIntLiteral(c_int, 0x1000d85, .hex);
pub const XKB_KEY_Sinh_aa = __helpers.promoteIntLiteral(c_int, 0x1000d86, .hex);
pub const XKB_KEY_Sinh_ae = __helpers.promoteIntLiteral(c_int, 0x1000d87, .hex);
pub const XKB_KEY_Sinh_aee = __helpers.promoteIntLiteral(c_int, 0x1000d88, .hex);
pub const XKB_KEY_Sinh_i = __helpers.promoteIntLiteral(c_int, 0x1000d89, .hex);
pub const XKB_KEY_Sinh_ii = __helpers.promoteIntLiteral(c_int, 0x1000d8a, .hex);
pub const XKB_KEY_Sinh_u = __helpers.promoteIntLiteral(c_int, 0x1000d8b, .hex);
pub const XKB_KEY_Sinh_uu = __helpers.promoteIntLiteral(c_int, 0x1000d8c, .hex);
pub const XKB_KEY_Sinh_ri = __helpers.promoteIntLiteral(c_int, 0x1000d8d, .hex);
pub const XKB_KEY_Sinh_rii = __helpers.promoteIntLiteral(c_int, 0x1000d8e, .hex);
pub const XKB_KEY_Sinh_lu = __helpers.promoteIntLiteral(c_int, 0x1000d8f, .hex);
pub const XKB_KEY_Sinh_luu = __helpers.promoteIntLiteral(c_int, 0x1000d90, .hex);
pub const XKB_KEY_Sinh_e = __helpers.promoteIntLiteral(c_int, 0x1000d91, .hex);
pub const XKB_KEY_Sinh_ee = __helpers.promoteIntLiteral(c_int, 0x1000d92, .hex);
pub const XKB_KEY_Sinh_ai = __helpers.promoteIntLiteral(c_int, 0x1000d93, .hex);
pub const XKB_KEY_Sinh_o = __helpers.promoteIntLiteral(c_int, 0x1000d94, .hex);
pub const XKB_KEY_Sinh_oo = __helpers.promoteIntLiteral(c_int, 0x1000d95, .hex);
pub const XKB_KEY_Sinh_au = __helpers.promoteIntLiteral(c_int, 0x1000d96, .hex);
pub const XKB_KEY_Sinh_ka = __helpers.promoteIntLiteral(c_int, 0x1000d9a, .hex);
pub const XKB_KEY_Sinh_kha = __helpers.promoteIntLiteral(c_int, 0x1000d9b, .hex);
pub const XKB_KEY_Sinh_ga = __helpers.promoteIntLiteral(c_int, 0x1000d9c, .hex);
pub const XKB_KEY_Sinh_gha = __helpers.promoteIntLiteral(c_int, 0x1000d9d, .hex);
pub const XKB_KEY_Sinh_ng2 = __helpers.promoteIntLiteral(c_int, 0x1000d9e, .hex);
pub const XKB_KEY_Sinh_nga = __helpers.promoteIntLiteral(c_int, 0x1000d9f, .hex);
pub const XKB_KEY_Sinh_ca = __helpers.promoteIntLiteral(c_int, 0x1000da0, .hex);
pub const XKB_KEY_Sinh_cha = __helpers.promoteIntLiteral(c_int, 0x1000da1, .hex);
pub const XKB_KEY_Sinh_ja = __helpers.promoteIntLiteral(c_int, 0x1000da2, .hex);
pub const XKB_KEY_Sinh_jha = __helpers.promoteIntLiteral(c_int, 0x1000da3, .hex);
pub const XKB_KEY_Sinh_nya = __helpers.promoteIntLiteral(c_int, 0x1000da4, .hex);
pub const XKB_KEY_Sinh_jnya = __helpers.promoteIntLiteral(c_int, 0x1000da5, .hex);
pub const XKB_KEY_Sinh_nja = __helpers.promoteIntLiteral(c_int, 0x1000da6, .hex);
pub const XKB_KEY_Sinh_tta = __helpers.promoteIntLiteral(c_int, 0x1000da7, .hex);
pub const XKB_KEY_Sinh_ttha = __helpers.promoteIntLiteral(c_int, 0x1000da8, .hex);
pub const XKB_KEY_Sinh_dda = __helpers.promoteIntLiteral(c_int, 0x1000da9, .hex);
pub const XKB_KEY_Sinh_ddha = __helpers.promoteIntLiteral(c_int, 0x1000daa, .hex);
pub const XKB_KEY_Sinh_nna = __helpers.promoteIntLiteral(c_int, 0x1000dab, .hex);
pub const XKB_KEY_Sinh_ndda = __helpers.promoteIntLiteral(c_int, 0x1000dac, .hex);
pub const XKB_KEY_Sinh_tha = __helpers.promoteIntLiteral(c_int, 0x1000dad, .hex);
pub const XKB_KEY_Sinh_thha = __helpers.promoteIntLiteral(c_int, 0x1000dae, .hex);
pub const XKB_KEY_Sinh_dha = __helpers.promoteIntLiteral(c_int, 0x1000daf, .hex);
pub const XKB_KEY_Sinh_dhha = __helpers.promoteIntLiteral(c_int, 0x1000db0, .hex);
pub const XKB_KEY_Sinh_na = __helpers.promoteIntLiteral(c_int, 0x1000db1, .hex);
pub const XKB_KEY_Sinh_ndha = __helpers.promoteIntLiteral(c_int, 0x1000db3, .hex);
pub const XKB_KEY_Sinh_pa = __helpers.promoteIntLiteral(c_int, 0x1000db4, .hex);
pub const XKB_KEY_Sinh_pha = __helpers.promoteIntLiteral(c_int, 0x1000db5, .hex);
pub const XKB_KEY_Sinh_ba = __helpers.promoteIntLiteral(c_int, 0x1000db6, .hex);
pub const XKB_KEY_Sinh_bha = __helpers.promoteIntLiteral(c_int, 0x1000db7, .hex);
pub const XKB_KEY_Sinh_ma = __helpers.promoteIntLiteral(c_int, 0x1000db8, .hex);
pub const XKB_KEY_Sinh_mba = __helpers.promoteIntLiteral(c_int, 0x1000db9, .hex);
pub const XKB_KEY_Sinh_ya = __helpers.promoteIntLiteral(c_int, 0x1000dba, .hex);
pub const XKB_KEY_Sinh_ra = __helpers.promoteIntLiteral(c_int, 0x1000dbb, .hex);
pub const XKB_KEY_Sinh_la = __helpers.promoteIntLiteral(c_int, 0x1000dbd, .hex);
pub const XKB_KEY_Sinh_va = __helpers.promoteIntLiteral(c_int, 0x1000dc0, .hex);
pub const XKB_KEY_Sinh_sha = __helpers.promoteIntLiteral(c_int, 0x1000dc1, .hex);
pub const XKB_KEY_Sinh_ssha = __helpers.promoteIntLiteral(c_int, 0x1000dc2, .hex);
pub const XKB_KEY_Sinh_sa = __helpers.promoteIntLiteral(c_int, 0x1000dc3, .hex);
pub const XKB_KEY_Sinh_ha = __helpers.promoteIntLiteral(c_int, 0x1000dc4, .hex);
pub const XKB_KEY_Sinh_lla = __helpers.promoteIntLiteral(c_int, 0x1000dc5, .hex);
pub const XKB_KEY_Sinh_fa = __helpers.promoteIntLiteral(c_int, 0x1000dc6, .hex);
pub const XKB_KEY_Sinh_al = __helpers.promoteIntLiteral(c_int, 0x1000dca, .hex);
pub const XKB_KEY_Sinh_aa2 = __helpers.promoteIntLiteral(c_int, 0x1000dcf, .hex);
pub const XKB_KEY_Sinh_ae2 = __helpers.promoteIntLiteral(c_int, 0x1000dd0, .hex);
pub const XKB_KEY_Sinh_aee2 = __helpers.promoteIntLiteral(c_int, 0x1000dd1, .hex);
pub const XKB_KEY_Sinh_i2 = __helpers.promoteIntLiteral(c_int, 0x1000dd2, .hex);
pub const XKB_KEY_Sinh_ii2 = __helpers.promoteIntLiteral(c_int, 0x1000dd3, .hex);
pub const XKB_KEY_Sinh_u2 = __helpers.promoteIntLiteral(c_int, 0x1000dd4, .hex);
pub const XKB_KEY_Sinh_uu2 = __helpers.promoteIntLiteral(c_int, 0x1000dd6, .hex);
pub const XKB_KEY_Sinh_ru2 = __helpers.promoteIntLiteral(c_int, 0x1000dd8, .hex);
pub const XKB_KEY_Sinh_e2 = __helpers.promoteIntLiteral(c_int, 0x1000dd9, .hex);
pub const XKB_KEY_Sinh_ee2 = __helpers.promoteIntLiteral(c_int, 0x1000dda, .hex);
pub const XKB_KEY_Sinh_ai2 = __helpers.promoteIntLiteral(c_int, 0x1000ddb, .hex);
pub const XKB_KEY_Sinh_o2 = __helpers.promoteIntLiteral(c_int, 0x1000ddc, .hex);
pub const XKB_KEY_Sinh_oo2 = __helpers.promoteIntLiteral(c_int, 0x1000ddd, .hex);
pub const XKB_KEY_Sinh_au2 = __helpers.promoteIntLiteral(c_int, 0x1000dde, .hex);
pub const XKB_KEY_Sinh_lu2 = __helpers.promoteIntLiteral(c_int, 0x1000ddf, .hex);
pub const XKB_KEY_Sinh_ruu2 = __helpers.promoteIntLiteral(c_int, 0x1000df2, .hex);
pub const XKB_KEY_Sinh_luu2 = __helpers.promoteIntLiteral(c_int, 0x1000df3, .hex);
pub const XKB_KEY_Sinh_kunddaliya = __helpers.promoteIntLiteral(c_int, 0x1000df4, .hex);
pub const XKB_KEY_SSHARP = __helpers.promoteIntLiteral(c_int, 0x1001e9e, .hex);
pub const XKB_KEY_leftsingleanglequotemark = __helpers.promoteIntLiteral(c_int, 0x1002039, .hex);
pub const XKB_KEY_rightsingleanglequotemark = __helpers.promoteIntLiteral(c_int, 0x100203a, .hex);
pub const XKB_KEY_XF86ModeLock = __helpers.promoteIntLiteral(c_int, 0x1008ff01, .hex);
pub const XKB_KEY_XF86MonBrightnessUp = __helpers.promoteIntLiteral(c_int, 0x1008ff02, .hex);
pub const XKB_KEY_XF86MonBrightnessDown = __helpers.promoteIntLiteral(c_int, 0x1008ff03, .hex);
pub const XKB_KEY_XF86KbdLightOnOff = __helpers.promoteIntLiteral(c_int, 0x1008ff04, .hex);
pub const XKB_KEY_XF86KbdBrightnessUp = __helpers.promoteIntLiteral(c_int, 0x1008ff05, .hex);
pub const XKB_KEY_XF86KbdBrightnessDown = __helpers.promoteIntLiteral(c_int, 0x1008ff06, .hex);
pub const XKB_KEY_XF86MonBrightnessCycle = __helpers.promoteIntLiteral(c_int, 0x1008ff07, .hex);
pub const XKB_KEY_XF86Standby = __helpers.promoteIntLiteral(c_int, 0x1008ff10, .hex);
pub const XKB_KEY_XF86AudioLowerVolume = __helpers.promoteIntLiteral(c_int, 0x1008ff11, .hex);
pub const XKB_KEY_XF86AudioMute = __helpers.promoteIntLiteral(c_int, 0x1008ff12, .hex);
pub const XKB_KEY_XF86AudioRaiseVolume = __helpers.promoteIntLiteral(c_int, 0x1008ff13, .hex);
pub const XKB_KEY_XF86AudioPlay = __helpers.promoteIntLiteral(c_int, 0x1008ff14, .hex);
pub const XKB_KEY_XF86AudioStop = __helpers.promoteIntLiteral(c_int, 0x1008ff15, .hex);
pub const XKB_KEY_XF86AudioPrev = __helpers.promoteIntLiteral(c_int, 0x1008ff16, .hex);
pub const XKB_KEY_XF86AudioNext = __helpers.promoteIntLiteral(c_int, 0x1008ff17, .hex);
pub const XKB_KEY_XF86HomePage = __helpers.promoteIntLiteral(c_int, 0x1008ff18, .hex);
pub const XKB_KEY_XF86Mail = __helpers.promoteIntLiteral(c_int, 0x1008ff19, .hex);
pub const XKB_KEY_XF86Start = __helpers.promoteIntLiteral(c_int, 0x1008ff1a, .hex);
pub const XKB_KEY_XF86Search = __helpers.promoteIntLiteral(c_int, 0x1008ff1b, .hex);
pub const XKB_KEY_XF86AudioRecord = __helpers.promoteIntLiteral(c_int, 0x1008ff1c, .hex);
pub const XKB_KEY_XF86Calculator = __helpers.promoteIntLiteral(c_int, 0x1008ff1d, .hex);
pub const XKB_KEY_XF86Memo = __helpers.promoteIntLiteral(c_int, 0x1008ff1e, .hex);
pub const XKB_KEY_XF86ToDoList = __helpers.promoteIntLiteral(c_int, 0x1008ff1f, .hex);
pub const XKB_KEY_XF86Calendar = __helpers.promoteIntLiteral(c_int, 0x1008ff20, .hex);
pub const XKB_KEY_XF86PowerDown = __helpers.promoteIntLiteral(c_int, 0x1008ff21, .hex);
pub const XKB_KEY_XF86ContrastAdjust = __helpers.promoteIntLiteral(c_int, 0x1008ff22, .hex);
pub const XKB_KEY_XF86RockerUp = __helpers.promoteIntLiteral(c_int, 0x1008ff23, .hex);
pub const XKB_KEY_XF86RockerDown = __helpers.promoteIntLiteral(c_int, 0x1008ff24, .hex);
pub const XKB_KEY_XF86RockerEnter = __helpers.promoteIntLiteral(c_int, 0x1008ff25, .hex);
pub const XKB_KEY_XF86Back = __helpers.promoteIntLiteral(c_int, 0x1008ff26, .hex);
pub const XKB_KEY_XF86Forward = __helpers.promoteIntLiteral(c_int, 0x1008ff27, .hex);
pub const XKB_KEY_XF86Stop = __helpers.promoteIntLiteral(c_int, 0x1008ff28, .hex);
pub const XKB_KEY_XF86Refresh = __helpers.promoteIntLiteral(c_int, 0x1008ff29, .hex);
pub const XKB_KEY_XF86PowerOff = __helpers.promoteIntLiteral(c_int, 0x1008ff2a, .hex);
pub const XKB_KEY_XF86WakeUp = __helpers.promoteIntLiteral(c_int, 0x1008ff2b, .hex);
pub const XKB_KEY_XF86Eject = __helpers.promoteIntLiteral(c_int, 0x1008ff2c, .hex);
pub const XKB_KEY_XF86ScreenSaver = __helpers.promoteIntLiteral(c_int, 0x1008ff2d, .hex);
pub const XKB_KEY_XF86WWW = __helpers.promoteIntLiteral(c_int, 0x1008ff2e, .hex);
pub const XKB_KEY_XF86Sleep = __helpers.promoteIntLiteral(c_int, 0x1008ff2f, .hex);
pub const XKB_KEY_XF86Favorites = __helpers.promoteIntLiteral(c_int, 0x1008ff30, .hex);
pub const XKB_KEY_XF86AudioPause = __helpers.promoteIntLiteral(c_int, 0x1008ff31, .hex);
pub const XKB_KEY_XF86AudioMedia = __helpers.promoteIntLiteral(c_int, 0x1008ff32, .hex);
pub const XKB_KEY_XF86MyComputer = __helpers.promoteIntLiteral(c_int, 0x1008ff33, .hex);
pub const XKB_KEY_XF86VendorHome = __helpers.promoteIntLiteral(c_int, 0x1008ff34, .hex);
pub const XKB_KEY_XF86LightBulb = __helpers.promoteIntLiteral(c_int, 0x1008ff35, .hex);
pub const XKB_KEY_XF86Shop = __helpers.promoteIntLiteral(c_int, 0x1008ff36, .hex);
pub const XKB_KEY_XF86History = __helpers.promoteIntLiteral(c_int, 0x1008ff37, .hex);
pub const XKB_KEY_XF86OpenURL = __helpers.promoteIntLiteral(c_int, 0x1008ff38, .hex);
pub const XKB_KEY_XF86AddFavorite = __helpers.promoteIntLiteral(c_int, 0x1008ff39, .hex);
pub const XKB_KEY_XF86HotLinks = __helpers.promoteIntLiteral(c_int, 0x1008ff3a, .hex);
pub const XKB_KEY_XF86BrightnessAdjust = __helpers.promoteIntLiteral(c_int, 0x1008ff3b, .hex);
pub const XKB_KEY_XF86Finance = __helpers.promoteIntLiteral(c_int, 0x1008ff3c, .hex);
pub const XKB_KEY_XF86Community = __helpers.promoteIntLiteral(c_int, 0x1008ff3d, .hex);
pub const XKB_KEY_XF86AudioRewind = __helpers.promoteIntLiteral(c_int, 0x1008ff3e, .hex);
pub const XKB_KEY_XF86BackForward = __helpers.promoteIntLiteral(c_int, 0x1008ff3f, .hex);
pub const XKB_KEY_XF86Launch0 = __helpers.promoteIntLiteral(c_int, 0x1008ff40, .hex);
pub const XKB_KEY_XF86Launch1 = __helpers.promoteIntLiteral(c_int, 0x1008ff41, .hex);
pub const XKB_KEY_XF86Launch2 = __helpers.promoteIntLiteral(c_int, 0x1008ff42, .hex);
pub const XKB_KEY_XF86Launch3 = __helpers.promoteIntLiteral(c_int, 0x1008ff43, .hex);
pub const XKB_KEY_XF86Launch4 = __helpers.promoteIntLiteral(c_int, 0x1008ff44, .hex);
pub const XKB_KEY_XF86Launch5 = __helpers.promoteIntLiteral(c_int, 0x1008ff45, .hex);
pub const XKB_KEY_XF86Launch6 = __helpers.promoteIntLiteral(c_int, 0x1008ff46, .hex);
pub const XKB_KEY_XF86Launch7 = __helpers.promoteIntLiteral(c_int, 0x1008ff47, .hex);
pub const XKB_KEY_XF86Launch8 = __helpers.promoteIntLiteral(c_int, 0x1008ff48, .hex);
pub const XKB_KEY_XF86Launch9 = __helpers.promoteIntLiteral(c_int, 0x1008ff49, .hex);
pub const XKB_KEY_XF86LaunchA = __helpers.promoteIntLiteral(c_int, 0x1008ff4a, .hex);
pub const XKB_KEY_XF86LaunchB = __helpers.promoteIntLiteral(c_int, 0x1008ff4b, .hex);
pub const XKB_KEY_XF86LaunchC = __helpers.promoteIntLiteral(c_int, 0x1008ff4c, .hex);
pub const XKB_KEY_XF86LaunchD = __helpers.promoteIntLiteral(c_int, 0x1008ff4d, .hex);
pub const XKB_KEY_XF86LaunchE = __helpers.promoteIntLiteral(c_int, 0x1008ff4e, .hex);
pub const XKB_KEY_XF86LaunchF = __helpers.promoteIntLiteral(c_int, 0x1008ff4f, .hex);
pub const XKB_KEY_XF86ApplicationLeft = __helpers.promoteIntLiteral(c_int, 0x1008ff50, .hex);
pub const XKB_KEY_XF86ApplicationRight = __helpers.promoteIntLiteral(c_int, 0x1008ff51, .hex);
pub const XKB_KEY_XF86Book = __helpers.promoteIntLiteral(c_int, 0x1008ff52, .hex);
pub const XKB_KEY_XF86CD = __helpers.promoteIntLiteral(c_int, 0x1008ff53, .hex);
pub const XKB_KEY_XF86MediaSelectCD = __helpers.promoteIntLiteral(c_int, 0x1008ff53, .hex);
pub const XKB_KEY_XF86Calculater = __helpers.promoteIntLiteral(c_int, 0x1008ff54, .hex);
pub const XKB_KEY_XF86Clear = __helpers.promoteIntLiteral(c_int, 0x1008ff55, .hex);
pub const XKB_KEY_XF86Close = __helpers.promoteIntLiteral(c_int, 0x1008ff56, .hex);
pub const XKB_KEY_XF86Copy = __helpers.promoteIntLiteral(c_int, 0x1008ff57, .hex);
pub const XKB_KEY_XF86Cut = __helpers.promoteIntLiteral(c_int, 0x1008ff58, .hex);
pub const XKB_KEY_XF86Display = __helpers.promoteIntLiteral(c_int, 0x1008ff59, .hex);
pub const XKB_KEY_XF86DOS = __helpers.promoteIntLiteral(c_int, 0x1008ff5a, .hex);
pub const XKB_KEY_XF86Documents = __helpers.promoteIntLiteral(c_int, 0x1008ff5b, .hex);
pub const XKB_KEY_XF86Excel = __helpers.promoteIntLiteral(c_int, 0x1008ff5c, .hex);
pub const XKB_KEY_XF86Explorer = __helpers.promoteIntLiteral(c_int, 0x1008ff5d, .hex);
pub const XKB_KEY_XF86Game = __helpers.promoteIntLiteral(c_int, 0x1008ff5e, .hex);
pub const XKB_KEY_XF86Go = __helpers.promoteIntLiteral(c_int, 0x1008ff5f, .hex);
pub const XKB_KEY_XF86iTouch = __helpers.promoteIntLiteral(c_int, 0x1008ff60, .hex);
pub const XKB_KEY_XF86LogOff = __helpers.promoteIntLiteral(c_int, 0x1008ff61, .hex);
pub const XKB_KEY_XF86Market = __helpers.promoteIntLiteral(c_int, 0x1008ff62, .hex);
pub const XKB_KEY_XF86Meeting = __helpers.promoteIntLiteral(c_int, 0x1008ff63, .hex);
pub const XKB_KEY_XF86MenuKB = __helpers.promoteIntLiteral(c_int, 0x1008ff65, .hex);
pub const XKB_KEY_XF86MenuPB = __helpers.promoteIntLiteral(c_int, 0x1008ff66, .hex);
pub const XKB_KEY_XF86MySites = __helpers.promoteIntLiteral(c_int, 0x1008ff67, .hex);
pub const XKB_KEY_XF86New = __helpers.promoteIntLiteral(c_int, 0x1008ff68, .hex);
pub const XKB_KEY_XF86News = __helpers.promoteIntLiteral(c_int, 0x1008ff69, .hex);
pub const XKB_KEY_XF86OfficeHome = __helpers.promoteIntLiteral(c_int, 0x1008ff6a, .hex);
pub const XKB_KEY_XF86Open = __helpers.promoteIntLiteral(c_int, 0x1008ff6b, .hex);
pub const XKB_KEY_XF86Option = __helpers.promoteIntLiteral(c_int, 0x1008ff6c, .hex);
pub const XKB_KEY_XF86Paste = __helpers.promoteIntLiteral(c_int, 0x1008ff6d, .hex);
pub const XKB_KEY_XF86Phone = __helpers.promoteIntLiteral(c_int, 0x1008ff6e, .hex);
pub const XKB_KEY_XF86Q = __helpers.promoteIntLiteral(c_int, 0x1008ff70, .hex);
pub const XKB_KEY_XF86Reply = __helpers.promoteIntLiteral(c_int, 0x1008ff72, .hex);
pub const XKB_KEY_XF86Reload = __helpers.promoteIntLiteral(c_int, 0x1008ff73, .hex);
pub const XKB_KEY_XF86RotateWindows = __helpers.promoteIntLiteral(c_int, 0x1008ff74, .hex);
pub const XKB_KEY_XF86RotationPB = __helpers.promoteIntLiteral(c_int, 0x1008ff75, .hex);
pub const XKB_KEY_XF86RotationKB = __helpers.promoteIntLiteral(c_int, 0x1008ff76, .hex);
pub const XKB_KEY_XF86Save = __helpers.promoteIntLiteral(c_int, 0x1008ff77, .hex);
pub const XKB_KEY_XF86ScrollUp = __helpers.promoteIntLiteral(c_int, 0x1008ff78, .hex);
pub const XKB_KEY_XF86ScrollDown = __helpers.promoteIntLiteral(c_int, 0x1008ff79, .hex);
pub const XKB_KEY_XF86ScrollClick = __helpers.promoteIntLiteral(c_int, 0x1008ff7a, .hex);
pub const XKB_KEY_XF86Send = __helpers.promoteIntLiteral(c_int, 0x1008ff7b, .hex);
pub const XKB_KEY_XF86Spell = __helpers.promoteIntLiteral(c_int, 0x1008ff7c, .hex);
pub const XKB_KEY_XF86SplitScreen = __helpers.promoteIntLiteral(c_int, 0x1008ff7d, .hex);
pub const XKB_KEY_XF86Support = __helpers.promoteIntLiteral(c_int, 0x1008ff7e, .hex);
pub const XKB_KEY_XF86TaskPane = __helpers.promoteIntLiteral(c_int, 0x1008ff7f, .hex);
pub const XKB_KEY_XF86Terminal = __helpers.promoteIntLiteral(c_int, 0x1008ff80, .hex);
pub const XKB_KEY_XF86Tools = __helpers.promoteIntLiteral(c_int, 0x1008ff81, .hex);
pub const XKB_KEY_XF86Travel = __helpers.promoteIntLiteral(c_int, 0x1008ff82, .hex);
pub const XKB_KEY_XF86UserPB = __helpers.promoteIntLiteral(c_int, 0x1008ff84, .hex);
pub const XKB_KEY_XF86User1KB = __helpers.promoteIntLiteral(c_int, 0x1008ff85, .hex);
pub const XKB_KEY_XF86User2KB = __helpers.promoteIntLiteral(c_int, 0x1008ff86, .hex);
pub const XKB_KEY_XF86Video = __helpers.promoteIntLiteral(c_int, 0x1008ff87, .hex);
pub const XKB_KEY_XF86WheelButton = __helpers.promoteIntLiteral(c_int, 0x1008ff88, .hex);
pub const XKB_KEY_XF86Word = __helpers.promoteIntLiteral(c_int, 0x1008ff89, .hex);
pub const XKB_KEY_XF86Xfer = __helpers.promoteIntLiteral(c_int, 0x1008ff8a, .hex);
pub const XKB_KEY_XF86ZoomIn = __helpers.promoteIntLiteral(c_int, 0x1008ff8b, .hex);
pub const XKB_KEY_XF86ZoomOut = __helpers.promoteIntLiteral(c_int, 0x1008ff8c, .hex);
pub const XKB_KEY_XF86Away = __helpers.promoteIntLiteral(c_int, 0x1008ff8d, .hex);
pub const XKB_KEY_XF86Messenger = __helpers.promoteIntLiteral(c_int, 0x1008ff8e, .hex);
pub const XKB_KEY_XF86WebCam = __helpers.promoteIntLiteral(c_int, 0x1008ff8f, .hex);
pub const XKB_KEY_XF86MailForward = __helpers.promoteIntLiteral(c_int, 0x1008ff90, .hex);
pub const XKB_KEY_XF86Pictures = __helpers.promoteIntLiteral(c_int, 0x1008ff91, .hex);
pub const XKB_KEY_XF86Music = __helpers.promoteIntLiteral(c_int, 0x1008ff92, .hex);
pub const XKB_KEY_XF86Battery = __helpers.promoteIntLiteral(c_int, 0x1008ff93, .hex);
pub const XKB_KEY_XF86Bluetooth = __helpers.promoteIntLiteral(c_int, 0x1008ff94, .hex);
pub const XKB_KEY_XF86WLAN = __helpers.promoteIntLiteral(c_int, 0x1008ff95, .hex);
pub const XKB_KEY_XF86UWB = __helpers.promoteIntLiteral(c_int, 0x1008ff96, .hex);
pub const XKB_KEY_XF86AudioForward = __helpers.promoteIntLiteral(c_int, 0x1008ff97, .hex);
pub const XKB_KEY_XF86AudioRepeat = __helpers.promoteIntLiteral(c_int, 0x1008ff98, .hex);
pub const XKB_KEY_XF86AudioRandomPlay = __helpers.promoteIntLiteral(c_int, 0x1008ff99, .hex);
pub const XKB_KEY_XF86Subtitle = __helpers.promoteIntLiteral(c_int, 0x1008ff9a, .hex);
pub const XKB_KEY_XF86AudioCycleTrack = __helpers.promoteIntLiteral(c_int, 0x1008ff9b, .hex);
pub const XKB_KEY_XF86CycleAngle = __helpers.promoteIntLiteral(c_int, 0x1008ff9c, .hex);
pub const XKB_KEY_XF86FrameBack = __helpers.promoteIntLiteral(c_int, 0x1008ff9d, .hex);
pub const XKB_KEY_XF86FrameForward = __helpers.promoteIntLiteral(c_int, 0x1008ff9e, .hex);
pub const XKB_KEY_XF86Time = __helpers.promoteIntLiteral(c_int, 0x1008ff9f, .hex);
pub const XKB_KEY_XF86Select = __helpers.promoteIntLiteral(c_int, 0x1008ffa0, .hex);
pub const XKB_KEY_XF86View = __helpers.promoteIntLiteral(c_int, 0x1008ffa1, .hex);
pub const XKB_KEY_XF86TopMenu = __helpers.promoteIntLiteral(c_int, 0x1008ffa2, .hex);
pub const XKB_KEY_XF86Red = __helpers.promoteIntLiteral(c_int, 0x1008ffa3, .hex);
pub const XKB_KEY_XF86Green = __helpers.promoteIntLiteral(c_int, 0x1008ffa4, .hex);
pub const XKB_KEY_XF86Yellow = __helpers.promoteIntLiteral(c_int, 0x1008ffa5, .hex);
pub const XKB_KEY_XF86Blue = __helpers.promoteIntLiteral(c_int, 0x1008ffa6, .hex);
pub const XKB_KEY_XF86Suspend = __helpers.promoteIntLiteral(c_int, 0x1008ffa7, .hex);
pub const XKB_KEY_XF86Hibernate = __helpers.promoteIntLiteral(c_int, 0x1008ffa8, .hex);
pub const XKB_KEY_XF86TouchpadToggle = __helpers.promoteIntLiteral(c_int, 0x1008ffa9, .hex);
pub const XKB_KEY_XF86TouchpadOn = __helpers.promoteIntLiteral(c_int, 0x1008ffb0, .hex);
pub const XKB_KEY_XF86TouchpadOff = __helpers.promoteIntLiteral(c_int, 0x1008ffb1, .hex);
pub const XKB_KEY_XF86AudioMicMute = __helpers.promoteIntLiteral(c_int, 0x1008ffb2, .hex);
pub const XKB_KEY_XF86Keyboard = __helpers.promoteIntLiteral(c_int, 0x1008ffb3, .hex);
pub const XKB_KEY_XF86WWAN = __helpers.promoteIntLiteral(c_int, 0x1008ffb4, .hex);
pub const XKB_KEY_XF86RFKill = __helpers.promoteIntLiteral(c_int, 0x1008ffb5, .hex);
pub const XKB_KEY_XF86AudioPreset = __helpers.promoteIntLiteral(c_int, 0x1008ffb6, .hex);
pub const XKB_KEY_XF86RotationLockToggle = __helpers.promoteIntLiteral(c_int, 0x1008ffb7, .hex);
pub const XKB_KEY_XF86FullScreen = __helpers.promoteIntLiteral(c_int, 0x1008ffb8, .hex);
pub const XKB_KEY_XF86Switch_VT_1 = __helpers.promoteIntLiteral(c_int, 0x1008fe01, .hex);
pub const XKB_KEY_XF86Switch_VT_2 = __helpers.promoteIntLiteral(c_int, 0x1008fe02, .hex);
pub const XKB_KEY_XF86Switch_VT_3 = __helpers.promoteIntLiteral(c_int, 0x1008fe03, .hex);
pub const XKB_KEY_XF86Switch_VT_4 = __helpers.promoteIntLiteral(c_int, 0x1008fe04, .hex);
pub const XKB_KEY_XF86Switch_VT_5 = __helpers.promoteIntLiteral(c_int, 0x1008fe05, .hex);
pub const XKB_KEY_XF86Switch_VT_6 = __helpers.promoteIntLiteral(c_int, 0x1008fe06, .hex);
pub const XKB_KEY_XF86Switch_VT_7 = __helpers.promoteIntLiteral(c_int, 0x1008fe07, .hex);
pub const XKB_KEY_XF86Switch_VT_8 = __helpers.promoteIntLiteral(c_int, 0x1008fe08, .hex);
pub const XKB_KEY_XF86Switch_VT_9 = __helpers.promoteIntLiteral(c_int, 0x1008fe09, .hex);
pub const XKB_KEY_XF86Switch_VT_10 = __helpers.promoteIntLiteral(c_int, 0x1008fe0a, .hex);
pub const XKB_KEY_XF86Switch_VT_11 = __helpers.promoteIntLiteral(c_int, 0x1008fe0b, .hex);
pub const XKB_KEY_XF86Switch_VT_12 = __helpers.promoteIntLiteral(c_int, 0x1008fe0c, .hex);
pub const XKB_KEY_XF86Ungrab = __helpers.promoteIntLiteral(c_int, 0x1008fe20, .hex);
pub const XKB_KEY_XF86ClearGrab = __helpers.promoteIntLiteral(c_int, 0x1008fe21, .hex);
pub const XKB_KEY_XF86Next_VMode = __helpers.promoteIntLiteral(c_int, 0x1008fe22, .hex);
pub const XKB_KEY_XF86Prev_VMode = __helpers.promoteIntLiteral(c_int, 0x1008fe23, .hex);
pub const XKB_KEY_XF86LogWindowTree = __helpers.promoteIntLiteral(c_int, 0x1008fe24, .hex);
pub const XKB_KEY_XF86LogGrabInfo = __helpers.promoteIntLiteral(c_int, 0x1008fe25, .hex);
pub const XKB_KEY_XF86MediaPlayPause = __helpers.promoteIntLiteral(c_int, 0x100810a4, .hex);
pub const XKB_KEY_XF86Exit = __helpers.promoteIntLiteral(c_int, 0x100810ae, .hex);
pub const XKB_KEY_XF86AudioBassBoost = __helpers.promoteIntLiteral(c_int, 0x100810d1, .hex);
pub const XKB_KEY_XF86Sport = __helpers.promoteIntLiteral(c_int, 0x100810dc, .hex);
pub const XKB_KEY_XF86BrightnessAuto = __helpers.promoteIntLiteral(c_int, 0x100810f4, .hex);
pub const XKB_KEY_XF86MonBrightnessAuto = __helpers.promoteIntLiteral(c_int, 0x100810f4, .hex);
pub const XKB_KEY_XF86DisplayOff = __helpers.promoteIntLiteral(c_int, 0x100810f5, .hex);
pub const XKB_KEY_XF86OK = __helpers.promoteIntLiteral(c_int, 0x10081160, .hex);
pub const XKB_KEY_XF86GoTo = __helpers.promoteIntLiteral(c_int, 0x10081162, .hex);
pub const XKB_KEY_XF86Info = __helpers.promoteIntLiteral(c_int, 0x10081166, .hex);
pub const XKB_KEY_XF86VendorLogo = __helpers.promoteIntLiteral(c_int, 0x10081168, .hex);
pub const XKB_KEY_XF86MediaSelectProgramGuide = __helpers.promoteIntLiteral(c_int, 0x1008116a, .hex);
pub const XKB_KEY_XF86MediaSelectHome = __helpers.promoteIntLiteral(c_int, 0x1008116e, .hex);
pub const XKB_KEY_XF86MediaLanguageMenu = __helpers.promoteIntLiteral(c_int, 0x10081170, .hex);
pub const XKB_KEY_XF86MediaTitleMenu = __helpers.promoteIntLiteral(c_int, 0x10081171, .hex);
pub const XKB_KEY_XF86AudioChannelMode = __helpers.promoteIntLiteral(c_int, 0x10081175, .hex);
pub const XKB_KEY_XF86AspectRatio = __helpers.promoteIntLiteral(c_int, 0x10081177, .hex);
pub const XKB_KEY_XF86MediaSelectPC = __helpers.promoteIntLiteral(c_int, 0x10081178, .hex);
pub const XKB_KEY_XF86MediaSelectTV = __helpers.promoteIntLiteral(c_int, 0x10081179, .hex);
pub const XKB_KEY_XF86MediaSelectCable = __helpers.promoteIntLiteral(c_int, 0x1008117a, .hex);
pub const XKB_KEY_XF86MediaSelectVCR = __helpers.promoteIntLiteral(c_int, 0x1008117b, .hex);
pub const XKB_KEY_XF86MediaSelectVCRPlus = __helpers.promoteIntLiteral(c_int, 0x1008117c, .hex);
pub const XKB_KEY_XF86MediaSelectSatellite = __helpers.promoteIntLiteral(c_int, 0x1008117d, .hex);
pub const XKB_KEY_XF86MediaSelectTape = __helpers.promoteIntLiteral(c_int, 0x10081180, .hex);
pub const XKB_KEY_XF86MediaSelectRadio = __helpers.promoteIntLiteral(c_int, 0x10081181, .hex);
pub const XKB_KEY_XF86MediaSelectTuner = __helpers.promoteIntLiteral(c_int, 0x10081182, .hex);
pub const XKB_KEY_XF86MediaPlayer = __helpers.promoteIntLiteral(c_int, 0x10081183, .hex);
pub const XKB_KEY_XF86MediaSelectTeletext = __helpers.promoteIntLiteral(c_int, 0x10081184, .hex);
pub const XKB_KEY_XF86DVD = __helpers.promoteIntLiteral(c_int, 0x10081185, .hex);
pub const XKB_KEY_XF86MediaSelectDVD = __helpers.promoteIntLiteral(c_int, 0x10081185, .hex);
pub const XKB_KEY_XF86MediaSelectAuxiliary = __helpers.promoteIntLiteral(c_int, 0x10081186, .hex);
pub const XKB_KEY_XF86Audio = __helpers.promoteIntLiteral(c_int, 0x10081188, .hex);
pub const XKB_KEY_XF86ChannelUp = __helpers.promoteIntLiteral(c_int, 0x10081192, .hex);
pub const XKB_KEY_XF86ChannelDown = __helpers.promoteIntLiteral(c_int, 0x10081193, .hex);
pub const XKB_KEY_XF86MediaPlaySlow = __helpers.promoteIntLiteral(c_int, 0x10081199, .hex);
pub const XKB_KEY_XF86Break = __helpers.promoteIntLiteral(c_int, 0x1008119b, .hex);
pub const XKB_KEY_XF86NumberEntryMode = __helpers.promoteIntLiteral(c_int, 0x1008119d, .hex);
pub const XKB_KEY_XF86VideoPhone = __helpers.promoteIntLiteral(c_int, 0x100811a0, .hex);
pub const XKB_KEY_XF86ZoomReset = __helpers.promoteIntLiteral(c_int, 0x100811a4, .hex);
pub const XKB_KEY_XF86Editor = __helpers.promoteIntLiteral(c_int, 0x100811a6, .hex);
pub const XKB_KEY_XF86GraphicsEditor = __helpers.promoteIntLiteral(c_int, 0x100811a8, .hex);
pub const XKB_KEY_XF86Presentation = __helpers.promoteIntLiteral(c_int, 0x100811a9, .hex);
pub const XKB_KEY_XF86Database = __helpers.promoteIntLiteral(c_int, 0x100811aa, .hex);
pub const XKB_KEY_XF86Voicemail = __helpers.promoteIntLiteral(c_int, 0x100811ac, .hex);
pub const XKB_KEY_XF86Addressbook = __helpers.promoteIntLiteral(c_int, 0x100811ad, .hex);
pub const XKB_KEY_XF86DisplayToggle = __helpers.promoteIntLiteral(c_int, 0x100811af, .hex);
pub const XKB_KEY_XF86SpellCheck = __helpers.promoteIntLiteral(c_int, 0x100811b0, .hex);
pub const XKB_KEY_XF86ContextMenu = __helpers.promoteIntLiteral(c_int, 0x100811b6, .hex);
pub const XKB_KEY_XF86MediaRepeat = __helpers.promoteIntLiteral(c_int, 0x100811b7, .hex);
pub const XKB_KEY_XF8610ChannelsUp = __helpers.promoteIntLiteral(c_int, 0x100811b8, .hex);
pub const XKB_KEY_XF8610ChannelsDown = __helpers.promoteIntLiteral(c_int, 0x100811b9, .hex);
pub const XKB_KEY_XF86Images = __helpers.promoteIntLiteral(c_int, 0x100811ba, .hex);
pub const XKB_KEY_XF86NotificationCenter = __helpers.promoteIntLiteral(c_int, 0x100811bc, .hex);
pub const XKB_KEY_XF86PickupPhone = __helpers.promoteIntLiteral(c_int, 0x100811bd, .hex);
pub const XKB_KEY_XF86HangupPhone = __helpers.promoteIntLiteral(c_int, 0x100811be, .hex);
pub const XKB_KEY_XF86LinkPhone = __helpers.promoteIntLiteral(c_int, 0x100811bf, .hex);
pub const XKB_KEY_XF86Fn = __helpers.promoteIntLiteral(c_int, 0x100811d0, .hex);
pub const XKB_KEY_XF86Fn_Esc = __helpers.promoteIntLiteral(c_int, 0x100811d1, .hex);
pub const XKB_KEY_XF86Fn_F1 = __helpers.promoteIntLiteral(c_int, 0x100811d2, .hex);
pub const XKB_KEY_XF86Fn_F2 = __helpers.promoteIntLiteral(c_int, 0x100811d3, .hex);
pub const XKB_KEY_XF86Fn_F3 = __helpers.promoteIntLiteral(c_int, 0x100811d4, .hex);
pub const XKB_KEY_XF86Fn_F4 = __helpers.promoteIntLiteral(c_int, 0x100811d5, .hex);
pub const XKB_KEY_XF86Fn_F5 = __helpers.promoteIntLiteral(c_int, 0x100811d6, .hex);
pub const XKB_KEY_XF86Fn_F6 = __helpers.promoteIntLiteral(c_int, 0x100811d7, .hex);
pub const XKB_KEY_XF86Fn_F7 = __helpers.promoteIntLiteral(c_int, 0x100811d8, .hex);
pub const XKB_KEY_XF86Fn_F8 = __helpers.promoteIntLiteral(c_int, 0x100811d9, .hex);
pub const XKB_KEY_XF86Fn_F9 = __helpers.promoteIntLiteral(c_int, 0x100811da, .hex);
pub const XKB_KEY_XF86Fn_F10 = __helpers.promoteIntLiteral(c_int, 0x100811db, .hex);
pub const XKB_KEY_XF86Fn_F11 = __helpers.promoteIntLiteral(c_int, 0x100811dc, .hex);
pub const XKB_KEY_XF86Fn_F12 = __helpers.promoteIntLiteral(c_int, 0x100811dd, .hex);
pub const XKB_KEY_XF86Fn_1 = __helpers.promoteIntLiteral(c_int, 0x100811de, .hex);
pub const XKB_KEY_XF86Fn_2 = __helpers.promoteIntLiteral(c_int, 0x100811df, .hex);
pub const XKB_KEY_XF86Fn_D = __helpers.promoteIntLiteral(c_int, 0x100811e0, .hex);
pub const XKB_KEY_XF86Fn_E = __helpers.promoteIntLiteral(c_int, 0x100811e1, .hex);
pub const XKB_KEY_XF86Fn_F = __helpers.promoteIntLiteral(c_int, 0x100811e2, .hex);
pub const XKB_KEY_XF86Fn_S = __helpers.promoteIntLiteral(c_int, 0x100811e3, .hex);
pub const XKB_KEY_XF86Fn_B = __helpers.promoteIntLiteral(c_int, 0x100811e4, .hex);
pub const XKB_KEY_XF86FnRightShift = __helpers.promoteIntLiteral(c_int, 0x100811e5, .hex);
pub const XKB_KEY_XF86Numeric0 = __helpers.promoteIntLiteral(c_int, 0x10081200, .hex);
pub const XKB_KEY_XF86Numeric1 = __helpers.promoteIntLiteral(c_int, 0x10081201, .hex);
pub const XKB_KEY_XF86Numeric2 = __helpers.promoteIntLiteral(c_int, 0x10081202, .hex);
pub const XKB_KEY_XF86Numeric3 = __helpers.promoteIntLiteral(c_int, 0x10081203, .hex);
pub const XKB_KEY_XF86Numeric4 = __helpers.promoteIntLiteral(c_int, 0x10081204, .hex);
pub const XKB_KEY_XF86Numeric5 = __helpers.promoteIntLiteral(c_int, 0x10081205, .hex);
pub const XKB_KEY_XF86Numeric6 = __helpers.promoteIntLiteral(c_int, 0x10081206, .hex);
pub const XKB_KEY_XF86Numeric7 = __helpers.promoteIntLiteral(c_int, 0x10081207, .hex);
pub const XKB_KEY_XF86Numeric8 = __helpers.promoteIntLiteral(c_int, 0x10081208, .hex);
pub const XKB_KEY_XF86Numeric9 = __helpers.promoteIntLiteral(c_int, 0x10081209, .hex);
pub const XKB_KEY_XF86NumericStar = __helpers.promoteIntLiteral(c_int, 0x1008120a, .hex);
pub const XKB_KEY_XF86NumericPound = __helpers.promoteIntLiteral(c_int, 0x1008120b, .hex);
pub const XKB_KEY_XF86NumericA = __helpers.promoteIntLiteral(c_int, 0x1008120c, .hex);
pub const XKB_KEY_XF86NumericB = __helpers.promoteIntLiteral(c_int, 0x1008120d, .hex);
pub const XKB_KEY_XF86NumericC = __helpers.promoteIntLiteral(c_int, 0x1008120e, .hex);
pub const XKB_KEY_XF86NumericD = __helpers.promoteIntLiteral(c_int, 0x1008120f, .hex);
pub const XKB_KEY_XF86CameraFocus = __helpers.promoteIntLiteral(c_int, 0x10081210, .hex);
pub const XKB_KEY_XF86WPSButton = __helpers.promoteIntLiteral(c_int, 0x10081211, .hex);
pub const XKB_KEY_XF86CameraZoomIn = __helpers.promoteIntLiteral(c_int, 0x10081215, .hex);
pub const XKB_KEY_XF86CameraZoomOut = __helpers.promoteIntLiteral(c_int, 0x10081216, .hex);
pub const XKB_KEY_XF86CameraUp = __helpers.promoteIntLiteral(c_int, 0x10081217, .hex);
pub const XKB_KEY_XF86CameraDown = __helpers.promoteIntLiteral(c_int, 0x10081218, .hex);
pub const XKB_KEY_XF86CameraLeft = __helpers.promoteIntLiteral(c_int, 0x10081219, .hex);
pub const XKB_KEY_XF86CameraRight = __helpers.promoteIntLiteral(c_int, 0x1008121a, .hex);
pub const XKB_KEY_XF86AttendantOn = __helpers.promoteIntLiteral(c_int, 0x1008121b, .hex);
pub const XKB_KEY_XF86AttendantOff = __helpers.promoteIntLiteral(c_int, 0x1008121c, .hex);
pub const XKB_KEY_XF86AttendantToggle = __helpers.promoteIntLiteral(c_int, 0x1008121d, .hex);
pub const XKB_KEY_XF86LightsToggle = __helpers.promoteIntLiteral(c_int, 0x1008121e, .hex);
pub const XKB_KEY_XF86ALSToggle = __helpers.promoteIntLiteral(c_int, 0x10081230, .hex);
pub const XKB_KEY_XF86RefreshRateToggle = __helpers.promoteIntLiteral(c_int, 0x10081232, .hex);
pub const XKB_KEY_XF86Buttonconfig = __helpers.promoteIntLiteral(c_int, 0x10081240, .hex);
pub const XKB_KEY_XF86Taskmanager = __helpers.promoteIntLiteral(c_int, 0x10081241, .hex);
pub const XKB_KEY_XF86Journal = __helpers.promoteIntLiteral(c_int, 0x10081242, .hex);
pub const XKB_KEY_XF86ControlPanel = __helpers.promoteIntLiteral(c_int, 0x10081243, .hex);
pub const XKB_KEY_XF86AppSelect = __helpers.promoteIntLiteral(c_int, 0x10081244, .hex);
pub const XKB_KEY_XF86Screensaver = __helpers.promoteIntLiteral(c_int, 0x10081245, .hex);
pub const XKB_KEY_XF86VoiceCommand = __helpers.promoteIntLiteral(c_int, 0x10081246, .hex);
pub const XKB_KEY_XF86Assistant = __helpers.promoteIntLiteral(c_int, 0x10081247, .hex);
pub const XKB_KEY_XF86EmojiPicker = __helpers.promoteIntLiteral(c_int, 0x10081249, .hex);
pub const XKB_KEY_XF86Dictate = __helpers.promoteIntLiteral(c_int, 0x1008124a, .hex);
pub const XKB_KEY_XF86CameraAccessEnable = __helpers.promoteIntLiteral(c_int, 0x1008124b, .hex);
pub const XKB_KEY_XF86CameraAccessDisable = __helpers.promoteIntLiteral(c_int, 0x1008124c, .hex);
pub const XKB_KEY_XF86CameraAccessToggle = __helpers.promoteIntLiteral(c_int, 0x1008124d, .hex);
pub const XKB_KEY_XF86Accessibility = __helpers.promoteIntLiteral(c_int, 0x1008124e, .hex);
pub const XKB_KEY_XF86DoNotDisturb = __helpers.promoteIntLiteral(c_int, 0x1008124f, .hex);
pub const XKB_KEY_XF86BrightnessMin = __helpers.promoteIntLiteral(c_int, 0x10081250, .hex);
pub const XKB_KEY_XF86BrightnessMax = __helpers.promoteIntLiteral(c_int, 0x10081251, .hex);
pub const XKB_KEY_XF86ElectronicPrivacyScreenOn = __helpers.promoteIntLiteral(c_int, 0x10081252, .hex);
pub const XKB_KEY_XF86ElectronicPrivacyScreenOff = __helpers.promoteIntLiteral(c_int, 0x10081253, .hex);
pub const XKB_KEY_XF86ActionOnSelection = __helpers.promoteIntLiteral(c_int, 0x10081254, .hex);
pub const XKB_KEY_XF86ContextualInsert = __helpers.promoteIntLiteral(c_int, 0x10081255, .hex);
pub const XKB_KEY_XF86ContextualQuery = __helpers.promoteIntLiteral(c_int, 0x10081256, .hex);
pub const XKB_KEY_XF86KbdInputAssistPrev = __helpers.promoteIntLiteral(c_int, 0x10081260, .hex);
pub const XKB_KEY_XF86KbdInputAssistNext = __helpers.promoteIntLiteral(c_int, 0x10081261, .hex);
pub const XKB_KEY_XF86KbdInputAssistPrevgroup = __helpers.promoteIntLiteral(c_int, 0x10081262, .hex);
pub const XKB_KEY_XF86KbdInputAssistNextgroup = __helpers.promoteIntLiteral(c_int, 0x10081263, .hex);
pub const XKB_KEY_XF86KbdInputAssistAccept = __helpers.promoteIntLiteral(c_int, 0x10081264, .hex);
pub const XKB_KEY_XF86KbdInputAssistCancel = __helpers.promoteIntLiteral(c_int, 0x10081265, .hex);
pub const XKB_KEY_XF86RightUp = __helpers.promoteIntLiteral(c_int, 0x10081266, .hex);
pub const XKB_KEY_XF86RightDown = __helpers.promoteIntLiteral(c_int, 0x10081267, .hex);
pub const XKB_KEY_XF86LeftUp = __helpers.promoteIntLiteral(c_int, 0x10081268, .hex);
pub const XKB_KEY_XF86LeftDown = __helpers.promoteIntLiteral(c_int, 0x10081269, .hex);
pub const XKB_KEY_XF86RootMenu = __helpers.promoteIntLiteral(c_int, 0x1008126a, .hex);
pub const XKB_KEY_XF86MediaTopMenu = __helpers.promoteIntLiteral(c_int, 0x1008126b, .hex);
pub const XKB_KEY_XF86Numeric11 = __helpers.promoteIntLiteral(c_int, 0x1008126c, .hex);
pub const XKB_KEY_XF86Numeric12 = __helpers.promoteIntLiteral(c_int, 0x1008126d, .hex);
pub const XKB_KEY_XF86AudioDesc = __helpers.promoteIntLiteral(c_int, 0x1008126e, .hex);
pub const XKB_KEY_XF863DMode = __helpers.promoteIntLiteral(c_int, 0x1008126f, .hex);
pub const XKB_KEY_XF86NextFavorite = __helpers.promoteIntLiteral(c_int, 0x10081270, .hex);
pub const XKB_KEY_XF86StopRecord = __helpers.promoteIntLiteral(c_int, 0x10081271, .hex);
pub const XKB_KEY_XF86PauseRecord = __helpers.promoteIntLiteral(c_int, 0x10081272, .hex);
pub const XKB_KEY_XF86VOD = __helpers.promoteIntLiteral(c_int, 0x10081273, .hex);
pub const XKB_KEY_XF86Unmute = __helpers.promoteIntLiteral(c_int, 0x10081274, .hex);
pub const XKB_KEY_XF86FastReverse = __helpers.promoteIntLiteral(c_int, 0x10081275, .hex);
pub const XKB_KEY_XF86SlowReverse = __helpers.promoteIntLiteral(c_int, 0x10081276, .hex);
pub const XKB_KEY_XF86Data = __helpers.promoteIntLiteral(c_int, 0x10081277, .hex);
pub const XKB_KEY_XF86OnScreenKeyboard = __helpers.promoteIntLiteral(c_int, 0x10081278, .hex);
pub const XKB_KEY_XF86PrivacyScreenToggle = __helpers.promoteIntLiteral(c_int, 0x10081279, .hex);
pub const XKB_KEY_XF86SelectiveScreenshot = __helpers.promoteIntLiteral(c_int, 0x1008127a, .hex);
pub const XKB_KEY_XF86NextElement = __helpers.promoteIntLiteral(c_int, 0x1008127b, .hex);
pub const XKB_KEY_XF86PreviousElement = __helpers.promoteIntLiteral(c_int, 0x1008127c, .hex);
pub const XKB_KEY_XF86AutopilotEngageToggle = __helpers.promoteIntLiteral(c_int, 0x1008127d, .hex);
pub const XKB_KEY_XF86MarkWaypoint = __helpers.promoteIntLiteral(c_int, 0x1008127e, .hex);
pub const XKB_KEY_XF86Sos = __helpers.promoteIntLiteral(c_int, 0x1008127f, .hex);
pub const XKB_KEY_XF86NavChart = __helpers.promoteIntLiteral(c_int, 0x10081280, .hex);
pub const XKB_KEY_XF86FishingChart = __helpers.promoteIntLiteral(c_int, 0x10081281, .hex);
pub const XKB_KEY_XF86SingleRangeRadar = __helpers.promoteIntLiteral(c_int, 0x10081282, .hex);
pub const XKB_KEY_XF86DualRangeRadar = __helpers.promoteIntLiteral(c_int, 0x10081283, .hex);
pub const XKB_KEY_XF86RadarOverlay = __helpers.promoteIntLiteral(c_int, 0x10081284, .hex);
pub const XKB_KEY_XF86TraditionalSonar = __helpers.promoteIntLiteral(c_int, 0x10081285, .hex);
pub const XKB_KEY_XF86ClearvuSonar = __helpers.promoteIntLiteral(c_int, 0x10081286, .hex);
pub const XKB_KEY_XF86SidevuSonar = __helpers.promoteIntLiteral(c_int, 0x10081287, .hex);
pub const XKB_KEY_XF86NavInfo = __helpers.promoteIntLiteral(c_int, 0x10081288, .hex);
pub const XKB_KEY_XF86Macro1 = __helpers.promoteIntLiteral(c_int, 0x10081290, .hex);
pub const XKB_KEY_XF86Macro2 = __helpers.promoteIntLiteral(c_int, 0x10081291, .hex);
pub const XKB_KEY_XF86Macro3 = __helpers.promoteIntLiteral(c_int, 0x10081292, .hex);
pub const XKB_KEY_XF86Macro4 = __helpers.promoteIntLiteral(c_int, 0x10081293, .hex);
pub const XKB_KEY_XF86Macro5 = __helpers.promoteIntLiteral(c_int, 0x10081294, .hex);
pub const XKB_KEY_XF86Macro6 = __helpers.promoteIntLiteral(c_int, 0x10081295, .hex);
pub const XKB_KEY_XF86Macro7 = __helpers.promoteIntLiteral(c_int, 0x10081296, .hex);
pub const XKB_KEY_XF86Macro8 = __helpers.promoteIntLiteral(c_int, 0x10081297, .hex);
pub const XKB_KEY_XF86Macro9 = __helpers.promoteIntLiteral(c_int, 0x10081298, .hex);
pub const XKB_KEY_XF86Macro10 = __helpers.promoteIntLiteral(c_int, 0x10081299, .hex);
pub const XKB_KEY_XF86Macro11 = __helpers.promoteIntLiteral(c_int, 0x1008129a, .hex);
pub const XKB_KEY_XF86Macro12 = __helpers.promoteIntLiteral(c_int, 0x1008129b, .hex);
pub const XKB_KEY_XF86Macro13 = __helpers.promoteIntLiteral(c_int, 0x1008129c, .hex);
pub const XKB_KEY_XF86Macro14 = __helpers.promoteIntLiteral(c_int, 0x1008129d, .hex);
pub const XKB_KEY_XF86Macro15 = __helpers.promoteIntLiteral(c_int, 0x1008129e, .hex);
pub const XKB_KEY_XF86Macro16 = __helpers.promoteIntLiteral(c_int, 0x1008129f, .hex);
pub const XKB_KEY_XF86Macro17 = __helpers.promoteIntLiteral(c_int, 0x100812a0, .hex);
pub const XKB_KEY_XF86Macro18 = __helpers.promoteIntLiteral(c_int, 0x100812a1, .hex);
pub const XKB_KEY_XF86Macro19 = __helpers.promoteIntLiteral(c_int, 0x100812a2, .hex);
pub const XKB_KEY_XF86Macro20 = __helpers.promoteIntLiteral(c_int, 0x100812a3, .hex);
pub const XKB_KEY_XF86Macro21 = __helpers.promoteIntLiteral(c_int, 0x100812a4, .hex);
pub const XKB_KEY_XF86Macro22 = __helpers.promoteIntLiteral(c_int, 0x100812a5, .hex);
pub const XKB_KEY_XF86Macro23 = __helpers.promoteIntLiteral(c_int, 0x100812a6, .hex);
pub const XKB_KEY_XF86Macro24 = __helpers.promoteIntLiteral(c_int, 0x100812a7, .hex);
pub const XKB_KEY_XF86Macro25 = __helpers.promoteIntLiteral(c_int, 0x100812a8, .hex);
pub const XKB_KEY_XF86Macro26 = __helpers.promoteIntLiteral(c_int, 0x100812a9, .hex);
pub const XKB_KEY_XF86Macro27 = __helpers.promoteIntLiteral(c_int, 0x100812aa, .hex);
pub const XKB_KEY_XF86Macro28 = __helpers.promoteIntLiteral(c_int, 0x100812ab, .hex);
pub const XKB_KEY_XF86Macro29 = __helpers.promoteIntLiteral(c_int, 0x100812ac, .hex);
pub const XKB_KEY_XF86Macro30 = __helpers.promoteIntLiteral(c_int, 0x100812ad, .hex);
pub const XKB_KEY_XF86MacroRecordStart = __helpers.promoteIntLiteral(c_int, 0x100812b0, .hex);
pub const XKB_KEY_XF86MacroRecordStop = __helpers.promoteIntLiteral(c_int, 0x100812b1, .hex);
pub const XKB_KEY_XF86MacroPresetCycle = __helpers.promoteIntLiteral(c_int, 0x100812b2, .hex);
pub const XKB_KEY_XF86MacroPreset1 = __helpers.promoteIntLiteral(c_int, 0x100812b3, .hex);
pub const XKB_KEY_XF86MacroPreset2 = __helpers.promoteIntLiteral(c_int, 0x100812b4, .hex);
pub const XKB_KEY_XF86MacroPreset3 = __helpers.promoteIntLiteral(c_int, 0x100812b5, .hex);
pub const XKB_KEY_XF86KbdLcdMenu1 = __helpers.promoteIntLiteral(c_int, 0x100812b8, .hex);
pub const XKB_KEY_XF86KbdLcdMenu2 = __helpers.promoteIntLiteral(c_int, 0x100812b9, .hex);
pub const XKB_KEY_XF86KbdLcdMenu3 = __helpers.promoteIntLiteral(c_int, 0x100812ba, .hex);
pub const XKB_KEY_XF86KbdLcdMenu4 = __helpers.promoteIntLiteral(c_int, 0x100812bb, .hex);
pub const XKB_KEY_XF86KbdLcdMenu5 = __helpers.promoteIntLiteral(c_int, 0x100812bc, .hex);
pub const XKB_KEY_XF86PerformanceMode = __helpers.promoteIntLiteral(c_int, 0x100812bd, .hex);
pub const XKB_KEY_SunFA_Grave = __helpers.promoteIntLiteral(c_int, 0x1005ff00, .hex);
pub const XKB_KEY_SunFA_Circum = __helpers.promoteIntLiteral(c_int, 0x1005ff01, .hex);
pub const XKB_KEY_SunFA_Tilde = __helpers.promoteIntLiteral(c_int, 0x1005ff02, .hex);
pub const XKB_KEY_SunFA_Acute = __helpers.promoteIntLiteral(c_int, 0x1005ff03, .hex);
pub const XKB_KEY_SunFA_Diaeresis = __helpers.promoteIntLiteral(c_int, 0x1005ff04, .hex);
pub const XKB_KEY_SunFA_Cedilla = __helpers.promoteIntLiteral(c_int, 0x1005ff05, .hex);
pub const XKB_KEY_SunF36 = __helpers.promoteIntLiteral(c_int, 0x1005ff10, .hex);
pub const XKB_KEY_SunF37 = __helpers.promoteIntLiteral(c_int, 0x1005ff11, .hex);
pub const XKB_KEY_SunSys_Req = __helpers.promoteIntLiteral(c_int, 0x1005ff60, .hex);
pub const XKB_KEY_SunPrint_Screen = __helpers.promoteIntLiteral(c_int, 0x0000ff61, .hex);
pub const XKB_KEY_SunCompose = __helpers.promoteIntLiteral(c_int, 0x0000ff20, .hex);
pub const XKB_KEY_SunAltGraph = __helpers.promoteIntLiteral(c_int, 0x0000ff7e, .hex);
pub const XKB_KEY_SunPageUp = __helpers.promoteIntLiteral(c_int, 0x0000ff55, .hex);
pub const XKB_KEY_SunPageDown = __helpers.promoteIntLiteral(c_int, 0x0000ff56, .hex);
pub const XKB_KEY_SunUndo = __helpers.promoteIntLiteral(c_int, 0x0000ff65, .hex);
pub const XKB_KEY_SunAgain = __helpers.promoteIntLiteral(c_int, 0x0000ff66, .hex);
pub const XKB_KEY_SunFind = __helpers.promoteIntLiteral(c_int, 0x0000ff68, .hex);
pub const XKB_KEY_SunStop = __helpers.promoteIntLiteral(c_int, 0x0000ff69, .hex);
pub const XKB_KEY_SunProps = __helpers.promoteIntLiteral(c_int, 0x1005ff70, .hex);
pub const XKB_KEY_SunFront = __helpers.promoteIntLiteral(c_int, 0x1005ff71, .hex);
pub const XKB_KEY_SunCopy = __helpers.promoteIntLiteral(c_int, 0x1005ff72, .hex);
pub const XKB_KEY_SunOpen = __helpers.promoteIntLiteral(c_int, 0x1005ff73, .hex);
pub const XKB_KEY_SunPaste = __helpers.promoteIntLiteral(c_int, 0x1005ff74, .hex);
pub const XKB_KEY_SunCut = __helpers.promoteIntLiteral(c_int, 0x1005ff75, .hex);
pub const XKB_KEY_SunPowerSwitch = __helpers.promoteIntLiteral(c_int, 0x1005ff76, .hex);
pub const XKB_KEY_SunAudioLowerVolume = __helpers.promoteIntLiteral(c_int, 0x1005ff77, .hex);
pub const XKB_KEY_SunAudioMute = __helpers.promoteIntLiteral(c_int, 0x1005ff78, .hex);
pub const XKB_KEY_SunAudioRaiseVolume = __helpers.promoteIntLiteral(c_int, 0x1005ff79, .hex);
pub const XKB_KEY_SunVideoDegauss = __helpers.promoteIntLiteral(c_int, 0x1005ff7a, .hex);
pub const XKB_KEY_SunVideoLowerBrightness = __helpers.promoteIntLiteral(c_int, 0x1005ff7b, .hex);
pub const XKB_KEY_SunVideoRaiseBrightness = __helpers.promoteIntLiteral(c_int, 0x1005ff7c, .hex);
pub const XKB_KEY_SunPowerSwitchShift = __helpers.promoteIntLiteral(c_int, 0x1005ff7d, .hex);
pub const XKB_KEY_Dring_accent = __helpers.promoteIntLiteral(c_int, 0x1000feb0, .hex);
pub const XKB_KEY_Dcircumflex_accent = __helpers.promoteIntLiteral(c_int, 0x1000fe5e, .hex);
pub const XKB_KEY_Dcedilla_accent = __helpers.promoteIntLiteral(c_int, 0x1000fe2c, .hex);
pub const XKB_KEY_Dacute_accent = __helpers.promoteIntLiteral(c_int, 0x1000fe27, .hex);
pub const XKB_KEY_Dgrave_accent = __helpers.promoteIntLiteral(c_int, 0x1000fe60, .hex);
pub const XKB_KEY_Dtilde = __helpers.promoteIntLiteral(c_int, 0x1000fe7e, .hex);
pub const XKB_KEY_Ddiaeresis = __helpers.promoteIntLiteral(c_int, 0x1000fe22, .hex);
pub const XKB_KEY_DRemove = __helpers.promoteIntLiteral(c_int, 0x1000ff00, .hex);
pub const XKB_KEY_hpClearLine = __helpers.promoteIntLiteral(c_int, 0x1000ff6f, .hex);
pub const XKB_KEY_hpInsertLine = __helpers.promoteIntLiteral(c_int, 0x1000ff70, .hex);
pub const XKB_KEY_hpDeleteLine = __helpers.promoteIntLiteral(c_int, 0x1000ff71, .hex);
pub const XKB_KEY_hpInsertChar = __helpers.promoteIntLiteral(c_int, 0x1000ff72, .hex);
pub const XKB_KEY_hpDeleteChar = __helpers.promoteIntLiteral(c_int, 0x1000ff73, .hex);
pub const XKB_KEY_hpBackTab = __helpers.promoteIntLiteral(c_int, 0x1000ff74, .hex);
pub const XKB_KEY_hpKP_BackTab = __helpers.promoteIntLiteral(c_int, 0x1000ff75, .hex);
pub const XKB_KEY_hpModelock1 = __helpers.promoteIntLiteral(c_int, 0x1000ff48, .hex);
pub const XKB_KEY_hpModelock2 = __helpers.promoteIntLiteral(c_int, 0x1000ff49, .hex);
pub const XKB_KEY_hpReset = __helpers.promoteIntLiteral(c_int, 0x1000ff6c, .hex);
pub const XKB_KEY_hpSystem = __helpers.promoteIntLiteral(c_int, 0x1000ff6d, .hex);
pub const XKB_KEY_hpUser = __helpers.promoteIntLiteral(c_int, 0x1000ff6e, .hex);
pub const XKB_KEY_hpmute_acute = __helpers.promoteIntLiteral(c_int, 0x100000a8, .hex);
pub const XKB_KEY_hpmute_grave = __helpers.promoteIntLiteral(c_int, 0x100000a9, .hex);
pub const XKB_KEY_hpmute_asciicircum = __helpers.promoteIntLiteral(c_int, 0x100000aa, .hex);
pub const XKB_KEY_hpmute_diaeresis = __helpers.promoteIntLiteral(c_int, 0x100000ab, .hex);
pub const XKB_KEY_hpmute_asciitilde = __helpers.promoteIntLiteral(c_int, 0x100000ac, .hex);
pub const XKB_KEY_hplira = __helpers.promoteIntLiteral(c_int, 0x100000af, .hex);
pub const XKB_KEY_hpguilder = __helpers.promoteIntLiteral(c_int, 0x100000be, .hex);
pub const XKB_KEY_hpYdiaeresis = __helpers.promoteIntLiteral(c_int, 0x100000ee, .hex);
pub const XKB_KEY_hpIO = __helpers.promoteIntLiteral(c_int, 0x100000ee, .hex);
pub const XKB_KEY_hplongminus = __helpers.promoteIntLiteral(c_int, 0x100000f6, .hex);
pub const XKB_KEY_hpblock = __helpers.promoteIntLiteral(c_int, 0x100000fc, .hex);
pub const XKB_KEY_osfCopy = __helpers.promoteIntLiteral(c_int, 0x1004ff02, .hex);
pub const XKB_KEY_osfCut = __helpers.promoteIntLiteral(c_int, 0x1004ff03, .hex);
pub const XKB_KEY_osfPaste = __helpers.promoteIntLiteral(c_int, 0x1004ff04, .hex);
pub const XKB_KEY_osfBackTab = __helpers.promoteIntLiteral(c_int, 0x1004ff07, .hex);
pub const XKB_KEY_osfBackSpace = __helpers.promoteIntLiteral(c_int, 0x1004ff08, .hex);
pub const XKB_KEY_osfClear = __helpers.promoteIntLiteral(c_int, 0x1004ff0b, .hex);
pub const XKB_KEY_osfEscape = __helpers.promoteIntLiteral(c_int, 0x1004ff1b, .hex);
pub const XKB_KEY_osfAddMode = __helpers.promoteIntLiteral(c_int, 0x1004ff31, .hex);
pub const XKB_KEY_osfPrimaryPaste = __helpers.promoteIntLiteral(c_int, 0x1004ff32, .hex);
pub const XKB_KEY_osfQuickPaste = __helpers.promoteIntLiteral(c_int, 0x1004ff33, .hex);
pub const XKB_KEY_osfPageLeft = __helpers.promoteIntLiteral(c_int, 0x1004ff40, .hex);
pub const XKB_KEY_osfPageUp = __helpers.promoteIntLiteral(c_int, 0x1004ff41, .hex);
pub const XKB_KEY_osfPageDown = __helpers.promoteIntLiteral(c_int, 0x1004ff42, .hex);
pub const XKB_KEY_osfPageRight = __helpers.promoteIntLiteral(c_int, 0x1004ff43, .hex);
pub const XKB_KEY_osfActivate = __helpers.promoteIntLiteral(c_int, 0x1004ff44, .hex);
pub const XKB_KEY_osfMenuBar = __helpers.promoteIntLiteral(c_int, 0x1004ff45, .hex);
pub const XKB_KEY_osfLeft = __helpers.promoteIntLiteral(c_int, 0x1004ff51, .hex);
pub const XKB_KEY_osfUp = __helpers.promoteIntLiteral(c_int, 0x1004ff52, .hex);
pub const XKB_KEY_osfRight = __helpers.promoteIntLiteral(c_int, 0x1004ff53, .hex);
pub const XKB_KEY_osfDown = __helpers.promoteIntLiteral(c_int, 0x1004ff54, .hex);
pub const XKB_KEY_osfEndLine = __helpers.promoteIntLiteral(c_int, 0x1004ff57, .hex);
pub const XKB_KEY_osfBeginLine = __helpers.promoteIntLiteral(c_int, 0x1004ff58, .hex);
pub const XKB_KEY_osfEndData = __helpers.promoteIntLiteral(c_int, 0x1004ff59, .hex);
pub const XKB_KEY_osfBeginData = __helpers.promoteIntLiteral(c_int, 0x1004ff5a, .hex);
pub const XKB_KEY_osfPrevMenu = __helpers.promoteIntLiteral(c_int, 0x1004ff5b, .hex);
pub const XKB_KEY_osfNextMenu = __helpers.promoteIntLiteral(c_int, 0x1004ff5c, .hex);
pub const XKB_KEY_osfPrevField = __helpers.promoteIntLiteral(c_int, 0x1004ff5d, .hex);
pub const XKB_KEY_osfNextField = __helpers.promoteIntLiteral(c_int, 0x1004ff5e, .hex);
pub const XKB_KEY_osfSelect = __helpers.promoteIntLiteral(c_int, 0x1004ff60, .hex);
pub const XKB_KEY_osfInsert = __helpers.promoteIntLiteral(c_int, 0x1004ff63, .hex);
pub const XKB_KEY_osfUndo = __helpers.promoteIntLiteral(c_int, 0x1004ff65, .hex);
pub const XKB_KEY_osfMenu = __helpers.promoteIntLiteral(c_int, 0x1004ff67, .hex);
pub const XKB_KEY_osfCancel = __helpers.promoteIntLiteral(c_int, 0x1004ff69, .hex);
pub const XKB_KEY_osfHelp = __helpers.promoteIntLiteral(c_int, 0x1004ff6a, .hex);
pub const XKB_KEY_osfSelectAll = __helpers.promoteIntLiteral(c_int, 0x1004ff71, .hex);
pub const XKB_KEY_osfDeselectAll = __helpers.promoteIntLiteral(c_int, 0x1004ff72, .hex);
pub const XKB_KEY_osfReselect = __helpers.promoteIntLiteral(c_int, 0x1004ff73, .hex);
pub const XKB_KEY_osfExtend = __helpers.promoteIntLiteral(c_int, 0x1004ff74, .hex);
pub const XKB_KEY_osfRestore = __helpers.promoteIntLiteral(c_int, 0x1004ff78, .hex);
pub const XKB_KEY_osfDelete = __helpers.promoteIntLiteral(c_int, 0x1004ffff, .hex);
pub const XKB_KEY_Reset = __helpers.promoteIntLiteral(c_int, 0x1000ff6c, .hex);
pub const XKB_KEY_System = __helpers.promoteIntLiteral(c_int, 0x1000ff6d, .hex);
pub const XKB_KEY_User = __helpers.promoteIntLiteral(c_int, 0x1000ff6e, .hex);
pub const XKB_KEY_ClearLine = __helpers.promoteIntLiteral(c_int, 0x1000ff6f, .hex);
pub const XKB_KEY_InsertLine = __helpers.promoteIntLiteral(c_int, 0x1000ff70, .hex);
pub const XKB_KEY_DeleteLine = __helpers.promoteIntLiteral(c_int, 0x1000ff71, .hex);
pub const XKB_KEY_InsertChar = __helpers.promoteIntLiteral(c_int, 0x1000ff72, .hex);
pub const XKB_KEY_DeleteChar = __helpers.promoteIntLiteral(c_int, 0x1000ff73, .hex);
pub const XKB_KEY_BackTab = __helpers.promoteIntLiteral(c_int, 0x1000ff74, .hex);
pub const XKB_KEY_KP_BackTab = __helpers.promoteIntLiteral(c_int, 0x1000ff75, .hex);
pub const XKB_KEY_Ext16bit_L = __helpers.promoteIntLiteral(c_int, 0x1000ff76, .hex);
pub const XKB_KEY_Ext16bit_R = __helpers.promoteIntLiteral(c_int, 0x1000ff77, .hex);
pub const XKB_KEY_mute_acute = __helpers.promoteIntLiteral(c_int, 0x100000a8, .hex);
pub const XKB_KEY_mute_grave = __helpers.promoteIntLiteral(c_int, 0x100000a9, .hex);
pub const XKB_KEY_mute_asciicircum = __helpers.promoteIntLiteral(c_int, 0x100000aa, .hex);
pub const XKB_KEY_mute_diaeresis = __helpers.promoteIntLiteral(c_int, 0x100000ab, .hex);
pub const XKB_KEY_mute_asciitilde = __helpers.promoteIntLiteral(c_int, 0x100000ac, .hex);
pub const XKB_KEY_lira = __helpers.promoteIntLiteral(c_int, 0x100000af, .hex);
pub const XKB_KEY_guilder = __helpers.promoteIntLiteral(c_int, 0x100000be, .hex);
pub const XKB_KEY_IO = __helpers.promoteIntLiteral(c_int, 0x100000ee, .hex);
pub const XKB_KEY_longminus = __helpers.promoteIntLiteral(c_int, 0x100000f6, .hex);
pub const XKB_KEY_block = __helpers.promoteIntLiteral(c_int, 0x100000fc, .hex);
pub const XKB_EXPORT = @compileError("unable to translate macro: undefined identifier `visibility`");
// /usr/include/xkbcommon/xkbcommon.h:36:10
pub const XKB_KEYCODE_INVALID = __helpers.promoteIntLiteral(c_int, 0xffffffff, .hex);
pub const XKB_LAYOUT_INVALID = __helpers.promoteIntLiteral(c_int, 0xffffffff, .hex);
pub const XKB_LEVEL_INVALID = __helpers.promoteIntLiteral(c_int, 0xffffffff, .hex);
pub const XKB_MOD_INVALID = __helpers.promoteIntLiteral(c_int, 0xffffffff, .hex);
pub const XKB_LED_INVALID = __helpers.promoteIntLiteral(c_int, 0xffffffff, .hex);
pub const XKB_KEYCODE_MAX = __helpers.promoteIntLiteral(c_int, 0xffffffff, .hex) - @as(c_int, 1);
pub const XKB_KEYSYM_MAX = __helpers.promoteIntLiteral(c_int, 0x1fffffff, .hex);
pub inline fn xkb_keycode_is_legal_ext(key: anytype) @TypeOf(key <= XKB_KEYCODE_MAX) {
    _ = &key;
    return key <= XKB_KEYCODE_MAX;
}
pub inline fn xkb_keycode_is_legal_x11(key: anytype) @TypeOf((key >= @as(c_int, 8)) and (key <= @as(c_int, 255))) {
    _ = &key;
    return (key >= @as(c_int, 8)) and (key <= @as(c_int, 255));
}
pub const XKB_KEYMAP_USE_ORIGINAL_FORMAT = __helpers.cast(enum_xkb_keymap_format, -@as(c_int, 1));
pub const _XKBCOMMON_COMPAT_H = "";
pub const xkb_group_index_t = xkb_layout_index_t;
pub const xkb_group_mask_t = xkb_layout_mask_t;
pub const xkb_map_compile_flags = xkb_keymap_compile_flags;
pub const XKB_GROUP_INVALID = XKB_LAYOUT_INVALID;
pub const XKB_STATE_DEPRESSED = XKB_STATE_MODS_DEPRESSED | XKB_STATE_LAYOUT_DEPRESSED;
pub const XKB_STATE_LATCHED = XKB_STATE_MODS_LATCHED | XKB_STATE_LAYOUT_LATCHED;
pub const XKB_STATE_LOCKED = XKB_STATE_MODS_LOCKED | XKB_STATE_LAYOUT_LOCKED;
pub const XKB_STATE_EFFECTIVE = (((XKB_STATE_DEPRESSED | XKB_STATE_LATCHED) | XKB_STATE_LOCKED) | XKB_STATE_MODS_EFFECTIVE) | XKB_STATE_LAYOUT_EFFECTIVE;
pub inline fn xkb_map_new_from_names(context: anytype, names: anytype, flags: anytype) @TypeOf(xkb_keymap_new_from_names(context, names, flags)) {
    _ = &context;
    _ = &names;
    _ = &flags;
    return xkb_keymap_new_from_names(context, names, flags);
}
pub inline fn xkb_map_new_from_file(context: anytype, file: anytype, format: anytype, flags: anytype) @TypeOf(xkb_keymap_new_from_file(context, file, format, flags)) {
    _ = &context;
    _ = &file;
    _ = &format;
    _ = &flags;
    return xkb_keymap_new_from_file(context, file, format, flags);
}
pub inline fn xkb_map_new_from_string(context: anytype, string: anytype, format: anytype, flags: anytype) @TypeOf(xkb_keymap_new_from_string(context, string, format, flags)) {
    _ = &context;
    _ = &string;
    _ = &format;
    _ = &flags;
    return xkb_keymap_new_from_string(context, string, format, flags);
}
pub inline fn xkb_map_get_as_string(keymap: anytype) @TypeOf(xkb_keymap_get_as_string(keymap, XKB_KEYMAP_FORMAT_TEXT_V1)) {
    _ = &keymap;
    return xkb_keymap_get_as_string(keymap, XKB_KEYMAP_FORMAT_TEXT_V1);
}
pub inline fn xkb_map_ref(keymap: anytype) @TypeOf(xkb_keymap_ref(keymap)) {
    _ = &keymap;
    return xkb_keymap_ref(keymap);
}
pub inline fn xkb_map_unref(keymap: anytype) @TypeOf(xkb_keymap_unref(keymap)) {
    _ = &keymap;
    return xkb_keymap_unref(keymap);
}
pub inline fn xkb_map_num_mods(keymap: anytype) @TypeOf(xkb_keymap_num_mods(keymap)) {
    _ = &keymap;
    return xkb_keymap_num_mods(keymap);
}
pub inline fn xkb_map_mod_get_name(keymap: anytype, idx: anytype) @TypeOf(xkb_keymap_mod_get_name(keymap, idx)) {
    _ = &keymap;
    _ = &idx;
    return xkb_keymap_mod_get_name(keymap, idx);
}
pub inline fn xkb_map_mod_get_index(keymap: anytype, str: anytype) @TypeOf(xkb_keymap_mod_get_index(keymap, str)) {
    _ = &keymap;
    _ = &str;
    return xkb_keymap_mod_get_index(keymap, str);
}
pub inline fn xkb_key_mod_index_is_consumed(state: anytype, key: anytype, mod: anytype) @TypeOf(xkb_state_mod_index_is_consumed(state, key, mod)) {
    _ = &state;
    _ = &key;
    _ = &mod;
    return xkb_state_mod_index_is_consumed(state, key, mod);
}
pub inline fn xkb_key_mod_mask_remove_consumed(state: anytype, key: anytype, modmask: anytype) @TypeOf(xkb_state_mod_mask_remove_consumed(state, key, modmask)) {
    _ = &state;
    _ = &key;
    _ = &modmask;
    return xkb_state_mod_mask_remove_consumed(state, key, modmask);
}
pub inline fn xkb_map_num_groups(keymap: anytype) @TypeOf(xkb_keymap_num_layouts(keymap)) {
    _ = &keymap;
    return xkb_keymap_num_layouts(keymap);
}
pub inline fn xkb_key_num_groups(keymap: anytype, key: anytype) @TypeOf(xkb_keymap_num_layouts_for_key(keymap, key)) {
    _ = &keymap;
    _ = &key;
    return xkb_keymap_num_layouts_for_key(keymap, key);
}
pub inline fn xkb_map_group_get_name(keymap: anytype, idx: anytype) @TypeOf(xkb_keymap_layout_get_name(keymap, idx)) {
    _ = &keymap;
    _ = &idx;
    return xkb_keymap_layout_get_name(keymap, idx);
}
pub inline fn xkb_map_group_get_index(keymap: anytype, str: anytype) @TypeOf(xkb_keymap_layout_get_index(keymap, str)) {
    _ = &keymap;
    _ = &str;
    return xkb_keymap_layout_get_index(keymap, str);
}
pub inline fn xkb_map_num_leds(keymap: anytype) @TypeOf(xkb_keymap_num_leds(keymap)) {
    _ = &keymap;
    return xkb_keymap_num_leds(keymap);
}
pub inline fn xkb_map_led_get_name(keymap: anytype, idx: anytype) @TypeOf(xkb_keymap_led_get_name(keymap, idx)) {
    _ = &keymap;
    _ = &idx;
    return xkb_keymap_led_get_name(keymap, idx);
}
pub inline fn xkb_map_led_get_index(keymap: anytype, str: anytype) @TypeOf(xkb_keymap_led_get_index(keymap, str)) {
    _ = &keymap;
    _ = &str;
    return xkb_keymap_led_get_index(keymap, str);
}
pub inline fn xkb_key_repeats(keymap: anytype, key: anytype) @TypeOf(xkb_keymap_key_repeats(keymap, key)) {
    _ = &keymap;
    _ = &key;
    return xkb_keymap_key_repeats(keymap, key);
}
pub inline fn xkb_key_get_syms(state: anytype, key: anytype, syms_out: anytype) @TypeOf(xkb_state_key_get_syms(state, key, syms_out)) {
    _ = &state;
    _ = &key;
    _ = &syms_out;
    return xkb_state_key_get_syms(state, key, syms_out);
}
pub inline fn xkb_state_group_name_is_active(state: anytype, name: anytype, @"type": anytype) @TypeOf(xkb_state_layout_name_is_active(state, name, @"type")) {
    _ = &state;
    _ = &name;
    _ = &@"type";
    return xkb_state_layout_name_is_active(state, name, @"type");
}
pub inline fn xkb_state_group_index_is_active(state: anytype, idx: anytype, @"type": anytype) @TypeOf(xkb_state_layout_index_is_active(state, idx, @"type")) {
    _ = &state;
    _ = &idx;
    _ = &@"type";
    return xkb_state_layout_index_is_active(state, idx, @"type");
}
pub inline fn xkb_state_serialize_group(state: anytype, component: anytype) @TypeOf(xkb_state_serialize_layout(state, component)) {
    _ = &state;
    _ = &component;
    return xkb_state_serialize_layout(state, component);
}
pub inline fn xkb_state_get_map(state: anytype) @TypeOf(xkb_state_get_keymap(state)) {
    _ = &state;
    return xkb_state_get_keymap(state);
}
pub const XKB_MAP_COMPILE_PLACEHOLDER = XKB_KEYMAP_COMPILE_NO_FLAGS;
pub const XKB_MAP_COMPILE_NO_FLAGS = XKB_KEYMAP_COMPILE_NO_FLAGS;
pub const CAIRO_H = "";
pub const CAIRO_VERSION_H = "";
pub const CAIRO_VERSION_MAJOR = @as(c_int, 1);
pub const CAIRO_VERSION_MINOR = @as(c_int, 18);
pub const CAIRO_VERSION_MICRO = @as(c_int, 6);
pub const CAIRO_FEATURES_H = "";
pub const CAIRO_HAS_FC_FONT = @as(c_int, 1);
pub const CAIRO_HAS_FT_FONT = @as(c_int, 1);
pub const CAIRO_HAS_GOBJECT_FUNCTIONS = @as(c_int, 1);
pub const CAIRO_HAS_IMAGE_SURFACE = @as(c_int, 1);
pub const CAIRO_HAS_MIME_SURFACE = @as(c_int, 1);
pub const CAIRO_HAS_OBSERVER_SURFACE = @as(c_int, 1);
pub const CAIRO_HAS_PDF_SURFACE = @as(c_int, 1);
pub const CAIRO_HAS_PNG_FUNCTIONS = @as(c_int, 1);
pub const CAIRO_HAS_PS_SURFACE = @as(c_int, 1);
pub const CAIRO_HAS_RECORDING_SURFACE = @as(c_int, 1);
pub const CAIRO_HAS_SCRIPT_SURFACE = @as(c_int, 1);
pub const CAIRO_HAS_SVG_SURFACE = @as(c_int, 1);
pub const CAIRO_HAS_TEE_SURFACE = @as(c_int, 1);
pub const CAIRO_HAS_USER_FONT = @as(c_int, 1);
pub const CAIRO_HAS_XCB_SHM_FUNCTIONS = @as(c_int, 1);
pub const CAIRO_HAS_XCB_SURFACE = @as(c_int, 1);
pub const CAIRO_HAS_XLIB_SURFACE = @as(c_int, 1);
pub const CAIRO_HAS_XLIB_XRENDER_SURFACE = @as(c_int, 1);
pub const CAIRO_DEPRECATED_H = "";
pub const CAIRO_FONT_TYPE_ATSUI = CAIRO_FONT_TYPE_QUARTZ;
pub const cairo_current_font_extents = @compileError("unable to translate macro: undefined identifier `cairo_current_font_extents_REPLACED_BY_cairo_font_extents`");
// /usr/include/cairo/cairo-deprecated.h:57:9
pub const cairo_get_font_extents = @compileError("unable to translate macro: undefined identifier `cairo_get_font_extents_REPLACED_BY_cairo_font_extents`");
// /usr/include/cairo/cairo-deprecated.h:58:9
pub const cairo_current_operator = @compileError("unable to translate macro: undefined identifier `cairo_current_operator_REPLACED_BY_cairo_get_operator`");
// /usr/include/cairo/cairo-deprecated.h:59:9
pub const cairo_current_tolerance = @compileError("unable to translate macro: undefined identifier `cairo_current_tolerance_REPLACED_BY_cairo_get_tolerance`");
// /usr/include/cairo/cairo-deprecated.h:60:9
pub const cairo_current_point = @compileError("unable to translate macro: undefined identifier `cairo_current_point_REPLACED_BY_cairo_get_current_point`");
// /usr/include/cairo/cairo-deprecated.h:61:9
pub const cairo_current_fill_rule = @compileError("unable to translate macro: undefined identifier `cairo_current_fill_rule_REPLACED_BY_cairo_get_fill_rule`");
// /usr/include/cairo/cairo-deprecated.h:62:9
pub const cairo_current_line_width = @compileError("unable to translate macro: undefined identifier `cairo_current_line_width_REPLACED_BY_cairo_get_line_width`");
// /usr/include/cairo/cairo-deprecated.h:63:9
pub const cairo_current_line_cap = @compileError("unable to translate macro: undefined identifier `cairo_current_line_cap_REPLACED_BY_cairo_get_line_cap`");
// /usr/include/cairo/cairo-deprecated.h:64:9
pub const cairo_current_line_join = @compileError("unable to translate macro: undefined identifier `cairo_current_line_join_REPLACED_BY_cairo_get_line_join`");
// /usr/include/cairo/cairo-deprecated.h:65:9
pub const cairo_current_miter_limit = @compileError("unable to translate macro: undefined identifier `cairo_current_miter_limit_REPLACED_BY_cairo_get_miter_limit`");
// /usr/include/cairo/cairo-deprecated.h:66:9
pub const cairo_current_matrix = @compileError("unable to translate macro: undefined identifier `cairo_current_matrix_REPLACED_BY_cairo_get_matrix`");
// /usr/include/cairo/cairo-deprecated.h:67:9
pub const cairo_current_target_surface = @compileError("unable to translate macro: undefined identifier `cairo_current_target_surface_REPLACED_BY_cairo_get_target`");
// /usr/include/cairo/cairo-deprecated.h:68:9
pub const cairo_get_status = @compileError("unable to translate macro: undefined identifier `cairo_get_status_REPLACED_BY_cairo_status`");
// /usr/include/cairo/cairo-deprecated.h:69:9
pub const cairo_concat_matrix = @compileError("unable to translate macro: undefined identifier `cairo_concat_matrix_REPLACED_BY_cairo_transform`");
// /usr/include/cairo/cairo-deprecated.h:70:9
pub const cairo_scale_font = @compileError("unable to translate macro: undefined identifier `cairo_scale_font_REPLACED_BY_cairo_set_font_size`");
// /usr/include/cairo/cairo-deprecated.h:71:9
pub const cairo_select_font = @compileError("unable to translate macro: undefined identifier `cairo_select_font_REPLACED_BY_cairo_select_font_face`");
// /usr/include/cairo/cairo-deprecated.h:72:9
pub const cairo_transform_font = @compileError("unable to translate macro: undefined identifier `cairo_transform_font_REPLACED_BY_cairo_set_font_matrix`");
// /usr/include/cairo/cairo-deprecated.h:73:9
pub const cairo_transform_point = @compileError("unable to translate macro: undefined identifier `cairo_transform_point_REPLACED_BY_cairo_user_to_device`");
// /usr/include/cairo/cairo-deprecated.h:74:9
pub const cairo_transform_distance = @compileError("unable to translate macro: undefined identifier `cairo_transform_distance_REPLACED_BY_cairo_user_to_device_distance`");
// /usr/include/cairo/cairo-deprecated.h:75:9
pub const cairo_inverse_transform_point = @compileError("unable to translate macro: undefined identifier `cairo_inverse_transform_point_REPLACED_BY_cairo_device_to_user`");
// /usr/include/cairo/cairo-deprecated.h:76:9
pub const cairo_inverse_transform_distance = @compileError("unable to translate macro: undefined identifier `cairo_inverse_transform_distance_REPLACED_BY_cairo_device_to_user_distance`");
// /usr/include/cairo/cairo-deprecated.h:77:9
pub const cairo_init_clip = @compileError("unable to translate macro: undefined identifier `cairo_init_clip_REPLACED_BY_cairo_reset_clip`");
// /usr/include/cairo/cairo-deprecated.h:78:9
pub const cairo_surface_create_for_image = @compileError("unable to translate macro: undefined identifier `cairo_surface_create_for_image_REPLACED_BY_cairo_image_surface_create_for_data`");
// /usr/include/cairo/cairo-deprecated.h:79:9
pub const cairo_default_matrix = @compileError("unable to translate macro: undefined identifier `cairo_default_matrix_REPLACED_BY_cairo_identity_matrix`");
// /usr/include/cairo/cairo-deprecated.h:80:9
pub const cairo_matrix_set_affine = @compileError("unable to translate macro: undefined identifier `cairo_matrix_set_affine_REPLACED_BY_cairo_matrix_init`");
// /usr/include/cairo/cairo-deprecated.h:81:9
pub const cairo_matrix_set_identity = @compileError("unable to translate macro: undefined identifier `cairo_matrix_set_identity_REPLACED_BY_cairo_matrix_init_identity`");
// /usr/include/cairo/cairo-deprecated.h:82:9
pub const cairo_pattern_add_color_stop = @compileError("unable to translate macro: undefined identifier `cairo_pattern_add_color_stop_REPLACED_BY_cairo_pattern_add_color_stop_rgba`");
// /usr/include/cairo/cairo-deprecated.h:83:9
pub const cairo_set_rgb_color = @compileError("unable to translate macro: undefined identifier `cairo_set_rgb_color_REPLACED_BY_cairo_set_source_rgb`");
// /usr/include/cairo/cairo-deprecated.h:84:9
pub const cairo_set_pattern = @compileError("unable to translate macro: undefined identifier `cairo_set_pattern_REPLACED_BY_cairo_set_source`");
// /usr/include/cairo/cairo-deprecated.h:85:9
pub const cairo_xlib_surface_create_for_pixmap_with_visual = @compileError("unable to translate macro: undefined identifier `cairo_xlib_surface_create_for_pixmap_with_visual_REPLACED_BY_cairo_xlib_surface_create`");
// /usr/include/cairo/cairo-deprecated.h:86:9
pub const cairo_xlib_surface_create_for_window_with_visual = @compileError("unable to translate macro: undefined identifier `cairo_xlib_surface_create_for_window_with_visual_REPLACED_BY_cairo_xlib_surface_create`");
// /usr/include/cairo/cairo-deprecated.h:87:9
pub const cairo_xcb_surface_create_for_pixmap_with_visual = @compileError("unable to translate macro: undefined identifier `cairo_xcb_surface_create_for_pixmap_with_visual_REPLACED_BY_cairo_xcb_surface_create`");
// /usr/include/cairo/cairo-deprecated.h:88:9
pub const cairo_xcb_surface_create_for_window_with_visual = @compileError("unable to translate macro: undefined identifier `cairo_xcb_surface_create_for_window_with_visual_REPLACED_BY_cairo_xcb_surface_create`");
// /usr/include/cairo/cairo-deprecated.h:89:9
pub const cairo_ps_surface_set_dpi = @compileError("unable to translate macro: undefined identifier `cairo_ps_surface_set_dpi_REPLACED_BY_cairo_surface_set_fallback_resolution`");
// /usr/include/cairo/cairo-deprecated.h:90:9
pub const cairo_pdf_surface_set_dpi = @compileError("unable to translate macro: undefined identifier `cairo_pdf_surface_set_dpi_REPLACED_BY_cairo_surface_set_fallback_resolution`");
// /usr/include/cairo/cairo-deprecated.h:91:9
pub const cairo_svg_surface_set_dpi = @compileError("unable to translate macro: undefined identifier `cairo_svg_surface_set_dpi_REPLACED_BY_cairo_surface_set_fallback_resolution`");
// /usr/include/cairo/cairo-deprecated.h:92:9
pub const cairo_atsui_font_face_create_for_atsu_font_id = @compileError("unable to translate macro: undefined identifier `cairo_atsui_font_face_create_for_atsu_font_id_REPLACED_BY_cairo_quartz_font_face_create_for_atsu_font_id`");
// /usr/include/cairo/cairo-deprecated.h:93:9
pub const cairo_current_path = @compileError("unable to translate macro: undefined identifier `cairo_current_path_DEPRECATED_BY_cairo_copy_path`");
// /usr/include/cairo/cairo-deprecated.h:95:9
pub const cairo_current_path_flat = @compileError("unable to translate macro: undefined identifier `cairo_current_path_flat_DEPRECATED_BY_cairo_copy_path_flat`");
// /usr/include/cairo/cairo-deprecated.h:96:9
pub const cairo_get_path = @compileError("unable to translate macro: undefined identifier `cairo_get_path_DEPRECATED_BY_cairo_copy_path`");
// /usr/include/cairo/cairo-deprecated.h:97:9
pub const cairo_get_path_flat = @compileError("unable to translate macro: undefined identifier `cairo_get_path_flat_DEPRECATED_BY_cairo_get_path_flat`");
// /usr/include/cairo/cairo-deprecated.h:98:9
pub const cairo_set_alpha = @compileError("unable to translate macro: undefined identifier `cairo_set_alpha_DEPRECATED_BY_cairo_set_source_rgba_OR_cairo_paint_with_alpha`");
// /usr/include/cairo/cairo-deprecated.h:99:9
pub const cairo_show_surface = @compileError("unable to translate macro: undefined identifier `cairo_show_surface_DEPRECATED_BY_cairo_set_source_surface_AND_cairo_paint`");
// /usr/include/cairo/cairo-deprecated.h:100:9
pub const cairo_copy = @compileError("unable to translate macro: undefined identifier `cairo_copy_DEPRECATED_BY_cairo_create_AND_MANY_INDIVIDUAL_FUNCTIONS`");
// /usr/include/cairo/cairo-deprecated.h:101:9
pub const cairo_surface_set_repeat = @compileError("unable to translate macro: undefined identifier `cairo_surface_set_repeat_DEPRECATED_BY_cairo_pattern_set_extend`");
// /usr/include/cairo/cairo-deprecated.h:102:9
pub const cairo_surface_set_matrix = @compileError("unable to translate macro: undefined identifier `cairo_surface_set_matrix_DEPRECATED_BY_cairo_pattern_set_matrix`");
// /usr/include/cairo/cairo-deprecated.h:103:9
pub const cairo_surface_get_matrix = @compileError("unable to translate macro: undefined identifier `cairo_surface_get_matrix_DEPRECATED_BY_cairo_pattern_get_matrix`");
// /usr/include/cairo/cairo-deprecated.h:104:9
pub const cairo_surface_set_filter = @compileError("unable to translate macro: undefined identifier `cairo_surface_set_filter_DEPRECATED_BY_cairo_pattern_set_filter`");
// /usr/include/cairo/cairo-deprecated.h:105:9
pub const cairo_surface_get_filter = @compileError("unable to translate macro: undefined identifier `cairo_surface_get_filter_DEPRECATED_BY_cairo_pattern_get_filter`");
// /usr/include/cairo/cairo-deprecated.h:106:9
pub const cairo_matrix_create = @compileError("unable to translate macro: undefined identifier `cairo_matrix_create_DEPRECATED_BY_cairo_matrix_t`");
// /usr/include/cairo/cairo-deprecated.h:107:9
pub const cairo_matrix_destroy = @compileError("unable to translate macro: undefined identifier `cairo_matrix_destroy_DEPRECATED_BY_cairo_matrix_t`");
// /usr/include/cairo/cairo-deprecated.h:108:9
pub const cairo_matrix_copy = @compileError("unable to translate macro: undefined identifier `cairo_matrix_copy_DEPRECATED_BY_cairo_matrix_t`");
// /usr/include/cairo/cairo-deprecated.h:109:9
pub const cairo_matrix_get_affine = @compileError("unable to translate macro: undefined identifier `cairo_matrix_get_affine_DEPRECATED_BY_cairo_matrix_t`");
// /usr/include/cairo/cairo-deprecated.h:110:9
pub const cairo_set_target_surface = @compileError("unable to translate macro: undefined identifier `cairo_set_target_surface_DEPRECATED_BY_cairo_create`");
// /usr/include/cairo/cairo-deprecated.h:111:9
pub const cairo_set_target_image = @compileError("unable to translate macro: undefined identifier `cairo_set_target_image_DEPRECATED_BY_cairo_image_surface_create_for_data`");
// /usr/include/cairo/cairo-deprecated.h:112:9
pub const cairo_set_target_pdf = @compileError("unable to translate macro: undefined identifier `cairo_set_target_pdf_DEPRECATED_BY_cairo_pdf_surface_create`");
// /usr/include/cairo/cairo-deprecated.h:113:9
pub const cairo_set_target_png = @compileError("unable to translate macro: undefined identifier `cairo_set_target_png_DEPRECATED_BY_cairo_surface_write_to_png`");
// /usr/include/cairo/cairo-deprecated.h:114:9
pub const cairo_set_target_ps = @compileError("unable to translate macro: undefined identifier `cairo_set_target_ps_DEPRECATED_BY_cairo_ps_surface_create`");
// /usr/include/cairo/cairo-deprecated.h:115:9
pub const cairo_set_target_quartz = @compileError("unable to translate macro: undefined identifier `cairo_set_target_quartz_DEPRECATED_BY_cairo_quartz_surface_create`");
// /usr/include/cairo/cairo-deprecated.h:116:9
pub const cairo_set_target_win32 = @compileError("unable to translate macro: undefined identifier `cairo_set_target_win32_DEPRECATED_BY_cairo_win32_surface_create`");
// /usr/include/cairo/cairo-deprecated.h:117:9
pub const cairo_set_target_xcb = @compileError("unable to translate macro: undefined identifier `cairo_set_target_xcb_DEPRECATED_BY_cairo_xcb_surface_create`");
// /usr/include/cairo/cairo-deprecated.h:118:9
pub const cairo_set_target_drawable = @compileError("unable to translate macro: undefined identifier `cairo_set_target_drawable_DEPRECATED_BY_cairo_xlib_surface_create`");
// /usr/include/cairo/cairo-deprecated.h:119:9
pub const cairo_get_status_string = @compileError("unable to translate macro: undefined identifier `cairo_get_status_string_DEPRECATED_BY_cairo_status_AND_cairo_status_to_string`");
// /usr/include/cairo/cairo-deprecated.h:120:9
pub const cairo_status_string = @compileError("unable to translate macro: undefined identifier `cairo_status_string_DEPRECATED_BY_cairo_status_AND_cairo_status_to_string`");
// /usr/include/cairo/cairo-deprecated.h:121:9
pub const CAIRO_BEGIN_DECLS = "";
pub const CAIRO_END_DECLS = "";
pub const _cairo_export = @compileError("unable to translate macro: undefined identifier `__visibility__`");
// /usr/include/cairo/cairo.h:57:10
pub const _cairo_import = "";
pub const _cairo_api = "";
pub const cairo_public = @compileError("unable to translate C expr: unexpected token 'extern'");
// /usr/include/cairo/cairo.h:70:9
pub inline fn CAIRO_VERSION_ENCODE(major: anytype, minor: anytype, micro: anytype) @TypeOf(((major * @as(c_int, 10000)) + (minor * @as(c_int, 100))) + (micro * @as(c_int, 1))) {
    _ = &major;
    _ = &minor;
    _ = &micro;
    return ((major * @as(c_int, 10000)) + (minor * @as(c_int, 100))) + (micro * @as(c_int, 1));
}
pub const CAIRO_VERSION = CAIRO_VERSION_ENCODE(CAIRO_VERSION_MAJOR, CAIRO_VERSION_MINOR, CAIRO_VERSION_MICRO);
pub const CAIRO_VERSION_STRINGIZE_ = @compileError("unable to translate C expr: unexpected token ''");
// /usr/include/cairo/cairo.h:85:9
pub inline fn CAIRO_VERSION_STRINGIZE(major: anytype, minor: anytype, micro: anytype) @TypeOf(CAIRO_VERSION_STRINGIZE_(major, minor, micro)) {
    _ = &major;
    _ = &minor;
    _ = &micro;
    return CAIRO_VERSION_STRINGIZE_(major, minor, micro);
}
pub const CAIRO_VERSION_STRING = CAIRO_VERSION_STRINGIZE(CAIRO_VERSION_MAJOR, CAIRO_VERSION_MINOR, CAIRO_VERSION_MICRO);
pub const CAIRO_TAG_DEST = "cairo.dest";
pub const CAIRO_TAG_LINK = "Link";
pub const CAIRO_TAG_CONTENT = "cairo.content";
pub const CAIRO_TAG_CONTENT_REF = "cairo.content_ref";
pub const CAIRO_COLOR_PALETTE_DEFAULT = @as(c_int, 0);
pub const CAIRO_MIME_TYPE_JPEG = "image/jpeg";
pub const CAIRO_MIME_TYPE_PNG = "image/png";
pub const CAIRO_MIME_TYPE_JP2 = "image/jp2";
pub const CAIRO_MIME_TYPE_URI = "text/x-uri";
pub const CAIRO_MIME_TYPE_UNIQUE_ID = "application/x-cairo.uuid";
pub const CAIRO_MIME_TYPE_JBIG2 = "application/x-cairo.jbig2";
pub const CAIRO_MIME_TYPE_JBIG2_GLOBAL = "application/x-cairo.jbig2-global";
pub const CAIRO_MIME_TYPE_JBIG2_GLOBAL_ID = "application/x-cairo.jbig2-global-id";
pub const CAIRO_MIME_TYPE_CCITT_FAX = "image/g3fax";
pub const CAIRO_MIME_TYPE_CCITT_FAX_PARAMS = "application/x-cairo.ccitt.params";
pub const CAIRO_MIME_TYPE_EPS = "application/postscript";
pub const CAIRO_MIME_TYPE_EPS_PARAMS = "application/x-cairo.eps.params";
pub const XDG_SHELL_CLIENT_PROTOCOL_H = "";
pub const XDG_WM_BASE_INTERFACE = "";
pub const XDG_POSITIONER_INTERFACE = "";
pub const XDG_SURFACE_INTERFACE = "";
pub const XDG_TOPLEVEL_INTERFACE = "";
pub const XDG_POPUP_INTERFACE = "";
pub const XDG_WM_BASE_ERROR_ENUM = "";
pub const XDG_WM_BASE_DESTROY = @as(c_int, 0);
pub const XDG_WM_BASE_CREATE_POSITIONER = @as(c_int, 1);
pub const XDG_WM_BASE_GET_XDG_SURFACE = @as(c_int, 2);
pub const XDG_WM_BASE_PONG = @as(c_int, 3);
pub const XDG_WM_BASE_PING_SINCE_VERSION = @as(c_int, 1);
pub const XDG_WM_BASE_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const XDG_WM_BASE_CREATE_POSITIONER_SINCE_VERSION = @as(c_int, 1);
pub const XDG_WM_BASE_GET_XDG_SURFACE_SINCE_VERSION = @as(c_int, 1);
pub const XDG_WM_BASE_PONG_SINCE_VERSION = @as(c_int, 1);
pub const XDG_POSITIONER_ERROR_ENUM = "";
pub const XDG_POSITIONER_ANCHOR_ENUM = "";
pub const XDG_POSITIONER_GRAVITY_ENUM = "";
pub const XDG_POSITIONER_CONSTRAINT_ADJUSTMENT_ENUM = "";
pub const XDG_POSITIONER_DESTROY = @as(c_int, 0);
pub const XDG_POSITIONER_SET_SIZE = @as(c_int, 1);
pub const XDG_POSITIONER_SET_ANCHOR_RECT = @as(c_int, 2);
pub const XDG_POSITIONER_SET_ANCHOR = @as(c_int, 3);
pub const XDG_POSITIONER_SET_GRAVITY = @as(c_int, 4);
pub const XDG_POSITIONER_SET_CONSTRAINT_ADJUSTMENT = @as(c_int, 5);
pub const XDG_POSITIONER_SET_OFFSET = @as(c_int, 6);
pub const XDG_POSITIONER_SET_REACTIVE = @as(c_int, 7);
pub const XDG_POSITIONER_SET_PARENT_SIZE = @as(c_int, 8);
pub const XDG_POSITIONER_SET_PARENT_CONFIGURE = @as(c_int, 9);
pub const XDG_POSITIONER_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const XDG_POSITIONER_SET_SIZE_SINCE_VERSION = @as(c_int, 1);
pub const XDG_POSITIONER_SET_ANCHOR_RECT_SINCE_VERSION = @as(c_int, 1);
pub const XDG_POSITIONER_SET_ANCHOR_SINCE_VERSION = @as(c_int, 1);
pub const XDG_POSITIONER_SET_GRAVITY_SINCE_VERSION = @as(c_int, 1);
pub const XDG_POSITIONER_SET_CONSTRAINT_ADJUSTMENT_SINCE_VERSION = @as(c_int, 1);
pub const XDG_POSITIONER_SET_OFFSET_SINCE_VERSION = @as(c_int, 1);
pub const XDG_POSITIONER_SET_REACTIVE_SINCE_VERSION = @as(c_int, 3);
pub const XDG_POSITIONER_SET_PARENT_SIZE_SINCE_VERSION = @as(c_int, 3);
pub const XDG_POSITIONER_SET_PARENT_CONFIGURE_SINCE_VERSION = @as(c_int, 3);
pub const XDG_SURFACE_ERROR_ENUM = "";
pub const XDG_SURFACE_DESTROY = @as(c_int, 0);
pub const XDG_SURFACE_GET_TOPLEVEL = @as(c_int, 1);
pub const XDG_SURFACE_GET_POPUP = @as(c_int, 2);
pub const XDG_SURFACE_SET_WINDOW_GEOMETRY = @as(c_int, 3);
pub const XDG_SURFACE_ACK_CONFIGURE = @as(c_int, 4);
pub const XDG_SURFACE_CONFIGURE_SINCE_VERSION = @as(c_int, 1);
pub const XDG_SURFACE_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const XDG_SURFACE_GET_TOPLEVEL_SINCE_VERSION = @as(c_int, 1);
pub const XDG_SURFACE_GET_POPUP_SINCE_VERSION = @as(c_int, 1);
pub const XDG_SURFACE_SET_WINDOW_GEOMETRY_SINCE_VERSION = @as(c_int, 1);
pub const XDG_SURFACE_ACK_CONFIGURE_SINCE_VERSION = @as(c_int, 1);
pub const XDG_TOPLEVEL_ERROR_ENUM = "";
pub const XDG_TOPLEVEL_RESIZE_EDGE_ENUM = "";
pub const XDG_TOPLEVEL_STATE_ENUM = "";
pub const XDG_TOPLEVEL_STATE_TILED_LEFT_SINCE_VERSION = @as(c_int, 2);
pub const XDG_TOPLEVEL_STATE_TILED_RIGHT_SINCE_VERSION = @as(c_int, 2);
pub const XDG_TOPLEVEL_STATE_TILED_TOP_SINCE_VERSION = @as(c_int, 2);
pub const XDG_TOPLEVEL_STATE_TILED_BOTTOM_SINCE_VERSION = @as(c_int, 2);
pub const XDG_TOPLEVEL_STATE_SUSPENDED_SINCE_VERSION = @as(c_int, 6);
pub const XDG_TOPLEVEL_STATE_CONSTRAINED_LEFT_SINCE_VERSION = @as(c_int, 7);
pub const XDG_TOPLEVEL_STATE_CONSTRAINED_RIGHT_SINCE_VERSION = @as(c_int, 7);
pub const XDG_TOPLEVEL_STATE_CONSTRAINED_TOP_SINCE_VERSION = @as(c_int, 7);
pub const XDG_TOPLEVEL_STATE_CONSTRAINED_BOTTOM_SINCE_VERSION = @as(c_int, 7);
pub const XDG_TOPLEVEL_WM_CAPABILITIES_ENUM = "";
pub const XDG_TOPLEVEL_DESTROY = @as(c_int, 0);
pub const XDG_TOPLEVEL_SET_PARENT = @as(c_int, 1);
pub const XDG_TOPLEVEL_SET_TITLE = @as(c_int, 2);
pub const XDG_TOPLEVEL_SET_APP_ID = @as(c_int, 3);
pub const XDG_TOPLEVEL_SHOW_WINDOW_MENU = @as(c_int, 4);
pub const XDG_TOPLEVEL_MOVE = @as(c_int, 5);
pub const XDG_TOPLEVEL_RESIZE = @as(c_int, 6);
pub const XDG_TOPLEVEL_SET_MAX_SIZE = @as(c_int, 7);
pub const XDG_TOPLEVEL_SET_MIN_SIZE = @as(c_int, 8);
pub const XDG_TOPLEVEL_SET_MAXIMIZED = @as(c_int, 9);
pub const XDG_TOPLEVEL_UNSET_MAXIMIZED = @as(c_int, 10);
pub const XDG_TOPLEVEL_SET_FULLSCREEN = @as(c_int, 11);
pub const XDG_TOPLEVEL_UNSET_FULLSCREEN = @as(c_int, 12);
pub const XDG_TOPLEVEL_SET_MINIMIZED = @as(c_int, 13);
pub const XDG_TOPLEVEL_CONFIGURE_SINCE_VERSION = @as(c_int, 1);
pub const XDG_TOPLEVEL_CLOSE_SINCE_VERSION = @as(c_int, 1);
pub const XDG_TOPLEVEL_CONFIGURE_BOUNDS_SINCE_VERSION = @as(c_int, 4);
pub const XDG_TOPLEVEL_WM_CAPABILITIES_SINCE_VERSION = @as(c_int, 5);
pub const XDG_TOPLEVEL_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const XDG_TOPLEVEL_SET_PARENT_SINCE_VERSION = @as(c_int, 1);
pub const XDG_TOPLEVEL_SET_TITLE_SINCE_VERSION = @as(c_int, 1);
pub const XDG_TOPLEVEL_SET_APP_ID_SINCE_VERSION = @as(c_int, 1);
pub const XDG_TOPLEVEL_SHOW_WINDOW_MENU_SINCE_VERSION = @as(c_int, 1);
pub const XDG_TOPLEVEL_MOVE_SINCE_VERSION = @as(c_int, 1);
pub const XDG_TOPLEVEL_RESIZE_SINCE_VERSION = @as(c_int, 1);
pub const XDG_TOPLEVEL_SET_MAX_SIZE_SINCE_VERSION = @as(c_int, 1);
pub const XDG_TOPLEVEL_SET_MIN_SIZE_SINCE_VERSION = @as(c_int, 1);
pub const XDG_TOPLEVEL_SET_MAXIMIZED_SINCE_VERSION = @as(c_int, 1);
pub const XDG_TOPLEVEL_UNSET_MAXIMIZED_SINCE_VERSION = @as(c_int, 1);
pub const XDG_TOPLEVEL_SET_FULLSCREEN_SINCE_VERSION = @as(c_int, 1);
pub const XDG_TOPLEVEL_UNSET_FULLSCREEN_SINCE_VERSION = @as(c_int, 1);
pub const XDG_TOPLEVEL_SET_MINIMIZED_SINCE_VERSION = @as(c_int, 1);
pub const XDG_POPUP_ERROR_ENUM = "";
pub const XDG_POPUP_DESTROY = @as(c_int, 0);
pub const XDG_POPUP_GRAB = @as(c_int, 1);
pub const XDG_POPUP_REPOSITION = @as(c_int, 2);
pub const XDG_POPUP_CONFIGURE_SINCE_VERSION = @as(c_int, 1);
pub const XDG_POPUP_POPUP_DONE_SINCE_VERSION = @as(c_int, 1);
pub const XDG_POPUP_REPOSITIONED_SINCE_VERSION = @as(c_int, 3);
pub const XDG_POPUP_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const XDG_POPUP_GRAB_SINCE_VERSION = @as(c_int, 1);
pub const XDG_POPUP_REPOSITION_SINCE_VERSION = @as(c_int, 3);
pub const XDG_DECORATION_UNSTABLE_V1_CLIENT_PROTOCOL_H = "";
pub const ZXDG_DECORATION_MANAGER_V1_INTERFACE = "";
pub const ZXDG_TOPLEVEL_DECORATION_V1_INTERFACE = "";
pub const ZXDG_DECORATION_MANAGER_V1_DESTROY = @as(c_int, 0);
pub const ZXDG_DECORATION_MANAGER_V1_GET_TOPLEVEL_DECORATION = @as(c_int, 1);
pub const ZXDG_DECORATION_MANAGER_V1_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const ZXDG_DECORATION_MANAGER_V1_GET_TOPLEVEL_DECORATION_SINCE_VERSION = @as(c_int, 1);
pub const ZXDG_TOPLEVEL_DECORATION_V1_ERROR_ENUM = "";
pub const ZXDG_TOPLEVEL_DECORATION_V1_MODE_ENUM = "";
pub const ZXDG_TOPLEVEL_DECORATION_V1_DESTROY = @as(c_int, 0);
pub const ZXDG_TOPLEVEL_DECORATION_V1_SET_MODE = @as(c_int, 1);
pub const ZXDG_TOPLEVEL_DECORATION_V1_UNSET_MODE = @as(c_int, 2);
pub const ZXDG_TOPLEVEL_DECORATION_V1_CONFIGURE_SINCE_VERSION = @as(c_int, 1);
pub const ZXDG_TOPLEVEL_DECORATION_V1_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const ZXDG_TOPLEVEL_DECORATION_V1_SET_MODE_SINCE_VERSION = @as(c_int, 1);
pub const ZXDG_TOPLEVEL_DECORATION_V1_UNSET_MODE_SINCE_VERSION = @as(c_int, 1);
pub const FRACTIONAL_SCALE_V1_CLIENT_PROTOCOL_H = "";
pub const WP_FRACTIONAL_SCALE_MANAGER_V1_INTERFACE = "";
pub const WP_FRACTIONAL_SCALE_V1_INTERFACE = "";
pub const WP_FRACTIONAL_SCALE_MANAGER_V1_ERROR_ENUM = "";
pub const WP_FRACTIONAL_SCALE_MANAGER_V1_DESTROY = @as(c_int, 0);
pub const WP_FRACTIONAL_SCALE_MANAGER_V1_GET_FRACTIONAL_SCALE = @as(c_int, 1);
pub const WP_FRACTIONAL_SCALE_MANAGER_V1_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const WP_FRACTIONAL_SCALE_MANAGER_V1_GET_FRACTIONAL_SCALE_SINCE_VERSION = @as(c_int, 1);
pub const WP_FRACTIONAL_SCALE_V1_DESTROY = @as(c_int, 0);
pub const WP_FRACTIONAL_SCALE_V1_PREFERRED_SCALE_SINCE_VERSION = @as(c_int, 1);
pub const WP_FRACTIONAL_SCALE_V1_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const VIEWPORTER_CLIENT_PROTOCOL_H = "";
pub const WP_VIEWPORTER_INTERFACE = "";
pub const WP_VIEWPORT_INTERFACE = "";
pub const WP_VIEWPORTER_ERROR_ENUM = "";
pub const WP_VIEWPORTER_DESTROY = @as(c_int, 0);
pub const WP_VIEWPORTER_GET_VIEWPORT = @as(c_int, 1);
pub const WP_VIEWPORTER_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const WP_VIEWPORTER_GET_VIEWPORT_SINCE_VERSION = @as(c_int, 1);
pub const WP_VIEWPORT_ERROR_ENUM = "";
pub const WP_VIEWPORT_DESTROY = @as(c_int, 0);
pub const WP_VIEWPORT_SET_SOURCE = @as(c_int, 1);
pub const WP_VIEWPORT_SET_DESTINATION = @as(c_int, 2);
pub const WP_VIEWPORT_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const WP_VIEWPORT_SET_SOURCE_SINCE_VERSION = @as(c_int, 1);
pub const WP_VIEWPORT_SET_DESTINATION_SINCE_VERSION = @as(c_int, 1);
pub const EXT_BACKGROUND_EFFECT_V1_CLIENT_PROTOCOL_H = "";
pub const EXT_BACKGROUND_EFFECT_MANAGER_V1_INTERFACE = "";
pub const EXT_BACKGROUND_EFFECT_SURFACE_V1_INTERFACE = "";
pub const EXT_BACKGROUND_EFFECT_MANAGER_V1_ERROR_ENUM = "";
pub const EXT_BACKGROUND_EFFECT_MANAGER_V1_CAPABILITY_ENUM = "";
pub const EXT_BACKGROUND_EFFECT_MANAGER_V1_DESTROY = @as(c_int, 0);
pub const EXT_BACKGROUND_EFFECT_MANAGER_V1_GET_BACKGROUND_EFFECT = @as(c_int, 1);
pub const EXT_BACKGROUND_EFFECT_MANAGER_V1_CAPABILITIES_SINCE_VERSION = @as(c_int, 1);
pub const EXT_BACKGROUND_EFFECT_MANAGER_V1_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const EXT_BACKGROUND_EFFECT_MANAGER_V1_GET_BACKGROUND_EFFECT_SINCE_VERSION = @as(c_int, 1);
pub const EXT_BACKGROUND_EFFECT_SURFACE_V1_ERROR_ENUM = "";
pub const EXT_BACKGROUND_EFFECT_SURFACE_V1_DESTROY = @as(c_int, 0);
pub const EXT_BACKGROUND_EFFECT_SURFACE_V1_SET_BLUR_REGION = @as(c_int, 1);
pub const EXT_BACKGROUND_EFFECT_SURFACE_V1_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const EXT_BACKGROUND_EFFECT_SURFACE_V1_SET_BLUR_REGION_SINCE_VERSION = @as(c_int, 1);
pub const TESSEL_BLUR_V1_CLIENT_PROTOCOL_H = "";
pub const TESSEL_BLUR_MANAGER_V1_INTERFACE = "";
pub const TESSEL_BLUR_SURFACE_V1_INTERFACE = "";
pub const TESSEL_BLUR_MANAGER_V1_ERROR_ENUM = "";
pub const TESSEL_BLUR_MANAGER_V1_DESTROY = @as(c_int, 0);
pub const TESSEL_BLUR_MANAGER_V1_GET_SURFACE = @as(c_int, 1);
pub const TESSEL_BLUR_MANAGER_V1_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const TESSEL_BLUR_MANAGER_V1_GET_SURFACE_SINCE_VERSION = @as(c_int, 1);
pub const TESSEL_BLUR_SURFACE_V1_ERROR_ENUM = "";
pub const TESSEL_BLUR_SURFACE_V1_DESTROY = @as(c_int, 0);
pub const TESSEL_BLUR_SURFACE_V1_SET_RADIUS = @as(c_int, 1);
pub const TESSEL_BLUR_SURFACE_V1_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const TESSEL_BLUR_SURFACE_V1_SET_RADIUS_SINCE_VERSION = @as(c_int, 1);
pub const TEXT_INPUT_UNSTABLE_V3_CLIENT_PROTOCOL_H = "";
pub const ZWP_TEXT_INPUT_V3_INTERFACE = "";
pub const ZWP_TEXT_INPUT_MANAGER_V3_INTERFACE = "";
pub const ZWP_TEXT_INPUT_V3_CHANGE_CAUSE_ENUM = "";
pub const ZWP_TEXT_INPUT_V3_CONTENT_HINT_ENUM = "";
pub const ZWP_TEXT_INPUT_V3_CONTENT_HINT_ON_SCREEN_INPUT_PROVIDED_SINCE_VERSION = @as(c_int, 2);
pub const ZWP_TEXT_INPUT_V3_CONTENT_HINT_NO_EMOJI_SINCE_VERSION = @as(c_int, 2);
pub const ZWP_TEXT_INPUT_V3_CONTENT_HINT_PREEDIT_SHOWN_SINCE_VERSION = @as(c_int, 2);
pub const ZWP_TEXT_INPUT_V3_CONTENT_PURPOSE_ENUM = "";
pub const ZWP_TEXT_INPUT_V3_ERROR_ENUM = "";
pub const ZWP_TEXT_INPUT_V3_ACTION_ENUM = "";
pub const ZWP_TEXT_INPUT_V3_PREEDIT_HINT_ENUM = "";
pub const ZWP_TEXT_INPUT_V3_DESTROY = @as(c_int, 0);
pub const ZWP_TEXT_INPUT_V3_ENABLE = @as(c_int, 1);
pub const ZWP_TEXT_INPUT_V3_DISABLE = @as(c_int, 2);
pub const ZWP_TEXT_INPUT_V3_SET_SURROUNDING_TEXT = @as(c_int, 3);
pub const ZWP_TEXT_INPUT_V3_SET_TEXT_CHANGE_CAUSE = @as(c_int, 4);
pub const ZWP_TEXT_INPUT_V3_SET_CONTENT_TYPE = @as(c_int, 5);
pub const ZWP_TEXT_INPUT_V3_SET_CURSOR_RECTANGLE = @as(c_int, 6);
pub const ZWP_TEXT_INPUT_V3_COMMIT = @as(c_int, 7);
pub const ZWP_TEXT_INPUT_V3_SET_AVAILABLE_ACTIONS = @as(c_int, 8);
pub const ZWP_TEXT_INPUT_V3_SHOW_INPUT_PANEL = @as(c_int, 9);
pub const ZWP_TEXT_INPUT_V3_HIDE_INPUT_PANEL = @as(c_int, 10);
pub const ZWP_TEXT_INPUT_V3_ENTER_SINCE_VERSION = @as(c_int, 1);
pub const ZWP_TEXT_INPUT_V3_LEAVE_SINCE_VERSION = @as(c_int, 1);
pub const ZWP_TEXT_INPUT_V3_PREEDIT_STRING_SINCE_VERSION = @as(c_int, 1);
pub const ZWP_TEXT_INPUT_V3_COMMIT_STRING_SINCE_VERSION = @as(c_int, 1);
pub const ZWP_TEXT_INPUT_V3_DELETE_SURROUNDING_TEXT_SINCE_VERSION = @as(c_int, 1);
pub const ZWP_TEXT_INPUT_V3_DONE_SINCE_VERSION = @as(c_int, 1);
pub const ZWP_TEXT_INPUT_V3_ACTION_SINCE_VERSION = @as(c_int, 2);
pub const ZWP_TEXT_INPUT_V3_LANGUAGE_SINCE_VERSION = @as(c_int, 2);
pub const ZWP_TEXT_INPUT_V3_PREEDIT_HINT_SINCE_VERSION = @as(c_int, 2);
pub const ZWP_TEXT_INPUT_V3_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const ZWP_TEXT_INPUT_V3_ENABLE_SINCE_VERSION = @as(c_int, 1);
pub const ZWP_TEXT_INPUT_V3_DISABLE_SINCE_VERSION = @as(c_int, 1);
pub const ZWP_TEXT_INPUT_V3_SET_SURROUNDING_TEXT_SINCE_VERSION = @as(c_int, 1);
pub const ZWP_TEXT_INPUT_V3_SET_TEXT_CHANGE_CAUSE_SINCE_VERSION = @as(c_int, 1);
pub const ZWP_TEXT_INPUT_V3_SET_CONTENT_TYPE_SINCE_VERSION = @as(c_int, 1);
pub const ZWP_TEXT_INPUT_V3_SET_CURSOR_RECTANGLE_SINCE_VERSION = @as(c_int, 1);
pub const ZWP_TEXT_INPUT_V3_COMMIT_SINCE_VERSION = @as(c_int, 1);
pub const ZWP_TEXT_INPUT_V3_SET_AVAILABLE_ACTIONS_SINCE_VERSION = @as(c_int, 2);
pub const ZWP_TEXT_INPUT_V3_SHOW_INPUT_PANEL_SINCE_VERSION = @as(c_int, 2);
pub const ZWP_TEXT_INPUT_V3_HIDE_INPUT_PANEL_SINCE_VERSION = @as(c_int, 2);
pub const ZWP_TEXT_INPUT_MANAGER_V3_DESTROY = @as(c_int, 0);
pub const ZWP_TEXT_INPUT_MANAGER_V3_GET_TEXT_INPUT = @as(c_int, 1);
pub const ZWP_TEXT_INPUT_MANAGER_V3_DESTROY_SINCE_VERSION = @as(c_int, 1);
pub const ZWP_TEXT_INPUT_MANAGER_V3_GET_TEXT_INPUT_SINCE_VERSION = @as(c_int, 1);
pub const _SYS_MMAN_H = @as(c_int, 1);
pub const __mode_t_defined = "";
pub const MAP_32BIT = @as(c_int, 0x40);
pub const MAP_ABOVE4G = @as(c_int, 0x80);
pub const SHADOW_STACK_SET_TOKEN = @as(c_int, 0x1);
pub const MAP_GROWSDOWN = @as(c_int, 0x00100);
pub const MAP_DENYWRITE = @as(c_int, 0x00800);
pub const MAP_EXECUTABLE = @as(c_int, 0x01000);
pub const MAP_LOCKED = @as(c_int, 0x02000);
pub const MAP_NORESERVE = @as(c_int, 0x04000);
pub const MAP_POPULATE = __helpers.promoteIntLiteral(c_int, 0x08000, .hex);
pub const MAP_NONBLOCK = __helpers.promoteIntLiteral(c_int, 0x10000, .hex);
pub const MAP_STACK = __helpers.promoteIntLiteral(c_int, 0x20000, .hex);
pub const MAP_HUGETLB = __helpers.promoteIntLiteral(c_int, 0x40000, .hex);
pub const MAP_SYNC = __helpers.promoteIntLiteral(c_int, 0x80000, .hex);
pub const MAP_FIXED_NOREPLACE = __helpers.promoteIntLiteral(c_int, 0x100000, .hex);
pub const PROT_READ = @as(c_int, 0x1);
pub const PROT_WRITE = @as(c_int, 0x2);
pub const PROT_EXEC = @as(c_int, 0x4);
pub const PROT_NONE = @as(c_int, 0x0);
pub const PROT_GROWSDOWN = __helpers.promoteIntLiteral(c_int, 0x01000000, .hex);
pub const PROT_GROWSUP = __helpers.promoteIntLiteral(c_int, 0x02000000, .hex);
pub const MAP_SHARED = @as(c_int, 0x01);
pub const MAP_PRIVATE = @as(c_int, 0x02);
pub const MAP_SHARED_VALIDATE = @as(c_int, 0x03);
pub const MAP_DROPPABLE = @as(c_int, 0x08);
pub const MAP_TYPE = @as(c_int, 0x0f);
pub const MAP_FIXED = @as(c_int, 0x10);
pub const MAP_FILE = @as(c_int, 0);
pub const MAP_ANONYMOUS = @as(c_int, 0x20);
pub const MAP_ANON = MAP_ANONYMOUS;
pub const MAP_HUGE_SHIFT = @as(c_int, 26);
pub const MAP_HUGE_MASK = @as(c_int, 0x3f);
pub const MAP_HUGE_16KB = @as(c_int, 14) << MAP_HUGE_SHIFT;
pub const MAP_HUGE_64KB = @as(c_int, 16) << MAP_HUGE_SHIFT;
pub const MAP_HUGE_512KB = @as(c_int, 19) << MAP_HUGE_SHIFT;
pub const MAP_HUGE_1MB = @as(c_int, 20) << MAP_HUGE_SHIFT;
pub const MAP_HUGE_2MB = @as(c_int, 21) << MAP_HUGE_SHIFT;
pub const MAP_HUGE_8MB = @as(c_int, 23) << MAP_HUGE_SHIFT;
pub const MAP_HUGE_16MB = @as(c_int, 24) << MAP_HUGE_SHIFT;
pub const MAP_HUGE_32MB = @as(c_int, 25) << MAP_HUGE_SHIFT;
pub const MAP_HUGE_256MB = @as(c_int, 28) << MAP_HUGE_SHIFT;
pub const MAP_HUGE_512MB = @as(c_int, 29) << MAP_HUGE_SHIFT;
pub const MAP_HUGE_1GB = @as(c_int, 30) << MAP_HUGE_SHIFT;
pub const MAP_HUGE_2GB = @as(c_int, 31) << MAP_HUGE_SHIFT;
pub const MAP_HUGE_16GB = @as(c_uint, 34) << MAP_HUGE_SHIFT;
pub const MS_ASYNC = @as(c_int, 1);
pub const MS_SYNC = @as(c_int, 4);
pub const MS_INVALIDATE = @as(c_int, 2);
pub const MADV_NORMAL = @as(c_int, 0);
pub const MADV_RANDOM = @as(c_int, 1);
pub const MADV_SEQUENTIAL = @as(c_int, 2);
pub const MADV_WILLNEED = @as(c_int, 3);
pub const MADV_DONTNEED = @as(c_int, 4);
pub const MADV_FREE = @as(c_int, 8);
pub const MADV_REMOVE = @as(c_int, 9);
pub const MADV_DONTFORK = @as(c_int, 10);
pub const MADV_DOFORK = @as(c_int, 11);
pub const MADV_MERGEABLE = @as(c_int, 12);
pub const MADV_UNMERGEABLE = @as(c_int, 13);
pub const MADV_HUGEPAGE = @as(c_int, 14);
pub const MADV_NOHUGEPAGE = @as(c_int, 15);
pub const MADV_DONTDUMP = @as(c_int, 16);
pub const MADV_DODUMP = @as(c_int, 17);
pub const MADV_WIPEONFORK = @as(c_int, 18);
pub const MADV_KEEPONFORK = @as(c_int, 19);
pub const MADV_COLD = @as(c_int, 20);
pub const MADV_PAGEOUT = @as(c_int, 21);
pub const MADV_POPULATE_READ = @as(c_int, 22);
pub const MADV_POPULATE_WRITE = @as(c_int, 23);
pub const MADV_DONTNEED_LOCKED = @as(c_int, 24);
pub const MADV_COLLAPSE = @as(c_int, 25);
pub const MADV_HWPOISON = @as(c_int, 100);
pub const MADV_GUARD_INSTALL = @as(c_int, 102);
pub const MADV_GUARD_REMOVE = @as(c_int, 103);
pub const POSIX_MADV_NORMAL = @as(c_int, 0);
pub const POSIX_MADV_RANDOM = @as(c_int, 1);
pub const POSIX_MADV_SEQUENTIAL = @as(c_int, 2);
pub const POSIX_MADV_WILLNEED = @as(c_int, 3);
pub const POSIX_MADV_DONTNEED = @as(c_int, 4);
pub const MCL_CURRENT = @as(c_int, 1);
pub const MCL_FUTURE = @as(c_int, 2);
pub const MCL_ONFAULT = @as(c_int, 4);
pub const MREMAP_MAYMOVE = @as(c_int, 1);
pub const MREMAP_FIXED = @as(c_int, 2);
pub const MREMAP_DONTUNMAP = @as(c_int, 4);
pub const MFD_CLOEXEC = @as(c_uint, 1);
pub const MFD_ALLOW_SEALING = @as(c_uint, 2);
pub const MFD_HUGETLB = @as(c_uint, 4);
pub const MFD_NOEXEC_SEAL = @as(c_uint, 8);
pub const MFD_EXEC = @as(c_uint, 0x10);
pub const MLOCK_ONFAULT = @as(c_uint, 1);
pub const PKEY_UNRESTRICTED = @as(c_int, 0x0);
pub const PKEY_DISABLE_ACCESS = @as(c_int, 0x1);
pub const PKEY_DISABLE_WRITE = @as(c_int, 0x2);
pub const MAP_FAILED = __helpers.cast(?*anyopaque, -@as(c_int, 1));
pub const _UNISTD_H = @as(c_int, 1);
pub const _POSIX_VERSION = @as(c_long, 200809);
pub const __POSIX2_THIS_VERSION = @as(c_long, 200809);
pub const _POSIX2_VERSION = __POSIX2_THIS_VERSION;
pub const _POSIX2_C_VERSION = __POSIX2_THIS_VERSION;
pub const _POSIX2_C_BIND = __POSIX2_THIS_VERSION;
pub const _POSIX2_C_DEV = __POSIX2_THIS_VERSION;
pub const _POSIX2_SW_DEV = __POSIX2_THIS_VERSION;
pub const _POSIX2_LOCALEDEF = __POSIX2_THIS_VERSION;
pub const _XOPEN_VERSION = @as(c_int, 700);
pub const _XOPEN_XCU_VERSION = @as(c_int, 4);
pub const _XOPEN_XPG2 = @as(c_int, 1);
pub const _XOPEN_XPG3 = @as(c_int, 1);
pub const _XOPEN_XPG4 = @as(c_int, 1);
pub const _XOPEN_UNIX = @as(c_int, 1);
pub const _XOPEN_ENH_I18N = @as(c_int, 1);
pub const _XOPEN_LEGACY = @as(c_int, 1);
pub const _BITS_POSIX_OPT_H = @as(c_int, 1);
pub const _POSIX_JOB_CONTROL = @as(c_int, 1);
pub const _POSIX_SAVED_IDS = @as(c_int, 1);
pub const _POSIX_PRIORITY_SCHEDULING = @as(c_long, 200809);
pub const _POSIX_SYNCHRONIZED_IO = @as(c_long, 200809);
pub const _POSIX_FSYNC = @as(c_long, 200809);
pub const _POSIX_MAPPED_FILES = @as(c_long, 200809);
pub const _POSIX_MEMLOCK = @as(c_long, 200809);
pub const _POSIX_MEMLOCK_RANGE = @as(c_long, 200809);
pub const _POSIX_MEMORY_PROTECTION = @as(c_long, 200809);
pub const _POSIX_CHOWN_RESTRICTED = @as(c_int, 0);
pub const _POSIX_VDISABLE = @as(c_int, 0);
pub const _POSIX_NO_TRUNC = @as(c_int, 1);
pub const _XOPEN_REALTIME = @as(c_int, 1);
pub const _XOPEN_REALTIME_THREADS = @as(c_int, 1);
pub const _XOPEN_SHM = @as(c_int, 1);
pub const _POSIX_THREADS = @as(c_long, 200809);
pub const _POSIX_REENTRANT_FUNCTIONS = @as(c_int, 1);
pub const _POSIX_THREAD_SAFE_FUNCTIONS = @as(c_long, 200809);
pub const _POSIX_THREAD_PRIORITY_SCHEDULING = @as(c_long, 200809);
pub const _POSIX_THREAD_ATTR_STACKSIZE = @as(c_long, 200809);
pub const _POSIX_THREAD_ATTR_STACKADDR = @as(c_long, 200809);
pub const _POSIX_THREAD_PRIO_INHERIT = @as(c_long, 200809);
pub const _POSIX_THREAD_PRIO_PROTECT = @as(c_long, 200809);
pub const _POSIX_THREAD_ROBUST_PRIO_INHERIT = @as(c_long, 200809);
pub const _POSIX_THREAD_ROBUST_PRIO_PROTECT = -@as(c_int, 1);
pub const _POSIX_SEMAPHORES = @as(c_long, 200809);
pub const _POSIX_REALTIME_SIGNALS = @as(c_long, 200809);
pub const _POSIX_ASYNCHRONOUS_IO = @as(c_long, 200809);
pub const _POSIX_ASYNC_IO = @as(c_int, 1);
pub const _LFS_ASYNCHRONOUS_IO = @as(c_int, 1);
pub const _POSIX_PRIORITIZED_IO = @as(c_long, 200809);
pub const _LFS64_ASYNCHRONOUS_IO = @as(c_int, 1);
pub const _LFS_LARGEFILE = @as(c_int, 1);
pub const _LFS64_LARGEFILE = @as(c_int, 1);
pub const _LFS64_STDIO = @as(c_int, 1);
pub const _POSIX_SHARED_MEMORY_OBJECTS = @as(c_long, 200809);
pub const _POSIX_CPUTIME = @as(c_int, 0);
pub const _POSIX_THREAD_CPUTIME = @as(c_int, 0);
pub const _POSIX_REGEXP = @as(c_int, 1);
pub const _POSIX_READER_WRITER_LOCKS = @as(c_long, 200809);
pub const _POSIX_SHELL = @as(c_int, 1);
pub const _POSIX_TIMEOUTS = @as(c_long, 200809);
pub const _POSIX_SPIN_LOCKS = @as(c_long, 200809);
pub const _POSIX_SPAWN = @as(c_long, 200809);
pub const _POSIX_TIMERS = @as(c_long, 200809);
pub const _POSIX_BARRIERS = @as(c_long, 200809);
pub const _POSIX_MESSAGE_PASSING = @as(c_long, 200809);
pub const _POSIX_THREAD_PROCESS_SHARED = @as(c_long, 200809);
pub const _POSIX_MONOTONIC_CLOCK = @as(c_int, 0);
pub const _POSIX_CLOCK_SELECTION = @as(c_long, 200809);
pub const _POSIX_ADVISORY_INFO = @as(c_long, 200809);
pub const _POSIX_IPV6 = @as(c_long, 200809);
pub const _POSIX_RAW_SOCKETS = @as(c_long, 200809);
pub const _POSIX2_CHAR_TERM = @as(c_long, 200809);
pub const _POSIX_SPORADIC_SERVER = -@as(c_int, 1);
pub const _POSIX_THREAD_SPORADIC_SERVER = -@as(c_int, 1);
pub const _POSIX_TRACE = -@as(c_int, 1);
pub const _POSIX_TRACE_EVENT_FILTER = -@as(c_int, 1);
pub const _POSIX_TRACE_INHERIT = -@as(c_int, 1);
pub const _POSIX_TRACE_LOG = -@as(c_int, 1);
pub const _POSIX_TYPED_MEMORY_OBJECTS = -@as(c_int, 1);
pub const _POSIX_V7_LPBIG_OFFBIG = -@as(c_int, 1);
pub const _POSIX_V6_LPBIG_OFFBIG = -@as(c_int, 1);
pub const _XBS5_LPBIG_OFFBIG = -@as(c_int, 1);
pub const _POSIX_V7_LP64_OFF64 = @as(c_int, 1);
pub const _POSIX_V6_LP64_OFF64 = @as(c_int, 1);
pub const _XBS5_LP64_OFF64 = @as(c_int, 1);
pub const __ILP32_OFF32_CFLAGS = "-m32";
pub const __ILP32_OFF32_LDFLAGS = "-m32";
pub const __ILP32_OFFBIG_CFLAGS = "-m32 -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64";
pub const __ILP32_OFFBIG_LDFLAGS = "-m32";
pub const __LP64_OFF64_CFLAGS = "-m64";
pub const __LP64_OFF64_LDFLAGS = "-m64";
pub const STDIN_FILENO = @as(c_int, 0);
pub const STDOUT_FILENO = @as(c_int, 1);
pub const STDERR_FILENO = @as(c_int, 2);
pub const __gid_t_defined = "";
pub const __uid_t_defined = "";
pub const __useconds_t_defined = "";
pub const __pid_t_defined = "";
pub const __socklen_t_defined = "";
pub const R_OK = @as(c_int, 4);
pub const W_OK = @as(c_int, 2);
pub const X_OK = @as(c_int, 1);
pub const F_OK = @as(c_int, 0);
pub const L_SET = SEEK_SET;
pub const L_INCR = SEEK_CUR;
pub const L_XTND = SEEK_END;
pub const _SC_PAGE_SIZE = _SC_PAGESIZE;
pub const _CS_POSIX_V6_WIDTH_RESTRICTED_ENVS = _CS_V6_WIDTH_RESTRICTED_ENVS;
pub const _CS_POSIX_V5_WIDTH_RESTRICTED_ENVS = _CS_V5_WIDTH_RESTRICTED_ENVS;
pub const _CS_POSIX_V7_WIDTH_RESTRICTED_ENVS = _CS_V7_WIDTH_RESTRICTED_ENVS;
pub const _GETOPT_POSIX_H = @as(c_int, 1);
pub const _GETOPT_CORE_H = @as(c_int, 1);
pub const F_ULOCK = @as(c_int, 0);
pub const F_LOCK = @as(c_int, 1);
pub const F_TLOCK = @as(c_int, 2);
pub const F_TEST = @as(c_int, 3);
pub const TEMP_FAILURE_RETRY = @compileError("unable to translate macro: undefined identifier `__result`");
// /usr/include/unistd.h:1134:10
pub const _LINUX_CLOSE_RANGE_H = "";
pub const CLOSE_RANGE_UNSHARE = @as(c_uint, 1) << @as(c_int, 1);
pub const CLOSE_RANGE_CLOEXEC = @as(c_uint, 1) << @as(c_int, 2);
pub const _FCNTL_H = @as(c_int, 1);
pub const __O_LARGEFILE = @as(c_int, 0);
pub const F_GETLK64 = @as(c_int, 5);
pub const F_SETLK64 = @as(c_int, 6);
pub const F_SETLKW64 = @as(c_int, 7);
pub const __iovec_defined = @as(c_int, 1);
pub const O_ACCMODE = @as(c_int, 0o003);
pub const O_RDONLY = @as(c_int, 0o0);
pub const O_WRONLY = @as(c_int, 0o1);
pub const O_RDWR = @as(c_int, 0o2);
pub const O_CREAT = @as(c_int, 0o100);
pub const O_EXCL = @as(c_int, 0o200);
pub const O_NOCTTY = @as(c_int, 0o400);
pub const O_TRUNC = @as(c_int, 0o1000);
pub const O_APPEND = @as(c_int, 0o2000);
pub const O_NONBLOCK = @as(c_int, 0o4000);
pub const O_NDELAY = O_NONBLOCK;
pub const O_SYNC = __helpers.promoteIntLiteral(c_int, 0o4010000, .octal);
pub const O_FSYNC = O_SYNC;
pub const O_ASYNC = @as(c_int, 0o20000);
pub const __O_DIRECTORY = __helpers.promoteIntLiteral(c_int, 0o200000, .octal);
pub const __O_NOFOLLOW = __helpers.promoteIntLiteral(c_int, 0o400000, .octal);
pub const __O_CLOEXEC = __helpers.promoteIntLiteral(c_int, 0o2000000, .octal);
pub const __O_DIRECT = @as(c_int, 0o40000);
pub const __O_NOATIME = __helpers.promoteIntLiteral(c_int, 0o1000000, .octal);
pub const __O_PATH = __helpers.promoteIntLiteral(c_int, 0o10000000, .octal);
pub const __O_DSYNC = @as(c_int, 0o10000);
pub const __O_TMPFILE = __helpers.promoteIntLiteral(c_int, 0o20000000, .octal) | __O_DIRECTORY;
pub const F_GETLK = F_GETLK64;
pub const F_SETLK = F_SETLK64;
pub const F_SETLKW = F_SETLKW64;
pub const F_OFD_GETLK = @as(c_int, 36);
pub const F_OFD_SETLK = @as(c_int, 37);
pub const F_OFD_SETLKW = @as(c_int, 38);
pub const O_LARGEFILE = __O_LARGEFILE;
pub const O_DIRECTORY = __O_DIRECTORY;
pub const O_NOFOLLOW = __O_NOFOLLOW;
pub const O_CLOEXEC = __O_CLOEXEC;
pub const O_DIRECT = __O_DIRECT;
pub const O_NOATIME = __O_NOATIME;
pub const O_PATH = __O_PATH;
pub const O_TMPFILE = __O_TMPFILE;
pub const O_DSYNC = __O_DSYNC;
pub const O_RSYNC = O_SYNC;
pub const F_DUPFD = @as(c_int, 0);
pub const F_GETFD = @as(c_int, 1);
pub const F_SETFD = @as(c_int, 2);
pub const F_GETFL = @as(c_int, 3);
pub const F_SETFL = @as(c_int, 4);
pub const __F_SETOWN = @as(c_int, 8);
pub const __F_GETOWN = @as(c_int, 9);
pub const F_SETOWN = __F_SETOWN;
pub const F_GETOWN = __F_GETOWN;
pub const __F_SETSIG = @as(c_int, 10);
pub const __F_GETSIG = @as(c_int, 11);
pub const __F_SETOWN_EX = @as(c_int, 15);
pub const __F_GETOWN_EX = @as(c_int, 16);
pub const F_SETSIG = __F_SETSIG;
pub const F_GETSIG = __F_GETSIG;
pub const F_SETOWN_EX = __F_SETOWN_EX;
pub const F_GETOWN_EX = __F_GETOWN_EX;
pub const F_SETLEASE = @as(c_int, 1024);
pub const F_GETLEASE = @as(c_int, 1025);
pub const F_NOTIFY = @as(c_int, 1026);
pub const F_DUPFD_QUERY = @as(c_int, 1027);
pub const F_CREATED_QUERY = @as(c_int, 1028);
pub const F_SETPIPE_SZ = @as(c_int, 1031);
pub const F_GETPIPE_SZ = @as(c_int, 1032);
pub const F_ADD_SEALS = @as(c_int, 1033);
pub const F_GET_SEALS = @as(c_int, 1034);
pub const F_GET_RW_HINT = @as(c_int, 1035);
pub const F_SET_RW_HINT = @as(c_int, 1036);
pub const F_GET_FILE_RW_HINT = @as(c_int, 1037);
pub const F_SET_FILE_RW_HINT = @as(c_int, 1038);
pub const F_GETDELEG = @as(c_int, 1039);
pub const F_SETDELEG = @as(c_int, 1040);
pub const F_DUPFD_CLOEXEC = @as(c_int, 1030);
pub const FD_CLOEXEC = @as(c_int, 1);
pub const FD_PIDFS_ROOT = -@as(c_int, 10002);
pub const FD_NSFS_ROOT = -@as(c_int, 10003);
pub const F_RDLCK = @as(c_int, 0);
pub const F_WRLCK = @as(c_int, 1);
pub const F_UNLCK = @as(c_int, 2);
pub const F_EXLCK = @as(c_int, 4);
pub const F_SHLCK = @as(c_int, 8);
pub const LOCK_SH = @as(c_int, 1);
pub const LOCK_EX = @as(c_int, 2);
pub const LOCK_NB = @as(c_int, 4);
pub const LOCK_UN = @as(c_int, 8);
pub const LOCK_MAND = @as(c_int, 32);
pub const LOCK_READ = @as(c_int, 64);
pub const LOCK_WRITE = @as(c_int, 128);
pub const LOCK_RW = @as(c_int, 192);
pub const DN_ACCESS = @as(c_int, 0x00000001);
pub const DN_MODIFY = @as(c_int, 0x00000002);
pub const DN_CREATE = @as(c_int, 0x00000004);
pub const DN_DELETE = @as(c_int, 0x00000008);
pub const DN_RENAME = @as(c_int, 0x00000010);
pub const DN_ATTRIB = @as(c_int, 0x00000020);
pub const DN_MULTISHOT = __helpers.promoteIntLiteral(c_int, 0x80000000, .hex);
pub const F_SEAL_SEAL = @as(c_int, 0x0001);
pub const F_SEAL_SHRINK = @as(c_int, 0x0002);
pub const F_SEAL_GROW = @as(c_int, 0x0004);
pub const F_SEAL_WRITE = @as(c_int, 0x0008);
pub const F_SEAL_FUTURE_WRITE = @as(c_int, 0x0010);
pub const F_SEAL_EXEC = @as(c_int, 0x0020);
pub const RWH_WRITE_LIFE_NOT_SET = @as(c_int, 0);
pub const RWF_WRITE_LIFE_NOT_SET = RWH_WRITE_LIFE_NOT_SET;
pub const RWH_WRITE_LIFE_NONE = @as(c_int, 1);
pub const RWH_WRITE_LIFE_SHORT = @as(c_int, 2);
pub const RWH_WRITE_LIFE_MEDIUM = @as(c_int, 3);
pub const RWH_WRITE_LIFE_LONG = @as(c_int, 4);
pub const RWH_WRITE_LIFE_EXTREME = @as(c_int, 5);
pub const FAPPEND = O_APPEND;
pub const FFSYNC = O_FSYNC;
pub const FASYNC = O_ASYNC;
pub const FNONBLOCK = O_NONBLOCK;
pub const FNDELAY = O_NDELAY;
pub const __POSIX_FADV_DONTNEED = @as(c_int, 4);
pub const __POSIX_FADV_NOREUSE = @as(c_int, 5);
pub const POSIX_FADV_NORMAL = @as(c_int, 0);
pub const POSIX_FADV_RANDOM = @as(c_int, 1);
pub const POSIX_FADV_SEQUENTIAL = @as(c_int, 2);
pub const POSIX_FADV_WILLNEED = @as(c_int, 3);
pub const POSIX_FADV_DONTNEED = __POSIX_FADV_DONTNEED;
pub const POSIX_FADV_NOREUSE = __POSIX_FADV_NOREUSE;
pub const SYNC_FILE_RANGE_WAIT_BEFORE = @as(c_int, 1);
pub const SYNC_FILE_RANGE_WRITE = @as(c_int, 2);
pub const SYNC_FILE_RANGE_WAIT_AFTER = @as(c_int, 4);
pub const SYNC_FILE_RANGE_WRITE_AND_WAIT = (SYNC_FILE_RANGE_WRITE | SYNC_FILE_RANGE_WAIT_BEFORE) | SYNC_FILE_RANGE_WAIT_AFTER;
pub const SPLICE_F_MOVE = @as(c_int, 1);
pub const SPLICE_F_NONBLOCK = @as(c_int, 2);
pub const SPLICE_F_MORE = @as(c_int, 4);
pub const SPLICE_F_GIFT = @as(c_int, 8);
pub const _FALLOC_H_ = "";
pub const FALLOC_FL_ALLOCATE_RANGE = @as(c_int, 0x00);
pub const FALLOC_FL_KEEP_SIZE = @as(c_int, 0x01);
pub const FALLOC_FL_PUNCH_HOLE = @as(c_int, 0x02);
pub const FALLOC_FL_NO_HIDE_STALE = @as(c_int, 0x04);
pub const FALLOC_FL_COLLAPSE_RANGE = @as(c_int, 0x08);
pub const FALLOC_FL_ZERO_RANGE = @as(c_int, 0x10);
pub const FALLOC_FL_INSERT_RANGE = @as(c_int, 0x20);
pub const FALLOC_FL_UNSHARE_RANGE = @as(c_int, 0x40);
pub const FALLOC_FL_WRITE_ZEROES = @as(c_int, 0x80);
pub const MAX_HANDLE_SZ = @as(c_int, 128);
pub const AT_HANDLE_FID = AT_REMOVEDIR;
pub const AT_HANDLE_MNT_ID_UNIQUE = @as(c_int, 1);
pub const AT_HANDLE_CONNECTABLE = @as(c_int, 2);
pub const AT_EXECVE_CHECK = __helpers.promoteIntLiteral(c_int, 0x10000, .hex);
pub const _LINUX_OPENAT2_H = "";
pub const _LINUX_TYPES_H = "";
pub const _ASM_GENERIC_TYPES_H = "";
pub const _ASM_GENERIC_INT_LL64_H = "";
pub const __ASM_X86_BITSPERLONG_H = "";
pub const __BITS_PER_LONG = @as(c_int, 64);
pub const __ASM_GENERIC_BITS_PER_LONG = "";
pub const __BITS_PER_LONG_LONG = @as(c_int, 64);
pub const _LINUX_POSIX_TYPES_H = "";
pub const _LINUX_STDDEF_H = "";
pub inline fn __struct_group_tag(TAG: anytype) @TypeOf(TAG) {
    _ = &TAG;
    return TAG;
}
pub const __struct_group = @compileError("unable to translate C expr: unexpected token 'union'");
// /usr/include/linux/stddef.h:32:9
pub const __DECLARE_FLEX_ARRAY = @compileError("unable to translate macro: undefined identifier `__empty_`");
// /usr/include/linux/stddef.h:53:9
pub inline fn __counted_by(m: anytype) void {
    _ = &m;
    return;
}
pub inline fn __counted_by_le(m: anytype) void {
    _ = &m;
    return;
}
pub inline fn __counted_by_be(m: anytype) void {
    _ = &m;
    return;
}
pub inline fn __counted_by_ptr(m: anytype) void {
    _ = &m;
    return;
}
pub const __kernel_nonstring = "";
pub const __FD_SETSIZE = @as(c_int, 1024);
pub const _ASM_X86_POSIX_TYPES_64_H = "";
pub const __ASM_GENERIC_POSIX_TYPES_H = "";
pub const __bitwise = "";
pub const __bitwise__ = "";
pub const __aligned_u64 = @compileError("unable to translate macro: undefined identifier `aligned`");
// /usr/include/linux/types.h:50:9
pub const __aligned_s64 = @compileError("unable to translate macro: undefined identifier `aligned`");
// /usr/include/linux/types.h:51:9
pub const __aligned_be64 = @compileError("unable to translate macro: undefined identifier `aligned`");
// /usr/include/linux/types.h:52:9
pub const __aligned_le64 = @compileError("unable to translate macro: undefined identifier `aligned`");
// /usr/include/linux/types.h:53:9
pub const RESOLVE_NO_XDEV = @as(c_int, 0x01);
pub const RESOLVE_NO_MAGICLINKS = @as(c_int, 0x02);
pub const RESOLVE_NO_SYMLINKS = @as(c_int, 0x04);
pub const RESOLVE_BENEATH = @as(c_int, 0x08);
pub const RESOLVE_IN_ROOT = @as(c_int, 0x10);
pub const RESOLVE_CACHED = @as(c_int, 0x20);
pub const __glibc_has_open_how = @as(c_int, 1);
pub inline fn __OPEN_NEEDS_MODE(oflag: anytype) @TypeOf(((oflag & O_CREAT) != @as(c_int, 0)) or ((oflag & __O_TMPFILE) == __O_TMPFILE)) {
    _ = &oflag;
    return ((oflag & O_CREAT) != @as(c_int, 0)) or ((oflag & __O_TMPFILE) == __O_TMPFILE);
}
pub const _STRUCT_TIMESPEC = @as(c_int, 1);
pub const _BITS_ENDIAN_H = @as(c_int, 1);
pub const __LITTLE_ENDIAN = @as(c_int, 1234);
pub const __BIG_ENDIAN = @as(c_int, 4321);
pub const __PDP_ENDIAN = @as(c_int, 3412);
pub const _BITS_ENDIANNESS_H = @as(c_int, 1);
pub const __BYTE_ORDER = __LITTLE_ENDIAN;
pub const __FLOAT_WORD_ORDER = __BYTE_ORDER;
pub inline fn __LONG_LONG_PAIR(HI: anytype, LO: anytype) @TypeOf(HI) {
    _ = &HI;
    _ = &LO;
    return blk: {
        _ = &LO;
        break :blk HI;
    };
}
pub const __time_t_defined = @as(c_int, 1);
pub const _BITS_STAT_H = @as(c_int, 1);
pub const _BITS_STRUCT_STAT_H = @as(c_int, 1);
pub const st_atime = @compileError("unable to translate macro: undefined identifier `st_atim`");
// /usr/include/bits/struct_stat.h:77:11
pub const st_mtime = @compileError("unable to translate macro: undefined identifier `st_mtim`");
// /usr/include/bits/struct_stat.h:78:11
pub const st_ctime = @compileError("unable to translate macro: undefined identifier `st_ctim`");
// /usr/include/bits/struct_stat.h:79:11
pub const _STATBUF_ST_BLKSIZE = "";
pub const _STATBUF_ST_RDEV = "";
pub const _STATBUF_ST_NSEC = "";
pub const __S_IFMT = __helpers.promoteIntLiteral(c_int, 0o170000, .octal);
pub const __S_IFDIR = @as(c_int, 0o040000);
pub const __S_IFCHR = @as(c_int, 0o020000);
pub const __S_IFBLK = @as(c_int, 0o060000);
pub const __S_IFREG = __helpers.promoteIntLiteral(c_int, 0o100000, .octal);
pub const __S_IFIFO = @as(c_int, 0o010000);
pub const __S_IFLNK = __helpers.promoteIntLiteral(c_int, 0o120000, .octal);
pub const __S_IFSOCK = __helpers.promoteIntLiteral(c_int, 0o140000, .octal);
pub inline fn __S_TYPEISMQ(buf: anytype) @TypeOf(buf.*.st_mode - buf.*.st_mode) {
    _ = &buf;
    return buf.*.st_mode - buf.*.st_mode;
}
pub inline fn __S_TYPEISSEM(buf: anytype) @TypeOf(buf.*.st_mode - buf.*.st_mode) {
    _ = &buf;
    return buf.*.st_mode - buf.*.st_mode;
}
pub inline fn __S_TYPEISSHM(buf: anytype) @TypeOf(buf.*.st_mode - buf.*.st_mode) {
    _ = &buf;
    return buf.*.st_mode - buf.*.st_mode;
}
pub const __S_ISUID = @as(c_int, 0o4000);
pub const __S_ISGID = @as(c_int, 0o2000);
pub const __S_ISVTX = @as(c_int, 0o1000);
pub const __S_IREAD = @as(c_int, 0o400);
pub const __S_IWRITE = @as(c_int, 0o200);
pub const __S_IEXEC = @as(c_int, 0o100);
pub const UTIME_NOW = (@as(c_long, 1) << @as(c_int, 30)) - @as(c_long, 1);
pub const UTIME_OMIT = (@as(c_long, 1) << @as(c_int, 30)) - @as(c_long, 2);
pub const S_IFMT = __S_IFMT;
pub const S_IFDIR = __S_IFDIR;
pub const S_IFCHR = __S_IFCHR;
pub const S_IFBLK = __S_IFBLK;
pub const S_IFREG = __S_IFREG;
pub const S_IFIFO = __S_IFIFO;
pub const S_IFLNK = __S_IFLNK;
pub const S_IFSOCK = __S_IFSOCK;
pub const S_ISUID = __S_ISUID;
pub const S_ISGID = __S_ISGID;
pub const S_ISVTX = __S_ISVTX;
pub const S_IRUSR = __S_IREAD;
pub const S_IWUSR = __S_IWRITE;
pub const S_IXUSR = __S_IEXEC;
pub const S_IRWXU = (__S_IREAD | __S_IWRITE) | __S_IEXEC;
pub const S_IRGRP = S_IRUSR >> @as(c_int, 3);
pub const S_IWGRP = S_IWUSR >> @as(c_int, 3);
pub const S_IXGRP = S_IXUSR >> @as(c_int, 3);
pub const S_IRWXG = S_IRWXU >> @as(c_int, 3);
pub const S_IROTH = S_IRGRP >> @as(c_int, 3);
pub const S_IWOTH = S_IWGRP >> @as(c_int, 3);
pub const S_IXOTH = S_IXGRP >> @as(c_int, 3);
pub const S_IRWXO = S_IRWXG >> @as(c_int, 3);
pub const AT_FDCWD = -@as(c_int, 100);
pub const AT_SYMLINK_NOFOLLOW = @as(c_int, 0x100);
pub const AT_REMOVEDIR = @as(c_int, 0x200);
pub const AT_SYMLINK_FOLLOW = @as(c_int, 0x400);
pub const AT_NO_AUTOMOUNT = @as(c_int, 0x800);
pub const AT_EMPTY_PATH = @as(c_int, 0x1000);
pub const AT_STATX_SYNC_TYPE = @as(c_int, 0x6000);
pub const AT_STATX_SYNC_AS_STAT = @as(c_int, 0x0000);
pub const AT_STATX_FORCE_SYNC = @as(c_int, 0x2000);
pub const AT_STATX_DONT_SYNC = @as(c_int, 0x4000);
pub const AT_RECURSIVE = __helpers.promoteIntLiteral(c_int, 0x8000, .hex);
pub const AT_EACCESS = @as(c_int, 0x200);
pub const _SYS_POLL_H = @as(c_int, 1);
pub const POLLIN = @as(c_int, 0x001);
pub const POLLPRI = @as(c_int, 0x002);
pub const POLLOUT = @as(c_int, 0x004);
pub const POLLRDNORM = @as(c_int, 0x040);
pub const POLLRDBAND = @as(c_int, 0x080);
pub const POLLWRNORM = @as(c_int, 0x100);
pub const POLLWRBAND = @as(c_int, 0x200);
pub const POLLMSG = @as(c_int, 0x400);
pub const POLLREMOVE = @as(c_int, 0x1000);
pub const POLLRDHUP = @as(c_int, 0x2000);
pub const POLLERR = @as(c_int, 0x008);
pub const POLLHUP = @as(c_int, 0x010);
pub const POLLNVAL = @as(c_int, 0x020);
pub const ____sigset_t_defined = "";
pub const _SIGSET_NWORDS = __helpers.div(@as(c_int, 1024), @as(c_int, 8) * __helpers.sizeof(c_ulong));
pub const _ERRNO_H = @as(c_int, 1);
pub const _BITS_ERRNO_H = @as(c_int, 1);
pub const _ASM_GENERIC_ERRNO_H = "";
pub const _ASM_GENERIC_ERRNO_BASE_H = "";
pub const EPERM = @as(c_int, 1);
pub const ENOENT = @as(c_int, 2);
pub const ESRCH = @as(c_int, 3);
pub const EINTR = @as(c_int, 4);
pub const EIO = @as(c_int, 5);
pub const ENXIO = @as(c_int, 6);
pub const E2BIG = @as(c_int, 7);
pub const ENOEXEC = @as(c_int, 8);
pub const EBADF = @as(c_int, 9);
pub const ECHILD = @as(c_int, 10);
pub const EAGAIN = @as(c_int, 11);
pub const ENOMEM = @as(c_int, 12);
pub const EACCES = @as(c_int, 13);
pub const EFAULT = @as(c_int, 14);
pub const ENOTBLK = @as(c_int, 15);
pub const EBUSY = @as(c_int, 16);
pub const EEXIST = @as(c_int, 17);
pub const EXDEV = @as(c_int, 18);
pub const ENODEV = @as(c_int, 19);
pub const ENOTDIR = @as(c_int, 20);
pub const EISDIR = @as(c_int, 21);
pub const EINVAL = @as(c_int, 22);
pub const ENFILE = @as(c_int, 23);
pub const EMFILE = @as(c_int, 24);
pub const ENOTTY = @as(c_int, 25);
pub const ETXTBSY = @as(c_int, 26);
pub const EFBIG = @as(c_int, 27);
pub const ENOSPC = @as(c_int, 28);
pub const ESPIPE = @as(c_int, 29);
pub const EROFS = @as(c_int, 30);
pub const EMLINK = @as(c_int, 31);
pub const EPIPE = @as(c_int, 32);
pub const EDOM = @as(c_int, 33);
pub const ERANGE = @as(c_int, 34);
pub const EDEADLK = @as(c_int, 35);
pub const ENAMETOOLONG = @as(c_int, 36);
pub const ENOLCK = @as(c_int, 37);
pub const ENOSYS = @as(c_int, 38);
pub const ENOTEMPTY = @as(c_int, 39);
pub const ELOOP = @as(c_int, 40);
pub const EWOULDBLOCK = EAGAIN;
pub const ENOMSG = @as(c_int, 42);
pub const EIDRM = @as(c_int, 43);
pub const ECHRNG = @as(c_int, 44);
pub const EL2NSYNC = @as(c_int, 45);
pub const EL3HLT = @as(c_int, 46);
pub const EL3RST = @as(c_int, 47);
pub const ELNRNG = @as(c_int, 48);
pub const EUNATCH = @as(c_int, 49);
pub const ENOCSI = @as(c_int, 50);
pub const EL2HLT = @as(c_int, 51);
pub const EBADE = @as(c_int, 52);
pub const EBADR = @as(c_int, 53);
pub const EXFULL = @as(c_int, 54);
pub const ENOANO = @as(c_int, 55);
pub const EBADRQC = @as(c_int, 56);
pub const EBADSLT = @as(c_int, 57);
pub const EDEADLOCK = EDEADLK;
pub const EBFONT = @as(c_int, 59);
pub const ENOSTR = @as(c_int, 60);
pub const ENODATA = @as(c_int, 61);
pub const ETIME = @as(c_int, 62);
pub const ENOSR = @as(c_int, 63);
pub const ENONET = @as(c_int, 64);
pub const ENOPKG = @as(c_int, 65);
pub const EREMOTE = @as(c_int, 66);
pub const ENOLINK = @as(c_int, 67);
pub const EADV = @as(c_int, 68);
pub const ESRMNT = @as(c_int, 69);
pub const ECOMM = @as(c_int, 70);
pub const EPROTO = @as(c_int, 71);
pub const EMULTIHOP = @as(c_int, 72);
pub const EDOTDOT = @as(c_int, 73);
pub const EBADMSG = @as(c_int, 74);
pub const EFSBADCRC = EBADMSG;
pub const EOVERFLOW = @as(c_int, 75);
pub const ENOTUNIQ = @as(c_int, 76);
pub const EBADFD = @as(c_int, 77);
pub const EREMCHG = @as(c_int, 78);
pub const ELIBACC = @as(c_int, 79);
pub const ELIBBAD = @as(c_int, 80);
pub const ELIBSCN = @as(c_int, 81);
pub const ELIBMAX = @as(c_int, 82);
pub const ELIBEXEC = @as(c_int, 83);
pub const EILSEQ = @as(c_int, 84);
pub const ERESTART = @as(c_int, 85);
pub const ESTRPIPE = @as(c_int, 86);
pub const EUSERS = @as(c_int, 87);
pub const ENOTSOCK = @as(c_int, 88);
pub const EDESTADDRREQ = @as(c_int, 89);
pub const EMSGSIZE = @as(c_int, 90);
pub const EPROTOTYPE = @as(c_int, 91);
pub const ENOPROTOOPT = @as(c_int, 92);
pub const EPROTONOSUPPORT = @as(c_int, 93);
pub const ESOCKTNOSUPPORT = @as(c_int, 94);
pub const EOPNOTSUPP = @as(c_int, 95);
pub const EPFNOSUPPORT = @as(c_int, 96);
pub const EAFNOSUPPORT = @as(c_int, 97);
pub const EADDRINUSE = @as(c_int, 98);
pub const EADDRNOTAVAIL = @as(c_int, 99);
pub const ENETDOWN = @as(c_int, 100);
pub const ENETUNREACH = @as(c_int, 101);
pub const ENETRESET = @as(c_int, 102);
pub const ECONNABORTED = @as(c_int, 103);
pub const ECONNRESET = @as(c_int, 104);
pub const ENOBUFS = @as(c_int, 105);
pub const EISCONN = @as(c_int, 106);
pub const ENOTCONN = @as(c_int, 107);
pub const ESHUTDOWN = @as(c_int, 108);
pub const ETOOMANYREFS = @as(c_int, 109);
pub const ETIMEDOUT = @as(c_int, 110);
pub const ECONNREFUSED = @as(c_int, 111);
pub const EHOSTDOWN = @as(c_int, 112);
pub const EHOSTUNREACH = @as(c_int, 113);
pub const EALREADY = @as(c_int, 114);
pub const EINPROGRESS = @as(c_int, 115);
pub const ESTALE = @as(c_int, 116);
pub const EUCLEAN = @as(c_int, 117);
pub const EFSCORRUPTED = EUCLEAN;
pub const ENOTNAM = @as(c_int, 118);
pub const ENAVAIL = @as(c_int, 119);
pub const EISNAM = @as(c_int, 120);
pub const EREMOTEIO = @as(c_int, 121);
pub const EDQUOT = @as(c_int, 122);
pub const ENOMEDIUM = @as(c_int, 123);
pub const EMEDIUMTYPE = @as(c_int, 124);
pub const ECANCELED = @as(c_int, 125);
pub const ENOKEY = @as(c_int, 126);
pub const EKEYEXPIRED = @as(c_int, 127);
pub const EKEYREVOKED = @as(c_int, 128);
pub const EKEYREJECTED = @as(c_int, 129);
pub const EOWNERDEAD = @as(c_int, 130);
pub const ENOTRECOVERABLE = @as(c_int, 131);
pub const ERFKILL = @as(c_int, 132);
pub const EHWPOISON = @as(c_int, 133);
pub const ENOTSUP = EOPNOTSUPP;
pub const errno = __errno_location().*;
pub const __error_t_defined = @as(c_int, 1);
pub const __need_wchar_t = "";
pub const _STDLIB_H = @as(c_int, 1);
pub const __STDC_VERSION_STDLIB_H__ = @as(c_long, 202311);
pub const WNOHANG = @as(c_int, 1);
pub const WUNTRACED = @as(c_int, 2);
pub const WSTOPPED = @as(c_int, 2);
pub const WEXITED = @as(c_int, 4);
pub const WCONTINUED = @as(c_int, 8);
pub const WNOWAIT = __helpers.promoteIntLiteral(c_int, 0x01000000, .hex);
pub const __WNOTHREAD = __helpers.promoteIntLiteral(c_int, 0x20000000, .hex);
pub const __WALL = __helpers.promoteIntLiteral(c_int, 0x40000000, .hex);
pub const __WCLONE = __helpers.promoteIntLiteral(c_int, 0x80000000, .hex);
pub inline fn __WEXITSTATUS(status: anytype) @TypeOf((status & __helpers.promoteIntLiteral(c_int, 0xff00, .hex)) >> @as(c_int, 8)) {
    _ = &status;
    return (status & __helpers.promoteIntLiteral(c_int, 0xff00, .hex)) >> @as(c_int, 8);
}
pub inline fn __WTERMSIG(status: anytype) @TypeOf(status & @as(c_int, 0x7f)) {
    _ = &status;
    return status & @as(c_int, 0x7f);
}
pub inline fn __WSTOPSIG(status: anytype) @TypeOf(__WEXITSTATUS(status)) {
    _ = &status;
    return __WEXITSTATUS(status);
}
pub inline fn __WIFEXITED(status: anytype) @TypeOf(__WTERMSIG(status) == @as(c_int, 0)) {
    _ = &status;
    return __WTERMSIG(status) == @as(c_int, 0);
}
pub inline fn __WIFSIGNALED(status: anytype) @TypeOf((__helpers.cast(i8, (status & @as(c_int, 0x7f)) + @as(c_int, 1)) >> @as(c_int, 1)) > @as(c_int, 0)) {
    _ = &status;
    return (__helpers.cast(i8, (status & @as(c_int, 0x7f)) + @as(c_int, 1)) >> @as(c_int, 1)) > @as(c_int, 0);
}
pub inline fn __WIFSTOPPED(status: anytype) @TypeOf((status & @as(c_int, 0xff)) == @as(c_int, 0x7f)) {
    _ = &status;
    return (status & @as(c_int, 0xff)) == @as(c_int, 0x7f);
}
pub inline fn __WIFCONTINUED(status: anytype) @TypeOf(status == __W_CONTINUED) {
    _ = &status;
    return status == __W_CONTINUED;
}
pub inline fn __WCOREDUMP(status: anytype) @TypeOf(status & __WCOREFLAG) {
    _ = &status;
    return status & __WCOREFLAG;
}
pub inline fn __W_EXITCODE(ret: anytype, sig: anytype) @TypeOf((ret << @as(c_int, 8)) | sig) {
    _ = &ret;
    _ = &sig;
    return (ret << @as(c_int, 8)) | sig;
}
pub inline fn __W_STOPCODE(sig: anytype) @TypeOf((sig << @as(c_int, 8)) | @as(c_int, 0x7f)) {
    _ = &sig;
    return (sig << @as(c_int, 8)) | @as(c_int, 0x7f);
}
pub const __W_CONTINUED = __helpers.promoteIntLiteral(c_int, 0xffff, .hex);
pub const __WCOREFLAG = @as(c_int, 0x80);
pub inline fn WEXITSTATUS(status: anytype) @TypeOf(__WEXITSTATUS(status)) {
    _ = &status;
    return __WEXITSTATUS(status);
}
pub inline fn WTERMSIG(status: anytype) @TypeOf(__WTERMSIG(status)) {
    _ = &status;
    return __WTERMSIG(status);
}
pub inline fn WSTOPSIG(status: anytype) @TypeOf(__WSTOPSIG(status)) {
    _ = &status;
    return __WSTOPSIG(status);
}
pub inline fn WIFEXITED(status: anytype) @TypeOf(__WIFEXITED(status)) {
    _ = &status;
    return __WIFEXITED(status);
}
pub inline fn WIFSIGNALED(status: anytype) @TypeOf(__WIFSIGNALED(status)) {
    _ = &status;
    return __WIFSIGNALED(status);
}
pub inline fn WIFSTOPPED(status: anytype) @TypeOf(__WIFSTOPPED(status)) {
    _ = &status;
    return __WIFSTOPPED(status);
}
pub inline fn WIFCONTINUED(status: anytype) @TypeOf(__WIFCONTINUED(status)) {
    _ = &status;
    return __WIFCONTINUED(status);
}
pub const __ldiv_t_defined = @as(c_int, 1);
pub const __lldiv_t_defined = @as(c_int, 1);
pub const RAND_MAX = __helpers.promoteIntLiteral(c_int, 2147483647, .decimal);
pub const EXIT_FAILURE = @as(c_int, 1);
pub const EXIT_SUCCESS = @as(c_int, 0);
pub const MB_CUR_MAX = __ctype_get_mb_cur_max();
pub const _BITS_TYPES_LOCALE_T_H = @as(c_int, 1);
pub const _BITS_TYPES___LOCALE_T_H = @as(c_int, 1);
pub const _SYS_TYPES_H = @as(c_int, 1);
pub const __u_char_defined = "";
pub const __ino_t_defined = "";
pub const __ino64_t_defined = "";
pub const __dev_t_defined = "";
pub const __nlink_t_defined = "";
pub const __id_t_defined = "";
pub const __daddr_t_defined = "";
pub const __key_t_defined = "";
pub const __clock_t_defined = @as(c_int, 1);
pub const __clockid_t_defined = @as(c_int, 1);
pub const __timer_t_defined = @as(c_int, 1);
pub const __suseconds_t_defined = "";
pub const __BIT_TYPES_DEFINED__ = @as(c_int, 1);
pub const _ENDIAN_H = @as(c_int, 1);
pub const LITTLE_ENDIAN = __LITTLE_ENDIAN;
pub const BIG_ENDIAN = __BIG_ENDIAN;
pub const PDP_ENDIAN = __PDP_ENDIAN;
pub const BYTE_ORDER = __BYTE_ORDER;
pub const _BITS_BYTESWAP_H = @as(c_int, 1);
pub inline fn __bswap_constant_16(x: anytype) __uint16_t {
    _ = &x;
    return __helpers.cast(__uint16_t, ((x >> @as(c_int, 8)) & @as(c_int, 0xff)) | ((x & @as(c_int, 0xff)) << @as(c_int, 8)));
}
pub inline fn __bswap_constant_32(x: anytype) @TypeOf(((((x & __helpers.promoteIntLiteral(c_uint, 0xff000000, .hex)) >> @as(c_int, 24)) | ((x & __helpers.promoteIntLiteral(c_uint, 0x00ff0000, .hex)) >> @as(c_int, 8))) | ((x & @as(c_uint, 0x0000ff00)) << @as(c_int, 8))) | ((x & @as(c_uint, 0x000000ff)) << @as(c_int, 24))) {
    _ = &x;
    return ((((x & __helpers.promoteIntLiteral(c_uint, 0xff000000, .hex)) >> @as(c_int, 24)) | ((x & __helpers.promoteIntLiteral(c_uint, 0x00ff0000, .hex)) >> @as(c_int, 8))) | ((x & @as(c_uint, 0x0000ff00)) << @as(c_int, 8))) | ((x & @as(c_uint, 0x000000ff)) << @as(c_int, 24));
}
pub inline fn __bswap_constant_64(x: anytype) @TypeOf(((((((((x & @as(c_ulonglong, 0xff00000000000000)) >> @as(c_int, 56)) | ((x & @as(c_ulonglong, 0x00ff000000000000)) >> @as(c_int, 40))) | ((x & @as(c_ulonglong, 0x0000ff0000000000)) >> @as(c_int, 24))) | ((x & @as(c_ulonglong, 0x000000ff00000000)) >> @as(c_int, 8))) | ((x & @as(c_ulonglong, 0x00000000ff000000)) << @as(c_int, 8))) | ((x & @as(c_ulonglong, 0x0000000000ff0000)) << @as(c_int, 24))) | ((x & @as(c_ulonglong, 0x000000000000ff00)) << @as(c_int, 40))) | ((x & @as(c_ulonglong, 0x00000000000000ff)) << @as(c_int, 56))) {
    _ = &x;
    return ((((((((x & @as(c_ulonglong, 0xff00000000000000)) >> @as(c_int, 56)) | ((x & @as(c_ulonglong, 0x00ff000000000000)) >> @as(c_int, 40))) | ((x & @as(c_ulonglong, 0x0000ff0000000000)) >> @as(c_int, 24))) | ((x & @as(c_ulonglong, 0x000000ff00000000)) >> @as(c_int, 8))) | ((x & @as(c_ulonglong, 0x00000000ff000000)) << @as(c_int, 8))) | ((x & @as(c_ulonglong, 0x0000000000ff0000)) << @as(c_int, 24))) | ((x & @as(c_ulonglong, 0x000000000000ff00)) << @as(c_int, 40))) | ((x & @as(c_ulonglong, 0x00000000000000ff)) << @as(c_int, 56));
}
pub const _BITS_UINTN_IDENTITY_H = @as(c_int, 1);
pub inline fn htobe16(x: anytype) @TypeOf(__bswap_16(x)) {
    _ = &x;
    return __bswap_16(x);
}
pub inline fn htole16(x: anytype) @TypeOf(__uint16_identity(x)) {
    _ = &x;
    return __uint16_identity(x);
}
pub inline fn be16toh(x: anytype) @TypeOf(__bswap_16(x)) {
    _ = &x;
    return __bswap_16(x);
}
pub inline fn le16toh(x: anytype) @TypeOf(__uint16_identity(x)) {
    _ = &x;
    return __uint16_identity(x);
}
pub inline fn htobe32(x: anytype) @TypeOf(__bswap_32(x)) {
    _ = &x;
    return __bswap_32(x);
}
pub inline fn htole32(x: anytype) @TypeOf(__uint32_identity(x)) {
    _ = &x;
    return __uint32_identity(x);
}
pub inline fn be32toh(x: anytype) @TypeOf(__bswap_32(x)) {
    _ = &x;
    return __bswap_32(x);
}
pub inline fn le32toh(x: anytype) @TypeOf(__uint32_identity(x)) {
    _ = &x;
    return __uint32_identity(x);
}
pub inline fn htobe64(x: anytype) @TypeOf(__bswap_64(x)) {
    _ = &x;
    return __bswap_64(x);
}
pub inline fn htole64(x: anytype) @TypeOf(__uint64_identity(x)) {
    _ = &x;
    return __uint64_identity(x);
}
pub inline fn be64toh(x: anytype) @TypeOf(__bswap_64(x)) {
    _ = &x;
    return __bswap_64(x);
}
pub inline fn le64toh(x: anytype) @TypeOf(__uint64_identity(x)) {
    _ = &x;
    return __uint64_identity(x);
}
pub const _SYS_SELECT_H = @as(c_int, 1);
pub const __FD_ZERO = @compileError("unable to translate macro: undefined identifier `__i`");
// /usr/include/bits/select.h:25:9
pub const __FD_SET = @compileError("unable to translate C expr: expected ')' instead got '|='");
// /usr/include/bits/select.h:32:9
pub const __FD_CLR = @compileError("unable to translate C expr: expected ')' instead got '&='");
// /usr/include/bits/select.h:34:9
pub inline fn __FD_ISSET(d: anytype, s: anytype) @TypeOf((__FDS_BITS(s)[@as(usize, @intCast(__FD_ELT(d)))] & __FD_MASK(d)) != @as(c_int, 0)) {
    _ = &d;
    _ = &s;
    return (__FDS_BITS(s)[@as(usize, @intCast(__FD_ELT(d)))] & __FD_MASK(d)) != @as(c_int, 0);
}
pub const __sigset_t_defined = @as(c_int, 1);
pub const __timeval_defined = @as(c_int, 1);
pub const __NFDBITS = @as(c_int, 8) * __helpers.cast(c_int, __helpers.sizeof(__fd_mask));
pub inline fn __FD_ELT(d: anytype) @TypeOf(__helpers.div(d, __NFDBITS)) {
    _ = &d;
    return __helpers.div(d, __NFDBITS);
}
pub inline fn __FD_MASK(d: anytype) __fd_mask {
    _ = &d;
    return __helpers.cast(__fd_mask, @as(c_ulong, 1) << __helpers.rem(d, __NFDBITS));
}
pub inline fn __FDS_BITS(set: anytype) @TypeOf(set.*.fds_bits) {
    _ = &set;
    return set.*.fds_bits;
}
pub const FD_SETSIZE = __FD_SETSIZE;
pub const NFDBITS = __NFDBITS;
pub inline fn FD_SET(fd: anytype, fdsetp: anytype) @TypeOf(__FD_SET(fd, fdsetp)) {
    _ = &fd;
    _ = &fdsetp;
    return __FD_SET(fd, fdsetp);
}
pub inline fn FD_CLR(fd: anytype, fdsetp: anytype) @TypeOf(__FD_CLR(fd, fdsetp)) {
    _ = &fd;
    _ = &fdsetp;
    return __FD_CLR(fd, fdsetp);
}
pub inline fn FD_ISSET(fd: anytype, fdsetp: anytype) @TypeOf(__FD_ISSET(fd, fdsetp)) {
    _ = &fd;
    _ = &fdsetp;
    return __FD_ISSET(fd, fdsetp);
}
pub inline fn FD_ZERO(fdsetp: anytype) @TypeOf(__FD_ZERO(fdsetp)) {
    _ = &fdsetp;
    return __FD_ZERO(fdsetp);
}
pub const __blksize_t_defined = "";
pub const __blkcnt_t_defined = "";
pub const __fsblkcnt_t_defined = "";
pub const __fsfilcnt_t_defined = "";
pub const _BITS_PTHREADTYPES_COMMON_H = @as(c_int, 1);
pub const _THREAD_SHARED_TYPES_H = @as(c_int, 1);
pub const _BITS_PTHREADTYPES_ARCH_H = @as(c_int, 1);
pub const __SIZEOF_PTHREAD_MUTEX_T = @as(c_int, 40);
pub const __SIZEOF_PTHREAD_ATTR_T = @as(c_int, 56);
pub const __SIZEOF_PTHREAD_RWLOCK_T = @as(c_int, 56);
pub const __SIZEOF_PTHREAD_BARRIER_T = @as(c_int, 32);
pub const __SIZEOF_PTHREAD_MUTEXATTR_T = @as(c_int, 4);
pub const __SIZEOF_PTHREAD_COND_T = @as(c_int, 48);
pub const __SIZEOF_PTHREAD_CONDATTR_T = @as(c_int, 4);
pub const __SIZEOF_PTHREAD_RWLOCKATTR_T = @as(c_int, 8);
pub const __SIZEOF_PTHREAD_BARRIERATTR_T = @as(c_int, 4);
pub const __LOCK_ALIGNMENT = "";
pub const __ONCE_ALIGNMENT = "";
pub const _BITS_ATOMIC_WIDE_COUNTER_H = "";
pub const _THREAD_MUTEX_INTERNAL_H = @as(c_int, 1);
pub const __PTHREAD_MUTEX_HAVE_PREV = @as(c_int, 1);
pub const __PTHREAD_MUTEX_INITIALIZER = @compileError("unable to translate C expr: unexpected token '{'");
// /usr/include/bits/struct_mutex.h:55:10
pub const _RWLOCK_INTERNAL_H = "";
pub inline fn __PTHREAD_RWLOCK_INITIALIZER(__flags: anytype) @TypeOf(__flags) {
    _ = &__flags;
    return blk: {
        _ = @as(c_int, 0);
        _ = @as(c_int, 0);
        _ = @as(c_int, 0);
        _ = @as(c_int, 0);
        _ = @as(c_int, 0);
        _ = @as(c_int, 0);
        _ = @as(c_int, 0);
        _ = @as(c_int, 0);
        _ = @as(c_int, 0);
        _ = @as(c_int, 0);
        break :blk __flags;
    };
}
pub const __ONCE_FLAG_INIT = @compileError("unable to translate C expr: unexpected token '{'");
// /usr/include/bits/thread-shared-types.h:114:9
pub const __have_pthread_attr_t = @as(c_int, 1);
pub const _ALLOCA_H = @as(c_int, 1);
pub const __COMPAR_FN_T = "";
pub const __once_flag_defined = @as(c_int, 1);
pub const ONCE_FLAG_INIT = __ONCE_FLAG_INIT;
pub const _STRING_H = @as(c_int, 1);
pub const __GLIBC_USE_LIB_EXT2 = @as(c_int, 1);
pub const __GLIBC_USE_IEC_60559_BFP_EXT = @as(c_int, 1);
pub const __GLIBC_USE_IEC_60559_BFP_EXT_C23 = @as(c_int, 1);
pub const __GLIBC_USE_IEC_60559_EXT = @as(c_int, 1);
pub const __GLIBC_USE_IEC_60559_FUNCS_EXT = @as(c_int, 1);
pub const __GLIBC_USE_IEC_60559_FUNCS_EXT_C23 = @as(c_int, 1);
pub const __GLIBC_USE_IEC_60559_TYPES_EXT = @as(c_int, 1);
pub const __STDC_VERSION_STRING_H__ = @as(c_long, 202311);
pub const strdupa = @compileError("unable to translate macro: undefined identifier `__old`");
// /usr/include/string.h:216:10
pub const strndupa = @compileError("unable to translate macro: undefined identifier `__old`");
// /usr/include/string.h:226:10
pub const _STRINGS_H = @as(c_int, 1);
pub const _TIME_H = @as(c_int, 1);
pub const __STDC_VERSION_TIME_H__ = @as(c_long, 202311);
pub const _BITS_TIME_H = @as(c_int, 1);
pub const CLOCKS_PER_SEC = __helpers.cast(__clock_t, __helpers.promoteIntLiteral(c_int, 1000000, .decimal));
pub const CLOCK_REALTIME = @as(c_int, 0);
pub const CLOCK_MONOTONIC = @as(c_int, 1);
pub const CLOCK_PROCESS_CPUTIME_ID = @as(c_int, 2);
pub const CLOCK_THREAD_CPUTIME_ID = @as(c_int, 3);
pub const CLOCK_MONOTONIC_RAW = @as(c_int, 4);
pub const CLOCK_REALTIME_COARSE = @as(c_int, 5);
pub const CLOCK_MONOTONIC_COARSE = @as(c_int, 6);
pub const CLOCK_BOOTTIME = @as(c_int, 7);
pub const CLOCK_REALTIME_ALARM = @as(c_int, 8);
pub const CLOCK_BOOTTIME_ALARM = @as(c_int, 9);
pub const CLOCK_TAI = @as(c_int, 11);
pub const TIMER_ABSTIME = @as(c_int, 1);
pub const _BITS_TIMEX_H = @as(c_int, 1);
pub const ADJ_OFFSET = @as(c_int, 0x0001);
pub const ADJ_FREQUENCY = @as(c_int, 0x0002);
pub const ADJ_MAXERROR = @as(c_int, 0x0004);
pub const ADJ_ESTERROR = @as(c_int, 0x0008);
pub const ADJ_STATUS = @as(c_int, 0x0010);
pub const ADJ_TIMECONST = @as(c_int, 0x0020);
pub const ADJ_TAI = @as(c_int, 0x0080);
pub const ADJ_SETOFFSET = @as(c_int, 0x0100);
pub const ADJ_MICRO = @as(c_int, 0x1000);
pub const ADJ_NANO = @as(c_int, 0x2000);
pub const ADJ_TICK = @as(c_int, 0x4000);
pub const ADJ_OFFSET_SINGLESHOT = __helpers.promoteIntLiteral(c_int, 0x8001, .hex);
pub const ADJ_OFFSET_SS_READ = __helpers.promoteIntLiteral(c_int, 0xa001, .hex);
pub const MOD_OFFSET = ADJ_OFFSET;
pub const MOD_FREQUENCY = ADJ_FREQUENCY;
pub const MOD_MAXERROR = ADJ_MAXERROR;
pub const MOD_ESTERROR = ADJ_ESTERROR;
pub const MOD_STATUS = ADJ_STATUS;
pub const MOD_TIMECONST = ADJ_TIMECONST;
pub const MOD_CLKB = ADJ_TICK;
pub const MOD_CLKA = ADJ_OFFSET_SINGLESHOT;
pub const MOD_TAI = ADJ_TAI;
pub const MOD_MICRO = ADJ_MICRO;
pub const MOD_NANO = ADJ_NANO;
pub const STA_PLL = @as(c_int, 0x0001);
pub const STA_PPSFREQ = @as(c_int, 0x0002);
pub const STA_PPSTIME = @as(c_int, 0x0004);
pub const STA_FLL = @as(c_int, 0x0008);
pub const STA_INS = @as(c_int, 0x0010);
pub const STA_DEL = @as(c_int, 0x0020);
pub const STA_UNSYNC = @as(c_int, 0x0040);
pub const STA_FREQHOLD = @as(c_int, 0x0080);
pub const STA_PPSSIGNAL = @as(c_int, 0x0100);
pub const STA_PPSJITTER = @as(c_int, 0x0200);
pub const STA_PPSWANDER = @as(c_int, 0x0400);
pub const STA_PPSERROR = @as(c_int, 0x0800);
pub const STA_CLOCKERR = @as(c_int, 0x1000);
pub const STA_NANO = @as(c_int, 0x2000);
pub const STA_MODE = @as(c_int, 0x4000);
pub const STA_CLK = __helpers.promoteIntLiteral(c_int, 0x8000, .hex);
pub const STA_RONLY = ((((((STA_PPSSIGNAL | STA_PPSJITTER) | STA_PPSWANDER) | STA_PPSERROR) | STA_CLOCKERR) | STA_NANO) | STA_MODE) | STA_CLK;
pub const __struct_tm_defined = @as(c_int, 1);
pub const __itimerspec_defined = @as(c_int, 1);
pub const TIME_UTC = @as(c_int, 1);
pub const TIME_MONOTONIC = @as(c_int, 2);
pub const TIME_ACTIVE = @as(c_int, 3);
pub const TIME_THREAD_ACTIVE = @as(c_int, 4);
pub inline fn __isleap(year: anytype) @TypeOf((__helpers.rem(year, @as(c_int, 4)) == @as(c_int, 0)) and ((__helpers.rem(year, @as(c_int, 100)) != @as(c_int, 0)) or (__helpers.rem(year, @as(c_int, 400)) == @as(c_int, 0)))) {
    _ = &year;
    return (__helpers.rem(year, @as(c_int, 4)) == @as(c_int, 0)) and ((__helpers.rem(year, @as(c_int, 100)) != @as(c_int, 0)) or (__helpers.rem(year, @as(c_int, 400)) == @as(c_int, 0)));
}
pub const wl_object = struct_wl_object;
pub const wl_interface = struct_wl_interface;
pub const wl_message = struct_wl_message;
pub const wl_list = struct_wl_list;
pub const wl_array = struct_wl_array;
pub const wl_argument = union_wl_argument;
pub const wl_iterator_result = enum_wl_iterator_result;
pub const timespec = struct_timespec;
pub const wl_proxy = struct_wl_proxy;
pub const wl_display = struct_wl_display;
pub const wl_event_queue = struct_wl_event_queue;
pub const wl_buffer = struct_wl_buffer;
pub const wl_callback = struct_wl_callback;
pub const wl_compositor = struct_wl_compositor;
pub const wl_data_device = struct_wl_data_device;
pub const wl_data_device_manager = struct_wl_data_device_manager;
pub const wl_data_offer = struct_wl_data_offer;
pub const wl_data_source = struct_wl_data_source;
pub const wl_fixes = struct_wl_fixes;
pub const wl_keyboard = struct_wl_keyboard;
pub const wl_output = struct_wl_output;
pub const wl_pointer = struct_wl_pointer;
pub const wl_region = struct_wl_region;
pub const wl_registry = struct_wl_registry;
pub const wl_seat = struct_wl_seat;
pub const wl_shell = struct_wl_shell;
pub const wl_shell_surface = struct_wl_shell_surface;
pub const wl_shm = struct_wl_shm;
pub const wl_shm_pool = struct_wl_shm_pool;
pub const wl_subcompositor = struct_wl_subcompositor;
pub const wl_subsurface = struct_wl_subsurface;
pub const wl_surface = struct_wl_surface;
pub const wl_touch = struct_wl_touch;
pub const wl_display_error = enum_wl_display_error;
pub const wl_display_listener = struct_wl_display_listener;
pub const wl_registry_listener = struct_wl_registry_listener;
pub const wl_callback_listener = struct_wl_callback_listener;
pub const wl_shm_pool_error = enum_wl_shm_pool_error;
pub const wl_shm_error = enum_wl_shm_error;
pub const wl_shm_format = enum_wl_shm_format;
pub const wl_shm_listener = struct_wl_shm_listener;
pub const wl_buffer_listener = struct_wl_buffer_listener;
pub const wl_data_offer_error = enum_wl_data_offer_error;
pub const wl_data_offer_listener = struct_wl_data_offer_listener;
pub const wl_data_source_error = enum_wl_data_source_error;
pub const wl_data_source_listener = struct_wl_data_source_listener;
pub const wl_data_device_error = enum_wl_data_device_error;
pub const wl_data_device_listener = struct_wl_data_device_listener;
pub const wl_data_device_manager_dnd_action = enum_wl_data_device_manager_dnd_action;
pub const wl_shell_error = enum_wl_shell_error;
pub const wl_shell_surface_transient = enum_wl_shell_surface_transient;
pub const wl_shell_surface_fullscreen_method = enum_wl_shell_surface_fullscreen_method;
pub const wl_shell_surface_listener = struct_wl_shell_surface_listener;
pub const wl_surface_error = enum_wl_surface_error;
pub const wl_surface_listener = struct_wl_surface_listener;
pub const wl_seat_capability = enum_wl_seat_capability;
pub const wl_seat_error = enum_wl_seat_error;
pub const wl_seat_listener = struct_wl_seat_listener;
pub const wl_pointer_error = enum_wl_pointer_error;
pub const wl_pointer_button_state = enum_wl_pointer_button_state;
pub const wl_pointer_axis = enum_wl_pointer_axis;
pub const wl_pointer_axis_source = enum_wl_pointer_axis_source;
pub const wl_pointer_axis_relative_direction = enum_wl_pointer_axis_relative_direction;
pub const wl_pointer_listener = struct_wl_pointer_listener;
pub const wl_keyboard_keymap_format = enum_wl_keyboard_keymap_format;
pub const wl_keyboard_key_state = enum_wl_keyboard_key_state;
pub const wl_keyboard_listener = struct_wl_keyboard_listener;
pub const wl_touch_listener = struct_wl_touch_listener;
pub const wl_output_subpixel = enum_wl_output_subpixel;
pub const wl_output_transform = enum_wl_output_transform;
pub const wl_output_mode = enum_wl_output_mode;
pub const wl_output_listener = struct_wl_output_listener;
pub const wl_subcompositor_error = enum_wl_subcompositor_error;
pub const wl_subsurface_error = enum_wl_subsurface_error;
pub const wl_fixes_error = enum_wl_fixes_error;
pub const wl_cursor_theme = struct_wl_cursor_theme;
pub const wl_cursor_image = struct_wl_cursor_image;
pub const wl_cursor = struct_wl_cursor;
pub const _G_fpos_t = struct__G_fpos_t;
pub const _G_fpos64_t = struct__G_fpos64_t;
pub const _IO_marker = struct__IO_marker;
pub const _IO_FILE = struct__IO_FILE;
pub const _IO_codecvt = struct__IO_codecvt;
pub const _IO_wide_data = struct__IO_wide_data;
pub const _IO_cookie_io_functions_t = struct__IO_cookie_io_functions_t;
pub const obstack = struct_obstack;
pub const xkb_context = struct_xkb_context;
pub const xkb_keymap = struct_xkb_keymap;
pub const xkb_state = struct_xkb_state;
pub const xkb_rmlvo_builder = struct_xkb_rmlvo_builder;
pub const xkb_rmlvo_builder_flags = enum_xkb_rmlvo_builder_flags;
pub const xkb_rule_names = struct_xkb_rule_names;
pub const xkb_component_names = struct_xkb_component_names;
pub const xkb_keysym_flags = enum_xkb_keysym_flags;
pub const xkb_context_flags = enum_xkb_context_flags;
pub const xkb_log_level = enum_xkb_log_level;
pub const xkb_keymap_compile_flags = enum_xkb_keymap_compile_flags;
pub const xkb_keymap_format = enum_xkb_keymap_format;
pub const xkb_keymap_serialize_flags = enum_xkb_keymap_serialize_flags;
pub const xkb_key_direction = enum_xkb_key_direction;
pub const xkb_state_component = enum_xkb_state_component;
pub const xkb_state_match = enum_xkb_state_match;
pub const xkb_consumed_mode = enum_xkb_consumed_mode;
pub const _cairo = struct__cairo;
pub const _cairo_surface = struct__cairo_surface;
pub const _cairo_device = struct__cairo_device;
pub const _cairo_matrix = struct__cairo_matrix;
pub const _cairo_pattern = struct__cairo_pattern;
pub const _cairo_user_data_key = struct__cairo_user_data_key;
pub const _cairo_status = enum__cairo_status;
pub const _cairo_content = enum__cairo_content;
pub const _cairo_format = enum__cairo_format;
pub const _cairo_dither = enum__cairo_dither;
pub const _cairo_rectangle_int = struct__cairo_rectangle_int;
pub const _cairo_operator = enum__cairo_operator;
pub const _cairo_antialias = enum__cairo_antialias;
pub const _cairo_fill_rule = enum__cairo_fill_rule;
pub const _cairo_line_cap = enum__cairo_line_cap;
pub const _cairo_line_join = enum__cairo_line_join;
pub const _cairo_rectangle = struct__cairo_rectangle;
pub const _cairo_rectangle_list = struct__cairo_rectangle_list;
pub const _cairo_scaled_font = struct__cairo_scaled_font;
pub const _cairo_font_face = struct__cairo_font_face;
pub const _cairo_text_cluster_flags = enum__cairo_text_cluster_flags;
pub const _cairo_font_slant = enum__cairo_font_slant;
pub const _cairo_font_weight = enum__cairo_font_weight;
pub const _cairo_subpixel_order = enum__cairo_subpixel_order;
pub const _cairo_hint_style = enum__cairo_hint_style;
pub const _cairo_hint_metrics = enum__cairo_hint_metrics;
pub const _cairo_color_mode = enum__cairo_color_mode;
pub const _cairo_font_options = struct__cairo_font_options;
pub const _cairo_font_type = enum__cairo_font_type;
pub const _cairo_path_data_type = enum__cairo_path_data_type;
pub const _cairo_path_data_t = union__cairo_path_data_t;
pub const cairo_path = struct_cairo_path;
pub const _cairo_device_type = enum__cairo_device_type;
pub const _cairo_surface_type = enum__cairo_surface_type;
pub const _cairo_pattern_type = enum__cairo_pattern_type;
pub const _cairo_extend = enum__cairo_extend;
pub const _cairo_filter = enum__cairo_filter;
pub const _cairo_region = struct__cairo_region;
pub const _cairo_region_overlap = enum__cairo_region_overlap;
pub const xdg_popup = struct_xdg_popup;
pub const xdg_positioner = struct_xdg_positioner;
pub const xdg_surface = struct_xdg_surface;
pub const xdg_toplevel = struct_xdg_toplevel;
pub const xdg_wm_base = struct_xdg_wm_base;
pub const xdg_wm_base_error = enum_xdg_wm_base_error;
pub const xdg_wm_base_listener = struct_xdg_wm_base_listener;
pub const xdg_positioner_error = enum_xdg_positioner_error;
pub const xdg_positioner_anchor = enum_xdg_positioner_anchor;
pub const xdg_positioner_gravity = enum_xdg_positioner_gravity;
pub const xdg_positioner_constraint_adjustment = enum_xdg_positioner_constraint_adjustment;
pub const xdg_surface_error = enum_xdg_surface_error;
pub const xdg_surface_listener = struct_xdg_surface_listener;
pub const xdg_toplevel_error = enum_xdg_toplevel_error;
pub const xdg_toplevel_resize_edge = enum_xdg_toplevel_resize_edge;
pub const xdg_toplevel_state = enum_xdg_toplevel_state;
pub const xdg_toplevel_wm_capabilities = enum_xdg_toplevel_wm_capabilities;
pub const xdg_toplevel_listener = struct_xdg_toplevel_listener;
pub const xdg_popup_error = enum_xdg_popup_error;
pub const xdg_popup_listener = struct_xdg_popup_listener;
pub const zxdg_decoration_manager_v1 = struct_zxdg_decoration_manager_v1;
pub const zxdg_toplevel_decoration_v1 = struct_zxdg_toplevel_decoration_v1;
pub const zxdg_toplevel_decoration_v1_error = enum_zxdg_toplevel_decoration_v1_error;
pub const zxdg_toplevel_decoration_v1_mode = enum_zxdg_toplevel_decoration_v1_mode;
pub const zxdg_toplevel_decoration_v1_listener = struct_zxdg_toplevel_decoration_v1_listener;
pub const wp_fractional_scale_manager_v1 = struct_wp_fractional_scale_manager_v1;
pub const wp_fractional_scale_v1 = struct_wp_fractional_scale_v1;
pub const wp_fractional_scale_manager_v1_error = enum_wp_fractional_scale_manager_v1_error;
pub const wp_fractional_scale_v1_listener = struct_wp_fractional_scale_v1_listener;
pub const wp_viewport = struct_wp_viewport;
pub const wp_viewporter = struct_wp_viewporter;
pub const wp_viewporter_error = enum_wp_viewporter_error;
pub const wp_viewport_error = enum_wp_viewport_error;
pub const ext_background_effect_manager_v1 = struct_ext_background_effect_manager_v1;
pub const ext_background_effect_surface_v1 = struct_ext_background_effect_surface_v1;
pub const ext_background_effect_manager_v1_error = enum_ext_background_effect_manager_v1_error;
pub const ext_background_effect_manager_v1_capability = enum_ext_background_effect_manager_v1_capability;
pub const ext_background_effect_manager_v1_listener = struct_ext_background_effect_manager_v1_listener;
pub const ext_background_effect_surface_v1_error = enum_ext_background_effect_surface_v1_error;
pub const tessel_blur_manager_v1 = struct_tessel_blur_manager_v1;
pub const tessel_blur_surface_v1 = struct_tessel_blur_surface_v1;
pub const tessel_blur_manager_v1_error = enum_tessel_blur_manager_v1_error;
pub const tessel_blur_surface_v1_error = enum_tessel_blur_surface_v1_error;
pub const zwp_text_input_manager_v3 = struct_zwp_text_input_manager_v3;
pub const zwp_text_input_v3 = struct_zwp_text_input_v3;
pub const zwp_text_input_v3_change_cause = enum_zwp_text_input_v3_change_cause;
pub const zwp_text_input_v3_content_hint = enum_zwp_text_input_v3_content_hint;
pub const zwp_text_input_v3_content_purpose = enum_zwp_text_input_v3_content_purpose;
pub const zwp_text_input_v3_error = enum_zwp_text_input_v3_error;
pub const zwp_text_input_v3_action = enum_zwp_text_input_v3_action;
pub const zwp_text_input_v3_preedit_hint = enum_zwp_text_input_v3_preedit_hint;
pub const zwp_text_input_v3_listener = struct_zwp_text_input_v3_listener;
pub const iovec = struct_iovec;
pub const flock = struct_flock;
pub const flock64 = struct_flock64;
pub const __pid_type = enum___pid_type;
pub const f_owner_ex = struct_f_owner_ex;
pub const file_handle = struct_file_handle;
pub const open_how = struct_open_how;
pub const stat = struct_stat;
pub const stat64 = struct_stat64;
pub const pollfd = struct_pollfd;
pub const __locale_struct = struct___locale_struct;
pub const timeval = struct_timeval;
pub const __pthread_internal_list = struct___pthread_internal_list;
pub const __pthread_internal_slist = struct___pthread_internal_slist;
pub const __pthread_mutex_s = struct___pthread_mutex_s;
pub const __pthread_rwlock_arch_t = struct___pthread_rwlock_arch_t;
pub const __pthread_cond_s = struct___pthread_cond_s;
pub const random_data = struct_random_data;
pub const drand48_data = struct_drand48_data;
pub const timex = struct_timex;
pub const tm = struct_tm;
pub const itimerspec = struct_itimerspec;
pub const sigevent = struct_sigevent;
