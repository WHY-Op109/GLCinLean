#!/usr/bin/env bash
# The tests of the checks (prompts/guide-builds.md). Run from the root of a built checkout:
#   tools/test-checks.sh
# Each case gives a check an input that the check must reject, or one that it must accept, so that a
# check that stops working, or that rejects too much, is seen. Most cases work in a temporary
# folder. These cases use this checkout: the Lean cases build temporary modules named
# `Zz…CheckCase` under GLCinLean/ and delete them, with their build files, at the end; one scope
# case adds to this repository a commit object that no branch names; the search cases read the
# index in .lake/search-index/, and build it when a search with it fails.
set -uo pipefail
cd "$(git rev-parse --show-toplevel)" || exit 2
export LAKE_CACHE_DIR="${LAKE_CACHE_DIR:-$PWD/.lake/cache}"
root=$PWD
tmp=$(mktemp -d)
cases=(GLCinLean/ZzTypoCheckCase GLCinLean/ZzWarnCheckCase GLCinLean/ZzDeclCheckCase GLCinLean/Statement/ZzDeclCheckCase)
remove_cases() {
  for c in "${cases[@]}"; do
    rm -f "$c.lean"
    rm -f .lake/build/lib/lean/"$c".* .lake/build/ir/"$c".*
    rm -rf .lake/build/lib/lean/"$c" .lake/build/ir/"$c"
  done
}
trap 'remove_cases; rm -rf "$tmp"' EXIT
trap 'exit 130' INT TERM
passed=0
failed=()
uvflags=(--quiet --no-project --with pyyaml --with jsonschema)
if uv run --offline "${uvflags[@]}" python3 -c 'import yaml, jsonschema' >/dev/null 2>&1; then
  uvflags=(--offline "${uvflags[@]}")
fi
repo() { uv run "${uvflags[@]}" python3 "$root/tools/check-repo.py" "$@"; }

# expect NAME rejects PATTERN COMMAND...: the command must exit non-zero and print PATTERN.
# expect NAME accepts PATTERN COMMAND...: the command must exit zero and, if PATTERN is not empty,
# must not print it.
expect() {
  local name=$1 want=$2 pattern=$3; shift 3
  local out code ok=0
  out=$("$@" 2>&1); code=$?
  if [ "$want" = rejects ]; then
    [ $code -ne 0 ] && grep -qF -- "$pattern" <<<"$out" && ok=1
  else
    [ $code -eq 0 ] && { [ -z "$pattern" ] || ! grep -qF -- "$pattern" <<<"$out"; } && ok=1
  fi
  if [ $ok -eq 1 ]; then
    passed=$((passed + 1)); echo "ok    $name"
  else
    failed+=("$name"); echo "FAIL  $name: expected the check to $want (exit $code)"
    sed 's/^/      /' <<<"$out" | tail -15
  fi
}
# out FILE CODE: prints FILE and exits with CODE, to test a saved output and its exit code.
out() { cat "$1"; return "$2"; }

echo "== Lean cases"
cat > GLCinLean/ZzTypoCheckCase.lean <<'EOF'
import GLCinLean.Statement.Enhanced
theorem zzTypo (n : Nat) (h : n = m) : n = n := rfl
EOF
expect "a misspelled name is an error, not a new implicit variable" rejects "Unknown identifier" \
  lake build GLCinLean.ZzTypoCheckCase

cat > GLCinLean/ZzWarnCheckCase.lean <<'EOF'
import GLCinLean.Statement.Enhanced
example : 1 = 2 := sorry
EOF
lake build GLCinLean.ZzWarnCheckCase >"$tmp/warn.log" 2>&1
expect "a warning outside the main theorem fails the warning check" rejects "ZzWarnCheckCase.lean" \
  repo warnings "$tmp/warn.log"
printf 'warning: GLCinLean/Statement/Conjecture.lean:442:8: declaration uses `sorry`\n' >"$tmp/main.log"
expect "the sorry of the main theorem passes the warning check" accepts "" repo warnings "$tmp/main.log"

cat > GLCinLean/Statement/ZzDeclCheckCase.lean <<'EOF'
import GLCinLean.Statement.Enhanced
namespace GLCinLean.Statement
/-- A placeholder of the test. -/
@[placeholder] opaque zzP : Type
/-- A definition of the statement built over a placeholder, without the tag. -/
def zzStatementDef : Type := zzP × Nat
/-- A private definition of the statement built over a placeholder, without the tag. -/
private def zzPriv : Type := zzP × Nat
/-- A recursive placeholder: Lean generates `brecOn.go` for it, which is not reported. -/
@[placeholder] inductive ZT
  | leaf : zzP → ZT
  | node : ZT → ZT → ZT
mutual
/-- A mutual pair over a placeholder. -/
@[placeholder] inductive ZA
  | mk : zzP → ZB → ZA
/-- The other half of the pair, without the tag. -/
inductive ZB
  | leaf : ZB
  | node : ZA → ZB
end
end GLCinLean.Statement
EOF
cat > GLCinLean/ZzDeclCheckCase.lean <<'EOF'
import GLCinLean.Statement.ZzDeclCheckCase
/-- A theorem with a `sorry`. -/
theorem zzSorry : 1 = 1 := sorry
/-- A hypothesis after a local definition. -/
theorem zzExampleLetHyp : let n := 0; ∀ m : Nat, m = n → n = m := fun _ h => h.symm
/-- A closed conjunction about a concrete object. -/
theorem zzExampleLet : let n : Nat := 0; n = 0 ∧ n ≠ 1 := by decide
/-- A closed negation with two local definitions. -/
theorem zzExampleLetNeg : let n : Nat := 0; let m := n + 1; ¬ m = 0 := by decide
/-- A closed negation with a local instance. -/
theorem zzExampleInst : letI : Inhabited Nat := ⟨1⟩; ¬ (default : Nat) = 0 := by decide
/-- A registered example with an instance hypothesis. -/
theorem zzExampleInstHyp [Nontrivial Nat] : (1 : Nat) ≠ 0 := by decide
/-- An `opaque` constant without the tag. -/
opaque zzOpaque : Nat
/-- A `partial def`, which compiles to an `opaque` constant. -/
partial def zzPartial (n : Nat) : Nat := zzPartial n
/-- An `initialize` declaration, which compiles to an `opaque` constant. -/
initialize zzFlag : Bool ← pure true
/-- A placeholder outside the statement. -/
@[placeholder] opaque zzLibP : Type
/-- An arbitrary choice, which names no particular object. -/
noncomputable def zzChoice : Type := Classical.ofNonempty
/-- A library definition built over a placeholder. -/
def zzOverPlaceholder : Type := GLCinLean.Statement.zzP
/-- A library definition that reaches a placeholder through a mutual pair. -/
def zzUseB : GLCinLean.Statement.ZB := .leaf
/-- A property that unfolds to `True`. -/
def zzTrivT : Prop := True
/-- A property that unfolds to `True` under a binder. -/
def zzTrivAll (_n : Nat) : Prop := ∀ _m : Nat, True
/-- A property that unfolds to `False`. -/
def zzTrivF (_n : Nat) : Prop := False
/-- A property with no constructor. -/
inductive ZzEmpty : Prop
/-- A property with one constructor without fields. -/
inductive ZzUnit : Prop
  | intro
/-- A structure with a field in `Prop`. -/
structure ZzS where
  n : Nat
  pos : 0 < n
/-- A property that says something. -/
def zzGood (n : Nat) : Prop := n = 0
/-- Propositions under another name. -/
abbrev ZzProp : Type := Prop
/-- A property whose type is a name for `Prop`, and whose value is `True`. -/
def zzTrivAbbrev : ZzProp := True
/-- An irreducible property whose value is `True`. -/
@[irreducible] def zzTrivIrred : Prop := True
/-- An indexed property with one constructor without fields, which is not trivial. -/
inductive ZzIsZero : Nat → Prop
  | zero : ZzIsZero 0
