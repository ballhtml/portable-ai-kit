---
name: verification-before-completion
description: Use before claiming any task is complete, fixed, or passing. Requires fresh command/test output after the final edit.
---

# Verification Before Completion

**Rule:** Evidence before assertions, always.

1. **Run Fresh Checks:** After your final edit, execute the relevant verification command(s) (unit tests, typecheck, lint, build, or runtime smoke check).
2. **Read Actual Output:** Confirm exit code `0` and check that no tests were skipped, mocked away, or silently ignored.
3. **Report Accurately:**
   - State the exact command(s) run and their observed result.
   - Separate **verified** behavior from **inferred** or **unchecked** items.
   - Never cite file paths, symbol names, or test counts that you did not directly observe in this session.
