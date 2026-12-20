#!/bin/bash

SRC_DIR="test_workspace"
BACKUP_DIR="./backups"
RESTORE_DIR="./restored_selected"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

mkdir -p "$BACKUP_DIR" "$RESTORE_DIR"

if [ ! -d "$SRC_DIR" ]; then
    echo "Error: Source directory '$SRC_DIR' does not exist!"
    exit 1
fi

tar -czf "$ARCHIVE_NAME" "$SRC_DIR"
if [ $? -eq 0 ]; then
    echo "Success: Backup created at '$ARCHIVE_NAME'"
else
    echo "Error: Backup creation failed!"
    exit 1
fi

SELECTED_FILE="$SRC_DIR/docs/file1.txt"
tar -xzf "$ARCHIVE_NAME" -C "$RESTORE_DIR" "$SELECTED_FILE"
if [ $? -eq 0 ]; then
    echo "Success: Selected file restored into '$RESTORE_DIR':"
    ls -R "$RESTORE_DIR"
else
    echo "Error: Failed to restore selected file!"
    exit 1
fi