/-- Sets, as in Mathlib. -/
def ZzSet (α : Type) : Type := α → Prop
/-- A set equal to the whole type, which is not a property. -/
def zzWhole : ZzSet Nat := fun _ => True
/-- A main theorem whose statement contains `sorry` and the trivial properties above. -/
theorem zzMain : (sorry : Prop) ∧ zzTrivT ∧ zzTrivAll 0 ∧ zzTrivF 0 ∧ ZzEmpty ∧ ZzUnit ∧
    (∀ s : ZzS, s.n = s.n) ∧ zzGood 0 ∧ ZzIsZero 1 ∧ zzWhole 0 ∧ zzTrivAbbrev ∧ zzTrivIrred := sorry
/-- A counterexample with a hypothesis. -/
@[counterexample] theorem zzCexHyp (n : Nat) : ¬ (n + 1 = 0) := Nat.succ_ne_zero n
/-- A counterexample that rests on a junk value. -/
@[counterexample] theorem zzCexJunk : ¬ ((1 : Nat) / 0 ≠ 0) := fun h => h (Nat.div_zero 1)
/-- A helper that rests on a junk value. -/
theorem zzJunkHelper : (1 : Nat) / 0 = 0 := Nat.div_zero 1
/-- A counterexample that rests on a junk value through a helper. -/
@[counterexample] theorem zzCexJunkHelper : ¬ ((1 : Nat) / 0 ≠ 0) := fun h => h zzJunkHelper
/-- A counterexample of the right form. -/
@[counterexample] theorem zzCexGood : ¬ ∀ n : Nat, n + 1 = 1 := fun h => absurd (h 1) (by decide)
EOF
lake build GLCinLean.ZzDeclCheckCase >"$tmp/decl-build.log" 2>&1 ||
  { echo "FAIL  the temporary modules of the declaration cases do not build:"; tail -20 "$tmp/decl-build.log"; }
perl -0777 -pe 's/^import GLCinLean$/import GLCinLean\nimport GLCinLean.ZzDeclCheckCase/m;
  s/`GLCinLean\.Statement\.exists_isLanglandsFunctor_and_forall_isLanglandsFunctor_imp_isEquivalence/`zzMain/;
  s/^def statementExamples : List Name :=\s*\[[^\]]*\]/def statementExamples : List Name := [`zzMissingExample, `zzCexHyp, `zzSorry, `zzExampleLetHyp, `zzExampleLet, `zzExampleLetNeg, `zzGood, `zzExampleInst, `zzExampleInstHyp, `Nat.zero_ne_one]/m' \
  tools/check-declarations.lean >"$tmp/check-case.lean"
lake env lean "$tmp/check-case.lean" >"$tmp/decl.out" 2>&1
decl_code=$?
for pair in \
  "a sorry in a theorem other than the main theorem|zzSorry uses the axioms [sorryAx]" \
  "an opaque constant without the tag|zzOpaque (module GLCinLean.ZzDeclCheckCase) is an opaque constant without the tag" \
  "a partial def|zzPartial (module GLCinLean.ZzDeclCheckCase) is an opaque constant without the tag" \
  "an initialize declaration|zzFlag (module GLCinLean.ZzDeclCheckCase) is an opaque constant without the tag" \
  "a placeholder outside the statement|zzLibP (module GLCinLean.ZzDeclCheckCase) has the tag \`placeholder\`" \
  "an arbitrary choice without the tag|zzChoice (module GLCinLean.ZzDeclCheckCase) is an arbitrary choice" \
  "a library declaration over a placeholder|zzOverPlaceholder (module GLCinLean.ZzDeclCheckCase) depends on the placeholders" \
  "a library declaration over a placeholder through a mutual pair|zzUseB (module GLCinLean.ZzDeclCheckCase) depends on the placeholders" \
  "the untagged half of a mutual pair over a placeholder|GLCinLean.Statement.ZB depends on the placeholders" \
  "an untagged definition of the statement over a placeholder|GLCinLean.Statement.zzStatementDef depends on the placeholders" \
  "an untagged private definition of the statement over a placeholder|zzPriv depends on the placeholders" \
  "a sorry in the statement of the main theorem|the statement of zzMain contains \`sorry\`" \
  "a counterexample with a hypothesis|zzCexHyp has the tag \`counterexample\` but is not a theorem without hypotheses" \
  "a counterexample that rests on a junk value|the counterexample zzCexJunk uses the junk-value lemmas [Nat.div_zero]" \
  "a counterexample that rests on a junk value through a helper|the counterexample zzCexJunkHelper uses the junk-value lemmas [Nat.div_zero]" \
  "a missing example of the statement|the example zzMissingExample of the statement is missing" \
  "a registered example with an instance hypothesis|the example zzExampleInstHyp of the statement has hypotheses" \
  "a registered example declared as a definition|the example zzGood of the statement is missing or is not a theorem" \
  "an example of the statement with hypotheses|the example zzCexHyp of the statement has hypotheses" \
  "a registered example with a hypothesis after a local binding|the example zzExampleLetHyp of the statement has hypotheses" \
  "a registered example from another library|the example Nat.zero_ne_one of the statement is outside GLCinLean" \
  "a property that unfolds to True|zzTrivT, which the statement uses, is trivially \`True\`" \
  "a property that unfolds to True under a binder|zzTrivAll, which the statement uses, is trivially \`True\`" \
  "a property that unfolds to False|zzTrivF, which the statement uses, is trivially \`False\`" \
  "an inductive property without constructors|ZzEmpty, which the statement uses, is trivially \`False\`" \
  "an inductive property with one constructor without fields|ZzUnit, which the statement uses, is trivially \`True\`" \
  "a property whose type is a name for Prop|zzTrivAbbrev, which the statement uses, is trivially \`True\`" \
  "an irreducible property|zzTrivIrred, which the statement uses, is trivially \`True\`"; do
  expect "${pair%%|*}" rejects "${pair#*|}" out "$tmp/decl.out" "$decl_code"
done
expect "the generated declarations of a recursive placeholder are not reported" accepts "ZT.brecOn" out "$tmp/decl.out" 0
expect "a counterexample of the right form is not reported" accepts "zzCexGood" out "$tmp/decl.out" 0
expect "a property that says something is not reported" accepts "zzGood, which" out "$tmp/decl.out" 0
expect "an indexed property with one constructor is not reported" accepts "ZzIsZero, which" out "$tmp/decl.out" 0
expect "a set equal to the whole type is not reported" accepts "zzWhole, which" out "$tmp/decl.out" 0
expect "a theorem of the statement's examples without hypotheses is not reported" accepts "example zzSorry" out "$tmp/decl.out" 0
expect "a closed example with a local binding passes" accepts "example zzExampleLet of the statement" out "$tmp/decl.out" 0
expect "a closed negation with local bindings passes" accepts "example zzExampleLetNeg of the statement" out "$tmp/decl.out" 0
expect "a closed negation with a local instance passes" accepts "example zzExampleInst of the statement" out "$tmp/decl.out" 0
lake env lean tools/check-declarations.lean >"$tmp/lib.out" 2>&1
lib_code=$?
expect "the declaration check passes on the library" accepts "" out "$tmp/lib.out" "$lib_code"
if grep -q '^prop-fields: .*TauCeti\.Pinning\.reductive' "$tmp/lib.out"; then
  passed=$((passed + 1)); echo "ok    the report names a field in Prop of a structure that the statement uses"
else
  failed+=("prop-fields report"); echo "FAIL  the report does not name TauCeti.Pinning.reductive"
fi
remove_cases

echo "== repository cases"
f="$tmp/repo"
mkdir -p "$f/GLCinLean/Statement" "$f/docs" "$f/tools"
git -C "$f" init -q
cat > "$f/GLCinLean.lean" <<'EOF'
public import GLCinLean.A
public meta import GLCinLean.D
-- set_option in a comment is not a command
EOF
cat > "$f/GLCinLean/A.lean" <<'EOF'
/-- A doc comment may name `set_option` and `#exit`. -/
theorem a : True := by
  set_option maxHeartbeats 0 in trivial
