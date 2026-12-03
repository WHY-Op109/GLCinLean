/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5
-/
module

public import GLCinLean.CategoryTheory.Monoidal.InvertibleObject
public import TauCeti.AlgebraicGeometry.LineBundle.Dual
public import TauCeti.AlgebraicGeometry.LineBundle.Monoidal

/-!
# The inverse of an invertible sheaf in the monoidal category of invertible sheaves

Tau Ceti gives the dual `InvertibleSheaf.dual L` of an invertible sheaf `L` on a scheme `X`, the
dual `InvertibleSheaf.dualCongr e` of an isomorphism `e`, and the evaluation L ⊗ L⁻¹ ≅ 𝒪.
This file states the evaluation as an isomorphism L ⊗ L⁻¹ ≅ 𝟙 of the monoidal category
`InvertibleSheaf X`, shows that the dual of an isomorphism respects it and is characterized by
this, and that `L ⊗ -` is fully faithful.

## Main definitions

* `GLCinLean.InvertibleSheaf.tensorDualIsoTensorUnit L`: the isomorphism L ⊗ L⁻¹ ≅ 𝟙, and
  its comparison `tensorDualIsoTensorUnit_eq_tensorProductIsoTensor_symm_trans` with Tau Ceti's
  `InvertibleSheaf.tensorDualIso L`.
