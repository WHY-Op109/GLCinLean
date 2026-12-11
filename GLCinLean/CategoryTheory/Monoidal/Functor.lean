/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5
-/
module

public import Mathlib.CategoryTheory.Monoidal.Braided.Basic
public import Mathlib.CategoryTheory.Monoidal.NaturalTransformation
public import TauCeti.CategoryTheory.Monoidal.NaturalTransformation
public import TauCeti.CategoryTheory.Monoidal.Rigid.Functor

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

A monoidal functor `F` sends an isomorphism e : X ⊗ M ≅ 𝟙 to an isomorphism
F(X) ⊗ F(M) ≅ 𝟙, so it preserves tensor inverses given by isomorphisms. The constant functor at
the unit object is monoidal.

## Main definitions

* `CategoryTheory.Functor.constTensorUnitCoreMonoidal` and the instance
  `CategoryTheory.Functor.Monoidal.constTensorUnit`: the monoidal structure of the constant
  functor at the unit object, with its comparisons `CategoryTheory.Functor.const_tensorUnit_ε`,
  `const_tensorUnit_η`, `const_tensorUnit_μ` and `const_tensorUnit_δ`.
* `CategoryTheory.Functor.Monoidal.mapTensorIsoUnit`: the isomorphism F(X) ⊗ F(M) ≅ 𝟙 that a
  monoidal functor `F` makes of an isomorphism X ⊗ M ≅ 𝟙.

## Main statements

* `CategoryTheory.Functor.Monoidal.mapIso_associator_trans`
* `CategoryTheory.Functor.Monoidal.mapIso_leftUnitor_trans`
* `CategoryTheory.Functor.Monoidal.mapIso_rightUnitor_trans`
* `CategoryTheory.Functor.Monoidal.mapIso_braiding_trans`
* `CategoryTheory.Functor.Monoidal.mapIso_μIso_symm_trans_tensorIso` and
  `CategoryTheory.Functor.Monoidal.mapIso_εIso_symm_trans_εIso_symm`: a monoidal square of monoidal
  functors carries tensor products of pairs and the unit pair to the same. The proof uses that a
  monoidal natural transformation commutes with the inverse tensor comparisons, Tau Ceti's
  `CategoryTheory.NatTrans.IsMonoidal.δ_comp_tensorHom_app`.
* `CategoryTheory.Functor.Monoidal.mapTensorIsoUnit_tensorIso_trans`,
  `CategoryTheory.Functor.Monoidal.mapTensorIsoUnit_id`,
  `CategoryTheory.Functor.Monoidal.mapTensorIsoUnit_comp` and
  `CategoryTheory.Functor.Monoidal.tensorIso_app_trans_mapTensorIsoUnit`: `mapTensorIsoUnit` is
  compatible with tensor products of isomorphisms, with the identity functor, with composites of
  monoidal functors and with monoidal isomorphisms of monoidal functors.
-/

@[expose] public section

open CategoryTheory MonoidalCategory Functor.LaxMonoidal Functor.OplaxMonoidal

namespace CategoryTheory.Functor

variable (C D : Type*) [Category C] [MonoidalCategory C] [Category D] [MonoidalCategory D]

/-- The constant functor `C ⥤ D` at the unit object `𝟙_ D` is monoidal: its unit comparison
`𝟙_ D ≅ 𝟙_ D` is the identity, and its tensor comparison `𝟙_ D ⊗ 𝟙_ D ≅ 𝟙_ D` is the left unitor
of `𝟙_ D` for all objects of `C`. -/
def constTensorUnitCoreMonoidal : ((Functor.const C).obj (𝟙_ D)).CoreMonoidal where
  εIso := Iso.refl _
  μIso _ _ := λ_ (𝟙_ D)
  associativity _ _ _ := by simp [unitors_equal]
  left_unitality _ := by simp
  right_unitality _ := by simp [unitors_equal]

instance Monoidal.constTensorUnit : ((Functor.const C).obj (𝟙_ D)).Monoidal :=
  (constTensorUnitCoreMonoidal C D).toMonoidal

@[simp] lemma const_tensorUnit_ε : ε ((Functor.const C).obj (𝟙_ D)) = 𝟙 (𝟙_ D) := rfl

@[simp] lemma const_tensorUnit_η : η ((Functor.const C).obj (𝟙_ D)) = 𝟙 (𝟙_ D) := rfl

