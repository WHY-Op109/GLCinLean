No agreement

I found two statements that admit counterexamples as written, several gaps between the proposed proofs and the Lean declarations, and one unnecessary prerequisite. The mathematical route through the characteristic-zero fibres remains viable.

The review uses `GLCinLean` at `54acdc4533f4adc424fa874df2f871d6d139d466` and the local Tau Ceti `origin/main` at `ab545a05a8f149e6a5c012f878b38163c490dc31`. All target line numbers below refer to `docs/worker-targets/targets.md`. Upstream Lean paths are relative to `TauCeti/`.

## Open objections

### 1. The corestriction formula needs the canonical comparison of fibre functors

**`tannakian-group-functoriality-points`, line 166, clause (2).**

Line 165 makes the comparison of fibre functors part of the input. The assertion that corestriction along \(f\) gives \(b_U=f\) is false for an arbitrary such comparison.

Take \(H_1=H_2=K^{S_3}\), \(f=\mathrm{id}\), and the identity functor. Choose the tensor automorphism of the forgetful functor given by a transposition as the comparison. Clause (1) then gives conjugation by that transposition on points. It sends a three-cycle to its inverse.

The transport is explicit in `Algebra/AlgebraicGroup/Representation/Tannaka/Functoriality.lean:145–152,234–242,447–469`. The proposed `reconstructionBialgHom` in [#66663](https://github.com/TauCetiProject/TauCeti/pull/66663) also takes the comparison as an argument. [Deligne–Milne, Corollary 2.9](https://www.jmilne.org/math/xnotes/tc2022.pdf) uses equality of the forgetful functors, `tc2022-excerpt.tex:23–31`. The plan preserves the comparison in `plans/Roadmap/MotivesAndAlgebraicCycles/FiberFunctoriality.toml:4–8`.

There is also a small typing issue. The reconstruction API uses a functor into `ModuleCat.{u} K` with finite values, as shown in `CategoryTheory/Tannaka/Reconstruction/Points.lean:48–62,181–194`.

**Replacement wording**

> For `K : Type u` and commutative Hopf algebras `H₁ H₂ : Type u` over `K`, let `f : H₁ →ₐc[K] H₂` and let `U` be `TauCeti.FGComoduleCat.corestrict f.toCoalgHom`, with the canonical monoidal comparison of the forgetful functors, identity on the underlying modules. Under `moduleFiberFunctorReconstructionBialgEquiv` on both sides, `b_U` is `f`. For `C = FGModuleCat.{u} K` take `ω_C = forget₂ (FGModuleCat.{u} K) (ModuleCat.{u} K)` and take `U` to be the finite-valued factorization of `ω_D`, with its canonical comparison.

The counit claim and the \(\mu_2\) example are sound, including in characteristic two.

### 2. The normal-form theorem needs closedness and exhaustive lists

**`full-root-datum-root-subgroup-commutators`, line 245, clauses (2)–(4), and `full-root-datum-fibre-big-cell-dense`, line 246.**

Clause (2) defines closedness without expressly requiring it for the bijection. In type \(A_2\), take just the two simple roots. Their subgroups generate the third positive root subgroup by commutation. A product with one factor for each simple root misses its independent parameter.

A repetition-free list also needs to cover its indexing set. The empty list for a nonempty positive system already disproves the claimed bijection if coverage is omitted. In the density theorem, omitting the positive root of `GL₂` sends the upper-right matrix coordinate to zero.

`Algebra/Lie/UniversalEnveloping/Kostant/RootSubgroup/OrderedProduct.lean:180–191` gives uniqueness of the parameters **occurring in the list**. The existing `Algebra/AlgebraicGroup/Chevalley/Positive/Coordinates.lean:232–239` requires both `Nodup` and `hcover`.

Finally, line 245 calls \(U^\pm(A)\) sets of roots. Clauses (3) and (4) require groups of points.

**Replacement wording for line 245**

> Write `Φ⁺` and `Φ⁻` for the sets of positive and negative roots. For every **closed** subset `Ψ ⊆ Φ⁺` and every `l : List Ψ` with `l.Nodup` and `∀ i : Ψ, i ∈ l`, ordered multiplication is a bijection `(Ψ → A) ≃ U_Ψ(A)`, natural in `A`. The same holds for closed subsets of `Φ⁻`. Put `U⁺(A) = U_{Φ⁺}(A)` and `U⁻(A) = U_{Φ⁻}(A)`.

**Replacement wording for line 246**

> Choose a list enumerating every negative root exactly once and a list enumerating every positive root exactly once.

This includes the empty lists for a datum without roots.

### 3. The proposed root vectors live in different Lean types

**`full-root-datum-fibre-lie-algebra`, line 247, `full-root-datum-fibre-borel-subgroup`, line 250, and `full-root-datum-fibre-pinning`, line 252.**

`Kostant/RootSubgroup/Scheme/ToralClosure/Tangent.lean:140–146` defines `kostantToralRootVector` as a derivation over **ℤ** on the integral coordinate algebra with coefficients in the chosen ring.

`Algebra/AlgebraicGroup/Tangent/RootSpace.lean:120–125` and `Pinning/Basic.lean:103–114` put the adjoint weight space and the root vector of a pinning in the **dual of the cotangent space over the base field**. The proposed equality in 252(2) therefore needs an actual transport.

There is a second missing step in 247. `ToralClosure/AdjointWeight.lean:90–102` computes the torus action on a root vector. It does not compute the tangent vectors of the torus itself. The necessary differential calculation is available in `GeneralLinear/Weight/Differential.lean:149–158`.

**Add to line 247**

> Write `H₀` for the integral coordinate Hopf algebra, `H_K` for the finite-type specialization, and `e_K : K ⊗[ℤ] H₀ ≅ H_K` for the underlying isomorphism of `kostantToralFiniteTypeBaseChangeIso`. Define `Xᵢ,K` in `Module.Dual K (Bialgebra.CotangentSpace K H_K)` by applying `TauCeti.tangentBaseChangeLieEquiv` to `kostantToralRootVector (B := K) i`, transporting the derivation along the inverse of `e_K`, and applying `Derivation.cotangentLinearEquiv.symm`. Prove that its tangent matrix is the integral root matrix mapped to `K`. For a Cartan generator use `TauCeti.GeneralLinear.tangentMatrix_derivationComp_cocharacter_of_weightTorus` at the unit tangent vector of the corresponding coordinate cocharacter.

> Identify the Lie algebra inside the matrices through `TauCeti.GeneralLinear.tangentLieEquivMatrix`. Apply the adjoint weight-space criterion to the presentation inside `GLₙ/K`, using finiteness and projectivity of the cotangent space over `K`.

The comparison declarations are in `Tangent/Lie/BaseChange.lean:211–226`, `GeneralLinear/Tangent.lean:543–553`, `GeneralLinear/Tangent/BaseChange.lean:78–100`, `ToralClosure/FiniteType.lean:104–135` and `ToralClosure/GeneralLinearBaseChange.lean:176–199`.

**Replace the root-vector references in 250 and 252**

> The root space is generated by `Xᵢ,K` of `full-root-datum-fibre-lie-algebra`. The equivalence `rootSpaceEquiv` sends `1` to `Xᵢ,K`, and `Pinning.rootVector` is `Xᵢ,K`.

The existing `needs:` chain suffices when 247 provides this definition and calculation.

### 4. The Borel proof must transport the reordered basis

**`full-root-datum-fibre-borel-subgroup`, line 250.**

The realization supplies an arbitrary ordered basis indexed by `Fin n`. The hypothesis `hpos` in `Kostant/RootSubgroup/Scheme/ToralClosure/PositiveSubsystem.lean:62–75,178–187` requires the specified ordering itself to put every raised weight at a smaller index.

For example, reversing the standard basis of the standard realization of `GL₂` makes the positive root operator lower triangular in that basis. Reordering changes the matrix presentation defining the subgroup.

The subsystem ideal is also initially an ideal of the coordinate ring of `GLₙ`. The inclusion into the full closure is `ToralClosure/Subsystem/Basic.lean:157–165,315–331`.

**Replacement wording**

> Define `I_B` in the coordinate algebra of `G` by the quotient map from the ambient subsystem ideal. Choose a permutation of `Fin n` ordering the basis by decreasing value of a cocharacter strictly positive on the positive roots, breaking ties arbitrarily. Prove that permutation conjugation identifies the full closure, the subsystem and the torus with their reordered presentations. Apply `PositiveSubsystem` there and transport the consequences back. Establish the description of the Lie algebra of `B_K` over every characteristic-zero field before the maximality argument over an algebraically closed field.

The argument using opposite root vectors and their non-solvable three-dimensional Lie algebra then works. No ordering hypothesis should be added to the realization.

### 5. The commutator references do not supply the stated calculation directly

**`full-root-datum-root-subgroup-commutators`, line 245, clause (1).**

`Kostant.RootSubgroup.Commutator.G2` is not a module on the reviewed `origin/main`. The two modules are `Commutator.G2.Basic` and `Commutator.G2.ShortPair`.

`Kostant/RootCollection/Basic.lean:63–88` and `RootCollection/G2.lean:62–102` give enveloping-algebra calculations. Some of the proposed intermediate identities are private. The case analysis occurs in `Kostant/Chevalley/Straightening.lean:138–190`, and the Lie brackets themselves are in `Algebra/Lie/Chevalley/Basic.lean:433–448`.

The two \(G_2\) results give exchange formulas. In particular `ToralClosure/RootRelations.lean:179–207` has
\[
X(t)Y(u)=Y(u)P(t,u)X(t).
\]
The commutator convention \(XYX^{-1}Y^{-1}\) gives \(P(t,-u)^{-1}\). The order and signs matter.

**Replacement wording**

> Follow the root-string case analysis of `Kostant.Chevalley.Straightening`. Obtain the Lie brackets from `RootPairing.ChevalleyLieAlgebra.root_lie_root_of_root_eq_add` and `root_lie_root_of_notMem_of_add_ne_zero`, with the root-string and structure-constant lemmas used by `Kostant.RootCollection.Basic` and `.G2`. For points in arbitrary universes use `Kostant.RootSubgroup.Commutator.Basic`, `.G2.Basic` and `.G2.ShortPair`. In each case where the available theorem gives `X(t) Y(u) = Y(u) P(t,u) X(t)`, derive `⁅X(t), Y(u)⁆ = P(t,−u)⁻¹`, reversing the factors and negating their parameters.

This retains the integral constants in small characteristics, as required by [ReductiveGroups §9B.1](https://github.com/TauCetiProject/TauCetiRoadmap/blob/2d69cd00049e9dbd431092984202e6573be558b0/TauCetiRoadmap/ReductiveGroups/README.md#L5375-L5396).

### 6. The associated graded construction needs to be specified

**`lie-rinehart-pbw-filtration`, line 174.**

The mathematical assertions are correct. The instruction to use Mathlib's associated graded rings promises an API I could not find at the pin.

`Mathlib/RingTheory/FilteredAlgebra/Basic.lean:48–80` supplies increasing filtrations. Tau Ceti's `RingTheory/FilteredAlgebra/AssociatedGraded/Basic.lean:13–19,70–76` takes a decreasing filtration by two-sided ideals. `Algebra/WordFiltration/AssociatedGraded.lean:14–25,77–84` takes a word filtration over a central coefficient ring.

There is a useful existing construction that the target omits. `Algebra/WordFiltration/Ordered.lean:38–43,133–176` permits generators of weight zero and proves the multiplication and strict-bound lemmas. [#66087](https://github.com/TauCetiProject/TauCeti/pull/66087) supplies `ιAlg_injective` and the comparison with the ordinary enveloping algebra.

The assertion that \(A\) is noncentral also fails for a zero anchor.

**Replacement wording**

> Use `TauCeti.weightedWordSpan` and `weightedWordSpanLT` over `R` for the generators indexed by `A ⊕ L`, of weights zero and one respectively. Prove by the defining relations that this filtration equals the stated span with one left coefficient. Use Mathlib's `IsRingFiltration`. Form the associated graded ring from the successive quotients, with strict part zero in degree zero, using `DirectSum.GRing` and factoring the common construction with the existing word-filtration API where applicable. The image of `A` need not be central in `V(A,L)` but is central in the associated graded ring. Use `ιAlg_injective` for its degree-zero identification.

No projectivity of \(L\) is needed for surjectivity. The polynomial example works over any commutative ℚ-algebra by testing a relation successively on \(1,X,\ldots,X^n\), since the factorials are units.

This agrees with FormalConnectionsOpers F2.2, lines 320–338, including the distinction between surjectivity and Rinehart's projective case. See also [the PBW discussion in §2.4](https://arxiv.org/pdf/1408.2903#page=9).

### 7. Weyl invariance has an unnecessary prerequisite

**`simple-module-weights-weyl-invariance`, line 238.**

Line 215 explicitly constructs the coroot from the reflection furnished by `semisimple-rank-one`, independently of `root-subgroup-coroot`. The proposed `exists_mem_centralizerKerWeylGroup_reflection` in [#66615](https://github.com/TauCetiProject/TauCeti/pull/66615) has exactly the required reflection formula.

On main, `Algebra/AlgebraicGroup/SplitTorus/KernelCentralizer/WeylGroup.lean:75–89` supplies the rational normalizer representative and the inclusion into `BialgHom.weylGroup`. `DiagonalizableGroup/Normalizer/FormalCharacter.lean:53–66` supplies the invariance.

**Replacement wording**

> The reflection defining each coroot in `root-datum-of-split-maximal-torus` belongs to `T.centralizerKerWeylGroup α`. By `T.centralizerKerWeylGroup_le_weylGroup α` it belongs to `BialgHom.weylGroup`. Under the identification of additive and multiplicative characters these reflections generate the action of `W`. Apply `BialgHom.mapDomain_formalCharacter_of_mem_weylGroup`.

> needs: `simple-module-highest-weight`, `borel-subgroups-and-positive-systems`, `root-datum-of-split-maximal-torus`

Retain `root-subgroup-coroot` for line 242, which uses the actual homomorphism from `SL₂`.

## Verdicts

| Line | Target | Verdict | Evidence and scope |
|---:|---|---|---|
| 166 | `tannakian-group-functoriality-points` | **mismatch** | Objection 1. The points formula and uniqueness otherwise follow from the named declarations. |
| 174 | `lie-rinehart-pbw-filtration` | **mismatch** | Objection 6 concerns the construction and the centrality assertion. The proposed theorems hold. |
| 211 | `torus-points-transitive-on-pinnings` | agree | `GroupTheory/Divisible/Extension.lean:108–110` and `Pinning/Rescale.lean:166–180` apply. Divisibility, independence and equality of coordinate maps are correctly retained. Empty simple-root set and the ℚ counterexample work. |
| 222 | `pinning-of-split-maximal-torus-and-borel-subgroup` | agree | [#66141](https://github.com/TauCetiProject/TauCeti/pull/66141) proves the dimension assertion for a reductive group with a split maximal torus, without assuming a pinning. `Borel/FieldExtension.lean:112,180,202` supplies the geometric passage. Torus and trivial group included. |
| 234 | `induced-module-highest-weight-socle` | agree | `Dynamic/BigCell.lean:89–99,261–268`, `Representation/InducedSocle.lean:108,130,184` and [#66381](https://github.com/TauCetiProject/TauCeti/pull/66381) give the required factor order and extension for every positive exponent. Inversion gives the stated convention. |
| 235 | `determinant-line-highest-weight` | agree | `Algebra/Coalgebra/Subcomodule/ExteriorPower.lean:104–117` identifies the line. Only \(N\) needs to be finite in (1). The zeroth exterior power handles \(N=0\). `Dynamic/Tangent/Smooth.lean:90–97` applies in (2). |
| 237 | `highest-weight-root-order` | agree | `RootSystem/Chamber.lean:691–700` and `Dominance.lean:62–73` give the required rational construction and integral order. For the standalone lemma make the finite free cocharacter lattice explicit, as required by `RootSystem/BaseChange/Base.lean:38–46`. The split setting supplies it. |
| 238 | `simple-module-weights-weyl-invariance` | **mismatch** | Objection 7 concerns `needs:`. Both mathematical conclusions hold. |
| 240 | `dominant-weight-multiple-highest-weight` | agree | [#66490](https://github.com/TauCetiProject/TauCeti/pull/66490) supplies (a). `RootSystem/PairingInvariance.lean:108–112` works over ℤ. Multiplicities, central characters and the empty product are handled correctly. |
| 242 | `degree-one-root-actions-on-rational-modules` | agree | `Representation/Differential.lean:56–68`, `Tangent/RootSpace/Differential.lean:47–68` and `DiagonalizableGroup/Differential.lean:48–57` have the stated content. The nonzero-image condition is essential in positive characteristic. |
| 245 | `full-root-datum-root-subgroup-commutators` | **mismatch** | Objections 2 and 5. The primitive-image and torus-faithfulness inputs are present in [#67832](https://github.com/TauCetiProject/TauCeti/pull/67832). |
| 246 | `full-root-datum-fibre-big-cell-dense` | same object, different presentation | Specify exhaustive lists as in objection 2. The stabilizer argument, general-coroot Gauss calculation and characteristic-zero Lie inclusion criterion work. |
| 247 | `full-root-datum-fibre-lie-algebra` | **mismatch** | Objection 3. The dimension comparison is sound. Use `Algebra.lift_trdeg_le_of_injective` if the polynomial variables raise the universe. |
| 248 | `full-root-datum-fibre-reductive` | agree | `HopfIdeal/Normal/Tangent.lean:45,68,89`, `Unipotent/Comodule.lean:172–177` and `Representation/Tangent.lean:89–99` give the requisite ingredients. Transport the matrix description to the algebraic closure using `GeneralLinear/Tangent/BaseChange.lean:78–100`. No dependency on 249 is necessary. |
| 249 | `full-root-datum-fibre-maximal-torus` | agree | `SplitTorus/Maximal.lean:65–76,137–147` and `Algebra/Bialgebra/BaseChange.lean:223–226,272–276` support the stated comparison. The universe warning and the direction of `c.symm` are correct. |
| 250 | `full-root-datum-fibre-borel-subgroup` | **mismatch** | Objections 3 and 4. The maximality argument works in characteristic zero, including the root-free case. |
| 252 | `full-root-datum-fibre-pinning` | **mismatch** | Objection 3. `Pinning/BaseChange.lean:318–332` has exactly the three stated comparison hypotheses. The distinction between the algebraically closed case and extraction after base change is correct. |

### Sources, dependencies and duplication

I found **no complete duplicate** of any of the 17 targets on the reviewed main or among the pull requests inspected. I found no missing external `waits for:` clause. The outstanding prerequisites are tracked through `needs:` and the corresponding in-flight targets.

- [#66514](https://github.com/TauCetiProject/TauCeti/pull/66514) and [#67175](https://github.com/TauCetiProject/TauCeti/pull/67175) overlap on conjugation as rescaling, with exponent \(+1\). Neither proves the transitivity of line 211. Its existing dependency on the conjugation target suffices.
- [#66160](https://github.com/TauCetiProject/TauCeti/pull/66160), #66381 and #66490 provide the dynamic highest-weight, extension and central-character inputs. Lines 234–235 work over arbitrary fields under their smooth connected finite-type hypotheses. Lines 237–242 retain the plan's field rule. The present root-datum chain supplies algebraically closed characteristic-zero inputs. General-field classification remains open.
- [#67817](https://github.com/TauCetiProject/TauCeti/pull/67817) supplies generation, smoothness and geometric connectedness in characteristic zero. [#67933](https://github.com/TauCetiProject/TauCeti/pull/67933) defines `Pinning.RootModel` for a supplied pinning and model. It leaves the construction in 252 open. The existing single-Dynkin-type results also leave the full-lattice construction open.

The source and plan comparisons support the scope of these targets.

| Plan node | Source comparison |
|---|---|
| `FiberFunctoriality.toml:4–8` | MotivesAndAlgebraicCycles §6.3, line 1228, and [DeligneMilne] Corollary 2.9 and Proposition 2.21(b), `tc2022-excerpt.tex:23–31,270–274`. The comparison needs the correction in objection 1. |
| `CoherentDModules.toml:4–8` | FormalConnectionsOpers F2.2, lines 320–338. [DG2] §5.1.17, `Finiteness.tex:4734–4737`, supplies the coherence application. The filtered enveloping algebra is a prerequisite. |
| `PinnedAutomorphisms.toml:4–8`, `DualGroup.toml:19–23`, `PinnedRootData.toml:24–28` | ReductiveGroups §§8.2, 9D.3 and ReductiveGroupsPartII RG2.5.1. [ConradRGS] Corollary 6.1.15 and §7.1, `luminysga3-excerpt.tex:224–257,440`. The field restriction in 222 agrees with the planned division of work and [GLC2] §0.4.1, `Loc.tex:1497–1503`. |
| `HighestWeight.toml:4–8` | ReductiveGroups §§10A–10B, lines 6663–6682 and 6813–6837. [ConradRGS] (1.5.3) and Theorem 1.5.6, `luminysga3-excerpt.tex:43–57`, with the plan's dominant-weight correction. The conventions and socle agree with [Milne, Definition 22.21 and Propositions 22.22, 22.27](https://www.jmilne.org/math/Books/iAG2022.pdf#page=480). [Humphreys §§31.2, 31.4](https://link.springer.com/book/10.1007/978-1-4684-9443-3) supply the semisimple argument. The determinant-line and central-character arguments extend it. |
| `Classification.toml:4–8` | ReductiveGroups §§9B.1, 9D.3 and [ConradRGS] Theorems 6.1.16(2), 6.1.17, `luminysga3-excerpt.tex:258–275`. The characteristic-zero fibre results advance the restricted existence theorem. The integral inverse, positive-characteristic charts and unconditional faithful realization remain separate obligations. |

## What I did not check

- I did not build Lean, elaborate proposed declarations, or verify the future implementations. The review concerns target statements and proof outlines. There are no new Lean declarations in this review requiring a blind reading.
- I read the matching local declaration scan, the cached 3,075 pull requests, newer public titles through GitHub #67973 and Forgejo !19953, and selected relevant diffs. I did not inspect every line of every open pull request or establish that their proposed proofs will merge unchanged.
- I could not read Rinehart's original §3 directly. I checked its bibliographic identification, the roadmap's formulation, secondary accounts of Theorem 3.1, and the argument from the defining relations.
- I did not establish that every implementation will fit the 3,000-line review limit. Lines 174 and 245 have the greatest apparent scope risk.

No files were changed.