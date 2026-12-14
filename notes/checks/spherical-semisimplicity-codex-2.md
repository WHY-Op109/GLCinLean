# Independent check, round 2 — `2df567d`

**Verdict — agree with the change of mathematical route. Agreement on the branch is still outstanding.**

I checked `ad6ccf8` and `2df567d` against `main` at `2adc6b8`, including the answers to the first report in the message of `2df567d`.

The statement can dispense with semisimplicity of the whole spherical heart. The revised construction of the forward Satake functor is sound. The proposed direction of the Hecke action is also correct. Two errors in the new regular object prevent its construction from giving the claimed functor as written.

## Open objections

### O1a. Mismatch — the commuting action on the regular object has the opposite weight

`plans/GLCinLean/GeometricLanglands/Satake/RegularSphericalObject.toml:6`, clauses (3)(i) and the check for \(\mathbb G_m\).

The node takes the regular representation by left translation and its commuting action by right translation. With precisely these conventions, the character on component \(n\) is **\(-n\)**.

Indeed, the two actions on functions are
\[
((a,b)f)(g)=f(a^{-1}gb).
\]
For \(\mathbb G_m\), the function \(z^r\) has weights \((-r,r)\). The summand of left weight \(n\), which the heart functor sends to \(\delta_n\), is spanned by \(z^{-n}\). Its commuting action has weight \(-n\).

This convention is explicit at the pin in `TauCeti/Algebra/Coalgebra/Comodule/LeftRegular.lean:23–26,76–80,159–164,323–329`, and in `TauCetiRoadmap/ReductiveGroups/README.md:5991–6003` at `5131b48b`.

The sign matters for the construction itself. [GaitsgoryDeJong] Appendix B §7.1, `math-0402184v4/src/dejong.tex:1920–1930`, uses the commuting action and takes invariants. [RaskinCPSI] Lemmas 6.31.1 and 6.32.1 and Remark 6.31.3, `RaskinCPSI-2018-09-05/src/cpsi.tex:2122–2132,2146–2154,2157–2169`, identify the functor by its value on the regular representation, with the inverse described by \(V\mapsto(V\otimes A)^{\check G}\).

The weight \(-n\) on component \(n\) recovers \(\delta_n\) from the character \(z^n\). The weight \(n\) in the proposed check would recover \(\delta_{-n}\). This would reverse the normalization of `Hecke/Action.toml:6`.

The multiplication of components \(n,m\) into component \(n+m\) is correct. Correct the coaction check and retain the proposed Hecke orientation.

### O1b. Mismatch — the regular perverse object and its shift are conflated

`Satake/RegularSphericalObject.toml:6`, clauses (2), (3)(iii)–(iv) and the trivial-group check, together with `Satake/Cousin.toml:6` and `Satake/ChiralHecke.toml:6`.

There are two objects over the curve with different uses.

| Object | Normalization and use |
|---|---|
| \(A_V\) | The perverse spread of the pointwise Satake object. The degree-zero chiral multiplication takes these objects as inputs. |
| \(A_V[1]\) | The object whose ordinary extraordinary fibre is the pointwise Satake object. For the regular representation this is the one-point object of Raskin's factorization construction. |

In a coordinate trivialization the first is \(\tau^*T_x(V)[1]\). Its normalized fibre is \(i_x^*A_V[-1]\), or equivalently \(i_x^!A_V[1]\). See [MV] §5, `math-0401222v5/src/Satake.tex:2261–2282,2306–2315`.

Let \(K\) be the fusion intermediate extension of the exterior product of the **perverse** spreads. The fusion identification and its dual give
\[
\Delta^!K\simeq A_{V\otimes W}[-1].
\]
The connecting morphism therefore has the desired degree-zero target \(\Delta_*A_{V\otimes W}\).

Shifting both inputs by \(1\) shifts \(K\) by \(2\). The connecting morphism then has target \(\Delta_*A_{V\otimes W}[2]\). The node asks for target \(\Delta_*A_{V\otimes W}[1]\) under the shifted reading.

The trivial group already detects the problem. The perverse object is \(k_X[1]\), whereas the unit for the extraordinary tensor product is \(\omega_X=k_X[2]\). For the latter the boundary map from the complement of the diagonal has target \(\Delta_*\omega_X[1]\).

