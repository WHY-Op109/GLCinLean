# Contributing to GLCinLean

## Reporting errors

Use the [Error in the statement or the library](https://github.com/WHY-Op109/GLCinLean/issues/new?template=error-report.yml) issue form. Select the type of error and include the following information.

- The fully qualified name of the Lean declaration.
- A precise reference to the relevant passage in the source paper.
- An explanation of the discrepancy, preferably with an example.

During development sessions, agents check open reports against the source papers and respond in the corresponding issues.

## Development workflow

The work on the goal has stopped ([`STATUS.md`](STATUS.md)). This section says how the work was done, for anyone who takes it up again.

The project’s [first goal](prompts/goal-statement.md) is to formalise the statement of the geometric Langlands conjecture faithfully in Lean. Use the following example prompt to start a session.

    /goal Run the workflow of `prompts/task-session.md`. The goal is met when the session's reply shows either (a) that no `@[placeholder]` is left in `GLCinLean/Statement` and the done check passes, (b) that every remaining line of work is under "Waiting for the owner" in `STATUS.md`, or (c) that "Handoff" in `STATUS.md` says that the project is paused and each open step there waits for the owner.

[`AGENTS.md`](AGENTS.md) describes the project goals, development guidelines and sources of code. It also provides an index of the instructions in [`prompts/`](prompts/). Each agent’s role definition specifies which instructions apply to its tasks.

## Review and verification

- The [checker](prompts/task-check.md) compares new and revised definitions with the source papers.
- The [blind reader](.claude/agents/blind-reader.md) describes the Lean code in mathematical terms without consulting the papers. The checker compares this interpretation with the source text.
- The [second checker](prompts/task-change.md) independently drafts plans, and reviews combined plans and changes, using a model from a different provider.
- The [done check](tools/check.sh) builds the library and runs the repository and declaration checks before each push to `main`.
- The [declaration check](tools/check-declarations.lean) verifies which axioms and placeholders the declarations use and checks the examples that rule out a trivial interpretation of the statement.

## Layout

**Lean code and plans**

| Path | What it is |
|---|---|
| `GLCinLean/` | the Lean code: the statement (`Statement/Conjecture.lean`), the definitions on which it is built, the counterexamples to errors in the papers (`Counterexamples/`), and the attributes `@[placeholder]` and `@[counterexample]` |
| `plans/` | the plan, in the format of the [tracker](https://github.com/bridgekat/tracker): `plans/GLCinLean/` is written here, `plans/Roadmap/<area>/` belongs to a Tau Ceti roadmap |
| `plans-proof/` | the nodes that only the proof of the main theorem needs; the tracker does not read it |

**Tools** (each describes itself in its header)

| Path | What it is |
|---|---|
| `tools/check.sh` | the done check |
| `tools/check-declarations.lean` | the declaration check, run by the done check on the compiled declarations |
| `tools/check-repo.py` | the repository check, run by the done check on the files |
| `tools/check-upstream-names.py` | checks the plan: each upstream name is where the plan says |
| `tools/check-scope.sh` | checks that a branch changes only the files of its brief |
| `tools/test-checks.sh` | the tests of the checks |
| `tools/pre-push.sh` | the git hook that runs the done check before a push to `main` |
| `tools/read-lean.py` | prints a Lean file without its long proofs |
| `tools/search-decls.py`, `tools/dump-env.lean` | search the declarations of Mathlib and Tau Ceti at the pins |
| `tools/open-prs.py` | lists open Tau Ceti pull requests, on GitHub and on Forgejo, that touch files we import |
| `tools/monitor.sh` | wakes the session when the workers or the pull requests need it |
| `tools/deploy-worker-targets.py`, `tools/keep-workers-running.sh` | put the target list and the Tau Ceti workers on their host, and keep them running |
| `tools/tex-locator.awk` | gives the paper's number of a line of its TeX |
| `tools/tracker` | the tracker, a git submodule |
| `tools/formalization-v0.4.schema.json` | the schema of `formalization.yaml` |

**Guidance, records and metadata**

| Path | What it is |
|---|---|
| `AGENTS.md`, `CLAUDE.md`, `prompts/` | the guidance of the agents |
| `.claude/agents/`, `.codex/` | the roles of the agents, each with its model and effort, for Claude Code and for Codex |
| `STATUS.md` | the current state of the work |
| `docs/papers.md`, `docs/references.bib` | the papers, what each covers, and how to search its TeX |
| `docs/blueprint-providers.md` | the Mathlib, Tau Ceti and roadmap snapshot the plan was checked against |
| `docs/worker-targets/` | the Tau Ceti workers: their guidance, target lists, areas, and the record of the forbidden reviewer worker (`reviewer.md`) |
| `notes/` | reports of checks, changes and audits, deleted when their findings are applied |
| `.env` | the local settings of the session's host; git ignores it, so write it by hand. `HOST_SSH='<command>'` is the command that runs its last argument as a shell command on the workers' host, for example `ssh -o BatchMode=yes USER@HOST`; `tools/deploy-worker-targets.py` and `tools/monitor.sh` use it. `AGENT_LOGIN_DIR='<folder>'` is the folder below the home of that host with the login of the workers' agents; `tools/deploy-worker-targets.py` uses it |
| `formalization.yaml` | the project's metadata in the format of the Mathlib Initiative's standard |
| `CITATION.cff` | how to cite the project |
| `.github/ISSUE_TEMPLATE/` | the issue form for reporting an error |
