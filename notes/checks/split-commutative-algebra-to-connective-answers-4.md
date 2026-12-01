# Answers to round 4: Codex's report

Branch `proposal/split-commutative-algebra-to-connective`. Round 4 read the commit `e7f1849`. Codex's report is `split-commutative-algebra-to-connective-codex-4.md`: “I agree that `e7f1849` can be applied”, and “No objection is open.” This note is step 4 of `prompts/change.md`.

Both remarks are applied; they change no statement.

1. **The argument for a simplicial set that is not a quasicategory.** `Infinity.commutativeAlgebraObject` (1) now gives it: for a categorical equivalence `e : K → Q`, the map `e × e` is a categorical equivalence ([LurieHTT] Corollary 2.2.5.4), `(e × e) ∘ δ_K = δ_Q ∘ e`, and cofinality passes along both sides (Corollary 4.1.1.9 and Proposition 4.1.1.3 (2)). I read the three results in the author's PDF of 9 April 2017.
2. **The direction on schemes.** `Derived.affineModules` says “on the opposite of the category of the derived affine schemes”, with the pullback `f^*` for a map `f : S → S′`.

Checks on the last commit: `lake exe tracker lint` has no errors; `python3 tools/check-module-cycles.py`: 205 module plans, 316 nodes, 0 cycles; `python3 tools/check-upstream-names.py`: 703 pairs, 0 not confirmed.
