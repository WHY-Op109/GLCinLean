/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5
-/
module

public import GLCinLean.AlgebraicGeometry.LineBundle.RootTwo
public import TauCeti.AlgebraicGeometry.Modules.Differentials.Rank

/-!
# Theta characteristics of a smooth curve

Let $R$ be a commutative ring and $X$ a scheme smooth of relative dimension one over
$\operatorname{Spec} R$. Its sheaf of relative differentials $\Omega^1_{X/R}$ is an invertible
sheaf. A theta characteristic of $X$ is a square root of $\Omega^1_{X/R}$: an invertible sheaf
$M$ with an isomorphism $\varphi : M^{\otimes 2} \cong \Omega^1_{X/R}$, kept as data
([GLC1] §1.3.2 and [GLC2] §1.1.1, where it is written $\omega_X^{\otimes 1/2}$). The theta
characteristics of $X$ form a groupoid, the groupoid of square roots
`TauCeti.AlgebraicGeometry.LineBundle.Root` of $\Omega^1_{X/R}$.

In a root, $M^{\otimes 2}$ is the tensor power `TauCeti.tensorPow M 2`, that is
$M \otimes (M \otimes \mathcal{O}_X)$ in the monoidal category of invertible sheaves. The
statement (`GLCinLean.Statement.Setting`) asks instead for an isomorphism
$M \otimes M \cong \Omega^1_{X/k}$ of $\mathcal{O}_X$-modules, where $M \otimes M$ is the
underlying sheaf of `TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorProduct M M`. This file
gives the conversion between theta characteristics and pairs of the form of the statement, as
the case $L = \Omega^1_{X/R}$ of the conversion for square roots of any invertible sheaf $L$
(`GLCinLean.LineBundle.Root.squareEquivSigma`).

## Main definitions

* `GLCinLean.Curves.ThetaCharacteristic R X`: the groupoid of theta characteristics of $X$.
* `GLCinLean.Curves.ThetaCharacteristic.tensorProductIso`,
  `GLCinLean.Curves.ThetaCharacteristic.ofTensorProductIso` and
  `GLCinLean.Curves.ThetaCharacteristic.equivSigma`: the conversion between theta
  characteristics and pairs $(M, \psi)$ with $\psi : M \otimes M \cong \Omega^1_{X/R}$.

## References

* [GLC1] D. Gaitsgory and S. Raskin, *Proof of the geometric Langlands conjecture I:
  construction of the functor*, §1.3.2.
* [GLC2] D. Arinkin et al., *Proof of the geometric Langlands conjecture II: Kac-Moody
  localization and the FLE*, §1.1.1.
-/

@[expose] public section

open CategoryTheory MonoidalCategory
open AlgebraicGeometry
open TauCeti.AlgebraicGeometry (InvertibleSheaf)

universe u

noncomputable section

namespace GLCinLean.Curves

open TauCeti.AlgebraicGeometry.LineBundle (Root)
open GLCinLean.LineBundle.Root (squareIso ofSquareIso)

variable (R : Type u) [CommRing R] (X : Scheme.{u}) [X.Over (Spec (.of R))]
  [SmoothOfRelativeDimension 1 (X ↘ Spec (.of R))]

/-- The groupoid of theta characteristics of a scheme $X$ smooth of relative dimension one over
$\operatorname{Spec} R$, for a commutative ring $R$ ([GLC1] §1.3.2, [GLC2] §1.1.1). An object
is a square root of the relative canonical bundle $\Omega^1_{X/R}$: an invertible sheaf $M$ on
$X$ with an isomorphism $\varphi : M^{\otimes 2} \cong \Omega^1_{X/R}$ of invertible sheaves, kept
as data. Here $M^{\otimes 2}$ is `TauCeti.tensorPow M 2` $= M \otimes (M \otimes \mathcal{O}_X)$
and $\Omega^1_{X/R}$ is `TauCeti.AlgebraicGeometry.InvertibleSheaf.relativeDifferentials R X`,
whose underlying sheaf is `AlgebraicGeometry.Scheme.relativeDifferentials R X`. An arrow
$(M, \varphi) \to (M', \varphi')$ is an isomorphism $e : M \cong M'$ with
$\varphi' \circ e^{\otimes 2} = \varphi$. This is the groupoid of roots
`TauCeti.AlgebraicGeometry.LineBundle.Root` with exponent $2$.

