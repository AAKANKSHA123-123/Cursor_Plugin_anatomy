#!/bin/bash
# Subagent Stop Hook — Log when validation/generalPurpose complete

INPUT=$(cat)
LOG_DIR="${CURSOR_PROJECT_DIR:-.}/.cursor/hooks/logs"
mkdir -p "$LOG_DIR" 2>/dev/null || true
TS=$(date '+%Y-%m-%dT%H:%M:%S')

echo "[$TS] subagentStop" >> "$LOG_DIR/subagents.log" 2>/dev/null || true
exit 0
