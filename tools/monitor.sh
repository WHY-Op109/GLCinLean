#!/bin/bash
# The monitor of the workflow (prompts/task-session.md): it watches the Tau Ceti workers, our pull
# requests in Tau Ceti and the watched pull requests of others. It prints the events and exits
# when one of these happens, and its exit wakes the session:
#   - an enabled worker has a fault that persists, or has no process, or the Worker's manager is
#     offline (a worker that workers.toml disables is not watched, and a worker that only
#     repairs and finds nothing to repair is no event);
#   - a pull request of ours is closed without a merge;
#   - pull requests of ours have landed on Tau Ceti main (LANDED; the landings are read from the
#     `Source-PR:` trailer and the target marker of the commits of main, and a marker with
#     `"partial":true` is shown as partial; reported together, at most every LANDED_SECONDS, but at once
#     when one of them is partial or releases an open item or a note of targets.md; a landing that
#     targets.md shows already is passed over, and one that it still does not show is reported again
#     after LANDED_SECONDS; an item in flight whose pull request is closed as merged counts too);
#   - a pull request of another contributor, on GitHub or on Forgejo, that an open item or a note of
#     targets.md waits for has landed on Tau Ceti main, or was closed on GitHub without landing (WAITED);
#   - a worker has started its second or third repair round at the present head of an open pull request
#     of ours (ATTEMPTS; at the third the Worker's next selection closes it; only when HOST_SSH is set);
#   - the kernel killed a process of the workers for lack of memory since the last poll (KILL; only
#     when HOST_SSH is set);
#   - open pull requests of ours whose target marker names an item that docs/worker-targets/
#     targets.md does not show in flight (OPENED; reported with LANDED, or alone when the last
#     report of either is OPENED_SECONDS old);
#   - a new tag of Tau Ceti (`main-YYYY-MM-DD` or `v…`) has its trusted cache and is ahead of the pin
#     of lake-manifest.json (TAG): the session moves the pin;
#   - for IDLE_SECONDS, at least a third of the enabled author workers have had nothing to author
#     (IDLE): the planner's target pass of prompts/task-start.md;
#   - a watched pull request is merged or closed;
#   - the free disk space of the volume that holds the repository falls below MIN_FREE_GB (checked
#     every DISK_SECONDS): the session then runs prompts/task-clean.md;
#   - the workers' host has less than MIN_HOST_MEM_GB of memory that can be freed, or its /tmp is
#     more than MAX_HOST_TMP_PERCENT full (checked at each poll, only when HOST_SSH is set);
#   - every build of the workers seems to wait for memory (STALL; fault 14 in
#     docs/worker-targets/README.md): polls at least STALL_SECONDS apart, with no other result
#     between them, show at least two `lake build` and no `lean` process in the workers' slice, and
#     more than 29 GiB of memory in use there (only when HOST_SSH is set);
#   - 90% of the Claude week is used, by the Worker's last reading on the workers' host (only when
#     HOST_SSH is set), or workers of Claude or of Codex begin to wait for the provider's week
#     because it is exhausted (QUOTA; "Quota" in docs/worker-targets/README.md says what the session then does);
#   - our GitHub account posted or edited a review (a scoreboard) in Tau Ceti, or a worker on the
#     host ran a review round (the second only when HOST_SSH is set). None of our workers may review
#     ("No reviews" in docs/worker-targets/README.md), so each such review is an event (REVIEW). When
#     this check did not work for a day, the daily event says so;
#   - DAY_SECONDS (one day) have passed since the last daily event, whatever other events came between.
# On Codex it prints a reminder of what to do next after the events. It runs no model. The state is kept in a file, so a new run reports only what changed.
#
# The faults of a worker. An enabled worker has a fault when its state is `failed`, `stopped`,
# `exited`, `crashed` or `backoff`, when it shows a failure reason, when it has no process, or when
# the Worker has started it again since the last poll. A failure reason or a `backoff` that means
# that the worker has nothing to do (is_idle) is no fault. Most faults end by themselves within
# minutes: the manager starts a failed worker again, and a worker in `backoff` tries its next
# round. So a fault is an event only in these cases:
#   - every poll of the last WORKER_FAULT_MINUTES showed the worker with a fault;
#   - the worker shows the same failure reason for the third time within one day (the numbers in
#     a reason are not compared, and polls in a row with the same reason count once);
#   - the worker has no process and its state is not `failed` or `stopped` (for example
#     `missing`): the manager does not start such a worker again. This is an event at once.
# After its event, a worker gives a new event only after a poll that shows it without a fault.
#
# Usage, from the root of the repository; it ends at the first event:
#   tools/monitor.sh [OWNER/REPO#NUMBER | forgejo#NUMBER ...]
# The arguments are the watched pull requests that STATUS.md lists under "Monitor". `forgejo#NUMBER` is
# one of Tau Ceti's Forgejo site; its event comes when it lands on Tau Ceti main.
# Environment: MONITOR_STATE (default .lake/monitor-state.json), POLL_SECONDS (default 900),
# DAY_SECONDS (default 86400), LANDED_SECONDS (default 3600), OPENED_SECONDS (default 14400),
# IDLE_SECONDS (default 10800), STALL_SECONDS (default 900).
# RESET_AT (optional Unix timestamp) wakes the session once at a provider reset.
# The Worker is polled on the workers' host through HOST_SSH, never on this host. MIN_FREE_GB (default
# 20): a move of the pins can need about 10 GB for a new Mathlib cache and a new Lean toolchain.
# DISK_SECONDS (default 10800): the time between two checks of the free disk space.
# WORKER_FAULT_MINUTES (default 30): the time that a fault of a worker must last. With 0, each
# fault and each new start of a worker is an event at the first poll that shows it.
# HOST_SSH (default empty): a command that runs its last argument as a shell command on the
# workers' host, for example `ssh -o BatchMode=yes USER@HOST`. When it is empty, the workers, the
# memory and the /tmp of the host are not checked. MIN_HOST_MEM_GB (default 8): the limit for MemAvailable
# minus Shmem of /proc/meminfo; a /tmp that is kept in memory counts in Shmem, and the kernel
# cannot free it. MAX_HOST_TMP_PERCENT (default 90): the limit for the used part of /tmp.

