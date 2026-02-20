# Cursor Hooks Configuration Reference

## Hook levels and where to put them

| Level      | Location                              | Scope          |
|-----------|----------------------------------------|----------------|
| Project   | `.cursor/hooks.json`                   | This repo only |
| User      | `~/.cursor/hooks.json`                 | All your projects |
| Claude    | `~/.claude/settings.json`              | Claude Code–style (see below) |
| Enterprise| See table below                        | Organization-wide |

**Priority (highest first):** Claude user → Claude project → User → Project → Team (dashboard) → Enterprise

---

## User hooks (`~/.cursor/hooks.json`)

Hooks that apply to every project for your user.

1. Create:

   - **Windows:** `C:\Users\<you>\.cursor\hooks.json`
   - **macOS/Linux:** `~/.cursor/hooks.json`

2. Put scripts in:

   - **Windows:** `C:\Users\<you>\.cursor\hooks\`
   - **macOS/Linux:** `~/.cursor/hooks/`

3. Paths are relative to `~/.cursor/`, e.g.:

   ```json
   {
     "version": 1,
     "hooks": {
       "afterFileEdit": [{ "command": "./hooks/format.sh" }]
     }
   }
   ```

---

## Claude Code hooks (Third-party skills)

Use `~/.claude/settings.json` if you also use Claude Code and want shared hooks.

1. Enable **Third-party skills** in Cursor: **Settings → Features → Third-party skills**
2. Restart Cursor
3. Create:

   - **User:** `~/.claude/settings.json`
   - **Project:** `.claude/settings.json`
   - **Project (gitignored):** `.claude/settings.local.json`

4. Paths are relative to `~/.claude/` for user-level

Claude hook names map to Cursor hooks (e.g. `Stop` → `stop`). Note: **`sessionStart` is not supported** in Cursor. Use `beforeSubmitPrompt` instead for "session-like" context injection.

---

## Enterprise hooks

Organization-wide hooks for compliance, auditing, and policy.

| Platform   | Path                                            |
|-----------|---------------------------------------------------|
| Windows   | `C:\ProgramData\Cursor\hooks.json`               |
| macOS     | `/Library/Application Support/Cursor/hooks.json` |
| Linux/WSL | `/etc/cursor/hooks.json`                         |

Can also be managed via MDM or Cursor’s cloud option.

---

## Stop hook must return valid JSON

If you see “Hook produced no output” or “none returned a valid response”, your `stop` hook must write valid JSON to stdout.

**Minimal “fire and forget” response:**

```bash
echo '{}'
```

**Optional follow-up (auto-submit another message):**

```bash
echo '{"followup_message": "Continue with next task"}'
```

---

## Windows: .sh scripts need bash

On Windows, Cursor does not natively run `.sh` scripts. Options:

1. **Node.js (recommended):** Use `node .cursor/hooks/script.js` — works everywhere since Cursor embeds Node.
2. **Bash:** Use `bash .cursor/hooks/script.sh` — requires Git Bash or WSL in PATH.
3. **PowerShell:** Use `powershell -NoProfile -ExecutionPolicy Bypass -File .cursor/hooks/script.ps1`.
