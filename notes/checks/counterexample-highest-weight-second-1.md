No agreement

The printed claim is false. **I agree with the counterexample, its formalisation, and the mathematical repair.** One assertion about the planned proof of the repair is incorrect.

## Objection

**Mismatch — the proof of (5) uses openness of the big cell.**

`plans/Roadmap/ReductiveGroups/HighestWeight.toml:6` says that the proof “does not use that the big cell is open.”

The specified proof does use it.

- `docs/worker-targets/targets.md:232`, `dynamic-big-cell-fraction-field`, applies its open-immersion lemma (1) to obtain (3) and (4) in both orders of multiplication.
- Line 233, `induced-module-highest-weight-socle` (2), invokes that (4) for \(B^-\times U\).
- Line 240, `induced-module-of-dominant-weight`, invokes this nonvanishing argument to prove (5).
- `STATUS.md:51` explicitly confirms the dependency.

The required open immersions exist at the pin in `TauCeti/Algebra/AlgebraicGroup/Dynamic/BigCell/OpenImmersion.lean:82–94`.

Replace the sentence beginning “It uses no Bruhat cell” with the following.

> It uses no Bruhat cell of §§7.4 and 7C. The item `dynamic-big-cell-fraction-field` uses the open immersions \(U\times B^-\to G\) and \(B^-\times U\to G\) to identify the function fields. Normality of \(G\) then gives the positive-power criterion.

This settles the objection without changing (3), (5), or the Lean counterexample.

## Part 1 — Independent judgment of the paper

**False as printed.**

I reached this judgment from the paper before opening the project records.

The standing hypotheses are an algebraically closed field \(k\) of arbitrary characteristic, a connected reductive algebraic group \(G\), a maximal torus \(T\), and a Borel subgroup \(B\) containing \(T\). The representations are rational representations, with weights given by the action \(t v=\lambda(t)v\). See §1, Proposition 1.1.17, Example 1.1.18, Definition 1.4.1 and the paragraph introducing Theorem 1.5.6.

The triple is fixed. Equation (1.5.3) defines \(C\) as a subset of the character group \(X(T)\). The last sentence quantifies over the latter. The local TeX evidence is `references/papers/ConradRGS/src/luminysga3-excerpt.tex:41–57,87`.

Even granting uniqueness up to isomorphism and omitting the explicit requirement that the highest weight belong to \(C\), existence fails.

### Counterexample

Take \(k=\mathbb C\), \(G=\mathrm{SL}_2\),

\[
T=\{d(t)=\operatorname{diag}(t,t^{-1})\},
\qquad B=\{\text{upper triangular matrices in }G\}.
\]

These satisfy the standing hypotheses.

- The determinant-one hypersurface is smooth and irreducible. Its unipotent radical fixes a nonzero vector in the standard representation. Normality makes the fixed space \(G\)-stable, so irreducibility and faithfulness of the standard representation force the radical to be trivial.
- The centralizer of \(T\) is \(T\), proving maximality.
- \(B\) is connected and solvable, and \(G/B\simeq\mathbf P^1\), proving the Borel condition.

Identify \(X(T)\) with \(\mathbb Z\) by \(n(d(t))=t^n\). Since

\[
\operatorname{Ad}(d(t))E_{12}=t^2E_{12},
\]

the simple positive root is \(2\), its coroot is \(d\), and \(C=\mathbb Z_{\geq0}\).

Choose \(\lambda=-1\). This is an actual weight of the standard representation, on its second coordinate.

For any representation having a nonzero vector \(v\) of weight \(-1\), take

\[
w=\begin{pmatrix}0&-1\\1&0\end{pmatrix}\in G.
\]

The identity \(d(t)w=wd(t^{-1})\) implies that \(wv\neq0\) has weight \(1\). If \(-1\) were highest in the printed sense, we would have

\[
1=-1-2n,\qquad n\in\mathbb N,
\]

which is impossible.

Thus even the weight-order condition alone rules out the asserted representation.

More generally, Weyl stability and \(s_a\lambda=\lambda-\langle\lambda,a^\vee\rangle a\) force a highest weight to be dominant, by independence of the simple roots.

The most favourable reasonable reading is an omitted dominance restriction. Theorems 1.5.7 and 1.5.8 and Example 1.5.10 support that reading (`luminysga3-excerpt.tex:63–66,72–74,93–98`). Allowing the Borel subgroup to vary would change the fixed triple.

## Part 2 — Verdicts on the records

| Record | Verdict |
|---|---|
| `GLCinLean.lean:248–270` | **Agree** |
| `GLCinLean/Counterexamples/ConradRGS.lean:43–55` | **Agree** |
| Same file, lines 57–80 | **Agree** |
| Same file, lines 82–158 | **Same object, different presentation** |
| `plans/GLCinLean/Counterexamples/ConradRGS.toml:1–4` | **Agree** |
| `HighestWeight.toml:4–8`, (3) | **Agree** |
| Same node, (5) | **Agree** on the claim, **mismatch** on the proof description above |

