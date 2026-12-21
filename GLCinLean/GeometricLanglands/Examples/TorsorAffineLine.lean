/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, GPT-6.2-sol
-/
module

public import Mathlib.AlgebraicGeometry.Sites.Fpqc
public import Mathlib.Basic.Complex.Basic
public import TauCeti.AlgebraicGeometry.AffineSpace.Ring
public import TauCeti.AlgebraicGeometry.GroupScheme.MultiplicativeGroup
public import TauCeti.CategoryTheory.Sites.NonabelianCohomology.GrpObj

/-!
# The affine line with its scaling action is not a torsor

The extension of structure group of bundles in [GLC1] §1.3.1 uses the notion of a torsor.
For the fppf topology, the affine line over ℂ with the scaling action of 𝔾ₘ has a section
but is not a torsor. The pair of ℂ-points (1, 0) is not in the image of the morphism
(t, x) ↦ (tx, x).

## References

* [GLC1] D. Gaitsgory and S. Raskin, *Proof of the geometric Langlands conjecture I:
  construction of the functor*, `arXiv:2405.03599v3`.
-/

public section

open AlgebraicGeometry CategoryTheory Opposite TauCeti.GroupScheme
  MonoidalCategory CartesianMonoidalCategory
open scoped MonObj

namespace GLCinLean.Examples

universe u

noncomputable section

variable {n : Type u} {S : Scheme.{u}}

/-- The points of 𝔾ₘ over a test scheme act on tuples of global functions by scaling every
coordinate by the unit corresponding to the point. -/
local instance pointsScalingAction (T : Over S) :
    MulAction (T ⟶ (Gm S).X) ((AffineSpace.functionsPresheaf n S ⋙
      forget CommRingCat).obj (op T)) :=
  MulAction.compHom (n → Γ(T.left, ⊤)) (Gm.pointsMulEquiv T).toMonoidHom

private lemma functionsPresheaf_map_smul {T T' : Over S} (f : T' ⟶ T)
    (g : T ⟶ (Gm S).X)
    (x : (AffineSpace.functionsPresheaf n S ⋙ forget CommRingCat).obj (op T)) :
    (AffineSpace.functionsPresheaf n S ⋙ forget CommRingCat).map f.op (g • x) =
      (f ≫ g) • (AffineSpace.functionsPresheaf n S ⋙ forget CommRingCat).map f.op x := by
  funext i
  change f.left.appTop ((Gm.pointsMulEquiv T g : Γ(T.left, ⊤)) * x i) =
    (Gm.pointsMulEquiv T' (f ≫ g) : Γ(T'.left, ⊤)) * f.left.appTop (x i)
  rw [Gm.pointsMulEquiv_naturality, map_mul]
  rfl

/-- The scaling action of 𝔾ₘ on affine space over a scheme S. On points with values in any
scheme T over S, it acts on the coordinates by multiplication by a unit of Γ(T, 𝒪_T). -/
@[instance_reducible]
def gmScalingAction (n : Type u) (S : Scheme.{u}) :
    ModObj (Gm S).X (𝔸(n; S).asOver S) :=
  TauCeti.ModObj.ofRepresentableBy (Gm S).X
    (F := AffineSpace.functionsPresheaf n S ⋙ forget CommRingCat)
    (fun _ _ f g x ↦ functionsPresheaf_map_smul f g x) AffineSpace.representableByAsOver

/-- In the scaling action of 𝔾ₘ on affine space, each coordinate of the image of a point is the
product of that coordinate with the unit corresponding to the acting point. Coordinates are
read via the representation `AffineSpace.representableByAsOver`. -/
theorem gmScalingAction_homEquiv {T : Over S} (g : T ⟶ (Gm S).X)
    (x : T ⟶ 𝔸(n; S).asOver S) (i : n) :
    letI := gmScalingAction n S
    let e := (AffineSpace.representableByAsOver (n := n) (S := S)).homEquiv (X := T)
    e (g • x) i = (Gm.pointsMulEquiv T g : Γ(T.left, ⊤)) * e x i := by
  let _ := gmScalingAction n S
  exact congrFun (TauCeti.ModObj.homEquiv_smul_ofRepresentableBy
    (F := AffineSpace.functionsPresheaf n S ⋙ forget CommRingCat)
    (fun _ _ f g x ↦ functionsPresheaf_map_smul f g x) AffineSpace.representableByAsOver g x) i