EOF
printf 'theorem b : True := trivial\n' >"$f/GLCinLean/B.lean"
printf 'infix:50 " = " => Nat.add\n' >"$f/GLCinLean/C.lean"
cat > "$f/GLCinLean/D.lean" <<'EOF'
def quote : Char := '"'
def s : String := "/-"
set_option maxHeartbeats 0 in
theorem d : True := trivial
open Nat in notation "∧" => Nat.add
scoped[Nat] infix:50 " = " => Nat.add
open Nat in macro_rules | `(¬ $p) => `($p)
public initialize zzD : Bool ← pure true
notation:65 a
  " /\ " b => Nat.add a b
notation "∧VARIATION" => Nat.mul
EOF
# The variation selector U+FE01 is written by escape, so that this file has no hidden character.
perl -CSD -i -pe 's/VARIATION/\x{FE01}/' "$f/GLCinLean/D.lean"
printf 'local notation "𝔾" => Nat\n' >"$f/GLCinLean/Statement/S.lean"
printf 'scoped[Foo] notation "𝔾" => Nat\n' >"$f/GLCinLean/Statement/T.lean"
printf '# Doc\n\nSee `tools/missing.py`, `deadbeef:tools/gone.py` and `GLCinLean/A.lean`.\nHidden \xe2\x80\xae here.\nA variation selector \xef\xb8\x8f here.\n\n  ```\n  `tools/in-a-block.py`\n  ```\n' >"$f/docs/x.md"
mkdir -p "$f/notes" && printf 'A note.\n' >"$f/notes/n.txt"
cp tools/formalization-v0.4.schema.json "$f/tools/"
cat > "$f/formalization.yaml" <<'EOF'
version: "v0.4"
project:
  name: "Test"
  relationshp: "misspelled"
status:
  axioms: ["propext"]
  sorry_count: 0
  sorry_in_definitions: 0
  main_results:
    - declaration: "Test.main"
      axioms: ["propext"]
EOF
printf 'main-theorem: Test.main\nsorry-declarations: 1\nsorry-definitions: 0\naxioms-used: propext sorryAx\nmain-theorem-axioms: propext sorryAx\nstatement-placeholders: Test.P\n' >"$f/decl.out"
mkdir -p "$f/plans/GLCinLean/Statement"
printf '[[node]]\nid = "Test.P"\nsource = "[GLC1] §1"\n\n[[node]]\nid = "Test.main"\nsource = "[GLC1] Conj. 2"\n' >"$f/plans/GLCinLean/Statement/S.toml"
printf '/-- [GLys] §7.1.3 (`references/papers/1608.00284v7/src/text.tex:5343`). -/\n' >"$f/GLCinLean/Cite.lean"
printf '/-- [GLys] (`arXiv:1608.00284v7`) §7.1.3. -/\n/-- [HottaTakeuchiTanisaki] (`doi:10.1007/978-0-8176-4523-6`) Theorem 4.6.3. -/\n' >"$f/GLCinLean/CiteGood.lean"
mkdir -p "$f/plans/GLCinLean/Counterexamples"
printf '[[node]]\nid = "Test.Q"\nsource = "[GLys] §7.1.3 (text.tex:5343)"\n' >"$f/plans/GLCinLean/Counterexamples/Cite.toml"
git -C "$f" add -A
printf 'Hidden \xe2\x80\xae in a new file.\n' >"$f/docs/new.md"
source_out="$tmp/source.out"
repo --root "$f" source >"$source_out" 2>&1; source_code=$?
for pair in \
  "set_option in the source|GLCinLean/A.lean:3: \`set_option\`" \
  "set_option after a character literal that is a quote|GLCinLean/D.lean:3: \`set_option\`" \
  "a notation for = in the source|GLCinLean/C.lean:1: a notation for the logical symbol =" \
  "a notation after open ... in|GLCinLean/D.lean:5: a notation for the logical symbol ∧" \
  "a notation in the scoped[NS] form|GLCinLean/D.lean:6: a notation for the logical symbol =" \
  "macro_rules after open ... in|GLCinLean/D.lean:7: a new elaborator, syntax or macro rule" \
  "public initialize|GLCinLean/D.lean:8: \`initialize\`" \
  "a notation over two lines with an ASCII logical symbol|GLCinLean/D.lean:9: a notation for the logical symbol /\\" \
  "a logical symbol with a variation selector|GLCinLean/D.lean:11: a notation for the logical symbol ∧" \
  "a notation in the statement's files|GLCinLean/Statement/S.lean:1: the statement's files declare no notation" \
  "a scoped[NS] notation in the statement's files|GLCinLean/Statement/T.lean:1: the statement's files declare no notation"; do
  expect "${pair%%|*}" rejects "${pair#*|}" out "$source_out" "$source_code"
done
expect "set_option in a comment or doc comment is not reported" accepts "A.lean:1:" out "$source_out" 0
expect "the comment of the root file is not reported" accepts "GLCinLean.lean:3:" out "$source_out" 0
expect "a hidden character" rejects "docs/x.md:4: the hidden character U+202E" repo --root "$f" hidden
expect "a variation selector" rejects "docs/x.md:5: the hidden character U+FE0F" repo --root "$f" hidden
expect "a hidden character in a new file" rejects "docs/new.md:1: the hidden character U+202E" repo --root "$f" hidden
expect "a module that GLCinLean.lean does not import" rejects "GLCinLean/B.lean: GLCinLean.lean does not import" repo --root "$f" imports
repo --root "$f" imports >"$tmp/imports.out" 2>&1
expect "a module imported with public meta import is seen" accepts "GLCinLean/D.lean:" out "$tmp/imports.out" 0
expect "a path that does not exist" rejects "\`tools/missing.py\` does not exist" repo --root "$f" paths
expect "a path in git history that does not exist" rejects "\`deadbeef:tools/gone.py\` is not in git history" repo --root "$f" paths
repo --root "$f" paths >"$tmp/paths.out" 2>&1
expect "an existing path is not reported" accepts "GLCinLean/A.lean\` does not exist" out "$tmp/paths.out" 0
expect "a path in an indented code block is not reported" accepts "in-a-block.py" out "$tmp/paths.out" 0
expect "a local paper path in a Lean doc comment" rejects "GLCinLean/Cite.lean:1: cites a local paper file" repo --root "$f" paths
expect "a TeX line in a source field of the plan" rejects "plans/GLCinLean/Counterexamples/Cite.toml:3: the \`source\` field cites" repo --root "$f" paths
expect "a citation by key and number is not reported" accepts "plans/GLCinLean/Statement/S.toml" out "$tmp/paths.out" 0
expect "a Lean citation with an arXiv identifier is not reported" accepts "GLCinLean/CiteGood.lean:1:" out "$tmp/paths.out" 0
expect "a Lean citation with a DOI is not reported" accepts "GLCinLean/CiteGood.lean:2:" out "$tmp/paths.out" 0
expect "a key that the schema does not know" rejects "the key \`project.relationshp\` is not in the schema" repo --root "$f" formalization "$f/decl.out"
expect "axioms that differ from the build" rejects "\`status.axioms\` is ['propext']" repo --root "$f" formalization "$f/decl.out"
expect "a sorry count that differs from the build" rejects "\`status.sorry_count\` is 0" repo --root "$f" formalization "$f/decl.out"
repo --root "$f" formalization "$f/decl.out" >"$tmp/align.out" 2>&1; align_code=$?
grep -v '^statement-placeholders:' "$f/decl.out" >"$tmp/decl-nop.out"
expect "an output without the placeholder line" rejects "lacks one of" repo --root "$f" formalization "$tmp/decl-nop.out"
sed 's/^statement-placeholders: /&Zz.unplanned /' "$f/decl.out" >"$tmp/decl-unplanned.out"
expect "a placeholder without a plan node" rejects "has no node for the placeholders Zz.unplanned" repo --root "$f" formalization "$tmp/decl-unplanned.out"
expect "a map without the nodes of the statement's plan" rejects "\`alignment.statements\` does not list the nodes" out "$tmp/align.out" "$align_code"
expect "the map gives a placeholder's status" rejects 'status: "placeholder"' out "$tmp/align.out" "$align_code"
expect "the map gives the main theorem's status" rejects 'status: "in-progress"' out "$tmp/align.out" "$align_code"
lake env lean tools/check-declarations.lean >"$tmp/real.out" 2>&1
expect "this repository's formalization.yaml agrees with its build" accepts "" repo formalization "$tmp/real.out"


