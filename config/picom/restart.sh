#!/bin/sh
# Restart picom cleanly (used at login and after monitor changes).
pkill -x picom; while pgrep -x picom >/dev/null; do sleep 0.2; done
exec picom --config "$HOME/.config/picom/picom.conf"
