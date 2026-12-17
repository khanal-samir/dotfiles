#!/usr/bin/env bash
# Lock screen: your current wallpaper, blurred + darkened, on every monitor.
# Runs only when locking (xss-lock, power menu). The image is cached per wallpaper + monitor layout.
wall=$(readlink -f "$HOME/Pictures/wallpapers/.current")
geo=$(xrandr --listmonitors | awk 'NR>1 {print $3}')            # e.g. 2560/597x1440/336+0+0
root=$(xwininfo -root | awk '/Width:/ {w=$2} /Height:/ {h=$2} END {print w"x"h}')
cache="$HOME/.cache/i3lock"; mkdir -p "$cache"
img="$cache/$(echo "$wall $geo $root" | md5sum | cut -c1-12).png"

if [ ! -f "$img" ] && [ -f "$wall" ]; then
  icon="Iosevka-Nerd-Font-Complete"; font="JetBrains-Mono-Medium"
  args=(-size "$root" xc:'#1e1e2e')
  for g in $geo; do
    w=${g%%/*}; rest=${g#*x}; h=${rest%%/*}; off=${g#*+}; x=${off%+*}; y=${off#*+}
    fs=$(( h / 40 ))
    args+=( \( "$wall" -resize "${w}x${h}^" -gravity center -extent "${w}x${h}"
               -scale 20% -blur 0x4 -scale 500% -fill '#11111b' -colorize 35%
               -font "$icon" -fill '#cba6f7' -pointsize $(( fs * 3 )) -annotate +0-$(( fs * 2 )) $'\uf023'
               -font "$font" -fill '#cdd6f4' -pointsize $fs -annotate +0+$(( fs * 2 )) 'Type your password to unlock'
            \) -gravity northwest -geometry "+$x+$y" -composite )
  done
  convert "${args[@]}" "$img" 2>/dev/null
  ls -t "$cache"/*.png 2>/dev/null | tail -n +6 | xargs -r rm -f   # keep the 5 newest
fi

[ "$1" = "--prepare" ] && { echo "$img"; exit; }   # build the image only, don't lock
if [ -f "$img" ]; then exec i3lock -i "$img" -c 1e1e2e "$@"; else exec i3lock -c 1e1e2e "$@"; fi