[GLC1] §1.3.2 and [GLC2] §1.1.1 fix one square root of the canonical line bundle of the curve
$X$: in [GLC1] §0.1.1 a smooth and complete curve over a field $k$ of characteristic $0$, and in
[GLC2] §0.4.1 a smooth projective curve over an algebraically closed field of characteristic $0$.
This groupoid has all square roots as objects; a theta characteristic need not exist, and its
existence is not part of the definition.

Reformulation: the square $M^{\otimes 2}$ is $M \otimes (M \otimes \mathcal{O}_X)$, the tensor
power of Tau Ceti's groupoid of roots, and not $M \otimes M$, so that the definition is the
groupoid of roots itself. `tensorProductIso` and `ofTensorProductIso` convert between the two
forms, and `equivSigma` is a bijection.

Generalization: the base is $\operatorname{Spec} R$ for any commutative ring $R$, and $X$ need be
neither proper nor connected, because the definition uses only that $\Omega^1_{X/R}$ is an
invertible sheaf. The projective line over any commutative ring is an example. The base is
affine, and not an arbitrary scheme $S$, because the sheaf of relative differentials
`AlgebraicGeometry.Scheme.relativeDifferentials` is defined only over an affine base. -/
abbrev ThetaCharacteristic : Type (u + 1) :=
  Root (InvertibleSheaf.relativeDifferentials R X) 2

namespace ThetaCharacteristic

variable {R X}

/-- The isomorphism $M \otimes M \cong \Omega^1_{X/R}$ of $\mathcal{O}_X$-modules of a theta
characteristic $(M, \varphi)$, in the form of `GLCinLean.Statement.Setting`: here $M \otimes M$
is the underlying sheaf of `TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorProduct M M`. It is
`GLCinLean.LineBundle.Root.squareIso`, followed by the identification of the underlying sheaf of
`InvertibleSheaf.relativeDifferentials R X` with `X.relativeDifferentials R`. -/
def tensorProductIso (θ : ThetaCharacteristic R X) :
    (InvertibleSheaf.tensorProduct θ.lineBundle θ.lineBundle).obj ≅
      X.relativeDifferentials R :=
  squareIso θ ≪≫ eqToIso (InvertibleSheaf.relativeDifferentials_obj R X)

/-- The forward map of `tensorProductIso`: the forward map of `tensorProductIsoTensor M M`, then
the inverse of the right unit isomorphism of $M$ whiskered on the left by $M$, then $\varphi$,
then the identification `eqToHom` of the underlying sheaf of
`InvertibleSheaf.relativeDifferentials R X` with `X.relativeDifferentials R`. -/
lemma tensorProductIso_hom (θ : ThetaCharacteristic R X) :
    θ.tensorProductIso.hom =
      (InvertibleSheaf.tensorProductIsoTensor θ.lineBundle θ.lineBundle).hom.hom ≫
        (θ.lineBundle ◁ (ρ_ θ.lineBundle).inv).hom ≫ θ.powerIso.hom.hom ≫
          eqToHom (InvertibleSheaf.relativeDifferentials_obj R X) :=
  rfl

/-- For an isomorphism χ : M ⊗ M ≅ Ω¹_{X/R} of 𝒪_X-modules on the monoidal tensor product of
the underlying sheaves, the theta characteristic (M, φ) whose φ is the right unit isomorphism of
M, whiskered on the left by M, followed by χ and the identification of
`X.relativeDifferentials R` with the underlying sheaf of
`InvertibleSheaf.relativeDifferentials R X`, has `tensorProductIso` equal to
`TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorProductObjIso M M` followed by χ. -/
lemma tensorProductIso_mk_whiskerLeftIso_trans_isoMk (M : InvertibleSheaf X)
    (χ : M.obj ⊗ M.obj ≅ X.relativeDifferentials R) :
    tensorProductIso (R := R) (X := X)
        (Root.mk M (whiskerLeftIso M (ρ_ M) ≪≫ ObjectProperty.isoMk _
          (χ ≪≫ eqToIso (InvertibleSheaf.relativeDifferentials_obj R X).symm))) =
      InvertibleSheaf.tensorProductObjIso M M ≪≫ χ := by
  rw [tensorProductIso, GLCinLean.LineBundle.Root.squareIso_mk_whiskerLeftIso_trans_isoMk]
  ext : 1
  simp

