No agreement

[GLys] §7.1.3 is false as printed. The two-element counterexample works for both arcs and loops, and the proposed repair is true. My objections concern the standing hypotheses of the tagged theorem, the stated necessity of the repair, and two details of the planned proof.

## Objections

### 1. Mismatch — the tagged theorem omits a standing hypothesis

[GLys] §0.4.1 (`text.tex:1023–1037`) fixes both an algebraically closed field and a smooth connected algebraic curve over it.

`GLCinLean/Counterexamples/GLys.lean:87–101` proves algebraic closedness of ℂ, accessibility of the functor, nonemptiness, the two scheme coproduct isomorphisms and the two failures of bijectivity. There is no curve in its statement. This is confirmed by `cexprint.txt:25–47`.

The theorem correctly isolates an inference about affine schemes. That inference makes sense independently of a curve. However, `prompts/guide-lean.md:38` expressly requires the counterexample to the failing step to prove the standing hypotheses **and** those of the step.

I would add the following assertions to the same closed theorem.

> Take \(X=\mathbb P^1_{\mathbb C}\), \(S=\operatorname{Spec}\mathbb C\), and the sections \(0,\infty:S\to X\). The structure morphism of \(X\) is smooth of relative dimension one and proper, \(X\) is connected, \(S\) is nonempty, and the two sections have disjoint images. The theorem refutes the inference from the two affine scheme decompositions to the product decompositions of the values of \(Z\). The identification of the rings with the rings of the geometric discs is not formalised here.

These assertions should be proved as conjuncts. A change to the comment alone would leave the objection open.

I checked a closed Lean example proving all these additional geometric assertions against the pin, through standard input.

### 2. Mismatch — the repair is sufficient, but its stated necessity is too strong

`GLCinLean.lean:209–211` and `GLCinLean/Counterexamples/GLys.lean:22–24` say that factorization needs preservation of disjoint unions of two affine schemes. The argument needs the restriction equivalences on the particular discs and punctured discs. The condition on **all** pairs of affine schemes is a sufficient uniform hypothesis.

There is even a distinction between these conditions for a fixed curve. Take \(k=\mathbb C\), \(X=\mathbb A^1\), and define an accessible functor \(F\) on \(k\)-algebras by
\[
 F(R)=
 \begin{cases}
 R,&\text{if there exists a }k\text{-algebra map }k(u)\to R,\\
 \{0\},&\text{otherwise}.
 \end{cases}
\]
Use the induced maps on these subsets. Accessibility follows by taking a regular cardinal larger than the cardinality of \(k(u)\).

For a nonempty configuration over \(R\), the completed disc ring admits maps from and back to \(R\), using any one section. Thus the test defining \(F\) has the same answer on every disc over that base. On the punctured disc it always holds. Indeed, for the completion along \(f=\prod_i(t-a_i)\), send \(u\) to \(f\). Every \(f-c\) with \(c\ne0\) is a unit in the completion, and \(f\) becomes a unit on the puncture. Consequently both systems of restriction maps give factorization. Yet \(F(k\times k(u))\to F(k)\times F(k(u))\) is not surjective.

Suggested replacement for the problem paragraph and the corresponding module comment:

> The decomposition of a disc or punctured disc as a disjoint union of affine schemes does not imply that restriction gives a product decomposition of the values of an arbitrary prestack. It suffices to assume that \(Z\) sends disjoint unions of two affine schemes to products.

Delete “The last fails for most prestacks.” The counterexample establishes failure in general. No notion of “most” is specified.

### 3. Mismatch in the planned proof — accessibility requires a comparison with spaces

`plans/GLCinLean/Counterexamples/GLys.toml:9` cites `CategoryTheory.Functor.isCardinalAccessible_const_obj` for the accessibility of the classical prestack used in the full claim.

