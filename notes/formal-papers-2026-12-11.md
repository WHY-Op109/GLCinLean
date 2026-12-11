# What formal-papers suggests for this project, 2026-12-11

A comparison of `google-deepmind/formal-papers` (commit `6fbdced`: `AGENTS.md`, `.agents/skills/formalize/SKILL.md`, `CONTRIBUTING.md`, the library file `PaperLib/AlgebraicGeometry/DerivedSheaves/Quasicoherent/Counterexample.lean`, and the "Formalization Notes" of `formal-papers-2026` packages `arxiv/2607.03450` and `arxiv/2605.25227`) with the rules and tools here. Each proposal waits for the owner's decision. Delete this file when every proposal is decided and the accepted ones are applied.

## How formal-papers handles errors and counterexamples

- Every discrepancy in a source gets a Lean counterexample and a sharp repair, both proved under the standard axioms. The counterexample keeps every standing hypothesis of the source, implicit ones included (for example integrability and total mass 1 of a density); it uses no junk value (`Real.log 0 = 0`) and no vacuous input (`[]`, `∅`, `0`).
- A counterexample file of the library has a general negation (for every local domain with a nonzero non-unit), a case with no hypotheses left (ℤ localized at 2), and a named witness declaration.
- The record of each error has the items "Source location" (TeX file and line), "Note" (why the claim fails), "Lean counterexample" (the declaration and its file) and "Formalization" (the repaired statement and its Lean name). It is written collegially, not as a separate refutation section.

## Proposals

1. **Counterexamples become planned work.** Today `prompts/rules-lean.md` has one sentence ("once the objects it needs exist"), and no plan node, role or check acts on it.
   - Each false claim in a paper that the plan uses gets a node in `plans/`, in a `Counterexample.lean` next to the definition it concerns, with `deps` on the objects it needs; `lake exe tracker ready` shows when it can be written. A writer writes it, a checker checks it, and the session gives it out in the same cycle as that definition.
   - Its form: the negation of the paper's claim with every standing hypothesis kept; a case with no hypotheses left; the repaired statement, proved or planned. No junk value and no vacuous input.
   - When the full objects are far off, first a counterexample to the failing step with the objects that exist, saying what it refutes: for [GLys] §7.1.3, the constant functor with a two-element value does not send Spec(A × B) to the product of its values; for [CompactGeneration], in the derived category of a field Hom(k, k[1]) = 0 while k[1] ≠ 0.
   - The scope widens from "a false claim on which a definition of the statement depends" to every false claim in a paper that the plan uses.
   - The entry form in `prompts/rules-lean.md` gains "Source location" (the TeX file and line, from `tools/tex-locator.awk`) and "Lean counterexample" (the declaration).
   - `prompts/task-check.md`: for a counterexample, the hypotheses kept, no junk value and no vacuous input, the repair proved or planned; for a new error entry, a check against the TeX lines.
2. **The search tool works.** No `ripgrep` executable is installed on the session's Mac, so the Lean server's `lean_local_search` fails for Claude and Codex. Install it (`brew install ripgrep`). Fix the bug of `tools/read-lean.py` (`notes/review-2026-12-11.md`, A9).
3. **Duplicates are looked for when the pin moves.** In `prompts/task-start.md` ("The pin"), after a move, the searcher compares the library's declarations with the new upstream; `prompts/task-audit.md` asks "Which declaration written here do Mathlib or Tau Ceti now have?". The review of 2026-12-11 found seven duplicates that no step caught.
4. **The axioms of `formalization.yaml` are checked.** `tools/check.sh` compares `status.axioms` and the axioms of the main result with the result of the axiom check (formal-papers writes them from the built files).
5. **A map from the paper to the Lean code.** `alignment.statements` of `formalization.yaml` names, for each item of [GLC1] that the statement uses, the declaration that formalizes it; the `source` fields of the plan hold the data.
6. **More failure modes are named** in `prompts/rules-lean.md`: invented hypotheses, stand-in objects, narrowed domains, and a toy stand-in for a component that the proof depends on. A new structure that bundles hypotheses gets an example that inhabits it non-trivially.

Not adopted, as decided before: published theorems taken as axioms, library work that never sees the paper, and skills.
