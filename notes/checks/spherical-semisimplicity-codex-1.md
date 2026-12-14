# Independent check of `8b55a47`

**Verdict — agreement on the mathematical route, with open objections to the plan as written.**

The statement can dispense with semisimplicity of the whole spherical heart. The proposed reconstruction from its semisimple objects works. I found no circular use of reductivity, semisimplicity of the whole heart, or parity of IC stalks in the new mathematical arguments.

I would withhold agreement on the branch until the following objections are resolved.

## Open objections

### O1. Mismatch — the regular representation is outside the domain of the new functor

`plans/GLCinLean/GeometricLanglands/Satake/Equivalence.toml:6` defines \(T\) on finite-dimensional representations, with values in the finite-Schubert-support heart of `Spherical.toml:6`.

`ChiralHecke.toml:6–7` asks to transport the regular representation, its multiplication and its comodule structure through this functor to the half-twisted heart. This application of \(T\) is undefined as stated.

Already for \(G=\mathbb G_m\), the regular representation is \(k[z,z^{-1}]\). Its weights run through all integers. Its Satake object has infinite support.

[GaitsgoryDeJong] §7.1, `math-0402184v4/src/dejong.tex:1920–1930`, explicitly constructs the regular representation and its image as ind-objects. The commuting action comes from the other translation action. The multiplication enters the fusion construction at `2071–2082`. [RaskinCPSI] §6.33, `RaskinCPSI-2018-09-05/src/cpsi.tex:2170–2178`, needs precisely this regular object.

The plan should give the filtered-colimit extension of \(T\), the inverse of the pointwise equivalence of `HalfTwistedHeart.toml:6`, and the realization of the resulting ind-object in the large spherical category. It should retain the multiplication, commuting action and compatibility with fusion.

There is also a dependency problem. `Cousin.toml:6–7` uses the chiral multiplication. `ChiralHecke.toml:6–7` constructs that multiplication and depends on the Cousin theorem. The latter reaches neither `Satake.halfTwistedHeart_equiv_untwistedHeart` nor `Ran.Representations.regularObject`.

One solution is to construct the regular ind-object and its chiral multiplication before the Cousin theorem. Another is to state the Cousin theorem for an input with the requisite multiplication and compatibilities. [BDChiral] §§3.4.11–12, `BDChiral-2004/src/cha_ch3-excerpt.tex:45,99–104`, takes a chiral algebra as input.

This gap can be closed without essential surjectivity of \(T\).

### O2. Unsure — normalization of the composite Hecke functor

The pointwise normalization of `Equivalence.toml:6` agrees with [MV] Theorem 7.3, `math-0401222v5/src/Satake.tex:2660–2681`. It sends \(V^\lambda\) to \(\mathrm{IC}_\lambda\).

[GLC2] Example 1.7.4 and §1.7.6, `2405.03648v3/src/Loc.tex:2560–2569,2578–2581`, send \(V^\lambda\) to \(\mathrm{IC}_{-w_0\lambda}\) under naive Satake. The distinction matters. The flip \(\sigma\) exchanges left and right actions by inversion on the loop group (`2297–2306`). The normalization of Casselman–Shalika is fixed in `2150–2176`, and the action used for the spectral decomposition is specified in `20327–20335`.

The branch recognizes this problem in `STATUS.md:87–88`. `Hecke/Action.toml:6`, `Hecke/SphericalAction.toml:6`, `Hecke/LoopGroupAction.toml:6` and `Satake/Twisting.toml:16` still leave the sign of the kernel unsettled.

There is a consistent answer. With the usual lattice convention \(t^n\mapsto t^nk[[t]]\), the first bundle fixed and the second varying, the right convolution kernel \(\mathrm{IC}_{1}\) gives
\[
\mathcal L\longmapsto\mathcal L(-x).
\]
The left kernel of [GLC2] has label \(-1\), which becomes \(+1\) under the flip. On the spectral side the character \(t\mapsto t\) gives the fibre of the universal line local system, by `AlgebraicGeometry/Group/Representations.toml:6` and `Spectral/Localization.toml:6`. This agrees with the inversion in [GLC1] §1.5.3, `2405.03599v3/src/functor.tex:1750–1756,1782–1786`.

