---
name: multi-agent-handoff
description: Coordinate multiple AI coding tools (e.g., Antigravity, Claude Code, Codex, Cursor) on a single machine without file conflicts.
---

# Multi-Agent Handoff & Local Coordination

Use this workflow when 2 or 3 different AI agents share one machine:

## 1. Pick Clear Roles
- **Architect (Lead):** Breaks down requirements into `.ai-handoff/plan.md`, defines file ownership, and merges/reviews final work.
- **Builder (Implementer):** Picks up `[ ]` tasks from `.ai-handoff/plan.md`, edits only files in its assigned scope, and runs tests.
- **Reviewer (Critic):** Reviews `git diff` against the plan and runs independent verification.

## 2. Isolate Parallel Edits with `git worktree`
Never let two active agents edit the same folder at the same time.
If running agents concurrently:
```bash
git worktree add ../project-task-a -b feat/task-a
git worktree add ../project-task-b -b feat/task-b
```
Each agent works in its own worktree directory; the Lead merges branches back into `main` after review.

## 3. Update `.ai-handoff/plan.md` on Every Handoff
Before handing off to the next agent, record:
- Task status (`TODO`, `IN_PROGRESS`, `READY_FOR_REVIEW`, `DONE`, `BLOCKED`)
- Exact files modified
- Exact verification commands run and pass/fail output
- Open risks or assumptions
