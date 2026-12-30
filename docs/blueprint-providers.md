# Provider record

## Snapshot

Read on 2026-12-21. The last full comparison with the plan covers the audited revision below. Use the scan of main to avoid doing work twice. A declaration can replace a roadmap node only at the pin, after the interface and meaning checks in `prompts/guide-plan.md`.

| Source | Revision |
|---|---|
| Mathlib, Lean `v4.38.0-rc2` | `3b556f815b813d7d43e156c4ffc2c07abb413ce0` |
| Tau Ceti, pinned | `ab545a05a8f149e6a5c012f878b38163c490dc31` |
| Tau Ceti, last full audit | `234714a1a489a8e5fb9e014c0882eb7973da31ee` |
| Tau Ceti main, declaration scan | `0325f1d96e0a2e63a9b1b5d55c3a775363d3398a` |
| TauCetiRoadmap main, last compared | `8c9484b1fba15fad1f1d86c9c107200621e78e59` |

Tau Ceti contributions go through the Worker from `WHY-Op109/TauCeti`. See `STATUS.md` for the installed revision and local correction. Contributions advance an accepted target or a genuine prerequisite. If the review declines, restricts or changes a prerequisite, follow `prompts/task-change.md`.

## Upstream declarations the plan uses

Run `python3 tools/check-upstream-names.py` from the repository root. It reads the following index and the plan files in `plans/` and `plans-proof/`. Each module in parentheses applies to every name on its line. The check finds names in the pinned sources. For hypotheses, universes and the part used, read the declaration and the node's `desc`.

### Mathlib.Algebra

- `FGModuleCat` (`Mathlib.Algebra.Category.FGModuleCat.Basic`)
- `ModuleCat.equivalenceSemimoduleCat` (`Mathlib.Algebra.Category.ModuleCat.Basic`)
- `SheafOfModules` (`Mathlib.Algebra.Category.ModuleCat.Sheaf`)
- `SheafOfModules.IsQuasicoherent` (`Mathlib.Algebra.Category.ModuleCat.Sheaf.Quasicoherent`)
- `CharZero` (`Mathlib.Algebra.CharZero.Defs`)
- `Field` (`Mathlib.Algebra.Field.Defs`)
- `DerivedCategory`, `HasDerivedCategory.standard` (`Mathlib.Algebra.Homology.DerivedCategory.Basic`)
- `DerivedCategory.TStructure.t` (`Mathlib.Algebra.Homology.DerivedCategory.TStructure`)
- `CochainComplex` (`Mathlib.Algebra.Homology.HomologicalComplex`)
- `LieAlgebra.ofTwoCocycle` (`Mathlib.Algebra.Lie.Extension`)
- `killingForm` (`Mathlib.Algebra.Lie.TraceForm`)

### Mathlib.AlgebraicGeometry

- `AlgebraicGeometry.Scheme.Modules` (`Mathlib.AlgebraicGeometry.Modules.Sheaf`)
- `AlgebraicGeometry.Scheme.Modules.isQuasicoherent_restrictFunctor` (`Mathlib.AlgebraicGeometry.Modules.Tilde`)
- `AlgebraicGeometry.IsProper` (`Mathlib.AlgebraicGeometry.Morphisms.Proper`)
- `AlgebraicGeometry.QuasiCompact` (`Mathlib.AlgebraicGeometry.Morphisms.QuasiCompact`)
- `AlgebraicGeometry.QuasiSeparated` (`Mathlib.AlgebraicGeometry.Morphisms.QuasiSeparated`)
- `AlgebraicGeometry.SmoothOfRelativeDimension` (`Mathlib.AlgebraicGeometry.Morphisms.Smooth`)
- `AlgebraicGeometry.Scheme.IsQuasiAffine.of_isImmersion` (`Mathlib.AlgebraicGeometry.QuasiAffine`)
- `AlgebraicGeometry.Scheme`, `AlgebraicGeometry.Spec` (`Mathlib.AlgebraicGeometry.Scheme`)
- `AlgebraicGeometry.Scheme.smallEtaleTopology` (`Mathlib.AlgebraicGeometry.Sites.Etale`)

### Mathlib.AlgebraicTopology

- `SSet.Quasicategory` (`Mathlib.AlgebraicTopology.Quasicategory.Basic`)
- `SSet.QCat` (`Mathlib.AlgebraicTopology.Quasicategory.StrictBicategory`)
- `SSet.uliftFunctor` (`Mathlib.AlgebraicTopology.SimplicialSet.Basic`)
- `SSet.Finite` (`Mathlib.AlgebraicTopology.SimplicialSet.Finite`)

### Mathlib.CategoryTheory

- `CategoryTheory.Abelian.hasFiniteBiproducts` (`Mathlib.CategoryTheory.Abelian.Basic`)
- `CategoryTheory.IsGrothendieckAbelian` (`Mathlib.CategoryTheory.Abelian.GrothendieckCategory.Basic`)
- `CategoryTheory.Pseudofunctor.StrongTrans` (`Mathlib.CategoryTheory.Bicategory.NaturalTransformation.Pseudo`)
- `CategoryTheory.EnrichedCategory`, `CategoryTheory.EnrichedFunctor` (`Mathlib.CategoryTheory.Enriched.Basic`)
- `CategoryTheory.EssentiallySmall` (`Mathlib.CategoryTheory.EssentiallySmall`)
- `CategoryTheory.Functor.Braided` (`Mathlib.CategoryTheory.Monoidal.Braided.Basic`)
- `CategoryTheory.MonoidalCategory` (`Mathlib.CategoryTheory.Monoidal.Category`)
- `CategoryTheory.ExactPairing`, `CategoryTheory.RigidCategory` (`Mathlib.CategoryTheory.Monoidal.Rigid.Basic`)
- `CategoryTheory.ObjectProperty.fullSymmetricSubcategory` (`Mathlib.CategoryTheory.Monoidal.Subcategory`)
- `CategoryTheory.Simple` (`Mathlib.CategoryTheory.Simple`)
- `CategoryTheory.Pseudofunctor.IsStack` (`Mathlib.CategoryTheory.Sites.Descent.IsStack`)
- `CategoryTheory.Sheaf.H` (`Mathlib.CategoryTheory.Sites.SheafCohomology.Basic`)
- `CategoryTheory.Triangulated.TStructure`, `CategoryTheory.Triangulated.TStructure.plus` (`Mathlib.CategoryTheory.Triangulated.TStructure.Basic`)
- `CategoryTheory.ObjectProperty.HasInducedTStructure` (`Mathlib.CategoryTheory.Triangulated.TStructure.Induced`)

### Mathlib.FieldTheory

- `IsAlgClosed` (`Mathlib.FieldTheory.IsAlgClosed.Basic`)

### Mathlib.GroupTheory

- `CoxeterSystem.length` (`Mathlib.GroupTheory.Coxeter.Length`)

### Mathlib.LinearAlgebra

- `Module.Dual.baseChange` (`Mathlib.LinearAlgebra.Dual.BaseChange`)
- `RootPairing.Base`, `RootPairing.Base.flip` (`Mathlib.LinearAlgebra.RootSystem.Base`)
- `RootDatum`, `RootPairing`, `RootPairing.flip` (`Mathlib.LinearAlgebra.RootSystem.Defs`)
- `RootPairing.Equiv` (`Mathlib.LinearAlgebra.RootSystem.Hom`)

### Mathlib.RingTheory

- `IsSemisimpleModule` (`Mathlib.RingTheory.SimpleModule.Basic`)
- `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete` (`Mathlib.RingTheory.Smooth.AdicCompletion`)

### Mathlib.Topology

- `ConnectedSpace` (`Mathlib.Topology.Connected.Basic`)
- `TopCat.Sheaf` (`Mathlib.Topology.Sheaves.Sheaf`)

### TauCeti.Algebra

