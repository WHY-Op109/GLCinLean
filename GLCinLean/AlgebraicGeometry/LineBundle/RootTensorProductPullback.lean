/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5, Claude Opus 5.6
-/
module

public import GLCinLean.AlgebraicGeometry.LineBundle.DualPullback
public import GLCinLean.AlgebraicGeometry.LineBundle.RootDual
public import GLCinLean.AlgebraicGeometry.LineBundle.RootTwist
public import TauCeti.AlgebraicGeometry.LineBundle.Root.Pullback

/-!
# The operations on roots of invertible sheaves commute with pullback

Let `f : X' ⟶ X` be a map of schemes and `n` a natural number. Tau Ceti pulls an n-th
root (M, φ : M^{⊗n} ≅ L) of an invertible sheaf `L` on `X` back to the root
(f^\*M, (f^\*M)^{⊗n} ≅ f^\*(M^{⊗n}) ≅ f^\*L) of f^\*L
(`TauCeti.AlgebraicGeometry.LineBundle.Root.pullback`), where the first isomorphism is the inverse
of `CategoryTheory.Functor.mapTensorPowIso` of the pullback. This file shows that the tensor
product, the dual and the twist of roots of
`GLCinLean.AlgebraicGeometry.LineBundle.RootTensorProduct`,
`GLCinLean.AlgebraicGeometry.LineBundle.RootDual` and
`GLCinLean.AlgebraicGeometry.LineBundle.RootTwist` commute with this pullback.
Generalization: [GLys] §1.4 assumes, for A = μ_n, that n is positive and prime to the characteristic
of the base field, which L^{1/n} needs to be an étale gerbe; these compatibilities need no
hypothesis on `n`, on the schemes or on `f`.

In [GLys] §1.4.2, for n > 0 invertible in the base field, the n-th roots of `L` over the affine test
schemes form the gerbe L^{1/n}.
[GLys] states no comparison of the gerbes of `L` and L′ with the gerbe of L ⊗ L′, and [GLys]
§1.4.4 uses none: it multiplies gerbes by the group law of A-gerbes. The tensor product and the dual
of roots define maps between the stacks of roots only if they commute with the pullback along every
map of test schemes; this file gives these isomorphisms.

The pullback of invertible sheaves is the braided monoidal functor `InvertibleSheaf.pullback f`
(`InvertibleSheaf.pullbackBraided`). Its isomorphisms f^\*(M^{⊗n}) ≅ (f^\*M)^{⊗n} are the components
of the monoidal isomorphism `GLCinLean.CategoryTheory.tensorPowFunctorCompIso` between the two
composites of the pullback with the n-th tensor power functor. A monoidal square of monoidal
functors carries tensor products and units of pairs (M, φ) to tensor products and units
(`CategoryTheory.Functor.Monoidal.mapIso_μIso_symm_trans_tensorIso`, and for units the unit
axiom `CategoryTheory.NatTrans.IsMonoidal.unit` of a monoidal natural transformation); applied to
this square, these say that the inverse tensor comparison f^\*(M ⊗ M′) ≅ f^\*M ⊗ f^\*M′ and the
inverse unit comparison f^\*𝟙 ≅ 𝟙 of the pullback are arrows of roots.

The dual root (M⁻¹, ψ) is defined by a characterizing property (`eq_dualPowerIso`). The
isomorphism f^\*(M⁻¹) ≅ (f^\*M)⁻¹ is Tau Ceti's
`TauCeti.AlgebraicGeometry.InvertibleSheaf.pullbackDualIso`. The pullback carries the evaluation
M ⊗ M⁻¹ ≅ 𝟙 to the evaluation of f^\*M preceded by this isomorphism
(`TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorDualUnitIso_pullback`); with the
monoidal square, this gives the defining property of the dual root for the pulled-back isomorphism,
and no formula through the braiding is used.

## Main definitions

* `GLCinLean.LineBundle.Root.pullbackTensorProductIso f L L' n`: the isomorphism from the pullback
  of the tensor product of two roots to the tensor product of their pullbacks.
* `GLCinLean.LineBundle.Root.pullbackUnitIso f n`: the isomorphism from the pullback of the unit
  root to the unit root.
* `GLCinLean.LineBundle.Root.pullbackDualIso f L n`: the isomorphism from the pullback of the dual
  of a root to the dual of its pullback.
* `GLCinLean.LineBundle.Root.pullbackTwistIso f L n`: the isomorphism from the pullback of the
  twist of (M, φ) by (N, χ) to the twist of the pullback of (M, φ) by the pullback of (N, χ),
  carried along f^\*𝒪 ≅ 𝒪.

## Main statements

An arrow of roots is determined by its underlying isomorphism of invertible sheaves, so the
coherence of these isomorphisms is stated on underlying isomorphisms:

* `mapIso_tensorProductAssociator_hom_app_left_iso_trans`,
  `mapIso_tensorProductBraiding_hom_app_left_iso_trans`,
  `mapIso_tensorProductLeftUnitor_hom_app_left_iso` and
  `mapIso_tensorProductRightUnitor_hom_app_left_iso`: `pullbackTensorProductIso` is compatible with
  the associativity, commutativity and unit isomorphisms of the tensor product of roots;
