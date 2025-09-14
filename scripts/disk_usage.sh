#!/usr/bin/env bash
set -euo pipefail
IFS=$'\n\t'

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
logdir="$script_dir/../logs"
mkdir -p "$logdir"

ts="$(date +%Y-%m-%d_%H%M%S)"
echo "==== Disk usage at $ts ====" >> "$logdir/disk_usage.log"
df -h >> "$logdir/disk_usage.log"
echo >> "$logdir/disk_usage.log"
