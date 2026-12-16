#!/bin/bash
# 6_menu_script.sh - Menu-driven admin script (Section 4.6)
# Usage: ./6_menu_script.sh [target_dir]      (default: test_workspace)
#
# Safety features against accidental deletion/overwriting:
#  - delete only ONE regular file, inside TARGET_DIR only (.. and absolute paths rejected,
#    realpath check, symlinks rejected)
#  - blocks / and $HOME as target
#  - explicit "yes" confirmation before rm
#  - backups have a timestamp name and never overwrite an existing file

PROJECT_ROOT="$HOME/OS_Project/subproject1"
TARGET_DIR="${1:-$PROJECT_ROOT/test_workspace}"
BACKUP_DIR="$PROJECT_ROOT/backups"

check_target() {
    if [ ! -d "$TARGET_DIR" ]; then
        echo "Error: directory '$TARGET_DIR' not found."
        return 1
    fi
}

show_system_info() {
    echo "User: $(whoami) | Host: $(hostname) | Date: $(date)"
    echo "Disk (/):"; df -h / | tail -n 1
    free -h | grep "Mem:"
}

backup_target() {
    check_target || return 1
    mkdir -p "$BACKUP_DIR" || { echo "Error: cannot create $BACKUP_DIR"; return 1; }
    local out="$BACKUP_DIR/menu_backup_$(date +%Y%m%d_%H%M%S).tar.gz"
    if [ -e "$out" ]; then
        echo "Error: $out already exists, not overwriting."; return 1
    fi
    local root; root=$(realpath "$TARGET_DIR")
    if tar -czf "$out" -C "$(dirname "$root")" "$(basename "$root")"; then
        echo "Success: backup saved to $out"
    else
        rm -f "$out"
        echo "Error: backup operation failed."
        return 1
    fi
}

search_by_name() {
    check_target || return 1
    local pattern
    read -r -p "Enter filename pattern (e.g. *.txt): " pattern || return 1
    if [ -z "$pattern" ]; then echo "Error: empty pattern."; return 1; fi
    local results; results=$(find "$TARGET_DIR" -name "$pattern" 2>/dev/null)
    if [ -z "$results" ]; then echo "No files match '$pattern'."
    else echo "$results"; echo "Count: $(echo "$results" | wc -l)"; fi
}

search_text() {
    check_target || return 1
    local word
    read -r -p "Enter a word to search inside files: " word || return 1
    if [ -z "$word" ]; then echo "Error: empty word."; return 1; fi
    grep -rIn -- "$word" "$TARGET_DIR" | head -n 20
    [ "${PIPESTATUS[0]}" -eq 0 ] || echo "No matches for '$word'."
}

safe_cleanup() {
    check_target || return 1
    local root; root=$(realpath -m -- "$TARGET_DIR")
    if [[ "$root" == "/" || "$root" == "$(realpath -m -- "$HOME")" ]]; then
        echo "CRITICAL SAFETY BLOCK: cannot delete from system or home directory!"
        return 1
    fi
    local fname
    read -r -p "Enter relative file path inside $TARGET_DIR to delete: " fname || return 1
    if [ -z "$fname" ]; then echo "Error: empty name."; return 1; fi
    if [[ "$fname" == /* || "$fname" == *..* ]]; then
        echo "Rejected: absolute paths and '..' are not allowed."; return 1
    fi
    local fpath; fpath=$(realpath -m -- "$root/$fname")
    case "$fpath" in
        "$root"/*) ;;
        *) echo "Rejected: path is outside the target directory."; return 1 ;;
    esac
    if [ -L "$root/$fname" ]; then echo "Rejected: symbolic links are not deleted."; return 1; fi
    if [ ! -f "$fpath" ]; then echo "File does not exist (or is not a regular file)."; return 1; fi
    local confirm
    read -r -p "Are you sure you want to delete '$fpath'? (yes/no): " confirm || return 1
    if [ "$confirm" == "yes" ]; then
        if rm -v -- "$fpath"; then echo "Deleted."; else echo "Error: delete failed."; return 1; fi
    else
        echo "Deletion cancelled."
    fi
}

while true; do
    echo ""
    echo "=== Admin Automation Menu (Target: $TARGET_DIR) ==="
    echo "1) Display Quick System Info"
    echo "2) Create Dated Backup"
    echo "3) Search Files by Name Pattern"
    echo "4) Search Text Inside Files"
    echo "5) Safely Delete a Test File"
    echo "6) Exit"
    read -r -p "Select an option [1-6]: " CHOICE || { echo; echo "Input closed. Exiting..."; exit 0; }

    case "$CHOICE" in
        1) show_system_info ;;
        2) backup_target ;;
        3) search_by_name ;;
        4) search_text ;;
        5) safe_cleanup ;;
        6) echo "Exiting..."; exit 0 ;;
        *) echo "Invalid option. Enter a number from 1 to 6." ;;
    esac
done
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
