# argvus-launcher

**ARGVUS Launcher** is a universal Quickshell launcher with a local Rust search engine, themes and specialized GTK pickers for the ARGVUS desktop.

[![CI](https://github.com/argvus/argvus-launcher/actions/workflows/ci.yml/badge.svg)](https://github.com/argvus/argvus-launcher/actions/workflows/ci.yml)
[![Release](https://github.com/argvus/argvus-launcher/actions/workflows/release.yml/badge.svg)](https://github.com/argvus/argvus-launcher/actions/workflows/release.yml)
[![License](https://img.shields.io/badge/License-GPL--3.0-blue.svg)](LICENSE)
[![Language: Shell](https://img.shields.io/badge/Shell-POSIX-4EAA25?logo=gnubash&logoColor=white)](https://www.gnu.org/software/bash/)
[![Platform: Arch Linux | Wayland](https://img.shields.io/badge/platform-Arch%20Linux%20%7C%20Wayland-1793D1?logo=archlinux&logoColor=white)](https://archlinux.org/)
[![Pull requests](https://img.shields.io/github/issues-pr/argvus/argvus-launcher)](https://github.com/argvus/argvus-launcher/pulls)
[![Issues](https://img.shields.io/github/issues/argvus/argvus-launcher)](https://github.com/argvus/argvus-launcher/issues)
[![Last commit](https://img.shields.io/github/last-commit/argvus/argvus-launcher)](https://github.com/argvus/argvus-launcher/commits/main)
[![Docs](https://img.shields.io/badge/docs-project-blue)](./docs/)

This repository packages the launcher configuration, themes and menus. Its `src/`
tree is the payload; both PKGBUILDs (`packaging/arch/remote` and `packaging/arch/local`)
build it.

## Universal search

`argvus launcher` opens a panel for applications, windows, settings,
actions, projects, SSH, files and shortcut help. The TUI (`argvus launcher --tui`) runs as a Kitty panel on the layer-shell overlay layer, covering the whole monitor like the GTK Launcher; the TUI draws its 115 × 25 cell panel centred horizontally, and Hyprland blurs the background, taskbar included, when blur is enabled. Configure sources, priorities,
favorites and indexing with `argvus control-center launcher`. In every display
mode, choose All to search enabled sources or Files to search only files. The
disk index covers eligible names and paths in HOME or the configured folders.
It refreshes on demand. Recent files come from the XDG registry within that scope.
Application results can be ordered A–Z or by recent launcher activations in
Control Center; Recently opened is the default, while typed queries keep text
relevance as the primary ranking. **Open now** is disabled by default; enable it in Control Center to show current windows for an
empty query. The saved category still filters other results, and disabling the
Windows source hides this group. Application usage history is local and can be
cleared from the same settings page.
Preferences belong to `argvus config`, while the index is rebuildable cache.
The engine ships in the `argvus` master package; this package supplies QML,
the launcher entry point, theme templates and the existing specialized GTK pickers.
Rasi `--config` overrides are no longer accepted by the main launcher.

The launcher uses a compact TUI layout: monospaced text, aligned search and category controls, compact favorites and a separate help footer. Border thickness and rounding follow the active ARGVUS layout settings.

Control Center > Preferences > Launcher and Search offers three display modes: Classic (the current launcher), Windowed Grid (floating icon grid, default for new installations) and Fullscreen Grid (fullscreen GNOME-inspired grid on a native layer-shell surface). All modes share the same Rust engine and apply immediately from `/launcher/display_mode` without restarting the session. Search sources selected in Control Center are honored by all three modes: applications, windows, settings, actions, projects, SSH, files and help. Disabling a source removes it everywhere.

## Build and install

On Arch Linux or a compatible distribution:

```sh
sudo pacman -S --needed base-devel git shellcheck
make validate
make build
make install
```

`make build` creates a deterministic local source archive in
`build/artifacts/` and a package in `build/dist/`. `make install` requires
`sudo` and installs the one package found in that directory without a blanket
`--overwrite` rule.

For package metadata only:

```sh
make validate
makepkg -p packaging/arch/remote/PKGBUILD --printsrcinfo
```

See [packaging/arch/README.md](packaging/arch/README.md) for the difference
between local and release builds.

## Documentation

- [DEVELOPMENT.md](DEVELOPMENT.md) — layout, checks, and releases
- [CONTRIBUTING.md](https://github.com/argvus/.github/blob/main/CONTRIBUTING.md) — contribution workflow
- [SECURITY.md](https://github.com/argvus/.github/blob/main/SECURITY.md) — private vulnerability reports
- [Code of Conduct](https://github.com/argvus/.github/blob/main/policies/CODE_OF_CONDUCT.md) — community standards
- [AI usage policy](https://github.com/argvus/.github/blob/main/policies/IA_USAGE.md) — rules for AI-assisted contributions

## License

SPDX: `GPL-3.0-only`. See [LICENSE](LICENSE).
