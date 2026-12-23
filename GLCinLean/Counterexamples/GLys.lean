/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5, Claude Opus 5.6
-/
module

public import Mathlib.Algebra.Category.CommAlgCat.Basic
public import Mathlib.AlgebraicGeometry.Limits
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.RingTheory.LaurentSeries
public import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveLine.Points
public import GLCinLean.CategoryTheory.Presentable.Basic
public import GLCinLean.Placeholder

/-!
# A counterexample to a claim of [GLys] §7.1.3

[GLys] (`arXiv:1608.00284v7`) §7.1.3 claims that, for every prestack Z, the prestacks 𝔏⁺(Z) and
𝔏(Z) of arcs and of loops into Z over the Ran space are factorization prestacks. The argument of
the paper is that the isomorphisms (7.1) of §7.1.1 imply the factorization. The paper states (7.1)
for the formal discs: D̂_I ≅ ⊔_j D̂_{I_j} for a finite family {I_j} of pairwise disjoint finite
sets of points with union I. The arcs and the loops are maps from the discs D_I and the punctured
discs D̊_I, which decompose in the same way. But the decomposition of a disc or a punctured disc as
a disjoint union of affine schemes does not imply that restriction gives a product decomposition of
the values of an arbitrary prestack Z. It is sufficient to assume that Z sends the disjoint union of
two affine schemes to the product of its values.

## Main statements

* `GLCinLean.Counterexamples.isEmpty_equiv_obj_prod_const`: over ℂ, for the points 0 and ∞ of the
  projective line and the constant prestack Z with value a set of two elements, the value of Z on
  the spectrum of ℂ⟦t⟧ × ℂ⟦t⟧ is not in bijection with the product of its values on the two copies
  of the spectrum of ℂ⟦t⟧, and the same for ℂ((t)). These are the rings of the discs and of the
  punctured discs; that identification is not formalised here.

## References

* [GLys] D. Gaitsgory and S. Lysenko, *Parameters and duality for the metaplectic geometric
  Langlands theory*, `arXiv:1608.00284v7`.
* [GLC2] D. Arinkin, D. Beraldo, J. Campbell, L. Chen, J. Faergeman, D. Gaitsgory, K. Lin,
  S. Raskin and N. Rozenblyum, *Proof of the geometric Langlands conjecture II: Kac-Moody
  localization and the FLE*, `arXiv:2405.03648v3`.
-/

public section

open AlgebraicGeometry CategoryTheory
open TauCeti.AlgebraicGeometry (projectiveLine)
open TauCeti.AlgebraicGeometry.projectiveLine

namespace GLCinLean.Counterexamples

/-- A counterexample to the step of the argument of [GLys] (`arXiv:1608.00284v7`) §7.1.3 for the
claim that the prestacks 𝔏⁺(Z) and 𝔏(Z) of arcs and of loops into a prestack Z over the Ran space
are factorization prestacks. For two disjoint points x₁, x₂ with union I = {x₁, x₂}, the step
concludes from the isomorphisms (7.1) of [GLys] §7.1.1 that Z(D_I) ≅ Z(D_{x₁}) × Z(D_{x₂}),
and the same for the punctured discs.

A difference from the paper, a reading: the paper states (7.1) only for the formal
discs, D̂_I ≅ ⊔_j D̂_{I_j} for a finite family {I_j} of pairwise disjoint finite sets of points with
union I. This theorem uses the same decomposition for the discs D_I and the punctured discs D̊_I,
for two points. The step needs these forms, since 𝔏⁺(Z) and 𝔏(Z) are defined by maps from D_I and
D̊_I; the paper leaves them implicit as consequences of (7.1).

The objects. The ground field is ℂ. The curve is the projective line ℙ¹ over ℂ
(`TauCeti.AlgebraicGeometry.projectiveLine`), with the structure morphism p. The test scheme is
Spec ℂ, and x₁ = 0 = [1 : 0] and x₂ = ∞ = [0 : 1] are two sections of p. The classical affine
schemes over ℂ ([GLys] §1.2.1) are the opposite of the category `CommAlgCat ℂ` of commutative
ℂ-algebras, and a classical prestack with values in sets is a functor `CommAlgCat ℂ ⥤ Type`. The
prestack Z is the constant functor with value `Bool`, a set of two elements. The ring of the disc
D_{x_i} is A = ℂ⟦t⟧ (`PowerSeries ℂ`), and the ring of the punctured disc is L = ℂ((t))
(`LaurentSeries ℂ`). The ring of D_I is A × A, and the ring of D̊_I is L × L. The identification of
these rings with the rings of the discs of ℙ¹ around x₁, x₂ and I is not formalised here: the
theorem is stated on the rings A, L, A × A and L × L.

