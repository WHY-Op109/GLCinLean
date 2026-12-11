#!/usr/bin/env bash
# The done check (prompts/rules-builds.md). Run from the root of a checkout or a worktree:
#   tools/check.sh
# It stops at the first failed step and exits non-zero. The steps:
#   1. lake build          the library builds
#   2. lake lint           Mathlib's linters pass
#   3. axiom check         every declaration of GLCinLean uses only propext, Classical.choice and
#                          Quot.sound; the main theorem may also use sorryAx (tools/check-axioms.lean)
#   4. plan check          `lake exe tracker lint` has no error
#   5. cycle check         tools/check-module-cycles.py finds no cycle in the plan
#   6. formalization.yaml  the file is valid for its standard (needs uvx and the network)
# It then prints the number of placeholders left in GLCinLean/Statement/.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
export LAKE_CONFIG="${LAKE_CONFIG:-$PWD/.lake-config/lake-config.toml}"
export LAKE_CACHE_DIR="${LAKE_CACHE_DIR:-$PWD/.lake/cache}"

# The schema of formalization.yaml, at a fixed commit of the standard; the schema reads the
# version from the file.
SCHEMA=https://raw.githubusercontent.com/mathlib-initiative/formalization.yaml/99c678e569c7c4c0772db297c5ddd5e4c9b6322e/schema/formalization.schema.json

step() { printf '\n== %s\n' "$1"; }

step "1. lake build"
lake build

step "2. lake lint"
lake lint

step "3. axiom check"
lake env lean tools/check-axioms.lean

step "4. plan check"
lint_out=$(lake exe tracker lint 2>&1) || { echo "$lint_out"; exit 1; }
if grep -q '^error' <<<"$lint_out"; then
  grep '^error' <<<"$lint_out"
  exit 1
fi
echo "no error ($(grep -c '^warning' <<<"$lint_out" || true) warnings)"

step "5. cycle check"
python3 tools/check-module-cycles.py

step "6. formalization.yaml"
if [ -f formalization.yaml ]; then
  uvx --quiet check-jsonschema --schemafile "$SCHEMA" formalization.yaml
else
  echo "formalization.yaml is missing"
  exit 1
fi

step "placeholders"
echo "$(grep -rho '@\[placeholder\]' GLCinLean/Statement | wc -l | tr -d ' ') left in GLCinLean/Statement/"

printf '\nThe done check passes.\n'
