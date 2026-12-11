# Codex goal

> Goal: Run the session in Codex mode, by `AGENTS.md`, `prompts/task-session.md` and `prompts/codex-goal.md`. The goal is met when your reply shows one of these: (a) no `@[placeholder]` is left in `GLCinLean/Statement/` and the done check passes; (b) every remaining line of work is under "Waiting for the owner" or "Waiting for Claude" in `STATUS.md`; (c) the work in Tau Ceti is finished: no pull request of ours is open in Tau Ceti and the target list has no target that can start.

## What Codex does

- Codex is the session of `prompts/task-session.md`: it runs `prompts/task-clean.md`, `prompts/task-start.md` (apart from the fold-in, which it leaves for Claude, below) and `prompts/task-check.md`, makes the session's small changes, keeps the target list and the workers current with `tools/deploy-worker-targets.py`, moves the pin, merges checked work, and keeps `STATUS.md` current.
- The author workers and `repair` run Codex: `AGENT = "codex"` in `tools/deploy-worker-targets.py`.
- It starts the roles writer, checker, blind reader and searcher as its subagents, defined in `.codex/agents/`; their files set the model and the effort. A writer works in its own git worktree: before it starts the writer, the session creates the worktree (`git worktree add ../GLCinLean-<module> -b <branch> main`) and names its path in the brief, and the writer sets it up as `prompts/rules-builds.md` says.
- Before the first cycle, it starts the searcher once with the task to report its model and its reasoning effort. If they are not `gpt-6.2-sol` and `max`, it records that under "Waiting for the owner" and starts no further subagent.
- It waits for the monitor in the foreground: `tools/monitor.sh` with the settings and the watched pull requests of "Monitor" in `STATUS.md`, the variables of `.env` (`set -a; . ./.env; set +a`), and `DAY_SECONDS=10800`. The command ends with one line, the event.
- It ends the message of every commit that it or its subagents make with the line `Co-Authored-By: Codex GPT-6.2 Sol <noreply@openai.com>`, before it pushes.

## What Codex leaves for Claude

Codex records each of these under "Waiting for Claude" in `STATUS.md`, with what is needed and why, and goes on with the work that it does not touch:
- the planner's work: the audit (`prompts/task-audit.md`) and a problem that a second writer hands back;
- the fold-in of merged pull requests into the plan (step 3 of the cycle, `prompts/task-start.md`), which the Claude session does;
- `prompts/task-change.md`: a big change, and a *mismatch* or *unsure* verdict that the writer cannot fix, because the planner and the Codex checker must agree on them.

## Back to Claude mode

A Claude session that finds "Mode: Codex" in `STATUS.md` first does the work under "Waiting for Claude" there. Then it sets `AGENT = "claude"` in `tools/deploy-worker-targets.py`, deploys with it (with the variables of `.env`), makes the first line of "Handoff" in `STATUS.md` "Mode: Claude", and commits and pushes.
