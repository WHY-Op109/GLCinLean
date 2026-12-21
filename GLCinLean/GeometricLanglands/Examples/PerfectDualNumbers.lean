/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, GPT-6.2-sol
-/
module

public import Mathlib.Basic.Complex.Basic
public import TauCeti.Algebra.Homology.Ext.DualNumbers
public import TauCeti.AlgebraicGeometry.Modules.Perfect.Basic
import TauCeti.Algebra.Homology.ModuleCat.Perfect.BaseChange
import TauCeti.AlgebraicGeometry.Modules.Perfect.LocalRing

/-!
# The residue field of the dual numbers is not perfect

The residue field of the ring of dual numbers over ℂ, in degree zero, gives a nonperfect object
of the derived category of module sheaves on its spectrum. Its periodic projective resolution
is a complex of rank-one free modules with multiplication by ε between free terms. The
augmentation is the residue map, identifying the complex in the derived category with the
residue module in degree zero. Extension of scalars along the residue map annihilates the
differentials between free terms. Thus Torₙ(ℂ, ℂ) over the dual numbers is ℂ for every n ≥ 0.
Perfect complexes have perfect derived reductions and thus bounded cohomology.

## References

* [StacksProject] The Stacks Project Authors, *The Stacks Project*,
  `https://stacks.math.columbia.edu/tag/08CM`, Definition 20.49.1.
-/

public section

open CategoryTheory Limits DerivedCategory AlgebraicGeometry TauCeti TauCeti.DerivedDeRham

namespace GLCinLean.Examples

universe u w w'

