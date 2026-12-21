/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, GPT-6.2-sol
-/
module

public import Mathlib.Basic.Complex.Basic
public import TauCeti.Algebra.Category.ModuleCat.Quotient
public import TauCeti.AlgebraicGeometry.Modules.FinitePresentation.Basic
public import TauCeti.AlgebraicGeometry.Modules.Perfect.Basic

/-!
# A perfect skyscraper sheaf on the affine line

The skyscraper sheaf at the origin of the affine line over ℂ is a perfect object of the derived
category of module sheaves, in the sense of [StacksProject] Definition 20.49.1 (tag 08CM).
It is nonzero and its underlying module sheaf is not locally free. The global Koszul resolution
is the mapping cone of multiplication by the coordinate x between copies of the structure sheaf
placed in degree zero.

## References

* [StacksProject] The Stacks Project Authors, *The Stacks Project*,
  `https://stacks.math.columbia.edu/tag/08CM`.
-/

public section

namespace GLCinLean.Examples

open CategoryTheory Limits AlgebraicGeometry DerivedCategory

/-- Let A = ℂ[x] and let F be the module sheaf associated to A/(x) on Spec A, the skyscraper sheaf
at the origin. In the standard model of the derived category of module sheaves, F in degree zero
is perfect, in the sense of [StacksProject] Definition 20.49.1
(`https://stacks.math.columbia.edu/tag/08CM`), and is nonzero. The sheaf F is not locally free.

The short exact sequence of A-modules with first map multiplication by x gives a strictly
perfect resolution of F: the mapping cone of multiplication by x on the structure sheaf in
degree zero, with its two terms in degrees −1 and 0. The quotient A/(x) is nonzero since x is not
a unit. Local freeness would make this finite module projective, hence torsion-free over the
domain A, but x annihilates the nonzero class of 1 in A/(x). -/
theorem isPerfectComplex_skyscraper_affineLine :
    let A := CommRingCat.of (Polynomial ℂ)
    let M := ModuleCat.of A (A ⧸ Ideal.span ({Polynomial.X} : Set A))
    letI := HasDerivedCategory.standard (Spec A).Modules
    let F := (tilde.functor A).obj M
    let E := (singleFunctor (Spec A).Modules 0).obj F
    Scheme.Modules.isPerfect (Spec A) E ∧ ¬ IsZero E ∧ ¬ F.IsLocallyFree := by
  let A := CommRingCat.of (Polynomial ℂ)
  let I := Ideal.span ({Polynomial.X} : Set A)
  let M := ModuleCat.of A (A ⧸ I)
  let := HasDerivedCategory.standard (Spec A).Modules
  let F := (tilde.functor A).obj M
  let E := (singleFunctor (Spec A).Modules 0).obj F
  change Scheme.Modules.isPerfect (Spec A) E ∧ ¬ IsZero E ∧ ¬ F.IsLocallyFree
  have hI : I ≠ ⊤ := fun h ↦ Polynomial.not_isUnit_X (Ideal.span_singleton_eq_top.mp h)
  have : Nontrivial (A ⧸ I) := Ideal.Quotient.nontrivial_iff.mpr hI
  refine ⟨?_, ?_, ?_⟩
  · -- The two-term Koszul resolution is the mapping cone of multiplication by x.
    let S := TauCeti.mulQuotientSpanSingletonShortComplex (Polynomial.X : A)
    have hS : S.ShortExact :=
      Polynomial.isRegular_X.left.mulQuotientSpanSingletonShortComplex_shortExact
    let T := S.map (tilde.functor A)
    let C := T.map (HomologicalComplex.single (Spec A).Modules (.up ℤ) 0)
    have hC : C.ShortExact :=
      (hS.map_of_exact (tilde.functor A)).map_of_exact
        (HomologicalComplex.single (Spec A).Modules (.up ℤ) 0)
    have hfree : Scheme.Modules.isFiniteLocallyFree (Spec A) T.X₁ :=
      TauCeti.AlgebraicGeometry.isFiniteLocallyFree_tilde (ModuleCat.of A A)
    have hP : Scheme.Modules.isStrictlyPerfect (Spec A) (CochainComplex.mappingCone C.f) :=
      Scheme.Modules.isStrictlyPerfect_mappingCone C.f
        (Scheme.Modules.isStrictlyPerfect_single 0 hfree)
        (Scheme.Modules.isStrictlyPerfect_single 0 hfree)
    have := CochainComplex.mappingCone.quasiIso_descShortComplex hC
    exact (Scheme.Modules.isPerfect (Spec A)).prop_of_iso
      (asIso (Q.map (CochainComplex.mappingCone.descShortComplex C)) ≪≫
        ((singleFunctorIsoCompQ (Spec A).Modules 0).app F).symm)
      (Scheme.Modules.isPerfect_Q_obj_of_isStrictlyPerfect hP)
  · intro h
    have hF := IsZero.of_full_of_faithful_of_isZero (singleFunctor (Spec A).Modules 0) F h
    let := (tilde.fullyFaithfulFunctor (R := A)).full
    have := (tilde.fullyFaithfulFunctor (R := A)).faithful
    have hM := IsZero.of_full_of_faithful_of_isZero (tilde.functor A) M hF
    exact not_subsingleton (A ⧸ I) (ModuleCat.isZero_iff_subsingleton.mp hM)
  · intro h
    have : Module.Finite A M := inferInstance
    have hF : Scheme.Modules.isFiniteLocallyFree (Spec A) F :=
      (Scheme.Modules.isFiniteLocallyFree_iff_isLocallyFree_and_isFiniteType F).mpr
        ⟨h, ModuleCat.isFiniteType_tilde M⟩
    have : Module.Projective A M :=
      ((TauCeti.AlgebraicGeometry.isFiniteLocallyFree_tilde_iff M).mp hF).2
    have : Module.IsTorsionFree A M := inferInstance
    have hkill : (Polynomial.X : A) • (1 : A ⧸ I) = 0 := by
      change Ideal.Quotient.mk I (Polynomial.X * 1) = 0
      rw [mul_one, Ideal.Quotient.eq_zero_iff_mem]
      exact Ideal.mem_span_singleton_self _
    exact one_ne_zero ((smul_eq_zero_iff_right Polynomial.X_ne_zero).mp hkill)

end GLCinLean.Examples
