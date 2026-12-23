/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.6
-/
module

public import Mathlib.Algebra.Category.ModuleCat.Monoidal.Basic
public import Mathlib.Basic.Complex.Basic
public import TauCeti.RingTheory.KoszulComplex.Basic
import Mathlib.Algebra.Category.ModuleCat.ChangeOfRings
import TauCeti.Algebra.MvPolynomial.AevalOfCommute

/-!
# A module over ℂ[t₀, t₁, …] with an exact Koszul complex

Let A = ℂ[t_i : i ∈ ℕ] be the polynomial ring in countably many variables. This file defines the
A-module W of [OneAffinenessErratum] §1.6, and proves that its Koszul complex on the variables is
exact in every degree. W is not zero, and every variable acts on it with square zero.

W has a ℂ-basis w_S indexed by the finite subsets S of ℕ, and t_i · w_S is w_{S ∖ {i}} for i ∈ S and
0 for i ∉ S.

## Main definitions

* `GLCinLean.Examples.finsetModule`: the A-module W.
* `GLCinLean.Examples.finsetModule.basis`: the ℂ-basis (w_S) of W.

## Main statements

* `GLCinLean.Examples.finsetModule.X_smul_basis`: the action of the variables on the basis.
* `GLCinLean.Examples.finsetModule.X_smul_X_smul`: t_i² acts by zero on W.
* `GLCinLean.Examples.finsetModule.span_range_X_smul_top`: W = 𝔪 W for the ideal 𝔪 of the variables.
* `GLCinLean.Examples.exactAt_koszulComplex_tensor_finsetModule`: the Koszul complex of W on the
  variables is exact in every degree.

## Implementation notes

The proof of exactness is not the one of [OneAffinenessErratum] §1.7, whose Step 2 is false as
printed. Let (e_i) be the standard basis of A^(ℕ), let e_T be the exterior product of the e_i with
i ∈ T in increasing order, and let s_i be the ℂ-linear endomorphism of W with s_i(w_S) = w_{S ∪ {i}}
for i ∉ S and s_i(w_S) = 0 for i ∈ S. It commutes with t_j for j ≠ i, and t_i s_i(w) = w when no
basis vector w_S with i ∈ S occurs in w. For each i, the additive map h_i of the Koszul complex with
h_i(e_T ⊗ w) = (e_i ∧ e_T) ⊗ s_i(w) is not A-linear, but it satisfies (d h_i + h_i d) z = z when i
does not occur in z. Each z involves finitely many indices, so this holds for all but finitely many
i, and a cycle z is the boundary of h_i(z) for each such i.

## References

* [OneAffinenessErratum] D. Gaitsgory and S. Raskin, *Acyclic complexes and 1-affineness*,
  `arXiv:1512.03809v1`.
-/

public section

noncomputable section

open CategoryTheory MvPolynomial TauCeti TauCeti.ExteriorAlgebra Filter
open scoped TensorProduct

namespace GLCinLean.Examples

universe u

section Homotopy

variable {R M W ι : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup W] [Module R W]
  [LinearOrder ι] (b : Module.Basis ι R M) (φ : Module.Dual R M)

/-- Let M and W be modules over a commutative ring R, (b_i) a basis of M indexed by a linearly
ordered type, and s an additive endomorphism of W. This is the additive map ⋀ⁿ M ⊗ W → ⋀ⁿ⁺¹ M ⊗ W
that sends b_T ⊗ w to (b_i ∧ b_T) ⊗ s(w), where b_T is the exterior product, in increasing order, of
the b_j with j in the set T of n indices. The map s is only additive, so this map is not `R`-linear
in general. -/
private def wedgeTensor (i : ι) (s : W →+ W) (n : ℕ) :
    (⋀[R]^n M) ⊗[R] W →+ (⋀[R]^(n + 1) M) ⊗[R] W :=
  (Finsupp.liftAddHom fun T ↦ (TensorProduct.mk R (⋀[R]^(n + 1) M) W
    (wedgeLeft (b i) n (b.exteriorPower n T))).toAddMonoidHom.comp s).comp
    (TensorProduct.equivFinsuppOfBasisLeft (b.exteriorPower n)).toLinearMap.toAddMonoidHom