variable (R) in
/-- The theta characteristic $(M, \varphi)$ given by an invertible sheaf $M$ on $X$ and an
isomorphism $\psi : M \otimes M \cong \Omega^1_{X/R}$ of $\mathcal{O}_X$-modules in the form of
`GLCinLean.Statement.Setting`, where $M \otimes M$ is the underlying sheaf of
`TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorProduct M M`. It is
`GLCinLean.LineBundle.Root.ofSquareIso` applied to the composite of $\psi$ with the
identification of `X.relativeDifferentials R` with the underlying sheaf of
`InvertibleSheaf.relativeDifferentials R X`. -/
def ofTensorProductIso (M : InvertibleSheaf X)
    (ψ : (InvertibleSheaf.tensorProduct M M).obj ≅ X.relativeDifferentials R) :
    ThetaCharacteristic R X :=
  ofSquareIso M (ψ ≪≫ eqToIso (InvertibleSheaf.relativeDifferentials_obj R X).symm)

@[simp]
lemma lineBundle_ofTensorProductIso (M : InvertibleSheaf X)
    (ψ : (InvertibleSheaf.tensorProduct M M).obj ≅ X.relativeDifferentials R) :
    (ofTensorProductIso R M ψ).lineBundle = M :=
  rfl

/-- The isomorphism $\varphi$ of `ofTensorProductIso R M ψ` is $\psi \circ e$, for the
isomorphism $e$ = `GLCinLean.InvertibleSheaf.tensorPowTwoIsoTensorProduct M`, followed by the
identification of `X.relativeDifferentials R` with the underlying sheaf of
`InvertibleSheaf.relativeDifferentials R X`. -/
lemma powerIso_ofTensorProductIso (M : InvertibleSheaf X)
    (ψ : (InvertibleSheaf.tensorProduct M M).obj ≅ X.relativeDifferentials R) :
    (ofTensorProductIso R M ψ).powerIso =
      GLCinLean.InvertibleSheaf.tensorPowTwoIsoTensorProduct M ≪≫
        ObjectProperty.isoMk _
          (ψ ≪≫ eqToIso (InvertibleSheaf.relativeDifferentials_obj R X).symm) :=
  rfl

@[simp]
lemma tensorProductIso_ofTensorProductIso (M : InvertibleSheaf X)
    (ψ : (InvertibleSheaf.tensorProduct M M).obj ≅ X.relativeDifferentials R) :
    (ofTensorProductIso R M ψ).tensorProductIso = ψ := by
  simp [tensorProductIso, ofTensorProductIso]

@[simp]
lemma ofTensorProductIso_tensorProductIso (θ : ThetaCharacteristic R X) :
    ofTensorProductIso R θ.lineBundle θ.tensorProductIso = θ := by
  simp [tensorProductIso, ofTensorProductIso]

variable (R X) in
/-- The theta characteristics of $X$ are in bijection with the pairs $(M, \psi)$ of an invertible
sheaf $M$ on $X$ and an isomorphism $\psi : M \otimes M \cong \Omega^1_{X/R}$ of
$\mathcal{O}_X$-modules, the form of `GLCinLean.Statement.Setting`. It sends $(M, \varphi)$ to
$(M, \psi)$ for $\psi$ = `tensorProductIso`. -/
def equivSigma : ThetaCharacteristic R X ≃
    Σ M : InvertibleSheaf X, (InvertibleSheaf.tensorProduct M M).obj ≅ X.relativeDifferentials R
    where
  toFun θ := ⟨θ.lineBundle, θ.tensorProductIso⟩
  invFun p := ofTensorProductIso R p.1 p.2
  left_inv θ := ofTensorProductIso_tensorProductIso θ
  right_inv p := by simp

/-- A theta characteristic of $X$ exists if and only if the class of $\Omega^1_{X/R}$ in the
Picard group of $X$ is a square. -/
example : Nonempty (ThetaCharacteristic R X) ↔
    ∃ a : TauCeti.AlgebraicGeometry.LineBundleClass X,
      a ^ 2 = .mk (InvertibleSheaf.relativeDifferentials R X) :=
  Root.nonempty_iff _ _

end ThetaCharacteristic

end GLCinLean.Curves
