# Draft issue for TauCetiProject/TauCetiWorker

Not posted, and not pursued (the owner, 2026-12-23): it concerns only pull requests named in `--pr`, which our deployed workers do not use, and #55231 landed. The closing code on the Worker's `main` of 2026-12-23 still skips the queue check for such a pull request. The other claims are not checked again.

**Title:** Pull request named in `--pr` is closed after three no-push repair rounds while it is in merge-queue staging

**Body:**

Hello, and thanks for the Worker. I ran into a case where my worker closed one of my own pull requests while it was approved and in merge-queue staging. I think the cause is in the Worker, so I'm reporting it here.

**What happened**

- My worker ran only the stages `rebase`, `fix-ci` and `fix`, with `TAUCETI_PR` set to a list of my open pull requests. The list included Tau Ceti #55231. Worker revision `5d6f4d91`; the code involved is the same on `main` (`f0bf5c86`).
- At 2026-12-07 19:43 UTC, #55231 was approved at head `d8e8ad2` and inserted into staging batch 1582, with the label `bors-staging`.
- Two later scoreboards on the same head asked for changes.
- The worker then ran three fix rounds on that head. None of them pushed, because Tau Ceti's `AGENTS.md` says not to push to a pull request in staging. One round posted a comment explaining this.
- At 21:26 UTC the worker closed the pull request with the comment "Closing after 3 repair attempts left review findings unresolved at head `d8e8ad2…`".
- The queue kept `d8e8ad2` as a member of batch 1582: closing a member does not withdraw it (`tauceti_queue/controller.py`, "Scenario 21"). The change landed on `main` as commit `84c49cdf` (2026-12-08 23:34 UTC) while the pull request showed as closed, and the closing comment invites a fresh attempt that would duplicate it.

**What I think causes it**

1. **Naming a pull request in `--pr` / `TAUCETI_PR` turns off the merge-queue checks.** Such a pull request is treated as an "explicit" target. For it, `queue_owned` is not checked:
   - in the survey (`allow_queue_owned=bool(numbers)`);
   - in `dispatch`, `_selected_pr_matches`, `_do_fixlike` and `MaintenanceStop`;
   - in the automatic close, because `_close_owned_pr` checks queue ownership only through `_selected_pr_matches(..., explicit=explicit)`.

   The tests show that the override is intended for review, fix and rebase work. I could not find a test or a doc that covers closing. The README, `docs/reference.md` and `tauceti work -h` say that `--pr` only removes work and never makes a pull request actionable that the survey passed over. So this behaviour was a surprise to me.
2. **Rounds that cannot push are counted as failed repairs.** `do_fix` counts the attempt before the agent starts. The refund for queue ownership (`QueueOwned` in `_do_fixlike`) applies only to pull requests that are not named in `--pr`. On the last round, `FINAL_ATTEMPT_INSTRUCTION` asks the agent to "repair and push or close". Neither choice fits a pull request in staging.
3. **The close is based on a counter on the worker's own host** (`w.counters`). Tau Ceti's `COORDINATION.md`, Section 5 `[HARD]`, says: "Close or abandon a PR only on budget evidence derived from GitHub or the durable archive in TauCetiData … Never rely on private local counters, which another agent cannot see." The Worker's design notes and tests treat the counter-based close as intended. So this may be a question of which document should change, rather than a bug.

**Suggestions**

- Keep the queue checks for the automatic close and for the final-attempt instruction, also for pull requests named in `--pr`. Alternatively, stop `--pr` from overriding queue ownership at all. Either way, the docs should describe the behaviour that stays.
- Do not count a fix round, or refund it, when the queue owns the pull request at the start of the round or during it, also for pull requests named in `--pr`.
- Base the spent-attempts close on evidence visible on GitHub, or add to `COORDINATION.md` Section 5 an exception for an author's own pull requests.

**Workaround**

I now leave pull requests with the `bors-staging` label out of `TAUCETI_PR`.

**Related**

- #1229 and #197: other rounds that cannot succeed are also counted towards the limit.
- #673: shared attempt budgets.
- #677: recording rounds that leave nothing on GitHub.
- TauCeti#39061: pushes made after staging are dropped.