* `mapIso_trivialIsoUnit_hom_left_iso_trans_pullbackUnitIso_hom_left_iso`: through
  `trivialIsoUnit`, `pullbackUnitIso` agrees with Tau Ceti's pullback of the trivial root,
  `TauCeti.AlgebraicGeometry.LineBundle.Root.pullbackTrivialIso`;
* `pullbackTensorProductIso_id_hom_app_left_iso_trans` and
  `mapIso_pullbackTensorProductIso_hom_app_left_iso_trans`: `pullbackTensorProductIso` is compatible
  with the isomorphisms `TauCeti.AlgebraicGeometry.LineBundle.Root.pullbackId` and
  `TauCeti.AlgebraicGeometry.LineBundle.Root.pullbackComp` of the pullback of roots along the
  identity and along a composite.

## References

* [GLys] D. Gaitsgory and S. Lysenko, *Parameters and duality for the metaplectic geometric
  Langlands theory*, `arXiv:1608.00284v7`, §§1.4.2 and 1.4.4.
-/

@[expose] public section

universe u

open CategoryTheory MonoidalCategory Functor.OplaxMonoidal
open _root_.AlgebraicGeometry TauCeti.AlgebraicGeometry

noncomputable section

/-! ### The tensor product of roots and pullback -/

namespace GLCinLean.LineBundle.Root

open TauCeti.AlgebraicGeometry.LineBundle (Root)
open GLCinLean.CategoryTheory (tensorPowFunctor tensorPowFunctor_mapIso tensorPowFunctorCompIso
  tensorPowFunctorCompIso_app)

variable {X X' : Scheme.{u}} {n : ℕ} {L L' L'' : InvertibleSheaf X}

