# Change: the provider of QCoh on prestacks

Branch `proposal/qcoh-provider`. This file is the record of the change by `prompts/change.md`: the problem with its evidence, the options, the chosen option with its reasons, the edits on the branch, and the rounds with Codex and the checker. The reports of Codex are `notes/checks/qcoh-provider-codex-<round>.md`.

The proposal in short. `Sheaves.QCoh` becomes a roadmap node of the accepted roadmap AnalyticStacks, stated for a commutative base ring `R`: the coherent functor of module categories on the animated `R`-algebras, and its right Kan extension to all prestacks. The roadmap's case is `R = ℤ`, and the plan uses `R = k`. `Sheaves.qcohGlobalSections` stays here, its hold ends, and its claim gets the hypothesis that it needs. The t-structure and the comodule heart of `Rep(H)` become a second roadmap node of AnalyticStacks (§1.5). The change also adds the nodes that these nodes use and that the plan did not have: the presheaves of spaces with the Yoneda embedding, the sheaves of spaces on a site that is a quasicategory, the flat descent of module categories, the comparison of the modules of a discrete algebra with its derived category and the Zariski descent of the enhanced quasi-coherent category of a scheme (roadmap nodes), and, written here, the accessible prestacks, the covers of the étale and the Zariski topology, the descent of QCoh, the prestack of a classical scheme and the comparison of its QCoh. The object that the statement uses is unchanged.

## The problem

`STATUS.md`, "Held", holds two nodes: `Sheaves.QCoh` and `Sheaves.qcohGlobalSections`. The reason of the hold was that the roadmap pull request TauCetiRoadmap #1687 (AnalyticStacks) would own them. The hold ends when "#1687 merges and its stacks are checked against the plan's QCoh". #1687 merged on 2026-11-29 as `686a19aa`, at the head `d99fdc2b` that was compared before. So the provider of the two nodes must be decided now. `notes/audit-2026-11-30.md`, finding B1, states the question and three options. It also says that the change decides whether the t-structure and the heart of `Groups.RepresentationCategory` take AnalyticStacks §1.5 as their provider.

The decision is a big change (`AGENTS.md`, "Small and big changes"): a change of provider, and the release of a node under "Held".

## The nodes before the change

- `Sheaves.QCoh` (definition, open): "Enhanced quasicoherent sheaves: derived modules on affines, extended by descent; symmetric monoidal structure and pullbacks. Provider: here, by right Kan extension from `Derived.affineModules`. Roadmap EnhancedDerivedSheaves does not own QCoh on prestacks." Dependencies: `Derived.Prestack`, `Infinity.linearCategory`, `Infinity.rightKanExtension`, `Derived.affineModules`, `Sheaves.schemeQCoh`. Source: [IndCoh] §0.6.7.
- `Sheaves.qcohGlobalSections` (definition, open): "Derived global sections as the mapping object from the tensor unit, with projection formula. Provider: here." Dependencies: `Sheaves.QCoh`, `Infinity.rightAdjoint`.

The users. In `plans/`, 24 nodes depend directly on `Sheaves.QCoh`. Eleven nodes of the statement are above it: `QCohLS`, `DmodHalf`, `IndCohNilp`, `Psi`, `RepRan`, `Loc`, `vacuumPoincare`, `heckeActionRight`, `IsLanglandsFunctor`, `isLanglandsFunctor_iff` and the main theorem. Two nodes of `plans/` depend directly on `Sheaves.qcohGlobalSections`. In `plans-proof/`, ten nodes depend directly on `Sheaves.QCoh` and four on `Sheaves.qcohGlobalSections`.

The dependencies of `Sheaves.QCoh` below it are open roadmap nodes of EnhancedDerivedSheaves and GeneralizedCohomology G2.11: animated algebras and their modules, Kan extensions, presentable linear categories. So neither a writer here nor a worker can start it now.

## The evidence

The roadmap texts were read at TauCetiRoadmap main `5131b48b`. On 2026-12-01 `main` is `0dd63303`; the folders AnalyticStacks, EnhancedDerivedSheaves, PrismaticCohomologyPartII, LanglandsParameterStacks, SchemeAndStackFoundations and GeneralizedCohomology have no change between the two commits. #2450 was read at its head `26c8a4ff`.

### The sources of the plan

- [IndCoh] §0.6.7: "Conventions regarding the category of quasi-coherent sheaves on (pre)stacks follow those of [QCoh]. In particular, we shall denote by `QCoh^*_{DGSch^aff}` the corresponding functor `(DGSch^aff)^op → DGCat_cont`, by `QCoh^*_{PreStk}` its right Kan extension along the tautological functor `(DGSch^aff)^op ↪ (PreStk)^op`". The ground field has characteristic 0 (§0.6.1).
- [GRQCoh] §1.1.3 has the same definition, and §1.1.4 its value: "`QCoh(Y) ≃ lim QCoh(S)`, where the limit is taken over the category opposite to `(DGSch^aff)_{/Y}`".
- Sizes. [AGKRRV] §0.9.6: "All other algebro-geometric objects over e will be prestacks, i.e., accessible functors". [IndCoh] §0.6.2: "Throughout the paper we will ignore set-theoretic issues. The act of ignoring can be replaced by assuming that the ∞-categories and functors involved are κ-accessible for some cardinal κ".
- Global sections. [GRQCoh] §3.2.3: the direct image `f_*`, "being a right adjoint to a symmetric monoidal functor", is right-lax symmetric monoidal, with "the projection formula map" (3.5); "In general, the map (3.5) is not an isomorphism." [GLC1] §1.4.6 uses `Γ(LS_Ǧ, −)`.
- Descent. [GRQCoh] Theorem 1.3.4 (descent of QCoh on affine schemes for the flat topology), Corollaries 1.3.7 and 1.3.8 (QCoh does not change under sheafification), 1.3.11 (QCoh is the totalization over the Čech nerve of a cover) and 1.3.13 (for an n-coconnective stack, QCoh is the limit over the n-coconnective affine schemes).

So the sources define QCoh on all their prestacks, which are the accessible functors, as a right Kan extension of the functor of module categories on affine derived schemes. They need this functor on affines as a coherent functor, not only its values.

### AnalyticStacks (accepted, #1687)