The plan should fix this convention and identify the relevant flip explicitly. The change of pinning cannot resolve the ambiguity. For a torus, conjugation by an element of the torus is trivial.

This is an existing open normalization problem. The new construction preserves the pointwise convention of the previous plan. I cannot certify the composite as normalized in the papers until the remaining identification is made.

### O3. Mismatch — the claim about complex comparison is too strong

`Satake/Equivalence.toml:6` says that no comparison with complex topology is used.

The retained chain goes through `Satake/Spherical.toml:7` to `AlgebraicGeometry/DModules/Perverse.toml:6–7`. The latter proves goodness of Schubert stratifications by triviality of regular connections on simply connected complex strata, followed by a Lefschetz and base-change argument. `STATUS.md:106` already identifies the missing smooth Riemann–Hilbert input.

[MV] §2, `Satake.tex:1009–1029`, gives the geometric description and simple connectedness over \(\mathbb C\). Passing from this to triviality of algebraic regular connections requires an argument.

The branch can remove the full comparison on singular schemes and the parity argument. It must either qualify its independence claim and record the smaller comparison input, or supply the algebraic proof of the Schubert example. The former does not require restoring the entire moved chain.

### O4. Mismatch — natural generality of the representation-theoretic lemmas

`plans/GLCinLean/AlgebraicGeometry/Group/WeightsRootDatum.toml:6` imposes algebraic closedness on a theorem whose proof works for split connected reductive \(R\) and split subtorus \(S\) over a characteristic-zero field. One takes a split maximal torus containing \(S\) and a Borel containing it. All subsequent arguments concern split characters, finite-dimensional representations and real vector spaces of weights.

Moreover, the pairwise nonisomorphism clause of (H1) follows from (H2). If \(L(\lambda)\simeq L(\mu)\), each highest label is a weight of the other module. The two dominance inequalities imply equality.

`plans/Roadmap/ReductiveGroups/HighestWeight.toml:6` also packages the general highest-weight theorem with a characteristic-zero lowering assertion. ReductiveGroups §10B, `README.md:5819–5843,5864–5872`, gives the split classification and weight bounds over arbitrary fields. The lowering assertion requires a further hypothesis. For example, the Frobenius twist of the standard \(SL_2\) module in characteristic \(p\) need not contain the weight one simple root below its highest weight.

Use the general split classification first, and separate the lowering assertion with its required hypothesis. This follows `prompts/rules-lean.md:21`. The statement's own generality remains unchanged.

### O5. Mismatch — counts and descriptions of the moved work

Three corrections are needed.

- `STATUS.md:27` still gives 195 proof nodes. The branch has **222**, from 195 existing nodes, 26 moved nodes and one new theorem.
- `plans-proof/README.md:19` describes the moved material as needed only by spherical semisimplicity. Other proof nodes use it. Examples are `plans-proof/GLCinLean/GeometricLanglands/Satake/Comparison.toml:7`, `plans-proof/GLCinLean/GeometricLanglands/SemiInfinite/ParabolicIC.toml:21`, `plans-proof/GLCinLean/AlgebraicGeometry/DModules/ScalarExtension.toml:7` and `plans-proof/Roadmap/ReductiveGroupsPartII/ZExtension.toml:14`. The exclusivity holds for reachability from the **statement** on `main`.
- `docs/blueprint-providers.md:294` names SheafTheoreticSmithTheory §6.2 as a statement dependency and then excludes all of Layers 4–8. The exclusion needs the §6.2 exception.

`STATUS.md:113` should also include the unsourced Gysin construction of `DModules.firstChernClass`, whose own source field explicitly identifies that obligation.

## 1. What the statement needs

**Agree.** The relevant declarations are `GLCinLean/Statement/Conjecture.lean:306–357,437–442` and `plans/GLCinLean/Statement/Conjecture.toml:39–54`.

| Declaration | Required construction | Spherical input |
|---|---|---|
| `Statement.RepRan` | QCoh on the spread classifying prestack | None |
| `Statement.Loc` | Pullback by evaluation and pushforward along Ran | None |
| `Statement.heckeActionRight` | Continuous functor \(V\mapsto V\star M\) | Forward naive Satake and the twisted Hecke correspondence |

