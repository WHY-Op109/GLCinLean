# Change

**Goal.** Make one big change of the plan, agreed between the planner and the second checker. "Small and big changes" below says which changes are big.

## Small and big changes

- The session and the writers make small changes themselves and name each one in the commit message. Small changes are: the wording, `deps` or `source` of a node; splitting, merging or moving modules; a new helper declaration or node; a lemma stated in a form that still proves what it is used for; a rename, with every use updated; replacing a declaration of ours by an upstream one that a checker (`prompts/task-check.md`) finds to state the same thing.
- A big change is made with this prompt, even when it only edits a node's `desc`, `deps` or `source`. Big changes are:
  - any change to `GLCinLean/Statement/`, the replacement of a placeholder included;
  - a change to the meaning of a definition that the statement uses or will use (the object it is, its generality or its hypotheses), unless a check with `prompts/task-check.md` finds its meaning unchanged;
  - a change of route: a different construction or source for an object, or a claim of the source that the plan drops or cannot prove;
  - dropping or weakening a theorem or an example that the plan asks for;
  - a change of provider: work moved between this project and Tau Ceti (replacing a declaration of ours by an upstream one that states the same thing is small, as above);
  - the removal of a planned definition (a roadmap node whose declaration is now at the pin is removed as `prompts/guide-plan.md` says, and a declaration of ours replaced by an upstream one as above), and holding or releasing a node under "Held" in `STATUS.md`;
  - a change of the claim of a node marked `wrong`.
- A change that carries out a decision that `STATUS.md` records needs no new plan. It is checked like every other change (`prompts/task-check.md`).
- A *mismatch* or *unsure* verdict of a check that the writer cannot fix is handled as a big change. The session stops that line of work, runs this prompt on it, and continues with the other ready work.

## The procedure

**Agreement.** Both judge the change by the papers, by Mathlib's principles and by "Sources of code" in `AGENTS.md`, by `prompts/guide-lean.md` (the natural generality among them) and by `prompts/goal-statement.md`. They agree when the second checker's last report has no open objection.

**Done when**
- when steps 1 and 2 find that no change is needed: the planner's returned text gives the problem and the evidence; when the problem was a *mismatch* or *unsure* verdict, the second checker has checked that conclusion as in step 3 and has no open objection;
- with agreement: the change is on `main`, the done check passes, and "Decisions taken" in `STATUS.md` records what changed, why, and that both agreed;
- without agreement after five rounds: the change and its reports are on the branch `proposal/<topic>`, and the question is under "Waiting for the owner" in `STATUS.md`, in at most ten lines: what and why, the options, both positions, and the branch.

**Steps**
1. The planner writes down the problem with its evidence: the Lean error or the lines of the paper, and the nodes it touches (`lake exe tracker show`). It writes the problem in its returned text, and also as the message of its commit when it has a branch.
2. The session gives the planner and the second checker the problem as it was first reported, with the sources, and nothing from each other. Each drafts a plan. The second checker runs with the command of step 3 on `main`, with its output outside the repository. The session compares the two drafts with the sources and settles the differences, and the planner writes the combined plan on the branch: the plan nodes and any code. The session has a checker check the branch with `prompts/task-check.md`. Steps 1 and 2 may end with "no change is needed", with the evidence.
3. The session has the second checker check the branch independently. It runs on the provider that the session does not run on, so that a model of another provider judges the change. On Claude Code, the session runs in the branch's worktree `codex exec -m gpt-6.3-astra -c model_reasoning_effort=max -c service_tier=default -s read-only -o notes/checks/<topic>-second-<round>.md "<prompt>" < /dev/null`. On Codex, it runs there `claude -p --model claude-opus-5-6 --effort max --permission-mode plan "<prompt>" > notes/checks/<topic>-second-<round>.md < /dev/null`; the permission mode `plan` keeps Claude Code read-only. The prompt is short: it names the branch, the problem, the sources and the criteria of "Agreement", and leaves out the planner's conclusion. The first review is a new run, and its prompt leaves out both drafts. The command needs a closed standard input (`< /dev/null`), or it waits for input and does not end. The file holds the report, the checker's last message, and is committed on the branch.
4. The session passes the second checker's report to the planner, who checks each finding against the files and the papers, fixes what is right, and answers the rest with evidence.
5. Steps 3 and 4 repeat with the revised branch and the answers, until the second checker has no open objection, or until the fifth round ends. The second checker's first review of the change or combined plan is round one.
6. The session applies the change or writes the question, and returns to the other work.

**A plan that the owner asks for** is drafted, combined and reviewed in the same way, with the session in the planner's place. The second checker judges it by the owner's request and the guidance of the project. The drafts, the combined plan and the reports stay outside the repository. The session gives the owner the agreed plan, or, without agreement after five rounds, both positions, and the owner decides.
