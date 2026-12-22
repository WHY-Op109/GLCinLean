# Check of `4d1f1b6` (branch `change/rigid-duality`, parent `6828acc`)

## Verdict

I agree with the change. No item is a *mismatch* or *unsure*. The corrected statements are true, they match the sources, the two providers are right, and the plan has no cycle. Three passages of the new text say more than is true or leave out a fact, and they need a correction before the merge (findings 1 to 3). Findings 4 to 6 are smaller. The branch merges cleanly with `main`.

The change has no Lean code, so there is no blind reading and no `search-decls.py sig` result. I changed no file.

## Findings

All paths are under ``.

**1. The list of differences from the roadmap target leaves out the converse direction.** `plans/Roadmap/RefinedTraceMethods/RelativeDual.toml:6`, with `docs/blueprint-providers.md:500` and `:508`, and `docs/worker-targets/targets.md:348`.
- Reason. RefinedTraceMethods §4.1 (TauCetiRoadmap `main` `facbd49`, `README.md:1476–1496`) takes a module category that is dualizable over Sp and constructs its dual over the rigid base E. It does not state that a module category that is dualizable over E is dualizable over Sp. The node states both directions. Point (a) of the `desc` also uses the missing direction: "A k-linear category is dualizable over Vect_k exactly when it is dualizable over Sp, by the theorem for Vect_k over Sp". Every use in `plans/` starts from dualizability over Vect_k, so every use passes through this direction.
- Replacement in the `desc`: "differ in three points" becomes "differ in four points", and after (c) add: "(d) The converse. The target gives the dual over E of a module category that is dualizable over Sp. It does not state that a module category that is dualizable over E is dualizable over Sp. This node states both directions, and (a) uses the converse for Vect_k over Sp. Its proof is the first part of the proof above ([OneAffineness] Proposition D.5.4; Ramzi, arXiv:2410.21524v2, Corollary 4.49)."
- `docs/blueprint-providers.md:508`: "lists the four differences: the base Vect_k, the continuity of the action, limits of all module categories, and the converse direction". Line 500: add "and the converse direction". `targets.md:348`: after "an action whose right adjoint is continuous" add ", and only for a module category that is dualizable over the spectra; it does not state the converse".
- Also: the node is stated for a general base V, and its `source` covers only V = Vect_k. Ramzi Proposition 4.17 (dualizable over V implies dualizable over a locally rigid W) and Corollary 4.49 cover a general V. Add them to the `source`.

**2. A sentence of `DModules.IsULA` claims more than its reason proves.** `plans/GLCinLean/AlgebraicGeometry/DModules/ULA.toml:6`.
- Text: "It does not follow from continuity, because Dmod(S) is not rigid in general: …".
- Reason. That Dmod(S) is not rigid shows only that `Infinity.rightAdjoint_linear` does not apply. It does not show that some continuous right adjoint fails to be linear. For C = Dmod(S) with S smooth, continuity of Hom(F, −) already forces F to be ULA, so no counterexample has this form. The argument about the delta module is correct.
- Replacement: "Infinity.rightAdjoint_linear does not give it from continuity, because Dmod(S) is not rigid in general: …", and delete the later sentence "So Infinity.rightAdjoint_linear does not apply to the base Dmod(S)."

**3. The proof of `Sheaves.passable_tensorBaseChange` applies "preserves small limits" to a limit that is not small.** `plans/GLCinLean/AlgebraicGeometry/Sheaves/PassableBaseChange.toml:6`.
- Text: "QCoh(Y2) is the limit of the categories QCoh(S) over the affine derived schemes S → Y2, so the claim reduces to Y2 = S affine."
- Reason. By `Sheaves.QCoh` this limit is over all points of Y2, in the universe u + 1. The corollary of `Infinity.dualizableModule_iff_of_rigid` is stated for small limits. The node already has the accessibility hypothesis that repairs this, as `Sheaves.externalProduct_isEquivalence_of_dualizable` does.
- Replacement: "Y2 is a small colimit of affine derived schemes S_i (Derived.IsAccessible (1)). So QCoh(Y2) is the limit of the QCoh(S_i), and QCoh(Y1 ×_Y Y2) is the limit of the QCoh(Y1 ×_Y S_i), because base change along Y1 → Y preserves colimits of prestacks (Sheaves.QCoh (d)). Both limits are small, so the claim reduces to Y2 = S affine."
- The new sentence of `Sheaves.oneAffine_baseChangeAndCompletion` (`…/Sheaves/OneAffineness.toml`, "preserves limits") has the same point for the limit of [OneAffineness] Lemma 3.1.4.

