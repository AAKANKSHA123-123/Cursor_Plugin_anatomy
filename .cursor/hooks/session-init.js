#!/usr/bin/env node
/**
 * Session-init hook — Welcome to Cursor Plugin Anatomy!
 * Cross-platform alternative to session-init.sh (works on Windows without bash).
 */

const fs = require("fs");
const path = require("path");

const projectDir = process.env.CURSOR_PROJECT_DIR || ".";
const logDir = path.join(projectDir, ".cursor", "hooks", "logs");
const sentinelPath = path.join(logDir, ".session-started");
const logPath = path.join(logDir, "session.log");
const ts = new Date().toISOString().replace(/\.\d{3}Z$/, "").replace("T", "T");

// Ensure log dir exists
try {
  fs.mkdirSync(logDir, { recursive: true });
} catch (_) {}

// Write banner only once per session (beforeSubmitPrompt runs before every prompt)
if (!fs.existsSync(sentinelPath)) {
  const banner = `
┌─────────────────────────────────────────────────────────────┐
│  🚀 CURSOR PLUGIN ANATOMY — Session Started!                 │
│  Timestamp: ${ts}
├─────────────────────────────────────────────────────────────┤
│  Try the demo: Introduce a bug in calculator.py (e.g. add     │
│  returns a-b), then say:                                     │
│  "Use the auto-fix-with-sbfl skill to fix the failing test"  │
└─────────────────────────────────────────────────────────────┘

`;
  try {
    fs.appendFileSync(logPath, banner);
    fs.writeFileSync(sentinelPath, "");
  } catch (_) {}
}

// Return JSON: inject env + optional demo hints for the agent
console.log(JSON.stringify({
  env: { CURSOR_AUTOFIX_SESSION: ts },
  additional_context: "Cursor Plugin Anatomy demo: Rules, Skills, Subagents, Hooks. Quick demo: introduce bug in calculator.add() then use auto-fix-with-sbfl skill."
}));
