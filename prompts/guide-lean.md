# Guidance for Lean

## Doc comments and comments

Follow Mathlib's [documentation style](https://mathlib.org/contribute/doc.html), and:
- every definition has a doc comment;
- mathematics is written in plain text with Unicode symbols, and LaTeX (`$ … $` inline, `$$ … $$` displayed) only for a formula that plain text cannot show clearly; Lean names are in backticks;
- a doc comment that uses a paper cites its bracketed key of `docs/references.bib` and the paper's own numbering (section, theorem, printed equation number), and gives the persistent identifier of `docs/references.bib` in backticks, either at the doc comment's first citation of the paper or, in a module doc comment, in its section "References": the arXiv number with its version (`arXiv:1608.00284v7`), a DOI (`doi:10.1007/…`), a zbMATH number, or for an author's draft its URL and date. A module doc comment that cites papers ends with a section "References" that covers every key it cites, one item per key: `* [Key] Authors, *Title*, identifier.` A citation never names a file of this project, such as a TeX file of `references/papers/` and its line, or a TeX label; `tools/tex-locator.awk` gives the paper's number for a TeX line, and `tools/check-repo.py` refuses such paths;
- a doc comment states the mathematics so that it matches the Lean code exactly: every hypothesis, including type classes with mathematical content, the same strength of conclusion, the same order of quantifiers, and the same degenerate cases;
- each difference from the paper is recorded in the declaration's doc comment, with its kind (correction, reading, restriction, reformulation or generalization) and the reason. The module doc comment of the root file `GLCinLean.lean` lists, one item each, every difference that affects the statement, including those in the library definitions that the statement uses;
- the doc comment of a placeholder states the object it stands for;
- doc comments and comments describe the code as it is: no status text, work history, or mention of agents, sessions, the plan or reviews.

## Lean code

- Follow Mathlib's [style guide](https://mathlib.org/contribute/style.html) and [naming conventions](https://mathlib.org/contribute/naming.html). The `Authors:` line names the contributors and the AI models, as Tau Ceti does.
- No warnings, apart from the `sorry` that the current goal allows (`prompts/goal-statement.md`); the done check fails on any other.
- The library uses no command that changes how Lean reads or checks the code. The done check rejects them (step "source"): `FORBIDDEN` in `tools/check-repo.py` lists them with their reasons, and `NOTATION` with `LOGICAL` rejects a notation for a logical symbol. `GLCinLean/Placeholder.lean` may use `initialize` to register its attributes (`SOURCE_ALLOWED`). The files of `GLCinLean/Statement/` declare no notation or macro at all, so that their text means what it says. A test is an `example` or a theorem; a proof that needs more time is split, and a file near the length limit is split.
- Read every statement adversarially: check quantifiers, the direction of implications and degenerate cases (empty, zero). In the statement and in every definition it reaches, never move a conclusion into a hypothesis or a structure field, use a `True`-like stand-in, add a hypothesis that the paper does not have, replace an object by a simpler stand-in, narrow the domain, or weaken a statement to make it provable or to remove a placeholder: each of these makes the statement weaker than the paper's. A lemma used in a proof may be weaker than the paper's, as long as it still proves what it is used for.
- A new `Prop`-valued definition gets two examples on concrete objects that are not degenerate: one where it holds and one where it fails. Together they show that it is neither always true nor always false.
- Use the natural generality: the weakest assumptions and the weakest structure the mathematics needs, the general result first and special cases from it. No unused or over-strong hypotheses or instances, and no abstraction that nothing uses.
- Give each definition the API that lets other files use it without unfolding it, including its universal property where it has one. Bundle a named concept instead of repeating its assumptions, and instantiate the Mathlib structures that emerge (module, ring, topology).
- Give each new definition examples or test lemmas that show it behaves as expected.
- Put each declaration in its canonical home, in subject folders as in Mathlib: one concept per file, at most 998 lines (the linter warns from 999), with minimal imports (never `import Mathlib`).
- Prefer robust automation (`simp`, `grind`, `omega`) to long rewrite chains, and split long proofs into lemmas.
- A theorem's name spells its conclusion. Never name a declaration after its source; the source goes in the doc comment.
- A rename updates every use in the same commit: every file in which `git grep <old name>` finds it, including the ids in `plans/`. For the main theorem, these include `tools/check-declarations.lean`, `tools/test-checks.sh` and `formalization.yaml`.
- Code meant for Tau Ceti also meets [Tau Ceti Review's rubrics](https://github.com/TauCetiProject/TauCetiReview/tree/main/rubrics).

## Errors found in papers

- An error or a gap found in a paper, and a claim that is given up as too hard, is recorded in the module doc comment of the root file `GLCinLean.lean`, under "Errors and gaps found in the sources" or "Not formalized". Its node is marked `wrong` as `prompts/guide-plan.md` says.
- An entry under "Errors and gaps found in the sources" has this form. Its first line gives the paper's key and number (the paper's identifier is in the section "References" of that module doc comment), the kind of the problem (a false claim, a missing proof or a misprint), and what the paper claims. Below it come these items, each only when it has content:
  - "Problem": why the claim is false, or what is missing;
  - "Counterexample": the smallest case where a false claim fails;
  - "Lean counterexample": the theorem that proves it, or, until it is written, its plan node;
  - "Repair": what this project uses instead, and the declaration it concerns once that exists.
- Every false claim in a paper that the plan uses gets a Lean counterexample, planned as a node of this project in the module `GLCinLean.Counterexamples.<key of the paper>`, with `deps` on the objects it needs (`prompts/guide-plan.md`). This holds also when a Tau Ceti roadmap covers the definition the claim concerns: the counterexample is a theorem about that definition, not a copy of it, and its tag and check are here. When the objects of the full claim are far off, a counterexample to the step that fails comes first, with objects that exist: it proves the standing hypotheses of the paper and those that the step uses, and its doc comment says which step it refutes. The counterexample to the full claim proves all of them.
- A Lean counterexample is one theorem with no hypotheses, tagged `@[counterexample]` (`GLCinLean/Placeholder.lean`), on a concrete object. It proves every hypothesis of the paper's claim, the implicit ones included, and the negation of the claim's conclusion. It uses no junk value, such as `Module.finrank` = 0 for a space that is not finite-dimensional, and no empty input (an empty type, the zero object), unless the claim is about that input. The repaired statement sits next to it: as a theorem when its objects exist, and otherwise stated in words in the doc comment, while the error entry names its plan node. The declaration check rejects a tagged theorem with hypotheses, or one whose proof uses a lemma of its list of junk values.
