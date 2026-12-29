#!/usr/bin/env python3
"""Puts the target list and the author workers of `docs/worker-targets/` on the workers' host.

usage: HOST_SSH='ssh <options> <account>@<host>' tools/deploy-worker-targets.py [--check | --assign]

Inputs, all under `docs/worker-targets/`:
  targets.md         the target list (the format of TauCetiWorker's `docs/target-lists.md`)
  workers.tsv        one author worker per line: id, roadmap area, `on` or `off`
  notes/<Area>.md    what Tau Ceti main has for the area; it becomes the worker's `extra_roadmap_prompt`

The script reads the host's `workers.toml`, writes one entry per line of `workers.tsv`, drops
unlisted `author-` entries and keeps the other workers. It sets `github_account` for every worker
and sets the model of `repair` as described below.

`AGENT` is the agent of every worker: `claude` (Claude `CLAUDE_MODEL` at `CLAUDE_EFFORT`) or `codex`
(Codex `CODEX_MODEL` at `CODEX_EFFORT`).
One build of a worker starts at most `LEAN_THREADS` Lean processes (`LEAN_NUM_THREADS` in `env`; the
Worker's own default is 4), and one of an author in `WIDE_BUILDS` at most `WIDE_THREADS`; all workers
together run at most `LEAN_PLACES`, because they must fit in the memory of the host.
With `claude` every author entry and the entry of `repair` have `ignore_quota = true`: a worker starts
its rounds without pacing, also while the usage service refuses its readings. With `codex` the Worker's default pacing holds. "Quota"
in `docs/worker-targets/README.md` has the reason and the condition, and says when `AGENT` changes.

No worker reviews ("No reviews" in `docs/worker-targets/README.md`). The script stops, and changes
nothing on the host, in two cases:
  - an entry of the new `workers.toml`, switched on or off, has the phase `review` or no list
    `only` (the Worker then runs every phase, `review` included);
  - the host still holds a prepared review: the Worker posts it at the next start of a worker, also
    of a worker without the phase `review`.
It checks the list with `tauceti _targets-inspect` and the settings
with `tauceti workers apply --check` on the host, and only then replaces the lists and
`workers.toml` and runs `tauceti workers apply`. A worker reads its list at the start of each round,
and the Worker restarts a changed worker after its round. A worker that is no longer in `workers.tsv`
stops at once, also in the middle of a round. A worker set to `off`
while it is in a round stays on; run the script again when the worker is between rounds to switch it
off. So set a worker to `off` first, and drop its line when it is off. With `--check` nothing on the
host changes.

With `--assign` the script works out which author workers are on and in which area, rewrites
`workers.tsv` and prints each change; nothing on the host changes. A job is an open repair of a pull
request of ours (`open_repairs`) or, with `NEW_TARGETS`, a target that can start. Each area gets as many authors as it has
jobs, the jobs with the longest chains first (`chains`), at most `AUTHOR_LIMIT` in all. An author that is
in a round keeps its area. Read the changes, and then run the script without an option.

On the host every worker has the id `ID_PREFIX` + its name (`workers.tsv`, `repair`),
because Tau Ceti's `COORDINATION.md` §6 asks for globally unique owner ids and the
Worker writes the worker's id as the owner of its claims.

`HOST_SSH` is the command that runs a shell command on the host, and `AGENT_LOGIN_DIR` the folder below
its home with the login of the agents. They are in `.env`, not in the repository.
"""
import contextlib
import datetime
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
# Whether the authors start new targets. With `False` they only finish our open pull requests
# ("Workers" in STATUS.md), and `--assign` counts only repairs.
NEW_TARGETS = False
AGENT = "claude"
CLAUDE_MODEL = "claude-opus-5-6"
CLAUDE_EFFORT = "high"
CODEX_MODEL = "gpt-6.2-sol"
CODEX_EFFORT = "high"
LEAN_THREADS = "1"
# Faster builds, in steps (the entry "Builds of the workers" of STATUS.md): the builds of all workers together run
# at most LEAN_PLACES Lean processes, by the shared limit of the Worker's Lean starter (`scripts/lean`,
# TAUCETI_LEAN_SLOTS), and one build of an author in WIDE_BUILDS starts up to WIDE_THREADS. The starter does not
# wait at all when the files of the limit are missing, so each deploy writes them first.
LEAN_PLACES = 10
WIDE_BUILDS = set()
WIDE_THREADS = "2"
PROMPT_LIMIT = 4096
# The Worker ends a round after this time and discards what the round has not pushed; its own default is
# six hours. The full build of a repair to widely imported files needs longer than that on the host.
ROUND_SECONDS = "28800"
PLACES_DIR = ".local/state/tauceti/lean-places"
# The author workers that are on together: with `repair` 18, the number that the memory of the host allows
# (fault 14 in docs/worker-targets/README.md).
AUTHOR_LIMIT = 17
# The pairs (author worker, area) that `--assign` keeps apart; the entry "Workers" of STATUS.md has the reason of each.
KEPT_OUT = set()
# The areas whose workers set Tau Ceti's `self-tested` label after their local verification
# (`self_tested`; "Workers" in docs/worker-targets/README.md); "*" is every worker that pushes.
SELF_TESTED_AREAS = {"*"}