1. *The functor on affines.* §1.1: "Let Sch^aff = Ring^op be the ∞-category of affine derived schemes (animated commutative rings) […]. Prove that R ↦ D(R) = Mod_R(D(ℤ)) and R ↦ D^cond(R) […] satisfy the hypotheses of 0.5 and so define presentable Künneth six-functor formalisms on (Sch^aff, all)". The datum of §0.5 is a functor: "Let D₀: C^op → CAlg(Cat∞) be given". The needs of §1.1 name "EnhancedDerivedSheaves E5:animation.4 (θ)".
2. *The extension.* §0.6, "Checks": "on objects of C the extended D agrees with the given one (D* of a sheaf is the right Kan extension, so D*(colim X_i) = lim D*(X_i))". The next check applies §0.6 to "the trivial topology", where the sheaves are all presheaves. §1.2, API: "AlgStk is an ∞-topos, D* extends to it with D(colim X_i) = lim D(X_i)".
3. *All presheaves.* §0.13 works with all presheaves: "Extend D_! by left Kan extension to presheaves on C_E", and "(3) D* inverts !-equivalences" is a statement about maps of presheaves.
4. *What is a named target.* §§0.6, 0.13, 1.1 and 1.2 name the six-functor formalism, the !-topology and `AlgStk`. The functor `D*` on presheaves is used in these statements and is not named as a target of its own. `Suggested.lean` has no declaration on modules.
5. *The base and the sizes.* The base is ℤ. §0.13 begins "Let C be a small ∞-category"; §1.1 takes all animated rings as `Sch^aff`. The roadmap does not say in which universe this is small; in such a universe its "presentable" fails for `Mod_B` when B is not zero.
6. *Schemes.* §1.2, API: "For a scheme X, D(X) is the ∞-category of quasi-coherent complexes of SchemeAndStackFoundations §2.18 (the limit over affine opens)." §2.18 of SchemeAndStackFoundations is the triangulated category `DQCoh`.
7. *Classifying stacks.* §1.5, a named target: "Let A be a static ring and G = Spec R a flat affine group scheme over A, R a Hopf algebra flat over A whose counit R → A has finite Tor amplitude. Let BG ∈ AlgStk be the geometric realization of the bar construction […]. Prove that D(BG) = Tot D(R^(⊗•)) carries a t-structure making e* t-exact, that D(BG)♡ is the abelian category of right R-comodules in A-modules".
8. *Formal completions.* §1.4 is for "a scheme X and a locally closed subset C ⊆ |X|".

### PrismaticCohomologyPartII (accepted, #1065)

§4.0 names the same construction as a target, for ordinary rings: "For a space-valued prestack X on rings, define `QCohPrestack(X)=lim_(R,x∈X(R))D(R)` in symmetric monoidal ∞-categories, with transitions `S⊗^L_R`− and all path coherences." Its API: "`QCohPrestack.eval`, `ofPoints`, `pullback` (precomposition, preserving colimits and tensor), `specEquiv` `(D(Spec R)≃D(R))`, `limitOfColimit`, `isEquiv_iff_eval`, `unit_eval`, `isDualizable_iff_perfect`". It also names `QCohPrestack.flatDescent`, `sheafificationEquiv` and `affinePushforward`.

### EnhancedDerivedSheaves and LanglandsParameterStacks (accepted)

EnhancedDerivedSheaves, "Conventions", "Definitional order": "the description of quasicoherent sheaves on a prestack as a limit of module categories over its affine points is not owned here". E5:animation.4 states the modules of one animated algebra, for every commutative base ring R: "For `B ∈ AnimAlg_R` put `Mod_B = Mod_{θB}(D(R))`", with *animatedModules*, *animatedModules_discrete* ("`Mod_B ≃ D(B)` for discrete B") and *animatedModules_baseChange*. It states no functor `B ↦ Mod_B`. LanglandsParameterStacks §1.7 names descent of module categories along faithfully flat maps of animated rings.

### #2450 QuasicoherentSheavesOnPrestacks (open)

State on 2026-11-30: open, head `26c8a4ff`, labels `awaiting-review`, `awaiting-dependencies`, `ai-found-no-errors`; last change on 2026-11-26. It depends on the open #2270, which waits for its author.

- §2.2: "Define `QCoh : PreStk_T^op → CAlg(Ĉat∞)` as the right Kan extension along `Spec` of `Spec A ↦ Mod_A` (1.2), taken in symmetric monoidal ∞-categories", for three categories `T` of test rings: ordinary rings, animated rings and `CAlg(D(ℤ)_{≥0})`. All three are over ℤ.
- "Downstream consumers": "**AnalyticStacks** §§1.1–1.2 builds `D(R) = Mod_R(D(ℤ))` on animated affines and extends it, as a limit over affines, to sheaves for its !-topology. 2.2 is that extension on every animated prestack, so its `D*` on those sheaves is the restriction of the animated `QCoh`."
- "Scope and ownership", Layer 1: "EnhancedDerivedSheaves states the module ∞-category, extension of scalars and the categorical base-change formula of a single algebra […] and the modules of a single animated ring (E5:animation.4); it states neither the coherent functor nor these module-theoretic properties".
- "Conventions", "Universes": test rings are u-small, prestacks take values in the spaces of the universe u+1, and "`QCoh(X)` is an object of `CAlg(Ĉat∞)`", the quasicategories of the universe u+1; presentability is claimed "if X is a u-small colimit of affines" (§2.3).
- §5.3 compares QCoh of its `h_X`, the functor of points of a scheme on ordinary rings, with `Dqc(X)`.

### Tau Ceti at the pin `77a90af2`

Tau Ceti has the quasicategory of quasicategories `SSet.catInfty`, the quasicategory of spaces `SSet.spaces` with `SSet.spacesToCatInfty`, the pointwise cones of a right Kan extension `SSet.comma.pointwiseCone`, and symmetric monoidal quasicategories `SSet.SymmetricMonoidal`. It has no animated ring, no existence theorem for right Kan extensions, no Yoneda embedding of a quasicategory and no presentable quasicategory. `TauCeti.AlgebraicGeometry.Descent.qcohPseudofunctor` is the pseudofunctor of the abelian categories of quasi-coherent modules on schemes, for fpqc descent. It is another object. `TauCeti.ComoduleCat` is the category of comodules over a coalgebra, abelian for a flat coalgebra.

