#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
FILENAME="backup_${TIMESTAMP}.tar.gz"
FILEPATH="$BACKUP_DIR/$FILENAME"

tar -czf "$FILEPATH" "$1" 2>/dev/null
SIZE=$(du -sh "$FILEPATH" | awk '{print $1}')

echo "Backup created successfully!"
echo "Backup filename: $FILENAME"
echo "Backup size: $SIZE"
echo "$TIMESTAMP - SUCCESS - $FILENAME - $SIZE" >> "$BACKUP_DIR/backup.log"