/-- **The tensor product of roots commutes with pullback.** For a map of schemes `f : X' ⟶ X`,
invertible sheaves `L` and `L'` on `X` and `n : ℕ`, the natural isomorphism, for an n-th root
(M, φ) of `L` and an n-th root (M′, φ′) of `L'`, from the pullback of the root (M, φ) ⊗ (M′, φ′),
carried to a root of f^\*L ⊗ f^\*L′ along the inverse tensor comparison
f^\*(L ⊗ L′) ≅ f^\*L ⊗ f^\*L′ of the pullback, to the tensor product of the pullbacks of the two
roots. Its underlying isomorphism is the inverse tensor comparison
f^\*(M ⊗ M′) ≅ f^\*M ⊗ f^\*M′ (`pullbackTensorProductIso_hom_app_left_iso`). The pullback is the
braided monoidal functor `InvertibleSheaf.pullback f` (`InvertibleSheaf.pullbackBraided`), whose
inverse tensor comparison is Tau Ceti's `InvertibleSheaf.pullbackTensorProductIso`, read through
`InvertibleSheaf.tensorProductIsoTensor` (`InvertibleSheaf.pullback_μIso`). For n > 0 invertible on
the base, the roots are those of the gerbe L^{1/n} of [GLys] §1.4.2; the paper does not state this
compatibility of the functor `GLCinLean.LineBundle.Root.tensorProduct` on pairs of roots. -/
def pullbackTensorProductIso (f : X' ⟶ X) (L L' : InvertibleSheaf X) (n : ℕ) :
    tensorProduct L L' n ⋙ Root.pullback f (L ⊗ L') n ⋙
        (Root.mapIso (Functor.Monoidal.μIso (InvertibleSheaf.pullback f) L L').symm n).functor ≅
      (Root.pullback f L n).prod (Root.pullback f L' n) ⋙
        tensorProduct ((InvertibleSheaf.pullback f).obj L)
          ((InvertibleSheaf.pullback f).obj L') n :=
  Root.natIsoMk
    (fun R ↦
      (Functor.Monoidal.μIso (InvertibleSheaf.pullback f) R.1.lineBundle R.2.lineBundle).symm)
    (fun R ↦ by
      have := Functor.Monoidal.mapIso_μIso_symm_trans_tensorIso _ _ _ _
        (tensorPowFunctorCompIso (InvertibleSheaf.pullback f) n) R.1.powerIso R.2.powerIso
      rw [tensorPowFunctor_mapIso, tensorPowFunctorCompIso_app, tensorPowFunctorCompIso_app,
        tensorPowFunctorCompIso_app] at this
      simp only [Functor.comp_obj, Functor.prod_obj, Root.mapIso_powerIso,
        tensorProduct_obj_powerIso, Root.pullback_obj_powerIso]
      exact this)
    (fun _ _ g ↦ by
      ext1
      simp only [Functor.comp_map, Functor.prod_map, CostructuredArrow.mapIso_functor_map_left,
        Root.pullback_map_left_iso, tensorProduct_map_left_iso]
      exact (δ_natural (InvertibleSheaf.pullback f) _ _).symm)

/-- The underlying isomorphism of `pullbackTensorProductIso` is the inverse tensor comparison
f^\*(M ⊗ M′) ≅ f^\*M ⊗ f^\*M′ of the pullback. -/
@[simp]
lemma pullbackTensorProductIso_hom_app_left_iso (f : X' ⟶ X) (R : Root L n × Root L' n) :
    ((pullbackTensorProductIso f L L' n).hom.app R).left.iso =
      (Functor.Monoidal.μIso (InvertibleSheaf.pullback f) R.1.lineBundle R.2.lineBundle).symm :=
  Root.natIsoMk_hom_app_left_iso _ _ _ _

/-- **The pullback of the unit root is isomorphic to the unit root.** For `f : X' ⟶ X`, the
isomorphism from the pullback of the unit root (𝟙, 𝟙^{⊗n} ≅ 𝟙) of `X`, carried to a root of 𝟙
along the inverse unit comparison f^\*𝟙 ≅ 𝟙 of the pullback, to the unit root of `X'`; its
underlying isomorphism is the inverse unit comparison f^\*𝟙 ≅ 𝟙. On underlying isomorphisms and
through `trivialIsoUnit`, it is Tau Ceti's
`TauCeti.AlgebraicGeometry.LineBundle.Root.pullbackTrivialIso` of the trivial roots
(`mapIso_trivialIsoUnit_hom_left_iso_trans_pullbackUnitIso_hom_left_iso`). -/
def pullbackUnitIso (f : X' ⟶ X) (n : ℕ) :
    (Root.mapIso (Functor.Monoidal.εIso (InvertibleSheaf.pullback f)).symm n).functor.obj
      ((Root.pullback f _ n).obj (unit X n)) ≅ unit X' n :=
  Root.isoMk (Functor.Monoidal.εIso (InvertibleSheaf.pullback f)).symm (by
    have : (tensorPowFunctor (InvertibleSheaf X') n).mapIso
          (Functor.Monoidal.εIso (InvertibleSheaf.pullback f)).symm ≪≫
          (Functor.Monoidal.εIso (tensorPowFunctor (InvertibleSheaf X') n)).symm =
        ((tensorPowFunctorCompIso (InvertibleSheaf.pullback f) n).app _).symm ≪≫
          (InvertibleSheaf.pullback f).mapIso
            (Functor.Monoidal.εIso (tensorPowFunctor (InvertibleSheaf X) n)).symm ≪≫
          (Functor.Monoidal.εIso (InvertibleSheaf.pullback f)).symm := by
      ext1
      rw [← Iso.inv_eq_inv]
      simpa using (NatTrans.IsMonoidal.unit
        (τ := (tensorPowFunctorCompIso (InvertibleSheaf.pullback f) n).hom)).symm
    rw [tensorPowFunctor_mapIso, tensorPowFunctorCompIso_app,
      GLCinLean.CategoryTheory.tensorPowFunctor_εIso,
      GLCinLean.CategoryTheory.tensorPowFunctor_εIso, Iso.symm_symm_eq, Iso.symm_symm_eq] at this
    simp only [Root.mapIso_powerIso, Root.pullback_obj_powerIso]
    exact this)

/-- The underlying isomorphism of `pullbackUnitIso` is the inverse unit comparison f^\*𝟙 ≅ 𝟙 of the
pullback. -/
@[simp]
lemma pullbackUnitIso_hom_left_iso (f : X' ⟶ X) (n : ℕ) :
    (pullbackUnitIso f n).hom.left.iso =
      (Functor.Monoidal.εIso (InvertibleSheaf.pullback f)).symm :=
  Root.isoMk_hom_left_iso _ _

/-! ### Compatibility with the structure of the tensor product of roots

An arrow of roots is determined by its isomorphism of invertible sheaves (`Root.hom_ext`), so each
compatibility below is stated as an equation between the underlying isomorphisms of the arrows of
roots involved. -/

/-- **`pullbackTensorProductIso` is compatible with the associativity of roots.** For roots
(M, φ), (M′, φ′) and (M′′, φ′′) of `L`, `L'` and `L''`, the pullback of the associator of roots,
followed by the comparisons
f^\*(M ⊗ (M′ ⊗ M′′)) ≅ f^\*M ⊗ f^\*(M′ ⊗ M′′) ≅ f^\*M ⊗ (f^\*M′ ⊗ f^\*M′′), is the comparisons
f^\*((M ⊗ M′) ⊗ M′′) ≅ f^\*(M ⊗ M′) ⊗ f^\*M′′ ≅ (f^\*M ⊗ f^\*M′) ⊗ f^\*M′′, followed by the
associator of the pulled-back roots. -/
theorem mapIso_tensorProductAssociator_hom_app_left_iso_trans (f : X' ⟶ X)
    (R : (Root L n × Root L' n) × Root L'' n) :
    (InvertibleSheaf.pullback f).mapIso ((tensorProductAssociator L L' L'' n).hom.app R).left.iso ≪≫
        ((pullbackTensorProductIso f L (L' ⊗ L'') n).hom.app
          (R.1.1, (tensorProduct L' L'' n).obj (R.1.2, R.2))).left.iso ≪≫
        whiskerLeftIso _ ((pullbackTensorProductIso f L' L'' n).hom.app (R.1.2, R.2)).left.iso =
      ((pullbackTensorProductIso f (L ⊗ L') L'' n).hom.app
          ((tensorProduct L L' n).obj R.1, R.2)).left.iso ≪≫
        whiskerRightIso ((pullbackTensorProductIso f L L' n).hom.app R.1).left.iso _ ≪≫
        ((tensorProductAssociator _ _ _ n).hom.app (((Root.pullback f L n).obj R.1.1,
          (Root.pullback f L' n).obj R.1.2), (Root.pullback f L'' n).obj R.2)).left.iso := by
  ext1
  simp only [Iso.trans_hom, tensorProductAssociator_hom_app_left_iso,
    pullbackTensorProductIso_hom_app_left_iso]
  exact (Functor.OplaxMonoidal.associativity (InvertibleSheaf.pullback f) _ _ _).symm

/-- **`pullbackTensorProductIso` is compatible with the commutativity of roots.** For roots (M, φ)
and (M′, φ′) of `L` and `L'`, the pullback of the braiding of roots, followed by the comparison
f^\*(M′ ⊗ M) ≅ f^\*M′ ⊗ f^\*M, is the comparison f^\*(M ⊗ M′) ≅ f^\*M ⊗ f^\*M′, followed by the
braiding of the pulled-back roots. -/
theorem mapIso_tensorProductBraiding_hom_app_left_iso_trans (f : X' ⟶ X)
    (R : Root L n × Root L' n) :
    (InvertibleSheaf.pullback f).mapIso ((tensorProductBraiding L L' n).hom.app R).left.iso ≪≫
        ((pullbackTensorProductIso f L' L n).hom.app (R.2, R.1)).left.iso =
      ((pullbackTensorProductIso f L L' n).hom.app R).left.iso ≪≫
        ((tensorProductBraiding _ _ n).hom.app
          ((Root.pullback f L n).obj R.1, (Root.pullback f L' n).obj R.2)).left.iso := by
  ext1
  simp only [tensorProductBraiding_hom_app_left_iso,
    pullbackTensorProductIso_hom_app_left_iso]
  simp [Functor.map_braiding]

/-- **`pullbackTensorProductIso` is compatible with the left unit of roots.** For a root (M, φ) of
`L`, the pullback of the left unitor of roots is the comparison f^\*(𝟙 ⊗ M) ≅ f^\*𝟙 ⊗ f^\*M,
followed by `pullbackUnitIso` on the left factor and by the left unitor of the pulled-back
root. -/
theorem mapIso_tensorProductLeftUnitor_hom_app_left_iso (f : X' ⟶ X) (R : Root L n) :
    (InvertibleSheaf.pullback f).mapIso ((tensorProductLeftUnitor L n).hom.app R).left.iso =
      ((pullbackTensorProductIso f (𝟙_ _) L n).hom.app (unit X n, R)).left.iso ≪≫
        whiskerRightIso (pullbackUnitIso f n).hom.left.iso _ ≪≫
        ((tensorProductLeftUnitor _ n).hom.app ((Root.pullback f L n).obj R)).left.iso := by
  ext1
  simp only [tensorProductLeftUnitor_hom_app_left_iso,
    pullbackTensorProductIso_hom_app_left_iso, pullbackUnitIso_hom_left_iso]
  exact (Functor.OplaxMonoidal.left_unitality_hom (InvertibleSheaf.pullback f) _).symm

/-- **`pullbackTensorProductIso` is compatible with the right unit of roots.** For a root (M, φ) of
`L`, the pullback of the right unitor of roots is the comparison f^\*(M ⊗ 𝟙) ≅ f^\*M ⊗ f^\*𝟙,
followed by `pullbackUnitIso` on the right factor and by the right unitor of the pulled-back
root. -/
theorem mapIso_tensorProductRightUnitor_hom_app_left_iso (f : X' ⟶ X) (R : Root L n) :
    (InvertibleSheaf.pullback f).mapIso ((tensorProductRightUnitor L n).hom.app R).left.iso =
      ((pullbackTensorProductIso f L (𝟙_ _) n).hom.app (R, unit X n)).left.iso ≪≫
        whiskerLeftIso _ (pullbackUnitIso f n).hom.left.iso ≪≫
        ((tensorProductRightUnitor _ n).hom.app ((Root.pullback f L n).obj R)).left.iso := by
  ext1
  simp only [tensorProductRightUnitor_hom_app_left_iso,
    pullbackTensorProductIso_hom_app_left_iso, pullbackUnitIso_hom_left_iso]
  exact (Functor.OplaxMonoidal.right_unitality_hom (InvertibleSheaf.pullback f) _).symm

/-- **`pullbackUnitIso` agrees with Tau Ceti's pullback of the trivial root.** The pullback of the
isomorphism `trivialIsoUnit X n` from the trivial root to the unit root, followed by
`pullbackUnitIso f n`, is Tau Ceti's isomorphism
`TauCeti.AlgebraicGeometry.LineBundle.Root.pullbackTrivialIso f n` of the trivial roots, followed by
`trivialIsoUnit X' n`: on underlying sheaves, f^\*𝒪 ≅ f^\*𝟙 ≅ 𝟙 is f^\*𝒪 ≅ 𝒪 ≅ 𝟙. -/
theorem mapIso_trivialIsoUnit_hom_left_iso_trans_pullbackUnitIso_hom_left_iso (f : X' ⟶ X)
    (n : ℕ) :
    (InvertibleSheaf.pullback f).mapIso (trivialIsoUnit X n).hom.left.iso ≪≫
        (pullbackUnitIso f n).hom.left.iso =
      (Root.pullbackTrivialIso f n).hom.left.iso ≪≫ (trivialIsoUnit X' n).hom.left.iso := by
  rw [trivialIsoUnit_hom_left_iso, trivialIsoUnit_hom_left_iso, pullbackUnitIso_hom_left_iso,
    Root.pullbackTrivialIso_hom_left_iso, InvertibleSheaf.pullbackTrivialIso_def]
  simp

/-- **`pullbackTensorProductIso` along the identity.** Along `𝟙 X`, the comparison
(𝟙 X)^\*(M ⊗ M′) ≅ (𝟙 X)^\*M ⊗ (𝟙 X)^\*M′, followed by the isomorphisms of Tau Ceti's
`TauCeti.AlgebraicGeometry.LineBundle.Root.pullbackId` on both factors, is that isomorphism of the
tensor product of the roots. -/
theorem pullbackTensorProductIso_id_hom_app_left_iso_trans (R : Root L n × Root L' n) :
    ((pullbackTensorProductIso (𝟙 X) L L' n).hom.app R).left.iso ≪≫
        (((Root.pullbackId L n).hom.app R.1).left.iso ⊗ᵢ
          ((Root.pullbackId L' n).hom.app R.2).left.iso) =
      ((Root.pullbackId (L ⊗ L') n).hom.app ((tensorProduct L L' n).obj R)).left.iso := by
  ext1
  simp only [pullbackTensorProductIso_hom_app_left_iso, Root.pullbackId_hom_app_left_iso,
    Iso.app_hom]
  exact (NatTrans.IsMonoidal.δ_comp_tensorHom_app (InvertibleSheaf.pullbackId X).hom _ _).trans
    (Category.comp_id _)

/-- **`pullbackTensorProductIso` along a composite.** For `g : X'' ⟶ X'`, the pullback along `g` of
the comparison for `f`, followed by the comparison for `g` and by the isomorphisms of Tau Ceti's
`TauCeti.AlgebraicGeometry.LineBundle.Root.pullbackComp` on both factors, is that isomorphism of
the tensor product of the roots, followed by the comparison for `g ≫ f`. -/
theorem mapIso_pullbackTensorProductIso_hom_app_left_iso_trans {X'' : Scheme.{u}} (f : X' ⟶ X)
    (g : X'' ⟶ X') (R : Root L n × Root L' n) :
    (InvertibleSheaf.pullback g).mapIso ((pullbackTensorProductIso f L L' n).hom.app R).left.iso ≪≫
        ((pullbackTensorProductIso g _ _ n).hom.app
          ((Root.pullback f L n).obj R.1, (Root.pullback f L' n).obj R.2)).left.iso ≪≫
        (((Root.pullbackComp g f L n).hom.app R.1).left.iso ⊗ᵢ
          ((Root.pullbackComp g f L' n).hom.app R.2).left.iso) =
      ((Root.pullbackComp g f (L ⊗ L') n).hom.app ((tensorProduct L L' n).obj R)).left.iso ≪≫
        ((pullbackTensorProductIso (g ≫ f) L L' n).hom.app R).left.iso := by
  ext1
  simp only [Iso.trans_hom, pullbackTensorProductIso_hom_app_left_iso,
    Root.pullbackComp_hom_app_left_iso]
  have h := NatTrans.IsMonoidal.δ_comp_tensorHom_app (InvertibleSheaf.pullbackComp g f).hom
    R.1.lineBundle R.2.lineBundle
  rw [Functor.OplaxMonoidal.comp_δ, Category.assoc] at h
  exact h

/-! ### The dual of roots and pullback -/

/-- The candidate isomorphism of the dual of the pullback of a root (M, φ) of `L`, carried from
the pullback of the dual root along f^\*(M⁻¹) ≅ (f^\*M)⁻¹ and f^\*(L⁻¹) ≅ (f^\*L)⁻¹, has the
property that defines the dual root (`eq_dualPowerIso`). -/
private lemma tensorIso_trans_tensorDualUnitIso_pullback (f : X' ⟶ X) (R : Root L n) :
    ((((InvertibleSheaf.pullback f).mapTensorPowIso R.lineBundle n).symm ≪≫
        (InvertibleSheaf.pullback f).mapIso R.powerIso) ⊗ᵢ
      ((TauCeti.tensorPowMapIso
          (InvertibleSheaf.pullbackDualIso f R.lineBundle) n).symm ≪≫
        ((InvertibleSheaf.pullback f).mapTensorPowIso (InvertibleSheaf.dual R.lineBundle) n).symm ≪≫
        (InvertibleSheaf.pullback f).mapIso (dualPowerIso R) ≪≫
        InvertibleSheaf.pullbackDualIso f L)) ≪≫
      InvertibleSheaf.tensorDualUnitIso ((InvertibleSheaf.pullback f).obj L) =
    GLCinLean.CategoryTheory.tensorPowTensorIsoUnit
      (InvertibleSheaf.tensorDualUnitIso ((InvertibleSheaf.pullback f).obj R.lineBundle)) n := by
  have hev (M : InvertibleSheaf X) :
      Functor.Monoidal.mapTensorIsoUnit (InvertibleSheaf.pullback f)
          (InvertibleSheaf.tensorDualUnitIso M) =
        whiskerLeftIso _ (InvertibleSheaf.pullbackDualIso f M) ≪≫
          InvertibleSheaf.tensorDualUnitIso ((InvertibleSheaf.pullback f).obj M) := by
    ext1
    simp [← InvertibleSheaf.tensorDualUnitIso_pullback,
      -InvertibleSheaf.pullbackDualIso_hom_hom]
  have hR : (R.powerIso ⊗ᵢ dualPowerIso R) ≪≫ InvertibleSheaf.tensorDualUnitIso L =
      Functor.Monoidal.mapTensorIsoUnit (tensorPowFunctor (InvertibleSheaf X) n)
        (InvertibleSheaf.tensorDualUnitIso R.lineBundle) :=
    Iso.ext (tensorHom_dualPowerIso_hom_comp R)
  let τ := tensorPowFunctorCompIso (InvertibleSheaf.pullback f) n
  have hτ : (τ.app R.lineBundle ⊗ᵢ τ.app (InvertibleSheaf.dual R.lineBundle)) ≪≫
        Functor.Monoidal.mapTensorIsoUnit _ (InvertibleSheaf.tensorDualUnitIso R.lineBundle) =
      Functor.Monoidal.mapTensorIsoUnit _ (InvertibleSheaf.tensorDualUnitIso R.lineBundle) := by
    ext1
    exact NatTrans.tensorHom_app_comp_μ_map_comp_η τ.hom
      (InvertibleSheaf.tensorDualUnitIso R.lineBundle).hom
  rw [Functor.Monoidal.mapTensorIsoUnit_comp, Functor.Monoidal.mapTensorIsoUnit_comp,
    tensorPowFunctorCompIso_app, tensorPowFunctorCompIso_app, ← hR,
    Functor.Monoidal.mapTensorIsoUnit_tensorIso_trans, hev L] at hτ
  have hM' : InvertibleSheaf.tensorDualUnitIso ((InvertibleSheaf.pullback f).obj R.lineBundle) =
      (Iso.refl _ ⊗ᵢ (InvertibleSheaf.pullbackDualIso f R.lineBundle).symm) ≪≫
        Functor.Monoidal.mapTensorIsoUnit (InvertibleSheaf.pullback f)
          (InvertibleSheaf.tensorDualUnitIso R.lineBundle) := by
    rw [hev]
    ext
    simp [← id_tensorHom, tensorHom_comp_tensorHom_assoc,
      -InvertibleSheaf.pullbackDualIso_hom_hom, -InvertibleSheaf.pullbackDualIso_inv_hom]
  change _ = Functor.Monoidal.mapTensorIsoUnit (tensorPowFunctor (InvertibleSheaf X') n) _
  have hτ' := congrArg (fun e ↦ (((InvertibleSheaf.pullback f).mapTensorPowIso R.lineBundle n) ⊗ᵢ
      ((InvertibleSheaf.pullback f).mapTensorPowIso (InvertibleSheaf.dual R.lineBundle) n)).symm ≪≫
        e) hτ
  simp only [Iso.symm_self_id_assoc] at hτ'
  rw [hM', Functor.Monoidal.mapTensorIsoUnit_tensorIso_trans, hτ', Functor.mapIso_refl,
    tensorPowFunctor_mapIso]
  ext1
  simp only [Iso.trans_hom, tensorIso_hom, Iso.symm_hom, tensorIso_inv, Iso.refl_hom,
    whiskerLeftIso_hom, Functor.mapIso_hom, TauCeti.tensorPowMapIso_hom,
    TauCeti.tensorPowMapIso_inv]
  rw [← id_tensorHom, tensorHom_comp_tensorHom_assoc, tensorHom_comp_tensorHom_assoc,
    tensorHom_comp_tensorHom_assoc]
  simp only [Category.id_comp, Category.comp_id, Category.assoc]

/-- **The dual of roots commutes with pullback.** For `f : X' ⟶ X`, the natural isomorphism, for an
n-th root (M, φ) of `L`, from the pullback of the dual root (M⁻¹, ψ), carried to a root of
(f^\*L)⁻¹ along `InvertibleSheaf.pullbackDualIso f L` : f^\*(L⁻¹) ≅ (f^\*L)⁻¹, to the dual
of the pullback of (M, φ); its underlying isomorphism is
`InvertibleSheaf.pullbackDualIso f M` : f^\*(M⁻¹) ≅ (f^\*M)⁻¹. The dual root is defined by
a characterizing property (`eq_dualPowerIso`), and the isomorphism is an arrow of roots because the
pullback carries the evaluation of `M` to the evaluation of f^\*M
(`TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorDualUnitIso_pullback`). -/
def pullbackDualIso (f : X' ⟶ X) (L : InvertibleSheaf X) (n : ℕ) :
    dual L n ⋙ Root.pullback f (InvertibleSheaf.dual L) n ⋙
        (Root.mapIso (InvertibleSheaf.pullbackDualIso f L) n).functor ≅
      Root.pullback f L n ⋙ dual ((InvertibleSheaf.pullback f).obj L) n :=
  Root.natIsoMk (fun R ↦ InvertibleSheaf.pullbackDualIso f R.lineBundle)
    (fun R ↦ by
      have h := eq_dualPowerIso ((Root.pullback f L n).obj R)
        ((TauCeti.tensorPowMapIso
            (InvertibleSheaf.pullbackDualIso f R.lineBundle) n).symm ≪≫
          ((InvertibleSheaf.pullback f).mapTensorPowIso
            (InvertibleSheaf.dual R.lineBundle) n).symm ≪≫
          (InvertibleSheaf.pullback f).mapIso (dualPowerIso R) ≪≫
          InvertibleSheaf.pullbackDualIso f L) (by
        rw [Root.pullback_obj_powerIso]
        exact congrArg Iso.hom (tensorIso_trans_tensorDualUnitIso_pullback f R))
      simp only [Functor.comp_obj, Root.mapIso_powerIso, dual_obj_powerIso,
        Root.pullback_obj_powerIso]
      rw [← h]
      ext1
      simp)
    (fun _ _ g ↦ by
      ext1
      simp only [Functor.comp_map, CostructuredArrow.mapIso_functor_map_left,
        Root.pullback_map_left_iso, dual_map_left_iso]
      exact congrArg Iso.hom
        (GLCinLean.InvertibleSheaf.mapIso_dualCongr_trans_pullbackDualIso f g.left.iso))

/-- The underlying isomorphism of `pullbackDualIso` is f^\*(M⁻¹) ≅ (f^\*M)⁻¹. -/
@[simp]
lemma pullbackDualIso_hom_app_left_iso (f : X' ⟶ X) (R : Root L n) :
    ((pullbackDualIso f L n).hom.app R).left.iso =
      InvertibleSheaf.pullbackDualIso f R.lineBundle :=
  Root.natIsoMk_hom_app_left_iso _ _ _ _

/-! ### The twist of roots and pullback -/

/-- The inverse tensor comparison f^\*(L ⊗ 𝒪) ≅ f^\*L ⊗ f^\*𝒪, followed by f^\*L ⊗ (f^\*𝒪 ≅ 𝒪 ≅ 𝟙)
and the right unitor, is the pullback of L ⊗ 𝒪 ≅ L ⊗ 𝟙 ≅ L. -/
private lemma μIso_symm_trans_whiskerLeftIso_trans_rightUnitor (f : X' ⟶ X)
    (L : InvertibleSheaf X) :
    (Functor.Monoidal.μIso (InvertibleSheaf.pullback f) L (InvertibleSheaf.trivial X)).symm ≪≫
        whiskerLeftIso _ (InvertibleSheaf.pullbackTrivialIso f ≪≫
          InvertibleSheaf.trivialIsoTensorUnit X') ≪≫ ρ_ _ =
      (InvertibleSheaf.pullback f).mapIso
        (whiskerLeftIso L (InvertibleSheaf.trivialIsoTensorUnit X) ≪≫ ρ_ L) := by
  ext1
  simp only [InvertibleSheaf.pullbackTrivialIso_def, Iso.trans_hom, Iso.symm_hom,
    Functor.Monoidal.μIso_inv, whiskerLeftIso_hom, Functor.mapIso_hom, Functor.Monoidal.εIso_inv,
    Functor.map_comp, Category.assoc,
    MonoidalCategory.whiskerLeft_comp, MonoidalCategory.whiskerLeft_inv_hom_assoc]
  rw [← Functor.OplaxMonoidal.right_unitality_hom, δ_natural_right_assoc]

/-- The isomorphism of the twist of the pullbacks of a root (M, φ) of `L` and a root (N, χ) of 𝒪,
preceded by the n-th tensor power of f^\*(M ⊗ N) ≅ f^\*M ⊗ f^\*N, is the isomorphism of the pullback
of the twist. -/
private lemma tensorPowMapIso_trans_twist_powerIso_pullback (f : X' ⟶ X)
    (R : Root L n × Root (InvertibleSheaf.trivial X) n) :
    TauCeti.tensorPowMapIso
        (Functor.Monoidal.μIso (InvertibleSheaf.pullback f) R.1.lineBundle R.2.lineBundle).symm n ≪≫
      ((Functor.Monoidal.μIso (tensorPowFunctor (InvertibleSheaf X') n) _ _).symm ≪≫
        ((((InvertibleSheaf.pullback f).mapTensorPowIso R.1.lineBundle n).symm ≪≫
          (InvertibleSheaf.pullback f).mapIso R.1.powerIso) ⊗ᵢ
          ((((InvertibleSheaf.pullback f).mapTensorPowIso R.2.lineBundle n).symm ≪≫
            (InvertibleSheaf.pullback f).mapIso R.2.powerIso) ≪≫
            InvertibleSheaf.pullbackTrivialIso f))) ≪≫
        (whiskerLeftIso _ (InvertibleSheaf.trivialIsoTensorUnit X') ≪≫ ρ_ _) =
    ((InvertibleSheaf.pullback f).mapTensorPowIso (R.1.lineBundle ⊗ R.2.lineBundle) n).symm ≪≫
      (InvertibleSheaf.pullback f).mapIso
        (((Functor.Monoidal.μIso (tensorPowFunctor (InvertibleSheaf X) n) _ _).symm ≪≫
          (R.1.powerIso ⊗ᵢ R.2.powerIso)) ≪≫
          (whiskerLeftIso L (InvertibleSheaf.trivialIsoTensorUnit X) ≪≫ ρ_ L)) := by
  have hA := Functor.Monoidal.mapIso_μIso_symm_trans_tensorIso _ _ _ _
    (tensorPowFunctorCompIso (InvertibleSheaf.pullback f) n) R.1.powerIso R.2.powerIso
  rw [tensorPowFunctor_mapIso, tensorPowFunctorCompIso_app, tensorPowFunctorCompIso_app,
    tensorPowFunctorCompIso_app] at hA
  calc _ = (TauCeti.tensorPowMapIso
          (Functor.Monoidal.μIso (InvertibleSheaf.pullback f)
            R.1.lineBundle R.2.lineBundle).symm n ≪≫
        (Functor.Monoidal.μIso (tensorPowFunctor (InvertibleSheaf X') n) _ _).symm ≪≫
        ((((InvertibleSheaf.pullback f).mapTensorPowIso R.1.lineBundle n).symm ≪≫
          (InvertibleSheaf.pullback f).mapIso R.1.powerIso) ⊗ᵢ
          (((InvertibleSheaf.pullback f).mapTensorPowIso R.2.lineBundle n).symm ≪≫
            (InvertibleSheaf.pullback f).mapIso R.2.powerIso))) ≪≫
        (whiskerLeftIso _ (InvertibleSheaf.pullbackTrivialIso f ≪≫
          InvertibleSheaf.trivialIsoTensorUnit X') ≪≫ ρ_ _) := by
        ext1
        simp [tensorHom_def]
    _ = _ := by
        rw [hA]
        conv_rhs => rw [Functor.mapIso_trans, ← μIso_symm_trans_whiskerLeftIso_trans_rightUnitor]
        simp only [Iso.trans_assoc]

/-- **The twist of roots commutes with pullback.** For `f : X' ⟶ X`, the natural isomorphism, for
an n-th root (M, φ) of `L` and an n-th root (N, χ) of 𝒪, from the pullback of the twist of (M, φ)
by (N, χ) to the twist of the pullback of (M, φ) by a root of 𝒪: the pullback of (N, χ), carried
to a root of 𝒪 along Tau Ceti's `InvertibleSheaf.pullbackTrivialIso f` : f^\*𝒪 ≅ 𝒪. Its underlying
isomorphism is the inverse tensor comparison f^\*(M ⊗ N) ≅ f^\*M ⊗ f^\*N. -/
def pullbackTwistIso (f : X' ⟶ X) (L : InvertibleSheaf X) (n : ℕ) :
    twist L n ⋙ Root.pullback f L n ≅
      (Root.pullback f L n).prod (Root.pullback f (InvertibleSheaf.trivial X) n ⋙
        (Root.mapIso (InvertibleSheaf.pullbackTrivialIso f) n).functor) ⋙
        twist ((InvertibleSheaf.pullback f).obj L) n :=
  Root.natIsoMk
    (fun R ↦
      (Functor.Monoidal.μIso (InvertibleSheaf.pullback f) R.1.lineBundle R.2.lineBundle).symm)
    (fun R ↦ by
      simp only [Functor.comp_obj, Functor.prod_obj, twist_obj_powerIso, Root.pullback_obj_powerIso,
        Root.mapIso_powerIso]
      exact tensorPowMapIso_trans_twist_powerIso_pullback f R)
    (fun _ _ g ↦ by
      ext1
      simp only [Functor.comp_map, Functor.prod_map, CostructuredArrow.mapIso_functor_map_left,
        Root.pullback_map_left_iso, twist_map_left_iso]
      exact (δ_natural (InvertibleSheaf.pullback f) _ _).symm)

/-- The underlying isomorphism of `pullbackTwistIso` is the inverse tensor comparison
f^\*(M ⊗ N) ≅ f^\*M ⊗ f^\*N of the pullback. -/
@[simp]
lemma pullbackTwistIso_hom_app_left_iso (f : X' ⟶ X)
    (R : Root L n × Root (InvertibleSheaf.trivial X) n) :
    ((pullbackTwistIso f L n).hom.app R).left.iso =
      (Functor.Monoidal.μIso (InvertibleSheaf.pullback f) R.1.lineBundle R.2.lineBundle).symm :=
  Root.natIsoMk_hom_app_left_iso _ _ _ _

/-! ### Examples -/

/-- On underlying sheaves of modules, the isomorphism of `pullbackTensorProductIso` is the inverse
tensor comparison f^\*(M ⊗ M′) ≅ f^\*M ⊗ f^\*M′ of the pullback of sheaves of modules, read along
`InvertibleSheaf.pullback_obj_obj`: it is not an arbitrary isomorphism of invertible sheaves. -/
example (f : X' ⟶ X) (R : Root L n × Root L' n) :
    ((pullbackTensorProductIso f L L' n).hom.app R).left.iso.hom.hom =
      eqToHom (InvertibleSheaf.pullback_obj_obj f _) ≫
        δ (Scheme.Modules.pullback f) R.1.lineBundle.obj R.2.lineBundle.obj ≫
        (eqToHom (InvertibleSheaf.pullback_obj_obj f _).symm ⊗ₘ
          eqToHom (InvertibleSheaf.pullback_obj_obj f _).symm) := by
  simp [InvertibleSheaf.pullback_δ_hom]

end GLCinLean.LineBundle.Root

end
