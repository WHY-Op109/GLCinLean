/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.6
-/
module

public import Mathlib.Algebra.Homology.ShortComplex.ShortExact
public import Mathlib.CategoryTheory.Abelian.LeftDerived
import TauCeti.Algebra.Homology.Augment
import TauCeti.CategoryTheory.Abelian.LeftDerived
import TauCeti.CategoryTheory.Abelian.Projective.Resolution

/-!
# The first left derived functor on a short exact sequence with projective middle term

Let C and D be abelian categories, C with projective resolutions, and let
0 → K → P → M → 0 be a short exact sequence in C with P projective. For an additive functor
F : C → D there is a map L₁F(M) → F(K), natural in F. When F is right exact, it is the kernel of
F(K) → F(P).

The proof puts P below a projective resolution ⋯ → Q₁ → Q₀ of K. The result is a projective
resolution of M, so L₁F(M) is the first homology of ⋯ → F(Q₁) → F(Q₀) → F(P). When F is right exact,
F(K) is the cokernel of F(Q₁) → F(Q₀), and this homology is the kernel of F(K) → F(P).

Tau Ceti's `CategoryTheory.ShortComplex.ShortExact.leftDerivedOneIsoKernel` gives this kernel for
every additive F when K is projective too.

## Main definitions and statements

* `CategoryTheory.ShortComplex.ShortExact.leftDerivedOneToObj`: the map L₁F(M) → F(K).
* `CategoryTheory.ShortComplex.ShortExact.leftDerivedOneToObj_naturality`: it is natural in F.
* `CategoryTheory.ShortComplex.ShortExact.isLimitLeftDerivedOneToObj`: it is the kernel of
  F(K) → F(P) when F is right exact.
-/

public section

noncomputable section

namespace CategoryTheory.ShortComplex.ShortExact

open Limits

variable {C : Type*} [Category* C] [Abelian C] {S : ShortComplex C} (hS : S.ShortExact)
  [Projective S.X₂]

/-- For a short exact sequence `S` with `S.X₂` projective and a projective resolution `Q` of
`S.X₁`, the complex `⋯ ⟶ Q₁ ⟶ Q₀ ⟶ S.X₂` is a projective resolution of `S.X₃`. -/
private def augmentedResolution (Q : ProjectiveResolution S.X₁) : ProjectiveResolution S.X₃ :=
  have w : Q.complex.d 1 0 ≫ Q.π.f 0 ≫ S.f = 0 := by simp
  have : Epi (show (Q.complex.augment (Q.π.f 0 ≫ S.f) w).X 0 ⟶ S.X₃ from S.g) := hS.epi_g
  have := hS.mono_f
  (Q.complex.augment (Q.π.f 0 ≫ S.f) w).toProjectiveResolution S.g
    (show (Q.π.f 0 ≫ S.f) ≫ S.g = 0 by simp)
    (fun | 0 => ‹Projective S.X₂› | n + 1 => Q.projective n)
    ((ShortComplex.exact_iff_of_epi_of_isIso_of_mono
      (S₁ := ShortComplex.mk (Q.π.f 0 ≫ S.f) S.g (by simp)) (S₂ := S)
      { τ₁ := Q.π.f 0, τ₂ := 𝟙 _, τ₃ := 𝟙 _ }).2 hS.exact)
    (fun
      | 0 => (Q.complex.augment_exactAt_one_iff _ _).2 <|
        (ShortComplex.exact_iff_of_epi_of_isIso_of_mono
          (S₁ := ShortComplex.mk _ _ Q.complex_d_comp_π_f_zero)
          (S₂ := ShortComplex.mk _ _ w)
          { τ₁ := 𝟙 _, τ₂ := 𝟙 _, τ₃ := S.f }).1 Q.exact₀
      | n + 1 => (Q.complex.augment_exactAt_add_two_iff _ _ n).2 (Q.complex_exactAt_succ n))

variable [HasProjectiveResolutions C] {D : Type*} [Category* D] [Abelian D] (F : C ⥤ D) [F.Additive]

/-- The projective resolution of `S.X₃` that ends with `S.X₂`. -/
private abbrev resolution : ProjectiveResolution S.X₃ :=
  hS.augmentedResolution (CategoryTheory.projectiveResolution S.X₁)

/-- The image under `F` of the resolution of `S.X₃` that ends with `S.X₂`. -/
private abbrev mapResolution : ChainComplex D ℕ :=
  (F.mapHomologicalComplex _).obj hS.resolution.complex

/-- The map from the opcycles in degree `1` of the image of the resolution to `F.obj S.X₁`. -/
private abbrev opcyclesDesc : (hS.mapResolution F).opcycles 1 ⟶ F.obj S.X₁ :=
  (hS.mapResolution F).descOpcycles (F.map ((CategoryTheory.projectiveResolution S.X₁).π.f 0)) 2
    (by simp) ((F.map_comp _ _).symm.trans <|
      (congrArg F.map (ProjectiveResolution.complex_d_comp_π_f_zero _)).trans (F.map_zero _ _))

