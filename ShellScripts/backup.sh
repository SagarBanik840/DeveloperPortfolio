#!/usr/bin/env bash
# Author: Sagar Banik | Roll No: 2601060038 | Course: CSE103 Capstone
# backup.sh — Creates a timestamped .tar.gz archive of a given folder and logs the run.

set -euo pipefail

if [ $# -lt 1 ] || [ -z "${1:-}" ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

INPUT_FOLDER="$1"

if [ ! -d "$INPUT_FOLDER" ]; then
  echo "Error: Folder '$INPUT_FOLDER' does not exist." >&2
  exit 1
fi

SOURCE_DIR="$(realpath "$INPUT_FOLDER")"
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
LOG_TIMESTAMP="$(date '+%Y-%m-%d %H:%M:%S %Z')"
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_DIR}/${ARCHIVE_NAME}"
LOG_FILE="${BACKUP_DIR}/backup.log"

tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"

ARCHIVE_SIZE="$(du -h "$ARCHIVE_PATH" | awk '{print $1}')"

echo "Backup completed successfully!"
echo "Source  : ${SOURCE_DIR}"
echo "Archive : ${ARCHIVE_NAME}"
echo "Path    : ${ARCHIVE_PATH}"
echo "Size    : ${ARCHIVE_SIZE}"

echo "[${LOG_TIMESTAMP}] source=${SOURCE_DIR} archive=${ARCHIVE_NAME} size=${ARCHIVE_SIZE} status=SUCCESS" >> "$LOG_FILE"