That theorem, at `GLCinLean/CategoryTheory/Presentable/Basic.lean:29–44`, concerns ordinary categories. `plans/GLCinLean/AlgebraicGeometry/Derived/Prestack.toml:6` uses a quasicategory of space-valued functors, including for the restriction to classical tests. The corresponding upstream predicate `SSet.PreservesCardinalFilteredColimits` quantifies over filtered simplicial sets (`TauCeti/AlgebraicTopology/Quasicategory/CardinalFilteredColimit.lean:76–86`).

The mathematics is straightforward, but the cited ordinary-category theorem does not by itself prove this assertion in the planned carrier.

Suggested wording:

> Take \(Z\) to be the constant functor with value the small discrete space on `Bool`. Its ordinary set-valued presentation is accessible by `CategoryTheory.Functor.isCardinalAccessible_const_obj`. Prove accessibility in spaces as well, using that filtered indexing ∞-categories have contractible groupoid completion, so a constant diagram of spaces indexed by one has its constant value as colimit. Equivalently, exhibit \(Z\) as the coproduct in prestacks of two copies of \(\operatorname{Spec}\mathbb C\).

The latter description also explains precisely why this object differs from the representable disjoint union of two points.

### 4. Mismatch in wording — specify the locus and the strength of the refutation

`plans/GLCinLean/Counterexamples/GLys.toml:9` needs three small mathematical qualifications.

* [GLys] §2.1.1 (`text.tex:2053–2055`) specifies **nonempty** finite subsets.
* [GLys] §§2.1.3–2.1.4 (`text.tex:2092–2110`) literally require non-intersecting images in \(X\). [GLC2] §B.1.5 (`Loc.tex:23057–23062`) uses disjoint graphs in \(S\times X\). These differ for general \(S\). The proposed witness meets both conditions.
* Nonexistence of even a binary isomorphism for each of the two prestacks is stronger than the logical negation of their joint natural factorization. Also, global nonexistence alone does not prove nonexistence at a specified fibre. The proposed fibre calculation does prove it.

Suggested wording:

> An \(S\)-point of \(\operatorname{Ran}(X)\) is a finite nonempty subset of \(\operatorname{Maps}(S,X)\) ([GLys] §2.1.1). The two chosen sections have disjoint images and disjoint graphs, so the witness belongs to the disjoint locus under either convention. Already at this point the two fibres admit no equivalence, separately for arcs and loops. This rules out each factorization structure of [GLys] §2.2.1. The identical fibre calculation applies at the image in \(\operatorname{Ran}(X_{\mathrm{dR}})^2\). Alternatively, global nonexistence there follows by pullback.

With these qualifications the geometric proof is sound.

## Part 1 — Independent argument

I reached the following conclusion before opening the repository's account of the error.

The relevant conventions in `references/papers/1608.00284v7/src/text.tex` are:

* §0.4.1, lines 1023–1037, gives an algebraically closed ground field, a smooth connected curve, and classical geometry here.
* §1.2.1, lines 1328–1340, defines prestacks using accessible functors on classical affine schemes with values in spaces. Lines 1366–1369 explicitly discuss constant prestacks. Lines 1425–1433 impose descent separately in the definition of stacks.
* §§7.1.1–7.1.2, lines 5297–5329, distinguish the formal completion, the affine scheme obtained from its ring of functions, and the punctured open subscheme.
* §7.1.3, lines 5333–5344, takes an arbitrary prestack \(Z\), defines lifts using the actual discs and punctured discs, and asserts natural factorization.
* §2.2.1, lines 2129–2161, requires isomorphisms over the disjoint loci, with refinement compatibility.

Take \(k=\mathbb C\), \(X=\mathbb A^1_k\), \(S=\operatorname{Spec}k\), and the points \(0,1\).

For additional robustness, take the following variant of the two-element prestack. Give every nonempty affine scheme the discrete value \(\{0,1\}\), with identity restriction maps between nonempty affines, and give the empty affine scheme the singleton value. This is functorial and accessible. In a filtered colimit of rings, the equality \(1=0\), if it holds, already holds at a stage. Thus this functor preserves filtered colimits. The ordinary constant two-element prestack works as well.

