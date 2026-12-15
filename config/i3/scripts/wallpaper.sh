#!/usr/bin/env bash
# Wallpaper picker with previews. Lists everything in ~/Pictures/wallpapers (and subfolders).
# usage: wallpaper.sh          -> open picker
#        wallpaper.sh restore  -> set the saved wallpaper (used at login)
#        wallpaper.sh random   -> random one
dir="$HOME/Pictures/wallpapers"; cur="$dir/.current"
set_wall() { feh --no-fehbg --bg-fill "$1" && ln -sfn "$1" "$cur"; }
case "$1" in
  restore) [ -e "$cur" ] && feh --no-fehbg --bg-fill "$cur"; exit ;;
  random)  set_wall "$(find "$dir" -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' \) | shuf -n1)"; exit ;;
esac
pick=$(find "$dir" -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) | sort |
  while read -r f; do printf '%s\0icon\x1f%s\n' "${f#$dir/}" "$f"; done |
  rofi -dmenu -i -show-icons -p "wallpaper" -theme "$HOME/.config/rofi/launchers/type-3/style-1.rasi" \
    -theme-str 'window {width: 1100px;} listview {columns: 4; lines: 3;} element {orientation: vertical;} element-icon {size: 140px;} element-text {horizontal-align: 0.5;}')
[ -n "$pick" ] && set_wall "$dir/$pick" && notify-send -a osd -t 1500 "󰸉  Wallpaper" "$(basename "$pick")"
