/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, GPT-6.2-sol
-/
module

public import Mathlib.Basic.Complex.Basic
public import TauCeti.AlgebraicGeometry.GroupScheme.MultiplicativeGroup
public import TauCeti.AlgebraicGeometry.GroupScheme.Torsor
public import TauCeti.AlgebraicGeometry.LineBundle.FrameTorsor
public import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveLine.TwistingSheaf.Basic
public import TauCeti.AlgebraicGeometry.PuncturedAffineSpace
import TauCeti.AlgebraicGeometry.LineBundle.FrameTorsor.Tensor
import TauCeti.AlgebraicGeometry.LineBundle.HomogeneousCoordinates
import TauCeti.AlgebraicGeometry.LineBundle.ProjectiveLine.Basic
import TauCeti.AlgebraicGeometry.LineBundle.ProjectiveMap.TwistingSheaf
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.TwistingSheaf.Ext
import TauCeti.CategoryTheory.Sites.NonabelianCohomology.Torsor.Equivalence

/-!
# The punctured plane torsor

The punctured affine plane over ℂ maps to the projective line by its homogeneous coordinates.
This is the frame torsor of the line bundle 𝒪(1), with the action on frames by inverse scalar
multiplication.

## References

* [GLC1] D. Gaitsgory and S. Raskin, *Proof of the geometric Langlands conjecture I:
  Construction of the functor*, `arXiv:2405.03599v3`, §§1.1.1, 1.3.1.
-/

public section

noncomputable section

open CategoryTheory AlgebraicGeometry Opposite MonoidalCategory
open TauCeti TauCeti.AlgebraicGeometry
open AlgebraicGeometry.Scheme.Modules
open scoped CategoryTheory.MonObj CategoryTheory.Obj

namespace GLCinLean.Examples

attribute [local instance] MvPolynomial.gradedAlgebra

local notation "P" => puncturedAffineSpace ℂ (Fin 2)
local notation "X" => projectiveLine ℂ
local notation "𝒜" => TauCeti.SymmetricAlgebra.homogeneousSubmodule ℂ (Fin 2 → ℂ)
local notation "ℬ" => MvPolynomial.homogeneousSubmodule (Fin 2) ℂ
local notation "L" => Proj.twistingSheaf 𝒜 1
local notation "ιP" => Scheme.Opens.ι (puncturedAffineSpaceOpens ℂ (Fin 2))
local notation "πX" => (X ↘ Spec (CommRingCat.of ℂ))

-- Use the underlying twisting sheaf of the coordinate sections, identified by
-- `projectiveLine.coordinateSection_def`.
local notation "σ" => (fun i : Fin 2 ↦ Proj.toTwistingSheaf 𝒜 Nat.cast_one ⊤
  (Subtype.mk (projectiveLine.coord ℂ i) (projectiveLine.coord_mem ℂ i)))

local notation "hσ" => (fun i : Fin 2 ↦ Proj.twistingSheaf.nonvanishingLocus_toTwistingSheaf
  (projectiveLine.coord ℂ) (projectiveLine.coord_mem ℂ)
  (projectiveLine.iSup_basicOpen_coord_eq_top ℂ) 1
  (Subtype.mk (projectiveLine.coord ℂ i) (projectiveLine.coord_mem ℂ i)))

/-- The coordinate functions on the punctured affine plane. -/
def puncturedPlaneCoordinate (i : Fin 2) : Γ((P).left, ⊤) :=
  (ιP).appTop ((Scheme.ΓSpecIso (.of (MvPolynomial (Fin 2) ℂ))).inv (MvPolynomial.X i))

private theorem iSup_basicOpen_puncturedPlaneCoordinate :
    (⨆ i, (P).left.basicOpen (puncturedPlaneCoordinate i)) = ⊤ := by
  change (⨆ i, (puncturedAffineSpaceOpens ℂ (Fin 2)).toScheme.basicOpen
    ((ιP).appTop ((Scheme.ΓSpecIso (.of (MvPolynomial (Fin 2) ℂ))).inv (MvPolynomial.X i)))) = ⊤
  simp_rw [← Scheme.Hom.preimage_basicOpen_top]
  rw [← Scheme.Hom.preimage_iSup, ← puncturedAffineSpaceOpens_eq_iSup_basicOpen]
  exact (congrArg (fun U ↦ (ιP) ⁻¹ᵁ U)
    (Scheme.Opens.opensRange_ι (puncturedAffineSpaceOpens ℂ (Fin 2))).symm).trans
      (ιP).preimage_opensRange

/-- The standard polynomial coordinates on the symmetric algebra used for the projective line. -/
private def linePolynomialGradedHom : 𝒜 →+*ᵍ ℬ :=
  { (SymmetricAlgebra.equivMvPolynomial (Pi.basisFun ℂ (Fin 2))).toRingHom with
    map_mem := fun h ↦ (MvPolynomial.mem_homogeneousSubmodule _ _).mpr
      ((SymmetricAlgebra.equivMvPolynomial_isHomogeneous_iff ℂ (Fin 2 → ℂ)
        (Pi.basisFun ℂ (Fin 2)) _ _).mpr h) }

private theorem linePolynomialGradedHom_coord (i : Fin 2) :
    linePolynomialGradedHom (projectiveLine.coord ℂ i) = MvPolynomial.X i := by
  rw [projectiveLine.coord_eq_ι_basisFun]
  exact SymmetricAlgebra.equivMvPolynomial_ι_apply (Pi.basisFun ℂ (Fin 2)) i

private theorem linePolynomialGradedHom_irrelevant :
    HomogeneousIdeal.irrelevant ℬ ≤ (HomogeneousIdeal.irrelevant 𝒜).map linePolynomialGradedHom :=
  HomogeneousIdeal.irrelevant_le_map_of_surjective linePolynomialGradedHom
    (SymmetricAlgebra.equivMvPolynomial (Pi.basisFun ℂ (Fin 2))).surjective

/-- The comparison from polynomial projective space on two coordinates to the projective line. -/
private def polynomialToLine : Proj ℬ ⟶ X :=
  Proj.map linePolynomialGradedHom linePolynomialGradedHom_irrelevant

private theorem polynomialToLine_over :
    polynomialToLine ≫ πX = Proj.toSpecCoeff ℬ := by
  change Proj.map _ _ ≫ (X ↘ Spec (.of ℂ)) = _
  rw [TauCeti.SymmetricAlgebra.over_eq_projToSpec, TauCeti.SymmetricAlgebra.projToSpec_def,
    ← Proj.toSpecCoeff_def]
  exact Proj.map_toSpecCoeff _ _ _ (fun r ↦ Subtype.ext
    ((SymmetricAlgebra.equivMvPolynomial (Pi.basisFun ℂ (Fin 2))).commutes r))

/-- The polynomial comparison identifies the degree-one twists. -/
private def polynomialToLineTwist :
    (pullback polynomialToLine).obj L ≅ Proj.twistingSheaf ℬ 1 :=
  Proj.pullbackTwistingSheafIso linePolynomialGradedHom linePolynomialGradedHom_irrelevant
    (projectiveLine.coord ℂ) (projectiveLine.coord_mem ℂ)
    (projectiveLine.iSup_basicOpen_coord_eq_top ℂ) 1

private theorem polynomialToLineTwist_coordinate (i : Fin 2) :
    polynomialToLineTwist.hom.app ⊤ (polynomialToLine.pullbackSectionsLE L ⊤ ⊤
      polynomialToLine.preimage_top.ge (σ i)) =
      Proj.polynomialCoordinateSection (R := ℂ) ⊤ i := by
  change (Proj.pullbackTwistingSheafIso _ _ _ _ _ _).hom.app ⊤
    ((Proj.map _ _).pullbackSectionsLE L ⊤ ⊤ _
      (Proj.toTwistingSheaf 𝒜 rfl ⊤ ⟨projectiveLine.coord ℂ i, projectiveLine.coord_mem ℂ i⟩)) = _
  rw [Scheme.Hom.pullbackSectionsLE_top]
  rw [Proj.pullbackTwistingSheafIso_hom]
  change (Proj.pullbackTwistingSheafMap linePolynomialGradedHom
    linePolynomialGradedHom_irrelevant 1).app
    (Proj.map linePolynomialGradedHom linePolynomialGradedHom_irrelevant ⁻¹ᵁ ⊤)
    ((Proj.map linePolynomialGradedHom linePolynomialGradedHom_irrelevant).pullbackSections L ⊤
      (Proj.toTwistingSheaf 𝒜 rfl ⊤ ⟨projectiveLine.coord ℂ i, projectiveLine.coord_mem ℂ i⟩)) = _
  rw [Proj.pullbackTwistingSheafMap_app_pullbackSections]
  refine (Proj.comap_toTwistingSheaf linePolynomialGradedHom linePolynomialGradedHom_irrelevant
    Set.Subset.rfl rfl ⟨projectiveLine.coord ℂ i, projectiveLine.coord_mem ℂ i⟩).trans ?_
  change Proj.toTwistingSheaf ℬ rfl ⊤ _ = _
  rw [Proj.polynomialCoordinateSection_def]
  congr 1
  exact Subtype.ext (linePolynomialGradedHom_coord i)

private theorem iSup_nonvanishingLocus_puncturedPlaneCoordinate :
    (⨆ i, Scheme.Modules.nonvanishingLocus (𝟙_ (P).left.Modules)
      (puncturedPlaneCoordinate i)) = ⊤ := by
  change (⨆ i, Scheme.Modules.nonvanishingLocus (Scheme.Modules.unit (P).left)
    (puncturedPlaneCoordinate i)) = ⊤
  simp_rw [Scheme.Modules.nonvanishingLocus_unit]
  exact iSup_basicOpen_puncturedPlaneCoordinate

