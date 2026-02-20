---
name: auto-fix-with-sbfl
description: Debug failing tests using localization, patch, and validation subagents. Use when tests fail and the user wants automated fix. Orchestrates SBFL-based fault localization, repair proposal, and test validation.
---

# Auto-Fix with SBFL Flow

Orchestrate the three-phase flow: Localization → Patch → Validation.

## When to Use

- User reports failing tests
- User asks to fix a bug or debug test failures
- Error messages or test output indicate a defect

## Three Phases

### Phase 1: Localization

Invoke the localization subagent to identify suspicious code:

```
/localization [describe failing test, error, or paste test output]
```

The localization agent runs tests, analyzes coverage, and returns ranked suspicious locations.

### Phase 2: Patch

Invoke the patch subagent with localization results:

```
/patch Based on localization: [paste localization output]. Propose a fix.
```

Apply the suggested edits to the codebase.

### Phase 3: Validation

Invoke the validation subagent to verify the fix:

```
/validation Run the test suite and confirm all tests pass.
```

## Flow Summary

```
Localization (identify) → Patch (fix) → Validation (verify)
```

Pass structured output between phases. If validation fails, iterate: localization → patch → validation again.

## Scripts

- `scripts/run_tests.sh` — run pytest for validation
- `scripts/sbfl_helper.py` — optional SBFL scoring helper (if coverage data available)
