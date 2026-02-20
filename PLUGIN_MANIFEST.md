# Cursor Plugin Anatomy - Plugin Manifest

This project implements a complete Cursor plugin using Rules, Skills, Subagents, and Hooks.

## Plugin structure (distributable)

| Type | Path | Description |
|------|------|-------------|
| **Manifest** | `.cursor-plugin/plugin.json` | Plugin metadata (name, version, etc.) |
| **Rules** | `rules/` | auto-fix-policy, test-conventions |
| **Skills** | `skills/auto-fix-with-sbfl/` | Orchestrates 3-phase fix flow |
| **Agents** | `agents/` | localization, patch, validation |
| **Commands** | `commands/` | /localization, /patch, /validation |
| **Hooks** | `hooks.json` + `hooks/` | session, file edit, subagent lifecycle |

## Local development (`.cursor/`)

The `.cursor/` folder contains the same components for local use when this repo is opened as a project.

## Subagents

| Name | Model | Purpose |
|------|-------|---------|
| localization | fast | SBFL-style fault localization |
| patch | inherit | Propose code fixes |
| validation | fast | Run tests, verify fixes |

## Skills

- **auto-fix-with-sbfl**: Localization → Patch → Validation workflow

## Rules

- **auto-fix-policy**: Scoped edits, minimal patches (globs: `**/*.py`)
- **test-conventions**: Pytest conventions (globs: `**/test_*.py`)

## Hooks

| Event | Script | Purpose |
|-------|--------|---------|
| sessionStart | session-init.sh | Welcome banner + demo context injection |
| afterFileEdit | format-check.sh | Log edits to `edits.log` |
| subagentStart | log-subagent.sh | 🔍🩹✅ Log subagent start (localization/patch/validation) |
| subagentStop | log-subagent-stop.sh | Log subagent completion |
| stop | session-summary.sh | Session stats recap |

Logs: `.cursor/hooks/logs/` — use `.cursor/hooks/peek-hooks.ps1` or `.cursor/hooks/peek-hooks.sh` to inspect.
