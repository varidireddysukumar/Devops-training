#!/usr/bin/env bash

set -euo pipefail
SOURCE_DIR="$HOME/DEVOPS-TRAINING/day13/project-data"
BACKUP_DIR="$HOME/DEVOPS-TRAINING/day13/backups"
TIMESTAMP="$(date +'%Y-%m-%d_%H-%M-%S')"
BACKUP_FILE="$BACKUP_DIR/project-data_$TIMESTAMP.ZIP"
if [[ ! -d "$SOURCE_DIR" ]]; then
     echo "ERROR:folder not found"
     exit 1
fi

mkdir -p "$BACKUP_DIR"

(
    cd "$(dirname "$SOURCE_DIR")"
    zip -r "$BACKUP_FILE" "$(basename "$SOURCE_DIR")"
)

echo "BACKUP SUCCESSFUL: $BACKUP_FILE"

