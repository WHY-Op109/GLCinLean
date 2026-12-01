# Change: the comparison of the animated algebras is split into the functor and the theorem

Branch `proposal/split-commutative-algebra-to-connective`, on `main` at `a019880`. Steps 1 to 5 of `prompts/change.md`, for finding B2 of `notes/audit-2026-11-30.md`. The reports of Codex and the answers are `notes/checks/split-commutative-algebra-to-connective-codex-<round>.md` and `…-answers-<round>.md`. Four rounds were run. Codex's fourth report, on the commit `e7f1849`, has no open objection; its two remarks are applied. The project's checker found no mismatch in the first form of the branch, and its findings are applied (`…-answers-1.md`).

Sources read: TauCetiRoadmap `main` at `cfd97711`, whose `EnhancedDerivedSheaves/README.md` is the file of the amendment `7ccd8fa9` (#1630), with the README of `f0c3cfbb` (#908) for comparison, and `Suggested.lean`; Tau Ceti at the pin `77a90af2`; the papers under `references/papers/`; [LurieHA] in the author's PDF of 18 September 2017, [LurieSAG] in the author's PDF of 3 February 2018 and [LurieHTT] in the author's PDF of 9 April 2017; the notes of the split of 2026-11-19 (`notes/checks/roadmap-node-splits-*.md` at the commit `e1fbfab`). Line numbers of the README are those of the file at `cfd97711`.

## Summary

The finding is right in its main point, and the node is split on the branch into three nodes. Two prerequisite nodes are new.

- `Derived.commutativeAlgebraToConnectiveCommAlg` keeps its id and is the functor `θ` from the animated commutative algebras to the connective commutative algebra objects of the derived category, for every commutative ring, with three consequences: it preserves small colimits; the underlying object of `θB` has the underlying space of `B`; so it is conservative and preserves small limits. `Derived.affineModules` depends on it as before.
- `Derived.commutativeAlgebraToConnectiveCommAlg_isEquivalence` is the theorem that `θ` is an equivalence over a commutative ℚ-algebra, with the checks over ℚ and over 𝔽_2.
- `Derived.commutativeDGAlgebraToCommAlg_isLocalization` is the comparison with the commutative DG algebras. No accepted roadmap has it as a target, so it is written here (`plans/GLCinLean/AlgebraicGeometry/Derived/`).
- The two theorems stay in `plans/`, as the comparison results for the definition of the derived affine schemes. No statement of a definition uses them. A node whose proof uses one of them gets the dependency then.
- `Infinity.commutativeAlgebraObject` (E5:abstract.2) and `Infinity.derivedModules` (E5:abstract.4, the derived category of a commutative ring with its tensor product) are new prerequisite nodes of the functor. Before, the plan had no node for them, and the tracker did not show the wait.
- No claim is dropped and no statement is weaker. What changes is the order: the placeholders of the statement can be replaced before the two theorems are formalised. Until then the agreement of the animated test objects with the papers' rests on the citation in the module doc comment of `GLCinLean.lean`.
- The finding needs two corrections. First, the split removes the spectral theorem `moduleSpectra_equiv_derived` from what the functor and the definition `Mod_B = Mod_{θB}(D(R))` use mathematically; but the roadmap builds E5:spectra-comparison before E5:animation.4 and lists that theorem under the needs of `animatedToCAlg` and of `animatedModules`. Whether the review of Tau Ceti accepts the functor before the spectral comparison is open, and until it does the build order of the roadmap holds for the items. Second, the comparison `Mod_B ≃ D(B)` for a discrete `B` (`animatedModules_discrete`) is no plan node today; it is the affine case of an input of `Sheaves.qcoh_compactGeneration_of_qcqsScheme`.

## 1. The problem

On `main` the node `Derived.commutativeAlgebraToConnectiveCommAlg` (`plans/Roadmap/EnhancedDerivedSheaves/AnimatedModules.toml`) has three clauses: (1) the functor `θ` (`animatedToCAlg`); (2) the theorem that `θ` is an equivalence over a commutative ℚ-algebra (`animatedToCAlg_equiv_of_rational`); (3) the comparison with the commutative DG algebras, for which “The roadmap cites [LurieHA] Proposition 7.1.4.11 … and names no declaration”. Its user in `plans/` is `Derived.affineModules`, whose text uses the functor: “the modules, in the derived category of k, over the commutative algebra object θB”. `Sheaves.QCoh`, `Sheaves.PerfectComplex`, `Sheaves.passable` and `Derived.affineCotangentComplex` depend on `Derived.affineModules`, and 148 of the 312 nodes of `plans/` are above the comparison node.

A roadmap node is removed from the plan only when its whole declaration is at the pin ("Plan" in `AGENTS.md`). So `Derived.affineModules`, and with it `Sheaves.QCoh` and the placeholders above it, wait for clauses (2) and (3). Two waits follow that no definition needs:

- The roadmap puts `moduleSpectra_equiv_derived` (E5:spectra-comparison: spectra, the tensor product of presentable categories, Eilenberg–Mac Lane rings) under the needs of the target. These targets have no plan node, so `lake exe tracker ready` does not show the wait.
- Clause (3) has no target in the roadmap at all. A node with this clause cannot be completed by the roadmap as it stands.

A third defect shows in the same node: the functor is stated for every commutative ring, and its dependencies are `Infinity.derivedVect`, which is the case of a field, and three nodes that stand for targets without a node (`Infinity.linearCategory`, `Infinity.moduleCategory`, `Infinity.compactGeneration`).

## 2. Evidence

### 2.1 The roadmap

- Line 45, “Conventions”, **Definitional order** (new in #1630): “The enhanced derived category of a ring or of a ringed site is defined from Mathlib's `DerivedCategory` through the dg nerve of K-injective complexes (Sections 0.1 and E1.3). For a commutative ring R, the spectral description, `D(R) ≃ Mod_{HR}(Sp)` as symmetric monoidal presentable stable ∞-categories, is a theorem of Layer E5:spectra-comparison (*moduleSpectra_equiv_derived*; HA Theorem 7.1.2.13, p. 1212), so every statement made for one description transfers to the other”, and “The dg-nerve definition is primary because the derived category, its pretriangulated structure and quasicategories exist in Mathlib, whereas spectra and ring spectra are targets of later layers”.
- Line 21, “How to read the build”: “Build the abstract Eilenberg–Mac Lane comparison in E5:spectra-comparison before E5:animation.4.”
- Line 1966, E5:animation.4, **Animated rings and connective commutative algebras** (*animatedToCAlg*): “There is a sifted-colimit-preserving functor `θ : AnimAlg_R → CAlg(D(R)_{≥0})` extending the inclusion of polynomial R-algebras as discrete commutative algebras. It is an equivalence when R contains `ℚ`.” Its citation ends: “HA formulates these with modules over R viewed as a discrete `E∞`-ring; HA Theorem 7.1.2.13, p. 1212, identifies that category symmetric monoidally with `D(R)`, which is the form used here.”
- Line 1968: “Provide *animatedToCAlg*, *animatedToCAlg_polynomial* (`θ(R[x₁, …, x_n])` is the polynomial algebra, discrete), *animatedToCAlg_equiv_of_rational* and *simplicialAssociative_equiv*.” The functor and the theorem are separate declarations of one passage.
- Line 1976, its proof route, in two sentences. For the functor: “Polynomial algebras are flat and their tensor products are discrete, so the inclusion of `Poly_R` preserves finite coproducts; extend by *animationExtension*.” For the theorem: “Over `ℚ`, free commutative algebra objects on flat modules are polynomial because homotopy orbits of `Σ_n` on a `ℚ`-vector space are its coinvariants, and both sides are generated by them under sifted colimits.” Neither sentence uses a spectrum.
- Line 1978, its needs: “*moduleSpectra_equiv_derived*; *animationExtension*; *animatedAlgebras*; *operadicAlgebras*; *derivedTensor_symmetricMonoidal*; *enhancedDerived*.” The line is the same in the README of #908; the amendment did not add it.
- Line 1828, the needs of *moduleSpectra_equiv_derived*: “*spectra*; *presentableTensor*; *leftModuleObjects*; *derivedTensor_symmetricMonoidal*; *stableMonoidal_homotopyCategory*; *enhancedDerived*; *IsCompactlyGenerated*.”
- Line 1980, **Modules over animated rings** (*animatedModules*): “For `B ∈ AnimAlg_R` put `Mod_B = Mod_{θB}(D(R))`, modules in the sense of *leftModuleObjects*. … For discrete `B, Mod_B ≃ D(B)`, and extension of scalars along `A → B` is `− ⊗ᴸ_A B`. (HA Definition 4.2.1.13, p. 507, and Theorem 7.1.2.13, p. 1212; …)”. Line 1982: “Provide *animatedModules*, *animatedModules_discrete* (`Mod_B ≃ D(B)` for discrete B) and *animatedModules_baseChange*.” Line 1990, its needs: “*moduleSpectra_equiv_derived*; *animatedToCAlg*; *leftModuleObjects*; *animatedAlgebras*; *enhancedDerived*.”
- Line 1897, E5:animation.1, *animationExtension*: “The extension preserves all colimits exactly when the input preserves finite coproducts (D having them).”
- Line 1428, E5:abstract.2, *operadicAlgebras*: “`CAlg(C)` is the case `O = Comm`”, with *commutativeAlgebras* and *algebraForget*.
- `Suggested.lean` states nothing of E5:animation or E5:spectra-comparison (lines 75–78: these layers “lack animated rings” and “lack spectra, ring spectra”).

So the roadmap states the functor and the theorem as two declarations with two proof routes, and the spectral theorem enters through the needs line, the build order (line 21) and the form of the citation of [LurieHA], not through the routes. The build order is a fact of the roadmap that the plan cannot change.

- Line 1484, E5:abstract.4, *derivedTensor_symmetricMonoidal*: “For a small ringed site with O commutative, `D∞(O)` carries a symmetric monoidal ∞-category structure … obtained by applying the supplied monoidal localization to the symmetric monoidal category of K-flat complexes and the quasi-isomorphisms between them”. The plan node `Infinity.derivedVect` is its case of a field.

### 2.2 The papers

- [AGKRRV] §0.9.6 (`references/papers/2010.01906v2/src/text.tex`, line 2206): the derived affine schemes are “by definition the opposite category of the category of connective commutative algebras in `Vect_e`”.
- [Crystals] §0.1.3 (`references/papers/1111.2087v4/src/Crystalstext.tex`, lines 328–331): “Since we work over a field k of characteristic zero, we shall use connective commutative DG k-algebras as our model of derived rings”; §0.6.4 (lines 811–812): “the ∞-category opposite to that of *connective* commutative DG algebras over k”.
- [IndCoh] §0.6.7 (`references/papers/1105.4857v7/src/IndCohtext.tex`, lines 905–925): QCoh is a functor on the affine DG schemes, and QCoh of a prestack is its right Kan extension.

With the plan's definitions, QCoh of `Spec B` for an animated algebra `B` is `Mod_{θB}(Vect_k)`, which is the paper's QCoh of the spectrum of the algebra object `θB`. The definition uses the functor and nothing else. The theorem enters at one place: it says that the test objects `Spec B` are all the derived affine schemes of the papers. That is the reformulation that the module doc comment of `GLCinLean.lean` records under “Differences in the definitions that the statement uses”.

### 2.3 [LurieHA] and [LurieSAG]

- [LurieSAG] Construction 25.1.2.1 (p. 1687) is the functor of the plan, for every commutative ring R: “there is an essentially unique functor Θ : CAlg^Δ_R → CAlg^cn_R which commutes with small sifted colimits and restricts to the identity on Poly_R”. Proposition 25.1.2.2: “(1) The functor Θ preserves small limits and colimits. (2) The functor Θ is conservative. (3) If R contains the field Q, then Θ is an equivalence of ∞-categories.” Its proof of (1) and (2) compares the two functors to spaces, `A ↦ Ω^∞` of the underlying module of `Θ(A)` and `A ↦ A(R[x])`, with [LurieHA] Proposition 1.4.3.9 and Corollary 3.2.3.2. Its proof of (3) is the route by free algebras.

- Warning 7.1.4.21 (p. 1227): “For any commutative ring R … the fully faithful embedding N(Poly_R) → CAlg^disc_R ⊆ CAlg_R extends in an essentially unique way to a functor N(A^o) → CAlg_R which preserves sifted colimits. However, this functor is generally not an equivalence unless R contains the field Q of rational numbers.” This is the functor of the plan, for every commutative ring.
- Proposition 7.1.4.20 (p. 1226) is the equivalence for a ℚ-algebra. Its proof (the paragraph before it) uses that `R[x] ≃ Free(R)` is a compact projective generator of the connective commutative algebras (Corollary 7.1.4.17, from Proposition 7.1.4.12) and HTT Proposition 5.5.8.25. It uses the modules over R only as a presentable symmetric monoidal category with its connective part.
- Proposition 7.1.4.11 (p. 1223) is the comparison with the commutative DG algebras, for a ℚ-algebra: “N(CAlg^dg(R)^c)[W^{-1}] ≃ CAlg_R”.
- Corollary 3.2.3.2: when the tensor product is compatible with sifted colimits, `CAlg(C)` has them and “The forgetful functor θ : CAlg(C) → C detects K-indexed colimits”. Proposition 3.2.4.7: the symmetric monoidal structure of `CAlg(C)` is coCartesian, so the coproduct of two commutative algebra objects is their tensor product. Proposition 2.2.1.1 with Remark 2.2.1.2: a full subcategory that contains the unit and is closed under the tensor product is symmetric monoidal. `Infinity.commutativeAlgebraObject` cites them.
- Remark 1.3.4.16: the underlying ∞-category of a model category with functorial factorizations is the same whether one inverts the weak equivalences of all objects or of the cofibrant ones. The DG node uses it to pass from Proposition 7.1.4.11, which is stated for cofibrant commutative DG algebras, to all of them.

### 2.4 The users

Users are the nodes that list the node under `deps`, in `plans/` and `plans-proof/`.

| User | What its text uses | On the branch |
|---|---|---|
| `Derived.affineModules` (`plans/`) | “the commutative algebra object θB”: the functor | depends on the functor |
| `SpectralProof.factorizationVacuum_almostULA` (`plans-proof/`) | a connective algebra in Vect_k that “corresponds … to an almost finite type animated k-algebra”: essential surjectivity, so the theorem on `θ`, and not the DG comparison | depends on the theorem on `θ` |

Three nodes name the comparison in their text without depending on it: `Derived.commutativeAlgebra` and `Derived.affineScheme` (the reformulation and its justification) and `Infinity.enhancedDerivedCategoryTStructure` (a user list). A search of the `desc` of all the nodes of `plans/` for commutative algebra objects, relative spectra and rings of functions finds no other node that turns an algebra object of Vect_k into an affine scheme. I read the matches, not every node in full.

One node may use the theorem in its proof without naming it. `Ran.Representations.equivCollisionLimit`, a definition below the Hecke action, follows [RaskinCPSII] §§A.3–A.5 (`references/papers/RaskinCPSII-2018-09-05/src/cpsii-excerpt.tex`, lines 316–350), which take “a commutative algebra” `A ∈ Vect` and commutative algebras of D-modules in place of affine schemes. Raskin allows “possibly non-connective commutative algebras” (§A.2); the theorem of this change is about the connective commutative algebra objects of `D(k)` only. Whether the proof of that node uses it, and what it uses for the commutative algebras of D-modules, is a question of that proof and not of this change. So the claim of this note is about statements: no statement of a definition uses the theorem. The theorem node names this node, and a node whose proof uses the theorem gets the dependency then, as a small change of `deps`.

### 2.5 The earlier decision

The split of 2026-11-19 made the comparison node. Its proposal says: “The comparison stays below the statement: `Sheaves.QCoh` depends on `Derived.affineModules`, which depends on the comparison”, and its checker: “The comparison is a stated node below every statement node that uses the algebras.” The reports of Codex (five rounds) do not ask for this; they correct the hypothesis of the DG clause, the id and the record in `GLCinLean.lean`. So the position of the theorem below the statement was a consequence of the bundle and a reassurance, not a condition that one of the two checkers set.

Three other records bear on it:

- `STATUS.md`, "Faster within Tau Ceti's rules": “a dependency between two roadmap nodes stays in the plan only when the statement or the definition of the upper node needs the lower one”. The definition of `Derived.affineModules` needs the functor only.
- `STATUS.md`, "Open items": the comparison node states a localization of quasicategories in clause (3) without a dependency on `Infinity.IsLocalization`; “add the dependencies, or move a clause to a node of its own if no user of the node uses it”.
- `plans/README.md`: `plans/` holds “the comparison results for its definitions (independence of the pinning, the half twist)”, and `Satake.isLanglandsFunctor_iff_of_changePinning` is such a theorem that no node uses. The comparison of the second property of the statement with [GLC1] Cor. 1.6.5 is in `plans-proof/`, because it needs the coarse functor.

### 2.6 The dependency graph

| | `main` (`a019880`) | branch |
|---|---|---|
| Nodes of `plans/` | 312 in 201 module plans | 316 in 205 |
| Nodes of `plans/` above the functor | 148 (the bundle) | 150 |
| Nodes of `plans/` above the theorem on `θ` | 148 (the bundle) | 1 (the DG comparison) |
| Nodes of `plans/` above the DG comparison | 148 (the bundle) | 0 |
| Roadmap nodes in the longest chain to `Derived.commutativeAlgebraToConnectiveCommAlg` | 8 | 7 |
| … to `Derived.affineModules` | 9 | 8 |
| … to `Sheaves.QCoh` | 9 | 8 |
| … to `Derived.affineCotangentComplex` | 10 | 9 |
| … to the theorem on `θ` | — | 8 |

The count of roadmap nodes in a chain does not show the work in a node. On the branch the chain to `Sheaves.QCoh` passes through `Infinity.derivedModules`, the tensor product over a commutative ring, where `main` had `Infinity.derivedVect`, the case of a field.

## 3. The options

1. **Split into the functor, the theorem on `θ` and the DG comparison; the functor keeps the id; the two theorems stay in `plans/`, the DG comparison as a node written here; the commutative algebra objects and the derived category of a commutative ring become prerequisite nodes (chosen).**
2. **Leave the node, and add a prerequisite node for E5:spectra-comparison so that the tracker shows the wait.** The wait becomes visible and stays. The DG clause still has no target. The dependency of `Derived.affineModules` on clauses that its definition does not use stays against the decision "Faster within Tau Ceti's rules".
3. **Split, and move the theorems to `plans-proof/Roadmap/EnhancedDerivedSheaves/`,** because the one user is there (as `Satake.criticalTwistBunDeterminantEquiv_comp`, decision of 2026-11-19). Not chosen: the theorems are not properties that only the proof uses; they compare a definition of the statement with the papers, which `plans/README.md` puts in `plans/`. In `plans-proof/` the tracker and the Tau Ceti workers would not see them.
4. **Split, and keep the theorem as a condition of the first goal,** by a dependency of a statement node (`QCohLS`) on it. Not chosen. No rule of `AGENTS.md` asks for the proof of a recorded reformulation before the statement uses it, and the two comparison theorems for the statement itself are obligations of the proof. A suggested dependency that the declaration does not use is also not stable: when the placeholder is replaced, the tracker takes the real dependencies. The cost would be that the first goal waits for the DG comparison, which has no target.
5. **Two nodes only: the DG comparison as a second clause of the theorem on `θ`.** This was the first form of the branch. Not kept: the id `…_isEquivalence` does not spell the DG clause, the item of the target list excludes it, and `SpectralProof.factorizationVacuum_almostULA` would wait for a clause that it does not use.
6. **The cut the other way: the theorem keeps the id and the functor gets a new one.** Not chosen: the id `commutativeAlgebraToConnectiveCommAlg` spells the functor, and with it the dependency of `Derived.affineModules` is unchanged.
7. **State the functor and the theorems for a field only,** so that `Infinity.derivedVect` supplies the tensor product and `Infinity.derivedModules` is not needed. Not chosen: `main` states the functor for every commutative ring and the theorems for a commutative ℚ-algebra, as the roadmap and [LurieSAG] do, and the restriction would weaken claims of the plan. The cost of the choice is in open question 3.

## 4. The choice and the reasons

Option 1.

- **By the papers.** The definitions that the statement reaches use `θ` as a functor (2.2). The theorems justify a reformulation, and the reformulation is recorded with its kind and its reason where "Writing" asks for it. The functor node is complete without the theorems: by `animationExtension` the two properties in its statement determine `θ` up to a contractible choice, over every commutative ring ([LurieSAG] Construction 25.1.2.1).
- **By "The statement" and "Lean code".** Nothing is moved into a hypothesis, no clause is weaker, and each old clause and check has one home (section 5). The functor node states the consequences that its users need and that they could take from the equivalence before: colimits, the underlying space, conservativity, limits ([LurieSAG] Proposition 25.1.2.2 (1) and (2), for every commutative ring). With them the functor has the API that "Lean code" asks for, and the split takes nothing from the nodes above `Derived.affineModules`.
- **By the natural generality.** The functor is stated for every commutative ring, and the theorems for a commutative ℚ-algebra, with the check over 𝔽_2 that the hypothesis cannot be dropped.
- **By the plan's own rule on dependencies** (2.5): a dependency between roadmap nodes is kept only when the statement or the definition of the upper node needs the lower one. Each node of the branch depends on what its statement uses: the functor on the animated algebras, the commutative algebra objects, the derived category of a commutative ring with its tensor product and the t-structure; the theorem on `θ` on the functor; the DG comparison on the localization predicate and on the same three inputs.
- **By what can be built.** The functor's route in the roadmap uses the animated algebras, the commutative algebra objects, the symmetric monoidal derived tensor product and the t-structure. The theorem's route adds free commutative algebra objects. The DG comparison has no target. After the split the chain to QCoh holds only the first group.

What the choice costs: the two theorems are no longer proved before the placeholders are replaced. This is the difference from the decision of 2026-11-19 that needs agreement.

## 5. What the branch changes

**`plans/Roadmap/EnhancedDerivedSheaves/AnimatedModules.toml`.**

- `Derived.commutativeAlgebraToConnectiveCommAlg` (definition): the functor, with (a) small colimits, (b) the underlying space, (c) the homotopy groups, discreteness, conservativity and small limits, with the argument for the last two and the remark that the limits are those of the connective part, and two checks (a polynomial algebra; for `k = 𝔽_2` and the two maps `k[t] → k` that send `t` to 0, the underlying object of `θ(k ⊗ᴸ_{k[t]} k)`). (b) names the one step that must be proved in `D(k)`: `k` in degree 0 is compact projective in the connective part. The text gives the two facts on spectra side by side: the statement and the roadmap's route use no spectrum, and the roadmap builds E5:spectra-comparison first; acceptance by the review of Tau Ceti is open. Dependencies: `Derived.commutativeAlgebra`, `Infinity.commutativeAlgebraObject`, `Infinity.derivedModules`, `Infinity.enhancedDerivedCategoryTStructure`.
- `Derived.affineModules`: the node now says which functor it is: `B ↦ Mod_B = Mod_{θB}(D(k))`, with the relative tensor product and the extensions of scalars, as the composite of `θ` with the functor `A ↦ Mod_A(D(k))` of [LurieHA] Theorem 4.5.3.1 and Remark 4.5.3.2. `Sheaves.QCoh` extends its refinement with values in the presentable stable categories with an action of `D(k)` and the continuous linear functors ([GRQCoh] §1.1.2, formula (1.3)). It uses the functor `θ` only; `leftModuleObjects` has no node of its own; the build order of the roadmap; `animatedModules_discrete` is not a clause, and where it is needed. Dependencies: `Infinity.derivedModules` in place of `Infinity.derivedVect`, as for the functor.

**`AnimatedComparison.toml` (new).** `Derived.commutativeAlgebraToConnectiveCommAlg_isEquivalence` (theorem), with the route by free algebras in `D(k)` and the correction of the roadmap's phrase “free commutative algebra objects on flat modules are polynomial” (the free object on a flat module is its symmetric algebra; it is a polynomial algebra for a free module of finite rank). Dependency: the functor.

**`plans/GLCinLean/AlgebraicGeometry/Derived/CommutativeDGAlgebra.toml` (new).** `Derived.commutativeDGAlgebraToCommAlg_isLocalization` (theorem): the four sentences of clause (3) of the old node, each with its exact statement, and the passage from the cofibrant commutative DG algebras of [LurieHA] Proposition 7.1.4.11 to all of them. Provider: here. This is a change of provider for that clause: on `main` it is a clause of a roadmap node, with the remark that the roadmap names no declaration for it. No accepted roadmap has it as a target: EnhancedDerivedSheaves has it as a remark, and RationalHomotopyModels §2.5 has a model structure on the commutative DG algebras concentrated in degrees ≥ 0, which is another category (a search of the READMEs of all roadmaps of TauCetiRoadmap `main` at `cfd97711` for the commutative DG algebras and for HA 7.1.4.11). Dependencies: the theorem on `θ`, `Infinity.IsLocalization`, `Infinity.commutativeAlgebraObject`, `Infinity.derivedModules`, `Infinity.enhancedDerivedCategoryTStructure`.

**`CommutativeAlgebraObject.toml` (new).** `Infinity.commutativeAlgebraObject` (definition; E5:abstract.2 `operadicAlgebras`, `commutativeAlgebras`, `algebraForget`), with sifted colimits, coproducts and full subcategories. The clause on sifted colimits is stated for every sifted simplicial set ([LurieHTT] Definition 5.5.8.1); for a small quasicategory this is `IsSiftedInfinity` of E5:animation.1, an input that has no node, and the node says how a simplicial set that is not a quasicategory is treated and why `SSet.IsFinal` of the pin is not the test for it. The definition and the other two clauses do not wait for the predicate. Dependencies: `Infinity.monoidalCategory`, `Infinity.limits`.

**`DerivedModules.toml` (new).** `Infinity.derivedModules` (definition; E5:abstract.4 `derivedTensor_symmetricMonoidal` on the one-point site): the derived category of a commutative ring with its symmetric monoidal structure, by the roadmap's route through the K-flat complexes. `Infinity.derivedVect` is its case of a field and stays a node. Dependencies: those of `Infinity.derivedVect`.

**`AnimatedRings.toml`.** `Derived.commutativeAlgebra` and `Derived.affineScheme` name the two theorems where they name the equivalences. In `Derived.commutativeAlgebra`: the sentence on the statement now says that the functor is below the statement and that no statement of a definition uses the theorem; clause (5) names `Infinity.IsLocalization`, and the node depends on it.

**`plans-proof/…/DerivedSatake/Construction.toml`.** `SpectralProof.factorizationVacuum_almostULA` depends on the theorem on `θ` and names it.

**`docs/worker-targets/targets.md`, “Notes (not targets)”.** Two items, `animated-to-calg` and `animated-to-calg-rational-equivalence`. Both wait for targets that have no item, so they are notes with `needs: none` or with the one item that exists. Before one of them becomes a target, each prerequisite has an item and is named under `needs:`; the Worker reads `waits for:` as text.

**`docs/references.bib`, `docs/papers.md`.** [LurieSAG] and [LurieHTT] are new; the entries of [LurieHA] name the results that the new nodes cite.

**Where each clause of the old node is.**

| Old clause | On the branch |
|---|---|
| The definition of `CAlg(D(k)^{≤0})` | the functor node, with `Infinity.commutativeAlgebraObject` and `Infinity.derivedModules` |
| (1) the functor `θ`, for every commutative ring | the functor node, same words |
| (2) `θ` is an equivalence over a commutative ℚ-algebra, with the two sentences on [AGKRRV] §0.9.6 | the theorem on `θ`, same words |
| (3) the comparison with the commutative DG algebras | the DG node, written here, (1) to (4), same words with their exact statements |
| Check: `θ` of a polynomial algebra | the functor node |
| Checks: over ℚ an equivalence; over 𝔽_2 not | the theorem on `θ`; “an equivalence on objects” now reads “essentially surjective” |
| The needs of `animatedToCAlg` and of `moduleSpectra_equiv_derived` | the functor node and the theorem on `θ` |
| “no Eilenberg–Mac Lane ring spectrum” at the pin | corrected in the theorem on `θ`: the pin has `TauCeti.SymmetricSpectrum.eilenbergMacLane` and no quasicategory of spectra |

**Dependencies that leave.** The old node depended on `Infinity.linearCategory`, `Infinity.moduleCategory` and `Infinity.compactGeneration`, which stood for needs of `moduleSpectra_equiv_derived`, and on `Infinity.derivedVect`. No node of the split depends on them: no statement of the three uses them, and the spectral targets have no node. Through the old node, 89 nodes of `plans/` had `Infinity.compactGeneration` below them by no other path; 85 of them `Infinity.compactObject`, 25 `Infinity.indCompletion` and 6 `Infinity.linearCategory`. A search of their texts for compactness, generation, Ind-completion and linear categories finds no node that uses the lost node: the matches are `DModules.Coherent` (“compactness on a stack requires a separate theorem”), `Groups.RepresentationCategory` (“Compact generation and rigidity … are a separate theorem”), `Ran.CollisionCategory` (names the theorem node that has the dependency) and unrelated words. I read the matches, not all 89 nodes.

Six nodes no longer have `Infinity.derivedVect` below them: the functor, `Derived.affineModules`, `Derived.affineCotangentComplex`, `Derived.cotangentComplex`, `Derived.QuasiSmooth` and `LocalSystems.quasiSmooth_deRham`. They have `Infinity.derivedModules` in its place, and none of their texts names the vector spaces.

**Dependencies that arrive.** 149 nodes gain `Infinity.commutativeAlgebraObject` and `Infinity.derivedModules` below them, and 36 gain `Infinity.IsLocalization`, through `Derived.commutativeAlgebra`.

**Checks on the branch.** `lake build` passes with only the `sorry` of the main theorem. `lake exe tracker lint`: no errors; its 61 warnings are the superseded fields of the statement's declarations. `python3 tools/check-module-cycles.py`: 205 module plans, 316 nodes, 0 cycles. `python3 tools/check-upstream-names.py`: 703 pairs, 0 not confirmed. For the two items of the target list: no parentheses inside the final clause, and every `needs:` names an item. No Lean file changes, so the done check is that of `main`.

## 6. Texts for the session

The branch does not edit `STATUS.md` or `docs/blueprint-providers.md`.

**`STATUS.md`, "Decisions taken", a new entry.**

- **The comparison of the animated algebras is three nodes** (2026-12-01, with `prompts/change.md`). `Derived.commutativeAlgebraToConnectiveCommAlg` is the functor `θ` from the animated commutative algebras to the connective commutative algebra objects of the derived category (EnhancedDerivedSheaves E5:animation.4, `animatedToCAlg`), for every commutative ring, with its consequences: it preserves small colimits and small limits, it is conservative, and the underlying object of `θB` has the homotopy groups of `B`. `Derived.affineModules` depends on it. `Derived.commutativeAlgebraToConnectiveCommAlg_isEquivalence` is the theorem that `θ` is an equivalence over a commutative ℚ-algebra (`animatedToCAlg_equiv_of_rational`). `Derived.commutativeDGAlgebraToCommAlg_isLocalization` is the comparison with the commutative DG algebras; no accepted roadmap has it as a target, so it is written here, and the provider is decided again when a roadmap with this statement is accepted. The two theorems are the comparison results for the definition of the derived affine schemes and stay in `plans/`. No statement of a definition uses them, and a node whose proof needs one of them gets the dependency then (a small change of `deps`); `Ran.Representations.equivCollisionLimit` is the node to look at first. Until the theorems are formalised, the reformulation of [AGKRRV] §0.9.6 and [Crystals] §0.6.4 rests on the citation in the module doc comment of `GLCinLean.lean`. `Infinity.commutativeAlgebraObject` (E5:abstract.2) and `Infinity.derivedModules` (E5:abstract.4) are new prerequisite nodes of the functor. The statement of the functor and the roadmap's proof route for it use no spectrum; the roadmap builds E5:spectra-comparison before E5:animation.4 and lists `moduleSpectra_equiv_derived` under the needs of `animatedToCAlg` and `animatedModules`, and whether the review of Tau Ceti accepts the functor first is open. The session adds here who checked the change and with what result.

**`STATUS.md`, "Decisions taken", the entry “Two roadmap nodes are split, to shorten the chains”.** Replace “its comparison with the connective commutative algebra objects of the derived category is the node `Derived.commutativeAlgebraToConnectiveCommAlg` (E5:animation.4), an equivalence over a commutative ℚ-algebra” by “its comparison with the connective commutative algebra objects of the derived category is the functor `Derived.commutativeAlgebraToConnectiveCommAlg` (E5:animation.4), which is an equivalence over a commutative ℚ-algebra by the theorem `Derived.commutativeAlgebraToConnectiveCommAlg_isEquivalence` (the decision of 2026-12-01)”.

**`STATUS.md`, "Open items".**

- The item “Two nodes state a localization of quasicategories and do not depend on `Infinity.IsLocalization`” is done: `Derived.commutativeAlgebra` depends on `Infinity.IsLocalization` for clause (5), and the DG clause is the node `Derived.commutativeDGAlgebraToCommAlg_isLocalization`, which depends on it.
- In “Roadmap targets without a plan node”: E5:spectra-comparison is under the needs of `animatedToCAlg` and of `animatedModules`, and the roadmap builds it before E5:animation.4; no node depends on it, because no statement uses it. `leftModuleObjects`, `moduleObjects` and `extensionScalars` (E5:abstract.2) have no node; `Derived.affineModules` needs them and depends on `Infinity.moduleCategory`. The free commutative algebra objects have no node and no named target; the route of `Derived.commutativeAlgebraToConnectiveCommAlg_isEquivalence` uses them.
- A new item: **`animatedModules_discrete`.** The comparison of `Mod_B` with `D(B)` for a discrete `B`, natural in `B`, is no plan node. It is the affine case of the equivalence of QCoh of the prestack of a classical scheme with `Sheaves.schemeQCoh`, an input of `Sheaves.qcoh_compactGeneration_of_qcqsScheme` without a node. The roadmap proves it with [LurieHA] Theorem 7.1.2.13, so with spectra.

**`STATUS.md`, "Plan".** `plans/` has 316 planned declarations in 205 module plans; 217 are under `plans/GLCinLean/`, and 99 are under `plans/Roadmap/`, 32 of them in EnhancedDerivedSheaves.

**`docs/blueprint-providers.md`, “Roadmaps that own plan nodes”, the row of EnhancedDerivedSheaves.** The count 29 becomes 32. Replace “`Derived.commutativeAlgebraToConnectiveCommAlg`, `Derived.affineModules`” by “`Derived.commutativeAlgebraToConnectiveCommAlg`, `Derived.commutativeAlgebraToConnectiveCommAlg_isEquivalence`, `Derived.affineModules`”, and add: “Not owned, and written here: the comparison with the commutative DG algebras (`Derived.commutativeDGAlgebraToCommAlg_isLocalization`), which E5:animation.4 has as a remark.” Add to E5:abstract.2 `Infinity.commutativeAlgebraObject` and to the nodes of E5:abstract.4 `Infinity.derivedModules`.

## 7. Open questions

1. **May the first goal be reached before the two theorems are formalised?** This is the substance of the change. My answer is yes, for the reasons of section 4 and option 4. If the answer is no, the fallback is option 2, and the DG comparison then needs a provider.
2. **The build order of the roadmap.** The functor and `Mod_B` use no spectrum, and the roadmap builds E5:spectra-comparison before E5:animation.4. Whether a pull request for the functor is accepted before the spectral comparison is decided by the review of Tau Ceti when the item is written. Agents of this project open no issue there. If it is not accepted, the chain to QCoh waits for E5:spectra-comparison, and the plan then needs a node for it.
3. **`Infinity.derivedModules` is on the chain to QCoh.** The functor and `Derived.affineModules` are stated for every commutative ring, so they depend on the tensor product over a commutative ring, with K-flat replacement, where the statement of the conjecture uses a field. This is a cost of the natural generality, and the nodes keep the dependency. A case of a field may land first in Tau Ceti; the nodes are then not yet at the pin.
4. **`Derived.commutativeDGAlgebraToCommAlg_isLocalization` is written here.** It needs a model structure on the commutative DG algebras over a ℚ-algebra and [LurieHA] Theorem 4.5.4.7. No node uses it, so nothing waits for it.
5. **`animatedModules_discrete`** belongs to the line of `Sheaves.QCoh` (`proposal/qcoh-provider`). A proof in `D(R)` exists in principle (the forgetful functor `D(B) → D(R)` is conservative and preserves colimits, and its monad is the tensor product with `B`; `Infinity.barrBeckLurie`). I did not work it out as items.
6. **`SpectralProof.factorizationVacuum_almostULA`** states its conclusion for one vacuum module; [FactorizableDerivedSatake] Proposition 4.5.1 (iii) and Theorem 4.6.1 state it for each finite set `I`, over `X^I_dR`. This is a node of `plans-proof/` that the branch changes only in the name of the theorem; the correction is for the session that starts the proof.
7. **The ids.** `commutativeAlgebraToConnectiveCommAlg_isEquivalence` follows `Ran.collisionCategory_tensorLimitComparison_isEquivalence`. Tau Ceti gives the declarations their names.
