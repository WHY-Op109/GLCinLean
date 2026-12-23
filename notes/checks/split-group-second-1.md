No agreement

The characteristic-zero fibre construction is faithful to the statement. I would keep it. Three objections remain to the specifications on `8490672`.

## Objections

### 1. Mismatch — the tower isomorphism has incompatible universes

[targets.md:251](docs/worker-targets/targets.md#L251), `full-root-datum-fibre-pinning`, part (3).

The integral algebra `H₀` of `kostantToralFiniteTypeCoordinateHopfAlgebra` belongs to `FiniteTypeCommHopfAlgCat.{0,0} ℤ`. The intermediate ring of `FiniteTypeCommHopfAlgCat.baseChangeTowerIso` must occupy the universe of the original algebra. See Tau Ceti `ToralClosure/FiniteType.lean:61–86,100–135` and `Algebra/AlgebraicGroup/FiniteType/BaseChange.lean:255–263`.

I checked this in Lean. Even the identity extension of `ULift.{1} ℚ` fails with the cited isomorphism. Lean expects `FiniteTypeCommHopfAlgCat.{0,1} ℤ`. Putting both fields in one universe does not resolve this.

The underlying bialgebra equivalence has independent universes (`Algebra/Bialgebra/BaseChange.lean:221–224,270–274`). The following replacement elaborates at the pin, including for arbitrary `u`.

**Replacement wording**

> Write `H₀` for the integral finite-type coordinate Hopf algebra and `e_K` for `kostantToralFiniteTypeBaseChangeIso` from its base change to `H_K`. For `K K′ : Type u`, compose the base change of `e_K.symm`, the Hopf-algebra isomorphism `_root_.CommHopfAlgCat.isoMk (TauCeti.Bialgebra.TensorProduct.baseChangeTowerBialgEquiv ℤ K H₀.obj K′)`, and `e_K′`, on underlying Hopf algebras. Use this comparison also for the geometric fibres of `full-root-datum-fibre-maximal-torus`. Prove equality of the transported torus coordinate maps, Borel ideals and simple root vectors, and apply `TauCeti.Pinning.comapOfIso_baseChange_eq`.

Equality of torus ideals alone is insufficient. Inversion of `𝔾ₘ` preserves the kernel and changes the parametrization. See `SplitTorus/Maximal.lean:65–76,85` and `Pinning/BaseChange.lean:322–332`.

### 2. Mismatch — the scope of the existence theorem and classification

[Classification.toml:6–8](plans/Roadmap/ReductiveGroups/Classification.toml#L6), [targets.md:251,356](docs/worker-targets/targets.md#L251), [STATUS.md:66](STATUS.md#L66).

The node promises existence over every characteristic-zero field. Both items instruct the last pull request to state existence only over an algebraically closed field. The ingredients suffice for the stronger assertion, but the instructions omit its assembly.

There is also an ambiguity in the retained sentence that the two theorems give an equivalence of groupoids. Over a general nonempty base, essential surjectivity is precisely part of what the proposal drops. [ConradRGS] Theorem 6.1.16(2) states unbased existence, and Theorem 6.1.17 includes based essential surjectivity as well as full faithfulness (`luminysga3-excerpt.tex:258–277,281–283`).

**Replacement wording for the node and decision**

> Over each field of characteristic zero the two assertions give the equivalence of groupoids of [ConradRGS] Theorem 6.1.17. Over an arbitrary nonempty base retain the unique pinned lift of each based isomorphism between given pinned split groups. Outside characteristic-zero fields leave out Theorem 6.1.16(2) and the essential-surjectivity assertion of Theorem 6.1.17.

**Replacement wording for both items**

> For every finite reduced based root datum on finite free lattices and every field K of characteristic zero, construct the pinned fibre over K. Compare its based root datum with the input directly when K is algebraically closed, and otherwise after base change to `AlgebraicClosure K`, using (3), (4) and transport of the based root datum.

The two items currently have no dependency on one another. If both pull requests start before either lands, neither can include the joint theorem under the worker rules. Once the first is taken, put it in the `needs:` of the other and assign the joint theorem to the latter. This introduces no cycle.

### 3. Mismatch — the GL₂ check attributes a sign to the wrong data

[targets.md:251](docs/worker-targets/targets.md#L251), final checks.

For GL₂ the roots are `±α`. No sum of two roots is a root. Every entry of the Chevalley table is therefore zero, and the opposite-root bracket is prescribed separately (`Algebra/Lie/Chevalley/Basic.lean:109–124,433–439`). Simultaneously negating `E₁₂` and `E₂₁` preserves that table and changes the pinning.

The standard realization at line 242 already specifies the positive matrix units. Tau Ceti `GeneralLinear/Pinning/Basic.lean:49–65,107–112` fixes that normalization.

**Replacement wording**

> For the standard GL₂ realization of `full-root-datum-chevalley-realization`, with the standard torus coordinates, upper triangular Borel and positive root vector `E₁₂`, the ambient GL₂ identification carries the pinning to `TauCeti.GeneralLinear.standardPinning K 1` exactly. Negating both root operators gives its conjugate by `diag(−1,1)` with the same table.

## Other verdicts and minor points

| Item | Verdict |
|---|---|
| `Groups.splitReductiveGroup`, Classification.toml:6–8 | Mismatch on scope as above. The fibre construction itself agrees. |
| `Groups.langlandsDual`, DualGroup.toml:6–8 | Agree. The flipped full datum and supplied identification are correct. |
| `full-root-datum-fibre-maximal-torus`, targets.md:248 | Agree, using the tower comparison above. |
| `split-reductive-root-datum-comparison`, :250 | Agree. |
| `full-root-datum-fibre-pinning`, :251 | Mismatch as above. |
| `full-root-datum-faithful-weight-family`, :356 | Agree on the construction. Correct the joint theorem as above. |
| `langlands-dual-group`, :359 | Agree. |
| Removal of the four integral items, main:356–359 | Agree for the statement's construction. |

**Faithfulness.** [GLC1] §0.1.1 and Conjecture 1.6.7 (`functor.tex:717–719,1861–1863`), [GLC2] §0.4.1 (`Loc.tex:1497–1503`) and [AGKRRV] §§0.9.1, 14.1.1 and 14.2.1 (`text.tex:2066–2073,2087–2093,15123–15124,15276–15277`) support this field-level construction. The theorem must continue to quantify over the specified dual group and identification, as in `GLCinLean/Statement/Conjecture.lean:105–145,224–228,510–514`. The planned change-of-pinning theorem remains necessary.

**Counterexamples and completeness.** Rank zero and root-free data work, including the trivial representation of weight zero. For SL₂ and PGL₂ write the root and coroot in primitive coordinates as `(2,1)` and `(1,2)` respectively. The GL₂ versus PGL₂ × `𝔾ₘ` example correctly shows why roots alone are insufficient. In line 250, identify the two reflections first by `injective_eval_centralizerKerWeylGroup` (`SplitTorus/KernelCentralizer/WeylGroup.lean:174–179`), since the cited uniqueness theorem fixes the Weyl element. Characteristic zero and the generation assertion at line 243 are essential for smoothness and connectedness. Flatness alone would admit `μ₂`, disconnected in characteristic zero and nonreduced in characteristic two. The real norm-one torus illustrates why the non-algebraically-closed assertion must retain splitness.

**Downstream use.** I found no remaining requirement for an integral pinning or positive-characteristic existence. The rational and `ℚ̄` models suffice for `plans-proof/.../Critical/FieldComparison.toml:13,27,34` and `.../Satake/Spherical.toml:20–22`. `plans-proof/Roadmap/ReductiveGroups/Classification.toml:6,13–15` uses existence for the simply connected cover in characteristic zero. Line 6 still names §9B.2 for integral central isogenies. Accordingly, replace “serve no plan node” at targets.md:354 with “are not needed for these two statement nodes”. Retain the integral Hopf algebra explicitly in STATUS.md:66.

**Ownership and dependencies.** [ReductiveGroups §§9A–9B and 9D.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/32742ad91a269eda92dc61ce65f09eeec5ef2bd0/TauCetiRoadmap/ReductiveGroups/README.md#L6214-L6241) and [RG2.5.1](https://github.com/TauCetiProject/TauCetiRoadmap/blob/32742ad91a269eda92dc61ce65f09eeec5ef2bd0/TauCetiRoadmap/ReductiveGroupsPartII/README.md#L6623-L6645) own these steps. The field results are partial progress on those targets. All 353 worker entries have resolved, acyclic `needs:`. The longest open chain reaches the pinning in seven items and the dual group in eight. The final sentence of DualGroup.toml:6 should place root-datum comparison before fibre pinning.

**Alternatives.** Keeping the original integral plan is mathematically sound but requires substantial extra work. A rational-only construction loses the direct integral carrier of RG2.5.1. Constructing the group via Satake creates a dependency cycle with `plans/GLCinLean/GeometricLanglands/Satake/DualGroup.toml:6–7`. I prefer the proposed fibre route with the corrections above.

## What I did not check

I did not formalize the future proofs or verify their pull-request size. I checked the pinned sources and the cached Tau Ceti `origin/main` scan at `0670fb5269bc23cb10717fced45ebb3c279a9910`. I did not independently audit open upstream pull requests or the unconverted pages of Conrad §6.3. No Lean declaration changed, so blind reading and signature searches for new local declarations do not apply. I changed no files, ran no build and posted nothing.