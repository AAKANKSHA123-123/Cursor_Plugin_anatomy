# Cursor Plugin Anatomy

**See Rules, Skills, Subagents, and Hooks in action** — a hands-on demo of Cursor's plugin anatomy.

---

## 🎯 Try It in 60 Seconds

1. **Install** — `pip install -r requirements.txt`
2. **Open** this project in Cursor and start an Agent Chat
3. **Introduce a bug** — In `calculator.py`, change `return a + b` to `return a - b`
4. **Ask:** `Use the auto-fix-with-sbfl skill to fix the failing test in test_calculator.py`
5. **Peek at hooks** — Run `.\.cursor\hooks\peek-hooks.ps1` (Windows) or `./.cursor/hooks/peek-hooks.sh` (macOS/Linux) — or see [DEMO_GUIDE.md](DEMO_GUIDE.md)

---

## 🪝 Hooks — What You'll See

| Hook | When | What Happens |
|------|------|--------------|
| **sessionStart** | New chat session | Welcome banner + demo context injected into agent |
| **afterFileEdit** | You save a file | Edit logged to `edits.log` |
| **subagentStart** | Localization/Patch/Validation starts | 🔍🩹✅ events logged to `subagents.log` |
| **subagentStop** | Subagent finishes | Completion logged |
| **stop** | Session ends | Session stats written to `session.log` |

Logs live in `.cursor/hooks/logs/` — inspect them to see hooks firing in real time.

---

## 📦 What's Included

- **calculator.py** — Simple demo module (introduce a bug to trigger the workflow)
- **test_calculator.py** — Pytest tests
- **Subagents** — localization, patch, validation (SBFL-style auto-fix)
- **Skill** — `auto-fix-with-sbfl` orchestrates the 3-phase flow
- **Rules** — auto-fix policy, test conventions

---

## 📖 Full Demo Walkthrough

**[DEMO_GUIDE.md](DEMO_GUIDE.md)** — Step-by-step guide to trigger each hook and see the logs.

---

## Quick Reference

### Slash Commands
- `/localization` — Find suspicious code
- `/patch` — Propose a fix
- `/validation` — Run tests and verify

### More
- [DEMO_GUIDE.md](DEMO_GUIDE.md) — Step-by-step walkthrough
- [PLUGIN_MANIFEST.md](PLUGIN_MANIFEST.md) — Component index  
- [.cursor/HOOKS_CONFIG.md](.cursor/HOOKS_CONFIG.md) — User, Claude, enterprise hooks

---

## Plugin — Install in Other Projects

This project is a Cursor plugin. For detailed installation steps, see **[INSTALL_PLUGIN.md](INSTALL_PLUGIN.md)**.

Quick options:
1. **Use here** — Open this project in Cursor; it works already.
2. **Copy to another project** — Copy `.cursor-plugin/`, `rules/`, `skills/`, `agents/`, `commands/`, `hooks.json`, `hooks/` into the target project root.
3. **Marketplace** — Once published, install from [cursor.com/marketplace](https://cursor.com/marketplace).

### Plugin structure

```
.cursor-plugin/plugin.json   — Manifest (name, version, description)
rules/                      — Auto-fix policy, test conventions
skills/auto-fix-with-sbfl/   — SBFL orchestration skill
agents/                     — localization, patch, validation subagents
commands/                   — /localization, /patch, /validation
hooks.json                  — Session, edit, subagent lifecycle hooks
hooks/                      — Hook scripts (session-init.js, etc.)
```
