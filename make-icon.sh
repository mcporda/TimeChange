#!/bin/bash
# 由 AppIconView 渲染 1024 图标，生成 Resources/AppIcon.icns（需先 ./build.sh）
set -euo pipefail
cd "$(dirname "$0")"
WORK=$(mktemp -d)
SET="$WORK/AppIcon.iconset"
mkdir -p "$SET" Resources
~/Applications/TimeChange.app/Contents/MacOS/TimeChange --make-icon "$WORK/icon-1024.png"
for s in 16 32 128 256 512; do
  sips -z $s $s "$WORK/icon-1024.png" --out "$SET/icon_${s}x${s}.png" >/dev/null
  d=$((s * 2))
  sips -z $d $d "$WORK/icon-1024.png" --out "$SET/icon_${s}x${s}@2x.png" >/dev/null
done
iconutil -c icns "$SET" -o Resources/AppIcon.icns
cp "$WORK/icon-1024.png" docs/icon.png
rm -rf "$WORK"
echo "Resources/AppIcon.icns"