STATE="${MONITOR_STATE:-.lake/monitor-state.json}"
POLL_SECONDS="${POLL_SECONDS:-900}"
export DAY_SECONDS="${DAY_SECONDS:-86400}"

while true; do
  events=$(python3 - "$STATE" "$@" <<'EOF'
import json, os, re, shlex, shutil, subprocess, sys, time

state_path, watched = sys.argv[1], sys.argv[2:]
try:
    old = json.load(open(state_path))
except Exception:
    old = None  # the first run records the state and reports no pull request
new = {"workers": {}, "prs": {}, "watched": {}, "manager": True, "disk_low": False,
       "disk_checked": 0, "host_mem_low": False, "host_tmp_low": False, "week_waits": [],
       "claude_week_high": False, "daily": time.time(), "reset_reported": None,
       # Landings of our pull requests: the newest commit of Tau Ceti main that was read, the
       # landings that targets.md does not show yet (`told` is the time of their last report), and
       # the time of the last report.
       "main_head": None, "landed": [], "landed_reported": 0, "opened": [],
       # The repair rounds that were reported (worker, pull request, head, count), and the number of
       # processes that the kernel has killed in the workers' slice.
       "attempts": [], "kills": None,
       # Tags of Tau Ceti: the names already handled, and the new ones whose trusted cache is
       # awaited (name: [commit, first seen]).
       "tags_seen": None, "tags_waiting": {},
       # The first poll of the present row of polls in which many author workers had nothing to
       # author, and whether that row has had its event.
       "idle_since": None, "idle_reported": False,
       # The first poll of the present row of polls in which every build waited for memory, and
       # whether that row has had its event.
       "stall_since": None, "stall_reported": False,
       # The time of our newest known review on GitHub and on the host, and of the last check that
       # worked. Our reviewer ended on 2026-12-03, so the first run reports every later review.
       "review_posted": "2026-12-03T20:00:00Z", "review_round": 1796328000, "review_checked": time.time()}
if old:
    new.update({k: old.get(k, new[k]) for k in new})
events = []


def run(cmd, timeout):
    return subprocess.run(cmd, capture_output=True, text=True, timeout=timeout).stdout


def pr_state(p):
    merged = p["state"] == "MERGED" or p["title"].startswith("[Merged by Bors]")
    return "MERGED" if merged else p["state"]


def is_idle(reason):
    # A worker that finds nothing to do reports "no eligible work" (no pull request needs a
    # repair), "not due" (its periodic report is recent), "the target list offers nothing" (no
    # target of its area can start) or "eligible target(s) ... can be taken" (another worker has
    # each one), "waiting out the attempt gap" (a phase waits its fixed gap between two
    # attempts), "backpressure, not authoring" (Tau Ceti's Worker opens no new pull request while
    # 32 of ours are open in its scope) or "nothing actionable on the requested PR" (the repair
    # worker found nothing to fix): its expected state, and no event.
    return any(text in reason for text in (
        "no eligible work", "not due", "the target list offers nothing", "can be taken",
        "waiting out the attempt gap", "backpressure, not authoring", "nothing actionable on the requested PR"))


def worker_at_once(w, prev, restarts):
    """The new state and the events of an enabled worker, when each fault is an event at once."""
    reason = w.get("failure_reason") or ""
    bad = (not w.get("alive")) or bool(reason and not is_idle(reason)) or w.get(
        "actual") in ("failed", "stopped", "exited", "crashed")
    found = []
    if bad and not prev.get("bad"):
        found.append(f"WORKER {w['id']} {w.get('actual')}: {w.get('failure_reason')}")
    if old and restarts > prev.get("restarts", 0):
        found.append(f"WORKER {w['id']} restarted ({restarts} restarts)")
    return {"bad": bad, "restarts": restarts}, found


def worker_persistent(w, prev, restarts, now, fault_seconds):
    """The new state and the events of an enabled worker, when a fault is an event only if it
    persists. The state holds: `bad`, the present fault has had its event; `since`, the time of
    the first poll of the present row of polls with a fault; `key`, the last failure reason
    without its numbers; `times`, the times of the polls at which `key` began to show."""
    actual = w.get("actual")
    restarted = bool(old) and restarts > prev.get("restarts", 0)
    reason = w.get("failure_reason") or (str(w.get("detail") or "") if actual == "backoff" else "")
    idle = is_idle(reason)
    fault = (not w.get("alive")) or bool(reason and not idle) or (
        actual == "backoff" and not idle) or actual in (
        "failed", "stopped", "exited", "crashed") or restarted
    times = [t for t in prev.get("times", []) if now - t < 86400]
    if not fault:
        return {"bad": False, "restarts": restarts, "since": None, "key": prev.get("key", ""),
                "times": times}, []
    if restarted:
        reason = (reason + " " if reason else "") + f"(started again, {restarts} restarts)"
    key = re.sub(r"\d+", "N", reason or str(actual))
    since = prev.get("since") or now
    if key != prev.get("key"):
        times = [now]
    elif prev.get("since") is None:
        times.append(now)
    text = None
    if not prev.get("bad"):
        if not w.get("alive") and actual not in ("failed", "stopped"):
            text = f"has no process: {reason or 'no reason given'}"
        elif now - since >= fault_seconds:
            text = f"for {(now - since) / 60:.0f} minutes: {reason or 'no reason given'}"
        elif len(times) >= 3:
            text = f"for the third time in one day: {reason or 'no reason given'}"
    state = {"bad": bool(prev.get("bad") or text), "restarts": restarts, "since": since,
             "key": key, "times": [] if text else times}
    return state, ([f"WORKER {w['id']} {actual} {text}"] if text else [])


# A failure of a command (network, GitHub) is not an event: the old state is kept.
try:
    # The Worker runs on the workers' host and only there: without HOST_SSH, nothing is polled.
    host_ssh = shlex.split(os.environ.get("HOST_SSH", ""))
    if not host_ssh:
        raise RuntimeError("HOST_SSH is not set")
    d = json.loads(run(host_ssh + ["$HOME/.local/bin/tauceti workers status --json"], 120))
    fault_seconds = float(os.environ.get("WORKER_FAULT_MINUTES", "30")) * 60
    workers = {}
    for w in d.get("workers", []):
        restarts = w.get("restart_count", 0)
        if w.get("desired") == "stopped":  # disabled in workers.toml: stopped on purpose
            workers[w["id"]] = {"bad": False, "restarts": restarts}
            continue
        prev = (old or {}).get("workers", {}).get(w["id"], {})
        if fault_seconds <= 0:
            workers[w["id"]], found = worker_at_once(w, prev, restarts)
        else:
            workers[w["id"]], found = worker_persistent(w, prev, restarts, time.time(),
                                                        fault_seconds)
        events.extend(found)
    new["workers"] = workers
    authors = [w for w in d.get("workers", []) if w.get("desired") != "stopped"
               and "-author-" in w["id"]]
    idle = [w for w in authors
            if "the target list offers nothing" in str(w.get("failure_reason") or w.get("detail") or "")]
    if authors and 3 * len(idle) >= len(authors):
        new["idle_since"] = new["idle_since"] or time.time()
        if (not new["idle_reported"] and time.time() - new["idle_since"]
                >= float(os.environ.get("IDLE_SECONDS", "10800"))):
            new["idle_reported"] = True
            events.append(f"IDLE {len(idle)} of {len(authors)} author workers have had nothing to "
                          "author for 3 hours: the planner's target pass (prompts/task-start.md)")
    else:
        new["idle_since"], new["idle_reported"] = None, False
    new["week_waits"] = sorted({w["agent"] for w in d.get("workers", [])
                                if w.get("agent") in ("claude", "codex")
                                and w.get("actual") == "waiting-quota"
                                and "weekly exhausted" in str(w.get("detail") or "")})
    for agent in new["week_waits"]:
        if agent not in (old or {}).get("week_waits", []):
            events.append(f"QUOTA workers on {agent} wait for the week: "
                          "see docs/worker-targets/README.md")
    new["manager"] = bool(d.get("manager"))
    if not new["manager"] and (old is None or old.get("manager", True)):
        events.append("MANAGER of the workers is offline")
except Exception:
    pass

try:
    prs = {}
    for p in json.loads(run(["gh", "pr", "list", "-R", "TauCetiProject/TauCeti", "--author", "@me",
                             "--state", "all", "--limit", "300",
                             "--json", "number,title,state,headRefOid"], 120)):
        key, st = str(p["number"]), pr_state(p)
        prs[key] = {"state": st, "head": (p.get("headRefOid") or "")[:12]}
        known = (old or {}).get("prs", {})
        if known and st == "CLOSED" and known.get(key, {}).get("state") != st:
            events.append(f"PR #{key} {st}: {p['title']}")
    new["prs"] = prs
except Exception:
    pass

# Landings of our pull requests, from the evidence that Tau Ceti's merge queue writes into each
# commit it lands on main: the trailer `Source-PR: TauCetiProject/TauCeti#N`, and the target marker,
# whose `"partial":true` marks a landing that does not complete its item. Each poll reads main from its head back to the
# newest commit that the last poll read: the dates of the commits are no bound, because main holds
# commits that are up to a day and a half older than those below them. A poll that knows no commit
# reads the last 800. Landings that targets.md shows already (`done: #N` or `partial: #N`) are passed
# over.
def item_lines(text):
    """The items and notes of the target list: id, state, the ids it needs, and what it waits for."""
    for line in text.splitlines():
        m = re.match(r"- \[(.)\] \x60([^\x60]+)\x60(.*)$", line)
        if m:
            need = re.search(r"needs: ([^;)]*)", m.group(3))
            yield (m.group(2), m.group(1), re.findall(r"\x60([^\x60]+)\x60", need.group(1)) if need else [],
                   " ".join(re.findall(r"waits for:? ([^;]*)", m.group(3))), m.group(3))


def awaited(items):
    """The pull requests of others that open items and notes wait for, with the item: `GitHub #N` or
    `Forgejo #N`. A number without a forge belongs to the forge named last before it."""
    found = {}
    for slug, st, _, waits, _ in items:
        forge = "GitHub"
        for m in re.finditer(r"(GitHub|Forgejo)|#(\d+)", waits if st == " " else ""):
            forge = m.group(1) or forge
            if m.group(2):
                found[f"{forge} #{m.group(2)}"] = slug
    return found


def releases(fresh, landed, items):
    """Whether the landed items `landed` complete what an open item or a note needs or waits for, and
    one of the items `fresh` among them has a part in it."""
    state = {slug: "x" if slug in landed else st for slug, st, _, _, _ in items}
    for slug, st, needs, waits, _ in items:
        names = needs + [n for n in re.findall(r"\x60([^\x60]+)\x60", waits) if n in state]
        if st == " " and slug not in landed and fresh & set(names) and all(state.get(n, "x") == "x" for n in names):
            return True
    return False


items = []
try:
    items = list(item_lines(open("docs/worker-targets/targets.md", encoding="utf-8").read()))
    ours = set(new["prs"])
    marked = set()
    for refs in re.findall(r"(?:done|partial): ((?:#\d+(?:, )?)+)",
                           open("docs/worker-targets/targets.md", encoding="utf-8").read()):
        marked.update(re.findall(r"\d+", refs))
    commits, known, page = [], new["main_head"], 1
    while True:
        got = json.loads(run(["gh", "api", "repos/TauCetiProject/TauCeti/commits?sha=main&per_page=100"
                              f"&page={page}"], 120))
        shas = [c["sha"] for c in got]
        if known in shas:
            commits += got[:shas.index(known)]
            break
        commits += got
        if len(got) < 100 or page == (40 if known else 8):
            break
        page += 1
    # The state of a pull request on GitHub is read below, with the watched ones.
    waited = {**awaited(items),
              **{"Forgejo #" + w.split("#")[1]: "the watched list" for w in watched if w.startswith("forgejo#")}}
    for c in commits if known else []:
        m = re.search(r"(?m)^Source-PR: forgejo:\S*#(\d+)\s*$", c["commit"]["message"])
        name = m and f"Forgejo #{m.group(1)}"
        if name in waited:
            events.append(f"WAITED {name} has landed on Tau Ceti main; {waited[name]} waits for it")
    for c in commits:
        message = c["commit"]["message"]
        m = re.search(r"(?m)^Source-PR: TauCetiProject/TauCeti#(\d+)\s*$", message)
        if not m or m.group(1) not in ours or m.group(1) in marked or any(x["pr"] == m.group(1) for x in new["landed"]):
            continue
        marker = re.search(r"tauceti-target:v1 (\{.*?\})-->", message)
        try:
            target = json.loads(marker.group(1)) if marker else {}
        except ValueError:
            target = {}
        new["landed"].append({"pr": m.group(1), "commit": c["sha"][:10], "id": target.get("id", "?"),
                              "partial": bool(target.get("partial"))})
    if commits:
        new["main_head"] = commits[0]["sha"]
    for slug, st, _, _, rest in items:
        m = re.search(r"in flight: #(\d+)", rest)
        if (st == "~" and m and new["prs"].get(m.group(1), {}).get("state") == "MERGED" and m.group(1) not in marked
                and not any(x["pr"] == m.group(1) for x in new["landed"])):
            new["landed"].append({"pr": m.group(1), "commit": "", "id": slug, "partial": False, "closed": True})
except Exception:
    pass

# Open pull requests of ours whose item the lists do not show in flight: a worker opened them, and
# the lists must mark them (`in flight: #N`), or a deploy offers the item again.
try:
    lists = open("docs/worker-targets/targets.md", encoding="utf-8").read()
    states = {m.group(2): m.group(1) for m in re.finditer(r"(?m)^- \[(.)\] \x60([^\x60]+)\x60", lists)}
    pages = json.loads(run(["gh", "api", "--paginate", "--slurp",
                            "search/issues?q=repo:TauCetiProject/TauCeti+is:pr+is:open+author:@me&per_page=100"], 120))
    opened = []
    for item in (i for page in pages for i in page["items"]):
        marker = re.search(r"tauceti-target:v1 (\{.*?\})-->", item.get("body") or "")
        target = json.loads(marker.group(1)).get("id") if marker else None
        named = re.search(rf"#{item['number']}(?!\d)", lists)  # a list that names the pull request knows it
        if target in states and states[target] != "~" and not named:
            opened.append(f"#{item['number']} {target}")
    new["opened"] = opened
except Exception:
    pass

# A landing can free other items, so it is reported sooner than an opening alone, and at once when it
# does. A reported landing stays in the state (`told`) until targets.md shows it.
try:
    new["landed"] = [x for x in new["landed"] if x["pr"] not in marked]
except NameError:
    pass
landed_seconds = float(os.environ.get("LANDED_SECONDS", "3600"))
due = [x for x in new["landed"] if time.time() - x.get("told", 0) >= landed_seconds]
fresh = {x["id"] for x in due if not x.get("told")}
complete = {x["id"] for x in new["landed"] if not x["partial"]}
if any(x["partial"] and not x.get("told") for x in due) or releases(fresh & complete, complete, items):
    wait = 0
else:
    wait = landed_seconds if due else float(os.environ.get("OPENED_SECONDS", "14400"))
if (due or new["opened"]) and time.time() - new["landed_reported"] >= wait:
    parts = []
    if due:
        parts.append("LANDED " + ", ".join(
            f"#{x['pr']} {x['id']}{' (partial)' if x['partial'] else ''}"
            f"{' (closed as merged: read its marker)' if x.get('closed') else ''}"
            f"{' (reported before, and still not marked)' if x.get('told') else ''}" for x in due))
    if new["opened"]:
        parts.append("OPENED " + ", ".join(new["opened"]))
    events.append("; ".join(parts) + ": mark the items of docs/worker-targets/targets.md, and deploy "
                  "(prompts/task-start.md)")
    for x in due:
        x["told"] = time.time()
    # A landing whose item is not in the list cannot be marked, so it is reported once.
    slugs = {slug for slug, _, _, _, _ in items}
    new["landed"] = [x for x in new["landed"] if x["id"] in slugs or not slugs]
    new["opened"], new["landed_reported"] = [], time.time()

# New tags of Tau Ceti (nightly `main-YYYY-MM-DD` and toolchain `v…`). A new tag waits until its
# trusted cache is ready, for at most three days; then it is an event when it is ahead of our pin.
try:
    out = run(["git", "ls-remote", "--tags", "https://github.com/TauCetiProject/TauCeti",
               "refs/tags/main-*", "refs/tags/v*"], 120)
    tags = {}
    for line in out.splitlines():
        sha, ref = line.split("\t")
        name = ref.removeprefix("refs/tags/").removesuffix("^{}")
        if ref.endswith("^{}") or name not in tags:
            tags[name] = sha
    if tags:
        if new["tags_seen"] is None:
            new["tags_seen"] = sorted(tags)
        for name in sorted(set(tags) - set(new["tags_seen"]) - set(new["tags_waiting"])):
            new["tags_waiting"][name] = [tags[name], time.time()]
        manifest = json.load(open("lake-manifest.json"))
        pin = next(p["rev"] for p in manifest["packages"] if p["name"] == "TauCeti")
        for name, (sha, first) in list(new["tags_waiting"].items()):
            toolchain = run(["gh", "api", f"repos/TauCetiProject/TauCeti/contents/lean-toolchain?ref={sha}",
                             "-H", "Accept: application/vnd.github.raw"], 60).strip()
            tc = toolchain.replace("/", "--").replace(":", "---")
            url = (f"https://trusted-cache.taucetiproject.org/revisions/TauCetiProject/TauCeti/tc/"
                   f"{tc}/{sha}.jsonl")
            code = run(["curl", "-s", "-o", "/dev/null", "-w", "%{http_code}", url], 60).strip()
            if code == "200" or time.time() - first > 3 * 86400:
                status = json.loads(run(["gh", "api", f"repos/TauCetiProject/TauCeti/compare/{pin}...{sha}",
                                         "--jq", "{status: .status}"], 60))["status"]
                del new["tags_waiting"][name]
                new["tags_seen"] = sorted(set(new["tags_seen"]) | {name})
                if code == "200" and status == "ahead":
                    events.append(f"TAG {name} ({sha[:10]}, {toolchain}) has its trusted cache and is "
                                  "ahead of our pin: move the pin (prompts/task-start.md)")
except Exception:
    pass

for name, slug in awaited(items).items():
    number = name.split("#")[1]
    if name.startswith("Forgejo") or number in new["prs"]:
        continue
    try:
        p = json.loads(run(["gh", "pr", "view", number, "-R", "TauCetiProject/TauCeti", "--json", "state,title"], 60))
        if pr_state(p) != "OPEN" and (old or {}).get("watched", {}).get(name) != pr_state(p):
            events.append(f"WAITED {name} {pr_state(p)}: {p['title']}; {slug} waits for it")
        new["watched"][name] = pr_state(p)
    except Exception:
        pass

for item in watched:
    if item.startswith("forgejo#"):  # read with the commits of main, above
        continue
    try:
        repo, number = item.split("#")
        p = json.loads(run(["gh", "pr", "view", number, "-R", repo, "--json", "state,title"], 60))
        st = pr_state(p)
        prev = (old or {}).get("watched", {}).get(item)
        if prev is not None and prev != st:
            events.append(f"WATCHED {item} {st}: {p['title']}")
        new["watched"][item] = st
    except Exception:
        pass

# The free space is checked every DISK_SECONDS. The event is reported once, when the free space
# falls below the limit.
try:
    if time.time() - new["disk_checked"] >= float(os.environ.get("DISK_SECONDS", "10800")):
        min_gb = float(os.environ.get("MIN_FREE_GB", "20"))
        free_gb = shutil.disk_usage(".").free / 2**30
        was_low = new["disk_low"]
        new["disk_low"], new["disk_checked"] = free_gb < min_gb, time.time()
        if new["disk_low"] and not was_low:
            events.append(f"DISK free space is {free_gb:.0f} GB, below {min_gb:.0f} GB: "
                          "run prompts/task-clean.md")
except Exception:
    pass

# The used part of the Claude week, from the newest usage reading that the Worker stores on the
# host. The event is reported once, when the value reaches 90%.
try:
    host_ssh = shlex.split(os.environ.get("HOST_SSH", ""))
    if host_ssh:
        out = run(host_ssh + ["cat \"$(ls -t ~/.claude/.tauceti-quota/usage/quota-claude-*.json | "
                              "head -1)\" | tr -d ' \\n' | "
                              "grep -oE '\"seven_day\":[{]\"utilization\":[0-9.]+'"], 60)
        used = float(out.strip().split(":")[-1])
        was_high, new["claude_week_high"] = new["claude_week_high"], used >= 90
        if new["claude_week_high"] and not was_high:
            events.append(f"QUOTA {used:.0f}% of the Claude week is used: "
                          "see docs/worker-targets/README.md")
except Exception:
    pass

# Reviews by our account: the comments of the account, newest edit first, back to the newest review
# that is known; and the review rounds in the Worker's record on the host.
try:
    query = """query($c: String) { viewer { issueComments(first: 100, after: $c, orderBy: {field:
        UPDATED_AT, direction: DESC}) { pageInfo { endCursor hasNextPage } nodes { updatedAt url body }}}}"""
    seen, cursor, more, posted = new["review_posted"], None, True, []
    while more:
        out = run(["gh", "api", "graphql", "-f", "query=" + query] + (["-f", "c=" + cursor] if cursor else []),180)
        page = json.loads(out)["data"]["viewer"]["issueComments"]
        recent = [c for c in page["nodes"] if c["updatedAt"] > seen]
        posted += [c for c in recent if "<!--tauceti-scoreboard-->" in c["body"]]
        cursor = page["pageInfo"]["endCursor"]
        more = page["pageInfo"]["hasNextPage"] and len(recent) == len(page["nodes"])
    for c in posted:
        events.append(f"REVIEW by our account at {c['updatedAt']}: {c['url']}")
    new["review_posted"] = max([seen] + [c["updatedAt"] for c in posted])
    host_ssh = shlex.split(os.environ.get("HOST_SSH", ""))
    if host_ssh:
        code = ("import json, os, sqlite3; d = os.path.expanduser('~/.local/state/tauceti/activity/activity.sqlite'); "
                "print(json.dumps(sqlite3.connect('file:' + d + '?mode=ro', uri=True).execute("
                "'select worker, max(started), count(*) from rounds where kind = ? and started > ? group by worker', "
                f"('review', {float(new['review_round'])!r})).fetchall()))")
        rounds = json.loads(run(host_ssh + ["python3 -c " + shlex.quote(code)], 60))
        for worker, started, count in rounds:
            events.append(f"REVIEW {count} review rounds of the worker {worker} on the host")
        new["review_round"] = max([new["review_round"]] + [started for _, started, _ in rounds])
    new["review_checked"] = time.time()
except Exception:
    pass

# The repair rounds that each worker has started at the present head of an open pull request of ours:
# the Worker keeps the number in a file, and closes the pull request when it has started three.
try:
    host_ssh = shlex.split(os.environ.get("HOST_SSH", ""))
    if host_ssh:
        out = run(host_ssh + ["cd ~/.local/share/tauceti/state && find . -maxdepth 2 -name 'fix-*-*' -mtime -14 "
                              "-exec grep -H . {} +"], 60)
        told, new["attempts"] = new["attempts"], []
        for worker, number, head, count in re.findall(r"(?m)^\./([^/]+)/fix-(\d+)-(\w{12}):(\d+)$", out):
            p = new["prs"].get(number, {})
            if p.get("state") == "OPEN" and p.get("head") == head and int(count) >= 2:
                new["attempts"].append([worker, number, head, count])
                if [worker, number, head, count] not in told:
                    events.append(f"ATTEMPTS #{number}: {worker} has started {count} of 3 repair rounds at {head}: "
                                  "find the cause and save the work (fault 11 in docs/worker-targets/README.md)")
        if not out:
            new["attempts"] = told
except Exception:
    pass

# The memory and the /tmp of the workers' host, and the builds in the workers' slice, when HOST_SSH
# is set. Each event is reported once, when its value passes its limit; STALL again only after a poll
# that shows no standstill. A poll that cannot read the slice changes nothing.
SLICE = ("s=$(find /sys/fs/cgroup/user.slice -maxdepth 5 -name tauceti-workers.slice | head -1); "
         "[ -n \"$s\" ] && a=$(awk '$1 == \"anon\" {print $2}' \"$s/memory.stat\") && "
         "p=$(find \"$s\" -name cgroup.procs -exec cat {} + | paste -sd, -) && [ -n \"$p\" ] && "
         "ps -ww -o comm=,args= -p \"$p\" | awk -v a=\"$a\" '$1 == \"lean\" {n++} "
         "$1 == \"lake\" && $3 == \"build\" {b++} END {print \"slice\", a, b + 0, n + 0}'; "
         "[ -n \"$s\" ] && awk '$1 == \"oom_kill\" {print \"kills\", $2}' \"$s/memory.events\"")
try:
    host_ssh = shlex.split(os.environ.get("HOST_SSH", ""))
    if host_ssh:
        out = run(host_ssh + ["cat /proc/meminfo; df -P /tmp; " + SLICE], 60)
        kb = {m.group(1): int(m.group(2)) for m in re.finditer(r"^(\w+):\s+(\d+) kB", out, re.M)}
        mem_gb = (kb["MemAvailable"] - kb.get("Shmem", 0)) / 2**20
        tmp_percent = int(re.findall(r"\s(\d+)%\s+/", out)[-1])
        min_mem = float(os.environ.get("MIN_HOST_MEM_GB", "8"))
        max_tmp = float(os.environ.get("MAX_HOST_TMP_PERCENT", "90"))
        was_mem, was_tmp = new["host_mem_low"], new["host_tmp_low"]
        new["host_mem_low"], new["host_tmp_low"] = mem_gb < min_mem, tmp_percent > max_tmp
        if new["host_mem_low"] and not was_mem:
            events.append(f"HOST memory that can be freed is {mem_gb:.1f} GB, below "
                          f"{min_mem:.0f} GB, on the workers' host")
        if new["host_tmp_low"] and not was_tmp:
            events.append(f"HOST /tmp is {tmp_percent} % full, above {max_tmp:.0f} %, on the "
                          "workers' host")
        m = re.search(r"(?m)^kills (\d+)$", out)
        if m:
            count, before = int(m.group(1)), new["kills"]
            if before is not None and count < before:
                before = 0  # a new slice counts from zero
            if before is not None and count > before:
                events.append(f"KILL {count - before} processes of the workers were killed for lack "
                              "of memory: fault 7 in docs/worker-targets/README.md")
            new["kills"] = count
        m = re.search(r"(?m)^slice (\d+) (\d+) (\d+)$", out)
        if m:
            used, builds, leans = int(m.group(1)) / 2**30, int(m.group(2)), int(m.group(3))
            if builds >= 2 and leans == 0 and used > 29:
                new["stall_since"] = new["stall_since"] or time.time()
                minutes = (time.time() - new["stall_since"]) / 60
                if not new["stall_reported"] and 60 * minutes >= float(
                        os.environ.get("STALL_SECONDS", "900")):
                    new["stall_reported"] = True
                    events.append(f"STALL {builds} builds and no Lean process at polls {minutes:.0f} minutes "
                                  f"apart, with {used:.0f} GiB in use by the workers: fault 14 in "
                                  "docs/worker-targets/README.md")
            else:
                new["stall_since"], new["stall_reported"] = None, False
except Exception:
    pass

reset = os.environ.get("RESET_AT")
if reset and reset.isdecimal() and time.time() >= int(reset) and new["reset_reported"] != reset:
    new["reset_reported"] = reset
    events.append("RESET check provider usage and the handoff in STATUS.md")

if time.time() - new["daily"] >= float(os.environ["DAY_SECONDS"]):
    events.append("DAILY do the daily work of prompts/task-session.md")
    if time.time() - new["review_checked"] > 86400:
        events.append("REVIEW the check for reviews by our account has not worked for a day: repair it")
    new["daily"] = time.time()

json.dump(new, open(state_path, "w"))
print("\n".join(events))
EOF
) || exit 1
  if [ -n "$events" ]; then
    echo "$events"
    if [ -n "$CODEX_THREAD_ID" ]; then
      echo "Do the work that these events name and any other ready work, and record it. Then run the monitor again and wait (\"When to wait\" in prompts/task-session.md)."
    fi
    exit 0
  fi
  sleep "$POLL_SECONDS"
done
