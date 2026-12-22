/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5, GPT-6, Claude Fable 5.2
-/
module

public import GLCinLean.Statement.Enhanced
public import Mathlib.AlgebraicGeometry.Morphisms.Smooth
public import Mathlib.AlgebraicGeometry.Morphisms.Proper
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import TauCeti.Algebra.AlgebraicGroup.Pinning.Basic
public import TauCeti.AlgebraicGeometry.LineBundle.TensorProduct
public import TauCeti.AlgebraicGeometry.Modules.Differentials.Basic

/-!
# The de Rham geometric Langlands statement

Let k be a field of characteristic 0, X a smooth and complete curve over k, G a connected reductive
group over k, and Ǧ its Langlands dual group ([GLC1] §0.1.1). [GLC1] Cor. 1.6.5 states that there is
a continuous functor 𝕃_G : Dmod_½(Bun_G) → IndCoh_Nilp(LS_Ǧ) with two properties, and that the two
properties determine it. [GLC1] Conj. 1.6.7 states that 𝕃_G is an equivalence. The statement of this
file is for an algebraically closed field k and a connected curve X. The first is a restriction of
[GLC1]: the section "The ground field" below gives the reason. The second is a reading of [GLC1]:
the doc comment of `Setting` records it.

This file states that a continuous functor with the two properties of `IsLanglandsFunctor` exists,
and that every such functor is an equivalence. The first property of `IsLanglandsFunctor` is the
first property of [GLC1] Cor. 1.6.5. The second property of `IsLanglandsFunctor` is stated with
mapping spaces and with the Hecke action of Rep(Ǧ)\_Ran ([GLC1] §1.2.1), and not with the functor
𝕃_{G,coarse} of [GLC1] §1.4.5 as the second property of [GLC1] Cor. 1.6.5 is. The doc comment of
`IsLanglandsFunctor` compares the two.

## Main definitions

* `Setting k`: the curve X, the group G with a pinning, a square root ω_X^{1/2} of the canonical
  line bundle of X, and the group Ǧ with a duality datum for G and Ǧ (`RootDatumDuality`).
* `DmodHalf S`, `IndCohNilp S`, `QCohLS S` and `RepRan S`: the DG categories Dmod_½(Bun_G),
  IndCoh_Nilp(LS_Ǧ), QCoh(LS_Ǧ) and Rep(Ǧ)\_Ran.
* `Psi S`, `Loc S` and `heckeActionRight S M`: the continuous functors Ψ_{Nilp,{0}}, Loc_Ǧ^spec and
  V ↦ V ⋆ M.
* `vacuumPoincare S`: the vacuum Poincaré object Poinc_{G,!}^{Vac,glob}.
* `IsLanglandsFunctor S F`: the two properties of this file, for a continuous functor F.

## Main statements

* `exists_isLanglandsFunctor_and_forall_isLanglandsFunctor_imp_isEquivalence`: the de Rham
  geometric Langlands conjecture.

## Implementation notes

The constant `RootDatumDuality`, the structure `Setting`, the eight constants after `Setting` and
the definition `IsLanglandsFunctor` have the attribute `placeholder`. Each is an `opaque`
constant, or is built over opaque constants (`Setting` and `IsLanglandsFunctor`), and its doc
comment states the object that it stands for. What a doc comment says of that object is not
proved by the code: no axiom relates the constants, and the code knows the type of an opaque
constant and nothing more.

The main theorem is stated for each setting. The declarations construct no setting: a term of
`Setting k` has a field whose type is the opaque type `RootDatumDuality`, and the declarations
give a term of such a type only as this field of a given setting.

The doc comment of each declaration records its differences from [GLC1] and from the other
sources. The module doc comment of `GLCinLean` lists the differences that affect the statement.

## The ground field

[GLC1] §0.1.1 takes a field k of characteristic 0. The declarations after `Setting` ask in addition
that k is algebraically closed: the eight opaque constants, `IsLanglandsFunctor` and the two
theorems. This is a restriction of [GLC1]. The reason: [GLC1] §0.5.7 largely follows the conventions
of [AGKRRV], where the ground field is algebraically closed ([AGKRRV] §0.9.1), and [GLC2] §0.4.1
works over an algebraically closed field of characteristic 0. The constant `RootDatumDuality`, the
structure `Setting` and its projections take any field.

## References

* [GLC1] D. Gaitsgory and S. Raskin, *Proof of the geometric Langlands conjecture I: construction
  of the functor*, `arXiv:2405.03599v3`.
* [GLC2] D. Arinkin, D. Beraldo, J. Campbell, L. Chen, J. Faergeman, D. Gaitsgory, K. Lin,
  S. Raskin and N. Rozenblyum, *Proof of the geometric Langlands conjecture II: Kac-Moody
  localization and the FLE*, `arXiv:2405.03648v3`.
* [AGKRRV] D. Arinkin, D. Gaitsgory, D. Kazhdan, S. Raskin, N. Rozenblyum and Y. Varshavsky,
  *The stack of local systems with restricted variation and geometric Langlands theory with
  nilpotent singular support*, `arXiv:2010.01906v2`.
