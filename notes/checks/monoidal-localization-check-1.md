# Check of `ae4c4fe` (`change/monoidal-localization-route`, base `4d9a90b`)

## Verdict

No *mismatch*. One *unsure* (finding 4). The route is correct, and the node states the same object as before. Three findings need a text change before the merge (1, 2, 3). The three startable items are correct as written, and a worker may start each of them now.

I changed no file. The change has no Lean code, so there is no blind reading, no `search-decls.py sig` result and no degenerate-case check to report.

## Verdict for each item

| Item | Verdict |
|---|---|
| Node `Infinity.symmetricMonoidalLocalization` (`plans/Roadmap/GeneralizedCohomology/MonoidalLocalization.toml`, line 6) | *same object, different presentation*; findings 1 and 4 |
| Nodes `Infinity.derivedVect`, `Infinity.derivedModules` | *agree* |
| `weighted-nerve`, `functorial-quasicategory-localization`, `localization-coresolution-subcategory` (`docs/worker-targets/targets.md`, lines 52, 54, 55) | *agree* |
| `weighted-nerve-cocartesian-fibration` (line 53) | *agree* |
| `cocartesian-fibration-fibrewise-localization` (line 56) | *agree* in mathematics; finding 2 |
| `tensor-compatible-localization` (line 57) | *agree* in mathematics; findings 1 and 3 |
| `derived-vect-symmetric-monoidal`, `derivedtensor-symmetricmonoidal` (lines 251, 252) | *agree*; text unchanged, and the move out of the notes is right |
| Citations [Kerodon] and [LurieHA]; `docs/papers.md` line 46; `docs/references.bib`; `docs/blueprint-providers.md` line 557 | *agree* |

## Findings

**1. The node and `tensor-compatible-localization` ask for an existence statement. They must ask for definitions.** (`MonoidalLocalization.toml` line 6; `targets.md` line 57.)
Reason: `Infinity.derivedVect` and `Infinity.derivedModules` are definitions built on this node. With the clause on the total space, two witnesses were equivalent by a theorem at the pin (`SSet.IsLocalization.exists_isCategoricalEquivalence`). Without it, their equivalence needs Higher Algebra 4.1.7.4 (1) or Kerodon 6.3.4.2, and neither is planned. So a definition that chooses a witness would have an arbitrary value as far as Lean can prove, which `prompts/goal-statement.md` ("Placeholders") counts as a placeholder. The route already gives definitions, and the fibrewise item (line 56) already asks for them.
- Node, replace "The node is the theorem that there are an inner fibration q : D^⊗ → N(Fin_*) and a map F : N(C^⊗) → D^⊗ with q ∘ F = p such that:" by "The node is an inner fibration q : D^⊗ → N(Fin_*) and a map F : N(C^⊗) → D^⊗ with q ∘ F = p, both definitions in C and W and not an existence statement, with the theorem that:".
- Item, replace "Prove: there are an inner fibration `q` from a simplicial set `D` to the nerve of `FinPointed` and a map `F` from the source of `p` to `D` with `F ≫ q = p` such that `q` is" by "Define a simplicial set `D`, an inner fibration `q` from `D` to the nerve of `FinPointed` and a map `F` from the source of `p` to `D` with `F ≫ q = p`, as definitions in `C` and `W` and not as an existence statement, and prove: `q` is".

**2. `cocartesian-fibration-fibrewise-localization` states no universes, and the natural choice does not fit `localization-coresolution-subcategory`.** (`targets.md` line 56.)
Reason: the bridge lemmas on main have `E B : Type u` with `Category.{v}`. Then `p.Fiber b` has objects in `Type u` and `CostructuredArrow p b` in `Type (max u v)`. The file `TauCeti/AlgebraicTopology/Quasicategory/Localization/Resolution.lean` has `{D₀ D : Type u}`, and the item at line 55 does not ask to change that. Lean cannot state the lemma for two object universes, because the two nerves must lie in one universe. The only use has one universe: `CategoryOfOperators.{max u v} C` over `FinPointed.{max u v}`.
- Add after "…in `Mathlib.CategoryTheory.FiberedCategory.Cocartesian`).": "Universes: `E` and `B` with objects and maps in one universe `Type u`, as `TauCeti.CategoryOfOperators.{max u v} C` over `TauCeti.FinPointed.{max u v}` has them; then `p.Fiber b` and `CostructuredArrow p b` have their objects in the same universe, which `localization-coresolution-subcategory` needs."
- Alternative for general `u`, `v`: apply the lemma to the full subcategory of `CostructuredArrow p b` on the objects `(x, 𝟙 b)`, which is isomorphic to `p.Fiber b`.

