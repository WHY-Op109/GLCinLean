/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.6
-/
module

public import Mathlib.Analysis.Complex.Polynomial.Basic
public import TauCeti.Algebra.AlgebraicGroup.SpecialLinear.Connected
public import TauCeti.Algebra.AlgebraicGroup.SpecialLinear.Pinning.Basic
public import TauCeti.Algebra.Coalgebra.Comodule.Finite.Basic
public import GLCinLean.Placeholder
import TauCeti.Algebra.AlgebraicGroup.SpecialLinear.DiagonalTorus.WeylGroup.Scheme

/-!
# A counterexample to the last sentence of [ConradRGS] Theorem 1.5.6

[ConradRGS] Theorem 1.5.6 is the theorem of the highest weight for a connected reductive group G
over an algebraically closed field, with a maximal torus T and a Borel subgroup B that contains T.
Its last sentence is printed as: "For each λ ∈ X(T) there exists a unique irreducible
representation V_λ of G with highest weight λ." This is a misprint: the sentence must read "For
each λ ∈ C", where C is the closed Weyl chamber of [ConradRGS] (1.5.3). As it is printed, it fails
for SL_2 over ℂ and the character diag(t, t⁻¹) ↦ t⁻¹ of the diagonal torus.

## Main statements

* `GLCinLean.Counterexamples.specialLinear_two_not_exists_highestWeight_neg_one`: SL_2 over ℂ, its
  diagonal torus and its upper triangular subgroup satisfy the hypotheses of the theorem, and no
  finite-dimensional representation of SL_2 has the highest weight diag(t, t⁻¹) ↦ t⁻¹.

## References

* [ConradRGS] B. Conrad, *Reductive group schemes*, the author's version retrieved on
  `9 November 2026`, `https://math.stanford.edu/~conrad/papers/luminysga3.pdf`.
-/

public section

open CategoryTheory TauCeti

namespace GLCinLean.Counterexamples

/-- The only simple root of the diagonal torus and the upper triangular subgroup of SL_2 over ℂ is
the character diag(t, t⁻¹) ↦ t². -/
private theorem isSimpleRoot_standardPinning_one_iff (β : ULift.{0} (Fin 1) →₀ ℤ) :
    (SpecialLinear.standardPinning ℂ 1).torus.IsSimpleRoot
        (SpecialLinear.standardPinning ℂ 1).borel β ↔
      β = Finsupp.single (ULift.up 0) 2 := by
  have hroot : (SpecialLinear.diagonalRootDatum.{0} 1).root
      (SpecialLinear.diagonalSimpleRootIndex 1 0) = Finsupp.single (ULift.up 0) 2 := by
    refine Finsupp.ext fun ⟨i⟩ ↦ ?_
    fin_cases i
    simp
  rw [SpecialLinear.standardPinning_torus, SpecialLinear.standardPinning_borel,
    SpecialLinear.isSimpleRoot_iff_exists_diagonalSimpleRoot, Fin.exists_fin_one, hroot]

/-- If the character diag(t, t⁻¹) ↦ tⁿ is a weight of a representation V of SL_2 over ℂ, then so is
diag(t, t⁻¹) ↦ t⁻ⁿ. The transposition of the two coordinates is in the Weyl group of the diagonal
torus: a rational point of SL_2 normalizes the torus and inverts its characters, so it carries the
weight space of the first character onto that of the second. -/
private theorem weightSpace_neg_ne_bot {V : Type*} [AddCommGroup V] [Module ℂ V]
    [Comodule ℂ (SpecialLinear.coordinateHopfAlgebra ℂ 2) V] (n : ℤ)
    (h : DiagonalizableGroup.weightSpace V
      (SpecialLinear.standardPinning ℂ 1).torus.coordinateMap.hom.toCoalgHom
        (Multiplicative.ofAdd (Finsupp.single (ULift.up 0) n)) ≠ ⊥) :
    DiagonalizableGroup.weightSpace V
      (SpecialLinear.standardPinning ℂ 1).torus.coordinateMap.hom.toCoalgHom
        (Multiplicative.ofAdd (Finsupp.single (ULift.up 0) (-n))) ≠ ⊥ := by
  rw [SpecialLinear.standardPinning_torus, SpecialLinear.splitMaximalTorus_coordinateMap] at h ⊢
  have hw : SpecialLinear.diagonalPermCharacterAut.{0} 1 (Equiv.swap 0 1)
      (Multiplicative.ofAdd (Finsupp.single (ULift.up 0) n)) =
        Multiplicative.ofAdd (Finsupp.single (ULift.up 0) (-n)) := by
    rw [SpecialLinear.diagonalPermCharacterAut_ofAdd]
    congr 1
    refine Finsupp.ext fun ⟨i⟩ ↦ ?_
    fin_cases i
    simp [SpecialLinear.diagonalPermMulEquivWeylGroup_smul_apply]
  exact hw ▸ (BialgHom.weightSpace_apply_eq_bot_iff_of_mem_weylGroup _ _
    (SpecialLinear.diagonalPermCharacterAut_mem_weylGroup (R := ℂ) (Equiv.swap (0 : Fin 2) 1))
    _).not.mpr h

/-- **No representation of SL_2 has the highest weight −1.** Counterexample to the last sentence of
[ConradRGS] (the author's version retrieved on `9 November 2026`,
`https://math.stanford.edu/~conrad/papers/luminysga3.pdf`) Theorem 1.5.6 as it is printed: "For each
λ ∈ X(T) there exists a unique irreducible representation V_λ of G with highest weight λ."

