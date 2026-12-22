# Verdict — Three open objections

I do not yet agree to the merge of `65ec687`.

| Round 1 | Verdict | Finding |
|---|---|---|
| 1 | **Mismatch** | The linearity theorem is true. The new assertion that both hypotheses are independently necessary is false. |
| 2 | **Agree** | The roadmap justifies keeping relative duality with RefinedTraceMethods. |
| 3 | **Agree** | The requested dependencies and the compact-generation argument have been supplied. |
| 4 | **Mismatch** | The extension to quasi-compact quasi-separated derived schemes is mathematically sound. Its dependencies omit the definition of a general derived scheme. |
| 5 | **Mismatch** | The owner's decision justifies omitting separate examples for each base. The plan still has no failing example for dualizability itself. |
| 6 | **Agree** | The source error and its counterexample are correctly identified and recorded. |

Paths beginning with `Sheaves/`, `DModules/`, `Derived/` and `Ran/` below are relative to `plans/GLCinLean/AlgebraicGeometry/`.

## Open objections

### 1. The hypotheses of linearity

**Files.** `plans/Roadmap/EnhancedDerivedSheaves/Rigid.toml:6,13–15`, `docs/worker-targets/targets.md:350`, `docs/blueprint-providers.md:509`.

**Agree** with the passage to local rigidity and the sufficient condition in the theorem. [RamziLocallyRigid] Definition 4.5, Propositions 4.11 and 4.18 and Observation 4.51 (`main.tex:1035–1037,1082–1089,1161–1172,1417–1420`) support it.

**Mismatch** with “both hypotheses are needed” and “Check for the first”.

In the stable categories of `Dualizable.toml:6`, invertibility of all the base mates already implies continuity of \(G\).

For any small set \(I\), take \(v=\bigoplus_I1_V\). By naturality and compatibility with the unit, the mate at \(u(v),n\) is the coproduct comparison
\[
\bigoplus_I G(n)\longrightarrow G\left(\bigoplus_I n\right).
\]
Every family \((n_i)_{i\in I}\) is a retract of the constant family with value \(n=\bigoplus_i n_i\), using the inclusions and projections. Its coproduct comparison is therefore a retract of an equivalence. Thus \(G\) preserves all small coproducts. It is exact because it is a right adjoint between stable categories, so it preserves all small colimits.

