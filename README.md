# Codex Usage Monitor

A compact desktop app for the five-hour and weekly Codex usage limits.

It reads local Codex data under `~/.codex`:

- Session snapshots under `sessions/`, with a fallback to `codex.rate_limits` events in `logs_2.sqlite`
- The most recently active desktop or CLI thread and model from `state_5.sqlite`

Refresh reads local data without making an API call. Usage figures reflect the last snapshot Codex saved locally.

## Behavior

- The small window stays above other windows, turn it off in settings.
- Closing or minimizing the window sends it to the tray instead of quitting.
- The tray icon tooltip shows the same time information.
- Right click the tray icon for Show Window, Refresh, Settings, and Exit.
- The arrow expands local context details.
- Settings controls the border, layout, theme, and autostart.
- Settings also controls whether closing minimizes to tray.
- Theme can be `System`, `Dark`, or `Light`.
- The layout can be horizontal or stacked.
- The tray icon always follows the system theme.
- The window and taskbar use the colored icon.
- Autostart is implemented through a desktop entry under `~/.config/autostart`.

## Requirements

- Python 3
- PySide6
- Codex CLI with local state under `~/.codex`
- A Qt/KDE Plasma desktop environment is recommended


## Install a package

### .deb

Replace `PACKAGE.deb` with the downloaded filename.

```bash
sudo apt install ./PACKAGE.deb
```

### RPM

Replace `PACKAGE.rpm` with the downloaded filename.

```bash
sudo dnf install ./PACKAGE.rpm
```

Start the app from the application menu under **Utilities**. If you previously
created a launcher pointing to a source checkout, move it out of
`~/.local/share/applications` (or the equivalent under `XDG_DATA_HOME`)
so the packaged launcher takes precedence.

To upgrade, exit the app from its tray menu and install the newer
package with the same command. The new version uses your existing settings.

### Build packages

- Run `./packaging/build-deb.sh 0.2.0` with `dpkg-deb` installed. The output goes to `dist/`.
- Run `./packaging/build-rpm.sh 0.2.0` with `rpmbuild` installed. The output goes to `dist/noarch/`.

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

Tested with KDE Plasma.
