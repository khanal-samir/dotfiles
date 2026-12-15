#!/usr/bin/env bash
# Pick an Alacritty color theme. Open terminals update instantly.
A="$HOME/.config/alacritty"
top="forest oceanic_next terafox Mariana material_theme nordic nord everforest_dark kanagawa_wave catppuccin_mocha rose_pine_moon rigel iceberg github_dark_dimmed tokyo_night"
list() { for t in $top; do echo "★ $t"; done
         ls "$A/themes" | sed 's/\.toml$//' | grep -vxF -f <(tr ' ' '\n' <<<"$top") | sed 's/^/  /'; }
cur=$(head -c 0 /dev/null; cat "$A/.current" 2>/dev/null || echo forest)
pick=$(list | rofi -dmenu -i -p "terminal theme" -mesg "now: $cur   ·   ★ = matches your bar" \
  -theme "$HOME/.config/rofi/launchers/type-1/style-5.rasi" \
  -theme-str 'mode-switcher {enabled: false;} element-icon {enabled: false;} listview {lines: 12;}' | sed 's/^[★ ]*//')
[ -n "$pick" ] && [ -f "$A/themes/$pick.toml" ] || exit 0
cp "$A/themes/$pick.toml" "$A/theme.toml"; echo "$pick" > "$A/.current"
touch "$A/alacritty.toml"
notify-send -a osd -t 1500 "  Terminal theme" "$pick"
