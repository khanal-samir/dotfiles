#!/usr/bin/env bash
# Open the default browser, but do nothing while the focused window is fullscreen.
i3-msg -t get_tree | jq -e '.. | objects | select(.focused == true) | .fullscreen_mode >= 1' >/dev/null && exit 0
exec gtk-launch "$(xdg-settings get default-web-browser)"
