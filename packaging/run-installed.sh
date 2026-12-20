#!/bin/sh
set -eu

cd /usr/lib/codex-usage-widget
export QT_QPA_PLATFORM="${QT_QPA_PLATFORM:-xcb}"
exec /usr/bin/python3 -Es -m codex_usage_widget "$@"
