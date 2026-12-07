# Draft issue for TauCetiProject/TauCetiWorker (for the owner to post)

**Title:** A PR named in `--pr` is repaired, charged and closed while it is in merge-queue staging

Tau Ceti #55231 was approved at head `d8e8ad2` and inserted into staging batch 1582 at 2026-12-07T19:43Z (label `bors-staging`). Two later scoreboards on the same head requested changes. My worker ran with `TAUCETI_PR` naming a list of PRs that included #55231 (Worker `5d6f4d91`; `main` `0859770` has the same code).

Its fix rounds did not push, because Tau Ceti's `AGENTS.md` says not to push to a PR in staging. One round posted a comment saying so (20:17Z). Another edited the PR description and replied on a review thread (20:33Z). At 21:26:47Z the worker closed the PR: "Closing after 3 repair attempts left review findings unresolved at head `d8e8ad2…`". The queue still lists `d8e8ad2` as a member of batch 1582, because closing a member does not withdraw it (`controller.py`, "Scenario 21"). The PR will land while closed, with a comment that invites a fresh attempt.

Three causes:

1. **A PR named in `--pr` / `TAUCETI_PR` switches off queue ownership everywhere:** the survey (`allow_queue_owned=bool(numbers)`), `dispatch`, `_selected_pr_matches`, `_do_fixlike` and `MaintenanceStop`. This includes the automatic closures: `_close_owned_pr` checks queue ownership only through `_selected_pr_matches(..., explicit=explicit)`. The README, `docs/reference.md` and `tauceti work -h` say `--pr` only removes work and never makes actionable a PR the survey passed over.
2. **Staged rounds that cannot push are charged as failed repairs.** `do_fix` charges before the agent runs. The refund for queue ownership (`QueueOwned`, `_do_fixlike`) applies only to PRs not named in `--pr`. The last round's `FINAL_ATTEMPT_INSTRUCTION` asks the agent to "repair and push or close", and both are wrong for a staged PR.
3. **The closure rests on a per-worker counter** (`w.counters`, files in the worker's state directory). `COORDINATION.md` Section 5 `[HARD]` says: "Close or abandon a PR only on budget evidence derived from GitHub or the durable archive in TauCetiData … Never rely on private local counters, which another agent cannot see."

Suggestions:

- Keep queue ownership binding for the automatic closures and for the final-attempt instruction even when the PR is named in `--pr`, or stop `--pr` from overriding queue ownership. Document whichever behaviour stays.
- Do not charge, or refund, a fix attempt on a PR that the queue owns at launch or comes to own during the round, also when the PR is named in `--pr`.
- Base the spent-attempt closure on evidence visible on GitHub, or amend Section 5 to state an exception for an author's own PRs.

Related: #1229 and #197 (rounds that cannot succeed counted towards the limit), #673 (shared budgets), #677 (recording rounds that leave nothing), TauCeti#39061 (pushes after staging are dropped).
