/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5
-/
module

public import Mathlib.Algebra.Category.CommAlgCat.Basic
public import Mathlib.AlgebraicGeometry.Limits
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.RingTheory.LaurentSeries
public import GLCinLean.CategoryTheory.Presentable.Basic
public import GLCinLean.Placeholder

/-!
# A counterexample to a claim of [GLys] §7.1.3

[GLys] §7.1.3 (`references/papers/1608.00284v7/src/text.tex:5343`) claims that, for every prestack
Z, the prestacks 𝔏⁺(Z) and 𝔏(Z) of arcs and of loops into Z over the Ran space are factorization
prestacks. The argument of the paper is that the isomorphisms (e:disc factor) of §7.1.1
(`text.tex:5308–5313`) imply the factorization. The paper states (e:disc factor) for the formal
discs: D̂_I ≅ ⊔_j D̂_{I_j} for a finite family {I_j} of pairwise disjoint finite sets of points
with union I. The factorization needs the same for the discs D_I and the punctured discs D̊_I, and
that Z sends the disjoint union of two affine schemes to the product of its values. The last fails
for most prestacks.

## Main statements

* `GLCinLean.Counterexamples.isEmpty_equiv_obj_prod_const`: for the constant prestack Z with
  value a set of two elements, the values of Z on the disc and on the punctured disc of two
  disjoint points are not in bijection with the products of the values on the discs of the two
  points.
-/

public section

open CategoryTheory

namespace GLCinLean.Counterexamples

/-- A counterexample to the step of the argument of [GLys] §7.1.3
(`references/papers/1608.00284v7/src/text.tex:5343`) for the claim that the prestacks 𝔏⁺(Z) and
𝔏(Z) of arcs and of loops into a prestack Z over the Ran space are factorization prestacks. For two
disjoint points x_1, x_2 with union I = {x_1, x_2}, the step concludes from the isomorphisms
(e:disc factor) of [GLys] §7.1.1 (`text.tex:5308–5313`) that Z(D_I) ≅ Z(D_{x_1}) × Z(D_{x_2}),
and the same for the punctured discs.

A difference from the paper, a reading: the paper states (e:disc factor) only for the formal
discs, D̂_I ≅ ⊔_j D̂_{I_j} for a finite family {I_j} of pairwise disjoint finite sets of points with
union I. This theorem uses the same decomposition for the discs D_I and the punctured discs D̊_I,
for two points. The step needs these forms, since 𝔏⁺(Z) and 𝔏(Z) are defined by maps from D_I and
D̊_I; the paper leaves them implicit as consequences of (e:disc factor).

The objects. The ground field is ℂ, which is algebraically closed, as [GLys] §0.4.1 assumes. The
classical affine schemes over ℂ ([GLys] §1.2.1) are the opposite of the category `CommAlgCat ℂ` of
commutative ℂ-algebras, and a classical prestack with values in sets is a functor
`CommAlgCat ℂ ⥤ Type`. The prestack Z is the constant functor with value `Bool`, a set of two
elements. The ring of the disc D_{x_i} at a ℂ-point x_i of a smooth curve over ℂ is
A = ℂ⟦t⟧ (`PowerSeries ℂ`), and the ring of the punctured disc is L = ℂ((t)) (`LaurentSeries ℂ`).
For two distinct points the ring of D_I is A × A, and the ring of D̊_I is L × L. This
identification of the rings is not formalised: the theorem is stated on the rings A × A and L × L.

The statement is the conjunction of the hypotheses of the step, each proved, and of the negation
of its conclusion:
* ℂ is algebraically closed;
* Z is accessible (`CategoryTheory.Functor.IsAccessible`), as the prestacks of [GLys] §1.2.1 are,
  and each of its values is nonempty;
* the rings A and L are nonzero, so the discs and the punctured discs are nonempty;
* the canonical maps Spec A ⨿ Spec A → Spec (A × A) and Spec L ⨿ Spec L → Spec (L × L)
  (`AlgebraicGeometry.coprodSpec`) are isomorphisms: these are the general isomorphisms
  Spec (R × S) ≅ Spec R ⨿ Spec S for these rings, which give (e:disc factor) for D_I and D̊_I
  through the identification of the rings above;
* for B = A and for B = L there is no bijection between Z(B × B) and Z(B) × Z(B), since the first
  set has 2 elements and the second has 4. So no factorization isomorphism exists, natural or not.

The repaired statement is the factorization of the arcs and the loops into a classical prestack
that sends the disjoint union of two affine schemes to the product of its values ([GLC2] §B.3.2).
-/
@[counterexample]
theorem isEmpty_equiv_obj_prod_const :
    let Z : CommAlgCat ℂ ⥤ Type := (Functor.const (CommAlgCat ℂ)).obj Bool
    IsAlgClosed ℂ ∧ Functor.IsAccessible.{0} Z ∧ (∀ R : CommAlgCat ℂ, Nonempty (Z.obj R)) ∧
      Nontrivial (PowerSeries ℂ) ∧ Nontrivial (LaurentSeries ℂ) ∧
      IsIso (AlgebraicGeometry.coprodSpec (PowerSeries ℂ) (PowerSeries ℂ)) ∧
      IsIso (AlgebraicGeometry.coprodSpec (LaurentSeries ℂ) (LaurentSeries ℂ)) ∧
      IsEmpty (Z.obj (CommAlgCat.of ℂ (PowerSeries ℂ × PowerSeries ℂ)) ≃
        Z.obj (CommAlgCat.of ℂ (PowerSeries ℂ)) × Z.obj (CommAlgCat.of ℂ (PowerSeries ℂ))) ∧
      IsEmpty (Z.obj (CommAlgCat.of ℂ (LaurentSeries ℂ × LaurentSeries ℂ)) ≃
        Z.obj (CommAlgCat.of ℂ (LaurentSeries ℂ)) × Z.obj (CommAlgCat.of ℂ (LaurentSeries ℂ))) := by
  have hBool : IsEmpty (Bool ≃ Bool × Bool) :=
    ⟨fun e ↦ by simpa using Fintype.card_congr e⟩
  have := Functor.isCardinalAccessible_const_obj (C := CommAlgCat ℂ) Cardinal.aleph0 Bool
  exact ⟨inferInstance, Functor.isAccessible_of_isCardinalAccessible _ Cardinal.aleph0,
    fun _ ↦ ⟨true⟩, inferInstance, inferInstance, inferInstance, inferInstance, hBool, hBool⟩

end GLCinLean.Counterexamples
