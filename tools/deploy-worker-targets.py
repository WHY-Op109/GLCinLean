#!/usr/bin/env python3
"""Puts the target list and the author workers of `docs/worker-targets/` on the workers' host.

usage: HOST_SSH='ssh <options> <account>@<host>' tools/deploy-worker-targets.py [--check]

Inputs, all under `docs/worker-targets/`:
  targets.md         the target list (the format of TauCetiWorker's `docs/target-lists.md`)
  workers.tsv        one author worker per line: id, roadmap area, `on` or `off`
  notes/<Area>.txt   what Tau Ceti main has for the area; it becomes the worker's `extra_roadmap_prompt`
  followups.md       a second target list: follow-up pull requests that improve merged code of ours
  followups.tsv      the follow-up workers, in the format of `workers.tsv`; each authors only from
                     `followups.md` (`only = ["roadmap"]`), with `notes/followups.txt` as its
                     `extra_roadmap_prompt`; the area `*` lets the worker take items of every area

While a follow-up worker is on, the script also writes `author-followup-repair`: it runs only the
stages `rebase`, `fix-ci` and `fix`, limited by the Worker's `TAUCETI_PR` to the open pull requests
of `GITHUB_ACCOUNT` that carry the marker of an item of `followups.md` and are not in the merge
queue (label `bors-staging`), read from GitHub at each run. The Worker treats a pull request named
in `TAUCETI_PR` as explicitly requested, which overrides its guard for pull requests in the merge
queue; a queued pull request is therefore left out of the list, and the worker is switched off when
the list is empty, since an empty `TAUCETI_PR` means every pull request. Run the script again when
the list changes.

The script reads the host's `workers.toml`, writes one entry per line of `workers.tsv`, drops
unlisted `author-` entries and keeps the other workers. It sets `github_account` for every worker
and sets the model and pace of `repair` as described below.

`AGENT` is the agent of every worker: `claude` (Claude `CLAUDE_MODEL` at
`CLAUDE_EFFORT`; the follow-up workers at `FOLLOWUP_CLAUDE_EFFORT`) or `codex` (Codex `CODEX_MODEL`
at `CODEX_EFFORT`).
One build of a worker starts at most `LEAN_THREADS` Lean processes (`LEAN_NUM_THREADS` in `env`; the
Worker's own default is 4), because all workers together must fit in the memory of the host.
Every worker has `ignore_quota = true`: it ignores its pace and the faults of the usage reading,
and stops only at the provider's hard limit. "Quota" in `docs/worker-targets/README.md` says when
`AGENT` changes.

No worker reviews ("No reviews" in `docs/worker-targets/README.md`). The script stops, and changes
nothing on the host, in two cases:
  - an entry of the new `workers.toml`, switched on or off, has the phase `review` or no list
    `only` (the Worker then runs every phase, `review` included);
  - the host still holds a prepared review: the Worker posts it at the next start of a worker, also
    of a worker without the phase `review`.
It checks each list (`targets.md`, `followups.md`) with `tauceti _targets-inspect` and the settings
with `tauceti workers apply --check` on the host, and only then replaces the lists and
`workers.toml` and runs `tauceti workers apply`. A worker reads its list at the start of each round,
and the Worker restarts a changed worker after its round. A worker that is no longer in its table
(`workers.tsv`, `followups.tsv`) stops at once, also in the middle of a round. A worker set to `off`
while it is in a round stays on; run the script again when the worker is between rounds to switch it
off. So set a worker to `off` first, and drop its line when it is off. With `--check` nothing on the
host changes.

On the host every worker has the id `ID_PREFIX` + its name (`workers.tsv`, `repair`),
because Tau Ceti's `COORDINATION.md` §6 asks for globally unique owner ids and the
Worker writes the worker's id as the owner of its claims.

`HOST_SSH` is the command that runs a shell command on the host. It is not stored in the repository.
"""
import json
import os
import pathlib
import re
import shlex
import subprocess
import sys
import tomllib

ROOT = pathlib.Path(__file__).resolve().parent.parent / "docs" / "worker-targets"
REMOTE_DIR = "$HOME/.config/tauceti"
TAUCETI = "$HOME/.local/bin/tauceti"
GITHUB_ACCOUNT = "WHY-Op109"
ID_PREFIX = "why-op109-"
AGENT = "claude"
CLAUDE_MODEL = "claude-opus-5-5"
CLAUDE_EFFORT = "high"
FOLLOWUP_CLAUDE_EFFORT = "medium"
CODEX_MODEL = "gpt-6.2-sol"
CODEX_EFFORT = "high"
PACE_CLAUDE = "0:90,100:90"
LEAN_THREADS = "2"
PROMPT_LIMIT = 4096
# The areas whose workers set Tau Ceti's `self-tested` label after their local verification
# (`self_tested`; "Workers" in docs/worker-targets/README.md); "*" is every worker that pushes.
SELF_TESTED_AREAS = {"SchemeAndStackFoundations"}


