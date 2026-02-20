#!/bin/bash
# ═══════════════════════════════════════════════════════════════════════════════
# Subagent Stop Hook — Log when validation/generalPurpose complete
# ═══════════════════════════════════════════════════════════════════════════════

INPUT=$(cat)
LOG_DIR="${CURSOR_PROJECT_DIR:-.}/.cursor/hooks/logs"
mkdir -p "$LOG_DIR" 2>/dev/null || true
TS=$(date '+%Y-%m-%dT%H:%M:%S')

case "$INPUT" in
  *validation*) ICON="✅" PHASE="Validation done" ;;
  *generalPurpose*) ICON="🤖" PHASE="General Purpose done" ;;
  *) ICON="🏁" PHASE="Subagent done" ;;
esac

echo "[$TS] $ICON subagentStop | $PHASE | $INPUT" >> "$LOG_DIR/subagents.log" 2>/dev/null || true
exit 0
