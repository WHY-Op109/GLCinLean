/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5
-/
module

public import GLCinLean.CategoryTheory.Monoidal.InvertibleObject
public import TauCeti.AlgebraicGeometry.LineBundle.Monoidal
public import TauCeti.CategoryTheory.Monoidal.Action.Basic

/-!
# The inverse of an invertible sheaf in the monoidal category of invertible sheaves

Tau Ceti gives the dual `InvertibleSheaf.dual L` of an invertible sheaf `L` on a scheme `X`, the
dual `InvertibleSheaf.dualCongr e` of an isomorphism `e`, with `InvertibleSheaf.dualCongr_refl`
and `InvertibleSheaf.dualCongr_trans`, and the evaluation L ⊗ L⁻¹ ≅ 𝟙 in the monoidal category
`InvertibleSheaf X` (`InvertibleSheaf.tensorDualUnitIso L`), which the dual of an isomorphism
respects (`InvertibleSheaf.tensorDualUnitIso_naturality`). This file shows that `L ⊗ -` is fully
faithful, and that the dual of an isomorphism is the only morphism that respects the evaluation.

## Main definitions

* `GLCinLean.InvertibleSheaf.fullyFaithfulTensorLeft L`: `L ⊗ -` is fully faithful.

## Main statements

* `GLCinLean.InvertibleSheaf.eq_dualCongr_hom`: the dual of an isomorphism is the only morphism
  that respects the evaluation.
-/

@[expose] public section

universe u

open CategoryTheory MonoidalCategory
open _root_.AlgebraicGeometry TauCeti.AlgebraicGeometry

noncomputable section

namespace GLCinLean.InvertibleSheaf

variable {X : Scheme.{u}}

/-- Tensoring on the left with an invertible sheaf `L` is fully faithful on invertible sheaves,
since `L` has the tensor inverse L⁻¹, by Tau Ceti's isomorphisms L ⊗ L⁻¹ ≅ 𝟙
(`InvertibleSheaf.tensorDualUnitIso L`) and L⁻¹ ⊗ L ≅ 𝟙 (`InvertibleSheaf.dualTensorUnitIso L`). It
is the functor of Tau Ceti's equivalence `MonoidalLeftAction.actionLeftEquivOfIso` for the action of
`InvertibleSheaf X` on itself. -/
def fullyFaithfulTensorLeft (L : InvertibleSheaf X) : (tensorLeft L).FullyFaithful :=
  (MonoidalLeftAction.actionLeftEquivOfIso (InvertibleSheaf X)
    (InvertibleSheaf.dualTensorUnitIso L)
    (InvertibleSheaf.tensorDualUnitIso L)).fullyFaithfulFunctor.ofIso
      (eqToIso (MonoidalLeftAction.actionLeftEquivOfIso_functor _ _ _))

/-- The dual of an isomorphism `e : L ≅ K` is the only morphism d : L⁻¹ ⟶ K⁻¹ for which
`e ⊗ d` followed by the evaluation of `K` is the evaluation of `L`. -/
lemma eq_dualCongr_hom {L K : InvertibleSheaf X} (e : L ≅ K)
    (d : InvertibleSheaf.dual L ⟶ InvertibleSheaf.dual K)
    (h : (e.hom ⊗ₘ d) ≫ (InvertibleSheaf.tensorDualUnitIso K).hom =
      (InvertibleSheaf.tensorDualUnitIso L).hom) :
    d = (InvertibleSheaf.dualCongr e).hom :=
  ((fullyFaithfulTensorLeft K).eq_isoOfTensorIso_hom e _ _ d h).trans
    ((fullyFaithfulTensorLeft K).eq_isoOfTensorIso_hom e _ _ _
      (InvertibleSheaf.tensorDualUnitIso_naturality e)).symm

end GLCinLean.InvertibleSheaf

end