def host(command, data=None):
    """Runs `command` in a shell on the host and returns its output."""
    prefix = os.environ.get("HOST_SSH")
    if not prefix:
        sys.exit("HOST_SSH is not set")
    result = subprocess.run(shlex.split(prefix) + [command], input=data, capture_output=True, text=True)
    if result.returncode != 0:
        sys.exit(f"host command failed ({command[:60]}…): {result.stdout[-400:]}{result.stderr[-400:]}")
    return result.stdout


def host_id(name):
    """The id on the host of the worker called `name` here."""
    return ID_PREFIX + name


def base_name(worker_id):
    """The name here of the worker with the id `worker_id` on the host."""
    return worker_id.removeprefix(ID_PREFIX)


def block_id(block):
    return re.search(r'(?m)^id = "([^"]+)"', block).group(1)


def is_enabled(block):
    return not re.search(r"(?m)^enabled = false", block)


def author_entry(worker, area, enabled, targets_path, agent, followup=False):
    lines = [
        f'id = "{host_id(worker)}"',
        f'github_account = "{GITHUB_ACCOUNT}"',
        f"enabled = {'true' if enabled else 'false'}",
        'only = ["roadmap"]' if followup else 'only = ["rebase", "fix-ci", "fix", "roadmap"]',
        "auto_refresh = true",
        f'roadmap_only = "{"" if area == "*" else area}"',
        f"roadmap_targets = {json.dumps(targets_path)}",
        "full_quality = true",
    ] + self_tested_lines(area)
    notes = ROOT / "notes" / ("followups.txt" if followup else f"{area}.txt")
    if notes.exists():
        text = " ".join(notes.read_text().split())
        if len(text) > PROMPT_LIMIT:
            sys.exit(f"{notes}: {len(text)} characters, the limit is {PROMPT_LIMIT}")
        lines.append("extra_roadmap_prompt = " + json.dumps(text, ensure_ascii=False))
    lines += ["ignore_quota = true", env_line()]
    return "\n".join(lines + model_lines(agent, followup)) + "\n"


def followup_repair_entry(prs):
    """The worker that repairs the open follow-up pull requests `prs`, and nothing else; off when `prs` is empty."""
    lines = [
        f'id = "{host_id("author-followup-repair")}"',
        f'github_account = "{GITHUB_ACCOUNT}"',
        f"enabled = {'true' if prs else 'false'}",
        'only = ["rebase", "fix-ci", "fix"]',
        "auto_refresh = true",
        "full_quality = true",
        *self_tested_lines(None),
        "ignore_quota = true",
        env_line(TAUCETI_PR=",".join(map(str, prs))),
    ]
    return "\n".join(lines + model_lines(AGENT)) + "\n"


def open_followup_prs(text):
    """The open pull requests of `GITHUB_ACCOUNT` outside the merge queue whose target marker names an item of `text`."""
    slugs = set(re.findall(r"(?m)^- \[[ ~x]\] `([^`]+)`", text))
    out = subprocess.run(
        ["gh", "pr", "list", "-R", "TauCetiProject/TauCeti", "--author", GITHUB_ACCOUNT, "--state", "open",
         "--limit", "200", "--json", "number,body,labels"], capture_output=True, text=True, check=True).stdout
    prs = []
    for pr in json.loads(out):
        m = re.search(r'tauceti-target:v1 (\{.*?\})-->', pr["body"] or "")
        queued = any(label["name"].lower() == "bors-staging" for label in pr["labels"])
        if m and json.loads(m.group(1)).get("id") in slugs and not queued:
            prs.append(pr["number"])
    return sorted(prs)


def self_tested_lines(area):
    """The `self_tested` line of a worker of `area`; `None` for the workers of no single area."""
    return ["self_tested = true"] if "*" in SELF_TESTED_AREAS or area in SELF_TESTED_AREAS else []


def env_line(**variables):
    """The `env` line of a worker's entry: `variables`, and the number of Lean processes of one build."""
    variables["LEAN_NUM_THREADS"] = LEAN_THREADS
    return "env = { " + ", ".join(f'{name} = "{value}"' for name, value in variables.items()) + " }"


