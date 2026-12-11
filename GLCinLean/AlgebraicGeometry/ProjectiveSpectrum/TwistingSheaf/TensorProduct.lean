/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5
-/
module

public import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.TwistingSheaf.TensorProduct

/-!
# The two multiplications of twisting sheaves

Let 𝒜 be a graded ring and f a family of elements of degree one whose standard opens D₊(fᵢ)
cover Proj 𝒜. Tau Ceti gives two isomorphisms 𝒪(m) ⊗ 𝒪(n) ≅ 𝒪(m + n) of module sheaves on
Proj 𝒜 by multiplication of sections: `AlgebraicGeometry.Proj.twistingSheaf.tensorObjIso`, from
the tensor product of the monoidal category of module sheaves, and
`AlgebraicGeometry.Proj.twistingSheaf.tensorProductIso`, from the sheafified tensor product
`TauCeti.SheafOfModules.tensorProduct`, which is the underlying sheaf of the tensor product
`TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorProduct` of line bundles. This file shows that
the two agree through the comparison of the two tensor products.

## Main statements

* `GLCinLean.Proj.twistingSheaf.tensorProductObjIso_trans_tensorObjIso`: when 𝒪(m) and 𝒪(n) are
  invertible, the comparison `TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorProductObjIso`
  followed by `tensorObjIso` is the identification
  `TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorProduct_obj` followed by `tensorProductIso`.
-/

@[expose] public section

open CategoryTheory
open AlgebraicGeometry
open TauCeti.AlgebraicGeometry (InvertibleSheaf)

universe u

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