* `GLCinLean.InvertibleSheaf.fullyFaithfulTensorLeft L`: `L ⊗ -` is fully faithful.
* `GLCinLean.InvertibleSheaf.tensorTensorDualIso M M'`: the isomorphism M ⊗ (M' ⊗ M⁻¹) ≅ M'.

## Main statements

* `GLCinLean.InvertibleSheaf.tensorHom_dualCongr_hom_comp_tensorDualIsoTensorUnit_hom`: the dual
  of an isomorphism respects the evaluation.
* `GLCinLean.InvertibleSheaf.eq_dualCongr_hom`: it is the only morphism that does.
-/

@[expose] public section

universe u

open CategoryTheory MonoidalCategory MonoidalClosed
open _root_.AlgebraicGeometry TauCeti.AlgebraicGeometry

noncomputable section

namespace GLCinLean.InvertibleSheaf

/-! ### The inverse of an invertible sheaf -/

variable {X : Scheme.{u}}

/-- The evaluation of a dual is compatible with an isomorphism `f : A ≅ B` in a monoidal closed
category, when the duals `DA` and `DB` are given up to equalities with `[A, U]` and `[B, U]`. -/
private lemma tensorHom_eqToHom_comp_ev {C : Type*} [Category C]
    [MonoidalCategory C] [MonoidalClosed C] {A B DA DB U : C} (f : A ≅ B)
    (hA : DA = (ihom A).obj U) (hB : DB = (ihom B).obj U) :
    (f.hom ⊗ₘ ((eqToIso hA).hom ≫ (pre f.inv).app U ≫ (eqToIso hB).inv)) ≫
        (eqToIso (congrArg (B ⊗ ·) hB)).hom ≫ (ihom.ev B).app U =
      (eqToIso (congrArg (A ⊗ ·) hA)).hom ≫ (ihom.ev A).app U := by
  subst hA hB
  simp [tensorHom_def]

/-- The isomorphism L ⊗ L⁻¹ ≅ 𝟙 in the monoidal category of invertible sheaves on `X`, where
L⁻¹ is the dual `InvertibleSheaf.dual L` of Tau Ceti: the evaluation
`InvertibleSheaf.evaluationDualIso L` of Tau Ceti, L ⊗ Hom(L, 𝒪) ≅ 𝒪 on the underlying sheaves
of modules. It is Tau Ceti's `InvertibleSheaf.tensorDualIso L`, read through the isomorphisms
`InvertibleSheaf.tensorProductIsoTensor` and `InvertibleSheaf.trivialIsoTensorUnit` between Tau
Ceti's tensor product and trivial sheaf and the tensor product and unit of the monoidal category
(`tensorDualIsoTensorUnit_eq_tensorProductIsoTensor_symm_trans`). -/
def tensorDualIsoTensorUnit (L : InvertibleSheaf X) :
    L ⊗ InvertibleSheaf.dual L ≅ 𝟙_ (InvertibleSheaf X) :=
  ObjectProperty.isoMk _ (InvertibleSheaf.evaluationDualIso L)

@[simp]
lemma tensorDualIsoTensorUnit_hom_hom (L : InvertibleSheaf X) :
    (tensorDualIsoTensorUnit L).hom.hom = (InvertibleSheaf.evaluationDualIso L).hom := rfl

/-- Transport along an equality `N = N'` in the second factor of Tau Ceti's tensor product of
sheaves of modules, followed by the comparison with the monoidal tensor product, is that
comparison followed by the transport. -/
private lemma tensorProductCongrRight_eqToIso_hom_comp (M : SheafOfModules.{u} X.ringCatSheaf)
    {N N' : SheafOfModules.{u} X.ringCatSheaf} (h : N = N') :
    (TauCeti.SheafOfModules.tensorProductCongrRight X.sheaf (M := M) (eqToIso h)).hom ≫
        (TauCeti.SheafOfModules.tensorProductIso X.sheaf M N').hom ≫
          (M.tensorUnderlyingIso N').inv =
      (TauCeti.SheafOfModules.tensorProductIso X.sheaf M N).hom ≫
          (M.tensorUnderlyingIso N).inv ≫ eqToHom (congrArg (M ⊗ ·) h) := by
  subst h
  rw [eqToIso_refl, TauCeti.SheafOfModules.tensorProductCongrRight_refl (R := X.sheaf),
    Iso.refl_hom, Category.id_comp, eqToHom_refl, Category.comp_id]

private lemma comp_comp_comp_assoc {C : Type*} [Category C] {A B D E F G : C} (a : A ⟶ B)
    (b : B ⟶ D)
    (c : D ⟶ E) (d : E ⟶ F) (e : F ⟶ G) : (a ≫ b ≫ c) ≫ d ≫ e = a ≫ (b ≫ c ≫ d) ≫ e := by
  simp

private lemma comp_inv_hom_id_assoc {C : Type*} [Category C] {A B D E F G H : C} (a : A ⟶ B)
    (b : B ⟶ D) (c : D ⟶ E) (d : E ⟶ F) (e : F ⟶ G) (t : H ≅ G) :
    (a ≫ b ≫ c ≫ d ≫ e ≫ t.inv) ≫ t.hom = a ≫ (b ≫ c ≫ d) ≫ e := by
  simp

/-- `tensorDualIsoTensorUnit L` is Tau Ceti's `InvertibleSheaf.tensorDualIso L`, read through
`InvertibleSheaf.tensorProductIsoTensor L (InvertibleSheaf.dual L)` and
`InvertibleSheaf.trivialIsoTensorUnit X`. -/
theorem tensorDualIsoTensorUnit_eq_tensorProductIsoTensor_symm_trans (L : InvertibleSheaf X) :
    tensorDualIsoTensorUnit L =
      (InvertibleSheaf.tensorProductIsoTensor L (InvertibleSheaf.dual L)).symm ≪≫
        InvertibleSheaf.tensorDualIso L ≪≫ InvertibleSheaf.trivialIsoTensorUnit X := by
  have key : (InvertibleSheaf.tensorProductObjIso L (InvertibleSheaf.dual L)).hom ≫
      (InvertibleSheaf.evaluationDualIso L).hom =
      (InvertibleSheaf.tensorDualIsoSheaf L).hom ≫ (InvertibleSheaf.trivialObjIsoUnit X).hom := by
    rw [InvertibleSheaf.tensorProductObjIso_hom, InvertibleSheaf.tensorDualIsoSheaf_hom,
      InvertibleSheaf.evaluationDualIso_hom, InvertibleSheaf.evaluationDualIsoSheaf_hom]
    refine (comp_comp_comp_assoc _ _ _ _ _).trans
      (Eq.trans ?_ (comp_inv_hom_id_assoc _ _ _ _ _ _).symm)
    exact congrArg (fun t ↦ eqToHom (InvertibleSheaf.tensorProduct_obj L (InvertibleSheaf.dual L)) ≫
        t ≫ (ihom.ev L.obj).app (SheafOfModules.unit X.ringCatSheaf))
      (tensorProductCongrRight_eqToIso_hom_comp L.obj (InvertibleSheaf.dual_obj L)).symm
  ext1
  apply ObjectProperty.hom_ext
  rw [tensorDualIsoTensorUnit_hom_hom, Iso.trans_hom, Iso.trans_hom,
    ObjectProperty.FullSubcategory.comp_hom, ObjectProperty.FullSubcategory.comp_hom, Iso.symm_hom,
    InvertibleSheaf.tensorProductIsoTensor_inv_hom, InvertibleSheaf.tensorDualIso_hom_hom,
    InvertibleSheaf.trivialIsoTensorUnit_hom_hom]
  exact (Iso.eq_inv_comp _).mpr key

/-- **The dual of an isomorphism respects evaluation.** For an isomorphism `e : L ≅ K` of
invertible sheaves, `e ⊗ (InvertibleSheaf.dualCongr e)` followed by the evaluation K ⊗ K⁻¹ ≅ 𝟙
is the evaluation L ⊗ L⁻¹ ≅ 𝟙. -/
@[reassoc]
lemma tensorHom_dualCongr_hom_comp_tensorDualIsoTensorUnit_hom {L K : InvertibleSheaf X}
    (e : L ≅ K) :
    (e.hom ⊗ₘ (InvertibleSheaf.dualCongr e).hom) ≫ (tensorDualIsoTensorUnit K).hom =
      (tensorDualIsoTensorUnit L).hom := by
  apply ObjectProperty.hom_ext
  have h₁ : (e.hom ⊗ₘ (InvertibleSheaf.dualCongr e).hom).hom =
      e.hom.hom ⊗ₘ (InvertibleSheaf.dualCongr e).hom.hom := rfl
  have hP : (SheafOfModules.dualIso (R := X.sheaf) ((SheafOfModules.isInvertible X).ι.mapIso e)).hom
      = (pre e.inv.hom).app (SheafOfModules.unit X.ringCatSheaf) :=
    SheafOfModules.dualIso_hom (R := X.sheaf) _
  rw [ObjectProperty.FullSubcategory.comp_hom, tensorDualIsoTensorUnit_hom_hom,
    tensorDualIsoTensorUnit_hom_hom, h₁, InvertibleSheaf.dualCongr_hom_hom,
    InvertibleSheaf.dualCongrIso_hom, InvertibleSheaf.evaluationDualIso_hom,
    InvertibleSheaf.evaluationDualIso_hom, hP, InvertibleSheaf.evaluationDualIsoSheaf_hom,
    InvertibleSheaf.evaluationDualIsoSheaf_hom]
  exact tensorHom_eqToHom_comp_ev ((SheafOfModules.isInvertible X).ι.mapIso e)
    (InvertibleSheaf.dual_obj L) (InvertibleSheaf.dual_obj K)

/-- Tensoring on the left with an invertible sheaf `L` is fully faithful on invertible sheaves,
since `L` has the tensor inverse L⁻¹ (`tensorDualIsoTensorUnit`). -/
def fullyFaithfulTensorLeft (L : InvertibleSheaf X) : (tensorLeft L).FullyFaithful :=
  MonoidalCategory.fullyFaithfulTensorLeftOfIso (tensorDualIsoTensorUnit L)

/-- The dual of an isomorphism `e : L ≅ K` is the only morphism d : L⁻¹ ⟶ K⁻¹ for which
`e ⊗ d` followed by the evaluation of `K` is the evaluation of `L`. -/
lemma eq_dualCongr_hom {L K : InvertibleSheaf X} (e : L ≅ K)
    (d : InvertibleSheaf.dual L ⟶ InvertibleSheaf.dual K)
    (h : (e.hom ⊗ₘ d) ≫ (tensorDualIsoTensorUnit K).hom = (tensorDualIsoTensorUnit L).hom) :
    d = (InvertibleSheaf.dualCongr e).hom := by
  apply (fullyFaithfulTensorLeft K).map_injective
  have hl (g : InvertibleSheaf.dual L ⟶ InvertibleSheaf.dual K) : (tensorLeft K).map g = K ◁ g :=
    rfl
  rw [hl, hl, ← cancel_epi (e.hom ▷ _), ← cancel_mono (tensorDualIsoTensorUnit K).hom,
    Category.assoc, Category.assoc, ← tensorHom_def_assoc, ← tensorHom_def_assoc, h,
    tensorHom_dualCongr_hom_comp_tensorDualIsoTensorUnit_hom]

/-- The dual of the identity of an invertible sheaf is the identity. -/
@[simp]
lemma dualCongr_refl (L : InvertibleSheaf X) :
    InvertibleSheaf.dualCongr (Iso.refl L) = Iso.refl _ :=
  Iso.ext (eq_dualCongr_hom _ _ (by simp)).symm

/-- The dual of a composite of isomorphisms of invertible sheaves is the composite of the duals. -/
lemma dualCongr_trans {L K N : InvertibleSheaf X} (e : L ≅ K) (f : K ≅ N) :
    InvertibleSheaf.dualCongr (e ≪≫ f) =
      InvertibleSheaf.dualCongr e ≪≫ InvertibleSheaf.dualCongr f :=
  Iso.ext (eq_dualCongr_hom _ _ (by
    rw [Iso.trans_hom, Iso.trans_hom, ← tensorHom_comp_tensorHom, Category.assoc,
      tensorHom_dualCongr_hom_comp_tensorDualIsoTensorUnit_hom,
      tensorHom_dualCongr_hom_comp_tensorDualIsoTensorUnit_hom])).symm

/-- The isomorphism M ⊗ (M' ⊗ M⁻¹) ≅ M' for invertible sheaves `M` and `M'`: the associator,
the braiding of `M` and `M'`, the associator, the evaluation M ⊗ M⁻¹ ≅ 𝟙
(`tensorDualIsoTensorUnit`) and the right unitor. -/
def tensorTensorDualIso (M M' : InvertibleSheaf X) :
    M ⊗ (M' ⊗ InvertibleSheaf.dual M) ≅ M' :=
  (α_ M M' _).symm ≪≫ whiskerRightIso (β_ M M') _ ≪≫ α_ M' M _ ≪≫
    whiskerLeftIso M' (tensorDualIsoTensorUnit M) ≪≫ ρ_ M'

end GLCinLean.InvertibleSheaf

end