def host(command, data=None):
    """Runs `command` in a shell on the host and returns its output."""
    prefix = os.environ.get("HOST_SSH")
    if not prefix:
        sys.exit("HOST_SSH is not set")
    result = subprocess.run(shlex.split(prefix) + [command], input=data, capture_output=True, text=True)
    if result.returncode != 0:
        sys.exit(f"host command failed ({command[:60]}…): {result.stdout[-400:]}{result.stderr[-400:]}")
    return result.stdout


def worker_status():
    """The workers as the Worker's status shows them. The command ends with an error when a worker has
    failed, but its answer is complete."""
    try:
        return json.loads(host(f"{TAUCETI} workers status --json || true"))["workers"]
    except (ValueError, KeyError):
        sys.exit("the Worker gives no complete status, so nothing changed")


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


def author_entry(worker, area, enabled, targets_path, agent, home):
    lines = [
        f'id = "{host_id(worker)}"',
        f'github_account = "{GITHUB_ACCOUNT}"',
        f"enabled = {'true' if enabled else 'false'}",
        "only = " + json.dumps(["rebase", "fix-ci", "fix"] + ["roadmap"] * NEW_TARGETS),
        "auto_refresh = true",
        f'roadmap_only = "{"" if area == "*" else area}"',
        f"roadmap_targets = {json.dumps(targets_path)}",
        "full_quality = true",
    ] + self_tested_lines(area)
    notes = ROOT / "notes" / f"{area}.md"
    if notes.exists():
        text = notes.read_text().strip()
        if len(text) > PROMPT_LIMIT:
            sys.exit(f"{notes}: {len(text)} characters, the limit is {PROMPT_LIMIT}")
        lines.append("extra_roadmap_prompt = " + json.dumps(text, ensure_ascii=False))
    lines.append(env_line(worker, home, **login(home)))
    return "\n".join(lines + model_lines(agent)) + "\n"


def login(home):
    """The variables that give the agents of a worker the owner's year-long login (fault 4 in
    docs/worker-targets/README.md). The usage of the week is read with the ordinary login, because the
    year-long one cannot do that. A worker on Codex has them too: a worker records the folder of its Claude
    login once, and one that recorded the ordinary login fails when it goes back to Claude."""
    folder = os.environ.get("AGENT_LOGIN_DIR")
    if not folder:
        sys.exit("AGENT_LOGIN_DIR is not set")
    return {"CLAUDE_CONFIG_DIR": f"{home}/{folder}", "TAUCETI_CLAUDE_USAGE_CREDENTIALS": f"{home}/.claude"}


def self_tested_lines(area):
    """The `self_tested` line of a worker of `area`; `None` for the workers of no single area."""
    return ["self_tested = true"] if "*" in SELF_TESTED_AREAS or area in SELF_TESTED_AREAS else []


