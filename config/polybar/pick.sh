#!/usr/bin/env bash
# Polybar theme picker (Alt+t). Remembers your choice across reboots.
dir="$HOME/.config/polybar"
choice=$(printf '%s\n' blocks colorblocks cuts docky forest grayblocks hack material panels pwidgets shades shapes |
  rofi -dmenu -i -p "Bar theme" -theme ~/.config/rofi/launcher.rasi)
[ -z "$choice" ] && exit 0
echo "$choice" > "$dir/.current"
bash "$dir/launch.sh" --"$choice"
