/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5
-/
module

public import Mathlib.CategoryTheory.Monoidal.Braided.Basic
public import TauCeti.CategoryTheory.Monoidal.InvertibleObject

/-!
# Tensoring with an object that has a tensor inverse is fully faithful

In a braided monoidal category, an isomorphism `L ⊗ M ≅ 𝟙` makes `L ⊗ -` fully faithful. The
equivalence `- ⊗ L` with inverse `- ⊗ M` is Tau Ceti's
`CategoryTheory.MonoidalCategory.tensorRightEquivalenceOfIso`; this file carries it to the left
factor by the braiding.

## Main definitions

* `CategoryTheory.MonoidalCategory.fullyFaithfulTensorLeftOfIso`: `L ⊗ -` is fully faithful.
-/

@[expose] public section

namespace CategoryTheory.MonoidalCategory

open CategoryTheory

/-- **Tensoring with an object that has a tensor inverse is fully faithful.** In a braided monoidal
category, an isomorphism `e : L ⊗ M ≅ 𝟙_ C` makes `L ⊗ -` fully faithful: it is isomorphic, by
the braiding, to `- ⊗ L`, which is an equivalence with inverse `- ⊗ M`
(`CategoryTheory.MonoidalCategory.tensorRightEquivalenceOfIso`, applied to `e` and to
`β_ M L ≪≫ e`). -/
noncomputable def fullyFaithfulTensorLeftOfIso {C : Type*} [Category C] [MonoidalCategory C]
    [BraidedCategory C] {L M : C} (e : L ⊗ M ≅ 𝟙_ C) : (tensorLeft L).FullyFaithful :=
  (tensorRightEquivalenceOfIso e (β_ M L ≪≫ e)).fullyFaithfulFunctor.ofIso
    (BraidedCategory.tensorLeftIsoTensorRight L).symm

end CategoryTheory.MonoidalCategory
