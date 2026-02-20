#!/bin/bash
# ═══════════════════════════════════════════════════════════════════════════════
# Subagent Start Hook — Log when localization/patch/validation kick off
# ═══════════════════════════════════════════════════════════════════════════════

INPUT=$(cat)
LOG_DIR="${CURSOR_PROJECT_DIR:-.}/.cursor/hooks/logs"
mkdir -p "$LOG_DIR" 2>/dev/null || true
TS=$(date '+%Y-%m-%dT%H:%M:%S')

# Map subagent names to icons for fun visual logging
case "$INPUT" in
  *localization*) ICON="🔍" PHASE="Localization (find the bug)" ;;
  *patch*)        ICON="🩹" PHASE="Patch (apply the fix)" ;;
  *validation*)   ICON="✅" PHASE="Validation (verify tests)" ;;
  *generalPurpose*) ICON="🤖" PHASE="General Purpose" ;;
  *)              ICON="🤖" PHASE="Subagent" ;;
esac

echo "[$TS] $ICON subagentStart | $PHASE | $INPUT" >> "$LOG_DIR/subagents.log" 2>/dev/null || true

# Must output decision JSON
echo '{"decision": "allow"}'
exit 0