### Error entry

The entry accurately identifies the author version, theorem, printed page, quantifier, chamber, surrounding evidence and rank-one counterexample. It names the Lean theorem and the repaired plan node. The PDF digest matches `docs/references.bib:122–127`.

The example has the smallest possible semisimple rank. For a torus every character is dominant.

### Lean statement and proof

My reading of the printed type, `cexprint.txt:48–76`, is a closed conjunction proving the field and group hypotheses, maximality, the Borel condition, containment, the exact singleton set of simple roots, and

\[
\neg\exists V,\quad
V_{-1}\ne0\ \land\
\forall\mu,\ V_\mu\ne0\Rightarrow
\exists n\in\mathbb N,\ \mu=-1-2n.
\]

This is a counterexample to the **full claim**. The stronger negation removes irreducibility, dominance, multiplicity one and Borel stability from the requirements on a hypothetical witness. The doc comment explicitly explains this at lines 114–116. The repaired statement appears at lines 121–122.

There is no missing hypothesis concerning the existence of an irreducible representation with the specified weight. That existence is precisely the conclusion being refuted.

The helpers compute the sole simple root and transport nonzero weight spaces by the Weyl action. The latter works for arbitrary comodules, including infinite-dimensional ones. The determinant-one representative implements the transposition.

The proof at lines 145–158 supplies every conjunct and derives the impossible integer equality. There is no empty input, zero-object witness, junk value, truncated natural subtraction or arbitrary choice of root. The standard representation independently witnesses that the specified weight occurs.

I checked the source with Lean read-only and confirmed the supplied axiom result against the imported declaration. The axioms are `propext`, `Classical.choice` and `Quot.sound`.

### Upstream meanings at the pin

I checked Tau Ceti `a89e8dee919c3d813e559c1cd243b57ec80cfd5d` and Mathlib `3b556f815b813d7d43e156c4ffc2c07abb413ce0`.

The following Tau Ceti paths are relative to `TauCeti/Algebra/`.

| Object | Source and finding |
|---|---|
| \(G=\mathrm{SL}_2\) | `AlgebraicGroup/SpecialLinear/Basic.lean:88–99,121–132,223–229`. The determinant-one quotient and its natural matrix-point identification. |
| Connected reductive group | `AlgebraicGroup/Connected/CommHopfAlgCat.lean:63–83`, `Reductive/Over.lean:49–61`, `Reductive/Basic.lean:71–96` under `AlgebraicGroup/`. These give the required geometric connectedness, smoothness and geometric unipotent-radical condition. Finite type is supplied by the bundled object. |
| Maximal torus and Borel | `AlgebraicGroup/Torus/Maximal/Basic.lean:58–78`, `AlgebraicGroup/Borel/Basic.lean:82–96,148–150`, `AlgebraicGroup/Borel/Over.lean:59–66`. Minimality of the defining Hopf ideals expresses maximality of the corresponding subgroups. |
| Chosen subgroups | `AlgebraicGroup/SpecialLinear/Pinning/Basic.lean:157–181`, `SpecialLinear/UpperTriangular/Basic.lean:60–75,113–120` under `AlgebraicGroup/`. The Borel kills the coordinates strictly below the diagonal. Ideal inclusion `B ≤ T.definingIdeal` expresses \(T\subseteq B\). |
| Torus coordinates | `AlgebraicGroup/SpecialLinear/DiagonalTorus/Basic.lean:71–91,139–146,215–221`. The two standard weights are \(1,-1\), giving exactly \(d(t)\). |
| Positive simple root | `AlgebraicGroup/Pinning/Basic.lean:58–75`, `AlgebraicGroup/Tangent/Adjoint.lean:127–133`, `AlgebraicGroup/SpecialLinear/DiagonalTorus/RootDatum.lean:165–179,312–318,330–341`. Positivity uses the adjoint root space in \(\operatorname{Lie}(B)\). The consecutive difference is \(1-(-1)=2\). |
| Weyl action | `AlgebraicGroup/SpecialLinear/DiagonalTorus/WeylGroup/Scheme.lean:228–237`, `AlgebraicGroup/DiagonalizableGroup/Normalizer/WeylGroup.lean:199–204`. The weight-space equivalence comes from an actual normalizing point. |

**Representations and signs.** `Coalgebra/Comodule/Finite/Basic.lean:64–71,96–97` defines finite generation over the underlying field. Mathlib `LinearAlgebra/FiniteDimensional/Defs.lean:75–76` identifies this with finite dimensionality.

`AlgebraicGroup/Representation/Comodule/Basic.lean:65–73,234–249` and `Equivalence.lean:234–276` supply natural actions on points over every commutative algebra and the finite representation–comodule equivalence. These are the paper's algebraic representations.

For a right coaction \(\rho\), the induced left action is

