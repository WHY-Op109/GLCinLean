/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5
-/
module

public import GLCinLean.AlgebraicGeometry.LineBundle.Dual
public import GLCinLean.AlgebraicGeometry.LineBundle.RootTensorProduct

/-!
# The dual of a root of an invertible sheaf

Let `X` be a scheme and `n` a natural number. The n-th roots (M, φ : M^{⊗n} ≅ L) of an invertible
sheaf `L` on `X` form the groupoid `TauCeti.AlgebraicGeometry.LineBundle.Root L n`, the values of
the gerbe L^{1/n} of [GLys] §1.4.2. This file gives the dual (M, φ)⁻¹ = (M⁻¹, ψ) of roots, a
functor Root L n ⥤ Root L⁻¹ n, which compares the roots of `L` with those of L⁻¹; [GLys] does not
state it. It also gives a natural isomorphism from (M, φ) ⊗ (M, φ)⁻¹, the tensor product of
`GLCinLean.AlgebraicGeometry.LineBundle.RootTensorProduct`, to the unit root over L ⊗ L⁻¹ ≅ 𝟙,
and the compatibility of the dual with the equivalence
`TauCeti.AlgebraicGeometry.LineBundle.Root.mapIso` of roots for an isomorphism `L ≅ K`.

The inverse of an invertible sheaf `L` is Tau Ceti's dual `InvertibleSheaf.dual L`, with the
isomorphism L ⊗ L⁻¹ ≅ 𝟙 given by evaluation
(`GLCinLean.InvertibleSheaf.tensorDualIsoTensorUnit`). The isomorphism ψ of the dual root is
defined by a property, not by a formula: it is the unique isomorphism for which φ ⊗ ψ followed
by L ⊗ L⁻¹ ≅ 𝟙 is the isomorphism M^{⊗n} ⊗ (M⁻¹)^{⊗n} ≅ 𝟙 that the tensor power
functor makes of M ⊗ M⁻¹ ≅ 𝟙 (`GLCinLean.CategoryTheory.tensorPowTensorIsoUnit`). It exists
and is unique because `L ⊗ -` is fully faithful
(`GLCinLean.InvertibleSheaf.fullyFaithfulTensorLeft`), by
`CategoryTheory.Functor.FullyFaithful.isoOfTensorIso`. A formula for ψ through the braiding has
this property only once one proves that the symmetry of M^{⊗n} ⊗ M^{⊗n} is the identity; the
definition by the property needs no such fact.

## Main definitions

* `GLCinLean.LineBundle.Root.dual L n`, with `dualPowerIso`, the natural isomorphism
  `tensorDualIso` with the unit root, and `mapIsoCompDualIso` for an isomorphism `L ≅ K`.

## Main statements

* `GLCinLean.LineBundle.Root.tensorHom_dualPowerIso_hom_comp`: the property that defines
  `dualPowerIso`.
* `GLCinLean.LineBundle.Root.eq_dualPowerIso`: `dualPowerIso` is the only isomorphism with this
  property.

## References

* [GLys] D. Gaitsgory and S. Lysenko, *Parameters and duality for the metaplectic geometric
  Langlands theory*, `arXiv:1608.00284v7`, §1.4.2.
-/

@[expose] public section

universe u

open CategoryTheory MonoidalCategory Functor.LaxMonoidal Functor.OplaxMonoidal
open _root_.AlgebraicGeometry TauCeti.AlgebraicGeometry

noncomputable section

namespace GLCinLean.LineBundle.Root

open TauCeti.AlgebraicGeometry.LineBundle (Root)
open GLCinLean.CategoryTheory (tensorPowFunctor tensorPowTensorIsoUnit)
open GLCinLean.InvertibleSheaf (tensorDualIsoTensorUnit fullyFaithfulTensorLeft)

