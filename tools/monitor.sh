#!/bin/bash
# The monitor of the workflow (prompts/task-session.md): it watches the Tau Ceti workers, our pull
# requests in Tau Ceti and the watched pull requests of others. It prints the events and exits
# when one of these happens, and its exit wakes the session:
#   - an enabled worker has a fault that persists, or has no process, or the Worker's manager is
#     offline (a worker that workers.toml disables is not watched, and a worker that only
#     repairs and finds nothing to repair is no event);
#   - a pull request of ours is closed without a merge;
#   - a watched pull request is merged or closed;
#   - the free disk space of the volume that holds the repository falls below MIN_FREE_GB (checked
#     every DISK_SECONDS): the session then runs prompts/task-clean.md;
#   - the workers' host has less than MIN_HOST_MEM_GB of memory that can be freed, or its /tmp is
#     more than MAX_HOST_TMP_PERCENT full (checked at each poll, only when HOST_SSH is set);
#   - 90% of the Claude week is used, by the Worker's last reading on the workers' host (only when
#     HOST_SSH is set), or workers of Claude or of Codex begin to wait for the provider's week
#     (QUOTA; "Quota" in docs/worker-targets/README.md says what the session then does);
#   - our GitHub account posted or edited a review (a scoreboard) in Tau Ceti, or a worker on the
#     host ran a review round (the second only when HOST_SSH is set). None of our workers may review
#     ("No reviews" in docs/worker-targets/README.md), so each such review is an event (REVIEW). When
#     this check did not work for a day, the daily event says so;
#   - DAY_SECONDS (one day) have passed since the last daily event, whatever other events came between.
# It runs no model. The state is kept in a file, so a new run reports only what changed.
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
#   tools/monitor.sh [OWNER/REPO#NUMBER ...]
# The arguments are the watched pull requests that STATUS.md lists under "Monitor".
# Environment: MONITOR_STATE (default .lake/monitor-state.json), POLL_SECONDS (default 900),
# DAY_SECONDS (default 86400), TAUCETI (default tauceti): the command of the Worker; when the
# workers run on another host, a local command that runs the Worker there. MIN_FREE_GB (default
# 20): a move of the pins can need about 10 GB for a new Mathlib cache and a new Lean toolchain.
# DISK_SECONDS (default 10800): the time between two checks of the free disk space.
# WORKER_FAULT_MINUTES (default 30): the time that a fault of a worker must last. With 0, each
# fault and each new start of a worker is an event at the first poll that shows it.
# HOST_SSH (default empty): a command that runs its last argument as a shell command on the
# workers' host, for example `ssh -o BatchMode=yes USER@HOST`. When it is empty, the memory and
# the /tmp of the host are not checked. MIN_HOST_MEM_GB (default 8): the limit for MemAvailable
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
       "claude_week_high": False, "daily": time.time(),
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
    # each one) or "waiting out the attempt gap" (a phase waits its fixed gap between two
    # attempts): its expected state, and no event.
    return any(text in reason for text in (
        "no eligible work", "not due", "the target list offers nothing", "can be taken",
        "waiting out the attempt gap"))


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
    tauceti = shlex.split(os.environ.get("TAUCETI", "tauceti"))
    d = json.loads(run(tauceti + ["workers", "status", "--json"], 120))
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
    new["week_waits"] = sorted({w["agent"] for w in d.get("workers", [])
                                if w.get("agent") in ("claude", "codex")
                                and w.get("actual") == "waiting-quota"
                                and "weekly" in str(w.get("detail") or "")})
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
                             "--json", "number,title,state"], 120)):
        key, st = str(p["number"]), pr_state(p)
        prs[key] = {"state": st}
        known = (old or {}).get("prs", {})
        if known and st == "CLOSED" and known.get(key, {}).get("state") != st:
            events.append(f"PR #{key} {st}: {p['title']}")
    new["prs"] = prs
except Exception:
    pass

for item in watched:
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
        out = run(["gh", "api", "graphql", "-f", "query=" + query] + (["-f", "c=" + cursor] if cursor else []), 60)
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

# The memory and the /tmp of the workers' host, when HOST_SSH is set. Each of the two events is
# reported once, when its value passes its limit.
try:
    host_ssh = shlex.split(os.environ.get("HOST_SSH", ""))
    if host_ssh:
        out = run(host_ssh + ["cat /proc/meminfo; df -P /tmp"], 60)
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
except Exception:
    pass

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
    exit 0
  fi
  sleep "$POLL_SECONDS"
done
