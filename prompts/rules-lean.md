# Rules for Lean

## Doc comments and comments

Follow Mathlib's [documentation style](https://mathlib.org/contribute/doc.html), and:
- every definition has a doc comment;
- mathematics is written in plain text with Unicode symbols, and LaTeX (`$ … $` inline, `$$ … $$` displayed) only for a formula that plain text cannot show clearly; Lean names are in backticks;
- a doc comment that uses a paper cites its bracketed key of `docs/references.bib` and the paper's own numbering;
- a doc comment states the mathematics so that it matches the Lean code exactly: every hypothesis, including type classes with mathematical content, the same strength of conclusion, the same order of quantifiers, and the same degenerate cases;
- each difference from the paper is recorded in the declaration's doc comment, with its kind (correction, reading, restriction, reformulation or generalization) and the reason. The module doc comment of the root file `GLCinLean.lean` lists, one item each, every difference that affects the statement, including those in the library definitions that the statement uses;
- the doc comment of a placeholder states the object it stands for;
- doc comments and comments describe the code as it is: no status text, work history, or mention of agents, sessions, the plan or reviews.

## Lean code

- Follow Mathlib's [style guide](https://mathlib.org/contribute/style.html) and [naming conventions](https://mathlib.org/contribute/naming.html). The `Authors:` line names the contributors and the AI models, as Tau Ceti does.
- No warnings, apart from the `sorry` that the current goal allows (`prompts/goal-statement.md`).
- Read every statement adversarially: check quantifiers, the direction of implications and degenerate cases (empty, zero). In the statement and in every definition it reaches, never move a conclusion into a hypothesis or a structure field, use a `True`-like stand-in, or weaken a statement to make it provable or to remove a placeholder: each of these makes the statement weaker than the paper's. A lemma used in a proof may be weaker than the paper's, as long as it still proves what it is used for. A new `Prop`-valued definition needs a theorem that uses it or an example where it holds non-trivially.
- Use the natural generality: the weakest assumptions and the weakest structure the mathematics needs, the general result first and special cases from it. No unused or over-strong hypotheses or instances, and no abstraction that nothing uses.
- Give each definition the API that lets other files use it without unfolding it, including its universal property where it has one. Bundle a named concept instead of repeating its assumptions, and instantiate the Mathlib structures that emerge (module, ring, topology).
- Give each new definition examples or test lemmas that show it behaves as expected.
- Put each declaration in its canonical home, in subject folders as in Mathlib: one concept per file, under 1,000 lines, with minimal imports (never `import Mathlib`).
- Prefer robust automation (`simp`, `grind`, `omega`) to long rewrite chains, and split long proofs into lemmas.
- A theorem's name spells its conclusion. Never name a declaration after its source; the source goes in the doc comment.
- A rename updates every use in the same commit, including the ids in `plans/`, the text in `docs/` and `prompts/`, and the name of the main theorem in `tools/check-axioms.lean`.
- Code meant for Tau Ceti also meets [Tau Ceti Review's rubrics](https://github.com/TauCetiProject/TauCetiReview/tree/main/rubrics).

## Errors found in papers

- An error or a gap found in a paper, and a claim that is given up as too hard, is recorded in the module doc comment of the root file `GLCinLean.lean`: under "Differences from the sources" or "Not formalized", with the paper's key and number, what is wrong or missing, and the declaration it concerns once that exists. Its node is marked `wrong` as `prompts/rules-plan.md` says.
