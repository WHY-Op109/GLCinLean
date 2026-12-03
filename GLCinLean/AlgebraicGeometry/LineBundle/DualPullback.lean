/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5
-/
module

public import GLCinLean.AlgebraicGeometry.LineBundle.Dual
public import GLCinLean.CategoryTheory.Monoidal.TensorPow
public import TauCeti.AlgebraicGeometry.LineBundle.Functoriality
public import TauCeti.AlgebraicGeometry.VectorBundle.Dual.Pullback

/-!
# The pullback of the inverse of an invertible sheaf

For a map of schemes `f : X' ⟶ X` and an invertible sheaf `M` on `X`, this file gives the
isomorphism f^\*(M⁻¹) ≅ (f^\*M)⁻¹ of invertible sheaves on X′
(`GLCinLean.InvertibleSheaf.pullbackDualIso`). It is Tau Ceti's isomorphism
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.pullbackDualIso` of finite locally free
sheaves, read for invertible sheaves. The pullback carries the evaluation M ⊗ M⁻¹ ≅ 𝟙 to the
evaluation of f^\*M preceded by this isomorphism, and this characterizes it. From this the file
derives its naturality and its compatibility with the pullback along the identity and along a
composite.

## Main definitions

* `GLCinLean.InvertibleSheaf.pullbackDualIso f M`: the isomorphism f^\*(M⁻¹) ≅ (f^\*M)⁻¹.

## Main statements

* `GLCinLean.InvertibleSheaf.whiskerLeftIso_pullbackDualIso_trans_tensorDualIsoTensorUnit`: the
  characterization by the evaluation.
* `GLCinLean.InvertibleSheaf.mapIso_dualCongr_trans_pullbackDualIso`: naturality.
* `GLCinLean.InvertibleSheaf.pullbackDualIso_trans_dualCongr_pullbackId_app` and
  `GLCinLean.InvertibleSheaf.pullbackDualIso_trans_dualCongr_pullbackComp_app_symm`: the
  compatibility with Tau Ceti's `InvertibleSheaf.pullbackId` and `InvertibleSheaf.pullbackComp`.
-/

@[expose] public section

universe u

open CategoryTheory MonoidalCategory MonoidalClosed Functor.LaxMonoidal Functor.OplaxMonoidal
open _root_.AlgebraicGeometry TauCeti.AlgebraicGeometry

noncomputable section

namespace GLCinLean.InvertibleSheaf

variable {X X' : Scheme.{u}}

/-- Evaluation after the comparison of a monoidal functor `P` with the duals. For objects `M` and
M⁻¹ = (ihom M)(𝟙) of `C`, let c : P(M⁻¹) ⟶ (ihom P(M))(𝟙) be `CategoryTheory.Functor.ihomComparison`
at the unit followed by (ihom P(M)) applied to the inverse unit comparison η of `P`. Then
P(M) ◁ c followed by the evaluation of P(M) is the tensor comparison P(M) ⊗ P(M⁻¹) ⟶ P(M ⊗ M⁻¹),
followed by P of the evaluation of `M` and by η. The equation is read along equalities `hDM`,
`hA`, `hB`, `hQ` and `hDA` of objects, the form in which it occurs in the dual comparison of
invertible sheaves. -/
private lemma whiskerLeft_eqToHom_comp_ihomComparison_comp_ev {C D : Type*} [Category C]
    [MonoidalCategory C] [MonoidalClosed C] [Category D] [MonoidalCategory D] [MonoidalClosed D]
    (P : C ⥤ D) [hP : P.Monoidal] {M DM : C} {A B Q DA : D}
    (hDM : DM = (ihom M).obj (𝟙_ C)) (hA : A = P.obj M) (hB : B = P.obj DM)
    (hQ : Q = (ihom (P.obj M)).obj (𝟙_ D)) (hDA : DA = (ihom A).obj (𝟙_ D)) :
    A ◁ (eqToHom (hB.trans (congrArg P.obj hDM)) ≫ (P.ihomComparison M).app (𝟙_ C) ≫
        (ihom (P.obj M)).map (η P) ≫ eqToHom hQ.symm ≫
        eqToHom (hQ.trans ((congrArg (fun A ↦ (ihom A).obj (𝟙_ D)) hA).symm.trans hDA.symm))) ≫
        eqToHom (congrArg (A ⊗ ·) hDA) ≫ (ihom.ev A).app (𝟙_ D) =
      (eqToHom hA ⊗ₘ eqToHom hB) ≫ inv (δ P M DM) ≫
        P.map (eqToHom (congrArg (M ⊗ ·) hDM) ≫ (ihom.ev M).app (𝟙_ C)) ≫ η P := by
  subst hDM hA hB hQ hDA
  simp [Functor.Monoidal.inv_δ]

/-- **The pullback of the inverse of an invertible sheaf.** For a map of schemes `f : X' ⟶ X` and an
invertible sheaf `M` on `X`, the isomorphism f^\*(M⁻¹) ≅ (f^\*M)⁻¹ of invertible sheaves on X′
between the pullback of the dual `InvertibleSheaf.dual M` and the dual of the pullback. Tau Ceti's
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.pullbackDualIso f M` cannot serve directly: it is
an isomorphism in `FiniteLocallyFreeSheaf X'`, between the duals of finite locally free sheaves,
while the dual of an invertible sheaf is `InvertibleSheaf.dual`, an object of `InvertibleSheaf X'`,
and `InvertibleSheaf.toFiniteLocallyFree` carries it to Tau Ceti's dual only up to the equalities
below.
This isomorphism has the same underlying isomorphism of sheaves of modules as Tau Ceti's, read along
the equalities `InvertibleSheaf.pullback_obj_obj`, `InvertibleSheaf.dual_obj` and
`FiniteLocallyFreeSheaf.pullback_obj_obj` of sheaves of modules: the comparison
`CategoryTheory.Functor.ihomComparison` of the pullback of modules with the internal Hom into 𝒪,
followed by f^\*𝒪_X ≅ 𝒪_X′. It is characterized by the evaluation
(`whiskerLeftIso_pullbackDualIso_trans_tensorDualIsoTensorUnit`). -/
def pullbackDualIso (f : X' ⟶ X) (M : InvertibleSheaf X) :
    (InvertibleSheaf.pullback f).obj (InvertibleSheaf.dual M) ≅
      InvertibleSheaf.dual ((InvertibleSheaf.pullback f).obj M) :=
  ObjectProperty.isoMk _
    (eqToIso ((InvertibleSheaf.pullback_obj_obj f (InvertibleSheaf.dual M)).trans
        ((congrArg (Scheme.Modules.pullback f).obj (InvertibleSheaf.dual_obj M)).trans
          (FiniteLocallyFreeSheaf.pullback_obj_obj f (FiniteLocallyFreeSheaf.dual
            ((InvertibleSheaf.toFiniteLocallyFree X).obj M))).symm)) ≪≫
      (ObjectProperty.ι _).mapIso (FiniteLocallyFreeSheaf.pullbackDualIso f
        ((InvertibleSheaf.toFiniteLocallyFree X).obj M)) ≪≫
      eqToIso ((congrArg (fun A : X'.Modules ↦ (ihom A).obj (𝟙_ X'.Modules))
          ((FiniteLocallyFreeSheaf.pullback_obj_obj f
            ((InvertibleSheaf.toFiniteLocallyFree X).obj M)).trans
            (InvertibleSheaf.pullback_obj_obj f M).symm)).trans
        (InvertibleSheaf.dual_obj _).symm))

