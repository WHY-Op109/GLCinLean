# GLCinLean

> **Status:** unreviewed, agent-generated, in progress. Nothing here is checked by an expert yet.

A Lean 4 library for geometric representation theory, built on [Mathlib](https://github.com/leanprover-community/mathlib4) and [Tau Ceti](https://github.com/TauCetiProject/TauCeti), and on it a faithful statement of the global unramified de Rham geometric Langlands conjecture: GLC I (Gaitsgory–Raskin, [arXiv 2405.03599v3](https://arxiv.org/abs/2405.03599v3)), Conjecture 1.6.7. The proof comes after the statement.

## Where it stands

The statement is in `GLCinLean/Statement/`. Its main theorem says that a functor with the two properties of [GLC1] Cor. 1.6.5 exists, and that every such functor is an equivalence. The objects no library has yet (DG categories, D-modules on `Bun_G`, `IndCoh_Nilp(LS_Ǧ)`, …) are placeholders. The plan in `plans/` lists every object the statement uses, down to Mathlib and Tau Ceti; the parts that a Tau Ceti roadmap owns are under `plans/Roadmap/`. [`STATUS.md`](STATUS.md) has the details.

## How the work runs

Agents do the work. The owner starts a session in this folder, on Claude Code (Opus 5.5, high effort, auto mode) or on Codex (`codex`; `.codex/config.toml` sets its model, effort and speed), with one goal:

    /goal Run the workflow of `prompts/task-session.md`. The goal is met when the session's reply shows either (a) that no `@[placeholder]` is left in `GLCinLean/Statement` and the done check passes, or (b) that every remaining line of work is under "Waiting for the owner" in `STATUS.md`.

[`AGENTS.md`](AGENTS.md) is short and read by every agent but the blind reader ([`CLAUDE.md`](CLAUDE.md) imports it for Claude Code): the goals, a map of the guidance files, the writing guidance, the sources of code (Mathlib first, then Tau Ceti; parts on a Tau Ceti roadmap are contributed to Tau Ceti), and what a big change is. The other guidance is in `prompts/`, and each role reads only the files that its task needs; its definition in `.claude/agents/` names them. The names say what a file is:

| Prompt | What it holds |
|---|---|
| [`goal-statement.md`](prompts/goal-statement.md) | the first goal: when it is reached, the statement, the placeholders |
| [`guide-lean.md`](prompts/guide-lean.md) | doc comments, Lean code, and errors found in papers |
| [`guide-plan.md`](prompts/guide-plan.md) | the plan and the tracker |
| [`guide-builds.md`](prompts/guide-builds.md) | builds, worktrees and the done check |
| [`task-session.md`](prompts/task-session.md) | the workflow of the session: the cycle of steps below, the roles with their models and efforts, briefs, merges, when to stop |
| [`task-audit.md`](prompts/task-audit.md) | when due, judge whether the statement, the plan and the workflow still reach the goal in the simplest way |
| [`task-clean.md`](prompts/task-clean.md) | delete the files that are no longer needed, and keep `STATUS.md` thin |
| [`task-start.md`](prompts/task-start.md) | bring the Tau Ceti workers in line with the plan, fold in merged upstream work, and write each ready module |
| [`task-check.md`](prompts/task-check.md) | a checker judges each commit against the papers and the guidance before the push |
| [`task-change.md`](prompts/task-change.md) | the small and the big changes; a big change of the plan: the planner proposes, the second checker checks, and the change is applied when both agree |

## Layout

| Path | What it is |
|---|---|
| `GLCinLean/` | the Lean code: the statement (`Statement/Conjecture.lean`), the library on which it is built, the Lean counterexamples to errors in the papers (`Counterexamples/`), and the attributes `@[placeholder]` and `@[counterexample]` |
| `plans/` | the plan, in the format of the [tracker](https://github.com/bridgekat/tracker): `plans/GLCinLean/` is written here, `plans/Roadmap/<area>/` belongs to a Tau Ceti roadmap |
| `plans-proof/` | the nodes that only the proof of the main theorem needs, in the same format; the tracker does not read it |
| `tools/tracker` | the tracker, a git submodule |
| `tools/check.sh` | the done check; its header lists its steps |
| `tools/check-declarations.lean` | the declaration check, which `tools/check.sh` runs on the compiled declarations; its header lists the checks and what it prints |
| `tools/check-repo.py` | the repository check, which `tools/check.sh` runs on the files of the repository; its header lists the checks |
| `tools/formalization-v0.4.schema.json` | the schema of `formalization.yaml`, copied at a fixed commit of the standard |
| `tools/pre-push.sh` | the git hook that runs the done check before a push to `main` |
| `tools/check-scope.sh` | the check that a branch changes only the files of its brief and no protected file, before the session merges it |
| `tools/test-checks.sh` | the tests of the checks, the reader, the search and the pre-push hook: cases that each must reject and cases that each must accept |
| `tools/read-lean.py` | prints a Lean file or module without its long proofs: doc comments, signatures and definitions; one declaration with `--decl`, line numbers with `--lines` |
| `tools/search-decls.py` | searches the declarations of Mathlib and Tau Ceti at the pin by name, by statement and by folder, and at a pin move lists our declarations that the new commit has upstream (`scan`); its index is built with `tools/dump-env.lean` |
| `tools/open-prs.py` | lists the open Tau Ceti pull requests that change a file we import or add a declaration like one of ours |
| `tools/check-module-cycles.py` | checks that no module plan of `plans/` imports another in a cycle, which the tracker does not check |
| `tools/check-upstream-names.py` | checks that each Mathlib or Tau Ceti declaration that the plan names is in the module it names, at the pins |
| `tools/monitor.sh` | the monitor of the workflow: wakes the session when the workers, the pull requests, the disk or the workers' host need it, and once a day; its header lists the events |
| `tools/keep-workers-running.sh` | keeps the Tau Ceti workers running, from cron on their host; its header lists what it does, how to install it and where it logs |
| `tools/deploy-worker-targets.py` | validates the target list and the author workers of `docs/worker-targets/` on the workers' host and puts them there |
| `tools/watch-followups.sh` | the watcher of the follow-up pull requests in Tau Ceti: deploys the workers again when the set of open follow-up pull requests outside the merge queue changes; reads the workers' host from `.env` |
| `tools/tex-locator.awk` | gives the paper's number (for example Conj. 1.6.7) of a line of its TeX |
| `prompts/` | the guidance files, the goal file and the task prompts (table above) |
| `CITATION.cff` | how to cite the library |
| `.github/ISSUE_TEMPLATE/` | the issue form for reporting an error |
| `formalization.yaml` | the project's metadata in the format of the Mathlib Initiative's standard: sources, automation, fidelity, review status |
| `AGENTS.md` | the goals, the map of the guidance files and the guidance that every agent needs |
| `CLAUDE.md` | one line, `@AGENTS.md`: Claude Code reads `CLAUDE.md`, and this import gives it the same guidance |
| `STATUS.md` | the current state of the work |
| `.claude/agents/` | the subagent roles of the workflow, each with its model and effort, and the files it reads |
| `.codex/` | the session's settings on Codex (`config.toml`) and the same roles for Codex (`agents/`): each role sets its model and effort |
| `docs/references.bib` | the papers cited, with their arXiv versions |
| `docs/papers.md` | one line per paper on what it covers, and how to search its TeX |
| `docs/blueprint-providers.md` | the Mathlib, Tau Ceti and roadmap snapshot the plan was checked against |
| `docs/worker-targets/` | the guidance of the Tau Ceti workers (`README.md`), their target list (`targets.md`), the author workers and their areas (`workers.tsv`), the follow-up items and their workers (`followups.md`, `followups.tsv`), and what Tau Ceti main has for each area (`notes/<Area>.txt`), and the reviewer worker that we had, why it is forbidden and what restoring it would need (`reviewer.md`) |
| `.lake-config/` | the Lake configuration that the builds use (`LAKE_CONFIG`): it names Tau Ceti's public build cache |
| `notes/` | check, change and audit reports: `prompts/task-check.md`, `prompts/task-change.md` and `prompts/task-audit.md` write them, and each is deleted when its findings are applied. `notes/reviewer-impact/` holds the repair of the reviewer's lenient reviews ("Handoff" in `STATUS.md`) |

## Expect mistakes

Agents wrote this library, and no expert has reviewed it yet. A definition can differ from the paper that it formalises even when every check passes.

Each change goes through these checks:

- **The checker** ([`prompts/task-check.md`](prompts/task-check.md)), an agent on a stronger model than the writer, judges each new or changed definition against the cited passage of the paper. Its verdict rests on a blind reading: a second agent ([`.claude/agents/blind-reader.md`](.claude/agents/blind-reader.md)) sees only the Lean code, without its doc comment, and states in plain mathematics what the code says.
- **The second checker** ([`prompts/task-change.md`](prompts/task-change.md)), a model of the other provider (Codex when the session runs on Claude Code, Claude when it runs on Codex), checks each change to the statement or to the route of a planned definition, in rounds until it agrees.
- **The done check** ([`tools/check.sh`](tools/check.sh)) runs before each push to `main`. It builds the library and runs the linter. Its declaration check ([`tools/check-declarations.lean`](tools/check-declarations.lean)) verifies the axioms of every declaration, the placeholders, and the examples and counterexamples that rule out a trivial reading of the statement.

The agents judge the meaning, and the programs check the form. A wrong reading of a paper can pass all of them, so a review by an expert remains the final test.

The module doc comment of [`GLCinLean.lean`](GLCinLean.lean) lists each known difference from the papers and each error found in them. To report a new one, see "Reporting issues" below.

## Reporting issues

Report an error with the issue form "Error in the statement or the library" (in the Issues tab): name the Lean declaration, the place in the paper, and how they differ. An example on which they differ helps most. While a session runs the work, it reads the open issues, checks each report against the paper, and answers it in the issue.

## Versions

The library is built and checked against the following pinned versions. The authoritative pins are `lean-toolchain` and `lake-manifest.json`; this table is updated whenever the pins move.

| Dependency | Pinned version | Date of the commit |
|---|---|---|
| Lean 4 | [`v4.37.0-rc2`](https://github.com/leanprover/lean4/releases/tag/v4.37.0-rc2) (release candidate) | |
| Mathlib | [`a7bad5ae42e320dcf36ebf887120108d5239c727`](https://github.com/leanprover-community/mathlib4/commit/a7bad5ae42e320dcf36ebf887120108d5239c727) (`master`) | 2026-12-09 |
| Tau Ceti | [`b38e00ea26b2f42e0e196c69c8d0c17898deef93`](https://github.com/TauCetiProject/TauCeti/commit/b38e00ea26b2f42e0e196c69c8d0c17898deef93) (`main`) | 2026-12-14 |

Tau Ceti fixes the Mathlib commit and the Lean toolchain: when the Tau Ceti pin moves, Mathlib and Lean move to the versions that Tau Ceti names.

## Build

    git clone --recurse-submodules https://github.com/WHY-Op109/GLCinLean
    cd GLCinLean
    export LAKE_CONFIG=$PWD/.lake-config/lake-config.toml LAKE_CACHE_DIR=$PWD/.lake/cache
    lake exe cache get
    lake cache get --service tauceti-public --repo TauCetiProject/TauCeti --package TauCeti
    lake build                   # the first build may compile some Tau Ceti modules (see `prompts/guide-builds.md`)
    lake exe tracker status      # progress against the plan

## Licence

Apache-2.0 ([`LICENSE`](LICENSE)).
