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

app_dir="$stage/usr/lib/$package"
icon_dir="$stage/usr/share/icons/hicolor/scalable/apps"

install -d -m 755 "$stage/DEBIAN" "$stage/usr/bin" "$app_dir/codex_usage_widget"
install -m 644 "$project_root"/codex_usage_widget/*.py "$app_dir/codex_usage_widget/"
install -m 755 "$project_root/packaging/run-installed.sh" "$app_dir/run.sh"
ln -s "../lib/$package/run.sh" "$stage/usr/bin/$package"

install -d -m 755 "$app_dir/icons/hicolor/scalable/apps" "$icon_dir" "$stage/usr/share/applications"
install -m 644 "$project_root"/icons/*.svg "$app_dir/icons/"
install -m 644 "$project_root/icons/hicolor/index.theme" "$app_dir/icons/hicolor/"
install -m 644 "$project_root/icons/hicolor/scalable/apps/$package-symbolic.svg" \
    "$app_dir/icons/hicolor/scalable/apps/"
install -m 644 "$project_root/icons/codex_usage_widget_color.svg" "$icon_dir/$package.svg"
install -m 644 "$project_root/packaging/$package.desktop" "$stage/usr/share/applications/"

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
