/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5
-/
import GLCinLean

/-!
# Axiom check of every declaration of `GLCinLean`

Run with `lake env lean tools/check-axioms.lean` after building; `tools/check.sh` runs it. For each
declaration of a module under `GLCinLean`, it collects the axioms that the declaration depends on.
It fails when a declaration depends on an axiom other than `propext`, `Classical.choice` and
`Quot.sound`. The one exception is `sorryAx` in the main theorem, whose proof the first goal leaves
open.
-/

open Lean Elab Command

namespace GLCinLeanAxiomCheck

/-- The axioms that every declaration may depend on. -/
def allowedAxioms : NameSet :=
  NameSet.empty |>.insert ``propext |>.insert ``Classical.choice |>.insert ``Quot.sound

/-- The main theorem: the only declaration that may depend on `sorryAx`. -/
def mainTheorem : Name :=
  `GLCinLean.Statement.exists_isLanglandsFunctor_and_forall_isLanglandsFunctor_imp_isEquivalence

/-- The axioms that the constant `c` depends on, through its type and its value, with the results
for the constants already visited kept in the state. A constant in progress counts as having no
axiom, which ends a cycle of unsafe definitions. -/
partial def axiomsOf (env : Environment) (c : Name) : StateM (Std.HashMap Name NameSet) NameSet := do
  if let some s := (← get).get? c then return s
  modify (·.insert c {})
  let some ci := env.find? c | return {}
  let mut acc : NameSet := {}
  if ci matches .axiomInfo _ then acc := acc.insert c
  for d in ci.getUsedConstantsAsSet do
    let s ← axiomsOf env d
    acc := s.foldl (fun t a => t.insert a) acc
  modify (·.insert c acc)
  return acc

/-- Whether the constant `c` belongs to a module under `GLCinLean`. -/
def isProjectConstant (env : Environment) (c : Name) : Bool :=
  match env.getModuleIdxFor? c with
  | some i => (`GLCinLean).isPrefixOf env.header.moduleNames[i.toNat]!
  | none => false

run_cmd do
  let env ← getEnv
  let names := env.constants.map₁.toList.filterMap fun (c, _) =>
    if isProjectConstant env c then some c else none
  let mut memo : Std.HashMap Name NameSet := {}
  let mut bad : Array String := #[]
  for c in names do
    let (s, m) := (axiomsOf env c).run memo
    memo := m
    let extra := s.foldl (fun t a =>
      if allowedAxioms.contains a || (c == mainTheorem && a == ``sorryAx) then t else t.push a) #[]
    unless extra.isEmpty do
      bad := bad.push s!"{c}: {extra.toList}"
  unless (memo.get? mainTheorem).isSome do
    throwError "the main theorem {mainTheorem} was not found"
  if bad.isEmpty then
    logInfo m!"axiom check: {names.length} declarations of GLCinLean, each within \
      propext, Classical.choice and Quot.sound (and sorryAx for the main theorem)"
  else
    throwError m!"axiom check: {bad.size} declarations use other axioms:\n\
      {String.intercalate "\n" bad.toList}"

end GLCinLeanAxiomCheck
