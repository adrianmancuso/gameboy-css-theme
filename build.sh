#!/bin/sh
# Build one stylesheet per theme: the theme's @import first (CSS requires it), then the layout, then the theme.
cd "$(dirname "$0")"
for t in src/themes/*.css; do
  out="$(basename "$t")"
  { grep '^@import' "$t"; cat src/base.css; grep -v '^@import' "$t"; } > "$out"
done
