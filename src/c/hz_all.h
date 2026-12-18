// Minimal C surface for the calculator GUI: Wayland client, cairo (CPU
// software rendering), xkbcommon for keyboard input, and the xdg-shell /
// xdg-decoration / fractional-scale / viewporter protocols. No GPU, no GL.
#ifndef HZ_CALC_H
#define HZ_CALC_H

#define _GNU_SOURCE 1

#include <wayland-client.h>
#include <wayland-client-protocol.h>
#include <wayland-cursor.h>
#include <xkbcommon/xkbcommon.h>
#include <cairo/cairo.h>

#include "xdg-shell-client-protocol.h"
#include "xdg-decoration-unstable-v1-client-protocol.h"
#include "fractional-scale-v1-client-protocol.h"
#include "viewporter-client-protocol.h"
#include "ext-background-effect-v1-client-protocol.h"
#include "tessel-blur-v1-client-protocol.h"
#include "text-input-unstable-v3-client-protocol.h"

#include <sys/mman.h>
#include <unistd.h>
#include <fcntl.h>
#include <poll.h>
#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <math.h>

#endif