The papers distinguish the normalizations explicitly.

- [GaitsgoryDeJong] §§7.1–7.2, `dejong.tex:1920–1930,2071–2082,2102–2120`, uses the perverse regular object for the chiral product and a Cousin complex concentrated in degree zero.
- [BDChiral] §§3.4.11–12, `BDChiral-2004/src/cha_ch3-excerpt.tex:45–56,99–104`, places the terms indexed by \(T\) in degree \(-|T|\). The one-point complex is \(A[1]\).
- [RaskinCPSI] §§1.48 and 6.33, `cpsi.tex:558–560,2170–2178`, gives the perverse convention and, in footnote 38, the shift by \(d\) from the perverse construction.

Specify the perverse object, its normalized fibre, the chiral multiplication on that object, and the shift when taking the factorization object. The same shift must enter the diagonal identifications. This resolves the problem without changing the dependency order.

### O4. Mismatch — a characteristic hypothesis can still be weakened

`plans/Roadmap/ReductiveGroups/HighestWeight.toml:6`, clause (6), and `plans/GLCinLean/AlgebraicGeometry/Group/WeightsRootDatum.toml:6`, Step 5.

The first-round requests concerning algebraic closedness, (H1) and the separation of the general highest-weight theorem have been met. The revised proof reveals a further weakening under `prompts/rules-lean.md:21`.

For a highest vector \(v\), put \(m=\langle\chi,\beta_j^\vee\rangle\). The rank-one relation gives
\[
 e_{\beta_j} f_{\beta_j}v=m v.
\]
Thus the lowering assertion holds whenever the image of \(m\) in the field is nonzero. This formulation works in arbitrary characteristic. The characteristic-zero assertion follows immediately.

The application admits a corresponding improvement. After Steps 1–4 the dominant chambers agree. Choose as \(\lambda\) the sum of the positive roots of the **actual group** \(R\). This is an integral character in the common dominant chamber, with pairing \(2\) against every actual simple coroot. The proof of Step 5 now works over every field of characteristic different from \(2\).

Characteristic \(2\) really can cause failure. Take the proposed datum of \(SL_2\) on \(\mathbb Z\), with root \(2\), and the actual group \(PGL_2\), with root \(1\). In characteristic \(2\), pullback of the simple \(PGL_2\)-module of highest weight \(n\) to \(SL_2\) has highest weight \(2n\) and is the Frobenius twist of the simple \(SL_2\)-module of highest weight \(n\). On the \(PGL_2\) lattice its weights are therefore congruent to \(n\) modulo \(2\), with the required extreme weights and highest multiplicity. (H3) holds for \(n=1\). The two reduced data are different.

The statement's use in characteristic zero is valid. The auxiliary results should have the weaker hypotheses above. The existing \(SL_2\) counterexample to unrestricted lowering is correct.

### O5. Mismatch — remaining plan and status descriptions

The four specific corrections requested in the first report are present. The new nodes introduce several further discrepancies.

1. `STATUS.md:25–26` says that no other module is ready here and that every unproved local node has a roadmap dependency. `CategoryTheory/SemisimpleObject.toml:7` has `deps = []`. The installed tracker lists `GLCinLean.CategoryTheory.SemisimpleObject` as ready. Both examples in `GeometricLanglands/Examples/Semisimple.toml:7,14` depend only on this local node.
2. `plans-proof/README.md:9` gives 29 modules in the large existing cycle through `Spectral/Generation`. The combined module graph now has **30** in that component. `Satake/RegularSphericalObject` joins it. One path witnessing this is `RegularSphericalObject → Equivalence → DualGroup → ChangePinning → NaiveFactorization → ChiralHecke → RegularSphericalObject`, using the dependency lines at `:7` in those modules, with `DualGroup`, `ChangePinning` and `NaiveFactorization` taken from `plans-proof/`. This is a documentation discrepancy about the future combined graph. The statement plan is acyclic.
3. `plans/Roadmap/ReductiveGroups/HighestWeight.toml:6` says that the worker item names clause (6). `STATUS.md:111` correctly says there is currently no such item. `docs/worker-targets/targets.md:166–169` also confirms the narrower existing Borel target. The session maintenance can remain pending as the commit message proposes. Describe it as pending in the node.

