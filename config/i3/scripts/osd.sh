#!/usr/bin/env bash
# Volume / brightness keys with an on-screen bar (dunst). No sudo needed.
# usage: osd.sh vol-up|vol-down|mute|mic|bri-up|bri-down
bar() { local p=$1 n=$(( ($1 + 5) / 10 )); ((n>10)) && n=10
  printf '%s%s  %d%%' "$(printf '█%.0s' $(seq 1 $n) 2>/dev/null)" "$(printf '░%.0s' $(seq 1 $((10-n))) 2>/dev/null)" "$p"; }
show() { notify-send -a osd -u low -t 1200 -h string:x-dunst-stack-tag:osd "$1" "$2"; }
vol() { pactl get-sink-volume @DEFAULT_SINK@ | grep -oP '\d+(?=%)' | head -1; }
muted() { pactl get-sink-mute @DEFAULT_SINK@ | grep -q yes; }
bl=/sys/class/backlight/intel_backlight
setbri() { busctl call org.freedesktop.login1 /org/freedesktop/login1/session/auto \
  org.freedesktop.login1.Session SetBrightness ssu backlight intel_backlight "$1"; }

case "$1" in
  vol-up)   pactl set-sink-mute @DEFAULT_SINK@ 0
            [ "$(vol)" -lt 150 ] && pactl set-sink-volume @DEFAULT_SINK@ +5% ;;
  vol-down) pactl set-sink-volume @DEFAULT_SINK@ -5% ;;
  mute)     pactl set-sink-mute @DEFAULT_SINK@ toggle ;;
  mic)      pactl set-source-mute @DEFAULT_SOURCE@ toggle
            pactl get-source-mute @DEFAULT_SOURCE@ | grep -q yes && show "󰍭  Mic" "Muted" || show "󰍬  Mic" "On"
            exit ;;
  bri-up|bri-down)
            max=$(cat $bl/max_brightness); cur=$(cat $bl/brightness); step=$((max / 20))
            [ "$1" = bri-up ] && new=$((cur + step)) || new=$((cur - step))
            ((new > max)) && new=$max; ((new < max / 100)) && new=$((max / 100))
            setbri "$new"; show "󰃠  Brightness" "$(bar $((new * 100 / max)))"; exit ;;
esac
if muted; then show "󰝟  Volume" "Muted"; else show "󰕾  Volume" "$(bar "$(vol)")"; fi
