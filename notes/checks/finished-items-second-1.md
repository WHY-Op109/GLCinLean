No agreement

1. **Three landings are still listed as open.** Tau Ceti `origin/main` at `4cd3b42a25e8` contains the following commits. Each `Accepted-Head` matches the corresponding GitHub pull request, although GitHub still displays it as open. Keep the target IDs and dependencies.
   - `STATUS.md:44`, `targets.md:213`, `PinnedAutomorphisms.toml:6`, `DualGroup.toml:6,21`. Commit `40a3a90ce0f`, [#66514](https://github.com/TauCetiProject/TauCeti/pull/66514), `Pinning/PointConjugation.lean:81–114`. Mark `[x]`, `done: #66514`. Write “Conjugation by a torus point t rescales the simple root vectors by α(t), `TauCeti.Pinning.comapOfIso_innerConjugationIso` (`TauCeti.Algebra.AlgebraicGroup.Pinning.PointConjugation`). Transitivity remains open.”
   - `targets.md:326`. Commit `a16f0647b3d`, [#66690](https://github.com/TauCetiProject/TauCeti/pull/66690), `ChartDiagram.lean:65–159`. Mark `[x]`, `done: #66690`. Write “`TauCeti.AlgebraicGeometry.AffineGrassmannian.ChartDiagram` supplies `boundedLatticeSubfunctorIso` and `latticeChartDiagram`, with closed immersions inducing the inclusions.” This also removes the erroneous “open pull request #66159”.
   - `targets.md:142,149`, `ContractedSum.toml:6`. Commit `fdbc171962e`, [#66710](https://github.com/TauCetiProject/TauCeti/pull/66710), `ChangeBand/ContractedSum.lean:108–277`. Remove the open-PR references. Write “Main supplies the contracted sum, its universal property, functoriality and slice comparison when the restriction is a stack. For the inverse use `changeBand` along `−𝟙 A`.” The commit explicitly omits a separate inverse construction.

2. **Missing hypothesis.** `MonoidalLocalization.toml:6` and `targets.md:60` omit `hQ` of [#66560](https://github.com/TauCetiProject/TauCeti/pull/66560), `Localization/Resolution.lean:196–202`. Write “For a full inclusion ι, a functor Q back sending W into `W.inverseImage ι`, and a natural transformation `𝟭 D ⟶ Q ⋙ ι` with components in W, the induced comparison of localizations is a categorical equivalence.”

3. **Wrong import.** `targets.md:29`. Write “The comma construction is in `TauCeti.AlgebraicTopology.SimplicialSet.Comma`, its left fibration instance in `TauCeti.AlgebraicTopology.Quasicategory.Slice` and `pointwiseCone` in `TauCeti.AlgebraicTopology.Quasicategory.RightKanExtension.Comma`” (lines 315 and 49 respectively).

4. **Worker notes.** Replace “no associator” in `EnhancedDerivedSheaves.md:4` with “with `SSet.join.associator`” (pin, `Join/Associator.lean:55`). Replace `SheafTheoreticSmithTheory.md:5` with “Main has `TauCeti.HopfAlgebra.loopGrassmannian` as the fpqc quotient. The ind-scheme presentation remains open” (`Quotient/Basic.lean:123`, #61079).

All five added numbers match GitHub markers. The seven edits preserve meaning, route, provider and dependencies. Cached tracker lint and cycle checks passed.

**Unchecked:** Full build, done check, deployment and unchanged paper citations.