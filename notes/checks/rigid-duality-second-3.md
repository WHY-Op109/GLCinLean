# Verdict — One open objection

The three objections from round 2 are settled. I found one new mismatch in the description of the source. The mathematical assertions of the revised plan nodes are sound.

| Round 2 objection | Verdict |
|---|---|
| 1. Linearity of right adjoints | **Agree** |
| 4. Derived schemes and formal completion | **Agree** |
| 5. A failing example for dualizability | **Agree** |
| New clause (7) of `Infinity.dualizableCategory` | **Agree**, with its stated restriction to `Vect_k` |
| Description of Theorem 2.10 in `docs/papers.md` | **Mismatch** |

## Open objection — The scope of the retract theorem

**File.** `docs/papers.md:50`.

The description of [RamziLocallyRigid] says that a dualizable module category is a retract of a compactly generated one. This is false over an arbitrary base allowed by `Infinity.dualizableCategory`.

[RamziLocallyRigid] Definition 2.2 and Theorem 2.10 (`2410.21524v2/src/main.tex:398–402,453–456`) concern a suitable cardinal κ and the category of **V-enriched presheaves** on the κ-compact objects. The convention for enriched presheaves is at line 279.

I also checked the cited companion paper, [Ramzi, *Dualizable presentable ∞-categories*, Theorem 1.49](https://arxiv.org/html/2410.21537v1) (`main.tex:663–678`). Its general characterization uses a retract of a **V-atomically generated** module category. This is a different condition from ordinary compact generation.

There is a counterexample within the proposed plan itself. Take V to be the category of triples of `Examples.not_isDualizable_sheavesOnRows`, with its sheaf tensor product. Equivalently, construct the tensor product on triples using the lax symmetric monoidal structure of Φ, obtained from the products and the filtered colimit. Its unit is L, and its tensor product preserves small colimits separately.

V is dualizable over itself, as clause (5) says. But the proof in the example rules out a retraction of its underlying category from any compactly generated stable category through continuous functors. That proof does not require the functors to be linear. Consequently it also rules out such a retraction through V-linear functors.

**Replacement for the description of Theorem 2.10.**

> Theorem 2.10 characterizes dualizability over V by the existence of a V-linear left adjoint to the canonical functor from the V-enriched presheaves on the κ-compact objects, for a suitable regular cardinal κ. Over Vect_k it follows that a dualizable category is a retract of a compactly generated category through continuous k-linear functors.

### Clause (7) itself — Agree

**Files.** `plans/Roadmap/EnhancedDerivedSheaves/Dualizable.toml:6–8`, `docs/worker-targets/targets.md:360`.

The words “For V = Vect_k” govern both (6) and (7). The worker target makes the restriction explicit too. I agree with the statement in these files.

Here is the justification for the specialization. Put \(E=C^\kappa\). In the category of `Vect_k`-enriched presheaves on E, the representables are compact because their enriched Hom functors are evaluations and k is compact. Their shifts detect zero. The enriched Yoneda embedding is exact, so this presheaf category is the ordinary Ind-completion of the small stable category E. This also agrees with [DG2] §4.1.3(ii′) (`Finiteness.tex:3861–3867`).

The qualification “for a suitable regular cardinal κ” allows the goodness conditions of Definition 2.2.

The canonical colimit functor G has a fully faithful right adjoint R by the restricted Yoneda embedding. Theorem 2.10 supplies its V-linear left adjoint F. Indeed,
\[
\operatorname{Map}(GFx,y)
 \simeq \operatorname{Map}(Fx,Ry)
 \simeq \operatorname{Map}(x,GRy)
 \simeq \operatorname{Map}(x,y).
\]
Thus \(GF\simeq\mathrm{Id}\), and F is fully faithful. This is also the argument of the companion paper, Corollary 1.7 and the proof of Theorem 1.49 (`main.tex:336,676–678`).

The ordinary compact-generation assertion would fail if the restriction to `Vect_k` were removed.

## The three objections from round 2

### 1. Linearity of right adjoints — Agree

**Files.** `plans/Roadmap/EnhancedDerivedSheaves/Rigid.toml:1,6,13–15`, `docs/blueprint-providers.md:509`, `docs/worker-targets/targets.md:361`.

The theorem has the correct single additional hypothesis, that all the canonical mates over V are equivalences. Both conclusions follow.

1. For \(v=\bigoplus_I1_V\), naturality in the coproduct inclusions and compatibility with the unit identify the mate with the coproduct comparison for the constant family of value n.
2. Every family \((n_i)\) is a retract of the constant family of value \(\bigoplus_i n_i\). The projections exist because the category is pointed. Naturality makes its coproduct comparison a retract of the preceding equivalence.
3. G preserves finite limits as a right adjoint. Stability makes it exact. Exactness and preservation of small coproducts imply preservation of small colimits.
4. The canonical mates supply the V-linear adjunction. Now F is an internal left adjoint over V, so [RamziLocallyRigid] Proposition 4.18 gives the A-linear adjunction, including the linearity of the unit and counit.

The stability assumption is present in `Dualizable.toml:6`. See [LurieHA] Proposition 1.1.4.1 (`HA-stability-excerpt.tex:152–164`), [OneAffineness] §0.5.3 (`oneaffine.tex:665–676`) and [RamziLocallyRigid] Definition 4.5, Proposition 4.18 and Observation 4.51 (`main.tex:1035–1037,1161–1172,1417–1420`).

Over `Vect_k`, continuity gives the converse by generation under colimits and shifts by k. Both examples now have the correct interpretation. The infinite-dimensional vector space violates the hypothesis and both conclusions. The graded example satisfies continuity and violates linearity. Its new formula for the shift also handles degree zero correctly.

### 4. Formal completion — Agree

**Files.** `plans/GLCinLean/AlgebraicGeometry/Sheaves/FormalCompletion.toml:6–8,20–22`, `Derived/Stack.toml:4–7`.

Both nodes now depend directly on `Derived.IsArtinStack`, which supplies general derived schemes.

The revised explanation correctly distinguishes the two adjunctions. The supported inclusion is the continuous fully faithful left adjoint of pullback to the completion. Its composite with pullback is the fibre of \(\mathrm{Id}\to j_*j^*\). The projection formula makes the open-immersion adjunction linear, and the fibre description supplies the other linear adjunction. Tensoring these adjunctions and the localization sequence with D gives the claim for arbitrary D.

The ordinary right adjoint of pullback to the completion need not be continuous. The revised proof does not use it.

See [DGIndschemes] Proposition 7.1.3 and §7.1.6 (`IndSchemestext.tex:6542–6567,6670–6695`), [GRQCoh] Lemma 3.2.4 (`QCohBook.tex:973–984`) and [OneAffineness] §4.1.1, Propositions 4.1.3 and 4.1.5 and Lemma 4.1.6 (`oneaffine.tex:1851–1862,1871–1885,1898–1915,1922–1948`).

### 5. The failing example — Agree

**File.** `plans/GLCinLean/GeometricLanglands/Examples/Categories.toml:25–36`.

The proof works, including the presentability assertion and all three steps of the contradiction.

**Presentability and stability.** Each \(P_m\) is accessible, being a product after restriction to a set of indices. A common sufficiently large regular cardinal works for all m. The sequential colimit Φ is accessible and exact. It fails to preserve coproducts because it kills every \(e_{ij}\) but retains the nonzero constant germ of their coproduct.

The comma category is the pullback of the target evaluation from the arrow category along Φ. It is accessible. Its colimits are computed on the two components, with precisely the comparison map specified in the node. This follows from the mapping-space description of a comma category. Finite limits are also computed on the components because Φ is exact. Consequently the category is presentable and stable.

The tensor comparison is coherent by the product projections and passage to the filtered colimit. The componentwise computation of colimits shows that the action preserves them separately, even though Φ need not preserve them.

The interpretation by sheaves is correct. The inverse construction gives the sections over \(U_m\) by
\[
v\times_{\Phi(x)}P_m(x).
\]
The disjoint decompositions of the \(U_m\) into later neighbourhoods and isolated points give the sheaf condition. Taking the filtered colimit recovers v.

**Non-dualizability.**

- **Step 1.** Deleting row r leaves Φ unchanged, since the indices greater than r are cofinal. The stated coproduct decomposition of L follows. Compactness of d gives factorization through a finite subsum. Applying G and the natural equivalence \(GF\simeq\mathrm{Id}\) gives finite support in that row.
- **Step 2.** \(H^0=\operatorname{Hom}(k,-)\) on the homotopy category preserves products and filtered colimits. Equality of two classes in the sequential colimit gives equality on a common tail. The constant value c must therefore vanish by taking one row in that tail and one column outside its finite support.
- **Step 3.** `Infinity.compactGeneration` (c) expresses \(F(L)\) as a filtered colimit of compact objects. Applying G, projection to v and \(H^0\) gives a colimit with value ℂ whose structure maps all vanish. This is impossible.

L is nonzero. The example uses no junk value and has the same base as the positive example.

The compactness and generation inputs are exactly `CompactObjectHomotopyCategory.toml:6` (ii) and `CompactGeneration.toml:6` (c) under `plans/Roadmap/EnhancedDerivedSheaves/`.

**Use by the statement.** I checked the dependencies with theorem nodes excluded below the main theorem. There is a path through definitions alone.

```text
Statement.IsLanglandsFunctor
→ Statement.heckeActionRight
→ Hecke.action
→ Satake.naiveFactorizationFunctor
→ Ran.Representations.linearFunctorEquivComodule
→ Infinity.dualizableCategory
```

The relevant lines are `Statement/Conjecture.toml:51–53,63–65`, `GeometricLanglands/Hecke/Action.toml:4–7`, `GeometricLanglands/Satake/NaiveFactorization.toml:4–7` and `AlgebraicGeometry/Ran/RegularComodule.toml:4–7` under `plans/GLCinLean/`.

The use is substantive. The construction identifies the category of linear functors with a tensor product through self-duality. See [RaskinCPSI] Corollary 6.18.2, Lemma 6.32.1 and §6.33 (`cpsi.tex:1945,2157–2172`).

There is also a direct dependency from the definition `Ran.Representations.equivCollisionLimit` (`RepresentationDescent.toml:6–7`), which uses ordinary dualizability of Rep(H) for the external-product comparison. The failing example is justified by `STATUS.md:102`.

## Smaller remarks

### 1. A cheaper example exists over the same base

The example of [Efimov, *K-theory and localizing invariants of large categories*, Proposition 3.8](https://arxiv.org/html/2405.12169v1) (arXiv:2405.12169v1, TeX lines 2214–2216) needs only countable direct sums. Here is a proof using the planned retract criterion, without the theory of Tate objects used in that paper.

Write \(S(V)=\bigoplus_{\mathbb N}V\). Take the category of triples
\[
(V,W,f: S(V)\longrightarrow S(W))
\]
over complex vector spaces. It is presentable, stable and ℂ-linear by the pullback description using the arrow category. Both functors defining the comma category preserve colimits and are linear, so colimits and the action are componentwise.

Suppose there is a retraction F, G as in (7). Put \(L=(\mathbb C,0,0)\). As in Step 3 of the proposed example, there is a compact d and a map \(a:d\to F(L)\) such that, writing \(Gd=(V,W,f)\), some \(s\in H^0(V)\) maps to 1 under \(G(a)\).

For each n, choose \(j_n\) outside the finite support of \(H^0(f)(\iota_n s)\). Put
\[
W_m=\bigoplus_{n\ge m}\mathbb C e_n,\qquad
E_m=(\mathbb C,W_m,f_m),
\]
where \(f_m\) sends the nth basis vector to \(e_n\) in summand \(j_n\) for \(n\ge m\), and to zero otherwise.

The projections \(W_m\to W_{m+1}\) give a sequence with colimit L. Compactness factors a through some \(F(E_m)\). Applying G gives a factorization of \(G(a)\) through \(E_m\). The commuting square of that morphism on \(H^0\), evaluated at \(\iota_m s\), has zero component at \(j_m\) on one side and \(e_m\) on the other. This is a contradiction.

This example avoids the products, the colimit defining Φ, the comparison for its action and the sheaf interpretation. It would be cheaper to formalise. The existing example is valid, so I do not require a change of route.

### 2. The two uses of the linearity theorem

**File.** `plans/Roadmap/EnhancedDerivedSheaves/Rigid.toml:13`.

The sentence beginning “This case covers the use in plans/” still describes only the finite-type scheme case. There are now two users.

**Replacement.**

> The direct proof applies to DModules.IsULA because QCoh(S) is generated by perfect objects. Sheaves.passable_tensorBaseChange uses the general theorem over Vect_k, with QCoh of a passable prestack as A.

### 3. The five smaller remarks from round 2 — Agree

| File | Finding |
|---|---|
| `RelativeDual.toml:6,8`, `docs/blueprint-providers.md:508` | The argument over spectra now covers both compositions, by [RamziLocallyRigid] Examples 4.12 and 4.45 (`main.tex:1091–1098,1385–1392`). |
| `DModules/ULA.toml:6` | The delta-module argument correctly disproves local rigidity. See [RaskinCPSI] Example B.4.3 and Proposition B.5.1 (`cpsi.tex:2930,2940–2963`). |
| `Sheaves/PassableBaseChange.toml:6–8` | The proof supplies continuity and linearity before tensoring the adjunction. The dependency is present. See [GRQCoh] Lemma 3.4.4 and Proposition 3.5.3 (`QCohBook.tex:1105–1113,1129–1144`). |
| `Sheaves/OneAffineness.toml:6–7` | The size qualification and the direct dependency on `Derived.IsAccessible` are correct. See [OneAffineness] Lemma 3.1.4 (`oneaffine.tex:1496–1514`). |
| `GLCinLean.lean:145–149`, `Counterexamples/OneAffineness.toml:6–7` | The general repair now requires both monoidal duals. The symmetric specialization and the direct dependency on the product example are correct. See [OneAffineness] §D.1.3 (`oneaffine.tex:6742–6744`) and [RaskinCPSI] §6.15 (`cpsi.tex:1850,2808`). |

## Read-only checks

I checked `8455eb1...9b80079` and the changes of `fc46a70`. The plan has 381 nodes, 1,411 dependency edges and 214 modules. There is no unresolved dependency, node cycle, module cycle or roadmap dependency on a local node.

The existing tracker executable with `--no-check` reported no lint errors and only 61 superseded statement fields. The repository cycle check and `git diff --check` passed. The available Tau Ceti scan matches local `origin/main` at `0c107738cf41dbb01542771565f7d1bd4499418c`.

The branch adds no Lean declaration, so no blind reading is required. I ran no build and changed no file.