- `TauCeti.AdditiveGroup.tensorPointsMulEquiv` (`TauCeti.Algebra.AlgebraicGroup.AdditiveGroup.TensorPoints`)
- `TauCeti.DynkinType.ChevalleyDatum.simpleRootCoordinate` (`TauCeti.Algebra.AlgebraicGroup.Chevalley.Positive.SimpleCoordinates`)
- `TauCeti.DynkinType.ChevalleyDatum.isClosedImmersion_rootProduct_of_degree` (`TauCeti.Algebra.AlgebraicGroup.Chevalley.Root.Product.ClosedImmersion`)
- `TauCeti.GrpObj.Action.coordinateHopfAlgebra` (`TauCeti.Algebra.AlgebraicGroup.CommHopfAlgCat.SemidirectProduct`)
- `TauCeti.HopfAlgebra.congruenceSubgroup`, `TauCeti.HopfAlgebra.congruenceSubgroup_le_comap_mapDomain` (`TauCeti.Algebra.AlgebraicGroup.CongruenceSubgroup.Basic`)
- `TauCeti.HopfAlgebra.congruenceQuotientEquiv` (`TauCeti.Algebra.AlgebraicGroup.CongruenceSubgroup.Quotient`)
- `TauCeti.geometricallyConnectedCommHopfAlgProperty.of_connectedSpace` (`TauCeti.Algebra.AlgebraicGroup.Connected.BaseChange`)
- `TauCeti.geometricallyConnectedCommHopfAlgProperty` (`TauCeti.Algebra.AlgebraicGroup.Connected.CommHopfAlgCat`)
- `IsIdempotentElem.exists_isHopfSubalgebra_finiteDimensional_mem` (`TauCeti.Algebra.AlgebraicGroup.Connected.HopfSubalgebra`)
- `TauCeti.CommHopfAlgCat.derivedGroupScheme` (`TauCeti.Algebra.AlgebraicGroup.Derived.Basic`)
- `BialgHom.lieSubalgebra_parabolicDefiningHopfIdeal_toSubmodule`, `BialgHom.lieSubalgebra_unipotentDefiningHopfIdeal_toSubmodule`, `BialgHom.lieSubalgebra_leviDefiningHopfIdeal_toSubmodule` (`TauCeti.Algebra.AlgebraicGroup.Dynamic.Tangent.Weights`)
- `TauCeti.FiniteTypeCommHopfAlgCat` (`TauCeti.Algebra.AlgebraicGroup.FiniteType.CommHopfAlgCat`)
- `CommHopfAlgCat.fppfHomogeneousQuotient` (`TauCeti.Algebra.AlgebraicGroup.Fppf.Quotient.Homogeneous.Basic`)
- `AlgHom.mapValue` (`TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints`)
- `TauCeti.GeneralLinear.standardPinning` (`TauCeti.Algebra.AlgebraicGroup.GeneralLinear.Pinning.Basic`)
- `TauCeti.HopfAlgebra.loopGroup` (`TauCeti.Algebra.AlgebraicGroup.LoopGroup.Basic`)
- `TauCeti.HopfAlgebra.loopSemidirectProduct`, `TauCeti.HopfAlgebra.positiveLoopSemidirectProduct` (`TauCeti.Algebra.AlgebraicGroup.LoopGroup.CoordinateAction.SemidirectProduct`)
- `TauCeti.AdditiveGroup.mem_poleBoundedLoops_ι_sq_iff`, `TauCeti.AdditiveGroup.not_isReduced_poleBoundedAlgebra_ι_sq`, `TauCeti.AdditiveGroup.poleBoundedLoopsEquivLattice` (`TauCeti.Algebra.AlgebraicGroup.LoopGroup.PoleBounded.AdditiveGroup`)
- `TauCeti.HopfAlgebra.exists_isClosedImmersion_comp_poleBoundedSchemeToLoop`, `TauCeti.HopfAlgebra.isClosedImmersion_poleBoundedScheme_map_left`, `TauCeti.HopfAlgebra.poleBoundedCoconeIsColimit` (`TauCeti.Algebra.AlgebraicGroup.LoopGroup.PoleBounded.IndAffine`)
- `TauCeti.HopfAlgebra.positiveLoopPreimage` (`TauCeti.Algebra.AlgebraicGroup.LoopGroup.Preimage`)
- `TauCeti.Pinning`, `TauCeti.Pinning.rootVector`, `TauCeti.SplitMaximalTorus.IsPositiveRoot`, `TauCeti.SplitMaximalTorus.IsSimpleRoot` (`TauCeti.Algebra.AlgebraicGroup.Pinning.Basic`)
- `TauCeti.Pinning.comapOfIso` (`TauCeti.Algebra.AlgebraicGroup.Pinning.Isomorphism`)
- `TauCeti.HopfAlgebra.pointsFunctor` (`TauCeti.Algebra.AlgebraicGroup.PointsFunctor`)
- `TauCeti.ReductiveCommHopfAlgCat` (`TauCeti.Algebra.AlgebraicGroup.Reductive.Basic`)
- `TauCeti.reductiveCommHopfAlgProperty.isZero_cohomology_succ` (`TauCeti.Algebra.AlgebraicGroup.Reductive.Cohomology`)
- `TauCeti.Comodule.isCompletelyReducible_of_reductive`, `TauCeti.reductiveCommHopfAlgProperty_iff_linearlyReductive` (`TauCeti.Algebra.AlgebraicGroup.Reductive.CompleteReducibility`)
- `TauCeti.reductiveCommHopfAlgProperty_of_isFaithful_of_isCompletelyReducible` (`TauCeti.Algebra.AlgebraicGroup.Reductive.Faithful`)
- `TauCeti.CommHopfAlgCat.IsShortExact.correctedVectorSection` (`TauCeti.Algebra.AlgebraicGroup.Representation.PointsAction.VectorExtension`)
- `TauCeti.Tannaka.fiberFunctorTensorAutFunctorIso`, `TauCeti.Tannaka.pointsFunctorIsoFiberFunctorTensorAutFunctor` (`TauCeti.Algebra.AlgebraicGroup.Representation.Tannaka.FiberFunctor`)
- `TauCeti.Tannaka.bialgHomOfFunctor` (`TauCeti.Algebra.AlgebraicGroup.Representation.Tannaka.Functoriality`)
- `TauCeti.Tannaka.pointsFunctorIsoTensorAutFunctor` (`TauCeti.Algebra.AlgebraicGroup.Representation.Tannaka.GroupFunctor`)
- `TauCeti.simplyConnectedSemisimpleCommHopfAlgProperty` (`TauCeti.Algebra.AlgebraicGroup.SimplyConnected.Basic`)
- `TauCeti.smoothCommHopfAlgProperty_of_charZero` (`TauCeti.Algebra.AlgebraicGroup.Smooth.CharZero`)
- `TauCeti.HopfIdeal.IsMaximalTorus.isIso_productMapOfNormal_unipotentRadical`, `TauCeti.HopfIdeal.IsMaximalTorus.exists_eq_conjugate` (`TauCeti.Algebra.AlgebraicGroup.Solvable.MaximalTorus`)
- `TauCeti.SplitMaximalTorus` (`TauCeti.Algebra.AlgebraicGroup.SplitTorus.Maximal`)
- `TauCeti.coadjointNilpotentConeIdeal` (`TauCeti.Algebra.AlgebraicGroup.Tangent.Lie.Adjoint.Coadjoint.NilpotentCone`)
- `Derivation.differential_adjointComodule` (`TauCeti.Algebra.AlgebraicGroup.Tangent.Lie.Adjoint.Differential`)
- `TauCeti.adjointInvariantPolynomials`, `TauCeti.nilpotentConeIdeal` (`TauCeti.Algebra.AlgebraicGroup.Tangent.Lie.Adjoint.NilpotentCone`)
- `IsSl2Triple.sl2GroupSchemeHom` (`TauCeti.Algebra.AlgebraicGroup.Tangent.Lie.Sl2Triple.Basic`)
- `Derivation.adjointComodule` (`TauCeti.Algebra.AlgebraicGroup.Tangent.Representation`)
- `TauCeti.FiniteTypeCommHopfAlgCat.exists_eq_conjugate_of_reducedConnectedCenter_sup_eq` (`TauCeti.Algebra.AlgebraicGroup.Unipotent.Radical.Torus.Conjugacy`)
- `TauCeti.CommHopfAlgCat.IsShortExact.regularVectorSection` (`TauCeti.Algebra.AlgebraicGroup.VectorExtension.Section`)
- `TauCeti.ComoduleAlgebra.coinvariants` (`TauCeti.Algebra.Bialgebra.ComoduleAlgebra.Basic`)
- `TauCeti.ComoduleAlgebra.gradedAlgebra` (`TauCeti.Algebra.Bialgebra.ComoduleAlgebra.Grading`)
- `AlgHom.pointAct`, `TauCeti.ComoduleAlgebra.equivNaturalAction` (`TauCeti.Algebra.Bialgebra.ComoduleAlgebra.NaturalAction`)
- `TauCeti.ComoduleAlgebra.symmetricAlgebra` (`TauCeti.Algebra.Bialgebra.ComoduleAlgebra.SymmetricAlgebra`)
- `SheafOfModules.isRightAdjoint_pushforward_over` (`TauCeti.Algebra.Category.ModuleCat.Sheaf.ExtensionByZero`)
- `TauCeti.smoothModules` (`TauCeti.Algebra.Category.ModuleCat.Smooth.Basic`)
- `TauCeti.Comodule.convolutionActionEquiv` (`TauCeti.Algebra.Coalgebra.Comodule.Convolution.Finite`)
- `TauCeti.ComoduleCat.corestrict` (`TauCeti.Algebra.Coalgebra.Comodule.Corestrict`)
- `TauCeti.Comodule.dual` (`TauCeti.Algebra.Coalgebra.Comodule.Dual`)
- `TauCeti.Comodule.externalTensor` (`TauCeti.Algebra.Coalgebra.Comodule.ExternalTensor`)
- `TauCeti.FGComoduleCat` (`TauCeti.Algebra.Coalgebra.Comodule.Finite.Basic`)
- `TauCeti.FGComoduleCat.TensorPresentation.CoefficientCompatibility`, `TauCeti.FGComoduleCat.TensorPresentation.CoefficientCompatibility.bialgebra` (`TauCeti.Algebra.Coalgebra.Comodule.Finite.BialgebraCoherence`)
- `TauCeti.FGComoduleCat.corestrict` (`TauCeti.Algebra.Coalgebra.Comodule.Finite.Corestrict.Basic`)
- `TauCeti.TensorCoaction.comodule_eq_corestrict`, `TauCeti.TensorCoaction.equivCoalgHom` (`TauCeti.Algebra.Coalgebra.Comodule.Finite.Corestrict.ExternalTensor`)
- `TauCeti.FGComoduleCat.instMonoidalCorestrict` (`TauCeti.Algebra.Coalgebra.Comodule.Finite.Corestrict.StrongMonoidal`)
- `CoalgHom.surjective_iff_forall_exists_mono_epi` (`TauCeti.Algebra.Coalgebra.Comodule.Finite.Corestrict.Surjective`)
- `TauCeti.FGComoduleCat.externalTensorBifunctor` (`TauCeti.Algebra.Coalgebra.Comodule.Finite.ExternalTensor`)
- `TauCeti.FGComoduleCat.moduleFiberFunctor` (`TauCeti.Algebra.Coalgebra.Comodule.Finite.FiberFunctor`)
- `TauCeti.Coalgebra.isLinearlyReductive_iff_forall_nonempty_splitting` (`TauCeti.Algebra.Coalgebra.Comodule.Finite.LinearlyReductive`)
- `CategoryTheory.Functor.markedMonoidal` (`TauCeti.Algebra.Coalgebra.Comodule.Finite.MarkedMonoidalEquivalence`)
- `TauCeti.TensorCoaction.coalgHom` (`TauCeti.Algebra.Coalgebra.Comodule.Finite.RecoverTensorCoaction`)
- `CategoryTheory.Equivalence.transportedTensorCoaction` (`TauCeti.Algebra.Coalgebra.Comodule.Finite.Transported.Tensor`)
- `TauCeti.Comodule.hochschildCoface` (`TauCeti.Algebra.Coalgebra.Comodule.Hochschild.Basic`)
- `TauCeti.Comodule.leftRegularCoact` (`TauCeti.Algebra.Coalgebra.Comodule.LeftRegular`)
- `TauCeti.Coalgebra.IsLinearlyReductive`, `TauCeti.Coalgebra.IsLinearlyReductive.isCompletelyReducible` (`TauCeti.Algebra.Coalgebra.Comodule.LinearlyReductive`)
- `TauCeti.Coalgebra.IsLinearlyReductive.reynolds` (`TauCeti.Algebra.Coalgebra.Comodule.LinearlyReductive.Reynolds`)
- `DirectSum.IsInternal.monoidAlgebraComodule` (`TauCeti.Algebra.Coalgebra.Comodule.MonoidAlgebra.Internal`)
- `TauCeti.Subcomodule.exists_finite_subcomodule_mem`, `TauCeti.Subcomodule.iUnion_finiteSubcomodules_eq_univ` (`TauCeti.Algebra.Coalgebra.Subcomodule.Finite`)
- `CategoryTheory.IsGrothendieckAbelian.hasDerivedCategory` (`TauCeti.Algebra.Homology.DerivedCategory.Grothendieck`)
- `TauCeti.linearHomComplexMappingConeIso` (`TauCeti.Algebra.Homology.LinearHomComplex.MappingCone`)
- `TauCeti.linearHomComplexMappingConePrecompIso` (`TauCeti.Algebra.Homology.LinearHomComplex.MappingConePrecomp`)
- `TauCeti.hasKInjectiveResolutions_of_isGrothendieckAbelian` (`TauCeti.Algebra.Homology.ModelCategory.KInjective.Resolution`)
- `TauCeti.derivedModuleCatPreadditiveCoyonedaRingIso` (`TauCeti.Algebra.Homology.ModuleCat.DerivedCategory.Generator`)
- `TauCeti.DerivedDeRham.IsPerfect` (`TauCeti.Algebra.Homology.ModuleCat.Perfect.Basic`)
- `HomologicalComplex.isIso_homologyKunneth_of_isSplitMono_of_isSplitEpi` (`TauCeti.Algebra.Homology.Monoidal.Homology.Kunneth.Basic`)
- `TauCeti.derivedTensor` (`TauCeti.Algebra.Homology.Monoidal.KFlat.LeftDerivedTensor.Basic`)
- `CategoryTheory.Functor.isIso_mapDerivedTensorComparison_of_exists_quasiIso_isKFlat_map`, `CategoryTheory.Functor.mapDerivedTensorComparison` (`TauCeti.Algebra.Homology.Monoidal.KFlat.MapDerivedTensor.Basic`)
- `CategoryTheory.Functor.mapDerivedTensorIso`, `CategoryTheory.Functor.mapDerivedTensorIso_unique` (`TauCeti.Algebra.Homology.Monoidal.KFlat.MapDerivedTensor.Resolutions`)
- `CategoryTheory.Functor.isKFlat_mapHomologicalComplex_obj_of_projectionFormula` (`TauCeti.Algebra.Homology.Monoidal.KFlat.ProjectionFormula`)
- `CochainComplex.kFlatResolution`, `CochainComplex.kFlatResolutionFunctor` (`TauCeti.Algebra.Homology.Monoidal.KFlat.Resolution`)
- `CategoryTheory.Functor.mapCochainTensorNatIso` (`TauCeti.Algebra.Homology.Monoidal.Tensor.Map`)
- `CategoryTheory.Functor.projectionFormulaHomologicalComplexIso` (`TauCeti.Algebra.Homology.Monoidal.Tensor.ProjectionFormula`)
- `TauCeti.ConvolutionDual` (`TauCeti.Algebra.HopfAlgebra.FiniteDual.Basic`)
- `TauCeti.Coalgebra.IsLinearlyReductive.existsUnique_isLeftInvariantIntegral_and_isRightInvariantIntegral_and_map_one` (`TauCeti.Algebra.HopfAlgebra.Integral.Sweedler`)
- `TauCeti.Algebra.WeilRestriction.instHopfAlgebra` (`TauCeti.Algebra.HopfAlgebra.WeilRestriction`)
- `RootPairing.ChevalleyConstants.ofComponents` (`TauCeti.Algebra.Lie.Chevalley.Components`)
- `RootPairing.ChevalleyLieAlgebra.centerDerivedEquiv`, `RootPairing.ChevalleyLieAlgebra.derivedSeries_one_eq_span`, `RootPairing.ChevalleyLieAlgebra.mem_center_baseChange_iff` (`TauCeti.Algebra.Lie.Chevalley.Reductive`)
- `TauCeti.currentAlgebra` (`TauCeti.Algebra.Lie.Current.Basic`)
- `TauCeti.CurrentAlgebra.smoothModulesEquivalence` (`TauCeti.Algebra.Lie.Current.CompletedModules`)
- `TauCeti.CurrentAlgebra.CompletedEnveloping` (`TauCeti.Algebra.Lie.Current.Completion`)
- `TauCeti.CurrentAlgebra.twoCocycleOfBilinear` (`TauCeti.Algebra.Lie.Current.ResidueCocycle`)
- `TauCeti.CurrentAlgebra.IsSmooth` (`TauCeti.Algebra.Lie.Current.SmoothAction`)
- `LieSubalgebra.lieChevalleyRestrictionIso` (`TauCeti.Algebra.Lie.HighestWeight.ChevalleyRestriction`)
- `TauCeti.lieCartanRestriction` (`TauCeti.Algebra.Lie.Killing.CartanRestriction`)
- `RootPairing.ChevalleyLieAlgebra.antipode_kostantFormBasis`, `RootPairing.ChevalleyLieAlgebra.comul_kostantFormBasis`, `RootPairing.ChevalleyLieAlgebra.counit_kostantFormBasis`, `RootPairing.ChevalleyLieAlgebra.exists_kostantFormBialgEquiv_realization`, `RootPairing.ChevalleyLieAlgebra.kostantFormSignEquiv` (`TauCeti.Algebra.Lie.UniversalEnveloping.Kostant.Chevalley.Hopf`)
- `RootPairing.ChevalleyLieAlgebra.dividedPower_root_mul_dividedPower_root_reflectionPerm` (`TauCeti.Algebra.Lie.UniversalEnveloping.Kostant.Chevalley.OppositeRoot`)
- `RootPairing.ChevalleyLieAlgebra.rankOneKostantBasis` (`TauCeti.Algebra.Lie.UniversalEnveloping.Kostant.Chevalley.RankOne`)
- `Module.Basis.pbwKostantLatticeCoalgebra` (`TauCeti.Algebra.Lie.UniversalEnveloping.Kostant.MixedBasis.Coalgebra`)
- `Module.Basis.pbwKostantLattice_eq_kostantForm` (`TauCeti.Algebra.Lie.UniversalEnveloping.Kostant.MixedBasis.Straightening`)
- `RootPairing.ChevalleyLieAlgebra.dividedPower_root_mul_dividedPower_root_of_g2_short_pair`, `RootPairing.ChevalleyLieAlgebra.dividedPower_root_mul_dividedPower_root_of_triple_chain` (`TauCeti.Algebra.Lie.UniversalEnveloping.Kostant.RootCollection.G2`)
- `TauCeti.weightedWordSpan_eq_orderedFactorSpan` (`TauCeti.Algebra.WordFiltration.Ordered`)

### TauCeti.AlgebraicGeometry

