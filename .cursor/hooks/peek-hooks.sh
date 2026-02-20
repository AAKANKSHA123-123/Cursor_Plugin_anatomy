#!/bin/bash
# Peek at Cursor Plugin Anatomy hook logs (macOS / Linux / Git Bash)
# Run from project root: ./.cursor/hooks/peek-hooks.sh
LOG_DIR=".cursor/hooks/logs"
if [ ! -d "$LOG_DIR" ]; then
  echo "No logs yet. Open Cursor, start an Agent Chat, edit a file, or run the auto-fix skill."
  exit 0
fi

for f in "$LOG_DIR"/*.log; do
  [ -f "$f" ] || continue
  echo ""
  echo "=== $(basename "$f") ==="
  tail -12 "$f"
done