## What the evidence shows

1. **The object of the plan is the object of the accepted roadmaps.** The plan's QCoh is the right Kan extension of `B ↦ Mod_B` along the opposite of the Yoneda embedding of the affine derived schemes. AnalyticStacks states this functor on affines as the datum `D₀` of its §1.1, and its right Kan extension as `D*` of §§0.6 and 1.2. PrismaticCohomologyPartII §4.0 names the same limit as a target, with its API, for ordinary rings.
2. **No stack of the !-topology is needed.** The audit compares the plan's QCoh of a prestack with `D` of the image of the prestack in `AlgStk`, by §0.13 (3). This step is not needed: `D*` is a functor on all presheaves, and the plan's QCoh is this functor. So the ℵ₁-compact !-equivalences, the class of stacks `AlgStk`, and Layer 0 (correspondences, the construction principle) do not enter the definition. `LS_Ǧ`, `Bun_G`, the de Rham prestacks and the prestacks over the Ran space are presheaves, so they are in the domain.
3. **Two parts are prerequisites and not named targets.** These are the coherent functor `B ↦ Mod_B` and its right Kan extension to presheaves. Tau Ceti's `AGENTS.md` allows new mathematics that "supplies a prerequisite that a specific target needs". Both parts are such prerequisites: of AnalyticStacks §§1.1–1.2, and, with ordinary rings, of the named target `QCohPrestack` of PrismaticCohomologyPartII §4.0.
4. **Every outcome of #2450 gives the same provider.** If #2450 merges, its §§1.2 and 2.2 name these parts as targets of Tau Ceti, over ℤ. If it closes, the accepted AnalyticStacks and PrismaticCohomologyPartII remain. In both cases the functor is a part that a Tau Ceti roadmap covers. #2450 decides only which roadmap text the case `R = ℤ` cites.
5. **The base ring.** The accepted roadmap is over ℤ, and the plan is over a field `k`. The supplier of the affine values, *animatedModules*, has the base ring `R` as a parameter. A functor stated for every commutative ring `R` has the roadmap's functor as the case `R = ℤ` and the plan's functor as the case `R = k`; it is a generalization of the roadmap's statement. A functor stated only over ℤ would give the plan's functor only through two comparisons that no node states and that E5:animation.1 and E5:animation.4 do not name: animated `k`-algebras as animated rings under `k`, and `Mod_{θ_k B}(D(k)) ≃ Mod_{θ_ℤ B}(D(ℤ))` for an animated `k`-algebra `B`, naturally and with the tensor products.
6. **The sizes.** The points of a prestack can exceed the universe of the algebras. The roadmap does not fix the sizes, so the node fixes them as its own reading, the one of #2450: algebras of a universe u, spaces and limits of the universe u + 1, and small colimits and presentability for the universe u. The statement agrees with it: `DGCat k` is in `Type (u + 2)` and the objects of a DG category are in `Type (u + 1)` (`GLCinLean/Statement/Enhanced.lean`).
7. **Accessibility gives presentability.** A prestack is a small colimit of affine derived schemes exactly when it is accessible: it has small values and preserves κ-filtered colimits for some small κ. For these QCoh is presentable. The condition is sufficient and not necessary. The prestacks of the sources are the accessible functors, so the sources have QCoh(Y) in `DGCat_cont` for every prestack. `Derived.Prestack` holds all functors, so each node that needs QCoh(Y) as a DG category needs Y accessible. A prestack that is not accessible can have a unit whose endomorphism ring is not small; then QCoh(Y) is not presentable and has no global sections with values in `Vect_k`.
8. **The classifying stack.** AnalyticStacks §1.5 names, as a target, the t-structure and the comodule heart of `Tot D(R^(⊗•))` for a flat affine group whose counit has finite Tor amplitude. Over a field of characteristic 0 every affine group scheme of finite type is smooth, so the hypothesis holds for every group of the plan. The category `Tot D(R^(⊗•))` is QCoh of the realization of the bar construction among the prestacks; the plan's `BH` is its étale sheafification, and QCoh does not change under it ([GRQCoh] Corollary 1.3.8).

## The options

**(a) Change of provider.** `Sheaves.QCoh` becomes a roadmap node of AnalyticStacks, as a prerequisite and not a named target. `Sheaves.qcohGlobalSections` and the theorems on QCoh stay here.

**(b) The provider stays here, and the hold ends.** A writer writes both nodes in this repository when their dependencies are in Tau Ceti.

**(c) The hold continues until #2450 is decided.**

## The choice: (a), for a commutative base ring

`Sheaves.QCoh` is a roadmap node, `plans/Roadmap/AnalyticStacks/QCoh.toml`, with two parts for a commutative ring `R`: (1) the coherent functor `B ↦ Mod_B` on the animated `R`-algebras, which is the functor of the node `Derived.affineModules` with values in presentable categories; (2) its right Kan extension along the opposite of `Spec` to the prestacks over `R`, with the pullbacks, the unit, the tensor products, the linear structure over `D(R)`, and presentability for the small colimits of affines. `Sheaves.qcohGlobalSections` stays here and is no longer held.

The reasons, by the criteria of `prompts/change.md`.

*"Sources of code".*

- "Parts covered by a Tau Ceti roadmap go to Tau Ceti […]. The roadmap owns these parts, so a second copy here would compete with it." Points 1 and 4 show that this functor is such a part now, and stays one whatever happens to #2450. Option (b) writes a second copy. Option (c) waits for a pull request whose outcome does not change the provider.
- The project made the same decision for other prerequisites that are not named targets: `Infinity.compactObject_iff_homotopyCategory`, the groupoid of roots, the derived tensor product with a sheaf of bimodules (`STATUS.md`, "Decisions taken"). The rule there applies here: if Tau Ceti's review declines the prerequisite as outside the roadmap, the node comes back through `prompts/change.md`.
- Neither option can start now: both wait for the roadmap nodes on animated algebras, their modules, Kan extensions and presentable categories. After that, (a) costs the review of two pull requests in Tau Ceti.
- The same rule decides the t-structure of `Rep(H)`: AnalyticStacks §1.5 names it as a target, under a hypothesis that every group of the plan satisfies (point 8). So it is a roadmap node, `Groups.classifyingStackQCohTStructure`, and `Groups.RepresentationCategory` keeps the definition and the comparison with the bar construction.

