/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5
-/
module

public import GLCinLean.AlgebraicGeometry.LineBundle.Dual
public import GLCinLean.AlgebraicGeometry.LineBundle.RootTensorProduct

/-!
# The twist of a root of an invertible sheaf by a root of 𝒪

Let `X` be a scheme and `n` a natural number. The n-th roots (M, φ : M^{⊗n} ≅ L) of an invertible
sheaf `L` on `X` form the groupoid `TauCeti.AlgebraicGeometry.LineBundle.Root L n`. For n > 0
invertible on the base, these groupoids are the values of the étale gerbe L^{1/n} of [GLys] §1.4.2.
This file gives, for every n, the action of the n-th roots of the trivial sheaf 𝒪 on the n-th roots
of `L`. For n > 0 invertible on the base, a root of `L` trivializes L^{1/n} by this action ([GLys]
§1.4.2 and Remark 1.4.3). In detail:

* the twist of a root (M, φ) of `L` by a root (N, χ) of 𝒪, their tensor product of
  `GLCinLean.AlgebraicGeometry.LineBundle.RootTensorProduct` carried to a root of `L` along
  L ⊗ 𝒪 ≅ L, with its compatibility with the equivalence
  `TauCeti.AlgebraicGeometry.LineBundle.Root.mapIso` of roots for an isomorphism `L ≅ K`;
* for two roots (M, φ) and (M', φ') of the same `L`, a root of 𝒪 on M' ⊗ M⁻¹ by which the first
  twists to the second.

The isomorphism of the root of 𝒪 that compares two roots is defined by a property, not by a
formula, by `CategoryTheory.Functor.FullyFaithful.isoOfTensorIso` for the fully faithful functor
`L ⊗ -` (`GLCinLean.InvertibleSheaf.fullyFaithfulTensorLeft`).

## Main definitions

* `GLCinLean.LineBundle.Root.twist L n`, with `twistTrivialIso`, and `twistMapIso` for an
  isomorphism `L ≅ K`.
* `GLCinLean.LineBundle.Root.difference R R'`, with its isomorphism `differencePowerIso R R'`, and
  `twistDifferenceIso R R'`.

## Main statements

* `GLCinLean.LineBundle.Root.tensorHom_differencePowerIso_hom_comp`: the property that defines
  `differencePowerIso`.
* `GLCinLean.LineBundle.Root.eq_differencePowerIso`: `differencePowerIso` is the only isomorphism
  with this property.

## References

* [GLys] D. Gaitsgory and S. Lysenko, *Parameters and duality for the metaplectic geometric
  Langlands theory*, `arXiv:1608.00284v7`, §1.4.2 and Remark 1.4.3.
-/

@[expose] public section

universe u

open CategoryTheory MonoidalCategory Functor.LaxMonoidal Functor.OplaxMonoidal
open _root_.AlgebraicGeometry TauCeti.AlgebraicGeometry

noncomputable section

namespace GLCinLean.LineBundle.Root

open TauCeti.AlgebraicGeometry.LineBundle (Root)
open GLCinLean.CategoryTheory (tensorPowFunctor)
open TauCeti.AlgebraicGeometry.InvertibleSheaf (tensorDualUnitIso)
open GLCinLean.InvertibleSheaf (fullyFaithfulTensorLeft)

