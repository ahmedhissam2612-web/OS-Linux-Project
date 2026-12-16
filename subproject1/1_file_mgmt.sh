#!/bin/bash
# 1_file_mgmt.sh - Directory and file management (Section 4.1)

PROJECT_ROOT="$HOME/OS_Project/subproject1"
ABS_BASE="$PROJECT_ROOT/test_workspace"      # ABSOLUTE path
SUBDIRS=("docs" "logs" "temp")

echo "=== 1) Create directories using an ABSOLUTE path ==="
if [ -d "$ABS_BASE" ]; then
    echo "Directory $ABS_BASE already exists - reusing it."
else
    mkdir -p "$ABS_BASE" && echo "Created main directory: $ABS_BASE"
fi
# Subdirectories are always checked, even if the main directory existed
for d in "${SUBDIRS[@]}"; do
    if [ -d "$ABS_BASE/$d" ]; then
        echo "Subdirectory '$d' already exists - skipping."
    else
        mkdir -p "$ABS_BASE/$d" && echo "Created subdirectory: $d"
    fi
done

echo ""
echo "=== 2) Move into the workspace and use RELATIVE paths ==="
cd "$ABS_BASE" || { echo "Error: cannot enter $ABS_BASE"; exit 1; }
echo "Current directory (pwd): $(pwd)"

create_file() {   # create a file only if it does not exist
    if [ -e "$1" ]; then
        echo "File '$1' already exists - not recreating."
    else
        echo "$2" > "$1" && echo "Created '$1'"
    fi
}
create_file "docs/file1.txt" "sample content 1"
# do not recreate file2.txt if it was already renamed in a previous run
if [ -e "docs/file2_renamed.txt" ]; then
    echo "docs/file2_renamed.txt already exists - skipping creation of file2.txt."
else
    create_file "docs/file2.txt" "sample content 2"
fi
# file3.txt is created only if it was not already moved to temp/ in a previous run
if [ -e "temp/file3.txt" ]; then
    echo "temp/file3.txt already exists - skipping creation of file3.txt."
else
    create_file "docs/file3.txt" "sample content 3"
fi
create_file "temp/trash.tmp" "temporary data"

echo ""
echo "=== 3) Copy (relative path with ..) ==="
if [ -e "logs/file1_copy.txt" ]; then
    echo "logs/file1_copy.txt already exists - not overwriting."
else
    # inside docs/, '../logs' is a relative path to the sibling directory
    (cd docs && cp file1.txt ../logs/file1_copy.txt) && echo "Copied docs/file1.txt -> logs/file1_copy.txt"
fi

echo ""
echo "=== 4) Move and rename ==="
# 4a) MOVE a file to another directory
if [ -e "docs/file3.txt" ]; then
    if [ -e "temp/file3.txt" ]; then
        echo "Target temp/file3.txt exists - not overwriting."
    else
        mv -n docs/file3.txt temp/file3.txt && echo "Moved docs/file3.txt -> temp/file3.txt"
    fi
else
    echo "docs/file3.txt not found (already moved)."
fi
# 4b) RENAME a file (same directory, new name)
if [ -e "docs/file2.txt" ]; then
    if [ -e "docs/file2_renamed.txt" ]; then
        echo "Target docs/file2_renamed.txt exists - not overwriting."
    else
        mv -n docs/file2.txt docs/file2_renamed.txt && echo "Renamed file2.txt -> file2_renamed.txt"
    fi
else
    echo "docs/file2.txt not found (already renamed)."
fi

echo ""
echo "=== 5) Directory structure ==="
tree "$ABS_BASE" 2>/dev/null || ls -R "$ABS_BASE"

echo ""
echo "=== 6) Remove designated test file ==="
if [ -f "temp/trash.tmp" ]; then
    rm -v "temp/trash.tmp"      # only this one named test file inside our workspace
else
    echo "temp/trash.tmp does not exist - nothing to remove."
fi

#!/bin/bash
# 1_file_mgmt.sh - Directory and file management (Section 4.1)
 
