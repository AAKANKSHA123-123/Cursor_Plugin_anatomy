# Localization Subagent - Delegate via Task Tool

**CRITICAL: You MUST invoke the localization subagent using the Task tool. Do NOT perform fault localization yourself.**

## Instructions

1. **Spawn the localization subagent** by calling the Task tool with subagent_type or name "localization".
2. **Pass the user's full prompt** (everything after `/localization`) as the task prompt to the subagent.
3. **Wait for the subagent result** — do not analyze or localize faults in the main agent. The subagent will return the localization results.
4. **Present the subagent's output** to the user.

## Example

If the user typed: `/localization Find the bug causing test_add to fail in calculator.py`

Then you must: Call Task(localization, "Find the bug causing test_add to fail in calculator.py") and return that subagent's response.

Do not run pytest, analyze code, or produce localization output yourself. Delegate to the localization subagent.
