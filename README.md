# GLCinLean

> **Status:** The work on this project's goal has stopped, and the goal is not reached: the main theorem uses 28 placeholders, so it says nothing yet. The code is agent-generated and has not undergone expert review.

An unfinished Lean 4 formalisation of a faithful statement of the global unramified de Rham geometric Langlands conjecture, with the supporting definitions it needs: GLC I (Gaitsgory–Raskin, [arXiv 2405.03599v3](https://arxiv.org/abs/2405.03599v3)), Conjecture 1.6.7. The proof was the second goal.

## Where it stands

The statement is in `GLCinLean/Statement/`. Its main theorem says that a functor with the two properties of [GLC1] Cor. 1.6.5 exists, and that every such functor is an equivalence. Objects that no library has yet (DG categories, D-modules on `Bun_G`, `IndCoh_Nilp(LS_Ǧ)`, …) are placeholders. The plan in `plans/` lists every object the statement uses, down to Mathlib and Tau Ceti. [`STATUS.md`](STATUS.md) has the details.

**Why it stopped.** The Lean library [quantum-topology](https://github.com/formal-math-library/quantum-topology) states the same conjecture and gives a proof. By our reading its statement is faithful to the paper; we did not check its proof with Lean. [`STATUS.md`](STATUS.md#why-the-project-ends) compares the two statements.

## What can be reused

- **Errors and gaps in the papers.** The module documentation of [`GLCinLean.lean`](GLCinLean.lean) lists false claims, missing proofs and misprints in the papers on geometric Langlands, with repairs. [`GLCinLean/Counterexamples/`](GLCinLean/Counterexamples/) proves four counterexamples in Lean.
- **Results in Tau Ceti.** 379 pull requests of this project have landed in Tau Ceti (24 December 2026), where they are maintained.
- **The plan.** [`plans/`](plans/) lists the definitions and theorems that the statement needs, with their sources and dependencies.

## Mathlib and Tau Ceti

GLCinLean is a downstream project of [Mathlib](https://github.com/leanprover-community/mathlib4) and [Tau Ceti](https://github.com/TauCetiProject/TauCeti).

**Versions.** The project builds against these pinned versions:

| Dependency | Pinned version | Date of the commit |
|---|---|---|
| Lean 4 | [`v4.38.0-rc2`](https://github.com/leanprover/lean4/releases/tag/v4.38.0-rc2) | 2026-12-18 |
| Mathlib | [`3b556f815b813d7d43e156c4ffc2c07abb413ce0`](https://github.com/leanprover-community/mathlib4/commit/3b556f815b813d7d43e156c4ffc2c07abb413ce0) (release `v4.38.0-rc2`) | 2026-12-19 |
| Tau Ceti | [`ab545a05a8f149e6a5c012f878b38163c490dc31`](https://github.com/TauCetiProject/TauCeti/commit/ab545a05a8f149e6a5c012f878b38163c490dc31) (tag `main-2026-12-23`) | 2026-12-23 |

Tau Ceti fixes the Mathlib commit and the Lean toolchain, so the three move together. The pin moves only to tagged Tau Ceti commits, which Tau Ceti audits and publishes compiled files for. The pins themselves are in `lean-toolchain` and `lake-manifest.json`.

**Reuse.** GLCinLean reuses definitions and results from Mathlib and Tau Ceti wherever possible. Each time the pinned versions change, the project checks for upstream additions that can replace local declarations.

**Contributions to Tau Ceti.** General results that a Tau Ceti roadmap covers are written in Tau Ceti, under its own guidance, as pull requests from the fork [`WHY-Op109/TauCeti`](https://github.com/WHY-Op109/TauCeti). Our Tau Ceti workers wrote them from the target list in [`docs/worker-targets/`](docs/worker-targets/). The plan keeps these parts under `plans/Roadmap/`.

## Build

    git clone --recurse-submodules https://github.com/WHY-Op109/GLCinLean
    cd GLCinLean
    export LAKE_CACHE_DIR=$PWD/.lake/cache
    lake exe cache get
    lake cache get --package=TauCeti     # Tau Ceti's trusted cache
    lake build                   # the first build may compile some Tau Ceti modules
    lake exe tracker status      # progress against the plan

## Verification and limitations

Agents compare new and revised definitions with the source papers. Even when all automated checks pass, the Lean formalisation may differ from the mathematics in the papers.

The module documentation in [`GLCinLean.lean`](GLCinLean.lean) records known discrepancies and errors identified in the papers.

## Contributing

The formalisation here takes no new work. We welcome [reports of mathematical errors and discrepancies](CONTRIBUTING.md#reporting-errors).

See the [contribution guidelines](CONTRIBUTING.md) for the development workflow, review procedures and repository layout.

## Licence

Apache-2.0 ([`LICENSE`](LICENSE)).