* [ArinkinGaitsgory] D. Arinkin and D. Gaitsgory, *Singular support of coherent sheaves, and the
  geometric Langlands conjecture*, `arXiv:1201.6343v4`.
* [GaitsgoryOutline] D. Gaitsgory, *Outline of the proof of the geometric Langlands conjecture
  for GL(2)*, `arXiv:1302.2506v3`.
* [ConradRGS] B. Conrad, *Reductive group schemes*, the author's version retrieved on
  `9 November 2026`, `https://math.stanford.edu/~conrad/papers/luminysga3.pdf`.
* [Crystals] D. Gaitsgory and N. Rozenblyum, *Crystals and D-modules*, `arXiv:1111.2087v4`.
* [LurieHA] J. Lurie, *Higher Algebra*, the author's version of
  `18 September 2017`, `https://www.math.ias.edu/~lurie/papers/HA.pdf`.
-/

@[expose] public noncomputable section

namespace GLCinLean.Statement

open CategoryTheory AlgebraicGeometry

universe u

/-- The type of duality data for two connected reductive groups G and G′ over a field k, which are
given in this order by their coordinate Hopf algebras. A duality datum for G and G′ is an
isomorphism from the dual of the based root datum of G to the based root datum of G′. The based root
data are those of the groups over a separable closure kₛ of k, so a duality datum identifies the
dual root data of G_{kₛ} and G′\_{kₛ}. Over an algebraically closed field, as in the statement, a
duality datum makes G′ a Langlands dual group of G ([GLC1] (`arXiv:2405.03599v3`) §0.1.1), and it
determines G′ up to isomorphism. Over a general field a duality datum need not determine G′ up to
isomorphism over k.

The based root datum of a connected reductive group G over k is the one of [ConradRGS] (the author's
version retrieved on `9 November 2026`,
`https://math.stanford.edu/~conrad/papers/luminysga3.pdf`)
Rem. 7.1.2. Let kₛ be the separable closure of k in a fixed algebraic closure of k. A maximal torus
of G_{kₛ} and a Borel subgroup of G_{kₛ} that contains it give a based root datum. The based root
data of two such pairs are identified by a conjugation, and the identification does not depend on
the conjugating element. The based root datum of G is the limit over all pairs.

The constant takes the field and the two groups and nothing else: no torus, Borel subgroup or
pinning enters. A duality datum is an isomorphism of based root data and not an isomorphism of
groups. By [ConradRGS] Thm. 6.1.17 an isomorphism of based root data comes from exactly one
isomorphism of pinned split reductive groups. So a duality datum identifies G′\_{kₛ} with another
Langlands dual group of G_{kₛ} only after pinnings of both are chosen.

For the objects described here, a duality datum for G and G′ exists exactly when the based root
datum of G′ is isomorphic to the dual of the based root datum of G. The constant is opaque, so the
code proves neither that a type of duality data is empty nor that it has a term.

Differences from [GLC1]:

* Reading: [GLC1] §0.1.1 speaks of the Langlands dual group of G and names no duality datum. The
  Langlands dual group is determined by G up to isomorphism, so a group Ǧ and a duality datum for G
  and Ǧ are chosen.
* Generalization: k is any field, because the definition makes sense over every field. [GLC1] §0.1.1
  takes k of characteristic 0, and the statement uses duality data only over an algebraically closed
  field. For a group that is not split, the based root datum can depend on kₛ, and it has an action
  of the Galois group of kₛ over k, which can be nontrivial ([ConradRGS] Rem. 7.1.2). A duality
  datum is not asked to respect this action. So over a general field a duality datum need not
  determine G′ up to isomorphism over k. For example, over ℝ and for G = 𝔾ₘ, both G′ = 𝔾ₘ and the
  torus G′ of elements of norm 1 of ℂ over ℝ have a duality datum, and these two groups are not
  isomorphic over ℝ. -/
@[placeholder] opaque RootDatumDuality {k : Type u} [Field k] :
    TauCeti.ReductiveCommHopfAlgCat k → TauCeti.ReductiveCommHopfAlgCat k → Type u

/-- The data on which the statement depends, over a field k ([GLC1] (`arXiv:2405.03599v3`)
§§0.1.1, 1.3.2):

* a curve X: a scheme over Spec k that is smooth of relative dimension 1, proper and connected, so
  in particular nonempty;
* a connected reductive group G over k, given by its coordinate Hopf algebra, with a pinning
  (`TauCeti.Pinning`): a closed immersion of the split torus 𝔾ₘ^r into G, for r = `rank`, whose
  image is a maximal torus of every geometric fibre of G; a Borel subgroup that contains this torus;
  a generator of each simple root space; and the proposition that every geometric fibre of G is a
  connected reductive group (the field `reductive` of `TauCeti.Pinning`);
* a square root ω_X^{1/2} of the canonical line bundle of X: an invertible sheaf with an isomorphism
  ω_X^{1/2} ⊗ ω_X^{1/2} ≅ Ω¹_{X/k}, as [GLC1] §1.3.2 fixes;
* a connected reductive group Ǧ over k, given by its coordinate Hopf algebra, with a duality datum
  for G and Ǧ (`RootDatumDuality`): an isomorphism of based root data over a separable closure of k,
  not an isomorphism of groups. Over an algebraically closed field it makes Ǧ a Langlands dual group
  of G.

