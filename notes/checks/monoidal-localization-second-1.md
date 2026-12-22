## Verdict — three open objections

1. **Mismatch.** `docs/worker-targets/targets.md:53–54,57–58` loses the dependency information when the Worker parses the items.
2. **Mismatch.** `docs/worker-targets/targets.md:255` releases work that overlaps an open pull request of another contributor, GitHub #64598.
3. **Mismatch.** `plans/Roadmap/GeneralizedCohomology/MonoidalLocalization.toml:6` attributes stability and presentability to the total space of the symmetric monoidal category. The cited proposition requires them of its underlying category.

The construction itself is sound. The revised node determines the required object, including for `Derived.affineModules_discrete`. I have no objection to dropping the total-space localization from its required conclusions.

**All three proposed starting items may start independently**, subject to correcting the Worker metadata before deploying the list. None needs the resolution of objections 2 or 3.

## Open objections

### 1. The Worker loses the prerequisites

**File.** `docs/worker-targets/targets.md:53–54,57–58`.

The [Worker's target-list specification, lines 113–116](https://github.com/TauCetiProject/TauCetiWorker/blob/main/docs/target-lists.md#L113-L116) forbids parentheses inside the final parenthesized group. The [parser](https://github.com/TauCetiProject/TauCetiWorker/blob/main/tauceti_worker/targets.py#L105-L134) uses `\(([^()]*)\)\s*$`. When the match fails, it keeps the description and sets `needs` to the empty tuple.

I tested the expression against all eight items. It fails exactly on these four lines. The consequences are as follows.

| Line | Information lost |
|---|---|
| 53 | The source and the exclusion of #59094 |
| 54 | The prerequisite `weighted-nerve` |
| 57 | All three prerequisites |
| 58 | All three prerequisites and the `partial` clause |

The Worker consequently considers lines 54, 57 and 58 eligible before their prerequisites land. `tools/deploy-worker-targets.py:163` uses a different expression for its ordering calculation, so that calculation does not expose the error.

**Replacement text.** Inside the final metadata group only, replace every `(tag 025X)` by `tag 025X`, and likewise for `0261`, `0263`, `036R` and `046Y`. Replace `HA Proposition 4.1.7.4 (2)` by `HA Proposition 4.1.7.4 part 2`. On line 57 put the Hinich comparison in the description, before the metadata group.

I tested these substitutions in memory. They restore the intended dependencies and the `partial` clause.

### 2. The K-flat instances are already in an open pull request

**File.** `docs/worker-targets/targets.md:255`, `derivedtensor-symmetricmonoidal`.

[GitHub #64598](https://github.com/TauCetiProject/TauCeti/pull/64598) is open, by `stoicheia-bot-a`, at `99a8d258294e917fefed2832b50c74bf761eedbb`. Its [KFlat/Subcategory.lean, lines 31–48](https://github.com/stoicheia-bot-a/TauCeti/blob/99a8d258294e917fefed2832b50c74bf761eedbb/TauCeti/Algebra/Homology/Monoidal/KFlat/Subcategory.lean#L31-L48) supplies both instances needed here.

- `CochainComplex.kFlat_isMonoidal`
- `CochainComplex.KFlat.quasiIso_isMonoidal`

At the pin and on main, `TauCeti/Algebra/Homology/Monoidal/KFlat/Tensor.lean:65–98` supplies the preservation results from which the second instance follows. It does not yet supply that instance.

The same pull request supplies `Nat.nonempty_iso_homology_neg_one_derivedTensor_zmod` in [ModuleCat/KFlat/Coefficients.lean, lines 84–87](https://github.com/stoicheia-bot-a/TauCeti/blob/99a8d258294e917fefed2832b50c74bf761eedbb/TauCeti/Algebra/Homology/ModuleCat/KFlat/Coefficients.lean#L84-L87). This is the ordinary derived-category calculation underlying the last check. The enhanced comparison still needs proof.

The enhanced construction belongs to this item. Repeating the two instances would breach `AGENTS.md`, “Sources of code”, and releasing the item while it waits for another contributor breaches `docs/worker-targets/README.md:17`.

**Replacement text.** Move line 255 under `## Notes (not targets)`, retaining its id and existing prerequisites. Add `area: EnhancedDerivedSheaves` and `waits for: GitHub #64598` to its metadata. Replace the sentences about the two monoidal instances with:

> Use `CochainComplex.kFlat_isMonoidal` and `CochainComplex.KFlat.quasiIso_isMonoidal` of `TauCeti.Algebra.Homology.Monoidal.KFlat.Subcategory` from GitHub #64598, with the Koszul braiding. For the check over ℤ, identify the tensor product on the homotopy category with the ordinary derived tensor product and use `Nat.nonempty_iso_homology_neg_one_derivedTensor_zmod` of `TauCeti.Algebra.Homology.ModuleCat.KFlat.Coefficients`.

Release it when those inputs land. Line 254 can remain under its area.

### 3. The stability hypothesis applies to the fibre

**File.** `plans/Roadmap/GeneralizedCohomology/MonoidalLocalization.toml:6`, beginning “Derived.affineModules_discrete (1)”.

The node defines \(D^\otimes\) as the source of \(q:D^\otimes\to N(\mathrm{Fin}_*)\). [Higher Algebra, Proposition 7.1.2.7, pp. 1208–1209](https://www.math.ias.edu/~lurie/papers/HA.pdf#page=1208) requires the underlying category \(D\) to be stable and presentable.

The distinction matters. For complexes over a field, the empty tuple is terminal in the total space. It is not initial. Maps from it to the object \(k[0]\) over ⟨1⟩ include the distinct zero and identity maps from the tensor unit. Thus the total space is not even pointed.

The proof of Theorem 7.1.2.13 also identifies the endomorphism ring spectrum of the unit. Compact generation alone identifies a category of modules over *some* ring spectrum.

**Replacement text.**

> For `Derived.affineModules_discrete` (1), put \(D=D^\otimes_{\langle1\rangle}\). Apply [LurieHA] Proposition 7.1.2.7 to the symmetric monoidal category with underlying category \(D\). The category \(D\) is stable and presentable, its tensor product preserves small colimits separately, and its unit \(R[0]\) is a compact generator. The calculation of the self-extensions of \(R[0]\) identifies its endomorphism ring spectrum with the discrete ring spectrum \(HR\), as in Theorem 7.1.2.13. For (2), use the functoriality and full faithfulness of \(A\mapsto\operatorname{Mod}_A\) in Proposition 7.1.2.7 to compare extension of scalars coherently. The identification with derived extension of scalars belongs to `Derived.affineModules_discrete`.

## Mathematical check

### The node and its users

**Same object, different presentation.** `MonoidalLocalization.toml:4–8`.

[Higher Algebra, Proposition 4.1.7.4 and Remark 4.1.7.5](https://www.math.ias.edu/~lurie/papers/HA.pdf#page=486) give the characterization used here. Factor the proposed symmetric monoidal functor through the universal one. The resulting functor induces an equivalence on underlying categories by uniqueness of localization, hence is a symmetric monoidal equivalence under the source.

The omitted total-space assertion follows independently from [Kerodon 02LW](https://kerodon.net/tag/02LW). The Segal equivalences identify the fibre maps with finite products of the underlying localization, and \(F\) preserves coCartesian edges. This also agrees with Nikolaus–Scholze, Proposition A.5, `Cyclotomic_Spectra.tex:5239–5277` ([arXiv:1707.01799](https://arxiv.org/abs/1707.01799)).

**Agree.** `plans/Roadmap/EnhancedDerivedSheaves/Vect.toml:6` and `DerivedModules.toml:6`.

The identification of the underlying categories with the specified DG nerves uses uniqueness of the underlying localizations, compatibly with `fromNerve`. For modules, the functorial K-flat resolution supplies precisely the direction of the existing resolution lemma. The braiding and the unit come from the symmetric monoidal functor.

The unit and tensor checks, the Koszul sign and the degree −1 calculation over ℤ exclude the trivial interpretations relevant here. The construction gives definitions with proven properties. I find no dependence on an arbitrary unsupported choice or a junk value.

**Agree, subject to objection 3.** `AnimatedModules.toml:18–22`.

The first checker's uncertainty about clause (1) is resolved by the spectra comparison. Theorem 7.1.2.13 supplies the pointwise monoidal comparison. Its statement is in `references/papers/LurieHA-2017-09-18/src/HA-excerpt.tex:42–45`, with the proof on [p. 1213](https://www.math.ias.edu/~lurie/papers/HA.pdf#page=1213).

Clause (2) is additional work. Pointwise equivalences alone do not prove coherent naturality. The existing node explicitly records that obligation. The fully faithful construction in Proposition 7.1.2.7 supplies a route through module spectra, and the comparison with derived base change can be checked on K-flat representatives. It does not require the dropped localization of the total space.

### The six construction items

| File and line in `docs/worker-targets/targets.md` | Verdict | Reason |
|---|---|---|
| 53 `weighted-nerve` | Agree mathematically | The restriction along a simplex operator, base change, fibres and canonical map agree with [025X](https://kerodon.net/tag/025X), [0261](https://kerodon.net/tag/0261), [0263](https://kerodon.net/tag/0263) and [036R](https://kerodon.net/tag/036R). |
| 54 `weighted-nerve-cocartesian-fibration` | Agree mathematically | The last-vertex horn reduction works. The special outer horn gives the sufficient condition, and cancellation against the canonical lift gives necessity. This is [046Y](https://kerodon.net/tag/046Y). |
| 55 `functorial-quasicategory-localization` | Agree | Functorial attachment followed by one fixed functorial inner-anodyne factorization gives the required strict maps, identities and compositions. |
| 56 `localization-coresolution-subcategory` | Agree | Reversing either natural transformation reverses an isomorphism in the homotopy category of the functor quasicategory. The existing proof generalizes. |
| 57 `cocartesian-fibration-fibrewise-localization` | Agree mathematically | The comma-category marking is functorial. The reflector sends marked arrows to isomorphisms or to arrows conjugate to members of \(W\). Enlarging the fibre marking to the maps inverted by \(L_0\) gives the required general comparison lemma. |
| 58 `tensor-compatible-localization` | Agree mathematically | Using `ι.map` handles the right unitor correctly. Tensor compatibility gives transport preservation, including empty fibres. The inert projections and finite-product localization prove Segal. |

For line 57, it is important to use the general assertion about **every** factorization from line 56 after enlarging the fibre marking. The inclusion need not preserve that enlarged marking. The original marking suffices to construct the factorization first, as the item says.

For line 58, the comparison of Segal maps can also be made using the natural transformation in the comma category from \((X,\rho_i)\) to \((X_i,\mathrm{id})\) given by `toSingleton`. Its components are marked. Applying the localization and `NatTrans.isEquivalence_ihomEdgeEquiv_symm_nerveHomotopy_postcomp_iff` gives the comparison before taking the product.

The stated universes suffice. In particular, line 57's single universe accommodates `CategoryOfOperators.{max u v} C` and `FinPointed.{max u v}`. The general resolution lemma retains the two levels of `Localization/Resolution.lean:65–67`. For \(R:\mathrm{Type}\ u\), use `ModuleCat.{u} R`, with the complexes and their K-flat full subcategory having object universe \(u+1\) and morphism universe \(u\).

Apart from objections 1 and 2, I found no missing unlanded prerequisite.

## Smaller remarks

### 4. Explain the class of maps in the HA citation

**File.** `MonoidalLocalization.toml:6,8`.

`Mathlib/CategoryTheory/Localization/Monoidal/Basic.lean:43–66` does not require all isomorphisms to belong to \(W\). [HA Construction 4.1.7.1](https://www.math.ias.edu/~lurie/papers/HA.pdf#page=485) uses systems containing all equivalences.

**Add before the uniqueness argument:**

> To apply [LurieHA] to the nerve, take the system generated by \(W\) and the isomorphisms. Tensoring preserves this system on either side. A functor inverts this system exactly when it inverts \(W\).

Keep the current hypotheses and the current definition by `ι.map`.

### 5. Qualify the Hinich comparison and reuse the existing reflector

**Files.** `targets.md:57` and `MonoidalLocalization.toml:6`.

[Hinich, Proposition 2.1.4](https://arxiv.org/abs/1311.4128v4), `loc4.tex:1050–1065,1109–1115,1194–1206,1303–1305`, uses saturated markings and a marked coCartesian fibration. Its conclusion concerns the localized total space and its homotopy fibres. The item's arbitrary vertical marking, which may be empty, does not literally satisfy those hypotheses.

**Replacement text for the citation:**

> Compare Hinich, Proposition 2.1.4, after saturating the fibre markings and marking the isomorphisms of the base with their coCartesian lifts. Here the weighted nerve constructs the fibration directly.

**Add to the construction and upstream declarations:**

> Use `CategoryTheory.Functor.Fiber.toCostructuredArrow` and `Fiber.isRightAdjoint_toCostructuredArrow` from `TauCeti.CategoryTheory.FiberedCategory.Fibered.Comma`, with `Functor.IsFibered.op_iff_exists_isStronglyCocartesian` from `TauCeti.CategoryTheory.FiberedCategory.Opposite`. Use the left adjoint and its unit for the reflector and prove the required assertion about marked maps.

The inclusion and adjoint already exist at `Comma.lean:329–343,386–388`.

### 6. Two details for the weighted nerve

**File.** `targets.md:53–54`.

`Mathlib/AlgebraicTopology/SimplicialSet/Nerve.lean:50–55` gives `nerveMap` for categories with matching object and morphism universes. `Over b` has object universe `max u v`.

**Add on line 53:**

> Take \(B'\) in the same object and morphism universes as \(B\). For the map from the nerve of `Over b`, use postcomposition on simplices by `Over.forget b`, through `Functor.mapComposableArrows`, when the object universes differ.

`SSet.CoCartesianTransport` requires a cylinder, as specified in `CoCartesian/Basic.lean:239–249`.

**Add on line 54:**

> For the transport cylinder along \(f\), use the diagram on the walking arrow with values \(\Phi(b),\Phi(b')\) and transition \(\Phi(f)\), and the natural transformation from the constant diagram on \(\Phi(b)\) with components the identity and \(\Phi(f)\).

### 7. Identity check and order of work

**Files.** `targets.md:56` and `MonoidalLocalization.toml:6`.

The identity transformations in the check require marked identities, as recorded in `Localization/Resolution.lean:23–25`.

**Replace the check by:**

> For \(D_0=D\), \(W_0=W\) containing the identities, and both functors and transformations identities, recover uniqueness of localization of the nerve.

**Replace “in this order” in the node by:**

> The three independent starting items are `weighted-nerve`, `functorial-quasicategory-localization` and `localization-coresolution-subcategory`. `weighted-nerve-cocartesian-fibration` follows `weighted-nerve`. The three resulting inputs give `cocartesian-fibration-fibrewise-localization`, followed by `tensor-compatible-localization`.

### 8. Scope of the roadmap claim

**File.** `MonoidalLocalization.toml:6`.

[G2.11, lines 1643–1669](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/GeneralizedCohomology/README.md#L1643-L1669) uses the cofibrant objects together with the tensor unit and its isomorphic copies.

**Replace** “the cofibrant objects of a monoidal model category” **by** “the cofibrant objects of the monoidal model together with its tensor unit and the objects isomorphic to the unit”.

The six items advance G2.11. Its relative localization and relative nerve work covers the prerequisites. [EnhancedDerivedSheaves E5:abstract.3–4](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/EnhancedDerivedSheaves/README.md#L1495-L1523) owns the two applications. The full roadmap also asks for the functor-space universal property. That remains further work when completing that roadmap target.

## Independent starts and scope of verification

| Item | May start now, alone? |
|---|---|
| `weighted-nerve` | **Yes.** Correct the metadata before deployment. [#59094](https://github.com/TauCetiProject/TauCeti/pull/59094) concerns diagrams of ordinary categories. |
| `functorial-quasicategory-localization` | **Yes.** The attachment, its functoriality, the factorization and the localization lemmas are on main. |
| `localization-coresolution-subcategory` | **Yes.** The existing resolution file explicitly leaves the opposite direction open. |

I checked Mathlib `3b556f815b81`, Tau Ceti `234714a1a489`, and the declaration scan and sources for Tau Ceti main `98f1a4b6f14194fa5087ba2ed66ce3289eb99fd0`. I searched open pull requests on GitHub and Forgejo and inspected the relevant candidates. Apart from #64598, I found no duplication. The new Kerodon entries in `docs/papers.md:46` and `docs/references.bib:249–254`, and `docs/blueprint-providers.md:557`, **agree** with their sources.

I formed my assessment before reading the first report. Its first three objections have been addressed in `0405e3e`.

The converted HA excerpt does not include pp. 485–486, 1208–1209 or 1213. I checked those passages against the published PDF. The read-only review made no new conversion. There are no changed Lean declarations requiring a blind reading or declaration-by-declaration signature report. I changed no file and ran no build.