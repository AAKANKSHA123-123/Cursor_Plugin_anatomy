# 🎯 Cursor Plugin Anatomy — Live Demo Guide

A hands-on walkthrough to see **Rules**, **Skills**, **Subagents**, and **Hooks** in action.

---

## Before You Start

```bash
pip install -r requirements.txt
```

---

## 1️⃣ See Hooks Fire (Session Start)

**Open this project in Cursor.** When a new Agent Chat session starts, the `sessionStart` hook runs and injects demo context.

**Inspect what happened:**
```bash
# Windows (PowerShell)
Get-Content .cursor\hooks\logs\session.log -Tail 20

# macOS / Linux / Git Bash
tail -20 .cursor/hooks/logs/session.log
```

You should see a welcome banner with a quick demo hint.

---

## 2️⃣ Trigger the afterFileEdit Hook

**Edit any file** (e.g. add a comment to `calculator.py`) and save.

The `afterFileEdit` hook runs and logs the event:
```bash
tail -5 .cursor/hooks/logs/edits.log
```

---

## 3️⃣ Run the Auto-Fix Workflow (Subagent Hooks)

### Step A: Introduce a Bug

In `calculator.py`, change line 7 from:
```python
return a + b
```
to:
```python
return a - b   # BUG: should be a + b
```

### Step B: Ask the Agent

In Cursor Agent Chat, say:

```
Use the auto-fix-with-sbfl skill to fix the failing test in test_calculator.py
```

### Step C: Watch the Hooks

While the agent works, `subagentStart` and `subagentStop` hooks fire for:
- 🔍 **localization** — find the suspicious code
- 🩹 **patch** — propose a fix
- ✅ **validation** — run tests

**Check the logs:**
```bash
tail -30 .cursor/hooks/logs/subagents.log
```

---

## 4️⃣ See the Session Summary (Stop Hook)

**End the session** (close the chat or start a new one). The `stop` hook runs and appends a session recap to `session.log`.

```bash
tail -15 .cursor/hooks/logs/session.log
```

---

## Hook Summary

| Event           | When it fires                | Log file      |
|-----------------|------------------------------|---------------|
| `sessionStart`  | New Agent Chat session       | session.log   |
| `afterFileEdit` | After you save an edit       | edits.log     |
| `subagentStart` | When localization/patch/validation starts | subagents.log |
| `subagentStop`  | When validation/generalPurpose finishes    | subagents.log |
| `stop`          | When the session ends        | session.log   |

---

## Quick “Peek” Command

To see recent activity across all hooks:

```bash
# Git Bash / WSL / macOS / Linux (run from project root)
./.cursor/hooks/peek-hooks.sh

# Windows PowerShell (run from project root)
.\.cursor\hooks\peek-hooks.ps1
```

---

## Try the Slash Commands Too

- `/localization` — Run fault localization directly
- `/patch` — Propose a fix (paste localization output)
- `/validation` — Run tests and verify