def env_line(worker, home, **variables):
    """The `env` line of a worker's entry: `variables`, the number of Lean processes of one build, one
    thread for each of them, the shared limit, and the time limit of a round."""
    variables["LEAN_NUM_THREADS"] = WIDE_THREADS if worker in WIDE_BUILDS else LEAN_THREADS
    variables["TAUCETI_LEAN_PROCESS_THREADS"] = "1"
    variables["TAUCETI_LEAN_SLOTS"] = f"{home}/{PLACES_DIR}"
    variables["TAUCETI_ROUND_TIMEOUT"] = ROUND_SECONDS
    return "env = { " + ", ".join(f'{name} = "{value}"' for name, value in variables.items()) + " }"


def model_lines(agent):
    """The lines of a worker's entry that set its agent, its model, its effort and its pacing."""
    model, effort = (CLAUDE_MODEL, CLAUDE_EFFORT) if agent == "claude" else (CODEX_MODEL, CODEX_EFFORT)
    pacing = ["ignore_quota = true"] if agent == "claude" else []
    return [f'agent = "{agent}"', f'author_model = "{model}"', f'author_effort = "{effort}"'] + pacing


def retained_entry(block, home):
    """Pin a retained worker's GitHub account and set the model of `repair`."""
    worker = base_name(block_id(block))
    block = re.sub(r"(?m)^[ \t]*github_account[ \t]*=[^\n]*(?:\n|$)", "", block)
    block = f'github_account = "{GITHUB_ACCOUNT}"\n' + block
    if worker != "repair":
        return block
    agent = AGENT
    lines = [l for l in block.rstrip("\n").split("\n")
             if not re.match(r"(agent|author_effort|author_model|pace(_codex|_claude)?|ignore_quota|env|self_tested) =", l)]
    lines += self_tested_lines(None)
    lines.append(env_line(worker, home, **login(home)))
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


def open_repairs():
    """The pull requests of ours that wait for a repair by us, with their areas: a merge conflict, a
    failed build, or a review (the newest scoreboard) that is newer than the head commit and asks for
    changes. The labels `awaiting-…` come hours late, so they do not count. A repair that a worker passed
    over since that review, because our answer waits for a new review, is none; the workers' logs say so."""
    query = """{ search(first: 100, type: ISSUE, query: "repo:TauCetiProject/TauCeti is:pr is:open author:%s") {
      issueCount nodes { ... on PullRequest { number labels(first: 20) { nodes { name } }
        commits(last: 1) { nodes { commit { committedDate } } }
        comments(last: 40) { nodes { updatedAt body } } } } } }"""
    result = subprocess.run(["gh", "api", "graphql", "-f", "query=" + query % GITHUB_ACCOUNT], capture_output=True, text=True)
    if result.returncode != 0:
        sys.exit("GitHub gives no list of our pull requests, so nothing changed: " + result.stderr[-300:])
    found = json.loads(result.stdout)["data"]["search"]
    if not found["nodes"]:
        sys.exit("GitHub names no open pull request of ours, so nothing changed")
    if found["issueCount"] > len(found["nodes"]):
        sys.exit("more than 100 open pull requests: open_repairs must read more pages")
    log = host("date +%z; cd ~/.local/state/tauceti/workers/logs && find . -name 'work-*.log' -mtime -2 -exec "
               "grep -hE 'fix #[0-9]+: (not actionable on a fresh read|author contest awaiting)' {} + || true")
    passed = passed_over(log)
    return {str(p["number"]): area for p in found["nodes"]
            for area in [repair_area(p, passed.get(str(p["number"]), ""))] if area}


def passed_over(log):
    """The last time (UTC) that a worker passed over the repair of each pull request, from `log`: the
    offset of the host's clock, and then lines of the workers' logs, which have the host's local time."""
    offset, _, lines = log.partition("\n")
    times = {}
    for time, n in re.findall(r"(?m)^(\d{4}-\d\d-\d\d \d\d:\d\d:\d\d) .*fix #(\d+): (?:not actionable|author contest)", lines):
        utc = datetime.datetime.strptime(time + offset.strip(), "%Y-%m-%d %H:%M:%S%z").astimezone(datetime.timezone.utc)
        times[n] = max(times.get(n, ""), utc.strftime("%Y-%m-%dT%H:%M:%SZ"))
    return times