*"Lean code".*

- Natural generality. The definition needs no field and no characteristic. The general statement is for a commutative base ring, and the plan's QCoh over `k` is its case `R = k`. Option (b) would state it for the field `k` only.
- "Never duplicate Mathlib or Tau Ceti, not even as a thin wrapper, a restatement or a parallel API." With (a), this repository has no declaration for QCoh itself: the nodes here use the Tau Ceti declaration at `R = k`. The form of (a) in the audit keeps "the specialization to prestacks over `k` and its `Vect_k`-linear structure" here. This proposal does not: point 5 shows that a specialization from ℤ needs two comparisons that the base ring parameter avoids, and the linear structure over `D(R)` is induced by the pullback along `Y → Spec R`, so it is part of the functor.
- One construction. The limit over the points of a prestack is the same construction for ordinary rings (PrismaticCohomologyPartII §4.0) and for animated algebras. The target item asks for one construction with both as cases.

*"The statement".*

- The object is the one of [IndCoh] §0.6.7 and [GRQCoh] §§1.1.3–1.1.4: the right Kan extension of the functor of module categories on affine derived schemes. Nothing is weakened, no conclusion becomes a hypothesis, and no placeholder enters the library.
- The node records three differences from the sources, each with its kind. A generalization: the base is a commutative ring. A generalization: all functors are prestacks, where the sources take the accessible ones; for the accessible ones with small values the node's QCoh(Y) is presentable and is the one of the sources, because limits in `DGCat_cont` are limits of the underlying categories ([GRQCoh], before Corollary 1.3.5: "the forgetful functor `DGCat_cont → 1-Cat` preserves limits"). A reformulation: animated algebras in place of the connective commutative algebras, which agree over a field of characteristic 0 (`Derived.commutativeAlgebraToConnectiveCommAlg_isEquivalence`).

### Why not (b)

(b) is right only if no Tau Ceti roadmap covers the functor. Two accepted roadmaps cover it, and an open one names it. With (b), the repository would hold a copy of a construction that Tau Ceti needs for its own targets, for one field. (b) gains no time, because the work cannot start before the roadmap nodes below it.

### Why not (c)

The condition of the hold is met. A longer hold needs a reason, and the only candidate is that #2450 states the definition more exactly than AnalyticStacks. Point 4 shows that the provider is the same in both outcomes. (c) has no date: #2450 waits for #2270, which waits for its author. During (c) the target list cannot plan the item.

## What the users of `Sheaves.QCoh` get

- **The domain.** All prestacks over `k`: the functors from the animated `k`-algebras to spaces. `LS_Ǧ` (`LocalSystems.DeRham`, a mapping prestack), `Bun_G`, the de Rham prestacks (`DModules.crystals_descent_of_classicallyFormallySmooth`, `DModules.IsULA`) and the prestacks over the Ran space (`Ran.Representations`) are in it. No user is restricted to a class of stacks.
- **The functoriality.** QCoh is a functor on the opposite of the prestacks with values in symmetric monoidal categories. So the users get the pullback along every map, coherent in the maps (`Sheaves.upsilon`, `Sheaves.sheafOfCategories`), its symmetric monoidal structure and so the module structures over `QCoh(Y)` (`Sheaves.passable_tensorBaseChange`, `DModules.IsULA`), limits of QCoh along colimits of prestacks (`Ran.Representations`, the Čech nerves of `DModules.crystals_descent_of_classicallyFormallySmooth`), and the affine values `Mod_A` (`Sheaves.passable`, `Examples.pointQCohEquivVect`).
- **The linear structure and presentability.** For `R = k`, QCoh(Y) is linear over `QCoh(Spec k) = Vect_k`, by the pullback along `Y → Spec k`. It is an object of `Infinity.linearCategory`, the type that `Statement.DGCat` stands for, when Y is accessible (`Derived.IsAccessible`). For `Statement.QCohLS`, the node `LocalSystems.DeRham` now states that `LS_H` is accessible, by the closure properties of that predicate.
- **The t-structure.** `Sheaves.QCoh` states no t-structure, before or after this change, so no user loses one. The t-structure of `Rep(H) = QCoh(BH)` is now the roadmap node `Groups.classifyingStackQCohTStructure`. `Sheaves.Coherent` and `Examples.pointQCohEquivVect` use a t-structure of QCoh of a scheme, which no node defines; "Open points" records it. The t-structures of `Statement.TStructuredDGCat` are those of IndCoh (`Sheaves.indcohTStructure`).
- **The direct image and global sections.** `Sheaves.qcohGlobalSections` and `Sheaves.properPerfectPushforward` define them here, as right adjoints of the pullbacks of the functor.

## The edits on the branch

The branch is on `main` `675379c`, which states the functor `B ↦ Mod_B` in the node `Derived.affineModules`.

Roadmap nodes:

1. `plans/Roadmap/AnalyticStacks/QCoh.toml`, `GLCinLean.Sheaves.QCoh`: moved here with the same id, kind and source key. Part (1) is the refinement of the functor of `Derived.affineModules` to presentable categories and colimit-preserving functors; part (2) is its right Kan extension. The node has the sizes, the differences from the sources and the provider. Its dependencies are `Derived.affineScheme`, `Derived.affineModules`, `Infinity.presheafCategory`, `Infinity.rightKanExtension`, `Infinity.linearCategory`, `Infinity.limits` and `Infinity.mappingSpaces`.
   - Removed dependency `Derived.Prestack`: a roadmap node cannot depend on a node written here, and no roadmap node of `plans/` does. The two nodes share their carrier, the roadmap node `Infinity.presheafCategory`.
   - Removed dependency `Sheaves.schemeQCoh`: the definition does not use QCoh of a classical scheme. The nodes that use the comparison depend on `Sheaves.qcoh_schemePrestack_equiv_schemeQCoh`.
