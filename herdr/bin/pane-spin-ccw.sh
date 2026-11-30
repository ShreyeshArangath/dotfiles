#!/usr/bin/env bash
# Swap the focused pane with its counter-clockwise neighbor in the tab layout.
set -euo pipefail
command -v jq >/dev/null || exit 0
command -v herdr >/dev/null || exit 0

layout="$(herdr pane layout --current 2>/dev/null)" || exit 0
fid="$(jq -r '.result.layout.focused_pane_id // empty' <<<"$layout")"
[[ -z "$fid" || "$fid" == "null" ]] && exit 0

rect="$(jq -r --arg id "$fid" '.result.layout.panes[] | select(.pane_id == $id) | .rect' <<<"$layout")"
rx="$(jq -r '.x' <<<"$rect")"
ry="$(jq -r '.y' <<<"$rect")"
rw="$(jq -r '.width' <<<"$rect")"
rh="$(jq -r '.height' <<<"$rect")"
area="$(jq -r '.result.layout.area' <<<"$layout")"
aw="$(jq -r '.width' <<<"$area")"
ah="$(jq -r '.height' <<<"$area")"

tol=2
touch_top=$(( ry <= tol ))
touch_bottom=$(( ry + rh >= ah - tol ))
touch_left=$(( rx <= tol ))
touch_right=$(( rx + rw >= aw - tol ))

dir=
if (( touch_top && !touch_bottom )); then
  dir=down
elif (( touch_bottom && !touch_top )); then
  if (( touch_right && !touch_left )); then
    dir=up
  elif (( touch_left && !touch_right )); then
    dir=right
  else
    dir=up
  fi
elif (( touch_left && !touch_right )); then
  dir=right
elif (( touch_right && !touch_left )); then
  dir=left
fi

if [[ -z "$dir" ]]; then
  for d in down left up right; do
    nid="$(herdr pane neighbor --direction "$d" --current 2>/dev/null | jq -r '.result.neighbor.pane_id // empty')"
    if [[ -n "$nid" && "$nid" != "null" ]]; then
      dir=$d
      break
    fi
  done
fi

[[ -z "$dir" ]] && exit 0
herdr pane swap --current --direction "$dir"