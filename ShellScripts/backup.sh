#!/bin/bash

# Author: Yash

if [ -z "$1" ]; then
    echo "Error: Please provide a source folder."
    echo "Usage: ./ShellScripts/backup.sh <source_folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Source folder does not exist."
    exit 1
fi

SOURCE_DIR=$(realpath "$1")
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"
LOG_FILE="$(dirname "$0")/backup.log"

mkdir -p "$BACKUP_DIR"

if tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"; then
    SIZE=$(du -h "$BACKUP_FILE" | cut -f1)
    echo "Backup created successfully."
    echo "Backup file: $BACKUP_FILE"
    echo "Backup size: $SIZE"
    echo "$(date '+%Y-%m-%d %H:%M:%S') | SUCCESS | $BACKUP_FILE | $SIZE" >> "$LOG_FILE"
else
    echo "Backup failed."
    echo "$(date '+%Y-%m-%d %H:%M:%S') | FAILED | $SOURCE_DIR" >> "$LOG_FILE"
    exit 1
fi
