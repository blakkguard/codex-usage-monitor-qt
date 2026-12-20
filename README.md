# Codex Usage Widget

A compact desktop widget for the five-hour and weekly Codex usage limits.

It reads local Codex data under `~/.codex`:

- Session snapshots under `sessions/`, with a fallback to `codex.rate_limits` events in `logs_2.sqlite`
- The most recently active desktop or CLI thread and model from `state_5.sqlite`

Refresh reads local data without making an API call. Usage figures reflect the last snapshot Codex saved locally.

## Behavior

- The small window stays above other windows, turn it off in settings.
- Closing or minimizing the window sends it to the tray instead of quitting.
- The tray icon tooltip shows the same time information.
- Right click the tray icon for Show Window, Refresh, Settings, and Exit.
- The arrow in the widget expands local context details.
- Settings controls border, widget layout, theme, and autostart.
- Settings also controls whether closing minimizes to tray.
- Theme can be `System`, `Dark`, or `Light`.
- The widget can be displayed horizontally or vertically stacked.
- The tray icon always follows the system theme.
- The main widget and taskbar icon use the colored icon automatically.
- Autostart is implemented through a desktop entry under `~/.config/autostart`.

## Requirements

- Python 3
- PySide6
- Codex CLI with local state under `~/.codex`
- A Qt/KDE Plasma desktop environment is recommended


## Install the Debian package

The package uses distro-provided PySide6 and Qt packages. On Ubuntu 26.04,
install the downloaded package with your graphical package installer or with APT:

```bash
sudo apt install ./codex-usage-widget_0.2.0_all.deb
```

Start **Codex Usage Widget** from the application menu. If you previously
created a launcher pointing to a source checkout, move that user launcher
out of `~/.local/share/applications` (or the equivalent under
`XDG_DATA_HOME`) so the packaged launcher can take precedence. Exit the
source instance from its tray menu before launching the installed copy.

Install a newer versioned `.deb` the same way to upgrade in place. The
package uses the existing per-user widget settings.

Build a package from this repository with
`./packaging/build-deb.sh 0.2.0`. It writes the package to `dist/` by default.
Use a higher version when building an update.

## Run from source

```bash
git clone https://github.com/blakkguard/codex-usage-monitor-qt.git
cd codex-usage-monitor-qt

python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt

./run.sh
```


## Compatibility

This app has only been tested in a Qt/KDE Plasma environment.

Known tested environment:

* KDE Plasma 6.7
* Qt-based desktop session
* Fedora 44 KDE

Ubuntu 26.04 GNOME was briefly tested in a virtual machine, but the widget did not look or behave correctly there.

For now, treat this as a Qt/KDE-tested app, not a polished cross-desktop Linux tray widget.