/-- The polynomial projective map defined by the two coordinate functions of the punctured plane. -/
private def puncturedPlanePolynomialMap : (P).left ⟶ Proj ℬ :=
  (𝟙_ (InvertibleSheaf (P).left)).projectiveMap puncturedPlaneCoordinate
    ((Scheme.ΓSpecIso (.of ℂ)).inv ≫ (P).hom.appTop).hom
    iSup_nonvanishingLocus_puncturedPlaneCoordinate

/-- The projection from the punctured plane over ℂ to the projective line, sending a vector to
its homogeneous coordinates. -/
def puncturedPlaneProjection : (P).left ⟶ X :=
  puncturedPlanePolynomialMap ≫ polynomialToLine

@[reassoc]
theorem puncturedPlaneProjection_over : puncturedPlaneProjection ≫ πX = (P).hom := by
  rw [puncturedPlaneProjection, Category.assoc, polynomialToLine_over,
    puncturedPlanePolynomialMap]
  exact (𝟙_ (InvertibleSheaf (P).left)).projectiveMap_appTop_toSpecCoeff
    puncturedPlaneCoordinate iSup_nonvanishingLocus_puncturedPlaneCoordinate (P).hom

/-- Evaluation on the vector itself identifies the pullback of 𝒪(1) with the trivial sheaf. -/
def puncturedPlaneTwist : (pullback puncturedPlaneProjection).obj L ≅ 𝟙_ (P).left.Modules :=
  ((pullbackComp puncturedPlanePolynomialMap polynomialToLine).app L).symm ≪≫
    (pullback puncturedPlanePolynomialMap).mapIso polynomialToLineTwist ≪≫
    (𝟙_ (InvertibleSheaf (P).left)).projectiveMapPullbackTwistingSheafIso puncturedPlaneCoordinate
      ((Scheme.ΓSpecIso (.of ℂ)).inv ≫ (P).hom.appTop).hom
      iSup_nonvanishingLocus_puncturedPlaneCoordinate

/-- Evaluation on the vector sends each pulled-back homogeneous coordinate section to its
coordinate function on the punctured plane. -/
theorem puncturedPlaneTwist_coordinate (i : Fin 2) :
    puncturedPlaneTwist.hom.app ⊤ (puncturedPlaneProjection.pullbackSectionsLE L ⊤ ⊤
      puncturedPlaneProjection.preimage_top.ge (σ i)) =
      puncturedPlaneCoordinate i := by
  change ((𝟙_ (InvertibleSheaf (P).left)).projectiveMapPullbackTwistingSheafIso
    puncturedPlaneCoordinate ((Scheme.ΓSpecIso (.of ℂ)).inv ≫ (P).hom.appTop).hom
    iSup_nonvanishingLocus_puncturedPlaneCoordinate).hom.app ⊤
    (((pullbackComp puncturedPlanePolynomialMap polynomialToLine).inv.app L ≫
      (pullback puncturedPlanePolynomialMap).map polynomialToLineTwist.hom).app ⊤
      ((puncturedPlanePolynomialMap ≫ polynomialToLine).pullbackSectionsLE L ⊤ ⊤ _
        (σ i))) = _
  rw [Scheme.Hom.pullbackComp_inv_app_comp_map_app_pullbackSectionsLE polynomialToLine L ⊤
    puncturedPlanePolynomialMap ⊤ polynomialToLine.preimage_top.ge polynomialToLineTwist.hom
    puncturedPlanePolynomialMap.preimage_top.ge]
  have hi := polynomialToLineTwist_coordinate i
  change polynomialToLineTwist.hom.app ⊤ (polynomialToLine.pullbackSectionsLE L ⊤ ⊤ _
    (σ i)) = _ at hi
  rw [hi, Scheme.Hom.pullbackSectionsLE_top]
  exact (𝟙_ (InvertibleSheaf (P).left)).projectiveMapPullbackTwistingSheafIso_hom_coordinate_top
    puncturedPlaneCoordinate ((Scheme.ΓSpecIso (.of ℂ)).inv ≫ (P).hom.appTop).hom
    iSup_nonvanishingLocus_puncturedPlaneCoordinate i

/-- Two morphisms into the punctured plane over ℂ coincide if both coordinate functions agree. -/
private theorem puncturedPlane_hom_ext {T : Scheme}
    {f g : T ⟶ (puncturedAffineSpaceOpens ℂ (Fin 2)).toScheme}
    (hbase : f ≫ (P).hom = g ≫ (P).hom)
    (h : ∀ i, f.appTop (puncturedPlaneCoordinate i) = g.appTop (puncturedPlaneCoordinate i)) :
    f = g := by
  apply (cancel_mono (ιP)).mp
  apply ext_to_Spec
  change (Scheme.ΓSpecIso (.of (MvPolynomial (Fin 2) ℂ))).inv ≫ (f ≫ (ιP)).appTop =
    (Scheme.ΓSpecIso (.of (MvPolynomial (Fin 2) ℂ))).inv ≫ (g ≫ (ιP)).appTop
  apply CommRingCat.hom_ext
  apply MvPolynomial.ringHom_ext
  · intro c
    have hb := congrArg (fun a : T ⟶ Spec (.of ℂ) ↦
      (Scheme.ΓSpecIso (.of ℂ)).inv ≫ a.appTop) hbase
    change (Scheme.ΓSpecIso (.of ℂ)).inv ≫
      (f ≫ (ιP) ≫ Spec.map (CommRingCat.ofHom (MvPolynomial.C : ℂ →+* _))).appTop =
      (Scheme.ΓSpecIso (.of ℂ)).inv ≫
      (g ≫ (ιP) ≫ Spec.map (CommRingCat.ofHom (MvPolynomial.C : ℂ →+* _))).appTop at hb
    rw [← Category.assoc f, ← Category.assoc g] at hb
    simp only [Scheme.Hom.comp_appTop, ← Scheme.ΓSpecIso_inv_naturality_assoc] at hb ⊢
    exact congrArg (fun a : CommRingCat.of ℂ ⟶ Γ(T, ⊤) ↦ a c) hb
  · intro i
    exact h i