PROJECT_ROOT="$HOME/OS_Project/subproject1"
ABS_BASE="$PROJECT_ROOT/test_workspace"      # ABSOLUTE path
SUBDIRS=("docs" "logs" "temp")
 
echo "=== 1) Create directories using an ABSOLUTE path ==="
if [ -d "$ABS_BASE" ]; then
    echo "Directory $ABS_BASE already exists - reusing it."
else
    mkdir -p "$ABS_BASE" && echo "Created main directory: $ABS_BASE"
fi
# Subdirectories are always checked, even if the main directory existed
for d in "${SUBDIRS[@]}"; do
    if [ -d "$ABS_BASE/$d" ]; then
        echo "Subdirectory '$d' already exists - skipping."
    else
        mkdir -p "$ABS_BASE/$d" && echo "Created subdirectory: $d"
    fi
done
 
echo ""
echo "=== 2) Move into the workspace and use RELATIVE paths ==="
cd "$ABS_BASE" || { echo "Error: cannot enter $ABS_BASE"; exit 1; }
echo "Current directory (pwd): $(pwd)"
 
create_file() {   # create a file only if it does not exist
    if [ -e "$1" ]; then
        echo "File '$1' already exists - not recreating."
    else
        echo "$2" > "$1" && echo "Created '$1'"
    fi
}
create_file "docs/file1.txt" "sample content 1"
# do not recreate file2.txt if it was already renamed in a previous run
if [ -e "docs/file2_renamed.txt" ]; then
    echo "docs/file2_renamed.txt already exists - skipping creation of file2.txt."
else
    create_file "docs/file2.txt" "sample content 2"
fi
create_file "temp/trash.tmp" "temporary data"
 
echo ""
echo "=== 3) Copy (relative path with ..) ==="
if [ -e "logs/file1_copy.txt" ]; then
    echo "logs/file1_copy.txt already exists - not overwriting."
else
    # inside docs/, '../logs' is a relative path to the sibling directory
    (cd docs && cp file1.txt ../logs/file1_copy.txt) && echo "Copied docs/file1.txt -> logs/file1_copy.txt"
fi
 
echo ""
echo "=== 4) Move / rename ==="
if [ -e "docs/file2.txt" ]; then
    if [ -e "docs/file2_renamed.txt" ]; then
        echo "Target docs/file2_renamed.txt exists - not overwriting."
    else
        mv -n docs/file2.txt docs/file2_renamed.txt && echo "Renamed file2.txt -> file2_renamed.txt"
    fi
else
    echo "docs/file2.txt not found (already renamed)."
fi
 
echo ""
echo "=== 5) Directory structure ==="
tree "$ABS_BASE" 2>/dev/null || ls -R "$ABS_BASE"
 
echo ""
echo "=== 6) Remove designated test file ==="
if [ -f "temp/trash.tmp" ]; then
    rm -v "temp/trash.tmp"      # only this one named test file inside our workspace
else
    echo "temp/trash.tmp does not exist - nothing to remove."
fi
 #!/bin/bash

ABS_BASE="$HOME/OS_Project/subproject1/test_workspace"
REL_SUB="docs"

if [ -d "$ABS_BASE" ]; then
    echo "Directory $ABS_BASE already exists."
else
    mkdir -p "$ABS_BASE/$REL_SUB" "$ABS_BASE/logs" "$ABS_BASE/temp"
    echo "Created main directory and 3 subdirectories."
fi

touch "$ABS_BASE/$REL_SUB/file1.txt" "$ABS_BASE/$REL_SUB/file2.txt" "$ABS_BASE/temp/trash.tmp"

cp "$ABS_BASE/$REL_SUB/file1.txt" "$ABS_BASE/logs/file1_copy.txt"
mv "$ABS_BASE/$REL_SUB/file2.txt" "$ABS_BASE/$REL_SUB/file2_renamed.txt"

echo "--- Directory Structure ---"
tree "$ABS_BASE" 2>/dev/null || ls -R "$ABS_BASE"

if [ -f "$ABS_BASE/temp/trash.tmp" ]; then
    rm "$ABS_BASE/temp/trash.tmp"
    echo "Removed designated test file: trash.tmp"
fi