**3. `tensor-compatible-localization` defines the class of maps ambiguously.** (`targets.md` line 57.)
Reason: the item says "the class of the maps over identities whose components are all in `W`". On main the component `Hom.app j` of a map over the identity has the source `listTensor X.obj [j]`, which is `X j ⊗ 𝟙_ C`, and `(ι C n).map φ` has the components `… ≫ (ρ_ (Y j)).hom ≫ φ j` (`TauCeti/CategoryTheory/CategoryOfOperators/SymmetricMonoidal.lean`, `ι_map_app`). `MorphismProperty.IsMonoidal` does not make `W` respect isomorphisms. So a class defined by `W (f.app j)` is a different class, and the fibre statement would not follow.
- Replace "and the class of the maps over identities whose components are all in `W`: a map over the identity of ⟨n⟩ is a family of `n` maps of `C`, and the transport of such a family" by "and the class of the maps `(TauCeti.CategoryOfOperators.ι C n).map φ`, for all `n` and all families `φ` of `n` maps of `W`. Do not define the class by `W` of the components `Hom.app`: the source of a component is `X j ⊗ 𝟙_ C`, and `W` need not respect isomorphisms. The transport of such a family".

**4. *Unsure*: "theorems that no node of the plan uses".** (`MonoidalLocalization.toml` line 6.)
Reason: the sentence is right for `Infinity.derivedVect` and `Infinity.derivedModules`, the only nodes with a `deps` edge to this node. The dropped clause was also the only stated way to get a functor out of D^⊗. `Derived.affineModules_discrete` (`plans/Roadmap/EnhancedDerivedSheaves/AnimatedModules.toml`) depends on `Infinity.derivedModules` and asks in (1) that an equivalence with D(B) "is compatible with the tensor products of the two sides". Its proof route has no plan node, so I cannot settle whether it needs a symmetric monoidal functor out of D^⊗. The new construction is functorial in (C, W), which would serve, but no item states that.
- Replace "Three statements about q and F are theorems that no node of the plan uses, and the node does not state them:" by "The node does not state three theorems about q and F, which Infinity.derivedVect and Infinity.derivedModules do not use:".
- Add after "…the map of the fibres over every ⟨n⟩ is a localization.": "A node that needs a symmetric monoidal functor out of D^⊗ gets it from the functoriality of the construction in C and W, or from the universal property through the third theorem; neither has an item. Derived.affineModules_discrete (1) is the candidate."

**5. Small points, not blocking.**
- Line 54: `SSet.equivalenceAttachment.isLocalization_ι` is in `…Localization.Existence`, not in `…Localization.Attachment`. Write "`SSet.equivalenceAttachment.isLocalization_ι` and `SSet.IsLocalization.comp_innerAnodyneExtensions` (both in `TauCeti.AlgebraicTopology.Quasicategory.Localization.Existence`)".
- Line 53: the horn argument has its two tools on main, and the item names neither. Add: "On main, to use: `SSet.Edge.isCoCartesian_of_hornFilling_zero` (`TauCeti.AlgebraicTopology.Quasicategory.Cartesian.HornCriterion`) and `SSet.InnerFibration.hasLift_horn_zero` (`TauCeti.AlgebraicTopology.Quasicategory.OuterHorn.Basic`)."
- Line 57, check "for the symmetric monoidal category with one object and one map, `q` is a categorical equivalence": with the old statement it was immediate. Now it needs a proof, through `leftFibration_iff_coCartesianFibration_and_forall_isCoCartesian` and `rlp_monomorphisms_iff_isWeaklyContractible_fiber`. A cheaper check of the same kind: "the fibre of `q` over every ⟨n⟩ is categorically equivalent to the point".

## The six points

