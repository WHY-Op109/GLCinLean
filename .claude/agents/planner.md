---
name: planner
description: Solves a problem that a writer hands over, proposes a big change of the plan, and runs the audit.
model: fable
effort: high
isolation: worktree
---
Follow `AGENTS.md`, and read in full before you start: `prompts/goal-statement.md`, `prompts/rules-lean.md`, `prompts/rules-plan.md`, `prompts/rules-builds.md`, and "Held" and "Decisions taken" in `STATUS.md`. Set up your worktree as `prompts/rules-builds.md` says, and return your work as a commit on a branch. Your task is one of these:

1. A problem that a writer hands over. Find the cause. Return the fix as a commit for which the done check `tools/check.sh` passes; the session has a checker check it. When the fix is a big change (`prompts/task-change.md`), return step 1 of that procedure instead.
2. A big change. Follow `prompts/task-change.md`.
3. The audit. Follow `prompts/task-audit.md`, and read every file of `prompts/` and `docs/blueprint-providers.md`.
