# Independent check of `bf31527` — round 3

**Agreement is withheld. A, B and C are answered. Two wording objections remain.** Neither requires a change to the mathematical route, its dependencies or its provider.

I compared `bf31527` with `8652924`, the rebased counterpart of `3be746d`. The rebase introduced no change to the worker items or the perfect-generator node. I checked the changes against Mathlib `a7bad5ae`, Tau Ceti `b38e00ea`, the cached scan of Tau Ceti `main` at `829837ebf70ada18b76fec8a64ac539b3bf9efde`, and the roadmaps at `8a3bb96e`. The subsequent five roadmap commits touch none of the three relevant areas.

No file was changed. Below, `W` denotes `docs/worker-targets/targets.md`, `P` denotes `plans/Roadmap/SchemeAndStackFoundations/PerfectGenerator.toml`, and `T` and `M` denote the pinned `TauCeti/` and `Mathlib/` source directories.

## Open objections

### D. Mismatch — extension of a perfect object itself

**Evidence.** `STATUS.md:146`, `W:234`, `P:6`, [Stacks Lemma 36.13.8](https://stacks.math.columbia.edu/tag/08EI), `perfect.tex:3398–3403`, and [SchemeKTheoryOperations §3.2](https://github.com/TauCetiProject/TauCetiRoadmap/blob/8a3bb96e/TauCetiRoadmap/SchemeKTheoryOperations/README.md#L798-L806).

The shortened decision says that perfect objects extend from a quasi-compact open of an affine scheme. This is false as written. The object whose extension is guaranteed is \(F\oplus F[1]\).

For a counterexample, take
\[
 X=\operatorname{Spec}(k[x,y]/(xy)),\qquad
 U=D(x)\cup D(y).
\]
The scheme \(X\) is connected and \(U\) is a disjoint union of two nonempty affine opens. Let \(F\) be the structure sheaf in degree zero on \(D(x)\) and zero on \(D(y)\). This is a perfect object of \(U\).

The Euler characteristic of the derived fibres of a perfect object is locally constant by [Stacks Lemma 36.31.2](https://stacks.math.columbia.edu/tag/0BDJ), `perfect.tex:7796–7815`. An extension of \(F\) to \(X\) would have Euler characteristic both 1 and 0 on a connected scheme.

**Effect on the plan.** Wording only. `W:234` and `P:6` already state the correct result.

**Replacement words.**

> For a perfect object F on a quasi-compact open of an affine scheme Spec A, the lifting of morphisms as roofs, the equality D(A) = Loc(A) and compact factorization give an extension of F ⊕ F[1] to a perfect object on Spec A.

### E. Mismatch — attribution of the localizing-closure argument

**Evidence.** `W:78`, final `source:` clause, `W:234`, and [Stacks Lemma 36.13.8](https://stacks.math.columbia.edu/tag/08EI), `perfect.tex:3405–3424`.

The revised source clause attributes use of the localizing generation of \(D(A)\) by \(A\) to the proof of Stacks Lemma 36.13.8.

The published proof uses Lemma 36.13.6 to obtain an extension after adding a shifted finite locally free sheaf. It then uses Lemma 36.13.7 to lift a projection and takes its cone. It does not invoke localizing generation.

The alternative proof assigned to `affine-perfect-extension` does use localizing generation. If the clause means that proof, it should identify it explicitly.

**Effect on the plan.** Wording only. The alternative proof is valid.

**Replacement words.**

> source: §2.18 Derived categories of quasi-coherent complexes, the target `perfect_generator`. The item `affine-perfect-extension` uses the localizing generation of D(A) by A in its proof of Stacks Lemma 36.13.8 (tag 08EI).

## Answers to the objections of round 2

| Objection | Verdict | Evidence |
|---|---|---|
| A. Reuse of the coproduct decomposition | **Agree, closed** | `W:78`, `P:6`. Both now name `HomologicalComplex.isColimitCofanSingleOfDEqZero` and its module. `T/Algebra/Homology/Single/Coproduct.lean:28–36` has precisely the required conclusion. |
| B. Use of the total direct image | **Agree, closed** | `P:6`. The revised paragraph correctly limits its use in the compactness proof to the ambient adjunction. `M/AlgebraicGeometry/Modules/Sheaf.lean:416–430` and `T/Algebra/Homology/DerivedCategory/RightDerivedFunctor/Adjunction.lean:35–47` give the required direction. |
| C. Vanishing of Hom groups | **Agree, closed** | `W:80`, `P:6`. All changed occurrences now require vanishing of every morphism, including the empty-tuple check. This agrees with [Stacks Lemma 36.15.2](https://stacks.math.columbia.edu/tag/09IR) and [Theorem 36.15.3](https://stacks.math.columbia.edu/tag/09IS), `perfect.tex:3858–3865,3894–3903,3935–3936`. |

The change from “there is none” to “there is no such power” in `P:6` also correctly expresses the failure of a uniform exponent.

## Remaining changed sentences

### `totaldirectimage-mem-dqcoh` — agree

`W:76`, [Stacks Lemma 36.4.1(1)](https://stacks.math.columbia.edu/tag/08D5), `perfect.tex:444–449`.

The affine case now covers arbitrary affine schemes. The distinction about affine opens is a difference of presentation in Lean. An affine open presented as `U.toScheme` need not be definitionally `Spec A`. It has the required canonical isomorphism by `M/AlgebraicGeometry/AffineScheme.lean:55–66,383–390`.

For \(A=\Gamma(X,\top)\), restrict the given object along `X.isoSpec.inv`, apply essential surjectivity of `DQCoh.affineEquiv A`, and restrict the resulting tilde complex along `X.isoSpec.hom`.

The required declarations are:

- `T/AlgebraicGeometry/Modules/Derived/DQCoh/Affine.lean:211–232`, for the equivalence and its functor after inclusion.
- `Derived/Restrict.lean:59–69,269–277` and `Derived/DQCoh/Basic.lean:104–113`, for the equivalence along an isomorphism and preservation of quasi-coherent cohomology in both directions.
- `M/AlgebraicGeometry/Modules/Tilde.lean:561–563`, for preservation of quasi-coherence of the individual terms.

Thus this step does not need the named equivalence of `perfect-compact`.

The newly cited `T/AlgebraicGeometry/Cohomology/SectionsHomology.lean:109–114` requires an affine scheme and quasi-coherence of the first two terms of the short complex. Both hold for every short complex of the restricted representative \(P\). Its conclusion supplies the additional hypothesis of `Derived/Affine/Sections.lean:318–322`. No boundedness assumption is introduced.

### `extension-by-zero-triangle` — agree

`W:77`. The revised assertion that exactness on sections can fail has the correct quantifier. [Stacks Lemma 20.33.1](https://stacks.math.columbia.edu/tag/08BU), `cohomology.tex:8084–8094,8108–8115`, checks exactness on stalks. The projective-line example witnesses failure on one open, namely the whole scheme.

### `module-derived-localizing-generator` — agree on the mathematics and allocation

`W:78`, `P:6`. Objection E concerns the source clause alone.

The new quantifier over every `HasDerivedCategory.{u} (ModuleCat.{u} R)` is valid. `M/Algebra/Homology/DerivedCategory/Basic.lean:71–89` fixes the morphism universe through that parameter. The coproduct results in `T/Algebra/Homology/DerivedCategory/Coproduct.lean:47–67` work for arbitrary chosen localization universes. `T/CategoryTheory/Triangulated/LocalizingClosure.lean:107–134,149–166` supplies exactly the closure properties required in universe \(u\).

The telescope of **complexes** is correctly identified as new work. For the sequence \(P_i\), its first map satisfies
\[
 (1-S)\iota_i=\iota_i-\iota_{i+1}p_i,
\]
where \(p_i:P_i\to P_{i+1}\) is the transition. The second map is induced by the colimit cocone.

Evaluation preserves both colimits by `M/Algebra/Homology/HomologicalComplexLimits.lean:158–173`. In degree \(n\), use the following declarations.

| Declaration | Pin location | Application |
|---|---|---|
| `ModuleCat.coprodIsoDirectSum` and `ι_coprodIsoDirectSum_hom` | `M/Algebra/Category/ModuleCat/Products.lean:100–105` | Identify the evaluated coproduct and its inclusions. |
| `ModuleCat.shortExact_telescopeShortComplex` | `T/Algebra/Category/ModuleCat/Colimits.lean:239–252,289–315,330–332` | Obtain short exactness for the sequence of modules in degree \(n\). |
| `HomologicalComplex.shortExact_of_degreewise_shortExact` | `M/Algebra/Homology/HomologicalComplexAbelian.lean:54–59` | Obtain short exactness of the complex sequence. |
| `DerivedCategory.triangleOfSES_distinguished` | `M/Algebra/Homology/DerivedCategory/ShortExact.lean:69–92` | Obtain the distinguished triangle. |

The module theorem uses ordinary \(\mathbb N\) as its diagram category. Reindex the coproduct along `Equiv.ulift` when passing between that theorem and the closure under `Type u`-indexed coproducts. The universe parameters of `coprodIsoDirectSum` allow this.

The signature search also returned `TauCeti.ModCat.shortExact_telescopeShortComplex`, `T/CategoryTheory/Preadditive/ModCat/Telescope.lean:49–56,179`. Its subject is the module category of a preadditive category. It does not already state the required theorem for cochain complexes. I found no duplicate of the proposed complex construction at either pin or in the scan of Tau Ceti `main`.

### `compact-factorization` — agree

`W:233`, `P:6`. The newly named predicate and module are correct. `T/CategoryTheory/ObjectProperty/FactorsThrough.lean:55–68` gives exactly
\[
 Q.\mathrm{FactorsThrough}(f)
 \iff \exists C,\ Q(C)\land \exists i,p,\ f=i\mathbin{\gg}p.
\]
It imposes no additional compactness or finiteness hypothesis.

### `affine-perfect-extension` — agree

`W:234`.

The comparison through `Scheme.ΓSpecIso` has the correct direction. For \(X=\operatorname{Spec}R\), `M/AlgebraicGeometry/Scheme.lean:597` gives \(\Gamma(X,\top)\cong R\), and `AffineScheme.lean:139–149` identifies `X.isoSpec.hom` with the spectrum map of its forward morphism. The functor comparison follows from `Modules/Sheaf.lean:443` and `T/AlgebraicGeometry/Modules/Tilde/Basic.lean:339–348`.

The dictionary is now explicitly allocated to this item. Its quantifiers are correct:
\[
 \widetilde M|_{D(f)}=0
 \iff
 \forall q\in\mathbb Z\ \forall x\in H^q(M)\
 \exists n\in\mathbb N,\quad f^nx=0.
\]

The transport of the basic open is `M/AlgebraicGeometry/GammaSpecAdjunction.lean:486–490`. Localization and its vanishing criterion are `M/AlgebraicGeometry/Modules/Tilde.lean:180–182` and `M/Algebra/Module/LocalizedModule/Basic.lean:1373–1377`. On the affine basic open, vanishing of global sections detects zero for a quasi-coherent sheaf by `T/AlgebraicGeometry/Modules/AffineGlobalSections.lean:491–496`.

The added exponent \(2n\) is sufficient. For \(C=\operatorname{Cone}(f^n:L\to L)\), the cohomology exact sequence gives
\[
 0\to H^q(L)/f^nH^q(L)\to H^q(C)
 \to H^{q+1}(L)[f^n]\to0.
\]
Both outer modules are annihilated by \(f^n\). Consequently \(f^{2n}\) annihilates the middle module. This includes \(n=0\). The dictionary therefore proves the required vanishing of the new cone on \(D(f)\).

### The node source and the remaining decision text — agree

`P:8`. The added tag `09IM` is [Stacks Lemma 36.13.11](https://stacks.math.columbia.edu/tag/09IM), `perfect.tex:3535–3571`. Its induction on added affine opens and gluing of an enlarged perfect object are the steps cited in `P:6`. The unrestricted summand statement is [Lemma 36.15.1](https://stacks.math.columbia.edu/tag/09IQ), `perfect.tex:3841–3851`.

`STATUS.md:146`. Apart from D, the shortened account agrees with the route and [SchemeAndStackFoundations §2.18](https://github.com/TauCetiProject/TauCetiRoadmap/blob/8a3bb96e/TauCetiRoadmap/SchemeAndStackFoundations/README.md#L5555-L5589). The Stacks proof of [Lemma 36.13.6](https://stacks.math.columbia.edu/tag/08EG), `perfect.tex:3316–3327`, uses pseudo-coherence and a finite Tor-amplitude interval. The excluded dual argument uses the restriction comparison of [Lemma 20.42.3](https://stacks.math.columbia.edu/tag/08DL). The statement, provider and `deps` agree with `d77291a`. [Tau Ceti #55782](https://github.com/TauCetiProject/TauCeti/pull/55782) remains open.

## Coverage and verification

All changed proof steps have an allocated worker item or an upstream input. I found no missing prerequisite, new cycle, duplicated construction or additional mathematical hypothesis.

The read-only checks confirmed all 1,063 declaration-module pairs and found zero module cycles among 215 module plans and 385 nodes. `git diff --check` passed. I also checked selected signatures with Lean through standard input. The tracker lint succeeded with `--no-check`, with a stale-cache warning concerning eleven new plan ids. I did not refresh the cache or build the proposed proofs.

No Lean declaration or statement placeholder changes in this round. The blind-reading requirement for new Lean declarations does not apply.

## Open objections at the end of round 3

1. **D — wording.** In `STATUS.md:146`, specify extension of \(F\oplus F[1]\).
2. **E — wording.** In `W:78`, attribute the localizing-closure argument to the proof assigned to `affine-perfect-extension`.