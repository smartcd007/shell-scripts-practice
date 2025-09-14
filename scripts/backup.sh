#!/usr/bin/env bash
set -euo pipefail
IFS=$'\n\t'

# Usage: ./backup.sh /path/to/source
SRC="${1:-$HOME}"  # default to $HOME if not provided
backup_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/../backups" && pwd)"
mkdir -p "$backup_dir"

ts="$(date +%Y%m%d_%H%M%S)"
archive="$backup_dir/backup-$ts.tar.gz"

# create compressed archive (archiveing the basename from the parent dir)
tar -czf "$archive" -C "$(dirname "$SRC")" "$(basename "$SRC")"

# keep backups for 30 days (delete older)
find "$backup_dir" -type f -name 'backup-*.tar.gz' -mtime +30 -print -delete

echo "Backup created: $archive"
