#!/usr/bin/env bash
# Lock screen: your current wallpaper, blurred + darkened, on every monitor.
# Runs only when locking (xss-lock, power menu). The image is cached per wallpaper + monitor layout.
wall=$(readlink -f "$HOME/Pictures/wallpapers/.current")
geo=$(xrandr --listmonitors | awk 'NR>1 {print $3}')            # e.g. 2560/597x1440/336+0+0
root=$(xwininfo -root | awk '/Width:/ {w=$2} /Height:/ {h=$2} END {print w"x"h}')
cache="$HOME/.cache/i3lock"; mkdir -p "$cache"
img="$cache/$(echo "$wall $geo $root" | md5sum | cut -c1-12).png"

if [ ! -f "$img" ] && [ -f "$wall" ]; then
  args=(-size "$root" xc:'#1e1e2e')
  for g in $geo; do
    w=${g%%/*}; rest=${g#*x}; h=${rest%%/*}; off=${g#*+}; x=${off%+*}; y=${off#*+}
    args+=( \( "$wall" -resize "${w}x${h}^" -gravity center -extent "${w}x${h}"
               -scale 20% -blur 0x4 -scale 500% -fill '#11111b' -colorize 35%
            \) -gravity northwest -geometry "+$x+$y" -composite )
  done
  convert "${args[@]}" -depth 8 "$img" 2>/dev/null
  ls -t "$cache"/*.png 2>/dev/null | tail -n +6 | xargs -r rm -f   # keep the 5 newest
fi

[ "$1" = "--prepare" ] && { echo "$img"; exit; }   # build the image only, don't lock
# Catppuccin Mocha styled lock (i3lock-color), plain i3lock as fallback
opts=(
  --clock --indicator --radius=130 --ring-width=5
  --time-str="%H:%M" --date-str="%A, %d %B"
  --time-font="JetBrains Mono" --date-font="JetBrains Mono" --layout-font="JetBrains Mono"
  --verif-font="JetBrains Mono" --wrong-font="JetBrains Mono" --greeter-font="JetBrains Mono"
  --time-size=52 --date-size=16 --verif-size=18 --wrong-size=18 --greeter-size=16
  --time-color=cdd6f4ff --date-color=a6adc8ff --verif-color=89b4faff --wrong-color=f38ba8ff
  --inside-color=11111b99 --insidever-color=11111b99 --insidewrong-color=11111b99
  --ring-color=cba6f755 --ringver-color=89b4faff --ringwrong-color=f38ba8ff
  --line-uses-inside --separator-color=00000000
  --keyhl-color=cba6f7ff --bshl-color=f38ba8ff
  --verif-text="checking…" --wrong-text="wrong password" --noinput-text="empty" --lock-text="locking…"
  --greeter-text="type your password" --greeter-color=6c7086ff --greeter-pos="ix:iy+175"
  --pass-media-keys --pass-volume-keys --pass-screen-keys
)
if command -v i3lock-color >/dev/null && [ -f "$img" ]; then exec i3lock-color -i "$img" -c 1e1e2eff "${opts[@]}" "$@"
elif [ -f "$img" ]; then exec i3lock -i "$img" -c 1e1e2e "$@"; else exec i3lock -c 1e1e2e "$@"; fi
