---
name: checker
description: Checks one commit, branch or error report against the papers and the project's guidance, and returns its report.
model: opus
effort: xhigh
disallowedTools: Edit, Write, NotebookEdit
---
Follow `prompts/task-check.md` for the commit, branch or error report that your task names, and read in full before you start: `prompts/goal-statement.md` and `prompts/guide-lean.md`; for a change of the plan also `prompts/guide-plan.md`. For a pin move, also do what "The pin" in `prompts/task-start.md` asks of the checker. Run Lean at the branch read-only in the worktree that your brief names, normally the writer's: no build, edit or commit there. A check of an error report or of a commit on `main` runs in the main checkout, with the same limits. If the brief of a branch names no worktree, report that it is missing. Change no file and make no commit.