1. **Do the two properties determine `q` and `F`, and do they suffice?** Yes. I read Higher Algebra, PDF page 486 (the text extraction `HA.txt`, lines 24900 to 24921, agrees). Remark 4.1.7.5 says that F "is characterized up to equivalence by property (2)". Its proof needs the fibre functor to be the localization, which is exactly clause (2) of the node. Both users use only clauses (1) and (2): the fibre over ⟨1⟩ is compared with `fromNerve` by the uniqueness of localizations, and the three checks follow from F being a symmetric monoidal functor. `plans-proof/` has no node that names this node or the total-space localization. The limits are findings 1 and 4.
2. **Each step of the construction.** All correct.
   - The fibre is a reflective subcategory: `x ↦ (x, 𝟙)` is fully faithful, the transport is a left adjoint, and the unit components are the strongly coCartesian lifts.
   - The functor back sends a marked map to an isomorphism or to isomorphism ∘ map of W ∘ isomorphism. So the general form of the coresolution lemma applies with W₀ the maps that L₀ inverts.
   - Horn argument: for `i < n`, a horn `Λ[n, i]` over a simplex of the base is the same horn in `Φ.obj b_n`, and its first edge is the image of `e`. I checked the face identities by hand.
   - Segal condition: sound. A direct proof exists with `NatTrans.isEquivalence_ihomEdgeEquiv_symm_nerveHomotopy_postcomp_iff`, without the cylinders.
3. **Kerodon in its own words.** All confirmed from the pages fetched with `curl`: 025X is Definition 5.3.3.1; 0261 is Remark 5.3.3.7 (pullback square); 0263 is Example 5.3.3.8 (fibres); 046Y is Corollary 5.3.3.16 (cocartesian fibration; `(f, e)` is cocartesian exactly when `e` is an isomorphism of `F(D)`); 036R is Notation 5.3.3.23 (the map `u_E`); 02LW is Proposition 6.3.4.2. The item texts match the statements, including the restriction formula for `α`.
4. **Roadmap G2.11.** The roadmap still owns the subject (TauCetiRoadmap `54144fab`, `GeneralizedCohomology/README.md`, lines 1553 to 1556, 1625 to 1629 and 1657 to 1661; BordismFormalGroups sends its F6.5 citations to G2.11). Tau Ceti's rule accepts new mathematics that "advances a specific roadmap target, or supplies a prerequisite". Items 52 to 55 meet it clearly: relative nerves, relative localization, and a generalisation of an existing lemma. Items 56 and 57 advance the target but do not complete it. The roadmap says "localize" the nerve, and E5:abstract.3 adds "its functor-space universal property". The items give a coCartesian fibration with the localized fibres, and say so. A reviewer may ask for the comparison (Kerodon 6.3.4.2). It has no item, and by our own rule it is no target, because no plan node needs it.
5. **The new items.**
   - Declarations: every one that the items name exists on Tau Ceti `main` `98f1a4b6f141`, which is two hours newer than the planner's `6126d8b4e2ad`. `git diff` from the pin to `main` is empty for `Quasicategory/`, `CategoryOfOperators/`, `AnodyneExtensions/`, `SimplicialSet/Nerve/` and `Fiber.lean`.
   - Not named but on main and useful for line 56: `CategoryTheory.nerve.fiberIso` (`TauCeti.AlgebraicTopology.SimplicialSet.Nerve.Fiber`).
   - Duplicates: none. Mathlib and Tau Ceti `main` have no weighted or relative nerve and no functorial localization. No open pull request on GitHub or Forgejo has one; #59094 is the Grothendieck nerve of categories only.
   - `needs:` is complete for all eight items.
6. **`Infinity.linearCategory`.** The gap is independent of this change. `IsPullback i a p (nerveMap Assoc.toLM)` asks for a strict pullback to a given monoidal quasicategory. Neither a chosen localization of the total space nor the weighted nerve gives it for a module category built by localization. For the self-action it holds under both routes.

## The three startable items

- `weighted-nerve`: may start. It matches Kerodon, repeats nothing, and is correct whatever the node finally says.
- `functorial-quasicategory-localization`: may start. `equivalenceAttachment.map`, `map_id` and `map_comp` with the functorial factorization give it without a second existence proof. Apply the small correction of finding 5 when convenient.
- `localization-coresolution-subcategory`: may start. The statement is true, and the file on main says that it does not cover this direction. Finding 2 changes the item at line 56, not this one.

## Not checked

- I ran no build and no `tools/check.sh`; the commit message says it passes. The three changed TOML files parse.
- Hinich's Proposition 2.1.4 was read in the arXiv source (`1311.4128v4`, `\label{prp:quasi}`); the number 2.1.4 is counted by hand.
- Page 486 of Higher Algebra is in no converted excerpt; the node quotes no formula from it.