- `TauCeti.AffineGrassmannian.iwahoriCosetFiberEquiv`, `TauCeti.AffineGrassmannian.iwahoriCosetPresheaf`, `TauCeti.AffineGrassmannian.positiveIwahoriCosetsIso` (`TauCeti.AlgebraicGeometry.AffineGrassmannian.IwahoriCoset`)
- `CommHopfAlgCat.Hom.loopGrassmannianMap`, `TauCeti.HopfAlgebra.instMulActionLoopGrassmannian`, `TauCeti.HopfAlgebra.isPullback_loopGrassmannianProjection`, `TauCeti.HopfAlgebra.isTerminalLoopGrassmannianSelf`, `TauCeti.HopfAlgebra.loopGrassmannian`, `TauCeti.HopfAlgebra.loopGrassmannianBasePoint`, `TauCeti.HopfAlgebra.loopGrassmannianProjection`, `TauCeti.HopfAlgebra.loopGrassmannianProjection_app_eq_iff` (`TauCeti.AlgebraicGeometry.AffineGrassmannian.Quotient.Basic`)
- `TauCeti.MultiplicativeGroup.loopGrassmannianProjection_app_ne_basePoint_of_one_add_single_neg_one`, `TauCeti.MultiplicativeGroup.loopGrassmannian_map_projection_app_eq_basePoint_of_map_eq_zero` (`TauCeti.AlgebraicGeometry.AffineGrassmannian.Quotient.MultiplicativeGroup`)
- `TauCeti.AffineGrassmannian.grassmannianWindowTransition` (`TauCeti.AlgebraicGeometry.AffineGrassmannian.WindowTransition`)
- `TauCeti.ComoduleAlgebra.specModObj`, `TauCeti.ComoduleAlgebra.specModObj_smul_map` (`TauCeti.AlgebraicGeometry.AffineGroupScheme.ComoduleAction`)
- `TauCeti.finiteTypeCommHopfAlgCatOpEquivFiniteTypeAffineGroupSchemeCat` (`TauCeti.AlgebraicGeometry.AffineGroupScheme.FiniteType`)
- `TauCeti.ReductiveAffineGroupSchemeCat` (`TauCeti.AlgebraicGeometry.AffineGroupScheme.Reductive.Basic`)
- `TauCeti.AlgebraicGeometry.exists_projectiveModification` (`TauCeti.AlgebraicGeometry.Chow`)
- `TauCeti.AlgebraicGeometry.cohomologyBaseChangeLinearEquiv`, `TauCeti.AlgebraicGeometry.cohomologyBaseChangeLinearEquiv_tmul` (`TauCeti.AlgebraicGeometry.Cohomology.FlatBaseChange`)
- `AlgebraicGeometry.Scheme.genus` (`TauCeti.AlgebraicGeometry.Cohomology.Genus`)
- `AlgebraicGeometry.Scheme.Hom.cohomologyOnPullback_comp` (`TauCeti.AlgebraicGeometry.Cohomology.Pullback.Comp`)
- `AlgebraicGeometry.Scheme.IsCurveOver` (`TauCeti.AlgebraicGeometry.Curves.Basic`)
- `AlgebraicGeometry.Scheme.Modules.finiteDimensional_cohomology_of_smooth`, `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_two_le_of_smooth` (`TauCeti.AlgebraicGeometry.Curves.Cohomology.Disconnected.Basic`)
- `TauCeti.AlgebraicGeometry.relativeDifferentialsResidueTraceOverGroundField`, `TauCeti.AlgebraicGeometry.relativeDifferentialsResidueTraceOverGroundField_surjective` (`TauCeti.AlgebraicGeometry.Curves.Cohomology.Trace.Basic`)
- `TauCeti.AlgebraicGeometry.InvertibleSheaf.groundFieldResidueCupPairing`, `TauCeti.AlgebraicGeometry.existsUnique_residueTraceOverGroundField_comp_cohomologyMapBaseLinear_eq` (`TauCeti.AlgebraicGeometry.Curves.Cohomology.Trace.Duality.Basic`)
- `InvertibleSheaf.high_degree_hypotheses_of_smooth` (`TauCeti.AlgebraicGeometry.Curves.Cohomology.HighDegree.Basic`)
- `LinearMap.grassmannianStableComap` (`TauCeti.AlgebraicGeometry.Grassmannian.Comap`)
- `LinearMap.grassmannianStableMap` (`TauCeti.AlgebraicGeometry.Grassmannian.Map`)
- `Module.Grassmannian.isProjectiveOver_scheme` (`TauCeti.AlgebraicGeometry.Grassmannian.Projective`)
- `Module.Grassmannian.isProjectiveOver_sigma_schemeStableLocus` (`TauCeti.AlgebraicGeometry.Grassmannian.StableLocus.Projective`)
- `Module.Grassmannian.eq_stableQuotientToScheme_iff`, `Module.Grassmannian.schemeStableLocusCoproduct`, `Module.Grassmannian.stableQuotientToScheme` (`TauCeti.AlgebraicGeometry.Grassmannian.StableLocus.VaryingRank`)
- `TauCeti.SchemeAction.toOrbit` (`TauCeti.AlgebraicGeometry.GroupAction.Orbit.Scheme`)
- `TauCeti.SchemeAction.smooth_toOrbit_of_charZero` (`TauCeti.AlgebraicGeometry.GroupAction.Orbit.Stabilizer`)
- `TauCeti.GroupScheme.classifyingStack`, `TauCeti.GroupScheme.isStack_torsorPseudofunctor`, `TauCeti.GroupScheme.torsorOverEquivalence`, `TauCeti.GroupScheme.torsorPseudofunctor` (`TauCeti.AlgebraicGeometry.GroupScheme.ClassifyingStack`)
- `CategoryTheory.Sheaf.Torsor.contractedProductScheme`, `CategoryTheory.Sheaf.Torsor.pullbackContractedProductSchemeIsoOfSection`, `TauCeti.GroupScheme.pullbackContractedProductSchemeIso`, `TauCeti.GroupScheme.pushforwardTorsor` (`TauCeti.AlgebraicGeometry.GroupScheme.ContractedProduct`)
- `TauCeti.GroupScheme.exists_isTorsor_nonempty_toTorsor_iso`, `TauCeti.GroupScheme.isEquivalence_toTorsorFunctor`, `TauCeti.GroupScheme.isTorsor_pullback_obj` (`TauCeti.AlgebraicGeometry.GroupScheme.Torsor`)
- `TauCeti.AlgebraicGeometry.InvertibleSheaf` (`TauCeti.AlgebraicGeometry.LineBundle.Basic`)
- `TauCeti.AlgebraicGeometry.LineBundleClass.inv_mk` (`TauCeti.AlgebraicGeometry.LineBundle.Class`)
- `TauCeti.AlgebraicGeometry.InvertibleSheaf.dual` (`TauCeti.AlgebraicGeometry.LineBundle.Dual`)
- `AlgebraicGeometry.Scheme.Modules.frameSheafObjEquiv_smul` (`TauCeti.AlgebraicGeometry.LineBundle.FrameTorsor`)
- `AlgebraicGeometry.Scheme.Modules.frameTorsorEquivalence` (`TauCeti.AlgebraicGeometry.LineBundle.FrameTorsor.Equivalence`)
- `AlgebraicGeometry.Scheme.Modules.frameTorsorCompPowIso`, `AlgebraicGeometry.Scheme.Modules.frameTorsorPowIso` (`TauCeti.AlgebraicGeometry.LineBundle.FrameTorsor.Power`)
- `TauCeti.AlgebraicGeometry.LineBundleClass.frameTorsorClassMulEquiv` (`TauCeti.AlgebraicGeometry.LineBundle.FrameTorsor.Tensor`)
- `TauCeti.AlgebraicGeometry.InvertibleSheaf.pullbackBraided`, `TauCeti.AlgebraicGeometry.InvertibleSheaf.pullbackTensorProductIso` (`TauCeti.AlgebraicGeometry.LineBundle.Functoriality`)
- `TauCeti.AlgebraicGeometry.SheafOfModules.isMonoidal_isInvertible`, `tensorProductIsoTensor`, `trivialIsoTensorUnit` (`TauCeti.AlgebraicGeometry.LineBundle.Monoidal`)
- `TauCeti.AlgebraicGeometry.picardGroupoid` (`TauCeti.AlgebraicGeometry.LineBundle.PicardGroupoid.Basic`)
- `TauCeti.AlgebraicGeometry.projectiveLine.eulerDegree_twistingSheaf`, `TauCeti.AlgebraicGeometry.projectiveLine.nonempty_iso_twistingSheaf_iff` (`TauCeti.AlgebraicGeometry.LineBundle.ProjectiveLine.Basic`)
- `InvertibleSheaf.pullbackDualIso` (`TauCeti.AlgebraicGeometry.LineBundle.Pullback.Dual`)
- `TauCeti.AlgebraicGeometry.LineBundle.Root.abelianBanding` (`TauCeti.AlgebraicGeometry.LineBundle.Root.Banding`)
- `TauCeti.AlgebraicGeometry.LineBundle.Root` (`TauCeti.AlgebraicGeometry.LineBundle.Root.Basic`)
- `TauCeti.AlgebraicGeometry.LineBundle.Root.pullback` (`TauCeti.AlgebraicGeometry.LineBundle.Root.Pullback`)
- `TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorProduct` (`TauCeti.AlgebraicGeometry.LineBundle.TensorProduct`)
- `TauCeti.AlgebraicGeometry.Coherent.DQCoh.affineEquiv` (`TauCeti.AlgebraicGeometry.Modules.Derived.DQCoh.Affine`)
- `TauCeti.AlgebraicGeometry.Coherent.DQCoh` (`TauCeti.AlgebraicGeometry.Modules.Derived.DQCoh.Basic`)
- `AlgebraicGeometry.Scheme.Modules.derivedRestrictExtendByZeroTriangle_distinguished` (`TauCeti.AlgebraicGeometry.Modules.Derived.ExtensionByZero.MayerVietoris`)
- `TauCeti.AlgebraicGeometry.Coherent.derivedTensorInternalHomAdj` (`TauCeti.AlgebraicGeometry.Modules.Derived.InternalHom`)
- `AlgebraicGeometry.Scheme.Modules.isKFlat_restrictFunctor_mapHomologicalComplex_obj` (`TauCeti.AlgebraicGeometry.Modules.Derived.KFlat`)
- `AlgebraicGeometry.Scheme.relativeDifferentials` (`TauCeti.AlgebraicGeometry.Modules.Differentials.Basic`)
- `TauCeti.AlgebraicGeometry.eulerDegree_relativeDifferentials` (`TauCeti.AlgebraicGeometry.Modules.Differentials.Canonical`)
- `TauCeti.AlgebraicGeometry.projectiveLine.relativeDifferentialsIsoTwistingSheaf` (`TauCeti.AlgebraicGeometry.Modules.Differentials.ProjectiveLine`)
- `InvertibleSheaf.relativeDifferentials`, `isInvertible_relativeDifferentials` (`TauCeti.AlgebraicGeometry.Modules.Differentials.Rank`)
- `TauCeti.AlgebraicGeometry.InvertibleSheaf.bijective_residueTraceDualityHom` (`TauCeti.AlgebraicGeometry.Modules.Differentials.SerreDuality.Basic`)
- `TauCeti.AlgebraicGeometry.InvertibleSheaf.residueTraceCupPairing` (`TauCeti.AlgebraicGeometry.Modules.Differentials.SerreDuality.CupProduct`)
- `TauCeti.AlgebraicGeometry.residueTraceDualityEquiv` (`TauCeti.AlgebraicGeometry.Modules.Differentials.SerreDuality.Quasicoherent`)
- `TauCeti.AlgebraicGeometry.relativeDifferentialsResidueTrace` (`TauCeti.AlgebraicGeometry.Modules.Differentials.Trace`)
- `AlgebraicGeometry.Scheme.Modules.isPseudoCoherent_iff_forall_affineOpens` (`TauCeti.AlgebraicGeometry.Modules.PseudoCoherent.Affine`)
- `AlgebraicGeometry.Scheme.Modules.IsPseudoCoherent` (`TauCeti.AlgebraicGeometry.Modules.PseudoCoherent.Basic`)
- `AlgebraicGeometry.Scheme.Modules.pullbackBraided` (`TauCeti.AlgebraicGeometry.Modules.Pullback.Basic`)
- `TauCeti.AlgebraicGeometry.QuasicoherentSheaf.pullbackBraided` (`TauCeti.AlgebraicGeometry.Modules.Pullback.Monoidal.Basic`)
- `QuasicoherentSheaf.isMonoidal_pullbackComp_hom` (`TauCeti.AlgebraicGeometry.Modules.Pullback.Monoidal.Composition`)
- `QuasicoherentSheaf.isMonoidal_pullbackId_hom` (`TauCeti.AlgebraicGeometry.Modules.Pullback.Monoidal.Identity`)
- `AlgebraicGeometry.Scheme.Modules.isQuasicoherent_sigma` (`TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Colimits`)
- `AlgebraicGeometry.Scheme.Modules.isQuasicoherent_kernel` (`TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Kernels`)
- `AlgebraicGeometry.Scheme.Modules.extendByZero` (`TauCeti.AlgebraicGeometry.Modules.Restriction.ExtensionByZero.Basic`)
- `AlgebraicGeometry.Scheme.Modules.extendByZeroProjectionIso` (`TauCeti.AlgebraicGeometry.Modules.Restriction.ProjectionFormula`)
- `AlgebraicGeometry.Scheme.Modules.isPerfect`, `AlgebraicGeometry.Scheme.Modules.isPerfectComplex`, `AlgebraicGeometry.Scheme.Modules.isPerfect_Q_obj_iff`, `AlgebraicGeometry.Scheme.Modules.isPerfect_iff_exists_isPerfectComplex` (`TauCeti.AlgebraicGeometry.Modules.Perfect.Basic`)
- `AlgebraicGeometry.Scheme.Modules.isPerfect_mapDerivedCategory_tilde_obj_iff` (`TauCeti.AlgebraicGeometry.Modules.Perfect.LocalRing`)
- `AlgebraicGeometry.Scheme.Modules.isStrictlyPerfect` (`TauCeti.AlgebraicGeometry.Modules.StrictlyPerfect.Basic`)
- `TauCeti.AlgebraicGeometry.tildeDerivedTensorIso` (`TauCeti.AlgebraicGeometry.Modules.Tilde.DerivedTensor`)
- `TauCeti.AlgebraicGeometry.isKFlat_tildeFunctor_mapHomologicalComplex_kFlatResolutionFunctor_obj` (`TauCeti.AlgebraicGeometry.Modules.Tilde.KFlat`)
- `TauCeti.AlgebraicGeometry.projectiveLine` (`TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveLine.Basic`)
- `AlgebraicGeometry.Scheme.IsProjectiveOver` (`TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveOver.Basic`)
- `AlgebraicGeometry.Scheme.IsProjectiveOver.sigma` (`TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveOver.Coproduct`)
- `TauCeti.SymmetricAlgebra.instSmoothOfRelativeDimensionOverFin` (`TauCeti.AlgebraicGeometry.ProjectiveSpectrum.Smooth`)
- `AlgebraicGeometry.Proj.twistingSheaf.tensorObjIso` (`TauCeti.AlgebraicGeometry.ProjectiveSpectrum.TwistingSheaf.TensorProduct`)
- `TauCeti.ComoduleAlgebra.AffineQuotient.projection` (`TauCeti.AlgebraicGeometry.Quotient.ComoduleAlgebra`)
- `AlgebraicGeometry.Scheme.kummerSequence_shortExact` (`TauCeti.AlgebraicGeometry.Sites.Big.Kummer`)
- `AlgebraicGeometry.Scheme.hasCofinalSmallCovers_etaleTopology`, `AlgebraicGeometry.Scheme.hasCofinalSmallCovers_fppfTopology`, `AlgebraicGeometry.Scheme.hasCofinalSmallCovers_zariskiTopology` (`TauCeti.AlgebraicGeometry.Sites.Big.Sheafify`)
- `CategoryTheory.Sheaf.IsFiniteLisse` (`TauCeti.AlgebraicGeometry.Sites.Etale.ModuleSheaf`)
- `TauCeti.AlgebraicGeometry.SchPseudofunctor` (`TauCeti.AlgebraicGeometry.Stack.Basic`)
- `TauCeti.AlgebraicGeometry.StackInGroupoids.limit` (`TauCeti.AlgebraicGeometry.Stack.Limit`)
- `TauCeti.AlgebraicGeometry.IsRepresentableBySpaces.comp` (`TauCeti.AlgebraicGeometry.Stack.Representable.Comp`)
- `TauCeti.AlgebraicGeometry.StackInGroupoids` (`TauCeti.AlgebraicGeometry.Stack.StackInGroupoids`)
- `FiniteLocallyFreeSheaf.pullbackDualIso` (`TauCeti.AlgebraicGeometry.VectorBundle.Dual.Pullback`)

### TauCeti.AlgebraicTopology

