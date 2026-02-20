#!/bin/bash
# Subagent Start Hook — Log localization/patch/validation start

INPUT=$(cat)
LOG_DIR="${CURSOR_PROJECT_DIR:-.}/.cursor/hooks/logs"
mkdir -p "$LOG_DIR" 2>/dev/null || true
TS=$(date '+%Y-%m-%dT%H:%M:%S')

case "$INPUT" in
  *localization*) ICON="Localization" ;;
  *patch*)        ICON="Patch" ;;
  *validation*)   ICON="Validation" ;;
  *generalPurpose*) ICON="General" ;;
  *)              ICON="Subagent" ;;
esac

echo "[$TS] subagentStart | $ICON" >> "$LOG_DIR/subagents.log" 2>/dev/null || true
echo '{"decision": "allow"}'
exit 0
