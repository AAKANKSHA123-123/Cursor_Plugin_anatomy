# How to Install the Auto-Fix with SBFL Plugin

Step-by-step guide to install this plugin in your projects.

---

## Option 1: Use in This Project (Already Installed)

This project **is** the plugin. When you open it in Cursor, everything works out of the box.

1. Open `Cursor-plugin-anatomy` in Cursor.
2. Start an Agent Chat.
3. Use `/localization`, `/patch`, `/validation` or the `auto-fix-with-sbfl` skill.

**No additional install needed.**

---

## Option 2: Install in Another Project (Copy Method)

Use this when the plugin is not yet on the Cursor Marketplace.

### Step 1: Prepare the plugin folder

1. Open your `Cursor-plugin-anatomy` project.
2. Copy these folders and files into your **target project** root:
   - `.cursor-plugin/` (entire folder)
   - `rules/`
   - `skills/`
   - `agents/`
   - `commands/`
   - `hooks.json`
   - `hooks/` (entire folder)

### Step 2: Ensure Cursor loads the plugin

1. Open your target project in Cursor.
2. Open **Settings** (Ctrl+, or Cmd+,).
3. Search for **Plugins** or go to **Features > Plugins**.
4. If you see your plugin listed, ensure it is **enabled**.
5. Restart Cursor if needed.

### Step 3: Verify

1. Start an Agent Chat in the target project.
2. Type `/localization` — it should appear in the slash-command menu.
3. Use the `auto-fix-with-sbfl` skill when tests fail.

---

## Option 3: Install from Cursor Marketplace (When Published)

Once the plugin is on the Cursor Marketplace:

1. Open Cursor.
2. Press **Ctrl+Shift+J** (Windows/Linux) or **Cmd+Shift+J** (macOS) to open Settings.
3. Go to **Plugins** or **Features > Plugins**.
4. Click **Browse Marketplace** or open [cursor.com/marketplace](https://cursor.com/marketplace).
5. Search for **Auto-Fix with SBFL** or **auto-fix-sbfl**.
6. Click **Install**.
7. Choose **Project** (this repo only) or **User** (all projects).

---

## Option 4: Install from Git (If Cursor Supports It)

If your plugin repo is on GitHub and Cursor supports "Install from URL":

1. Push `Cursor-plugin-anatomy` to GitHub.
2. Add the repo URL in `.cursor-plugin/plugin.json`:
   ```json
   "repository": { "type": "git", "url": "https://github.com/YOUR_USERNAME/Cursor-plugin-anatomy" }
   ```
3. In Cursor: **Settings > Plugins > Add Plugin** (or similar).
4. Paste the GitHub repo URL and install.

*Note: Exact steps depend on your Cursor version. Check Settings > Plugins for an "Add from Git" or "Install from URL" option.*

---

## Option 5: Symlink (Advanced, Same Machine)

If both projects are on the same machine:

1. Create a symlink from your target project to the plugin:
   ```powershell
   # Windows (run as Administrator or enable Developer Mode)
   New-Item -ItemType SymbolicLink -Path "C:\path\to\target\.cursor-plugin" -Target "C:\projects\Cursor-plugin-anatomy\.cursor-plugin"
   ```
   Repeat for `rules`, `skills`, `agents`, `commands`, `hooks.json`, `hooks`.

2. Or copy only the plugin root into Cursor's plugins directory (location varies by OS).

---

## Troubleshooting

| Issue | Fix |
|-------|-----|
| Slash commands not visible | Restart Cursor; ensure workspace is trusted |
| Hooks not running | On Windows, `.sh` hooks may fail; `session-init.js` (Node) should work |
| Rules/Skills not loading | Check Settings > Rules; ensure plugin is enabled |
| Subagent unreachable | Trust workspace; enable Auto-run network access in Agent settings |

---

## Quick Reference

- **Slash commands:** `/localization`, `/patch`, `/validation`
- **Skill:** `Use the auto-fix-with-sbfl skill to fix the failing test`
- **Logs:** `.cursor/hooks/logs/` (session.log, edits.log, subagents.log)