**4. One use of [OneAffineness] Lemma 1.4.7 still has no node.** `plans/GLCinLean/AlgebraicGeometry/Sheaves/Categories.toml:6` (`Sheaves.sheafOfCategories`).
- Reason. [OneAffineness] §1.1.5 (`oneaffine.tex:838–850`) proves with Lemma 1.4.7 that limits of sheaves of categories are computed at each affine scheme. [RaskinCPSI] Lemma 6.16.2 (`cpsi.tex:1860`) needs this, through one-affineness, for "scalar extension from Dmod(X^I) to QCoh(X^I) commutes with limits". `Ran.collisionCategory_isULAModuleCategory` and `Ran.Representations.equivCollisionLimit` use that step. No node states it. The order of work is safe, because both nodes reach `Infinity.dualizableModule_iff_of_rigid` through `Sheaves.qcSeparatedScheme_oneAffine`.
- Replacement: add to `Sheaves.sheafOfCategories` "With: the limits of sheaves of categories are computed at each affine S → Y, because for a map S₁ → S₂ of affine derived schemes the functor QCoh(S₁) ⊗_{QCoh(S₂)} − preserves limits ([OneAffineness] §1.1.5, by Lemma 1.4.7: Sheaves.qcoh_rigid_of_passable and Infinity.dualizableModule_iff_of_rigid).", with these two `deps`. I checked that they close no cycle. This can also wait until the work reaches the node.

**5. The paper of Ramzi is not in `docs/references.bib`.** `plans/Roadmap/EnhancedDerivedSheaves/Rigid.toml:13`, `docs/worker-targets/targets.md:347`.
- Reason. It is the first paper that the plan cites without a key. The identifier and the numbers are correct. Its TeX is not in `references/papers/`; I fetched it into `/private/tmp/claude-501/s/042085639092/scratchpad/ramzi/main.tex`.
- Replacement: add an entry (for example `RamziLocallyRigid`, `arXiv:2410.21524v2`) to `docs/references.bib` and a row to `docs/papers.md`, and cite it by the key.

**6. Small points.**
- `…/Sheaves/PassableRigid.toml:6`: "whose hypotheses are conditions (1) and (2) of Sheaves.passable" should read "whose hypotheses follow from conditions (1) and (2)". Proposition 3.4.2 asks only for a schematic quasi-compact diagonal (`QCohBook.tex:1085`).
- `…/Ran/CollisionCategoryTensor.toml:7`: the text applies `Sheaves.qcoh_rigid_of_passable` to X^I, so add `GLCinLean.Sheaves.qcqsScheme_passable` to `deps`, as `DModules.IsULA` has it. It is reachable today through `Sheaves.qcSeparatedScheme_oneAffine`.
- `…/Sheaves/OneAffineness.toml:13`: "Appendix A Step 2" is §A.2.3, the Step 2 of §A.2 (`oneaffine.tex:6238–6247`); §A.1 also has a Step 2.
- `plans/Roadmap/EnhancedDerivedSheaves/Dualizable.toml:6`: "Dmod(X^I), which is not rigid" holds for a nonempty I.
- Optional: `Infinity.dualizableModule_iff_of_rigid` does not use the condition on the unit. The direction from V to A holds for a locally rigid A (Ramzi Proposition 4.17). `Infinity.rightAdjoint_linear` already says this about itself.

## The seven points

**1. The corrected statement, its counterexample, and the numbers in Ramzi: confirmed.**
- I counted the environments of section 4 in the TeX, and checked the result against the arXiv HTML of v2. Proposition 4.18 is `main.tex:1161`, Observation 4.51 is `main.tex:1417`, and its footnote is on line 1418. Proposition 4.17 is line 1143, Corollary 4.49 line 1411, Example 4.12 line 1091.
- Proposition 4.18: over a locally rigid W, a W-linear functor that is an internal left adjoint over V is one over W. This is the node's statement: G preserves small colimits and β(v, n) is an equivalence for v in V. The footnote of 4.51 uses it without naming it.
- The counterexample is right: the image of ⊕_ℕ Hom(W, k) → Hom(W, W) holds only maps of finite rank. The reduction for V = Vect_k and the case of tensor duals are right. [GLC1] §1.4.5 has the order that the node says (`functor.tex:1727–1729`).

**2. `Infinity.dualizableModule_iff_of_rigid`: true as stated; the provider is right.**
- For V = Vect_k it is [OneAffineness] Lemma 1.4.7 and Proposition D.5.4 (`oneaffine.tex:1045`, `7077–7099`). The proof in the `desc` follows D.5.4, D.4.3, D.4.5 and D.4.9. The corollary on limits is right.
- Hypotheses: "symmetric monoidal" is a restriction to the plan's uses. "Rigid" is that of both sources; see the optional point of finding 6.
- RefinedTraceMethods §4.1 covers the construction. The differences (a), (b) and (c) are stated truly, and a fourth is missing (finding 1). The roadmap's check "D∞(R) is rigid" supports (a) (`EnhancedDerivedSheaves/README.md:1798`).
- By "Sources of code", §4.1 is the right provider. It is the only section on TauCetiRoadmap `main` that states the dual of a module over a rigid base. E5:presentability.4 defines rigidity over a base and has no such clause. A copy here would compete with the roadmap.