/-- The value of `wedgeTensor` on b_T ⊗ w, where T is given as the range of a strictly increasing
family g of n indices: it is (b_i ∧ b_T) ⊗ s(w). -/
private theorem wedgeTensor_ιMulti_tmul (i : ι) (s : W →+ W) {n : ℕ} (g : Fin n ↪o ι) (w : W) :
    wedgeTensor b i s n (exteriorPower.ιMulti R n (b ∘ g) ⊗ₜ w) =
      wedgeLeft (b i) n (exteriorPower.ιMulti R n (b ∘ g)) ⊗ₜ s w := by
  have h : exteriorPower.ιMulti R n (b ∘ g) =
      b.exteriorPower n (Set.powersetCard.ofFinEmbEquiv g) := by
    rw [exteriorPower.basis_apply, exteriorPower.ιMulti_family, Equiv.symm_apply_apply]
  rw [h]
  simp [wedgeTensor, -exteriorPower.coe_basis]

variable {b φ} in
/-- Let φ be a linear form on M, and d the Koszul differential of φ. When the additive endomorphism
s of W commutes with φ(b_j) for every j ≠ i, `wedgeTensor` sends d(b_T) ⊗ w to (b_i ∧ d(b_T)) ⊗ s(w)
for every set T of n + 1 indices with i ∉ T. -/
private theorem wedgeTensor_koszulDifferential_ιMulti_tmul {i : ι} {s : W →+ W}
    (hs : ∀ j ≠ i, ∀ w, s (φ (b j) • w) = φ (b j) • s w) {n : ℕ} (g : Fin (n + 1) ↪o ι)
    (hg : i ∉ Set.range g) (w : W) :
    wedgeTensor b i s n (koszulDifferential φ n (exteriorPower.ιMulti R (n + 1) (b ∘ g)) ⊗ₜ w) =
      wedgeLeft (b i) n (koszulDifferential φ n (exteriorPower.ιMulti R (n + 1) (b ∘ g))) ⊗ₜ
        s w := by
  simp only [koszulDifferential_ιMulti, TensorProduct.sum_tmul, map_sum, map_smul]
  refine Finset.sum_congr rfl fun k _ ↦ ?_
  have hk : k.removeNth (b ∘ g) = b ∘ ((Fin.succAboveOrderEmb k).trans g) := rfl
  have hsk : s (((-1 : R) ^ (k : ℕ) * φ (b (g k))) • w) =
      ((-1 : R) ^ (k : ℕ) * φ (b (g k))) • s w := by
    have := hs (g k) (fun h ↦ hg ⟨k, h⟩) w
    rcases neg_one_pow_eq_or R (k : ℕ) with h | h <;> simp [h, this]
  rw [hk, Function.comp_apply, TensorProduct.smul_tmul, wedgeTensor_ιMulti_tmul, hsk,
    TensorProduct.smul_tmul]

variable {b} in
/-- Let M and W be modules over a commutative ring, and (b_i) a basis of M indexed by a linearly
ordered type. Let p be a property of pairs of an index i and an element of ⋀ⁿ M ⊗ W that, for each
i, holds for 0 and is closed under addition. If for each element b_T ⊗ w it holds for all but
finitely many i, then this is so for each element of ⋀ⁿ M ⊗ W. -/
private theorem eventually_of_ιMulti_tmul {n : ℕ} {p : ι → (⋀[R]^n M) ⊗[R] W → Prop}
    (h0 : ∀ i, p i 0) (hadd : ∀ i x y, p i x → p i y → p i (x + y))
    (h : ∀ (g : Fin n ↪o ι) (w : W),
      ∀ᶠ i in cofinite, p i (exteriorPower.ιMulti R n (b ∘ g) ⊗ₜ w))
    (z : (⋀[R]^n M) ⊗[R] W) : ∀ᶠ i in cofinite, p i z := by
  obtain ⟨f, rfl⟩ := (TensorProduct.equivFinsuppOfBasisLeft (b.exteriorPower n)).symm.surjective z
  induction f using Finsupp.induction_linear with
  | zero => simpa only [map_zero] using Eventually.of_forall h0
  | add f g hf hg =>
    rw [map_add]
    filter_upwards [hf, hg] with i using hadd i _ _
  | single T w =>
    rw [TensorProduct.equivFinsuppOfBasisLeft_symm_apply, Finsupp.sum_single_index (by simp),
      exteriorPower.basis_apply]
    exact h _ w