See [OneAffineness] §0.5.3 (`oneaffine.tex:665–676`) and the [EnhancedDerivedSheaves exactness and coproducts target](https://github.com/TauCetiProject/TauCetiRoadmap/blob/8c9484b1fba15fad1f1d86c9c107200621e78e59/TauCetiRoadmap/EnhancedDerivedSheaves/README.md#L1175).

In the example with \(W=\bigoplus_{\mathbb N}k\), the failed comparison \(\beta(W,k)\) is itself one of the base mates. The example violates both hypotheses. The graded example correctly shows that continuity alone does not suffice over arbitrary \(V\).

The summary at `Rigid.toml:6` also still describes the general theorem as saying that a continuous right adjoint of a linear functor is linear. The graded example refutes this summary.

**Replacement for the theorem and the two notes.**

> Let A be symmetric monoidal and locally rigid over V. Let F be a continuous A-linear functor with underlying right adjoint G. If the canonical mates β(u(v), n) are equivalences for all v in V and n in N, then G preserves small colimits and β(a, n) is an equivalence for every a in A and n in N. Over Vect_k the condition on the base mates is equivalent to continuity of G.

Include the coproduct argument above before applying Proposition 4.18. Retain the two examples with these descriptions.

> The infinite-dimensional vector space shows why the corollary over Vect_k requires continuity. The graded example shows why continuity alone does not suffice over a general base.

Write the grading shift as \(F(x)_0=0\) and \(F(x)_{i+1}=x_i\). This avoids evaluating \(x_{i-1}\) at zero.

### 4. Formal completion and the derived-scheme prerequisite

**Files.** `Sheaves/FormalCompletion.toml:6–8,18–22`, `Derived/Stack.toml:4–7`.

**Agree** with the mathematical extension, including the quasi-compact quasi-separated case.

[DGIndschemes] §6.6.1 and Proposition 7.1.3 (`IndSchemestext.tex:5893–5902,6505–6518,6542–6567`) require a quasi-compact quasi-separated closed subset represented by a closed subscheme whose ideal is locally finitely generated.

For a quasi-compact quasi-separated scheme \(S\), the closed subset \(T\) is quasi-compact and quasi-separated. Local finite equations imply that the complementary immersion is quasi-compact. The comparison is Zariski-local, as the proof at line 6567 says.

One can also obtain the single closed subscheme in the source's hypothesis. On the classical truncation of \(S\), write the radical ideal of \(T\) as the directed union of its quasi-coherent subideals of finite type by [Stacks Project, Lemma 28.23.3](https://stacks.math.columbia.edu/tag/01PG). Quasi-compactness of the complement gives one such subideal with zero set \(T\).

The categorical argument works for arbitrary \(D\). The support inclusion and its continuous right adjoint, given by the fibre of \(\mathrm{Id}\to j_*j^*\), form a linear adjunction. Tensoring the localization sequence over \(\mathrm{QCoh}(S)\) with \(D\) gives the required kernel. The support inclusion corresponds to the **left** adjoint of pullback to the completion. The ordinary right adjoint of that pullback need not be continuous.

The references are [DGIndschemes] §7.1.6 (`IndSchemestext.tex:6670–6695`), [GRQCoh] Proposition 2.2.2 and Lemma 3.2.4 (`QCohBook.tex:646–648,973–984`) and [OneAffineness] §4.1.1, Propositions 4.1.3 and 4.1.5 and Lemma 4.1.6 (`oneaffine.tex:1851–1862,1871–1885,1898–1915,1922–1948`).

**Mismatch in the dependencies.** Neither `Sheaves.formalCompletion_moduleSupport` nor `Sheaves.qcoh_formalCompletion_localization` reaches `Derived.IsArtinStack`. This is where the plan puts general derived schemes, as the \((-1)\)-Artin stacks. `Sheaves/Passable.toml:6–7` explicitly uses that node for the same notion.

`Derived.schemePrestack` supplies the prestack of a classical scheme. `Derived.affineScheme` supplies derived affines. Neither supplies the general derived schemes in the extended statement.

**Replacement.** Add `GLCinLean.Derived.IsArtinStack` to `deps` at `Sheaves/FormalCompletion.toml:7`. This supplies the prerequisite to both localization and module support. At line 20, clarify the adjoint by writing

> The support inclusion is the continuous fully faithful left adjoint of pullback to the completion. Its composite with pullback is the fibre of Id → j_*j^*. Tensor the two linear adjunctions and the localization sequence with D over QCoh(S).

No restriction to almost-finite-type schemes is needed.

### 5. A failing example for dualizability

**Files.** `plans/Roadmap/EnhancedDerivedSheaves/Dualizable.toml:6–7`, `plans/GLCinLean/GeometricLanglands/Examples/Categories.toml:1,25–28,39–43`, `STATUS.md:99`.

I agree that the goal does not require a separate pair of examples for each base. I withdraw any requirement for an additional pair specifically over a geometric base.

The remaining objection concerns the single predicate `Infinity.dualizableCategory`. The plan has one positive example and no negative example at any base. The countable product in `Examples.not_isRigid_vectPowNat` is explicitly dualizable.

In particular, `Sheaves/Passable.toml:6–7` uses plain dualizability as its third defining condition, exactly as [OneAffineness] Definition 5.1.2 (`oneaffine.tex:2072–2080`) requires. `Examples/Categories.toml:1` lists dualizability among the properties the statement uses.

`STATUS.md:99` retains the example rules of `prompts/goal-statement.md:14` and `prompts/guide-lean.md:20`. It records an exception for `GrothendieckTopology.IsTorsor`. It records no exception for dualizability.

**Replacement.** To cover even the narrower reading of the owner's decision, add a theorem node `Examples.not_isDualizable_sheavesOnRows` in `Examples/Categories.toml` over \(\mathrm{Vect}_{\mathbb C}\) itself.

> Let X consist of a point ∞ and the pairs of natural numbers. Every pair is isolated. A neighbourhood basis at ∞ consists of ∞ together with all rows of index at least m, for m in ℕ. The presentable stable ℂ-linear category C of sheaves of complexes of complex vector spaces on X is nonzero and is not dualizable over Vect_ℂ.

Here is a proof for the node.

If \(C\) were dualizable, restriction to spectra would make it a retract
\[
C\xrightarrow{F}D\xrightarrow{G}C,\qquad GF\simeq\mathrm{Id},
\]
through continuous functors, of a compactly generated stable category. Use [RamziLocallyRigid] Proposition 4.4 (`main.tex:1023–1029`) and the [EnhancedDerivedSheaves retract comparison](https://github.com/TauCetiProject/TauCetiRoadmap/blob/8c9484b1fba15fad1f1d86c9c107200621e78e59/TauCetiRoadmap/EnhancedDerivedSheaves/README.md#L1768-L1776).

Let \(L\) be the constant sheaf \(\mathbb C\). For each row, \(L\) is the coproduct of its extensions by zero from the complement of that row and from the individual points of the row. Given a compact \(d\) and a map \(d\to F(L)\), compactness and continuity of \(F\) imply that the induced map \(Gd\to L\) vanishes at all but finitely many points of each row.

Its map on the degree-zero stalk at infinity is zero. A nonzero locally constant germ there would be nonzero on every point of every sufficiently late row. But \(F(L)\) is a filtered colimit of compact objects, and \(G\) and the degree-zero stalk preserve filtered colimits. This contradicts \(H^0(L_\infty)=\mathbb C\).

The example needs the sheaf, presentability, compact-generation and dualizability APIs, the restriction-of-scalars theorem and the roadmap's `dualizableRetractComparison`. It supplies one negative example for the predicate at the base the planner identifies as relevant.

## Resolved objections

### 2. Provider of relative duality — Agree

**Files.** `plans/Roadmap/RefinedTraceMethods/RelativeDual.toml:6–8`, `docs/blueprint-providers.md:500,508`, `docs/worker-targets/targets.md:351`.

[RamziLocallyRigid] Propositions 4.4 and 4.17 and Corollary 4.49 (`main.tex:1023–1029,1143–1159,1411–1413`) support the two directions with their distinct hypotheses. [OneAffineness] Proposition D.5.4 (`oneaffine.tex:7076–7099`) supplies the rigid comparison of the underlying duals.

The [RefinedTraceMethods §4.1 target](https://github.com/TauCetiProject/TauCetiRoadmap/blob/8c9484b1fba15fad1f1d86c9c107200621e78e59/TauCetiRoadmap/RefinedTraceMethods/README.md#L1474-L1496) requires the relative duality data and closure of `Catdual_E` under tensor product over a symmetric rigid \(E\). The [two §7.3 targets](https://github.com/TauCetiProject/TauCetiRoadmap/blob/8c9484b1fba15fad1f1d86c9c107200621e78e59/TauCetiRoadmap/RefinedTraceMethods/README.md#L3445-L3472) also require passage from relative duality to an object of `Catdual_E`.

These are specific uses of restriction of scalars. A general proof supplying these constructions at \(V=\mathrm{Sp}\) meets `.lake/packages/TauCeti/AGENTS.md:8–15`. The corollary correctly uses all continuous module functors.

### 3. The requested dependencies — Agree

| File and line | Check |
|---|---|
| `plans/Roadmap/EnhancedDerivedSheaves/Dualizable.toml:6–7` | `Infinity.continuousLinearFunctor` is present. |
| `plans/Roadmap/EnhancedDerivedSheaves/Rigid.toml:6–7` | `Infinity.rightAdjoint_continuous` is present. The compact-generation criterion follows from [RamziLocallyRigid] Examples 4.6 and 4.37 (`main.tex:1039–1047,1340–1346`). |
| `Sheaves/PassableRigid.toml:6–8` | The general statement, schematic direct image and AnalyticStacks attribution are correct. See [GRQCoh] Proposition 3.4.2 (`QCohBook.tex:1085–1103`) and [DG2] Corollary 4.3.8 (`Finiteness.tex:4109–4117`). |
| `Sheaves/PassableBaseChange.toml:6–8` | The new direct-image and monadicity inputs match [GRQCoh] Propositions 3.3.3, 3.3.5 and 3.5.3 (`QCohBook.tex:1038–1077,1129–1144`). The worker prerequisite `categoricalModuleBaseChange` is named. |
| `DModules/ULA.toml:6–8` | The argument with the generators \(\mathrm{Ind}(P)\) is sufficient. See [RaskinCPSI] Propositions B.4.1 and B.5.1 (`cpsi.tex:2916–2927,2940–2955`). |

### 6. Source errors and counterexample — Agree

**Files.** `GLCinLean.lean:131–153,239–244`, `plans/GLCinLean/Counterexamples/OneAffineness.toml:4–8`.

- **False claim.** [OneAffineness] §D.1.3 and the footnote of §0.4.4 (`oneaffine.tex:6742–6744,618–620`) print the claimed equivalence. The continuity requirement on the right adjoint of the unit is in §D.1.1 (`6704–6713`).
- **Counterexample.** The proposed conjunction includes the standing field and category hypotheses, compact generation, both monoidal duals for all compact objects and failure of rigidity. The argument by finite support and perfect components is valid. The unit fails compactness. The input is nonzero and uses no junk value. The root entry names the correct node.
- **First misprint.** [OneAffineness] Proposition D.5.4 (`oneaffine.tex:7077–7079,7084–7099`) prints the dual of \(\mathcal O\) where its proof constructs the dual of \(\mathcal C^l\).
- **Second misprint.** [GRQCoh] Proposition 3.4.2(iii) (`QCohBook.tex:1090,1096–1103,1126`) prints \(Y\) where its proof and §3.5.1 use \(\mathrm{QCoh}(Y)\).

The identifiers and versions agree with `docs/references.bib:145–151,249–255,265–272,500–508` and the corresponding root references.

## Smaller remarks

1. **`RelativeDual.toml:6,8` and `docs/blueprint-providers.md:508`.** The alternative argument starting from spectra leaves the locally rigid case implicit. Example 4.45 concerns rigid composites. Example 4.12 supplies the locally rigid composite (`main.tex:1091–1098,1385–1392`).

   **Replacement.** “Apply (1) and (2) over Sp to the rigid algebra Vect_k. A k-linear category is dualizable over Vect_k exactly when it is dualizable over Sp. Apply this to A and M to obtain (1) over Vect_k. For (2), use composition of locally rigid morphisms, Example 4.12. For (3), use composition of rigid morphisms, Example 4.45, and the dual actions.”

2. **`DModules/ULA.toml:6`.** The revised theorem requires only local rigidity. Failure of rigidity alone no longer explains why the theorem cannot be applied. The existing delta-module argument establishes the stronger failure.

   **Replacement.** “Dmod(S) need not be locally rigid. If Dmod of the affine line were locally rigid, every compact object would have a tensor dual and hence be ULA. The downstream theorem Examples.not_isULA_delta_affineLine disproves this.”

3. **`Sheaves/PassableBaseChange.toml:6–7`.** In the last pushforward comparison, make explicit why the adjunction can be tensored over the base. [GRQCoh] Lemma 3.4.4 (`QCohBook.tex:1105–1113`) gives continuity and the dual description.

   **Replacement.** “The direct image is continuous by Lemma 3.4.4 and linear over QCoh of the target by Infinity.rightAdjoint_linear. Tensor this adjunction with QCoh of the new base.” Add `GLCinLean.Infinity.rightAdjoint_linear` to `deps` for this proof.

4. **`Sheaves/OneAffineness.toml:6–7`.** The small-presentation argument is correct. Replace “is not small” with “need not be small”. Add `GLCinLean.Derived.IsAccessible` as a direct dependency for the explicit uses of (1) and (3). It is already reachable.

5. **`GLCinLean.lean:144–146` and `Counterexamples/OneAffineness.toml:6–7`.** In the repair for general monoidal categories, write “every compact object has both a left and a right monoidal dual”. [RaskinCPSI] §6.15 uses the symmetric case (`cpsi.tex:1850,2808`). Add `GLCinLean.Examples.isPresentable_vectPowNat` directly to `deps` because it defines the product and the objects \(e_m\). It is already reachable.

## Remaining changes and read-only checks

**Agree** with the other round-1 corrections.

- `docs/worker-targets/targets.md:349–350` identifies the fully faithful right adjoint and the relevant prerequisites.
- `Ran/CollisionCategoryTensor.toml:6–8` handles the empty set and supplies the relative bar argument. See [RaskinCPSI] Lemma A.2.1 and Appendix A.3 (`cpsi.tex:2793–2817`) and [OneAffineness] Proposition D.4.3 (`oneaffine.tex:6961–6979`).
- `PassableRigid.toml:6` and `RelativeDual.toml:6` list `Sheaves.sheafOfCategories`.
- `Sheaves/OneAffineness.toml:15` correctly cites [OneAffineness] §A.2.3 (`oneaffine.tex:6238–6251`).

I checked `80abefd..65ec687`. The graph has 379 nodes, 1,400 dependency edges and 213 modules. There is no unresolved dependency, node cycle, module cycle or roadmap dependency on a local node. The proposed additions also pass these checks in memory.

Tracker lint reported no errors and only the existing superseded statement fields. The repository cycle check passed. The upstream-name check confirmed all 1,193 declaration/module pairs. The available Tau Ceti main index matches `98f1a4b6f14194fa5087ba2ed66ce3289eb99fd0`.

The commit adds no Lean declaration, so no blind reading or new declaration signature check is required. I ran no build and changed no file.

I checked the converted passages against :codex-file-citation{path="/Users/why/Documents/Projects/GLCinLean/references/papers/GRQCoh-2016-01-08/QCohBook.pdf" purpose="source"} and :codex-file-citation{path="/Users/why/Documents/Projects/GLCinLean/references/papers/RaskinCPSI-2018-09-05/cpsi.pdf" purpose="source"}.