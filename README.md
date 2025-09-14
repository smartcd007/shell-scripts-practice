# shell-scripts-practice

Small collection of shell scripts to practice automation.

## Scripts
- `scripts/hello.sh` — test
- `scripts/disk_usage.sh` — logs `df -h` to `logs/`
- `scripts/file_organizer.sh` — organizes files by extension
- `scripts/backup.sh` — create tar.gz backups and prune older than 30 days

## Usage
Make executable: `chmod +x scripts/*.sh`
Examples:
`./scripts/file_organizer.sh /path/to/folder`
`./scripts/backup.sh /path/to/dir`