Differences from [GLC1]:

* Reading: the curve is connected. [GLC1] §0.1.1 asks for a smooth and complete curve and does not
  say that it is connected. [AGKRRV] (`arXiv:2010.01906v2`) §14.1.1 takes the curve connected, and
  [GLC1] §0.5.7 largely follows the conventions of [AGKRRV].
* Reformulation: G and Ǧ are given by their coordinate Hopf algebras, which are terms of
  `TauCeti.ReductiveCommHopfAlgCat k`: the finitely generated commutative Hopf algebras over k that
  are smooth and geometrically connected, and whose geometric fibre has no nontrivial connected
  normal smooth unipotent closed subgroup. Tau Ceti presents the affine group schemes over a field
  in this way.
* Reading: G has a pinning. [GLC1] names no pinning. [GLC1] §1.3.1 uses a Borel subgroup B of G with
  its unipotent radical N and the torus T = B/N. [GLC1] §1.3.6 uses for each simple root a map
  χᵢ : Bun_{Nᵢ,ρᵢ(ω_X)} → 𝔾ₐ that records the class of an extension, and names no further choice.
  Here the pinning is the chosen data with which the vacuum Poincaré object is defined
  (`vacuumPoincare`): its Borel subgroup is B, and its generators of the simple root spaces identify
  the root subgroups of the simple roots with 𝔾ₐ, an identification with which χᵢ is defined and
  which [GLC1] does not name. The pinning has more data than this: a maximal torus inside B, and an
  isomorphism of this torus with 𝔾ₘ^r. For example, the identity and the inversion of 𝔾ₘ give two
  different pinnings of G = 𝔾ₘ, with the same torus and the same Borel subgroup.
  [GLC1] §§1.3.1–1.3.7 name neither a torus inside B nor such an isomorphism. Over an algebraically
  closed field every connected reductive group has a pinning.
* Reading: Ǧ is any connected reductive group with a duality datum for G and Ǧ. Over an
  algebraically closed field, as in the statement, these are the Langlands dual groups of G.
  [GLC1] §0.1.1 speaks of the Langlands dual group of G, which is determined by G up to isomorphism,
  and names no duality datum.
* Generalization: k is any field, because the data make sense over every field. [GLC1] §0.1.1 takes
  k of characteristic 0. The declarations after `Setting` ask that k is algebraically closed and of
  characteristic 0. Over a general field only split groups have a pinning, and a duality datum need
  not determine Ǧ up to isomorphism over k (`RootDatumDuality`). -/
@[placeholder] structure Setting (k : Type u) [Field k] where
  /-- The curve X, as a scheme. -/
  X : Scheme.{u}
  /-- The structure morphism X → Spec k. -/
  [over : X.Over (Spec (.of k))]
  /-- The curve X is smooth of relative dimension 1 over k. -/
  [smooth : SmoothOfRelativeDimension 1 (X ↘ Spec (.of k))]
  /-- The curve X is proper over k. -/
  [proper : IsProper (X ↘ Spec (.of k))]
  /-- The curve X is connected. In particular it is nonempty. -/
  [connected : ConnectedSpace X]
  /-- The coordinate Hopf algebra of the connected reductive group G. -/
  G : TauCeti.ReductiveCommHopfAlgCat k
  /-- The rank r of the split torus 𝔾ₘ^r of `pinning`. -/
  rank : ℕ
  /-- The pinning of G: a closed immersion of the split torus 𝔾ₘ^r into G, for r = `rank`, whose
  image is a maximal torus of every geometric fibre of G; a Borel subgroup that contains this torus;
  and a generator of each simple root space. The closed immersion is part of the data, not only its
  image. `TauCeti.Pinning` asks that the Hopf algebra is smooth over k, which holds because G is
  reductive. A pinning also has the field `reductive` of `TauCeti.Pinning`, a proposition: G is
  smooth over k, and every geometric fibre of G is a connected reductive group. This is no further
  condition on G: the base change of a connected reductive group over a field to an algebraically
  closed field is a connected reductive group ([ConradRGS] (the author's version retrieved on
  `9 November 2026`, `https://math.stanford.edu/~conrad/papers/luminysga3.pdf`) §3.1, the paragraph
  after Def. 3.1.1, and Exercise 3.4.1). -/
  pinning : @TauCeti.Pinning k _ G.obj.obj _ G.property.smooth _ rank
  /-- The invertible sheaf ω_X^{1/2} on X ([GLC1] (`arXiv:2405.03599v3`) §1.3.2). -/
  sqrtOmega : TauCeti.AlgebraicGeometry.InvertibleSheaf X
  /-- The isomorphism ω_X^{1/2} ⊗ ω_X^{1/2} ≅ Ω¹_{X/k} of 𝒪_X-modules, which makes ω_X^{1/2} a
  square root of the canonical line bundle of X. -/
  sqrtOmegaIso : (sqrtOmega.tensorProduct sqrtOmega).obj ≅ X.relativeDifferentials k
  /-- The coordinate Hopf algebra of the connected reductive group Ǧ. -/
  dualGroup : TauCeti.ReductiveCommHopfAlgCat k
  /-- The duality datum for G and Ǧ: an isomorphism from the dual of the based root datum of G to
  the based root datum of Ǧ. It is not an isomorphism of groups. -/
  dualIdentification : RootDatumDuality G dualGroup