/-- **The pullback of the evaluation of an invertible sheaf.** For `f : X' ⟶ X` and an invertible
sheaf `M` on `X`, the evaluation f^\*M ⊗ (f^\*M)⁻¹ ≅ 𝟙 of the pullback, preceded by
f^\*M ⊗ `pullbackDualIso f M`, is the image of the evaluation M ⊗ M⁻¹ ≅ 𝟙 under the monoidal
functor `InvertibleSheaf.pullback f` (`CategoryTheory.Functor.Monoidal.mapTensorIsoUnit`). This is
`CategoryTheory.Functor.whiskerLeft_ihomComparison_app_unit_comp_map_η_comp_ev` for the pullback
of modules. Since f^\*M ⊗ - is fully faithful, the equation determines `pullbackDualIso f M`. -/
lemma whiskerLeftIso_pullbackDualIso_trans_tensorDualIsoTensorUnit (f : X' ⟶ X)
    (M : InvertibleSheaf X) :
    whiskerLeftIso ((InvertibleSheaf.pullback f).obj M) (pullbackDualIso f M) ≪≫
        tensorDualIsoTensorUnit ((InvertibleSheaf.pullback f).obj M) =
      Functor.Monoidal.mapTensorIsoUnit (InvertibleSheaf.pullback f)
        (tensorDualIsoTensorUnit M) := by
  ext1
  apply ObjectProperty.hom_ext
  simp only [Iso.trans_hom, whiskerLeftIso_hom, ObjectProperty.FullSubcategory.comp_hom,
    Functor.Monoidal.mapTensorIsoUnit_hom, tensorDualIsoTensorUnit_hom_hom,
    InvertibleSheaf.evaluationDualIso_hom, InvertibleSheaf.evaluationDualIsoSheaf_hom,
    InvertibleSheaf.pullback_μ_hom, InvertibleSheaf.pullback_map, InvertibleSheaf.pullback_η_hom,
    pullbackDualIso, ObjectProperty.isoMk_hom, eqToIso.hom, Functor.mapIso_hom,
    ObjectProperty.ι_map, FiniteLocallyFreeSheaf.pullbackDualIso_hom_hom, Category.assoc,
    eqToHom_trans_assoc]
  rw [← Scheme.Modules.pullback_η]
  -- Instance search does not identify the monoidal structures of `X.Modules` and of the
  -- definitionally equal category of sheaves of modules, so the monoidal structure of the
  -- pullback is found by unification with the goal.
  exact whiskerLeft_eqToHom_comp_ihomComparison_comp_ev (Scheme.Modules.pullback f) (hP := _)
    (InvertibleSheaf.dual_obj M) (InvertibleSheaf.pullback_obj_obj f M)
    (InvertibleSheaf.pullback_obj_obj f _)
    (congrArg (fun A : X'.Modules ↦ (ihom A).obj (𝟙_ X'.Modules))
      (FiniteLocallyFreeSheaf.pullback_obj_obj f ((InvertibleSheaf.toFiniteLocallyFree X).obj M)))
    (InvertibleSheaf.dual_obj _)

