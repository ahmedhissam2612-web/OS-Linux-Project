cat <<'EOF' > 2_text_proc.sh
#!/bin/bash

WORK_DIR="./text_test"
mkdir -p "$WORK_DIR"

cat <<DATA > "$WORK_DIR/server.log"
INFO: System started
ERROR: Connection failed
WARNING: High memory
ERROR: Timeout occurred
INFO: User logged in
ERROR: Connection failed
DATA

echo -e "apple\nbanana\napple\ncherry\ndate\nbanana" > "$WORK_DIR/items.txt"

find "$WORK_DIR" -type f -name "*.log" > "$WORK_DIR/search_report.txt"

echo "--- Error Line Count ---" >> "$WORK_DIR/search_report.txt"
grep -i "error" "$WORK_DIR/server.log" | wc -l >> "$WORK_DIR/search_report.txt"

echo "--- Top 3 Unique Sorted Items ---" >> "$WORK_DIR/search_report.txt"
sort "$WORK_DIR/items.txt" | uniq | head -n 3 >> "$WORK_DIR/search_report.txt"

echo "--- Last 2 Lines of Log ---" >> "$WORK_DIR/search_report.txt"
tail -n 2 "$WORK_DIR/server.log" >> "$WORK_DIR/search_report.txt"

cat "$WORK_DIR/search_report.txt"
EOF
chmod +x 2_text_proc.sh && ./2_text_proc.sh
