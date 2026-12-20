#!/bin/bash

ABS_BASE="$HOME/OS_Project/subproject1/test_workspace"
REL_SUB="docs"

if [ -d "$ABS_BASE" ]; then
    echo "Notice: Directory '$ABS_BASE' already exists."
else
    mkdir -p "$ABS_BASE/$REL_SUB" "$ABS_BASE/logs" "$ABS_BASE/temp"
    echo "Created main directory and 3 subdirectories."
fi

for FILE in "$ABS_BASE/$REL_SUB/file1.txt" "$ABS_BASE/$REL_SUB/file2.txt" "$ABS_BASE/temp/trash.tmp"; do
    if [ -f "$FILE" ]; then
        echo "Notice: File '$FILE' already exists."
    else
        touch "$FILE"
        echo "Created file: $FILE"
    fi
done

cp "$ABS_BASE/$REL_SUB/file1.txt" "$ABS_BASE/logs/file1_copy.txt"
mv "$ABS_BASE/$REL_SUB/file2.txt" "$ABS_BASE/$REL_SUB/file2_renamed.txt"

echo "--- Resulting Directory Structure ---"
tree "$ABS_BASE" 2>/dev/null || ls -R "$ABS_BASE"

if [ -f "$ABS_BASE/temp/trash.tmp" ]; then
    rm "$ABS_BASE/temp/trash.tmp"
    echo "Removed designated test file: trash.tmp"
fi