/-- **The pullback of the inverse is natural.** For an isomorphism `e : M ≅ K` of invertible
sheaves on `X`, the pullback of its dual `InvertibleSheaf.dualCongr e`, followed by
`pullbackDualIso f K`, is `pullbackDualIso f M` followed by the dual of the pullback of `e`. -/
lemma mapIso_dualCongr_trans_pullbackDualIso (f : X' ⟶ X) {M K : InvertibleSheaf X} (e : M ≅ K) :
    (InvertibleSheaf.pullback f).mapIso (InvertibleSheaf.dualCongr e) ≪≫ pullbackDualIso f K =
      pullbackDualIso f M ≪≫ InvertibleSheaf.dualCongr ((InvertibleSheaf.pullback f).mapIso e) := by
  have hK := whiskerLeftIso_pullbackDualIso_trans_tensorDualIsoTensorUnit f K
  have hM := whiskerLeftIso_pullbackDualIso_trans_tensorDualIsoTensorUnit f M
  have he := congrArg (Functor.Monoidal.mapTensorIsoUnit (InvertibleSheaf.pullback f))
    (Iso.ext (tensorHom_dualCongr_hom_comp_tensorDualIsoTensorUnit_hom e) :
      (e ⊗ᵢ InvertibleSheaf.dualCongr e) ≪≫ tensorDualIsoTensorUnit K = tensorDualIsoTensorUnit M)
  rw [Functor.Monoidal.mapTensorIsoUnit_tensorIso_trans, ← hK, ← hM] at he
  have he' := congrArg Iso.hom he
  simp only [Iso.trans_hom, tensorIso_hom, whiskerLeftIso_hom, Functor.mapIso_hom] at he'
  have key := eq_dualCongr_hom ((InvertibleSheaf.pullback f).mapIso e)
    ((pullbackDualIso f M).inv ≫
      (InvertibleSheaf.pullback f).map (InvertibleSheaf.dualCongr e).hom ≫
      (pullbackDualIso f K).hom) (by
    have hd : (InvertibleSheaf.pullback f).map e.hom ⊗ₘ ((pullbackDualIso f M).inv ≫
        (InvertibleSheaf.pullback f).map (InvertibleSheaf.dualCongr e).hom ≫
          (pullbackDualIso f K).hom) =
        (𝟙 _ ⊗ₘ (pullbackDualIso f M).inv) ≫ ((InvertibleSheaf.pullback f).map e.hom ⊗ₘ
          (InvertibleSheaf.pullback f).map (InvertibleSheaf.dualCongr e).hom) ≫
            (𝟙 _ ⊗ₘ (pullbackDualIso f K).hom) := by
      rw [tensorHom_comp_tensorHom, tensorHom_comp_tensorHom, Category.id_comp, Category.comp_id]
    rw [Functor.mapIso_hom, hd, Category.assoc, Category.assoc, id_tensorHom, id_tensorHom, he',
      whiskerLeft_inv_hom_assoc])
  ext1
  simp only [Iso.trans_hom, Functor.mapIso_hom]
  rw [← key]
  simp

/-- **The pullback of the inverse along the identity.** For an invertible sheaf `M` on `X`,
`pullbackDualIso (𝟙 X) M` : (𝟙 X)^\*(M⁻¹) ≅ ((𝟙 X)^\*M)⁻¹, followed by
`InvertibleSheaf.dualCongr` : ((𝟙 X)^\*M)⁻¹ ≅ M⁻¹ of Tau Ceti's identity comparison
(𝟙 X)^\*M ≅ M (`InvertibleSheaf.pullbackId`), is the identity comparison (𝟙 X)^\*(M⁻¹) ≅ M⁻¹. -/
lemma pullbackDualIso_trans_dualCongr_pullbackId_app (M : InvertibleSheaf X) :
    pullbackDualIso (𝟙 X) M ≪≫ InvertibleSheaf.dualCongr ((InvertibleSheaf.pullbackId X).app M) =
      (InvertibleSheaf.pullbackId X).app (InvertibleSheaf.dual M) := by
  have hτ := congrArg Iso.hom (Functor.Monoidal.tensorIso_app_trans_mapTensorIsoUnit
    (InvertibleSheaf.pullbackId X) (tensorDualIsoTensorUnit M))
  have hc := congrArg Iso.hom
    (whiskerLeftIso_pullbackDualIso_trans_tensorDualIsoTensorUnit (𝟙 X) M)
  rw [Functor.Monoidal.mapTensorIsoUnit_id] at hτ
  simp only [Iso.trans_hom, tensorIso_hom, whiskerLeftIso_hom] at hτ hc
  have hd := eq_dualCongr_hom ((InvertibleSheaf.pullbackId X).app M)
    ((pullbackDualIso (𝟙 X) M).inv ≫
      ((InvertibleSheaf.pullbackId X).app (InvertibleSheaf.dual M)).hom) (by
    rw [← cancel_epi (_ ◁ (pullbackDualIso (𝟙 X) M).hom), hc, ← hτ, ← id_tensorHom,
      tensorHom_comp_tensorHom_assoc, Category.id_comp, Iso.hom_inv_id_assoc]
    rfl)
  ext1
  rw [Iso.trans_hom, ← hd, Iso.hom_inv_id_assoc]

/-- **The pullback of the inverse along a composite.** For maps of schemes `f : X ⟶ Y` and
`g : Y ⟶ Z` and an invertible sheaf `M` on `Z`, `pullbackDualIso (f ≫ g) M`, followed by
`InvertibleSheaf.dualCongr` : ((f ≫ g)^\*M)⁻¹ ≅ (f^\*(g^\*M))⁻¹ of the inverse of Tau Ceti's
composition comparison f^\*(g^\*M) ≅ (f ≫ g)^\*M (`InvertibleSheaf.pullbackComp`), is the
inverse of the composition comparison at M⁻¹, followed by the pullback along `f` of
`pullbackDualIso g M` and by `pullbackDualIso f` at g^\*M. -/
lemma pullbackDualIso_trans_dualCongr_pullbackComp_app_symm {Y Z : Scheme.{u}} (f : X ⟶ Y)
    (g : Y ⟶ Z) (M : InvertibleSheaf Z) :
    pullbackDualIso (f ≫ g) M ≪≫
        InvertibleSheaf.dualCongr ((InvertibleSheaf.pullbackComp f g).app M).symm =
      ((InvertibleSheaf.pullbackComp f g).app (InvertibleSheaf.dual M)).symm ≪≫
        (InvertibleSheaf.pullback f).mapIso (pullbackDualIso g M) ≪≫
        pullbackDualIso f ((InvertibleSheaf.pullback g).obj M) := by
  have hτ := congrArg Iso.hom (Functor.Monoidal.tensorIso_app_trans_mapTensorIsoUnit
    (InvertibleSheaf.pullbackComp f g) (tensorDualIsoTensorUnit M))
  have hc := congrArg Iso.hom
    (whiskerLeftIso_pullbackDualIso_trans_tensorDualIsoTensorUnit (f ≫ g) M)
  have hg := whiskerLeftIso_pullbackDualIso_trans_tensorDualIsoTensorUnit g M
  have hf := congrArg Iso.hom (whiskerLeftIso_pullbackDualIso_trans_tensorDualIsoTensorUnit f
    ((InvertibleSheaf.pullback g).obj M))
  rw [Functor.Monoidal.mapTensorIsoUnit_comp, ← hg] at hτ
  simp only [Iso.trans_hom, tensorIso_hom, whiskerLeftIso_hom, Iso.app_hom,
    Functor.Monoidal.mapTensorIsoUnit_hom, Functor.map_comp] at hτ hc hf
  have hd := eq_dualCongr_hom ((InvertibleSheaf.pullbackComp f g).app M).symm
    ((pullbackDualIso (f ≫ g) M).inv ≫
      (InvertibleSheaf.pullbackComp f g).inv.app (InvertibleSheaf.dual M) ≫
      (InvertibleSheaf.pullback f).map (pullbackDualIso g M).hom ≫
      (pullbackDualIso f ((InvertibleSheaf.pullback g).obj M)).hom) (by
    rw [← cancel_epi (_ ◁ (pullbackDualIso (f ≫ g) M).hom), hc,
      ← cancel_epi ((InvertibleSheaf.pullbackComp f g).hom.app M ⊗ₘ
        (InvertibleSheaf.pullbackComp f g).hom.app (InvertibleSheaf.dual M)), hτ]
    simp only [Category.assoc]
    rw [← μ_natural_right_assoc, ← hf, ← id_tensorHom, ← id_tensorHom, ← id_tensorHom,
      tensorHom_comp_tensorHom_assoc, tensorHom_comp_tensorHom_assoc,
      tensorHom_comp_tensorHom_assoc]
    simp)
  ext1
  rw [Iso.trans_hom, ← hd]
  simp

end GLCinLean.InvertibleSheaf

end
