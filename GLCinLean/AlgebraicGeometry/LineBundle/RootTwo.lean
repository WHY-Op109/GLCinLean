/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5
-/
module

public import Mathlib.CategoryTheory.HomCongr
public import TauCeti.AlgebraicGeometry.LineBundle.Monoidal
public import TauCeti.AlgebraicGeometry.LineBundle.Root.Basic

/-!
# Square roots of a line bundle as isomorphisms `M ⊗ M ≅ L`

Let $L$ be an invertible sheaf on a scheme $X$. A square root of $L$ in the groupoid of roots
`TauCeti.AlgebraicGeometry.LineBundle.Root L 2` is an invertible sheaf $M$ with an isomorphism
$\varphi : M^{\otimes 2} \cong L$ of invertible sheaves, where $M^{\otimes 2}$ is the tensor
power `TauCeti.tensorPow M 2` $= M \otimes (M \otimes \mathcal{O}_X)$ of the monoidal category of
invertible sheaves. This file identifies such an isomorphism with an isomorphism
$\psi : M \otimes M \cong L$ of $\mathcal{O}_X$-modules, where $M \otimes M$ is the underlying
sheaf of `TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorProduct M M`, and so identifies the
square roots of $L$ with the pairs $(M, \psi)$.

## Main definitions

* `GLCinLean.InvertibleSheaf.tensorPowTwoIsoTensorProduct M`: the isomorphism
  $M^{\otimes 2} \cong M \otimes M$ of invertible sheaves.
* `GLCinLean.InvertibleSheaf.tensorPowTwoIsoEquiv M L`: the bijection between isomorphisms
  $M^{\otimes 2} \cong L$ of invertible sheaves and isomorphisms $M \otimes M \cong L$ of
  $\mathcal{O}_X$-modules.
* `GLCinLean.LineBundle.Root.squareIso`, `GLCinLean.LineBundle.Root.ofSquareIso` and
  `GLCinLean.LineBundle.Root.squareEquivSigma`: the conversion between square roots of $L$ and
  pairs $(M, \psi)$ with $\psi : M \otimes M \cong L$.
-/

@[expose] public section

open CategoryTheory MonoidalCategory
open AlgebraicGeometry
open TauCeti.AlgebraicGeometry (InvertibleSheaf)

universe u

noncomputable section

namespace GLCinLean.InvertibleSheaf

variable {X : Scheme.{u}}

/-- For an invertible sheaf $M$ on a scheme $X$, the isomorphism
$M^{\otimes 2} \cong M \otimes M$ of invertible sheaves from the tensor square
`TauCeti.tensorPow M 2` $= M \otimes (M \otimes \mathcal{O}_X)$ of the monoidal category of
invertible sheaves to the tensor product `TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorProduct`.
It is the right unit isomorphism of $M$, whiskered on the left by $M$, followed by the inverse of
`TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorProductIsoTensor M M`. -/
def tensorPowTwoIsoTensorProduct (M : InvertibleSheaf X) :
    TauCeti.tensorPow M 2 ≅ InvertibleSheaf.tensorProduct M M :=
  whiskerLeftIso M (ρ_ M) ≪≫ (InvertibleSheaf.tensorProductIsoTensor M M).symm

/-- The forward map of `tensorPowTwoIsoTensorProduct M`. -/
lemma tensorPowTwoIsoTensorProduct_hom (M : InvertibleSheaf X) :
    (tensorPowTwoIsoTensorProduct M).hom =
      M ◁ (ρ_ M).hom ≫ (InvertibleSheaf.tensorProductIsoTensor M M).inv :=
  rfl

/-- The inverse map of `tensorPowTwoIsoTensorProduct M`. -/
lemma tensorPowTwoIsoTensorProduct_inv (M : InvertibleSheaf X) :
    (tensorPowTwoIsoTensorProduct M).inv =
      (InvertibleSheaf.tensorProductIsoTensor M M).hom ≫ M ◁ (ρ_ M).inv :=
  rfl

