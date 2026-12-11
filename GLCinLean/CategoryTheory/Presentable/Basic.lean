/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5
-/
module

public import Mathlib.CategoryTheory.Presentable.Basic

/-!
# Accessibility of a constant functor

A constant functor C ⥤ D is κ-accessible for every regular cardinal κ: it preserves the colimits
over each κ-filtered category. Mathlib has this instance only for a constant functor C ⥤ C
(`Mathlib.CategoryTheory.Presentable.Basic`).

## Main statements

* `CategoryTheory.Functor.isCardinalAccessible_const_obj`: a constant functor C ⥤ D is
  κ-accessible for every regular cardinal κ.
-/

public section

universe w

namespace CategoryTheory.Functor

variable {C : Type*} [Category* C] {D : Type*} [Category* D]

/-- A constant functor C ⥤ D is κ-accessible for every regular cardinal κ: it preserves the
colimits over each κ-filtered category, since such a category is nonempty and connected. Mathlib
has this instance only for a constant functor C ⥤ C. -/
theorem isCardinalAccessible_const_obj (κ : Cardinal.{w}) [Fact κ.IsRegular] (A : D) :
    ((const C).obj A).IsCardinalAccessible κ where
  preservesColimitOfShape J _ _ :=
    { preservesColimit {F} :=
        { preserves {c} _ := ⟨by
            have h := isFiltered_of_isCardinalFiltered J κ
            have (j : J) : IsIso ((((const C).obj A).mapCocone c).ι.app j) := by
              dsimp
              infer_instance
            exact IsEventuallyConstantFrom.isColimitOfIsIso (i₀ := h.nonempty.some)
              (fun _ _ ↦ by dsimp; infer_instance) _⟩ } }

end CategoryTheory.Functor
