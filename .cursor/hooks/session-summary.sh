#!/bin/bash
# ═══════════════════════════════════════════════════════════════════════════════
# Stop Hook — Session end. Must output valid JSON to stdout.
# ═══════════════════════════════════════════════════════════════════════════════

INPUT=$(cat)
LOG_DIR="${CURSOR_PROJECT_DIR:-.}/.cursor/hooks/logs"
mkdir -p "$LOG_DIR" 2>/dev/null || true
TS=$(date '+%Y-%m-%dT%H:%M:%S')

# Gather quick stats from logs (if they exist)
SUBAGENT_COUNT=0
EDIT_COUNT=0
[ -f "$LOG_DIR/subagents.log" ] && SUBAGENT_COUNT=$(grep -c "subagentStart\|subagentStop" "$LOG_DIR/subagents.log" 2>/dev/null || echo 0)
[ -f "$LOG_DIR/edits.log" ] && EDIT_COUNT=$(grep -c "afterFileEdit" "$LOG_DIR/edits.log" 2>/dev/null || echo 0)

{
  echo ""
  echo "┌─────────────────────────────────────────────────────────────┐"
  echo "│  🏁 Session Ended — Cursor Plugin Anatomy                   │"
  echo "│  Timestamp: $TS"
  echo "├─────────────────────────────────────────────────────────────┤"
  echo "│  Quick stats:                                               │"
  echo "│    • Subagent events: ${SUBAGENT_COUNT}                               │"
  echo "│    • File edits (hook fired): ${EDIT_COUNT}                            │"
  echo "└─────────────────────────────────────────────────────────────┘"
  echo ""
} >> "$LOG_DIR/session.log" 2>/dev/null || true

# Clear session sentinel so next session can show the start banner again
rm -f "$LOG_DIR/.session-started" 2>/dev/null || true

# Required: output valid JSON
echo '{}'
exit 0