Put \(A=k[[t]]\) and \(L=k((t))\). The ideals of 0 and 1 are comaximal. The Chinese remainder theorem at every thickening, followed by the inverse limit, identifies the two-point disc with \(\operatorname{Spec}(A\times A)\). Removing the two centres gives \(\operatorname{Spec}(L\times L)\). The respective singleton discs have rings \(A\) and \(L\).

All these affine schemes are nonempty. By Yoneda the fibre of the arc prestack over the union has two elements, whereas the product of the singleton fibres has four. Exactly the same calculation applies to loops.

An isomorphism as in §2.2.1 would induce a bijection of these fibres. Neither bijection exists.

This grants the paper the most favourable reasonable reading of (7.1), including its consequences for the actual and punctured discs. The failure occurs when mapping those scheme decompositions into an arbitrary prestack. The Yoneda embedding into all prestacks does not preserve these coproducts.

The subsequent specialization to affine schemes in §7.1.4 (`text.tex:5348–5350`) cannot supply a missing hypothesis to §7.1.3.

## Part 2 — Verdicts on the records

| Record | Verdict | Finding |
|---|---|---|
| `GLCinLean.lean:207–217` | **Mismatch** | Correct claim, classification, counterexample and references to the Lean theorem and planned repair. The necessity assertion needs objection 2. |
| `GLCinLean/Counterexamples/GLys.lean:48–101` | **Mismatch** | Correct counterexample to the isolated affine inference. The explicit standing-hypothesis requirement remains unmet as explained in objection 1. The comment correctly discloses the missing geometric identification. |
| `plans/GLCinLean/Counterexamples/GLys.toml:1–4` | **Agree** as a tracker record | Correct identifier and locator. The tracker obtains the theorem and its description from Lean, as `tools/tracker/README.md:90–101` permits. It inherits the theorem's mathematical review finding. |
| `plans/GLCinLean/Counterexamples/GLys.toml:6–11` | **Mismatch** in the proof description | The proposed full counterexample is genuine and feasible. It addresses the actual claim over ordinary Ran and additionally its de Rham counterpart. Objections 3 and 4 specify the missing comparison and the wording to correct. |
| `plans/GLCinLean/AlgebraicGeometry/LoopGroups/Ran.toml:6`, part (3) | **Agree** | The condition is sufficient, gives the required coherent factorization, and covers the affine group schemes used by the project. |

### Reading of the Lean statement and upstream definitions

I checked the source and printed statement independently of the explanatory comments. The theorem is closed. Its sole universal quantifier ranges over commutative ℂ-algebras in the assertion that every value of \(Z\) is nonempty. Its last two conjuncts assert emptiness of the types of **all** equivalences, which is stronger than failure of a particular restriction map.

I checked the following sources at Mathlib `3b556f815b813d7d43e156c4ffc2c07abb413ce0` and Tau Ceti `a89e8dee919c3d813e559c1cd243b57ec80cfd5d`.

