/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5
-/
module

public import Mathlib.Algebra.Category.ModuleCat.Ext.HasExt
public import Mathlib.Algebra.Category.ModuleCat.Projective
public import Mathlib.Algebra.Homology.DerivedCategory.Ext.EnoughProjectives
public import Mathlib.Algebra.Homology.DerivedCategory.FullyFaithful
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.CategoryTheory.Triangulated.Subcategory
public import TauCeti.Algebra.Category.ModuleCat.Generator
public import TauCeti.Algebra.Homology.DerivedCategory.HomFromProjective.Basic
public import GLCinLean.Placeholder

/-!
# Counterexample to the detection criterion of [CompactGeneration] §1.2.2

[CompactGeneration] (`arXiv:1112.2402v8`) §1.2.2 claims that, for a cocomplete DG category C and a
set of objects c_α of C, the condition "Hom(c_α, c) = 0 for all α implies c = 0" is equivalent to
the condition that no proper full cocomplete DG subcategory of C contains every c_α. Here Hom is the
degree-0 cohomology of the mapping complex ([CompactGeneration] §1.1.7), that is, Hom in the
homotopy category. The paper gives no proof.

The standard argument that generation implies the detection criterion takes, for an object y,
the full subcategory of the objects c with Hom(c, y) = 0, and uses that it is stable, so closed
under shifts. With the degree-0 Hom this step fails, and this file refutes it in the derived
category of the field ℂ.

## Main statements

* `GLCinLean.Counterexamples.derivedCategory_not_isZero_shift_and_hom_single_eq_zero`: ℂ is
  algebraically closed of characteristic 0, and in the derived category of ℂ-vector spaces, ℂ⟦1⟧
  is not zero, every morphism ℂ ⟶ ℂ⟦1⟧ is zero, and ℂ⟦1⟧ lies in every triangulated subcategory
  that contains ℂ.
* `GLCinLean.Counterexamples.derivedCategory_isZero_of_forall_shift_single_hom_eq_zero`: the
  repaired statement for ℂ: an object of the derived category of ℂ-vector spaces such that every
  morphism to it from every integer shift of ℂ is zero is a zero object.

## References

* [CompactGeneration] V. Drinfeld and D. Gaitsgory, *Compact generation of the category of
  D-modules on the stack of G-bundles on a curve*, `arXiv:1112.2402v8`.
-/

public section

namespace GLCinLean.Counterexamples

open CategoryTheory Limits

/-- **The degree-0 Hom from ℂ does not see ℂ⟦1⟧.** Counterexample to a step of the false claim of
[CompactGeneration] (`arXiv:1112.2402v8`) §1.2.2, with Hom as in [CompactGeneration] §1.1.7: the
step of the standard argument that the full subcategory of the objects c with Hom(c, y) = 0 is
stable, so closed under shifts.

The field is ℂ, which is algebraically closed and of characteristic 0, as [CompactGeneration] §0.1
assumes. The category is Mathlib's `DerivedCategory (ModuleCat ℂ)`,
with the instance `HasDerivedCategory.standard` bound inside the statement. This is the homotopy
category of the paper's DG category Vect over ℂ, not that DG category itself: a reformulation. The
reason: the step concerns only Hom in the homotopy category, which is the Hom of
[CompactGeneration] §1.1.7, the shift, and the full stable subcategories, which correspond to the
triangulated subcategories of the homotopy category; all of these are seen in the homotopy
category, and Mathlib has the derived category but not the DG category Vect. The object ℂ is ℂ in
degree 0, `(DerivedCategory.singleFunctor (ModuleCat ℂ) 0).obj (ModuleCat.of ℂ ℂ)`. The
statement is the conjunction of five parts:
1. ℂ is algebraically closed (`IsAlgClosed ℂ`);
2. ℂ has characteristic 0 (`CharZero ℂ`);
3. ℂ⟦1⟧ is not a zero object;
4. every morphism ℂ ⟶ ℂ⟦1⟧ is zero: this group is Ext¹(ℂ, ℂ), and ℂ is a projective ℂ-module;
5. ℂ⟦1⟧ satisfies every triangulated `P : ObjectProperty` that ℂ satisfies.

The first two parts are the standing hypotheses of [CompactGeneration] §0.1 on the field.

So the class of the objects c with Hom(c, ℂ⟦1⟧) = 0 contains ℂ but not ℂ⟦1⟧, whose identity is
not zero: it is not closed under shifts. Also, the degree-0 Hom from {ℂ} does not detect the
nonzero object ℂ⟦1⟧, which lies in the triangulated closure of {ℂ}. The step does not use the
cocompleteness of the paper's category.

