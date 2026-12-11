#!/usr/bin/env bash
# The scope check of a branch before the session merges it (prompts/task-session.md). Run it from
# the session's main checkout, so that main's copy of this script runs, not the branch's:
#   tools/check-scope.sh [--session] BASE BRANCH ALLOWED...
# It lists the files that the commits from BASE to BRANCH change (`git diff BASE...BRANCH`, with a
# rename counted as a deletion and an addition), and fails on each file outside ALLOWED. An entry of
# ALLOWED that ends with `/` allows a folder. The protected files below fail even when ALLOWED names
# them: the checks themselves, the build files and the statement change only through the session's
# own procedures (a big change, a move of the pin, a change of the checks), which pass --session.
set -uo pipefail
PROTECTED=(
  tools/check.sh tools/check-declarations.lean tools/check-repo.py tools/check-scope.sh
  tools/check-module-cycles.py tools/pre-push.sh tools/test-checks.sh tools/formalization-v0.4.schema.json
  tools/statement-lock.lean tools/statement-lock.txt tools/tracker .gitmodules
  lakefile.toml lakefile.lean lake-manifest.json lean-toolchain .lake-config/
  GLCinLean/Statement/ GLCinLean/Placeholder.lean
)
session=0
if [ "${1:-}" = "--session" ]; then session=1; shift; fi
if [ $# -lt 2 ]; then
  echo "usage: tools/check-scope.sh [--session] BASE BRANCH ALLOWED..." >&2
  exit 2
fi
base=$1 branch=$2; shift 2
allowed=("$@")
if [ "$(git rev-parse --verify -q "$base^{commit}")" = "$(git rev-parse --verify -q "$branch^{commit}")" ]; then
  echo "check-scope: $base and $branch are the same commit: name the writer's branch as BRANCH" >&2
  exit 2
fi

matches() {  # matches FILE ENTRY...
  local f=$1 e; shift
  for e in "$@"; do
    case "$e" in
      */) [[ "$f" == "$e"* ]] && return 0 ;;
      *) [ "$f" = "$e" ] && return 0 ;;
    esac
  done
  return 1
}

files=()
while IFS= read -r -d '' f; do files+=("$f"); done < <(git -c core.quotePath=false diff --no-renames --name-only -z "$base...$branch") ||
  { echo "check-scope: cannot compare $base with $branch" >&2; exit 2; }
if [ ${#files[@]} -eq 0 ]; then
  echo "check-scope: the branch $branch changes no file since $base"
  exit 0
fi
bad=0
for f in "${files[@]}"; do
  if [ $session -eq 0 ] && matches "$f" "${PROTECTED[@]}"; then
    echo "check-scope: $f is protected: only the session's own procedures change it; return the change to the session"
    bad=1
  elif [ ${#allowed[@]} -eq 0 ] || ! matches "$f" "${allowed[@]}"; then
    echo "check-scope: $f is outside the files of the brief: the session checks it before the merge, or the writer removes the change"
    bad=1
  fi
done
if [ $bad -eq 0 ]; then
  echo "check-scope: ${#files[@]} changed files, all within the brief"
fi
exit $bad
