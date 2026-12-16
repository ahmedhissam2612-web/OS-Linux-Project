#!/bin/bash
# 3_perms_users.sh - Permissions and user/group management (Section 4.3)
# Works ONLY inside a private test directory. It never touches host files.

PROJECT_ROOT="$HOME/OS_Project/subproject1"
SAFE_DIR="$PROJECT_ROOT/perm_test"
mkdir -p "$SAFE_DIR/private_dir" || exit 1
touch "$SAFE_DIR/script_test.sh" "$SAFE_DIR/note_test.txt"

show() { stat -c '%A  %a  %U:%G  %n' "$SAFE_DIR"/* ; }

cat <<'TXT'
=== Permission explanation ===
Each file has 3 groups of permissions: owner (u), group (g), others (o).
  r (read)    = 4   view file content / list directory
  w (write)   = 2   modify file / create or delete files in directory
  x (execute) = 1   run file / enter (cd) directory
Numeric mode = sum per class. Example 750 = owner 7 (rwx), group 5 (r-x), others 0 (---)
Example 644 = owner 6 (rw-), group 4 (r--), others 4 (r--)
TXT

echo ""
echo "--- Before chmod (type+perm, octal, owner:group, name) ---"
show

chmod 750 "$SAFE_DIR/script_test.sh"            # numeric mode on a file
chmod u=rw,g=r,o=r "$SAFE_DIR/note_test.txt"    # symbolic mode on a file
chmod 700 "$SAFE_DIR/private_dir"               # permissions on a directory (owner only)

echo ""
echo "--- After chmod ---"
show
chmod g+w,o-r "$SAFE_DIR/note_test.txt"         # add/remove single bits
echo "--- After 'chmod g+w,o-r note_test.txt' ---"
stat -c '%A  %a  %n' "$SAFE_DIR/note_test.txt"

echo ""
echo "=== User and group information ==="
echo "whoami : $(whoami)"
echo "id     : $(id)"
echo "groups : $(groups)"
echo "passwd entry:"
getent passwd "$(whoami)"
echo "Primary group entry:"
getent group "$(id -gn)"

echo ""
echo "=== Basic user/group administration (needs admin rights) ==="
echo "Demo creates a temporary test group/user, then deletes them."
read -r -p "Run the admin demo? (y/N): " ANSWER || ANSWER="n"
if [[ "$ANSWER" =~ ^[Yy]$ ]]; then
    if [ "$EUID" -eq 0 ]; then SUDO=""
    elif command -v sudo >/dev/null 2>&1; then SUDO="sudo"
    else echo "sudo not available - skipping."; exit 0; fi

    TG="os_test_group"; TU="os_test_user"
    if getent group "$TG" >/dev/null || getent passwd "$TU" >/dev/null; then
        echo "'$TG' or '$TU' already exists - refusing to touch existing accounts."
        exit 1
    fi
    $SUDO groupadd "$TG"                                   && echo "groupadd $TG: OK"
    $SUDO useradd -M -s /usr/sbin/nologin -G "$TG" "$TU"   && echo "useradd $TU (member of $TG): OK"
    echo "id $TU  : $(id "$TU")"
    echo "group   : $(getent group "$TG")"
    $SUDO userdel "$TU"                                    && echo "userdel $TU: cleaned up"
    $SUDO groupdel "$TG"                                   && echo "groupdel $TG: cleaned up"
else
    echo "Skipped. Commands used in the demo: groupadd, useradd, userdel, groupdel."
fi
#!/bin/bash
# 3_perms_users.sh - Permissions and user/group management (Section 4.3)
# Works ONLY inside a private test directory. It never touches host files.

PROJECT_ROOT="$HOME/OS_Project/subproject1"
SAFE_DIR="$PROJECT_ROOT/perm_test"
mkdir -p "$SAFE_DIR/private_dir" || exit 1
touch "$SAFE_DIR/script_test.sh" "$SAFE_DIR/note_test.txt"

show() { stat -c '%A  %a  %U:%G  %n' "$SAFE_DIR"/* ; }

cat <<'TXT'
=== Permission explanation ===
Each file has 3 groups of permissions: owner (u), group (g), others (o).
  r (read)    = 4   view file content / list directory
  w (write)   = 2   modify file / create or delete files in directory
  x (execute) = 1   run file / enter (cd) directory
Numeric mode = sum per class. Example 750 = owner 7 (rwx), group 5 (r-x), others 0 (---)
Example 644 = owner 6 (rw-), group 4 (r--), others 4 (r--)
TXT

echo ""
echo "--- Before chmod (type+perm, octal, owner:group, name) ---"
show

chmod 750 "$SAFE_DIR/script_test.sh"            # numeric mode on a file
chmod u=rw,g=r,o=r "$SAFE_DIR/note_test.txt"    # symbolic mode on a file
chmod 700 "$SAFE_DIR/private_dir"               # permissions on a directory (owner only)

echo ""
echo "--- After chmod ---"
show
chmod g+w,o-r "$SAFE_DIR/note_test.txt"         # add/remove single bits
echo "--- After 'chmod g+w,o-r note_test.txt' ---"
stat -c '%A  %a  %n' "$SAFE_DIR/note_test.txt"

echo ""
echo "=== User and group information ==="
echo "whoami : $(whoami)"
echo "id     : $(id)"
echo "groups : $(groups)"
echo "passwd entry:"
getent passwd "$(whoami)"
echo "Primary group entry:"
getent group "$(id -gn)"

echo ""
echo "=== Basic user/group administration (needs admin rights) ==="
echo "Demo creates a temporary test group/user, then deletes them."
read -r -p "Run the admin demo? (y/N): " ANSWER || ANSWER="n"
if [[ "$ANSWER" =~ ^[Yy]$ ]]; then
    if [ "$EUID" -eq 0 ]; then SUDO=""
    elif command -v sudo >/dev/null 2>&1; then SUDO="sudo"
    else echo "sudo not available - skipping."; exit 0; fi

    TG="os_test_group"; TU="os_test_user"
    if getent group "$TG" >/dev/null || getent passwd "$TU" >/dev/null; then
        echo "'$TG' or '$TU' already exists - refusing to touch existing accounts."
        exit 1
    fi
    $SUDO groupadd "$TG"                                   && echo "groupadd $TG: OK"
    $SUDO useradd -M -s /usr/sbin/nologin -G "$TG" "$TU"   && echo "useradd $TU (member of $TG): OK"
    echo "id $TU  : $(id "$TU")"
    echo "group   : $(getent group "$TG")"
    $SUDO userdel "$TU"                                    && echo "userdel $TU: cleaned up"
    $SUDO groupdel "$TG"                                   && echo "groupdel $TG: cleaned up"
else
    echo "Skipped. Commands used in the demo: groupadd, useradd, usermod, userdel, groupdel."
fi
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
