#!/bin/bash

# Author: Himanshu Sahu

if [ $# -ne 1 ]; then
    echo "Usage: ./backup.sh <source-folder>"
    exit 1
fi

SOURCE="$1"

if [ ! -d "$SOURCE" ]; then
    echo "Error: Source folder does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
FOLDER_NAME=$(basename "$SOURCE")
ARCHIVE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"
LOG="$BACKUP_DIR/backup.log"

if tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE")" "$FOLDER_NAME"; then
    SIZE=$(du -h "$ARCHIVE" | cut -f1)
    echo "Backup generated successfully!"
    echo "Backup file: $ARCHIVE"
    echo "Backup size: $SIZE"
    echo "$TIMESTAMP SUCCESS $ARCHIVE $SIZE" >> "$LOG"
else
    echo "Error: Backup failed."
    echo "$TIMESTAMP FAILED $SOURCE" >> "$LOG"
    exit 1
fi