- `CategoryTheory.CosimplicialObject.Augmented.opFunctor` (`TauCeti.AlgebraicTopology.CosimplicialObject.Op`)
- `TauCeti.dgNerve` (`TauCeti.AlgebraicTopology.DGNerve.Basic`)
- `TauCeti.dgNerve.mappingCoconeSquare`, `TauCeti.dgNerve.mappingConeSquare` (`TauCeti.AlgebraicTopology.DGNerve.ConeSquare.Basic`)
- `TauCeti.KInjectiveDGCategory.mappingCoconeSquare`, `TauCeti.KInjectiveDGCategory.mappingConeSquare` (`TauCeti.AlgebraicTopology.DGNerve.ConeSquare.KInjective`)
- `TauCeti.DGFullSubcategory.dgNerveIso` (`TauCeti.AlgebraicTopology.DGNerve.FullSubcategory`)
- `TauCeti.dgNerve.homotopyCategoryEquiv` (`TauCeti.AlgebraicTopology.DGNerve.HomotopyCategory`)
- `TauCeti.dgNerve.leftMappingSpaceIso` (`TauCeti.AlgebraicTopology.DGNerve.LeftMappingSpace.Basic`)
- `TauCeti.dgNerve.opIso` (`TauCeti.AlgebraicTopology.DGNerve.Opposite`)
- `CochainComplex.SimplexChainMap.reverse`, `CochainComplex.simplexChainMapsOpIso`, `CochainComplex.simplexChainMapsOpNatIso` (`TauCeti.AlgebraicTopology.DoldKan.SimplexChainMap.Opposite`)
- `CategoryTheory.CosimplicialObject.Augmented.ExtraCodegeneracy` (`TauCeti.AlgebraicTopology.ExtraCodegeneracy`)
- `CategoryTheory.Bicategory.Adjunction.isWeakHomotopyEquivalence_map_comp_precomp` (`TauCeti.AlgebraicTopology.Quasicategory.Adjunction.MappingSpace`)
- `SSet.HasCardinalFilteredColimits`, `SSet.PreservesCardinalFilteredColimits` (`TauCeti.AlgebraicTopology.Quasicategory.CardinalFilteredColimit`)
- `SSet.CartesianFibration` (`TauCeti.AlgebraicTopology.Quasicategory.Cartesian.Basic`)
- `SSet.Edge.isCartesian_iff_forall_isWeakHomotopyEquivalence_relativeComparison` (`TauCeti.AlgebraicTopology.Quasicategory.Cartesian.MappingSpace`)
- `SSet.QCat.IsCategoricalEquivalence.isFullyFaithful` (`TauCeti.AlgebraicTopology.Quasicategory.CategoricalEquivalence`)
- `SSet.CoCartesianTransport.baseChange` (`TauCeti.AlgebraicTopology.Quasicategory.CoCartesian.BaseChange`)
- `SSet.CoCartesianTransport.isCategoricalEquivalence_piFunctor_baseChange_iff` (`TauCeti.AlgebraicTopology.Quasicategory.CoCartesian.CategoricalEquivalence`)
- `SSet.ihomOver.fixedRestriction.coCartesianFunctors` (`TauCeti.AlgebraicTopology.Quasicategory.CoCartesian.FixedRestriction`)
- `SSet.coCartesianFunctors` (`TauCeti.AlgebraicTopology.Quasicategory.CoCartesian.Functors`)
- `CategoryTheory.nerve.isCoCartesian_edgeMk_of_isStronglyCocartesian`, `CategoryTheory.nerve.isStronglyCocartesian_of_isCoCartesian_edgeMk` (`TauCeti.AlgebraicTopology.Quasicategory.CoCartesian.Nerve`)
- `SSet.Edge.IsCoCartesian.exists_isEquivalence` (`TauCeti.AlgebraicTopology.Quasicategory.CoCartesian.Uniqueness`)
- `SSet.coreHomEquiv` (`TauCeti.AlgebraicTopology.Quasicategory.Core`)
- `SSet.IsFinal` (`TauCeti.AlgebraicTopology.Quasicategory.Final`)
- `SSet.coslice.isColimit_map_iff_of_isFinal` (`TauCeti.AlgebraicTopology.Quasicategory.Final.Colimit`)
- `SSet.fullEnhancedSubcategory` (`TauCeti.AlgebraicTopology.Quasicategory.FullSubcategory`)
- `SSet.HasLimitsOfSize` (`TauCeti.AlgebraicTopology.Quasicategory.HasLimits`)
- `SSet.InfinityOperad.commAlgebras`, `SSet.InfinityOperad.commAlgebras_eq_fullEnhancedSubcategory`, `SSet.InfinityOperad.commAlgebras.forget` (`TauCeti.AlgebraicTopology.Quasicategory.InfinityOperad.Algebras`)
- `TauCeti.Assoc.infinityOperad` (`TauCeti.AlgebraicTopology.Quasicategory.InfinityOperad.Assoc`)
- `SSet.InertProjectionLifts.exists_homotopy_segalMap`, `SSet.InfinityOperad` (`TauCeti.AlgebraicTopology.Quasicategory.InfinityOperad.Basic`)
- `SSet.OperadicCoCartesianFibration` (`TauCeti.AlgebraicTopology.Quasicategory.InfinityOperad.CoCartesianFibration`)
- `SSet.InfinityOperad.functors.evalColor`, `SSet.InfinityOperad.functors.isTerminalOfIsIso` (`TauCeti.AlgebraicTopology.Quasicategory.InfinityOperad.Functors`)
- `TauCeti.LM.infinityOperad` (`TauCeti.AlgebraicTopology.Quasicategory.InfinityOperad.LM`)
- `SSet.InfinityOperad.of_nerveMap` (`TauCeti.AlgebraicTopology.Quasicategory.InfinityOperad.Nerve`)
- `SSet.InfinityOperad.functorsOver.quasicategory` (`TauCeti.AlgebraicTopology.Quasicategory.InfinityOperad.RelativeAlgebras`)
- `SSet.IsInitialVertex` (`TauCeti.AlgebraicTopology.Quasicategory.InitialVertex`)
- `SSet.leftMappingSpace` (`TauCeti.AlgebraicTopology.Quasicategory.LeftMappingSpace`)
- `SSet.LeftTensoredQuasicategory`, `SSet.leftTensoredQuasicategory_iff`, `SSet.LeftTensoredQuasicategory.monoidalQuasicategory_of_isPullback`, `SSet.LeftTensoredQuasicategory.algebraFiber`, `SSet.LeftTensoredQuasicategory.moduleFiber`, `SSet.LeftTensoredQuasicategory.algebraFiberIsoOfIsPullback` (`TauCeti.AlgebraicTopology.Quasicategory.LeftTensored`)
- `SSet.slice.IsLimit` (`TauCeti.AlgebraicTopology.Quasicategory.Limit.Basic`)
- `SSet.slice.isLimit_iff_forall_isWeakHomotopyEquivalence_postcomp` (`TauCeti.AlgebraicTopology.Quasicategory.Limit.MappingSpace`)
- `SSet.slice.isLimit_of_forall_evalAt` (`TauCeti.AlgebraicTopology.Quasicategory.Limit.Objectwise`)
- `SSet.rectangle.isPullbackSquare_paste_horiz_iff`, `SSet.rectangle.isPushoutSquare_paste_horiz_iff` (`TauCeti.AlgebraicTopology.Quasicategory.Limit.Pasting`)
- `SSet.linearFunctors`, `SSet.colimitPreservingLinearFunctors`, `SSet.mem_colimitPreservingLinearFunctors_obj_zero_iff`, `SSet.colimitPreservingLinearFunctors.id`, `SSet.colimitPreservingLinearFunctors.comp` (`TauCeti.AlgebraicTopology.Quasicategory.LinearFunctors`)
- `SSet.IsLocalization` (`TauCeti.AlgebraicTopology.Quasicategory.Localization`)
- `SSet.equivalenceAttachment` (`TauCeti.AlgebraicTopology.Quasicategory.Localization.Attachment`)
- `SSet.exists_isLocalization` (`TauCeti.AlgebraicTopology.Quasicategory.Localization.Existence`)
- `CategoryTheory.Functor.localizationDiagram`, `CategoryTheory.Functor.localizationDiagramι`, `SSet.localization`, `SSet.localization.map`, `SSet.localization.ι` (`TauCeti.AlgebraicTopology.Quasicategory.Localization.Functorial`)
- `SSet.IsLocalization.exists_isCategoricalEquivalence_of_resolution`, `SSet.IsLocalization.isCategoricalEquivalence_of_coresolution` (`TauCeti.AlgebraicTopology.Quasicategory.Localization.Resolution`)
- `SSet.IsLocalization.exists_isCategoricalEquivalence` (`TauCeti.AlgebraicTopology.Quasicategory.Localization.Uniqueness`)
- `SSet.mappingSpace.kanComplex` (`TauCeti.AlgebraicTopology.Quasicategory.MappingSpace.Basic`)
- `SSet.coslice.precomp`, `SSet.slice.exists_homotopy_postcomp`, `SSet.slice.postcomp` (`TauCeti.AlgebraicTopology.Quasicategory.MappingSpace.ConeComposition`)
- `SSet.leftMappingSpace.isWeakHomotopyEquivalence_toMappingSpace` (`TauCeti.AlgebraicTopology.Quasicategory.MappingSpace.LeftComparison`)
- `SSet.rightMappingSpaceOver.exists_homotopy_postcomp`, `SSet.rightMappingSpaceOver.postcompSpace` (`TauCeti.AlgebraicTopology.Quasicategory.MappingSpace.OverPostcomposition`)
- `SSet.isFullyFaithful_iff_weakEquivalence_mappingSpace_map`, `SSet.rightMappingSpace.isWeakHomotopyEquivalence_toMappingSpace` (`TauCeti.AlgebraicTopology.Quasicategory.MappingSpace.RightComparison`)
- `SSet.MonoidalQuasicategory`, `SSet.monoidalQuasicategory_iff`, `SSet.SymmetricMonoidal.monoidalQuasicategory_of_isPullback`, `SSet.MonoidalFunctor`, `SSet.LaxMonoidalFunctor`, `SSet.MonoidalFunctor.toLax` (`TauCeti.AlgebraicTopology.Quasicategory.Monoidal`)
- `SSet.core.kanComplex` (`TauCeti.AlgebraicTopology.Quasicategory.OuterHorn.Basic`)
- `SSet.RightFibration.rlp_monomorphisms_iff_forall_isWeakHomotopyEquivalence_fiber_map`, `SSet.RightFibration.rlp_monomorphisms_iff_forall_rlp_monomorphisms_fiber_map` (`TauCeti.AlgebraicTopology.Quasicategory.RightFibration.Fiberwise`)
- `SSet.sliceModel.exists_homotopy_of_edge`, `SSet.sliceModel.exists_comp_eq_of_mem_fiber` (`TauCeti.AlgebraicTopology.Quasicategory.RightFibration.Yoneda`)
- `SSet.IsRightKanExtension`, `SSet.IsRightKanExtension.exists_edge_isEquivalence`, `SSet.exists_isRightKanExtension`, `SSet.exists_isRightKanExtension_of_hasLimitsOfSize`, `SSet.isRightKanExtension_iff_forall` (`TauCeti.AlgebraicTopology.Quasicategory.RightKanExtension.Basic`)
- `SSet.comma.pointwiseCone` (`TauCeti.AlgebraicTopology.Quasicategory.RightKanExtension.Comma`)
- `SSet.rightMappingSpace`, `SSet.rightMappingSpace.kanComplex`, `SSet.rightMappingSpaceOver` (`TauCeti.AlgebraicTopology.Quasicategory.RightMappingSpace`)
- `SSet.isSifted_uliftFunctor_nerve_simplexCategory_op` (`TauCeti.AlgebraicTopology.Quasicategory.Sifted`)
- `SSet.spaces` (`TauCeti.AlgebraicTopology.Quasicategory.Spaces.Basic`)
- `SSet.spacesToCatInfty` (`TauCeti.AlgebraicTopology.Quasicategory.Spaces.CatInfty`)
- `SSet.IsPullbackSquare`, `SSet.IsPushoutSquare`, `SSet.IsStable` (`TauCeti.AlgebraicTopology.Quasicategory.Stable`)
- `SSet.HomotopyCategory.hasZeroObject`, `SSet.HomotopyCategory.shiftFunctorNegOneIso`, `SSet.HomotopyCategory.shiftFunctorOneIso` (`TauCeti.AlgebraicTopology.Quasicategory.Stable.HomotopyCategory`)
- `SSet.Edge.suspensionIsoCofiberToCofiber` (`TauCeti.AlgebraicTopology.Quasicategory.Stable.Pasting`)
- `SSet.SymmetricMonoidal`, `SSet.isSegal_iff_isCategoricalEquivalence_piFunctor` (`TauCeti.AlgebraicTopology.Quasicategory.SymmetricMonoidal`)
- `SSet.SymmetricMonoidal.fullSubcategory`, `SSet.SymmetricMonoidal.IsTensorClosed`, `SSet.SymmetricMonoidal.isTensorClosed_of_unit_of_tensor`, `SSet.SymmetricMonoidal.fiberFullSubcategoryIso`, `SSet.SymmetricMonoidal.IsTensorClosed.coCartesianFibration`, `SSet.SymmetricMonoidal.IsTensorClosed.isCoCartesian_iff`, `SSet.SymmetricMonoidal.IsTensorClosed.inclusion`, `SSet.SymmetricMonoidal.range_le_fullSubcategory_iff` (`TauCeti.AlgebraicTopology.Quasicategory.SymmetricMonoidal.FullSubcategory`)
- `SSet.IsTerminalVertex` (`TauCeti.AlgebraicTopology.Quasicategory.TerminalVertex`)
- `SSet.IsZeroVertex` (`TauCeti.AlgebraicTopology.Quasicategory.ZeroVertex`)
- `TauCeti.SimplexCategory.BotPreserving` (`TauCeti.AlgebraicTopology.SimplexCategory.EndpointPreserving`)
- `TauCeti.AugmentedSimplexCategory.adjoinBot` (`TauCeti.AlgebraicTopology.SimplexCategory.EndpointPreserving.Adjunction`)
- `TauCeti.AugmentedSimplexCategory.isFinal_nerveMap_inclusion_comp_adjoinBot_op`, `TauCeti.AugmentedSimplexCategory.isTerminalVertex_adjoinBot_obj_star` (`TauCeti.AlgebraicTopology.SimplexCategory.EndpointPreserving.Adjunction.Final`)
- `SSet.IsCardinalFiltered` (`TauCeti.AlgebraicTopology.SimplicialSet.CardinalFiltered`)
- `SSet.comma` (`TauCeti.AlgebraicTopology.SimplicialSet.Comma`)
- `SSet.coslice.map` (`TauCeti.AlgebraicTopology.SimplicialSet.Coslice`)
- `SSet.ihomOver.fixedRestriction` (`TauCeti.AlgebraicTopology.SimplicialSet.InternalHom.FixedRestriction`)
- `SSet.join.associator` (`TauCeti.AlgebraicTopology.SimplicialSet.Join.Associator`)
- `SSet.join` (`TauCeti.AlgebraicTopology.SimplicialSet.Join.Basic`)
- `SSet.join.liftEquiv` (`TauCeti.AlgebraicTopology.SimplicialSet.Join.Fiber`)
- `SSet.coslice.iteratedIso`, `SSet.slice.iteratedIso` (`TauCeti.AlgebraicTopology.SimplicialSet.Join.IteratedSlice`)
- `SSet.join.isPullback_map` (`TauCeti.AlgebraicTopology.SimplicialSet.Join.Pullback`)
- `SSet.square.coconeIso`, `SSet.square.coneIso` (`TauCeti.AlgebraicTopology.SimplicialSet.Join.Square`)
- `SSet.rlp_monomorphisms_of_bijective_mapπ₀_of_bijective_π_map` (`TauCeti.AlgebraicTopology.SimplicialSet.KanComplex.TrivialFibration`)
- `CategoryTheory.Functor.weightedNerve`, `SSet.toWeightedNerve` (`TauCeti.AlgebraicTopology.SimplicialSet.Nerve.Weighted`)
- `TauCeti.SSet.stdSimplex.sdRealizationHomeomorph` (`TauCeti.AlgebraicTopology.SimplicialSet.Realization.Subdivision.Basic`)
- `SSet.PtSimplex.toTopHomotopyRelLastVertex`, `TauCeti.SSet.stdSimplex.sdRealizationHomotopy` (`TauCeti.AlgebraicTopology.SimplicialSet.Realization.Subdivision.Homotopy`)
- `SSet.slice.map` (`TauCeti.AlgebraicTopology.SimplicialSet.Slice.Basic`)
- `SSet.IsWeakHomotopyEquivalence` (`TauCeti.AlgebraicTopology.SimplicialSet.WeakHomotopyEquivalence`)

