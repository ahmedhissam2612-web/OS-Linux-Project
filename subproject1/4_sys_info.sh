#!/bin/bash
# 4_sys_info.sh - System information report (Section 4.4)

PROJECT_ROOT="$HOME/OS_Project/subproject1"
mkdir -p "$PROJECT_ROOT"
REPORT="$PROJECT_ROOT/system_info_report.txt"

{
    echo "======================================"
    echo "       SYSTEM INFORMATION REPORT      "
    echo "======================================"
    echo "whoami   -> current logged-in user"
    echo "User     : $(whoami)"
    echo "date     -> current date and time"
    echo "Date     : $(date)"
    echo "hostname -> name of this machine on the network"
    echo "Hostname : $(hostname)"
    echo "pwd      -> current working directory"
    echo "Path     : $(pwd)"
    echo ""
    echo "--- df -h : disk space per file system (human readable) ---"
    df -h | head -n 6
    echo ""
    echo "--- free -h : RAM and swap usage ---"
    free -h
    echo ""
    echo "--- ps : top 5 processes by CPU (PID, command, %CPU, %MEM) ---"
    ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6
} > "$REPORT" || { echo "Failed to write report"; exit 1; }

cat "$REPORT"
echo ""
echo "Report saved to: $REPORT"
#!/bin/bash

REPORT="system_info_report.txt"

{
    echo "======================================"
    echo "       SYSTEM INFORMATION REPORT      "
    echo "======================================"
    echo "User (whoami)     : $(whoami)"
    echo "Date & Time (date): $(date)"
    echo "Hostname          : $(hostname)"
    echo "Current Path (pwd): $(pwd)"
    echo ""
    echo "--- Disk Usage (df -h) ---"
    df -h | head -n 6
    echo ""
    echo "--- Memory Usage (free -h) ---"
    free -h
    echo ""
    echo "--- Top 5 Processes (ps) ---"
    ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6
} > "$REPORT"

cat "$REPORT"
