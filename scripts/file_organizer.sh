#!/usr/bin/env bash
set -euo pipefail
IFS=$'\n\t'

# Usage: ./file_organizer.sh /path/to/dir
dir="${1:-.}"
dir="$(cd "$dir" && pwd)" || { echo "Invalid dir: $dir"; exit 1; }

# iterate only top-level files (no recursion)
for filepath in "$dir"/*; do
  [ -f "$filepath" ] || continue
  filename="$(basename "$filepath")"
  name="${filename%.*}"
  ext="${filename##*.}"

  # if there's no '.' then treat as noext
  if [ "$name" = "$ext" ]; then
    ext=""
  fi

  destdir="$dir/${ext:-noext}"
  mkdir -p "$destdir"

  if [ -e "$destdir/$filename" ]; then
    ts="$(date +%Y%m%d%H%M%S)"
    if [ -n "$ext" ]; then
      mv "$filepath" "$destdir/${name}_$ts.$ext"
    else
      mv "$filepath" "$destdir/${name}_$ts"
    fi
  else
    mv "$filepath" "$destdir/"
  fi
done
