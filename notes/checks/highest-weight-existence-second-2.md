## Verdict — three open objections

1. `dynamic-big-cell-fraction-field` overlaps an open Tau Ceti pull request. Its mathematical argument is correct, but the worker cannot take the full item independently as written.
2. `highest-weight-minus-simple-root` still lacks a sufficient justification for a separate Tau Ceti pull request.
3. The revised account of the declarations at the pin overstates the Chevalley big-cell result and overlooks existing root data.

**I agree with the new proof of clause (5).** The fraction-field argument, the positive-multiple construction and both directions of the induction argument work over the stated fields, given the indicated group-theoretic inputs. The Conrad misprint and its proposed counterexample are correct.

The prescribed TeX comparison for Conrad remains unavailable. I checked the printed pages of the pinned PDF directly, as detailed below.

## 1. Open objections

### 1.1 Overlap with the dynamic big-cell pull request

**Mismatch — `docs/worker-targets/targets.md:211`.**

[Forgejo #18508](https://git.taucetiproject.org/TauCetiProject/TauCeti/pulls/18508) was open when I checked it, at commit `774ce93b86a6`. Its [patch](https://git.taucetiproject.org/TauCetiProject/TauCeti/pulls/18508/files) contains

- `AlgHom.epi_ofHom_of_comp_injective`
- `BialgHom.mono_specMap_bigCellCoordinateMap`
- `BialgHom.parabolicBigCellCoordinateMap`
- `BialgHom.bigCellInversionAlgEquiv_bigCellCoordinateMap_antipode`

The proof of the monomorphism explicitly obtains the coordinate-ring epimorphism from `comp_bigCellCoordinateMap_injective`. Mathlib `Algebra/Category/Ring/Epi.lean:27–42`, `CommRingCat.epi_iff_epi`, identifies this with `Algebra.IsEpi`.

Thus the proposed first result repeats mathematics in an open pull request, as does a separate construction of the reverse coordinate comparison. This conflicts with `targets.md:3` and `docs/worker-targets/README.md:17,47`.

The fraction-field and positive-power results remain useful and absent from that pull request. They can proceed independently.

**Replacement text**

> Prove the two general lemmas on injective epimorphisms of domains and their applications (2)–(4) to both orders of the factors. Use the epimorphism property locally. For the first order apply `BialgHom.comp_bigCellCoordinateMap_injective` to the two maps into `A ⊗[H] A` and use `Algebra.isEpi_iff_forall_one_tmul_eq`. For the reverse order use `Subgroup.mul_injective_of_disjoint` with the symmetry of `TauCeti.Cocharacter.disjoint_unipotent_parabolic_oppositeCocharacter` on the two universal points. When the declarations of Forgejo #18508 are on main, use its epimorphism and inversion comparison. Do not introduce a second big-cell epimorphism theorem or reverse coordinate API. (`not: Forgejo #18508`)

Keep the existing numbering of the descent result, which line 212 uses.

### 1.2 The rank-one consequence needs a roadmap target

**Mismatch — `docs/worker-targets/targets.md:220`, `plans/Roadmap/ReductiveGroups/HighestWeight.toml:6`.**

The mathematics is correct. The difficulty is the instruction to submit an independent addition to the roadmap solely because this project's plan needs it.

Tau Ceti `AGENTS.md:8–14` and its [scope rubric](https://github.com/TauCetiProject/TauCetiReview/blob/main/rubrics/scope.md) require a specific roadmap target or a genuine prerequisite. The item itself says that §10B has no such target. The classification and the other five clauses do not use the result.

There is a natural way to retain the result through [§10A, lines 6673–6683](https://github.com/TauCetiProject/TauCetiRoadmap/blob/8c9484b1fba15fad1f1d86c9c107200621e78e59/TauCetiRoadmap/ReductiveGroups/README.md#L6673-L6683), which requires the actual root-action relations on rational modules.

**Replacement text**

> For the rank-one homomorphism of `root-subgroup-coroot`, identify the degree-one root actions on a rational module with the differentials of its two root subgroups. Prove their weights and the equation `(e f − f e)v = ⟨μ, β^∨⟩ v` on the weight space of `μ`, using the actual character and cocharacter lattices. Use `Derivation.differential_mem_weightSpace_mul` and `TauCeti.DiagonalizableGroup.differential_of_mem_weightSpace`. In the same pull request deduce the assertion about `χ − β` for highest weight vectors. Source — §10A, the differentiated root actions and root relations, with the highest-weight bound of §10B.

Update the node's account of clause (6) accordingly.

### 1.3 What the pin supplies

**Mismatch — `plans/Roadmap/ReductiveGroups/HighestWeight.toml:6`.**

The sentence “The pin has no root datum of a group” is false literally. Among others, the pin has `TauCeti.SpecialLinear.diagonalRootDatum` and `TauCeti.GeneralLinear.diagonalRootDatum`. See `SpecialLinear/DiagonalTorus/RootDatum.lean:110`, `SpecialLinear/Root/Adjoint.lean:232–240` and `GeneralLinear/Root/Datum.lean:125`.

The Chevalley claim also needs qualification. `Chevalley/BigCell/Open.lean:14–27,65–80` constructs the open defined by leading weight-block minors. Its documentation expressly leaves the group-theoretic factorization open. `Chevalley/BigCell/Dense.lean:55–57` distinguishes schematic density from an isomorphism of the product with that open.

The two named Tits systems do exist.

**Replacement text**

> The pin has root data for particular groups with their diagonal tori. It lacks the construction for an arbitrary supplied split connected reductive group with a split maximal torus, and the general comparison of Borel subgroups with dynamic parabolic subgroups. It has `TauCeti.glTitsSystem` and `TauCeti.slTitsSystem`, the open block-LDU cell of GL_n, and, for a Chevalley datum, the open defined by leading weight-block minors and the schematic density of the root-group product. The identification of the Chevalley product with that open as schemes remains to be proved.

## 2. The findings of round 1

| Finding | Round 2 verdict |
|---|---|
| §1.1, multiplication and orbit morphisms | **Resolved.** The replacement proof needs neither the orbit morphism nor openness. |
| §1.2, converse for induction | **Resolved.** Line 212 identifies the weight independently of dominance. The nonzero-multiple qualification is present. |
| §1.3, fields and rank one | **Resolved as a qualification of the plan.** The unconditional all-field construction remains open, as the node now expressly records. See §4 below. |
| §1.4, induction conventions | **Resolved.** Inversion gives the stated comodule isomorphism. Finite dimension and base change remain explicit obligations. |
| §2(a), determinant line | **Resolved.** Line 213 supplies the weight calculation, finiteness and surviving generator. |
| §2(b), character lifting | **Resolved.** Lines 214 and 218 use projection of the lift and the integral root-span lemma. |
| §2(c), simple rays | **Resolved.** Line 218 uses rational functionals, positive denominators and actual root-space multiplicities. |
| §2(d), assembly | **Resolved.** The empty root system, exact divisions and tensor-product reference are correct. |
| §3, matrix coefficient | **Resolved.** Line 212 uses the projection on the vector itself and checks both coordinate identities after injective tensor maps. |
| §4, shorter proofs | **Resolved mathematically.** Both simplifications work. The new overlap is objection 1.1. |
| §5, prerequisites | **Resolved for the changed items.** The earlier clarification about descent at line 197 remains advisable. |
| §6, declarations and size | **Substantially resolved.** The splits remove the incomplete-item instructions. One stale module reference remains at line 207. |
| §7, literature and misprint | **Resolved for the proof and citation.** The account of the pin still needs objection 1.3. |

## 3. Mathematical and declaration check of the worker items

All line numbers in this section refer to `docs/worker-targets/targets.md`.

| Line | Item | Verdict and evidence |
|---|---|---|
| 210 | `simple-module-highest-weight` | **Agree.** Use the opposite cocharacter. `Dynamic/HighestWeight.lean:286` bounds the pairing in the opposite direction before this substitution. Equality forces the vector into the generating line. Lines 337, 365, 396 and 436 supply isomorphism, uniqueness and the limit equation. The argument applies to arbitrary comodules. |
| 211 | `dynamic-big-cell-fraction-field` | **Agree mathematically.** Objection 1.1 concerns duplication. The bilinear argument is valid by Tau Ceti `Algebra/Algebra/Epi.lean:66`. Connectedness gives geometric connectedness by `Connected/BaseChange.lean:82`. Smoothness and irreducibility give the domains. Mathlib `IntegralClosure/IntegrallyClosed.lean:252` gives the descent even when the characteristic divides the exponent. |
| 212 | `induced-module-highest-weight-socle` | **Same object, different presentation.** `Representation/InducedSocle.lean:108,130,184` and `Comodule/Induced/BigCell.lean:121,135` give the line, socle, nonzero counit and weight comparison. The comparison with \(T\) does not require density of \(B^-\times T\). Inversion in `Comodule/Induced/LeftRegular.lean:428–482` gives the roadmap convention with the correct sign. |
| 213 | `determinant-line-highest-weight` | **Agree.** `Subcomodule/ExteriorPower.lean:109–117` identifies the carrier of the line with the exterior image. A weight basis computes its character. The argument includes the zero subspace. `Dynamic/Tangent/Smooth.lean:99` applies to the smooth geometrically connected dynamic parabolic. |
| 214 | `adjoint-weights-kernel-central` | **Agree.** The proof applies to a possibly nonreduced diagonalizable subgroup. `DiagonalizableGroup/Centralizer/Tangent.lean:357–367` gives the exact sum over the kernel. Smoothness and `HopfIdeal/Smooth/LieAlgebra.lean:89` give centrality. `DiagonalizableGroup/Central.lean:201–205` gives the positive power once the weight occurs. |
| 215 | `highest-weight-root-order` | **Agree.** The integral expansion uses the root-lattice coset before applying the separating cocharacters. `RootPairing.rootLE_iff_exists_nat` has the required orientation. Formal characters and exact-sequence additivity justify the unique composition factor in arbitrary characteristic. |
| 216 | `simple-module-weights-weyl-invariance` | **Agree.** The given normalizer representatives suffice over a split field. The dominance argument uses the dynamic pairing bound and does not depend on line 215's new theorem. |
| 217 | `simple-module-weights-weyl-orbit` | **Agree.** `Weyl/Orbit/ConvexHull.lean:131,199,220` has the stated hypotheses, including both dominance assumptions for the two-weight equivalence. Central directions are retained. |
| 218 | `dominant-weight-multiple-highest-weight` | **Agree.** The vanishing lemma in `PairingInvariance.lean:108–116` is applied over the integers. The maximal adjoint cutoff is positive and its weight belongs to the root lattice. The other simple reflections preserve its multiplicities. The final divisions are exact integers. There is no circularity. |
| 219 | `induced-module-of-dominant-weight` | **Agree.** The two implications use the preceding results in a noncircular order. The classification follows from uniqueness and existence. |
| 220 | `highest-weight-minus-simple-root` | **Agree mathematically.** The weight shift is already `Derivation.differential_mem_weightSpace_mul`, `Tangent/RootSpace/Differential.lean:56`. The commutator calculation is valid with precisely the stated nonvanishing condition. The characteristic-two example is correct. See objection 1.2 concerning the worker assignment. |

The four cited declaration names that require Tau Ceti `main` beyond the pin are `BialgHom.cyclic_inf_cocharacterWeightSpace_le_span`, `BialgHom.map_cocharacterWeightProj_coact_of_mem_cocharacterWeightSpace`, `BialgHom.parabolicWeightFiltration` and `BialgHom.cocharacterWeightSpace_cocharacter`. I found all four in the scan of `main`. The corresponding `Dynamic.WeightFiltration.Subcomodule` module is also present there.

## 4. Dependencies, fields and independent starts

I parsed the 322 item and note identifiers and their `needs:` lists. Every identifier resolves and the graph admits a topological ordering. The changed items reach the mathematical prerequisites they use, subject to the field qualification below.

| Item | Can start independently now? |
|---|---|
| `simple-module-highest-weight` | **Yes.** Its sole prerequisite, `dynamic-big-cell`, is complete. |
| `dynamic-big-cell-fraction-field` | **No as written.** Yes with the amendment in §1.1. |
| `adjoint-weights-kernel-central` | **Yes.** Its proof uses existing declarations and needs no root datum. |

The all-field qualification matters. `targets.md:184–185,194` still supplies a characteristic-zero route. Tau Ceti `Tangent/Lie/Sl2Triple/Basic.lean:50` and `Cocharacter.lean:59` require `[CharZero k]`. The [roadmap's all-field rank-one construction](https://github.com/TauCetiProject/TauCetiRoadmap/blob/8c9484b1fba15fad1f1d86c9c107200621e78e59/TauCetiRoadmap/ReductiveGroups/README.md#L3502-L3506) uses actual group homomorphisms, allowing a kernel.

The new node correctly keeps the all-field result open. The scheme-theoretic kernel wording at line 193 is correct. Completing the restricted prerequisites alone will not discharge the theorem needed over fields of characteristic different from two in `plans/GLCinLean/AlgebraicGeometry/Group/WeightsRootDatum.toml:6–7`.

## 5. Sources and the Conrad counterexample

**Agree — `HighestWeight.toml:6,8`.** [Milne, Theorem 22.2](https://www.jmilne.org/math/Books/iAG2017.pdf#page=475) states the classification. The planner's choice of theorem number is justified. [Proposition 22.27](https://www.jmilne.org/math/Books/iAG2017.pdf#page=482) uses existence. The adaptation of [Humphreys §31.4](https://djvu.online/file/Ssktnidc0Ejhx) and the account of [roadmap §10B](https://github.com/TauCetiProject/TauCetiRoadmap/blob/8c9484b1fba15fad1f1d86c9c107200621e78e59/TauCetiRoadmap/ReductiveGroups/README.md#L6813-L6837) accurately distinguish their contributions.

**Agree — `GLCinLean.lean:216–236,285–286` and `plans/GLCinLean/Counterexamples/ConradRGS.toml:4–8`.**

I checked Theorems 1.5.6–1.5.8 and Example 1.5.10 on printed pages 43–45 of :codex-file-citation{path="/Users/why/Documents/Projects/GLCinLean/references/papers/ConradRGS/luminysga3.pdf" purpose="source"}. The file's SHA256 agrees with `docs/references.bib:122–127`.

The last sentence of Theorem 1.5.6 omits the dominance condition. Conrad's example confirms the positive root \(2\) for the upper triangular Borel of \(\mathrm{SL}_2\). A representation containing weight \(-1\) contains \(1\) by Weyl symmetry, and \(1=-1-2n\) is impossible for \(n\in\mathbb N\).

The proposed theorem proves a stronger impossibility than necessary. It requires the offending weight to occur, avoiding vacuity. The pinning fields and simple-root identification exist in `Pinning/Basic.lean:89–104` and `SpecialLinear/Pinning/Basic.lean:117–130,157–192`. The promised coordinate calculation is sufficient for `DiagonalizableGroup/Normalizer/Weight.lean:80`. The empty `deps` list is appropriate. The corrected theorem is identified next to the counterexample.

**Source-check limitation.** `references/papers/ConradRGS/src/luminysga3-excerpt.tex:2` lists the converted pages. Pages 43–45 are absent. Consequently the TeX evidence required by `prompts/task-check.md:10,18` remains missing. The session should extend the excerpt and its conversion findings under `docs/papers.md:5–13` before closing that source check. I made no conversion in the read-only worktree.

## 6. Smaller remarks

- **`targets.md:197`.** The earlier descent clarification remains useful. Replace the containment step by “Over an algebraic closure, put the smooth connected solvable parabolic in a Borel subgroup. Compare their positive systems there, prove equality, and descend the Borel property.”
- **`targets.md:207`.** The completed item's claim that only the GL big cell exists on main is stale, and `GeneralLinear.BigCell` is a directory. Replace that sentence by “The general density and connectedness results are in `TauCeti.Algebra.AlgebraicGroup.Dynamic.BigCell`.”
- **`targets.md:213`.** Replace “`N` is a sum of weight spaces for `T`” by “`N` is the direct sum of the intersections `N ∩ M_μ`.” Finiteness of `N` suffices for the determinant-line result itself. The inclusion of dynamic parabolics already follows from `BialgHom.mapDomain_mem_parabolic`, `Dynamic/ClosedImmersion/Parabolic.lean:44`.
- **`targets.md:215,218`.** Use `RootPairing.Base.exists_forall_root'_eq`, `Chamber.lean:677`, after rational base change. Share the denominator-clearing argument between the two items.
- **`targets.md:217`.** Add “Transport the integral expansions and the reflection action to the real base change first.” `RootPairing.rootConeLE_of_rootLE` uses one root pairing throughout. `BaseChange/Basic.lean:220` gives the reflection comparison.
- **`targets.md:219`.** Replace “the module induced” by “the rational comodule induced, without assuming finite dimension of the whole comodule.” This removes the ambiguity introduced by the finite-module convention at line 215.

## Review scope

I checked `4286843` against `128794c`, Mathlib `3b556f815b81`, Tau Ceti `234714a1a489`, and the existing declaration scan at Tau Ceti `origin/main` `98f1a4b6f141`. The branch moved to `7ed883a` during the review. Both commits have the identical tree `cab3b4460a1d`, so the findings apply to both.

The commit adds no Lean declaration. No blind reading or new declaration-signature check is applicable. I changed no file and ran no build.