attribute [instance] Setting.over Setting.smooth Setting.proper Setting.connected

variable {k : Type u} [Field k]

/-- The DG category QCoh(LS_Ǧ) of quasi-coherent sheaves on the moduli stack LS_Ǧ of de Rham Ǧ-local
systems on X, which is a derived stack ([GLC1] (`arXiv:2405.03599v3`) §§0.1.1, 1.2.2;
[ArinkinGaitsgory] (`arXiv:1201.6343v4`) §10.1), for a setting `S` over an algebraically closed
field k of characteristic 0.

Differences from the sources:

* Reformulation: the derived stack LS_Ǧ is a functor on the animated commutative k-algebras, whose
  spectra are the derived affine schemes over k. [AGKRRV] (`arXiv:2010.01906v2`) §0.9.6 takes the
  connective commutative algebra objects of Vect_e, for its field of coefficients e, which is k for
  D-modules ([AGKRRV] §0.9.1), and [Crystals] (`arXiv:1111.2087v4`) §0.6.4 takes the connective
  commutative DG algebras over k. The reason: animation gives the category of the derived affine
  schemes without the derived tensor product and without module categories. Over k, which has
  characteristic 0, the three categories of algebras are equivalent ([LurieHA] (the author's version
  of `18 September 2017`, `https://www.math.ias.edu/~lurie/papers/HA.pdf`) Theorem 7.1.2.13,
  Propositions 7.1.4.11 and 7.1.4.20 and Warning 7.1.4.21).
* Restriction: k is algebraically closed, which [GLC1] §0.1.1 does not ask. The reason: [GLC1]
  §0.5.7 largely follows the conventions of [AGKRRV], where the ground field is algebraically closed
  ([AGKRRV] §0.9.1), and [GLC2] (`arXiv:2405.03648v3`) §0.4.1 works over an algebraically closed
  field of characteristic 0. -/
@[placeholder] opaque QCohLS [CharZero k] [IsAlgClosed k] (S : Setting k) : DGCat k

/-- The DG category Dmod_½(Bun_G) of half-twisted D-modules on the moduli stack Bun_G of G-bundles
on X, for a setting `S` over an algebraically closed field k of characteristic 0: the D-modules
twisted by the μ₂-gerbe det_{Bun_G}^½ of square roots of the determinant line bundle det_{Bun_G},
whose fibre at a G-bundle 𝒫 is det Γ(X, 𝔤_𝒫) ⊗ det Γ(X, 𝔤_{𝒫⁰})^{⊗-1} for the trivial G-bundle 𝒫⁰
([GLC1] (`arXiv:2405.03599v3`) §§1.1.1–1.1.4). The square root ω_X^{1/2} of `S` gives a square root
of det_{Bun_G}, and with it an equivalence of this category with Dmod(Bun_G)
([GLC1] §§1.1.2, 1.1.5).

Restriction: k is algebraically closed, which [GLC1] §0.1.1 does not ask. The reason: [GLC1] §0.5.7
largely follows the conventions of [AGKRRV] (`arXiv:2010.01906v2`), where the ground field is
algebraically closed ([AGKRRV] §0.9.1), and [GLC2] (`arXiv:2405.03648v3`) §0.4.1 works over an
algebraically closed field of characteristic 0. -/
@[placeholder] opaque DmodHalf [CharZero k] [IsAlgClosed k] (S : Setting k) : DGCat k

/-- The DG category IndCoh_Nilp(LS_Ǧ) of ind-coherent sheaves on LS_Ǧ with singular support in the
global nilpotent cone ([GLC1] (`arXiv:2405.03599v3`) §§0.1.1, 1.6.3; [ArinkinGaitsgory]
(`arXiv:1201.6343v4`) §§11.1.1, 11.1.5), with a t-structure, for a setting `S` over an algebraically
closed field k of characteristic 0. The connective objects of the t-structure are the objects whose
image under Ψ_{Nilp,{0}} (`Psi`) is connective in QCoh(LS_Ǧ).

This is the t-structure of [GLC1] §1.6.3 and Cor. 1.6.5. [GLC1] §1.6.3 does not define it, and
states that Ψ_{Nilp,{0}} is t-exact and restricts to an equivalence on eventually coconnective
objects. These two statements give the description above. If the image of an object A is connective,
then Ψ_{Nilp,{0}}(τ^{≥1} A) ≃ τ^{≥1} Ψ_{Nilp,{0}}(A) = 0, and so τ^{≥1} A = 0, because τ^{≥1} A is
eventually coconnective. The converse is the t-exactness. [ArinkinGaitsgory] §4.4.1 defines the
t-structure in this way on IndCoh_Y(Z), for a quasi-smooth affine DG scheme Z and a conical
Zariski-closed subset Y of Sing(Z) that contains the zero-section.

Differences from the sources:

* Reformulation: the derived stack LS_Ǧ is a functor on the animated commutative k-algebras, whose
  spectra are the derived affine schemes over k, as for `QCohLS`. The reason: animation gives the
  category of the derived affine schemes without the derived tensor product and without module
  categories. The doc comment of `QCohLS` compares this with [AGKRRV] (`arXiv:2010.01906v2`) §0.9.6
  and [Crystals] (`arXiv:1111.2087v4`) §0.6.4.
* Restriction: k is algebraically closed, which [GLC1] §0.1.1 does not ask. The reason: [GLC1]
  §0.5.7 largely follows the conventions of [AGKRRV], where the ground field is algebraically closed
  ([AGKRRV] §0.9.1), and [GLC2] (`arXiv:2405.03648v3`) §0.4.1 works over an algebraically closed
  field of characteristic 0. -/
@[placeholder] opaque IndCohNilp [CharZero k] [IsAlgClosed k] (S : Setting k) :
    TStructuredDGCat k

/-- The continuous functor Ψ_{Nilp,{0}} : IndCoh_Nilp(LS_Ǧ) → QCoh(LS_Ǧ) of [GLC1]
(`arXiv:2405.03599v3`) §1.6.3, for a setting `S` over an algebraically closed field k of
characteristic 0: the right adjoint of the functor Ξ_{{0},Nilp}, by which QCoh(LS_Ǧ) is a full
subcategory of IndCoh_Nilp(LS_Ǧ) ([GLC1] §5.4.4; [ArinkinGaitsgory] (`arXiv:1201.6343v4`) §11.1.5
for the embedding). [GLC1] §1.6.3 states that Ψ_{Nilp,{0}} is t-exact and that it restricts to an
equivalence between the full subcategories of eventually coconnective objects.

[GLC1] §1.6.3 cites [ArinkinGaitsgory] Prop. 4.4.5 for these two statements. There the t-exactness
is Cor. 4.4.3, and Prop. 4.4.5 is the equivalence between the coconnective objects,
IndCoh_Y(Z)^{≥0} → QCoh(Z)^{≥0}. These two results and the pair of adjoint functors
Ξ_Z^Y : QCoh(Z) ⇄ IndCoh_Y(Z) : Ψ_Z^Y of [ArinkinGaitsgory] §4.3.7 are about a quasi-smooth affine
DG scheme Z and a conical Zariski-closed subset Y of Sing(Z) that contains the zero-section.

Restriction: k is algebraically closed, which [GLC1] §0.1.1 does not ask. The reason: [GLC1] §0.5.7
largely follows the conventions of [AGKRRV] (`arXiv:2010.01906v2`), where the ground field is
algebraically closed ([AGKRRV] §0.9.1), and [GLC2] (`arXiv:2405.03648v3`) §0.4.1 works over an
algebraically closed field of characteristic 0. -/
@[placeholder] opaque Psi [CharZero k] [IsAlgClosed k] (S : Setting k) :
    DGFun (IndCohNilp S).toDGCat (QCohLS S)

/-- The DG category Rep(Ǧ)\_Ran, for a setting `S` over an algebraically closed field k of
characteristic 0: the de Rham version of the category Rep(Ǧ) of representations of Ǧ, spread over
the Ran space of X ([GLC1] (`arXiv:2405.03599v3`) §1.2.1). [GaitsgoryOutline] (`arXiv:1302.2506v3`)
§4.2.4 defines it as the category of quasi-coherent sheaves on the prestack (pt/Ǧ)\_{Ran(X)}.

Reformulation: this constant is the DG category alone. In [GLC1] §1.2.1 the category Rep(Ǧ)\_Ran
acts on Dmod_½(Bun_G), so it has a monoidal structure ([GaitsgoryOutline] §§4.2.3–4.2.4: a symmetric
monoidal structure without unit). The reason: `IsLanglandsFunctor` uses the action only through the
functors `heckeActionRight S M`.

Restriction: k is algebraically closed, which [GLC1] §0.1.1 does not ask. The reason: [GLC1] §0.5.7
largely follows the conventions of [AGKRRV] (`arXiv:2010.01906v2`), where the ground field is
algebraically closed ([AGKRRV] §0.9.1), and [GLC2] (`arXiv:2405.03648v3`) §0.4.1 works over an
algebraically closed field of characteristic 0. -/
@[placeholder] opaque RepRan [CharZero k] [IsAlgClosed k] (S : Setting k) : DGCat k

/-- The spectral localization functor Loc_Ǧ^spec : Rep(Ǧ)\_Ran → QCoh(LS_Ǧ) ([GLC1]
(`arXiv:2405.03599v3`) §1.2.2; [GaitsgoryOutline] (`arXiv:1302.2506v3`) §4.3.3), as a continuous
functor, for a setting `S` over an algebraically closed field k of characteristic 0.

Differences from [GLC1]:

* Correction: the display (1.2) of [GLC1] §1.2.2 writes the source of this functor as Rep(Ǧ). The
  source is Rep(Ǧ)\_Ran: [GLC1] §1.2.2 obtains the right adjoint of the functor from the compact
  generation of Rep(Ǧ)\_Ran, [GLC1] Thm. 1.2.4 states that the action of Rep(Ǧ)\_Ran factors through
  the functor, and [GaitsgoryOutline] §4.3.3 defines the functor on Rep(Ǧ)\_Ran.