2. `plans/Roadmap/AnalyticStacks/ClassifyingStackTStructure.toml`, `GLCinLean.Groups.classifyingStackQCohTStructure`, new: the t-structure of the totalization of the module categories of the bar construction of a flat affine group whose counit has finite Tor amplitude, and the equivalence of its heart with the comodules (AnalyticStacks §1.5, a named target).
3. `plans/Roadmap/AnalyticStacks/Sheafification.toml`, `GLCinLean.Infinity.sheafification`, new: the sheaves of spaces on a site that is a quasicategory, the sheafification, its left exactness and the criterion of local lifting (a prerequisite of AnalyticStacks §0.6).
4. `plans/Roadmap/GeneralizedCohomology/Presheaf.toml`, `GLCinLean.Infinity.presheafCategory`, new: the presheaves of spaces on a quasicategory with the Yoneda embedding (G2.11, “Coherent model diagrams and stable enhancements”). `Derived.Prestack`, `Sheaves.QCoh` and `Derived.commutativeAlgebra` depend on it.
5. `plans/Roadmap/LanglandsParameterStacks/FlatDescent.toml`, `GLCinLean.Sheaves.affineModules_flatDescent`, new: faithfully flat descent for the module categories of animated algebras (LanglandsParameterStacks §1.7, a named target), stated for a commutative base ring as `Sheaves.QCoh` is.
6. `plans/Roadmap/EnhancedDerivedSheaves/AnimatedModules.toml`, `GLCinLean.Derived.affineModules_discrete`, new: `Mod_B ≃ D(B)` for a discrete `B`, natural in `B` (E5:animation.4, the named target `animatedModules_discrete`). It is the node that `Derived.affineModules` and the open item `animatedModules_discrete` of `STATUS.md` ask for.
7. `plans/Roadmap/EnhancedDerivedSheaves/SchemeQCohDescent.toml`, `GLCinLean.Sheaves.schemeQCoh_zariskiDescent`, new: `Sheaves.schemeQCoh` of a quasi-compact quasi-separated scheme is the limit over the finite intersections of a finite cover by quasi-compact opens (a prerequisite of E2.8 `descendableCover_zariski`).

Nodes written here (`plans/GLCinLean/AlgebraicGeometry/`):

8. `Sheaves.qcohGlobalSections` (`Sheaves/QCoh.toml`): the claim changes. It is now for the prestacks Y whose QCoh(Y) is presentable, as the right adjoint of the pullback along `Y → Spec k`, which is `Infinity.internalHom` from the unit; the projection formula is the map of [GRQCoh] (3.5), an equivalence for dualizable V and, when the global sections preserve colimits, for every V. Before, the node claimed global sections "with projection formula" for every prestack, which is false in two ways.
9. `Derived.Prestack`: its carrier is `PreStk_k` of `Sheaves.QCoh`, the presheaves of `Infinity.presheafCategory`, with the sizes of `Sheaves.QCoh`; the difference from [AGKRRV] §0.9.6 (all functors, where the source takes the accessible ones) is recorded as a generalization.
10. `Derived.IsAccessible`, new (`Derived/Accessible.toml`): the accessible prestacks, which are the small colimits of affine derived schemes, with the closure properties that give the accessibility of the prestacks of the plan. It is the one node that states this criterion. `LocalSystems.DeRham` states that `LS_H` is accessible and depends on `Derived.schemePrestack` for the curve. `Sheaves.sheafOfCategories` and `Sheaves.externalProduct_isEquivalence_of_dualizable` are for accessible prestacks; the proof sketch of the second uses small presentations.
11. `Derived.Sheafification`, new (`Derived/Sheafification.toml`): the étale and the Zariski covers of the derived affine schemes; the sheaves and the sheafification are those of `Infinity.sheafification`. `Stacks.ClassifyingStack` and `Derived.IsArtinStack`, which name the étale topology, depend on it.
12. `Sheaves.qcoh_descent`, new (`Sheaves/Descent.toml`): QCoh does not change under étale sheafification and is the totalization over the Čech nerve of a surjection of sheaves, from `Sheaves.affineModules_flatDescent`.
13. `Derived.schemePrestack`, new (`Derived/SchemePrestack.toml`): the prestack of a classical scheme, as the Zariski sheafification of the left Kan extension of its functor of points.
14. `Sheaves.qcoh_schemePrestack_equiv_schemeQCoh`, new (`Sheaves/QCohOfScheme.toml`): the equivalence of QCoh of the prestack of a quasi-compact quasi-separated scheme with `Sheaves.schemeQCoh`, with the unit, the perfect objects, the naturality in the scheme, the affine case and the global sections; its route compares `Sheaves.qcoh_descent` with `Sheaves.schemeQCoh_zariskiDescent` through `Derived.affineModules_discrete`. Provider: here, decided again when a roadmap with this statement is accepted, as `STATUS.md` records for `Sheaves.qcoh_compactGeneration_of_qcqsScheme`. This node and `Derived.schemePrestack` are the ones that the open item "The prestack of a classical scheme, and its QCoh" asks for at the end of the hold.
15. `Sheaves.qcoh_compactGeneration_of_qcqsScheme` names the two new nodes and depends on them. `DModules.rightCrystals_equiv_dModules` depends on the comparison and says where it uses it. `Sheaves.qcqsScheme_passable` no longer calls `Sheaves.QCoh` held.
16. `Groups.RepresentationCategory`: the provider of its parts. Here: the definition `Rep(H) = QCoh(BH)`, the symmetric monoidal equivalence with the totalization over the bar construction (by `Sheaves.qcoh_descent`), the tensor product of the heart and its dualizable objects. Roadmap: the t-structure and the equivalence of the heart with the comodules, by `Groups.classifyingStackQCohTStructure`.
17. Dependencies only, `Derived.Prestack` added, because they reached it only through `Sheaves.QCoh`: `Sheaves.sheafOfCategories`, `Sheaves.PerfectComplex`, `Sheaves.externalProduct_isEquivalence_of_dualizable`.
18. `Derived.affineModules` (a roadmap node of `main`): its last sentences name `Derived.affineModules_discrete` and part (1) of `Sheaves.QCoh`.

`plans-proof/`: `Stacks.unipotentTorsorFiltration` depends on `Sheaves.qcoh_schemePrestack_equiv_schemeQCoh`, because it compares ordinary cohomology with the enhanced global sections.

Records:

19. `docs/blueprint-providers.md`: a row for AnalyticStacks with its three nodes in "Roadmaps that own plan nodes", and the new nodes in the rows of EnhancedDerivedSheaves, GeneralizedCohomology and LanglandsParameterStacks; in "Accepted roadmaps that cover nodes written here", the rows of AnalyticStacks §§1.2 and 1.5 and of PrismaticCohomologyPartII name the new nodes; the paragraph after the table of inputs, the row of #2450 and the row of TauCetiRoadmap in "Snapshot" name the new owner. `plans/Roadmap/` has eighteen areas.
20. `docs/worker-targets/targets.md`, "Notes (not targets)": two items, `animated-module-category-functor` and `quasicoherent-sheaves-on-prestacks`. They are notes because they wait for targets that have no item. Their texts are there.

Checks on the branch: `lake exe tracker lint` has no errors, `python3 tools/check-module-cycles.py` finds no cycle (215 module plans, 327 nodes), and `python3 tools/check-upstream-names.py` confirms every pair.

## What the session does after agreement

- `STATUS.md`, "Held": remove the row. No node is held.
- `STATUS.md`, "Current state", "Plan": 327 planned declarations in 215 module plans; 221 are written here, and 106 belong to eighteen roadmap areas.
- `STATUS.md`, "Decisions taken", a text: "**The provider of QCoh on prestacks** (date, with `prompts/change.md`). Tau Ceti provides `Sheaves.QCoh`, for a commutative base ring `R`: the functor `B ↦ Mod_B` of `Derived.affineModules` with values in presentable categories, and its right Kan extension to all prestacks, with the pullbacks, the tensor products and the linear structure over `D(R)` (roadmap AnalyticStacks §§1.1–1.2 with §0.6, case `R = ℤ`; PrismaticCohomologyPartII §4.0 names the same construction for ordinary rings). Both parts are prerequisites and not named targets, the base ring is a generalization, and the sizes are the node's own reading; if Tau Ceti's review declines a part, restricts it to `R = ℤ` or fixes other sizes, the node comes back through `prompts/change.md`. Tau Ceti also provides: the t-structure and the comodule heart of QCoh of a classifying stack (`Groups.classifyingStackQCohTStructure`, AnalyticStacks §1.5); the sheaves of spaces on a site that is a quasicategory (`Infinity.sheafification`, a prerequisite of AnalyticStacks §0.6); the flat descent of module categories (`Sheaves.affineModules_flatDescent`, LanglandsParameterStacks §1.7, for a commutative base ring); the presheaves of spaces with the Yoneda embedding (`Infinity.presheafCategory`, GeneralizedCohomology G2.11); `Mod_B ≃ D(B)` for a discrete `B` (`Derived.affineModules_discrete`, EnhancedDerivedSheaves E5:animation.4); and the Zariski descent of the enhanced quasi-coherent category of a scheme (`Sheaves.schemeQCoh_zariskiDescent`, a prerequisite of EnhancedDerivedSheaves E2.8). Written here: `Sheaves.qcohGlobalSections` (for the prestacks whose QCoh is presentable), `Derived.IsAccessible`, `Derived.Sheafification` (the covers), `Sheaves.qcoh_descent`, `Derived.schemePrestack`, `Sheaves.qcoh_schemePrestack_equiv_schemeQCoh`, the definition and the tensor structure of `Groups.RepresentationCategory`, and the theorems on QCoh. `Derived.Prestack` holds all functors, and the nodes that need a DG category state that the prestack is accessible. If TauCetiRoadmap #2450 merges, `Sheaves.QCoh` names its §§1.2 and 2.2 as the source of the case `R = ℤ`, which is within this decision; the provider of `Derived.Sheafification`, of `Sheaves.qcoh_descent` and of the comparison for schemes is then decided again. The record is `notes/changes/qcoh-provider.md`."
- `STATUS.md`, "Open items": remove "The prestack of a classical scheme, and its QCoh" and "`animatedModules_discrete`" (their nodes exist), and add the open points below.
- The module doc comment of the root file `GLCinLean.lean`, "Differences from the sources", now, a text: "[GRQCoh] §1.1.3, a misprint: for a map `f : Y′ → Y` of prestacks, the last display of the section (page 4 of the PDF) prints `f^* : QCoh(Y′) → QCoh(Y)`. The definition before it, a functor on the opposite of the prestacks, and the formula of §1.1.4 give `f^* : QCoh(Y) → QCoh(Y′)`, as [IndCoh] §0.6.7 has it. The plan node `Sheaves.QCoh` uses this direction; its declaration does not exist yet." Codex checked the display against the PDF in round 4.
- The monitor: remove TauCetiRoadmap #1687 from the watched pull requests; keep #2450 and #2270.
- `notes/audit-2026-11-30.md`, finding S1, item 5 (the quotation of EnhancedDerivedSheaves in `Sheaves.QCoh`) is part of the new text of the node. Do not apply it again.
- No worker changes: the two items are notes, and AnalyticStacks has no author worker.

## Open points

These are gaps of the plan that this change found and does not close. Each exists on `main` before the change. Each is a text for `STATUS.md`, "Open items".

1. **Accessibility is stated for `LS_H`, for the prestack of a scheme and for its powers and de Rham prestacks only.** `Derived.IsAccessible` has the closure properties, and `LocalSystems.DeRham` and `Derived.schemePrestack` use them. The other nodes that use QCoh, IndCoh or crystals of a prestack as a DG category do not yet say that the prestack is accessible; each says so when the work reaches it. They are: `Statement.RepRan`, through `Ran.Representations`, which is QCoh of the spread classifying stack, a relative mapping prestack out of formal discs that `Derived.IsAccessible` (3) does not cover; `Sheaves.qcaGlobalSections_continuous`, with `Stacks.IsQCA` and `Derived.IsArtinStack`, where no node states accessibility; `Sheaves.IndCoh` and `DModules.RightCrystals` on the prestacks locally almost of finite type; and `Bun_G`, the other prestacks over the Ran space and the Hecke stacks.
2. **No node defines a t-structure on QCoh of a prestack.** [GRQCoh] §1.5.1 defines it: an object is connective when its values at all points are. `Sheaves.Coherent` (bounded complexes with coherent cohomology) and `Examples.pointQCohEquivVect` ("compatible with […] the t-structures") use one. No accepted roadmap names it for prestacks on animated algebras; #2450 §6.2 would.
3. **Roadmap targets without an item or without a node.** The roadmap nodes that this change adds (`Infinity.presheafCategory`, `Infinity.sheafification`, `Sheaves.affineModules_flatDescent`, `Derived.affineModules_discrete`, `Sheaves.schemeQCoh_zariskiDescent`, `Groups.classifyingStackQCohTStructure`) have no item in `docs/worker-targets/targets.md`; their prerequisites have none either. The session adds the items when the prerequisites have items. `categoricalModuleBaseChange` (EnhancedDerivedSheaves E5:presentability.2), which `Sheaves.externalProduct_isEquivalence_of_dualizable` names, has no plan node; neither have `enhancedPullback` and `enhancedPushforward` (E1.4), which `Sheaves.qcoh_schemePrestack_equiv_schemeQCoh` (3) and (5) use.