@[simp] lemma const_tensorUnit_μ (X Y : C) :
    μ ((Functor.const C).obj (𝟙_ D)) X Y = (λ_ (𝟙_ D)).hom := rfl

@[simp] lemma const_tensorUnit_δ (X Y : C) :
    δ ((Functor.const C).obj (𝟙_ D)) X Y = (λ_ (𝟙_ D)).inv := rfl

end CategoryTheory.Functor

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
  have h := NatTrans.IsMonoidal.δ_comp_tensorHom_app τ.inv M M'
  rw [comp_δ, comp_δ, Category.assoc] at h
  ext
  simp only [Iso.trans_hom, Functor.mapIso_hom, Iso.symm_hom, μIso_inv, tensorIso_hom,
    Iso.app_inv, Functor.map_comp, Category.assoc]
  rw [← δ_natural, ← reassoc_of% h, tensorHom_comp_tensorHom]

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

/-- **A monoidal functor preserves tensor inverses.** For a monoidal functor `F : C ⥤ D` and an
isomorphism `e : X ⊗ M ≅ 𝟙_ C`, the isomorphism F(X) ⊗ F(M) ≅ F(X ⊗ M) ≅ F(𝟙) ≅ 𝟙 given by the
tensor comparison of `F`, `F.mapIso e` and the inverse of the unit comparison of `F`. Mathlib's
`CategoryTheory.unitOfTensorIsoUnit` is the same formula for a monoidal functor into a category of
endofunctors. -/
@[simps!]
def mapTensorIsoUnit (F : C ⥤ D) [F.Monoidal] {X M : C} (e : X ⊗ M ≅ 𝟙_ C) :
    F.obj X ⊗ F.obj M ≅ 𝟙_ D :=
  μIso F X M ≪≫ F.mapIso e ≪≫ (εIso F).symm

/-- For isomorphisms `a : X ≅ X'`, `b : M ≅ M'` and `e : X' ⊗ M' ≅ 𝟙_ C`, the image under a
monoidal functor `F` of `a ⊗ b` followed by `e` is F(a) ⊗ F(b) followed by the image of `e`. -/
lemma mapTensorIsoUnit_tensorIso_trans (F : C ⥤ D) [F.Monoidal] {X X' M M' : C} (a : X ≅ X')
    (b : M ≅ M') (e : X' ⊗ M' ≅ 𝟙_ C) :
    mapTensorIsoUnit F ((a ⊗ᵢ b) ≪≫ e) = (F.mapIso a ⊗ᵢ F.mapIso b) ≪≫ mapTensorIsoUnit F e := by
  ext
  simp

/-- The image of `e : X ⊗ M ≅ 𝟙_ C` under a composite `F ⋙ G` of monoidal functors is the image
under `G` of the image under `F`. -/
lemma mapTensorIsoUnit_comp {E : Type*} [Category E] [MonoidalCategory E] (F : C ⥤ D)
    (G : D ⥤ E) [F.Monoidal] [G.Monoidal] {X M : C} (e : X ⊗ M ≅ 𝟙_ C) :
    mapTensorIsoUnit (F ⋙ G) e = mapTensorIsoUnit G (mapTensorIsoUnit F e) := by
  ext
  simp

/-- A monoidal isomorphism τ : F ≅ G of monoidal functors carries the image of `e : X ⊗ M ≅ 𝟙_ C`
under `F` to its image under `G`: τ ⊗ τ followed by the image under `G` is the image under `F`. -/
lemma tensorIso_app_trans_mapTensorIsoUnit {F G : C ⥤ D} [F.Monoidal] [G.Monoidal] (τ : F ≅ G)
    [NatTrans.IsMonoidal τ.hom] {X M : C} (e : X ⊗ M ≅ 𝟙_ C) :
    (τ.app X ⊗ᵢ τ.app M) ≪≫ mapTensorIsoUnit G e = mapTensorIsoUnit F e := by
  ext
  simpa using NatTrans.tensorHom_app_comp_μ_map_comp_η τ.hom e.hom

/-- The image of `e : X ⊗ M ≅ 𝟙_ C` under the identity functor is `e`. -/
@[simp]
lemma mapTensorIsoUnit_id {X M : C} (e : X ⊗ M ≅ 𝟙_ C) : mapTensorIsoUnit (𝟭 C) e = e := by
  ext
  simp

end CategoryTheory.Functor.Monoidal
