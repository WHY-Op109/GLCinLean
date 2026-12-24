/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5, GPT-6, Claude Fable 5.2
-/
module

public import GLCinLean.AlgebraicGeometry.Curves.ProjectiveLine
public import GLCinLean.AlgebraicGeometry.Curves.Theta
public import GLCinLean.AlgebraicGeometry.GroupActions.GradedAttractor
public import GLCinLean.AlgebraicGeometry.GroupActions.GradedInterpolation
public import GLCinLean.AlgebraicGeometry.GroupActions.GradedPolynomial
public import GLCinLean.AlgebraicGeometry.LineBundle.Dual
public import GLCinLean.AlgebraicGeometry.LineBundle.DualPullback
public import GLCinLean.AlgebraicGeometry.LineBundle.RootDual
public import GLCinLean.AlgebraicGeometry.LineBundle.RootTensorProduct
public import GLCinLean.AlgebraicGeometry.LineBundle.RootTensorProductPullback
public import GLCinLean.AlgebraicGeometry.LineBundle.RootTwist
public import GLCinLean.AlgebraicGeometry.LineBundle.RootTwo
public import GLCinLean.AlgebraicGeometry.ProjectiveSpectrum.TwistingSheaf.TensorProduct
public import GLCinLean.CategoryTheory.Abelian.LeftDerived
public import GLCinLean.CategoryTheory.Monoidal.Functor
public import GLCinLean.CategoryTheory.Monoidal.InvertibleObject
public import GLCinLean.CategoryTheory.Monoidal.TensorPow
public import GLCinLean.CategoryTheory.Presentable.Basic
public import GLCinLean.Counterexamples.CompactGeneration
public import GLCinLean.Counterexamples.ConradRGS
public import GLCinLean.Counterexamples.GLys
public import GLCinLean.Counterexamples.OneAffinenessErratum
public import GLCinLean.GeometricLanglands.Examples.FinsetModule
public import GLCinLean.Placeholder
public import GLCinLean.RingTheory.KoszulComplex.MvPolynomial
public import GLCinLean.RingTheory.KoszulComplex.ProjectiveResolution
public import GLCinLean.Statement.Enhanced
public import GLCinLean.Statement.Conjecture

/-!
# The geometric Langlands statement

This file imports the statement of the de Rham geometric Langlands conjecture ([GLC1] Conj. 1.6.7,
with the existence part of [GLC1] Cor. 1.6.5): the theorem
`GLCinLean.Statement.exists_isLanglandsFunctor_and_forall_isLanglandsFunctor_imp_isEquivalence`. The
theorem is about each setting (`GLCinLean.Statement.Setting`) over an algebraically closed field of
characteristic 0: for each setting, a continuous functor with the two properties of
`GLCinLean.Statement.IsLanglandsFunctor` exists, and every such functor is an equivalence.

The objects that `GLCinLean.Statement` declares have the attribute `placeholder`: each is an
`opaque` constant or is built over opaque constants. The declarations construct no setting, so
the theorem has no example here.

## Differences from the sources

### Differences of the statement from [GLC1]

Each item names the kind of the difference and the declaration of `GLCinLean.Statement` whose doc
comment records the difference with its reason.

* Restriction, in the main theorem and in the declarations after `Setting` (the eight opaque
  constants, `IsLanglandsFunctor` and `isLanglandsFunctor_iff`): the ground field k is algebraically
  closed. [GLC1] §0.1.1 takes a field of characteristic 0.
* Reformulation, in the main theorem: no functor 𝕃_G is chosen. The theorem states that a continuous
  functor with the two properties of `IsLanglandsFunctor` exists, and that every such functor is an
  equivalence. The uniqueness in [GLC1] Cor. 1.6.5 is not stated.
* Reformulation, in `IsLanglandsFunctor`: the second property is the existence of an equivalence
  Maps(V ⋆ Poinc, M) ≃ Maps(Loc(V), Ψ(F(M))) of mapping spaces, natural in V and M together. It
  takes the place of the equivalence Ψ_{Nilp,{0}} ∘ F ≃ 𝕃_{G,coarse} of continuous functors in
  [GLC1] Cor. 1.6.5. The property of [GLC1] gives it. In the other direction it gives this
  equivalence for the underlying functors of ∞-categories, with no compatibility with the module
  structures over Vect_k. A continuous functor with the two properties of `IsLanglandsFunctor` is an
  equivalence exactly when 𝕃_G is.
* Reformulation, in `RepRan`, `Loc` and `heckeActionRight`: the statement keeps the DG category
  Rep(Ǧ)\_Ran, the continuous functor Loc_Ǧ^spec and, for each object M, the continuous functor
  V ↦ V ⋆ M. [GLC1] §§1.2.1–1.2.2 has a monoidal category, a symmetric monoidal functor and an
  action.