[GLC1] §§1.2.1–1.2.2 and Theorem 1.2.4, `functor.tex:1426–1467`, and [GaitsgoryOutline] §§4.2–4.4, `1302.2506v3/src/outline.tex:2929–2932,2951–2968,3001–3043`, support this separation. The half twist is essential by [GLC1], `functor.tex:1414–1417`, and [GLC2] Remark 1.7.5, `Loc.tex:2571–2575`.

The spherical construction needs the following facts.

1. The finite-support equivariant heart is abelian, of finite length, with simple objects the \(\mathrm{IC}_\lambda\). The connected stabilizers in `Roadmap/SheafTheoreticSmithTheory/SchubertStratification.toml:6`, the classification of equivariant connections in `DModules/RegularHolonomic.toml:6`, and intermediate extension in `DModules/Perverse.toml:17` give this without splitting extensions. These facts should remain explicit in `Satake.sphericalHeart` when the proof of semisimplicity moves.
2. Convolution is exact, rigid and associative. Fusion supplies the corrected symmetry. The total cohomology functor is exact, faithful and braided, with its strong monoidal weight refinement. The correction uses the parity of orbit dimensions on components. [MV] `Satake.tex:2411–2441,2550–2559` separates this from parity of IC stalks.
3. The finite-dimensional dual-group representations enter by an exact braided monoidal functor, with the specified graded fibre functor and highest-weight labels.
4. Pointwise half twisting, the regular ind-object, fusion, the signed Cousin complex and its diagonal compatibilities give the data for the continuous functors over \(X^I\). The shift is \(-|I|\) in Raskin's convention. The comparison of the pointwise twist with the corrected symmetry is required. A trivialization of the twist over Ran would be an invalid shortcut.
5. The regular-comodule equivalence gives the continuous DG functor, and the twisted pull-push gives the action. The statement uses the resulting functor at the vacuum Poincaré object.

The evidence for steps 4–5 is [GaitsgoryDeJong] `dejong.tex:2071–2119,2201–2209`, [RaskinCPSI] Lemma 6.32.1 and §6.33, `cpsi.tex:2157–2182`, and [GLys] `1608.00284v7/src/text.tex:6483–6511`.

[RaskinCPSI] Theorem 6.35.1, `cpsi.tex:2217–2225`, concerns the larger hearts over powers of the curve. Its author explicitly dispenses with that theorem in the construction. The forward construction above needs neither an inverse on the whole pointwise heart nor essential surjectivity over \(X^I\).

Identifying the Tannakian group of the **whole** heart with the reductive dual group would imply semisimplicity. Identifying the group of the semisimple subcategory avoids that implication.

## 2. Mathematical check of the changed nodes

Paths in this section are relative to `plans/GLCinLean/` unless indicated otherwise.

### `Satake.convolution_isSemisimple` — agree

`GeometricLanglands/Satake/Semisimple.toml:6–8`.

1. The full subcategory \(C_X\) of subquotients of finite sums of mixed powers of \(X=A\oplus B\) and \(X^\vee\) is abelian. Exactness in both tensor variables and exact duality give tensor and dual closure. The zero powers supply the unit. No closure under arbitrary ambient extensions is required.
2. Neutral reconstruction applies by restriction. The indicated object is a tensor generator by construction.
3. An object with only unit constituents has support at the base point. Kashiwara and connected strong equivariance there make it a sum of units. Otherwise a constituent \(\mathrm{IC}_\nu\) with \(\nu\ne0\) supplies the distinct constituents \(\mathrm{IC}_{n\nu}\) of successive powers, by exactness and `icSheaf_weights` (e). The hull has finitely many simple isomorphism classes. It cannot be tensor closed.
4. The tensor generator represents the reconstructed group faithfully. The cited `Representation/Faithful/Basic.lean:319–326` supplies the coefficient criterion. To apply it, use that coefficients of mixed powers belong to the algebra generated by the coefficients of \(X\) and their antipodes. The containment survives finite sums and subquotients. Every element of the Hopf algebra occurs in a finite regular subcomodule. The proof in `Algebra/Coalgebra/Comodule/Finite/TensorGenerator.lean:107–153` provides the relevant argument.
5. The generator is completely reducible because \(X\) is semisimple and \(C_X\) contains its subobjects. The hypotheses of `Algebra/AlgebraicGroup/Reductive/Faithful.lean:58–64` now hold. Apply `Reductive/CompleteReducibility.lean:109–114` and transport back.