/-- Functions on a ℂ-scheme whose basic opens cover it give a morphism to the punctured plane,
with the prescribed coordinate functions. -/
private theorem exists_puncturedPlane_hom {T : Scheme} (b : T ⟶ Spec (.of ℂ))
    (v : Fin 2 → Γ(T, ⊤)) (hv : ⨆ i, T.basicOpen (v i) = ⊤) :
    ∃ f : T ⟶ (P).left, f ≫ (P).hom = b ∧
      ∀ i, f.appTop (puncturedPlaneCoordinate i) = v i := by
  let c := ((Scheme.ΓSpecIso (.of ℂ)).inv ≫ b.appTop).hom
  let φ := MvPolynomial.eval₂Hom c v
  let F := (ΓSpec.adjunction.homEquiv T (op (CommRingCat.of (MvPolynomial (Fin 2) ℂ))))
    (CommRingCat.ofHom φ).op
  have hφ (r : MvPolynomial (Fin 2) ℂ) :
      F.appTop ((Scheme.ΓSpecIso (.of (MvPolynomial (Fin 2) ℂ))).inv r) = φ r :=
    congrArg (fun a : CommRingCat.of (MvPolynomial (Fin 2) ℂ) ⟶ Γ(T, ⊤) ↦ a r)
      (ΓSpecIso_inv_ΓSpec_adjunction_homEquiv (CommRingCat.ofHom φ))
  have hbase : F ≫ Spec.map (CommRingCat.ofHom (MvPolynomial.C : ℂ →+* _)) = b := by
    apply ext_to_Spec
    change (Scheme.ΓSpecIso (.of ℂ)).inv ≫ (F ≫ Spec.map (CommRingCat.ofHom
      (MvPolynomial.C : ℂ →+* MvPolynomial (Fin 2) ℂ))).appTop = _
    rw [Scheme.Hom.comp_appTop, ← Scheme.ΓSpecIso_inv_naturality_assoc]
    ext r
    change F.appTop ((Scheme.ΓSpecIso (.of (MvPolynomial (Fin 2) ℂ))).inv
      (MvPolynomial.C r)) = c r
    rw [hφ, MvPolynomial.eval₂Hom_C]
  have hpre : F ⁻¹ᵁ puncturedAffineSpaceOpens ℂ (Fin 2) = ⊤ := by
    rw [puncturedAffineSpaceOpens_eq_iSup_basicOpen, Scheme.Hom.preimage_iSup]
    refine (iSup_congr fun i ↦ (Scheme.Hom.preimage_basicOpen_top F _).trans
      (congrArg T.basicOpen ((hφ (MvPolynomial.X i)).trans
        (MvPolynomial.eval₂Hom_X' c v i)))).trans hv
  have hRange : Set.range F ⊆ Set.range (ιP) := by
    rw [Scheme.Opens.range_ι]
    rintro _ ⟨x, rfl⟩
    exact F.mem_preimage.mp (hpre.ge (TopologicalSpace.Opens.mem_top x))
  let f := IsOpenImmersion.lift (ιP) F hRange
  have hf : f ≫ (ιP) = F := IsOpenImmersion.lift_fac _ _ _
  refine ⟨f, ?_, ?_⟩
  · change f ≫ (ιP) ≫ Spec.map (CommRingCat.ofHom (MvPolynomial.C : ℂ →+* _)) = b
    rw [← Category.assoc, hf, hbase]
  · intro i
    change f.appTop ((ιP).appTop ((Scheme.ΓSpecIso
      (.of (MvPolynomial (Fin 2) ℂ))).inv (MvPolynomial.X i))) = v i
    rw [← CommRingCat.comp_apply, ← Scheme.Hom.comp_appTop, hf, hφ]
    exact MvPolynomial.eval₂Hom_X' _ _ _

local notation "hfpqc" => Scheme.fppfTopology_le_fpqcTopology
local notation "hzariski" => Scheme.zariskiTopology_le_fppfTopology
local notation "ℱ" => Scheme.Modules.frameSheaf L hfpqc

private theorem iSup_nonvanishingLocus_coordinateSection :
    (⨆ i, (L).nonvanishingLocus (σ i)) = ⊤ := by
  exact (iSup_congr hσ).trans
    (projectiveLine.iSup_basicOpen_coord_eq_top ℂ)

/-- Evaluation in a frame of 𝒪(1), using its inverse to obtain the two homogeneous coordinates. -/
def frameCoordinates (T : Over X) (e : (ℱ).obj.obj (op T)) (i : Fin 2) : Γ(T.left, ⊤) :=
  ((frameSheafObjEquiv L T e).inv ≫ (pullbackObjUnitIso T.hom).hom).app ⊤
    (T.hom.pullbackSectionsLE L ⊤ ⊤ T.hom.preimage_top.ge (σ i))

private theorem frameCoordinates_isHomogeneousCoordinates (T : Over X) (e : (ℱ).obj.obj (op T)) :
    T.hom.IsHomogeneousCoordinates L (σ) (frameCoordinates T e) :=
  (T.hom.isSectionLift_of_iso ((frameSheafObjEquiv L T e).symm ≪≫ pullbackObjUnitIso T.hom))
    |>.isHomogeneousCoordinates (σ)

private theorem iSup_basicOpen_frameCoordinates (T : Over X) (e : (ℱ).obj.obj (op T)) :
    (⨆ i, T.left.basicOpen (frameCoordinates T e i)) = ⊤ :=
  (frameCoordinates_isHomogeneousCoordinates T e).iSup_basicOpen_eq_top
    iSup_nonvanishingLocus_coordinateSection

private theorem frameCoordinates_injective (T : Over X) :
    Function.Injective (frameCoordinates T) := by
  intro e e' he
  apply (frameSheafObjEquiv L T).injective
  apply Iso.ext
  apply (Iso.inv_eq_inv _ _).mp
  rw [← cancel_mono (pullbackObjUnitIso T.hom).hom]
  apply hom_ext_of_iSup_nonvanishingLocus_eq_top
    (f := fun i ↦ T.hom.pullbackSectionsLE L ⊤ ⊤ T.hom.preimage_top.ge
      (σ i))
  · exact (iSup_congr fun i ↦ T.hom.nonvanishingLocus_pullbackSectionsLE_top (M := L)
      (σ i)).trans
      (T.hom.iSup_preimage_eq_top iSup_nonvanishingLocus_coordinateSection)
  · intro i
    exact congrFun he i

private theorem frameCoordinates_map {T T' : Over X} (f : T ⟶ T')
    (e : (ℱ).obj.obj (op T')) (i : Fin 2) :
    frameCoordinates T ((ℱ).obj.map f.op e) i = f.left.appTop (frameCoordinates T' e i) := by
  let φ := (frameSheafObjEquiv L T' e).inv
  have hφ : (frameSheafObjEquiv L T ((ℱ).obj.map f.op e)).inv ≫
      (pullbackObjUnitIso T.hom).hom =
      (pullbackCongr (Over.w f)).inv.app L ≫ (pullbackComp f.left T'.hom).inv.app L ≫
        (pullback f.left).map (φ ≫ (pullbackObjUnitIso T'.hom).hom) ≫
          (pullbackObjUnitIso f.left).hom := by
    rw [frameSheafObjEquiv_map_inv, TauCeti.AlgebraicGeometry.Descent.modulesPseudofunctor_pullHom,
      Functor.map_comp]
    simp only [Category.assoc, pullbackObjUnitIso_congr, ← pullbackObjUnitIso_comp f.left T'.hom,
      Iso.hom_inv_id_app_assoc]
    rfl
  rw [frameCoordinates, hφ]
  simp only [Scheme.Modules.Hom.comp_app, ConcreteCategory.comp_apply]
  let s : Γ(L, ⊤) := σ i
  have hs := Scheme.Hom.pullbackSectionsLE_congr (f.left ≫ T'.hom) L ⊤ ⊤
    (f.left ≫ T'.hom).preimage_top.ge (Over.w f) s
  have hs' : ((pullbackCongr (Over.w f)).inv.app L).app ⊤
      (T.hom.pullbackSectionsLE L ⊤ ⊤ T.hom.preimage_top.ge s) =
      (f.left ≫ T'.hom).pullbackSectionsLE L ⊤ ⊤ (f.left ≫ T'.hom).preimage_top.ge s :=
    (congrArg (((pullbackCongr (Over.w f)).inv.app L).app ⊤) hs.symm).trans
      (CategoryTheory.Iso.modules_hom_inv_id_app_apply ((pullbackCongr (Over.w f)).app L) _ _)
  change (pullbackObjUnitIso f.left).hom.app ⊤
    (((pullback f.left).map (φ ≫ (pullbackObjUnitIso T'.hom).hom)).app ⊤
      (((pullbackComp f.left T'.hom).inv.app L).app ⊤
        (((pullbackCongr (Over.w f)).inv.app L).app ⊤
          (T.hom.pullbackSectionsLE L ⊤ ⊤ T.hom.preimage_top.ge s)))) = _
  rw [hs', Scheme.Hom.pullbackSectionsLE_comp T'.hom L ⊤ f.left ⊤ T'.hom.preimage_top.ge
    f.left.preimage_top.ge, Scheme.Hom.pullbackSectionsLE_naturality]
  change (pullbackObjUnitIso f.left).hom.app ⊤
    (f.left.pullbackSectionsLE (Scheme.Modules.unit T'.left) ⊤ ⊤ _ (frameCoordinates T' e i)) = _
  exact (congrArg ((pullbackObjUnitIso f.left).hom.app ⊤)
    (Scheme.Hom.pullbackSectionsLE_top f.left (Scheme.Modules.unit T'.left)
      (frameCoordinates T' e i))).trans
        (f.left.pullbackObjUnitIso_hom_app_pullbackSections ⊤ (frameCoordinates T' e i))

/-- The punctured plane as a scheme over the projective line. -/
@[expose]
def puncturedPlaneOver : Over X := Over.mk puncturedPlaneProjection

/-- The universal frame of 𝒪(1) on the punctured plane. Its inverse evaluates linear forms on the
vector, so the frame itself corresponds to the form taking value one on that vector. -/
def puncturedPlaneUniversalFrame : (ℱ).obj.obj (op puncturedPlaneOver) :=
  (frameSheafObjEquiv L puncturedPlaneOver).symm
    (pullbackObjUnitIso puncturedPlaneProjection ≪≫ puncturedPlaneTwist.symm)

private theorem frameCoordinates_universal (i : Fin 2) :
    frameCoordinates puncturedPlaneOver puncturedPlaneUniversalFrame i =
      puncturedPlaneCoordinate i := by
  rw [frameCoordinates, puncturedPlaneUniversalFrame, Equiv.apply_symm_apply]
  change (puncturedPlaneTwist.hom ≫ (pullbackObjUnitIso puncturedPlaneProjection).inv ≫
    (pullbackObjUnitIso puncturedPlaneProjection).hom).app ⊤
      (puncturedPlaneProjection.pullbackSectionsLE L ⊤ ⊤ puncturedPlaneProjection.preimage_top.ge
        (σ i)) = _
  rw [Iso.inv_hom_id, Category.comp_id]
  exact puncturedPlaneTwist_coordinate i

private theorem puncturedPlaneProjection_eq_of_frame {T : Over X} (e : (ℱ).obj.obj (op T))
    (f : T.left ⟶ (P).left) (hbase : f ≫ (P).hom = T.hom ≫ πX)
    (hf : ∀ i, f.appTop (puncturedPlaneCoordinate i) = frameCoordinates T e i) :
    f ≫ puncturedPlaneProjection = T.hom := by
  let T' : Over X := Over.mk (f ≫ puncturedPlaneProjection)
  let u : T' ⟶ puncturedPlaneOver := Over.homMk f rfl
  let e' := (ℱ).obj.map u.op puncturedPlaneUniversalFrame
  let ef := (frameSheafObjEquiv L T' e').symm ≪≫ pullbackObjUnitIso T'.hom
  let eg := (frameSheafObjEquiv L T e).symm ≪≫ pullbackObjUnitIso T.hom
  have hgen : Algebra.adjoin ℂ (Set.range (projectiveLine.coord ℂ)) = ⊤ := by
    have hr : projectiveLine.coord ℂ = SymmetricAlgebra.ι ℂ (Fin 2 → ℂ) ∘
      Pi.basisFun ℂ (Fin 2) := funext (projectiveLine.coord_eq_ι_basisFun ℂ)
    exact (congrArg (fun a ↦ Algebra.adjoin ℂ (Set.range a)) hr).trans
      (SymmetricAlgebra.adjoin_range_ι_comp_eq_top_of_span_eq_top (R := ℂ)
        (Pi.basisFun ℂ (Fin 2)) (Pi.basisFun ℂ (Fin 2)).span_eq)
  have hπ : πX = Proj.toSpecCoeff 𝒜 := by
    rw [TauCeti.SymmetricAlgebra.over_eq_projToSpec, TauCeti.SymmetricAlgebra.projToSpec_def,
      ← Proj.toSpecCoeff_def]
  have hbase' : (f ≫ puncturedPlaneProjection) ≫ Proj.toSpecCoeff 𝒜 =
      T.hom ≫ Proj.toSpecCoeff 𝒜 := by
    rw [← hπ, Category.assoc, puncturedPlaneProjection_over, hbase]
  refine Scheme.Hom.ext_of_pullback_toTwistingSheaf_one
    (fun i ↦ ⟨projectiveLine.coord ℂ i, projectiveLine.coord_mem ℂ i⟩) hgen
    (f ≫ puncturedPlaneProjection) T.hom hbase' ef eg fun i ↦ ?_
  change frameCoordinates T' e' i = frameCoordinates T e i
  exact (frameCoordinates_map u puncturedPlaneUniversalFrame i).trans
    ((congrArg f.appTop (frameCoordinates_universal i)).trans (hf i))

private theorem bijective_restrict_universalFrame (T : Over X) : Function.Bijective
    (fun f : T ⟶ puncturedPlaneOver ↦ (ℱ).obj.map f.op puncturedPlaneUniversalFrame) := by
  have hcoord (f : T ⟶ puncturedPlaneOver) (i : Fin 2) :
      frameCoordinates T ((ℱ).obj.map f.op puncturedPlaneUniversalFrame) i =
        f.left.appTop (puncturedPlaneCoordinate i) :=
    (frameCoordinates_map f puncturedPlaneUniversalFrame i).trans
      (congrArg f.left.appTop (frameCoordinates_universal i))
  constructor
  · intro f g h
    apply Over.OverMorphism.ext
    apply puncturedPlane_hom_ext
    · have hbase (k : T ⟶ puncturedPlaneOver) : k.left ≫ (P).hom = T.hom ≫ πX := by
        calc
          k.left ≫ (P).hom = k.left ≫ (puncturedPlaneOver.hom ≫ πX) :=
            congrArg (k.left ≫ ·) puncturedPlaneProjection_over.symm
          _ = (k.left ≫ puncturedPlaneOver.hom) ≫ πX := (Category.assoc _ _ _).symm
          _ = _ := congrArg (· ≫ πX) (Over.w k)
      exact (hbase f).trans (hbase g).symm
    · intro i
      exact (hcoord f i).symm.trans ((congrArg (fun e ↦ frameCoordinates T e i) h).trans
        (hcoord g i))
  · intro e
    obtain ⟨f, hbase, hf⟩ := exists_puncturedPlane_hom (T.hom ≫ πX) (frameCoordinates T e)
      (iSup_basicOpen_frameCoordinates T e)
    let u : T ⟶ puncturedPlaneOver :=
      Over.homMk f (puncturedPlaneProjection_eq_of_frame e f hbase hf)
    refine ⟨u, frameCoordinates_injective T (funext fun i ↦ ?_)⟩
    exact (hcoord u i).trans (hf i)

/-- The frame sheaf of 𝒪(1) on the big fppf site of the projective line is represented by the
punctured plane via the universal frame. -/
def puncturedPlaneFrameRepresentation : (ℱ).obj.RepresentableBy puncturedPlaneOver where
  homEquiv := Equiv.ofBijective _ (bijective_restrict_universalFrame _)
  homEquiv_comp f g := by
    change (ℱ).obj.map (f ≫ g).op puncturedPlaneUniversalFrame =
      (ℱ).obj.map f.op ((ℱ).obj.map g.op puncturedPlaneUniversalFrame)
    simp only [op_comp, Functor.map_comp, ConcreteCategory.comp_apply]

/-- At each point of the punctured plane, its corresponding inverse frame evaluates the two
homogeneous coordinate sections to the two coordinate functions of that point. -/
theorem puncturedPlaneFrameRepresentation_coordinate {T : Over X}
    (f : T ⟶ puncturedPlaneOver) (i : Fin 2) :
    frameCoordinates T (puncturedPlaneFrameRepresentation.homEquiv f) i =
      f.left.appTop (puncturedPlaneCoordinate i) :=
  (frameCoordinates_map f puncturedPlaneUniversalFrame i).trans
    (congrArg f.left.appTop (frameCoordinates_universal i))

local notation "𝒥" => Scheme.fppfTopology.over X
local notation "G" => TauCeti.GroupScheme.Gm X
local notation "𝒢" => Functor.obj (GrothendieckTopology.uliftYonedaGrp 𝒥) G
local notation "ℋ" => Scheme.GmGrp X Scheme.fppfTopology hfpqc

/-- The group of points of the multiplicative group scheme over the projective line, identified
with the sheaf of global units. -/
def projectiveLineGmSheafIso : 𝒢 ≅ ℋ :=
  ObjectProperty.isoMk _ (NatIso.ofComponents (fun T ↦
    ((GrothendieckTopology.uliftYonedaGrpObjEquiv.{0} (J := 𝒥) G T).trans
      ((TauCeti.GroupScheme.Gm.pointsMulEquiv T.unop).trans
        (Scheme.GmGrpObjEquiv (hJ := hfpqc) T.unop))).toGrpIso) (by
    intro T T' f
    ext x
    change Scheme.GmGrpObjEquiv T'.unop
      (TauCeti.GroupScheme.Gm.pointsMulEquiv T'.unop
        (GrothendieckTopology.uliftYonedaGrpObjEquiv G T' ((𝒢).obj.map f x))) =
      (ℋ).obj.map f (Scheme.GmGrpObjEquiv T.unop
        (TauCeti.GroupScheme.Gm.pointsMulEquiv T.unop
          (GrothendieckTopology.uliftYonedaGrpObjEquiv G T x)))
    rw [GrothendieckTopology.uliftYonedaGrpObjEquiv_map,
      TauCeti.GroupScheme.Gm.pointsMulEquiv_naturality]
    exact (Scheme.GmGrp_map_GmGrpObjEquiv (hJ := hfpqc) f.unop
      (TauCeti.GroupScheme.Gm.pointsMulEquiv T.unop
        (GrothendieckTopology.uliftYonedaGrpObjEquiv G T x))).symm))

private theorem projectiveLineGmSheafIso_hom_app {T : Over X} (x : T ⟶ (G).X) :
    projectiveLineGmSheafIso.hom.hom.app (op T)
      ((GrothendieckTopology.uliftYonedaGrpObjEquiv.{0} (J := 𝒥) G (op T)).symm x) =
      Scheme.GmGrpObjEquiv (hJ := hfpqc) T (TauCeti.GroupScheme.Gm.pointsMulEquiv T x) := by
  change Scheme.GmGrpObjEquiv (hJ := hfpqc) T (TauCeti.GroupScheme.Gm.pointsMulEquiv T
    ((GrothendieckTopology.uliftYonedaGrpObjEquiv.{0} (J := 𝒥) G (op T))
      ((GrothendieckTopology.uliftYonedaGrpObjEquiv.{0} (J := 𝒥) G (op T)).symm x))) = _
  rw [MulEquiv.apply_symm_apply]

/-- The frame torsor of 𝒪(1) with its action read as the action of the sheaf of points of the
multiplicative group scheme. -/
def projectiveLineFrameTorsor : Sheaf.Torsor 𝒢 :=
  Sheaf.Torsor.ofIso projectiveLineGmSheafIso.symm (frameTorsor L hfpqc hzariski)

/-- The action of the multiplicative group on the punctured plane over the projective line,
obtained from the action on its universal frame. -/
@[instance_reducible]
def puncturedPlaneScalingAction : ModObj (G).X puncturedPlaneOver :=
  projectiveLineFrameTorsor.modObjOfRepresentableBy puncturedPlaneFrameRepresentation

private theorem frameCoordinates_smul (T : Over X) (u : Γ(T.left, ⊤)ˣ)
    (e : (ℱ).obj.obj (op T)) (i : Fin 2) :
    frameCoordinates T (Scheme.GmGrpObjEquiv (hJ := hfpqc) T u • e) i =
      (u : Γ(T.left, ⊤)) * frameCoordinates T e i := by
  rw [frameCoordinates, frameSheafObjEquiv_GmGrpObjEquiv_smul]
  let A := (pullback T.hom).obj (𝟙_ (X).Modules)
  have hInv : (asIso (globalSectionsSmul A (↑u⁻¹ : Γ(T.left, ⊤)))).inv =
      globalSectionsSmul A u := by
    apply Iso.inv_ext
    exact globalSectionsSmul_units_comp_inv A u⁻¹
  let s : Γ(L, ⊤) := σ i
  change (((frameSheafObjEquiv L T e).inv ≫
    (asIso (globalSectionsSmul A (↑u⁻¹ : Γ(T.left, ⊤)))).inv) ≫
      (pullbackObjUnitIso T.hom).hom).app ⊤
      (T.hom.pullbackSectionsLE L ⊤ ⊤ T.hom.preimage_top.ge s) = _
  rw [hInv, Category.assoc, globalSectionsSmul_naturality]
  rw [← Category.assoc, Scheme.Modules.Hom.comp_app, ConcreteCategory.comp_apply,
    globalSectionsSmul_app_top_apply]
  exact Scheme.Modules.unit_smul_eq_mul _ _ _ _

/-- For any scheme over the projective line the action of a point of the multiplicative group
on the punctured plane multiplies both coordinate functions by its unit. -/
theorem puncturedPlaneScalingAction_coordinate {T : Over X} (g : T ⟶ (G).X)
    (f : T ⟶ puncturedPlaneOver) (i : Fin 2) :
    let := puncturedPlaneScalingAction
    (g • f).left.appTop (puncturedPlaneCoordinate i) =
      (TauCeti.GroupScheme.Gm.pointsMulEquiv T g : Γ(T.left, ⊤)ˣ) *
        f.left.appTop (puncturedPlaneCoordinate i) := by
  let := puncturedPlaneScalingAction
  have h := projectiveLineFrameTorsor.homEquiv_smul_modObjOfRepresentableBy
    puncturedPlaneFrameRepresentation g f
  change puncturedPlaneFrameRepresentation.homEquiv (g • f) = _ at h
  have he : puncturedPlaneFrameRepresentation.homEquiv (g • f) =
      projectiveLineGmSheafIso.hom.hom.app (op T)
        ((GrothendieckTopology.uliftYonedaGrpObjEquiv.{0} (J := 𝒥) G (op T)).symm g) •
          puncturedPlaneFrameRepresentation.homEquiv f := h
  calc
    _ = frameCoordinates T (puncturedPlaneFrameRepresentation.homEquiv (g • f)) i :=
      (puncturedPlaneFrameRepresentation_coordinate (g • f) i).symm
    _ = frameCoordinates T (Scheme.GmGrpObjEquiv (hJ := hfpqc) T
        (TauCeti.GroupScheme.Gm.pointsMulEquiv T g) •
          puncturedPlaneFrameRepresentation.homEquiv f) i := by
      rw [he, projectiveLineGmSheafIso_hom_app]
    _ = _ := (frameCoordinates_smul T _ _ i).trans
      (congrArg (fun x : Γ(T.left, ⊤) ↦
        (TauCeti.GroupScheme.Gm.pointsMulEquiv T g : Γ(T.left, ⊤)ˣ) * x)
        (puncturedPlaneFrameRepresentation_coordinate f i))

/-- The punctured plane with the scaling action is a torsor over the projective line for the
fppf topology. -/
theorem puncturedPlane_isTorsor :
    letI := puncturedPlaneScalingAction
    (𝒥).IsTorsor G puncturedPlaneOver :=
  projectiveLineFrameTorsor.isTorsor_of_representableBy puncturedPlaneFrameRepresentation

/-- The torsor of points of the punctured plane is the frame torsor of 𝒪(1), with the
multiplicative group acting by inverse scalar multiplication on frames. -/
def puncturedPlaneTorsorIso :
    letI := puncturedPlaneScalingAction
    puncturedPlane_isTorsor.toTorsor ≅ projectiveLineFrameTorsor :=
  projectiveLineFrameTorsor.toTorsorIsoOfRepresentableBy puncturedPlaneFrameRepresentation

local notation "D[" i "]" => Proj.basicOpen 𝒜 (projectiveLine.coord ℂ i)

/-- The inverse image of a standard chart is the basic open of the corresponding coordinate
function of the punctured plane. -/
theorem puncturedPlaneProjection_preimage_chart (i : Fin 2) :
    puncturedPlaneProjection ⁻¹ᵁ D[i] = (P).left.basicOpen (puncturedPlaneCoordinate i) := by
  have h := (frameCoordinates_isHomogeneousCoordinates puncturedPlaneOver
    puncturedPlaneUniversalFrame).preimage_nonvanishingLocus i
  exact (congrArg (fun U ↦ puncturedPlaneProjection ⁻¹ᵁ U)
    (hσ i)).symm.trans
      (h.trans (congrArg (P).left.basicOpen (frameCoordinates_universal i)))

private theorem coordinateSection_rev_on_chart (i : Fin 2) :
    (L).presheaf.map (D[i]).leTop.op (σ i.rev) =
      projectiveLine.affineCoordinate ℂ i •
        (L).presheaf.map (D[i]).leTop.op (σ i) := by
  change (L).presheaf.map (D[i]).leTop.op (Proj.toTwistingSheaf 𝒜 rfl ⊤
    ⟨projectiveLine.coord ℂ i.rev, projectiveLine.coord_mem ℂ i.rev⟩) =
      projectiveLine.affineCoordinate ℂ i • (L).presheaf.map (D[i]).leTop.op
        (Proj.toTwistingSheaf 𝒜 rfl ⊤ ⟨projectiveLine.coord ℂ i, projectiveLine.coord_mem ℂ i⟩)
  rw [Proj.res_toTwistingSheaf, Proj.res_toTwistingSheaf, projectiveLine.affineCoordinate_def,
    projectiveLine.awayEquivPolynomial_symm_X]
  exact (Proj.twistingSheaf.awayMk_smul_toTwistingSheaf_one
    (⟨projectiveLine.coord ℂ i, projectiveLine.coord_mem ℂ i⟩ : 𝒜 1)
    ⟨projectiveLine.coord ℂ i.rev, projectiveLine.coord_mem ℂ i.rev⟩).symm

private theorem frameCoordinates_ratio (T : Over X) (e : (ℱ).obj.obj (op T)) (i : Fin 2)
    (hi : ⊤ ≤ T.hom ⁻¹ᵁ D[i]) :
    frameCoordinates T e i.rev = T.hom.appLE D[i] ⊤ hi (projectiveLine.affineCoordinate ℂ i) *
      frameCoordinates T e i :=
  (frameCoordinates_isHomogeneousCoordinates T e).apply_eq_appLE_mul hi
    (coordinateSection_rev_on_chart i)

/-- On a standard chart, the corresponding affine coordinate of the projection is the ratio
of the other coordinate to the invertible coordinate of the punctured plane. -/
theorem puncturedPlaneProjection_ratio (T : Over X) (f : T ⟶ puncturedPlaneOver) (i : Fin 2)
    (hi : ⊤ ≤ T.hom ⁻¹ᵁ D[i]) :
    f.left.appTop (puncturedPlaneCoordinate i.rev) =
      T.hom.appLE D[i] ⊤ hi (projectiveLine.affineCoordinate ℂ i) *
        f.left.appTop (puncturedPlaneCoordinate i) :=
  (puncturedPlaneFrameRepresentation_coordinate f i.rev).symm.trans
    ((frameCoordinates_ratio T (puncturedPlaneFrameRepresentation.homEquiv f) i hi).trans
      (congrArg (T.hom.appLE D[i] ⊤ hi (projectiveLine.affineCoordinate ℂ i) * ·)
        (puncturedPlaneFrameRepresentation_coordinate f i)))

/-- The isomorphism from the trivial line bundle that sends the unit section to a given
nowhere-vanishing section of a line bundle. -/
private def isoOfNowhereVanishingSection {Y : Scheme} (M : Y.Modules)
    [TauCeti.AlgebraicGeometry.SheafOfModules.isInvertible Y M]
    (s : Γ(M, ⊤)) (hs : M.nonvanishingLocus s = ⊤) : 𝟙_ Y.Modules ≅ M := by
  have hIso := TauCeti.SheafOfModules.isIso_unitHomEquiv_symm (M.sectionsEquivTop.symm s)
    fun W ↦ by
      rw [PresheafOfModules.sections.eval, Scheme.Modules.sectionsEquivTop_symm_val]
      exact (Scheme.Modules.le_nonvanishingLocus_iff s (𝟙 ⊤)).mp hs.ge W.unop W.unop.leTop
  exact @asIso (SheafOfModules Y.ringCatSheaf) _ _ _
    (M.unitHomEquiv.symm (M.sectionsEquivTop.symm s)) hIso

private theorem isoOfNowhereVanishingSection_hom {Y : Scheme} (M : Y.Modules)
    [TauCeti.AlgebraicGeometry.SheafOfModules.isInvertible Y M]
    (s : Γ(M, ⊤)) (hs : M.nonvanishingLocus s = ⊤) :
    (isoOfNowhereVanishingSection M s hs).hom = M.unitHomEquivTop.symm s := by
  apply M.unitHomEquivTop.injective
  exact (M.unitHomEquivTop_eq_sectionsEquivTop _).trans
    ((congrArg M.sectionsEquivTop
      (M.unitHomEquiv.apply_symm_apply (M.sectionsEquivTop.symm s))).trans
      ((M.sectionsEquivTop.apply_symm_apply s).trans (M.unitHomEquivTop.apply_symm_apply s).symm))

/-- A frame of a line bundle is equivalent to a nowhere-vanishing global section, by
applying the frame to the unit section of the structure sheaf. -/
private def nowhereVanishingFrameEquiv {Y : Scheme} (M : Y.Modules)
    [TauCeti.AlgebraicGeometry.SheafOfModules.isInvertible Y M] :
    (𝟙_ Y.Modules ≅ M) ≃ {s : Γ(M, ⊤) // M.nonvanishingLocus s = ⊤} where
  toFun e := ⟨M.unitHomEquivTop e.hom,
    (congrArg (fun s : Γ(M, ⊤) ↦ M.nonvanishingLocus s) (M.unitHomEquivTop_apply e.hom)).trans
      ((Scheme.Modules.nonvanishingLocus_hom_app e (1 : Γ(Y, ⊤))).trans
        ((Scheme.Modules.nonvanishingLocus_unit (1 : Γ(Y, ⊤))).trans Y.basicOpen_one))⟩
  invFun s := isoOfNowhereVanishingSection M s.val s.property
  left_inv e := Iso.ext ((isoOfNowhereVanishingSection_hom M _ _).trans
    (M.unitHomEquivTop.symm_apply_apply e.hom))
  right_inv s := by
    apply Subtype.ext
    change M.unitHomEquivTop (isoOfNowhereVanishingSection M s.val s.property).hom = s.val
    rw [isoOfNowhereVanishingSection_hom, Equiv.apply_symm_apply]

private theorem exists_frame_coordinate_eq_one (T : Over X) (i : Fin 2)
    (hi : ⊤ ≤ T.hom ⁻¹ᵁ D[i]) : ∃ e : (ℱ).obj.obj (op T), frameCoordinates T e i = 1 := by
  let M := (pullback T.hom).obj L
  let s : Γ(M, ⊤) := T.hom.pullbackSectionsLE L ⊤ ⊤ T.hom.preimage_top.ge
    (σ i)
  have hnv : M.nonvanishingLocus s = ⊤ := by
    exact (T.hom.nonvanishingLocus_pullbackSectionsLE_top (σ i)).trans
      ((congrArg (fun U ↦ T.hom ⁻¹ᵁ U) (hσ i)).trans
        (top_le_iff.mp hi))
  let a := (nowhereVanishingFrameEquiv M).symm ⟨s, hnv⟩
  have ha : a.hom.app ⊤ (1 : Γ(T.left, ⊤)) = s :=
    (M.unitHomEquivTop_apply a.hom).symm.trans
      (congrArg Subtype.val ((nowhereVanishingFrameEquiv M).apply_symm_apply ⟨s, hnv⟩))
  let e : (ℱ).obj.obj (op T) :=
    (frameSheafObjEquiv L T).symm (pullbackObjUnitIso T.hom ≪≫ a)
  refine ⟨e, ?_⟩
  rw [frameCoordinates]
  change ((frameSheafObjEquiv L T ((frameSheafObjEquiv L T).symm
    (pullbackObjUnitIso T.hom ≪≫ a))).inv ≫ (pullbackObjUnitIso T.hom).hom).app ⊤ s = _
  rw [Equiv.apply_symm_apply, Iso.trans_inv, Category.assoc, Iso.inv_hom_id, Category.comp_id]
  exact (congrArg (a.inv.app ⊤) ha).symm.trans (Iso.modules_hom_inv_id_app_apply a ⊤ _)

/-- Over either standard affine chart the projection has the section whose `i`th coordinate
is one and whose other coordinate is the polynomial variable. -/
theorem exists_puncturedPlane_section_chart (i : Fin 2) :
    ∃ s : Spec (.of (Polynomial ℂ)) ⟶ (P).left,
      s ≫ puncturedPlaneProjection = projectiveLine.polynomialChartι ℂ i ∧
      s.appTop (puncturedPlaneCoordinate i) = 1 ∧
      s.appTop (puncturedPlaneCoordinate i.rev) =
        (Scheme.ΓSpecIso (.of (Polynomial ℂ))).inv Polynomial.X := by
  let T := Over.mk (projectiveLine.polynomialChartι ℂ i)
  have hi : ⊤ ≤ T.hom ⁻¹ᵁ D[i] :=
    projectiveLine.top_le_polynomialChartι_preimage_basicOpen_coord ℂ i
  obtain ⟨e, he⟩ := exists_frame_coordinate_eq_one T i hi
  let f : T ⟶ puncturedPlaneOver := puncturedPlaneFrameRepresentation.homEquiv.symm e
  have hf (j : Fin 2) : f.left.appTop (puncturedPlaneCoordinate j) = frameCoordinates T e j :=
    (puncturedPlaneFrameRepresentation_coordinate f j).symm.trans
      (congrArg (fun x ↦ frameCoordinates T x j)
        (Equiv.apply_symm_apply puncturedPlaneFrameRepresentation.homEquiv e))
  refine ⟨f.left, Over.w f, (hf i).trans he, (hf i.rev).trans ?_⟩
  rw [frameCoordinates_ratio T e i hi, he, mul_one]
  exact (ConcreteCategory.bijective_of_isIso (Scheme.ΓSpecIso (.of (Polynomial ℂ))).hom).injective
    ((projectiveLine.polynomialChartι_appLE_affineCoordinate ℂ i).trans
      (Iso.inv_hom_id_apply (Scheme.ΓSpecIso (.of (Polynomial ℂ))) _).symm)

local notation "L⁻" => Proj.twistingSheaf 𝒜 (-1)
local notation "ℱ⁻" => Scheme.Modules.frameSheaf L⁻ hfpqc
local notation "ℱ₀" => Scheme.Modules.frameSheaf (Scheme.Modules.unit X) hfpqc

/-- Multiplication of twisting sections identifies 𝒪(1) ⊗ 𝒪(−1) with 𝒪. -/
private def twistingPairing : L ⊗ L⁻ ≅ 𝟙_ (X).Modules :=
  Proj.twistingSheaf.tensorObjIso (projectiveLine.coord ℂ) (projectiveLine.coord_mem ℂ)
    (projectiveLine.iSup_basicOpen_coord_eq_top ℂ) 1 (-1) ≪≫
      eqToIso (by norm_num) ≪≫ (Proj.unitIsoTwistingSheafZero 𝒜).symm

/-- The identity frame of the trivial line bundle on each test scheme. -/
private def unitFrame (T : Over X) : (ℱ₀).obj.obj (op T) :=
  (frameSheafObjEquiv (𝟙_ (X).Modules) T).symm (Iso.refl _)

private theorem unitFrame_map {T T' : Over X} (f : T ⟶ T') :
    (ℱ₀).obj.map f.op (unitFrame T') = unitFrame T := by
  apply (frameSheafObjEquiv (𝟙_ (X).Modules) T).injective
  apply Iso.ext
  refine (frameSheafObjEquiv_map_hom (𝟙_ (X).Modules) f (unitFrame T')).trans ?_
  rw [unitFrame, unitFrame, Equiv.apply_symm_apply, Equiv.apply_symm_apply]
  exact Pseudofunctor.pullHom_id_self _ _ _ _

/-- Pairing a frame of 𝒪(1) with a frame of 𝒪(−1) by multiplying the sections. -/
private def pairFrames (T : Over X) (e : (ℱ).obj.obj (op T)) (e' : (ℱ⁻).obj.obj (op T)) :
    (ℱ₀).obj.obj (op T) :=
  frameMapOfIso twistingPairing T ((frameSheafTensor L L⁻ hfpqc).hom.app (op T) (e, e'))

private theorem pairFrames_map {T T' : Over X} (f : T ⟶ T')
    (e : (ℱ).obj.obj (op T')) (e' : (ℱ⁻).obj.obj (op T')) :
    (ℱ₀).obj.map f.op (pairFrames T' e e') =
      pairFrames T ((ℱ).obj.map f.op e) ((ℱ⁻).obj.map f.op e') := by
  rw [pairFrames, frameSheaf_map_frameMapOfIso]
  let z : (ℱ ⊗ ℱ⁻).obj.obj (op T') := (e, e')
  have h := congrArg (fun a : (ℱ ⊗ ℱ⁻).obj.obj (op T') ⟶
    (frameSheaf (L ⊗ L⁻) hfpqc).obj.obj (op T) ↦ a z)
    ((frameSheafTensor L L⁻ hfpqc).hom.naturality f.op)
  exact congrArg (frameMapOfIso twistingPairing T) h.symm

private theorem pairFrames_smul_left (T : Over X) (g : (ℋ).obj.obj (op T))
    (e : (ℱ).obj.obj (op T)) (e' : (ℱ⁻).obj.obj (op T)) :
    pairFrames T (g • e) e' = g • pairFrames T e e' := by
  rw [pairFrames, frameSheafTensor_hom_app_smul_left, frameMapOfIso_smul]
  rfl

private theorem pairFrames_smul_right (T : Over X) (g : (ℋ).obj.obj (op T))
    (e : (ℱ).obj.obj (op T)) (e' : (ℱ⁻).obj.obj (op T)) :
    pairFrames T e (g • e') = g • pairFrames T e e' := by
  rw [pairFrames, frameSheafTensor_hom_app_smul_right, frameMapOfIso_smul]
  rfl

private theorem nonempty_frames_iff_class (T : Over X) (n : ℤ) :
    Nonempty ((frameSheaf (Proj.twistingSheaf 𝒜 n) hfpqc).obj.obj (op T)) ↔
      LineBundleClass.pullback T.hom (projectiveLine.twistingSheafClass ℂ n) = 1 := by
  rw [nonempty_frameSheaf_obj_iff, projectiveLine.twistingSheafClass_eq_mk,
    LineBundleClass.pullback_mk, LineBundleClass.mk_eq_one_iff]
  exact ⟨fun ⟨e⟩ ↦ ⟨e.symm⟩, fun ⟨e⟩ ↦ ⟨e.symm⟩⟩

private theorem nonempty_minusFrames_iff (T : Over X) :
    Nonempty ((ℱ⁻).obj.obj (op T)) ↔ Nonempty ((ℱ).obj.obj (op T)) := by
  rw [nonempty_frames_iff_class T (-1), nonempty_frames_iff_class T 1]
  simp only [projectiveLine.twistingSheafClass_eq_mk]
  rw [projectiveLine.lineBundleClass_twistingSheaf_eq_zpow ℂ (-1), zpow_neg_one,
    LineBundleClass.pullback_inv, inv_eq_one]

private theorem existsUnique_frame_eq_unitFrame {M : (X).Modules} [M.IsQuasicoherent]
    (T : Over X)
    (φ : (frameSheaf M hfpqc).obj.obj (op T) → (ℱ₀).obj.obj (op T))
    (hφ : ∀ (g : (ℋ).obj.obj (op T)) e, φ (g • e) = g • φ e)
    (e₀ : (frameSheaf M hfpqc).obj.obj (op T)) : ∃! e, φ e = unitFrame T := by
  obtain ⟨g, hg, huniq⟩ :=
    Scheme.Modules.existsUnique_smul_eq (𝟙_ (X).Modules) T (φ e₀) (unitFrame T)
  refine ⟨g • e₀, (hφ g e₀).trans hg, fun e he ↦ ?_⟩
  obtain ⟨g', hg', _⟩ := Scheme.Modules.existsUnique_smul_eq M T e₀ e
  have h : g' • φ e₀ = unitFrame T := (hφ g' e₀).symm.trans ((congrArg φ hg').trans he)
  exact hg'.symm.trans (congrArg (· • e₀) (huniq g' h))

private theorem existsUnique_pairFrames_right (T : Over X) (e : (ℱ).obj.obj (op T)) :
    ∃! e' : (ℱ⁻).obj.obj (op T), pairFrames T e e' = unitFrame T := by
  obtain ⟨e₀⟩ := (nonempty_minusFrames_iff T).mpr ⟨e⟩
  exact existsUnique_frame_eq_unitFrame T (pairFrames T e)
    (fun g e' ↦ pairFrames_smul_right T g e e') e₀

private theorem existsUnique_pairFrames_left (T : Over X) (e' : (ℱ⁻).obj.obj (op T)) :
    ∃! e : (ℱ).obj.obj (op T), pairFrames T e e' = unitFrame T := by
  obtain ⟨e₀⟩ := (nonempty_minusFrames_iff T).mp ⟨e'⟩
  exact existsUnique_frame_eq_unitFrame T (fun e ↦ pairFrames T e e')
    (fun g e ↦ pairFrames_smul_left T g e e') e₀

/-- A frame of 𝒪(1) determines the unique complementary frame of 𝒪(−1) whose product with it
is the identity frame of 𝒪. -/
private def complementaryFrameEquiv (T : Over X) :
    (ℱ).obj.obj (op T) ≃ (ℱ⁻).obj.obj (op T) where
  toFun e := (existsUnique_pairFrames_right T e).choose
  invFun e' := (existsUnique_pairFrames_left T e').choose
  left_inv e := (existsUnique_pairFrames_left T (existsUnique_pairFrames_right T e).choose).unique
    (existsUnique_pairFrames_left T _).choose_spec.1
    (existsUnique_pairFrames_right T e).choose_spec.1
  right_inv e' :=
    (existsUnique_pairFrames_right T (existsUnique_pairFrames_left T e').choose).unique
      (existsUnique_pairFrames_right T _).choose_spec.1
      (existsUnique_pairFrames_left T e').choose_spec.1

/-- Complementary frames identify the underlying frame sheaves of 𝒪(1) and 𝒪(−1). -/
def projectiveLineComplementaryFrameIso : ℱ ≅ ℱ⁻ :=
  ObjectProperty.isoMk _ (NatIso.ofComponents (fun T ↦ (complementaryFrameEquiv T.unop).toIso) (by
    intro T T' f
    ext e
    change complementaryFrameEquiv T'.unop ((ℱ).obj.map f e) =
      (ℱ⁻).obj.map f (complementaryFrameEquiv T.unop e)
    apply (existsUnique_pairFrames_right T'.unop ((ℱ).obj.map f e)).unique
    · exact (existsUnique_pairFrames_right T'.unop _).choose_spec.1
    · exact (pairFrames_map f.unop e (complementaryFrameEquiv T.unop e)).symm.trans
        ((congrArg ((ℱ₀).obj.map f) (existsUnique_pairFrames_right T.unop e).choose_spec.1).trans
          (unitFrame_map f.unop))))

/-- The underlying sheaf of points of the punctured plane over the projective line is also the
frame sheaf of 𝒪(−1), that is, its sheaf of nowhere-vanishing sections. -/
def puncturedPlaneMinusFrameRepresentation : (ℱ⁻).obj.RepresentableBy puncturedPlaneOver :=
  puncturedPlaneFrameRepresentation.ofIso
    ((sheafToPresheaf (𝒥) (Type 0)).mapIso projectiveLineComplementaryFrameIso)

/-- Points of the punctured plane over any scheme over the projective line correspond to
nowhere-vanishing global sections of the pullback of 𝒪(−1). -/
def puncturedPlaneNowhereVanishingSectionEquiv (T : Over X) :
    (T ⟶ puncturedPlaneOver) ≃ {s : Γ((pullback T.hom).obj L⁻, ⊤) //
      ((pullback T.hom).obj L⁻).nonvanishingLocus s = ⊤} :=
  puncturedPlaneMinusFrameRepresentation.homEquiv.trans
    ((frameSheafObjEquiv L⁻ T).trans ((Iso.isoCongrLeft (pullbackObjUnitIso T.hom)).trans
      (nowhereVanishingFrameEquiv ((pullback T.hom).obj L⁻))))

private theorem puncturedPlaneNowhereVanishingSectionEquiv_val (T : Over X)
    (q : T ⟶ puncturedPlaneOver) :
    (puncturedPlaneNowhereVanishingSectionEquiv T q).val =
      ((pullback T.hom).obj L⁻).unitHomEquivTop ((pullbackObjUnitIso T.hom).inv ≫
        (frameSheafObjEquiv L⁻ T (puncturedPlaneMinusFrameRepresentation.homEquiv q)).hom) := by
  change ((pullback T.hom).obj L⁻).unitHomEquivTop (_ ≫ (_ ≫ 𝟙 _)) = _
  exact congrArg ((pullback T.hom).obj L⁻).unitHomEquivTop
    (congrArg ((pullbackObjUnitIso T.hom).inv ≫ ·) (Category.comp_id _))

/-- The correspondence with nowhere-vanishing sections of 𝒪(−1) commutes with pullback of test
schemes, using the composition and congruence isomorphisms of pullback. -/
theorem puncturedPlaneNowhereVanishingSectionEquiv_map {T T' : Over X} (f : T ⟶ T')
    (q : T' ⟶ puncturedPlaneOver) :
    (puncturedPlaneNowhereVanishingSectionEquiv T (f ≫ q)).val =
      ((pullbackComp f.left T'.hom ≪≫ pullbackCongr (Over.w f)).hom.app L⁻).app ⊤
        (f.left.pullbackSections ((pullback T'.hom).obj L⁻) ⊤
          (puncturedPlaneNowhereVanishingSectionEquiv T' q).val) := by
  let M := (pullback T.hom).obj L⁻
  let M' := (pullback T'.hom).obj L⁻
  let e := frameSheafObjEquiv L⁻ T (puncturedPlaneMinusFrameRepresentation.homEquiv (f ≫ q))
  let e' := frameSheafObjEquiv L⁻ T' (puncturedPlaneMinusFrameRepresentation.homEquiv q)
  let c := pullbackComp f.left T'.hom ≪≫ pullbackCongr (Over.w f)
  have he : e.hom = c.inv.app (𝟙_ (X).Modules) ≫ (pullback f.left).map e'.hom ≫ c.hom.app L⁻ := by
    have h := congrArg (fun z ↦ (frameSheafObjEquiv L⁻ T z).hom)
      (puncturedPlaneMinusFrameRepresentation.homEquiv_comp f q)
    refine h.trans ((frameSheafObjEquiv_map_hom L⁻ f _).trans ?_)
    exact (TauCeti.AlgebraicGeometry.Descent.modulesPseudofunctor_pullHom e'.hom f.left
      T.hom T.hom (Over.w f) (Over.w f)).trans (by
        simp only [c, Iso.trans_hom, Iso.trans_inv, NatTrans.comp_app, Category.assoc]
        rfl)
  have ha : (pullbackObjUnitIso T.hom).inv ≫ e.hom = (pullbackObjUnitIso f.left).inv ≫
      (pullback f.left).map ((pullbackObjUnitIso T'.hom).inv ≫ e'.hom) ≫ c.hom.app L⁻ := by
    have hu : (pullbackObjUnitIso T.hom).inv = (pullbackObjUnitIso f.left).inv ≫
        (pullback f.left).map (pullbackObjUnitIso T'.hom).inv ≫ c.hom.app (𝟙_ (X).Modules) :=
      (pullbackObjUnitIso_inv_comp_congr f.left T'.hom (Over.w f)).symm
    calc
      _ = ((pullbackObjUnitIso f.left).inv ≫
          (pullback f.left).map (pullbackObjUnitIso T'.hom).inv ≫ c.hom.app (𝟙_ (X).Modules)) ≫
          (c.inv.app (𝟙_ (X).Modules) ≫ (pullback f.left).map e'.hom ≫ c.hom.app L⁻) :=
        congrArg₂ (· ≫ ·) hu he
      _ = _ := by
        simp only [Category.assoc, Iso.hom_inv_id_app_assoc]
        exact congrArg ((pullbackObjUnitIso f.left).inv ≫ ·) ((Category.assoc _ _ _).symm.trans
          (congrArg (· ≫ c.hom.app L⁻) ((pullback f.left).map_comp
            (pullbackObjUnitIso T'.hom).inv e'.hom).symm))
  let v := (puncturedPlaneNowhereVanishingSectionEquiv T' q).val
  have hv : (pullbackObjUnitIso T'.hom).inv ≫ e'.hom = M'.unitHomEquivTop.symm v :=
    M'.unitHomEquivTop.symm_apply_eq.mpr
      (puncturedPlaneNowhereVanishingSectionEquiv_val T' q) |>.symm
  let N := (pullback f.left).obj M'
  let w := f.left.pullbackSections M' ⊤ v
  have hw : (pullbackObjUnitIso f.left).inv ≫ (pullback f.left).map (M'.unitHomEquivTop.symm v) =
      N.unitHomEquivTop.symm w :=
    (Scheme.Modules.unitHomEquivTop_symm_pullbackSections f.left M' v).symm
  calc
    _ = M.unitHomEquivTop ((pullbackObjUnitIso T.hom).inv ≫ e.hom) :=
      puncturedPlaneNowhereVanishingSectionEquiv_val T (f ≫ q)
    _ = M.unitHomEquivTop ((pullbackObjUnitIso f.left).inv ≫
        (pullback f.left).map (M'.unitHomEquivTop.symm v) ≫ c.hom.app L⁻) :=
      congrArg M.unitHomEquivTop (ha.trans (congrArg (fun a ↦ (pullbackObjUnitIso f.left).inv ≫
        (pullback f.left).map a ≫ c.hom.app L⁻) hv))
    _ = M.unitHomEquivTop (N.unitHomEquivTop.symm w ≫ c.hom.app L⁻) :=
      congrArg M.unitHomEquivTop ((Category.assoc _ _ _).symm.trans
        (congrArg (· ≫ c.hom.app L⁻) hw))
    _ = _ := (N.unitHomEquivTop_comp _ _).trans
      (congrArg ((c.hom.app L⁻).app ⊤) (N.unitHomEquivTop.apply_symm_apply w))

/-- The punctured-plane projection has no global section. Such a section would give a
nowhere-vanishing section of 𝒪(−1) on the projective line. -/
theorem puncturedPlaneProjection_no_section :
    ¬ ∃ s : X ⟶ (P).left, s ≫ puncturedPlaneProjection = 𝟙 X := by
  rintro ⟨s, hs⟩
  let T := Over.mk (𝟙 X)
  let f : T ⟶ puncturedPlaneOver := Over.homMk s hs
  let e := frameSheafObjEquiv L⁻ T (puncturedPlaneMinusFrameRepresentation.homEquiv f)
  let a : 𝟙_ (X).Modules ≅ L⁻ := (pullbackObjUnitIso (𝟙 X)).symm ≪≫ e ≪≫ (pullbackId X).app L⁻
  let t : Γ(L⁻, ⊤) := a.hom.app ⊤ (1 : Γ(X, ⊤))
  have ht := TauCeti.SymmetricAlgebra.twistingSheaf_top_eq_zero_of_neg (by decide : (-1 : ℤ) < 0)
    (Pi.basisFun ℂ (Fin 2)) t
  have h : a.inv.app ⊤ t = (1 : Γ(X, ⊤)) := a.modules_hom_inv_id_app_apply ⊤ _
  rw [ht, map_zero] at h
  have : Nontrivial Γ(X, ⊤) :=
    (projectiveLine.polynomialChartι ℂ (0 : Fin 2)).appTop.hom.domain_nontrivial
  exact (zero_ne_one : (0 : Γ(X, ⊤)) ≠ 1) h

/-- The class of the punctured-plane torsor is nontrivial. -/
theorem puncturedPlaneTorsor_ne_one :
    letI := puncturedPlaneScalingAction
    Sheaf.NonabelianH1.mk puncturedPlane_isTorsor.toTorsor ≠ 1 := by
  let := puncturedPlaneScalingAction
  intro h
  exact puncturedPlaneProjection_no_section
    ((TauCeti.GroupScheme.mk_toTorsor_eq_one_iff puncturedPlane_isTorsor).mp h)

/-- **The punctured-plane torsor over ℂ.** The map from 𝔸² ∖ {0} to ℙ¹ sends the vector to its
homogeneous coordinates, lies over ℂ, and pulls each standard chart back to the locus where the
corresponding coordinate is invertible. The action of 𝔾ₘ is simultaneous multiplication of the
two coordinates by a unit. For this action the punctured plane is an fppf torsor, so the map
(t, v) ↦ (tv, v) from 𝔾ₘ × (𝔸² ∖ {0}) to the fibre product over ℙ¹ is an isomorphism. The two
standard affine charts have sections with coordinates (1, x) in the order of their respective
chart coordinates, and the affine coordinate of the projection satisfies the coordinate-ratio
formula on each chart.

This torsor is the frame torsor of 𝒪(1) for the convention that t acts on a frame φ by
φ ∘ t⁻¹: the inverse frame evaluates the coordinate sections to the components of v. In the
usual description of 𝒪(1) as the dual of the tautological line, the frame at a complex vector v
sends 1 to the form on ℂv whose value at v is 1. Its underlying sheaf of points is also the frame
sheaf of 𝒪(−1), the tautological line. The sections over a test scheme are the nowhere-vanishing
sections of the pullback of 𝒪(−1), with the correspondence commuting with pullback. On ℙ¹ itself
this sheaf has no section, since all global sections of 𝒪(−1) are zero. The torsor thus has no
global section and its class in nonabelian H¹ is not the trivial class.

This is a concrete example of the principal bundles used in [GLC1] (`arXiv:2405.03599v3`),
§§1.1.1 and 1.3.1. -/
theorem isTorsor_puncturedPlane_projectiveLine :
    letI := puncturedPlaneScalingAction
    (𝒥).IsTorsor G puncturedPlaneOver ∧
    puncturedPlaneProjection ≫ πX = (P).hom ∧
    (∀ i, puncturedPlaneProjection ⁻¹ᵁ D[i] = (P).left.basicOpen (puncturedPlaneCoordinate i)) ∧
    (∀ (T : Over X) (f : T ⟶ puncturedPlaneOver) (i : Fin 2)
      (hi : ⊤ ≤ T.hom ⁻¹ᵁ D[i]),
      f.left.appTop (puncturedPlaneCoordinate i.rev) =
        T.hom.appLE D[i] ⊤ hi (projectiveLine.affineCoordinate ℂ i) *
          f.left.appTop (puncturedPlaneCoordinate i)) ∧
    (∀ (T : Over X) (g : T ⟶ (G).X) (f : T ⟶ puncturedPlaneOver) (i : Fin 2),
      (g • f).left.appTop (puncturedPlaneCoordinate i) =
        (TauCeti.GroupScheme.Gm.pointsMulEquiv T g : Γ(T.left, ⊤)ˣ) *
          f.left.appTop (puncturedPlaneCoordinate i)) ∧
    (∀ i : Fin 2, ∃ s : Spec (.of (Polynomial ℂ)) ⟶ (P).left,
      s ≫ puncturedPlaneProjection = projectiveLine.polynomialChartι ℂ i ∧
      s.appTop (puncturedPlaneCoordinate i) = 1 ∧
      s.appTop (puncturedPlaneCoordinate i.rev) =
        (Scheme.ΓSpecIso (.of (Polynomial ℂ))).inv Polynomial.X) ∧
    Nonempty (puncturedPlane_isTorsor.toTorsor ≅ projectiveLineFrameTorsor) ∧
    (∀ (T : Over X) (f : T ⟶ puncturedPlaneOver) (i : Fin 2),
      frameCoordinates T (puncturedPlaneFrameRepresentation.homEquiv f) i =
        f.left.appTop (puncturedPlaneCoordinate i)) ∧
    Nonempty ((ℱ⁻).obj.RepresentableBy puncturedPlaneOver) ∧
    (∀ T : Over X, Nonempty ((T ⟶ puncturedPlaneOver) ≃ {s : Γ((pullback T.hom).obj L⁻, ⊤) //
      ((pullback T.hom).obj L⁻).nonvanishingLocus s = ⊤})) ∧
    (∀ (T T' : Over X) (f : T ⟶ T') (q : T' ⟶ puncturedPlaneOver),
      (puncturedPlaneNowhereVanishingSectionEquiv T (f ≫ q)).val =
        ((pullbackComp f.left T'.hom ≪≫ pullbackCongr (Over.w f)).hom.app L⁻).app ⊤
          (f.left.pullbackSections ((pullback T'.hom).obj L⁻) ⊤
            (puncturedPlaneNowhereVanishingSectionEquiv T' q).val)) ∧
    (∀ s : Γ(L⁻, ⊤), s = 0) ∧
    (¬ ∃ s : X ⟶ (P).left, s ≫ puncturedPlaneProjection = 𝟙 X) ∧
    Sheaf.NonabelianH1.mk puncturedPlane_isTorsor.toTorsor ≠ 1 := by
  let := puncturedPlaneScalingAction
  exact ⟨puncturedPlane_isTorsor, puncturedPlaneProjection_over,
    puncturedPlaneProjection_preimage_chart,
    fun T f i hi ↦ puncturedPlaneProjection_ratio T f i hi,
    fun _ g f i ↦ puncturedPlaneScalingAction_coordinate g f i, exists_puncturedPlane_section_chart,
    ⟨puncturedPlaneTorsorIso⟩, fun _ f i ↦ puncturedPlaneFrameRepresentation_coordinate f i,
    ⟨puncturedPlaneMinusFrameRepresentation⟩,
    fun T ↦ ⟨puncturedPlaneNowhereVanishingSectionEquiv T⟩,
    fun _ _ f q ↦ puncturedPlaneNowhereVanishingSectionEquiv_map f q,
    TauCeti.SymmetricAlgebra.twistingSheaf_top_eq_zero_of_neg (by decide : (-1 : ℤ) < 0)
      (Pi.basisFun ℂ (Fin 2)), puncturedPlaneProjection_no_section, puncturedPlaneTorsor_ne_one⟩

end GLCinLean.Examples
