#!/data/data/com.termux/files/usr/bin/bash

SRC_DIR="/storage/emulated/0/Download/fonts.v3"
DST_DIR="/storage/emulated/0/Download/fonts.v3/convert"
FONTFORGE="/data/data/com.termux/files/usr/bin/fontforge"

for otf in "$SRC_DIR"/*.otf; do
  base=$(basename "$otf" .otf)
  "$FONTFORGE" -lang=ff -c "Open('$otf'); Generate('$DST_DIR/${base}.ttf')" || echo "Failed: $otf"
done
