#!/usr/bin/env bash
# Window picker grouped by workspace: "Workspace 1" then its windows, "Workspace 2" ...
# Enter on a window focuses it; Enter on a workspace header goes to that workspace.
# Runs only when you press the key.
theme="$HOME/.config/rofi/launchers/type-1/style-5.rasi"

# One TSV row per entry: kind, target, label, icon, focused
rows=$(i3-msg -t get_tree | jq -r '
  def wins: [recurse(.nodes[]?, .floating_nodes[]?) | select(.window != null)];
  def esc: gsub("&";"&amp;") | gsub("<";"&lt;") | gsub(">";"&gt;");
  [recurse(.nodes[]?) | select(.type=="output" and .name!="__i3")
   | .name as $out | recurse(.nodes[]?) | select(.type=="workspace") | . + {out: $out}]
  | sort_by(.num)[]
  | . as $ws | (wins) as $w
  | ["ws", $ws.name,
     "<b><span color=\"#cba6f7\">Workspace \($ws.name | esc)</span></b>   <span color=\"#6c7086\">\($ws.out) · \($w|length) window\(if ($w|length)==1 then "" else "s" end)</span>",
     "", "0"],
    ($w[] | (.window_properties.class // "?") as $c
     | ["win", (.id|tostring),
        "      <span color=\"#89b4fa\">\($c | sub("^dev\\.zed\\.";"") | ascii_downcase | esc)</span>   \((.name // "") | .[0:90] | esc)",
        ($c | ascii_downcase), (if .focused then "1" else "0" end)])
  | @tsv')

[ -z "$rows" ] && exit 0
sel=$(awk -F'\t' '$5=="1"{print NR-1; exit}' <<<"$rows")

pick=$(awk -F'\t' '{ printf "%s\0icon\x1f%s\n", $3, $4 }' <<<"$rows" |
  rofi -dmenu -i -no-custom -markup-rows -format i -selected-row "${sel:-0}" \
    -p "windows" -mesg "Enter to jump  ·  type to filter  ·  Esc to close" \
    -theme "$theme" \
    -theme-str 'window {width: 900px;} listview {lines: 14;} mode-switcher {enabled: false;} element-icon {enabled: true; size: 18px;}')

[ -z "$pick" ] && exit 0
IFS=$'\t' read -r kind target _ <<<"$(sed -n "$((pick + 1))p" <<<"$rows")"
if [ "$kind" = ws ]; then i3-msg -q "workspace \"$target\""; else i3-msg -q "[con_id=$target] focus"; fi