/-- For invertible sheaves $M$ and $L$ on a scheme $X$, the bijection between isomorphisms
$M^{\otimes 2} \cong L$ of invertible sheaves, where $M^{\otimes 2}$ is `TauCeti.tensorPow M 2`,
and isomorphisms $M \otimes M \cong L$ of $\mathcal{O}_X$-modules, where $M \otimes M$ is the
underlying sheaf of `TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorProduct M M`. It sends
$\varphi$ to $\varphi \circ e^{-1}$ on underlying sheaves, for the isomorphism
$e$ = `tensorPowTwoIsoTensorProduct M`. -/
def tensorPowTwoIsoEquiv (M L : InvertibleSheaf X) :
    (TauCeti.tensorPow M 2 ≅ L) ≃ ((InvertibleSheaf.tensorProduct M M).obj ≅ L.obj) :=
  (Iso.isoCongrLeft (tensorPowTwoIsoTensorProduct M)).trans
    (ObjectProperty.fullyFaithfulι _).isoEquiv

/-- The forward map of the image of $\varphi$ under `tensorPowTwoIsoEquiv M L`. -/
lemma tensorPowTwoIsoEquiv_apply_hom (M L : InvertibleSheaf X)
    (φ : TauCeti.tensorPow M 2 ≅ L) :
    (tensorPowTwoIsoEquiv M L φ).hom = (tensorPowTwoIsoTensorProduct M).inv.hom ≫ φ.hom.hom :=
  rfl

/-- The inverse map of the image of $\varphi$ under `tensorPowTwoIsoEquiv M L`. -/
lemma tensorPowTwoIsoEquiv_apply_inv (M L : InvertibleSheaf X)
    (φ : TauCeti.tensorPow M 2 ≅ L) :
    (tensorPowTwoIsoEquiv M L φ).inv = φ.inv.hom ≫ (tensorPowTwoIsoTensorProduct M).hom.hom :=
  rfl

/-- The inverse of `tensorPowTwoIsoEquiv M L` sends $\psi$ to $\psi \circ e$, for the
isomorphism $e$ = `tensorPowTwoIsoTensorProduct M`. -/
lemma tensorPowTwoIsoEquiv_symm_apply (M L : InvertibleSheaf X)
    (ψ : (InvertibleSheaf.tensorProduct M M).obj ≅ L.obj) :
    (tensorPowTwoIsoEquiv M L).symm ψ =
      tensorPowTwoIsoTensorProduct M ≪≫ ObjectProperty.isoMk _ ψ :=
  rfl

end GLCinLean.InvertibleSheaf

namespace GLCinLean.LineBundle.Root

open TauCeti.AlgebraicGeometry.LineBundle (Root)
open GLCinLean.InvertibleSheaf (tensorPowTwoIsoEquiv tensorPowTwoIsoTensorProduct)

variable {X : Scheme.{u}} {L : InvertibleSheaf X}

/-- The isomorphism $\psi : M \otimes M \cong L$ of $\mathcal{O}_X$-modules of a square root
$(M, \varphi)$ of an invertible sheaf $L$, where $M \otimes M$ is the underlying sheaf of
`TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorProduct M M`. It is the image of $\varphi$ under
`GLCinLean.InvertibleSheaf.tensorPowTwoIsoEquiv`. -/
def squareIso (S : Root L 2) :
    (InvertibleSheaf.tensorProduct S.lineBundle S.lineBundle).obj ≅ L.obj :=
  tensorPowTwoIsoEquiv _ _ S.powerIso

/-- The forward map of `squareIso`: the forward map of `tensorProductIsoTensor M M`, then the
inverse of the right unit isomorphism of $M$ whiskered on the left by $M$, then $\varphi$. -/
lemma squareIso_hom (S : Root L 2) :
    (squareIso S).hom =
      (InvertibleSheaf.tensorProductIsoTensor S.lineBundle S.lineBundle).hom.hom ≫
        (S.lineBundle ◁ (ρ_ S.lineBundle).inv).hom ≫ S.powerIso.hom.hom :=
  rfl

