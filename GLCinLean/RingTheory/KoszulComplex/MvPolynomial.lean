/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.6
-/
module

public import Mathlib.RingTheory.Regular.RegularSequence
public import TauCeti.RingTheory.KoszulComplex.Basic
import TauCeti.RingTheory.KoszulComplex.Regular
import TauCeti.RingTheory.MvPolynomial.RegularSequence

/-!
# The Koszul complex of a family of elements, and of the variables of a polynomial ring

Let R be a commutative ring and (x_i) a family of elements of R, with any index type σ, such that
every finite list of the x_i with distinct indices is a weakly regular sequence. This file proves
that the Koszul complex of the linear form R^(σ) → R that sends the basis vector e_i to x_i is exact
in every positive degree. The variables of a polynomial ring in any set of variables are such a
family.

For a finite sequence, Tau Ceti's `TauCeti.koszulComplex.exactAt_of_isWeaklyRegular` asks only that
the sequence itself is weakly regular; for finitely many variables the result is
`TauCeti.koszulComplex.exactAt_X`.

The proof reduces to finite sequences: every element of an exterior power of R^(σ) comes from the
exterior power of the span of finitely many basis vectors.

## Main statements

* `TauCeti.koszulComplex.exactAt_of_forall_isWeaklyRegular`: the exactness for a family (x_i).
* `TauCeti.koszulComplex.exactAt_linearCombination_X`: the case of the variables of a polynomial
  ring.
-/

public section

open MvPolynomial

namespace TauCeti.koszulComplex

/-- **The Koszul complex of a family of elements is exact in positive degrees** when every finite
list of the elements with distinct indices is a weakly regular sequence. Here (x_i) is a family of
elements of a commutative ring R with any index type σ, and the complex is the Koszul complex of the
linear form R^(σ) → R that sends the basis vector e_i to x_i. -/
theorem exactAt_of_forall_isWeaklyRegular {R σ : Type*} [CommRing R] (x : σ → R)
    (hx : ∀ l : List σ, l.Nodup → RingTheory.Sequence.IsWeaklyRegular R (l.map x)) (k : ℕ) :
    (koszulComplex (Finsupp.linearCombination R x)).ExactAt (k + 1) := by
  classical
  rw [exactAt_succ_iff]
  refine LinearMap.exact_of_comp_of_mem_range
    (koszulDifferential_comp_koszulDifferential _ k) fun z hz ↦ ?_
  -- The span of the basis vectors in a finite set s of indices.
  let i (s : Finset σ) : (Fin s.card → R) →ₗ[R] σ →₀ R :=
    Fintype.linearCombination R fun j ↦ Finsupp.single (s.equivFin.symm j : σ) 1
  have hi (s : Finset σ) : LinearMap.range (i s) = Finsupp.supported R R (s : Set σ) := by
    rw [Fintype.range_linearCombination, Finsupp.supported_eq_span_single,
      Set.range_comp' (fun a ↦ Finsupp.single a (1 : R))]
    exact congrArg _ (congrArg _
      ((s.equivFin.symm.surjective.range_comp Subtype.val).trans Subtype.range_coe))
  obtain ⟨s, z, rfl⟩ := exteriorPower.exists_mem_range_map_of_directed (f := i)
    (Monotone.directed_le fun s t h ↦ by simpa only [hi] using Finsupp.supported_mono h)
    (by
      simp_rw [hi]
      refine eq_top_iff.2 fun v _ ↦ ?_
      exact Submodule.mem_iSup_of_mem v.support ((Finsupp.mem_supported _ _).2 subset_rfl)) z
  have he : Function.Injective fun j ↦ (s.equivFin.symm j : σ) :=
    Subtype.val_injective.comp s.equivFin.symm.injective
  let r : (σ →₀ R) →ₗ[R] Fin s.card → R :=
    LinearMap.pi fun j ↦ FunLike.evalLinearMap R (σ →₀ R) (s.equivFin.symm j : σ)
  have hri : r ∘ₗ i s = .id := by
    ext j j'
    simp [r, i, Finsupp.single_apply, he.eq_iff, Pi.single_apply, eq_comm]
  have hxi : Finsupp.linearCombination R x ∘ₗ i s =
      Fintype.linearCombination R fun j ↦ x (s.equivFin.symm j) := by
    ext j
    simp [i]
  have hex := (exactAt_succ_iff _ k).1 (exactAt_of_isWeaklyRegular
    (fun j ↦ x (s.equivFin.symm j)) (by
      simpa [List.map_ofFn, Function.comp_def] using hx _ (List.nodup_ofFn.2 he)) k)
  rw [koszulDifferential_map, hxi] at hz
  obtain ⟨y, rfl⟩ := (hex z).1 (exteriorPower.map_injective r hri (hz.trans (map_zero _).symm))
  exact ⟨exteriorPower.map (k + 2) (i s) y, by rw [koszulDifferential_map, hxi]⟩

/-- **The Koszul complex of the variables of a polynomial ring is exact in positive degrees**, for
any set σ of variables and any commutative ring R of coefficients. -/
theorem exactAt_linearCombination_X {R σ : Type*} [CommRing R] (k : ℕ) :
    (koszulComplex (Finsupp.linearCombination (MvPolynomial σ R)
      (X : σ → MvPolynomial σ R))).ExactAt (k + 1) :=
  exactAt_of_forall_isWeaklyRegular _ (fun l hl ↦ isWeaklyRegular_map_X l hl) k

end TauCeti.koszulComplex