These are the criteria of [DeligneMilne] Proposition 2.20(b), Proposition 2.21(b), Corollary 2.22 and Proposition 2.23, corrected edition pp. 25–26. The proof establishes the desired closure without assuming it.

The trivial group, a torus, the zero generator and the minuscule \(PGL_2\) example are consistent.

### `Satake.semisimpleTannakaGroup` and `Satake.tannakaGroup` — agree

`Satake/Semisimple.toml:13–15`, `Satake/Reconstruction.toml:6–8` and `plans/Roadmap/MotivesAndAlgebraicCycles/NeutralReconstruction.toml:6–7`.

The semisimple objects form a full abelian subcategory closed under kernels, cokernels, finite sums, duals and, by the preceding theorem, convolution. The inclusion is exact and braided. The fibre functor retains its properties, including its grading. Essential smallness and the endomorphisms of the unit pass to the subcategory.

The full-heart reconstruction requires no tensor generator. [MV] `Satake.tex:2636–2653` and [DeligneMilne] Theorem 2.11 support this.

The two reconstructed Hopf algebras, once the inclusion is an equivalence, are **canonically isomorphic** compatibly with the fibre functors. This is the meaning to give to “equal” in the descriptions. Literal equality of independently constructed carriers does not follow. Clause (5) of `NeutralReconstruction.toml:6` gives the appropriate formulation.

### `DModules.firstChernClass` — agree

`AlgebraicGeometry/DModules/ChernClass.toml:6–8`.

The zero-section definition is valid on singular finite-type schemes. For the smooth line projection, the shift is \(-2\). Composition of extraordinary pullbacks gives \(i^!k_E\simeq k_Y[-2]\). Kashiwara and the two adjunctions then give the claimed endomorphism of degree two.

Naturality requires compatibility of the zero-section counit with base change. One can prove this by considering the map before applying \(i^*\), using proper base change for the section, and checking its adjoint locally on trivializations of the line bundle. On a trivialization the Gysin map is the exterior product with the Gysin map of the origin in \(\mathbb A^1\). This avoids assuming an unrestricted exchange of ordinary and extraordinary pullbacks. [DG2] `1108.5351v3/src/Finiteness.tex:4571–4579,4763–4797` supplies the relevant formalism.

For \(\mathcal O(-1)\), the localization sequence and the punctured affine plane give the asserted nonzero class. Additivity supplies the calculation for every nonzero integer degree. The alternative finite-quotient argument should use \(\mu_{|n|}\) and the identification of the complements of the zero sections for dual line bundles.

The pinned classification is `TauCeti/AlgebraicGeometry/LineBundle/ProjectiveLine/Basic.lean:165–168`, applied with the Euler degree. The trivial line and the point checks are valid.

### `Satake.icSheaf_weights` — agree

`GeometricLanglands/Satake/ICWeights.toml:6–8`.

**(a)** A nonzero weight forces intersection with a stratum \(\mathrm{Gr}^\mu\) for \(\mu\leq\lambda\). The Weyl-polytope condition and the coroot-lattice condition pass from \(\mu\) to \(\lambda\).

**(b)** No smaller dominant stratum can contain an extremal weight. A Weyl-invariant positive definite norm gives the strict inequality needed here. The intersection therefore sees only the constant restriction of the IC object. Its compactly supported top cohomology is nonzero, with dimension the number of maximal-dimensional components. This follows by removing the lower-dimensional singular and intersection loci and applying smooth duality. The antidominant intersection is a point. The dominant intersection is a dense open in the irreducible orbit.

The degree calculation \(2m-d_\lambda=\langle2\rho,w\lambda\rangle\) is correct. See [MV] Theorems 3.2, 3.5 and 3.6, `Satake.tex:1440–1461,1531–1544,1597–1615,1665–1678`.

**(c)** The boundary has dimension at most \(d_\lambda-2\) by the parity of orbit dimensions. The localization triangle gives the obstruction group stated in the node. The source has perverse degrees at most \(-2\), and the target at least zero, so the identity on the open orbit extends. This step uses the intermediate-extension bounds.

