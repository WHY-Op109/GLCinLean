No agreement

Two objections remain at `34fce36`. Both concern the precision of the Tannakian text. The seven original objections have been addressed, and both alternative repairs are sound.

## Open objections

### 1. The canonical comparison is sufficient, but need not be necessary

**`tannakian-group-functoriality-points`, line 166.**

The corrected clause (2) is true. The new \(S_3\) check ends with the stronger assertion that “`b_U = f` holds only for the isomorphism named in (2)”.

That conclusion fails in general. Take \(K=\mathbb Q\), \(H=K^{C_2}\), \(f=\mathrm{id}_H\) and \(U=\mathrm{id}\). The nonidentity element of \(C_2\) gives a nonidentity tensor automorphism of the forgetful functor, as witnessed by the sign representation. Conjugation by it is nevertheless trivial over every test algebra. Hence \(b_U=f\).

For \(S_3\) alone, uniqueness follows from its trivial centre. The transposition calculation establishes that changing the comparison can change the map.

The conjugation formula is explicit in `Algebra/AlgebraicGroup/Representation/Tannaka/Functoriality.lean:266–277,447–469`. [Deligne–Milne, Corollary 2.9](https://www.jmilne.org/math/xnotes/tc2022.pdf) uses equality of the forgetful functors, `tc2022-excerpt.tex:23–31`.

**Replacement wording**

> For the Hopf algebra `H` of functions on the symmetric group `S₃`, with `f = id_H` and `U` the identity functor, change the canonical comparison by the tensor automorphism of the forgetful functor given by a transposition. On points `b_U` acts by conjugation by that transposition, so `b_U ≠ f`. Thus the conclusion of (2) need not hold for an arbitrary comparison.

### 2. The plan understates the existing braiding API

**`plans/Roadmap/MotivesAndAlgebraicCycles/FiberFunctoriality.toml:6`, `GLCinLean.Tannaka.reconstructionMap`.**

The two amended checks agree with the intended fibre comparisons. The complete description still lists `TauCeti.VecTwisted` as having “no braiding”.

At both the pin `a89e8dee919c` and `origin/main` `ab545a05`, `CategoryTheory/GradedObject/VecTwisted/Braided.lean:22–27,42–53` defines `TauCeti.VecTwisted.braidedCategory`. It takes an abelian 3-cocycle. The associator cocycle alone does not determine the braiding, which explains why the construction is an explicit definition.

`CategoryTheory/GradedObject/Twisted/AbelianCocycle.lean:194–216` supplies the specialization to a trivial associator, including the ordinary symmetry for the trivial bicharacter.

**Replacement wording**

> `TauCeti.VecTwisted` gives the monoidal category of finitely supported finite-dimensional graded vector spaces for a normalized 3-cocycle. The associator alone does not specify a braiding. For a commutative grading group with decidable equality and an abelian 3-cocycle `σ`, `TauCeti.VecTwisted.braidedCategory σ` (`TauCeti.CategoryTheory.GradedObject.VecTwisted.Braided`) gives a braiding. The trivial bicharacter in `TauCeti.GradedObject.AbelianCocycle.ofBicharacter` gives the untwisted associator and the ordinary symmetry.

The separate statement about the missing monoidal equivalence with finite comodules of \(K[M]\) can remain.

## Verdicts

All target lines refer to `docs/worker-targets/targets.md` at `34fce36`. Upstream paths are relative to `TauCeti/`.

| Line | Target | Verdict | Evidence |
|---:|---|---|---|
| 166 | `tannakian-group-functoriality-points` | **mismatch** | Objection 1. The marked corestriction and counit formulas are correct. |
| 174 | `lie-rinehart-pbw-filtration` | agree | `AssociatedGraded/Rees.lean:85–108,141–161,288–317` accepts a noncommutative ambient ring and gives precisely the required symbols and decomposition. The extended filtration satisfies its hypotheses. |
| 237 | `highest-weight-root-order` | agree | `RootSystem/BaseChange/Basic.lean:129–136`, `Base.lean:38–46` and `Chamber.lean:691–700` support the corrected finite-free hypothesis and denominator argument. |
| 238 | `simple-module-weights-weyl-invariance` | agree | `KernelCentralizer/WeylGroup.lean:76–89` gives the required inclusion. Removing the `root-subgroup-coroot` prerequisite is correct. |
| 245 | `full-root-datum-root-subgroup-commutators` | agree | Closedness, exhaustive lists and the distinction between exchange and commutator formulas are correct, including the reversed factors and signs in type \(G_2\). |
| 246 | `full-root-datum-fibre-big-cell-dense` | agree | The exhaustive lists repair the parametrization. The stabilizer and characteristic-zero Lie inclusion arguments work. |
| 247 | `full-root-datum-fibre-lie-algebra` | agree | `Tangent/Lie/BaseChange.lean:213–215` and `ToralClosure/FiniteType.lean:128–135` give the stated transport. The resulting root vectors have the correct carrier. |
| 248 | `full-root-datum-fibre-reductive` | agree | `GeneralLinear/Tangent/BaseChange.lean:96–100,124–132` supplies both matrix comparisons. No dependency on line 249 is needed. |
| 250 | `full-root-datum-fibre-borel-subgroup` | agree | `Weight/Order.lean:77–100,154–162,185–214` supplies the ordering and reindexing. The conjugated-ideal argument works. `Conjugation.lean:104–117,358–384` supplies the full-closure comparison, with the reindexed equality stated on points over every ring. |
| 251 | `split-reductive-root-datum-comparison` | agree | The transported root vectors give the triple. `KernelCentralizer/WeylGroup.lean:167–179,214–221` justifies identifying the Weyl elements before invoking uniqueness. |
| 252 | `full-root-datum-fibre-pinning` | agree | `Pinning/BaseChange.lean:318–332` has the three stated transport hypotheses, with the correct inverse in the differential. |
| Plan 6 | `GLCinLean.Tannaka.reconstructionMap` | **mismatch** | Objection 2 concerns the upstream inventory. Both amended checks agree. |

I found no missing or incorrect `needs:` or `waits for:` clause, and no complete duplicate on the reviewed main or among the pull requests inspected. The field restrictions, torus and trivial-group cases, roadmap sections and plan dependencies agree with the intended scope. The root-datum comparison also agrees with [Milne, Theorem 23.55](https://www.jmilne.org/math/Books/iAG2022.pdf#page=514) and [ConradRGS] Theorem 6.1.16(2), `luminysga3-excerpt.tex:258–263`.

## What I did not check

- I did not build Lean or elaborate future worker implementations. The branch changes no Lean declarations.
- I checked the cached 3,075 pull requests and newer titles through GitHub #68000 and Forgejo !19958, without reviewing every open diff.
- I could not access Rinehart's original §3 directly. I checked the argument from the defining relations and the [secondary account of Theorem 3.1](https://arxiv.org/pdf/1408.2903#page=9).

No files were changed.