Two more facts, for the record. AnalyticStacks §1.4 is near `Sheaves.qcoh_formalCompletion_localization`, for a scheme and a closed subset that is cut out locally by finitely generated ideals; the provider record lists it, and this change leaves it. Tau Ceti's review may restrict the targets to `R = ℤ`; the plan then needs the two comparisons of point 5 of "What the evidence shows" as nodes, by a change with `prompts/change.md`.

## The rounds

### Round 1 (Codex, and the checker of `prompts/check.md`)

Codex agreed with the choice of the provider and with the base ring parameter, and had eight objections and three remarks (`notes/checks/qcoh-provider-codex-1.md`). The checker agreed with the change of provider and with the new text of `Sheaves.QCoh`, and had one mismatch, two unsure points and six smaller points.

| Finding | Answer |
|---|---|
| Codex 1, checker M1: global sections need not exist for every prestack | Right. `Sheaves.qcohGlobalSections` is for the prestacks whose QCoh is presentable, and names the example. |
| Codex 2: the projection formula is false without a hypothesis | Right. The node states the map, the dualizable case and the case where the global sections preserve colimits, and gives the counterexample. |
| Codex 3, checker U2: the node gives no presentable category to its users | Right. Part (g) gives presentability for the small colimits of affines. In round 2 the predicate became the node `Derived.IsAccessible`. |
| Codex 4: the variance of the Kan extension | Right. The node, the items and this record say: along the opposite of `Spec`, the limit over the opposite of the category of points, and `B ⊗_A F(η) ≃ F(η ∘ Spec φ)`. |
| Codex 5: the hypotheses on `M` in the item | Right. `M` has values in the presentable stable symmetric monoidal quasicategories whose tensor product preserves small colimits in each variable. |
| Codex 6, checker (d): the waits of the items | Right. The items name `SSet.spaces`, `SSet.catInfty` and `SSet.comma.pointwiseCone` as on main, name the targets without an item, and need `compact-objects-and-ind` in place of the item for a field. |
| Codex 7: the two scheme nodes | Right. `Derived.schemePrestack` and `Sheaves.qcoh_schemePrestack_equiv_schemeQCoh` are new nodes, and their users depend on them. |
| Codex 8: the provider of the t-structure of `Rep(H)` | Right. It is the roadmap node `Groups.classifyingStackQCohTStructure` (AnalyticStacks §1.5). |
| Codex 9, 10, 11 (remarks) | Done: the quotations of #2450, the checks `QCoh(Spec 0)` and "homotopy classes", the count of ten nodes of `plans-proof/`. |
| Checker U1: the universe of `Derived.Prestack`, and [AGKRRV] §0.9.6 | Done: the carrier and its sizes are those of `Sheaves.QCoh`, and the difference is recorded as a generalization. The carrier is not changed to accessible functors. |
| Checker (a), (b), (c), (e), (f) | Done: the sizes are the node's own reading and the return clause names them; the base ring is called a generalization; the difference on `DGCat_cont` is recorded; the texts for "Open items" and the state of TauCetiRoadmap main are in this record. |

### Round 2 (Codex)

Codex closed three findings of round 1 (4, 8, 11), kept six open with what was still needed, and had four new objections and three remarks (`notes/checks/qcoh-provider-codex-2.md`).

| Finding | Answer |
|---|---|
| Round 1, 1: global sections on the larger domain, with values in the next universe | Not added. No node of the plan uses global sections of a prestack whose QCoh is not presentable: the users are `Sheaves.qcaGlobalSections_continuous`, `Groups.representationCategory_compactlyGenerated_rigid` and four nodes of `plans-proof/`, for stacks or for passable prestacks, whose QCoh is presentable by their hypotheses, and [GLC1] §1.4.6 uses `Γ(LS_Ǧ, −)`. `AGENTS.md`, "Lean code": "no abstraction that nothing uses". The checker's M1 asked for the restriction. The node says that it defines nothing outside its hypothesis. Codex closed this in round 3. |
| Round 1, 2: the internal Hom | Right. `Γ(Y, F)` is `Infinity.internalHom` from the unit, with `V ⊗ O_Y ≃ p^* V`, and the node depends on it. |
| Round 1, 3: which result gives presentability to the users | Right. `Derived.IsAccessible` is a new node with the closure properties (colimits, limits, mapping prestacks, de Rham prestacks, sheafification, locally almost of finite type with small values). `LocalSystems.DeRham` states that `LS_H` is accessible; `Sheaves.sheafOfCategories` and the external product are for accessible prestacks. The constant prestack on a large discrete space is a check of the node. The other prestacks of the plan are open point 1. |
| Round 1, 5: the sizes of the item | Right. The item fixes `u`: `T` small for `u + 1`, fibres presentable for `u`, spaces, colimits of prestacks and limits of `u + 1`. |
| Round 1, 6: the coherence step of the first item | Right. The item names straightening over a base that is not small (E0.7) or the route of *derivedFamily* (E5:abstract.3). |
| Round 1, 7: Zariski descent of `Sheaves.schemeQCoh`, and global sections | Right. The comparison node is natural for all maps of schemes and identifies the global sections as functors to `Vect_k`. In round 3 the descent became a roadmap node. |
| Round 1, 9 and 10 (remarks) | Done: the row of #2450 states §8.4 with its hypotheses and §8.2; the node has the check `R = 0` and says "when B is not zero". |
| New 1: `Derived.Prestack` has no dependency for its carrier | Right. The carrier is the new roadmap node `Infinity.presheafCategory` (G2.11), on which `Derived.Prestack` and `Sheaves.QCoh` depend. The mapping prestack stays in `Derived.MappingPrestack`. |
| New 2: the diagrams of the external product are not small | Right. The proof sketch uses small presentations of the two prestacks and the base change of module categories. |
| New 3: the descent inputs | Right. `Sheaves.affineModules_flatDescent` (roadmap, LanglandsParameterStacks §1.7), `Derived.Sheafification` and `Sheaves.qcoh_descent` are new nodes; the comparison for schemes, `Derived.schemePrestack`, `Groups.RepresentationCategory`, `Stacks.ClassifyingStack` and `Derived.IsArtinStack` depend on them. The descent is stated for the étale topology, for which the plan sheafifies. |
| New 4: the tensor product of the heart of `Rep(H)` | Right. `Groups.RepresentationCategory` states, as its own part, that the equivalence with the bar construction is symmetric monoidal and linear, that the tensor product preserves the heart, and that the equivalence of the heart with the comodules is symmetric monoidal over the forgetful functors. |
| New 5, 6, 7 (remarks) | Done: [GRQCoh] Proposition 1.4.4 and the orientation in the comparison node; sufficient and not necessary; RC26a Lemma 2.2.5; the snapshot. |

