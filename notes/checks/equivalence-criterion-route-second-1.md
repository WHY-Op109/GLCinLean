No agreement

The intrinsic mapping-space criterion is correct and removes the realization comparison from the critical path. I have four objections to `887c8ab`.

## Open objections

1. **Mismatch — releasing a held target.** `docs/worker-targets/README.md:17` instructs the session to remove `held:` after `WAITED`. But `tools/monitor.sh:271–281,431–439` reports each pull request independently, including closure without merger. The new target at `targets.md:24` requires **both** pull requests. I verified with the Worker parser that changing `[~]` to `[ ]` makes it eligible even with `held:` still present.

   **Wording that settles it**

   > On each `WAITED`, check which required results are on Tau Ceti main. Keep `[~]` and `held:` until all prerequisites are present. Keep the outstanding pull requests in the open dependent's `waits for:` clause. If a pull request closes without landing, resolve or replace that wait. Remove `held:` and set `[ ]` when all prerequisites are present, or `[x]` when main already has the statement.

2. **Unsure — the map whose mapping spaces are compared.** `docs/worker-targets/targets.md:282` names only `fromNerve`, then asks for weak homotopy equivalences of right mapping spaces. The comparison must be made **after localization**. For example, over a field, take a complex consisting of \(k[0]\) plus a contractible two-term identity complex. Its identity and its projection onto the first summand followed by inclusion are distinct morphisms in the ordinary nerve and equal in the derived category.

   EnhancedDerivedSheaves E1.3, `README.md:527,537`, specifies the localized nerve. See also [HA Proposition 1.3.5.15](https://www.math.ias.edu/~lurie/papers/HA.pdf#page=127). Tau Ceti already supplies the required factorization and conclusion in `Quasicategory/Localization/Existence.lean:142–153` and `Uniqueness.lean:131–137`.

   **Wording that settles it**

   > Factor `fromNerve = L ≫ q` by `SSet.exists_isLocalization_innerFibration`, with `L` a localization at the quasi-isomorphisms. Prove that `q` induces weak homotopy equivalences of right mapping spaces. Its essential surjectivity follows from that of the composite. Apply `categorical-equivalence-mapping-space-criterion` to `q`, then `SSet.IsLocalization.isCategoricalEquivalence_iff_isLocalization_comp`.

3. **Mismatch — source of the new criterion.** `docs/worker-targets/targets.md:24` cites [Kerodon §4.6.2](https://kerodon.net/tag/01HM), which concerns the universal property of the join. The criterion is [Theorem 4.8.4.1, Tag 01JX](https://kerodon.net/tag/01JX). Its mapping-space condition is [Definition 4.8.3.1, Tag 01JH](https://kerodon.net/tag/01JH), with the comparison to right mapping spaces in [Proposition 4.6.5.10, Tag 01L5](https://kerodon.net/tag/01L5).

   **Wording that settles it**

   > Kerodon Theorem 4.8.4.1, Tag 01JX, Definition 4.8.3.1, Tag 01JH, and Proposition 4.6.5.10, Tag 01L5.

   Also identify `isWeakHomotopyEquivalence_map` as added to `CategoricalEquivalence.lean` by `59138.diff:1–17`. Write `u := f.hom` for the simplicial map used in `mappingPath u`.

4. **Mismatch — the record of the partial landing.** The removed item at `18b8784:docs/worker-targets/targets.md:24` had `partial: #46669`. Tau Ceti commit `25a49386d0a1` carries its original id and `"partial":true`. The branch retains the mathematical result as a corollary at line 25, but only mentions the number in prose. `tools/monitor.sh:299–302,325–334` recognizes only `done:` and `partial:` for this purpose. The guidance at `README.md:16` also preserves started ids.

   **Wording that settles it**

   Retain a record under `## Notes (not targets)` with the original id and `partial: #46669`, stating that the remaining assertion is the fibration corollary of `categorical-equivalence-criterion` and requires no separate pull request. The deletion currently causes no false completion of the new target.

## Mathematical and plan checks

| Item | Verdict and evidence |
|---|---|
| `targets.md:22` | **Agree.** The general comparison follows by anodyne replacement of the target, anodyne–fibration factorization of the composite, and two out of three in each class. The fibration has Kan target. No additional Kan assumption on the original map is needed. |
| `:24` | **Agree on the theorem and proof.** `59154.diff:114–133,155–163,199–208` transfers both tests to the second projection. `59138.diff:129–148` makes it a trivial fibration. The first projection is trivial, so its section is a categorical equivalence by cancellation. Composition proves the claim. The converse and all three examples are correct. Neither supplied pull request proves the combined theorem. |
| `:25` and removed item | **Agree mathematically.** The comparison at line 22 gives the rewrite for arbitrary simplicial maps. `59138.diff:152–160` then gives the fibration corollary. No theorem is lost. |
| `:31` | **Agree on the statement.** There is a shorter dependency route. The dual of [HTT Lemmas 4.3.2.12–13 and Proposition 4.3.2.15](https://www.math.ias.edu/~lurie/papers/HTT.pdf#page=302) over a point gives strict vertex lifts and positive-dimensional boundary lifts directly. I recommend keeping only `right-kan-extension` in `needs:` for this proof. Tau Ceti's `RightKanExtension/Basic.lean:203–205` supplies an extension with a homotopy, so strict vertex lifting still needs justification. |
| `:51` | **Same object, different presentation.** The intrinsic criterion suffices on the module fibre. `LinearFunctors.lean:160–175` supplies detection on all fibres. Constructing the coherent inverse over LM fixed on the common algebra remains necessary. |
| `:282` | **Agree on the localization theorem**, subject to objection 2 about its proof. |
| `:374` | **Agree.** Lift the specified \(a_R\) by localization. Use compatibility with shifts to obtain the mapping-space comparison in all degrees, including components. EnhancedDerivedSheaves E1.8, `README.md:801–812`, requires this particular lift. |

**Both plan nodes agree.** `plans/Roadmap/GeneralizedCohomology/Mapping.toml:6` and `Linear.toml:13` preserve the objects, generality, constructions and provider. The evidence is [IndCoh] §§0.6.2–3, `IndCohtext.tex:770–778,794–800`, and [GLC1] Conjecture 1.6.7, `functor.tex:1861–1863`. `GLCinLean/Statement/Enhanced.lean:224–239` still requires a continuous linear inverse and both natural equivalences.

None of the four direct consumers or seventeen further downstream items requires the realization-based predicate to proceed. G2.11 still requires the full-faithfulness formulation, and line 25 retains it.

**Tools.** The Worker and deployment parsers accepted all 302 targets. With the branch's actual marks, only `quasicategory-adjunction` was eligible. Both external waits were visible through line 25. Simulating completion of line 24 additionally released lines 31, 51 and 282 while line 25 remained blocked on realization. Tracker lint, dependency-cycle and path checks passed.

## What I did not check

I reviewed the supplied pull-request diffs and available open-request inventories against local Tau Ceti `origin/main` at `ab545a05a8f1`. I did not establish their subsequent live status or inspect every open pull request's implementation. I used the published PDFs for HTT §4.3.2 and HA Proposition 1.3.5.15 because the local TeX excerpts omit those passages. I ran no Lean build, live worker, deployment or monitor. There were no changed Lean declarations requiring a blind reading. I changed no files and posted nothing.