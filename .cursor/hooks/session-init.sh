#!/bin/bash
# ═══════════════════════════════════════════════════════════════════════════════
# Session Start Hook — Welcome to Cursor Plugin Anatomy!
# ═══════════════════════════════════════════════════════════════════════════════

LOG_DIR="${CURSOR_PROJECT_DIR:-.}/.cursor/hooks/logs"
mkdir -p "$LOG_DIR" 2>/dev/null || true
TS=$(date '+%Y-%m-%dT%H:%M:%S')
SENTINEL="$LOG_DIR/.session-started"

# Write banner only once per session (beforeSubmitPrompt runs before every prompt)
if [ ! -f "$SENTINEL" ]; then
  {
    echo ""
    echo "┌─────────────────────────────────────────────────────────────┐"
    echo "│  🚀 CURSOR PLUGIN ANATOMY — Session Started!                 │"
    echo "│  Timestamp: $TS"
    echo "├─────────────────────────────────────────────────────────────┤"
    echo "│  Try the demo: Introduce a bug in calculator.py (e.g. add     │"
    echo "│  returns a-b), then say:                                     │"
    echo "│  \"Use the auto-fix-with-sbfl skill to fix the failing test\" │"
    echo "└─────────────────────────────────────────────────────────────┘"
    echo ""
  } >> "$LOG_DIR/session.log" 2>/dev/null || true
  touch "$SENTINEL" 2>/dev/null || true
fi

# Return JSON: inject env + optional demo hints for the agent
cat << EOF
{
  "env": {"CURSOR_AUTOFIX_SESSION": "$TS"},
  "additional_context": "Cursor Plugin Anatomy demo: Rules, Skills, Subagents, Hooks. Quick demo: introduce bug in calculator.add() then use auto-fix-with-sbfl skill."
}
EOF
exit 0