* Correction, in `Loc`: the source of the spectral localization functor is Rep(Ǧ)\_Ran. The display
  of [GLC1] §1.2.2 writes Rep(Ǧ).
* Reading, in `vacuumPoincare`: the T-bundle ρ(ω_X) is the one of [GLC2] §1.2.4, induced from
  ω_X^{1/2} by the cocharacter 2ρ : 𝔾ₘ → T, the sum of the positive coroots of G. [GLC1] writes
  ρ(ω_X) from Cor. 1.3.4 on and does not define it.
* Reading, in `Setting`: the curve is connected. [GLC1] §0.1.1 does not say so.
* Reading, in `Setting`: the group G has a pinning. The pinning contains a maximal torus inside its
  Borel subgroup and an isomorphism of this torus with a split torus 𝔾ₘ^r. [GLC1] names no pinning,
  no such torus and no such isomorphism.
* Reading, in `Setting` and `RootDatumDuality`: the group Ǧ is any connected reductive group with a
  chosen duality datum for G and Ǧ, which is an isomorphism from the dual of the based root datum of
  G to the based root datum of Ǧ and not an isomorphism of groups. Over the algebraically closed
  field of the statement, these are the Langlands dual groups of G. [GLC1] §0.1.1 speaks of the
  Langlands dual group of G and names no duality datum.
* Reformulation, in `Setting`: the groups G and Ǧ are given by their coordinate Hopf algebras
  (`TauCeti.ReductiveCommHopfAlgCat`).

### Differences in the definitions that the statement uses

* Reformulation, in `QCohLS` and `IndCohNilp`: the derived stack LS_Ǧ of de Rham Ǧ-local systems
  ([GLC1] §0.1.1) is a functor on the animated commutative k-algebras, whose spectra are the derived
  affine schemes over k. [AGKRRV] §0.9.6 uses the connective commutative algebra objects of Vect_e,
  for its field of coefficients e, which is k for D-modules ([AGKRRV] §0.9.1), and [Crystals] §0.6.4
  uses the connective commutative DG algebras. Over the ground field, which has characteristic 0,
  these models are equivalent by [LurieHA] Theorem 7.1.2.13, Propositions 7.1.4.11 and 7.1.4.20 and
  Warning 7.1.4.21. Animation gives the category of the affine schemes without the derived tensor
  product and without module categories.

### Errors and gaps found in the sources

Each entry names the paper, its number and the kind of the problem (a false claim, a missing proof
or a misprint), and says what the paper claims; "References" below gives each paper's persistent
identifier. Below it: the problem, for a false claim a counterexample and the Lean theorem that
proves it (or its plan node until it is written), and the repair: what this project uses
instead.

* [RaskinCPSI] §6.10, a missing proof: the factorization functors of the category C_{X^I} are
  equivalences over the disjoint locus.
  - Problem: the proof is one sentence ("a cofinality argument"). It interchanges a tensor product
    of categories with two limits. This interchange holds for a compactly generated rigid category C
    (Lemma 6.18.1); for another category the source has no proof.
* [RaskinCPSI] Corollary 6.18.2, a missing proof: C_{X^I} is self-dual as a module category over the
  D-modules on X^I.
  - Problem: there is no proof. Dualizability follows from Lemma 6.18.1; the pairing and its
    perfectness do not.
* [RaskinCPSI] §6.33 with Remark 6.33.2, a missing proof: the chiral Hecke algebra of
  [GaitsgoryDeJong] Appendix B defines objects of the categories Rep(Ǧ)_{X^I} ⊗ Sph_{G,X^I}, the
  tensor products over the D-modules on X^I, and this construction uses only data of abelian
  categories.
  - Problem: [GaitsgoryDeJong] Appendix B gives perverse sheaves on the Grassmannians over the
    powers and the symmetric powers of the curve, with actions of products of copies of the dual
    group over the loci where the points are disjoint (§7.9). The target here is a tensor product
    of DG categories. The source does not say how these data give an object of it, with the
    coherences that such an object needs.
  - Repair: planned in `GLCinLean.Satake.chiralHeckeAlgebra`
    (`plans/GLCinLean/GeometricLanglands/Satake/ChiralHecke.toml`). By Lemmas 6.18.1 and 6.23.2
    the target is a limit of categories whose transition functors are t-exact, and an object of the
    heart of such a limit is given by objects and isomorphisms of abelian categories with a cocycle
    condition.
* [RaskinCPSII] Lemma 9.8.1 and Appendix A.5, Step 2, a missing proof: Lemma 9.8.1 for a general
  curve reduces to the case of the affine line.
  - Problem: the reduction is one sentence, which invokes étale descent for sheaves of categories.
    The source does not carry out this descent for the categories over the powers of the curve.
