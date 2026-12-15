#!/usr/bin/env bash
# Focus in a direction. If the current window is fullscreen, the next window opens fullscreen too.
dir="$1"
if i3-msg -t get_tree | jq -e '.. | objects | select(.focused == true) | .fullscreen_mode == 1' >/dev/null; then
  i3-msg -q "fullscreen disable; focus $dir; fullscreen enable"
else
  i3-msg -q "focus $dir"
fi
