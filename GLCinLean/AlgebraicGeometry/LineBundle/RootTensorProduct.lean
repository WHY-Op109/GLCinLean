/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5
-/
module

public import GLCinLean.AlgebraicGeometry.LineBundle.Dual
public import GLCinLean.CategoryTheory.Monoidal.Functor
public import GLCinLean.CategoryTheory.Monoidal.TensorPow
public import TauCeti.AlgebraicGeometry.LineBundle.Root.Basic

/-!
# The tensor product, the dual and the twist of roots of invertible sheaves

Let `X` be a scheme and `n` a natural number. An n-th root of an invertible sheaf `L` on `X` is a
pair (M, φ) of an invertible sheaf M and an isomorphism φ : M^{⊗n} ≅ L; with the
isomorphisms of M that respect φ, the roots form the groupoid
`TauCeti.AlgebraicGeometry.LineBundle.Root L n`. These groupoids are the values of the gerbe
L^{1/n} of [GLys] §1.4.2, from which [GLys] §1.4.2 builds the A-gerbes Lᵃ. [GLys] §1.4.4 forms
the product ⨂ᵢ 𝒪(Zᵢ)^{aᵢ} of such gerbes Lᵃ by the group law of A-gerbes, not by a tensor
product of roots, and [GLys] §1.4.2 and Remark 1.4.3 say that a root of `L` trivializes L^{1/n}.
The paper does not state the following operations on roots, which relate these gerbes for
different `L`: the map of groupoids that compares the tensor
product of the gerbes of `L` and `L'` with the gerbe of `L ⊗ L'`, the comparison of the roots of
`L` with those of L⁻¹, and the action of the roots of 𝒪 by which any two roots of `L` differ.
This file gives them:

* the tensor product (M, φ) ⊗ (M', φ') = (M ⊗ M', (M ⊗ M')^{⊗n} ≅ M^{⊗n} ⊗ M'^{⊗n} ≅ L ⊗ L'),
  a functor `Root L n × Root L' n ⥤ Root (L ⊗ L') n`, with natural isomorphisms over the
  associator, the unitors and the braiding of invertible sheaves, and with the unit root
  (𝟙, 𝟙^{⊗n} ≅ 𝟙), which is isomorphic to the trivial root (𝒪, 𝒪^{⊗n} ≅ 𝒪) of Tau Ceti;
* the dual (M, φ)⁻¹ = (M⁻¹, ψ), a functor Root L n ⥤ Root L⁻¹ n, with a natural
  isomorphism from (M, φ) ⊗ (M, φ)⁻¹ to the unit root over L ⊗ L⁻¹ ≅ 𝟙;
* the twist of a root of `L` by a root of 𝒪, and for two roots (M, φ) and (M', φ') of the
  same `L` a root of 𝒪 on M' ⊗ M⁻¹ by which the first twists to the second;
* the compatibility of the tensor product, the dual and the twist with the equivalence
  `TauCeti.AlgebraicGeometry.LineBundle.Root.mapIso` of roots for an isomorphism `L ≅ K`.

