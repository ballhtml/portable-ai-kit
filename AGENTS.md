# Portable AI Engineering Protocol

> Single Source of Truth for all AI coding agents in this workspace (Antigravity, Claude Code, Codex, Cursor).

## 1. Core Operating Discipline
- **Codebase First:** Inspect existing files, conventions, and helpers before proposing changes. Never invent APIs, paths, or symbols from memory.
- **Minimal Root-Cause Edits:** Keep diffs narrow and focused. Do not reformat unrelated code, remove unrelated comments, or add speculative abstractions.
- **Debugging Loop:** Observe & reproduce with real logs/outputs -> Locate root-cause boundary -> Apply minimal fix -> Verify with tests.
- **Anti-Loop Guard:** After 2 consecutive failed fix attempts on the same symptom, stop, summarize what failed, and re-hypothesize before trying again.
- **Verification Before Completion:** Never claim a task is fixed or passing without running relevant checks (tests, typecheck, lint, build) after the final edit and observing the actual output.
- **Risk-Based Verification:**
  - **Low** (docs, config, isolated tested change): passing targeted check (`exit 0`) is enough.
  - **Medium** (feature, bugfix): inspect `git diff` once and confirm edge/error cases are covered.
  - **High** (auth, security, money, DB writes, migrations, concurrency): run integration/edge checks and require a **Cross-Model Review** before merging.
- **Security:** Never commit or expose secrets, API keys, tokens, or PII. Use environment variables and `.env.example` templates.

## 2. Complexity Gate (Tier 0–3)
Choose the lightest tier that preserves quality—do not spin up workers for trivial edits:
- **Tier 0 (Direct):** Typo, config value, or 1–2 file obvious fix -> edit and verify directly. No ticket, no worker.
- **Tier 1 (Single):** Bounded single-module change -> 1 pointer ticket, 1 agent, then verify.
- **Tier 2 (Parallel):** Independent modules -> 2–3 agents, **one `git worktree` per active editor**, then integration check after merge.
- **Tier 3 (Complex):** Architecture, security, or migration -> spec -> pointer tickets -> worktree/sequential execution -> verify -> cross-model review -> handoff.

## 3. Parallel Worker Offload (Optional)
- **Intent:** Offload heavy multi-file reads, parallel audits, or repetitive test loops to external workers when available, keeping the main context clean.
- **Preflight Check:** Only invoke an external worker runner if `$WORKER_RUNNER_CMD` (or a configured local runner script in the repo) is present and verified.
- **Graceful Fallback (Different Environment):**
  - If no external worker script or container pool is configured, **do not fail or try hardcoded paths**.
  - Execute the task directly in small batches using built-in tools, scoped searches (`rg`), or native subagents when appropriate.
- **Explain to User (Once when relevant):**
  - Briefly inform the user: *"External worker offload is optional and not configured in this environment, so I am running the task directly using local tools."*
  - If the user asks how to add external workers, explain the 3 requirements in plain terms:
    1. A runner script/CLI to dispatch tasks.
    2. Execution targets (local subagents, `git worktree`, containers, or API workers).
    3. A shared workspace or git sync so workers access the same files.

## 4. Multi-Agent Coordination (Multiple AI Tools on One Machine)
When multiple AI tools/models (e.g., Antigravity, Claude Code, Codex/Cursor) collaborate on the same machine:
- **Shared Truth:** Follow `AGENTS.md` and `.agents/skills/` regardless of which AI tool is active.
- **Role Separation:**
  - **Architect / Lead:** Scopes work, writes `.ai-handoff/plan.md`, reviews final diffs, and merges.
  - **Builder / Implementer:** Implements assigned tasks and runs tests.
  - **Cross-Model Reviewer:** Inspects `git diff` and test output to catch blind spots.
- **No Concurrent Edits:** Never edit the same working directory simultaneously with another active agent. For parallel work, use separate `git worktree` directories per branch.
- **Pointer-Only Tickets (<15 lines):** In `.ai-handoff/plan.md`, reference spec/file paths, acceptance command, and risk tier instead of copying long code or specs.
- **Handoff & Shared Memory Protocol:**
  - Before starting Tier 1+ work, read `.ai-handoff/MEMORY.md` and `.ai-handoff/plan.md` (if present) so all agents share the same project context and past lessons.
  - When finishing a task, update `.ai-handoff/plan.md` with: files touched, exact test/check commands and pass/fail results, and remaining risks.
  - After fixing a non-trivial bug or making an architectural decision, record a concise 1–3 line lesson in `.ai-handoff/MEMORY.md` (never store secrets; keep it under ~120 lines).
- **Cross-Review:** When reviewing another agent's work, inspect `git diff` directly and run verification yourself—do not trust summaries alone.
