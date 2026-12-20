#!/bin/sh
set -eu
umask 022

project_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
package=codex-usage-widget
version=${1:-0.2.0}
output_dir=${2:-"$project_root/dist"}

dpkg --validate-version "$version"
mkdir -p "$output_dir"

stage=$(mktemp -d)
trap 'rm -rf -- "$stage"' EXIT
chmod 755 "$stage"

"$project_root/packaging/install-files.sh" "$stage"
install -d -m 755 "$stage/DEBIAN"

cat > "$stage/DEBIAN/control" <<CONTROL
Package: $package
Version: $version
Section: utils
Priority: optional
Architecture: all
Maintainer: Andrew Watson <blakkguard@gmail.com>
Depends: python3 (>= 3.10), python3-pyside6.qtwidgets (>= 6.8), qt6-svg-plugins, qt6-qpa-plugins
Homepage: https://github.com/blakkguard/codex-usage-monitor-qt
Description: Desktop widget for local Codex usage limits
 Displays the five-hour and weekly Codex usage windows and the most recently
 active interactive thread from local Codex data.
CONTROL
chmod 644 "$stage/DEBIAN/control"

dpkg-deb --root-owner-group --build "$stage" "$output_dir"