* [IndCoh] Theorem 5.6.3, a missing proof: the functor IndCoh on the correspondences of DG schemes
  almost of finite type has a natural right-lax symmetric monoidal structure.
  - Problem: it is stated without proof. The symmetric monoidal structure of the !-tensor product
    rests on it.
* [DG2] §§5.2.1–5.2.3, a missing proof: the paper takes as known the de Rham direct image of
  D-modules along a quasi-compact map of DG schemes locally almost of finite type, and the functor
  of ∞-categories on the correspondences of schemes that holds the direct images, the !-pullbacks
  and their base change together.
  - Problem: the direct image is quoted from the classical theory; the introduction of §5 calls this
    material well known at the level of triangulated categories. The functor on correspondences is
    used without a construction: §5.2.3 states that the literature had no reference for it when the
    paper was written. [Crystals] constructs the pullback of crystals and leaves the direct image
    along a general map to a later work (Introduction, §0.3).
* [OneAffineness] Theorem 2.6.3, Step 2 of its proof (§12.1.2), a missing proof: Z_dR is 1-affine
  for every scheme Z of finite type.
  - Problem: the proof leaves the gluing step over a finite affine open cover to the reader.
* [OneAffineness] Lemma 9.3.4, in its proof (§9.4.3), a missing proof: let p be the map to the point
  from Y = pt ×_{𝔸^∞} pt, H = p_* ∘ p^* the monad of §9.4.1 on the complexes of vector spaces, and k
  the H-module with the trivial action. The complex that underlies the coproduct of the H-modules
  k[−2i], for i ≥ 0, formed in the category of the H-modules, is ⊕_i k[−2i].
  - Problem: the paper says "it is easy to see" and gives no proof. The forgetful functor from the
    H-modules does not commute with direct sums, as §9.4.3 itself says, so the claim needs a proof.
  - Repair: the claim holds. Let V be the union of the 𝔸^n and C the exterior coalgebra on V in
    degree 1; then H(M) = Hom(C, M). Let F_J be the quotient of the Koszul complex C ⊗ Sym V, with
    Sym^j V in degree 2j, by the part with j > J. For a complex M there are objects E_J(M) of
    QCoh(Y), finite extensions of the p^* Hom(Sym^j V, M)[2j] with j ≤ J, whose images T_J(M) under
    (p_*)^enh are H-modules whose underlying complex is Hom(F_J, M). The fibre of the map from
    T_J(M) to M with the trivial action is an H-module whose underlying complex is Hom(F_J/k, M),
    and F_{J+1}/k → F_J/k is zero on cohomology. So M with the trivial action is the colimit of the
    T_J(M), by the bar construction of an H-module. For M = ⊕_i k[−2i], Hom(Sym^j V, M) is the sum
    of the Hom(Sym^j V, k[−2i]), because these lie in different degrees; so T_J(M) is the coproduct
    of the T_J(k[−2i]). The plan node
    `GLCinLean.Counterexamples.affineSpaceInfinity_fibreMonad_trivialModule_sum_isCoproduct`
    (`plans/GLCinLean/Counterexamples/OneAffinenessErratum.toml`) gives the proof of the claim. This
    project does not use the claim: the planned proof of
    `GLCinLean.Examples.not_isOneAffine_affineSpaceInfinity`
    (`plans/GLCinLean/GeometricLanglands/Examples/OneAffine.toml`), the case over ℂ of Theorem
    2.4.5, uses instead an object of QCoh(Y) that is not zero and has zero global sections.
* [OneAffinenessErratum] §1.2, a false claim: it says that a claim of [OneAffineness] §9.4.3, the
  one called "easy to see" there, is not true.
  - Problem: we understand this to mean the assertion of the entry above, about the underlying
    complex of the coproduct of the H-modules k[−2i] with the trivial action; it is the one
    assertion of §9.4.3 with these words. For the monad of [OneAffineness] §9.4.1 this assertion
    holds.
  - Counterexample: k = ℂ. The H-module with the trivial action on ⊕_i ℂ[−2i], with the maps that
    the inclusions of the summands induce, is a coproduct of the H-modules ℂ[−2i] with the trivial
    action. The entry above gives the proof.
  - Lean counterexample: planned as
    `GLCinLean.Counterexamples.affineSpaceInfinity_fibreMonad_trivialModule_sum_isCoproduct`
    (`plans/GLCinLean/Counterexamples/OneAffinenessErratum.toml`).
  - Repair: the claim of [OneAffineness] §9.4.3 stands, for every field k of characteristic 0.