### Round 3 (Codex), and the rebase on `main` `675379c`

Codex closed nine findings and kept four objections (`notes/checks/qcoh-provider-codex-3.md`): three of the earlier rounds with one more step each, and one new. After the round the branch was rebased on `main` `675379c`, where `Derived.affineModules` states the functor `B ↦ Mod_B`.

| Finding | Answer |
|---|---|
| Round 1, 3: `LocalSystems.DeRham` does not reach `Derived.schemePrestack` | Right. The node names the prestack of the curve, cites `Derived.schemePrestack` (6) and depends on it; it also covers the powers of the curve. |
| Round 1, 7: the owner of the Zariski descent of the enhanced category | Right. It is the new roadmap node `Sheaves.schemeQCoh_zariskiDescent`, a prerequisite of E2.8 `descendableCover_zariski`, whose proof route “writes `Dqc(X)` as a finite limit of the Dqc of intersections”. The comparison node uses it for a finite affine cover, first for a separated scheme and then in general. |
| Round 2, 3: sheafification on a site that is a quasicategory | Right. It is the new roadmap node `Infinity.sheafification` (a prerequisite of AnalyticStacks §0.6; E2.7 names `spaceSheaves` for a small site). `Derived.Sheafification` keeps the covers and applies it, and its provider is decided again if #2450 merges. |
| New 1: two providers of the small-presentation criterion | Right. `Sheaves.QCoh` (g) keeps only "a small colimit of affines has a presentable QCoh"; the criterion is `Derived.IsAccessible` (1), written here. |
| Round 1, 1 (remark): "all for stacks" | Done in the answer of round 2 above. |
| Round 1, 10 (remark): the evidence record | Done: "when B is not zero". |
| Round 2, 1 (remark): the mapping prestack | Done: `Derived.Prestack` names `Derived.MappingPrestack`. |
| Round 2, 5 (remark): the provider table and AnalyticStacks §1.2 | Done: the row says that the roadmap identifies `D(X)` by the limit over the affine opens, and what the node adds. |
| Round 2, 6 (remark): part (3) of the classifying stack node | Done: the third part of the roadmap's target is no part of the node, because no node of the plan uses it; the node says what it would use. |
| New 2 (remark): the provider of the Yoneda embedding, and the base change of module categories | Done: the item names G2.11 and `Infinity.presheafCategory`; the external product says that it waits for `categoricalModuleBaseChange`, which has no plan node (open point 3). |
| New 3 (remark): the direction of `f^*` in [GRQCoh] §1.1.3 | Recorded in `Sheaves.QCoh` as a correction of a source, from the converted text. This branch does not edit Lean files; the entry of the root file is in the list of the session. |
| The rebase | `Sheaves.QCoh` (1) is the refinement of the functor of `Derived.affineModules`, and not a second functor. `Derived.affineModules_discrete` is the node for `animatedModules_discrete` that `main` asks for; the comparison for schemes and the classifying stack node use it. The item `animated-module-category-functor` serves `Derived.affineModules` and needs `animated-to-calg`. |

### Round 4 (Codex): agreement

Codex closed every open finding and has no open objection (`notes/checks/qcoh-provider-codex-4.md`): "I agree with the provider change at `4fbf7a8`", "Open objections: 0". It made five remarks, which the last commit of the branch applies:

| Remark | Edit |
|---|---|
| 1: the quantifier of local lifting | `Infinity.sheafification` (4) says that the arrows along which the point lifts, up to homotopy, form a covering sieve, and that the lifts need not be compatible; the check is `Spec ℂ → Spec ℝ`. |
| 2: flat descent does not wait for the Kan extension | `Sheaves.affineModules_flatDescent` takes its cosimplicial diagram from `Derived.affineModules` and no longer depends on `Sheaves.QCoh`. |
| 3: two cross-references | `Derived.Prestack` cites `Derived.IsAccessible` (1); `Sheaves.QCoh` and this record cite `Derived.commutativeAlgebraToConnectiveCommAlg_isEquivalence`. |
| 4: the check of the first item | The comparison at a discrete algebra is `Derived.affineModules_discrete` and no part of the item. |
| 5: the two rows of the provider record | The row of AnalyticStacks credits EnhancedDerivedSheaves with the functor of `Derived.affineModules`; the row of #2450 lists the three providers to decide again if it merges. |

The planner and Codex agree, after four rounds.

### Round 5 (Codex, run by the session) and the final check

Codex read the branch at `7275b5e` and has no open objection (`notes/checks/qcoh-provider-codex-5.md`). The final checker of `prompts/check.md` found no mismatch. The last commit applies their small points: the overlap of `Derived.schemePrestack` with AnalyticStacks §1.2 (4), with the node kept here; the wider open point 1; `IsAccessibleFunctor` of E0.8 in `Derived.IsAccessible`; the route of AnalyticStacks for `Sheaves.qcoh_descent` (3) and (4); the text for the root file on the misprint of [GRQCoh] §1.1.3; the users of `Derived.schemePrestack`; the coherence of `Derived.affineModules_discrete` (2) as a prerequisite; a source for `Sheaves.schemeQCoh_zariskiDescent`; `Groups.classifyingStackQCohTStructure` on `Derived.affineModules`, with the uniqueness of its t-structure; and the area that writes the functor of the note `animated-module-category-functor`.
