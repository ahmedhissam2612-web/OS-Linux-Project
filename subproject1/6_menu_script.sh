cat <<'EOF' > 6_menu_script.sh
#!/bin/bash

TARGET_DIR="${1:-./test_workspace}"

show_system_info() {
    echo "User: $(whoami) | Host: $(hostname) | Date: $(date)"
    free -h | grep "Mem:"
}

backup_target() {
    if [ ! -d "$TARGET_DIR" ]; then
        echo "Error: Directory '$TARGET_DIR' not found."
        return 1
    fi
    mkdir -p ./backups
    OUT="./backups/menu_backup_$(date +%Y%m%d_%H%M%S).tar.gz"
    tar -czf "$OUT" "$TARGET_DIR"
    if [ $? -eq 0 ]; then
        echo "Success: Backup saved to $OUT"
    else
        echo "Error: Backup operation failed."
    fi
}

search_in_target() {
    if [ ! -d "$TARGET_DIR" ]; then
        echo "Error: Directory '$TARGET_DIR' not found."
        return 1
    fi
    read -p "Enter filename pattern (e.g., *.txt): " PATTERN
    find "$TARGET_DIR" -name "$PATTERN"
}

safe_cleanup() {
    if [[ "$TARGET_DIR" == "/" || "$TARGET_DIR" == "$HOME" ]]; then
        echo "CRITICAL SAFETY BLOCK: Cannot delete system or home directory!"
        return 1
    fi
    read -p "Enter relative file path inside $TARGET_DIR to delete safely: " FNAME
    FILE_PATH="$TARGET_DIR/$FNAME"
    if [ -f "$FILE_PATH" ]; then
        read -p "Are you sure you want to delete '$FILE_PATH'? (yes/no): " CONFIRM
        if [ "$CONFIRM" == "yes" ]; then
            rm -v "$FILE_PATH"
        else
            echo "Deletion cancelled."
        fi
    else
        echo "File does not exist."
    fi
}

while true; do
    echo ""
    echo "=== Admin Automation Menu (Target: $TARGET_DIR) ==="
    echo "1) Display Quick System Info"
    echo "2) Create Dated Backup"
    echo "3) Search Files by Pattern"
    echo "4) Safely Delete a Test File"
    echo "5) Exit"
    read -p "Select an option [1-5]: " CHOICE

    case $CHOICE in
        1) show_system_info ;;
        2) backup_target ;;
        3) search_in_target ;;
        4) safe_cleanup ;;
        5) echo "Exiting..."; exit 0 ;;
        *) echo "Invalid option. Enter 1-5." ;;
    esac
done
EOF
chmod +x 6_menu_script.sh && ./6_menu_script.sh ./test_workspace
