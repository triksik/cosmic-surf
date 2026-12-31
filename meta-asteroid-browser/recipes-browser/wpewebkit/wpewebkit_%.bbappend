# Trimmed WPE WebKit config for the AsteroidOS browser spike.
# Source: ~/workspace/asteroid-browser/wpewebkit-trim.md
# Broad by design: feature selection only, nothing device-specific.
# Keep compat-critical defaults (jit, video, webaudio, mediasource,
# woff2, avif, jpegxl, wpe-platform + wayland); drop the rest below.
PACKAGECONFIG:remove = "accessibility gamepad speech-synthesis \
    spellcheck webdriver sysprof libbacktrace mediastream \
    wpe-platform-drm wpe-legacy-api gpu-process remote-inspector \
    dfg-jit"
# Headless stays on for the x86 emulator guest only: without Virgil3D
# its Mesa has no DRM EGL device, so WPE display init has no software
# fallback and no page can render. Real watches are arm and display
# through the Wayland platform, so keep headless trimmed there --
# the qemuarm engine build stays exactly as already built.
PACKAGECONFIG:remove:arm = " wpe-platform-headless"
PACKAGECONFIG:remove:aarch64 = " wpe-platform-headless"
PACKAGECONFIG:append = " qtwpe geolocation encryptedmedia"
# The gpu-process/remote-inspector/dfg-jit removals above are the
# 512MB profile: gpu-process is a whole extra process for crash
# isolation; remote-inspector is dev-only; dfg-jit is not usable
# on 32-bit. WebGL/media/MSE/EME stay on (compat). They have to
# sit in the one :remove list -- a second :remove:append line
# silently did nothing and the first consolidated build still
# shipped WPEGPUProcess and the web-inspector dependency.
# wpewebkit 2.54.5 do_configure requires gstreamer-mpegts-1.0
# (GSTREAMER_MPEGTS_LIBRARIES) with mediasource/video enabled.
# That library is in gstreamer1.0-plugins-bad, which upstream only
# pulls in via mediastream -- removed above -- so declare it here.
# Without this, CMake configure fails deterministically (run #15).
DEPENDS:append = " gstreamer1.0-plugins-bad"
# Video playback needs actual decoders: the stock image ships
# demuxers/parsers only, so canPlayType/MSE report nothing
# playable. libav (ffmpeg) covers h264/aac/vp9/av1, base opus,
# good vpx, bad aom. Only the needed subpackages, not the
# *-meta ones that pull every plugin.
RDEPENDS:${PN} += "gstreamer1.0-libav \
    gstreamer1.0-plugins-base-opus \
    gstreamer1.0-plugins-good-vpx \
    gstreamer1.0-plugins-good-isomp4 \
    gstreamer1.0-plugins-good-matroska \
    gstreamer1.0-plugins-bad-aom \
    gstreamer1.0-plugins-bad-opusparse"

# libpas pas_pair is __uint128_t under GCC, which does not exist on
# 32-bit targets (both qemux86/i686 and qemuarm/armv7): do_compile
# fails with "unknown type name '__uint128_t'" (run #21). Carry
# Debian's 32-bit pas_pair fix until upstream lands one
# (bugs.webkit.org 320568).
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI:append = " file://0001-libpas-fix-pas_pair-on-32-bit.patch"
# qtwpe has no user-agent API, so the shell cannot stop sites
# serving desktop layouts to a watch-sized screen (and mobile
# sites redirecting to desktop). Add a userAgent property to
# WPEQtView; the shell sets a mobile UA through it. Header-only
# patch, no private-class or createWebView() assumptions.
SRC_URI:append = " file://0002-qtwpe-add-userAgent-property.patch"
# Desktop defaults (developer extras, prefetch, WebRTC, big
# cache, no memory limit) are wrong at 512MB-1GB total RAM.
# Low-resource profile applied at view creation; media/MSE/EME/
# WebGL stay on. Header-only, same hook as the UA patch.
SRC_URI:append = " file://0003-qtwpe-low-resource-settings.patch"