/-- A right exact functor `F` keeps `Q₁ ⟶ Q₀ ⟶ S.X₁ ⟶ 0` exact, so both objects are the cokernel
of `F(Q₁) ⟶ F(Q₀)`. -/
private lemma isIso_opcyclesDesc [PreservesFiniteColimits F] : IsIso (hS.opcyclesDesc F) := by
  have h₁ := (hS.mapResolution F).opcyclesIsCokernel 2 1 (by simp)
  have h₂ : IsColimit (CokernelCofork.ofπ (f := (hS.mapResolution F).d 2 1) _
      (((hS.mapResolution F).d_pOpcycles_assoc 2 1 (hS.opcyclesDesc F)).trans zero_comp)) :=
    IsColimit.ofIsoColimit (CokernelCofork.mapIsColimit _
      (CategoryTheory.projectiveResolution S.X₁).isColimitCokernelCofork F)
      (Cofork.ext (Iso.refl _) ((Category.comp_id _).trans
        ((hS.mapResolution F).p_descOpcycles (i := 1) _ 2 (by simp) _).symm))
  have h : (h₁.coconePointUniqueUpToIso h₂).hom = hS.opcyclesDesc F :=
    (cancel_epi ((hS.mapResolution F).pOpcycles 1)).1
      (h₁.comp_coconePointUniqueUpToIso_hom h₂ WalkingParallelPair.one)
  exact h ▸ Iso.isIso_hom _

private lemma opcyclesDesc_comp :
    hS.opcyclesDesc F ≫ F.map S.f = (hS.mapResolution F).fromOpcycles 1 0 :=
  -- The object in degree `0` of the image of the resolution is `F.obj S.X₂` by definition.
  (cancel_epi ((hS.mapResolution F).pOpcycles 1)).1 <|
    (HomologicalComplex.p_descOpcycles_assoc ..).trans <|
      (F.map_comp _ _).symm.trans ((hS.mapResolution F).p_fromOpcycles 1 0).symm

/-- Let `C` and `D` be abelian categories, `C` with projective resolutions. For a short exact
sequence `0 ⟶ K ⟶ P ⟶ M ⟶ 0` in `C` with `P` projective, and an additive functor `F : C ⥤ D`, this
is the map `L₁F(M) ⟶ F(K)` from the first left derived functor of `F`. When `F` is right exact, it
is the kernel of `F(K) ⟶ F(P)` (`isLimitLeftDerivedOneToObj`). It is defined through the chosen
projective resolution of `K`; that it does not depend on this choice is not proved. -/
def leftDerivedOneToObj : (F.leftDerived 1).obj S.X₃ ⟶ F.obj S.X₁ :=
  (hS.resolution.isoLeftDerivedObj F 1).hom ≫
    (hS.mapResolution F).homologyι 1 ≫ hS.opcyclesDesc F

/-- The composite `L₁F(M) ⟶ F(K) ⟶ F(P)` is zero. -/
@[reassoc (attr := simp)]
lemma leftDerivedOneToObj_comp : hS.leftDerivedOneToObj F ≫ F.map S.f = 0 := by
  have h : (hS.mapResolution F).homologyι 1 ≫ hS.opcyclesDesc F ≫ F.map S.f = 0 :=
    (congrArg (_ ≫ ·) (hS.opcyclesDesc_comp F)).trans
      ((hS.mapResolution F).homologyι_comp_fromOpcycles 1 0)
  rw [leftDerivedOneToObj, Category.assoc, Category.assoc, h, comp_zero]

/-- The map `L₁F(M) ⟶ F(K)` is natural in the additive functor `F`. -/
@[reassoc]
lemma leftDerivedOneToObj_naturality {F G : C ⥤ D} [F.Additive] [G.Additive] (α : F ⟶ G) :
    (NatTrans.leftDerived α 1).app S.X₃ ≫ hS.leftDerivedOneToObj G =
      hS.leftDerivedOneToObj F ≫ α.app S.X₁ := by
  rw [leftDerivedOneToObj, leftDerivedOneToObj,
    ProjectiveResolution.leftDerived_app_comp_isoLeftDerivedObj_hom_assoc]
  simp only [Category.assoc]
  congr 1
  rw [HomologicalComplex.homologyι_naturality_assoc]
  congr 1
  rw [← cancel_epi (HomologicalComplex.pOpcycles _ 1), HomologicalComplex.p_opcyclesMap_assoc,
    HomologicalComplex.p_descOpcycles, HomologicalComplex.p_descOpcycles_assoc]
  exact (α.naturality _).symm

/-- **The first left derived functor on a short exact sequence with projective middle term.** Let
`C` and `D` be abelian categories, `C` with projective resolutions. For a short exact sequence
`0 ⟶ K ⟶ P ⟶ M ⟶ 0` in `C` with `P` projective, and an additive functor `F : C ⥤ D` that is right
exact (it preserves finite colimits), the map `L₁F(M) ⟶ F(K)` is a kernel of `F(K) ⟶ F(P)`. -/
def isLimitLeftDerivedOneToObj [PreservesFiniteColimits F] :
    IsLimit (KernelFork.ofι _ (hS.leftDerivedOneToObj_comp F)) :=
  have := hS.isIso_opcyclesDesc F
  IsLimit.ofIsoLimit
    (KernelFork.isLimitOfIsLimitOfIff ((hS.mapResolution F).homologyIsKernel 1 0 (by simp))
      (F.map S.f) (asIso (hS.opcyclesDesc F)) fun _ φ ↦
        Iff.of_eq (congrArg (φ ≫ · = 0) (hS.opcyclesDesc_comp F).symm))
    (Fork.ext (hS.resolution.isoLeftDerivedObj F 1).symm (by simp [leftDerivedOneToObj]))

end CategoryTheory.ShortComplex.ShortExact