variable {X : Scheme.{u}} {n : ℕ} {L L' L'' : InvertibleSheaf X}

/-! ### The dual of a root -/

/-- The isomorphism ψ : (M⁻¹)^{⊗n} ≅ L⁻¹ of the dual of a root (M, φ) of `L`, where
M⁻¹ and L⁻¹ are the duals `InvertibleSheaf.dual`. It is the unique isomorphism for which
φ ⊗ ψ : M^{⊗n} ⊗ (M⁻¹)^{⊗n} ≅ L ⊗ L⁻¹ followed by the evaluation L ⊗ L⁻¹ ≅ 𝟙 is the
isomorphism M^{⊗n} ⊗ (M⁻¹)^{⊗n} ≅ 𝟙 that the tensor power functor makes of the evaluation
M ⊗ M⁻¹ ≅ 𝟙 (`tensorHom_dualPowerIso_hom_comp` and `eq_dualPowerIso`). It is
`CategoryTheory.Functor.FullyFaithful.isoOfTensorIso` for the fully faithful functor `L ⊗ -`: the
preimage under `L ⊗ -` of the isomorphism L ⊗ (M⁻¹)^{⊗n} ≅ M^{⊗n} ⊗ (M⁻¹)^{⊗n} ≅ 𝟙 ≅ L ⊗ L⁻¹.
It is defined by this property, not by a formula through the braiding: such a formula has the
property only once one proves that the symmetry of M^{⊗n} ⊗ M^{⊗n} is the identity, and the
definition by the property needs no such fact. -/
def dualPowerIso (R : Root L n) :
    TauCeti.tensorPow (InvertibleSheaf.dual R.lineBundle) n ≅ InvertibleSheaf.dual L :=
  (fullyFaithfulTensorLeft L).isoOfTensorIso R.powerIso (tensorDualIsoTensorUnit L)
    (tensorPowTensorIsoUnit (tensorDualIsoTensorUnit R.lineBundle) n)

/-- The property that defines `dualPowerIso R`. -/
@[reassoc]
lemma tensorHom_dualPowerIso_hom_comp (R : Root L n) :
    (R.powerIso.hom ⊗ₘ (dualPowerIso R).hom) ≫ (tensorDualIsoTensorUnit L).hom =
      (tensorPowTensorIsoUnit (tensorDualIsoTensorUnit R.lineBundle) n).hom :=
  (fullyFaithfulTensorLeft L).tensorHom_isoOfTensorIso_hom_comp _ _ _

/-- `dualPowerIso R` is the only isomorphism with its defining property. -/
lemma eq_dualPowerIso (R : Root L n)
    (ψ : TauCeti.tensorPow (InvertibleSheaf.dual R.lineBundle) n ≅ InvertibleSheaf.dual L)
    (h : (R.powerIso.hom ⊗ₘ ψ.hom) ≫ (tensorDualIsoTensorUnit L).hom =
      (tensorPowTensorIsoUnit (tensorDualIsoTensorUnit R.lineBundle) n).hom) :
    ψ = dualPowerIso R :=
  Iso.ext ((fullyFaithfulTensorLeft L).eq_isoOfTensorIso_hom _ _ _ ψ.hom h)

/-- **The dual of n-th roots.** For an invertible sheaf `L` on `X` and `n : ℕ`, the functor from
the n-th roots of `L` to the n-th roots of the dual L⁻¹ (`InvertibleSheaf.dual L`): it
sends a root (M, φ) to (M⁻¹, `dualPowerIso` of (M, φ)) and an arrow of roots ρ : M ≅ M₁ to
its dual `InvertibleSheaf.dualCongr ρ`. The evaluation M ⊗ M⁻¹ ≅ 𝟙 is an isomorphism of roots
from the tensor product of (M, φ) and its dual to the unit root over L ⊗ L⁻¹ ≅ 𝟙
(`tensorDualIso`). The functor compares the roots of `L` with the roots of L⁻¹; this is what an
equivalence of the inverse of the gerbe L^{1/n} of [GLys] §1.4.2 with the gerbe (L⁻¹)^{1/n}
needs. [GLys] does not state it. Generalization: [GLys] §1.4 assumes, for A = μ_n, that n is prime
to the characteristic of the base field, which L^{1/n} needs to be an étale gerbe; this functor
needs no hypothesis on n. -/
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
  map_comp f g := Root.hom_ext (by simp)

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

/-- **A root tensored with its dual is isomorphic to the unit root.** The natural isomorphism,
for a root (M, φ) of `L`, from the tensor product of (M, φ) and its dual, carried to a root of 𝟙
along the evaluation L ⊗ L⁻¹ ≅ 𝟙, to the unit root; its underlying isomorphism is the evaluation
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
      simp only [CostructuredArrow.mapIso_functor_map_left, tensorProduct_map_left_iso,
        dual_map_left_iso]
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
      exact (congrArg (· ≪≫ _) (TauCeti.tensorPowMapIso_refl _ n)).trans (Iso.refl_trans _))
    (fun R S f ↦ by
      dsimp only [Functor.comp_map, Functor.comp_obj]
      simp only [CostructuredArrow.mapIso_functor_map_left, dual_map_left_iso]
      apply Iso.ext
      change (InvertibleSheaf.dualCongr f.left.iso).hom ≫ 𝟙 _ =
        𝟙 _ ≫ (InvertibleSheaf.dualCongr f.left.iso).hom
      rw [Category.comp_id, Category.id_comp])

