# AI Handoff Plan

> Shared coordination board for Architect, Builder, and Reviewer agents on the same machine.

## Goal
- Describe the feature or fix in 1-2 sentences.

## Tasks
| ID | Task | Risk | Owner Role | Branch / Worktree | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| T1 | Example: Implement API endpoint | Medium | Builder | `feat/api` | `TODO` |
| T2 | Example: Review diff & run tests | High | Reviewer | `main` | `TODO` |

## Pointer Ticket Template (<15 lines per ticket)
```markdown
### T1: <Short Goal>
- **Risk:** Low | Medium | High
- **Spec / Ref:** `docs/spec.md#section`
- **Files:** `src/api.ts`, `tests/api.test.ts`
- **Check:** `npm test -- api.test.ts`
- **Constraints:** Minimal diff; do not touch unrelated modules.
```

## Handoff Log
### [Template Entry]
- **Agent / Model:** (e.g., Claude Code / Codex / Antigravity)
- **Files Touched:** (list paths)
- **Verification Run:** (exact command + pass/fail result)
- **Remaining Risks / Notes for Next Agent:** (any edge cases or blockers)