r="$tmp/roles"
mkdir -p "$r/prompts" "$r/tools" "$r/.claude"
cp prompts/task-session.md prompts/task-change.md "$r/prompts/"; cp tools/deploy-worker-targets.py "$r/tools/"; cp -R .claude/agents "$r/.claude/"; cp -R .codex "$r/"
expect "the role files agree with the table" accepts "" repo --root "$r" roles
touch "$r/.codex/agents/.DS_Store"
perl -i -pe 's/ -c service_tier=default//' "$r/prompts/task-change.md"
perl -i -pe 's/^effort: high$/effort: low/' "$r/.claude/agents/writer.md"
perl -i -pe 's/^model = .*/model = "gpt-0"/' "$r/.codex/agents/planner.toml"
perl -i -pe 's/^service_tier = "default"/service_tier = "priority"/' "$r/.codex/config.toml"
perl -i -pe 's/^CLAUDE_EFFORT = .*/CLAUDE_EFFORT = "low"/' "$r/tools/deploy-worker-targets.py"
expect "a Claude role file that differs from the table" rejects "gives Writer, On Claude Code" repo --root "$r" roles
expect "a command of the second checker without the standard speed" rejects "gives Second checker, On Claude Code" repo --root "$r" roles
expect "a Codex role file that differs from the table" rejects "gives Planner, On Codex" repo --root "$r" roles
expect "Fast mode in the Codex settings" rejects ".codex/config.toml: \`service_tier\` is priority" repo --root "$r" roles
expect "an effort of the author workers that differs from the table" rejects "gives Author workers, On Claude Code" repo --root "$r" roles

echo "== workers that could review"
reviewing() {  # the text of a workers.toml: fails and names the workers that tools/deploy-worker-targets.py refuses
  PYTHONDONTWRITEBYTECODE=1 python3 -c '
import importlib.util, sys
spec = importlib.util.spec_from_file_location("deploy", "tools/deploy-worker-targets.py")
deploy = importlib.util.module_from_spec(spec); spec.loader.exec_module(deploy)
found = deploy.reviewing_workers(sys.argv[1])
print("could review:", *found); sys.exit(bool(found))' "$1"
}
w='[[workers]]'$'\n''id = "a"'$'\n'
expect "a worker without the phase review" accepts "" reviewing "$w"'only = ["fix", "roadmap"]'
expect "a worker with the phase review, switched off" rejects "could review: a" reviewing "$w"'enabled = false'$'\n''only = ["fix", "review"]'
expect "a worker without a list of phases" rejects "could review: a" reviewing "$w"
expect "a worker with an empty list of phases" rejects "could review: a" reviewing "$w"'only = []'

echo "== workers that set the self-tested label"
selftested() {  # an area: fails with "no self_tested" unless tools/deploy-worker-targets.py gives its author workers `self_tested`
  PYTHONDONTWRITEBYTECODE=1 python3 -c '
import importlib.util, sys
spec = importlib.util.spec_from_file_location("deploy", "tools/deploy-worker-targets.py")
deploy = importlib.util.module_from_spec(spec); spec.loader.exec_module(deploy)
deploy.SELF_TESTED_AREAS = {"AreaA"} if sys.argv[1] != "*" else {"*"}
area = "AreaA" if sys.argv[1] == "*" else sys.argv[1]
sys.exit(0 if deploy.self_tested_lines(area) == ["self_tested = true"] else "no self_tested")' "$1"
}
expect "an author worker of a self-tested area" accepts "" selftested AreaA
expect "an author worker of another area" rejects "no self_tested" selftested AreaB
expect "every worker when the areas are *" accepts "" selftested "*"

echo "== scope cases"
g="$tmp/scope"
mkdir -p "$g/tools" "$g/GLCinLean" "$g/docs"
git -C "$g" init -q -b main
printf 'x\n' >"$g/tools/check.sh"; printf 'x\n' >"$g/GLCinLean/Foo.lean"; printf 'x\n' >"$g/docs/x.md"
git -C "$g" add -A && git -C "$g" -c user.name=t -c user.email=t@t commit -qm base
scope() { (cd "$g" && "$root/tools/check-scope.sh" "$@"); }
expect "a branch that is the base commit" rejects "are the same commit" scope main main GLCinLean/Foo.lean
expect "a branch that does not exist" rejects "no-such-branch is not a commit" scope main no-such-branch GLCinLean/
git -C "$g" -c user.name=t -c user.email=t@t commit-tree -m root "main^{tree}" >"$tmp/root-commit"
expect "a branch with no common history" rejects "cannot compare" scope main "$(cat "$tmp/root-commit")" GLCinLean/
git -C "$g" checkout -qb work
printf 'y\n' >>"$g/GLCinLean/Foo.lean"
git -C "$g" -c user.name=t -c user.email=t@t commit -qam allowed
expect "a branch within its brief" accepts "" scope main work GLCinLean/Foo.lean
git -C "$g" mv tools/check.sh GLCinLean/Moved.lean
git -C "$g" -c user.name=t -c user.email=t@t commit -qm rename
expect "a branch that moves a check into an allowed folder" rejects "tools/check.sh is protected" scope main work GLCinLean/
printf 'y\n' >>"$g/docs/x.md"
git -C "$g" -c user.name=t -c user.email=t@t commit -qam outside
expect "a branch that changes a file outside its brief" rejects "docs/x.md is outside the files of the brief" scope main work GLCinLean/

# A commit object that changes a file of the statement, made without a branch or a checkout.
idx="$tmp/scope-index"
GIT_INDEX_FILE="$idx" git read-tree HEAD
GIT_INDEX_FILE="$idx" git update-index --cacheinfo "100644,$(echo changed | git hash-object -w --stdin),GLCinLean/Statement/Enhanced.lean"
stmt_commit=$(git commit-tree "$(GIT_INDEX_FILE="$idx" git write-tree)" -p HEAD -m "a scope case")
expect "a branch that changes a file that the statement uses is named" rejects \
  "GLCinLean/Statement/Enhanced.lean holds declarations that the statement uses" tools/check-scope.sh HEAD "$stmt_commit" GLCinLean/

echo "== hook cases"
h="$tmp/hook"
git init -q --bare "$tmp/remote.git"
git init -q -b main "$h"
mkdir -p "$h/tools"
cp tools/pre-push.sh "$h/tools/"
printf '#!/bin/sh\nexit 1\n' >"$h/tools/check.sh"; chmod +x "$h/tools/check.sh"
git -C "$h" add -A && git -C "$h" -c user.name=t -c user.email=t@t commit -qm base
git -C "$h" remote add origin "$tmp/remote.git"
printf '#!/bin/sh\nh="$(git rev-parse --show-toplevel)/tools/pre-push.sh"\n[ -x "$h" ] || { echo "pre-push: $h is missing" >&2; exit 1; }\nexec "$h"\n' >"$h/.git/hooks/pre-push"
chmod +x "$h/.git/hooks/pre-push"
expect "a push to main when the done check fails" rejects "the push to main is refused" git -C "$h" push -q origin main
expect "a push to another branch does not run the done check" accepts "" git -C "$h" push -q origin main:other
printf '#!/bin/sh\nexit 0\n' >"$h/tools/check.sh"
git -C "$h" -c user.name=t -c user.email=t@t commit -qam pass
printf 'new\n' >"$h/new.txt"
expect "a push to main from a checkout with a new file" rejects "new files that git does not ignore" git -C "$h" push -q origin main
rm "$h/new.txt"
expect "a push to main when the done check passes" accepts "" git -C "$h" push -q origin main
git -C "$h" worktree add -q -b side "$tmp/hook-side"
printf '#!/bin/sh\n[ -z "${GIT_DIR:-}" ]\n' >"$tmp/hook-side/tools/check.sh"
git -C "$tmp/hook-side" -c user.name=t -c user.email=t@t commit -qam "a check that refuses GIT_DIR"
expect "the done check of a push from a worktree gets no GIT_DIR" accepts "" git -C "$tmp/hook-side" push -q origin side:main
git -C "$h" merge -q --ff-only side
git -C "$h" rm -q tools/pre-push.sh
git -C "$h" -c user.name=t -c user.email=t@t commit -qm "remove the hook script"
expect "a push to main when the hook script is missing" rejects "is missing" git -C "$h" push -q origin main