* [OneAffinenessErratum] Theorem 2, Step 2 of its proof (§1.7), a false claim: for the polynomial
  ring A = k[t_1, t_2, …], its ideal 𝔪 = (t_1, t_2, …) and the ideals
  I_n = (t_1², …, t_n², t_{n+1}, t_{n+2}, …), the map A/I_n → A/I_{n+1} that sends 1 to t_{n+1}
  induces the zero map on the derived tensor products with A/𝔪 over A.
  - Problem: the reason given is that t_{n+1} acts by zero on A/𝔪. But the map A/I_n → A/I_{n+1} is
    not the composite of an A-linear map with the multiplication by t_{n+1} on one of the two
    modules. For an ideal I inside 𝔪, Tor_1 of A/I and A/𝔪 is I/𝔪I, and the induced map
    I_n/𝔪I_n → I_{n+1}/𝔪I_{n+1} is the multiplication by t_{n+1}. It sends the class of t_{n+1} to
    the class of t_{n+1}², which is not zero. Theorem 2 itself holds: the colimit of these maps on
    Tor is zero, although each of these maps, which send 1 to t_{n+1}, is nonzero on Tor_1.
  - Counterexample: k = ℂ and n = 1. The class of t_2 in I_1/𝔪I_1 goes to the class of t_2² in
    I_2/𝔪I_2, and t_2² is not in 𝔪I_2, which is the ideal generated by the monomials t_j t_1²,
    t_j t_2² and t_j t_i with i ≥ 3.
  - Lean counterexample:
    `GLCinLean.Counterexamples.mvPolynomial_tor_one_map_quotient_mul_X_ne_zero`.
  - Repair: the Koszul complex on the variables of the colimit W of the A/I_n is exact in every
    degree; its homology is the Tor of W and A/𝔪. It has a basis indexed by the pairs of finite sets
    of indices. For each i, the inclusion of the subcomplex spanned by the basis elements that do
    not involve i is null-homotopic over k; the homotopy is not A-linear. Every cycle lies in one of
    these subcomplexes. For k = ℂ, and for W given by its basis of the finite sets of indices, the
    exactness is `GLCinLean.Examples.exactAt_koszulComplex_tensor_finsetModule`, and
    `GLCinLean.Counterexamples.isZero_Tor_finsetModule_quotient` says that every Tor_j(W, A/𝔪) is
    zero. That this W is the colimit of the A/I_n is not proved in Lean. [OneAffinenessErratum] §1.8
    gives a deduction of [OneAffineness] Theorem 2.4.5 from its Theorem 1 by passage to
    𝔾ₘ-equivariant categories and a change of grading; its Theorem 1 follows from its Theorem 2.
* [OneAffineness] §D.1.3, with the footnote of §0.4.4, a false claim: a compactly generated monoidal
  DG category is rigid exactly when every compact object of it has a left and a right monoidal
  dual.
  - Problem: rigidity (§D.1.1) asks that the right adjoint of the unit functor is continuous, which
    says that the unit is compact. The duals of the compact objects do not give this. The direction
    from rigidity to the duals holds.
  - Counterexample: the product of countably many copies of the category of complexes of ℂ-vector
    spaces, with the tensor product at each index. It is compactly generated. Its compact objects
    have finitely many nonzero components, which are perfect, so they have duals. Its unit is not
    compact.
  - Lean counterexample: planned as
    `GLCinLean.Counterexamples.vectPowNat_compact_hasDual_and_not_isRigid`
    (`plans/GLCinLean/Counterexamples/OneAffineness.toml`).
  - Repair: the unit is compact and every compact object has both a left and a right monoidal dual.
    [GRStudyI] Chapter 1, Lemma 9.1.5 states the criterion in this form, for a compactly generated
    category, with one more condition: the tensor product of two compact objects is compact. That
    condition follows from the duals: for compact objects a and b, the functor a ⊗ − has a right
    adjoint that preserves colimits, the tensor product with a dual of a, so a ⊗ b is compact. For a
    symmetric monoidal category the two duals are one dual, and [RaskinCPSI] §6.15 states rigidity
    in this form. This is the criterion of `GLCinLean.Infinity.rigidMonoidalCategory`, planned in
    `plans/Roadmap/EnhancedDerivedSheaves/Rigid.toml`.
* [OneAffineness] Proposition D.5.4, a misprint: the second sentence prints "the DG category
  underlying the O-module dual of O is canonically equivalent to (C^l)^∨".
  - Problem: the proof constructs the dual of the module category C^l, as a right O-module
    structure on (C^l)^∨.
  - Repair: read "the O-module dual of C^l", as (3) of
    `GLCinLean.Infinity.dualizableModule_iff_of_rigid` has it, planned in
    `plans/Roadmap/RefinedTraceMethods/RelativeDual.toml`.
