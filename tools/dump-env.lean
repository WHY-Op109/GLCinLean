import GLCinLean

/-!
# The declarations that Lean generates in Mathlib and Tau Ceti

`tools/search-decls.py build` runs a copy of this file in which the import of `GLCinLean` is
replaced by the Mathlib and Tau Ceti modules that the files of GLCinLean import, so that only those
need to be built; the declarations are the same. Run directly with
`lake env lean tools/dump-env.lean`, it needs GLCinLean built. It prints, one per line and separated
by tabs, the name, kind, module, line and type of each declaration of the modules `Mathlib.*` and
`TauCeti.*` that `GLCinLean` imports, leaving out internal, private and deprecated names and the
recursors and other auxiliary constants. When the environment variable `SEARCH_DECLS_SKIP` names a
file of names, one per line, it leaves out those names too: `search-decls.py` passes the names that
it read from the source text, so that what is left are the names that the source text does not show
(structure fields, constructors, `to_additive` and `simps` lemmas, `ext_iff` and the like, and the
names of anonymous instances).
-/

open Lean Meta
-- The scoped notations of these namespaces (`≫`, `⊗`, `𝟙_`, `λ_`, `ε`, `δ`, …) print as in the source.
open CategoryTheory MonoidalCategory BraidedCategory Functor.LaxMonoidal Functor.OplaxMonoidal Limits
  Topology Filter Pointwise TensorProduct AlgebraicGeometry

/-- The last components of auxiliary names that a search does not need. -/
def dumpEnvSkipSuffixes : List String :=
  ["injEq", "inj", "sizeOf_spec", "ctorIdx", "noConfusionType", "toCtorIdx", "eq_def", "below",
    "brecOn", "binductionOn", "recOn", "casesOn", "rec", "ibelow", "ctorElim", "ctorElimType"]

#eval show MetaM Unit from do
  let env ← getEnv
  let mut skip : Std.HashSet String := {}
  if let some f ← IO.getEnv "SEARCH_DECLS_SKIP" then
    for l in ← IO.FS.lines f do skip := skip.insert l
  -- `#eval` holds what it prints until the end; writing to the file descriptor streams it.
  let out ← IO.FS.Handle.mk "/dev/stdout" .write
  for i in [0:env.header.moduleNames.size] do
    let mod := env.header.moduleNames[i]!
    unless (`Mathlib).isPrefixOf mod || (`TauCeti).isPrefixOf mod do continue
    for c in env.header.moduleData[i]!.constants do
      let n := c.name
      let s := n.toString (escape := false)
      if n.isInternalDetail || isPrivateName n || skip.contains s || isAuxRecursor env n ||
        isNoConfusion env n || isMatcherCore env n || Linter.isDeprecated env n ||
        dumpEnvSkipSuffixes.contains (n.lastComponentAsString) then continue
      let kind := if env.isProjectionFn n then "field" else match c with
        | .thmInfo _ => "theorem"
        | .ctorInfo _ => "constructor"
        | .inductInfo _ => if isClass env n then "class" else
            if isStructure env n then "structure" else "inductive"
        | .defnInfo _ => if isInstanceCore env n then "instance" else "def"
        | .axiomInfo _ => "axiom"
        | .opaqueInfo _ => "opaque"
        | _ => ""
      if kind == "" then continue
      let line := match (← findDeclarationRanges? n) <|> (← findDeclarationRanges? n.getPrefix) with
        | some r => r.range.pos.line
        | none => 0
      let ty ← try pure (((← ppExpr c.type).pretty 100000).replace "\n" " ") catch _ => pure ""
      out.putStrLn s!"{s}\t{kind}\t{mod}\t{line}\t{ty}"
