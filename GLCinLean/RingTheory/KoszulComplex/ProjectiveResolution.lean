/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.6
-/
module

public import TauCeti.CategoryTheory.Abelian.Projective.Resolution
public import TauCeti.RingTheory.KoszulComplex.Basic
import Mathlib.Algebra.Category.ModuleCat.Projective

/-!
# The Koszul complex as a projective resolution

Let φ be a linear form on a projective module M over a commutative ring R, with image the ideal I.
The terms ⋀ⁿ M of the Koszul complex of φ are projective, and its homology in degree 0 is R/I. So
the complex is a projective resolution of R/I when it is exact in every positive degree.

## Main definitions and statements

* `TauCeti.koszulComplex.projectiveResolution`: this projective resolution of R/I.
* `TauCeti.koszulComplex.projectiveResolution_complex`: its complex is the Koszul complex.
* `TauCeti.koszulComplex.projectiveResolution_π_f_zero`: its augmentation is the isomorphism
  ⋀⁰ M ≅ R followed by the quotient map.
-/

public section

noncomputable section

open CategoryTheory

universe u

namespace TauCeti.koszulComplex

/-- Let M be a projective module over a commutative ring R, and φ a linear form on M with image the
ideal I, whose Koszul complex is exact in every positive degree. Then the Koszul complex of φ is a
projective resolution of R/I. Its augmentation ⋀⁰ M → R/I is the isomorphism ⋀⁰ M ≅ R followed by
the quotient map. -/
@[expose]
def projectiveResolution {R M : Type u} [CommRing R] [AddCommGroup M] [Module R M]
    [Module.Projective R M] (φ : Module.Dual R M) {I : Ideal R} (hI : LinearMap.range φ = I)
    (h : ∀ k, (koszulComplex φ).ExactAt (k + 1)) :
    ProjectiveResolution (ModuleCat.of R (R ⧸ I)) :=
  let ε : (koszulComplex φ).X 0 ⟶ ModuleCat.of R (R ⧸ I) :=
    ModuleCat.ofHom (I.mkQ ∘ₗ (exteriorPower.zeroEquiv R M).toLinearMap)
  have hε : Function.Exact (koszulDifferential φ 0)
      (I.mkQ ∘ₗ (exteriorPower.zeroEquiv R M).toLinearMap) := by
    rw [LinearMap.exact_iff, LinearMap.ker_comp, Submodule.ker_mkQ, ← hI,
      ← map_zeroEquiv_range_koszulDifferential_zero,
      Submodule.comap_map_eq_of_injective (exteriorPower.zeroEquiv R M).injective]
  have : Epi ε := (ModuleCat.epi_iff_surjective _).2
    (I.mkQ_surjective.comp (exteriorPower.zeroEquiv R M).surjective)
  have hd : (koszulComplex φ).d 1 0 ≫ ε = 0 := by
    rw [koszulComplex_d]
    exact ModuleCat.hom_ext hε.linearMap_comp_eq_zero
  (koszulComplex φ).toProjectiveResolution ε hd
    (fun n ↦ by exact inferInstanceAs (Projective (ModuleCat.of R (⋀[R]^n M))))
    (by
      rw [ShortComplex.ShortExact.moduleCat_exact_iff_function_exact]
      simp only [koszulComplex_d]
      exact hε) h

/-- The complex of `projectiveResolution` is the Koszul complex. -/
@[simp]
theorem projectiveResolution_complex {R M : Type u} [CommRing R] [AddCommGroup M] [Module R M]
    [Module.Projective R M] (φ : Module.Dual R M) {I : Ideal R} (hI : LinearMap.range φ = I)
    (h : ∀ k, (koszulComplex φ).ExactAt (k + 1)) :
    (projectiveResolution φ hI h).complex = koszulComplex φ :=
  rfl

/-- The augmentation of `projectiveResolution` is the isomorphism ⋀⁰ M ≅ R followed by the quotient
map. -/
@[simp]
theorem projectiveResolution_π_f_zero {R M : Type u} [CommRing R] [AddCommGroup M] [Module R M]
    [Module.Projective R M] (φ : Module.Dual R M) {I : Ideal R} (hI : LinearMap.range φ = I)
    (h : ∀ k, (koszulComplex φ).ExactAt (k + 1)) :
    (projectiveResolution φ hI h).π.f 0 =
      ModuleCat.ofHom (I.mkQ ∘ₗ (exteriorPower.zeroEquiv R M).toLinearMap) :=
  ChainComplex.toSingle₀Equiv_symm_apply_f_zero _ _

end TauCeti.koszulComplex