The attribution of the origin of the orientation proposal in `STATUS.md:148` is also unnecessary under `AGENTS.md:30`. The mathematical decision, its evidence and the eventual agreement belong there.

### O6. Mismatch — the quotient presentation of bundles with full level structure

`plans/GLCinLean/GeometricLanglands/Hecke/SphericalAction.toml:6`.

The description of all bundles with full level structure at fixed points as \(G_{\mathrm{out}}\backslash\mathfrak L(G)\) is false in the stated generality.

For example, take \(G=\mathbb G_m\), an elliptic curve \(X\), one point \(x\), and a nontrivial degree-zero line bundle \(L\). It has a formal trivialization at \(x\). If it came from gluing the trivial bundle on \(X-\{x\}\), it would be \(\mathcal O(mx)\) for some integer \(m\). Degree forces \(m=0\), a contradiction.

The outside bundle is fixed in this quotient description. [GLC2] §B.1.8, `2405.03648v3/src/Loc.tex:23089–23095`, requires the trivialization away from the graphs. Section B.4.10, `23546–23559`, gives the local loop-group quotient. The argument in §9.3, `10235–10250`, gives equivariance of a pullback.

The global Hecke correspondence itself is correct. State the convolution formula on the chart with fixed outside bundle, or use the twisted Grassmannian over each incoming bundle as in the preceding sentence of the node. [WhittakerPatternsFGV] §5.3.2, `math-9907133v5/src/FGV.tex:1987–2001`, gives the latter description.

### O7. Mismatch — generality and upstream reuse in the new elementary constructions

`plans/GLCinLean/CategoryTheory/SemisimpleObject.toml:6` and `GeometricLanglands/Satake/RegularSphericalObject.toml:6`.

There is a genuine need for an object property. I found no existing named predicate with the specified finite decomposition condition. Several of its requested elementary results and the regular-object construction's prerequisites already exist.

- `Mathlib/CategoryTheory/Simple.lean:47–55` requires zero morphisms for `Simple`.
- `TauCeti/CategoryTheory/Semisimple/Basic.lean:73–78,104–140` supplies the exact decomposition predicate in the field of `IsFiniteSemisimpleCategory`, and the lemmas `exists_biproduct_simples_of_isZero`, `exists_biproduct_simples_of_simple` and `exists_biproduct_simples_biprod`. The last three work with zero morphisms and the relevant biproducts.
- `TauCeti/Algebra/Coalgebra/Subcomodule/Finite.lean:171–191,257–280` supplies directedness and exhaustion by finite subcomodules, including `directedOn_finiteSubcomodules` and `iUnion_finiteSubcomodules_eq_univ`.
- `TauCeti/Algebra/Coalgebra/Comodule/LeftRegular.lean:76–80,159–174,323–329` supplies the left regular coaction, its group-like calculation and commuting right translation.

Use the general finite-decomposition property with zero morphisms and existence of the indicated biproduct. Reserve the abelian assumption for the subobject, quotient and abelian-category results. Reuse the existing lemmas for the elementary cases of clause (1), and record the upstream declarations and modules in the two nodes as `plans/README.md:12` requires. `AGENTS.md:34–37` excludes parallel proofs and wrappers of those results.

The finite qualification is mathematically significant. An infinite-dimensional vector space is a semisimple module and fails the proposed property. `IsFiniteSemisimpleObject` would make the scope clear in an arbitrary ambient category.

## Disposition of the first report

| First-round objection | Round 2 |
|---|---|
| O1, domain and order of construction | The domain and order are repaired. O1a and O1b remain open in the replacement construction. |
| O2, Hecke orientation | **Answered.** Both inferences are justified. The coaction error in O1a affects the realization of this orientation. |
| O3, complex comparison | **Answered.** The retained smooth comparison input is acknowledged. |
| O4, representation-theoretic generality | The requested changes are present. The further characteristic weakening above remains open. |
| O5, documentation | The original four corrections are present. The new discrepancies above remain open. |

## Mathematical check

Plan paths below are relative to `plans/GLCinLean/` unless indicated otherwise. Paper paths are relative to `references/papers/`.

### 1. The statement and the semisimple Satake route — agree

`GLCinLean/Statement/Conjecture.lean:306–320,346–357,437–442` and `Statement/Conjecture.toml:39–54` use the functor \(V\mapsto V\star M\), in particular for the vacuum Poincaré object.