/-- For a commutative ring k and any choices of the derived categories of modules over k[ε] and
k, the derived extension of scalars of the dual-number residue module in degree zero along the
constant-term projection has cohomology isomorphic to k in every degree −n, n ≥ 0. The
augmentation identifies the periodic complex of free modules with the residue module in degree
zero, and extension of scalars along the projection annihilates the differentials between free
terms. -/
private theorem nonempty_homology_derivedExtendScalars_dualNumberResidue (k : Type u)
    [CommRing k] [HasDerivedCategory.{w} (ModuleCat.{u} (DualNumber k))]
    [HasDerivedCategory.{w'} (ModuleCat.{u} k)] (n : ℕ) :
    Nonempty (((homologyFunctor (ModuleCat.{u} k) (-(n : ℤ))).obj
      ((derivedExtendScalars (TrivSqZeroExt.fstHom k k k).toRingHom).obj
        ((singleFunctor (ModuleCat.{u} (DualNumber k)) 0).obj (dualNumberResidue k)))) ≅
      ModuleCat.of k k) := by
  let f := (TrivSqZeroExt.fstHom k k k).toRingHom
  let R := dualNumberProjectiveResolution k
  let P := R.cochainComplex
  let F := ModuleCat.extendScalars.{u, u, u} f
  let B := (complexBaseChange f).obj P
  have : P.IsKFlat :=
    CochainComplex.isKFlat_of_boundedAbove_flat_moduleCat P 0 fun _ ↦ inferInstance
  -- The augmentation identifies the resolution with the residue module in degree zero.
  let e : (singleFunctor _ 0).obj (dualNumberResidue k) ≅ Q.obj P :=
    (singleFunctorIsoCompQ _ 0).app _ ≪≫ (asIso (Q.map R.π')).symm
  let eB : (derivedExtendScalars f).obj ((singleFunctor _ 0).obj (dualNumberResidue k)) ≅
      Q.obj B := (derivedExtendScalars f).mapIso e ≪≫ derivedExtendScalarsKFlatIso f P
  have hε : F.map (dualNumberEpsSmul k) = 0 := by
    rw [show dualNumberEpsSmul k = (DualNumber.eps : DualNumber k) • 𝟙 (dualNumberFree k) by
      apply ModuleCat.hom_ext
      apply LinearMap.ext
      intro x
      simp [dualNumberEpsSmul_hom, LinearMap.mulLeft_apply, smul_eq_mul]]
    rw [ModuleCat.extendScalars_map_smul_id]
    have hf : f (DualNumber.eps : DualNumber k) = 0 := rfl
    rw [hf]
    exact zero_smul k _
  have hd (m : ℕ) : B.d (-((m + 1 : ℕ) : ℤ)) (-(m : ℤ)) = 0 := by
    change F.map (P.d _ _) = 0
    rw [R.cochainComplex_d _ _ (m + 1) m rfl rfl, dualNumberProjectiveResolution_complex_d]
    simp only [Functor.map_comp, hε, comp_zero, zero_comp]
  have hin : B.d ((ComplexShape.up ℤ).prev (-(n : ℤ))) (-(n : ℤ)) = 0 := by
    rw [(ComplexShape.up ℤ).prev_eq' (ComplexShape.up_mk _ _
      (by omega : -((n + 1 : ℕ) : ℤ) + 1 = -(n : ℤ)))]
    exact hd n
  have hout : B.d (-(n : ℤ)) ((ComplexShape.up ℤ).next (-(n : ℤ))) = 0 := by
    cases n with
    | zero =>
      rw [Nat.cast_zero, neg_zero, (ComplexShape.up ℤ).next_eq' (ComplexShape.up_mk 0 1 rfl)]
      exact (F.map_isZero (P.isZero_of_isStrictlyLE 0 1 (by decide))).eq_of_tgt _ _
    | succ m =>
      rw [(ComplexShape.up ℤ).next_eq' (ComplexShape.up_mk _ _
        (by omega : -((m + 1 : ℕ) : ℤ) + 1 = -(m : ℤ)))]
      exact hd m
  refine ⟨(homologyFunctor _ _).mapIso eB ≪≫ (homologyFunctorFactors _ _).app B ≪≫
    (B.XIsoHomologyOfDEqZero _ hin hout).symm ≪≫
    F.mapIso (R.cochainComplexXIso (-(n : ℤ)) n rfl ≪≫ dualNumberProjectiveResolutionXIso k n) ≪≫
    ?_⟩
  exact (Functor.Monoidal.εIso F).symm

/-- On the scheme D = Spec ℂ[ε]/(ε²), the sheaf of modules associated to its residue field ℂ
(with the dual numbers acting through the constant-term projection), placed in degree zero of
the standard derived category of O_D-modules, is not perfect in the sense of [StacksProject]
Definition 20.49.1 (`https://stacks.math.columbia.edu/tag/08CM`). Its derived reduction to the
residue field has cohomology ℂ in every nonpositive degree, by the augmented ε-periodic
projective resolution. -/
theorem not_isPerfectComplex_residueField_dualNumbers :
    let A := CommRingCat.of (DualNumber ℂ)
    letI := HasDerivedCategory.standard (Spec A).Modules
    ¬ Scheme.Modules.isPerfect (Spec A)
      ((singleFunctor (Spec A).Modules 0).obj (tilde (dualNumberResidue ℂ))) := by
  intro A
  let := HasDerivedCategory.standard (Spec A).Modules
  let := HasDerivedCategory.standard (ModuleCat.{0} A)
  let := HasDerivedCategory.standard (ModuleCat.{0} ℂ)
  intro h
  let M := (singleFunctor (ModuleCat.{0} A) 0).obj (dualNumberResidue ℂ)
  have hM : IsPerfect A M :=
    (Scheme.Modules.isPerfect_mapDerivedCategory_tilde_obj_iff M).mp
      ((Scheme.Modules.isPerfect (Spec A)).prop_of_iso
        (((tilde.functor A).mapDerivedCategorySingleFunctor 0).app (dualNumberResidue ℂ)).symm h)
  let f := (TrivSqZeroExt.fstHom ℂ ℂ ℂ).toRingHom
  have hB := hM.baseChange f (derivedExtendScalars f) (derivedExtendScalarsCounit f)
  obtain ⟨a, ha⟩ := hB.finite_setOf_not_isZero_homology.bddBelow
  let n : ℕ := a.natAbs + 1
  obtain ⟨e⟩ := nonempty_homology_derivedExtendScalars_dualNumberResidue ℂ n
  have hn : ¬ IsZero ((homologyFunctor (ModuleCat.{0} ℂ) (-(n : ℤ))).obj
      ((derivedExtendScalars f).obj M)) := fun hz ↦
    not_subsingleton ℂ (ModuleCat.isZero_iff_subsingleton.mp (hz.of_iso e.symm))
  have := ha hn
  omega

end GLCinLean.Examples