def model_lines(agent, followup=False):
    """The lines of a worker's entry that set its agent, its effort and its pace."""
    if agent == "claude":
        effort = FOLLOWUP_CLAUDE_EFFORT if followup else CLAUDE_EFFORT
        return [f'agent = "{agent}"', f'author_model = "{CLAUDE_MODEL}"', f'author_effort = "{effort}"', f'pace = "{PACE_CLAUDE}"']
    return [f'agent = "{agent}"', f'author_model = "{CODEX_MODEL}"', f'author_effort = "{CODEX_EFFORT}"', 'pace = "0:100"']


def retained_entry(block):
    """Pin a retained worker's GitHub account and set its model or pace where specified."""
    worker = base_name(block_id(block))
    block = re.sub(r"(?m)^[ \t]*github_account[ \t]*=[^\n]*(?:\n|$)", "", block)
    block = f'github_account = "{GITHUB_ACCOUNT}"\n' + block
    if worker != "repair":
        return block
    agent = AGENT
    lines = [l for l in block.rstrip("\n").split("\n")
             if not re.match(r"(agent|author_effort|author_model|pace|ignore_quota|env|self_tested) =", l)]
    lines += self_tested_lines(None) + ["ignore_quota = true"]
    lines.append(env_line())
    return "\n".join(lines + model_lines(agent)) + "\n"


def chains(text):
    """For each item of the target list `text` that can start or is in flight, its area and the length of
    the longest chain of open items that wait on it, the item included: counted over every open item,
    and over the items above `## Notes (not targets)` only (the notes are items that the Worker does not
    see). An item of `needs:` that is not in the list counts as landed."""
    items, area, in_notes = {}, None, False
    for line in text.splitlines():
        if line.startswith("## "):
            area, in_notes = line[3:].strip(), line.startswith("## Notes")
            continue
        m = re.match(r"- \[([ ~x])\] `([^`]+)`(.*)$", line)
        if m:
            need = re.search(r"needs: ([^;)]*)", m.group(3))
            items[m.group(2)] = {"state": m.group(1), "area": area, "note": in_notes,
                                 "needs": re.findall(r"`([^`]+)`", need.group(1)) if need else []}
    waiting = {k: [u for u, v in items.items() if k in v["needs"] and u != k and v["state"] != "x"]
               for k in items}

    def length(k, notes, seen=()):
        if k in seen:
            return 0
        users = [u for u in waiting[k] if notes or not items[u]["note"]]
        return 1 + max((length(u, notes, seen + (k,)) for u in users), default=0)

    ready = [k for k, v in items.items() if v["state"] != "x" and not v["note"]
             and all(items.get(n, {"state": "x"})["state"] == "x" for n in v["needs"])]
    return sorted(((length(k, True), length(k, False), k, items[k]["area"], items[k]["state"]) for k in ready),
                  reverse=True)


def by_chains(text):
    """`text`, the target list, with the items that can start first in each area, the longest chains
    first (`chains`): the Worker takes an area's items in file order (its `docs/target-lists.md`)."""
    rank = {slug: (-total, -targets) for total, targets, slug, _, _ in chains(text)}
    out, block = [], []

    def flush():
        key = lambda line: rank.get(re.match(r"- \[.\] `([^`]+)`", line).group(1), (1, 0))
        first = sorted((l for l in block if re.match(r"- \[ \] `([^`]+)`", l)
                        and re.match(r"- \[ \] `([^`]+)`", l).group(1) in rank), key=key)
        out.extend(first + [l for l in block if l not in first])
        block.clear()

    in_area = False
    for line in text.splitlines():
        if line.startswith("## "):
            flush()
            in_area = not line.startswith("## Notes")
            out.append(line)
        elif in_area and line.startswith("- ["):
            block.append(line)
        else:
            flush()
            out.append(line)
    flush()
    return "\n".join(out) + ("\n" if text.endswith("\n") else "")


def reviewing_workers(toml_text):
    """The ids of the workers in `toml_text`, switched on or off, that could review a pull request."""
    return [w.get("id", "?") for w in tomllib.loads(toml_text).get("workers", [])
            if not isinstance(w.get("only"), list) or not w["only"] or "review" in w["only"]]


def prepared_reviews():
    """The reviews on the host that wait to be posted: the folders that the Worker keeps for them, and
    the retained GitHub writes that hold a scoreboard."""
    return host(
        "find $HOME/.local/share/tauceti/state/*/review-work -mindepth 1 -maxdepth 1 -type d 2>/dev/null; "
        "grep -rlF '<!--tauceti-scoreboard-->' $HOME/.local/state/tauceti/github-shared/outbox 2>/dev/null; true"
    ).split()