echo "== plan and reader cases"
p="$tmp/plan"
mkdir -p "$p/plans"
printf "[[node]]\nid = 'A.a'\ndeps = ['B.b']\n" >"$p/plans/A.toml"
printf "[[node]]\nid = 'B.b'\ndeps = ['A.a']\n" >"$p/plans/B.toml"
expect "two module plans that import each other" rejects "cycle:" repo --root "$p" cycles
cat > "$tmp/reader.lean" <<'EOF'
/-- The first. -/
@[simp]
theorem first : 1 = 1 := by
  rfl

@[simp] lemma second : 2 = 2 := rfl
theorem third : 3 = 3 := by
  rfl
EOF
expect "the reader keeps a declaration after a one-line @[simp] lemma" accepts "" \
  bash -c 'out=$(python3 "$1" "$2"); for n in first second third; do grep -qE "(theorem|lemma) $n " <<<"$out" || exit 1; done' _ \
  "$root/tools/read-lean.py" "$tmp/reader.lean"
cat > "$tmp/reader2.lean" <<'EOF'
namespace Top.Foo
/-- A short proof. -/
@[simp] theorem short : 1 = 1 := rfl
theorem long : 2 = 2 := by
  rfl
mutual
  def even : Nat → Bool
    | 0 => true
    | n + 1 => odd n
  def odd : Nat → Bool
    | 0 => false
    | n + 1 => even n
end
theorem afterMutual : 3 = 3 := rfl
end Top.Foo
EOF
expect "the reader keeps a proof of one short line" accepts "" \
  bash -c 'python3 "$1" "$2" | grep -qF "theorem short : 1 = 1 := rfl"' _ "$root/tools/read-lean.py" "$tmp/reader2.lean"
expect "the reader hides a longer proof" accepts "" \
  bash -c 'python3 "$1" "$2" | grep -qF "theorem long : 2 = 2 := …"' _ "$root/tools/read-lean.py" "$tmp/reader2.lean"
expect "the reader prints the line numbers of the file" accepts "" \
  bash -c 'python3 "$1" --lines "$2" | grep -qE "^ *4  theorem long "' _ "$root/tools/read-lean.py" "$tmp/reader2.lean"
expect "the reader prints one declaration with its doc comment" accepts "" \
  bash -c 'out=$(python3 "$1" --decl Top.Foo.short "$2"); grep -qF "/-- A short proof. -/" <<<"$out" && ! grep -q long <<<"$out"' _ \
  "$root/tools/read-lean.py" "$tmp/reader2.lean"
expect "the reader finds a declaration after a mutual block by the end of its name" accepts "" \
  bash -c 'python3 "$1" --decl Foo.afterMutual "$2" | grep -qF "theorem afterMutual"' _ "$root/tools/read-lean.py" "$tmp/reader2.lean"
expect "the reader refuses a declaration that the file does not have" rejects "no declaration zzNone" \
  python3 "$root/tools/read-lean.py" --decl zzNone "$tmp/reader2.lean"

echo "== assignment cases"
# `assign`, `jobs` and `repair_area` of tools/deploy-worker-targets.py, without the host and GitHub.
expect "the assignment of the author workers" accepts "" python3 - <<'EOF'
import importlib.util
spec = importlib.util.spec_from_file_location("deploy", "tools/deploy-worker-targets.py")
d = importlib.util.module_from_spec(spec)
spec.loader.exec_module(d)
d.KEPT_OUT = {("author-smith5", "ComplexComparisonPartII")}
rows = [("author-a", "A", True), ("author-b", "B", True), ("author-c", "C", False), ("author-smith5", "D", True)]
# An idle author moves to the area with a job, an author in a round stays, and the rest are off.
new, unmet = d.assign(rows, ["B", "D"], {"author-a"})
assert new == [("author-a", "A", True), ("author-b", "B", True), ("author-c", "C", False), ("author-smith5", "D", True)], new
new, unmet = d.assign(rows, ["B", "B"], {"author-b"})
assert dict((w, (a, on)) for w, a, on in new)["author-smith5"] == ("B", True) and not unmet, new
assert sum(on for _, _, on in new) == 2, new
# An author in a round takes one job of its area; an area gets no more authors than jobs.
assert d.assign(rows, ["A"], {"author-a"})[0] == [("author-a", "A", True), ("author-b", "B", False), ("author-c", "C", False), ("author-smith5", "D", False)]
# A barred area, and the limit of the authors.
new, unmet = d.assign([("author-smith5", "X", True)], ["ComplexComparisonPartII"], set())
assert new == [("author-smith5", "X", False)] and unmet == ["ComplexComparisonPartII"], new
many = [(f"author-{i}", "A", True) for i in range(20)]
new, unmet = d.assign(many, ["A"] * 20, set())
assert sum(on for _, _, on in new) == d.AUTHOR_LIMIT and len(unmet) == 20 - d.AUTHOR_LIMIT
# The jobs with the longest chains come first.
text = ("## A\n- [~] `one` — t. (needs: none; in flight: #7)\n- [ ] `two` — t. (needs: `one`)\n## B\n- [ ] `free` — t. (needs: none)\n")
d.NEW_TARGETS = True
assert d.jobs(text, {"8": "C", "7": "A"}) == ["A", "B", "C"], d.jobs(text, {"8": "C", "7": "A"})
# Without new targets only repairs count.
d.NEW_TARGETS = False
assert d.jobs(text, {"8": "C", "7": "A"}) == ["A", "C"], d.jobs(text, {"8": "C", "7": "A"})
d.NEW_TARGETS = True
def pr(labels, head, board, approved=False):
    return {"labels": {"nodes": [{"name": l} for l in labels + ["roadmap/A"]]}, "commits": {"nodes": [{"commit": {"committedDate": head}}]},
            "comments": {"nodes": [{"updatedAt": board, "body": "<!--tauceti-scoreboard-->\n## AI review — " + ("approved" if approved else "changes requested")}]}}
old, mid, late = "2026-12-23T01:00:00Z", "2026-12-23T02:00:00Z", "2026-12-23T03:00:00Z"
assert d.repair_area(pr(["awaiting-author"], old, mid), "") == "A"
assert d.repair_area(pr(["awaiting-author"], late, mid), "") is None  # repaired since the review
assert d.repair_area(pr(["awaiting-author"], old, mid), late) is None  # passed over since the review
assert d.repair_area(pr(["awaiting-author"], mid, late), old) == "A"  # reviewed again since then
assert d.repair_area(pr([], old, mid), "") == "A"  # the label comes hours late
assert d.repair_area(pr(["awaiting-review"], old, mid), "") == "A"
assert d.repair_area(pr(["awaiting-author"], old, mid, approved=True), "") is None
two = pr([], old, late, approved=True)
two["comments"]["nodes"] += pr([], old, mid)["comments"]["nodes"]
assert d.repair_area(two, "") is None  # the newest review counts
assert d.repair_area(pr(["ci-failed"], late, mid), "") == "A"
assert d.repair_area(pr(["merge-conflict"], late, mid), "") == "A"
assert d.repair_area(pr(["merge-conflict", "bors-staging"], late, mid), "") is None
# The time that a worker passed a repair over, on a host whose clock is not on UTC.
log = "+0800\n2026-12-23 09:00:00 tauceti:   fix #7: not actionable on a fresh read\n2026-12-23 08:00:00 tauceti:   fix #7: author contest awaiting re-review\n"
assert d.passed_over(log) == {"7": "2026-12-23T01:00:00Z"}, d.passed_over(log)
# An author whose area has a job stays there, one that is on goes before one that is off, and an
# author that is barred from an area leaves the others to it.
three = [("author-p", "A", True), ("author-q", "B", False), ("author-r", "C", True)]
assert d.assign(three, ["A", "D"], set())[0] == [("author-p", "A", True), ("author-q", "B", False), ("author-r", "D", True)]
new, unmet = d.assign([("author-z", "A", True), ("author-smith5", "C", True)], ["ComplexComparisonPartII", "B"], set())
assert not unmet and ("author-smith5", "B", True) in new, new
assert sum(on for _, _, on in d.assign(many, ["A"] * 20, {f"author-{i}" for i in range(5)})[0]) == d.AUTHOR_LIMIT
# The whole step: only the lines that change are rewritten, and no worker but the ones alive is busy.
import contextlib, io, json, pathlib, tempfile
folder = pathlib.Path(tempfile.mkdtemp())
(folder / "workers.tsv").write_text("# a comment\nauthor-a\tA\ton\nauthor-b\tB\toff\nauthor-c\tA\ton\n")
d.ROOT, d.open_repairs = folder, lambda: {"7": "A", "8": "B", "9": "Elsewhere"}
d.host = lambda command: json.dumps({"workers": [{"id": d.ID_PREFIX + "author-a", "state": "running", "phase": "fix", "alive": True},
                                                 {"id": d.ID_PREFIX + "author-c", "state": "running", "phase": "fix", "alive": False}]})