Composition with the hyperplane class gives the asserted degree. For a noncentral dominant coweight, a positive-pairing root supplies a rank-one subgroup with Borel stabilizer at \(t^\lambda\). The resulting projective line lies in the open orbit. The restriction of the hyperplane bundle has positive degree, so its first Chern class is nonzero. See [MV] §2, `Satake.tex:1009–1029`, and `docs/worker-targets/targets.md:163–165` for the rank-one input.

**(d)** The degree in (c) forces the difference from \(w_0\lambda\) to have coroot height one. Choosing a positive integral multiple of the indicated fundamental coweight and applying the other simple reflections excludes every unwanted direction. The argument also works with a central torus.

**(e)** In the weight sum for convolution, the only term at \(\lambda+\mu\) is the product of the two highest lines. Exactness gives a composition factor containing that weight. The two dominance inequalities identify it as \(\mathrm{IC}_{\lambda+\mu}\), with multiplicity one. A composition factor suffices before convolution closure is proved.

In particular, this does not transfer [MV] Proposition 3.10 directly to IC objects. That proposition concerns the standard and costandard objects (`Satake.tex:1789–1802`). The transfer in [MV] uses Lemma 7.1 (`2615–2627`). The branch avoids it.

The \(SL_2\) example correctly distinguishes the two possible rank-one root lengths.

### `Groups.simpleModule_highestWeight` — agree mathematically, subject to O4

`plans/Roadmap/ReductiveGroups/HighestWeight.toml:6–8`.

The highest line, dominance bound, uniqueness and existence are the split highest-weight theorem. Weyl invariance follows from the normalizer. The dominance bound on every Weyl translate gives the convex-hull bound, and the extremal orbit gives all vertices. In characteristic zero, applying the lowering operator to a highest vector has nonzero result when the corresponding pairing is positive, by the rank-one commutator relation.

The tensor-product assertion follows from the unique highest line and the same composition-factor argument as (e). It requires no complete-reducibility theorem.

The provider is correct. [ConradRGS] Theorem 1.5.6 is on PDF p. 43. The split-field generalization belongs to ReductiveGroups §10B.

### `Groups.basedRootDatum_eq_of_simpleModule_weights` — agree mathematically, subject to O4

`AlgebraicGeometry/Group/WeightsRootDatum.toml:6–8`.

I checked all five steps.

