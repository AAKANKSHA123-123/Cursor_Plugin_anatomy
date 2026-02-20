# Validation Subagent - Delegate via Task Tool

**CRITICAL: You MUST invoke the validation subagent using the Task tool. Do NOT run tests or validate yourself.**

## Instructions

1. **Spawn the validation subagent** by calling the Task tool with subagent_type or name "validation".
2. **Pass the user's request** (e.g., run tests, verify fix) as the task prompt.
3. **Wait for the subagent result** — do not run pytest or report test results in the main agent. The subagent will run tests and return results.
4. **Present the subagent's output** to the user.

## Example

If the user typed: `/validation Run pytest and confirm all tests pass`

Then you must: Call Task(validation, "Run pytest and confirm all tests pass") and return that subagent's test results.

Do not run tests yourself. Delegate to the validation subagent.
