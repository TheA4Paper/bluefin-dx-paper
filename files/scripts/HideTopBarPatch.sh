#!/usr/bin/env bash
set -euo pipefail

FILE="/usr/share/gnome-shell/extensions/hidetopbar@mathieu.bidon.ca/panelVisibilityManager.js"

if [[ ! -f "$FILE" ]]; then
  echo "File not found: $FILE" >&2
  exit 1
fi

# Create a backup before modifying
cp -n "$FILE" "${FILE}.bak"

# Replace occurrences even if indented or part of a larger line
sed -i 's/delta_y = -PanelBox\.height;/delta_y = -PanelBox.height-10;/g' "$FILE"

echo "Updated $FILE (backup at ${FILE}.bak)"