variable {X : Scheme.{u}} {n : ℕ} {L L' L'' : InvertibleSheaf X}

/-! ### The twist by a root of 𝒪 -/

/-- **The twist of roots.** For an invertible sheaf `L` on `X` and `n : ℕ`, the functor that twists
an n-th root (M, φ) of `L` by an n-th root (N, χ) of the trivial sheaf 𝒪
(`InvertibleSheaf.trivial X`): their tensor product, a root of L ⊗ 𝒪, carried to a root of `L`
along L ⊗ 𝒪 ≅ L ⊗ 𝟙 ≅ L, made of `InvertibleSheaf.trivialIsoTensorUnit X` and the right unitor.
The twist by the trivial root is the identity up to isomorphism (`twistTrivialIso`), and any two
roots of `L` differ by a twist (`twistDifferenceIso`). For n > 0 invertible on the base, this is the
action of the n-th roots of 𝒪 on the gerbe L^{1/n} of [GLys] §1.4.2, by which a root of `L`
trivializes L^{1/n} ([GLys] §1.4.2 and Remark 1.4.3). Generalization: [GLys] §1.4 assumes, for
A = μ_n, that n is positive and prime to the characteristic of the base field, which L^{1/n} needs
to be an étale gerbe; this functor needs no hypothesis on n. -/
def twist (L : InvertibleSheaf X) (n : ℕ) :
    Root L n × Root (InvertibleSheaf.trivial X) n ⥤ Root L n :=
  tensorProduct L (InvertibleSheaf.trivial X) n ⋙
    (Root.mapIso (whiskerLeftIso L (InvertibleSheaf.trivialIsoTensorUnit X) ≪≫ ρ_ L) n).functor

@[simp]
lemma twist_obj_lineBundle (R : Root L n × Root (InvertibleSheaf.trivial X) n) :
    ((twist L n).obj R).lineBundle = R.1.lineBundle ⊗ R.2.lineBundle := rfl

lemma twist_obj_powerIso (R : Root L n × Root (InvertibleSheaf.trivial X) n) :
    ((twist L n).obj R).powerIso =
      ((Functor.Monoidal.μIso (tensorPowFunctor (InvertibleSheaf X) n) _ _).symm ≪≫
        (R.1.powerIso ⊗ᵢ R.2.powerIso)) ≪≫
          (whiskerLeftIso L (InvertibleSheaf.trivialIsoTensorUnit X) ≪≫ ρ_ L) :=
  Root.mapIso_powerIso _ _ _

@[simp]
lemma twist_map_left_iso {R S : Root L n × Root (InvertibleSheaf.trivial X) n} (f : R ⟶ S) :
    ((twist L n).map f).left.iso = f.1.left.iso ⊗ᵢ f.2.left.iso :=
  Root.homMk_left_iso _ _

/-- **The twist commutes with the change of the invertible sheaf.** For an isomorphism
`e : L ≅ K` of invertible sheaves, the natural isomorphism, for a root (M, φ) of `L` and a root
(N, χ) of 𝒪, from the twist of (M, φ) by (N, χ) carried along `e`, to the twist of
(M, φ) carried along `e` by (N, χ); its underlying isomorphism is the identity of M ⊗ N. -/
def twistMapIso {K : InvertibleSheaf X} (e : L ≅ K) (n : ℕ) :
    twist L n ⋙ (Root.mapIso e n).functor ≅ (Root.mapIso e n).functor.prod (𝟭 _) ⋙ twist K n :=
  Root.natIsoMk (fun _ ↦ Iso.refl _)
    (fun R ↦ by
      dsimp only [Functor.comp_obj, Functor.prod_obj, Functor.id_obj]
      rw [Root.mapIso_powerIso, twist_obj_powerIso, twist_obj_powerIso, Root.mapIso_powerIso]
      refine ((congrArg (· ≪≫ _) (TauCeti.tensorPowMapIso_refl _ n)).trans
        (Iso.refl_trans _)).trans ?_
      apply Iso.ext
      change δ (tensorPowFunctor (InvertibleSheaf X) n) R.1.lineBundle R.2.lineBundle ≫
          ((R.1.powerIso.hom ≫ e.hom) ⊗ₘ R.2.powerIso.hom) ≫
            K ◁ (InvertibleSheaf.trivialIsoTensorUnit X).hom ≫ (ρ_ K).hom =
        ((δ (tensorPowFunctor (InvertibleSheaf X) n) R.1.lineBundle R.2.lineBundle ≫
          (R.1.powerIso.hom ⊗ₘ R.2.powerIso.hom)) ≫
            L ◁ (InvertibleSheaf.trivialIsoTensorUnit X).hom ≫ (ρ_ L).hom) ≫ e.hom
      simp only [Category.assoc]
      rw [← rightUnitor_naturality, whisker_exchange_assoc, ← tensorHom_id,
        tensorHom_comp_tensorHom_assoc, Category.comp_id])
    (fun R S f ↦ by
      dsimp only [Functor.comp_map, Functor.comp_obj, Functor.prod_map, Functor.prod_obj,
        Functor.id_map, Functor.id_obj]
      simp only [CostructuredArrow.mapIso_functor_map_left, twist_map_left_iso]
      apply Iso.ext
      change (f.1.left.iso.hom ⊗ₘ f.2.left.iso.hom) ≫ 𝟙 _ =
        𝟙 _ ≫ (f.1.left.iso.hom ⊗ₘ f.2.left.iso.hom)
      rw [Category.comp_id, Category.id_comp])

@[simp]
lemma twistMapIso_hom_app_left_iso {K : InvertibleSheaf X} (e : L ≅ K)
    (R : Root L n × Root (InvertibleSheaf.trivial X) n) :
    ((twistMapIso e n).hom.app R).left.iso = Iso.refl _ :=
  Root.natIsoMk_hom_app_left_iso _ _ _ _

/-- **The twist by the trivial root.** The isomorphism from the twist of a root (M, φ) of `L` by
the trivial root (𝒪, 𝒪^{⊗n} ≅ 𝒪) of Tau Ceti to (M, φ); its underlying isomorphism is
M ⊗ 𝒪 ≅ M ⊗ 𝟙 ≅ M. -/
def twistTrivialIso (R : Root L n) : (twist L n).obj (R, Root.trivial X n) ≅ R :=
  Root.isoMk (whiskerLeftIso R.lineBundle (InvertibleSheaf.trivialIsoTensorUnit X) ≪≫
      ρ_ R.lineBundle) (by
    rw [twist_obj_powerIso, Root.powerIso_mk, InvertibleSheaf.tensorPowTrivialIso_def]
    have hρ := congrArg Iso.hom (Functor.Monoidal.mapIso_rightUnitor_trans
      (tensorPowFunctor (InvertibleSheaf X) n) R.powerIso)
    have hδ := δ_natural (tensorPowFunctor (InvertibleSheaf X) n) (𝟙 R.lineBundle)
      (InvertibleSheaf.trivialIsoTensorUnit X).hom
    rw [GLCinLean.CategoryTheory.tensorPowFunctor_εIso, Iso.symm_symm_eq] at hρ
    apply Iso.ext
    simp only [Iso.trans_hom, Iso.symm_hom, Functor.mapIso_hom, tensorIso_hom,
      Functor.Monoidal.μIso_inv, whiskerLeftIso_hom, TauCeti.tensorPowMapIso_hom,
      Category.assoc] at hρ hδ ⊢
    change TauCeti.tensorPowMap (R.lineBundle ◁ (InvertibleSheaf.trivialIsoTensorUnit X).hom ≫
          (ρ_ R.lineBundle).hom) n ≫ R.powerIso.hom =
        δ (tensorPowFunctor (InvertibleSheaf X) n) R.lineBundle (InvertibleSheaf.trivial X) ≫
          (R.powerIso.hom ⊗ₘ TauCeti.tensorPowMap (InvertibleSheaf.trivialIsoTensorUnit X).hom n ≫
            (TauCeti.tensorPowUnitIso n).hom ≫ (InvertibleSheaf.trivialIsoTensorUnit X).inv) ≫
          L ◁ (InvertibleSheaf.trivialIsoTensorUnit X).hom ≫ (ρ_ L).hom
    rw [TauCeti.tensorPowMap_comp_assoc, hρ, ← id_tensorHom,
      ← reassoc_of% hδ, TauCeti.tensorPowMap_id, tensorHom_comp_tensorHom_assoc, ← id_tensorHom,
      tensorHom_comp_tensorHom_assoc]
    simp)

/-! ### The comparison of two roots of the same invertible sheaf -/

/-- The isomorphism χ : (M' ⊗ M⁻¹)^{⊗n} ≅ 𝒪 for two n-th roots (M, φ) and (M', φ') of
the same `L`. It is the unique isomorphism for which φ ⊗ χ : M^{⊗n} ⊗ (M' ⊗ M⁻¹)^{⊗n} ≅ L ⊗ 𝒪
followed by L ⊗ 𝒪 ≅ L ⊗ 𝟙 ≅ L is the tensor comparison
M^{⊗n} ⊗ (M' ⊗ M⁻¹)^{⊗n} ≅ (M ⊗ (M' ⊗ M⁻¹))^{⊗n}, followed by the n-th tensor power of
the isomorphism M ⊗ (M' ⊗ M⁻¹) ≅ M' that `CategoryTheory.MonoidalCategory.tensorTensorIsoOfIso`
makes of the evaluation M ⊗ M⁻¹ ≅ 𝟙, and by φ' (`tensorHom_differencePowerIso_hom_comp` and
`eq_differencePowerIso`). It is `CategoryTheory.Functor.FullyFaithful.isoOfTensorIso` for the
fully faithful functor `L ⊗ -`: the preimage under `L ⊗ -` of the corresponding isomorphism
L ⊗ (M' ⊗ M⁻¹)^{⊗n} ≅ L ⊗ 𝒪. It is defined by this property, not by a formula through φ' and
the isomorphism ψ of the dual root: such a formula has the property only once one proves that the
symmetry of M^{⊗n} ⊗ M^{⊗n} is the identity, and the definition by the property needs no such
fact. -/
def differencePowerIso (R R' : Root L n) :
    TauCeti.tensorPow (R'.lineBundle ⊗ InvertibleSheaf.dual R.lineBundle) n ≅
      InvertibleSheaf.trivial X :=
  (fullyFaithfulTensorLeft L).isoOfTensorIso R.powerIso
    (whiskerLeftIso L (InvertibleSheaf.trivialIsoTensorUnit X) ≪≫ ρ_ L)
    (Functor.Monoidal.μIso (tensorPowFunctor (InvertibleSheaf X) n) _ _ ≪≫
      TauCeti.tensorPowMapIso
        (tensorTensorIsoOfIso (tensorDualUnitIso R.lineBundle) R'.lineBundle) n ≪≫
      R'.powerIso)

/-- The property that defines `differencePowerIso R R'`. -/
@[reassoc]
lemma tensorHom_differencePowerIso_hom_comp (R R' : Root L n) :
    (R.powerIso.hom ⊗ₘ (differencePowerIso R R').hom) ≫
        L ◁ (InvertibleSheaf.trivialIsoTensorUnit X).hom ≫ (ρ_ L).hom =
      μ (tensorPowFunctor (InvertibleSheaf X) n) R.lineBundle
          (R'.lineBundle ⊗ InvertibleSheaf.dual R.lineBundle) ≫
        TauCeti.tensorPowMap
          (tensorTensorIsoOfIso (tensorDualUnitIso R.lineBundle) R'.lineBundle).hom n ≫
          R'.powerIso.hom := by
  have h := (fullyFaithfulTensorLeft L).tensorHom_isoOfTensorIso_hom_comp R.powerIso
    (whiskerLeftIso L (InvertibleSheaf.trivialIsoTensorUnit X) ≪≫ ρ_ L)
    (Functor.Monoidal.μIso (tensorPowFunctor (InvertibleSheaf X) n) _ _ ≪≫
      TauCeti.tensorPowMapIso
        (tensorTensorIsoOfIso (tensorDualUnitIso R.lineBundle) R'.lineBundle) n ≪≫
      R'.powerIso)
  simp only [Iso.trans_hom, whiskerLeftIso_hom, Functor.Monoidal.μIso_hom,
    TauCeti.tensorPowMapIso_hom] at h
  exact h

/-- `differencePowerIso R R'` is the only isomorphism with its defining property. -/
lemma eq_differencePowerIso (R R' : Root L n)
    (χ : TauCeti.tensorPow (R'.lineBundle ⊗ InvertibleSheaf.dual R.lineBundle) n ≅
      InvertibleSheaf.trivial X)
    (h : (R.powerIso.hom ⊗ₘ χ.hom) ≫ L ◁ (InvertibleSheaf.trivialIsoTensorUnit X).hom ≫
        (ρ_ L).hom =
      μ (tensorPowFunctor (InvertibleSheaf X) n) R.lineBundle
          (R'.lineBundle ⊗ InvertibleSheaf.dual R.lineBundle) ≫
        TauCeti.tensorPowMap
          (tensorTensorIsoOfIso (tensorDualUnitIso R.lineBundle) R'.lineBundle).hom n ≫
          R'.powerIso.hom) :
    χ = differencePowerIso R R' :=
  Iso.ext ((fullyFaithfulTensorLeft L).eq_isoOfTensorIso_hom _ _ _ χ.hom (by
    simp only [Iso.trans_hom, whiskerLeftIso_hom, Functor.Monoidal.μIso_hom,
      TauCeti.tensorPowMapIso_hom]
    exact h))

/-- **The difference of two roots.** For two n-th roots (M, φ) and (M', φ') of the same
invertible sheaf `L`, the n-th root (M' ⊗ M⁻¹, `differencePowerIso` of (M, φ) and (M', φ')) of the
trivial sheaf 𝒪. The twist of (M, φ) by it is isomorphic to (M', φ') (`twistDifferenceIso`), as
the trivialization of the gerbe L^{1/n} by a root of `L` in [GLys] §1.4.2, for n > 0 invertible on
the base, needs. -/
def difference (R R' : Root L n) : Root (InvertibleSheaf.trivial X) n :=
  Root.mk (R'.lineBundle ⊗ InvertibleSheaf.dual R.lineBundle) (differencePowerIso R R')

@[simp]
lemma difference_lineBundle (R R' : Root L n) :
    (difference R R').lineBundle = R'.lineBundle ⊗ InvertibleSheaf.dual R.lineBundle := rfl

@[simp]
lemma difference_powerIso (R R' : Root L n) :
    (difference R R').powerIso = differencePowerIso R R' :=
  Root.powerIso_mk _ _

/-- **Two roots of the same invertible sheaf differ by a twist.** For two n-th roots (M, φ)
and (M', φ') of `L`, the isomorphism from the twist of (M, φ) by the `difference` of (M, φ) and
(M', φ') to (M', φ'); its underlying isomorphism is
M ⊗ (M' ⊗ M⁻¹) ≅ M', which `CategoryTheory.MonoidalCategory.tensorTensorIsoOfIso` makes of the
evaluation M ⊗ M⁻¹ ≅ 𝟙. -/
def twistDifferenceIso (R R' : Root L n) : (twist L n).obj (R, difference R R') ≅ R' :=
  Root.isoMk (tensorTensorIsoOfIso (tensorDualUnitIso R.lineBundle) R'.lineBundle) (by
    rw [twist_obj_powerIso]
    dsimp only
    rw [difference_powerIso]
    apply Iso.ext
    change (TauCeti.tensorPowMapIso
          (tensorTensorIsoOfIso (tensorDualUnitIso R.lineBundle) R'.lineBundle) n).hom ≫
        R'.powerIso.hom =
      (δ (tensorPowFunctor (InvertibleSheaf X) n) R.lineBundle
          (R'.lineBundle ⊗ InvertibleSheaf.dual R.lineBundle) ≫
        (R.powerIso.hom ⊗ₘ (differencePowerIso R R').hom)) ≫
        L ◁ (InvertibleSheaf.trivialIsoTensorUnit X).hom ≫ (ρ_ L).hom
    rw [Category.assoc, tensorHom_differencePowerIso_hom_comp, Functor.Monoidal.δ_μ_assoc,
      TauCeti.tensorPowMapIso_hom])

/-! ### The underlying isomorphisms -/

@[simp]
lemma twistTrivialIso_hom_left_iso (R : Root L n) :
    (twistTrivialIso R).hom.left.iso =
      whiskerLeftIso R.lineBundle (InvertibleSheaf.trivialIsoTensorUnit X) ≪≫ ρ_ R.lineBundle :=
  Root.isoMk_hom_left_iso _ _

@[simp]
lemma twistDifferenceIso_hom_left_iso (R R' : Root L n) :
    (twistDifferenceIso R R').hom.left.iso =
      tensorTensorIsoOfIso (tensorDualUnitIso R.lineBundle) R'.lineBundle :=
  Root.isoMk_hom_left_iso _ _

/-! ### Examples -/

/-- For n = 0, two roots (M, φ) and (M', φ') of `L` have isomorphisms φ, φ' : 𝟙 ≅ L, and
the isomorphism χ : 𝟙 ≅ 𝒪 of their difference satisfies (φ ⊗ χ) ≫ (L ⊗ 𝒪 ≅ L) = λ_𝟙 ≫ φ'. -/
example (R R' : Root L 0) :
    (R.powerIso.hom ⊗ₘ (difference R R').powerIso.hom) ≫
        L ◁ (InvertibleSheaf.trivialIsoTensorUnit X).hom ≫ (ρ_ L).hom =
      (λ_ (𝟙_ (InvertibleSheaf X))).hom ≫ R'.powerIso.hom := by
  rw [difference_powerIso, tensorHom_differencePowerIso_hom_comp]
  simp

end GLCinLean.LineBundle.Root

end
