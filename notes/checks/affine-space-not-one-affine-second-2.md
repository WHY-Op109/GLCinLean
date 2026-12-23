No agreement

The six objections from round 1 are resolved in substance. The new coproduct theorem is true, and its main proof works. Two objections remain in the new text.

## Open objections

### 1. Mismatch — the calculation for summands in degree zero needs to distinguish mapping spaces from homotopy classes

`plans/GLCinLean/Counterexamples/OneAffinenessErratum.toml:13`, the last paragraph of (5).

The assertion about the failure of the equal-degree coproduct is correct. Its justification says that the maps from \(\operatorname{triv}(N)\) to \(\operatorname{triv}(\mathbb C[2])\) are the dual of \(\operatorname{Hom}(V,N)\). This calculates \(\pi_0\) of the mapping space. The preceding argument uses mapping spaces.

Indeed, \(G\circ\operatorname{triv}\simeq\mathrm{id}\), so
\[
\pi_2\operatorname{Map}_{\mathrm{Vect}}(N,\mathbb C[2])
\simeq N^\vee
\]
is a retract of \(\pi_2\) of the module mapping space. The latter is therefore nonzero for \(N\ne0\).

The last assertion about non-injectivity must also specify the map. The natural restriction has a kernel. The underlying vector spaces admit abstract linear injections.

**Settlement.** Replace the paragraph beginning “The degrees matter” with the following.

> The degrees matter. Write [−,−] for morphisms in the homotopy category. For N in degree zero, [triv(N), triv(ℂ[2])] is naturally Hom(V,N)ᵛ. Indeed, the mapping spectrum from the j-th free quotient of (3) to triv(ℂ[2]) has homotopy only in degree 2−2j. Thus only j = 1 contributes to π₀, and the inverse system of π₀ and π₁ is constant from j = 1 onwards. For U = ⊕ᵢ ℂ in degree zero, restriction to the summands on these morphism groups is dual to the inclusion ⊕ᵢ Vᵛ → Hom(V,U). This inclusion is proper, since the map sending eᵢ to the i-th basis vector of U lies outside its image. Hence restriction has a nonzero kernel. The given maps into triv(U) do not exhibit it as a coproduct.

In the preceding induction of (5), applying mapping **spectra** to the fibre sequences makes the argument immediate. Equivalences on the two outside terms give the equivalence on the middle term.

### 2. Mismatch — the description of the scope and inputs of the planned proof

`GLCinLean.lean:147–152`, `plans/GLCinLean/GeometricLanglands/Examples/OneAffine.toml:27,34–35`.