The hypotheses of the paper: k is an algebraically closed field, G is a connected reductive group
over k, T is a maximal torus of G, and B is a Borel subgroup of G that contains T. Δ is the base of
the positive system Φ(B, T), and C is the closed Weyl chamber of [ConradRGS] (1.5.3), the characters
λ of T with ⟨λ, a^∨⟩ ≥ 0 for every a in Δ. By the first sentence of the theorem, an irreducible
representation V has the highest weight λ when λ is a weight of V in C, every weight of V is
λ − ∑_{a ∈ Δ} n_a a with integers n_a ≥ 0, and the weight space of λ has dimension 1 and is stable
under B.

The objects. The field is ℂ. G is SL_2, given by its coordinate Hopf algebra. T and B are the torus
and the Borel subgroup of the standard pinning `TauCeti.SpecialLinear.standardPinning`: the diagonal
matrices and the upper triangular matrices. A closed subgroup is given by its Hopf ideal, so
`B ≤ T.definingIdeal` says that the subgroup B contains the subgroup T. The torus T has the
coordinate t ↦ diag(t, t⁻¹), and a character of T is given by its exponent: a function from the set
with one element to ℤ, with value n for the character diag(t, t⁻¹) ↦ tⁿ. So α is
diag(t, t⁻¹) ↦ t², and λ (`lam`) is diag(t, t⁻¹) ↦ t⁻¹; α = −2λ, and λ is not in C. A representation
is a finite-dimensional comodule of the coordinate Hopf algebra (`TauCeti.FGComoduleCat`), and a
character is a weight of it when its weight space (`TauCeti.DiagonalizableGroup.weightSpace`) is not
zero.

The statement is the conjunction of the hypotheses of the paper, each proved, and of the negation of
the conclusion:
* ℂ is algebraically closed;
* SL_2 is geometrically connected, and it is reductive;
* T is a maximal torus of SL_2, B is a Borel subgroup of SL_2, and B contains T;
* α is a simple root of (T, B), and the only one, so that Δ = {α};
* no representation V of SL_2 has λ as a weight and has only weights of the form λ − nα with n in ℕ.

A difference from the paper, a generalization: the last item is stronger than the negation of the
printed sentence at λ. It does not ask that V is irreducible, that λ is in C, or that the weight
space of λ has dimension 1 and is stable under B.

The proof: the Weyl group of T inverts the characters of T, so a representation with the weight λ
also has the weight −λ, and −λ = λ − nα holds only for n = −1.

The repaired statement: for every character λ in C there is an irreducible representation of G with
the highest weight λ, and it is unique up to isomorphism.
-/
@[counterexample]
theorem specialLinear_two_not_exists_highestWeight_neg_one :
    let G : CommHopfAlgCat ℂ := SpecialLinear.coordinateHopfAlgebra ℂ 2
    let T : SplitMaximalTorus ℂ G 1 := (SpecialLinear.standardPinning ℂ 1).torus
    let B : HopfIdeal ℂ G := (SpecialLinear.standardPinning ℂ 1).borel
    let α : ULift (Fin 1) →₀ ℤ := Finsupp.single (ULift.up 0) 2
    let lam : ULift (Fin 1) →₀ ℤ := Finsupp.single (ULift.up 0) (-1)
    IsAlgClosed ℂ ∧
      geometricallyConnectedCommHopfAlgProperty ℂ G ∧
      reductiveCommHopfAlgPropertyOver ℂ (FiniteTypeCommHopfAlgCat.of ℂ G) ∧
      HopfIdeal.IsMaximalTorus ℂ G T.definingIdeal ∧
      B.IsBorelOver ℂ G ∧
      B ≤ T.definingIdeal ∧
      (∀ β, T.IsSimpleRoot B β ↔ β = α) ∧
      ¬ ∃ V : FGComoduleCat.{0, 0, 0} ℂ G,
        DiagonalizableGroup.weightSpace V T.coordinateMap.hom.toCoalgHom
            (Multiplicative.ofAdd lam) ≠ ⊥ ∧
          ∀ μ : ULift (Fin 1) →₀ ℤ,
            DiagonalizableGroup.weightSpace V T.coordinateMap.hom.toCoalgHom
                (Multiplicative.ofAdd μ) ≠ ⊥ →
              ∃ n : ℕ, μ = lam - n • α := by
  refine ⟨inferInstance,
    SpecialLinear.geometricallyConnectedCommHopfAlgProperty_coordinateHopfAlgebra ℂ 2,
    (SpecialLinear.standardPinning ℂ 1).reductive, ?_,
    (SpecialLinear.standardPinning ℂ 1).isBorel,
    (SpecialLinear.standardPinning ℂ 1).borel_le_torus,
    isSimpleRoot_standardPinning_one_iff, ?_⟩
  · rw [SpecialLinear.standardPinning_torus, SpecialLinear.splitMaximalTorus_definingIdeal]
    exact SpecialLinear.isMaximalTorus_diagonalTorusDefiningIdeal 1 ℂ
  · rintro ⟨V, hV, hall⟩
    obtain ⟨n, hn⟩ := hall _ (weightSpace_neg_ne_bot (-1) hV)
    have := DFunLike.congr_fun hn (ULift.up 0)
    simp only [neg_neg, Finsupp.single_eq_same, sub_apply, smul_apply,
      nsmul_eq_mul] at this
    omega

end GLCinLean.Counterexamples
