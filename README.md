# GLCinLean

> **Status:** unreviewed, agent-generated, in progress. Nothing here is checked by an expert yet.

A Lean 4 library for geometric representation theory, built on [Mathlib](https://github.com/leanprover-community/mathlib4) and [Tau Ceti](https://github.com/TauCetiProject/TauCeti), and on it a faithful statement of the global unramified de Rham geometric Langlands conjecture: GLC I (Gaitsgory–Raskin, [arXiv 2405.03599v3](https://arxiv.org/abs/2405.03599v3)), Conjecture 1.6.7. The proof comes after the statement.

## Where it stands

The statement is in `GLCinLean/Statement/`. Its main theorem says that a functor with the two properties of [GLC1] Cor. 1.6.5 exists, and that every such functor is an equivalence. The objects no library has yet (DG categories, D-modules on `Bun_G`, `IndCoh_Nilp(LS_Ǧ)`, …) are placeholders. The plan in `plans/` lists every object the statement uses, down to Mathlib and Tau Ceti; the parts that a Tau Ceti roadmap owns are under `plans/Roadmap/`. [`STATUS.md`](STATUS.md) has the details.

## How the work runs

Agents do the work. The owner starts a session on Opus 5.5 at high effort, in auto mode, with one goal:

    /goal Run the workflow of `prompts/task-session.md`. The goal is met when the session's reply shows either (a) that no `@[placeholder]` is left in `GLCinLean/Statement` and the done check passes, or (b) that every remaining line of work is under "Waiting for the owner" in `STATUS.md`.

[`AGENTS.md`](AGENTS.md) is short and read by every agent but the blind reader ([`CLAUDE.md`](CLAUDE.md) imports it for Claude Code): the goals, a map of the rule files, the writing rules, the sources of code (Mathlib first, then Tau Ceti; parts on a Tau Ceti roadmap are contributed to Tau Ceti), and what a big change is. The other rules are in `prompts/`, and each role reads only the files that its task needs; its definition in `.claude/agents/` names them. The names say what a file is:

| Prompt | What it holds |
|---|---|
| [`goal-statement.md`](prompts/goal-statement.md) | the first goal: when it is reached, the statement, the placeholders |
| [`rules-lean.md`](prompts/rules-lean.md) | doc comments, Lean code, and errors found in papers |
| [`rules-plan.md`](prompts/rules-plan.md) | the plan and the tracker |
| [`rules-builds.md`](prompts/rules-builds.md) | builds, worktrees and the done check |
| [`task-session.md`](prompts/task-session.md) | the workflow of the session: the cycle of steps below, the roles with their models, briefs, merges, when to stop |
| [`task-audit.md`](prompts/task-audit.md) | when due, judge whether the statement, the plan and the workflow still reach the goal in the simplest way |
| [`task-clean.md`](prompts/task-clean.md) | delete the files that are no longer needed, and keep `STATUS.md` thin |
| [`task-start.md`](prompts/task-start.md) | bring the Tau Ceti workers in line with the plan, fold in merged upstream work, and write each ready module |
| [`task-check.md`](prompts/task-check.md) | a checker judges each commit against the papers and the rules before the push |
| [`task-change.md`](prompts/task-change.md) | the small and the big changes; a big change of the plan: the planner proposes, the Codex checker checks, and the change is applied when both agree |
| [`codex-goal.md`](prompts/codex-goal.md), [`codex-setup.md`](prompts/codex-setup.md) | Codex mode |

## Layout

| Path | What it is |
|---|---|
| `GLCinLean/` | the Lean code: the statement (`Statement/Conjecture.lean`), its enhanced categorical placeholders (`Statement/Enhanced.lean`), and the `@[placeholder]` attribute |
| `plans/` | the plan, in the format of the [tracker](https://github.com/bridgekat/tracker): `plans/GLCinLean/` is written here, `plans/Roadmap/<area>/` belongs to a Tau Ceti roadmap |
| `plans-proof/` | the nodes that only the proof of the main theorem needs, in the same format; the tracker does not read it |
| `tools/tracker` | the tracker, a git submodule |
| `tools/check.sh` | the done check: build, warnings, lint, the declaration check, plan checks, the repository check, and the number of placeholders left |
| `tools/check-declarations.lean` | the declaration check, which `tools/check.sh` runs: the axioms of every declaration, no `sorry` in the statement of the main theorem, the placeholder rules, the form of the counterexamples, the examples that the statement requires, and no trivial property in the statement; it lists the fields in `Prop` that the statement uses, for the checker |
| `tools/check-repo.py` | the repository check, which `tools/check.sh` runs: the Lean source, hidden characters, the imports of `GLCinLean.lean`, the paths in the Markdown files, `formalization.yaml` with its map from the papers to the statement's declarations, and the build's warnings |
| `tools/formalization-v0.4.schema.json` | the schema of `formalization.yaml`, copied at a fixed commit of the standard |
| `tools/pre-push.sh` | the git hook that runs the done check before a push to `main` |
| `tools/check-scope.sh` | the check that a branch changes only the files of its brief and no protected file, before the session merges it |
| `tools/test-checks.sh` | the tests of the checks: a case that each check must reject |
| `tools/read-lean.py` | prints a Lean file or module without its long proofs: doc comments, signatures and definitions; one declaration with `--decl`, line numbers with `--lines` |
| `tools/search-decls.py` | searches the declarations of Mathlib and Tau Ceti at the pin by name, by statement and by folder, and at a pin move lists our declarations that the new commit has upstream (`scan`); its index is built with `tools/dump-env.lean` |
| `tools/open-prs.py` | lists the open Tau Ceti pull requests that change a file we import or add a declaration like one of ours |
| `tools/check-module-cycles.py` | checks that no module plan of `plans/` imports another in a cycle, which the tracker does not check |
| `tools/check-upstream-names.py` | checks that each Mathlib or Tau Ceti declaration that the plan names is in the module it names, at the pins |
| `tools/monitor.sh` | the monitor of the workflow: wakes the session when a worker has a fault that persists, when a watched pull request changes state, when the disk is nearly full, when the workers' host is short of memory or its `/tmp` is nearly full, when 90% of the Claude week is used, and once a day |
| `tools/keep-workers-running.sh` | runs on the host of the Tau Ceti workers every half hour: starts the Worker's manager when it is not running, starts it again when it runs without the host's proxy, ends a Lean process of a worker that sleeps without end, ends a process of the Worker that is in a loop without a pause, and removes the stale scratch files of the workers' agents from `/tmp` |
| `tools/deploy-worker-targets.py` | validates the target list and the author workers of `docs/worker-targets/` on the workers' host and puts them there |
| `tools/watch-followups.sh` | the watcher of the follow-up pull requests in Tau Ceti: deploys the workers again when the set of open follow-ups changes; reads the workers' host from `.env` |
| `tools/tex-locator.awk` | gives the paper's number (for example Conj. 1.6.7) of a line of its TeX |
| `prompts/` | the rule files, the goal file and the task prompts (table above) |
| `CITATION.cff` | how to cite the library |
| `.github/ISSUE_TEMPLATE/` | the issue form for reporting an error |
| `formalization.yaml` | the project's metadata in the format of the Mathlib Initiative's standard: sources, automation, fidelity, review status |
| `AGENTS.md` | the goals, the map of the rule files and the rules that every agent needs |
| `CLAUDE.md` | one line, `@AGENTS.md`: Claude Code reads `CLAUDE.md`, and this import gives it the same rules |
| `STATUS.md` | the current state of the work |
| `.claude/agents/` | the subagent roles of the workflow, each with its model and effort, and the files it reads |
| `.codex/agents/` | the same roles for Codex: each sets its model and effort and points to its file in `.claude/agents/` |
| `docs/references.bib` | the papers cited, with their arXiv versions |
| `docs/papers.md` | one line per paper on what it covers, and how to search its TeX |
| `docs/blueprint-providers.md` | the Mathlib, Tau Ceti and roadmap snapshot the plan was checked against |
| `docs/worker-targets/` | the rules of the Tau Ceti workers (`README.md`), their target list (`targets.md`), the author workers and their areas (`workers.tsv`), the follow-up items and their workers (`followups.md`, `followups.tsv`), and what Tau Ceti main has for each area (`notes/<Area>.txt`) |
| `.lake-config/` | the Lake configuration that the builds use (`LAKE_CONFIG`): it names Tau Ceti's public build cache |
| `notes/` | check, change and audit reports: `prompts/task-check.md`, `prompts/task-change.md` and `prompts/task-audit.md` write them, and each is deleted when its findings are applied. `notes/reviewer-impact/` holds the repair of the reviewer's lenient reviews ("Handoff" in `STATUS.md`) |

## Expect mistakes

Agents wrote this library, and no expert has checked it yet. A definition may not say what the paper says, even where the checks pass: the checks compare each definition with the paper's text, but they cannot prove that the two agree. The module doc comment of [`GLCinLean.lean`](GLCinLean.lean) lists each known difference from the papers, and each error found in them.

## Reporting issues

Report an error with the issue form "Error in the statement or the library" (in the Issues tab): name the Lean declaration, the place in the paper, and how they differ. An example on which they differ helps most. The session that runs the work reads the open issues each day, checks each report against the paper, and answers it in the issue.

## Build

    git clone --recurse-submodules https://github.com/WHY-Op109/GLCinLean
    cd GLCinLean
    export LAKE_CONFIG=$PWD/.lake-config/lake-config.toml LAKE_CACHE_DIR=$PWD/.lake/cache
    lake exe cache get
    lake cache get --service tauceti-public --repo TauCetiProject/TauCeti --package TauCeti
    lake build                   # the first build may compile some Tau Ceti modules (see `prompts/rules-builds.md`)
    lake exe tracker status      # progress against the plan

## Licence

Apache-2.0 ([`LICENSE`](LICENSE)).
