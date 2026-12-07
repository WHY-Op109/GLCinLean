# Effect of our misconfigured Tau Ceti reviewer on Tau Ceti `main`

Data read on 2026-12-03. Tau Ceti `main` checked at commit `1bf0310` (2026-12-03 20:50 UTC). Nothing was posted anywhere.

## Short answer

Yes, there is a real effect, but it is small, and none of it is a wrong statement. Our reviewer's all-green scoreboard was the only one on the final head of 188 merged pull requests (26 of them ours). On 36 of these, another reviewer had requested changes on the exact same commit. Checked against `main` today, those requests left 10 moderate problems in 8 pull requests (missing generality or missing API; 3 of the 8 are ours) and 48 minor ones (style, naming, placement, proof readability, documentation). Every correctness request from another reviewer was made on an earlier head and was fixed before the merge, so no wrong or weakened statement is known to have entered `main` through our reviews. The other 152 merges that rested on our review alone had no second review of the final head, so their quality is unknown. Tau Ceti's process caught almost nothing afterwards: one documentation fix and one partial reuse fix, both in later pull requests made for other reasons, and no revert or issue. All of it can be made up with a few follow-up pull requests and a short note to the maintainers.

## How our reviews appear and how merges depend on them (checked)

- Our reviewer posted under the owner's account `WHY-Op109`: one scoreboard comment per pull request, edited in place for each new head. The comment carries the marker `<!--tauceti-scoreboard-->` and a hidden `tauceti-meta` block with `head_sha`, the per-rubric `states`, the `runs` (rubric, model, verdict) and `submitted_by: WHY-Op109`. It also posts per-rubric review threads.
- Merge rule (TauCetiReview `README.md`, `REVIEWING.md`; Tau Ceti `COORDINATION.md` §5): the merge queue reads the newest marked scoreboard, from any trusted reviewer, and requires it to name the current head with every rubric green. So a later all-green scoreboard replaces an earlier one that requested changes on the same commit.
- Our first scoreboard was posted on 2026-11-25 13:10 UTC and our last on 2026-12-03 19:51 UTC.
- Landing is recorded by the bot comment "Pull request successfully merged into main", whose "Merged revision" is the pull request's final head. GitHub shows most of these pull requests as closed rather than merged, because the merge queue lands them itself.

## Question 1: what our reviewer reviewed and what merged (checked)

- Our reviewer posted a scoreboard on 489 Tau Ceti pull requests, and 359 of them landed.
- For 188 of the landed ones, our scoreboard was all green on the final head and no other reviewer's scoreboard was all green on that head. Without our review, these could not have merged at that commit. 26 of the 188 are our own pull requests (author `WHY-Op109`) and 162 are other contributors'.
- Of the other 171 landed pull requests, 25 also had another reviewer's all-green scoreboard on the final head, 7 had ours not all green, and 139 had our review only on an earlier head.
- On 165 of the 188, our reviewer judged 10 or 11 rubrics afresh on the final head. On the rest, some rubrics were approvals carried over from earlier reviews.
- Our own pull requests: 38 had our scoreboard, 34 landed, and on 26 our review was the only all-green one on the final head. The owner's counts (28 reviewed, 19 where our approval was the last review before the merge) used a different time window or test. My figures come from the scoreboards that are visible today.

## Question 2: what the other reviewers asked for (checked)

- **Same final head: 36 of the 188.** Another reviewer requested changes on the same commit that our reviewer approved and that then merged. In 27 of them the other request came first, and our later all-green scoreboard replaced it. In the other 9 (41517, 47464, 50409, 50636, 50646, 50960, 51128, 51550, 51757), the other reviewer's request on that head was posted after our approval (by the time of its last edit). The pull requests merged anyway. On the timeline of 41517, the queue admitted the pull request 22 seconds after our all-green scoreboard, and a change request posted 3 minutes later did not remove it from the queue. I infer the same for the other 8. This is a gap in Tau Ceti's queue, not in our worker.
- The same-head requests by rubric: reuse 13, api-design 12, proof-quality 12, documentation 11, placement 7, quality-pass 7, generality 7, naming 5, scope 4, correctness 0. Some of them are about the pull-request description, the author's own "quality pass" report, or a reviewer whose sandbox crashed, not about code.
- **Earlier heads.** On 171 of the 188, some other reviewer had requested changes on an earlier head. Most were then answered by new commits; this is normal iteration. I checked the serious ones: 10 correctness requests (41532, 42995, 47017, 47046, 47532, 47583, 49981, 50409, 51077, 51258) and every reuse block whose text is still visible.