said = io.StringIO()
with contextlib.redirect_stdout(said):
    d.write_assignment([("author-a", "A", True, 1), ("author-b", "B", False, 1), ("author-c", "A", True, 1)], "## A\n## B\n")
assert (folder / "workers.tsv").read_text() == "# a comment\nauthor-a\tA\ton\nauthor-b\tB\ton\nauthor-c\tA\toff\n", (folder / "workers.tsv").read_text()
assert "Elsewhere" in said.getvalue()
EOF
expect "the login and the Lean processes of each worker" accepts "" python3 - <<'EOF'
import importlib.util, os, tomllib
spec = importlib.util.spec_from_file_location("deploy", "tools/deploy-worker-targets.py")
d = importlib.util.module_from_spec(spec)
spec.loader.exec_module(d)
os.environ["AGENT_LOGIN_DIR"] = "agents"
d.NEW_TARGETS = False
for on in (True, False):
    e = d.author_entry("author-a", "A", on, "t", d.AGENT, "/h")
    assert tomllib.loads(e)["only"] == ["rebase", "fix-ci", "fix"]
d.WIDE_BUILDS, d.WIDE_THREADS = {"author-wide"}, "2"
for d.AGENT in ("claude", "codex"):
    old = f'id = "{d.host_id("repair")}"\nenabled = true\nenv = {{ OLD = "1" }}\n'
    for entry, threads in [(d.author_entry("author-wide", "A", True, "t", d.AGENT, "/h"), "2"),
                           (d.author_entry("author-one", "A", True, "t", d.AGENT, "/h"), "1"), (d.retained_entry(old, "/h"), "1")]:
        env = tomllib.loads(entry)["env"]
        assert env == {"CLAUDE_CONFIG_DIR": "/h/agents", "TAUCETI_CLAUDE_USAGE_CREDENTIALS": "/h/.claude", "LEAN_NUM_THREADS": threads,
                       "TAUCETI_LEAN_PROCESS_THREADS": "1", "TAUCETI_LEAN_SLOTS": f"/h/{d.PLACES_DIR}",
                       "TAUCETI_ROUND_TIMEOUT": "28800"}, env
def stops(call):
    try:
        call()
    except SystemExit:
        return True
for answer in ("", '{"workers": [', "{}"):
    d.host = lambda command: answer
    assert stops(d.worker_status), answer
del os.environ["AGENT_LOGIN_DIR"]
assert stops(lambda: d.login("/h"))
# A line of the log without a time is no time.
assert d.passed_over("+0000\nsome words fix #7: not actionable\n") == {}
# A deploy that the Worker refuses gives the Worker's message and leaves no file of its own on the host.
import pathlib, sys, tempfile
os.environ["AGENT_LOGIN_DIR"] = "agents"
d.ROOT = pathlib.Path(tempfile.mkdtemp())
(d.ROOT / "workers.tsv").write_text("author-a\tA\ton\n")
(d.ROOT / "targets.md").write_text("## A\n- [ ] `one` — t. (needs: none)\n")
ran = []
def refuses(command, data=None):
    ran.append(command)
    if "_targets-inspect" in command:
        sys.exit("refused")
    return '{"workers": []}' if "status" in command else ""
d.host, sys.argv = refuses, ["deploy"]
try:
    d.main()
    raise AssertionError("the deploy went on")
except SystemExit as stop:
    assert stop.code == "refused", stop.code
assert ran[-1] == f"rm -f {d.REMOTE_DIR}/*.new-{os.getpid()}" and not any("apply" in c or " mv " in c for c in ran), ran
EOF

echo "== saving cases"
# `save_unpublished` of tools/keep-workers-running.sh, run on a small checkout with a published commit,
# an unpublished commit, a changed file and a new Lean file.
saving_case() {
  local d="$tmp/saving" g
  rm -rf "$d"; mkdir -p "$d/co/w1/TauCeti" "$d/saved"
  g="git -C $d/co/w1/TauCeti -c user.name=t -c user.email=t@example.org -c commit.gpgsign=false"
  $g init -q -b main && echo one > "$d/co/w1/TauCeti/a.lean" && $g add -A && $g commit -qm one
  $g update-ref refs/remotes/origin/main HEAD
  [ "$1" = clean ] || {
    echo two >> "$d/co/w1/TauCeti/a.lean"; $g commit -qam two
    echo three >> "$d/co/w1/TauCeti/a.lean"; echo new > "$d/co/w1/TauCeti/b.lean"; echo log > "$d/co/w1/TauCeti/x.log"; }
  ( timeout() { shift 3; "$@"; }; now() { echo now; }
    # In the case "nobundle", git makes no bundle in the first run.
    git() { case " $* " in *" bundle create "*) [ ! -e "$d/nobundle" ] || return 1;; esac; command git "$@"; }
    [ "$1" != nobundle ] || touch "$d/nobundle"
    CHECKOUTS="$d/co" SAVED="$d/saved" LOG="$d/log"
    eval "$(sed -n '/^save_unpublished() (/,/^)/p' "$root/tools/keep-workers-running.sh")"
    save_unpublished w1 absent
    echo "first $(find "$d/saved" -name INFO | wc -l | tr -d ' ') $(cat "$d/log" 2>/dev/null)"; rm -f "$d/nobundle"
    save_unpublished w1; echo "variables ${GIT_NO_LAZY_FETCH:-none}" )
  echo "copies $(find "$d/saved" -name INFO | wc -l | tr -d ' ') left $(find "$d/saved" -name '.new.*' | wc -l | tr -d ' ')"
  [ "$1" = clean ] && return 0
  # The copy gives the work back in a clone that has only the published commit.
  $g branch -q published refs/remotes/origin/main
  git clone -q --no-local --single-branch -b published "$d/co/w1/TauCeti" "$d/back" && cd "$d/back" &&
    git fetch -q "$d"/saved/w1/*/commits.bundle HEAD && git checkout -q FETCH_HEAD && git apply "$d"/saved/w1/*/edits.patch &&
    echo "back $(tr '\n' ' ' < a.lean)$(cat b.lean) $(ls x.log 2>/dev/null)|"
  echo "status $($g status --porcelain | tr '\n' ' ')"
}
saving_expect() {
  local out; out=$(saving_case "$2" 2>&1)
  if grep -qF -- "$3" <<< "$out"; then passed=$((passed + 1)); else failed+=("$1"); echo "FAILED: $1"; echo "$out"; fi
}
saving_expect "one copy of unchanged unpublished work" changed "copies 1 left 0"
saving_expect "a copy gives the commit, the change and the new Lean file back" changed "back one two three new |"
saving_expect "saving leaves the checkout and its index as they are" changed "status  M a.lean ?? b.lean ?? x.log"
saving_expect "no copy of published work" clean "copies 0"
saving_expect "no copy without its commits" nobundle "first 0 now could not save"
saving_expect "a later run makes the copy that failed" nobundle "back one two three new |"
saving_expect "the manager does not inherit the variables of git" changed "variables none"

