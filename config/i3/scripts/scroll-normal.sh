#!/usr/bin/env bash

for id in $(xinput list | grep -iE 'touchpad|mouse' | sed -n 's/.*id=\([0-9]\+\).*/\1/p'); do
  xinput set-prop "$id" "libinput Natural Scrolling Enabled" 1 2>/dev/null
done
