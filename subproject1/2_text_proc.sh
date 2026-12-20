#!/bin/bash

WORK_DIR="./text_test"
REPORT_FILE="$WORK_DIR/search_report.txt"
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

echo "=== Matching .log Files ===" > "$REPORT_FILE"
find "$WORK_DIR" -type f -name "*.log" | tee -a "$REPORT_FILE"
echo "Total .log files: $(find "$WORK_DIR" -type f -name "*.log" | wc -l)" >> "$REPORT_FILE"

echo "" >> "$REPORT_FILE"
echo "=== Error Lines Count ===" >> "$REPORT_FILE"
grep -i "error" "$WORK_DIR/server.log" | wc -l >> "$REPORT_FILE"

echo "" >> "$REPORT_FILE"
echo "=== Top 3 Unique Sorted Items ===" >> "$REPORT_FILE"
sort "$WORK_DIR/items.txt" | uniq | head -n 3 >> "$REPORT_FILE"

echo "" >> "$REPORT_FILE"
echo "=== Last 2 Lines of Log ===" >> "$REPORT_FILE"
tail -n 2 "$WORK_DIR/server.log" >> "$REPORT_FILE"

cat "$REPORT_FILE"
