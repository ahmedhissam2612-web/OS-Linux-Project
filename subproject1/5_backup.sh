#!/bin/bash
# 5_backup.sh - Automated backup and selective restore (Section 4.5)
# Usage: ./5_backup.sh [source_dir] [file_to_restore_relative_to_source]

PROJECT_ROOT="$HOME/OS_Project/subproject1"
SRC_DIR="${1:-$PROJECT_ROOT/test_workspace}"
RESTORE_FILE="${2:-docs/file1.txt}"
BACKUP_DIR="$PROJECT_ROOT/backups"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"
RESTORE_DIR="$PROJECT_ROOT/restored_files/$TIMESTAMP"

# 1) missing source directory
if [ ! -d "$SRC_DIR" ]; then
    echo "Error: source directory '$SRC_DIR' does not exist! (run 1_file_mgmt.sh first)"
    exit 1
fi
mkdir -p "$BACKUP_DIR" || { echo "Cannot create $BACKUP_DIR"; exit 1; }

# 2) never overwrite an existing backup
if [ -e "$ARCHIVE" ]; then
    echo "Error: $ARCHIVE already exists. Wait one second and retry."
    exit 1
fi

# 3) create backup
BASENAME=$(basename "$SRC_DIR")
if tar -czf "$ARCHIVE" -C "$(dirname "$SRC_DIR")" "$BASENAME"; then
    echo "SUCCESS: backup created: $ARCHIVE"
else
    echo "FAILED: backup could not be created."
    rm -f "$ARCHIVE"
    exit 1
fi

echo ""
echo "--- Archive contents ---"
tar -tzf "$ARCHIVE"

# 4) restore ONE selected file
MEMBER="$BASENAME/$RESTORE_FILE"
mkdir -p "$RESTORE_DIR" || exit 1
echo ""
if tar -tzf "$ARCHIVE" | grep -qx "$MEMBER"; then
    if tar -xzf "$ARCHIVE" -C "$RESTORE_DIR" "$MEMBER"; then
        echo "SUCCESS: restored only '$MEMBER' into $RESTORE_DIR"
        ls -R "$RESTORE_DIR"
    else
        echo "FAILED: restore of '$MEMBER' failed."
        exit 1
    fi
else
    echo "FAILED: '$MEMBER' is not inside the archive."
    exit 1
fi
#!/bin/bash

SRC_DIR="./test_workspace"
BACKUP_DIR="./backups"
RESTORE_DIR="./restored_files"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

mkdir -p "$BACKUP_DIR" "$RESTORE_DIR"

if [ ! -d "$SRC_DIR" ]; then
    echo "Error: Source directory '$SRC_DIR' does not exist!"
    exit 1
fi

tar -czf "$ARCHIVE_NAME" "$SRC_DIR"
if [ $? -eq 0 ]; then
    echo "Backup created successfully: $ARCHIVE_NAME"
else
    echo "Backup failed!"
    exit 1
fi

tar -xzf "$ARCHIVE_NAME" -C "$RESTORE_DIR"
if [ $? -eq 0 ]; then
    echo "Restore test successful into $RESTORE_DIR:"
    ls -R "$RESTORE_DIR"
else
    echo "Restore failed!"
fi
