#!/bin/bash
set -euo pipefail
SOURCE="/mnt/primary/media/"
DEST="/mnt/backup/media/"
if ! mountpoint -q /mnt/primary || ! mountpoint -q /mnt/backup; then
    echo "Backup failed: Storage drive not mounted."
    exit 1
fi
echo "Backup started: $(date)"
rsync -avh -- "$SOURCE" "$DEST"
echo "Backup completed: $(date)"
