# Verdict — Open objections

I do not yet agree to the merge of `80abefd`. The two main mathematical corrections are sound. The separation of dualizability, rigidity and relative dualizability removes the original cycle. The corrected right-adjoint theorem suffices for the proof of ULA.

I have six open objections.

| No. | Verdict | Finding |
|---|---|---|
| 1 | Mismatch | The generality of the right-adjoint theorem and its description in `blueprint-providers.md` differ. The latter is false over a general base. |
| 2 | Unsure | RefinedTraceMethods §4.1 supplies part of the relative-duality theorem. The proposed provider for the full theorem needs justification. |
| 3 | Mismatch | The dependencies of dualizability, rigidity, passable rigidity and tensor base change omit existing prerequisites. |
| 4 | Mismatch | The formal-completion argument uses a support theorem outside its stated hypotheses. |
| 5 | Mismatch | The plan has no negative example for the extended relative-dualizability predicate. |
| 6 | Mismatch | The compact-generation criterion corrects a false claim in a newly cited source without recording the error. |

I formed these conclusions before reading `notes/checks/rigid-duality-check-1.md`. That report checks `4d1f1b6`. Its principal corrections are present at `80abefd`.

## Open objections

### 1. Generality and hypotheses of linearity

**Files.** `plans/Roadmap/EnhancedDerivedSheaves/Rigid.toml:6–8,13–15`, `docs/blueprint-providers.md:509`, `docs/worker-targets/targets.md:350`.

The theorem at line 13 is true, understanding the hypothesis on β to quantify over every \(v\in V\) and \(n\in N\), with \(v\) acting through the unit \(u:V\to A\).

[RamziLocallyRigid] Definition 4.5, Propositions 4.11 and 4.18 and Definition 4.36 (`main.tex:1035–1037,1082–1089,1161–1172,1337–1339`) distinguish local rigidity from rigidity. The theorem needs only local rigidity. The node itself acknowledges that the condition on the unit is unused. `prompts/guide-lean.md:21` asks for the general result first.

The provider note at line 509 omits the condition on the base mates. This is a substantive omission. Take \(V=A\) to be the category of nonnegatively graded complexes of complex vector spaces with convolution. It is rigid over itself. Tensoring with the object \(\mathbb C\) in grading one raises the grading by one and is \(A\)-linear. Its right adjoint drops grading zero and shifts down. This right adjoint preserves colimits. It sends the unit to zero and the object in grading one to the unit, so it cannot be \(A\)-linear.

**Replacement for `Rigid.toml`.**

> A is locally rigid over V when A is dualizable over V and multiplication has a continuous bilinear right adjoint. It is rigid when in addition the right adjoint of the unit is continuous and V-linear. For a locally rigid symmetric monoidal A over V, let F be a continuous A-linear functor with underlying right adjoint G. If G preserves small colimits and the canonical mates β(u(v), n) are equivalences for all v in V and n in N, then β(a, n) is an equivalence for every a in A and n in N. Over Vect_k the condition on the base mates follows from continuity.

Keep the rigid case as a corollary. In the worker note, specify the canonical mates, so that the hypothesis gives an adjunction over \(V\).

**Replacement for `blueprint-providers.md:509`.**

> Over a locally rigid A over V, an A-linear functor that is an internal left adjoint over V is an internal left adjoint over A. Over Vect_k, continuity of the underlying right adjoint suffices. The general step is a prerequisite for the proof of `rigidRightAdjointLinearity` in [RamziLocallyRigid] Observation 4.51.

