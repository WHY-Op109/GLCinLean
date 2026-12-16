#!/bin/sh
# Refuses a shell command that would post a review from the owner's GitHub account ("No worker
# reviews" in STATUS.md, "Decisions taken"). Claude Code (.claude/settings.json) and Codex
# (.codex/hooks.json) run it before each shell command: it reads the call as JSON on stdin and
# exits with 2, the reason on stderr, to refuse the command. Reading reviews stays allowed.
# Refused: `gh pr review`; `gh api` with a `/reviews` path and a method or field that writes;
# the GraphQL mutations that add or submit a review; `tauceti-review` or `tauceti review` with
# `--post`.
cmd=$(python3 -c 'import json,sys
try: print(json.load(sys.stdin).get("tool_input",{}).get("command",""))
except Exception: print("")')
reason=""
# A command starts at the beginning, after a separator, a quote or `$(`; the program may carry a
# path. Text that only mentions a command, for example in a file being written, does not match.
P='(^|[;&|(]|\$\(|"|'"'"')[[:space:]]*([^[:space:];&|()]*/)?'
if printf '%s' "$cmd" | grep -Eq "${P}gh[[:space:]]+pr[[:space:]]+review([[:space:]]|$)"; then
  reason="gh pr review"
elif printf '%s' "$cmd" | grep -Eq "${P}gh[[:space:]]+api[^|;&]*/reviews" &&
     printf '%s' "$cmd" | grep -Eq '(-X|--method)[[:space:]=]*(POST|PUT|PATCH)|[[:space:]](-f|-F|--field|--raw-field|--input)[[:space:]=]'; then
  reason="gh api writing to /reviews"
elif printf '%s' "$cmd" | grep -Eq "${P}gh[[:space:]]+api[[:space:]]+graphql" &&
     printf '%s' "$cmd" | grep -Eq 'addPullRequestReview|submitPullRequestReview'; then
  reason="a GraphQL mutation that adds or submits a review"
elif printf '%s' "$cmd" | grep -Eq "${P}tauceti(-review|[[:space:]]+review)[^|;&]*--post"; then
  reason="tauceti review with --post"
fi
if [ -n "$reason" ]; then
  echo "Refused: this command would post a review from the owner's GitHub account ($reason). No agent of this project posts reviews (\"No worker reviews\" in STATUS.md, \"Decisions taken\")." >&2
  exit 2
fi
exit 0