* [CompactGeneration] §§1.1.7 and 1.2.2, a false claim: a family of objects generates the category,
  as a full stable subcategory closed under small colimits, exactly when degree-zero Hom from the
  family detects zero.
  - Problem: the degree-zero Hom from the family need not detect a nonzero shift of a member. For a
    family of compact objects, the detection criterion agrees with stable generation when it tests
    every integer shift of every member.
  - Counterexample: in the derived category of a field k, the smallest full stable subcategory
    closed under small colimits and containing k is the whole category, although Hom(k, k[1]) = 0
    and k[1] is nonzero.
  - Lean counterexample:
    `GLCinLean.Counterexamples.derivedCategory_not_isZero_shift_and_hom_single_eq_zero`, for the
    step that fails, in the derived category of ℂ-vector spaces; planned as
    `GLCinLean.Counterexamples.derivedVect_unit_generates_and_not_homZero_detects_zero`, for the
    full claim (`plans/GLCinLean/Counterexamples/CompactGeneration.toml`).
  - Repair: the detection criterion tests every integer shift of every member. This is form (a) of
    `GLCinLean.Infinity.compactGeneration`, planned in
    `plans/Roadmap/EnhancedDerivedSheaves/CompactGeneration.toml`. For the family {ℂ} in the
    derived category of ℂ-vector spaces it is
    `GLCinLean.Counterexamples.derivedCategory_isZero_of_forall_shift_single_hom_eq_zero`.
* [MV] §11, the end of the proof of Proposition 11.1, a missing proof: the anti-involution
  A ↦ 𝔻(i^*A) (Verdier duality after pullback along the inversion of the loop group), on the objects
  of the spherical category whose total cohomology is a projective module over the coefficient
  ring, makes the category of the representations of the group scheme of Proposition 11.1 on
  finitely generated projective modules a rigid tensor category.
  - Problem: there is no proof: no evaluation map, no coevaluation map and no triangle identity.
    Over a field, every object of the spherical category has projective total cohomology. For a
    field of characteristic 0, [MV] §7 obtains rigidity from [DeligneMilne] Proposition 1.20
    instead.
  - Repair: the evaluation map, the coevaluation map and the triangle identities are constructed
    directly, without [DeligneMilne] Proposition 1.20.
* [DeligneMilne] Theorem 2.11, proof on page 21, has a misprint in the source of β. It gives
  β as a natural isomorphism from γ ∘ ι to the identity of Vec_k.
  - **Problem.** The inclusion ι of the skeleton into Vec_k and the functor γ from Vec_k to the
    skeleton make γ ∘ ι an endofunctor of the skeleton. The components β_V have target V for
    every finite-dimensional vector space V.
  - **Repair.** Read β as ι ∘ γ ≅ id on Vec_k.
* [DeligneMilne] Theorem 2.11, proof after Proposition 2.16 on page 24, has a misprint in the
  description of tensor endomorphisms. The text takes λ in Hom_k(B_X, R).
  - **Problem.** A single stage B_X of the coalgebra of Proposition 2.14 need not carry the
    multiplication of B. The preceding display identifies an endomorphism with a compatible
    family of linear maps on all the stages.
  - **Repair.** Take λ in Hom_k(B, R). The tensor endomorphisms correspond to the k-algebra
    maps B → R, as in the next display. Rigidity makes them automorphisms, as required by
    `CategoryTheory.Functor.reconstructionPointsFunctorIso`.
* [DeligneMilne] Proposition 2.21(b), proof on page 26, has a misprint in the restriction map.
  For X′ in Rep_k(G′), the source is printed as End(ω|⟨ω^f(X)⟩).
  - **Problem.** X is unbound. The functor ω^f sends the subquotients of finite direct sums of
    X′ into the subquotients of finite direct sums of ω^f(X′).
  - **Repair.** Read End(ω|⟨ω^f(X′)⟩) → End(ω′|⟨X′⟩), for the criterion used in
    `GLCinLean.Tannaka.reconstructionMap`.
* [GLys] §§2.1.3–2.1.4, a misprint: the disjoint locus of a power of the Ran space is "the open
  substack corresponding to the following condition", and the condition printed for an S-point is
  that the maps S → X of different factors "have non-intersecting images".
  - Problem: for a general S this condition does not define an open substack, because it is not
    local on S. Let a and b be distinct k-points of X, and S = Spec (k × k). The S-points (a, b)
    and (b, a) of X have the same image, but their restrictions to each component of S have
    disjoint images.
  - Repair: the condition that the graphs in S × X do not meet, as [GLC2] §B.1.5 has it. For
    S = Spec k the two conditions agree. Planned in (1) and (3) of
    `GLCinLean.LoopGroups.RanLoopGroup` (`plans/GLCinLean/AlgebraicGeometry/LoopGroups/Ran.toml`).
