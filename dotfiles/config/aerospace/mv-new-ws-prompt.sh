#!/usr/bin/env bash
set -eu

aerospace=/opt/homebrew/bin/aerospace

# Capture the current window ID
window_id=$("$aerospace" list-windows --focused --format '%{window-id}') || exit 0

# Prompt for the desired workspace name
workspace_name=$(osascript \
  -e 'text returned of (display dialog "Move window to workspace:" default answer "" with title "AeroSpace")' \
  2>/dev/null \
) || exit 0

# Remove whitespace from name and exit if it's empty
workspace_name=$(printf '%s' "$workspace_name" | xargs)
[ -z "$workspace_name" ] && exit 0

# Do the deed
"$aerospace" move-node-to-workspace --window-id "$window_id" "$workspace_name"
"$aerospace" workspace "$workspace_name"