The n-th tensor power is the braided monoidal functor
`GLCinLean.CategoryTheory.tensorPowFunctor (InvertibleSheaf X) n`, and a root of `L` is an object
of its fibre over `L`. Each operation and each compatibility is the corresponding structure of
this functor: the isomorphism (M ⊗ M')^{⊗n} ≅ M^{⊗n} ⊗ M'^{⊗n} is the inverse of its tensor
comparison, which is `TauCeti.tensorPowTensorIso`
(`GLCinLean.LineBundle.Root.tensorProduct_obj_powerIso_eq_tensorPowTensorIso`), and the
compatibilities with the associator, the unitors and the braiding are the associativity, the
unitality and the braiding axiom of the functor, stated for any monoidal functor in
`CategoryTheory.Functor.Monoidal.mapIso_associator_trans` and the lemmas after it. An arrow of
roots is determined by its isomorphism of invertible sheaves (`Root.hom_ext`), and the underlying
isomorphisms of these natural isomorphisms are the associator, the unitors and the braiding of
`InvertibleSheaf X` (`tensorProductAssociator_hom_app_left_iso` and the lemmas after it), so an
equation between them reduces to the same equation in `InvertibleSheaf X`; this file does not
state the pentagon and hexagon equations.

The inverse of an invertible sheaf `L` is Tau Ceti's dual `InvertibleSheaf.dual L`, with the
isomorphism L ⊗ L⁻¹ ≅ 𝟙 given by evaluation
(`GLCinLean.InvertibleSheaf.tensorDualIsoTensorUnit`). The isomorphism ψ of the dual root is
defined by a property, not by a formula: it is the unique isomorphism for which φ ⊗ ψ followed
by L ⊗ L⁻¹ ≅ 𝟙 is the isomorphism M^{⊗n} ⊗ (M⁻¹)^{⊗n} ≅ 𝟙 that the tensor power
functor makes of M ⊗ M⁻¹ ≅ 𝟙 (`GLCinLean.CategoryTheory.tensorPowTensorIsoUnit`). It exists
and is unique because `L ⊗ -` is fully faithful
(`GLCinLean.InvertibleSheaf.fullyFaithfulTensorLeft`). The root of 𝒪 that compares two roots
is defined by a property in the same way.

## Main definitions

* `GLCinLean.LineBundle.Root.tensorProduct L L' n`: the tensor product of roots, with the
  natural isomorphisms `tensorProductAssociator`, `tensorProductLeftUnitor`,
  `tensorProductRightUnitor`, `tensorProductBraiding`, and `tensorProductMapIso` for
  isomorphisms `L ≅ K` and `L' ≅ K'`.
* `GLCinLean.LineBundle.Root.unit X n` and `trivialIsoUnit X n`: the unit root and its
  isomorphism with the trivial root `TauCeti.AlgebraicGeometry.LineBundle.Root.trivial X n`.
* `GLCinLean.LineBundle.Root.dual L n`, with `dualPowerIso`, its characterization
  `tensorHom_dualPowerIso_hom_comp` and `eq_dualPowerIso`, the natural isomorphism
  `tensorDualIso` with the unit root, and `mapIsoCompDualIso` for an isomorphism `L ≅ K`.
* `GLCinLean.LineBundle.Root.twist L n`, with `twistTrivialIso`, and `twistMapIso` for an
  isomorphism `L ≅ K`.
* `GLCinLean.LineBundle.Root.difference R R'` and `twistDifferenceIso R R'`.

## References

* [GLys] D. Gaitsgory and S. Lysenko, *Parameters and duality for the metaplectic geometric
  Langlands theory*, arXiv:1608.00284v7, §1.4.2, Remark 1.4.3 and §1.4.4.
-/

@[expose] public section

universe u

open CategoryTheory MonoidalCategory Functor.LaxMonoidal Functor.OplaxMonoidal MonoidalClosed
open _root_.AlgebraicGeometry TauCeti.AlgebraicGeometry

noncomputable section

namespace GLCinLean.LineBundle.Root

open TauCeti.AlgebraicGeometry.LineBundle (Root)
open GLCinLean.CategoryTheory (tensorPowFunctor tensorPowFunctor_mapIso tensorPowTensorIsoUnit)
open GLCinLean.InvertibleSheaf (tensorDualIsoTensorUnit fullyFaithfulTensorLeft tensorTensorDualIso)

variable {X : Scheme.{u}} {n : ℕ} {L L' L'' : InvertibleSheaf X}

/-! ### The tensor product of roots -/

/-- The equivalence of roots for an isomorphism `L ≅ K` keeps the isomorphism of invertible
sheaves underlying an arrow of roots. -/
@[simp]
lemma mapIso_functor_map_left_iso {K : InvertibleSheaf X} (e : L ≅ K) (n : ℕ) {R S : Root L n}
    (g : R ⟶ S) : ((Root.mapIso e n).functor.map g).left.iso = g.left.iso :=
  rfl

/-- **The tensor product of n-th roots.** For invertible sheaves `L` and `L'` on a scheme `X`
and `n : ℕ`, the functor from pairs of an n-th root (M, φ) of `L` and an n-th root
(M', φ') of `L'` to the n-th roots of `L ⊗ L'`: it sends the pair to M ⊗ M' with the
isomorphism (M ⊗ M')^{⊗n} ≅ M^{⊗n} ⊗ M'^{⊗n} ≅ L ⊗ L', the inverse tensor comparison of the
tensor power functor followed by φ ⊗ φ', and a pair of arrows of roots ρ, ρ' to ρ ⊗ ρ'.
The inverse tensor comparison is `TauCeti.tensorPowTensorIso M M' n`
(`tensorProduct_obj_powerIso_eq_tensorPowTensorIso`). The tensor product `L ⊗ L'` is that of the
monoidal category `InvertibleSheaf X`; Tau Ceti's `InvertibleSheaf.tensorProduct L L'` is
isomorphic to it by `InvertibleSheaf.tensorProductIsoTensor`, and the roots of the two are
equivalent by `TauCeti.AlgebraicGeometry.LineBundle.Root.mapIso`. The roots are those of the
gerbe L^{1/n} of [GLys] §1.4.2, from which [GLys] §1.4.2 builds the A-gerbes Lᵃ. [GLys] §1.4.4
forms the product ⨂ᵢ 𝒪(Zᵢ)^{aᵢ} of such gerbes Lᵃ by the group law of A-gerbes; it uses no
tensor product of roots. This functor is the map of groupoids that compares the
tensor product of the gerbes of `L` and `L'` with the gerbe of roots of `L ⊗ L'`, a comparison that
the paper does not state. -/
def tensorProduct (L L' : InvertibleSheaf X) (n : ℕ) :
    Root L n × Root L' n ⥤ Root (L ⊗ L') n where
  obj R := Root.mk (R.1.lineBundle ⊗ R.2.lineBundle)
    ((Functor.Monoidal.μIso (tensorPowFunctor (InvertibleSheaf X) n) _ _).symm ≪≫
      (R.1.powerIso ⊗ᵢ R.2.powerIso))
  map {R S} f := Root.homMk (f.1.left.iso ⊗ᵢ f.2.left.iso) (by
    have h₁ := congrArg Iso.hom (Root.arrow_w f.1)
    have h₂ := congrArg Iso.hom (Root.arrow_w f.2)
    have := δ_natural (tensorPowFunctor (InvertibleSheaf X) n) f.1.left.iso.hom f.2.left.iso.hom
    apply Iso.ext
    simp only [Iso.trans_hom, TauCeti.tensorPowMapIso_hom, tensorIso_hom, Iso.symm_hom,
      Functor.Monoidal.μIso_inv, Root.powerIso_mk] at h₁ h₂ ⊢
    rw [← reassoc_of% this, tensorHom_comp_tensorHom, h₁, h₂])
  map_id R := Root.hom_ext (by ext; simp)
  map_comp f g := Root.hom_ext (by ext; simp)

@[simp]
lemma tensorProduct_obj_lineBundle (R : Root L n × Root L' n) :
    ((tensorProduct L L' n).obj R).lineBundle = R.1.lineBundle ⊗ R.2.lineBundle := rfl

@[simp]
lemma tensorProduct_obj_powerIso (R : Root L n × Root L' n) :
    ((tensorProduct L L' n).obj R).powerIso =
      (Functor.Monoidal.μIso (tensorPowFunctor (InvertibleSheaf X) n) _ _).symm ≪≫
        (R.1.powerIso ⊗ᵢ R.2.powerIso) := rfl

@[simp]
lemma tensorProduct_map_left_iso {R S : Root L n × Root L' n} (f : R ⟶ S) :
    ((tensorProduct L L' n).map f).left.iso = f.1.left.iso ⊗ᵢ f.2.left.iso :=
  Root.homMk_left_iso _ _

/-- The isomorphism of the tensor product of two roots (M, φ) and (M', φ') is
`TauCeti.tensorPowTensorIso M M' n` followed by φ ⊗ φ'. -/
lemma tensorProduct_obj_powerIso_eq_tensorPowTensorIso (R : Root L n × Root L' n) :
    ((tensorProduct L L' n).obj R).powerIso =
      TauCeti.tensorPowTensorIso R.1.lineBundle R.2.lineBundle n ≪≫
        (R.1.powerIso ⊗ᵢ R.2.powerIso) := by
  ext
  simp [GLCinLean.CategoryTheory.tensorPowFunctor_δ]

/-- **The tensor product of roots commutes with the change of the invertible sheaves.** For
isomorphisms `e : L ≅ K` and `e' : L' ≅ K'` of invertible sheaves, the natural isomorphism, for
roots (M, φ) of `L` and (M', φ') of `L'`, from (M, φ) ⊗ (M', φ') carried along `e ⊗ e'`, to
the tensor product of (M, φ) carried along `e` and (M', φ') carried along `e'`; its underlying
isomorphism is the identity of M ⊗ M'. -/
def tensorProductMapIso {K K' : InvertibleSheaf X} (e : L ≅ K) (e' : L' ≅ K') (n : ℕ) :
    tensorProduct L L' n ⋙ (Root.mapIso (e ⊗ᵢ e') n).functor ≅
      (Root.mapIso e n).functor.prod (Root.mapIso e' n).functor ⋙ tensorProduct K K' n :=
  Root.natIsoMk (fun _ ↦ Iso.refl _)
    (fun R ↦ by
      dsimp only [Functor.comp_obj, Functor.prod_obj]
      rw [Root.mapIso_powerIso, tensorProduct_obj_powerIso, tensorProduct_obj_powerIso,
        Root.mapIso_powerIso, Root.mapIso_powerIso]
      refine (GLCinLean.CategoryTheory.tensorPowMapIso_refl_trans n _).trans ?_
      apply Iso.ext
      change δ (tensorPowFunctor (InvertibleSheaf X) n) R.1.lineBundle R.2.lineBundle ≫
          ((R.1.powerIso.hom ≫ e.hom) ⊗ₘ (R.2.powerIso.hom ≫ e'.hom)) =
        (δ (tensorPowFunctor (InvertibleSheaf X) n) R.1.lineBundle R.2.lineBundle ≫
          (R.1.powerIso.hom ⊗ₘ R.2.powerIso.hom)) ≫ (e.hom ⊗ₘ e'.hom)
      rw [Category.assoc, tensorHom_comp_tensorHom])
    (fun R S f ↦ by
      dsimp only [Functor.comp_map, Functor.comp_obj, Functor.prod_map, Functor.prod_obj]
      rw [mapIso_functor_map_left_iso, tensorProduct_map_left_iso, tensorProduct_map_left_iso,
        mapIso_functor_map_left_iso, mapIso_functor_map_left_iso]
      apply Iso.ext
      change (f.1.left.iso.hom ⊗ₘ f.2.left.iso.hom) ≫ 𝟙 _ =
        𝟙 _ ≫ (f.1.left.iso.hom ⊗ₘ f.2.left.iso.hom)
      rw [Category.comp_id, Category.id_comp])

@[simp]
lemma tensorProductMapIso_hom_app_left_iso {K K' : InvertibleSheaf X} (e : L ≅ K) (e' : L' ≅ K')
    (R : Root L n × Root L' n) :
    ((tensorProductMapIso e e' n).hom.app R).left.iso = Iso.refl _ :=
  Root.natIsoMk_hom_app_left_iso _ _ _ _

/-- **The tensor product of roots is associative.** The natural isomorphism, for roots (M, φ),
(M', φ') and (M'', φ'') of `L`, `L'` and `L''`, from ((M, φ) ⊗ (M', φ')) ⊗ (M'', φ''),
carried to a root of `L ⊗ (L' ⊗ L'')` along the associator of `L`, `L'` and `L''`, to
(M, φ) ⊗ ((M', φ') ⊗ (M'', φ'')); its underlying isomorphism is the associator of M, M' and
M'' (`tensorProductAssociator_hom_app_left_iso`). -/
def tensorProductAssociator (L L' L'' : InvertibleSheaf X) (n : ℕ) :
    (tensorProduct L L' n).prod (𝟭 (Root L'' n)) ⋙ tensorProduct (L ⊗ L') L'' n ⋙
        (Root.mapIso (α_ L L' L'') n).functor ≅
      prod.associator _ _ _ ⋙ (𝟭 (Root L n)).prod (tensorProduct L' L'' n) ⋙
        tensorProduct L (L' ⊗ L'') n :=
  Root.natIsoMk (fun R ↦ α_ R.1.1.lineBundle R.1.2.lineBundle R.2.lineBundle)
    (fun R ↦ by
      dsimp only [Functor.comp_obj, Functor.prod_obj, Functor.id_obj, prod.associator_obj,
        tensorProduct_obj_lineBundle, Root.mapIso_lineBundle, tensorProduct_obj_powerIso]
      rw [Root.mapIso_powerIso]
      have := Functor.Monoidal.mapIso_associator_trans (tensorPowFunctor (InvertibleSheaf X) n)
        R.1.1.powerIso R.1.2.powerIso R.2.powerIso
      rwa [tensorPowFunctor_mapIso] at this)
    (fun _ _ f ↦ by ext; simp)

@[simp]
lemma tensorProductAssociator_hom_app_left_iso (R : (Root L n × Root L' n) × Root L'' n) :
    ((tensorProductAssociator L L' L'' n).hom.app R).left.iso =
      α_ R.1.1.lineBundle R.1.2.lineBundle R.2.lineBundle :=
  Root.natIsoMk_hom_app_left_iso _ _ _ _

/-- **The unit root.** The n-th root (𝟙, 𝟙^{⊗n} ≅ 𝟙) of the unit 𝟙 of the monoidal
category `InvertibleSheaf X`, with `TauCeti.tensorPowUnitIso n`, the inverse unit comparison of the
tensor power functor (`GLCinLean.CategoryTheory.tensorPowFunctor_εIso`). It is the unit of the
tensor product of roots, and it is the trivial root of 𝒪 (`trivialIsoUnit`). -/
abbrev unit (X : Scheme.{u}) (n : ℕ) : Root (𝟙_ (InvertibleSheaf X)) n :=
  Root.mk (𝟙_ _) (TauCeti.tensorPowUnitIso n)

/-- **The unit root is the trivial root.** The isomorphism from the trivial root
(𝒪, 𝒪^{⊗n} ≅ 𝒪) of Tau Ceti (`TauCeti.AlgebraicGeometry.LineBundle.Root.trivial X n`), carried
to a root of 𝟙 along `InvertibleSheaf.trivialIsoTensorUnit X` : 𝒪 ≅ 𝟙, to the unit root; its
underlying isomorphism is `InvertibleSheaf.trivialIsoTensorUnit X`. -/
def trivialIsoUnit (X : Scheme.{u}) (n : ℕ) :
    (Root.mapIso (InvertibleSheaf.trivialIsoTensorUnit X) n).functor.obj (Root.trivial X n) ≅
      unit X n :=
  Root.isoMk (InvertibleSheaf.trivialIsoTensorUnit X) (by
    rw [Root.mapIso_powerIso]
    ext
    simp [InvertibleSheaf.tensorPowTrivialIso_def])

/-- **The unit root is a left unit.** The natural isomorphism, for a root (M, φ) of `L`, from
`unit X n` ⊗ (M, φ), carried to a root of `L` along the left unitor of `L`, to (M, φ); its
underlying isomorphism is the left unitor of M. -/
def tensorProductLeftUnitor (L : InvertibleSheaf X) (n : ℕ) :
    Prod.sectR (unit X n) (Root L n) ⋙ tensorProduct _ L n ⋙
        (Root.mapIso (λ_ L) n).functor ≅ 𝟭 (Root L n) :=
  Root.natIsoMk (fun R ↦ λ_ R.lineBundle)
    (fun R ↦ by
      dsimp only [Functor.comp_obj, Prod.sectR_obj, Functor.id_obj,
        tensorProduct_obj_lineBundle, Root.mapIso_lineBundle, tensorProduct_obj_powerIso]
      rw [Root.mapIso_powerIso]
      have := Functor.Monoidal.mapIso_leftUnitor_trans (tensorPowFunctor (InvertibleSheaf X) n)
        R.powerIso
      rwa [tensorPowFunctor_mapIso, GLCinLean.CategoryTheory.tensorPowFunctor_εIso,
        Iso.symm_symm_eq] at this)
    (fun _ _ f ↦ by
      dsimp only [Functor.comp_map, Functor.comp_obj, Prod.sectR_map, Prod.sectR_obj,
        Functor.id_map, Functor.id_obj]
      rw [mapIso_functor_map_left_iso, tensorProduct_map_left_iso]
      apply Iso.ext
      change (𝟙 _ ⊗ₘ f.left.iso.hom) ≫ (λ_ _).hom = (λ_ _).hom ≫ f.left.iso.hom
      rw [id_tensorHom, leftUnitor_naturality])

/-- **The unit root is a right unit.** The natural isomorphism, for a root (M, φ) of `L`, from
(M, φ) ⊗ `unit X n`, carried to a root of `L` along the right unitor of `L`, to (M, φ); its
underlying isomorphism is the right unitor of M. -/
def tensorProductRightUnitor (L : InvertibleSheaf X) (n : ℕ) :
    Prod.sectL (Root L n) (unit X n) ⋙ tensorProduct L _ n ⋙
        (Root.mapIso (ρ_ L) n).functor ≅ 𝟭 (Root L n) :=
  Root.natIsoMk (fun R ↦ ρ_ R.lineBundle)
    (fun R ↦ by
      dsimp only [Functor.comp_obj, Prod.sectL_obj, Functor.id_obj,
        tensorProduct_obj_lineBundle, Root.mapIso_lineBundle, tensorProduct_obj_powerIso]
      rw [Root.mapIso_powerIso]
      have := Functor.Monoidal.mapIso_rightUnitor_trans (tensorPowFunctor (InvertibleSheaf X) n)
        R.powerIso
      rwa [tensorPowFunctor_mapIso, GLCinLean.CategoryTheory.tensorPowFunctor_εIso,
        Iso.symm_symm_eq] at this)
    (fun _ _ f ↦ by
      dsimp only [Functor.comp_map, Functor.comp_obj, Prod.sectL_map, Prod.sectL_obj,
        Functor.id_map, Functor.id_obj]
      rw [mapIso_functor_map_left_iso, tensorProduct_map_left_iso]
      apply Iso.ext
      change (f.left.iso.hom ⊗ₘ 𝟙 _) ≫ (ρ_ _).hom = (ρ_ _).hom ≫ f.left.iso.hom
      rw [tensorHom_id, rightUnitor_naturality])

/-- **The tensor product of roots is commutative.** The natural isomorphism, for roots (M, φ)
and (M', φ') of `L` and `L'`, from (M, φ) ⊗ (M', φ'), carried to a root of `L' ⊗ L` along the
braiding of `L` and `L'`, to (M', φ') ⊗ (M, φ); its underlying isomorphism is the braiding of
M and M'. -/
def tensorProductBraiding (L L' : InvertibleSheaf X) (n : ℕ) :
    tensorProduct L L' n ⋙ (Root.mapIso (β_ L L') n).functor ≅
      CategoryTheory.Prod.swap _ _ ⋙ tensorProduct L' L n :=
  Root.natIsoMk (fun R ↦ β_ R.1.lineBundle R.2.lineBundle)
    (fun R ↦ by
      dsimp only [Functor.comp_obj, CategoryTheory.Prod.swap_obj, tensorProduct_obj_lineBundle,
        Root.mapIso_lineBundle, tensorProduct_obj_powerIso]
      rw [Root.mapIso_powerIso]
      have := Functor.Monoidal.mapIso_braiding_trans (tensorPowFunctor (InvertibleSheaf X) n)
        R.1.powerIso R.2.powerIso
      rwa [tensorPowFunctor_mapIso] at this)
    (fun _ _ f ↦ by
      dsimp only [Functor.comp_map, Functor.comp_obj, CategoryTheory.Prod.swap_map,
        CategoryTheory.Prod.swap_obj]
      rw [mapIso_functor_map_left_iso, tensorProduct_map_left_iso, tensorProduct_map_left_iso]
      apply Iso.ext
      change (f.1.left.iso.hom ⊗ₘ f.2.left.iso.hom) ≫ (β_ _ _).hom =
        (β_ _ _).hom ≫ (f.2.left.iso.hom ⊗ₘ f.1.left.iso.hom)
      exact BraidedCategory.braiding_naturality _ _)

/-! ### The dual of a root -/

/-- The isomorphism ψ : (M⁻¹)^{⊗n} ≅ L⁻¹ of the dual of a root (M, φ) of `L`, where
M⁻¹ and L⁻¹ are the duals `InvertibleSheaf.dual`. It is the unique isomorphism for which
φ ⊗ ψ : M^{⊗n} ⊗ (M⁻¹)^{⊗n} ≅ L ⊗ L⁻¹ followed by the evaluation L ⊗ L⁻¹ ≅ 𝟙 is the
isomorphism M^{⊗n} ⊗ (M⁻¹)^{⊗n} ≅ 𝟙 that the tensor power functor makes of the evaluation
M ⊗ M⁻¹ ≅ 𝟙 (`tensorHom_dualPowerIso_hom_comp` and `eq_dualPowerIso`). It is the preimage
under the fully faithful functor `L ⊗ -` of the isomorphism
L ⊗ (M⁻¹)^{⊗n} ≅ M^{⊗n} ⊗ (M⁻¹)^{⊗n} ≅ 𝟙 ≅ L ⊗ L⁻¹. It is defined by this property and
not by a formula through the braiding and `GLCinLean.CategoryTheory.tensorPowInverseIso`: such a
formula has the property only up to the symmetry of M^{⊗n} ⊗ M^{⊗n}, which Tau Ceti does not
show to be the identity for an invertible sheaf. -/
def dualPowerIso (R : Root L n) :
    TauCeti.tensorPow (InvertibleSheaf.dual R.lineBundle) n ≅ InvertibleSheaf.dual L :=
  (fullyFaithfulTensorLeft L).preimageIso
    (whiskerRightIso R.powerIso.symm _ ≪≫
      tensorPowTensorIsoUnit (tensorDualIsoTensorUnit R.lineBundle) n ≪≫
      (tensorDualIsoTensorUnit L).symm)

/-- The property that defines `dualPowerIso R`. -/
@[reassoc]
lemma tensorHom_dualPowerIso_hom_comp (R : Root L n) :
    (R.powerIso.hom ⊗ₘ (dualPowerIso R).hom) ≫ (tensorDualIsoTensorUnit L).hom =
      (tensorPowTensorIsoUnit (tensorDualIsoTensorUnit R.lineBundle) n).hom := by
  have : L ◁ (fullyFaithfulTensorLeft L).preimage
      (whiskerRightIso R.powerIso.symm _ ≪≫
        tensorPowTensorIsoUnit (tensorDualIsoTensorUnit R.lineBundle) n ≪≫
        (tensorDualIsoTensorUnit L).symm).hom = _ :=
    (fullyFaithfulTensorLeft L).map_preimage _
  rw [tensorHom_def, dualPowerIso, Functor.FullyFaithful.preimageIso_hom, Category.assoc, this]
  simp only [Iso.trans_hom, whiskerRightIso_hom, Iso.symm_hom, Category.assoc, Iso.inv_hom_id,
    Category.comp_id, hom_inv_whiskerRight_assoc]

/-- `dualPowerIso R` is the only isomorphism with its defining property. -/
lemma eq_dualPowerIso (R : Root L n)
    (ψ : TauCeti.tensorPow (InvertibleSheaf.dual R.lineBundle) n ≅ InvertibleSheaf.dual L)
    (h : (R.powerIso.hom ⊗ₘ ψ.hom) ≫ (tensorDualIsoTensorUnit L).hom =
      (tensorPowTensorIsoUnit (tensorDualIsoTensorUnit R.lineBundle) n).hom) :
    ψ = dualPowerIso R := by
  apply Iso.ext
  apply (fullyFaithfulTensorLeft L).map_injective
  have hl (g : TauCeti.tensorPow (InvertibleSheaf.dual R.lineBundle) n ⟶ InvertibleSheaf.dual L) :
      (tensorLeft L).map g = L ◁ g :=
    rfl
  rw [hl, hl, ← cancel_epi (R.powerIso.hom ▷ _), ← cancel_mono (tensorDualIsoTensorUnit L).hom,
    Category.assoc, Category.assoc, ← tensorHom_def_assoc, ← tensorHom_def_assoc, h,
    tensorHom_dualPowerIso_hom_comp]

/-- **The dual of n-th roots.** For an invertible sheaf `L` on `X` and `n : ℕ`, the functor from
the n-th roots of `L` to the n-th roots of the dual L⁻¹ (`InvertibleSheaf.dual L`): it
sends a root (M, φ) to (M⁻¹, `dualPowerIso` of (M, φ)) and an arrow of roots ρ : M ≅ M₁ to
its dual `InvertibleSheaf.dualCongr ρ`. The evaluation M ⊗ M⁻¹ ≅ 𝟙 is an isomorphism of roots
from the tensor product of (M, φ) and its dual to the unit root over L ⊗ L⁻¹ ≅ 𝟙
(`tensorDualIso`). The functor compares the roots of `L` with the roots of L⁻¹; this is what an
equivalence of the inverse of the gerbe L^{1/n} of [GLys] §1.4.2 with the gerbe (L⁻¹)^{1/n}
needs. [GLys] does not state it. -/
def dual (L : InvertibleSheaf X) (n : ℕ) : Root L n ⥤ Root (InvertibleSheaf.dual L) n where
  obj R := Root.mk (InvertibleSheaf.dual R.lineBundle) (dualPowerIso R)
  map {R S} f := Root.homMk (InvertibleSheaf.dualCongr f.left.iso) (by
    rw [Root.powerIso_mk, Root.powerIso_mk]
    apply eq_dualPowerIso
    have hw := congrArg Iso.hom (Root.arrow_w f)
    simp only [Iso.trans_hom, TauCeti.tensorPowMapIso_hom] at hw ⊢
    rw [← hw, ← tensorHom_comp_tensorHom_assoc, tensorHom_dualPowerIso_hom_comp]
    have := μ_natural (tensorPowFunctor (InvertibleSheaf X) n) f.left.iso.hom
      (InvertibleSheaf.dualCongr f.left.iso).hom
    simp only [GLCinLean.CategoryTheory.tensorPowTensorIsoUnit_hom]
    rw [reassoc_of% this, ← TauCeti.tensorPowMap_comp_assoc,
      GLCinLean.InvertibleSheaf.tensorHom_dualCongr_hom_comp_tensorDualIsoTensorUnit_hom])
  map_id R := Root.hom_ext (by simp)
  map_comp f g := Root.hom_ext (by simp [GLCinLean.InvertibleSheaf.dualCongr_trans])

@[simp]
lemma dual_obj_lineBundle (R : Root L n) :
    ((dual L n).obj R).lineBundle = InvertibleSheaf.dual R.lineBundle := rfl

@[simp]
lemma dual_obj_powerIso (R : Root L n) : ((dual L n).obj R).powerIso = dualPowerIso R :=
  Root.powerIso_mk _ _

@[simp]
lemma dual_map_left_iso {R S : Root L n} (f : R ⟶ S) :
    ((dual L n).map f).left.iso = InvertibleSheaf.dualCongr f.left.iso :=
  Root.homMk_left_iso _ _

/-- **A root tensored with its dual is the unit root.** The natural isomorphism, for a root
(M, φ) of `L`, from the tensor product of (M, φ) and its dual, carried to a root of 𝟙 along the
evaluation L ⊗ L⁻¹ ≅ 𝟙, to the unit root; its underlying isomorphism is the evaluation
M ⊗ M⁻¹ ≅ 𝟙. -/
def tensorDualIso (L : InvertibleSheaf X) (n : ℕ) :
    (𝟭 (Root L n)).prod' (dual L n) ⋙ tensorProduct L (InvertibleSheaf.dual L) n ⋙
        (Root.mapIso (tensorDualIsoTensorUnit L) n).functor ≅
      (Functor.const (Root L n)).obj (unit X n) :=
  Root.natIsoMk (fun R ↦ tensorDualIsoTensorUnit R.lineBundle)
    (fun R ↦ by
      dsimp only [Functor.comp_obj, Functor.prod'_obj, Functor.id_obj, Functor.const_obj_obj,
        tensorProduct_obj_lineBundle, Root.mapIso_lineBundle, dual_obj_lineBundle]
      rw [Root.mapIso_powerIso, tensorProduct_obj_powerIso, dual_obj_powerIso, Root.powerIso_mk]
      apply Iso.ext
      change (TauCeti.tensorPowMapIso (tensorDualIsoTensorUnit R.lineBundle) n).hom ≫
          (TauCeti.tensorPowUnitIso n).hom =
        (δ (tensorPowFunctor (InvertibleSheaf X) n) R.lineBundle
            (InvertibleSheaf.dual R.lineBundle) ≫ (R.powerIso.hom ⊗ₘ (dualPowerIso R).hom)) ≫
          (tensorDualIsoTensorUnit L).hom
      rw [Category.assoc, tensorHom_dualPowerIso_hom_comp]
      simp [GLCinLean.CategoryTheory.tensorPowFunctor_η])
    (fun R S f ↦ by
      dsimp only [Functor.comp_map, Functor.comp_obj, Functor.prod'_map, Functor.prod'_obj,
        Functor.id_map, Functor.id_obj, Functor.const_obj_map, Functor.const_obj_obj]
      rw [mapIso_functor_map_left_iso, tensorProduct_map_left_iso, dual_map_left_iso]
      apply Iso.ext
      change (f.left.iso.hom ⊗ₘ (InvertibleSheaf.dualCongr f.left.iso).hom) ≫
          (tensorDualIsoTensorUnit _).hom = (tensorDualIsoTensorUnit _).hom ≫ 𝟙 _
      rw [Category.comp_id,
        GLCinLean.InvertibleSheaf.tensorHom_dualCongr_hom_comp_tensorDualIsoTensorUnit_hom])

/-- The dual of a root (M, φ), carried along an isomorphism `e : L ≅ K`, has the isomorphism
`dualPowerIso` of (M, φ) followed by the dual of `e`. -/
lemma dualPowerIso_mapIso_functor_obj {K : InvertibleSheaf X} (e : L ≅ K) (R : Root L n) :
    dualPowerIso ((Root.mapIso e n).functor.obj R) =
      dualPowerIso R ≪≫ InvertibleSheaf.dualCongr e := by
  refine (eq_dualPowerIso ((Root.mapIso e n).functor.obj R)
    (dualPowerIso R ≪≫ InvertibleSheaf.dualCongr e) ?_).symm
  change ((R.powerIso.hom ≫ e.hom) ⊗ₘ ((dualPowerIso R).hom ≫ (InvertibleSheaf.dualCongr e).hom)) ≫
      (tensorDualIsoTensorUnit K).hom = _
  rw [← tensorHom_comp_tensorHom, Category.assoc,
    GLCinLean.InvertibleSheaf.tensorHom_dualCongr_hom_comp_tensorDualIsoTensorUnit_hom,
    tensorHom_dualPowerIso_hom_comp]
  rfl

/-- **The dual commutes with the change of the invertible sheaf.** For an isomorphism `e : L ≅ K`
of invertible sheaves, the natural isomorphism from the dual of a root (M, φ) of `L` carried
along `e` to a root of `K`, to the dual of (M, φ) carried along the dual
`InvertibleSheaf.dualCongr e` : L⁻¹ ≅ K⁻¹ of `e`; its underlying isomorphism is the identity
of M⁻¹. -/
def mapIsoCompDualIso {K : InvertibleSheaf X} (e : L ≅ K) (n : ℕ) :
    (Root.mapIso e n).functor ⋙ dual K n ≅
      dual L n ⋙ (Root.mapIso (InvertibleSheaf.dualCongr e) n).functor :=
  Root.natIsoMk (fun R ↦ Iso.refl _)
    (fun R ↦ by
      dsimp only [Functor.comp_obj]
      rw [Root.mapIso_powerIso, dual_obj_powerIso, dual_obj_powerIso,
        dualPowerIso_mapIso_functor_obj]
      exact GLCinLean.CategoryTheory.tensorPowMapIso_refl_trans n _)
    (fun R S f ↦ by
      dsimp only [Functor.comp_map, Functor.comp_obj]
      rw [mapIso_functor_map_left_iso, dual_map_left_iso, dual_map_left_iso,
        mapIso_functor_map_left_iso]
      apply Iso.ext
      change (InvertibleSheaf.dualCongr f.left.iso).hom ≫ 𝟙 _ =
        𝟙 _ ≫ (InvertibleSheaf.dualCongr f.left.iso).hom
      rw [Category.comp_id, Category.id_comp])

/-! ### The twist by a root of 𝒪 -/

/-- **The twist of roots.** For an invertible sheaf `L` on `X` and `n : ℕ`, the functor that twists
an n-th root (M, φ) of `L` by an n-th root (N, χ) of the trivial sheaf 𝒪
(`InvertibleSheaf.trivial X`): their tensor product, a root of L ⊗ 𝒪, carried to a root of `L`
along L ⊗ 𝒪 ≅ L ⊗ 𝟙 ≅ L, made of `InvertibleSheaf.trivialIsoTensorUnit X` and the right unitor.
The twist by the trivial root is the identity up to isomorphism (`twistTrivialIso`), and any two
roots of `L` differ by a twist (`twistDifferenceIso`). This is the action of the n-th roots of
𝒪 on the gerbe L^{1/n} of [GLys] §1.4.2, by which a root of `L` trivializes L^{1/n}
([GLys] §1.4.2 and Remark 1.4.3). -/
def twist (L : InvertibleSheaf X) (n : ℕ) :
    Root L n × Root (InvertibleSheaf.trivial X) n ⥤ Root L n :=
  tensorProduct L (InvertibleSheaf.trivial X) n ⋙
    (Root.mapIso (whiskerLeftIso L (InvertibleSheaf.trivialIsoTensorUnit X) ≪≫ ρ_ L) n).functor

@[simp]
lemma twist_obj_lineBundle (R : Root L n × Root (InvertibleSheaf.trivial X) n) :
    ((twist L n).obj R).lineBundle = R.1.lineBundle ⊗ R.2.lineBundle := rfl

lemma twist_obj_powerIso (R : Root L n × Root (InvertibleSheaf.trivial X) n) :
    ((twist L n).obj R).powerIso =
      ((Functor.Monoidal.μIso (tensorPowFunctor (InvertibleSheaf X) n) _ _).symm ≪≫
        (R.1.powerIso ⊗ᵢ R.2.powerIso)) ≪≫
          (whiskerLeftIso L (InvertibleSheaf.trivialIsoTensorUnit X) ≪≫ ρ_ L) :=
  Root.mapIso_powerIso _ _ _

@[simp]
lemma twist_map_left_iso {R S : Root L n × Root (InvertibleSheaf.trivial X) n} (f : R ⟶ S) :
    ((twist L n).map f).left.iso = f.1.left.iso ⊗ᵢ f.2.left.iso :=
  Root.homMk_left_iso _ _

/-- **The twist commutes with the change of the invertible sheaf.** For an isomorphism
`e : L ≅ K` of invertible sheaves, the natural isomorphism, for a root (M, φ) of `L` and a root
(N, χ) of 𝒪, from the twist of (M, φ) by (N, χ) carried along `e`, to the twist of
(M, φ) carried along `e` by (N, χ); its underlying isomorphism is the identity of M ⊗ N. -/
def twistMapIso {K : InvertibleSheaf X} (e : L ≅ K) (n : ℕ) :
    twist L n ⋙ (Root.mapIso e n).functor ≅ (Root.mapIso e n).functor.prod (𝟭 _) ⋙ twist K n :=
  Root.natIsoMk (fun _ ↦ Iso.refl _)
    (fun R ↦ by
      dsimp only [Functor.comp_obj, Functor.prod_obj, Functor.id_obj]
      rw [Root.mapIso_powerIso, twist_obj_powerIso, twist_obj_powerIso, Root.mapIso_powerIso]
      refine (GLCinLean.CategoryTheory.tensorPowMapIso_refl_trans n _).trans ?_
      apply Iso.ext
      change δ (tensorPowFunctor (InvertibleSheaf X) n) R.1.lineBundle R.2.lineBundle ≫
          ((R.1.powerIso.hom ≫ e.hom) ⊗ₘ R.2.powerIso.hom) ≫
            K ◁ (InvertibleSheaf.trivialIsoTensorUnit X).hom ≫ (ρ_ K).hom =
        ((δ (tensorPowFunctor (InvertibleSheaf X) n) R.1.lineBundle R.2.lineBundle ≫
          (R.1.powerIso.hom ⊗ₘ R.2.powerIso.hom)) ≫
            L ◁ (InvertibleSheaf.trivialIsoTensorUnit X).hom ≫ (ρ_ L).hom) ≫ e.hom
      simp only [Category.assoc]
      rw [← rightUnitor_naturality, whisker_exchange_assoc, ← tensorHom_id,
        tensorHom_comp_tensorHom_assoc, Category.comp_id])
    (fun R S f ↦ by
      dsimp only [Functor.comp_map, Functor.comp_obj, Functor.prod_map, Functor.prod_obj,
        Functor.id_map, Functor.id_obj]
      rw [mapIso_functor_map_left_iso, twist_map_left_iso, twist_map_left_iso,
        mapIso_functor_map_left_iso]
      apply Iso.ext
      change (f.1.left.iso.hom ⊗ₘ f.2.left.iso.hom) ≫ 𝟙 _ =
        𝟙 _ ≫ (f.1.left.iso.hom ⊗ₘ f.2.left.iso.hom)
      rw [Category.comp_id, Category.id_comp])

@[simp]
lemma twistMapIso_hom_app_left_iso {K : InvertibleSheaf X} (e : L ≅ K)
    (R : Root L n × Root (InvertibleSheaf.trivial X) n) :
    ((twistMapIso e n).hom.app R).left.iso = Iso.refl _ :=
  Root.natIsoMk_hom_app_left_iso _ _ _ _

/-- **The twist by the trivial root.** The isomorphism from the twist of a root (M, φ) of `L` by
the trivial root (𝒪, 𝒪^{⊗n} ≅ 𝒪) of Tau Ceti to (M, φ); its underlying isomorphism is
M ⊗ 𝒪 ≅ M ⊗ 𝟙 ≅ M. -/
def twistTrivialIso (R : Root L n) : (twist L n).obj (R, Root.trivial X n) ≅ R :=
  Root.isoMk (whiskerLeftIso R.lineBundle (InvertibleSheaf.trivialIsoTensorUnit X) ≪≫
      ρ_ R.lineBundle) (by
    rw [twist_obj_powerIso, Root.powerIso_mk, InvertibleSheaf.tensorPowTrivialIso_def]
    have hρ := congrArg Iso.hom (Functor.Monoidal.mapIso_rightUnitor_trans
      (tensorPowFunctor (InvertibleSheaf X) n) R.powerIso)
    have hδ := δ_natural (tensorPowFunctor (InvertibleSheaf X) n) (𝟙 R.lineBundle)
      (InvertibleSheaf.trivialIsoTensorUnit X).hom
    rw [GLCinLean.CategoryTheory.tensorPowFunctor_εIso, Iso.symm_symm_eq] at hρ
    apply Iso.ext
    simp only [Iso.trans_hom, Iso.symm_hom, Functor.mapIso_hom, tensorIso_hom,
      Functor.Monoidal.μIso_inv, whiskerLeftIso_hom, TauCeti.tensorPowMapIso_hom,
      Category.assoc] at hρ hδ ⊢
    change TauCeti.tensorPowMap (R.lineBundle ◁ (InvertibleSheaf.trivialIsoTensorUnit X).hom ≫
          (ρ_ R.lineBundle).hom) n ≫ R.powerIso.hom =
        δ (tensorPowFunctor (InvertibleSheaf X) n) R.lineBundle (InvertibleSheaf.trivial X) ≫
          (R.powerIso.hom ⊗ₘ TauCeti.tensorPowMap (InvertibleSheaf.trivialIsoTensorUnit X).hom n ≫
            (TauCeti.tensorPowUnitIso n).hom ≫ (InvertibleSheaf.trivialIsoTensorUnit X).inv) ≫
          L ◁ (InvertibleSheaf.trivialIsoTensorUnit X).hom ≫ (ρ_ L).hom
    rw [TauCeti.tensorPowMap_comp_assoc, hρ, ← id_tensorHom,
      ← reassoc_of% hδ, TauCeti.tensorPowMap_id, tensorHom_comp_tensorHom_assoc, ← id_tensorHom,
      tensorHom_comp_tensorHom_assoc]
    simp)

/-! ### The comparison of two roots of the same invertible sheaf -/

/-- The isomorphism χ : (M' ⊗ M⁻¹)^{⊗n} ≅ 𝒪 for two n-th roots (M, φ) and (M', φ') of
the same `L`. It is the unique isomorphism for which φ ⊗ χ : M^{⊗n} ⊗ (M' ⊗ M⁻¹)^{⊗n} ≅ L ⊗ 𝒪
followed by L ⊗ 𝒪 ≅ L ⊗ 𝟙 ≅ L is the tensor comparison
M^{⊗n} ⊗ (M' ⊗ M⁻¹)^{⊗n} ≅ (M ⊗ (M' ⊗ M⁻¹))^{⊗n}, followed by the n-th tensor power of
`GLCinLean.InvertibleSheaf.tensorTensorDualIso M M'` : M ⊗ (M' ⊗ M⁻¹) ≅ M' and by φ'
(`tensorHom_differencePowerIso_hom_comp` and `eq_differencePowerIso`). It is the preimage under the
fully faithful functor `L ⊗ -` of the corresponding isomorphism L ⊗ (M' ⊗ M⁻¹)^{⊗n} ≅ L ⊗ 𝒪.
It is defined by this property, not by the formula (φ' ⊗ ψ) ≫ (L ⊗ L⁻¹ ≅ 𝟙) with the
isomorphism ψ of the dual root, because the two agree only up to the symmetry of
M^{⊗n} ⊗ M^{⊗n}, which Tau Ceti does not show to be the identity for an invertible sheaf. -/
def differencePowerIso (R R' : Root L n) :
    TauCeti.tensorPow (R'.lineBundle ⊗ InvertibleSheaf.dual R.lineBundle) n ≅
      InvertibleSheaf.trivial X :=
  (fullyFaithfulTensorLeft L).preimageIso
    (whiskerRightIso R.powerIso.symm _ ≪≫
      Functor.Monoidal.μIso (tensorPowFunctor (InvertibleSheaf X) n) _ _ ≪≫
      TauCeti.tensorPowMapIso (tensorTensorDualIso R.lineBundle R'.lineBundle) n ≪≫
      R'.powerIso ≪≫ (ρ_ L).symm ≪≫
      whiskerLeftIso L (InvertibleSheaf.trivialIsoTensorUnit X).symm)

/-- The property that defines `differencePowerIso R R'`. -/
@[reassoc]
lemma tensorHom_differencePowerIso_hom_comp (R R' : Root L n) :
    (R.powerIso.hom ⊗ₘ (differencePowerIso R R').hom) ≫
        L ◁ (InvertibleSheaf.trivialIsoTensorUnit X).hom ≫ (ρ_ L).hom =
      μ (tensorPowFunctor (InvertibleSheaf X) n) R.lineBundle
          (R'.lineBundle ⊗ InvertibleSheaf.dual R.lineBundle) ≫
        TauCeti.tensorPowMap (tensorTensorDualIso R.lineBundle R'.lineBundle).hom n ≫
          R'.powerIso.hom := by
  have : L ◁ (fullyFaithfulTensorLeft L).preimage
      (whiskerRightIso R.powerIso.symm _ ≪≫
        Functor.Monoidal.μIso (tensorPowFunctor (InvertibleSheaf X) n) _ _ ≪≫
        TauCeti.tensorPowMapIso (tensorTensorDualIso R.lineBundle R'.lineBundle) n ≪≫
        R'.powerIso ≪≫ (ρ_ L).symm ≪≫
        whiskerLeftIso L (InvertibleSheaf.trivialIsoTensorUnit X).symm).hom = _ :=
    (fullyFaithfulTensorLeft L).map_preimage _
  rw [tensorHom_def, differencePowerIso, Functor.FullyFaithful.preimageIso_hom, Category.assoc,
    reassoc_of% this]
  simp only [Iso.trans_hom, whiskerRightIso_hom, whiskerLeftIso_hom, Iso.symm_hom,
    Functor.Monoidal.μIso_hom, TauCeti.tensorPowMapIso_hom, Category.assoc,
    hom_inv_whiskerRight_assoc, whiskerLeft_inv_hom_assoc, Iso.inv_hom_id, Category.comp_id]

/-- `differencePowerIso R R'` is the only isomorphism with its defining property. -/
lemma eq_differencePowerIso (R R' : Root L n)
    (χ : TauCeti.tensorPow (R'.lineBundle ⊗ InvertibleSheaf.dual R.lineBundle) n ≅
      InvertibleSheaf.trivial X)
    (h : (R.powerIso.hom ⊗ₘ χ.hom) ≫ L ◁ (InvertibleSheaf.trivialIsoTensorUnit X).hom ≫
        (ρ_ L).hom =
      μ (tensorPowFunctor (InvertibleSheaf X) n) R.lineBundle
          (R'.lineBundle ⊗ InvertibleSheaf.dual R.lineBundle) ≫
        TauCeti.tensorPowMap (tensorTensorDualIso R.lineBundle R'.lineBundle).hom n ≫
          R'.powerIso.hom) :
    χ = differencePowerIso R R' := by
  apply Iso.ext
  apply (fullyFaithfulTensorLeft L).map_injective
  have hl (g : TauCeti.tensorPow (R'.lineBundle ⊗ InvertibleSheaf.dual R.lineBundle) n ⟶
      InvertibleSheaf.trivial X) : (tensorLeft L).map g = L ◁ g :=
    rfl
  rw [hl, hl, ← cancel_epi (R.powerIso.hom ▷ _),
    ← cancel_mono (L ◁ (InvertibleSheaf.trivialIsoTensorUnit X).hom ≫ (ρ_ L).hom),
    Category.assoc, Category.assoc, ← tensorHom_def_assoc, ← tensorHom_def_assoc, h,
    tensorHom_differencePowerIso_hom_comp]

/-- **The difference of two roots.** For two n-th roots (M, φ) and (M', φ') of the same
invertible sheaf `L`, the n-th root (M' ⊗ M⁻¹, `differencePowerIso` of (M, φ) and (M', φ')) of the
trivial sheaf 𝒪. The twist of (M, φ) by it is (M', φ') (`twistDifferenceIso`), as the
trivialization of the gerbe L^{1/n} by a root of `L` in [GLys] §1.4.2 needs. -/
def difference (R R' : Root L n) : Root (InvertibleSheaf.trivial X) n :=
  Root.mk (R'.lineBundle ⊗ InvertibleSheaf.dual R.lineBundle) (differencePowerIso R R')

@[simp]
lemma difference_lineBundle (R R' : Root L n) :
    (difference R R').lineBundle = R'.lineBundle ⊗ InvertibleSheaf.dual R.lineBundle := rfl

@[simp]
lemma difference_powerIso (R R' : Root L n) :
    (difference R R').powerIso = differencePowerIso R R' :=
  Root.powerIso_mk _ _

/-- **Two roots of the same invertible sheaf differ by a twist.** For two n-th roots (M, φ)
and (M', φ') of `L`, the isomorphism from the twist of (M, φ) by the `difference` of (M, φ) and
(M', φ') to (M', φ'); its underlying isomorphism is
`GLCinLean.InvertibleSheaf.tensorTensorDualIso M M'` : M ⊗ (M' ⊗ M⁻¹) ≅ M'. -/
def twistDifferenceIso (R R' : Root L n) : (twist L n).obj (R, difference R R') ≅ R' :=
  Root.isoMk (tensorTensorDualIso R.lineBundle R'.lineBundle) (by
    rw [twist_obj_powerIso]
    dsimp only
    rw [difference_powerIso]
    apply Iso.ext
    change (TauCeti.tensorPowMapIso (tensorTensorDualIso R.lineBundle R'.lineBundle) n).hom ≫
        R'.powerIso.hom =
      (δ (tensorPowFunctor (InvertibleSheaf X) n) R.lineBundle
          (R'.lineBundle ⊗ InvertibleSheaf.dual R.lineBundle) ≫
        (R.powerIso.hom ⊗ₘ (differencePowerIso R R').hom)) ≫
        L ◁ (InvertibleSheaf.trivialIsoTensorUnit X).hom ≫ (ρ_ L).hom
    rw [Category.assoc, tensorHom_differencePowerIso_hom_comp, Functor.Monoidal.δ_μ_assoc,
      TauCeti.tensorPowMapIso_hom])

/-! ### The underlying isomorphisms -/

@[simp]
lemma trivialIsoUnit_hom_left_iso (X : Scheme.{u}) (n : ℕ) :
    (trivialIsoUnit X n).hom.left.iso = InvertibleSheaf.trivialIsoTensorUnit X :=
  Root.isoMk_hom_left_iso _ _

@[simp]
lemma tensorProductLeftUnitor_hom_app_left_iso (R : Root L n) :
    ((tensorProductLeftUnitor L n).hom.app R).left.iso = λ_ R.lineBundle :=
  Root.natIsoMk_hom_app_left_iso _ _ _ _

@[simp]
lemma tensorProductRightUnitor_hom_app_left_iso (R : Root L n) :
    ((tensorProductRightUnitor L n).hom.app R).left.iso = ρ_ R.lineBundle :=
  Root.natIsoMk_hom_app_left_iso _ _ _ _

@[simp]
lemma tensorProductBraiding_hom_app_left_iso (R : Root L n × Root L' n) :
    ((tensorProductBraiding L L' n).hom.app R).left.iso = β_ R.1.lineBundle R.2.lineBundle :=
  Root.natIsoMk_hom_app_left_iso _ _ _ _

@[simp]
lemma tensorDualIso_hom_app_left_iso (R : Root L n) :
    ((tensorDualIso L n).hom.app R).left.iso = tensorDualIsoTensorUnit R.lineBundle :=
  Root.natIsoMk_hom_app_left_iso _ _ _ _

@[simp]
lemma mapIsoCompDualIso_hom_app_left_iso {K : InvertibleSheaf X} (e : L ≅ K) (R : Root L n) :
    ((mapIsoCompDualIso e n).hom.app R).left.iso = Iso.refl _ :=
  Root.natIsoMk_hom_app_left_iso _ _ _ _

@[simp]
lemma twistTrivialIso_hom_left_iso (R : Root L n) :
    (twistTrivialIso R).hom.left.iso =
      whiskerLeftIso R.lineBundle (InvertibleSheaf.trivialIsoTensorUnit X) ≪≫ ρ_ R.lineBundle :=
  Root.isoMk_hom_left_iso _ _

@[simp]
lemma twistDifferenceIso_hom_left_iso (R R' : Root L n) :
    (twistDifferenceIso R R').hom.left.iso = tensorTensorDualIso R.lineBundle R'.lineBundle :=
  Root.isoMk_hom_left_iso _ _

/-! ### Examples -/

/-- For n = 0, the isomorphism of the tensor product of two roots (M, φ) and (M', φ') is
𝟙 ≅ 𝟙 ⊗ 𝟙 followed by φ ⊗ φ': the inverse tensor comparison of the 0-th tensor power is
the inverse left unitor of 𝟙. -/
example (R : Root L 0 × Root L' 0) :
    ((tensorProduct L L' 0).obj R).powerIso =
      (λ_ (𝟙_ (InvertibleSheaf X))).symm ≪≫ (R.1.powerIso ⊗ᵢ R.2.powerIso) := by
  ext1
  simp [tensorProduct_obj_powerIso]

/-- For n = 0, the defining property of the dual root (M⁻¹, ψ) of (M, φ) says that
φ ⊗ ψ : 𝟙 ⊗ 𝟙 ≅ L ⊗ L⁻¹, followed by the evaluation L ⊗ L⁻¹ ≅ 𝟙, is the left unitor
of 𝟙. -/
example (R : Root L 0) :
    (R.powerIso.hom ⊗ₘ ((dual L 0).obj R).powerIso.hom) ≫ (tensorDualIsoTensorUnit L).hom =
      (λ_ (𝟙_ (InvertibleSheaf X))).hom := by
  rw [dual_obj_powerIso, tensorHom_dualPowerIso_hom_comp]
  simp

/-- For n = 0, two roots (M, φ) and (M', φ') of `L` have isomorphisms φ, φ' : 𝟙 ≅ L, and
the isomorphism χ : 𝟙 ≅ 𝒪 of their difference satisfies (φ ⊗ χ) ≫ (L ⊗ 𝒪 ≅ L) = λ_𝟙 ≫ φ'. -/
example (R R' : Root L 0) :
    (R.powerIso.hom ⊗ₘ (difference R R').powerIso.hom) ≫
        L ◁ (InvertibleSheaf.trivialIsoTensorUnit X).hom ≫ (ρ_ L).hom =
      (λ_ (𝟙_ (InvertibleSheaf X))).hom ≫ R'.powerIso.hom := by
  rw [difference_powerIso, tensorHom_differencePowerIso_hom_comp]
  simp

end GLCinLean.LineBundle.Root

end