/-- For an isomorphism χ : M ⊗ M ≅ L of 𝒪_X-modules on the monoidal tensor product of the
underlying sheaves, the square root (M, φ) whose φ is the right unit isomorphism of M, whiskered
on the left by M, followed by χ has `squareIso` equal to
`TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorProductObjIso M M` followed by χ. -/
lemma squareIso_mk_whiskerLeftIso_trans_isoMk (M : InvertibleSheaf X)
    (χ : M.obj ⊗ M.obj ≅ L.obj) :
    squareIso (Root.mk M (whiskerLeftIso M (ρ_ M) ≪≫ ObjectProperty.isoMk _ χ)) =
      InvertibleSheaf.tensorProductObjIso M M ≪≫ χ := by
  ext : 1
  rw [squareIso_hom]
  simp

/-- The square root $(M, \varphi)$ of an invertible sheaf $L$ given by an invertible sheaf $M$
and an isomorphism $\psi : M \otimes M \cong L$ of $\mathcal{O}_X$-modules, where $M \otimes M$
is the underlying sheaf of `TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorProduct M M`. Its
isomorphism $\varphi$ is the preimage of $\psi$ under
`GLCinLean.InvertibleSheaf.tensorPowTwoIsoEquiv`. -/
def ofSquareIso (M : InvertibleSheaf X)
    (ψ : (InvertibleSheaf.tensorProduct M M).obj ≅ L.obj) : Root L 2 :=
  Root.mk M ((tensorPowTwoIsoEquiv M L).symm ψ)

@[simp]
lemma lineBundle_ofSquareIso (M : InvertibleSheaf X)
    (ψ : (InvertibleSheaf.tensorProduct M M).obj ≅ L.obj) :
    (ofSquareIso M ψ).lineBundle = M :=
  rfl

/-- The isomorphism $\varphi$ of `ofSquareIso M ψ` is $\psi \circ e$, for the isomorphism
$e$ = `GLCinLean.InvertibleSheaf.tensorPowTwoIsoTensorProduct M`. -/
lemma powerIso_ofSquareIso (M : InvertibleSheaf X)
    (ψ : (InvertibleSheaf.tensorProduct M M).obj ≅ L.obj) :
    (ofSquareIso M ψ).powerIso = tensorPowTwoIsoTensorProduct M ≪≫ ObjectProperty.isoMk _ ψ :=
  rfl

@[simp]
lemma squareIso_ofSquareIso (M : InvertibleSheaf X)
    (ψ : (InvertibleSheaf.tensorProduct M M).obj ≅ L.obj) :
    squareIso (ofSquareIso M ψ) = ψ :=
  (tensorPowTwoIsoEquiv M L).apply_symm_apply ψ

@[simp]
lemma ofSquareIso_squareIso (S : Root L 2) : ofSquareIso S.lineBundle (squareIso S) = S := by
  change Root.mk S.lineBundle
    ((tensorPowTwoIsoEquiv S.lineBundle L).symm (tensorPowTwoIsoEquiv _ _ S.powerIso)) = S
  rw [Equiv.symm_apply_apply]
  rfl

variable (L) in
/-- The square roots of an invertible sheaf $L$ are in bijection with the pairs $(M, \psi)$ of an
invertible sheaf $M$ and an isomorphism $\psi : M \otimes M \cong L$ of $\mathcal{O}_X$-modules,
where $M \otimes M$ is the underlying sheaf of
`TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorProduct M M`. It sends $(M, \varphi)$ to
$(M, \psi)$ for $\psi$ = `squareIso`. -/
def squareEquivSigma :
    Root L 2 ≃ Σ M : InvertibleSheaf X, (InvertibleSheaf.tensorProduct M M).obj ≅ L.obj where
  toFun S := ⟨S.lineBundle, squareIso S⟩
  invFun p := ofSquareIso p.1 p.2
  left_inv S := ofSquareIso_squareIso S
  right_inv p := by simp

end GLCinLean.LineBundle.Root