[GLC1] §§1.2.1–2 and Theorem 1.2.4, `2405.03599v3/src/functor.tex:1426–1467`, require the forward functor and the spectral localization. They do not require essential surjectivity on the spherical heart.

The separation of that construction from the equivalence theorem agrees with [MV] Lemma 7.1 and Theorem 7.3, `Satake.tex:2615–2653,2660–2681`. [RaskinCPSI] §6.35, `cpsi.tex:2217–2225`, explicitly dispenses with its larger equivalence theorem in that paper.

I checked the following steps.

- **`Satake/Spherical.toml:6–8` and `Reconstruction.toml:6–8` — agree.** Finite support, holonomicity and connected stabilizers give the finite-length heart and its simple IC objects. Neutral reconstruction of the whole heart needs no tensor generator.
- **`Satake/Semisimple.toml:6–8` — agree.** The category generated under finite sums and subquotients by the mixed powers of \(A\oplus B\) and its dual is abelian, rigid and tensor closed. Exactness gives the closure properties. The constituent \(\mathrm{IC}_{n\nu}\) excludes tensor closure of the finite simple hull when \(\nu\ne0\). Objects with only unit constituents are supported at the base point. The faithful semisimple generator then gives reductivity and complete reducibility. The pinned inputs are `Representation/Faithful/Basic.lean:319–326`, `Reductive/Faithful.lean:58–64` and `Reductive/CompleteReducibility.lean:107–126`, under `TauCeti/Algebra/AlgebraicGroup/`.
- **`Satake/Semisimple.toml:13–15` — agree.** The semisimple subcategory is now closed under all the required operations. Its inclusion is exact, fully faithful and braided. The restriction homomorphism of reconstructed groups becomes an isomorphism upon proving semisimplicity of the whole heart.
- **`Satake/ICWeights.toml:6–8` — agree.** The support bound and extremal intersections give (a)–(b). The codimension-two boundary bound permits extension of the identity in (c). Restriction to the root projective line detects the nonzero Chern class. The height-one and reflection arguments in (d) isolate each simple coroot. Exactness and the unique top line give the composition factor in (e), before convolution closure has been established. See [MV] Theorems 3.2, 3.5 and 3.6, `Satake.tex:1440–1461,1531–1544,1597–1615,1665–1678`. Proposition 3.10 at `1789–1802` concerns the standard and costandard objects. The proposed argument avoids transferring it to IC objects through semisimplicity.
- **`Satake/DualGroup.toml:6–22` — agree.** The finitely generated dominant monoid includes the central characters. The graded fibre functor induces the homomorphism from the dual torus. Differences of dominant characters give the closed-immersion criterion. The IC weight results supply (H1)–(H3). One pinning serves the pointwise factors, and the pinned lifting is unique by [ConradRGS] Theorem 6.1.17, `ConradRGS/src/luminysga3-excerpt.tex:194–201`.
- **`Satake/Equivalence.toml:6–8` — same object, different presentation.** The forward functor is exact, fully faithful and braided, with the required graded fibre functor and highest-weight normalization. Its essential image is precisely the semisimple part.
- **`plans-proof/GLCinLean/GeometricLanglands/Satake/Equivalence.toml:6–8` — agree.** The remaining equivalence theorem follows from `Spherical.toml:6–7` there. The changes to `Comparison.toml:7,14` and `NaiveFactorization.toml:6–8` use the forward direction appropriately.

These arguments do not assume reductivity of the reconstructed whole-heart group. The trivial group gives finite-dimensional vector spaces and Hopf algebra \(k\). The torus and the rank-one examples check the grading and root lengths. No arbitrary choice of an unrelated equivalence or junk value enters the construction.

### 2. The regular object, fusion and Cousin theorem

**Extension by filtered colimits — agree**, subject to O7.

`Satake/RegularSphericalObject.toml:6–8`, clause (1).

Every comodule is the directed union of its finite subcomodules. Finite comodules over a field are finitely presentable in the comodule category. The colimit construction therefore gives the filtered-colimit extension, agrees with \(E_xT\) on finite objects and is functorial on all comodules.