* [GLys] §7.1.3, a false claim: the prestacks 𝔏⁺(Z) and 𝔏(Z) of arcs and loops over the Ran space
  are factorization prestacks for every prestack Z.
  - Problem: the disc of the union of two disjoint points is the disjoint union of the two discs,
    and the same holds for the punctured discs. This does not imply that restriction gives a product
    decomposition of the values of an arbitrary prestack. It is sufficient to assume that Z sends
    the disjoint union of two affine schemes to the product of its values.
  - Counterexample: the constant functor with value a set of two elements.
  - Lean counterexample: `GLCinLean.Counterexamples.isEmpty_equiv_obj_prod_const`, for the step
    that fails; planned as `GLCinLean.Counterexamples.not_nonempty_iso_pullback_union_prod_const`,
    for the full claim (`plans/GLCinLean/Counterexamples/GLys.toml`).
  - Repair: the condition that [GLC2] §§B.3.2 and B.4.1 state; planned as (3) of
    `GLCinLean.LoopGroups.RanLoopGroup` (`plans/GLCinLean/AlgebraicGeometry/LoopGroups/Ran.toml`).
* [GLC2] Remark 1.1.4 with its footnote, a missing proof: the square root of the determinant line
  bundle on the affine Grassmannian over the Ran space that a square root of ω_X gives is a
  ℤ/2-graded factorization line bundle, with the grading ⟨λ, 2ρ̌⟩ mod 2 on the component of λ.
  [GLys] Remark 5.2.3 states the same.
  - Problem: both remarks refer to [BDHitchin] §4 and give no proof. For a semisimple group and the
    complex numbers, [BDHitchin] §§4.2.1, 4.2.10, 4.3.1 and 4.4.1 give the graded line bundle on
    Bun_G with an isomorphism (209) of its square with the normalized determinant; its pullback is
    the square root on the Grassmannian over every power of the curve. For a finite set of fixed
    points, §§4.3.2, 4.3.6, 4.4.7 and 4.6.10–4.6.12 give its equivariance for the arcs, its
    multiplicative structure and the sign rule for two different points, and §4.3.15 with formula
    (202) gives its fibre by a module over a Clifford algebra. The remainder has no proof in these
    sections: the comparison of the square with the determinant line bundle as an equivariant and as
    a multiplicative line bundle, also at a fixed point; the equivariance, the multiplicative
    structure and the factorization isomorphisms with their associativity as the points move; and a
    connected reductive group over a general algebraically closed field of characteristic 0.
  - Repair: this project constructs the square root with these structures; planned in
    `GLCinLean.Satake.criticalDeterminantGerbe`
    (`plans/GLCinLean/GeometricLanglands/Satake/Twisting.toml`).
* [GLC1] §1.2.2, a misprint: the display (1.2) prints the spectral localization functor as
  Loc_Ǧ^spec : Rep(Ǧ) → QCoh(LS_Ǧ).
  - Problem: the next paragraph says that its source Rep(Ǧ)_Ran is compactly generated, Theorem
    1.2.4 lets the action of Rep(Ǧ)_Ran factor through it, and the cited [GaitsgoryOutline] §4.3.3
    defines it on QCoh((pt/Ǧ)_Ran) = Rep(Ǧ)_Ran.
  - Repair: Loc_Ǧ^spec : Rep(Ǧ)_Ran → QCoh(LS_Ǧ), as `GLCinLean.Statement.Loc` has it.
* [GLC1] §§1.4.5–1.4.6, misprints in the subscripts of the coarse functor. After defining
  𝕃_{G,coarse} as the right adjoint on all of D-mod₁/₂(Bun_G), §1.4.5 writes 𝕃_{G,temp} in
  the assertions of continuity and linearity. The first condition of §1.4.6 writes 𝕃_G.
  - Problem — §5.1.4 gives 𝕃_{G,temp} the tempered subcategory as its source. Proposition 5.2.4
    uses 𝕃_{G,temp} ∘ uᴿ ≃ 𝕃_{G,coarse}. Corollary 1.6.5 gives 𝕃_G the target IndCoh_Nilp(LS_Ǧ),
    whereas §1.4.6 characterizes the functor to QCoh(LS_Ǧ).
  - Repair — Read 𝕃_{G,coarse} in all three places. Proposition 1.7.2 uses this linear structure
    on 𝕃_{G,coarse}.
* [GLC1] §5.1.4, a misprint in the target of 𝕃_{G,temp}. The factorization of 𝕃_{G,coarse}
  through the tempered subcategory and the next display both give QCoh(LS_G) as the target.
  - Problem — The coarse functor takes values in QCoh(LS_Ǧ) by §1.4.5. The commutative diagram
    in §5.1.4 and Proposition 5.2.4 use the same target for the tempered functor.
  - Repair — Read QCoh(LS_Ǧ) in both displays.