### TauCeti.CategoryTheory

- `TauCeti.AInfinityCategory.PositiveHochschild.complex` (`TauCeti.CategoryTheory.AInfinity.Hochschild.Basic`)
- `TauCeti.Stack.limit` (`TauCeti.CategoryTheory.Bicategory.Functor.Limit`)
- `TauCeti.Stack.twoFiberProduct` (`TauCeti.CategoryTheory.Bicategory.Functor.TwoFiberProduct`)
- `Pseudofunctor.precomp` (`TauCeti.CategoryTheory.Bicategory.FunctorBicategory.Precomp`)
- `CategoryTheory.Pseudofunctor.StrongTrans.equivalenceOfIsEquivalence` (`TauCeti.CategoryTheory.Bicategory.NaturalTransformation.Cat`)
- `StrongTrans.equivalenceMk` (`TauCeti.CategoryTheory.Bicategory.NaturalTransformation.Equivalence`)
- `TauCeti.CategoryOfOperators.commAlgebraOfCommMon` (`TauCeti.CategoryTheory.CategoryOfOperators.CommMon.Quasicategory`)
- `TauCeti.CategoryOfOperators.nerveFiberProjectionCylinder` (`TauCeti.CategoryTheory.CategoryOfOperators.Segal`)
- `TauCeti.CategoryOfOperators` (`TauCeti.CategoryTheory.CategoryOfOperators.SymmetricMonoidal`)
- `TauCeti.DGCategory`, `TauCeti.dgHomComplex` (`TauCeti.CategoryTheory.DG.Basic`)
- `TauCeti.KInjectiveDGCategory`, `TauCeti.KInjectiveDGCategory.dgNerveHomotopyCategoryEquiv` (`TauCeti.CategoryTheory.DG.CochainComplex.KInjective`)
- `TauCeti.KInjectiveDGCategory.dgNerveHomotopyCategoryEquivShiftIso` (`TauCeti.CategoryTheory.DG.CochainComplex.Shift.Basic`)
- `TauCeti.KInjectiveDGCategory.commShiftToDerivedCategory`, `TauCeti.KInjectiveDGCategory.hasShiftHomotopyCategory`, `TauCeti.KInjectiveDGCategory.shiftAddIso`, `TauCeti.KInjectiveDGCategory.shiftZeroIso` (`TauCeti.CategoryTheory.DG.CochainComplex.Shift.HomotopyCategory`)
- `TauCeti.VecTwisted` (`TauCeti.CategoryTheory.GradedObject.VecTwisted`)
- `TauCeti.VecTwisted.braidedCategory` (`TauCeti.CategoryTheory.GradedObject.VecTwisted.Braided`)
- `CategoryTheory.MonoidalCategory.MonoidalLeftAction.actionLeftEquivOfIso` (`TauCeti.CategoryTheory.Monoidal.Action.Basic`)
- `TauCeti.tensorPowTensorIso` (`TauCeti.CategoryTheory.Monoidal.Braided.TensorPow`)
- `TauCeti.PicardGroupoid` (`TauCeti.CategoryTheory.Monoidal.PicardGroupoid`)
- `TauCeti.commRingEndTensorUnit` (`TauCeti.CategoryTheory.Monoidal.Scalar`)
- `TauCeti.scalarLeftRingHom` (`TauCeti.CategoryTheory.Monoidal.Scalar.Center`)
- `TauCeti.GrpObj.Action.semidirectProduct` (`TauCeti.CategoryTheory.Monoidal.SemidirectProduct.Basic`)
- `TauCeti.SemigroupalStructure` (`TauCeti.CategoryTheory.Monoidal.Semigroupal`)
- `TauCeti.tensorPow` (`TauCeti.CategoryTheory.Monoidal.TensorPow.Basic`)
- `CategoryTheory.Functor.mapTensorPowIso` (`TauCeti.CategoryTheory.Monoidal.TensorPow.MonoidalFunctor`)
- `TauCeti.ModCat.IsSemisimple` (`TauCeti.CategoryTheory.Preadditive.ModCat.Semisimple`)
- `TauCeti.IsFiniteSemisimpleCategory` (`TauCeti.CategoryTheory.Semisimple.Basic`)
- `TauCeti.complementedLattice_iff_exists_iso_sigma` (`TauCeti.CategoryTheory.Semisimple.Coproduct`)
- `CategoryTheory.GrothendieckTopology.HasCofinalSmallCovers`, `CategoryTheory.GrothendieckTopology.HasCofinalSmallCovers.hasSheafify`, `CategoryTheory.GrothendieckTopology.HasCofinalSmallCovers.wEqualsLocallyBijective`, `CategoryTheory.GrothendieckTopology.hasCofinalSmallCovers_over` (`TauCeti.CategoryTheory.Sites.CofinalSmallCovers`)
- `TauCeti.CategoryTheory.cosetSheaf.action` (`TauCeti.CategoryTheory.Sites.CosetSheaf.Action`)
- `TauCeti.CategoryTheory.cosetSheaf` (`TauCeti.CategoryTheory.Sites.CosetSheaf.Basic`)
- `CategoryTheory.ModObj.actionCategory` (`TauCeti.CategoryTheory.Sites.Descent.Action.Groupoid`)
- `CategoryTheory.ModObj.actionQuotient` (`TauCeti.CategoryTheory.Sites.Descent.Action.Quotient.Basic`)
- `CategoryTheory.ModObj.actionQuotient.Lift` (`TauCeti.CategoryTheory.Sites.Descent.Action.Quotient.Lift.Basic`)
- `CategoryTheory.ModObj.actionQuotient.map` (`TauCeti.CategoryTheory.Sites.Descent.Action.Quotient.Map`)
- `CategoryTheory.ModObj.actionQuotient.twoFiberProductEquivalence` (`TauCeti.CategoryTheory.Sites.Descent.Action.Quotient.TwoCartesian`)
- `CategoryTheory.Pseudofunctor.AbelianBanding.descend` (`TauCeti.CategoryTheory.Sites.Descent.Banding.Descent`)
- `CategoryTheory.Pseudofunctor.AbelianBanding.bandCompatible_iff_comp_toStackification`, `CategoryTheory.Pseudofunctor.AbelianBanding.bandPreserving_toStackification`, `CategoryTheory.Pseudofunctor.AbelianBanding.stackification` (`TauCeti.CategoryTheory.Sites.Descent.Banding.Stackification`)
- `CategoryTheory.Pseudofunctor.AbelianBanding.changeBandHomFunctor` (`TauCeti.CategoryTheory.Sites.Descent.ChangeBand.Hom`)
- `CategoryTheory.Pseudofunctor.AbelianBanding.changeBandHomRestrictionIso` (`TauCeti.CategoryTheory.Sites.Descent.ChangeBand.Restriction`)
- `CategoryTheory.Pseudofunctor.AbelianBanding.changeBand`, `CategoryTheory.Pseudofunctor.AbelianBanding.changeBandBanding`, `CategoryTheory.Pseudofunctor.AbelianBanding.toChangeBand`, `CategoryTheory.Pseudofunctor.AbelianBanding.isGerbe_changeBand`, `CategoryTheory.Pseudofunctor.AbelianBanding.changeBandUniversal`, `CategoryTheory.Pseudofunctor.AbelianBanding.changeBandIsoMk`, `CategoryTheory.Pseudofunctor.AbelianBanding.changeBand_modification_ext` (`TauCeti.CategoryTheory.Sites.Descent.ChangeBand.Stackification`)
- `CategoryTheory.Pseudofunctor.AbelianBanding.changeBandMap`, `CategoryTheory.Pseudofunctor.AbelianBanding.changeBandMapModification`, `CategoryTheory.Pseudofunctor.AbelianBanding.changeBandIdEquivalence`, `CategoryTheory.Pseudofunctor.AbelianBanding.changeBandCompEquivalence`, `CategoryTheory.Pseudofunctor.AbelianBanding.changeBandOverEquivalence` (`TauCeti.CategoryTheory.Sites.Descent.ChangeBand.Functoriality`)
- `CategoryTheory.Pseudofunctor.AbelianBanding.changeBandCompAssocIso`, `CategoryTheory.Pseudofunctor.AbelianBanding.changeBandOverCompIso` (`TauCeti.CategoryTheory.Sites.Descent.ChangeBand.Coherence`)
- `CategoryTheory.Pseudofunctor.ofPresheaf` (`TauCeti.CategoryTheory.Sites.Descent.Discrete`)
- `CategoryTheory.Pseudofunctor.BandedMorphism.equivalence` (`TauCeti.CategoryTheory.Sites.Descent.Gerbe.Equivalence`)
- `TauCeti.CategoryTheory.GroupoidObject.isPrestack_toPseudofunctor`, `TauCeti.CategoryTheory.GroupoidObject.toPseudofunctor` (`TauCeti.CategoryTheory.Sites.Descent.GroupoidObject`)
- `TauCeti.Stack.quotient`, `TauCeti.Stack.quotient.coconeEquivalence`, `TauCeti.Stack.quotient.π` (`TauCeti.CategoryTheory.Sites.Descent.GroupoidObject.Quotient`)
- `CategoryTheory.Pseudofunctor.IsGerbe`, `CategoryTheory.Pseudofunctor.isGerbe_iff_of_isEquivalence` (`TauCeti.CategoryTheory.Sites.Descent.IsGerbe`)
- `TauCeti.Stack.limit.isPrestack`, `TauCeti.Stack.limit.isStack` (`TauCeti.CategoryTheory.Sites.Descent.Limit`)
- `CategoryTheory.Pseudofunctor.StrongTrans.IsRelativeGerbe` (`TauCeti.CategoryTheory.Sites.Descent.RelativeGerbe`)
- `TauCeti.Stack.isEquivalence_stackificationMap_app` (`TauCeti.CategoryTheory.Sites.Descent.Stackification.Equivalence`)
- `TauCeti.Stack.isStack_stackification` (`TauCeti.CategoryTheory.Sites.Descent.Stackification.IsStack`)
- `TauCeti.Stack.isEquivalence_toStackificationOfPseudofunctor_app` (`TauCeti.CategoryTheory.Sites.Descent.Stackification.MaximalCovers`)
- `TauCeti.Stack.stackificationOfIsStack` (`TauCeti.CategoryTheory.Sites.Descent.Stackification.OfIsStack`)
- `TauCeti.Stack.isLocallyEssSurj_toStackificationOfPseudofunctor`, `TauCeti.Stack.stackificationOfPseudofunctor`, `TauCeti.Stack.stackificationOfPseudofunctorPresheafHomIso` (`TauCeti.CategoryTheory.Sites.Descent.Stackification.OfPseudofunctor`)
- `TauCeti.Stack.stackificationOfPseudofunctorDiscreteEquiv` (`TauCeti.CategoryTheory.Sites.Descent.Stackification.OfPseudofunctor.Discrete`)
- `TauCeti.Stack.stackificationOfPseudofunctorIsomIso` (`TauCeti.CategoryTheory.Sites.Descent.Stackification.OfPseudofunctor.Isom`)
- `TauCeti.Stack.stackificationOfPseudofunctorUniversal` (`TauCeti.CategoryTheory.Sites.Descent.Stackification.OfPseudofunctor.Universal`)
- `TauCeti.Stack.Prestackification.prestackification` (`TauCeti.CategoryTheory.Sites.Descent.Stackification.Prestackification`)
- `TauCeti.Stack.stackification` (`TauCeti.CategoryTheory.Sites.Descent.Stackification.Pseudofunctor`)
- `TauCeti.Stack.toStackification` (`TauCeti.CategoryTheory.Sites.Descent.Stackification.StrongTrans`)
- `TauCeti.Stack.stackificationUniversal` (`TauCeti.CategoryTheory.Sites.Descent.Stackification.Universal`)
- `TauCeti.CategoryTheory.SheafExtensionByZero.sheafPullbackIsoSheafify`, `TauCeti.CategoryTheory.SheafExtensionByZero.preservesFiniteLimits_sheafPullback` (`TauCeti.CategoryTheory.Sites.ExtensionByZero.Basic`)
- `CategoryTheory.Sheaf.MulActionSheaf.actionGroupoid`, `TauCeti.CategoryTheory.GroupoidObject` (`TauCeti.CategoryTheory.Sites.GroupoidObject`)
- `CategoryTheory.Sheaf.IsLocallyConstantIn` (`TauCeti.CategoryTheory.Sites.LocallyConstant.Basic`)
- `CategoryTheory.Sheaf.Torsor.mul` (`TauCeti.CategoryTheory.Sites.NonabelianCohomology.Abelian.ContractedProduct`)
- `CategoryTheory.Sheaf.Torsor.contractedProduct`, `CategoryTheory.Sheaf.Torsor.map` (`TauCeti.CategoryTheory.Sites.NonabelianCohomology.ContractedProduct`)
- `CategoryTheory.GrothendieckTopology.IsTorsor`, `CategoryTheory.GrothendieckTopology.toTorsorFunctor`, `CategoryTheory.Sheaf.Torsor.toTorsorFunctor_essImage_iff` (`TauCeti.CategoryTheory.Sites.NonabelianCohomology.GrpObj`)
- `CategoryTheory.Sheaf.Torsor.LiftingFiber.abelianBandEquiv` (`TauCeti.CategoryTheory.Sites.NonabelianCohomology.LiftingGerbe.AbelianBand`)
- `CategoryTheory.Sheaf.Torsor.LiftingFiber.kernelTranslationEquiv` (`TauCeti.CategoryTheory.Sites.NonabelianCohomology.LiftingGerbe.Band`)
- `CategoryTheory.Sheaf.Torsor.LiftingFiber` (`TauCeti.CategoryTheory.Sites.NonabelianCohomology.LiftingGerbe.Fiber`)
- `CategoryTheory.Sheaf.NonabelianH1.equivSheafH` (`TauCeti.CategoryTheory.Sites.NonabelianCohomology.SheafH.Basic`)
- `CategoryTheory.Sheaf.Torsor` (`TauCeti.CategoryTheory.Sites.NonabelianCohomology.Torsor.Basic`)
- `CategoryTheory.Sheaf.Torsor.mapRestrictIso` (`TauCeti.CategoryTheory.Sites.NonabelianCohomology.Torsor.RestrictionComparison`)
- `CategoryTheory.ShortComplex.shortExact_of_isLocallySurjective` (`TauCeti.CategoryTheory.Sites.ShortExact`)
- `TauCeti.Tannaka.connectedSpace_primeSpectrum_iff_forall_not_tensorLE_subquotientHull`, `TauCeti.Tannaka.connectedSpace_primeSpectrum_of_forall_not_tensorLE_subquotientHull` (`TauCeti.CategoryTheory.Tannaka.Connected`)
- `CategoryTheory.Functor.hullEquivalence` (`TauCeti.CategoryTheory.Tannaka.Hull.Equivalence`)
- `CategoryTheory.Functor.reconstructionCoalgebra_matrixCoefficient_mul`, `CategoryTheory.Functor.reconstructionCoalgebra_one`, `CategoryTheory.Functor.reconstructionCoalgebra_toCoalgebra` (`TauCeti.CategoryTheory.Tannaka.Reconstruction.Bialgebra`)
- `CategoryTheory.Functor.ReconstructionCoalgebra`, `CategoryTheory.Functor.reconstructionFiberIso` (`TauCeti.CategoryTheory.Tannaka.Reconstruction.Coalgebra`)
- `CategoryTheory.Functor.geometricallyConnected_reconstructionCoalgebra_of_forall_not_tensorLE`, `CategoryTheory.Functor.geometricallyConnected_reconstructionCoalgebra_iff`, `CategoryTheory.Functor.connectedSpace_primeSpectrum_reconstructionCoalgebra_iff` (`TauCeti.CategoryTheory.Tannaka.Reconstruction.Connected`)
- `CategoryTheory.Functor.reconstructionEquivalence` (`TauCeti.CategoryTheory.Tannaka.Reconstruction.Equivalence`)
- `CategoryTheory.Functor.finiteType_reconstructionCoalgebra_iff_exists_isTensorGenerator` (`TauCeti.CategoryTheory.Tannaka.Reconstruction.FiniteType`)
- `CategoryTheory.Functor.reconstructionCoalgebra_toBialgebra`, `TauCeti.FGModuleCat.forget₂ReconstructionBialgEquiv`, `TauCeti.FGModuleCat.antipode_forget₂_reconstructionCoalgebra` (`TauCeti.CategoryTheory.Tannaka.Reconstruction.HopfAlgebra`)
- `CategoryTheory.Functor.reconstructionBialgEquiv`, `CategoryTheory.Functor.reconstructionCorestrictIso`, `CategoryTheory.Functor.reconstructionPointsFunctorIso`, `TauCeti.FGComoduleCat.moduleFiberFunctorReconstructionBialgEquiv` (`TauCeti.CategoryTheory.Tannaka.Reconstruction.Points`)
- `CategoryTheory.Functor.tensorAutEquivOfIso`, `CategoryTheory.Functor.tensorAutEquivOfIso_tensorAutMapValue`, `CategoryTheory.Functor.tensorAutFunctor`, `CategoryTheory.Functor.tensorAutFunctorIsoOfIso` (`TauCeti.CategoryTheory.Tannaka.TensorAutFunctor`)
- `CategoryTheory.ObjectProperty.localizingClosure` (`TauCeti.CategoryTheory.Triangulated.LocalizingClosure`)

