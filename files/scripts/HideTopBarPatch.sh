#!/usr/bin/env bash
set -euo pipefail

file="/usr/share/gnome-shell/extensions/hidetopbar@mathieu.bidon.ca/panelVisibilityManager.js"
target="delta_y = -PanelBox.height;"
replacement="delta_y = -PanelBox.height-10;"

if [ ! -f "$file" ]; then
  echo "File not found: $file" >&2
  exit 1
fi

python3 - "$file" "$target" "$replacement" <<'EOF'
import sys

path, target, replacement = sys.argv[1:4]

with open(path, "r", encoding="utf-8") as f:
    content = f.read()

if target not in content:
    sys.exit(1)

updated = content.replace(target, replacement, 1)

with open(path, "w", encoding="utf-8") as f:
    f.write(updated)
EOF
