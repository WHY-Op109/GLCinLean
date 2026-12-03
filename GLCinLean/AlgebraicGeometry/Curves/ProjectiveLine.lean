/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5
-/
module

public import GLCinLean.AlgebraicGeometry.Curves.Theta
public import TauCeti.AlgebraicGeometry.Modules.Differentials.ProjectiveLine
public import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.TwistingSheaf.TensorProduct

/-!
# A theta characteristic of the projective line

Let R be a commutative ring and ℙ¹_R = Proj R[X₀, X₁] the projective line over R
(`TauCeti.AlgebraicGeometry.projectiveLine`), which is smooth of relative dimension one over
Spec R. This file gives a theta characteristic of ℙ¹_R (`GLCinLean.Curves.ThetaCharacteristic`),
built with no choice: the twisting sheaf 𝒪(−1) with the isomorphism φ : 𝒪(−1)^⊗2 ≅ Ω¹ that is the
composite of

1. the right unit isomorphism of 𝒪(−1), whiskered on the left by 𝒪(−1), from
   𝒪(−1)^⊗2 = 𝒪(−1) ⊗ (𝒪(−1) ⊗ 𝒪) to 𝒪(−1) ⊗ 𝒪(−1);
2. multiplication of sections 𝒪(−1) ⊗ 𝒪(−1) ≅ 𝒪(−2)
   (`AlgebraicGeometry.Proj.twistingSheaf.tensorObjIso`, for the homogeneous coordinates X₀, X₁);
3. the inverse of the isomorphism Ω¹ ≅ 𝒪(−2) of Tau Ceti
   (`TauCeti.AlgebraicGeometry.projectiveLine.relativeDifferentialsIsoTwistingSheaf`), which sends
   dt to X₀⁻² on D₊(X₀) and ds to −X₁⁻² on D₊(X₁), for t = X₁/X₀ and s = X₀/X₁.

So ℙ¹_R shows that the groupoid of theta characteristics is not empty in general.

## Main definitions

* `GLCinLean.Curves.projectiveLineTwistingSheaf R n`: the twisting sheaf 𝒪(n) on ℙ¹_R, as an
  invertible sheaf.
* `GLCinLean.Curves.thetaCharacteristicProjectiveLine R`: the theta characteristic (𝒪(−1), φ)
  of ℙ¹_R.

## Main results

* `GLCinLean.Curves.powerIso_hom_app_tensorPowSection_chartGenerator`: on an open V of the chart
  D₊(Xᵢ), φ sends the tensor square of the generator Xᵢ⁻¹ of 𝒪(−1) to dt for i = 0 and to −ds for
  i = 1.
* `GLCinLean.Curves.tensorProductIso_thetaCharacteristicProjectiveLine`: in the form
  M ⊗ M ≅ Ω¹ of `GLCinLean.Statement.Setting`, φ is the identification of the underlying sheaf of
  `TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorProduct` with
  `TauCeti.SheafOfModules.tensorProduct`, then multiplication of sections 𝒪(−1) ⊗ 𝒪(−1) ≅ 𝒪(−2)
  (`AlgebraicGeometry.Proj.twistingSheaf.tensorProductIso`), then the inverse of Ω¹ ≅ 𝒪(−2).
* `GLCinLean.Proj.twistingSheaf.tensorProductObjIso_trans_tensorObjIso`: on any Proj, the two
  multiplication isomorphisms 𝒪(m) ⊗ 𝒪(n) ≅ 𝒪(m + n) of Tau Ceti agree through the comparison of
  the two tensor products.

## References

* [GLC1] D. Gaitsgory and S. Raskin, *Proof of the geometric Langlands conjecture I:
  construction of the functor*, §1.3.2.
-/

@[expose] public section

open CategoryTheory MonoidalCategory
open AlgebraicGeometry
open TauCeti.AlgebraicGeometry (InvertibleSheaf projectiveLine)

universe u

noncomputable section

namespace GLCinLean.Proj.twistingSheaf