def repair_area(p, passed):
    """The area of the pull request `p` of `open_repairs` when it waits for a repair, else `None`;
    `passed` is the last time that a worker passed the repair over."""
    labels = {l["name"] for l in p["labels"]["nodes"]}
    area = next((l.removeprefix("roadmap/") for l in sorted(labels) if l.startswith("roadmap/")), None)
    if "bors-staging" in labels:
        return None
    if labels & {"merge-conflict", "ci-failed"}:
        return area
    boards = [(c["updatedAt"], c["body"]) for c in p["comments"]["nodes"] if "<!--tauceti-scoreboard-->" in c["body"]]
    if not boards or "## AI review — approved" in max(boards)[1]:
        return None
    if max(boards)[0] < max(passed, p["commits"]["nodes"][0]["commit"]["committedDate"]):
        return None
    return area


def jobs(text, repairs):
    """The areas of the jobs, one entry per job, the longest chains of the target list `text` first."""
    rank = {slug: total for total, _, slug, _, _ in chains(text)}
    flying = {n: slug for slug, n in re.findall(r"(?m)^- \[~\] `([^`]+)`.*in flight: #(\d+)", text)}
    found = [(rank.get(flying.get(n), 0), area) for n, area in repairs.items()]
    found += [(total, area) for total, _, _, area, state in chains(text) if state == " " and NEW_TARGETS]
    return [area for _, area in sorted(found, key=lambda j: -j[0])]


def assign(rows, areas, busy):
    """`rows` (worker, area, on) with the authors spread over the jobs `areas` (`jobs`), and the areas of
    the jobs that get no author. The authors in `busy` are in a round and keep their area."""
    place = {w: a for w, a, _ in rows if w in busy}
    left = list(areas)
    for area in place.values():
        if area in left:
            left.remove(area)
    free = [(w, a, on) for w, a, on in rows if w not in busy]
    unmet = []
    for area in left:
        fit = [x for x in free if (x[0], area) not in KEPT_OUT] if len(place) < AUTHOR_LIMIT else []
        if not fit:
            unmet.append(area)
            continue
        best = min(fit, key=lambda x: (x[1] != area, x[1] in left, not x[2], x[0] not in [w for w, _ in KEPT_OUT]))
        free.remove(best)
        place[best[0]] = area
    return [(w, place.get(w, a), w in place) for w, a, _ in rows], unmet