The statement is the conjunction of the standing hypotheses of the paper and the hypotheses of the
step, each proved, and of the negation of the conclusion of the step:
* ℂ is algebraically closed, and ℙ¹ is a smooth connected curve over ℂ, as [GLys] §0.4.1 assumes:
  p is smooth of relative dimension one, and ℙ¹ is connected. Also p is proper, so ℙ¹ is separated
  and of finite type; the paper does not assume that the curve is complete;
* Spec ℂ is nonempty, x₁ and x₂ are sections of p, and their images are disjoint, so ({x₁}, {x₂}) is
  a point of the disjoint locus of [GLys] §2.1.3;
* Z is accessible (`CategoryTheory.Functor.IsAccessible`) as a functor with values in sets, and each
  of its values is nonempty. The prestacks of [GLys] §1.2.1 are the accessible functors with values
  in spaces; the accessibility of Z as a functor with values in spaces is not formalised here;
* the rings A and L are nonzero, so the discs and the punctured discs are nonempty;
* the canonical maps Spec A ⨿ Spec A → Spec (A × A) and Spec L ⨿ Spec L → Spec (L × L)
  (`AlgebraicGeometry.coprodSpec`) are isomorphisms: these are the general isomorphisms
  Spec (R × S) ≅ Spec R ⨿ Spec S for these rings, which give (7.1) for D_I and D̊_I
  through the identification of the rings above;
* for B = A and for B = L there is no bijection between Z(B × B) and Z(B) × Z(B), since the first
  set has 2 elements and the second has 4. So, with the rings identified as above, there is no
  isomorphism Z(D_I) ≅ Z(D_{x₁}) × Z(D_{x₂}), natural or not, and none for the punctured discs.

The repaired statement is the factorization of the arcs and the loops into a classical prestack
that sends the disjoint union of two affine schemes to the product of its values, the condition of
[GLC2] (`arXiv:2405.03648v3`) §B.3.2. The condition is sufficient for the factorization.
-/
@[counterexample]
theorem isEmpty_equiv_obj_prod_const :
    let p : projectiveLine ℂ ⟶ Spec (.of ℂ) := projectiveLine ℂ ↘ Spec (.of ℂ)
    let x₁ : Spec (.of ℂ) ⟶ projectiveLine ℂ := polynomialPoint ℂ (RingHom.id ℂ) 0 0
    let x₂ : Spec (.of ℂ) ⟶ projectiveLine ℂ := infinitySection ℂ
    let Z : CommAlgCat ℂ ⥤ Type := (Functor.const (CommAlgCat ℂ)).obj Bool
    IsAlgClosed ℂ ∧
      SmoothOfRelativeDimension 1 p ∧ IsProper p ∧ ConnectedSpace (projectiveLine ℂ) ∧
      Nonempty (Spec (.of ℂ)) ∧ x₁ ≫ p = 𝟙 _ ∧ x₂ ≫ p = 𝟙 _ ∧
      Disjoint (Set.range x₁) (Set.range x₂) ∧
      Functor.IsAccessible.{0} Z ∧ (∀ R : CommAlgCat ℂ, Nonempty (Z.obj R)) ∧
      Nontrivial (PowerSeries ℂ) ∧ Nontrivial (LaurentSeries ℂ) ∧
      IsIso (coprodSpec (PowerSeries ℂ) (PowerSeries ℂ)) ∧
      IsIso (coprodSpec (LaurentSeries ℂ) (LaurentSeries ℂ)) ∧
      IsEmpty (Z.obj (CommAlgCat.of ℂ (PowerSeries ℂ × PowerSeries ℂ)) ≃
        Z.obj (CommAlgCat.of ℂ (PowerSeries ℂ)) × Z.obj (CommAlgCat.of ℂ (PowerSeries ℂ))) ∧
      IsEmpty (Z.obj (CommAlgCat.of ℂ (LaurentSeries ℂ × LaurentSeries ℂ)) ≃
        Z.obj (CommAlgCat.of ℂ (LaurentSeries ℂ)) × Z.obj (CommAlgCat.of ℂ (LaurentSeries ℂ))) := by
  have hBool : IsEmpty (Bool ≃ Bool × Bool) :=
    ⟨fun e ↦ by simpa using Fintype.card_congr e⟩
  have := Functor.isCardinalAccessible_const_obj (C := CommAlgCat ℂ) Cardinal.aleph0 Bool
  refine ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    by simp [polynomialPoint_over], infinitySection_over ℂ, ?_,
    Functor.isAccessible_of_isCardinalAccessible _ Cardinal.aleph0,
    fun _ ↦ ⟨true⟩, inferInstance, inferInstance, inferInstance, inferInstance, hBool, hBool⟩
  rw [range_infinitySection, Set.disjoint_compl_right_iff_subset]
  exact Set.range_subset_iff.mpr (polynomialPoint_mem_range_polynomialChartι ℂ _ 0 0)

end GLCinLean.Counterexamples
