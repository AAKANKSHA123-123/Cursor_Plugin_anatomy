#!/bin/bash
# After File Edit Hook — Log edit events
# Exit 0 = OK, exit 2 = block the edit

INPUT=$(cat)
LOG_DIR="${CURSOR_PROJECT_DIR:-.}/.cursor/hooks/logs"
mkdir -p "$LOG_DIR" 2>/dev/null || true
TS=$(date '+%Y-%m-%dT%H:%M:%S')

FILE_PATH=$(echo "$INPUT" | grep -oE '"file_path"[[:space:]]*:[[:space:]]*"[^"]*"' | head -1 | sed 's/.*: *"\([^"]*\)".*/\1/')

{
  echo "[$TS] afterFileEdit | file: ${FILE_PATH:-<unknown>}"
} >> "$LOG_DIR/edits.log" 2>/dev/null || true

exit 0