[OneAffineness](https://arxiv.org/abs/1306.4304v4) fixes an arbitrary characteristic-zero field (`oneaffine.tex:263–265`). Its Theorem 2.4.5 is at lines 1292–1294. The planned example is specifically over ℂ. The new root comment says that this planned declaration “proves Theorem 2.4.5”. The mathematical argument generalizes, but the declaration described in the plan has the narrower conclusion and remains open.

There is also an ambiguous assertion in `OneAffine.toml:27`. The sentence “The proof here uses none of these” now follows a list including `Examples.exactAt_koszulComplex_tensor_finsetModule`, which the proof expressly uses at lines 34–35.

**Settlement.** In the root comment write:

> The plan node … gives the proof of the coproduct assertion. The planned proof of `GLCinLean.Examples.not_isOneAffine_affineSpaceInfinity`, the case over ℂ of [OneAffineness] Theorem 2.4.5, uses instead a nonzero object of QCoh(Y) with zero global sections.

In `OneAffine.toml:27` write:

> The proof here uses the exact Koszul complex directly on Y. It needs neither passage to 𝔾ₘ-equivariant categories nor the 1-affineness of B𝔾ₘ.

## New coproduct node

`OneAffinenessErratum.toml:10–15` — **agree on the statement, hypotheses, main proof and provider**, subject to objection 1 about its supplementary example.

The reading of [OneAffineness] §§9.4.1–9.4.3 is correct (`oneaffine.tex:4467–4511`). The action on \(c(\delta_*M)\) is the trivial action. Under the adjunctions its action map is evaluation of \(H(M)=\operatorname{Hom}(C,M)\) on the coaugmentation \(k\to C\), equivalently projection to stage zero. This identifies the actual module structure required by the paper.

I checked the five steps.

1. The exterior coalgebra gives the stated inverse-limit calculation.
2. The weight-\(w\) Koszul complex is exact for \(w>0\), by filtered union of the finite-variable complexes. After removing the constants, the truncated complex has cohomology only at its final symmetric degree. The transition kills that cohomology. Over a field this suffices for null-homotopy.
3. The Koszul differential is colinear for the exterior coalgebra coaction. Dualizing gives the indicated DG modules, their finite free filtrations and the quotient maps by \(\xi_n\). The projection at stage zero gives the claimed compatible maps to \(\delta_*M\).
4. The bar argument works. For each \(a\), exactness of \(H^a\) makes the maps of \(H^aG R_J\) null. Their telescope is zero. Taking mapping spaces and interchanging the two limits gives the asserted colimit in modules. No preservation of arbitrary realizations by \(G\) is needed.
5. The distinct degrees give the Hom comparison term by term. The finite filtration and then the colimit over \(J\) prove the specified coproduct.

The concrete theorem over ℂ meets the counterexample requirements. Its input is nondegenerate, and the proof works over every characteristic-zero field as claimed in the repair.

### Dependencies and named waits

The eleven listed dependencies resolve. The common exterior-algebra description in this node and `OneAffine.toml:34` should be shared when implemented.

**The bar wait is correct in combination with the existing monadicity dependency.** `EnhancedDerivedSheaves/README.md:1585–1604`, E5:abstract.6, gives `counitBarResolution` conditionally. Apply it to \(\mathrm{Free}\dashv G\). The needed conservativity and preservation and existence of \(G\)-split realizations follow from the free–forgetful case of E5:abstract.5, lines 1573–1581, and [Higher Algebra](https://www.math.ias.edu/~lurie/papers/HA.pdf#page=685) Theorem 4.7.3.5, (b) ⇒ (c). The proof of Lemma 4.7.3.13 and Example 4.7.2.7, pp. 678–679 and 688–689, support the particular bar construction.

**Stability is a local helper.** I found no accepted roadmap target stating stability of modules over an arbitrary exact monad. The node's “Provider: here” covers it. [Higher Algebra, Proposition 4.2.3.4](https://www.math.ias.edu/~lurie/papers/HA.pdf#page=527) applies to stable categories and exact functors. Theorem 1.1.4.4 supplies closure under limits, and Proposition 1.1.3.1 with pointwise finite limits and colimits supplies the two arrow-category conditions. The exactness of \(H\) follows from stability and the adjunction. I see no missing external wait here.

## Other answers and public wording

| Item | Verdict |
|---|---|
| `GLCinLean.lean:132–165`, `docs/papers.md:50` | **Agree**, subject to objection 2. The [erratum's §1.2](https://www.samraskin.net/Ainfty.pdf#page=1), `Ainfty.tex:468–473`, identifies the unexplained assertion by its section and wording. The revised text fairly distinguishes the authors' words from the project's reading. |
| `GLCinLean.lean:166–189`, `OneAffinenessErratum.toml:3–8`, `FinsetModule.toml:10–15` | **Agree.** The repaired wording about Tor₁ and the field-linear homotopies is exact. Compare `Ainfty.tex:574–587,600–636`. The two upstream Koszul identities are correctly named. |
| `OneAffine.toml:27`, `docs/references.bib:282–290` | **Agree on the account of §1.8.** `Ainfty.tex:644–708` gives the described deduction from Theorem 1. Omitting an attribution about the intended free module at lines 691–694 is fair. |
| `OneAffine.toml:24–29` | **Agree on the bar construction and providers.** E5:abstract.2, lines 1471–1473, and E5:presentability.2, lines 1648, 1670 and 1696–1698, supply the stated ingredients over the specified linear base. |
| `CommutativeDGAlgebra.toml:3–15` | **Agree.** The field generality, restriction compatibility, adjunction unit and characteristic-zero comparison are correct. [LurieHA] Theorem 4.3.3.17 and Corollary 4.5.1.6 support the module comparison. |
| `OneAffine.toml:31–36` | **Agree.** The sign \((-1)^{q(q+1)/2}\) gives the internal Hom differential and commutes with restriction. Both small calculations are correct. |
| `docs/papers.md:67`, `docs/references.bib:449–454` | **Agree.** The new Higher Algebra locators and page numbers are correct. |

I found no later arXiv version correcting either disputed passage.

## What I did not check

I did not formalize the proposed proofs, run a build or the full done check, or audit unrelated changes brought in by the merge. No Lean declaration changed, so there was no new declaration requiring a blind reading.

Direct Lean checking of the root file passed using existing imports. Tracker lint showed only the 61 warnings in unchanged statement plans. The pin searches and existing scan of Tau Ceti `origin/main` at `ab545a05a8f149e6a5c012f878b38163c490dc31` disclosed no duplicate of the new theorem or the exact-monad stability result. I did not refresh the scan. The review was read-only.