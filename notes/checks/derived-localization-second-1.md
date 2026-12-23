No agreement

The proposed construction can prove the required localization. I found two mismatches and two gaps in the proof outlines. None requires changing the intended theorem or its provider.

I checked `git diff main...HEAD` at `99581dc38322`, with merge base `41dd65718ff9`, against Tau Ceti `origin/main` at `ab545a05a8f1`. The latter still matched upstream main at the end of the check.

## Open objections

### 1. Mismatch — `docs/papers.md:46`

The description of [Kerodon Proposition 6.3.1.13, tag 01MS](https://kerodon.net/tag/01MS) omits the restriction on the codomain of the bijection.

For example, `Δ[1] ⟶ Δ[0]` is a localization at its nondegenerate edge (`Quasicategory/Localization/Existence.lean:185–186`). Taking the target to be the nerve of `[1]` gives two isomorphism classes of constant functors and three isomorphism classes of all functors from `[1]`.

Replace the description of 01MS with

> Proposition 6.3.1.13, condition (4). A map `f : X ⟶ Y` inverting `W` is a localization at `W` exactly when, for every ∞-category `E`, precomposition induces a bijection from the isomorphism classes of maps `Y ⟶ E` onto the isomorphism classes of maps `X ⟶ E` sending `W` to equivalences.

The criterion in `targets.md:63` already has the correct restriction.

### 2. Mismatch — `targets.md:64`, `category-of-simplices-last-vertex`

Parts (6) and (7) leave a universe mismatch in the proposed construction.

Mathlib's `SimplicialSet/Nerve.lean:36,54` puts the nerve in `SSet.{max u v}` and requires equal object and morphism universes for `nerveMap`. The objects of `S.Elementsᵒᵖ` lie in `Type (max u v)` when `S = nerve C`, whereas those of `C` can lie in `Type u`. `ULiftHom` changes only the morphism universe (`CategoryTheory/Category/ULift.lean:81,109`). I reproduced the resulting elaboration failure in Lean.

There is a second instance of the problem at `Δ[n]`. Mathlib's `SSet.stdSimplex.isoNerve` uses `ULift.{s} (Fin (n + 1))` (`StdSimplex.lean:461–478`). Part (7) also needs to cover the nerve of the right adjoint in the opposite direction.

Replace the universe instructions with

> In `SSet.{s}` identify `Δ[n]` with the nerve of `ULift.{s} (Fin (n + 1))` by `SSet.stdSimplex.isoNerve`. Use this lifted ordinal for `L` and `R`. For functors between the categories used here whose nerves lie in the same universe, construct the induced map on nerves in either direction on `k`-simplices by `F.mapComposableArrows k`. Prove composition and agreement with `nerveMap` wherever the latter applies. For the zigzag comparison, transport both categories to `AsSmall.{0}` using `CategoryTheory.nerve.asSmallIso` and `SSet.uliftFunctorTrivial`, apply `nonempty_iso_mk_nerveMap_comp` there, and transport back.

I checked the induced map and the proposed universe comparisons with Lean at the pins. The existing comparison is in Tau Ceti `SimplicialSet/Nerve/ULift.lean:35–38`, and the zigzag theorem is in `Quasicategory/PointwiseEquivalence.lean:115–126`.

### 3. Unsure — `targets.md:289`, `dg-nerve-cocone-prism`

The restriction rule in (2) is true, but its proof is missing. The named results in [#67067](https://github.com/TauCetiProject/TauCeti/pull/67067) do not directly cover arbitrary `γ`.

In [Postcomposition.lean:222–226](https://github.com/WHY-Op109/TauCeti/blob/dcdabeefcb367a46e7e6f33056dc85bf3294895c/TauCeti/AlgebraicTopology/DGNerve/RightMappingSpace/Postcomposition.lean#L222-L226), `postcompLast_map` requires that the inverse image of the last vertex consist of the last vertex alone. At [lines 495–498](https://github.com/WHY-Op109/TauCeti/blob/dcdabeefcb367a46e7e6f33056dc85bf3294895c/TauCeti/AlgebraicTopology/DGNerve/RightMappingSpace/Postcomposition.lean#L495-L498), `append_map` requires a joined map preserving the old last vertex. For `a = b = 1`, the operator with values `(0,2,2)` deletes `Z₀` and repeats `Z₁`. Neither lemma applies directly.

Add the following proof to (2).

> Induct on `b` using `append_map_δ_last`, `append_coh_last` and `append_coh_eq_zero`. The prefix through `a` is `y`, and the suffix starting at `a` is the strict simplex of the string. For `i < a ≤ j`, the coherence with interior set `S` is `y.coh i S a` followed by `Z₀ ⟶ Z_{j−a}` when every member of `S` is below `a`, and zero otherwise. Apply `Simplex.ext`, `mapCoh_eq_coh` and `mapCoh_eq_zero` to the restriction along `γ`. A collapse involving an interior vertex gives zero. A repeated edge with empty interior set gives the identity. These formulas give the stated restriction in all cases.

The last three lemmas are on main in `DGNerve/Basic.lean:314–330,687–692`.

In (3), replace “For `p ≤ k`” with “For `1 ≤ p ≤ k`” and take `p = 0` separately as the strict string. Item 285 does not define restriction to a simplex with no vertices.

### 4. Unsure — `targets.md:291`, `enhanced-derived-localization`

The final comparison needs two additional steps. The ordinary underlying category of the K-injective DG category uses `ForgetEnrichment`, and its inclusion into complexes needs constructing. Also `exists_isCategoricalEquivalence_of_coresolution` compares **two supplied localizations** and gives an equivalence in a specific direction (`Quasicategory/Localization/Resolution.lean:75–77,214–224`).

Append the following to part (2).

> Write `K` for the underlying category of the K-injective DG category, `Q` for `replacementFunctor R A`, and `U` for its `dgNerve.fromNerve`. Construct the fully faithful functor `ι : K ⥤ CochainComplex A ℤ` using `dgClosedHomEquiv`, `DGFullSubcategory.mem_dgCycles_iff` and the inverse of `cochainHomLinearEquivDGCycles`. Identify `Q ⋙ ι` with `injectiveReplacement A` using `dgClosedHom_replacementFunctor_map`, and transport `ιInjectiveReplacement` to a natural transformation `ε : 𝟭 _ ⟶ Q ⋙ ι`. Take a localization `L` of the nerve of complexes at quasi-isomorphisms with quasicategory target by `SSet.exists_isLocalization`. Apply `exists_isCategoricalEquivalence_of_coresolution` to `U` and `L` to obtain `g` and `U ≫ g ≃ nerveMap ι ≫ L`. Precompose with `nerveMap Q`. The transformation `ε` and `nonempty_iso_mk_nerveMap_comp` give `fromNerve ≫ g ≃ nerveMap (Q ⋙ ι) ≃≫ L`, where the last comparison means `nerveMap (Q ⋙ ι) ≫ L ≃ L`. Transfer localization from `L` by `of_isEquivalence` and cancel `g` by `comp_iff`.

For clarity, write the displayed comparison in that paragraph as the single chain

```text
fromNerve ≫ g ≃ nerveMap (Q ⋙ ι) ≫ L ≃ L.
```

The supporting declarations are in `DG/ClosedCategory.lean:126,155,165`, `DG/CochainComplex/HomotopyCategory.lean:77–86,121–132`, `DG/CochainComplex/Localization.lean:102–109,128–143`, `Quasicategory/Localization/Existence.lean:175` and `Quasicategory/Localization.lean:485,526`.

For part (1), use the fully faithful inclusion argument already offered in the target, followed by Mathlib's `HomologicalComplex.isIso_quotient_map_iff_homotopyEquivalences` (`Algebra/Homology/HomotopyCategory.lean:335`). The proof for arbitrary `P` cannot use the K-injective comparison with `DerivedCategory` directly.

## Verdicts on the ten items

Line numbers refer to `docs/worker-targets/targets.md`.

| Line | Item | Verdict and evidence |
|---|---|---|
| 63 | `localization-pushout-of-monomorphisms` | **Agree.** The criterion and the two strict extension arguments work. Full faithfulness into the unrestricted functor homotopy category is available at `Quasicategory/Localization.lean:513–522`. The homotopy correction uses `Quasicategory/HomotopyCategory.lean:291,302`. No compatibility of the chosen markings is needed for this proof. Empty coproducts and sequences starting at the empty simplicial set work. |
| 64 | `category-of-simplices-last-vertex` | **Mismatch** in the universe instructions above. The category, marked-edge lifting, colimit formula, adjunction and unit are mathematically correct. |
| 65 | `category-of-simplices-localization` | **Agree**, subject to 64. Mathlib `SimplicialSet/Skeleton.lean:49,77,91,94,129,392` supports the induction. `skeleton n` uses dimension strictly below `n`. The boundary of the zero-simplex is empty. The marked-edge lifting proves the required equality of markings. |
| 285 | `dg-nerve-simplex-cocones` | **Agree.** `DGNerve/Basic.lean:255–266,703–711` and `Nerve.lean:146–196` support the construction, restriction and strict cocone. In dimension zero this is a single closed arrow. No dependence on #67067. |
| 286 | `dg-nerve-cocone-coordinates` | **Agree.** The coefficient of the omitted face is `−1` in `DGNerve/Basic.lean:140–153`. The other defects vanish as claimed by `HornFilling.lean:421–435,446–473`. The named private declarations exist. Prefer one public consequence in that file. Dimension zero has no additional coordinates. |
| 287 | `identity-cone-cochains` | **Agree.** Mathlib `MappingCone.lean:181,294,375–401` and `HomComplexShift.lean:190,386` give the claimed inverse and shift. Use the inverse of `leftShiftAddEquiv` with degrees `−1−a, a, −1`. The empty family gives `X` alone. The hypotheses suffice for the required biproduct instances. |
| 288 | `dg-nerve-representing-cocone` | **Agree.** The postcomposition sign is correct by `DG/CochainComplex/Basic.lean:80,95`. Closure of `P` under homotopy equivalence suffices. Neither the shifted summands nor the individual cones must satisfy `P`. For `n = 0`, take `B x = X₀`. Empty `P` is harmless. |
| 289 | `dg-nerve-cocone-prism` | **Unsure** about completeness of the outline as above. The statement and the proposed repair work, including empty strings and repeated vertices. |
| 290 | `dg-nerve-localization-universal-cocones` | **Agree**, subject to 64 and 289. The two inverse comparisons have the right orientations. The choices of universal cocones give a functor by uniqueness. The empty DG category also satisfies the conclusion. |
| 291 | `enhanced-derived-localization` | **Same object, different presentation** for the theorem of HA and E1.3. **Unsure** about the final proof as written, resolved by the comparison above. |

All simplicial-set localization statements should use one common universe for the simplicial sets and test quasicategories, as in `Quasicategory/Localization.lean:348–353`. In 288 and 291 the ring lies in the morphism universe of the category. For 291 the assumptions are `A : Type u`, `[Category.{v} A]`, `[Abelian A]`, `[IsGrothendieckAbelian.{w} A]`, `R : Type v`, `[CommRing R]`, `[Linear R A]`. No additional `HasDerivedCategory` hypothesis is needed.

## Sources

**`docs/papers.md:67` — agree.** In `LurieHA-2017-09-18/src/HA-localization-excerpt.tex`, Definition 1.3.4.1 is at line 33, Proposition 1.3.4.5 at 48 with its proof at 203–257, and Propositions 1.3.5.13–15 at 260–278. The proof of 1.3.4.5 does finish on page 115, despite the excerpt's opening comment.

HA assumes closure under identity mapping cylinders. The stronger closure hypothesis in 288 and 291 suffices. HA 1.3.5.15 uses fibrant complexes and a left adjoint. The proposed replacement functor and K-injective DG category give the presentation required by [EnhancedDerivedSheaves E1.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/EnhancedDerivedSheaves/README.md#e13-the-enhanced-derived-category).

Two source clarifications would improve the targets.

- At 63, [01N7](https://kerodon.net/tag/01N7) and [05ZQ](https://kerodon.net/tag/05ZQ) use compatible markings. [02M9](https://kerodon.net/tag/02M9) and [02MA](https://kerodon.net/tag/02MA) concern universally localizing maps. Cite these as comparisons and retain the direct proof. G2.11 lines 1555–1558 explicitly request preservation of colimits of relative diagrams.
- At 65, [Kerodon Theorem 11.9.11.4, retired tag 01NC](https://kerodon.net/tag/01NC) states exactly the proposed marking. `of_subset` gives the ordinary localization consequence of [04JV](https://kerodon.net/tag/04JV) and [02M2](https://kerodon.net/tag/02M2). It does not establish universal localization after arbitrary base change. Say “The marking here is smaller than the marking by all edges with degenerate image. The latter localization follows by `of_subset`.”

## Dependencies, overlap and size

The dependency graph is sound. I counted 18 downstream entries, comprising one active target and 17 notes.

- The four immediately startable items are 63, 64, 285 and 287. Their files are disjoint.
- The removal of the localization theorem from `serves` at line 24 is justified. This route does not need the mapping-space criterion.
- [#67067](https://github.com/TauCetiProject/TauCeti/pull/67067) is open at `dcdabeefcb36`, owned by `WHY-Op109`, with the partial marker for `enhanced-derived-stable`. All eight named helper lemmas in 289 exist in its proposed `Postcomposition.lean`. The `[~]` mark and `held:` on 289 and the direct `waits for:` on 290 are correct. Release the hold once the helpers are on main. Completion of the whole stability target is unnecessary.
- Item 285 neither reproduces the two operations nor changes a file of that pull request. Items 286–288 can proceed independently of it.
- I found no duplicate of the ten targets on main or among the open pull requests examined on either forge, and no earlier conflicting target marker. The existing subdivision work concerns a different construction.
- Each item is a coherent pull-request topic. The greatest size risks are 63, 64 and 289. Allow separate files for the criterion and gluing, the universe comparisons and last vertex, and the extension and prism, respectively, within their pull requests. The limits remain 3,000 additions and 1,250 lines per new file.

## A shorter proof

Item 290 can omit steps (4)–(7) and use the criterion of 63 directly.

Write `λ_S : ΛS ⟶ S` for the last vertex map. Given `g : nerve K ⟶ E` inverting `W`, the composite `nerve B ≫ g` inverts the last-vertex-preserving maps. By 65 it descends to `h : 𝒩 ⟶ E`. Naturality of `λ` and the transformation `ε` of step (3) give

```text
λ_(nerve K) ≫ u ≫ h ≃ λ_(nerve K) ≫ g.
```

Cancel `λ_(nerve K)` to obtain surjectivity. For injectivity, precompose an equivalence `u ≫ h ≃ u ≫ h'` with `nerve B`, use the prism of step (2), and cancel `λ_𝒩`.

This proves the criterion without constructing an auxiliary localization or its inverse. It would allow the shortened 290 and its application in 291 to share one pull request if they fit the size limit. I found no shorter proven route eliminating the category-of-simplices argument or the cocone construction.

**With the four repairs above, the ten items together suffice for the last theorem.**

## What I did not check

- I did not build the branch, implement the ten proofs, or run the worker deployment. The size assessments are estimates.
- HA Construction 1.3.1.6 has no converted TeX in the supplied excerpts. I checked the equations against Tau Ceti's definitions. I did not independently compare pages 110–113 of the localization excerpt against the PDF.
- I checked open pull-request listings and available file and declaration data on both forges. The cached file data matched 2,868 of 3,146 open heads. I did not inspect every diff of the remaining 278.
- There are no new Lean declarations in this branch requiring blind readings or declaration-signature reports.

`git diff --check main...HEAD` passed. I changed no files.