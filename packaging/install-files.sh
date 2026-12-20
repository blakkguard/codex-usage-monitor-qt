#!/bin/sh
set -eu
umask 022

project_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
stage=${1:?Pass the package staging directory}
package=codex-usage-widget

app_dir="$stage/usr/lib/$package"
icon_dir="$stage/usr/share/icons/hicolor/scalable/apps"

install -d -m 755 "$stage/usr/bin" "$app_dir/codex_usage_widget"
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