/-! ### The underlying isomorphisms -/

@[simp]
lemma tensorDualIso_hom_app_left_iso (R : Root L n) :
    ((tensorDualIso L n).hom.app R).left.iso = tensorDualIsoTensorUnit R.lineBundle :=
  Root.natIsoMk_hom_app_left_iso _ _ _ _

@[simp]
lemma mapIsoCompDualIso_hom_app_left_iso {K : InvertibleSheaf X} (e : L ≅ K) (R : Root L n) :
    ((mapIsoCompDualIso e n).hom.app R).left.iso = Iso.refl _ :=
  Root.natIsoMk_hom_app_left_iso _ _ _ _

/-! ### Examples -/

/-- For n = 0, the defining property of the dual root (M⁻¹, ψ) of (M, φ) says that
φ ⊗ ψ : 𝟙 ⊗ 𝟙 ≅ L ⊗ L⁻¹, followed by the evaluation L ⊗ L⁻¹ ≅ 𝟙, is the left unitor
of 𝟙. -/
example (R : Root L 0) :
    (R.powerIso.hom ⊗ₘ ((dual L 0).obj R).powerIso.hom) ≫ (tensorDualIsoTensorUnit L).hom =
      (λ_ (𝟙_ (InvertibleSheaf X))).hom := by
  rw [dual_obj_powerIso, tensorHom_dualPowerIso_hom_comp]
  simp

/-- For n = 1, a root of `L` is an invertible sheaf M with φ : M ⊗ 𝟙 ≅ L, and the isomorphism
ψ : M⁻¹ ⊗ 𝟙 ≅ L⁻¹ of its dual is the right unitor of M⁻¹ followed by the dual of the isomorphism
M ≅ M ⊗ 𝟙 ≅ L made of the inverse right unitor of M and φ. -/
example (R : Root L 1) :
    dualPowerIso R = ρ_ (InvertibleSheaf.dual R.lineBundle) ≪≫
      InvertibleSheaf.dualCongr ((ρ_ R.lineBundle).symm ≪≫ R.powerIso) := by
  refine (eq_dualPowerIso R _ ?_).symm
  have h : R.powerIso.hom = (ρ_ R.lineBundle).hom ≫ ((ρ_ R.lineBundle).symm ≪≫ R.powerIso).hom := by
    rw [Iso.trans_hom, Iso.symm_hom, Iso.hom_inv_id_assoc]
  rw [GLCinLean.CategoryTheory.tensorPowTensorIsoUnit_one, Iso.trans_hom, h,
    ← tensorHom_comp_tensorHom, Category.assoc,
    GLCinLean.InvertibleSheaf.tensorHom_dualCongr_hom_comp_tensorDualIsoTensorUnit_hom]
  rfl

end GLCinLean.LineBundle.Root

end
