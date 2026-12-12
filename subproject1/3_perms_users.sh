cat <<'EOF' > 3_perms_users.sh
#!/bin/bash

SAFE_DIR="./perm_test"
mkdir -p "$SAFE_DIR"
touch "$SAFE_DIR/script_test.sh" "$SAFE_DIR/note_test.txt"

echo "--- Before chmod ---"
ls -l "$SAFE_DIR"

chmod 750 "$SAFE_DIR/script_test.sh"
chmod u=rw,g=r,o=r "$SAFE_DIR/note_test.txt"

echo "--- After chmod ---"
ls -l "$SAFE_DIR"

echo "--- User and Group Info ---"
echo "User: $(whoami)"
id
groups
getent passwd "$USER"
EOF
chmod +x 3_perms_users.sh && ./3_perms_users.sh
