---
name: systematic-debugging
description: Use when encountering any bug, test failure, or unexpected behavior before proposing or applying fixes.
---

# Systematic Debugging

Follow this closed-loop process for every bug or failure:

1. **Observe & Reproduce:** Collect real runtime evidence first (stack trace, failing test output, logs, exact command). Never guess from memory.
2. **Locate Root-Cause Boundary:** Trace the exact data flow or state transition where expected behavior diverges from actual behavior. Read only the relevant functions/blocks.
3. **Form Hypothesis -> Minimal Fix:** State the root cause clearly, then apply the smallest diff that fixes the cause (not just the symptom).
4. **Anti-Loop Guard:** If 2 consecutive fix attempts fail with the same symptom, **stop**. Revert speculative edits, re-read the boundary, and report what was tried and what remains unknown.
5. **Verify & Prevent Regression:** Re-run the exact failing test/command plus related checks. Add a regression test when appropriate.