def write_assignment(rows, text):
    """Rewrites workers.tsv by `assign`, and prints the changes."""
    status = worker_status()
    busy = {base_name(w["id"]) for w in status if w.get("alive") and w.get("state") == "running" and w.get("phase")}
    known = set(re.findall(r"(?m)^## (\S+)$", text))
    found = jobs(text, open_repairs())
    if set(found) - known:
        print("  jobs in areas that targets.md does not have:", ", ".join(sorted(set(found) - known)))
        found = [a for a in found if a in known]
    new, unmet = assign([(w, a, on) for w, a, on, _ in rows], found, busy)
    print(f"{len(found)} jobs, {len(busy)} workers in a round, {sum(on for _, _, on in new)} authors on")
    path = ROOT / "workers.tsv"
    lines = path.read_text()
    for (w, a, on, _), (_, b, now) in zip(rows, new):
        if (a, on) != (b, now):
            print(f"  {w}: {a} {'on' if on else 'off'} -> {b} {'on' if now else 'off'}")
            lines = re.sub(rf"(?m)^{re.escape(w)}\s.*$", f"{w}\t{b}\t{'on' if now else 'off'}", lines)
    if unmet:
        print("  jobs without an author:", ", ".join(unmet))
    path.write_text(lines)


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
    for line in (ROOT / "workers.tsv").read_text().splitlines():
        if line.strip() and not line.startswith("#"):
            fields = line.split()
            worker, area, state = fields[:3]
            if not worker.startswith("author-") or state not in ("on", "off") or len(fields) != 3:
                sys.exit(f"workers.tsv: bad line: {line}")
            rows.append((worker, area, state == "on", AGENT))
    text = by_chains((ROOT / "targets.md").read_text())
    areas = set(re.findall(r"(?m)^## ([A-Za-z0-9_-]+)\s*$", text))
    for worker, area, enabled, _ in rows:
        if enabled and area != "*" and area not in areas:
            sys.exit(f"{worker}: the list targets.md has no area {area}")

    if set(sys.argv[1:]) - {"--check", "--assign"}:
        sys.exit("the options are --check and --assign")
    if "--assign" in sys.argv[1:]:
        return write_assignment(rows, text)

    home = host("printf %s \"$HOME\"")
    path = f"{home}/.config/tauceti/targets.md"
    current = host(f"cat {REMOTE_DIR}/workers.toml")
    head, *blocks = re.split(r"(?m)^\[\[workers\]\]\n", current)
    by_id = {block_id(b): b.rstrip("\n") + "\n" for b in blocks}
    states = {w["id"]: w.get("state") for w in worker_status() if w.get("alive")}
    entries = [retained_entry(b, home) for i, b in by_id.items() if not base_name(i).startswith("author-")]
    # An author worker switched off while it is in a round stays on until a later run.
    finishing = [w for w, _, e, _ in rows
                 if not e and states.get(host_id(w)) == "running" and is_enabled(by_id.get(host_id(w), "enabled = false"))]
    entries += [author_entry(w, a, e or w in finishing, path, g, home) for w, a, e, g in rows]
    new = head + "".join("[[workers]]\n" + e + "\n" for e in entries)
    if reviewing := reviewing_workers(new):
        sys.exit(f"these workers could review, so nothing was deployed: {', '.join(reviewing)}. "
                 "Give each a list `only` without `review`, or remove it (`tauceti workers remove <id>`)")
    if prepared := prepared_reviews():
        sys.exit("these prepared reviews wait on the host and the next start of a worker would post them, "
                 "so nothing was deployed: " + ", ".join(prepared))

    tmp = f"new-{os.getpid()}"  # each run has its own files: a check may run during a deployment
    try:
        host(f"cat > {path}.{tmp}", text)
        summary = json.loads(host(f"{TAUCETI} _targets-inspect --file {path}.{tmp}"))["summary"]
        print("targets.md:", summary)
        print("longest chains waiting on an item that can start (~ in flight); all items / targets only:")
        for total, targets, slug, area, state in chains(text)[:15]:
            print(f"  {total:2d} {targets:2d}  [{state}] {slug} ({area})")
        host(f"cat > {REMOTE_DIR}/workers.toml.{tmp}", new)
        # No pipe here: `host` stops the script when the check refuses the settings.
        print(host(f"{TAUCETI} workers --config {REMOTE_DIR}/workers.toml.{tmp} apply --check 2>&1").strip().splitlines()[-1])
        if check_only:
            print("checked; nothing changed on the host")
            return
        host(f"mkdir -p {home}/{PLACES_DIR} && cd {home}/{PLACES_DIR} && for i in $(seq 0 31); do : >> slot-$i; done"
             f" && echo {LEAN_PLACES} > limit.new && mv limit.new limit")
        host(
            f"cd {REMOTE_DIR} && cp -p workers.toml workers.toml.before-deploy"
            + f" && mv targets.md.{tmp} targets.md"
            + f" && mv workers.toml.{tmp} workers.toml"
        )
        print(host(f"{TAUCETI} workers apply 2>&1").strip().splitlines()[-1])
        for worker, area, enabled, agent in rows:
            print(f"{host_id(worker)}: {area}, {'on' if enabled else 'off'}, {agent}")
        if finishing:
            print("switched off, but in a round; kept on until a later run:", ", ".join(map(host_id, finishing)))
    finally:
        # A run that fails leaves none of its files on the host, and its own message stays the last one.
        with contextlib.suppress(SystemExit):
            host(f"rm -f {REMOTE_DIR}/*.{tmp}")


if __name__ == "__main__":
    main()
