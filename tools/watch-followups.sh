#!/bin/zsh
# The watcher of the follow-up pull requests (STATUS.md, "Repair of the reviewer's lenient reviews"). Run it
# as a background task of the session while the follow-up workers run.
# Every 10 minutes: when the set of follow-up pull requests outside the merge queue changes, deploy,
# so the repair worker never names a queued pull request for long. Exit with a report when a
# follow-up pull request is closed without landing, a deploy fails, or 55 of the 56 items have landed.
cd "$(git -C "$(dirname "$0")" rev-parse --show-toplevel)" || exit 2
set -a; . ./.env; set +a   # HOST_SSH: the command that reaches the workers' host (not pushed)
[ -n "${HOST_SSH:-}" ] || { echo "watch-followups: HOST_SSH is not set in .env"; exit 2; }
seen="${SEEN_CLOSED:-55231}"; last=""; tick=0
while true; do
  state=$(gh pr list -R TauCetiProject/TauCeti --author WHY-Op109 --state all --limit 200 \
    --search 'Follow-up to in:body created:>=2026-12-07' --json number,state,title,labels \
    --jq '[.[] | {n:.number, s:.state, landed:(.title|startswith("[Merged by Bors]")), q:([.labels[].name]|index("bors-staging")!=null)}]') || { sleep 300; continue; }
  want=$(echo $state | python3 -c 'import json,sys; print(" ".join(str(p["n"]) for p in sorted(json.load(sys.stdin),key=lambda p:p["n"]) if p["s"]=="OPEN" and not p["q"]))')
  if [[ "$want" != "$last" ]]; then
    out=$(python3 tools/deploy-worker-targets.py 2>&1) || { echo "DEPLOY FAILED: ${out[-600,-1]}"; exit 1; }
    echo "$(date -u +%FT%TZ) deployed; ${${(f)out}[-1]}"; last="$want"
  fi
  closed=$(echo $state | python3 -c 'import json,sys; print(" ".join(str(p["n"]) for p in json.load(sys.stdin) if p["s"]=="CLOSED" and not p["landed"]))')
  new=""; for n in ${=closed}; do [[ " $seen " == *" $n "* ]] || new="$new $n"; done
  if [[ -n "$new" ]]; then echo "CLOSED WITHOUT LANDING:$new"; exit 0; fi
  summary=$(echo $state | python3 -c 'import json,sys,collections; d=json.load(sys.stdin); c=collections.Counter("landed" if p["landed"] else ("queued" if p["q"] and p["s"]=="OPEN" else p["s"].lower()) for p in d); print(dict(c), "of 56")')
  (( tick++ % 6 == 0 )) && echo "$(date -u +%FT%TZ) $summary"
  if echo $summary | grep -q "'landed': 5[56]"; then echo "NEARLY ALL LANDED: $summary"; exit 0; fi
  sleep 600
done