| Object | Source and meaning |
|---|---|
| `CommAlgCat ℂ`, `CommAlgCat.of` | `Mathlib/Algebra/Category/CommAlgCat/Basic.lean:31–75`. Commutative ℂ-algebras and algebra homomorphisms, with the correct variance. |
| `Functor.const`, `Type`, `Bool` | `Mathlib/CategoryTheory/Functor/Const.lean:33–40`, `CategoryTheory/Types/Basic.lean:86–110`, Lean `Init/Prelude.lean:118–124`. The two-element set with identity transition maps. |
| `Functor.IsAccessible.{0}` | `Mathlib/CategoryTheory/Presentable/Basic.lean:45–55,111–121`. Preservation of filtered colimits for some small regular cardinal. The proof uses \(\aleph_0\). The printed universes introduce no size loophole. |
| `IsAlgClosed ℂ` | `Mathlib/FieldTheory/IsAlgClosed/Basic.lean:56–63`, `Analysis/Complex/Polynomial/Basic.lean:51–54`. Genuine algebraic closedness. |
| `PowerSeries`, `LaurentSeries` | `Mathlib/RingTheory/PowerSeries/Basic.lean:55–58`, `RingTheory/LaurentSeries.lean:96–100,283–312`. Ordinary one-variable formal power series and their localization at the variable. |
| The product algebra and `coprodSpec` | `Mathlib/Algebra/Algebra/Prod.lean:36–51`, `AlgebraicGeometry/Limits.lean:485–502,540–546`. The diagonal scalar map and the canonical scheme morphism induced by the two projections. The latter is an isomorphism of schemes, compatible with the ℂ-structures. |
| `IsIso`, `Nontrivial`, `IsEmpty`, `Equiv` | `Mathlib/CategoryTheory/Iso.lean:243–245`, `Basic/Nontrivial/Defs.lean:32–34`, `Basic/IsEmpty/Defs.lean:30–31`, `Batteries/Logic/Equiv.lean:26–38`. The expected inverse, nontriviality, emptiness and bijection conditions. |

The proof at lines 97–101 genuinely uses finite cardinalities. There is no junk value, empty input, arbitrary geometric choice or placeholder. The empty types are the conclusions of the counterexample. The rings and the evaluated sets are nonempty.

I reran Lean on the source through standard input, including `#check`, `#print` and `#print axioms`. The output agrees with `cexprint.txt:25–47`. The only axioms are `propext`, `Classical.choice` and `Quot.sound`. The read-only declaration check passed.

The repair is stated adjacent to the theorem at lines 82–84. The required general objects remain planned, so stating it in words complies with the guidance.

### Feasibility of the full counterexample

The projective-line construction is sound at the pin.

* `TauCeti/AlgebraicGeometry/ProjectiveSpectrum/ProjectiveLine/Basic.lean:158–163,678–681` gives the actual projective line and integrality over a domain.
* `ProjectiveSpectrum/Smooth.lean:116–126` gives smoothness of relative dimension one upon specializing to \(n=1\).
* `ProjectiveSpectrum/SymmetricAlgebra/Basic.lean:169–173` gives properness.
* `ProjectiveLine/Basic.lean:417–446,587–608,637–641` supplies the polynomial charts, the infinity section and its exclusion from the zeroth chart.

I verified in Lean that the required instances resolve over ℂ. I also checked the section obtained by evaluation at zero in the zeroth chart and proved that its image is disjoint from that of the infinity section.

For the full counterexample, evaluating an equivalence of prestacks at the chosen point and taking connected components suffices. Constancy computes each of the four individual fibres without needing a formal comparison between power series and the completed local rings. The coordinate charts independently verify that the geometric inputs are nonempty.

The pullback along \(\operatorname{Ran}(X)\to\operatorname{Ran}(X_{\mathrm{dR}})\) has the correct direction. Reduction preserves the closed support of the graphs, and the selected test scheme is already reduced. The counterexample therefore addresses both bases.

### The repair

[GLC2] §B.3.2 (`Loc.tex:23209–23230`) requires the canonical restriction map
\[
 Z(T_1\amalg T_2)\longrightarrow Z(T_1)\times Z(T_2)
\]
to be an equivalence for affine schemes. It explicitly distinguishes the coproduct behaviour of the restricted Yoneda embedding. §B.3.3 (`23232–23241`) specifies the category in which the formal disc decomposition is a coproduct.

§B.4.1 (`23410–23418`) imposes the condition on the D-prestack \(\mathcal Y_\nabla\). §B.4.2 (`23420–23428`) applies it to horizontal arcs. The discussion of horizontal loops subsequently assumes affineness over \(X\) (`23439–23441,23465–23493`).

