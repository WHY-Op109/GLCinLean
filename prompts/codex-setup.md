# Codex setup

**Goal.** Prepare this checkout and the workers' host so that Codex can run the session in Codex mode (`AGENTS.md`, "Mode"). The owner sets the goal of `prompts/codex-goal.md` after this setup replies "ready".

Leave every line of work so that a Claude session can take it up from `STATUS.md`.

**Steps**
1. Read `AGENTS.md`, `prompts/task-session.md`, `prompts/codex-goal.md` and `STATUS.md` in full.
2. Run `prompts/task-clean.md`, and delete no branch or worktree that `STATUS.md` names.
3. Check the access, without changing anything:
   - `set -a; . ./.env; set +a` gives `HOST_SSH` and `TAUCETI`; `.env` is local and git ignores it. Write neither value into a tracked file.
   - `gh auth status`, and `gh pr list -R TauCetiProject/TauCeti --author WHY-Op109 --state open --limit 500 --json number --jq length` for the number of our open pull requests.
   - `$TAUCETI workers` shows the workers that "Workers" in `STATUS.md` lists.
   - The done check `tools/check.sh` passes, and the hook `tools/pre-push.sh` is installed (`prompts/rules-builds.md`).
4. Set `AGENT = "codex"` in `tools/deploy-worker-targets.py` and run it with the variables of `.env`. Then `$TAUCETI workers` shows the agent `codex` for the author workers and `repair`.
5. Test the wait. Run `tools/monitor.sh` in the foreground with the settings of "Monitor" in `STATUS.md`, the variables of `.env`, and `DAY_SECONDS=300`; it must end by itself within about five minutes. If a command of yours cannot wait that long, find the longest wait that works, and write it in place of `DAY_SECONDS=10800` in `prompts/codex-goal.md`.
6. Make the first line of "Handoff" in `STATUS.md` "Mode: Codex (since <date>)". Commit the changes of steps 4 to 6 and push to `main`.

**Done when** the checks of steps 3 and 4 pass, the test of step 5 ends by itself, `STATUS.md` says "Mode: Codex", the work is pushed, and the reply says "ready" with the number of placeholders, the result of the done check, the number of our open pull requests and the `DAY_SECONDS` to use. When a check fails, reply with the failure instead and change nothing to work around it.