\[
g v=(\mathrm{id}\otimes\operatorname{ev}_g)\rho(v).
\]

By `AlgebraicGroup/DiagonalizableGroup/Weight.lean:120–142`, the weight condition after restriction is \(\rho_T(v)=v\otimes[n]\). Evaluation therefore gives \(d(t)v=t^nv\). There is no inversion of the exponent.

`Multiplicative.ofAdd` merely changes the notation for the group law. The finitely supported integer functions form the full character lattice. Lines 141–144 of the counterexample impose precisely the printed order, with nonnegative integral multiples of \(2\). The universe restriction loses no finite-dimensional representation up to isomorphism, since every such space has a model \(\mathbb C^r\).

### Counterexample plan and repair

The counterexample node identifies the proved theorem and the correct source. Its compiled declaration and doc comment supply its description under `prompts/guide-plan.md:5`.

Both repaired clauses are true for split connected reductive groups over a field. Together with (1), they give the required existence and uniqueness up to isomorphism for dominant characters. The highest line is Borel-stable through the highest-vector construction in `docs/worker-targets/targets.md:231,236`. This suffices for the use in `plans/GLCinLean/AlgebraicGeometry/Group/WeightsRootDatum.toml:6–7`.

The planned proof is mathematically viable with its stated prerequisites.

- **(3)** follows from the highest-line comparison and the dense opposite product, using `AlgebraicGroup/Dynamic/HighestWeight.lean:320–338`.
- **(5)** obtains a positive multiple \(n\chi\) as a highest weight by determinant lines and the treatment of central characters. Its matrix coefficient restricts to \((\chi'\otimes1)^n\) on \(B^-\times U\). The common function field and normality extend \(\chi'\otimes1\) to a regular function. This gives a nonzero induced module whose finite simple socle has highest weight \(\chi\). The argument remains valid when the characteristic divides \(n\).

See `docs/worker-targets/targets.md:232–235,239–240`. The opposite-Borel induction convention preserves the required sign. The general root-datum and Borel-comparison prerequisites remain open at the pin, as the plan acknowledges.

[Milne, *Algebraic Groups*, Theorem 22.2](https://www.jmilne.org/math/Books/iAG2017.pdf#page=475) independently confirms the repaired classification.

## Part 3 — Later versions and errata

I found **no accessible correction**.

- The [author's PDF, p. 43](https://math.stanford.edu/~conrad/papers/luminysga3.pdf#page=43), the [SMF-labelled PDF, p. 43](https://math.stanford.edu/~conrad/papers/luminysga3smf.pdf#page=43), and the [author's TeX](https://math.stanford.edu/~conrad/papers/luminysga3smf.tex) at lines 3087–3088 all retain \(X(T)\).
- The [Stanford directory](https://math.stanford.edu/~conrad/papers/) dates the SMF-labelled files to July 2014 and the other PDF to October 2014. [Conrad's publication page](https://math.stanford.edu/~conrad/index.html) links the SMF-labelled version. I found no erratum for this assertion.
- The [published SMF volume](https://smf.emath.fr/publications/autour-des-schemas-en-groupes-ecole-dete-schemas-en-groupes-group-schemes-0) is *Panoramas et Synthèses* 42–43 (2014). Its [public sample](https://smf.emath.fr/sites/default/files/2026-06/PS42-43__sample.pdf) lists Conrad's contribution beginning on page 93, but ends before that contribution.

I could not inspect the publisher's complete typeset edition. Its download requires an email submission with mailing consent. I submitted nothing. The older Stanford course-handout URL returned HTTP 404. I cannot certify the wording in the bound edition.

## Minor points

- `GLCinLean.lean:319–320` has the correct URL and retrieval date but omits the backticks required by `prompts/guide-lean.md:8`. Suggested wording follows.

  > * [ConradRGS] B. Conrad, *Reductive group schemes*, author's version, `https://math.stanford.edu/~conrad/papers/luminysga3.pdf`, retrieved on `9 November 2026`.

- The declaration searches found no duplicate. The nearest `search-decls.py sig` results at the pins were `TauCeti.SpStd.isSimpleRoot_pinning_iff` (0.67), `TauCeti.GeneralLinear.differential_matrixUnitTangent_zero_one_mem_weightSpace` (0.55), and `TauCeti.Pinning.mk` (0.49), respectively. None states the corresponding declaration. The read-only scan of local Tau Ceti `origin/main` at `0670fb5269bc23cb10717fced45ebb3c279a9910` found no duplicate among its 18,797 new declarations.

## What I did not check

The brief contained no separate blind reader's report, as required by `prompts/task-check.md:25`. I read the printed types and the Lean source without comments before comparing the documentation.

I did not verify a newer remote Tau Ceti commit, formalise the open roadmap prerequisites, or audit unrelated roadmap clauses. I ran no build or repository-wide done check, changed no file and posted nothing.