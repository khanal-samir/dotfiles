#!/usr/bin/env bash
# Launch an app, but do nothing while the focused window is fullscreen.
# usage: launch.sh browser | launch.sh <command...>
i3-msg -t get_tree | jq -e '.. | objects | select(.focused == true) | .fullscreen_mode >= 1' >/dev/null && exit 0
[ "$1" = browser ] && exec gtk-launch "$(xdg-settings get default-web-browser)"
exec "$@"
