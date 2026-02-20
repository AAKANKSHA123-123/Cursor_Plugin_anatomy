#!/bin/bash
# ═══════════════════════════════════════════════════════════════════════════════
# After File Edit Hook — Demonstrates post-edit validation
# Exit 0 = OK, exit 2 = block the edit
# ═══════════════════════════════════════════════════════════════════════════════

INPUT=$(cat)
LOG_DIR="${CURSOR_PROJECT_DIR:-.}/.cursor/hooks/logs"
mkdir -p "$LOG_DIR" 2>/dev/null || true
TS=$(date '+%Y-%m-%dT%H:%M:%S')

# Extract file path from JSON (simple grep approach for portability)
FILE_PATH=$(echo "$INPUT" | grep -oE '"file_path"[[:space:]]*:[[:space:]]*"[^"]*"' | head -1 | sed 's/.*: *"\([^"]*\)".*/\1/')

# Log the edit event — makes the hook visible and demonstrative
{
  echo "[$TS] 📝 afterFileEdit | file: ${FILE_PATH:-<unknown>}"
  echo "     (Hook ran successfully — edit allowed)"
} >> "$LOG_DIR/edits.log" 2>/dev/null || true

# Optional: Run ruff if available (Python files only) — uncomment to enable
# if echo "$FILE_PATH" | grep -q '\.py$'; then
#   if command -v ruff >/dev/null 2>&1; then
#     ruff check "$(dirname "$0")/../../${FILE_PATH}" 2>/dev/null || true
#   fi
# fi

# Allow the edit
exit 0