The repaired statement tests Hom(s⟦n⟧, y) = 0 for every member s and every n ∈ ℤ; with it the
class of the c with Hom(c⟦n⟧, y) = 0 for all n is closed under shifts, and for a family of compact
objects of a presentable stable category the repaired criterion holds exactly when no proper full
stable subcategory closed under small colimits contains the family. For the family {ℂ} it is
`derivedCategory_isZero_of_forall_shift_single_hom_eq_zero`. -/
@[counterexample]
theorem derivedCategory_not_isZero_shift_and_hom_single_eq_zero :
    letI := HasDerivedCategory.standard (ModuleCat.{0} ℂ)
    let c := (DerivedCategory.singleFunctor (ModuleCat.{0} ℂ) 0).obj (ModuleCat.of ℂ ℂ)
    IsAlgClosed ℂ ∧ CharZero ℂ ∧ ¬ IsZero (c⟦(1 : ℤ)⟧) ∧ (∀ f : c ⟶ c⟦(1 : ℤ)⟧, f = 0) ∧
      ∀ (P : ObjectProperty (DerivedCategory (ModuleCat.{0} ℂ))) [P.IsTriangulated],
        P c → P (c⟦(1 : ℤ)⟧) := by
  let := HasDerivedCategory.standard (ModuleCat.{0} ℂ)
  intro c
  refine ⟨Complex.isAlgClosed, inferInstance, fun h ↦ ?_, fun f ↦ ?_,
    fun P _ hc ↦ P.le_shift (1 : ℤ) c hc⟩
  · have h₀ : IsZero c :=
      ((shiftFunctor _ (-1 : ℤ)).map_isZero h).of_iso ((shiftEquiv _ (1 : ℤ)).unitIso.app c)
    have : IsZero (ModuleCat.of ℂ ℂ) :=
      IsZero.of_full_of_faithful_of_isZero (DerivedCategory.singleFunctor _ 0) _ h₀
    rw [ModuleCat.isZero_iff_subsingleton] at this
    exact not_subsingleton ℂ this
  · have : Projective (ModuleCat.of ℂ ℂ) :=
      ModuleCat.projective_of_free (Module.Basis.singleton Unit ℂ)
    have := Abelian.Ext.eq_zero_of_projective (n := 0)
      ((Abelian.Ext.homEquiv (X := ModuleCat.of ℂ ℂ) (Y := ModuleCat.of ℂ ℂ)).symm f)
    have h := congrArg Abelian.Ext.hom this
    rw [Abelian.Ext.zero_hom] at h
    exact (Equiv.apply_symm_apply _ f).symm.trans h

/-- **The shifts of ℂ detect zero** in the derived category of ℂ-vector spaces: the repaired form of
the detection criterion of [CompactGeneration] (`arXiv:1112.2402v8`) §1.2.2 for the family {ℂ}, with
every integer shift of ℂ tested. For any choice of the derived category of `ModuleCat ℂ`, an object
E such that every morphism ℂ⟦n⟧ ⟶ E is zero, for every n ∈ ℤ, is a zero object. Here ℂ is ℂ in
degree 0, `(DerivedCategory.singleFunctor (ModuleCat ℂ) 0).obj (ModuleCat.of ℂ ℂ)`. The category is
the homotopy category of the paper's DG category Vect over ℂ, a reformulation for the reason given
in `derivedCategory_not_isZero_shift_and_hom_single_eq_zero`. -/
theorem derivedCategory_isZero_of_forall_shift_single_hom_eq_zero
    [HasDerivedCategory (ModuleCat.{0} ℂ)] (E : DerivedCategory (ModuleCat.{0} ℂ))
    (h : ∀ (n : ℤ)
      (f : ((DerivedCategory.singleFunctor (ModuleCat.{0} ℂ) 0).obj (ModuleCat.of ℂ ℂ))⟦n⟧ ⟶ E),
      f = 0) :
    IsZero E :=
  have : Projective (ModuleCat.of ℂ ℂ) :=
    ModuleCat.projective_of_free (Module.Basis.singleton Unit ℂ)
  DerivedCategory.isZero_of_isSeparator_of_forall_shift_projective_hom_eq_zero E _
    (ModuleCat.isSeparator_of_isGenerator _) h

end GLCinLean.Counterexamples
