#!/bin/bash
# 2_text_proc.sh - Searching and text processing (Section 4.2)
# Usage: ./2_text_proc.sh [search_word]     (default word: error)

PROJECT_ROOT="$HOME/OS_Project/subproject1"
WORK_DIR="$PROJECT_ROOT/text_test"
REPORT="$PROJECT_ROOT/search_report.txt"
WORD="${1:-error}"

mkdir -p "$WORK_DIR" || { echo "Cannot create $WORK_DIR"; exit 1; }

# ---- sample data ----
cat > "$WORK_DIR/server.log" <<DATA
INFO: System started
ERROR: Connection failed
WARNING: High memory
ERROR: Timeout occurred
INFO: User logged in
ERROR: Connection failed
DATA
printf "apple\nbanana\napple\ncherry\ndate\nbanana\n" > "$WORK_DIR/items.txt"
echo "error handling notes" > "$WORK_DIR/notes.txt"
echo "id,name" > "$WORK_DIR/data.csv"

# ---- report ----
{
    echo "===== find: by name ====="
    find "$WORK_DIR" -type f -name "server.log"
    echo "===== find: by extension (*.txt) ====="
    find "$WORK_DIR" -type f -name "*.txt"
    echo "Number of .txt files: $(find "$WORK_DIR" -type f -name '*.txt' | wc -l)"
    echo "Number of .log files: $(find "$WORK_DIR" -type f -name '*.log' | wc -l)"

    echo ""
    echo "===== grep: lines containing '$WORD' in server.log (with line numbers) ====="
    grep -n -i -- "$WORD" "$WORK_DIR/server.log"
    echo "Matching lines count: $(grep -c -i -- "$WORD" "$WORK_DIR/server.log")"
    echo "Files containing '$WORD': $(grep -rli -- "$WORD" "$WORK_DIR" | wc -l)"

    echo ""
    echo "===== head: first 3 lines of server.log ====="
    head -n 3 "$WORK_DIR/server.log"
    echo "===== tail: last 2 lines of server.log ====="
    tail -n 2 "$WORK_DIR/server.log"

    echo ""
    echo "===== sort | uniq -c | sort -rn: item frequency ====="
    sort "$WORK_DIR/items.txt" | uniq -c | sort -rn
    echo "Top 3 unique sorted items:"
    sort "$WORK_DIR/items.txt" | uniq | head -n 3
    echo "Number of unique items: $(sort -u "$WORK_DIR/items.txt" | wc -l)"

    echo ""
    echo "===== wc: lines/words/bytes of server.log ====="
    wc "$WORK_DIR/server.log"
} > "$REPORT"

cat "$REPORT"
echo ""
echo "Report saved to: $REPORT"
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