### TauCeti.LinearAlgebra

- `RootPairing.Base.baseChange` (`TauCeti.LinearAlgebra.RootSystem.BaseChange.Base`)
- `RootPairing.componentPairing_pairingIn_rationalComponentSupportEquiv`, `RootPairing.rationalComponentEquiv`, `RootPairing.rationalComponentSupportEquiv` (`TauCeti.LinearAlgebra.RootSystem.Component.BaseChange.Rationalization`)
- `RootPairing.coweightLattice` (`TauCeti.LinearAlgebra.RootSystem.CoweightLattice`)
- `RootPairing.Base.dualCoxeterNumber` (`TauCeti.LinearAlgebra.RootSystem.DualCoxeterNumber`)
- `RootPairing.Base.pairingIn_indexEquivOfCartanMatrixEq` (`TauCeti.LinearAlgebra.RootSystem.Isomorphism.Pairing`)
- `RootPairing.affineWeylGroup` (`TauCeti.LinearAlgebra.RootSystem.Weyl.Affine.Basic`)
- `RootPairing.Base.componentAffineWeylCoxeterSystem` (`TauCeti.LinearAlgebra.RootSystem.Weyl.Affine.Component`)
- `RootPairing.Base.affineWeylCoxeterSystem`, `RootPairing.Base.affineWeylGroupEquiv` (`TauCeti.LinearAlgebra.RootSystem.Weyl.Affine.Coxeter`)
- `RootPairing.fundamentalAlcoveStabilizer` (`TauCeti.LinearAlgebra.RootSystem.Weyl.ExtendedAffine.Alcove`)
- `RootPairing.extendedAffineWeylGroup`, `RootPairing.extendedAffineWeylGroupQuotientEquiv` (`TauCeti.LinearAlgebra.RootSystem.Weyl.ExtendedAffine.Basic`)
- `RootPairing.Base.ExtendedAffineBruhatLE`, `RootPairing.Base.LatticeAffineBruhatLE` (`TauCeti.LinearAlgebra.RootSystem.Weyl.ExtendedAffine.Bruhat`)
- `RootPairing.Base.extendedAffineLength`, `RootPairing.Base.latticeAffineLength` (`TauCeti.LinearAlgebra.RootSystem.Weyl.ExtendedAffine.Length`)
- `RootPairing.componentAlcoveStabilizer`, `RootPairing.componentAlcoveStabilizerEquivQuotient`, `RootPairing.componentAlcoveStabilizerMulEquiv` (`TauCeti.LinearAlgebra.RootSystem.Weyl.IwahoriWeyl.Basic`)
- `RootPairing.Base.IwahoriWeylBruhatLE`, `RootPairing.Base.iwahoriWeylLength` (`TauCeti.LinearAlgebra.RootSystem.Weyl.IwahoriWeyl.Length`)
- `TauCeti.coroot'_twoWeylVector_eq_two_mul_height_flip`, `TauCeti.twoWeylVector` (`TauCeti.LinearAlgebra.RootSystem.Weyl.Vector`)
- `Subalgebra.symmetricAlgebraHilbertIdeal` (`TauCeti.LinearAlgebra.SymmetricAlgebra.HilbertIdeal`)

### TauCeti.RepresentationTheory

- `Representation.symmetricAlgebraHilbertIdeal` (`TauCeti.RepresentationTheory.SymmetricAlgebra.HilbertIdeal`)

### TauCeti.RingTheory

- `IsRegular.glueingPair_adicCompletion` (`TauCeti.RingTheory.AdicCompletion.Fracture`)
- `TauCeti.LaurentSeries.boundedLatticeQuotient`, `TauCeti.ProjectiveLattice.IsBounded`, `TauCeti.ProjectiveLattice.boundedEquiv`, `TauCeti.ProjectiveLattice.exists_isBounded` (`TauCeti.RingTheory.AffineGrassmannian.Lattice.Bounded`)
- `TauCeti.ProjectiveLattice.jetAction` (`TauCeti.RingTheory.AffineGrassmannian.Lattice.JetAction`)
- `TauCeti.mul_le_ringChooseFilteredSpan`, `TauCeti.ringChoose_sum_zsmul_add_intCast_mem_ringChooseFilteredSpan` (`TauCeti.RingTheory.Binomial.FilteredSpan`)
- `TauCeti.differentialOperators` (`TauCeti.RingTheory.Derivation.DifferentialOperator`)
- `TauCeti.differentialOperators.extendOfIsLocalizationEquiv` (`TauCeti.RingTheory.Derivation.DifferentialOperator.Localization`)
- `TauCeti.Amitsur.exact_d₀_d₁` (`TauCeti.RingTheory.Flat.Amitsur.Basic`)
- `TauCeti.HahnModule.latticeQuotientInclusion`, `TauCeti.HahnModule.latticeQuotientProjection` (`TauCeti.RingTheory.LaurentSeries.Module.CoefficientWindow`)
- `TauCeti.LaurentSeries.rescale` (`TauCeti.RingTheory.LaurentSeries.Rescale`)
- `TauCeti.LaurentSeries.substAlgEquiv` (`TauCeti.RingTheory.LaurentSeries.Substitution.Coordinate`)
- `TauCeti.GlueingPair.finite_sections`, `TauCeti.GlueingPair.isIso_compareHom`, `TauCeti.GlueingPair.projective_sections` (`TauCeti.RingTheory.Patching.BeauvilleLaszlo`)
- `TauCeti.ExactSquare.canHomEquiv` (`TauCeti.RingTheory.Patching.Data`)
- `TauCeti.ExactSquare.isGlueable_iff_bijective_canUnit` (`TauCeti.RingTheory.Patching.Glueable`)
- `TauCeti.FormalCoordinate` (`TauCeti.RingTheory.PowerSeries.Coordinate.Basic`)
- `FormalCoordinate.Jet`, `FormalCoordinate.jetLimitEquiv` (`TauCeti.RingTheory.PowerSeries.Coordinate.Jet`)
- `TauCeti.Algebra.WeilRestriction` (`TauCeti.RingTheory.WeilRestriction.Basic`)
- `TauCeti.Algebra.WeilRestriction.instSmooth` (`TauCeti.RingTheory.WeilRestriction.Smooth`)

### TauCeti.Topology

- `TauCeti.SchemePointTopology.topology` (`TauCeti.Topology.Algebra.PointTopology.Scheme.Basic`)
- `TauCeti.SchemePointTopology.reductionHomeomorph` (`TauCeti.Topology.Algebra.PointTopology.Scheme.Reduction`)
- `TauCeti.FiniteStratification` (`TauCeti.Topology.Stratification.Finite`)

## Roadmaps that own plan nodes

The counts follow the folders `plans/Roadmap/<area>/` and `plans-proof/Roadmap/<area>/` for the statement and proof respectively. A roadmap specifies work. The index above records what can already be used at the pin. For each node, its `desc` distinguishes named targets from prerequisites.

| Area | Statement | Proof only | Sections and scope |
|---|---:|---:|---|
| GeneralizedCohomology | 7 | 0 | G2.11 covers mapping spaces, presheaves, the Ind-completion, Kan extensions, monoidal localization and the foundations for linear functors. See the division with E5 below. |
| EnhancedDerivedSheaves | 36 | 0 | E0.4–E0.7 for stability and the dg nerve, E1.4 and E1.8 for derived operations and scheme QCoh, E2.8 for Zariski descent as a prerequisite, E3.2 for adjoints, E5 for operads, presentability, descent and animation. |
| HermitianKTheoryOfPoincareCategories | 1 | 0 | §6.0 uses a t-structure on the triangulated homotopy category. |
| AnalyticStacks | 3 | 0 | §0.6 for sheafification, §§1.1–1.2 for QCoh as a prerequisite over ℤ, §1.5 for the t-structure on the classifying stack of a flat affine group. The plan needs QCoh over a commutative base ring. |
| LanglandsParameterStacks | 1 | 2 | §1.7 for faithfully flat descent of enhanced modules. The proof uses §1.12 on coadjoint quotients. |
| SchemeAndStackFoundations | 3 | 2 | §§1.18–1.21 for algebraic and quotient stacks, §2.18 for `perfect_generator`. The proof uses étale units and Tsen. |
| SchemeKTheoryOperations | 1 | 0 | §1.3 compares perfect objects of E1.8 with perfect objects of the derived category of module sheaves. |
| AlgebraicModuliForArithmeticGeometry | 4 | 0 | §§4.1–4.3 and 4.20–4.24 cover abelian gerbes, neutralization, contracted sums and the root gerbe on a scheme. The change of band of §§4.3 and 4.20 is at the pin, in the modules `TauCeti.CategoryTheory.Sites.Descent.ChangeBand.Stackification`, `TauCeti.CategoryTheory.Sites.Descent.ChangeBand.Functoriality` and `TauCeti.CategoryTheory.Sites.Descent.ChangeBand.Coherence`, and is no node. |
| ReductiveGroups | 8 | 4 | §§7.1–7.2, 7C, 8.2 and 9D.3–9D.5 for reductive groups, their root data and pinnings. §7.6(1,3) for root spaces and the Lie algebra of the unipotent radical. Layer 10 for highest weights. The proof uses complex points, parabolics, isogenies and covers. |
| ReductiveGroupsPartII | 5 | 2 | RG2.5.1 for the dual based root datum, the dual group, the changes of pinning and the torsor of the pinnings with a fixed torus and Borel subgroup, on which the points of the torus act; the plan uses no adjoint torus. For coweight parity use the lattice results in RG2.1.5 and RG2.5.1 and compare GeometricSatakeAndFusion §3.3. The identification in the dual centre still needs checking. The proof uses z-extensions. |
| MotivesAndAlgebraicCycles | 1 | 0 | §6.3 for the maps of the neutral Tannakian reconstruction over a field. The reconstruction of §§6.1–6.2 is at the pin, in the modules `TauCeti.CategoryTheory.Tannaka.Reconstruction.Coalgebra`, `TauCeti.CategoryTheory.Tannaka.Reconstruction.Equivalence`, `TauCeti.CategoryTheory.Tannaka.Reconstruction.Bialgebra`, `TauCeti.CategoryTheory.Tannaka.Reconstruction.HopfAlgebra` and `TauCeti.CategoryTheory.Tannaka.Reconstruction.Points`, and is no node. The finite type and connectedness criteria of §6.3 are at the pin, in the modules `TauCeti.CategoryTheory.Tannaka.Reconstruction.FiniteType` and `TauCeti.CategoryTheory.Tannaka.Reconstruction.Connected`, and are no nodes. |
| FormalConnectionsOpers | 1 | 0 | F3.1–F3.2 for formal loops, arcs, congruence subgroups, presentations and descent. |
| SheafTheoreticSmithTheory | 6 | 3 | §§3.0 and 6.2 for the local loop Grassmannian, Schubert strata, convolution, the Beilinson–Drinfeld Grassmannians over the powers of the affine line and semi-infinite orbits. The proof uses affine flags, Demazure resolutions and Iwahori–Weyl length. |
| ComplexComparisonPartII | 1 | 0 | C5.1 owns ordinary algebraic differential operators, principal parts and localization. |
| SpringerResolutionAndCharacteristicCycles | 4 | 3 | Layers 8–9 cover ordinary left D-modules and bounded derived operations on smooth separated finite type schemes of pure dimension over a field of characteristic zero. The proof uses §9.7 on regular holonomic modules, with their stability. |
| EtaleDualityAndPerverseSheaves | 1 | 1 | §5.5 for semisimple objects in an abelian category. The proof uses §5.10 on the complex decomposition theorem. |
| MixedHodgeModulesAndIrregularHodgeTheory | 0 | 4 | §§1.2–1.5 for constructible complexes, perverse sheaves and regular Riemann–Hilbert on smooth complex varieties. |
| AffineLieAlgebras | 0 | 1 | A2.2 for the critical level of a simple Lie algebra. |
| RefinedTraceMethods | 1 | 0 | §4.1 for the dual of a module category over a rigid base, from its dual over the base. Restriction of scalars, from the rigid base down, is a prerequisite of the symmetric monoidal structure of `Catdual_E` in §4.1 and of the two targets of §7.3 on smooth and proper categories. The roadmap works over spectra; the plan uses the base Vect_k. |
| **Total** | **84** | **22** | |