The project's ordinary classical version follows directly from the actual affine disc and punctured-disc splittings in part (1). Apply the restriction equivalence and iterate it over a nonempty finite family. Restriction along inclusions supplies the compatibility with refinements, permutations and passage from arcs to loops. The singleton comparison is the identity. For an affine group scheme these equivalences respect multiplication and inversion.

This proves the proposed repair and makes it sufficient for the intended application. A trivial group also satisfies it, but the nontrivial examples \(\mathbb G_m\) and \(\mathbb G_a\) in part (6) demonstrate that the construction has substantive content.

## Part 3 — Later versions, publication and corrections

I found no correction of this claim.

* The [arXiv submission history](https://arxiv.org/abs/1608.00284) lists v7, 21 December 2022, as the latest revision. The [current arXiv PDF, p. 57](https://arxiv.org/pdf/1608.00284#page=57) retains the unrestricted assertion.
* [Lysenko's publication list](https://lysenko.perso.math.cnrs.fr/) identifies a latest corrected version. Its [§7.1.3, p. 56](https://lysenko.perso.math.cnrs.fr/papers/twistings_version21dec2022.pdf#page=56) retains the same claim. The [2017 arXiv v4, p. 44](https://arxiv.org/pdf/1608.00284v4#page=44) already contains it.
* The [published article](https://link.springer.com/article/10.1007/s00029-017-0360-4) appeared online on 11 October 2017 in *Selecta Mathematica* 24 (2018), 227–301. I could open the publisher's record, but the full journal PDF required access. I cannot certify the journal's precise wording.
* [Lysenko's April 2024 comments, §3.10, p. 82](https://lysenko.perso.math.cnrs.fr/notes/comments_joint_with_Dennis.pdf#page=82) discuss §7.1.2 and subsequent constructions. I found no repair of §7.1.3 there. His later [Note on factorization categories](https://arxiv.org/abs/2404.11561) addresses a different gap involving the constructible Satake functor.

I found no separate publisher erratum addressing this point. The version-specific arXiv v7 HTML and PDF links and the Documat full-text link were inaccessible through the web tool. The unversioned arXiv PDF opened and identifies itself as v7.

## Minor points

* In `plans/GLCinLean/Counterexamples/GLys.toml:9`, attribute characteristic zero to `Complex.instCharZero` (`Mathlib/Basic/Complex/Basic.lean:781–782`). `Complex.isAlgClosed` supplies algebraic closedness.
* Replace “the discs are those of Ran.FormalDisc and of (1) of that node” with “`Ran.FormalDisc` gives the formal completion, and `LoopGroups.RanLoopGroup` (1) gives the affine disc and its puncture.” `Ran/FormalDisc.toml:6` has no numbered part (1).
* Include §B.4.1 in the source list of `LoopGroups/Ran.toml:8`. Describe §§B.4.2 and B.4.6 as the corresponding horizontal constructions.
* The bibliography keys, titles, authors and persistent identifiers agree with `docs/references.bib:17–26,137–143`, `GLCinLean.lean:304–308` and the counterexample module's references. The numbering of (7.1) and §7.1.3 is correct.
* The signature search for the tagged theorem found no strong match at the pins. The best score was 0.36, for Mathlib's accessibility instance for constant endofunctors. The local Tau Ceti `origin/main` scan at `0670fb5269bc23cb10717fced45ebb3c279a9910` examined 18,797 new declarations and found no matching declaration for this theorem. I ran the scan in memory and verified equality with the existing cached scan. I found no duplication breach.

## What I did not check

The brief contained Lean's printed statements and axioms but no independent blind-reader report. I performed my own reading of the statement before reading its doc comment. The separate blind reading required by `prompts/task-check.md:25` is missing.

The full Ran counterexample and the repaired construction are still open in the tracker. I checked their mathematical feasibility and the available concrete projective-line ingredients. I did not compile those future constructions or audit the separate representability assertions in parts (4)–(6).

I checked `main` at `e049c01`, used the existing dependency checkouts and local Tau Ceti remote-tracking revision, changed no file, ran no Lake build and posted nothing.