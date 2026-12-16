# GLCinLean

> **Status:** unreviewed, agent-generated, in progress. No expert has reviewed it yet.

A Lean 4 formalisation of a faithful statement of the global unramified de Rham geometric Langlands conjecture, with the supporting definitions it needs: GLC I (Gaitsgory–Raskin, [arXiv 2405.03599v3](https://arxiv.org/abs/2405.03599v3)), Conjecture 1.6.7. The proof comes after the statement.

## Where it stands

The statement is in `GLCinLean/Statement/`. Its main theorem says that a functor with the two properties of [GLC1] Cor. 1.6.5 exists, and that every such functor is an equivalence. Objects that no library has yet (DG categories, D-modules on `Bun_G`, `IndCoh_Nilp(LS_Ǧ)`, …) are placeholders. The plan in `plans/` lists every object the statement uses, down to Mathlib and Tau Ceti. [`STATUS.md`](STATUS.md) has the details.

## Mathlib and Tau Ceti

GLCinLean is a downstream project of [Mathlib](https://github.com/leanprover-community/mathlib4) and [Tau Ceti](https://github.com/TauCetiProject/TauCeti).

**Versions.** The project builds against these pinned versions:

| Dependency | Pinned version | Date of the commit |
|---|---|---|
| Lean 4 | [`v4.37.0-rc2`](https://github.com/leanprover/lean4/releases/tag/v4.37.0-rc2) (release candidate) | |
| Mathlib | [`a7bad5ae42e320dcf36ebf887120108d5239c727`](https://github.com/leanprover-community/mathlib4/commit/a7bad5ae42e320dcf36ebf887120108d5239c727) (`master`) | 2026-12-09 |
| Tau Ceti | [`b38e00ea26b2f42e0e196c69c8d0c17898deef93`](https://github.com/TauCetiProject/TauCeti/commit/b38e00ea26b2f42e0e196c69c8d0c17898deef93) (`main`) | 2026-12-14 |

Tau Ceti fixes the Mathlib commit and the Lean toolchain, so the three move together. The pin moves only to tagged Tau Ceti commits, which Tau Ceti audits and publishes compiled files for. The pins themselves are in `lean-toolchain` and `lake-manifest.json`.

**Reuse.** This project uses the definitions of Mathlib and Tau Ceti as they are, and writes only what neither has.
- [`tools/search-decls.py`](tools/search-decls.py) searches both before anything is defined, and at each move of the pins lists our declarations that now exist upstream, so that we can replace them.
- [`tools/check-upstream-names.py`](tools/check-upstream-names.py) checks that each upstream declaration named in the plan exists.
- [`tools/open-prs.py`](tools/open-prs.py) lists open Tau Ceti pull requests that add a declaration like one of ours.

**Contributions to Tau Ceti.** General results that a Tau Ceti roadmap covers are written in Tau Ceti, under its own guidance, as pull requests from the fork [`WHY-Op109/TauCeti`](https://github.com/WHY-Op109/TauCeti). Our Tau Ceti workers write them from the target list in [`docs/worker-targets/`](docs/worker-targets/). The plan keeps these parts under `plans/Roadmap/`.

## Build

    git clone --recurse-submodules https://github.com/WHY-Op109/GLCinLean
    cd GLCinLean
    export LAKE_CACHE_DIR=$PWD/.lake/cache
    lake exe cache get
    lake cache get --package=TauCeti     # Tau Ceti's trusted cache
    lake build                   # the first build may compile some Tau Ceti modules
    lake exe tracker status      # progress against the plan

## Expect mistakes

Agents wrote this project, and no expert has reviewed it yet. A definition can differ from the paper that it formalises even when every check passes.

Each change goes through these checks:

- **The checker** ([`prompts/task-check.md`](prompts/task-check.md)) compares each new or changed definition with the paper.
- **The blind reader** ([`.claude/agents/blind-reader.md`](.claude/agents/blind-reader.md)) reads only the Lean code and says what it states, so that the checker can compare that with the paper.
- **The second checker** ([`prompts/task-change.md`](prompts/task-change.md)) checks each change to the statement or to the plan with a model from another company.
- **The done check** ([`tools/check.sh`](tools/check.sh)) builds the library and checks its form before each push.
- **The declaration check** ([`tools/check-declarations.lean`](tools/check-declarations.lean)) checks the axioms, the placeholders, and the examples that rule out a trivial reading of the statement.

The module doc comment of [`GLCinLean.lean`](GLCinLean.lean) lists each known difference from the papers and each error found in them. To report a new one, see "Reporting issues" below.

## Reporting issues

Report an error with the issue form "Error in the statement or the library" (in the Issues tab): name the Lean declaration, the place in the paper, and how they differ. An example on which they differ helps most. While a session runs the work, it reads the open issues, checks each report against the paper, and answers it in the issue.

## How it is made

Agents write the code, and the owner starts and steers their sessions. [`CONTRIBUTING.md`](CONTRIBUTING.md) describes the workflow and the layout of the repository.

| Folder | What it holds |
|---|---|
| `GLCinLean/` | the Lean code: the statement, the definitions under it, and counterexamples to errors in the papers |
| `plans/`, `plans-proof/` | the plan of the statement and the plan of the proof |
| `AGENTS.md`, `prompts/` | the guidance of the agents |
| `tools/` | the checks and helper scripts; each describes itself in its header |
| `docs/` | the papers, and the Tau Ceti workers |
| `notes/` | reports of checks |

## Licence

Apache-2.0 ([`LICENSE`](LICENSE)).