/-- Let 𝒜 be a graded ring and f a family of elements of degree one whose standard opens D₊(fᵢ)
cover Proj 𝒜, and let m, n ∈ ℤ with 𝒪(m) and 𝒪(n) invertible (proofs hm, hn). On
𝒪(m) ⊗ 𝒪(n), the comparison `TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorProductObjIso` of
the tensor product of line bundles with the monoidal tensor product, followed by multiplication
of sections `AlgebraicGeometry.Proj.twistingSheaf.tensorObjIso`, is the identification
`TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorProduct_obj` of the underlying sheaf of the
tensor product of line bundles with `TauCeti.SheafOfModules.tensorProduct`, followed by
multiplication of sections `AlgebraicGeometry.Proj.twistingSheaf.tensorProductIso`. -/
lemma tensorProductObjIso_trans_tensorObjIso {A : Type u} {σ : Type*} [CommRing A]
    [SetLike σ A] [AddSubgroupClass σ A] {𝒜 : ℕ → σ} [GradedRing 𝒜] {ι : Type*} (f : ι → A)
    (hf : ∀ i, f i ∈ 𝒜 1) (hcover : ⨆ i, Proj.basicOpen 𝒜 (f i) = ⊤) (m n : ℤ)
    (hm : TauCeti.SheafOfModules.IsInvertible (R := (Proj 𝒜).ringCatSheaf)
      (Proj.twistingSheaf 𝒜 m))
    (hn : TauCeti.SheafOfModules.IsInvertible (R := (Proj 𝒜).ringCatSheaf)
      (Proj.twistingSheaf 𝒜 n)) :
    InvertibleSheaf.tensorProductObjIso ⟨Proj.twistingSheaf 𝒜 m, hm⟩
        ⟨Proj.twistingSheaf 𝒜 n, hn⟩ ≪≫ Proj.twistingSheaf.tensorObjIso f hf hcover m n =
      eqToIso (InvertibleSheaf.tensorProduct_obj _ _) ≪≫
        Proj.twistingSheaf.tensorProductIso f hf hcover m n := by
  -- The two sides live over the definitionally equal categories `(Proj 𝒜).Modules` and
  -- `SheafOfModules (SheafOfModules.ringCatSheaf _)`, so the rewrites use `erw`.
  ext : 1
  erw [Iso.trans_hom, InvertibleSheaf.tensorProductObjIso_hom,
    Proj.twistingSheaf.tensorObjIso_hom]
  erw [Category.assoc, Category.assoc, Iso.inv_hom_id_assoc, Iso.hom_inv_id_assoc]
  rfl

end GLCinLean.Proj.twistingSheaf

namespace GLCinLean.Curves

open TauCeti.AlgebraicGeometry.LineBundle (Root)
open TauCeti.AlgebraicGeometry.projectiveLine (coord coord_mem iSup_basicOpen_coord_eq_top
  affineCoordinate relativeDifferentialsIsoTwistingSheaf
  relativeDifferentialsIsoTwistingSheaf_inv_chartGenerator)

variable (R : Type u) [CommRing R]

local notation "𝒜" => TauCeti.SymmetricAlgebra.homogeneousSubmodule R (Fin 2 → R)

/-- The twisting sheaf 𝒪(n) on the projective line ℙ¹_R over a commutative ring R, for n ∈ ℤ, as
an invertible sheaf: the sheaf `AlgebraicGeometry.Proj.twistingSheaf` of the symmetric algebra
R[X₀, X₁], with its invertibility `TauCeti.SymmetricAlgebra.isInvertible_twistingSheaf`. -/
abbrev projectiveLineTwistingSheaf (n : ℤ) : InvertibleSheaf (projectiveLine R) :=
  ⟨Proj.twistingSheaf 𝒜 n, inferInstance⟩

/-- The theta characteristic (𝒪(−1), φ) of the projective line ℙ¹_R over a commutative ring R
([GLC1] §1.3.2), a square root of the sheaf of relative differentials Ω¹ of ℙ¹_R over Spec R.
The line bundle is the twisting sheaf 𝒪(−1) (`projectiveLineTwistingSheaf R (-1)`). The
isomorphism φ : 𝒪(−1)^⊗2 ≅ Ω¹ of invertible sheaves is the composite of three isomorphisms:

1. the right unit isomorphism of 𝒪(−1), whiskered on the left by 𝒪(−1), from
   𝒪(−1)^⊗2 = 𝒪(−1) ⊗ (𝒪(−1) ⊗ 𝒪) to 𝒪(−1) ⊗ 𝒪(−1);
2. multiplication of sections 𝒪(−1) ⊗ 𝒪(−1) ≅ 𝒪(−2),
   `AlgebraicGeometry.Proj.twistingSheaf.tensorObjIso` for m = n = −1 and the homogeneous
   coordinates X₀, X₁, whose standard opens cover ℙ¹_R;
3. the inverse of the isomorphism Ω¹ ≅ 𝒪(−2),
   `TauCeti.AlgebraicGeometry.projectiveLine.relativeDifferentialsIsoTwistingSheaf`, followed by
   the identification of `AlgebraicGeometry.Scheme.relativeDifferentials R (projectiveLine R)`
   with the underlying sheaf of `TauCeti.AlgebraicGeometry.InvertibleSheaf.relativeDifferentials`.

No choice is made: each isomorphism is a specified one.
`powerIso_hom_app_tensorPowSection_chartGenerator` and
`tensorProductIso_thetaCharacteristicProjectiveLine` describe φ.

[GLC1] §1.3.2 fixes a square root of the canonical bundle of the curve; this is one for the
projective line, over any commutative ring R. -/
def thetaCharacteristicProjectiveLine : ThetaCharacteristic R (projectiveLine R) :=
  Root.mk (projectiveLineTwistingSheaf R (-1))
    (whiskerLeftIso _ (ρ_ _) ≪≫ ObjectProperty.isoMk _
      (Proj.twistingSheaf.tensorObjIso (coord R) (coord_mem R) (iSup_basicOpen_coord_eq_top R)
        (-1) (-1) ≪≫ (relativeDifferentialsIsoTwistingSheaf R).symm ≪≫
        eqToIso (InvertibleSheaf.relativeDifferentials_obj R (projectiveLine R)).symm))

@[simp]
lemma lineBundle_thetaCharacteristicProjectiveLine :
    (thetaCharacteristicProjectiveLine R).lineBundle = projectiveLineTwistingSheaf R (-1) :=
  rfl

/-- The isomorphism φ of `thetaCharacteristicProjectiveLine R`, on underlying sheaves: the right
unit isomorphism of 𝒪(−1) whiskered on the left by 𝒪(−1), then multiplication of sections
𝒪(−1) ⊗ 𝒪(−1) ≅ 𝒪(−2), then the inverse of Ω¹ ≅ 𝒪(−2), then the identification of
`Scheme.relativeDifferentials` with the underlying sheaf of
`InvertibleSheaf.relativeDifferentials`. -/
lemma powerIso_hom_hom_thetaCharacteristicProjectiveLine :
    (thetaCharacteristicProjectiveLine R).powerIso.hom.hom =
      (projectiveLineTwistingSheaf R (-1) ◁ (ρ_ (projectiveLineTwistingSheaf R (-1))).hom).hom ≫
        (Proj.twistingSheaf.tensorObjIso (coord R) (coord_mem R) (iSup_basicOpen_coord_eq_top R)
          (-1) (-1)).hom ≫ (relativeDifferentialsIsoTwistingSheaf R).inv ≫
        eqToHom (InvertibleSheaf.relativeDifferentials_obj R (projectiveLine R)).symm :=
  rfl