echo "== monitor cases"
# The monitor runs once against stand-ins for GitHub, git and the workers' host. The daily event of the
# prepared state always ends it, so a case reads which other events it prints.
mkdir -p "$tmp/monitor/bin"
cat > "$tmp/monitor/bin/gh" <<'EOF'
#!/bin/bash
# Commits of main, newest first: a new commit, the landings of #999999998 and of a pull request that
# targets.md shows as done, both with an older date than the commit that the state knows, that
# commit, and the landing of #999999997 below it.
case "$*" in
  *search/issues*is:open*) cat "$MONITOR_CASE/opened";;
  "pr list"*) cat "$MONITOR_CASE/prs";;
  "pr view 79 "*) echo '{"state": "CLOSED", "title": "t"}';;
  "pr view"*) echo '{"state": "OPEN", "title": "t"}';;
  *commits?sha=main*) cat "$MONITOR_CASE/commits";;
  *) echo "[]";;
esac
EOF
printf '#!/bin/bash\n' > "$tmp/monitor/bin/git"
cat > "$tmp/monitor/bin/host" <<'EOF'
#!/bin/bash
case "$*" in *fix-*) cat "$MONITOR_CASE/attempts";; *meminfo*) printf 'MemAvailable: 40000000 kB\nShmem: 0 kB\ntmpfs 100 1 99 1%% /tmp\n'; cat "$MONITOR_CASE/slice";; esac
EOF
chmod +x "$tmp/monitor/bin/"*
printf './w1/fix-999999998-abcdef012345:2\n./w2/fix-999999998-000000000000:3\n./w2/fix-999999997-abcdef012345:1\n' > "$tmp/monitor/attempts"
# A small target list, for the cases whose name begins with "list:".
mkdir -p "$tmp/monitor/list/docs/worker-targets"
cat > "$tmp/monitor/list/docs/worker-targets/targets.md" <<'EOF'
## Case
- [x] `done-one` — t. (needs: none; done: #5)
- [~] `flying` — t. (needs: none; in flight: #999999996)
- [ ] `waiter` — t. (needs: `releaser`, `done-one`)
- [ ] `waiter-of-two` — t. (needs: `half`, `outside`)
- [ ] `outside` — t. (needs: none; waits for: `flying`, GitHub #79, and Forgejo #76 and #77 of another contributor)
- [ ] `after-flying` — t. (area: Case; waits for: `releaser-of-a-note`; serves: x)
- [~] `releaser-of-a-note` — t. (needs: none; in flight: #6)
EOF
# monitor_case STATE SLICE OPENED: STATE is JSON in which "@N" stands for the time N seconds ago,
# SLICE is the line that the host prints for the workers' slice, OPENED is yes or no. It prints the
# events, and then the part of the new state on the standstill.
monitor_case() {
  export MONITOR_CASE="$tmp/monitor"
  echo "$2" > "$MONITOR_CASE/slice"
  python3 - "$1" "$3" "$MONITOR_CASE" <<'EOF' || return 1
import json, re, sys, time
state, opened, folder = sys.argv[1:]
now = time.time()
state = json.loads(re.sub(r'"@(\d+)"', lambda m: str(now - int(m.group(1))), state))
state = {"daily": 0, "disk_checked": now, "review_checked": now, "landed_reported": now,
         "main_head": "new", **state}
json.dump(state, open(f"{folder}/state.json", "w"))
done = re.search(r"(?m)^- \[x\] `([^`]+)`", open("docs/worker-targets/targets.md", encoding="utf-8").read()).group(1)
body = f'<!--tauceti-target:v1 {{"focus":"Case","id":"{done}"}}-->'
items = [{"number": 999999999, "body": body}] if opened == "yes" else []
json.dump([{"items": items}], open(f"{folder}/opened", "w"))
lists = open("docs/worker-targets/targets.md", encoding="utf-8").read()
marked = re.search(r"; done: #(\d+)\)", lists).group(1)
json.dump([{"number": int(n), "title": "t", "state": st, "headRefOid": "abcdef0123456789"}
           for n, st in ((999999996, "MERGED"), (999999997, "OPEN"), (999999998, "OPEN"), (marked, "OPEN"))],
          open(f"{folder}/prs", "w"))
main = [("new", "23", 0), ("landing", "20", 999999998), ("marked", "20", marked), ("known", "22", 0), ("old", "21", 999999997)]
json.dump([{"sha": sha, "commit": {"committer": {"date": f"2026-12-22T{hour}:00:00Z"},
            "message": f"t\n\nSource-PR: TauCetiProject/TauCeti#{n}\n{body}"}} for sha, hour, n in main]
          [:1] + [{"sha": "theirs", "commit": {"message": "t\n\nSource-PR: forgejo:https://example.org/T/T@12#77\n"}}]
          + [{"sha": sha, "commit": {"message": f"t\n\nSource-PR: TauCetiProject/TauCeti#{n}\n{body}"}}
             for sha, _, n in main[1:]], open(f"{folder}/commits", "w"))
EOF
  env -u CODEX_THREAD_ID -u RESET_AT -u LANDED_SECONDS -u OPENED_SECONDS -u STALL_SECONDS -u DAY_SECONDS \
    PATH="$MONITOR_CASE/bin:$PATH" HOST_SSH="$MONITOR_CASE/bin/host" MONITOR_STATE="$MONITOR_CASE/state.json" \
    bash -c '[ "${MONITOR_POLLS:-1}" = 1 ] || { "$@" > /dev/null
        python3 -c "import json, sys; s = json.load(open(sys.argv[1])); s[\"daily\"] = 0; json.dump(s, open(sys.argv[1], \"w\"))" "$MONITOR_STATE"; }
      "$@"' - "$root/tools/monitor.sh" ${MONITOR_ARGS:-} || return 1
  python3 -c 'import json, sys; s = json.load(open(sys.argv[1])); print("standstill", bool(s["stall_since"]), s["stall_reported"], "keeps", [x["id"] for x in s["landed"]])' "$MONITOR_CASE/state.json"
}
# monitor_expect NAME prints|omits PATTERN STATE SLICE OPENED
# With MONITOR_POLLS=2 the monitor runs again on the state that its first run left, and only the second
# run is read; MONITOR_ARGS holds the arguments of the monitor.
monitor_expect() {
  local out folder=.
  case "$1" in list:*) folder="$tmp/monitor/list";; esac
  out=$(cd "$folder" && monitor_case "$4" "$5" "$6" 2>&1)
  if [ "$2" = prints ]; then
    expect "$1" accepts "" grep -F -- "$3" <<<"$out"
  else
    expect "$1" accepts "" awk -v p="$3" 'index($0, p) {bad = 1} /^DAILY/ {ran = 1} {print} END {exit bad || !ran}' <<<"$out"
  fi
}
landing='"landed": [{"pr": "1", "commit": "c", "id": "case-item", "partial": false}]'
busy="slice 32212254720 12 3"
still="slice 32212254720 12 0"
monitor_expect "the monitor reports a landing after an hour" prints "LANDED #1 case-item" \
  "{$landing, \"landed_reported\": \"@3700\"}" "$busy" no
monitor_expect "the monitor holds a landing back within the hour" omits "LANDED" \
  "{$landing, \"landed_reported\": \"@1800\"}" "$busy" no
monitor_expect "the monitor reports a landing whose commit is older than the last one read" prints "LANDED #999999998" \
  '{"main_head": "known", "landed_reported": "@3700"}' "$busy" no
monitor_expect "the monitor passes over landings that the list shows or an earlier poll read" omits ", #" \
  '{"main_head": "known", "landed_reported": "@3700"}' "$busy" no
monitor_expect "the monitor holds an opening alone back for four hours" omits "OPENED" \
  '{"landed_reported": "@7200"}' "$busy" yes
monitor_expect "the monitor reports an opening alone after four hours" prints "OPENED #999999999" \
  '{"landed_reported": "@14500"}' "$busy" yes
monitor_expect "the monitor reports an opening together with a landing" prints "; OPENED #999999999" \
  "{$landing, \"landed_reported\": \"@3700\"}" "$busy" yes
monitor_expect "the monitor reports a standstill of the builds after 15 minutes" prints "STALL 12 builds" \
  '{"stall_since": "@960"}' "$still" no
monitor_expect "the monitor does not report a standstill at its first poll" omits "STALL" '{}' "$still" no
monitor_expect "the monitor remembers the first poll of a standstill" prints "standstill True False" '{}' "$still" no
monitor_expect "the monitor reports a standstill once" omits "STALL" \
  '{"stall_since": "@9600", "stall_reported": true}' "$still" no
monitor_expect "a running Lean process ends a standstill" prints "standstill False False" \
  '{"stall_since": "@9600", "stall_reported": true}' "$busy" no
monitor_expect "builds without Lean below the memory limit are no standstill" omits "STALL" \
  '{"stall_since": "@960"}' "slice 21474836480 12 0" no
monitor_expect "one build without Lean is no standstill" omits "STALL" \
  '{"stall_since": "@960"}' "slice 32212254720 1 0" no
monitor_expect "a poll that cannot read the slice keeps a standstill" prints "standstill True False" \
  '{"stall_since": "@960"}' "" no
of() { echo "\"landed\": [{\"pr\": \"1\", \"commit\": \"c\", \"id\": \"$1\", \"partial\": $2${3:-}}]"; }
monitor_expect "list: a landing that releases an item is reported at once" prints "LANDED #1 releaser" \
  "{$(of releaser false), \"landed_reported\": \"@60\"}" "$busy" no
monitor_expect "list: a landing that leaves its item waiting is held back" omits "LANDED" \
  "{$(of half false ', "commit": "", "id": "half"}, {"pr": "999999996", "id": "flying", "partial": false, "told": "@60"'), \"landed_reported\": \"@60\"}" "$busy" no
monitor_expect "list: a partial landing is reported at once" prints "LANDED #1 half (partial)" \
  "{$(of half true), \"landed_reported\": \"@60\"}" "$busy" no
monitor_expect "list: a reported landing that is not marked is reported again" prints "still not marked" \
  "{$(of waiter false ', "told": "@3700"'), \"landed_reported\": \"@3700\"}" "$busy" no
monitor_expect "list: a reported landing waits an hour for its mark" omits "LANDED" \
  "{$(of releaser false ', "told": "@600"}, {"pr": "999999996", "id": "flying", "partial": false, "told": "@600"'), \"landed_reported\": \"@3700\"}" "$busy" no
MONITOR_POLLS=2 monitor_expect "list: the poll after a report is silent" omits "LANDED" \
  "{$(of releaser-of-a-note false), \"landed_reported\": \"@60\"}" "$busy" no
MONITOR_POLLS=2 monitor_expect "list: the poll after a report keeps the landing" prints "'releaser-of-a-note'" \
  "{$(of releaser-of-a-note false), \"landed_reported\": \"@60\"}" "$busy" no
monitor_expect "list: a landing that a note waits for is reported at once" prints "LANDED #1 releaser-of-a-note" \
  "{$(of releaser-of-a-note false), \"landed_reported\": \"@60\"}" "$busy" no
monitor_expect "list: a landing that completes an earlier one is reported at once" prints "LANDED #2 outside" \
  '{"landed_reported": "@60", "landed": [{"pr": "1", "id": "half", "partial": false, "told": "@60"}, {"pr": "2", "id": "outside", "partial": false}]}' "$busy" no
monitor_expect "list: a pull request that a note waits for was closed" prints "WAITED GitHub #79 CLOSED" '{}' "$busy" no
monitor_expect "list: a closed pull request is reported once" omits "GitHub #79" '{"watched": {"GitHub #79": "CLOSED"}}' "$busy" no
MONITOR_ARGS=forgejo#77 monitor_expect "the monitor reports a watched landing from Forgejo" prints "the watched list waits" \
  '{"main_head": "known"}' "$busy" no
monitor_expect "list: an item in flight whose pull request is closed as merged has landed" prints "#999999996 flying (closed as merged" \
  '{"landed_reported": "@3700"}' "$busy" no
monitor_expect "list: a landing of another contributor that a note waits for" prints "WAITED Forgejo #77" \
  '{"main_head": "known"}' "$busy" no
monitor_expect "the monitor passes over a landing of others that nothing waits for" omits "WAITED" \
  '{"main_head": "known"}' "$busy" no
monitor_expect "the monitor reports the second repair round at the present head" prints "ATTEMPTS #999999998: w1 has started 2" \
  '{}' "$busy" no
monitor_expect "the monitor passes over repair rounds at an earlier head" omits ": w2" '{}' "$busy" no
monitor_expect "the monitor reports a repair round once" omits "ATTEMPTS" \
  '{"attempts": [["w1", "999999998", "abcdef012345", "2"]]}' "$busy" no
monitor_expect "the monitor reports killed processes" prints "KILL 3 processes" '{"kills": 4}' "$busy"$'\nkills 7' no
MONITOR_POLLS=2 monitor_expect "the monitor remembers the kills" omits "KILL" '{"kills": 4}' "$busy"$'\nkills 7' no
MONITOR_POLLS=2 monitor_expect "the monitor remembers the repair rounds" omits "ATTEMPTS" '{}' "$busy" no
monitor_expect "the monitor reports kills of a new slice" prints "KILL 7 processes" '{"kills": 50}' "$busy"$'\nkills 7' no
monitor_expect "the monitor passes over kills that it knows" omits "KILL" '{"kills": 7}' "$busy"$'\nkills 7' no

echo "== search cases"
search=("python3" "$root/tools/search-decls.py")
"${search[@]}" name tensorPowMapIso >/dev/null 2>&1 ||
  expect "the search index builds" accepts "" "${search[@]}" build
mkdir -p "$tmp/index"
sed -E 's/("TauCeti": ")[0-9a-f]+/\10000000000000000000000000000000000000000/' .lake/search-index/meta.json >"$tmp/index/meta.json"
expect "the search refuses an index built at another pin" rejects "Rebuild it: python3 tools/search-decls.py build" \
  "${search[@]}" --index "$tmp/index" name tensorPowMapIso refl
expect "the search finds a declaration by the words of its name" accepts "" \
  bash -c '"$@" name tensorPowMapIso refl | head -1 | grep -qE "^[0-9.]+  TauCeti\.tensorPowMapIso_refl "' _ "${search[@]}"
expect "the search finds a structure field that Lean generates by its statement" accepts "" \
  bash -c '"$@" sig "[NatTrans.IsMonoidal τ] : ε F ≫ τ.app (𝟙_ C) = ε G" | grep -qE "^[0-9.]+  CategoryTheory\.NatTrans\.IsMonoidal\.unit "' _ "${search[@]}"
expect "the search reads a statement about isomorphisms as one about morphisms" accepts "" \
  bash -c '"$@" sig "F.mapIso (λ_ M) ≪≫ φ = ((μIso F (𝟙_ C) M).symm ≪≫ ((εIso F).symm ⊗ᵢ φ)) ≪≫ λ_ L" |
    grep -qE "^[0-9.]+  CategoryTheory\.Functor\.OplaxMonoidal\.δ_comp_η_tensorHom_comp_leftUnitor_hom "' _ "${search[@]}"
expect "the search finds an alias" accepts "" \
  bash -c '"$@" name IncompRel trans antisymmRel | head -1 | grep -qE "^[0-9.]+  IncompRel\.trans_antisymmRel "' _ "${search[@]}"

echo
if [ ${#failed[@]} -eq 0 ]; then
  echo "All $passed cases pass."
else
  echo "${#failed[@]} cases fail: ${failed[*]}"
  exit 1
fi
