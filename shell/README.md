# Cosmic Surf shell

The browser app itself: a Qt6/QML shell using qml-asteroid
components, with a start page, address/history/bookmarks, an
offline error page and zoom. Package `asteroid-cosmic-surf`,
D-Bus `org.asteroid.cosmicsurf`.

It also contains `org.asteroid.webview`, a small wrapper so
other AsteroidOS apps can embed web content with the same
chrome. See `examples/webview-example/` for how to use it.

Layout notes:

- Start page and address screen follow the launcher/settings
  list pattern (`PageHeader`, `ListItem`, `LayerStack`).
- Browsing chrome is bare `IconButton`s over a gradient scrim.
- Sizing is all `Dims`-based, with round/square adaptation via
  `DeviceSpecs.hasRoundScreen`. Nothing is tuned to one watch.
- One tab, one web process. History (30), bookmarks (50) and
  the last URL are stored locally with `Qt.labs.settings`.
- Bare hosts get `https://`, anything else is a DuckDuckGo
  search. Other apps can open a page here through the
  `org.asteroid.cosmicsurf` D-Bus `OpenUrl` call or the
  http/https URL handler.

Status: the shell builds and cross-compiles to an IPK. The
engine builds in CI for armv7 and x86; the engine has rendered
real pages in the emulator, the full shell + engine together
still needs a real watch to verify properly.
