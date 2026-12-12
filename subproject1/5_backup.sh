cat <<'EOF' > 5_backup.sh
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
EOF
chmod +x 5_backup.sh && ./5_backup.sh
