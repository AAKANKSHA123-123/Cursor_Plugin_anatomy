# Cursor Plugin Anatomy - Agent Instructions

This project demonstrates Cursor's plugin anatomy: **Rules**, **Skills**, **Subagents**, and **Hooks**.

## Auto-Fix Workflow

When debugging failing tests, use the three-phase flow:

1. **Localization** (`/localization`) — Identify suspicious code using SBFL principles
2. **Patch** (`/patch`) — Propose minimal fixes based on localization results
3. **Validation** (`/validation`) — Run tests to verify fixes

## Quick Start

```
Use the auto-fix-with-sbfl skill to fix the failing test in test_calculator.py
```

Or invoke subagents explicitly:

```
/localization test_add fails in calculator.py - find the bug
```

## Project Structure

- `.cursor/agents/` — Subagents (localization, patch, validation)
- `.cursor/skills/` — Skills (auto-fix-with-sbfl)
- `.cursor/rules/` — Rules (auto-fix policy, test conventions)
- `.cursor/hooks.json` — Hooks configuration
