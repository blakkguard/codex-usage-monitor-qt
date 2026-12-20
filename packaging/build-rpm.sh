#!/bin/sh
set -eu
umask 022

project_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
package=codex-usage-widget
version=${1:-0.2.0}
output_dir=${2:-"$project_root/dist"}

if ! printf '%s\n' "$version" | grep -Exq '[0-9]+\.[0-9]+\.[0-9]+'; then
    printf '%s\n' 'Use an RPM version in major.minor.patch format.' >&2
    exit 1
fi
mkdir -p "$output_dir"
output_dir=$(CDPATH= cd -- "$output_dir" && pwd)

topdir=$(mktemp -d)
trap 'rm -rf -- "$topdir"' EXIT
mkdir "$topdir/SOURCES"

source_name="$package-$version"
tar -C "$project_root" --exclude=__pycache__ --exclude='*.pyc' \
    --transform="s,^,$source_name/," \
    -czf "$topdir/SOURCES/$source_name.tar.gz" \
    codex_usage_widget icons packaging/install-files.sh \
    packaging/run-installed.sh packaging/codex-usage-widget.desktop

rpmbuild -bb --define "_topdir $topdir" --define "_rpmdir $output_dir" \
    --define "_rpmformat 4" --define "widget_version $version" \
    "$project_root/packaging/$package.spec"
