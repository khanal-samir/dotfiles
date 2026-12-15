#!/usr/bin/env bash
# Link every folder in ./config into ~/.config (backs up anything already there).
set -e
dir="$(cd "$(dirname "$0")" && pwd)"
stamp=$(date +%Y%m%d-%H%M%S)
for src in "$dir"/config/*; do
  name=$(basename "$src"); dest="$HOME/.config/$name"
  if [ -e "$dest" ] && [ ! -L "$dest" ]; then mv "$dest" "$dest.bak-$stamp"; echo "backed up $dest"; fi
  ln -sfn "$src" "$dest"; echo "linked $name"
done
fc-cache -f >/dev/null 2>&1 || true
