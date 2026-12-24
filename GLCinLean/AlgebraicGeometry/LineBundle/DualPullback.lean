/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5, Claude Opus 5.6
-/
module

public import GLCinLean.AlgebraicGeometry.LineBundle.Dual
public import TauCeti.AlgebraicGeometry.LineBundle.Pullback.Dual

/-!
# The pullback of the inverse of an invertible sheaf

For a map of schemes `f : X' ⟶ X` and an invertible sheaf `M` on `X`, Tau Ceti gives the
isomorphism f^\*(M⁻¹) ≅ (f^\*M)⁻¹ of invertible sheaves on X′
(`TauCeti.AlgebraicGeometry.InvertibleSheaf.pullbackDualIso`), and shows that the pullback carries
the evaluation M ⊗ M⁻¹ ≅ 𝟙 to the evaluation of f^\*M preceded by this isomorphism
(`TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorDualUnitIso_pullback`). Since f^\*M ⊗ - is fully
faithful, this property determines the isomorphism. From it this file derives the naturality of the
isomorphism and its compatibility with the pullback along the identity and along a composite.

## Main statements

* `GLCinLean.InvertibleSheaf.mapIso_dualCongr_trans_pullbackDualIso`: naturality.
* `GLCinLean.InvertibleSheaf.pullbackDualIso_trans_dualCongr_pullbackId_app` and
  `GLCinLean.InvertibleSheaf.pullbackDualIso_trans_dualCongr_pullbackComp_app_symm`: the
  compatibility with Tau Ceti's `InvertibleSheaf.pullbackId` and `InvertibleSheaf.pullbackComp`.
-/

@[expose] public section

universe u

open CategoryTheory MonoidalCategory Functor.LaxMonoidal Functor.OplaxMonoidal
open _root_.AlgebraicGeometry TauCeti.AlgebraicGeometry
open TauCeti.AlgebraicGeometry.InvertibleSheaf (pullbackDualIso)

noncomputable section

namespace GLCinLean.InvertibleSheaf

variable {X X' : Scheme.{u}}

/-- **The pullback of the inverse is natural.** For an isomorphism `e : M ≅ K` of invertible
sheaves on `X`, the pullback of its dual `InvertibleSheaf.dualCongr e`, followed by
`pullbackDualIso f K`, is `pullbackDualIso f M` followed by the dual of the pullback of `e`. -/
lemma mapIso_dualCongr_trans_pullbackDualIso (f : X' ⟶ X) {M K : InvertibleSheaf X} (e : M ≅ K) :
    (InvertibleSheaf.pullback f).mapIso (InvertibleSheaf.dualCongr e) ≪≫ pullbackDualIso f K =
      pullbackDualIso f M ≪≫ InvertibleSheaf.dualCongr ((InvertibleSheaf.pullback f).mapIso e) := by
  have key := eq_dualCongr_hom ((InvertibleSheaf.pullback f).mapIso e)
    ((pullbackDualIso f M).inv ≫
      (InvertibleSheaf.pullback f).map (InvertibleSheaf.dualCongr e).hom ≫
      (pullbackDualIso f K).hom) (by
    rw [← cancel_epi (_ ◁ (pullbackDualIso f M).hom),
      ← cancel_epi (δ (InvertibleSheaf.pullback f) M (InvertibleSheaf.dual M)),
      InvertibleSheaf.tensorDualUnitIso_pullback, ← InvertibleSheaf.tensorDualUnitIso_naturality e,
      Functor.map_comp, Category.assoc, ← InvertibleSheaf.tensorDualUnitIso_pullback f K,
      ← δ_natural_assoc]
    simp only [← id_tensorHom, tensorHom_comp_tensorHom_assoc, Category.id_comp, Category.comp_id,
      Iso.hom_inv_id_assoc, Functor.mapIso_hom])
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
  have hτ := NatTrans.tensorHom_app_comp_μ_map_comp_η (InvertibleSheaf.pullbackId X).hom
    (InvertibleSheaf.tensorDualUnitIso M).hom
  simp only [id_μ, id_η, Functor.id_map, Category.id_comp, Category.comp_id] at hτ
  have hd := eq_dualCongr_hom ((InvertibleSheaf.pullbackId X).app M)
    ((pullbackDualIso (𝟙 X) M).inv ≫
      ((InvertibleSheaf.pullbackId X).app (InvertibleSheaf.dual M)).hom) (by
    rw [← cancel_epi (_ ◁ (pullbackDualIso (𝟙 X) M).hom),
      ← cancel_epi (δ (InvertibleSheaf.pullback (𝟙 X)) M (InvertibleSheaf.dual M)),
      InvertibleSheaf.tensorDualUnitIso_pullback, ← id_tensorHom, tensorHom_comp_tensorHom_assoc,
      Category.id_comp, Iso.hom_inv_id_assoc, Iso.app_hom, Iso.app_hom]
    refine (congrArg _ hτ).trans ?_
    rw [Functor.Monoidal.δ_μ_assoc])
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
  have hτ := NatTrans.tensorHom_app_comp_μ_map_comp_η (InvertibleSheaf.pullbackComp f g).inv
    (InvertibleSheaf.tensorDualUnitIso M).hom
  simp only [comp_μ, comp_η, Functor.comp_map, Category.assoc] at hτ
  rw [← Functor.map_comp_assoc, ← Functor.map_comp_assoc, Category.assoc,
    ← InvertibleSheaf.tensorDualUnitIso_pullback g M, Functor.Monoidal.μ_δ_assoc,
    Functor.map_comp_assoc, ← InvertibleSheaf.tensorDualUnitIso_pullback f,
    ← μ_natural_right_assoc, Functor.Monoidal.μ_δ_assoc] at hτ
  have hd := eq_dualCongr_hom ((InvertibleSheaf.pullbackComp f g).app M).symm
    ((pullbackDualIso (f ≫ g) M).inv ≫
      (InvertibleSheaf.pullbackComp f g).inv.app (InvertibleSheaf.dual M) ≫
      (InvertibleSheaf.pullback f).map (pullbackDualIso g M).hom ≫
      (pullbackDualIso f ((InvertibleSheaf.pullback g).obj M)).hom) (by
    rw [← cancel_epi (_ ◁ (pullbackDualIso (f ≫ g) M).hom),
      ← cancel_epi (δ (InvertibleSheaf.pullback (f ≫ g)) M (InvertibleSheaf.dual M)),
      InvertibleSheaf.tensorDualUnitIso_pullback, ← Functor.Monoidal.δ_μ_assoc
        (InvertibleSheaf.pullback (f ≫ g)) M (InvertibleSheaf.dual M)
        ((InvertibleSheaf.pullback (f ≫ g)).map _ ≫ _), ← hτ]
    simp only [← id_tensorHom, tensorHom_comp_tensorHom_assoc, Category.id_comp, Category.comp_id,
      Iso.hom_inv_id_assoc, Iso.symm_hom, Iso.app_inv, Functor.comp_obj])
  ext1
  rw [Iso.trans_hom, ← hd]
  simp

end GLCinLean.InvertibleSheaf

end