/-- The zero section of affine space over a scheme S provides sections over every scheme over S.
Hence the schemes with a point of affine space cover the site for every topology on schemes
over S. -/
theorem coversTop_affineSpace (n : Type u) (S : Scheme.{u})
    (J : GrothendieckTopology (Over S)) :
    J.CoversTop (fun T : {T : Over S // Nonempty (T ⟶ 𝔸(n; S).asOver S)} ↦ T.val) := by
  intro Z
  exact J.superset_covering
    (fun T _ _ ↦ ⟨⟨T, ⟨(AffineSpace.homAsOverEquiv T).symm 0⟩⟩, ⟨𝟙 T⟩⟩)
    (J.top_mem Z)

/-- Over a test scheme T whose global section ring is nontrivial, if affine space has a
coordinate, the pair consisting of the all-ones point and the all-zeros point is not in
the image of (t, x) ↦ (tx, x) on T-points. -/
theorem not_exists_leftSMul_eq_one_zero (T : Over S) [Nontrivial Γ(T.left, ⊤)] (i : n) :
    letI := gmScalingAction n S
    let X := 𝔸(n; S).asOver S
    let e := (AffineSpace.representableByAsOver (n := n) (S := S)).homEquiv (X := T)
    ¬ ∃ z : T ⟶ (Gm S).X ⊗ X,
      z ≫ ModObj.leftSMul (Gm S).X X = lift (e.symm 1) (e.symm 0) := by
  let _ := gmScalingAction n S
  let X := 𝔸(n; S).asOver S
  let e := (AffineSpace.representableByAsOver (n := n) (S := S)).homEquiv (X := T)
  change ¬ ∃ z : T ⟶ (Gm S).X ⊗ X,
    z ≫ ModObj.leftSMul (Gm S).X X = lift (e.symm 1) (e.symm 0)
  rintro ⟨z, hz⟩
  obtain ⟨⟨g, x⟩, rfl⟩ := liftEquiv.surjective z
  rw [liftEquiv_apply, ModObj.lift_leftSMul] at hz
  have hpair : (g • x, x) = (e.symm 1, e.symm 0) := by
    apply liftEquiv.injective
    simpa only [liftEquiv_apply] using hz
  obtain ⟨hg, hx⟩ := Prod.mk.inj hpair
  rw [hx] at hg
  have h := congrArg (fun x ↦ e x i) hg
  change (AffineSpace.representableByAsOver (n := n) (S := S)).homEquiv
    (g • e.symm 0) i = e (e.symm 1) i at h
  rw [gmScalingAction_homEquiv] at h
  change (Gm.pointsMulEquiv T g : Γ(T.left, ⊤)) * e (e.symm 0) i = e (e.symm 1) i at h
  rw [Equiv.apply_symm_apply, Equiv.apply_symm_apply] at h
  change (Gm.pointsMulEquiv T g : Γ(T.left, ⊤)) * (0 : Γ(T.left, ⊤)) = 1 at h
  simp at h

/-- Over ℂ the affine line with the scaling action of 𝔾ₘ is not an fppf 𝔾ₘ-torsor over Spec ℂ.
Although there is a zero section, the point 1 is not a translate of the point 0. This tests
the torsor condition used for bundles in [GLC1] (`arXiv:2405.03599v3`) §1.3.1. -/
theorem not_isTorsor_gm_affineLine :
    let S := Spec (CommRingCat.of ℂ)
    letI := gmScalingAction Unit S
    ¬ (Scheme.fppfTopology.over S).IsTorsor (Gm S) (𝔸(Unit; S).asOver S) := by
  let S := Spec (CommRingCat.of ℂ)
  let _ := gmScalingAction Unit S
  change ¬ (Scheme.fppfTopology.over S).IsTorsor (Gm S) (𝔸(Unit; S).asOver S)
  intro h
  let T := Over.mk (𝟙 S)
  have : Nontrivial Γ(T.left, ⊤) :=
    (Scheme.ΓSpecIso (CommRingCat.of ℂ)).commRingCatIsoToRingEquiv.toEquiv.nontrivial
  let e := (AffineSpace.representableByAsOver (n := Unit) (S := S)).homEquiv (X := T)
  obtain ⟨g, hg, -⟩ := h.existsUnique_smul_eq (e.symm 0) (e.symm 1)
  exact not_exists_leftSMul_eq_one_zero T ()
    ⟨lift g (e.symm 0), (ModObj.lift_leftSMul_eq_lift_iff _ _ _ _).2 hg⟩

end

end GLCinLean.Examples
