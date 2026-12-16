# Contributing to GLCinLean

Agents write this project, and the owner runs their sessions. To report an error in the statement or the library, use the issue form described in [`README.md`](README.md#reporting-issues).

## How the work runs

The owner starts a session in this folder, on Claude Code (Opus 5.5, high effort, auto mode) or on Codex (`codex`; `.codex/config.toml` sets its model, effort and speed), with one goal:

    /goal Run the workflow of `prompts/task-session.md`. The goal is met when the session's reply shows either (a) that no `@[placeholder]` is left in `GLCinLean/Statement` and the done check passes, or (b) that every remaining line of work is under "Waiting for the owner" in `STATUS.md`.

[`AGENTS.md`](AGENTS.md) is short and read by every agent but the blind reader ([`CLAUDE.md`](CLAUDE.md) imports it for Claude Code): the goals, a map of the guidance files, the writing guidance, the sources of code, and what a big change is. The other guidance is in `prompts/`, and each role reads only the files that its task needs; its definition in `.claude/agents/` names them.

| Prompt | What it holds |
|---|---|
| [`goal-statement.md`](prompts/goal-statement.md) | the first goal: when it is reached, the statement, the placeholders |
| [`guide-lean.md`](prompts/guide-lean.md) | doc comments, Lean code, and errors found in papers |
| [`guide-plan.md`](prompts/guide-plan.md) | the plan and the tracker |
| [`guide-builds.md`](prompts/guide-builds.md) | builds, worktrees and the done check |
| [`task-session.md`](prompts/task-session.md) | the workflow of the session: the cycle, the roles with their models and efforts, briefs, merges, when to stop |
| [`task-audit.md`](prompts/task-audit.md) | when due, judge whether the statement, the plan and the workflow still reach the goal in the simplest way |
| [`task-clean.md`](prompts/task-clean.md) | delete the files that are no longer needed, and keep `STATUS.md` thin |
| [`task-start.md`](prompts/task-start.md) | bring the Tau Ceti workers in line with the plan, fold in merged upstream work, and write each ready module |
| [`task-check.md`](prompts/task-check.md) | a checker judges each commit against the papers and the guidance before the push |
| [`task-change.md`](prompts/task-change.md) | the small and the big changes; a big change: the planner proposes, the second checker checks, and the change is applied when both agree |

## Layout

**Lean code and plans**

| Path | What it is |
|---|---|
| `GLCinLean/` | the Lean code: the statement (`Statement/Conjecture.lean`), the definitions on which it is built, the counterexamples to errors in the papers (`Counterexamples/`), and the attributes `@[placeholder]` and `@[counterexample]` |
| `plans/` | the plan, in the format of the [tracker](https://github.com/bridgekat/tracker): `plans/GLCinLean/` is written here, `plans/Roadmap/<area>/` belongs to a Tau Ceti roadmap |
| `plans-proof/` | the nodes that only the proof of the main theorem needs; the tracker does not read it |
| `.lake-config/` | the Lake configuration of the builds; it names Tau Ceti's public build cache |

**Tools** (each describes itself in its header)

| Path | What it is |
|---|---|
| `tools/check.sh` | the done check |
| `tools/check-declarations.lean` | the declaration check, run by the done check on the compiled declarations |
| `tools/check-repo.py` | the repository check, run by the done check on the files |
| `tools/check-module-cycles.py`, `tools/check-upstream-names.py` | checks of the plan: no cycle between module plans; each upstream name is where the plan says |
| `tools/check-scope.sh` | checks that a branch changes only the files of its brief |
| `tools/test-checks.sh` | the tests of the checks |
| `tools/pre-push.sh` | the git hook that runs the done check before a push to `main` |
| `tools/read-lean.py` | prints a Lean file without its long proofs |
| `tools/search-decls.py`, `tools/dump-env.lean` | search the declarations of Mathlib and Tau Ceti at the pins |
| `tools/open-prs.py` | lists open Tau Ceti pull requests that touch files we import |
| `tools/monitor.sh`, `tools/watch-followups.sh` | wake the session when the workers or the pull requests need it |
| `tools/deploy-worker-targets.py`, `tools/keep-workers-running.sh` | put the target list and the Tau Ceti workers on their host, and keep them running |
| `tools/tex-locator.awk` | gives the paper's number of a line of its TeX |
| `tools/tracker` | the tracker, a git submodule |
| `tools/formalization-v0.4.schema.json` | the schema of `formalization.yaml` |

**Guidance, records and metadata**

| Path | What it is |
|---|---|
| `AGENTS.md`, `CLAUDE.md`, `prompts/` | the guidance of the agents |
| `.claude/agents/`, `.codex/` | the roles of the agents, each with its model and effort, for Claude Code and for Codex |
| `STATUS.md` | the current state of the work |
| `docs/papers.md`, `docs/references.bib` | the papers, what each covers, and how to search its TeX |
| `docs/blueprint-providers.md` | the Mathlib, Tau Ceti and roadmap snapshot the plan was checked against |
| `docs/worker-targets/` | the Tau Ceti workers: their guidance, target lists, areas, and the record of the forbidden reviewer worker (`reviewer.md`) |
| `notes/` | reports of checks, changes and audits, deleted when their findings are applied |
| `formalization.yaml` | the project's metadata in the format of the Mathlib Initiative's standard |
| `CITATION.cff` | how to cite the project |
| `.github/ISSUE_TEMPLATE/` | the issue form for reporting an error |
