#!/usr/bin/env bash
# Claude + Codex usage for polybar (5h% · week%). Reuses herdr's usage script.
# A provider with no data (not logged in, offline, error) is hidden. Nothing at all -> module hidden.
N="$HOME/.local/share/pi-node/current/bin"; S="$HOME/.config/herdr/scripts/status-usage.mjs"
get() {  # prints "24·32%" (or "~24·32%" for estimated) or nothing
  local out; out=$(PATH="$N:$PATH" timeout 20 node --disable-warning=MODULE_TYPELESS_PACKAGE_JSON "$S" "$1" 2>/dev/null)
  [[ $out =~ (~?)5h:([0-9]+)%\ wk:([0-9]+)% ]] && echo "${BASH_REMATCH[1]}${BASH_REMATCH[2]}·${BASH_REMATCH[3]}%"
}
IC=$'\uf2db'; IX=$'\uf121'
c=$(get claude); x=$(get codex); parts=()
[ -n "$c" ] && parts+=("%{F#FAB387}$IC Claude%{F-} $c")
[ -n "$x" ] && parts+=("%{F#A6E3A1}$IX Codex%{F-} $x")
[ ${#parts[@]} -eq 0 ] && { echo; exit 0; }
printf '%s' "${parts[0]}"; [ -n "${parts[1]}" ] && printf '  %s' "${parts[1]}"
printf '  %%{F#45475A}|%%{F-}\n'
