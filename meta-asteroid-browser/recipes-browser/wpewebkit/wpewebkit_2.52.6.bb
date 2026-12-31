# WPE WebKit 2.52.6, vendored from meta-webkit's wrynose branch.
#
# Why an old engine at all: 2.52 is the last series with a
# JavaScriptCore JIT (and WebAssembly) on 32-bit ARM. From 2.54
# on, armv7 watches get the CLoop interpreter only, which makes
# heavy pages crawl. 64-bit and x86 builds keep using the
# current engine from meta-webkit; this recipe is only selected
# for arm builds (PREFERRED_VERSION in CI), and
# DEFAULT_PREFERENCE keeps it from being picked anywhere else.
#
# Trade-off, plainly: 2.52.6 (Aug 2026) no longer gets upstream
# security fixes. That is the price of a JIT on armv7 until the
# watches are 64-bit. Revisit if a maintained 32-bit JIT fork
# appears.
require wpewebkit-2.52.inc

DEFAULT_PREFERENCE = "-1"

SRC_URI = "https://wpewebkit.org/releases/${BPN}-${PV}.tar.xz;name=tarball"

SRC_URI[tarball.sha256sum] = "b2bafef2751625b7fdf530f230ff0f542ff0eeba3590c3a989d931b2a55c858e"