* Reformulation: this constant is the continuous functor alone. In [GLC1] §1.2.2 the functor is
  symmetric monoidal. The symmetric monoidal structure is not part of the constant. The reason:
  `IsLanglandsFunctor` uses only the continuous functor.
* Restriction: k is algebraically closed, which [GLC1] §0.1.1 does not ask. The reason: [GLC1]
  §0.5.7 largely follows the conventions of [AGKRRV] (`arXiv:2010.01906v2`), where the ground field
  is algebraically closed ([AGKRRV] §0.9.1), and [GLC2] (`arXiv:2405.03648v3`) §0.4.1 works over an
  algebraically closed field of characteristic 0. -/
@[placeholder] opaque Loc [CharZero k] [IsAlgClosed k] (S : Setting k) : DGFun (RepRan S) (QCohLS S)

/-- The continuous functor V ↦ V ⋆ M from Rep(Ǧ)\_Ran to Dmod_½(Bun_G), for a setting `S` over an
algebraically closed field k of characteristic 0 and an object M of Dmod_½(Bun_G). Here ⋆ is the
Hecke action of Rep(Ǧ)\_Ran on Dmod_½(Bun_G), which the naive geometric Satake functor and the Hecke
functors define ([GLC1] (`arXiv:2405.03599v3`) §1.2.1; [GaitsgoryOutline] (`arXiv:1302.2506v3`)
§§4.4.2–4.4.5, for the category Dmod(Bun_G) without the twist).

Reformulation: this constant is one continuous functor for each object M. [GLC1] §1.2.1 has an
action of the monoidal category Rep(Ǧ)\_Ran. The monoidal structure of Rep(Ǧ)\_Ran, the
functoriality in M and the associativity of the action are not part of the constant. The reason:
`IsLanglandsFunctor` uses only the functor V ↦ V ⋆ M for the vacuum Poincaré object M.

Restriction: k is algebraically closed, which [GLC1] §0.1.1 does not ask. The reason: [GLC1] §0.5.7
largely follows the conventions of [AGKRRV] (`arXiv:2010.01906v2`), where the ground field is
algebraically closed ([AGKRRV] §0.9.1), and [GLC2] (`arXiv:2405.03648v3`) §0.4.1 works over an
algebraically closed field of characteristic 0. -/
@[placeholder] opaque heckeActionRight [CharZero k] [IsAlgClosed k] (S : Setting k)
    (M : (DmodHalf S).Obj) : DGFun (RepRan S) (DmodHalf S)

/-- The vacuum Poincaré object Poinc_{G,!}^{Vac,glob} = 𝔭_! χ^*(exp) of Dmod_½(Bun_G) ([GLC1]
(`arXiv:2405.03599v3`) §1.3.7), for a setting `S` over an algebraically closed field k of
characteristic 0. Here:

* Bun_{N,ρ(ω_X)} = Bun_B ×\_{Bun_T} pt ([GLC1] §1.3.1), where B is the Borel subgroup of the pinning
  of `S`, N is its unipotent radical, T = B/N, and the point of Bun_T is the T-bundle ρ(ω_X);
* ρ(ω_X) is the T-bundle induced from the square root ω_X^{1/2} of `S` ([GLC1] §1.3.2), as a
  𝔾ₘ-bundle, by the cocharacter 2ρ : 𝔾ₘ → T ([GLC2] (`arXiv:2405.03648v3`) §1.2.4). Here 2ρ is the
  sum of the positive coroots of G with respect to B. Each simple root αᵢ has ⟨αᵢ, 2ρ⟩ = 2, so αᵢ
  sends ρ(ω_X) to the line bundle ω_X^{1/2} ⊗ ω_X^{1/2} ≅ Ω¹_{X/k}: this is the twist by ω_X of
  [GLC2] §9.6.2;
* 𝔭 : Bun_{N,ρ(ω_X)} → Bun_G is the projection, and 𝔭^! : Dmod_½(Bun_G) → Dmod(Bun_{N,ρ(ω_X)}) is
  the functor of [GLC1] §1.3.5, from half-twisted D-modules to D-modules without twist, which the
  square root of [GLC1] Cor. 1.3.4 defines;
* 𝔭_! is the partially defined left adjoint of 𝔭^! ([GLC1] §1.3.5);
* χ : Bun_{N,ρ(ω_X)} → 𝔾ₐ is the map of [GLC1] §1.3.6, defined with the generators of the simple
  root spaces of the pinning of `S`;
* exp is the exponential D-module on 𝔾ₐ, normalized so that add^*(exp) ≃ exp ⊠ exp, that is,
  exp ∈ (Dmod(𝔾ₐ)^♥)[-1] ([GLC1] §1.3.7);
* 𝔭_! is defined on χ^*(exp), because this object is holonomic ([GLC1] §1.3.7).

Differences from [GLC1]:

* Reading: ρ(ω_X) is the T-bundle of [GLC2] §1.2.4. [GLC1] writes ρ(ω_X) from Cor. 1.3.4 on and
  does not define it. The reason: [GLC2] §§9.6.1–9.6.4 defines Poinc_{G,!}^{Vac,glob} as 𝔭_! of the
  object (χ^glob)^*(exp) of Dmod(Bun_{N,ρ(ω_X)}), for this T-bundle. [GLC2] §1.2.4 does not say what
  2ρ is. It is read as the sum of the positive coroots, the usual meaning, with which each simple
  root gives the twist by ω_X that [GLC2] §9.6.2 uses.
* Restriction: k is algebraically closed, which [GLC1] §0.1.1 does not ask. The reason: [GLC1]
  §0.5.7 largely follows the conventions of [AGKRRV] (`arXiv:2010.01906v2`), where the ground field
  is algebraically closed ([AGKRRV] §0.9.1), and [GLC2] §0.4.1 works over an algebraically closed
  field of characteristic 0. -/
@[placeholder] opaque vacuumPoincare [CharZero k] [IsAlgClosed k] (S : Setting k) : (DmodHalf S).Obj

variable [CharZero k] [IsAlgClosed k]

/-- The two properties of a continuous functor that this file uses in place of the two properties of
[GLC1] (`arXiv:2405.03599v3`) Cor. 1.6.5, which characterize the Langlands functor. Let `S` be a
setting over an algebraically closed field k of characteristic 0, and let
F : Dmod_½(Bun_G) → IndCoh_Nilp(LS_Ǧ) be a continuous functor. Then `IsLanglandsFunctor S F` states
that both properties hold:

1. For every compact object c of Dmod_½(Bun_G), the object F(c) is eventually coconnective for the
   t-structure of IndCoh_Nilp(LS_Ǧ). The bound may depend on c. This property asks nothing about
   F(c) for an object c that is not compact.
2. There exists an equivalence of mapping spaces Maps(V ⋆ Poinc, M) ≃ Maps(Loc(V), Ψ(F(M))) that is
   natural in the objects V of Rep(Ǧ)\_Ran and M of Dmod_½(Bun_G) together (`DGFun.MapsEquiv`).
   Here ⋆ is the Hecke action (`heckeActionRight`), Poinc is the vacuum Poincaré object
   (`vacuumPoincare`), Loc is the spectral localization functor (`Loc`) and Ψ is the functor
   Ψ_{Nilp,{0}} (`Psi`). The object M runs over all objects, compact or not.

Property 1 is the first property of [GLC1] Cor. 1.6.5.

Reformulation: property 2 takes the place of the second property of [GLC1] Cor. 1.6.5, which is an
equivalence Ψ_{Nilp,{0}} ∘ F ≃ 𝕃_{G,coarse} of continuous functors. The reason: property 2 needs
neither the action of QCoh(LS_Ǧ) on Dmod_½(Bun_G) nor the functor 𝕃_{G,coarse}, which both rest on
[GLC1] Thm. 1.2.4. The two properties compare as follows.

* The second property of [GLC1] Cor. 1.6.5 gives property 2. By [GLC1] Thm. 1.2.4 the Hecke action
  factors through Loc. This gives the action of QCoh(LS_Ǧ), with Loc(V) ⋆ M ≃ V ⋆ M ([GLC1] §1.2.5).
  The functor 𝕃_{G,coarse} is the right adjoint of E ↦ E ⋆ Poinc ([GLC1] §§1.4.1–1.4.2, 1.4.5). So
  there is an equivalence Maps(V ⋆ Poinc, M) ≃ Maps(Loc(V), 𝕃_{G,coarse}(M)) that is natural in V
  and M together, and an equivalence Ψ_{Nilp,{0}} ∘ F ≃ 𝕃_{G,coarse} turns it into property 2.
* Property 2 gives an equivalence Ψ_{Nilp,{0}} ∘ F ≃ 𝕃_{G,coarse} of the underlying functors of
  ∞-categories, because the right adjoint of Loc is fully faithful ([GLC1] §1.2.2). This comparison
  supplies no compatibility of the equivalence with the module structures over Vect_k, which an
  equivalence of continuous functors has. It is not claimed here that property 2 gives the second
  property of [GLC1] Cor. 1.6.5, or that it does not.
* The main theorem does not depend on that question. The functor 𝕃_G of [GLC1] Cor. 1.6.5 has
  properties 1 and 2. For a continuous functor F with properties 1 and 2, the underlying functors of
  ∞-categories of F and of 𝕃_G are equivalent, by the argument of [GLC1] §1.6.4: for a compact
  object c both F(c) and 𝕃_G(c) are eventually coconnective, Ψ_{Nilp,{0}} restricts to an
  equivalence on eventually coconnective objects ([GLC1] §1.6.3), and Dmod_½(Bun_G) is compactly
  generated ([GLC1] §1.6.4). A continuous functor is an equivalence exactly when its underlying
  functor of ∞-categories is an equivalence. So a continuous functor with properties 1 and 2 is an
  equivalence exactly when 𝕃_G is.

