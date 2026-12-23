No agreement

I agree with the new proof of non-1-affineness and with the counterexample to Step 2 of the erratum. I also find that the coproduct assertion of [OneAffineness] §9.4.3 is true. My objections to `0f3eb8e` against `18b8784` concern the public account of the errors, the formulation of two mathematical steps, and the plan's generality and providers.

## Open objections

### 1. Mismatch — the public rejection of the erratum's §1.2 has no corresponding counterexample node

`GLCinLean.lean:132–163`, `docs/papers.md:50`, `plans/GLCinLean/Counterexamples/OneAffinenessErratum.toml:3–8`.

[OneAffineness](https://arxiv.org/abs/1306.4304v4), §9.4.3, `oneaffine.tex:4509–4511`, makes the coproduct assertion. The [erratum](https://arxiv.org/abs/1512.03809v1), §1.2, `Ainfty.tex:468–473`, explicitly says that the relevant claim is false. It gives neither a restatement nor a counterexample. The identification of the assertion is well supported by the section number and the quoted words.

The branch supplies a convincing mathematical argument against that assessment. It thereby records a second false claim of the erratum, although the only planned counterexample to that paper concerns §1.7. This leaves the public account incomplete under `prompts/guide-lean.md:32–39` and the undertaking in `GLCinLean.lean:97–101`.

**Settlement.** Keep the missing-proof entry for the original paper. Give the erratum's assessment its own entry and plan the coproduct result in `GLCinLean.Counterexamples.OneAffinenessErratum`, with the monad and module-category dependencies it requires. State the mathematical result for the original field hypotheses, with the concrete closed example over ℂ. Avoid attributing an additional explanation to the authors.

Suggested wording:

> [OneAffinenessErratum] §1.2 says that the unexplained assertion in [OneAffineness] §9.4.3 is false. We understand this to mean the assertion about the underlying complex of the coproduct of the trivial H-modules k[−2i]. For the monad of §9.4.1 this assertion holds.

In the proof at `GLCinLean.lean:147–149`, also replace “which underlies Hom(F_J, M)” by “whose underlying complex is Hom(F_J, M)”, and make the corresponding change for the fibre. These are complexes, with additional module structure on the objects being described.

### 2. Mismatch — the assertions about what §1.8 proves are too categorical

`GLCinLean.lean:168–169`, `OneAffine.toml:27`, `docs/papers.md:50`, `docs/references.bib:289`.

`Ainfty.tex:640–708` gives an argument for [OneAffineness] Theorem 2.4.5 using Theorem 1. Its printed proof of Theorem 2, on which Theorem 1 depends, contains the false step discussed below.

There is also an identification in §1.8 that cannot be literal. At `Ainfty.tex:691–694` the free module over \(\operatorname{Sym}(k^n[-2])\) is described as the trivial representation in \(\operatorname{QCoh}(B\mathbb A^n)\). The algebra describing that category in the preceding display, lines 672–675, is \(\operatorname{Sym}(k^n[-1])\). Already for \(n=1\) the two free modules have different graded endomorphism algebras. The identification with the trivial representation belongs after the comparison.

**Settlement.** Use wording that describes the argument and identifies its input:

> [OneAffinenessErratum] §1.8 gives a deduction of [OneAffineness] Theorem 2.4.5 from its Theorem 1 by passage to 𝔾ₘ-equivariant categories and a change of grading. The proof of its Theorem 2 needs the repair below.

The bibliography can simply say that the note *proposes another proof*. The new plan need not depend on the disputed identification.

### 3. Mismatch — the repair needs to specify the linearity and domain of the homotopies

`FinsetModule.toml:10–15`, `OneAffinenessErratum.toml:6`, `GLCinLean.lean:186–190`.

The formula in the plan proves exactness. Its \(h_i\) are **\(k\)-linear null-homotopies of inclusions** \(K^{(i)}\to K\). They do not constitute the single contracting homotopy mentioned in the counterexample node.

In particular, the distinction matters over \(A\). The element \(w_\varnothing\) is killed by every variable. An \(A\)-linear homotopy would have to take it into the common annihilator of the variables in \(K_1\), which consists of sums of \(e_j\otimes w_\varnothing\). The differential kills that entire subspace. Thus even these inclusions cannot be contracted \(A\)-linearly.

**Settlement.** In both the repair and the counterexample description write:

> For each \(i\), the inclusion of the subcomplex spanned by \(e_T\otimes w_S\) with \(i\notin S\cup T\) is null-homotopic over \(k\). Every cycle lies in one of these subcomplexes. Hence the Koszul complex is exact in every degree.

Say explicitly that the planned theorem proves this exactness. The identification with Tor follows using the free Koszul resolution and symmetry of Tor. The current exactness node expressly leaves that identification outside its Lean conclusion.

Also replace “although no single map is” at `GLCinLean.lean:178–179` with “although every transition is nonzero on Tor₁”. The transitions on Tor₀ are zero.

### 4. Mismatch — the provider of the relative bar construction is incomplete

`OneAffine.toml:24–29`, especially line 27.

The reduction of [OneAffineness] §§9.3.1–9.3.2, `oneaffine.tex:4391–4426`, takes place in presentable **\(k\)-linear** DG categories. The assertion \( \mathrm{Vect}\otimes\mathrm{Vect}\simeq\mathrm{Vect}\) uses this base.

The cited Tau Ceti roadmap `EnhancedDerivedSheaves/README.md:1646–1650,1668–1670,1696–1706` supplies `PrL`, `PrR`, their adjoint comparison, limits, and the tensor product of presentable categories. Its displayed module base-change result concerns \(M\otimes_C\operatorname{RMod}_A(C)\). It does not state the general bar formula quoted in this node.

The relevant additional target is E5:abstract.2, lines 1457 and 1471–1473, which computes extension of scalars by the bar construction. `plans/Roadmap/EnhancedDerivedSheaves/Dualizable.toml:6` already uses both parts of the roadmap for tensor products over a base.

**Settlement.** Write:

> Work in presentable stable Vectₖ-module categories. Compute extension along QCoh(X) → Vectₖ by the two-sided bar construction of E5:abstract.2, using `moduleObjects` and `extensionScalars`, with the tensor product and adjoint-limit comparison of E5:presentability.2. The underlying presentable category of this realization is computed by passing to the limit of right adjoints. Evaluation at [0] detects equivalences, since every [n] receives a map from [0].

This is sufficient for the particular \(S\) and \(T\). The proof of conservativity itself is sound.

### 5. Mismatch — generality and naturality of the DG-module comparison

`CommutativeDGAlgebra.toml:10–15`, used by `OneAffine.toml:34`.

The proposed comparison is true. Its module argument in [Higher Algebra](https://www.math.ias.edu/~lurie/papers/HA.pdf), Proposition 4.3.3.15 and Theorem 4.3.3.17, PDF pp. 554–555, uses cofibrancy of the algebras as underlying complexes. This holds over every field. Corollary 4.5.1.6, p. 594, likewise needs no characteristic assumption. Characteristic zero enters the separate comparison of *all* commutative DG algebras with commutative algebra objects.

There is also a difference between identifying the individual scalar extensions and identifying the maps in the tower of underlying complexes. The latter are needed to calculate global sections. The proof paragraph suggests the necessary compatibility, but the conclusions should include it.

**Settlement.** State the module comparison over a field for the symmetric monoidal image of a given strict commutative DG algebra. Identify this image with the preceding localization comparison in characteristic zero. Add:

> The comparison commutes with restriction of scalars over D(k). Under the corresponding comparison of left adjoints, the unit on a semi-free module N is represented by \(n\mapsto1\otimes n\).

This both meets the natural-generality requirement and supplies the actual quotient maps used in the example.

### 6. Mismatch — the dual-complex identification needs its sign convention

`OneAffine.toml:34`, part (4).

With the usual internal Hom differential, a degree-\(q\) functional on the regraded \(K_n\) has differential \((-1)^{q+1}\phi d_K\). Under unsigned evaluation on exterior monomials, the displayed differential of \(F_n\) gives \(\phi d_K\). The discrepancy occurs already for \(n=1\) in degree zero. The qualification about signs at the end of the node currently concerns the other grading.

**Settlement.** Specify the cochain dual convention or say:

> The identification with the internal Hom complex multiplies unsigned evaluation in degree \(q\) by \((-1)^{q(q+1)/2}\). These identifications commute with restriction in \(n\).

The exactness argument is otherwise correct.

## Verdicts on the remaining items

| Item | Verdict and evidence |
|---|---|
| `CommutativeDGAlgebra.toml:3–8` | **Agree.** The changed uses of the existing comparison are appropriate. [Crystals] §§0.1.3, 0.6.4, `Crystalstext.tex:330–331,811–812`, and [LurieHA] `HA-excerpt.tex:42,45,50–64` support the comparison. |
| `CommutativeDGAlgebra.toml:10–15` | **Agree on mathematical truth and local provider**, subject to objection 5. The pinned ordinary DG-module derived category does not supply this enhanced comparison. The roadmap targets for strict modules in other model categories do not give it either. |
| `FinsetModule.toml:3–8` | **Same object, different presentation.** The indexing starts at zero instead of one. `Ainfty.tex:574–587` gives exactly this action. The basis vector \(w_\varnothing\) proves nonvanishing. The square-zero and divisibility assertions are correct. There is no junk value or degenerate input. |
| `FinsetModule.toml:10–15` | **Agree on exactness and dependencies**, subject to objection 3. The finite Koszul result is `TauCeti.koszulComplex.exactAt_X` in `MvPolynomial.lean:45–49`. List the two homotopy identities in `TauCeti.RingTheory.KoszulComplex.Basic:284–295` under upstream declarations used, including the degree-zero identity. |
| `OneAffinenessErratum.toml:3–8` | **Agree with the counterexample**, subject to the repair wording in objection 3. Its source, field, positive index, ideals, transition, and nonzero Tor map all match `Ainfty.tex:456–457,600–617,619–636`. The proposed closed theorem over ℂ refutes the printed derived assertion. |
| `OneAffine.toml:24–29` | **Agree on conclusion and proof route**, subject to objections 2 and 4. The coinduction and global-section assertions are [OneAffineness] §3.1.3 and Lemmas 3.1.4, 3.1.7, `oneaffine.tex:1488–1520,1544–1548`. The promised nontrivial negative example remains intact. |
| `OneAffine.toml:31–36` | **Agree on the stronger witness and dependencies**, subject to objections 5 and 6. [OneAffineness] §9.4.1, `oneaffine.tex:4467–4484`, supplies the finite-stage description. The construction is a regrading and application of the erratum's module. |
| `GLCinLean.lean:132–169` | **Agree on the original missing proof and on the mathematical conclusion**, subject to objections 1 and 2. The finite Koszul filtration and the bar argument are valid. The maps to \(\delta_*M\) can be obtained by adjunction from evaluation on the constant term at stage zero. |
| `GLCinLean.lean:170–190` | **Agree on the false claim and concrete counterexample**, subject to objection 3. The source explicitly specifies derived tensor products in `Ainfty.tex:622–624`. |
| `GLCinLean.lean:191–211` | **Agree.** The omitted compact-unit hypothesis is essential. Compare `oneaffine.tex:618–620,6704–6714,6742–6744` with [GRStudyI, Chapter 1, Definition 9.1.2 and Lemma 9.1.5](https://people.mpim-bonn.mpg.de/gaitsgde/Book/Vol1.pdf#page=116), printed pp. 79–80, and [RaskinCPSI] §6.15, `cpsi.tex:1850`. The added argument for compactness of tensor products is correct. |
| `GLCinLean.lean:368–375,400–401`, `docs/papers.md:50–51,67`, `docs/references.bib:282–302,449–454` | **Agree on identifiers, numbering, versions, hashes and cited locations**, subject to objections 1 and 2 about the description of the erratum. The new Higher Algebra references point to the appropriate results, including the proof of Lemma 4.7.3.13, pp. 688–689. |

The counterexample's choice of Tor convention deserves explicit confirmation. Mathlib's `CategoryTheory/Monoidal/Tor.lean:40–45` derives the second argument. The pinned Tau Ceti kernel formula in `CategoryTheory/Monoidal/Tor/Basic.lean:86–99,131–138` requires both terms of the presentation to be projective. The proposed generalization with only the middle term projective is justified by splicing a projective resolution of the kernel, using the naturality result at lines 202–214. I found no duplicate of the required generalization.

## Independent answers from the papers

### (a) The coproduct assertion is true

Use the monad of `oneaffine.tex:4474–4481` and the module convention of lines 639–652. Write \(E_n=\Lambda(V_n^*[1])\). Then

\[
H(X)=\lim_n(E_n\otimes X)
     =\prod_{S\subset_{\mathrm{fin}}\mathbb N}X[|S|],
\]

with exterior multiplication. Let \(M_i=k[-2i]\), \(M=\bigoplus_i M_i\), all with trivial action.

Here is my independent bar calculation. Write \(F\) for the free module functor and \(\bar H\) for the augmentation ideal. Compare the coproduct of the free bar resolutions of the \(M_i\) with the free bar resolution of \(M\), in \(H\)-modules. In simplicial degree \(p\), the normalized cofiber is free on

\[
Q_p=\bar H^p(M)\big/\bigoplus_i\bar H^p(M_i),
\]

where powers denote iteration.

Consider first the differential given by the inner multiplications. In fixed internal degree \(b\), its complex is the product modulo the sum of the reduced exterior bar complexes of weights \(2i-b\). Each weight decomposes into products over finite multidegrees. Each such strand is computed in finitely many variables. Its homology is concentrated in bar degree equal to its weight, by tensoring the one-variable exterior resolutions. Products and sums of vector spaces are exact. For fixed \(p,b\) at most one \(i\) contributes homology, so the quotient complex is acyclic.

Split this complex over \(k\) and lift a contraction by \(F\). Restoring the outer multiplication changes \(ds+sd\) from the identity by an operator strictly increasing the outer exterior length. Its geometric-series inverse exists in the complete product defining \(H\). Conservativity of forgetting the module structure therefore gives a contraction of the normalized cofiber in the homotopy category.

The skeletal filtration of its realization now has zero transition maps, since the normalized complex is split exact. Its realization is zero. The free bar resolutions realize to their modules by [LurieHA] Lemma 4.7.3.13, proof, pp. 688–689. Consequently

\[
\coprod_i^{H\text{-Mod}} k[-2i]\simeq
\operatorname{triv}\!\left(\bigoplus_i k[-2i]\right).
\]

This argument never requires the forgetful functor to preserve arbitrary coproducts.

The branch's finite Koszul argument gives another proof. Its further assertion about equal-degree copies is also correct. For a vector space \(W\) in degree zero, its free filtration gives
\[
[\operatorname{triv}W,\operatorname{triv}k[2]]_H
 \simeq \operatorname{Hom}_k(\operatorname{Hom}_k(V,W),k).
\]
The inclusion \(\bigoplus_i V^*\to\operatorname{Hom}(V,\bigoplus_i k)\) is proper. Dualizing exhibits the asserted failure of injectivity.

The erratum's §1.2 says the relevant assertion is false and invalidates the argument. It supplies no mathematical justification for that assessment. My conclusion concerns the assertion as printed in arXiv v4. I make no claim about the authors' unpublished reasoning.

### (b) Step 1 is true, Step 2 is false, and both theorems hold

**Step 1.** The squarefree monomial \(t_T\) in \(A/I_n\) maps to \(v_{\{1,\ldots,n\}\setminus T}\). This identifies its basis with the indicated subspace of \(V\), intertwines the actions, and is compatible with multiplication by \(t_{n+1}\). These subspaces exhaust \(V\).

**Step 2.** For \(I\subseteq\mathfrak m\), the exact sequence of \(\mathfrak m\subseteq A\) gives naturally

\[
\operatorname{Tor}_1^A(A/I,k)
=\ker(\mathfrak m/I\mathfrak m\longrightarrow A/I)
=I/I\mathfrak m.
\]

The transition takes \([t_{n+1}]\) to \([t_{n+1}^2]\). The latter survives, as is seen by setting every other variable to zero. The image of \(\mathfrak m I_{n+1}\) is then \((t_{n+1}^3)\). Thus the claimed null-homotopy is impossible. The implication obtained by passing to the colimit would be valid if its premise held.

**Theorem 2.** There is a direct repair of the transition argument. Resolve \(A/I_n\) by the Koszul complex on its displayed generators. The infinite complex is a filtered union of finite regular-sequence complexes. A lift of the transition multiplies a wedge basis vector by \(t_{n+1}\) when its index set omits \(n+1\), and acts by the identity when it contains \(n+1\). The differential verifies this formula because the changed generator goes from \(t_{n+1}\) to its square.

After tensoring with \(k\), the transition retains exactly the wedge monomials containing the changed index. Hence any \(j+1\) successive transitions vanish on \(\operatorname{Tor}_j\). Taking the filtered colimit proves all the required vanishings. The module is nonzero and each variable acts square-zero by §1.6.

**Theorem 1.** On the nonzero algebraic dual \(V^\vee\) the transposed operators commute and are square-zero. In characteristic zero they exponentiate to compatible representations of the finite-dimensional additive groups. At each finite stage, derived invariants are the Chevalley–Eilenberg cochains, as follows from the equivariant polynomial de Rham resolution by coinduced representations. Restriction is dual to inclusion of the finite Koszul complexes with coefficients in \(V\). Taking the limit gives the dual of the exact infinite Koszul complex. Thus every derived invariant vanishes, as claimed in `Ainfty.tex:499–515,543–565`.

### (c) Direct proof of non-1-affineness

Let \(X=\mathbb A^\infty\), \(Y=\mathrm{pt}\times_X\mathrm{pt}\). The filtered colimit defining \(X\) is convergent, since truncation of its values commutes with the filtered colimit and finite powers. The derived fibres have coordinate algebras

\[
\Lambda_n=\Lambda(\xi_0,\ldots,\xi_{n-1}),\qquad |\xi_i|=-1.
\]

Give \(w_S\) degree \(-2|S|\), let \(M\) be the full graded dual, and write \(u_i=t_i^\vee\). Define

\[
F_n=M\otimes\Lambda_n,\qquad
d(f\otimes\lambda)=\sum_{i<n}u_i f\otimes\xi_i\lambda .
\]

The commuting operators and exterior signs give \(d^2=0\). Filtering \(M\) by annihilation by products of the first \(n\) operators gives a finite semi-free filtration. Derived restriction therefore kills \(\xi_n\) and gives \(F_n\) from \(F_{n+1}\).

This defines \(F\in\operatorname{QCoh}(Y)\), nonzero since \(F_0=M\). All transition maps are surjective. Its derived global sections are the ordinary inverse limit, the dual of the Koszul complex with \(e_T\otimes w_S\) regraded by \(|T|-2|S|\), with the sign adjustment above.

For a cycle choose an index \(i\) absent from both sets in every term. On that subcomplex use
\[
h_i(e_T\otimes w_S)=(e_i\wedge e_T)\otimes w_{S\cup\{i\}}.
\]
The contraction identity gives \(dh_i+h_id=\mathrm{incl}\). Hence the complex and its dual are exact. This proves \(\Gamma(Y,F)=0\).

Finally, the counit on the coinduction from the origin gives
\[
\Phi:\mathrm{Vect}\otimes_{\operatorname{QCoh}(X)}\mathrm{Vect}
\longrightarrow\operatorname{QCoh}(Y).
\]
The right adjoint \(T\) of the canonical functor \(S\) into the relative tensor product is conservative by the bar-limit argument in objection 4. Since \(\Phi S=p^*\), an equivalence \(\Phi\) would make \(p_*=\Gamma(Y,-)\) conservative. The object \(F\) contradicts this. The enhanced global-section functor on sheaves of categories is consequently not fully faithful. This proves the intended negative example over ℂ.

## Checks and limits

- I checked the seven changed plan nodes, their tracker dependencies, and the relevant pinned Mathlib and Tau Ceti declarations. The signature searches found no upstream replacement for the proposed results.
- I used the existing Tau Ceti scan matching local `origin/main` at `ab545a05a8f149e6a5c012f878b38163c490dc31`. I did not fetch or regenerate the index. The pins checked were Tau Ceti `a89e8dee` and Mathlib `3b556f81`.
- Direct read-only Lean checking of `GLCinLean.lean` passed using the existing imports. Tracker lint reported 61 warnings confined to the unchanged statement plans. `git diff --check` passed.
- I found no later arXiv correction of the disputed passages. For the unconverted book passages I checked the authors' PDF pages directly.
- No Lean declaration, proposition field, statement, or placeholder changed. Blind reading of new Lean declarations therefore does not apply. The proposed theorems and counterexample remain unformalized. I did not verify their future Lean proofs, run a build or the full done check, change files, or post anything.