/-- In the form M ⊗ M ≅ Ω¹ of `GLCinLean.Statement.Setting`
(`ThetaCharacteristic.tensorProductIso`), the isomorphism φ of
`thetaCharacteristicProjectiveLine R` is the composite of three isomorphisms: the identification
of the underlying sheaf of `InvertibleSheaf.tensorProduct` with
`TauCeti.SheafOfModules.tensorProduct`, then multiplication of sections 𝒪(−1) ⊗ 𝒪(−1) ≅ 𝒪(−2)
(`AlgebraicGeometry.Proj.twistingSheaf.tensorProductIso` for m = n = −1), then the inverse of
Ω¹ ≅ 𝒪(−2). -/
lemma tensorProductIso_thetaCharacteristicProjectiveLine :
    (thetaCharacteristicProjectiveLine R).tensorProductIso =
      eqToIso (InvertibleSheaf.tensorProduct_obj _ _) ≪≫
        Proj.twistingSheaf.tensorProductIso (coord R) (coord_mem R)
          (iSup_basicOpen_coord_eq_top R) (-1) (-1) ≪≫
        (relativeDifferentialsIsoTwistingSheaf R).symm :=
  (ThetaCharacteristic.tensorProductIso_mk_whiskerLeftIso_trans_isoMk
    (projectiveLineTwistingSheaf R (-1))
    (Proj.twistingSheaf.tensorObjIso (coord R) (coord_mem R) (iSup_basicOpen_coord_eq_top R)
      (-1) (-1) ≪≫ (relativeDifferentialsIsoTwistingSheaf R).symm)).trans <|
    (Iso.trans_assoc _ _ _).symm.trans <|
    (congrArg (· ≪≫ (relativeDifferentialsIsoTwistingSheaf R).symm)
      (GLCinLean.Proj.twistingSheaf.tensorProductObjIso_trans_tensorObjIso (coord R) (coord_mem R)
        (iSup_basicOpen_coord_eq_top R) (-1) (-1) inferInstance inferInstance)).trans
    (Iso.trans_assoc _ _ _)

/-- The theta characteristic `thetaCharacteristicProjectiveLine R` is the one given by 𝒪(−1) and
an isomorphism 𝒪(−1) ⊗ 𝒪(−1) ≅ Ω¹ through `ThetaCharacteristic.ofTensorProductIso`: the
composite of the identification of the underlying sheaf of `InvertibleSheaf.tensorProduct` with
`TauCeti.SheafOfModules.tensorProduct`, then multiplication of sections
`AlgebraicGeometry.Proj.twistingSheaf.tensorProductIso` for m = n = −1, then the inverse of
Ω¹ ≅ 𝒪(−2). -/
lemma thetaCharacteristicProjectiveLine_eq_ofTensorProductIso :
    thetaCharacteristicProjectiveLine R =
      ThetaCharacteristic.ofTensorProductIso R (projectiveLineTwistingSheaf R (-1))
        (eqToIso (InvertibleSheaf.tensorProduct_obj _ _) ≪≫
          Proj.twistingSheaf.tensorProductIso (coord R) (coord_mem R)
            (iSup_basicOpen_coord_eq_top R) (-1) (-1) ≪≫
          (relativeDifferentialsIsoTwistingSheaf R).symm) :=
  (ThetaCharacteristic.ofTensorProductIso_tensorProductIso _).symm.trans
    (congrArg (ThetaCharacteristic.ofTensorProductIso R (projectiveLineTwistingSheaf R (-1)))
      (tensorProductIso_thetaCharacteristicProjectiveLine R))

