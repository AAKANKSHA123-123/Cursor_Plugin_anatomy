#!/usr/bin/env node
/**
 * Session-init hook — Auto-Fix with SBFL plugin
 * Cross-platform (works on Windows without bash).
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
│  Auto-Fix with SBFL — Session Started                        │
│  Timestamp: ${ts}
├─────────────────────────────────────────────────────────────┤
│  Commands: /localization | /patch | /validation              │
│  Skill: Use "auto-fix-with-sbfl" to fix failing tests       │
└─────────────────────────────────────────────────────────────┘

`;
  try {
    fs.appendFileSync(logPath, banner);
    fs.writeFileSync(sentinelPath, "");
  } catch (_) {}
}

// Return JSON: inject env + optional hints for the agent
console.log(JSON.stringify({
  env: { CURSOR_AUTOFIX_SESSION: ts },
  additional_context: "Auto-Fix with SBFL: localization, patch, validation. Use /localization to find bugs, /patch to fix, /validation to verify."
}));
