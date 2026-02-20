# Patch Subagent - Delegate via Task Tool

**CRITICAL: You MUST invoke the patch subagent using the Task tool. Do NOT propose fixes yourself.**

## Instructions

1. **Spawn the patch subagent** by calling the Task tool with subagent_type or name "patch".
2. **Pass the localization results** and the user's request as the task prompt (include suspicious locations from localization).
3. **Wait for the subagent result** — do not write or propose code changes in the main agent. The subagent will return the proposed fix.
4. **Apply the patch** if the subagent returns code edits, or present the subagent's output to the user.

## Example

If the user typed: `/patch Apply a fix based on localization - line 8 in calculator.py`

Then you must: Call Task(patch, "Apply a fix based on localization - line 8 in calculator.py. Localization found: calculator.py line 8 return a - b is suspicious.") and use that subagent's suggested fix.

Do not edit code yourself. Delegate to the patch subagent.
