#!/usr/bin/env bash
# Power menu (Tokyo Night) — opened from the bar's power icon or Alt+Shift+x

lock="󰌾  Lock"
suspend="󰤄  Sleep"
logout="󰍃  Log out"
reboot="󰜉  Restart"
shutdown="󰐥  Shut down"

choice=$(printf '%s\n' "$lock" "$suspend" "$logout" "$reboot" "$shutdown" |
  rofi -dmenu -i -p "Power" -theme ~/.config/rofi/powermenu.rasi)

case "$choice" in
  "$lock")     i3lock -c 1a1b26 ;;
  "$suspend")  systemctl suspend ;;
  "$logout")   i3-msg exit ;;
  "$reboot")   systemctl reboot ;;
  "$shutdown") systemctl poweroff ;;
esac