### Limits of existing providers

- **Enhanced categories.** G2.11 owns the symmetric monoidal foundation also cited as BordismFormalGroups F6.5. EnhancedDerivedSheaves E5:abstract.1–.2 gives the operadic generality for associative monoidal categories, left modules and linear maps. E0.6 and E5:abstract.4 need a triangulated homotopy category.
- **Continuity.** The plan lists `Infinity.continuousLinearFunctor` under G2.11. #62427 landed under E5:presentability.2. Its full subcategory tests preservation for diagrams in the ambient universe (`LinearFunctors.lean:159–164`). For E0.8 the objects live one universe above the small indices. Check the comparison on presentable categories before any decision about the node.
- **Right Kan extensions.** #52115 supplies a functor and a transformation with pointwise limit cones. G2.11 also asks for the mapping-space universal property. The restriction target for a full inclusion has narrower hypotheses than the general node.
- **Relative duality.** `Infinity.dualizableCategory` defines dualizability over a symmetric monoidal base and states nothing about a rigid base. RefinedTraceMethods §§4.1, 4.3 extend EnhancedDerivedSheaves E5:presentability.4: for a stable category that is dualizable over spectra, with a strongly continuous action of a rigid base, §4.1 constructs the dual over that base. It provides `Infinity.dualizableModule_iff_of_rigid` in two parts. The promotion (dualizable over the base implies dualizable over a locally rigid algebra, [RamziLocallyRigid] Proposition 4.17) is the named construction; a proof over a base V gives it for spectra. The restriction of scalars (dualizable over an algebra that is dualizable over the base implies dualizable over the base, [RamziLocallyRigid] Proposition 4.4) is a prerequisite and not a named target: the tensor product over E of two objects of `Catdual_E` is dualizable over E and must be dualizable over spectra, and §7.3 places a dualizable E-module in `Catdual_E`. Preservation of small limits follows from the duality among all module categories, by `Infinity.dualizableCategory` (3). A proof over spectra alone gives the base Vect_k. The two parts for the rigid algebra Vect_k show that a k-linear category is dualizable over Vect_k exactly when it is dualizable over spectra. An algebra that is locally rigid over Vect_k is locally rigid over spectra ([RamziLocallyRigid] Example 4.12), and a rigid one is rigid over spectra (Example 4.45).
- **Linear right adjoints.** E5:presentability.4 names `rigidRightAdjointLinearity` for strong symmetric monoidal functors between rigid categories. `Infinity.rightAdjoint_linear` is the general step of its proof in [RamziLocallyRigid] Observation 4.51: over an A that is locally rigid over V, an A-linear functor that is an internal left adjoint over V is an internal left adjoint over A (Proposition 4.18). Its hypothesis is that the mates over V are equivalences; the underlying right adjoint then preserves small colimits. Over Vect_k the hypothesis holds exactly when the underlying right adjoint preserves small colimits. Over a general V, that it preserves small colimits does not suffice. It is a prerequisite and not a named target. G2.11 constructs mates that can fail to be invertible, so these stay hypotheses.
- **Derived geometry.** SchemeAndStackFoundations §2.18 supplies the ordinary derived category with quasi-coherent cohomology. E1.8 supplies its enhancement. E2.8 uses the finite Zariski limit in the proof of `descendableCover_zariski`. E1.9 gives perfect pushforward under its hypotheses on algebraic spaces. Comparing these constructions with prestacks, handling the derived base and constructing the determinant on bundles remain necessary.
- **Groups.** Keep the full lattices, including the central torus and rank zero. ReductiveGroups §7.2 uses a split maximal torus and rank-one subgroups. With P = B and Levi T, §7.6(3) gives all the positive root spaces in Lie(N) for `Groups.borelUnipotentRadical`. It assumes the root datum and the Borel positive system. The splitting B = N ⋊ T still needs the group theorem. §9D.3 includes existence for root-free data and uniqueness with compatible pinnings. RG2.5.1 uses the flipped datum over ℤ; the plan takes the fibre over k of that group scheme (`Groups.langlandsDual`). The finite group characters of §7i.1 alone do not construct the normalized maps to 𝔾ₐ used by `Whittaker.character`.
- **Tannaka.** The neutral arguments of MotivesAndAlgebraicCycles §§6.1–6.5 are independent of its geometric Layer 5. TannakianCategories §§6.1–6.3 (#6890) cover rational representations, proalgebraic descent and local systems for open covers. These supply ordinary inputs to `Groups.RepresentationCategory`. The enhancement and de Rham moduli remain here. This roadmap and NonsymmetricTannakaReconstruction leave field reconstruction with MotivesAndAlgebraicCycles. For Satake, the symmetric tensor structure, fibre functor and identification of the reconstructed group still require proofs here.
- **D-modules and Satake.** The enhanced theory of right crystals, comparison across embeddings of singular schemes, half twist, de Rham Satake over a curve and Hecke action over the Ran space are local work. GeometricSatakeAndFusion uses torsion or ℓ-adic coefficients. Its Part II treats integral local models. GlobalShtukasAndFunctionFieldLanglands uses curves over finite fields.

## Accepted roadmaps that cover nodes written here

| Overlap | Boundary |
|---|---|
| AnalyticStacks §§0.13 and 1.2–1.5 | Its !-topology, completion of a scheme and bar construction for flat affine groups supply special cases. Keep `Derived.schemePrestack`, descent and comparison for schemes under the QCoh decision in `STATUS.md`. Review `Derived.schemePrestack` if the upstream construction supplies it. |
| PrismaticCohomologyPartII §4.0 and SchemeAndStackFoundations §1.22a | The former deals with QCoh on ordinary test rings, the latter with cohomological affineness and linear reductivity. Derived prestacks and 1-affineness need additional arguments. |
| JacobianChallengePartII §1.3a | The determinant of curve cohomology for families is an input to `Stacks.determinantBundle`. JacobianChallenge B.2 supplies the residue trace over the ground field. |
| AlgebraicModuliForArithmeticGeometry Layer 4 | Gerbes on a prestack, their trivializations and `Stacks.rootGerbe` still require the prestack construction. |
| FormalConnectionsOpers F3A.5 and EndoscopicTransferAndUnitaryTraceComparison §3.2 | Use SheafTheoreticSmithTheory §3.0 for the common local quotient. Passage to classical prestacks and the coordinate-free family stay here. |
| MixedHodgeModulesAndIrregularHodgeTheory §2.1 and SpringerResolutionAndCharacteristicCycles §11.3 | The exponential connection on a smooth variety and the strongly equivariant comparison on a flag variety cover parts of the D-module constructions. Keep the shift and the convention for right modules explicit. |
| HochschildHomologyAndHKR | The algebra case supplies a comparison for work on Hochschild cochains. The plan needs categories. |

## Roadmaps that nodes here use as inputs

- PadicMeasuresIwasawaAlgebras §5.1 and AlgebraicVectorBundles Layer 3 supply determinant lines and exterior powers. DerivedModuleAlgebra supplies algebraic inputs to the derived nodes.
- SchubertGeometry and FlagVarieties supply root coordinates and homogeneous spaces. ReductiveGroups Layer 3A.5f supplies the complex orbit maps with local sections used in the constructible comparison.
- EtaleDualityAndPerverseSheaves §§2.2–2.3 state the gluing of t-structures along a recollement (`gluingTStructures`) and the intermediate extension in a recollement, for pretriangulated categories. `DModules.holonomic_isLE_iff_forall_starPullback_isLE` and `DModules.intermediateExtension` take them when they are at the pin, and do not wait for them; the recollement of the holonomic complexes is written here.
- The linear patching input to `Hecke.loopGroupAction` is in Tau Ceti at the pin (`TauCeti.RingTheory.Patching.BeauvilleLaszlo`). The passage to G-bundles and gluing over the opens of the curve stay here.

## Open roadmap pull requests that would own plan nodes

[Proposals on GitHub](https://github.com/TauCetiProject/TauCetiRoadmap/pulls), by number and head on 2026-12-21. Keep the accepted providers until a proposal merges. Apply the provider decisions of `STATUS.md` or use `prompts/task-change.md`.

| Proposal | Head | Coverage and action if merged |
|---|---|---|
| [#2270](https://github.com/TauCetiProject/TauCetiRoadmap/pull/2270) InfinityCategoryTheory | `a6d792879dcb` | Check G2.11, E0.4–E0.7, presentability, Ind, Kan extensions, adjunctions, sheafification and t-structures against the relevant parts. StableInfinityCategories §§1.5–1.7 and Layer 2 name the triangulation and exact functors used by `Infinity.homotopyCategoryPretriangulated`. |
| [#5273](https://github.com/TauCetiProject/TauCetiRoadmap/pull/5273) InfinityCategoryTheory | `8734bf69001a` | A second proposal for foundations, Cartesian fibrations and straightening. Compare mapping spaces, the categorical equivalence criterion and the presheaf construction with #2270 and G2.11. |
| [#5464](https://github.com/TauCetiProject/TauCetiRoadmap/pull/5464) AdjointFunctorsAndLocalizations | `bd0b9dccee31` | §§2–3 compare mapping-space adjunctions with the homotopy 2-category. Check `Infinity.rightAdjoint`. §11.1 deduces total localization from fibre localizations, so the construction of the localized coCartesian fibration is still needed. |
| [#5451](https://github.com/TauCetiProject/TauCetiRoadmap/pull/5451) PresentableNCategories | `20d763dce4d2` | Layers 0–3 develop κ-compact generation and module categories using E5. For adjoints in h₂^κ, §7.4 requires the right adjoint to preserve colimits and κ-compact objects and have invertible linearity maps. Check its sufficient condition using dualizable generators. |
| [#7173](https://github.com/TauCetiProject/TauCetiRoadmap/pull/7173) DGAndStableInfinityCategories | `c5ebbbaababb` | §2.2 asks for the triangulation and the dg nerve comparison including signs, generalizing E0.6. Coordinate with #2270. §§3.1–3.2 treat compactly generated categories and compact-preserving maps. |
| [#6633](https://github.com/TauCetiProject/TauCetiRoadmap/pull/6633) MotivicHomotopyAndCobordismDictionary | `40a30ebb5ddd` | §6.5 states the triangulation and exact functor results in full generality and assigns them to StableInfinityCategories. #6850 (`3b71ffd9f8ce`) uses the generated t-structure results. |
| [#2450](https://github.com/TauCetiProject/TauCetiRoadmap/pull/2450) QuasicoherentSheavesOnPrestacks | `409f0a4e6e37` | §§1.2 and 2.2 supply the ℤ case of `Sheaves.QCoh` within the existing decision. Recheck `Derived.Sheafification`, `Sheaves.qcoh_descent` and the scheme comparison against §§3.1–3.4 and 5.1–5.4. Check §§6.2–6.3, 7.2–7.4 and 8.1–8.4 for t-structures, perfection, quotients and generation, with the size and base hypotheses. §6.2 tests connectivity at points under the small affine presentation or fpqc hypothesis. |

Related proposals have narrower scope. #3787 (`465abc42bdbb`) §§6.5–6.6 deals with bounded monoidal realization, #3788 (`1ad6b337a013`) with dg localization. #7182 (`8720b593883f`) uses #2450 on ordinary test rings. #6894 (`73174ec6d913`) treats the ordinary affine QCoh tensor equivalence, monoidal scalar extension and duals, and coherent sheaves in the locally Noetherian case. #6771 (`7bfbea6e7fbf`) concerns finite-rank complex local systems. None of these supplies the full enhanced construction over the Ran space.

## Tau Ceti pull requests toward plan nodes

Snapshot of 2026-12-21, 12:54–12:58 UTC. The checks of #64556, #64709, #64711 and #64718 include the submissions and their diffs through 13:34 UTC. The scan of direct imports ran at 13:45–13:52 UTC. The checks of #64725 and #64726 use their diffs at 13:55 UTC. The checks of #64735, #64739, #64741 and #64748 use their diffs at 14:23–14:32 UTC. [GitHub](https://github.com/TauCetiProject/TauCeti/pulls) numbers use # and [Forgejo](https://git.taucetiproject.org/TauCetiProject/TauCeti/pulls) numbers use !. Check the head before starting a dependent target. `STATUS.md` tracks the workers' own pull requests. These pull requests of the table are at the pin: #59287, #59537, #60436, #61708, #62502, #63019, #63093, #63661, #63697, #63960, #64027, #64499, #64739 and #64748. Closed on GitHub without a merge (read on 2026-12-24): #59493, #61620, #62486, #64711, #64718 and #64741.

| Node or input | Open work, retained branches and limits |
|---|---|
| `Infinity.mappingSpaces`, `Infinity.linearEquivalence` | #59138 proves the trivial fibration criterion with **intrinsic** weak equivalences of right mapping spaces. #59154 factors an arbitrary map through a categorical fibration. In #64741 precomposition by a map of simplicial pairs gives a bijection on relative homotopy classes into a Kan complex with prescribed boundary values, provided the ambient map and the map on subcomplexes are intrinsic weak homotopy equivalences. At the pin every intrinsic weak homotopy equivalence is a Kan–Quillen weak equivalence. The converse for Kan fibrations with Kan target remains open. |
| `Infinity.linearEquivalence` | #64739 fixes a common algebra restriction by two pullback squares over the nerve of `Assoc.toLM`. A linear functor induces categorical equivalences on all LM fibres if and only if it does on the module fibre. A coherent linear inverse still needs a proof. |
| `Infinity.presheafCategory`, `Infinity.rightKanExtension` | Detection of limit cones in a functor quasicategory by evaluation is at the pin (#64773); the retained branch of #62470 addresses the same. #59088 strengthens the pinned Yoneda results for right fibrations to a trivial Kan fibration of evaluation. #59113 lifts colimits to slices and limits to coslices. |
| `Infinity.symmetricMonoidalLocalization` | The route of the node uses the weighted nerve of a diagram of quasicategories and no straightening. #59094 computes the coCartesian edges, the fibres and the base change of the nerve of the Grothendieck construction of a diagram of categories; the weighted nerve of a diagram of simplicial sets is at the pin (#66590), with the localization of simplicial sets as a functor (#66534) and the comparison of the localizations of the nerves of an ordinary category and of a full subcategory that has a marked coresolution (#66560). #59095 constructs the category of coCartesian fibrations, and #59039, #59089, #59096, #59100, #59112, #59120, #59123 and #59140 cover lifts, markings, enrichment and straightening inputs; the node does not wait for them. |
| `Infinity.rightAdjoint` | #64711 gives preservation of existing colimits by a left adjoint and of existing limits by a right adjoint for diagrams of size `w` in `SSet.QCat.{max w u}`. The converse to the mapping-space criterion of #62110 and the existence theorem for presentable quasicategories remain open. |
| `Infinity.monoidalCategory` | The retained branch of #60672 addresses the implication from `SSet.SymmetricMonoidal` to `SSet.InfinityOperad`. |
| `Infinity.barrBeckLurie` | #59493 constructs cocones with identity leg at a terminal vertex, one input to E5:abstract.5. |
| `Infinity.homotopyCategoryPretriangulated` | #61110 characterizes exact functors of stable quasicategories. At the pin from #64735: pushout and pullback pasting and cancellation, and for `f : x → y` in a stable quasicategory the identification of the cofibre of `y → cofib(f)` with the suspension of `x` in the homotopy category. #66811, on main since 2026-12-30 and not at the pin, gives the preadditive structure, finite biproducts and the additivity of every shift. The rotation sign, the triangulated axioms and compatibility with shifts remain open. |
| `CategoryTheory.IsSemisimpleObject` | The retained branch of #61205 addresses the finite-biproduct definition and abelian closure results. Check all clauses before removing the node. |
| `Tannaka.reconstructionMap` | The reconstruction is at the pin and is no node: the commutative Hopf algebra, the braided equivalence and the monoidal fibre comparison (#61686), and the points as tensor automorphisms and the uniqueness of the Hopf algebra, with a comparison by corestriction (#64725). Corestriction along a bialgebra map is strong monoidal. The map and the closed immersion criterion for two neutral categories are not at the pin; they need transport along the equivalences. |
| `Groups.rootDatum`, `Groups.pinning_exists`, `Groups.splitReductiveGroup` | At the pin: the Weyl action of the centralizer of a character kernel (#64504), the lower bound on the number of fixed points of a split torus on a closed invariant subset of projective space (#64726), conjugacy of maximal tori and normalizer transitivity over algebraically closed fields of characteristic zero (#64680), extension of the field for maximal tori (#62289), the Kostant basis over the full cocharacter lattice with its Hopf operations (#61633), and big cell monicity for Chevalley groups (#63768). Open: #61279 treats generation on points for Chevalley groups, and #61741 treats unipotent groups in characteristic zero. |
| `Groups.simpleModule_highestWeight` | #61857 gives Weyl modules with simple heads for GLₙ. #61629, #61554 and #61519 concern distributions. #61708 treats coefficient spaces for SL₂. #63661 and #63697 concern induction of comodules. The general existence theorem for dominant characters remains. |
| `Stacks.algebraicStack` | At the pin: the associated fppf stack (#64314), the comparison of diagonal and point representability (#62345), equivalences of the source (#64379), and the composition of morphisms that are representable by algebraic spaces (#62485). The étale-local properties of morphisms of algebraic spaces, `TauCeti.AlgebraicGeometry.Spaces.EtaleLocal` (`TauCeti.AlgebraicGeometry.AlgebraicSpace.EtaleLocal`), are at the pin. !17952 addresses scheme descent in a special case. |
| `Stacks.quotientStack`, `Stacks.classifyingAbelianGerbe` | #61620 identifies objects of the quotient by a group action with torsors carrying an equivariant map. |
| `Stacks.neutralGerbeEquiv`, `Stacks.schemeRootGerbe` | At the pin from #64556: the equivalence to the pseudofunctor of torsors that sends an object to its Isom torsor. The comparison with the quotient stack remains open. #62486, closed on GitHub without a merge, compares restriction and contracted products. At the pin from #62460: the pseudofunctor of lifts as a fibre product. At the pin from #64862 and #64882: the band of the pseudofunctor of roots by μ_n, and the equivalence of the invertible sheaves with the torsors under 𝔾_m by frames with its compatibility with tensor powers; the compatibility asks for a weak sheafification of the topology and that its local isomorphisms are the locally bijective maps, which the pin has for the Zariski, the étale and the fppf topology. |
| `Sheaves.derivedQCoh_perfectGenerator` | #64027 generalizes ordinary extension by zero. #64499 addresses the Koszul criterion for the unit of restriction. #64718 addresses compactness of perfect objects in DQCoh on quasi-compact quasi-separated schemes. In #64748 a map in `D(A)` from a compact object to a complex with power torsion cohomology for each member of a finite family in the commutative ring `A` factors through a compact object with the same support condition. Extension from a quasi-compact open of an affine scheme and construction of one perfect generator remain open. #62502 is a finite free model over a Noetherian base. |
| `Sheaves.determinant` and curve inputs | !3826 gives determinant additivity for constant-rank finite projectives. #59287 treats norms of lines along finite locally free maps. #57395, #60436 and #62458 concern direct images and base change. #59537 compares traces on ℙ¹, #62144 treats finite trace duality and #62503 constructs Ω¹ for a morphism of schemes. |
| `Sheaves.QCoh`, `Infinity.rightAdjoint_linear` | #63093 and #63019 address ordinary module categories and linear functors. #62479 concerns the ordinary projection formula. #64598, on exactness and monoidal laws for derived tensor products, is closed without a merge; its author continues with #67411, #67412, #67413, #67426 and #67433. Enhanced comparisons remain. |
| `LoopGroups.FormalLoopGroup` | At the pin: the pole-bounded affine stages, the uniform comparison of bounds, and from #66159 their colimit along closed immersions and the comparison for 𝔾ₐ. Two clauses are not at the pin: the nonlift for μ_p, and the sheaf property of the loop group as a statement for the fpqc topology on commutative algebras (item `loop-group-sheaf-on-the-fpqc-site`), which the pin has in its affine form. |
| `AffineGrassmannian.LoopGrassmannian` | At the pin: the GLₙ lattice functor (#64567), and the fpqc quotient of loops by positive loops with its projection, base point, action, functoriality, local surjectivity and pullback square, with the check over the dual numbers for 𝔾ₘ (#61079). The compatibility of the quotient with products of groups and with extension of the field remains open. At the pin from #64709: part (1) of `ind-projective-ind-scheme`, finite 1-hypercovers and filtered colimits of fpqc sheaves, including functors of points of schemes. The ind-scheme presentation remains open. |
| `Constructible.ComplexPoints` | #46346 gives the analytic Lie group of points of a smooth affine group. The general variety case has wider scope. |

Of the changes to direct imports, #62503 on differentials is open. #59287, #59537 and #63960 are at the pin, and #54126 is closed without a merge. #59287 supplies the evaluation `TauCeti.AlgebraicGeometry.InvertibleSheaf.tensorDualUnitIso` of a line bundle on its dual, with its lemmas (`TauCeti.AlgebraicGeometry.LineBundle.Monoidal`), which `GLCinLean/AlgebraicGeometry/LineBundle/` uses.

### What is already available

- **At the pin.** The torsors of affine group schemes form an fppf stack (#61579). Perfectness of complexes of module sheaves agrees with perfectness of their images in the derived category (#62027 and #62412). There are site-level quotients (#60463), change of band with universal property (#55770), strictly perfect complexes (#60663), pointwise right Kan extensions (#52115), suspension and loop (#60652), the zero object and shift on the homotopy category (#61581), monoidal quasicategories (#60441), commutative algebra objects with forgetful functor (#60698) and the reconstruction bialgebra with braided equivalence (#60935). Check the extra hypotheses, examples and remaining clauses of each node.
- **Also at the pin.** The left-tensored category of #61559 encodes a module over a specified monoidal category when the full pullback along the nerve of `Assoc.toLM` is given. For full subcategories, #61697 gives the coCartesian fibration, the inclusion and the test on algebra objects. The Segal condition and the full subcomplex comparison for commutative algebras remain open. Relative operadic algebras (#62204), linear functors (#62427), mapping-space comparisons for adjunctions (#62110), extension of differential operators to localized modules (#62048), the maximal-torus decomposition for connected solvable affine groups over algebraically closed fields of characteristic zero (#51765), the GLₙ loop orbit map (#62354) and patching of lattices over the power series ring (#62040) are available for interface checks.

## Prior art in AxiomMath Stacks and Weil

AxiomMath Stacks (`5ed82d14634e8d9576bb844c7bd4e3da66d450e7`, Lean `v4.35.0`) and Weil (`27cdb2049be62ee2911429b47f54774078450e32`, Lean `v4.34.0-rc2`) are Apache-2.0. Before a port through the Worker, check the accepted target, hypotheses, axioms, dependencies and attribution. Relevant parts are StacksFrontier's cotangent complex, two-term determinant, algebraic stacks, formal spaces, de Rham cohomology, gerbes and Stacks 03RM, and Weil's complex points. Use the pinned APIs for the parts already available.

## Roadmap candidates (deferred)

The owner decides whether to submit. At each audit put a candidate to the owner only when all four triggers hold.

1. Tau Ceti main has merged code for the prerequisites in “Rests on”.
2. No accepted roadmap or open roadmap proposal covers the scope.
3. The candidate's nodes block the next local work, with no other module under `GLCinLean` ready.
4. A reviewer who knows the subject is known.

On 2026-12-21 triggers 3 and 4 fail for **every** row. The next work is on accepted roadmap targets and no reviewer is recorded for a new proposal. The State column evaluates 1 and 2. Partial overlap calls for narrowing the proposal before submission.

| No. | Candidate | Rests on | State |
|---|---|---|---|
| 1 | Algebraic D-modules on smooth varieties, duality and Riemann–Hilbert (math.AG) | Mathlib differentials, SchemeAndStackFoundations | Trigger 1 holds for the ordinary foundations, including principal parts and localization of differential operators (#62048). Trigger 2 fails for the smooth case under ComplexComparisonPartII C5.1, SpringerResolutionAndCharacteristicCycles Layers 8–9, FormalConnectionsOpers F2.2 and MixedHodgeModulesAndIrregularHodgeTheory §1.5. |
| 2 | Derived prestacks, completions, ind-schemes, mapping stacks and the de Rham prestack (math.AG) | EnhancedDerivedSheaves E5:animation, G2.11, DerivedModuleAlgebra | Trigger 1 fails. #52115 supplies pointwise extensions, while E5:animation.1 and .4 still need animated rings and modules. Trigger 2 fails by overlap with AnalyticStacks §§1.2, 1.4–1.5 and #2450. General mapping stacks and the de Rham prestack remain open. |
| 3 | QCoh, IndCoh, Ψ and singular support on prestacks (math.AG) | 2 | Trigger 1 awaits candidate 2 even with ordinary perfect complexes at the pin (#62027 and #62412). Trigger 2 fails by overlap with AnalyticStacks, PrismaticCohomologyPartII §4.0, LanglandsParameterStacks §§1.16–1.17 on classical complete intersections, and #2450. IndCoh with Ψ remains open. |
| 4 | Crystals and D-modules on prestacks (math.AG) | 1–3 | Trigger 1 awaits derived prestacks and IndCoh in 2–3. Trigger 2 holds for right crystals on prestacks. Ordinary differential operators on schemes cover only an input. |
| 5 | Ran space, factorization categories and chiral homology (math.AG) | 3, 4 | Trigger 1 awaits coefficients from 3–4. Trigger 2 holds for the Ran construction with these coefficients. The local convolution targets of SheafTheoreticSmithTheory do not cover it. |
| 6 | Bundles, determinant and square root, de Rham local systems and global nilpotent cone on a curve (math.AG) | 2, 3, ReductiveGroups, JacobianChallenge | Trigger 1 awaits 2–3 and the reductive group results. Trigger 2 fails by overlap with JacobianChallengePartII §1.3a and LanglandsParameterStacks §1.12. TannakianCategories §6.3 uses open covers. The de Rham moduli problem remains open. |
| 7 | Loop groups, Beilinson–Drinfeld Grassmannians, de Rham Satake, fusion and Hecke action (math.RT) | 1, 4–6 | Trigger 1 awaits 4–6. The GLₙ orbit map (#62354) is a special case. Trigger 2 fails by overlap with FormalConnectionsOpers, SheafTheoreticSmithTheory §§3.0 and 6.2 and MotivesAndAlgebraicCycles §§6.1–6.3. The de Rham family over a curve remains open. |
| 8 | Whittaker models, semi-infinite geometry and Eisenstein series (math.RT) | 4, 6, 7 | Trigger 1 awaits 4, 6 and 7. ReductiveGroups §7.6 covers Lie(N). Normalized simple root characters still require the root subgroups. Trigger 2 fails by overlap with local semi-infinite geometry in SheafTheoreticSmithTheory §6.2. The vacuum Poincaré object remains open. |
| 9 | Proof of de Rham geometric Langlands (math.AG) | 1–8 | Trigger 1 fails while 2–8 await foundations. Trigger 2 holds for the full de Rham proof. The statement takes precedence until the first goal passes. |

The first goal uses parts of candidates 1–8. Keep the statement, `Spectral.localization` and the examples here.