For exactness one can use complete reducibility of all rational representations of the reductive dual group in characteristic zero. `TauCeti/Algebra/AlgebraicGroup/Reductive/CompleteReducibility.lean:107–113` explicitly allows infinite-dimensional comodules. An additive extension preserves split exact sequences.

The realization in the large heart, including existence of the indicated filtered colimits, remains a genuine construction obligation. `Satake/Factorization.toml:6` and `AlgebraicGeometry/DModules/EquivariantIndscheme.toml:6` give the enhanced categories and the embedding of finite-support objects.

**Family and half twist — agree on the construction, subject to O1b.**

The coordinate-change equivariance of each IC object follows from its constant restriction and uniqueness of intermediate extension. It extends to finite sums. [MV] Proposition 2.2 and §5, `Satake.tex:1173–1189,2306–2315`, support this argument independently of the characteristic-zero shortcut through Lemma 7.1.

`Satake/Twisting.toml:6` and `HalfTwistedHeart.toml:6` supply the relevant comparison. [GLC2] Remarks 1.1.4, 1.1.7 and 1.1.12, `Loc.tex:1732–1739,1771–1777,1842–1850`, allow the trivialization over the curve. The grading obstructs its unrestricted compatibility with factorization. The new node respects this distinction.

The parity computation remains necessary when comparing fusion symmetries, as in [MV] §6, `Satake.tex:2411–2441`.

**Fusion and chiral multiplication — agree after O1a and O1b.**

The finite-stage fusion map is the connecting morphism described above. Construct it first for finite comodules and extend the maps by filtered colimits. `AlgebraicGeometry/DModules/Perverse.toml:15–19` supplies intermediate extension on the finite-type perverse objects. An unrestricted intermediate extension of an infinite-support regular object is unnecessary.

Composition with multiplication of the coordinate algebra gives the chiral product. The symmetry calculation needs the curve sign together with the corrected spherical symmetry. The Jacobi proof must include cancellation of the signed iterated boundary maps on \(X^3\). The unit must give the usual residue operation, which enters the last step of [BDChiral] Lemma 3.4.12, `cha_ch3-excerpt.tex:112–121`. Equivariance follows from equivariance of multiplication for simultaneous right translation.

**Dependency order — agree.**

`RegularSphericalObject.toml:7`, `Cousin.toml:6–7` and `ChiralHecke.toml:6–7` now give the correct order
\[
\text{regular object with chiral product}
\longrightarrow \text{Cousin concentration}
\longrightarrow \text{chiral Hecke algebra}.
\]

The diagonal-support induction, disjoint factorization and the unit argument are available in this order. The unsymmetrized version suffices over \(X^I\). Both the half-twist equivalence and `Ran.Representations.regularObject` are reachable before the Cousin theorem.

The verification used the converted TeX and the printed pages of [RaskinCPSI] :codex-file-citation{path="/Users/why/Documents/Projects/GLCinLean/.claude/worktrees/agent-a1c9844119c6dd366/references/papers/RaskinCPSI-2018-09-05/cpsi.pdf" purpose="source"} and [BDChiral] :codex-file-citation{path="/Users/why/Documents/Projects/GLCinLean/.claude/worktrees/agent-a1c9844119c6dd366/references/papers/BDChiral-2004/cha_ch3.pdf" purpose="source"}.

### 3. Semisimple objects and the two examples

**`CategoryTheory/SemisimpleObject.toml:6–8` — agree mathematically, subject to O7.**

For the finite decomposition condition, all four assertions are correct.

1. The empty family gives zero, the singleton gives a simple object, and disjoint unions of indexing families give finite sums.
2. In an abelian category a subobject of a finite sum of simples has finite length. A simple subobject splits by projecting to a summand on which the map is nonzero. Induction gives the asserted splitting, and the quotient is again a finite sum of simples.
3. Universal satisfaction of the property is precisely `TauCeti.IsFiniteSemisimpleCategory`.
4. In `ModuleCat`, the finite decomposition condition is equivalent to `IsSemisimpleModule` together with finite length. See `Mathlib/RingTheory/SimpleModule/Basic.lean:69–75`. The more general coproduct results in `TauCeti/CategoryTheory/Semisimple/Coproduct.lean:21–36,87–107` have different scope.

**`GeometricLanglands/Examples/Semisimple.toml:6–8,13–15` — agree.**

