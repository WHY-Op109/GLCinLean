#!/usr/bin/env bash
# The done check (prompts/guide-builds.md). Run from the root of a checkout or a worktree:
#   tools/check.sh
# It runs every step, lists the failed steps at the end, and exits non-zero when one fails. The steps:
#   1. build          `lake build` passes
#   2. warnings       the build prints no warning for a file of this repository, apart from the
#                     `sorry` of the main theorem
#   3. lint           `lake lint` passes
#   4. declarations   tools/check-declarations.lean: the axioms of every declaration, no `sorry` in
#                     the statement of the main theorem, the placeholder requirements, the form of the
#                     counterexamples, the examples that the statement requires, and no trivial
#                     property in the statement
#   5. plan           `lake exe tracker lint` has no error
#   6. cycles         tools/check-module-cycles.py finds no cycle between the modules of the plan
#   7. source         tools/check-repo.py source, hidden, imports, paths and roles: the Lean source,
#                     hidden characters, the imports of GLCinLean.lean, the paths in the Markdown
#                     files, the models and efforts of the roles
#   8. formalization  tools/check-repo.py formalization: formalization.yaml against its schema, the
#                     output of step 4 and the plan of the statement
# It then prints the number of placeholders left, from step 4.
# Steps 2, 7 and 8 run Python with PyYAML and jsonschema through `uv`, which fetches them once and
# then runs offline.
set -uo pipefail
cd "$(git rev-parse --show-toplevel)" || exit 2
export LAKE_CONFIG="${LAKE_CONFIG:-$PWD/.lake-config/lake-config.toml}"
export LAKE_CACHE_DIR="${LAKE_CACHE_DIR:-$PWD/.lake/cache}"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
failed=()
step() { printf '\n== %s\n' "$1"; }
fail() { failed+=("$1"); }
# Once uv has fetched PyYAML and jsonschema, it runs offline, so that the check needs no network.
uvflags=(--quiet --no-project --with pyyaml --with jsonschema)
if uv run --offline "${uvflags[@]}" python3 -c 'import yaml, jsonschema' >/dev/null 2>&1; then
  uvflags=(--offline "${uvflags[@]}")
fi
repo() { uv run "${uvflags[@]}" python3 tools/check-repo.py "$@"; }

step "1. build"
lake build >"$tmp/build.log" 2>&1
build=$?
if [ $build -eq 0 ]; then
  grep -E '^warning|Build completed' "$tmp/build.log"
else
  cp "$tmp/build.log" .lake/check-build.log
  tail -n 150 "$tmp/build.log"
  echo "The full build log is in .lake/check-build.log. Fix the errors it shows."
  fail "1. build"
fi

step "2. warnings"
repo warnings "$tmp/build.log" || fail "2. warnings"

step "3. lint"
lake lint || fail "3. lint"

step "4. declarations"
if [ $build -eq 0 ] && lake env lean tools/check-declarations.lean >"$tmp/declarations.out" 2>&1; then
  cat "$tmp/declarations.out"
else
  cat "$tmp/declarations.out" 2>/dev/null
  fail "4. declarations"
fi

step "5. plan"
lint_out=$(lake exe tracker lint 2>&1)
if [ $? -ne 0 ] || grep -q '^error' <<<"$lint_out"; then
  grep '^error' <<<"$lint_out" || echo "$lint_out"
  fail "5. plan"
else
  echo "no error ($(grep -c '^warning' <<<"$lint_out") warnings)"
fi

step "6. cycles"
python3 tools/check-module-cycles.py || fail "6. cycles"

step "7. source"
for c in source hidden imports paths roles; do repo "$c" || fail "7. source ($c)"; done

step "8. formalization"
if grep -q '^main-theorem:' "$tmp/declarations.out" 2>/dev/null; then
  repo formalization "$tmp/declarations.out" || fail "8. formalization"
else
  repo formalization || true
  echo "the axioms and sorry counts were not compared, since step 4 failed"
  fail "8. formalization"
fi

step "placeholders"
if grep -q '^placeholders:' "$tmp/declarations.out" 2>/dev/null; then
  echo "$(sed -n 's/^placeholders: //p' "$tmp/declarations.out") left in GLCinLean/Statement/"
else
  echo "unknown, since step 4 failed"
fi

if [ ${#failed[@]} -eq 0 ]; then
  printf '\nThe done check passes.\n'
else
  printf '\nThe done check fails. Failed steps: %s\n' "${failed[*]}"
  printf 'Each failure above says what to do.\n'
  exit 1
fi
