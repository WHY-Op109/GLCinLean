# The Tau Ceti workers

The persistent workers of the Tau Ceti Worker on the workers' host. `STATUS.md` ("Workers") has their state, their host and their faults.

## Rules

- The Worker's README (https://github.com/TauCetiProject/TauCetiWorker) is the authority on its commands. `tauceti workers` shows the state of the workers.
- The session changes the targets and the workers only through the files of this folder and `tools/deploy-worker-targets.py`, which validates them on the host and puts them there.
- The workers act as the owner's GitHub account. Every worker has `github_account = "WHY-Op109"`. Pass `--github-account WHY-Op109` to any manual `tauceti work` command on the host. The selected login governs GitHub requests, pushes and Git author and committer identity regardless of the active `gh` login.

## Files

- `targets.md`: the target list, in the format of the Worker's `docs/target-lists.md`: one item per pull request, with the items that must land first (`needs:`). A target that the roadmap's generated `STATUS.md` lists as done is already in Tau Ceti and is not a target.
- `workers.tsv`: the author workers, their areas and, in the optional fourth column, their agent.
- `notes/<Area>.txt`: what Tau Ceti main has for an area. It becomes the `extra_roadmap_prompt` of the area's workers.
- A persistent worker is an entry of the Worker's `workers.toml`, with the fields `agent`, `only`, `roadmap_only`, `roadmap_targets`, `extra_roadmap_prompt`, `author_model`, `author_effort` and `pace` (the Worker's `docs/workers.md`) and `full_quality` (its README). `tauceti workers apply --check` validates the file.

## Workers

| Worker | Model, effort | Task |
|---|---|---|
| Author workers | Claude Opus 5.5, medium; on Codex (fourth column of `workers.tsv`, or `AGENT = "codex"`) the Worker's default model and effort | Each is pinned to one roadmap area. It repairs the open pull requests of its area first (`rebase`, `fix-ci`, `fix`) and writes a new target only when none needs repair (`roadmap`). It takes an open target of its area whose prerequisites are on Tau Ceti main. When the list offers none, it starts no model. |
| `repair` | as the author workers without a fourth column | Only `rebase`, `fix-ci` and `fix`, for our pull requests of every area, so that a repair does not wait for an author worker that is busy or absent. |
| `maintenance` | Codex, the Worker's default model and effort | The Worker's other phases for our pull requests (`rebase`, `bump`, `lint-repair`, `progress`, `fix-ci`, `fix`, `overlap-fix`). Its phase `progress` writes the generated status files of a roadmap area, which is the only kind of pull request of ours in the roadmap repository. |
| `reviewer` | the Worker's default agent and models (no `agent`) | Only `review`: it reviews pull requests of other contributors. |

The session decides how many workers each area has, from the plan and the quota. An area gets at most as many workers as it has targets that can start now and touch different files, and the areas on the longest chains of the plan come first.

## Quota

The author workers and `repair` run Claude, apart from those that `workers.tsv` puts on Codex. Every worker but `reviewer` and `author-enhanced` has `ignore_quota = true`, so it does not wait for its pace or for a failed usage reading, only for a hard limit of the provider. `author-enhanced` has the normal pace and is the signal (`QUOTA_SIGNAL` in `tools/deploy-worker-targets.py`): on Claude it waits when 90% of the week is used. When it waits for the week, and Codex has room, the session sets `AGENT = "codex"` in `tools/deploy-worker-targets.py` and deploys. When Codex runs out or the Claude week resets, it goes back to Claude if Claude has room. A wait for the five-hour window needs no switch. The monitor reports a wait for a week (`QUOTA`). In Codex mode `AGENT` stays `"codex"`.

## Host

On the workers' host, cron runs `tools/keep-workers-running.sh`: it starts the Worker's manager when the manager is not running, starts it again when it runs without the host's proxy, ends a Lean process of a worker that sleeps without end, ends a process of the Worker that is in a loop without a pause, and removes the stale scratch files of the workers' agents.