* [GRQCoh] §1.1.3, a misprint: for a map f : Y′ → Y of prestacks, the last display of the section
  (page 4 of the PDF) prints "f^* : QCoh(Y′) → QCoh(Y)".
  - Problem: the definition before it, a functor on the opposite of the prestacks, and the formula
    of §1.1.4 give f^* : QCoh(Y) → QCoh(Y′), as [IndCoh] §0.6.7 has it.
  - Repair: f^* : QCoh(Y) → QCoh(Y′).
* [GRQCoh] Proposition 3.4.2, a misprint: condition (iii) prints "the category Y is rigid as a
  stable monoidal category".
  - Problem: Y is the prestack. The proof shows that the monoidal category QCoh(Y) is rigid, and
    §3.5.1 uses the proposition in this form.
  - Repair: read "the category QCoh(Y)", as `GLCinLean.Sheaves.qcoh_rigid_of_passable` has it,
    planned in `plans/GLCinLean/AlgebraicGeometry/Sheaves/PassableRigid.toml`.
* [ConradRGS] Theorem 1.5.6, a misprint: for a connected reductive group G over an algebraically
  closed field, with a maximal torus T and a Borel subgroup B ⊃ T, the last sentence of the theorem
  (printed page 43) is "For each λ ∈ X(T) there exists a unique irreducible representation V_λ of G
  with highest weight λ."
  - Problem: the first sentence of the theorem places the highest weight λ_V of an irreducible
    representation V in Ω_V ∩ C. Here Ω_V is the set of the weights of V, and C is the closed Weyl
    chamber of (1.5.3), printed above the theorem: the λ in X(T) with ⟨λ, a^∨⟩ ≥ 0 for every a in
    the base Δ. So a λ outside C is the highest weight of no irreducible representation, and the
    sentence must read "For each λ ∈ C". The two theorems after it restrict λ in this way: Theorem
    1.5.7 begins "For each dominant integral λ", and Theorem 1.5.8 takes "each λ in the Weyl
    chamber of X(T) corresponding to B (see (1.5.3))". Example 1.5.10 (printed page 45) is the
    case of SL_2 in characteristic 0, with the upper triangular Borel subgroup and X(T) = Z: it has
    "Φ(B, T) = {2}", "The Weyl chamber C is Z_{⩾0}" and "The irreducible representation of G with
    highest weight n ⩾ 0 is the symmetric power V_n = Sym^n(k^2)".
  - Counterexample: G = SL_2 over ℂ with the diagonal torus and the upper triangular matrices, and
    λ the character diag(t, t⁻¹) ↦ t⁻¹, which is not in C. The matrix with rows (0, −1) and (1, 0)
    normalizes T and carries the weight space of μ onto that of −μ. So a representation with the
    weight λ has the weight −λ, which is not λ minus a multiple n ≥ 0 of the simple root −2λ.
  - Lean counterexample:
    `GLCinLean.Counterexamples.specialLinear_two_not_exists_highestWeight_neg_one`.
  - Repair: existence for the characters λ in C, the dominant ones, and uniqueness up to
    isomorphism; planned as (5) and (3) of `GLCinLean.Groups.simpleModule_highestWeight`
    (`plans/Roadmap/ReductiveGroups/HighestWeight.toml`).
* [BradenDG] §§0.6.1 and 1.8.1, a misprint: the affine line 𝔸¹₋, whose 𝔾ₘ-equivariant maps to Z are
  the points of the repeller Z⁻, is printed as ℙ¹ − {∞}. Version 4, the newest on arXiv, has it.
  - Problem: §1.8.1 gives the isomorphism 𝔸¹ ≅ 𝔸¹₋, t ↦ t⁻¹. It takes 𝔸¹ = ℙ¹ − {∞} onto ℙ¹ − {0}.
    With ℙ¹ − {∞} itself the repeller would be the attractor.
  - Repair: 𝔸¹₋ = ℙ¹ − {0}, whose functions over R are the polynomials in T⁻¹, as
    `GLCinLean.Actions.repellerPointsEquiv` has it.

## Not formalized

* [HottaTakeuchiTanisaki] Theorem 4.6.3, Corollary 4.6.5 and Theorem 4.6.6: for a holonomic
  D-module on a complex manifold, regular or not, the de Rham complex is constructible, its
  formation commutes with duality, and it is a perverse sheaf. Theorem 4.7.7 and formula (7.1.1)
  give the first two statements for the bounded complexes of algebraic D-modules with holonomic
  cohomology on a smooth complex algebraic variety, where the de Rham complex is that of the
  analytification. These statements belong to the analytic comparison, between D-modules and
  the constructible complexes on a complex manifold or on the complex points of a variety. They
  are not formalized for the holonomic modules that are not regular, nor for the bounded
  complexes with holonomic cohomology that is not regular: nothing here uses the de Rham complex
  of such a module or complex.

## References

* [RaskinCPSI] S. Raskin, *Chiral principal series categories I: finite dimensional
  calculations*, author's version of 5 September 2018, https://samraskin.net/cpsi.pdf.
