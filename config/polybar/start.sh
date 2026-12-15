#!/usr/bin/env bash
# Start the saved theme (default: forest)
dir="$HOME/.config/polybar"
bash "$dir/launch.sh" --"$(cat "$dir/.current" 2>/dev/null || echo forest)"