/-- On an open V of the chart D₊(Xᵢ) of the projective line ℙ¹_R, the isomorphism
φ : 𝒪(−1)^⊗2 ≅ Ω¹ of `thetaCharacteristicProjectiveLine R` sends the tensor square
e ⊗ (e ⊗ 1) (`AlgebraicGeometry.Scheme.Modules.tensorPowSection`) of the generator e = Xᵢ⁻¹ of
𝒪(−1) (`AlgebraicGeometry.Proj.twistingSheaf.chartGenerator`) to dt for i = 0 and to −ds for
i = 1, where t = X₁/X₀ and s = X₀/X₁ are the affine coordinates
(`TauCeti.AlgebraicGeometry.projectiveLine.affineCoordinate`), restricted to V. Here φ is followed
by the identification of the underlying sheaf of `InvertibleSheaf.relativeDifferentials` with
`Scheme.relativeDifferentials`, in which the differentials live. -/
lemma powerIso_hom_app_tensorPowSection_chartGenerator (i : Fin 2)
    (V : (projectiveLine R).Opens) (hi : V ≤ Proj.basicOpen 𝒜 (coord R i)) :
    ((thetaCharacteristicProjectiveLine R).powerIso.hom.hom ≫
        eqToHom (InvertibleSheaf.relativeDifferentials_obj R (projectiveLine R))).app V
      (Scheme.Modules.tensorPowSection (L := (projectiveLineTwistingSheaf R (-1)).obj)
        (Proj.twistingSheaf.chartGenerator (-1) (coord R i) (coord_mem R i) V hi) 2) =
      ((if i = 0 then (1 : ℤ) else -1) •
        PresheafOfModulesOfCommRing.map ((projectiveLine R).relativeDifferentials R).val
          (homOfLE hi).op
          (((projectiveLine R).universalDerivation R).d (affineCoordinate R i)) :
        Γ((projectiveLine R).relativeDifferentials R, V)) := by
  let e := Proj.twistingSheaf.chartGenerator (-1) (coord R i) (coord_mem R i) V hi
  have hφ : (thetaCharacteristicProjectiveLine R).powerIso.hom.hom ≫
      eqToHom (InvertibleSheaf.relativeDifferentials_obj R (projectiveLine R)) =
      (projectiveLineTwistingSheaf R (-1) ◁ (ρ_ (projectiveLineTwistingSheaf R (-1))).hom).hom ≫
        (Proj.twistingSheaf.tensorObjIso (coord R) (coord_mem R) (iSup_basicOpen_coord_eq_top R)
          (-1) (-1)).hom ≫ (relativeDifferentialsIsoTwistingSheaf R).inv := by
    change ((projectiveLineTwistingSheaf R (-1) ◁
        (ρ_ (projectiveLineTwistingSheaf R (-1))).hom).hom ≫
      (Proj.twistingSheaf.tensorObjIso (coord R) (coord_mem R) (iSup_basicOpen_coord_eq_top R)
          (-1) (-1)).hom ≫ (relativeDifferentialsIsoTwistingSheaf R).inv ≫
        eqToHom (InvertibleSheaf.relativeDifferentials_obj R (projectiveLine R)).symm) ≫
      eqToHom (InvertibleSheaf.relativeDifferentials_obj R (projectiveLine R)) = _
    rw [Category.assoc, Category.assoc, Category.assoc, eqToHom_trans, eqToHom_refl,
      Category.comp_id]
  -- The unit isomorphism sends e ⊗ (e ⊗ 1) to e ⊗ e.
  have h₁ : (projectiveLineTwistingSheaf R (-1) ◁
      (ρ_ (projectiveLineTwistingSheaf R (-1))).hom).hom.app V
      (Scheme.Modules.tensorPowSection (L := (projectiveLineTwistingSheaf R (-1)).obj) e 2) =
      Scheme.Modules.tmulRight (Proj.twistingSheaf 𝒜 (-1)) e e := by
    rw [Scheme.Modules.tensorPowSection_succ, Scheme.Modules.tensorPowSection_succ,
      Scheme.Modules.tensorPowSection_zero]
    erw [Scheme.Modules.whiskerLeft_app_tmulRight, Scheme.Modules.rightUnitor_hom_app_tmulRight,
      one_smul]
  -- Multiplication sends e ⊗ e to the generator X_i⁻² of 𝒪(−2).
  have h₂ := Proj.twistingSheaf.tensorObjIso_hom_app_tmulRight (coord R) (coord_mem R)
    (iSup_basicOpen_coord_eq_top R) (-1) (-1) V e e
  rw [Proj.twistingSheaf.mul_chartGenerator] at h₂
  rw [hφ]
  change (relativeDifferentialsIsoTwistingSheaf R).inv.app V
    ((Proj.twistingSheaf.tensorObjIso (coord R) (coord_mem R) (iSup_basicOpen_coord_eq_top R)
      (-1) (-1)).hom.app V ((projectiveLineTwistingSheaf R (-1) ◁
        (ρ_ (projectiveLineTwistingSheaf R (-1))).hom).hom.app V
        (Scheme.Modules.tensorPowSection (L := (projectiveLineTwistingSheaf R (-1)).obj) e 2))) = _
  rw [h₁, h₂]
  exact relativeDifferentialsIsoTwistingSheaf_inv_chartGenerator R i V hi

end GLCinLean.Curves
