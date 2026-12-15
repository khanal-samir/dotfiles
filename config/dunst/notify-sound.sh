#!/usr/bin/env bash

# Skip sound for volume/brightness popups
[ "$1" = "osd" ] && exit 0
echo "$(date) notification sound script called" >> /tmp/dunst-sound.log

for SOUND in \
  /usr/share/sounds/freedesktop/stereo/complete.oga \
  /usr/share/sounds/freedesktop/stereo/message.oga \
  /usr/share/sounds/freedesktop/stereo/bell.oga
do
  if [ -f "$SOUND" ]; then
    echo "$(date) playing $SOUND" >> /tmp/dunst-sound.log
    paplay "$SOUND" >/tmp/dunst-paplay.log 2>&1 &
    exit 0
  fi
done

echo "$(date) no sound file found" >> /tmp/dunst-sound.log
