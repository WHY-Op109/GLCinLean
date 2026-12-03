/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5
-/
module

public import Mathlib.CategoryTheory.Monoidal.Braided.Basic

/-!
# Monoidal functors on isomorphisms to fixed objects

For a monoidal functor `F : C ⥤ D`, the pairs of an object `M` of `C` and an isomorphism
φ : F(M) ≅ L to an object `L` of `D` have a tensor product
(M ⊗ M', F(M ⊗ M') ≅ F(M) ⊗ F(M') ≅ L ⊗ L'), by the inverse of the tensor comparison of `F`.
This file states the associativity and unitality axioms of `F`, and the braiding axiom for a
braided `F`, as equations between these isomorphisms, over the associator, the unitors and the
braiding of `D`.

## Main statements

* `CategoryTheory.Functor.Monoidal.mapIso_associator_trans`
* `CategoryTheory.Functor.Monoidal.mapIso_leftUnitor_trans`
* `CategoryTheory.Functor.Monoidal.mapIso_rightUnitor_trans`
* `CategoryTheory.Functor.Monoidal.mapIso_braiding_trans`
-/

@[expose] public section

open CategoryTheory MonoidalCategory Functor.LaxMonoidal Functor.OplaxMonoidal

namespace CategoryTheory.Functor.Monoidal

variable {C D : Type*} [Category C] [MonoidalCategory C] [Category D] [MonoidalCategory D]

section Monoidal

variable (F : C ⥤ D) [F.Monoidal]

/-- The associativity axiom of a monoidal functor `F`, for isomorphisms φ : F(M) ≅ L,
φ' : F(M') ≅ L' and φ'' : F(M'') ≅ L'': F(α_{M,M',M''}) followed by the isomorphism
F(M ⊗ (M' ⊗ M'')) ≅ L ⊗ (L' ⊗ L'') made from the inverse tensor comparisons and the `φ`s is the
isomorphism F((M ⊗ M') ⊗ M'') ≅ (L ⊗ L') ⊗ L'' made in the same way, followed by
`α_{L,L',L''}`. -/
lemma mapIso_associator_trans {M M' M'' : C} {L L' L'' : D} (φ : F.obj M ≅ L)
    (φ' : F.obj M' ≅ L') (φ'' : F.obj M'' ≅ L'') :
    F.mapIso (α_ M M' M'') ≪≫ (μIso F M (M' ⊗ M'')).symm ≪≫
        (φ ⊗ᵢ ((μIso F M' M'').symm ≪≫ (φ' ⊗ᵢ φ''))) =
      ((μIso F (M ⊗ M') M'').symm ≪≫ (((μIso F M M').symm ≪≫ (φ ⊗ᵢ φ')) ⊗ᵢ φ'')) ≪≫
        α_ L L' L'' := by
  ext
  simp only [Iso.trans_hom, Functor.mapIso_hom, Iso.symm_hom, μIso_inv, tensorIso_hom,
    Category.assoc]
  rw [map_associator_assoc, μ_δ_assoc, ← id_tensorHom, tensorHom_comp_tensorHom,
    Category.id_comp, μ_δ_assoc, ← Category.id_comp φ''.hom, ← tensorHom_comp_tensorHom,
    Category.assoc, associator_naturality, tensorHom_id, Category.id_comp]

/-- The left unitality axiom of a monoidal functor `F`, for an isomorphism φ : F(M) ≅ L:
F(λ_M) followed by `φ` is the inverse tensor comparison F(𝟙 ⊗ M) ≅ F(𝟙) ⊗ F(M), followed by
the inverse unit comparison tensored with `φ`, and by `λ_L`. -/
lemma mapIso_leftUnitor_trans {M : C} {L : D} (φ : F.obj M ≅ L) :
    F.mapIso (λ_ M) ≪≫ φ = ((μIso F (𝟙_ C) M).symm ≪≫ ((εIso F).symm ⊗ᵢ φ)) ≪≫ λ_ L := by
  ext
  simp [tensorHom_def]

/-- The right unitality axiom of a monoidal functor `F`, for an isomorphism φ : F(M) ≅ L:
F(ρ_M) followed by `φ` is the inverse tensor comparison F(M ⊗ 𝟙) ≅ F(M) ⊗ F(𝟙), followed by
`φ` tensored with the inverse unit comparison, and by ρ_L. -/
lemma mapIso_rightUnitor_trans {M : C} {L : D} (φ : F.obj M ≅ L) :
    F.mapIso (ρ_ M) ≪≫ φ = ((μIso F M (𝟙_ C)).symm ≪≫ (φ ⊗ᵢ (εIso F).symm)) ≪≫ ρ_ L := by
  ext
  simp [tensorHom_def']

end Monoidal

/-- The braiding axiom of a braided monoidal functor `F`, for isomorphisms φ : F(M) ≅ L and
φ' : F(M') ≅ L': F(β_{M,M'}) followed by F(M' ⊗ M) ≅ L' ⊗ L is F(M ⊗ M') ≅ L ⊗ L' followed
by `β_{L,L'}`. -/
lemma mapIso_braiding_trans [BraidedCategory C] [BraidedCategory D] (F : C ⥤ D) [F.Braided]
    {M M' : C} {L L' : D} (φ : F.obj M ≅ L) (φ' : F.obj M' ≅ L') :
    F.mapIso (β_ M M') ≪≫ (μIso F M' M).symm ≪≫ (φ' ⊗ᵢ φ) =
      ((μIso F M M').symm ≪≫ (φ ⊗ᵢ φ')) ≪≫ β_ L L' := by
  ext
  simp [Functor.map_braiding]

end CategoryTheory.Functor.Monoidal
