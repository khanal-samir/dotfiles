#!/usr/bin/env bash
# Searchable i3 cheat sheet, built live from the Obsidian note.
note="$HOME/Documents/Obsidian/Reference/Commands/i3.md"
# If the note moved inside the vault, find it again
[ -f "$note" ] || note=$(find "$HOME/Documents/Obsidian" -path '*/Commands/i3.md' -print -quit)
[ -f "$note" ] || { notify-send "i3 keys" "Cheat sheet note i3.md not found in ~/Documents/Obsidian"; exit 1; }
theme="$HOME/.config/rofi/launchers/type-1/style-5.rasi"

awk -F'|' '
  /^## / { sec=substr($0,4); next }
  /^\|/ && NF>=4 {
    k=$2; a=$3
    gsub(/`|\*\*/,"",k); gsub(/\*\*|`/,"",a)
    gsub(/^ +| +$/,"",k); gsub(/^ +| +$/,"",a)
    if (k=="" || k=="Keys" || k ~ /^-+$/) next
    printf "%-30s  %-52s  %s\n", k, a, sec
  }' "$note" |
rofi -dmenu -i -no-custom -p "i3 keys" -mesg "Type to filter  ·  Esc to close" \
  -theme "$theme" \
  -theme-str 'window {width: 1050px;} listview {lines: 15;} mode-switcher {enabled: false;} element-icon {enabled: false;}' \
  >/dev/null
