# The Tau Ceti reviewer worker

No worker of ours reviews Tau Ceti pull requests. This file records the reviewer worker that we had, why the owner forbade it, how the ban is enforced, and what restoring it would need. Restoring it is the owner's decision.

## What the reviewer was

- **Worker:** `reviewer`, a Tau Ceti worker of the owner's GitHub account with the one phase `review` (`only = ["review"]`). It reviewed Tau Ceti pull requests and posted its verdict on each rubric under the owner's account.
- **Time:** from 2026-11-25 to 2026-12-03, first on the owner's Mac and then on the workers' server. It was stopped on 2026-12-03 and removed from the server on 2026-12-13 (commit `70c3140`).
- **Settings while it ran:** `agent = "codex"`, the model `gpt-6.1-sol` at its default effort, and `pace_codex = "0:25,50:60,90:90"` (the owner chose GPT for the reviewer on 2026-11-25, commit `3f006ae`). From 2026-12-03 until its removal it had Tau Ceti's official entry only: `id = "reviewer"`, `enabled`, `only = ["review"]` and `github_account`, so the Worker's defaults chose the agent and the models (commit `2a7ed5f`).

## Why it is forbidden

- **Its reviews were lenient.** Each round gave the whole review to Codex alone, so one model at its default effort (`low`) judged every rubric. Its approvals were weaker than other operators' on the same commits.
- **One approval was enough to merge.** Tau Ceti's merge queue needs only one approving scoreboard. Our reviewer was the only approver of the final commit of 188 merged pull requests, 26 of them ours. The re-review of those 26 found 118 problems still on Tau Ceti's `main` (`223a559:notes/reviewer-impact/report-2026-12-07.md`); 56 follow-up pull requests repaired them, and all landed by 2026-12-19 (`9351b2f:notes/reviewer-impact/report-2026-12-19.md`).
- **Tau Ceti's settings do not prevent a repeat.** The Worker's default prefers Codex, gives one provider the whole review, and reviews the operator's own pull requests. No setting switches reviews off for an account.
- **The terms of the subscription.** `REVIEWING.md` of TauCetiReview says that a reviewer that runs all day on a subscription is likely outside the subscription's terms.
- **Tau Ceti's rule on reviewers does not replace the ban.** From 2026-12-17, 17:00 UTC, Tau Ceti's merge queue counts only the reviews of its team `reviewers` and of its two review Apps (Tau Ceti's `README.md`; Worker #1150). The ban holds whether or not the owner's account is in that team: no review is posted from it, and the checks below enforce this, not the Worker's leaving the phase `review` out.

## How the ban is enforced

- `tools/deploy-worker-targets.py` refuses a worker entry that could review: one with `review` in its list `only`, or one without a list `only`, which runs every phase. It also stops when a prepared review waits on the host, because the next start of any worker would post it. `tools/test-checks.sh` has cases for the refusal.
- `tools/monitor.sh` reports each review by the owner's account (`REVIEW`), at most 15 minutes later.
- "No reviews" in `docs/worker-targets/README.md` says what to do after such a report, and how to run a manual `tauceti work` on the host safely.

## What restoring it would need

1. The owner's decision, recorded in "Decisions taken" of `STATUS.md` in place of "No worker reviews".
2. Membership of the owner's account in Tau Ceti's team `reviewers`: without it Tau Ceti does not count the reviews, and the Worker does not run the phase. Check it at that time, and do not write the answer into this public repository.
3. A check of the terms of the subscription that would pay for the reviews (`REVIEWING.md` of TauCetiReview).
4. Settings that answer the reasons above: more than one model or provider for the rubrics at a higher effort than the default, and no review of the account's own pull requests. Check first which of these Tau Ceti's current Worker allows.
5. Then: remove the refusal from `tools/deploy-worker-targets.py` (`reviewing_workers` and its cases in `tools/test-checks.sh`), add the entry `reviewer` with `only = ["review"]`, and change "No reviews" in `docs/worker-targets/README.md` and this file.