The existing infinite-dimensional-vector-space check is correct. [GLC1] §1.4.5 (`functor.tex:1721–1729`) proves continuity first. The subscript misprint is already recorded in `GLCinLean.lean:198–203`. The [E5 target](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/EnhancedDerivedSheaves/README.md#L1792-L1802) and [Ramzi's argument](https://arxiv.org/html/2410.21524v2#S4) support this provider for the general step.

### 2. Provider of the relative-duality comparison

**Files.** `plans/Roadmap/RefinedTraceMethods/RelativeDual.toml:6–8`, `docs/blueprint-providers.md:500,508`, `docs/worker-targets/targets.md:351`.

**Agree** with the theorem, including the identification of the underlying dual and the corollary on small limits.

[OneAffineness] Lemma 1.4.7, Corollary 1.4.8, Proposition D.4.3, Corollary D.4.5 and Proposition D.5.4 (`oneaffine.tex:1045–1049,1055–1066,6961–6979,6995–6998,7076–7099`) give the comparison over the field. The twist in D.4.3 disappears in the symmetric case.

[RamziLocallyRigid] Proposition **4.4** (`main.tex:1023–1029`) is the direct reference for restriction of scalars preserving dualizability. It requires only dualizability of \(A\) over \(V\). Proposition 4.17 (`main.tex:1143–1159`) gives the other direction under local rigidity. Corollary 4.49 (`main.tex:1411–1413`) describes the resulting adjunction on categories of dualizable modules.

**Unsure** about assigning the entire theorem to the [RefinedTraceMethods target](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/RefinedTraceMethods/README.md#L1476-L1497). It starts with absolute dualizability over spectra and a strongly continuous action. It constructs the relative dual. The target does not require the converse. The argument in point (a) of the node also covers specifically \(V=\mathrm{Vect}_k\), although the node quantifies over general \(V\).

Explaining these differences is useful. Saying that the pull request settles all of them does not establish roadmap coverage. Tau Ceti's `AGENTS.md:8–15` requires a target or a prerequisite of a specific target.

**Replacement.**

> RefinedTraceMethods §4.1 supplies the construction of the relative dual from absolute duality over Sp and a strongly continuous action. For symmetric A it supplies the duality data in the category of A-modules. Derive preservation of small limits there from Infinity.dualizableCategory (3). Restriction of scalars preserves dualizability when A is dualizable over V ([RamziLocallyRigid] Proposition 4.4). Promotion from V to A holds for locally rigid A (Proposition 4.17). For Vect_k over Sp use these comparisons and Example 4.45. The formula using the right adjoint of the unit assumes rigidity.

Identify the roadmap target that needs the general restriction-of-scalars comparison, or put that comparison here using the supplied duality constructions. A general proof which actually supplies the named roadmap construction is also a valid route. Update the two provider notes to describe that division.

### 3. Missing dependencies and the provider of QCoh

The following additions have no cycle, either between nodes or between modules. I tested them together in memory.

Paths beginning with `Sheaves/` and `DModules/` below are relative to `plans/GLCinLean/AlgebraicGeometry/`.

| File and line | Replacement in `deps` | Reason |
|---|---|---|
| `plans/Roadmap/EnhancedDerivedSheaves/Dualizable.toml:7` | Add `GLCinLean.Infinity.continuousLinearFunctor` | The ambient category, both duality maps and the functor-category comparison use coherent continuous module functors. |
| `plans/Roadmap/EnhancedDerivedSheaves/Rigid.toml:7` | Add `GLCinLean.Infinity.rightAdjoint_continuous` | The compact-generation proof establishes continuity of the right adjoint of multiplication using preservation of compact generators. |
| `Sheaves/PassableRigid.toml:7` | Add `GLCinLean.Sheaves.properPerfectPushforward` | This existing node supplies continuous schematic direct image and base change. |
| `Sheaves/PassableBaseChange.toml:7` | Add `GLCinLean.Infinity.barrBeckLurie` | The cited quasi-affine module comparison uses monadicity. |
| `DModules/ULA.toml:7` | Add `GLCinLean.DModules.qcaDMod_compactlyGenerated`, or supply the short argument below | The first continuity argument requires compact generation of Dmod(S) itself. |

None of these prerequisites is currently reachable from the corresponding node.

**Passable rigidity.** [GRQCoh] Proposition 2.2.2, Lemma 3.2.4 and Proposition 3.4.2 (`QCohBook.tex:646–648,973–984,1085–1103`) justify the argument. [DG2] Corollary 4.3.8 (`Finiteness.tex:4109–4117`) makes quasi-separatedness explicit. `Sheaves/ProperPushforward.toml:6` already uses the convention that the affine-test fibres are quasi-compact and quasi-separated.

The provider sentence at `PassableRigid.toml:6` is false about QCoh itself. `plans/Roadmap/AnalyticStacks/QCoh.toml:1–7` assigns it to AnalyticStacks, as does `docs/blueprint-providers.md:485`.

**Replacement.**

> First prove rigidity for accessible Y with schematic diagonal having quasi-compact quasi-separated affine-test fibres, compact O_Y and dualizable QCoh(Y). Apply Sheaves.properPerfectPushforward to the diagonal and prove its projection formula by affine base change. Passability implies the hypotheses because the affine-test fibres of the diagonal are quasi-affine and quasi-compact. Provider here for the rigidity theorem, using Sheaves.QCoh of AnalyticStacks §§1.1–1.2.

Splitting the schematic direct-image part from proper perfect pushforward would also serve.

**Tensor base change.** [GRQCoh] Proposition 3.3.3 explicitly invokes Barr–Beck–Lurie (`QCohBook.tex:1038–1054`, especially line 1046). Proposition 3.3.5 then uses categorical module base change and base change of the algebra (`1057–1077`).

**Replacement for the end of `PassableBaseChange.toml:6`.**

> For the quasi-compact quasi-affine map f, schematic base change reduces conservativity of f_* to the affine target case. The projection formula identifies f_*f^* with tensoring by f_*O. Apply Infinity.barrBeckLurie and E5:presentability.2 `categoricalModuleBaseChange`, followed by base change of f_*O. For a map between accessible passable prestacks, prove continuity of direct image by [GRQCoh] Lemma 3.4.4 and identify its base changes by the tensor comparison.

The module comparison is an explicit [E5 target](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/EnhancedDerivedSheaves/README.md#L1696-L1699).

**ULA.** The shorter replacement follows [RaskinCPSI] Proposition B.4.1 (`cpsi.tex:2916–2917`).

> The objects Ind(P), for perfect generators P of QCoh(S), are compact because Oblv preserves colimits. They generate Dmod(S) because Oblv is conservative.

If the delta example is to be proved in the definition's module as stated, add `DModules.deRhamPushforward` too. Otherwise refer to the existing example in `Examples/DModules.toml:39–43` as a downstream proof.

Update the waiting prerequisites in `docs/worker-targets/targets.md:349–350` to reflect the corresponding roadmap dependencies, including `right-adjoint-preserves-coproducts`.

### 4. Formal completion and affine tests

**Files.** `Sheaves/OneAffineness.toml:6–8`, `Sheaves/FormalCompletion.toml:18–22`.

The completion theorem is correct. Its proposed support input covers only almost-finite-type schemes. [OneAffineness] Theorem 2.3.1 and Proposition 4.2.2 (`oneaffine.tex:1251–1255,1851–1862,1898–1915,1966–1985`) require arbitrary derived affine tests with quasi-compact complementary open immersion.

Accessibility does not imply almost finite type. For example, take the affine scheme of the polynomial algebra on countably many variables over \(\mathbb C\), with closed subset \(V(x_1)\).

**Replacement for `FormalCompletion.toml:20`.**

> For every derived affine scheme S and closed subset T with quasi-compact complementary open immersion j, identify the kernel of restriction of a QCoh(S)-module category to the open with extension of scalars to the completion. Use Sheaves.qcoh_formalCompletion_localization and the continuous linear direct image j_*. Extend to quasi-compact quasi-separated schemes under the corresponding local finite-equation hypothesis. Retain the almost-finite-type case.

Add the schematic direct-image input there. In `OneAffineness.toml:6`, specify that the complementary **immersion** is quasi-compact.

Also replace “the limit ... over the affine derived schemes ... is a small limit” with “compute this limit using a small presentation of the fibre product by affine derived schemes”. The category of all affine tests can still be large.

### 5. A negative example for relative dualizability

**Files.** `plans/Roadmap/EnhancedDerivedSheaves/Dualizable.toml:6`, `plans/GLCinLean/GeometricLanglands/Examples/Categories.toml:25–43`.

`Examples.isDualizable_vectPowNat` proves the positive case. `Examples.not_isRigid_vectPowNat` concerns a different predicate. The product category in that example is dualizable.

`prompts/guide-lean.md:20` and `prompts/goal-statement.md:14` require both examples, including for properties supplied by roadmaps.

**Replacement.** Add a theorem node in `Examples/Categories.toml` with the following description.

> Let V be the category of nonnegatively graded complexes over ℂ with convolution, and M = Vect_ℂ with V-action through the symmetric monoidal total direct sum functor. Then M is not dualizable over V. The object e₁ with ℂ in grading one acts as the identity on M. For every continuous V-linear functor H from M to V, every value Y of H satisfies Y ≃ e₁ ⊗ Y. Induction on the grading gives Y = 0. Thus the continuous V-linear functor category from M to V is zero. Dualizability would give M a zero dual, contradicting the triangle identity on the nonzero category M.

This example also explains why the base-mate hypothesis in finding 1 matters.

### 6. The source's compact-generation criterion

**Files.** `plans/Roadmap/EnhancedDerivedSheaves/Rigid.toml:6–8`, `GLCinLean.lean:94–100`, `plans/GLCinLean/GeometricLanglands/Examples/Categories.toml:39–43`.

[OneAffineness] §D.1.3 (`oneaffine.tex:6742–6744`, also `618–620`) asserts that for a compactly generated monoidal DG category, rigidity is equivalent to every compact object admitting both monoidal duals. Its definition in §D.1.1 (`6704–6713`) requires continuity of the right adjoint of the unit.

The reverse implication fails for the product of countably many copies of \(\mathrm{Vect}_{\mathbb C}\) with pointwise tensor. The compact objects have finite support and perfect components, hence both duals. The right adjoint of the unit is the infinite product and fails to preserve coproducts.

The branch's sufficient criterion correctly includes the compact unit. [RamziLocallyRigid] Examples 4.6 and 4.37 (`main.tex:1039–1047,1340–1346`) and [RaskinCPSI] §6.15 (`cpsi.tex:1850`) support the repair.

**Replacement.** Add the following source-error entry and the corresponding theorem node in `plans/GLCinLean/Counterexamples/OneAffineness.toml`, as required by `prompts/guide-lean.md:32–39`.

> [OneAffineness] §D.1.3, a false claim. For a compactly generated monoidal DG category, dualizability on both sides of every compact object implies rigidity.
>
> Problem. The condition does not imply compactness of the tensor unit.
>
> Counterexample. The countable product of Vect_ℂ with pointwise tensor. Its compact objects have finite support and perfect components. Its unit is not compact.
>
> Lean counterexample. `Counterexamples.OneAffineness.compactDuals_not_rigid`.
>
> Repair. Require the unit to be compact as well.

Use `[OneAffineness] arXiv:1306.4304v4, §D.1.3` as the node source. Reuse the existing product examples. Include the forward implication in the rigidity API, since the nonrigidity argument for Dmod uses it.

## Smaller remarks

1. **`docs/worker-targets/targets.md:349`.** Replace “one of them fully faithful” with “one of the two right adjoints fully faithful”. Specify tensor over \(k\) with every presentable \(k\)-linear category. This matches `Gluing.toml:6` and [RaskinCPSI] Lemma A.2.1 (`cpsi.tex:2793–2802`).

2. **`Ran/CollisionCategoryTensor.toml:6–8`.** Add the empty-set base case explicitly. For \(I=\varnothing\), the indexing category has one object up to equivalence and \(X^I=\mathrm{pt}\). For the relative application of the ordinary gluing lemma, add “Compute the tensor over rigid QCoh using the right-adjoint bar totalization of [OneAffineness] Proposition D.4.3. Apply Lemma A.2.1 in each degree and interchange the limits.” This supplies the comparison map for arbitrary \(D\), beyond the comparison of dualizability predicates.

3. **`PassableRigid.toml:6` and `RelativeDual.toml:6`.** Add `Sheaves.sheafOfCategories` to the lists of users. `Categories.toml:7` now directly uses both nodes.

4. **`Sheaves/OneAffineness.toml:15`.** Replace “Appendix A Step 2” with “§A.2.3” (`oneaffine.tex:6238–6251`).

5. **Source misprints.** Under `GLCinLean.lean:94–100`, record that [OneAffineness] Proposition D.5.4 (`oneaffine.tex:7077–7079`) means the module dual of \(\mathcal C^l\), as its proof at `7084–7099` shows. [GRQCoh] Proposition 3.4.2(iii) (`QCohBook.tex:1090`) means the category \(\mathrm{QCoh}(Y)\). The new nodes already use the correct readings.

## Verdicts on the remaining mathematical content

| Item | Verdict and evidence |
|---|---|
| `Dualizable.toml:6–8` | **Same object, different presentation.** [DG2] §§4.1.1–4.1.3 and Lemma 4.3.3 (`Finiteness.tex:3822–3844,3852–3873,4040–4047`). The order of evaluation and coevaluation agrees with Mathlib's `CategoryTheory.ExactPairing`. No rigidity of the base is required. |
| `Rigid.toml:6–8` | **Agree** with the definition, duality formulas and action theorem. [OneAffineness] §§D.1–D.2 (`oneaffine.tex:6704–6733,6761–6769,6838–6840`). Findings 1, 3 and 6 concern generality, prerequisites and source treatment. |
| `DModules/ULA.toml:6–8` | **Agree** with the definition and corrected argument. [RaskinCPSI] B.2.1, B.3.1, B.4.1–4 and B.5.1 (`cpsi.tex:2880–2895,2911–2936,2940–2974`), [Crystals] §3.4.6 and Lemma 3.4.7 (`Crystalstext.tex:2236–2248`). The proof establishes continuity before applying linearity over QCoh(S). B.4.4 retains its linearity hypothesis. |
| `Sheaves/Passable.toml:1–8` | **Agree.** The definition is unchanged. [OneAffineness] Definition 5.1.2 (`oneaffine.tex:2072–2080`). |
| `Sheaves/PassableRigid.toml:6–8` | **Agree** with the theorem and absolute external-product route. [OneAffineness] Proposition 5.1.7 and Lemma B.2.3 (`oneaffine.tex:2115–2117,6391–6412,6439–6457`). |
| `Sheaves/PassableBaseChange.toml:6–8` | **Agree** with the theorem and the small-presentation reduction. [GRQCoh] Proposition 3.5.3 (`QCohBook.tex:1129–1144`). |
| `Sheaves/Categories.toml:6–8` | **Agree.** Affine-wise limits use precisely [OneAffineness] §1.1.5 and Lemma 1.4.7 (`oneaffine.tex:838–850,1045–1049`). |
| `Sheaves/OneAffineness.toml:6–8,13–15` | **Agree** with the two conclusions and separated-scheme argument. [OneAffineness] Lemma 3.1.4, Corollaries 3.2.7–8, Proposition 5.1.3 and §5.3.3 (`oneaffine.tex:1496–1514,1661–1673,2121–2137,2327–2342`). Finding 4 concerns the completion proof. |
| `Ran/CollisionCategoryTensor.toml:6–8` | **Agree** with the statement for every \(D\), and with applying rigidity to QCoh. [RaskinCPSI] §§6.15–6.18 and A.3 (`cpsi.tex:1850,1860–1868,1933–1948,2806–2817`). The missing self-duality proof is already recorded in `GLCinLean.lean:107–110`. |
| `docs/papers.md:49`, `docs/references.bib:500–508` | **Agree.** The Ramzi identifier, version and cited numbering match the pinned source. |

The zero category is dualizable. The empty affine scheme is passable, and the empty power of the curve has rigid D-module category. These cases do not trivialize the main statement. The polynomial-module and countable-product examples distinguish rigidity, and the dualizing and delta modules on the affine line distinguish ULA. I found no dependence on junk values.

## Read-only checks

- Reviewed `git diff 546da24 HEAD` at `80abefd`.
- Tracker lint reported only the existing superseded statement fields. The repository cycle check passed.
- The independent dependency check found no unresolved node, declaration cycle, module cycle or roadmap dependency on a local node. The proposed additional dependencies also pass those checks.
- The upstream-name check confirmed all 1,193 declaration/module pairs. I checked the pinned sources and the available Tau Ceti main index at `98f1a4b6f14194fa5087ba2ed66ce3289eb99fd0`. I found no upstream replacement for the new geometric theorems.
- The branch adds no Lean declarations. No blind reading is required. I ran no build and changed no file.

The converted formulas and diagrams were checked against :codex-file-citation{path="/Users/why/Documents/Projects/GLCinLean/references/papers/GRQCoh-2016-01-08/QCohBook.pdf" purpose="source"} and :codex-file-citation{path="/Users/why/Documents/Projects/GLCinLean/references/papers/RaskinCPSI-2018-09-05/cpsi.pdf" purpose="source"}.