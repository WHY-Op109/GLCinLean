# GLCinLean

A Lean formalisation of a faithful statement of the geometric Langlands conjecture, with the supporting definitions it needs: GLC I ([GLC1], arXiv 2405.03599v3) Conj. 1.6.7, de Rham, characteristic 0, over any algebraically closed field `k`.

## Goals

- The first goal is the statement: every placeholder of the statement is replaced by a real definition, and the done check passes. Its guidance and requirements are in `prompts/goal-statement.md`.
- The second goal is the proof of the main theorem. It starts after the first goal; until then nobody works on its plan in `plans-proof/`.
- The current goal is the first goal.

## Where the guidance is

Read in full the files that your task needs before you start. Your role's definition in `.claude/agents/` names them; the session's are in "Read first" of `prompts/task-session.md`.

| File | What it holds |
|---|---|
| `STATUS.md` | the state of the work |
| `prompts/goal-statement.md` | the guidance and the requirements of the current goal |
| `prompts/guide-lean.md` | doc comments, Lean code, and errors found in papers |
| `prompts/guide-plan.md` | the plan and the tracker |
| `prompts/guide-builds.md` | builds, worktrees and the done check |
| `prompts/task-session.md` | the workflow of the session: the cycle, the roles with their models and efforts, briefs, merges, when to stop |
| `prompts/task-start.md`, `task-check.md`, `task-change.md`, `task-audit.md`, `task-clean.md` | one task each |
| `docs/worker-targets/README.md` | the Tau Ceti workers |
| `docs/papers.md`, `docs/references.bib` | the papers |

## Writing

- Use plain, understandable, structured words in all text. Use one term for each concept.
- In text that agents read (`AGENTS.md`, `prompts/`, `.claude/agents/`, `STATUS.md`, the plan, `docs/`, and the briefs given to subagents), state the current facts, the actions to take, and the reasons needed to act. Leave out who the text is for or not for, what it replaces, how it came about, and what changed since an earlier version.

## Sources of code

- Use Mathlib first, then Tau Ceti. Search both before defining anything, and before a proof longer than a few lines (its goal and its key steps): Mathlib at the pin, Tau Ceti at the pin and on its `main`. `tools/search-decls.py` searches the pins by name and by statement; `python3 tools/search-decls.py scan TauCeti main` lists the declarations of Tau Ceti `main` that are new since the pin (it fetches into `.lake/packages/TauCeti` and writes only under the git-ignored `.lake/`, so a task that changes no file may run it), and `git -C .lake/packages/TauCeti grep <pattern> origin/main` reads their source.
- `.lake/packages/TauCeti` is a partial clone: git downloads what it lacks, one object at a time. Run the scan before a `git grep` on `origin/main`, because it fetches the files in one batch. Never run `git log` with a path or with `-S` there, because it downloads gigabytes; for the history of a path use `gh api 'repos/TauCetiProject/TauCeti/commits?path=<path>&since=<date>'`.
- Never duplicate Mathlib or Tau Ceti, not even as a thin wrapper, a restatement or a parallel API: what they have need not be written again. The one exception is an object with which the goal cannot be reached even in principle. Then write the new object, and its doc comment says why the existing one cannot serve. Factor near-copies in this repository into one construction.
- Parts covered by a Tau Ceti roadmap go to Tau Ceti, through Tau Ceti's Worker, under Tau Ceti's own `AGENTS.md` and `COORDINATION.md`, from the fork `WHY-Op109/TauCeti`. The roadmap owns these parts, so a second copy here would compete with it. Everything else is written here. Apart from the Tau Ceti workers, agents only read Tau Ceti and its roadmaps: they open no pull request, issue or comment there.

## Changes

- Every commit message ends with a signature that names the model and its reasoning effort: `Co-Authored-By: Claude <model id>-<effort> <noreply@anthropic.com>` or `Co-Authored-By: Codex <model id>-<effort> <noreply@openai.com>`, for example `Claude claude-opus-5-6-high`. The agent that makes the commit gives its own model and effort, in place of a signature with only a model name. In Claude Code, `$CLAUDE_EFFORT` in the shell holds the effort; in Codex, it is the `model_reasoning_effort` of the run.
- A change to `GLCinLean/Statement/`, the replacement of a placeholder included, or to the meaning, the route or the provider of a planned definition, is a big change: stop that line of work; the change is made only through `prompts/task-change.md`, which lists the small and the big changes. When unsure whether a change is big, treat it as big.
- A subagent may finish without completing its task if the task is ill-specified, impossible, or far larger than expected, and may raise suspicions about its task or nearby code.