1. The multiplicity-one \(S\)-weight space is an \(S'\)-line. Its character is the unique weight above the vertex \(\lambda\), so is itself a vertex. The line for \(\lambda+\mu\) gives additivity of \(\psi\) using composition factors. The dominant monoid generates its lattice by differences. Finitely many Weyl translates of a lower-rank subgroup cannot cover the integral points of a full-dimensional dominant chamber. The equal-rank subtorus is the whole torus.
2. A regular integral \(\lambda_0\) avoiding both systems of walls exists. Reflecting it puts every positive root of \(R\) in the proposed positive cone. Reflecting each dominant \(\lambda\) and using pointedness proves its dominance for the chosen Borel. The vertex property identifies its highest weight.
3. Exhaustion by the simple modules gives equality of dominant lattice points. Rational polyhedrality gives equality of chambers and of the simple-coroot rays. Equality of the vertex sets gives equality of the two Weyl orbits of each dominant weight.
4. Polarizing the norm identity for \(\lambda+n\mu\) forces the displacement of a regular weight under the corresponding reflection to be orthogonal to the chosen wall point. Its nonnegative simple-root expansion can have only the indicated coefficient. Thus the simple root and coroot directions agree, and the reflections agree.
5. Lowering once proves that the positive scaling factor \(c_i\) is an integer, using the lattice clause of (H2). The lowest-weight bound and (H3) force \(1\) to be a nonnegative integral multiple of \(c_i\). Hence \(c_i=1\). This recovers the full based datum, including its central lattice. Uniqueness of the Borel follows from the positive system.

The rank-one counterexample without (H3) is valid. The proof supplies a genuine argument for maximality and root lengths at the point where [MV] `Satake.tex:2718–2722,2781–2791` uses stronger weight information.

### `Satake.tannakaRootDatum_equiv_dual` — agree

`GeometricLanglands/Satake/DualGroup.toml:6–8`.

Finite generation of the dominant monoid includes both directions needed in its central lattice. The zero exponent handles the unit. Clause (e) supplies all simple constituents in the tensor powers, and the already established semisimplicity of the subcategory turns them into summands.

Connectedness follows from the hull criterion. Splitting all short exact sequences of finite comodules gives linear reductivity in the required universe, by `Algebra/Coalgebra/Comodule/Finite/LinearlyReductive.lean:136–139`. Reductivity follows from `Reductive/CompleteReducibility.lean:119–126`.

The direction of reconstruction is correct. The graded fibre functor induces a homomorphism **from** the dual torus. Every lattice character occurs using a difference of dominant weights and duality. Finite torus representations are sums of characters, giving the subquotient criterion for a closed immersion. The hypotheses of the root-datum theorem now follow exactly from the IC classification and (a), (b), (d).

There is no appeal to the reductivity of the full-heart group. [MV] §12 is unnecessary. Its integral proof invokes the characteristic-zero generic fibre at `Satake.tex:3486–3493,3573–3582`.

### Pinning, identification and the heart functor — same object, different presentation

`Satake/DualGroup.toml:13–22`, `Equivalence.toml:6–8`, `ChangePinning.toml:6–7`.

The coordinate-change equivariance required on semisimple objects can be obtained on each IC object by equivariance of the trivial system on its orbit and uniqueness of intermediate extension. It extends to sums and is compatible with the fibre functor. The connected jet groups give trivial coordinate-change action on the ordinary fibre. This does not require the characteristic-zero shortcut through semisimplicity mentioned in [MV] `Satake.tex:1187–1189`. See Proposition 2.2 and the arbitrary-curve construction at `1173–1185,2306–2315,4015–4039`.

The assertion about constancy over \(X^I\) should mean that one pinning serves for every pointwise factor. The fibres over distinct points are products, with collision handled by fusion, as in `Satake.tex:2444–2452`.

Choose the pinning with the recovered torus and Borel. The pinned isomorphism lifting the specified duality datum is unique by [ConradRGS] Theorem 6.1.17, `ConradRGS/src/luminysga3-excerpt.tex:194–201`. The pinned Lean structures support this use in `Pinning/Basic.lean:85–103` and `Pinning/Isomorphism.lean:102`.

The composite defining \(T\) has all the stated properties. Its highest-weight normalization follows from the recovered Borel and weight grading. The comparison of choices of pinning is necessary and remains in the statement plan.

No arbitrary choice of an unrelated functor, zero category or junk value is introduced. The unit has endomorphism field \(k\). The torus, trivial group and rank-one examples test the relevant degeneracies.

### `Satake.geometricSatakeHeartFunctor_isEquivalence` — agree

`plans-proof/GLCinLean/GeometricLanglands/Satake/Equivalence.toml:6–8`.

Full faithfulness and identification of the essential image reduce essential surjectivity precisely to semisimplicity of the full heart. The induced identification of Tannakian groups follows by restriction of tensor automorphisms, or uniqueness of reconstruction. This is the appropriate proof obligation corresponding to [MV] Lemma 7.1 and Theorem 7.3.

Raskin's Theorem 6.35.1 is a related, larger result. The new theorem claims only the pointwise finite-heart assertion.

## 3. Dependencies, providers and upstream code

**Agree, subject to O1 and O3.**

I independently compared the two plan graphs.

| Check | `4da7a5a` | `8b55a47` |
|---|---:|---:|
| Statement-plan nodes | 401 | 381 |
| Statement-plan modules | 226 | 212 |
| Nodes reachable from statement declarations | 310 | 292 |
| Nodes reachable from `heckeActionRight` | 259 | 241 |
| Nodes reachable from `RepRan` | 76 | 76 |
| Nodes reachable from `Loc` | 121 | 121 |
| Proof-plan nodes | 195 | 222 |

The original two direct users of `sphericalHeart_semisimple` are exactly those named in the problem. The 24 nodes removed from statement reachability through that theorem, including the theorem itself, account for the stated reduction together with the six new nodes.

The tracker lint has no errors. The module-cycle check reports 212 modules, 381 nodes and no cycle. Neither the statement graph nor the combined declaration graph has a cycle or dangling dependency. No statement dependency enters `plans-proof/`, and no roadmap node depends on a local provider. The three pre-existing module cycles in the combined proof plan are unchanged, as recorded in `plans-proof/README.md:9`.

One distinction concerning the simply connected cover is worth retaining. [MV] Proposition 3.1 reduces to the simply connected case at `Satake.tex:1250–1257`, and Theorem 3.2 uses its hyperplane argument at `1545–1567`. The remaining geometric theorem is a roadmap obligation in `Roadmap/SheafTheoreticSmithTheory/SemiInfiniteIntersectionDimension.toml:6–8`, over the roadmap's own algebraic geometry. A literal transcription of the indicated [MV] proof would need that reduction or an alternative proof of the boundary result. Moving the local cover nodes is compatible with the stated provider arrangement.

### Sources of code

I checked the pins of Mathlib `a7bad5ae42e3` and Tau Ceti `b38e00ea26b2`, and the available local Tau Ceti `origin/main` at `5d765cbcf944d5c0281663ce9d2d841a58d28e94`. I performed the declaration scan in memory to respect the no-file-change instruction. It agreed with the existing scan of 1,475 new declarations. The upstream-name check confirmed all 1,040 references.

No new Lean declarations occur in the commit. Consequently, there are no new Lean signatures for `search-decls.py sig`, no blind-reading items, and no changed Lean doc comments or placeholders.

I found no upstream substitute for the proposed specialized constructions.

- Neutral reconstruction and its categorical criteria belong to MotivesAndAlgebraicCycles §§6.1–6.3. The pinned comodule results should be reused.
- The simple-module theorem belongs to ReductiveGroups §10B. The pinned theorem in `TauCeti/Algebra/Lie/HighestWeight/Existence.lean:234` concerns Lie algebras.
- The pinned `TauCeti.firstChernClass`, `Topology/VectorBundle/Orientation/Complex/FirstChernClass.lean:135–138`, uses singular cohomology. The roadmap Chow and smooth-projective Chern classes do not give the required map of crystals on singular schemes.
- The reconstruction from (H1)–(H3), the IC degree argument and the spherical convolution application properly belong here.

[DeligneMilne] and page 43 of [ConradRGS] have no converted TeX in the checkout, as `docs/papers.md:13,31,61` records. I checked their cited statements against the available pages. Those references therefore have page locators in this report.

## 4. Moves and documentation

**Agree on the moves. Mismatch on the statements listed in O5.**

All 26 moved nodes retain their claims and dependencies. The additional two are the positive and negative examples of `Constructible.IsStratifiedMap`, now in `plans-proof/GLCinLean/GeometricLanglands/Examples/Constructible.toml:4–14`. Their property no longer occurs in the statement plan, so moving both examples is consistent with `prompts/goal-statement.md:13–14`.

The changes of dependency in `plans-proof/GLCinLean/GeometricLanglands/Satake/Comparison.toml:7,14` are appropriate. Its regular-object comparisons use the forward functor. The change in `NaiveFactorization.toml:6–8` is likewise appropriate for the pointwise monoidality argument, subject to O1.

`plans/README.md:27` and `plans-proof/README.md:24–28` correctly distinguish construction of the functor from its equivalence theorem. The provider counts and new pinned declarations in `docs/blueprint-providers.md:80–83,281,292–294,488` agree with the graph and Lean sources, apart from the Layer 6 exclusion.

`STATUS.md:114` correctly identifies the outstanding worker-target maintenance, including `split-reductive-isogeny` at `docs/worker-targets/targets.md:172` and the missing highest-weight work. Recording the final agreement and performing the corresponding session work belong to the later steps of `task-change.md`.

I changed no files.

## Open objections

1. **O1** — Specify the regular ind-object, half-twisted transport and dependency order for the Cousin construction.
2. **O2** — Fix the Hecke kernel orientation and verify the composite normalization against the spectral fibre.
3. **O3** — Resolve the retained smooth complex-comparison dependency or qualify the independence claim.
4. **O4** — Restore natural generality in the root-datum and highest-weight lemmas.
5. **O5** — Correct the proof count, exclusivity claim, roadmap-layer description and list of unsourced arguments.