Restriction: k is algebraically closed, which [GLC1] §0.1.1 does not ask. The reason: [GLC1] §0.5.7
largely follows the conventions of [AGKRRV] (`arXiv:2010.01906v2`), where the ground field is
algebraically closed ([AGKRRV] §0.9.1), and [GLC2] (`arXiv:2405.03648v3`) §0.4.1 works over an
algebraically closed field of characteristic 0. -/
@[placeholder] def IsLanglandsFunctor (S : Setting k)
    (F : DGFun (DmodHalf S) (IndCohNilp S).toDGCat) : Prop :=
  (∀ c : (DmodHalf S).Obj,
    DGCat.IsCompact c → (IndCohNilp S).IsEventuallyCoconnective (F.obj c)) ∧
      Nonempty (DGFun.MapsEquiv (heckeActionRight S (vacuumPoincare S)) (Loc S)
        (F.comp (Psi S)))

/-- Let `S` be a setting over an algebraically closed field k of characteristic 0. A continuous
functor F : Dmod_½(Bun_G) → IndCoh_Nilp(LS_Ǧ) has the two properties of `IsLanglandsFunctor` if and
only if F(c) is eventually coconnective for every compact object c, and there exists an equivalence
Maps(V ⋆ Poinc, M) ≃ Maps(Loc(V), Ψ(F(M))) of mapping spaces that is natural in V and M together.
This unfolds the definition of `IsLanglandsFunctor`.

Restriction: k is algebraically closed, which [GLC1] (`arXiv:2405.03599v3`) §0.1.1 does not ask, as
in `IsLanglandsFunctor`. The reason: [GLC1] §0.5.7 largely follows the conventions of [AGKRRV]
(`arXiv:2010.01906v2`), where the ground field is algebraically closed ([AGKRRV] §0.9.1), and [GLC2]
(`arXiv:2405.03648v3`) §0.4.1 works over an algebraically closed field of characteristic 0. -/
theorem isLanglandsFunctor_iff (S : Setting k)
    (F : DGFun (DmodHalf S) (IndCohNilp S).toDGCat) :
    IsLanglandsFunctor S F ↔
      (∀ c : (DmodHalf S).Obj,
        DGCat.IsCompact c → (IndCohNilp S).IsEventuallyCoconnective (F.obj c)) ∧
          Nonempty (DGFun.MapsEquiv (heckeActionRight S (vacuumPoincare S)) (Loc S)
            (F.comp (Psi S))) := Iff.rfl

/-- **The de Rham geometric Langlands conjecture** ([GLC1] (`arXiv:2405.03599v3`) Conj. 1.6.7, with
the existence part of [GLC1] Cor. 1.6.5). Let `S` be a setting over an algebraically closed field k
of characteristic 0. Then:

* there exists a continuous functor F : Dmod_½(Bun_G) → IndCoh_Nilp(LS_Ǧ) with the two properties of
  `IsLanglandsFunctor`; and
* every continuous functor F : Dmod_½(Bun_G) → IndCoh_Nilp(LS_Ǧ) with the two properties of
  `IsLanglandsFunctor` is an equivalence (`DGFun.IsEquivalence`).

The theorem is about each setting `S`. It gives a functor for each setting, and it gives no
setting.

Differences from [GLC1]:

* Reformulation: no functor is chosen. [GLC1] Cor. 1.6.5 states that a continuous functor 𝕃_G with
  its two properties exists and that these properties determine it, and [GLC1] Conj. 1.6.7 states
  that 𝕃_G is an equivalence. Here the first part follows from [GLC1] Cor. 1.6.5, because 𝕃_G has
  the two properties of `IsLanglandsFunctor`. The second part holds exactly when [GLC1] Conj. 1.6.7
  holds, because a continuous functor with the two properties of `IsLanglandsFunctor` is an
  equivalence exactly when 𝕃_G is. The doc comment of `IsLanglandsFunctor` gives the argument for
  both. The uniqueness in [GLC1] Cor. 1.6.5 is not stated. The reason: this form needs no
  construction of 𝕃_G. The first part is there because the second part alone would hold if no
  functor had the two properties.
* Reformulation: the second property of `IsLanglandsFunctor` is stated with mapping spaces and the
  Hecke action of Rep(Ǧ)\_Ran. The doc comment of `IsLanglandsFunctor` gives the reason and compares
  it with the second property of [GLC1] Cor. 1.6.5.
* Restriction: k is algebraically closed. [GLC1] §0.1.1 takes a field of characteristic 0. The
  reason: [GLC1] §0.5.7 largely follows the conventions of [AGKRRV] (`arXiv:2010.01906v2`), where
  the ground field is algebraically closed ([AGKRRV] §0.9.1), and [GLC2] (`arXiv:2405.03648v3`)
  §0.4.1 works over an algebraically closed field of characteristic 0.
* The doc comment of `Setting` records the differences in the data: the curve is connected, the
  groups are given by their coordinate Hopf algebras, G has a pinning, and Ǧ is chosen with a
  duality datum for G and Ǧ. -/
theorem exists_isLanglandsFunctor_and_forall_isLanglandsFunctor_imp_isEquivalence
    (S : Setting k) :
    (∃ F : DGFun (DmodHalf S) (IndCohNilp S).toDGCat, IsLanglandsFunctor S F) ∧
      ∀ F : DGFun (DmodHalf S) (IndCohNilp S).toDGCat,
        IsLanglandsFunctor S F → F.IsEquivalence := sorry

end GLCinLean.Statement

end
