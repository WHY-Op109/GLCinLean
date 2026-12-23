# Clean

**Goal.** Keep the repository, the session's host and the server of the Tau Ceti workers clean and simple, with only what the work needs.

**Done when**
- each tracked file that is not needed is deleted, and the commit message names each one with its reason;
- no file refers to a deleted file;
- `STATUS.md` holds only the state that "The state" in `prompts/task-session.md` lists;
- no worktree, branch or reference under `refs/backup/` is left whose work is on `origin/main`;
- each folder `~/.local/state/tauceti/saved-<date>/` on the server is named in `STATUS.md` or `docs/worker-targets/targets.md`, or deleted;
- when the monitor reported low disk space: the free disk space of the session's host is above the limit of `tools/monitor.sh` (`MIN_FREE_GB`), or the reply names what takes the space and why each part is needed;
- the work is committed and pushed, and the local workspace and the remote repository are in sync.

**Tracked files.** For each file, ask what it is needed for. Look at the tools in `tools/` and the reports in `notes/` whose findings are applied. Git history keeps what is deleted: when a decision still needs a deleted report, cite it as `<commit>:<path>`.

**Files that git ignores.** Git has no copy of them. Never delete `.env`, `notes/private/` or `references/`. Delete only what a command makes again, such as build outputs and caches.

**Low disk space.** Look first at what takes the most space on the session's host: the build outputs and caches under `.lake`, the temporary files of finished sessions, and Lean toolchains. `elan toolchain gc` lists toolchains that may be unused, but it misses projects that `elan` does not know: delete one only when no `lean-toolchain` file on the host and not Tau Ceti's `main` names it. Delete what belongs to this project. Name in the reply what other projects of the owner may use, and leave it.

**The server.** The Worker's hourly `tauceti-cleanup.timer` and the cron script `tools/keep-workers-running.sh` clean it. Delete nothing by hand in the Worker's folders, because a round may use it.
