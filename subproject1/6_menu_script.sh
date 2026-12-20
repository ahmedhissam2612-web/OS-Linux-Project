#!/bin/bash

TARGET_DIR="${1:-./test_workspace}"

show_system_info() {
    echo "User: $(whoami) | Host: $(hostname) | Date: $(date)"
    free -h | grep "Mem:"
}

backup_target() {
    if [ ! -d "$TARGET_DIR" ]; then
        echo "Error: Target directory '$TARGET_DIR' does not exist."
        return 1
    fi
    mkdir -p ./backups
    OUT="./backups/menu_backup_$(date +%Y%m%d_%H%M%S).tar.gz"
    tar -czf "$OUT" "$TARGET_DIR"
    if [ $? -eq 0 ]; then
        echo "Success: Backup saved to '$OUT'"
    else
        echo "Error: Backup operation failed."
    fi
}

search_in_target() {
    if [ ! -d "$TARGET_DIR" ]; then
        echo "Error: Target directory '$TARGET_DIR' does not exist."
        return 1
    fi
    read -p "Enter filename pattern to search (e.g., *.txt): " PATTERN
    if [ -z "$PATTERN" ]; then
        echo "Error: Pattern cannot be empty."
        return 1
    fi
    find "$TARGET_DIR" -name "$PATTERN"
}

safe_cleanup() {
    if [[ "$TARGET_DIR" == "/" || "$TARGET_DIR" == "$HOME" || "$TARGET_DIR" == "." ]]; then
        echo "CRITICAL SAFETY BLOCK: Operation not permitted on '$TARGET_DIR'."
        return 1
    fi

    read -p "Enter relative file path inside '$TARGET_DIR' to delete: " REL_FILE
    FILE_PATH="$TARGET_DIR/$REL_FILE"

    if [[ "$REL_FILE" == *".."* ]]; then
        echo "CRITICAL SAFETY BLOCK: Path traversal ('..') is forbidden."
        return 1
    fi

    if [ -f "$FILE_PATH" ]; then
        read -p "Confirm permanent deletion of '$FILE_PATH'? (yes/no): " CONFIRM
        if [ "$CONFIRM" == "yes" ]; then
            rm -v "$FILE_PATH"
            if [ $? -eq 0 ]; then
                echo "Success: File deleted."
            else
                echo "Error: Could not delete file."
            fi
        else
            echo "Operation cancelled by user."
        fi
    else
        echo "Error: File '$FILE_PATH' does not exist."
    fi
}

while true; do
    echo ""
    echo "=============================================="
    echo "  Linux Admin Menu (Target: $TARGET_DIR)"
    echo "=============================================="
    echo "1) Display Quick System Info"
    echo "2) Create Timestamped Backup"
    echo "3) Search Files by Pattern"
    echo "4) Safely Delete a Test File"
    echo "5) Exit"
    read -p "Choose an option [1-5]: " CHOICE

    case $CHOICE in
        1) show_system_info ;;
        2) backup_target ;;
        3) search_in_target ;;
        4) safe_cleanup ;;
        5) echo "Exiting program..."; exit 0 ;;
        *) echo "Invalid choice. Please enter a number from 1 to 5." ;;
    esac
done