**3. The two QCoh theorems: agree.**
- `Sheaves.qcoh_rigid_of_passable` matches [GRQCoh] Proposition 3.4.2 and §3.5.1 (`QCohBook.tex:1085–1103`, `1126`), [OneAffineness] Proposition 5.1.7 and Lemma B.2.3, and [DG2] Corollary 4.3.8. The three steps (a), (b), (c) are right, and so is the example for condition (2). Accessibility is needed for the dependency on the external product.
- `Sheaves.passable_tensorBaseChange` matches Proposition 3.5.3 (`QCohBook.tex:1130–1144`) and [OneAffineness] Proposition B.2.2, apart from finding 3.
- Uses: the only new hypothesis is accessibility. `Sheaves.qcSeparatedScheme_oneAffine` has it. The three users in `plans-proof/` do not name it yet.

**4. `DModules.IsULA`: agree, apart from finding 2.** The argument follows [RaskinCPSI] Propositions B.4.1, B.4.4 and B.5.1 (`cpsi.tex:2916`, `2932`, `2940–2963`). The node proves the continuity that the source's "this follows from rigidity of QCoh(S)" needs. The meaning of the definition is unchanged.

**5. Dependencies: complete apart from finding 4; no cycle.**
- `tools/check-repo.py cycles` and my own check of the graph find no cycle, no missing node in `plans/`, and no roadmap node that depends on a node written here. The tracker's `lint --no-check` (the built binary, from its cache) gives no error.
- No node of `plans/` or `plans-proof/` uses the false statement or the lost clause. `Langlands.coarse` and `Infinity.moduleOverMonoidalLocalization` take continuity as given.
- Two notes for later in `plans-proof/`: `Hecke.unitalIndependentRepresentations_rigid` uses the true form without a dependency on `Infinity.rightAdjoint_linear`. `SemiInfinite.parabolicInduction_factorization` uses rigidity of a monoidal category that is not symmetric, a case the node does not cover.

**6. The three notes in `targets.md` (lines 346–348): they say only true things.** The third is incomplete (finding 1). All three are under "Notes (not targets)", and the ids are unique.

**7. Merge: clean.** `main` moved during the check. `git merge-tree --write-tree main 4d1f1b6` at `main` = `546da24` exits 0 with tree `ac995a5`. That tree differs from `main` in exactly the 11 files of the commit. Its plan has 378 nodes in `plans/`, no missing dependency and no cycle.

## Other results of `prompts/task-check.md`

- **Verdicts.** `Infinity.rightAdjoint_linear`, `Infinity.dualizableCategory`, `Infinity.rigidMonoidalCategory`, `Infinity.dualizableModule_iff_of_rigid`, `Sheaves.qcoh_rigid_of_passable`, `Sheaves.passable_tensorBaseChange`, `DModules.IsULA`, `Sheaves.qcSeparatedScheme_oneAffine`, `Sheaves.oneAffine_baseChangeAndCompletion`, `Ran.collisionCategory_tensorLimitComparison_isEquivalence` and `Sheaves.passable`: *agree*, with the corrections above.
- **Numbers.** All new numbers match the TeX: [OneAffineness] Lemma 1.4.7, Corollary 1.4.8, Lemma 3.1.4, Definition 5.1.2, Propositions 5.1.3 and 5.1.7, B.2.2, Lemma B.2.3, §D.1.2, D.2.2, D.2.4, D.4.3, D.4.5, §D.5.1, Remark D.5.2, D.5.4; [DG2] §§4.1.1–4.1.3, Remark 4.1.2, Lemma 4.3.3, Corollary 4.3.8; [GRQCoh] 2.2.2, 3.2.4, 3.3.3, 3.3.5, 3.4.2, 3.5.3; [AGKRRV] §0.9.6.
- **Upstream.** `tools/check-upstream-names.py`: 1187 pairs, 0 not confirmed. The scan of Tau Ceti `main` (`98f1a4b6f141`) has no declaration on rigid or dualizable presentable quasicategories or on linear right adjoints.
- **Examples.** Rigidity has a holding and a failing example. Dualizability has only a holding one (`Examples.isDualizable_vectPowNat`); this was so before the change.
- **Errors in papers.** None. The false statement was the plan's, so `GLCinLean.lean` needs no entry.
- **Not done.** I did not run `tools/check.sh` or `lake exe tracker lint` with a refresh, because both can build. `STATUS.md` still lists the two items under "Handoff"; the session records the decision at the merge.