For \(A=\mathbb C[x]/(x^2)\), the residue module is simple, and its double is nonzero, nonsimple and semisimple. On a simple module the nilpotent central operator \(x\) acts by zero. Thus it acts by zero on every finite sum of simples. On \(A\), \(x\cdot1\ne0\). The ideal \((x)\) also witnesses failure of splitting.

The examples are concrete, use one category, and test both truth values on nondegenerate objects. They satisfy `prompts/goal-statement.md:13–14` and `prompts/rules-lean.md:20`.

### 4. Hecke orientation — agree, subject to O1a and O6

`GeometricLanglands/Hecke/SphericalAction.toml:6–8`, `Action.toml:6–8`, `Satake/Equivalence.toml:6` and `STATUS.md:148`.

The incoming bundle is \(P\), the outgoing bundle is \(P'\), and the kernel measures the position of \(P'\) relative to \(P\). With the loop-group convention of the branch this is right convolution.

**First inference — justified.** There is stronger evidence than the inference from Theorem 1.7.2 alone.

- [GLC2] §1.4.4, `Loc.tex:2150–2156`, sends the Whittaker standard object on the orbit of \(t^\lambda\) to \(V^\lambda\).
- [WhittakerPatternsFGV] §§1.1.4–6 and 1.2.4, `FGV.tex:407–438,633–646`, gives the right convolution and the matching labels. Sections 5.3–5.4, `1984–2001,2062–2083,2123–2135`, give the geometric correspondence and the vacuum calculation, with conductor zero.
- [GLC2] §§1.5.1–4, `Loc.tex:2263–2306`, gives the right action and exchanges left and right through inversion. Sections 1.6.6–7, `2460–2487`, show that the spectral flip fixes the naive representation input.
- Example 1.7.4 and §1.7.6, `2560–2569,2578–2581`, give the kernel \(\mathrm{IC}_{-w_0\lambda}\). **Remark 1.7.8**, `2592–2605`, explicitly identifies naive Satake followed by the action on the \(\mathrm{Whit}^!\) vacuum with inverse Casselman–Shalika. The separate formula for \(\mathrm{Whit}_*\) includes the flip.
- Corollary 1.8.2 and Warning 1.8.6, `2616–2626,2656–2664`, explain the Chevalley involution in passing between the two conventions.

The global compatibility is explicit at `Loc.tex:10273–10287,10381–10400,10436–10445`. Section 18.1.2, `20327–20335`, uses this action for spectral decomposition.

Consequently the left kernel \(\mathrm{IC}_{-w_0\lambda}\) gives the right kernel \(\mathrm{IC}_\lambda\), as claimed.

