/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5
-/
module

public import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.CoherenceLemmas

/-!
# Isomorphisms determined by tensoring with an object that has a tensor inverse

In a monoidal category `C`, let `L` be an object for which `L ⊗ -` is fully faithful; this holds
when `L` has a tensor inverse, by Tau Ceti's
`CategoryTheory.MonoidalCategory.MonoidalLeftAction.actionLeftEquivOfIso` for the action of `C` on
itself. For isomorphisms a : A ≅ L, c : L ⊗ B ≅ T and g : A ⊗ D ≅ T, there is a unique
isomorphism d : D ≅ B for which a ⊗ d followed by `c` is `g`. This defines an isomorphism by a
property instead of a formula.

In a braided monoidal category, an isomorphism e : M ⊗ N ≅ 𝟙 cancels `M` against `N` in
M ⊗ (X ⊗ N) for every object `X`.

## Main definitions

* `CategoryTheory.Functor.FullyFaithful.isoOfTensorIso`: the isomorphism d : D ≅ B.
* `CategoryTheory.MonoidalCategory.tensorTensorIsoOfIso`: the isomorphism M ⊗ (X ⊗ N) ≅ X.

## Main statements

* `CategoryTheory.Functor.FullyFaithful.tensorHom_isoOfTensorIso_hom_comp`: the property that
  defines `isoOfTensorIso`.
* `CategoryTheory.Functor.FullyFaithful.eq_isoOfTensorIso_hom`: every morphism with this property
  is `isoOfTensorIso`.
-/

@[expose] public section

namespace CategoryTheory

open MonoidalCategory

variable {C : Type*} [Category C] [MonoidalCategory C]

namespace Functor.FullyFaithful

variable {L A B D T : C} (hL : (tensorLeft L).FullyFaithful) (a : A ≅ L) (c : L ⊗ B ≅ T)
  (g : A ⊗ D ≅ T)

/-- **An isomorphism determined by tensoring with `L`.** When `L ⊗ -` is fully faithful, the
isomorphisms a : A ≅ L, c : L ⊗ B ≅ T and g : A ⊗ D ≅ T give the isomorphism d : D ≅ B for which
a ⊗ d followed by `c` is `g` (`tensorHom_isoOfTensorIso_hom_comp`), and it is the only morphism
D ⟶ B with this property (`eq_isoOfTensorIso_hom`). It is the preimage under `L ⊗ -` of
L ⊗ D ≅ A ⊗ D ≅ T ≅ L ⊗ B, made of a⁻¹ ⊗ D, `g` and c⁻¹. -/
def isoOfTensorIso : D ≅ B :=
  hL.preimageIso (whiskerRightIso a.symm D ≪≫ g ≪≫ c.symm)

/-- The property that defines `isoOfTensorIso`: a ⊗ d followed by `c` is `g`. -/
@[reassoc]
lemma tensorHom_isoOfTensorIso_hom_comp :
    (a.hom ⊗ₘ (hL.isoOfTensorIso a c g).hom) ≫ c.hom = g.hom := by
  have : L ◁ (hL.isoOfTensorIso a c g).hom = (whiskerRightIso a.symm D ≪≫ g ≪≫ c.symm).hom :=
    hL.map_preimage (whiskerRightIso a.symm D ≪≫ g ≪≫ c.symm).hom
  rw [tensorHom_def, Category.assoc, this]
  simp

/-- `isoOfTensorIso` is the only morphism d : D ⟶ B for which a ⊗ d followed by `c` is `g`. -/
lemma eq_isoOfTensorIso_hom (d : D ⟶ B) (h : (a.hom ⊗ₘ d) ≫ c.hom = g.hom) :
    d = (hL.isoOfTensorIso a c g).hom := by
  apply hL.map_injective
  change L ◁ d = L ◁ (hL.isoOfTensorIso a c g).hom
  rw [← cancel_epi (a.hom ▷ D), ← cancel_mono c.hom, Category.assoc, Category.assoc,
    ← tensorHom_def_assoc, ← tensorHom_def_assoc, h, tensorHom_isoOfTensorIso_hom_comp]

/-- When `A` is `L`, `a` is the identity and `g` is `c`, the isomorphism `isoOfTensorIso` is the
identity. -/
example (c : L ⊗ B ≅ T) : hL.isoOfTensorIso (Iso.refl L) c c = Iso.refl B :=
  (Iso.ext (hL.eq_isoOfTensorIso_hom (Iso.refl L) c c (𝟙 B) (by simp))).symm

end Functor.FullyFaithful

namespace MonoidalCategory

variable [BraidedCategory C] {M N : C}

/-- For an isomorphism e : M ⊗ N ≅ 𝟙 in a braided monoidal category and an object `X`, the
isomorphism M ⊗ (X ⊗ N) ≅ X: the inverse associator, the braiding of `M` and `X` tensored with
`N`, the associator, `X` tensored with `e`, and the right unitor of `X`. -/
def tensorTensorIsoOfIso (e : M ⊗ N ≅ 𝟙_ C) (X : C) : M ⊗ (X ⊗ N) ≅ X :=
  (α_ M X N).symm ≪≫ whiskerRightIso (β_ M X) N ≪≫ α_ X M N ≪≫ whiskerLeftIso X e ≪≫ ρ_ X

/-- For `X = 𝟙`, `tensorTensorIsoOfIso e 𝟙` is M ⊗ (𝟙 ⊗ N) ≅ M ⊗ N, by the left unitor of `N`,
followed by `e`. -/
example (e : M ⊗ N ≅ 𝟙_ C) :
    tensorTensorIsoOfIso e (𝟙_ C) = whiskerLeftIso M (λ_ N) ≪≫ e := by
  ext
  simp [tensorTensorIsoOfIso, braiding_tensorUnit_right, unitors_inv_equal]

end MonoidalCategory

end CategoryTheory
