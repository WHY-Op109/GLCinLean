# Independent check of `b8a5d19`

**Verdict — agreement is withheld.** The proposed route proves both conclusions of `Sheaves.derivedQCoh_perfectGenerator` after corrections. I found two mathematical errors in the instructions for the proofs, a missing hypothesis in the factorization argument, an omitted theorem, and several problems with the dependencies and inventory. None requires returning to the route through perfect duals.

I checked the commit against its parent `2adc6b8`, Mathlib `a7bad5ae`, Tau Ceti `b38e00ea`, the cached scan of Tau Ceti `origin/main` at `5d765cbcf944d5c0281663ce9d2d841a58d28e94`, and the supplied roadmap clone at `e2c15778`. The commit names an earlier roadmap revision, `8a3bb96e`, which is absent from the supplied shallow clone. No file was changed. This is a check of a mathematical plan and the available Lean source. The proposed proofs have not been compiled.

Below, `W` denotes `docs/worker-targets/targets.md`, `P` denotes `plans/Roadmap/SchemeAndStackFoundations/PerfectGenerator.toml`, and `T` and `M` denote the pinned `TauCeti/` and `Mathlib/` source directories respectively.

## Open objections

### 1. Mismatch — the exponent in `affine-perfect-extension`

**Evidence:** `W:233`, `P:6`, [Stacks Lemma 36.13.9, 08EJ](https://stacks.math.columbia.edu/tag/08EJ), `perfect.tex:3427–3436`.

The first assertion of `W:233` says that a power of \(f\) kills every morphism \(E\to N\). This is false with the quantifiers in that order.

Take
\[
 A=k[t],\qquad f=t,\qquad E=A[0],\qquad
 N=\left(\bigoplus_{m\geq1}A/(t^m)\right)[0].
\]
Then \(\widetilde N|_{D(t)}=0\). For every \(n\), the morphism sending \(1\) to the class of \(1\) in the summand \(A/(t^{n+1})\) survives multiplication by \(t^n\).

The dictionary and first assertion must say, respectively,
\[
\begin{aligned}
 \widetilde M|_{D(f)}=0
 &\iff \forall q\ \forall x\in H^q(M)\ \exists n\geq0,\quad f^nx=0,\\
 &\forall \varphi:E\to N\ \exists n\geq0,\quad f^n\varphi=0.
\end{aligned}
\]

The telescope proof in the item gives exactly the second formula. The roof construction only needs that formula. Correct the quantifiers in both files. **Open.**

### 2. Mismatch — the factorization remark omits its induction hypothesis

**Evidence:** `W:232`, [Stacks Lemmas 13.37.3–4](https://stacks.math.columbia.edu/tag/09SN), `derived.tex:11170–11182,11216–11222`.

The remark beginning “if `C` is in `Q` and `E ⟶ C ⟶ N` is zero” requires that **every map from a compact object to \(N\) already factors through \(Q\)**. Compactness of the cone alone does not give the asserted factorization.

For a counterexample, take \(T=D(\mathbb Z)\), with \(Q\) the perfect complexes supported at \(2\). Consider the triangle
\[
 \mathbb Z\xrightarrow{2}\mathbb Z\xrightarrow{a}
 \mathbb Z/2\xrightarrow{b}\mathbb Z[1].
\]
Here \(E=\mathbb Z\) is compact, \(C=\mathbb Z/2\) belongs to \(Q\), and \(ba=0\). Suppose \(b=dh\) through \(C_1\in Q\) with \(ha=0\). Exactness gives \(h=sb\) for some \(s:\mathbb Z[1]\to C_1\). But \(ds=0\), since it acts through the torsion group \(H^{-1}(C_1)\) on \(H^{-1}(\mathbb Z[1])=\mathbb Z\). This contradicts \(b\ne0\).

In the intended proof the remark is applied to \(N'[1]\), which has the required property by the induction hypothesis and shift closure. State that hypothesis. The main factorization theorem survives. **Open.**

### 3. Mismatch — exactness on sections

**Evidence:** `W:77`, [Stacks Lemma 20.33.1, 08BU](https://stacks.math.columbia.edu/tag/08BU), `cohomology.tex:8084–8094,8107–8114`.

The instruction to prove exactness “on stalks ... or on sections” permits a false argument if it means exactness on sections over every open.

For \(X=\mathbb P^1_k\), its two standard affine opens \(U,V\), and \(E=\mathcal O_X\), both \(j_{U!}\mathcal O_U\) and \(j_{V!}\mathcal O_V\) have zero global sections. A nonzero regular section on either affine open has dense support and cannot extend by zero across the missing point. The map on global sections of the last two terms is therefore \(0\to k\).

Use stalks, or prove local liftability of sections. The stalk proof works for arbitrary \(U,V\), including \(U\cup V\ne X\). **Open.**

### 4. Mismatch — the full statement of Lemma 36.15.2 has lost its item

**Evidence:** `2adc6b8:docs/worker-targets/targets.md:253`, `W:79,231`, roadmap `SchemeAndStackFoundations/README.md:5584–5586`, [Stacks Lemma 36.15.2, 09IR](https://stacks.math.columbia.edu/tag/09IR), `perfect.tex:3854–3876`.

The earlier target explicitly required Lemmas 36.15.1 and 36.15.2. The new Koszul item proves detection for objects supported on the closed complement. The full statement for arbitrary \(E\in D_{\mathrm{QCoh}}(X)\) is
\[
 E\xrightarrow{\sim}Rj_*(E|_U)
 \quad\Longleftrightarrow\quad
 \forall n\in\mathbb Z,\quad \operatorname{Hom}(K[n],E)=0.
\]

`perfect-generator` uses the argument that proves this equivalence, but neither item asks for the equivalence as a theorem.

Add it to `W:79`. The forward implication is adjunction. For the reverse implication take the cone of the unit and use `W:231`. This adds no prerequisite. The general supported-generator theorem of SchemeKTheoryOperations §3.2 remains unnecessary.

Dropping a previously required theorem needs agreement under `prompts/task-change.md`. **Open.**

### 5. Unsure — ownership of the module-perfect compactness proof and natural generality

**Evidence:** `W:78,232`, `prompts/rules-lean.md:19–22`.

The check in `compact-factorization` takes \(Q\) to be *all* perfect objects of \(D(\mathbb Z)\). To establish the hypotheses of this check, its writer must prove that every such object is compact. That proof is assigned to step 2 of `perfect-compact`, which itself waits for `compact-factorization`.

The mathematical assertion is true. The current allocation asks an earlier item to supply a result assigned to a later one.

Move the general module-perfect compactness lemma into `compact-factorization`, after the closure lemmas, and add `module-derived-compact-generator` to its needs. Then `perfect-compact` uses that lemma. Another solution is to take the triangulated hull of \(\mathbb Z[0]\) for this check.

There is also unnecessary structure in the relative compactness lemma of `W:232`. Its proof compares long exact sequences of abelian groups on coproduct diagrams in \(S\). It only requires a functor \(\iota:S\to T\) and the relevant coproducts in \(S\). Additivity of \(\iota\), preadditivity of \(S\), and coproducts in \(T\) are unnecessary for this part. The second part can retain its own hypotheses.

**Open.**

### 6. Mismatch — the upstream inventory and the active tensor item

**Evidence:** `P:6`, `W:3,75`, `STATUS.md:65,149`, `docs/blueprint-providers.md:131,226–227,422`.

The claim that compatibility of the derived tensor product with open restriction is at the pin is too strong.

- `T/AlgebraicGeometry/Modules/Restriction/Tensor.lean:38–42,70–74` gives the lax monoidal restriction and invertibility of its binary tensor map.
- `T/AlgebraicGeometry/Modules/Derived/KFlat.lean:23–26,143–145` gives restriction of K-flat complexes.
- `T/Algebra/Homology/Monoidal/KFlat/MapDerivedTensor/Resolutions.lean:157–166` requires invertibility of the derived comparison.
- [Tau Ceti #55782](https://github.com/TauCetiProject/TauCeti/pull/55782) supplies the specialized `Scheme.Hom.derivedRestrictTensorIso` and `derivedTensor_mem_DQCoh`. These are absent from both inspected revisions.

The ingredients are available. The specialized derived comparison is still part of the open work.

`W:75` and `STATUS.md:65` still identify this active item as serving the perfect generator, contrary to the new route and `STATUS.md:149`. Its `not:` clause names [#42918](https://github.com/TauCetiProject/TauCeti/pull/42918), closed without a merge on 2026-11-29. `W:3` defines that clause for open pull requests.

The provider rows should distinguish what the node *uses* from declarations it merely names in its inventory. Row 131 should identify compact factorization as planned work.

**Open.**

### 7. Mismatch — the statement dependency count and the recorded proof

**Evidence:** `STATUS.md:96,149`.

The suggested dependency graph has **seven** statement nodes above the perfect generator, counting `isLanglandsFunctor_iff` and the main theorem. Six have a path through the determinant bundle. `Statement.Loc` has the following additional path:
\[
\begin{split}
 \mathrm{Loc}&\to\mathrm{Spectral.localization}\\
 &\to\mathrm{DModules.deRhamPushforward}\\
 &\to\mathrm{DModules.rightCrystals\_equiv\_dModules}\\
 &\to\mathrm{Sheaves.qcoh\_schemePrestack\_equiv\_schemeQCoh}\\
 &\to\mathrm{Sheaves.schemeQCoh\_compactGeneration}\\
 &\to\mathrm{Sheaves.derivedQCoh\_perfectGenerator}.
\end{split}
\]

The edges appear in `plans/GLCinLean/Statement/Conjecture.toml:45–47`, `GeometricLanglands/Spectral/Localization.toml:7`, `AlgebraicGeometry/DModules/DirectImage.toml:7`, `DifferentialOperators.toml:7`, `AlgebraicGeometry/Sheaves/QCohOfScheme.toml:7` and `SchemeQCohCompactGeneration.toml:7`. The seven statement dependencies are at `Conjecture.toml:23,47,53,59,65,71,77`.

Even if the count excludes the equivalence theorem, the assertion that every path passes through the determinant bundle remains false.

At `STATUS.md:149`, change “an extension by zero is not in `DQCoh X`” to “need not lie in `DQCoh X`”. The identity immersion already disproves the universal assertion. Also describe the proof as following the induction of Stacks. Stacks derives Lemma 36.15.1 from its supported extension lemma and uses \(j_!\) in Theorem 36.15.3. The proposed proof replaces both steps (`perfect.tex:3849–3850,3935–3945`).

**Open.**

## Mathematical check of the eleven items

The roadmap locations below refer to the supplied clone.

### `totaldirectimage-mem-dqcoh` — agree

`W:76`; SchemeAndStackFoundations §2.18, `README.md:5580–5584`; [Stacks Lemma 36.4.1(1), 08D5](https://stacks.math.columbia.edu/tag/08D5), `perfect.tex:444–450`.

The theorem has the right hypotheses, including an arbitrary target scheme. The following details make the proof work without the cohomological dimension bound.

1. Open base change reduces to \(Y\) affine. Quasi-compactness and quasi-separatedness give a qcqs inverse image.
2. When \(X\) is affine, choose a complex \(P\) of quasi-coherent terms representing the object, by the affine equivalence. Choose a quasi-isomorphism \(P\to I\) with \(I\) K-injective.
3. Over every affine basic open of \(Y\), its inverse image is affine. Restriction of \(I\) is K-injective. Sections of the restricted \(P\) commute with cohomology because its cycles and boundaries are quasi-coherent. Therefore \(f_*P\to f_*I\) is a quasi-isomorphism on these sections, hence a quasi-isomorphism of complexes of sheaves. The terms of \(f_*P\) are quasi-coherent.
4. Induct on basic opens inside one affine, then on a finite affine cover.

This uses the public `quasiIso_map_sectionsFunctor_of_isKInjective` in `T/AlgebraicGeometry/Modules/Derived/Affine/Sections.lean:318–322`. The comparison at lines 354–357 is private. Arbitrary objectwise isomorphisms on sections would not suffice to assemble a sheaf comparison. The needed additional inputs are `Modules/Restriction/Exactness.lean:32–50`, `Modules/Quasicoherent/Pushforward/QuasiSeparated.lean:106–109`, `Cohomology/SectionsHomology.lean:109–114` and `Modules/Derived/OpenImmersion.lean:65–71`.

There is a shorter induction. For \(X=U\cup V\), denote the inclusions by \(a,b\), and put
\[
 C=\operatorname{Cone}(E\longrightarrow Ra_*E_U).
\]
Then \(C_U=0\) and \(C\simeq Rb_*C_V\). Check the latter unit on \(V\) by the counit and on \(U\) by open base change. On \(V\) there is a triangle
\[
 E_V\longrightarrow Rk_*E_{U\cap V}\longrightarrow C_V
       \longrightarrow E_V[1],
 \qquad k:U\cap V\hookrightarrow V.
\]
Apply \(R(fb)_*\) to this triangle and \(Rf_*\) to the original triangle. The induction hypotheses for the three smaller opens give the conclusion. This argument never assumes \(C_V\) quasi-coherent beforehand.

The composition isomorphism here is available from `T/Algebra/Homology/DerivedCategory/RightDerivedFunctor/Comp/Basic.lean:122–127`, because the inner pushforward is right adjoint to exact restriction. Open base change is `Modules/Derived/BaseChange.lean:45–62`.

The gluing proof in the item also works. Its units must first give a map to the biproduct annihilated by the signed overlap map, then lift by exactness and be checked locally. `Modules/Derived/GluingTwoOpens.lean:153–175` gives the triangle for the constructed object. The cone argument avoids that extra comparison.

The bound belongs to the Stacks proof of [Lemma 36.4.5](https://stacks.math.columbia.edu/tag/08DZ), `perfect.tex:586–617`. It is unnecessary here.

### `extension-by-zero-triangle` — mismatch in one proposed proof, theorem agrees

`W:77`; SchemeAndStackFoundations §2.18; [Stacks Lemmas 20.32.8](https://stacks.math.columbia.edu/tag/08BT) and [20.33.1](https://stacks.math.columbia.edu/tag/08BU), `cohomology.tex:8038–8049,8084–8114`.

`T/AlgebraicGeometry/Modules/Restriction/ExtensionByZero.lean:47–78,95` supplies the exact left adjoint, invertible unit and vanishing of stalks outside the open. The derived adjunction and comparison with the exact functor are in `RightDerivedFunctor/Adjunction.lean:35–47,66–94` and `Basic.lean:200–215`. The K-injective hypotheses hold for module sheaves.

For the general triangle use the sheaf sequence with maps \(x\mapsto(x,-x)\) and addition on the overlap. At points in just one open it reduces to an identity, and outside the union all stalks vanish. Apply degreewise, then `M/Algebra/Homology/DerivedCategory/ShortExact.lean:73–92`. The connecting map goes to the intersection term shifted by \(+1\).

The empty-open, repeated-open and DVR checks are correct. Objection 3 concerns only the unrestricted sections argument.

### `strictly-perfect-complex` — same object, different presentation

`W:229`; SchemeKTheoryOperations `README.md:45–69`, `Suggested.lean:55–59`.

The item agrees with the roadmap. Its strict models allow finite locally free terms. [Stacks Definition 20.46.1](https://stacks.math.columbia.edu/tag/08C4), `cohomology.tex:11602–11608`, requires global summands of finite free sheaves. These strict predicates differ, as \(\mathcal O(1)\) on \(\mathbb P^1\) shows. The roadmap explicitly makes this distinction. The induced local perfectness predicate agrees with Stacks by simultaneously trivializing finitely many nonzero terms, [Lemma 20.49.3](https://stacks.math.columbia.edu/tag/0BCJ), `cohomology.tex:12545–12556`.

The affine converse follows termwise using `T/AlgebraicGeometry/VectorBundle/Affine/Basic.lean:109`, `VectorBundle/FiniteLocallyFree.lean:80–86` and `M/AlgebraicGeometry/Modules/Tilde.lean:304,834`. Naturality gives an isomorphism of complexes.

All checks hold. The cone of the identity of the indicated unbounded complex is contractible and still unbounded in its terms. On the empty scheme every term is zero.

### `isperfectcomplex` — agree

`W:230`; SchemeKTheoryOperations `README.md:139–149`, `Suggested.lean:63–69`; [Stacks Definition 20.49.1](https://stacks.math.columbia.edu/tag/08CM) and [Lemma 20.49.7](https://stacks.math.columbia.edu/tag/08CR), `cohomology.tex:12508–12518,12650–12653`.

Choose one global K-injective representative \(I\). Its restrictions remain K-injective. The local derived isomorphisms lift to chain maps \(P\to I|_U\) by `T/Algebra/Homology/DerivedCategory/KInjective.lean:120–121`, and these maps are quasi-isomorphisms. This proves the asserted existence of a perfect representative.

For cones, shrink to a common affine neighborhood, lift the morphism using `Modules/Derived/DQCoh/Affine.lean:135–143`, and use `T/Algebra/Homology/ModuleCat/Perfect/Basic.lean:48–55,178–214`. Locality of quasi-coherent cohomology is `Modules/Derived/DQCoh/Basic.lean:108–130`. The argument requires neither the enhanced perfect category nor local lifting for arbitrary representatives.

The examples hold, including the field criterion by splitting complexes of vector spaces. The countable sum in degree zero fails that criterion. The nonempty contractible example distinguishes the two predicates.

### `iscompactforcoproducts` — agree

`W:236`; StableHomotopyKTheory `README.md:2111–2125`, `Suggested.lean:248–252`; [Stacks Definition 13.37.1](https://stacks.math.columbia.edu/tag/07LS), `derived.tex:11129–11139`.

The predicate has the intended universe and the correct comparison functor. Closure under finite coproducts, shifts where defined by additive equivalences, and transport by additive equivalences all hold.

`T/Algebra/Homology/ModuleCat/DerivedCategory/Generator.lean:42–51,107–127` proves the regular-module comparison and preservation for indices in `Type u` over any ring in `Type u`. The zero and regular-module checks hold. The identity of \(\bigoplus_{\mathbb N}\mathbb Z[0]\) has infinitely many nonzero coordinate projections and proves failure of compactness.

### `compact-factorization` — mismatch in the proof instruction, theorem agrees

`W:232`; SchemeKTheoryOperations `README.md:818–820`; [Stacks Lemmas 13.37.2–4](https://stacks.math.columbia.edu/tag/09QH), `derived.tex:11148–11153,11170–11182,11216–11222`.

The relative closure proof works by a morphism of long exact Hom sequences and exactness of direct sums in abelian groups. Taking all shifts ensures two-out-of-three. Retracts inherit the comparison isomorphism.

For the second part, let \(\mathcal F\) be the class of targets with the factorization property for every compact source. Compactness gives finite support for maps to coproducts, and finite biproducts of \(Q\)-objects suffice. For a triangle \(N'\to N\to N''\to N'[1]\) with endpoints in \(\mathcal F\):

1. Factor \(E\to N''\) through \(C''\in Q\).
2. Extend \(C''\to N'[1]\) to the compact cone of \(E\to C''\). Use \(N'[1]\in\mathcal F\) to factor this extension through \(C'[1]\in Q\).
3. Take \(C=\operatorname{Cone}(C''\to C'[1])[-1]\). It lies in \(Q\). Lift \(E\to C''\) to \(C\).
4. The morphism-of-triangles axiom gives \(C\to N\). The difference from the original map comes from \(N'\), so another \(Q\)-object supplies the remaining factor.

This uses pretriangulated structure only. Apply `T/CategoryTheory/Triangulated/LocalizingClosure.lean:107–134` and reuse `T/CategoryTheory/ObjectProperty/FactorsThrough.lean:59–68,98–127`.

The Stacks lemmas prove the related factorization through finite constructions at stages of a homotopy colimit. The proposed general theorem is a valid independent strengthening.

The rational-number example is correct. Use the telescope with transition maps \(2,3,4,\ldots\) on \(\mathbb Z\). Its difference map is injective with cokernel \(\mathbb Q\), and a retract of a perfect complex over \(\mathbb Z\) has finitely generated cohomology. See objections 2 and 5.

### `incellclosure` — agree, with a shorter alternative below

`W:237`; StableHomotopyKTheory `README.md:2111–2138`, `Suggested.lean:254–275`.

The generic construction works for a pretriangulated category. Start with the coproduct indexed by the pairs \((i,x)\), \(x\in E(G_i)\). Attach cones killing the kernels of the evaluation maps. The cohomological property lifts the chosen elements at each step. The telescope produces the required element, and compactness identifies maps from each generator into the telescope with the sequential colimit. The resulting evaluation is bijective.

Specify `AddCommGrpCat.{v}`. The index type, Hom types, functor values and coproducts must all have the indicated size. The cone of \(R\to Y\) is orthogonal to the family when the family contains all its shifts up to isomorphism. The detection hypothesis then makes that cone zero.

The empty family, zero functor, cone of multiplication by \(2\), and suspension checks all hold. In particular, the cell closure of \(\mathbb Z[0]\) contains \(\mathbb Z[1]\) and excludes \(\mathbb Z[-1]\) by vanishing of positive cohomology. Using all shifts to generate \(D(A)\) is essential.

### `koszul-supported-generator` — agree

`W:231`; SchemeKTheoryOperations `README.md:814–816`; [Stacks Lemma 36.15.2](https://stacks.math.columbia.edu/tag/09IR), `perfect.tex:3854–3890`.

The affine calculation is independent of the general supported-generator theorem listed later in the roadmap.

`T/RingTheory/KoszulComplex/Basic.lean:309,377,410` gives the terms, transport by a linear equivalence and the contracting homotopies. `MappingCone.lean:168–178` gives the cone isomorphism for the functional on \(M\times A\). Reindex the finite free module for the enlarged tuple using `mapIso`.

The embedding sends chain degree \(i\) to cochain degree \(-i\). Thus the added-element cone has terms
\[
 K'^{q+1}\oplus K'^q
\]
with the negative differential on the shifted summand. The triangle is
\[
 K'\xrightarrow{g}K'\longrightarrow K\longrightarrow K'[1].
\]
The comparison with the integer-indexed cone is correctly assigned as new work.

Orthogonality to all shifts of \(K\) makes \(g\) bijective on every \(\operatorname{Hom}(K'[n],E)\). Induction through the earlier triangles gives elementwise \(g\)-power torsion, since exponents can be added in extensions. Bijectivity forces these groups to vanish. The empty tuple ends the induction with \(H^{-n}(E)\).

The three checks hold. For \(A=\mathbb Z\) and \(g=2\), multiplication by \(2\) on \(\mathbb Q\) is invertible, giving the required nonzero orthogonal object.

### `perfect-compact` — agree

`W:78`, `P:6`; SchemeAndStackFoundations `README.md:5584–5586`; [Stacks Proposition 36.17.1](https://stacks.math.columbia.edu/tag/09M1), `perfect.tex:4247–4265`.

The relative compactness argument is sound.

- The adjunction \(j_!\dashv j^*\) computes maps out of extensions by zero into `DQCoh X`.
- Restriction preserves coproducts by \(j^*\dashv Rj_*\) **in the ambient derived categories**. The full subcategories compute their coproducts there, by `T/AlgebraicGeometry/Modules/Derived/DQCoh/Basic.lean:79–90`. No assertion about \(Rj_*\) preserving quasi-coherence for arbitrary opens is needed.
- Finite projective modules are retracts of finite free modules. Bounded induction by the top term gives compactness for module-perfect complexes, using `T/Algebra/Homology/HomotopyCategory/Bounded/Generation.lean:63–68,94`.
- The affine equivalence has its stated functor after inclusion by `DQCoh/Affine.lean:211–232`. Its compatibility with shifts and triangles follows from the exact tilde functor.
- Intersections of principal opens are principal. Intersections of the relevant quasi-compact opens remain quasi-compact by quasi-separatedness. Both finite inductions therefore work.

The countable disjoint union example is correct. The structure sheaf detects vanishing componentwise, while its Hom into the given coproduct is a product of copies of \(k\). This also verifies the distinction between generation and compactness.

### `affine-perfect-extension` — mismatch in the first assertion, remaining argument agrees

`W:233`, `P:6`; SchemeKTheoryOperations `README.md:802–808`; [Stacks Lemmas 36.13.7–9](https://stacks.math.columbia.edu/tag/08EH), `perfect.tex:3354–3365,3398–3402,3427–3436`.

After correcting objection 1, the telescope argument works. For the forward shift \(S\) on \(\bigoplus_{\mathbb N}N\), \(1-fS\) induces an isomorphism on maps from every \(A[n]\). Its inverse on each finite tuple is a finite geometric sum because each coordinate is individually torsion. The regular module detects the cone. Applying compact \(\operatorname{Hom}(E,-)\) to the inverse image of the tuple \((\varphi,0,\ldots)\) gives coordinates \(f^i\varphi\) with finite support.

The scalar action is available in `M/Algebra/Homology/DerivedCategory/Linear.lean:24–43` and `T/Algebra/Homology/DerivedCategory/Linear.lean:34–42`.

For the roof, transpose \(a\) to \(E\to Rj_*E'_U\), then compose with the map to the cone \(N\) of the unit for \(E'\). Successively factor this map through cones of powers of the \(f_i\) acting on the **current** perfect source. Each cone preserves vanishing on the preceding opens and gives vanishing on the new one. For the resulting \(E\to C\), set \(E_1=\operatorname{Cone}(E\to C)[-1]\). Exactness supplies \(c\), and restriction gives the desired equality.

The restrictions, taken up to isomorphism, form a triangulated class \(Q\) by the roof result. Restriction is exact, preserves coproducts, and is essentially surjective here by \(Rj_*\). Thus \(D_{\mathrm{QCoh}}(U)=\operatorname{Loc}(Q)\). Factor the identity of \(F\), then use `T/CategoryTheory/Triangulated/Dense.lean:57–74`. Its hypotheses are extension closure, shift by \(1\), and closure under isomorphisms, all satisfied. This gives precisely \(F\oplus F[1]\).

The empty open also works, with \(C=E\) and \(E_1=0\). The stated checks are true. For the DVR check, apply \(H^0\) to a putative lift. Its source is quasi-coherent on the affine scheme, hence globally generated, while \(j_!\mathcal O_U\) has no global sections. Its restriction cannot be the required isomorphism.

The stronger tensor form of 08EH and [08EG](https://stacks.math.columbia.edu/tag/08EG) are explicitly outside this route. Global affine strictification [08EB](https://stacks.math.columbia.edu/tag/08EB), `perfect.tex:2419–2429`, is unnecessary.

### `perfect-generator` — agree on the theorem, objection 4 on coverage

`W:79`, `P:6`; SchemeAndStackFoundations `README.md:5584–5586`; [Stacks Lemma 36.15.1](https://stacks.math.columbia.edu/tag/09IQ) and [Theorem 36.15.3](https://stacks.math.columbia.edu/tag/09IS), `perfect.tex:3841–3850,3894–3951`.

For extension across one affine open, glue \(F\oplus F[1]\) to the affine extension on the overlap. Local perfection gives a perfect object on the union. Iterate, composing the retractions at each step. There is no assertion that one doubling alone suffices on the entire scheme. The required gluing is the object part of [Stacks Lemma 20.45.1](https://stacks.math.columbia.edu/tag/08DG), `cohomology.tex:11071–11081`.

For the induction giving the generator, \(K'=Rb_*K\) restricts to \(K\) on \(V\) and zero on \(U\) by the counit and open base change. Consequently it is perfect. For the cone \(C\) of the unit of \(E\), the relevant exact sequence has outer terms
\[
 \operatorname{Hom}(K'[n],Ra_*E_U)=0,\qquad
 \operatorname{Hom}(K'[n],E[1])
 =\operatorname{Hom}(K'[n-1],E)=0.
\]
Hence \(C\) is orthogonal to every shift of \(K'\). The unit \(C\to Rb_*C_V\) is invertible on both opens, and adjunction gives the desired orthogonality on \(V\). The supported Koszul calculation then makes \(C_V=0\). Finally \(E\simeq Ra_*E_U\), and the summand \(P_0\) of \(Q|_U\) detects \(E_U=0\).

This proof avoids the omitted compatibility detail in the Stacks proof. The affine and empty-scheme checks hold.

The additional projective-line check at `P:6` is correct by [Stacks Lemma 36.16.3](https://stacks.math.columbia.edu/tag/0BQQ), `perfect.tex:4155–4163`, and [Lemma 30.8.1](https://stacks.math.columbia.edu/tag/01XT). It has no explicit worker assignment in `W:79`. Assign it there if the plan requires a compiled example.

## Universes and dependencies

The proposed small Hom model is correct. For \(X:\mathrm{Scheme}.{u}\):

- `M/AlgebraicGeometry/Modules/Sheaf.lean:54` gives the Grothendieck abelian instance in universe \(u\).
- `T/Algebra/Homology/DerivedCategory/Grothendieck.lean:44–58` provides `HasDerivedCategory.{u}`.
- `M/Algebra/Homology/DerivedCategory/Basic.lean:74–89` gives the larger standard model.
- `T/AlgebraicGeometry/Modules/Derived/DQCoh/Affine.lean:57–59` allows the two derived localization universes independently.

Use the small Hom model throughout the proof. The argument in `P:6` for the equivalence of compactness predicates in the standard model is valid for existing coproducts. The nonzero summands inject into the endomorphism set of their coproduct by their distinct projection idempotents. This does not supply all larger indexed coproducts needed by cellular approximation.

The declared graph is acyclic. Its eleven unfinished vertices have the following layers.

| Stage | Items |
|---|---|
| 1 | `strictly-perfect-complex`, `koszul-supported-generator`, `iscompactforcoproducts`, `totaldirectimage-mem-dqcoh`, `extension-by-zero-triangle` |
| 2 | `isperfectcomplex`, `compact-factorization`, `incellclosure` |
| 3 | `perfect-compact` |
| 4 | `affine-perfect-extension` |
| 5 | `perfect-generator` |

There are no dangling item names. The only further prerequisites reached from these items are the completed `dqcoh-affineequiv`, `derived-gluing-two-opens` and `module-derived-compact-generator`.

For a complete record of direct dependencies, `W:76` uses `W:66` under its present gluing proof, `W:230` uses `W:64`, and `W:231,236` use the regular-module results of `W:67`. These are already on main and cause no scheduling delay. The example dependency in objection 5 is the one that affects unfinished work.

I found no cycle through the general supported-generator results of SchemeKTheoryOperations §3.2. The affine Koszul calculation and the general factorization helper can be proved independently of those results. The latter fits as a helper for the factorization cited at `README.md:818`. The two StableHomotopyKTheory items fit §5.17. The scheme items fit §2.18.

## Shorter route from Tau Ceti main

I recommend keeping the extension-by-zero proof of compactness, the cone proof of direct-image preservation above, the general compact factorization lemma, and the cone proof of the final induction.

The largest optional piece is general cellular approximation. **There is a direct proof of \(D(A)=\operatorname{Loc}(A)\) using the pinned resolution construction.**

1. Take the free-module epimorphisms \(A^{(M)}\to M\) in `T/Algebra/Homology/Monoidal/KFlat/Resolution.lean:157–198`. The initial stage is a graded free complex. Each successor is a mapping cone of a map from a graded free complex.
2. A graded free complex is a coproduct of shifts of \(A\), with the summands in degree \(q\) coming from \(A[-q]\). Every stage therefore belongs to \(\operatorname{Loc}(A)\).
3. The sequential colimit is quasi-isomorphic to the given complex by `kFlatResolution.quasiIso_π`, lines 267–286. This part of the construction only needs exact sequential colimits and the epimorphisms.
4. Realize that colimit by the telescope short exact sequence of complexes
   \[
   0\longrightarrow\bigoplus_iP_i
   \xrightarrow{1-S}\bigoplus_iP_i
   \longrightarrow\operatorname{colim}_iP_i\longrightarrow0.
   \]
   Degreewise exactness is `T/Algebra/Category/ModuleCat/Colimits.lean:241–252,330–332`. The localization preserves these coproducts by `T/Algebra/Homology/DerivedCategory/Coproduct.lean:54–72`.

The graded-coproduct and degreewise telescope comparisons still need Lean proofs. This route removes the need to develop homotopy colimits and cellular approximation for arbitrary pretriangulated categories before proving this scheme theorem. It works over arbitrary rings. It also lets compact factorization give a retract of a module-perfect object for every compact object of \(D(A)\), providing another proof of the elementwise torsion assertion by finite induction.

If the retained work of [#43034](https://github.com/TauCetiProject/TauCeti/pull/43034) makes the generic theorem cheaper to finish, there is a second simplification. Apply cellular approximation directly to all shifts of the supported Koszul complex and a supported target \(N\). The approximation and its cone are supported, because restriction preserves coproducts and triangles. The cone is orthogonal to the shifted Koszul family, hence zero by `W:231`. Thus \(N\) lies in the localizing closure of supported perfect objects. Compact factorization supplies the supported \(C\) for the roof immediately. This would add `koszul-supported-generator` to the needs of `affine-perfect-extension` without increasing the five stages.

Both alternatives avoid pseudo-coherence, Tor amplitude, the perfect dual and the coproduct theorem for total direct images. The pinned resolution route has the smaller mathematical scope. I cannot establish an absolute minimum in Lean development time from uncompiled plans.

## Other edits and project rules

- **Agree** on the statement, provider and unchanged `deps` of `P:7`. The theorem retains arbitrary qcqs schemes, both required conclusions and the intended shifts. No assumption on a field, separatedness or Noetherianity has been introduced.
- **Agree** on the added tag locators in `docs/papers.md:45` and `docs/references.bib:243`. The removed bibliography reminder about 08EK is no longer needed by this node.
- **Agree** on the removal of the repeated perfect-complex definition and the cross-reference in `STATUS.md:101,173`, subject to the inventory corrections above.
- **Agree** on the closure records for [#43034](https://github.com/TauCetiProject/TauCeti/pull/43034), [#43462](https://github.com/TauCetiProject/TauCeti/pull/43462), [#43025](https://github.com/TauCetiProject/TauCeti/pull/43025) and [#42918](https://github.com/TauCetiProject/TauCeti/pull/42918) in `docs/blueprint-providers.md:330,412,422`. The partial use of [#55776](https://github.com/TauCetiProject/TauCeti/pull/55776) for open base change is correct.
- I found no proposed duplicate of a pinned Mathlib or Tau Ceti construction. The existing Koszul complex, localizing closure, affine equivalence, triangulated object properties and factorization predicate should be reused. The scan has no new declaration completing the missing scheme or compactness theorems.
- No Lean declaration, statement placeholder, counterexample or `prop-fields` entry changes in this commit. Signature checks and a blind reading of new Lean declarations therefore do not apply. I found no dependence on junk values and no degenerate case that makes the proposed general theorem vacuous.

## Open objections at the end of this check

1. Correct the exponent quantifiers in `W:233` and `P:6`.
2. Supply the induction hypothesis in the factorization remark at `W:232`.
3. Remove the unrestricted sections proof of exactness at `W:77`.
4. Restore the full equivalence of Stacks Lemma 36.15.2 in `W:79`.
5. Resolve the backwards dependency of the compact-factorization example and weaken the unnecessary hypotheses of its relative closure lemma.
6. Correct the derived tensor inventory and active worker metadata.
7. Correct the statement dependency count, the claim about extension by zero, and the account of the Stacks proof in `STATUS.md`.