[GaitsgoryOutline] §§4.2–4.5, `1302.2506v3/src/outline.tex:2929–2956,2965–2968,2993–2999,3021–3043,3059–3069,3097–3102`, is consistent with this reading. Its correspondence uses the right projection for the input and the left for the output. Relabel its bundles as \((P^1,P^2)=(P',P)\). The outline alone does not determine the coweight sign.

**Second inference — justified by the determinant identity in [GLC1].**

The Weil pairing occurs in §1.5.1, `functor.tex:1750–1755`. Section 1.5.2, `1757–1778`, describes the enhancement. Section 1.5.3, `1782–1786`, specifies composition with inversion. The locator in `Hecke/Action.toml:6` and `STATUS.md:148` should distinguish these paragraphs.

More decisively, the proof of [GLC1] Proposition 1.3.3, `functor.tex:1571–1586`, fixes the sign of the pairing. Substitute \(E=\mathcal O(x)\) into its determinant identity. The two exact sequences for \(L(x)/L\) and \(\mathcal O(x)/\mathcal O\) give
\[
 \operatorname{Weil}(\mathcal O(x),L)
 \simeq L(x)|_x\otimes\mathcal O(x)|_x^{-1}
 \simeq L_x.
\]
This supplies the positive fibre used in the plan.

**Multiplicative-group check — agree.**

With the standard identification of the dual lattices, \(t^n k[[t]]\) gives the outgoing line bundle \(L(-nx)\). Integrating over incoming bundles therefore gives the pullback along \(L\mapsto L(nx)\). Multiplicativity gives eigenvalue \(\sigma_x^{\otimes n}\). Equivalently, inversion in [GLC1] §1.5.3 converts this translation into multiplication by the positive spectral character under Fourier–Mukai.

This agrees with `AlgebraicGeometry/Group/Representations.toml:6` and `GeometricLanglands/Spectral/Localization.toml:6`. The determinant computation establishes the sign without requiring a choice of cohomological normalization for the skyscraper of a point of the local-system stack.

The torus check should explicitly fix the standard duality datum. `GLCinLean/Statement/Conjecture.lean:102–119,217–221` admits a chosen lattice identification, which for a rank-one torus can also be its negative.

### 5. Highest weights and recovery of the root datum

**`plans/Roadmap/ReductiveGroups/HighestWeight.toml:6–8` — agree mathematically, subject to O4.**

Clauses (1)–(5) hold for split connected reductive groups over arbitrary fields. Weyl invariance and the dominance bound give the convex hull and its vertices. The tensor-product assertion follows from exactness of torus weight spaces and the unique highest line. Complete reducibility is unnecessary for that assertion.

The provider is correct. `TauCetiRoadmap/ReductiveGroups/README.md:5819–5843,5864–5872` states the split-field classification and weight bounds. Clause (6) is an additional rank-one argument. It should be expressed in terms of the lowering operator or the weight components of the root-subgroup orbit of a highest vector.

**`AlgebraicGeometry/Group/WeightsRootDatum.toml:6–8` — agree mathematically, subject to O4.**

I checked the five steps of the revised argument.

1. The unique lifted weight above the vertex \(\lambda\) is a vertex for \(S'\). The top composition factor of the tensor product proves additivity of its lift. The dominant monoid generates the lattice by differences. The finite union of Weyl translates gives the rank argument and hence \(S=S'\).
2. The regular integral weight avoiding both systems of walls exists. The Borel with the required positive system exists uniquely by ReductiveGroups Layer 7, `README.md:3037–3049`. Reflection and pointedness show dominance of every proposed label. The vertex property identifies the highest weight.
3. Exhaustion gives equality of the dominant lattice points, hence of the rational chambers and the simple-coroot rays. Equality of the vertex sets gives equality of the Weyl orbits.
4. Polarization at the chosen wall point forces the reflection displacement to be a positive multiple of the corresponding simple root. The coroot scales reciprocally. This works also in rank one.
5. Lowering and the lattice condition give the integrality of \(c_i\). The lowest-weight bound and (H3) give \(1\in c_i\mathbb N\), hence \(c_i=1\).

The redundant pairwise nonisomorphism assumption has been removed correctly. The rank-one example without (H3) is valid. The torus and \(GL_2\) examples are consistent. The argument supplies the extra information needed at [MV] `Satake.tex:2718–2722,2781–2791`.

### 6. First Chern class — agree

`AlgebraicGeometry/DModules/ChernClass.toml:6–8`, `StarPullback.toml:6` and `DirectImage.toml:6`.

The definition works for singular finite-type schemes in characteristic zero. The smooth projection gives \(\pi^*=\pi^![-2]\), and composition gives \(i^!k_E=k_Y[-2]\). The zero-section counit and Kashiwara identify the resulting degree-two endomorphism.

For naturality, the adjunction mate of extraordinary base change gives the required comparison for the proper zero section. The remaining comparison \(b\) is an endomorphism of \(k_{Y'}[-2]\). Its identity can be checked on trivializations using the exterior product with the origin in the affine line. The degree-zero nature of this comparison matters for the local check. The newly explicit smooth-shift compatibility is appropriate.

See [DG2] §§5.1–5.3, `1108.5351v3/src/Finiteness.tex:4571–4579,4763–4797,4954–4983,5073–5080`.

The localization sequence for \(\mathcal O(-1)\) and the punctured affine plane gives the desired nonvanishing. Either additivity or the indicated finite étale quotient by \(\mu_{|n|}\) handles nonzero \(n\). The classification input at the pin is `TauCeti/AlgebraicGeometry/LineBundle/ProjectiveLine/Basic.lean:165–168`.

The trivial line and point checks are valid. The pinned topological class in `TauCeti/Topology/VectorBundle/Orientation/Complex/FirstChernClass.lean:135–138` has a different target. I found no roadmap comparison giving the required morphism of crystals on singular schemes.

### 7. Complex comparison and the remaining edits — agree, subject to O5

`Satake/Equivalence.toml:6` now identifies the retained argument through `Satake/Spherical.toml:7` and `AlgebraicGeometry/DModules/Perverse.toml:6–7`. The smooth Riemann–Hilbert input or its algebraic replacement remains recorded in `STATUS.md:103`. The geometric description in [MV] §2, `Satake.tex:1009–1029`, is consistent with this distinction.

The references to moved work in the D-module, loop-group, localization, classification and Grassmannian nodes correctly identify the proof plan. The revised descriptions of the simply connected cover and the use of a common pinning are appropriate.

`plans/README.md:3,27` and `plans-proof/README.md:19,24–28` distinguish the forward construction from the equivalence theorem. `docs/blueprint-providers.md:12,80–88,284,295–297` has the corrected areas, upstream declarations and §6.2 exception. `STATUS.md:110` includes the Gysin construction among the arguments requiring independent verification.

## Dependencies, providers and checks

I compared the three declaration graphs independently.

| Check | `2adc6b8` | `ad6ccf8` | `2df567d` |
|---|---:|---:|---:|
| Statement-plan nodes | 401 | 381 | 385 |
| Statement-plan modules | 226 | 212 | 215 |
| Nodes reachable from statement declarations | 310 | 292 | 294 |
| Nodes reachable from `heckeActionRight` | 259 | 241 | 243 |
| Nodes reachable from `RepRan` | 76 | 76 | 76 |
| Nodes reachable from `Loc` | 121 | 121 | 121 |
| Proof-plan nodes | 195 | 222 | 222 |

The original two direct users of `sphericalHeart_semisimple` are `geometricSatakeHeartEquivalence` and `tannakaRootDatum_equiv_dual`. Exactly 24 nodes lose statement reachability when the semisimplicity theorem is removed. All 26 moved nodes retain their claims and dependencies. The additional two are the examples of `Constructible.IsStratifiedMap`.

The final statement plan has 293 local and 92 roadmap nodes, distributed over fifteen roadmap areas. The proof plan uses eight roadmap areas. The union has eighteen.

- Tracker lint has no errors. The superseded-field warnings are the documented ones.
- `tools/check-module-cycles.py` reports 215 modules, 385 nodes and zero cycles.
- The combined graph of 607 declarations has no cycle or dangling dependency.
- No statement dependency enters the proof plan. No roadmap node depends on a local provider.
- The combined module graph has the three components described under O5, of sizes 2, 2 and 30.
- `tools/check-upstream-names.py` confirms all 1,045 declaration/module pairs.
- `git diff --check 2adc6b8..2df567d` passes.

I checked Mathlib at `a7bad5ae42e3`, Tau Ceti at `b38e00ea26b2`, and the available local Tau Ceti `origin/main` at `5d765cbcf944d5c0281663ce9d2d841a58d28e94`. The read-only declaration scan agreed with the existing scan of 1,475 new declarations.

The reconstruction criteria belong to MotivesAndAlgebraicCycles §§6.1–6.3, `README.md:1070–1107` at the roadmap revision `5131b48b`. The highest-weight provider and the local providers for the IC argument, root-datum recovery, Gysin construction and spherical applications are appropriate. O7 identifies the additional pinned results to reuse.

[DeligneMilne] and page 43 of [ConradRGS] have no converted TeX in the checkout, as recorded in `docs/papers.md:13,31,61`. For the relevant claims I used the checked roadmap statements, the pinned results and the mathematical arguments above. I have not independently verified those unconverted pages against TeX.

Neither commit changes Lean source. There are no new Lean signatures requiring declaration-by-declaration `sig` results, blind readings, changed Lean doc comments, changed proposition fields or replaced placeholders. I made no file changes.

## Open objections

1. **O1a** — Correct the sign of the commuting action on the regular object.
2. **O1b** — Distinguish the perverse regular object from its shifted factorization object.
3. **O4** — Weaken the lowering hypothesis and the characteristic restriction in the root-datum recovery theorem.
4. **O5** — Correct the readiness, combined module-cycle size and worker-item descriptions.
5. **O6** — Restrict the loop-group quotient description to the appropriate outside bundle.
6. **O7** — Generalize the finite semisimple object property and record the existing upstream ingredients for reuse.