## Question 3: is each problem still on `main`? (checked)

I checked 80 code findings against `main`, with four parallel agents and a spot check of my own.

| Result | Count |
|---|---|
| Still open | 58 (+1 unclear) |
| Fixed before the merge (earlier-head findings) | 18 |
| Fixed later on `main` | 1 (50409 documentation, by #51463) |
| Not a defect | 2 (50409 reuse, 50481 reuse) |

The open problems by class:

- **Serious (wrong or weaker statement): none.**
  - All 10 earlier-head correctness requests were fixed before the merge. 41532 dropped unneeded hypotheses. 47017 uses `Module.rank ≤ 1` instead of `finrank ≤ 1`. 51077 weakened its σ-finiteness assumption. 51258 generalized to lax monoidal functors. 47532, 47583 and 49981 corrected their docstrings. 47046 and 42995 corrected their descriptions. 50409 was generalized from algebraic closure.
  - The nearest case is our own 51128. The docstring of `RootPairing.chainBotCoeff_eq_zero_comm` (`TauCeti/LinearAlgebra/RootSystem/Chain.lean`) reads a zero coefficient as "no descending root". That is false for linearly dependent roots, where the coefficient is 0 by convention. The module doc of `SimplyConnectedRootDatum/G2/RootString.lean` says a result "holds for every root pairing", but it needs a finite crystallographic pairing. The theorems themselves are true, so I class this as documentation.
- **Moderate (missing generality or API): 10 findings in 8 pull requests.**
  - 47538: two lemmas take `Finset`s where membership is enough.
  - 48029 (ours): the pointwise comparison requires the counit to be invertible where its image is enough.
  - 50960: compactness and connectedness hypotheses that may not be needed.
  - 51128 (ours): no converse to the Cartan −3 lemma; a G₂-only unit lemma that holds for any table of Chevalley constants.
  - 51550: annihilator results fix the degree of `X` at 0 where any degree works.
  - 51757 (ours): private `compIsoOfComp`; no identity or composition lemmas for `StrongTrans.presheafHomMap` and `isomMap`.
  - 51962: two general completion facts proved only for the Fontaine augmentation; no lemma that the completed augmentation kills the positive divided powers.
  - 52102: no characterization by roots for `ofCompatibleRoots`.
- **Minor: 48 findings.** Duplicated proof steps, missing `@[simp]` attributes, misplaced lemmas and unused imports, `erw` steps without comments, a naming namespace, and small documentation gaps.
- **Not code, nothing to fix on `main` (checked):** stale pull-request descriptions (40932, 43229, 43235, 43299), the author's quality-pass report (45443, 46806, 47287, 47424, 47482, 47634, 48718), a crashed review (41926), and scope bundling on earlier heads. The bundled material is on `main`, but it is real code.

## Question 4: did Tau Ceti catch it afterwards? (checked)

Almost not.

- No revert pull request exists for any of these merges.
- No issue in TauCeti, TauCetiReview, TauCetiWorker or TauCetiData mentions our reviewer.
- Two later pull requests touched the problems: #51463 fixed the 50409 documentation, and #51645 (commit `cdd4abd`) removed the main duplication in 48029, though smaller reuse items remain. Both look like ordinary later work, not a response to our reviews (inferred).
- The contributor's report to the owner came by some channel I could not see.

## Affected merged pull requests

The table lists the 36 merges where another reviewer requested changes on the same final head, and 3 earlier-head reuse requests that are still partly open. In every row our verdict was "all rubrics green" on the final head, and no other reviewer approved that head.

- "Rubrics we judged afresh" is the number of rubrics our reviewer judged itself in its last round. The other rubrics were approvals carried over from earlier reviews.
- `*` marks a request made on an earlier head.
- In the requests column, "(PR description)", "(self-report block)" and "(crashed review)" mark findings that are not about code, and "(bundling)" marks a scope request about combining several topics in one pull request.

| PR | Author | Rubrics we judged afresh | Other reviewers' requests | Still open on `main` (class) |
|---|---|---|---|---|
| 40932 | chrisflav | 6 | documentation (PR description) | none |
| 41181 | chrisflav | 6 | reuse* | reuse (minor) |
| 41452 | chrisflav | 10 | reuse* | reuse (minor) |
| 41517 | chrisflav | 10 | api-design, reuse | api-design (minor); reuse (minor) |
| 41926 | chrisflav | 9 | api-design (crashed review), placement (crashed review), proof-quality (crashed review), reuse (crashed review), reuse*, scope (bundling), scope* (bundling) | none |
| 43229 | chrisflav | 6 | documentation (PR description), scope (bundling) | none |
| 43235 | chrisflav | 1 | scope (bundling) | none |
| 43299 | chrisflav | 10 | documentation (PR description), reuse* | none |
| 45372 | tauceti-ai-for-science | 8 | proof-quality, reuse* | proof-quality (minor) |
| 45443 | tauceti-redteam | 1 | quality-pass (self-report block) | none |
| 45723 | riccardobrasca | 11 | generality, reuse | generality (minor); reuse (minor) |
| 45923 | bjbraams | 11 | documentation | documentation (minor) |
| 45935 | bjbraams | 11 | placement, reuse | placement (minor); reuse (minor) |
| 46806 | CraziedAres | 11 | quality-pass (self-report block) | none |
| 46814 | dare-to-recurse | 2 | proof-quality | proof-quality (minor) |
| 46908 | haruhisa-enomoto | 11 | api-design, proof-quality | api-design (minor); proof-quality (minor) |
| 47287 | theebayuser | 11 | quality-pass (self-report block) | none |
| 47424 | WHY-Op109 (ours) | 1 | quality-pass (self-report block) | none |
| 47464 | WHY-Op109 (ours) | 11 | naming, reuse | naming (minor); reuse (minor) |
| 47482 | dare-to-recurse | 1 | quality-pass (self-report block) | none |
| 47521 | roed-math | 5 | api-design, reuse | api-design (minor); reuse (minor) |
| 47538 | marwuint | 11 | generality | generality (moderate) |
| 47634 | WHY-Op109 (ours) | 11 | api-design, quality-pass (self-report block) | api-design (minor) |
| 48029 | WHY-Op109 (ours) | 11 | generality, naming, proof-quality, reuse | generality (moderate); naming (minor); proof-quality (minor); reuse (minor) |
| 48063 | sqrt-of-2 | 11 | proof-quality | proof-quality (minor) |
| 48718 | ehrlich-b | 1 | quality-pass (self-report block) | none |
| 50398 | fzaiser | 11 | proof-quality | proof-quality (minor) |
| 50409 | righi | 11 | api-design, correctness*, documentation, placement, reuse | api-design (minor); documentation fixed later; placement (minor) |
| 50481 | sqrt-of-2 | 6 | reuse | none |
| 50636 | jmamvanneerven | 11 | api-design, documentation, reuse | api-design (minor); documentation (minor); reuse (minor) |
| 50646 | jmamvanneerven | 11 | documentation, placement, reuse | documentation (minor); placement (minor); reuse (minor) |
| 50960 | frederic-mahe-bot | 11 | api-design, documentation, generality, naming, proof-quality, reuse | api-design (minor); documentation (minor); generality (moderate); naming (minor); proof-quality (minor); reuse (minor) |
| 51128 | WHY-Op109 (ours) | 11 | api-design, documentation, generality, naming, placement, proof-quality, reuse | api-design (moderate); documentation (minor); generality (moderate); naming (minor); placement (minor); proof-quality (minor); reuse (minor) |
| 51194 | jmamvanneerven | 11 | reuse* | reuse (minor) |
| 51550 | bwebste | 11 | documentation, generality, placement, proof-quality | documentation (minor); generality (moderate); placement (minor); proof-quality (minor) |
| 51596 | marwuint | 11 | proof-quality | proof-quality (minor) |
| 51757 | WHY-Op109 (ours) | 11 | api-design, placement | api-design (moderate); placement (minor) |
| 51962 | loefflerd | 4 | api-design, generality, naming, proof-quality | api-design (moderate); generality (moderate); naming (minor); proof-quality (minor) |
| 52102 | marwuint | 11 | api-design | api-design (moderate) |

## Question 5: what could make up for it

Tau Ceti's rules allow all of the following. Its `AGENTS.md` says that improving merged code (refactoring, generalizing a lemma, relocating a declaration, documenting) "is always in scope and needs no roadmap entry". Its `README.md` says humans can raise issues against the code. TauCetiReview's `REVIEWING.md` describes a dry run (`tauceti-review N`, which posts nothing) and shadow reviews.

1. **Recommended: fix our own pull requests first.** The open problems in 48029, 51128 and 51757 are moderate, and 47464 and 47634 have minor ones. Our author or repair workers can fix them through the target list, as "Roadmap: none" or refactor pull requests. One pull request per topic is about 3 to 5 small pull requests, each a few worker rounds. The 51128 docstrings are a one-line fix each. Why first: these are ours, and our reviewer passed its own operator's work.
2. **Recommended: tell the Tau Ceti maintainers, once, with the list.** The owner can write in the Tau Ceti Zulip channel or open one issue. The note should say:
   - the configuration error: one provider, `gpt-6.1-sol` at low effort, from 2026-11-25 to 2026-12-03, now stopped;
   - the 188 merges that rested on our review alone, of which 26 are ours;
   - the 8 pull requests with moderate open problems;
   - the queue gap seen on 41517: a change request after admission did not remove the pull request from the queue.

   Cost: about 30 minutes of the owner's time. Why: the maintainers set review policy, and the contributor who reported the leniency has already noticed. A list is more useful to them than silence.
3. **Optional: fix the moderate problems in other contributors' pull requests.** These are 47538, 50960, 51550, 51962 and 52102. The rules allow anyone to improve merged code, so our repair worker could do it. Cost: about 5 more small pull requests. I would offer this in the note and let the maintainers or authors decide, rather than send unasked pull requests into other people's areas.
4. **Optional, only after a small test: re-check the 152 merges that had no second review.** Run dry runs (`tauceti-review N`, no `--post`) with Tau Ceti's official settings on a sample of about 20 merged pull requests, and extrapolate before doing more. Our reviews cost about $0.04 a rubric at low effort. At normal effort, expect roughly $0.5 to $2 a pull request, so about $10 to $40 for the sample and a few hundred dollars for all 152 (notional figures). Do not post the results on the merged pull requests, because a posted review there changes nothing and adds noise.
5. **Not needed:** reverts (nothing wrong is known on `main`), re-reviews posted on merged pull requests, or anything about the description and self-report findings.

## Checked versus inferred

- **Checked:** every count in Questions 1 and 2, from all issue comments of the 629 pull requests where `WHY-Op109` commented, and the final heads from GitHub. The status of each of the 80 code findings against `main`, by reading the files, from four agents' reports, with a spot check of 51128 by me. The absence of reverts and issues, by GitHub search. The queue gap, on the 41517 timeline.
- **Inferred:**
  - That the 152 merges with no second review hold problems of a similar kind and rate. Of the 36 that had a second review, 8 still have a moderate problem. This is an upper-side guess, because those 36 were the ones that drew a disagreement.
  - That the later fixes #51463 and #51645 were not responses to our reviews.
  - The cost figures.
- **Limits:**
  - Scoreboards are edited in place, so earlier versions of each reviewer's verdicts are lost. Some reuse blocks on earlier heads show only "Retained from the published review" (42000, 43171, 43299, 41926), so I could not check them.
  - The class of each open problem is the checking agents' judgement, not a Lean build.
  - The owner's figures (515 verdicts, 85 different, 71 more lenient) were not recomputed.
