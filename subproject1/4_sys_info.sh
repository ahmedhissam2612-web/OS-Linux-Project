cat <<'EOF' > 4_sys_info.sh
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
EOF
chmod +x 4_sys_info.sh && ./4_sys_info.sh
