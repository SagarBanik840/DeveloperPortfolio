#!/usr/bin/env bash
# Author: Sagar Banik | Roll No: 2601060038 | Course: CSE103 Capstone
# sysinfo.sh — Generates a formatted system information report.

set -euo pipefail

STUDENT_NAME="Sagar Banik"
ROLL_NO="2601060038"
CURRENT_DATE="$(date '+%Y-%m-%d %H:%M:%S %Z')"

CPU_MODEL="$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
CPU_THREADS="$(lscpu | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
CORES_PER_SOCKET="$(lscpu | awk -F: '/Core\(s\) per socket:/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"

MEM_TOTAL="$(free -h | awk '/^Mem:/ {print $2}')"
MEM_USED="$(free -h | awk '/^Mem:/ {print $3}')"
MEM_AVAIL="$(free -h | awk '/^Mem:/ {print $7}')"

echo "=================================================================="
echo "SYSTEM INFORMATION REPORT"
echo "Student: ${STUDENT_NAME} | Roll No: ${ROLL_NO} | Date: ${CURRENT_DATE}"
echo "=================================================================="
echo ""
echo "[CPU Information]"
echo "  Model          : ${CPU_MODEL}"
echo "  Physical Cores : ${CORES_PER_SOCKET} (Logical Threads: ${CPU_THREADS})"
echo ""
echo "[Memory Usage]"
echo "  Total RAM      : ${MEM_TOTAL}"
echo "  Used RAM       : ${MEM_USED}"
echo "  Available RAM  : ${MEM_AVAIL}"
echo ""
echo "[Top 3 Processes by CPU Usage]"
printf "  %-8s %-12s %-6s %-6s %s\n" "PID" "USER" "%CPU" "%MEM" "COMMAND"
{ ps -eo pid,user,%cpu,%mem,comm --no-headers | sort -k3 -rn | head -n 3 || true; } | \
  awk '{printf "  %-8s %-12s %-6s %-6s %s\n", $1, $2, $3, $4, $5}'
echo ""
echo "=================================================================="
echo "Report generated successfully."
