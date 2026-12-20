#!/bin/bash

SAFE_DIR="./perm_test"
mkdir -p "$SAFE_DIR"
touch "$SAFE_DIR/script_test.sh" "$SAFE_DIR/note_test.txt"

echo "--- Initial Permissions ---"
ls -l "$SAFE_DIR"

chmod 750 "$SAFE_DIR/script_test.sh"
chmod u=rw,g=r,o=r "$SAFE_DIR/note_test.txt"

echo "--- Updated Permissions After chmod ---"
ls -l "$SAFE_DIR"

echo "--- User and Group Information ---"
echo "Current User: $(whoami)"
id
groups
getent passwd "$USER"
getent group sudo
