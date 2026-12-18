# Start

**Goal.** Do step 3 of the cycle of `prompts/task-session.md`: bring the work in line with the plan, and write what is ready.

**Done when**
- each step under "Handoff" in `STATUS.md` is done, in its order and before the work below, or the entry says what it waits for;
- the target list `docs/worker-targets/targets.md` is in line with the plan and with Tau Ceti main: each roadmap node that is not held has its items, an item whose work is on main is marked done, an item that waited for a merged pull request of another contributor is open, and no item repeats an open pull request;
- the author workers of `docs/worker-targets/workers.tsv` are spread over the areas as `docs/worker-targets/README.md` says, and `tools/deploy-worker-targets.py` has put the list and the workers on their host;
- when the monitor reported `IDLE`, or the deploy counts fewer than 15 eligible items, the planner has done its target pass ("The target pass" in `docs/worker-targets/README.md`), a checker has checked it, and the changed list is deployed;
- each merged Tau Ceti pull request that supplies a plan node is folded in (`prompts/guide-plan.md`);
- each ready module here is written, checked with `prompts/task-check.md` and pushed, or its line of work is with `prompts/task-change.md`;
- `STATUS.md` records the state.

**The pin**
- At the start of each session, check Tau Ceti's tags (`git ls-remote --tags https://github.com/TauCetiProject/TauCeti`) and the `lean-toolchain` of its `main`.
- A session may move the Tau Ceti pin forward to a newer tagged commit, a nightly tag `main-YYYY-MM-DD` or a toolchain tag, when Tau Ceti's trusted cache has its build and the done check passes there. Tau Ceti asks the projects that depend on it to pin only tagged commits: they are security-audited, and only they get a trusted cache. Choose the newest such tag that contains the merges the plan needs, by ancestry, not by date. The cache of a tag is ready when `curl -s -o /dev/null -w '%{http_code}' https://trusted-cache.taucetiproject.org/revisions/TauCetiProject/TauCeti/tc/<toolchain>/<commit>.jsonl` prints 200, where `<toolchain>` is the tag's `lean-toolchain` with `/` written `--` and `:` written `---` (for example `leanprover--lean4---v4.37.0`). Mathlib moves to the commit that Tau Ceti names. Before the move, `python3 tools/search-decls.py scan TauCeti <new commit>` (and `scan mathlib <new commit>`) lists our declarations that the new commit has upstream; each hit goes to a writer, who replaces ours by the upstream declaration after the move, a small change once a checker finds that the upstream one states the same thing (`prompts/task-change.md`). The checker of the pin move reads `git diff <old pin> <new pin>` in Tau Ceti on the files of the Tau Ceti modules that the line `statement-modules` of `tools/check-declarations.lean` names, and compares each changed definition with the paper. The pin move is a commit of its own, and `python3 tools/search-decls.py build` then rebuilds the index. After it, `python3 tools/check-upstream-names.py` shows the upstream declarations that the plan names and that are no longer in their module: the session corrects a name whose module only moved, and gives a declaration whose statement changed to a planner.
- The Lean toolchain is the one of the pinned tag, also a release candidate of Lean, so that a merged pull request of ours reaches this project with the next nightly tag, usually within a day.
- A pin move updates the versions table under "Mathlib and Tau Ceti" in `README.md` in the same commit: the Lean toolchain, and the Mathlib and Tau Ceti commits with their dates.
- If the tracker or this project fails to build at a new pin, keep the old pin and report the failure in `STATUS.md`.
