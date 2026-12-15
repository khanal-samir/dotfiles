#!/usr/bin/env bash
# Claude + Codex usage for polybar: "  23 31   18 33" (5h% / week%). Reuses herdr's usage script.
N="$HOME/.local/share/pi-node/current/bin"; S="$HOME/.config/herdr/scripts/status-usage.mjs"
get() { PATH="$N:$PATH" timeout 20 node --disable-warning=MODULE_TYPELESS_PACKAGE_JSON "$S" "$1" 2>/dev/null |
  sed -E 's/^[A-Z]+ //; s/5h:([0-9]+)% wk:([0-9]+)%/\1·\2%/; s/—/-/'; }
c=$(get claude); x=$(get codex)
echo "%{F#FAB387} Claude%{F-} ${c:--}  %{F#A6E3A1} Codex%{F-} ${x:--}"
