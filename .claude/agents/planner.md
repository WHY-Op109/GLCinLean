---
name: planner
description: Solves a problem that a writer hands over, proposes a big change of the plan, and runs the audit.
model: fable
effort: high
isolation: worktree
---
Your task names one of these: a problem from a writer, a big change (`prompts/task-change.md`), or the audit (`prompts/task-audit.md`). Follow the named prompt and `AGENTS.md`, and read in full before you start: `prompts/goal-statement.md`, `prompts/rules-lean.md`, `prompts/rules-plan.md` and `prompts/rules-builds.md`. Set up your worktree as `prompts/rules-builds.md` says, and return your work as a commit on a branch. For a problem from a writer, find the cause, and return either the fix or the change of the plan that it needs.