def main():
    check_only = "--check" in sys.argv[1:]
    rows = []
    for table, followup in (("workers.tsv", False), ("followups.tsv", True)):
        path = ROOT / table
        if not path.exists():
            continue
        for line in path.read_text().splitlines():
            if line.strip() and not line.startswith("#"):
                fields = line.split()
                worker, area, state = fields[:3]
                if not worker.startswith("author-") or state not in ("on", "off") or len(fields) != 3:
                    sys.exit(f"{table}: bad line: {line}")
                rows.append((worker, area, state == "on", AGENT, followup))
    lists = {False: "targets.md", True: "followups.md"}
    texts = {f: (ROOT / name).read_text() for f, name in lists.items() if (ROOT / name).exists()}
    if False in texts:
        texts[False] = by_chains(texts[False])
    for worker, area, enabled, _, followup in rows:
        areas = set(re.findall(r"(?m)^## ([A-Za-z0-9_-]+)\s*$", texts.get(followup, "")))
        if enabled and area != "*" and area not in areas:
            sys.exit(f"{worker}: the list {lists[followup]} has no area {area}")

    home = host("printf %s \"$HOME\"")
    paths = {f: f"{home}/.config/tauceti/{name}" for f, name in lists.items()}
    current = host(f"cat {REMOTE_DIR}/workers.toml")
    head, *blocks = re.split(r"(?m)^\[\[workers\]\]\n", current)
    by_id = {block_id(b): b.rstrip("\n") + "\n" for b in blocks}
    states = {w["id"]: w.get("state") for w in json.loads(host(f"{TAUCETI} workers status --json"))["workers"]}
    entries = [retained_entry(b) for i, b in by_id.items() if not base_name(i).startswith("author-")]
    # An author worker switched off while it is in a round stays on until a later run.
    finishing = [w for w, _, e, _, _ in rows
                 if not e and states.get(host_id(w)) == "running" and is_enabled(by_id.get(host_id(w), "enabled = false"))]
    entries += [author_entry(w, a, e or w in finishing, paths[f], g, f) for w, a, e, g, f in rows]
    repair_prs = []
    if True in texts and any(e and f for _, _, e, _, f in rows):
        repair_prs = open_followup_prs(texts[True])
        entries.append(followup_repair_entry(repair_prs))
    new = head + "".join("[[workers]]\n" + e + "\n" for e in entries)
    if reviewing := reviewing_workers(new):
        sys.exit(f"these workers could review, so nothing was deployed: {', '.join(reviewing)}. "
                 "Give each a list `only` without `review`, or remove it (`tauceti workers remove <id>`)")
    if prepared := prepared_reviews():
        sys.exit("these prepared reviews wait on the host and the next start of a worker would post them, "
                 "so nothing was deployed: " + ", ".join(prepared))

    tmp = f"new-{os.getpid()}"  # each run has its own files: a check may run during a deployment
    for f, text in texts.items():
        host(f"cat > {paths[f]}.{tmp}", text)
        summary = json.loads(host(f"{TAUCETI} _targets-inspect --file {paths[f]}.{tmp}"))["summary"]
        print(f"{lists[f]}:", summary)
        if not f:
            print("longest chains waiting on an item that can start (~ in flight); all items / targets only:")
            for total, targets, slug, area, state in chains(text)[:15]:
                print(f"  {total:2d} {targets:2d}  [{state}] {slug} ({area})")
    host(f"cat > {REMOTE_DIR}/workers.toml.{tmp}", new)
    # No pipe here: `host` stops the script when the check refuses the settings.
    print(host(f"{TAUCETI} workers --config {REMOTE_DIR}/workers.toml.{tmp} apply --check 2>&1").strip().splitlines()[-1])
    if check_only:
        host(f"rm -f {REMOTE_DIR}/*.{tmp}")
        print("checked; nothing changed on the host")
        return
    host(
        f"cd {REMOTE_DIR} && cp -p workers.toml workers.toml.before-deploy"
        + "".join(f" && mv {name}.{tmp} {name}" for f, name in lists.items() if f in texts)
        + f" && mv workers.toml.{tmp} workers.toml"
    )
    print(host(f"{TAUCETI} workers apply 2>&1").strip().splitlines()[-1])
    for worker, area, enabled, agent, followup in rows:
        print(f"{host_id(worker)}: {area}, {'on' if enabled else 'off'}, {agent}{', follow-ups' if followup else ''}")
    if finishing:
        print("switched off, but in a round; kept on until a later run:", ", ".join(map(host_id, finishing)))
    if True in texts and any(e and f for _, _, e, _, f in rows):
        print(f"{host_id('author-followup-repair')}: repairs {', '.join(f'#{n}' for n in repair_prs) or 'nothing (off)'}")


if __name__ == "__main__":
    main()