* [RaskinCPSII] S. Raskin, *Chiral principal series categories II: the factorizable Whittaker
  category*, author's version of 5 September 2018, https://www.samraskin.net/cpsii.pdf.
* [IndCoh] D. Gaitsgory, *Ind-coherent sheaves*, `arXiv:1105.4857v7`.
* [DG2] V. Drinfeld and D. Gaitsgory, *On some finiteness questions for algebraic stacks*,
  `arXiv:1108.5351v3`.
* [Crystals] D. Gaitsgory and N. Rozenblyum, *Crystals and D-modules*, `arXiv:1111.2087v4`.
* [OneAffineness] D. Gaitsgory, *Sheaves of categories and the notion of 1-affineness*,
  `arXiv:1306.4304v4`.
* [OneAffinenessErratum] D. Gaitsgory and S. Raskin, *Acyclic complexes and 1-affineness*,
  `arXiv:1512.03809v1`.
* [GRStudyI] D. Gaitsgory and N. Rozenblyum, *A Study in Derived Algebraic Geometry, Volume I:
  Correspondences and Duality*, Mathematical Surveys and Monographs 221, `doi:10.1090/surv/221.1`;
  the numbering is that of the authors' version,
  https://people.mpim-bonn.mpg.de/gaitsgde/Book/Vol1.pdf, retrieved on 23 December 2026.
* [CompactGeneration] V. Drinfeld and D. Gaitsgory, *Compact generation of the category of
  D-modules on the stack of G-bundles on a curve*, `arXiv:1112.2402v8`.
* [MV] I. Mirković and K. Vilonen, *Geometric Langlands duality and representations of algebraic
  groups over commutative rings*, `arXiv:math/0401222v5`.
* [DeligneMilne] P. Deligne and J. S. Milne, *Tannakian categories*, Lecture Notes in Mathematics
  900, `doi:10.1007/978-3-540-38955-2_4`; the numbering is also that of the authors' corrected
  version of 11 February 2022, https://www.jmilne.org/math/xnotes/tc2022.pdf.
* [GLys] D. Gaitsgory and S. Lysenko, *Parameters and duality for the metaplectic geometric
  Langlands theory*, `arXiv:1608.00284v7`.
* [GLC2] D. Arinkin, D. Beraldo, J. Campbell, L. Chen, J. Faergeman, D. Gaitsgory, K. Lin,
  S. Raskin and N. Rozenblyum, *Proof of the geometric Langlands conjecture II: Kac-Moody
  localization and the FLE*, `arXiv:2405.03648v3`.
* [GLC1] D. Gaitsgory and S. Raskin, *Proof of the geometric Langlands conjecture I: construction
  of the functor*, `arXiv:2405.03599v3`.
* [GaitsgoryDeJong] D. Gaitsgory, *On de Jong's conjecture*, `arXiv:math/0402184v4`.
* [BDHitchin] A. Beilinson and V. Drinfeld, *Quantization of Hitchin's integrable system and Hecke
  eigensheaves*, authors' preprint,
  https://www.math.uchicago.edu/~drinfeld/langlands/QuantizationHitchin.pdf, retrieved on
  9 November 2026.
* [GaitsgoryOutline] D. Gaitsgory, *Outline of the proof of the geometric Langlands conjecture
  for GL(2)*, `arXiv:1302.2506v3`.
* [GRQCoh] D. Gaitsgory and N. Rozenblyum, *A Study in Derived Algebraic Geometry, Chapter I.3:
  Quasi-coherent sheaves on prestacks*, author's chapter of 8 January 2016,
  https://people.mpim-bonn.mpg.de/gaitsgde/GL/QCohBook.pdf.
* [AGKRRV] D. Arinkin, D. Gaitsgory, D. Kazhdan, S. Raskin, N. Rozenblyum and Y. Varshavsky,
  *The stack of local systems with restricted variation and geometric Langlands theory with
  nilpotent singular support*, `arXiv:2010.01906v2`.
* [BradenDG] V. Drinfeld and D. Gaitsgory, *On a theorem of Braden*, `arXiv:1308.3786v4`.
* [ConradRGS] B. Conrad, *Reductive group schemes*, author's version,
  https://math.stanford.edu/~conrad/papers/luminysga3.pdf, retrieved on 9 November 2026.
* [LurieHA] J. Lurie, *Higher Algebra*, author's version of 18 September 2017,
  https://www.math.ias.edu/~lurie/papers/HA.pdf.
* [HottaTakeuchiTanisaki] R. Hotta, K. Takeuchi and T. Tanisaki, *D-Modules, Perverse Sheaves,
  and Representation Theory*, Progress in Mathematics 236, `doi:10.1007/978-0-8176-4523-6`.
-/
