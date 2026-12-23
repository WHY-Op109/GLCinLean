# GLCinLean

> **Status:** In progress. The code is agent-generated and has not yet undergone expert review.

A Lean 4 formalisation of a faithful statement of the global unramified de Rham geometric Langlands conjecture, with the supporting definitions it needs: GLC I (Gaitsgory–Raskin, [arXiv 2405.03599v3](https://arxiv.org/abs/2405.03599v3)), Conjecture 1.6.7. The proof comes after the statement.

## Where it stands

The statement is in `GLCinLean/Statement/`. Its main theorem says that a functor with the two properties of [GLC1] Cor. 1.6.5 exists, and that every such functor is an equivalence. Objects that no library has yet (DG categories, D-modules on `Bun_G`, `IndCoh_Nilp(LS_Ǧ)`, …) are placeholders. The plan in `plans/` lists every object the statement uses, down to Mathlib and Tau Ceti. [`STATUS.md`](STATUS.md) has the details.

## Mathlib and Tau Ceti

GLCinLean is a downstream project of [Mathlib](https://github.com/leanprover-community/mathlib4) and [Tau Ceti](https://github.com/TauCetiProject/TauCeti).

**Versions.** The project builds against these pinned versions:

| Dependency | Pinned version | Date of the commit |
|---|---|---|
| Lean 4 | [`v4.38.0-rc2`](https://github.com/leanprover/lean4/releases/tag/v4.38.0-rc2) | 2026-12-18 |
| Mathlib | [`3b556f815b813d7d43e156c4ffc2c07abb413ce0`](https://github.com/leanprover-community/mathlib4/commit/3b556f815b813d7d43e156c4ffc2c07abb413ce0) (release `v4.38.0-rc2`) | 2026-12-19 |
| Tau Ceti | [`a89e8dee919c3d813e559c1cd243b57ec80cfd5d`](https://github.com/TauCetiProject/TauCeti/commit/a89e8dee919c3d813e559c1cd243b57ec80cfd5d) (tag `main-2026-12-22`) | 2026-12-22 |

Tau Ceti fixes the Mathlib commit and the Lean toolchain, so the three move together. The pin moves only to tagged Tau Ceti commits, which Tau Ceti audits and publishes compiled files for. The pins themselves are in `lean-toolchain` and `lake-manifest.json`.

**Reuse.** GLCinLean reuses definitions and results from Mathlib and Tau Ceti wherever possible. Each time the pinned versions change, the project checks for upstream additions that can replace local declarations.

**Contributions to Tau Ceti.** General results that a Tau Ceti roadmap covers are written in Tau Ceti, under its own guidance, as pull requests from the fork [`WHY-Op109/TauCeti`](https://github.com/WHY-Op109/TauCeti). Our Tau Ceti workers write them from the target list in [`docs/worker-targets/`](docs/worker-targets/). The plan keeps these parts under `plans/Roadmap/`.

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

The project owner coordinates development through agent sessions. We welcome [reports of mathematical errors and discrepancies](CONTRIBUTING.md#reporting-errors).

See the [contribution guidelines](CONTRIBUTING.md) for the development workflow, review procedures and repository layout.

## Licence

Apache-2.0 ([`LICENSE`](LICENSE)).