/-- For a linear form φ on a module M over a commutative ring R, and an R-module W, the differential
from degree n + 1 to degree n of the complex that the functor − ⊗ W makes from the Koszul complex of
φ is the Koszul differential tensored with the identity of W. -/
private theorem hom_tensorRight_map_koszulComplex_d {R M W : Type u} [CommRing R] [AddCommGroup M]
    [Module R M] [AddCommGroup W] [Module R W] (φ : Module.Dual R M) (n : ℕ) :
    ((MonoidalCategory.tensorRight (ModuleCat.of R W)).map ((koszulComplex φ).d (n + 1) n)).hom =
      (koszulDifferential φ n).rTensor W := by
  rw [koszulComplex_d]
  rfl

/-- **A criterion for the exactness of a Koszul complex with coefficients.** Let M be a free module
over a commutative ring R with a basis (b_i) indexed by an infinite linearly ordered type, φ a
linear form on M, and W an R-module with additive endomorphisms s_i such that s_i commutes with
φ(b_j) for j ≠ i and such that, for each w in W, φ(b_i) s_i(w) = w for all but finitely many i. Then
the complex that − ⊗ W makes from the Koszul complex of φ is exact in every degree. -/
private theorem exactAt_mapHomologicalComplex_tensorRight_koszulComplex {R M W : Type u}
    [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup W] [Module R W] [Infinite ι]
    (b : Module.Basis ι R M) (φ : Module.Dual R M) (s : ι → W →+ W)
    (hs : ∀ i, ∀ j ≠ i, ∀ w, s i (φ (b j) • w) = φ (b j) • s i w)
    (hs' : ∀ w, ∀ᶠ i in cofinite, φ (b i) • s i w = w) (n : ℕ) :
    (((MonoidalCategory.tensorRight (ModuleCat.of R W)).mapHomologicalComplex
      (ComplexShape.down ℕ)).obj (koszulComplex φ)).ExactAt n := by
  cases n with
  | zero =>
    rw [HomologicalComplex.exactAt_iff' _ 1 0 0 (by simp) (by simp),
      ShortComplex.moduleCat_exact_iff]
    intro (z : (⋀[R]^0 M) ⊗[R] W) _
    have key := eventually_of_ιMulti_tmul (b := b) (p := fun i z ↦
      (koszulDifferential φ 0).rTensor W (wedgeTensor b i (s i) 0 z) = z) (by simp)
      (fun i x y hx hy ↦ by simp only [map_add, hx, hy]) (fun g w ↦ by
        filter_upwards [hs' w] with i hi
        rw [wedgeTensor_ιMulti_tmul, LinearMap.rTensor_tmul, ← LinearMap.comp_apply,
          koszulDifferential_comp_wedgeLeft_zero, LinearMap.smul_apply, LinearMap.id_apply,
          TensorProduct.smul_tmul, hi]) z
    obtain ⟨i, hi⟩ := key.exists
    exact ⟨wedgeTensor b i (s i) 0 z,
      (LinearMap.congr_fun (hom_tensorRight_map_koszulComplex_d φ 0) _).trans hi⟩
  | succ n =>
    rw [HomologicalComplex.exactAt_iff' _ (n + 2) (n + 1) n (by simp) (by simp),
      ShortComplex.moduleCat_exact_iff]
    intro (z : (⋀[R]^(n + 1) M) ⊗[R] W) hz
    replace hz : (koszulDifferential φ n).rTensor W z = 0 :=
      (LinearMap.congr_fun (hom_tensorRight_map_koszulComplex_d φ n) z).symm.trans hz
    have key := eventually_of_ιMulti_tmul (b := b) (p := fun i z ↦
      wedgeTensor b i (s i) n ((koszulDifferential φ n).rTensor W z) +
        (koszulDifferential φ (n + 1)).rTensor W (wedgeTensor b i (s i) (n + 1) z) = z) (by simp)
      (fun i x y hx hy ↦ by
        simp only [map_add]
        rw [add_add_add_comm, hx, hy]) (fun g w ↦ by
        filter_upwards [hs' w, (Set.finite_range g).compl_mem_cofinite] with i hi hg
        rw [wedgeTensor_ιMulti_tmul, LinearMap.rTensor_tmul, LinearMap.rTensor_tmul,
          wedgeTensor_koszulDifferential_ιMulti_tmul (hs i) g hg, ← TensorProduct.add_tmul,
          ← LinearMap.comp_apply, ← LinearMap.comp_apply, ← LinearMap.add_apply,
          wedgeLeft_comp_koszulDifferential_add, LinearMap.smul_apply, LinearMap.id_apply,
          TensorProduct.smul_tmul, hi]) z
    obtain ⟨i, hi⟩ := key.exists
    rw [hz, map_zero, zero_add] at hi
    exact ⟨wedgeTensor b i (s i) (n + 1) z,
      (LinearMap.congr_fun (hom_tensorRight_map_koszulComplex_d φ (n + 1)) _).trans hi⟩

end Homotopy

/-- The operator of the variable t_i on the ℂ-vector space with the basis of the finite subsets of
ℕ: it sends S to S ∖ {i} for i ∈ S and to 0 for i ∉ S. -/
private def eraseEnd (i : ℕ) : Module.End ℂ (Finset ℕ →₀ ℂ) :=
  Finsupp.linearCombination ℂ fun S ↦ if i ∈ S then Finsupp.single (S.erase i) 1 else 0

/-- The operators of the variables commute. -/
private theorem commute_eraseEnd (i j : ℕ) : Commute (eraseEnd i) (eraseEnd j) := by
  refine Finsupp.basisSingleOne.ext fun S ↦ ?_
  rcases eq_or_ne i j with rfl | hij
  · rfl
  · by_cases hi : i ∈ S <;> by_cases hj : j ∈ S <;>
      simp [eraseEnd, hi, hj, hij, Finset.erase_right_comm, hij.symm]

/-- The module W over A = ℂ[t_i : i ∈ ℕ] of [OneAffinenessErratum] (`arXiv:1512.03809v1`) §1.6,
which calls it V. It is the ℂ-vector space with a basis w_S (`finsetModule.basis`) indexed by the
finite subsets S of ℕ, and t_i · w_S = w_{S ∖ {i}} for i ∈ S, and t_i · w_S = 0 for i ∉ S
(`finsetModule.X_smul_basis`).

Differences from the source: the ground field is ℂ, where the source has any field of characteristic
0 (restriction, because the example is over ℂ); the variables and the subsets are indexed by ℕ,
where the source has the positive integers (reformulation, by a renaming of the indices). -/
def finsetModule : ModuleCat.{0} (MvPolynomial ℕ ℂ) :=
  (ModuleCat.restrictScalars (aevalOfCommute (R := ℂ) eraseEnd commute_eraseEnd).toRingHom).obj
    (ModuleCat.of (Module.End ℂ (Finset ℕ →₀ ℂ)) (Finset ℕ →₀ ℂ))

namespace finsetModule

/-- The ℂ-vector space structure of W. -/
instance : Module ℂ finsetModule := inferInstanceAs (Module ℂ (Finset ℕ →₀ ℂ))

/-- The scalars ℂ act on W through the constant polynomials. -/
instance : IsScalarTower ℂ (MvPolynomial ℕ ℂ) finsetModule where
  smul_assoc c p w :=
    LinearMap.congr_fun (map_smul (aevalOfCommute (R := ℂ) eraseEnd commute_eraseEnd) c p) w

/-- The basis (w_S) of W over ℂ, indexed by the finite subsets S of ℕ. -/
def basis : Module.Basis (Finset ℕ) ℂ finsetModule :=
  (Finsupp.basisSingleOne : Module.Basis (Finset ℕ) ℂ (Finset ℕ →₀ ℂ))

/-- The variable t_i sends w_S to w_{S ∖ {i}} for i ∈ S, and to 0 for i ∉ S. -/
theorem X_smul_basis (i : ℕ) (S : Finset ℕ) :
    (X i : MvPolynomial ℕ ℂ) • basis S = if i ∈ S then basis (S.erase i) else 0 := by
  have h : eraseEnd i (Finsupp.single S 1) =
      if i ∈ S then Finsupp.single (S.erase i) 1 else 0 := by
    simp [eraseEnd]
  exact (LinearMap.congr_fun (aevalOfCommute_X (R := ℂ) eraseEnd commute_eraseEnd i) _).trans h

/-- For i ∉ S, the basis vector w_S is t_i · w_{S ∪ {i}}. -/
theorem X_smul_basis_insert {i : ℕ} {S : Finset ℕ} (h : i ∉ S) :
    (X i : MvPolynomial ℕ ℂ) • basis (insert i S) = basis S := by
  simp [X_smul_basis, h]

/-- The square of each variable acts by zero on W. -/
theorem X_smul_X_smul (i : ℕ) (w : finsetModule) :
    (X i : MvPolynomial ℕ ℂ) • (X i : MvPolynomial ℕ ℂ) • w = 0 := by
  induction basis.mem_span w using Submodule.span_induction with
  | mem _ h =>
    obtain ⟨S, rfl⟩ := h
    by_cases h : i ∈ S <;> simp [X_smul_basis, h]
  | zero => simp
  | add v w _ _ hv hw => simp [hv, hw]
  | smul c w _ hw => rw [smul_comm _ c, smul_comm _ c, hw, smul_zero]

/-- W is not zero. -/
instance : Nontrivial finsetModule :=
  inferInstanceAs (Nontrivial (Finset ℕ →₀ ℂ))

/-- W = 𝔪 W for the ideal 𝔪 of A generated by the variables. -/
theorem span_range_X_smul_top :
    Ideal.span (Set.range (X : ℕ → MvPolynomial ℕ ℂ)) •
      (⊤ : Submodule (MvPolynomial ℕ ℂ) finsetModule) = ⊤ := by
  refine eq_top_iff.2 fun w _ ↦ ?_
  induction basis.mem_span w using Submodule.span_induction with
  | mem _ h =>
    obtain ⟨S, rfl⟩ := h
    obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset S
    rw [← X_smul_basis_insert hi]
    exact Submodule.smul_mem_smul (Ideal.subset_span ⟨i, rfl⟩) trivial
  | zero => exact zero_mem _
  | add v w _ _ hv hw => exact add_mem (hv trivial) (hw trivial)
  | smul c w _ hw =>
    rw [← algebraMap_smul (MvPolynomial ℕ ℂ) c w]
    exact Submodule.smul_mem _ _ (hw trivial)

/-- The ℂ-linear endomorphism s_i of W that sends w_S to w_{S ∪ {i}} for i ∉ S, and to 0 for
i ∈ S. -/
private def insertEnd (i : ℕ) : finsetModule →ₗ[ℂ] finsetModule :=
  basis.constr ℂ fun S ↦ if i ∈ S then 0 else basis (insert i S)

/-- The values of s_i on the basis. -/
private theorem insertEnd_basis (i : ℕ) (S : Finset ℕ) :
    insertEnd i (basis S) = if i ∈ S then 0 else basis (insert i S) :=
  basis.constr_basis _ _ _

/-- s_i commutes with t_j for j ≠ i. -/
private theorem insertEnd_X_smul {i j : ℕ} (h : j ≠ i) (w : finsetModule) :
    insertEnd i ((X j : MvPolynomial ℕ ℂ) • w) = (X j : MvPolynomial ℕ ℂ) • insertEnd i w := by
  induction basis.mem_span w using Submodule.span_induction with
  | mem _ hw =>
    obtain ⟨S, rfl⟩ := hw
    by_cases hi : i ∈ S <;> by_cases hj : j ∈ S <;>
      simp [X_smul_basis, insertEnd_basis, hi, hj, h, h.symm, Finset.erase_insert_of_ne]
  | zero => simp
  | add v w _ _ hv hw => simp [hv, hw]
  | smul c w _ hw => rw [smul_comm _ c, map_smul, hw, map_smul, smul_comm _ c]

/-- For each w in W, t_i s_i(w) = w for all but finitely many i. -/
private theorem eventually_X_smul_insertEnd (w : finsetModule) :
    ∀ᶠ i in cofinite, (X i : MvPolynomial ℕ ℂ) • insertEnd i w = w := by
  induction basis.mem_span w using Submodule.span_induction with
  | mem _ hw =>
    obtain ⟨S, rfl⟩ := hw
    filter_upwards [S.finite_toSet.compl_mem_cofinite] with i (hi : i ∉ S)
    rw [insertEnd_basis, ite_eq_right hi, X_smul_basis_insert hi]
  | zero => simp only [map_zero, smul_zero, eventually_true]
  | add v w _ _ hv hw =>
    filter_upwards [hv, hw] with i hv hw
    rw [map_add, smul_add, hv, hw]
  | smul c w _ hw =>
    filter_upwards [hw] with i hw
    rw [map_smul, smul_comm _ c, hw]

end finsetModule

/-- **The Koszul complex of W on the variables is exact in every degree**, degree 0 included. Here
A = ℂ[t_i : i ∈ ℕ], W is `finsetModule`, and φ : A^(ℕ) → A is the linear form that sends the
standard basis vector e_i to t_i. The complex is the one that the functor − ⊗_A W makes, degree by
degree, from `TauCeti.koszulComplex φ`: in degree n it is ⋀ⁿ(A^(ℕ)) ⊗_A W, and its differential is
the contraction by φ on the first factor.

This is the exactness behind the last property in [OneAffinenessErratum] (`arXiv:1512.03809v1`)
Theorem 2, for the module W of §1.6: Tor_j^A(W, k) = 0 for all j, where the variables act by zero on
the ground field k. The other two properties there are `finsetModule.X_smul_X_smul` and that W is
not zero. Differences from the source: the theorem states the exactness of the Koszul complex, and
it does not identify the homology of this complex with Tor (reformulation, because the exactness is
what is used); the ground field is ℂ (restriction, as for `finsetModule`). The proof differs from
the one of §1.7 there, whose Step 2 is false as printed: for each i it uses a null-homotopy,
additive but not A-linear, of the inclusion of the part of the complex that does not involve the
index i. -/
theorem exactAt_koszulComplex_tensor_finsetModule (n : ℕ) :
    (((MonoidalCategory.tensorRight finsetModule).mapHomologicalComplex
      (ComplexShape.down ℕ)).obj (koszulComplex
        (Finsupp.linearCombination (MvPolynomial ℕ ℂ) (X : ℕ → MvPolynomial ℕ ℂ)))).ExactAt n := by
  have hX (i : ℕ) : Finsupp.linearCombination (MvPolynomial ℕ ℂ) (X : ℕ → MvPolynomial ℕ ℂ)
      (Finsupp.basisSingleOne i) = X i := by simp
  refine exactAt_mapHomologicalComplex_tensorRight_koszulComplex (W := finsetModule)
    Finsupp.basisSingleOne _ (fun i ↦ (finsetModule.insertEnd i).toAddMonoidHom)
    (fun i j h w ↦ ?_) (fun w ↦ ?_) n
  · rw [hX]
    exact finsetModule.insertEnd_X_smul h w
  · simp_rw [hX]
    exact finsetModule.eventually_X_smul_insertEnd w

end GLCinLean.Examples
