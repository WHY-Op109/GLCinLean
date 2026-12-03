/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5
-/
module

public import Mathlib.CategoryTheory.Monoidal.Braided.Basic
public import Mathlib.CategoryTheory.Monoidal.NaturalTransformation

/-!
# Monoidal functors on isomorphisms to fixed objects

For a monoidal functor `F : C ⥤ D`, the pairs of an object `M` of `C` and an isomorphism
φ : F(M) ≅ L to an object `L` of `D` have a tensor product
(M ⊗ M', F(M ⊗ M') ≅ F(M) ⊗ F(M') ≅ L ⊗ L'), by the inverse of the tensor comparison of `F`.
This file states the associativity and unitality axioms of `F`, and the braiding axiom for a
braided `F`, as equations between these isomorphisms, over the associator, the unitors and the
braiding of `D`.

A monoidal isomorphism τ : F ⋙ G' ≅ G ⋙ F' between two composites of monoidal functors sends a
pair (M, φ : F(M) ≅ L) to the pair (G(M), τ⁻¹ followed by G'(φ)). This file shows that this
operation carries tensor products of pairs to tensor products and the unit pair to the unit pair,
up to the comparisons of `G` and `G'`.

## Main statements

* `CategoryTheory.Functor.Monoidal.mapIso_associator_trans`
* `CategoryTheory.Functor.Monoidal.mapIso_leftUnitor_trans`
* `CategoryTheory.Functor.Monoidal.mapIso_rightUnitor_trans`
* `CategoryTheory.Functor.Monoidal.mapIso_braiding_trans`
* `CategoryTheory.NatTrans.δ_comp_tensorHom_app`: a monoidal natural transformation
  commutes with the inverse tensor comparisons.
* `CategoryTheory.Functor.Monoidal.mapIso_μIso_symm_trans_tensorIso` and
  `CategoryTheory.Functor.Monoidal.mapIso_εIso_symm_trans_εIso_symm`: a monoidal square of monoidal
  functors carries tensor products of pairs and the unit pair to the same.
-/

@[expose] public section

open CategoryTheory MonoidalCategory Functor.LaxMonoidal Functor.OplaxMonoidal

namespace CategoryTheory.NatTrans

variable {C D : Type*} [Category C] [MonoidalCategory C] [Category D] [MonoidalCategory D]

/-- A monoidal natural transformation τ : F ⟶ G of monoidal functors commutes with the inverse
tensor comparisons: δ_F followed by τ ⊗ τ is τ followed by δ_G. -/
@[reassoc]
lemma δ_comp_tensorHom_app {F G : C ⥤ D} [F.Monoidal] [G.Monoidal] (τ : F ⟶ G)
    [NatTrans.IsMonoidal τ] (X Y : C) :
    δ F X Y ≫ (τ.app X ⊗ₘ τ.app Y) = τ.app (X ⊗ Y) ≫ δ G X Y := by
  rw [← cancel_epi (μ F X Y), Functor.Monoidal.μ_δ_assoc, NatTrans.IsMonoidal.tensor_assoc,
    Functor.Monoidal.μ_δ, Category.comp_id]

end CategoryTheory.NatTrans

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

section Square

variable {C' D' : Type*} [Category C'] [MonoidalCategory C'] [Category D'] [MonoidalCategory D']
  (F : C ⥤ C') (F' : D ⥤ D') (G : C ⥤ D) (G' : C' ⥤ D') [F.Monoidal] [F'.Monoidal] [G.Monoidal]
  [G'.Monoidal] (τ : F ⋙ G' ≅ G ⋙ F') [NatTrans.IsMonoidal τ.hom]

/-- The inverse of a monoidal isomorphism τ : F ⋙ G' ≅ G ⋙ F' of monoidal functors commutes with
the inverse tensor comparisons: τ⁻¹ at M ⊗ M', followed by the inverse tensor comparison of
`F ⋙ G'`, is the inverse tensor comparison of `G ⋙ F'`, followed by τ⁻¹ ⊗ τ⁻¹. -/
@[reassoc]
lemma inv_app_tensor_comp_map_δ_comp_δ (M M' : C) :
    τ.inv.app (M ⊗ M') ≫ G'.map (δ F M M') ≫ δ G' (F.obj M) (F.obj M') =
      F'.map (δ G M M') ≫ δ F' (G.obj M) (G.obj M') ≫ (τ.inv.app M ⊗ₘ τ.inv.app M') := by
  have h := NatTrans.δ_comp_tensorHom_app τ.inv M M'
  rw [Functor.OplaxMonoidal.comp_δ, Functor.OplaxMonoidal.comp_δ, Category.assoc] at h
  exact h.symm

/-- **A monoidal square of monoidal functors carries the tensor product of isomorphisms to fixed
objects to the tensor product.** For monoidal functors `F : C ⥤ C'`, `F' : D ⥤ D'`, `G : C ⥤ D`
and `G' : C' ⥤ D'` and a monoidal isomorphism τ : F ⋙ G' ≅ G ⋙ F', a pair of `M : C` and
φ : F(M) ≅ L goes to the pair of G(M) and τ⁻¹ followed by G'(φ) : F'(G(M)) ≅ G'(L). For
φ : F(M) ≅ L and φ' : F(M') ≅ L', the image of the tensor product
(M ⊗ M', F(M ⊗ M') ≅ F(M) ⊗ F(M') ≅ L ⊗ L') of the two pairs, carried along the inverse tensor
comparison G'(L ⊗ L') ≅ G'(L) ⊗ G'(L'), is isomorphic to the tensor product of their images by
the inverse tensor comparison G(M ⊗ M') ≅ G(M) ⊗ G(M'): F' of this comparison, followed by the
isomorphism of the tensor product of the images, is the isomorphism of the image of the tensor
product. -/
lemma mapIso_μIso_symm_trans_tensorIso {M M' : C} {L L' : C'} (φ : F.obj M ≅ L)
    (φ' : F.obj M' ≅ L') :
    F'.mapIso (μIso G M M').symm ≪≫ (μIso F' (G.obj M) (G.obj M')).symm ≪≫
        (((τ.app M).symm ≪≫ G'.mapIso φ) ⊗ᵢ ((τ.app M').symm ≪≫ G'.mapIso φ')) =
      ((τ.app (M ⊗ M')).symm ≪≫ G'.mapIso ((μIso F M M').symm ≪≫ (φ ⊗ᵢ φ'))) ≪≫
        (μIso G' L L').symm := by
  ext
  simp only [Iso.trans_hom, Functor.mapIso_hom, Iso.symm_hom, μIso_inv, tensorIso_hom,
    Iso.app_inv, Functor.map_comp, Category.assoc]
  rw [← δ_natural, inv_app_tensor_comp_map_δ_comp_δ_assoc, tensorHom_comp_tensorHom]

/-- **A monoidal square of monoidal functors carries the unit pair to the unit pair.** In the
situation of `mapIso_μIso_symm_trans_tensorIso`, the image of the pair (𝟙, F(𝟙) ≅ 𝟙) of the
inverse unit comparison of `F`, carried along the inverse unit comparison G'(𝟙) ≅ 𝟙, is
isomorphic to the pair (𝟙, F'(𝟙) ≅ 𝟙) by the inverse unit comparison G(𝟙) ≅ 𝟙: F' of this
comparison, followed by the inverse unit comparison of `F'`, is τ⁻¹, followed by G' of the
inverse unit comparison of `F` and by that of `G'`. -/
lemma mapIso_εIso_symm_trans_εIso_symm :
    F'.mapIso (εIso G).symm ≪≫ (εIso F').symm =
      (τ.app (𝟙_ C)).symm ≪≫ G'.mapIso (εIso F).symm ≪≫ (εIso G').symm := by
  have h := NatTrans.IsMonoidal.unit (τ := τ.inv)
  simp only [Functor.LaxMonoidal.comp_ε] at h
  ext
  simp only [Iso.trans_hom, Functor.mapIso_hom, Iso.symm_hom, εIso_inv, Iso.app_inv]
  rw [← cancel_epi (ε F' ≫ F'.map (ε G))]
  simp only [Category.assoc] at h ⊢
  rw [reassoc_of% h]
  simp

end Square

end CategoryTheory.Functor.Monoidal
