# Check

**Goal.** Judge independently whether one change means what the papers say and follows the rules of `AGENTS.md`, `prompts/rules-lean.md` and `prompts/goal-statement.md`. Return only the report.

**Scope.** The commit or branch that the session names. In it: new or changed definitions (planned ones and helpers), the statement of the main theorem, theorems that serve as evidence for a definition (examples, characterisations, independence of a choice), upstream declarations that replace plan nodes, and changed plan nodes.

**Done when** the report has, with the exact lines of the Lean code or the plan node and of the paper:
- every *mismatch* and *unsure* at the top;
- each breach of "Sources of code" and "Writing" in `AGENTS.md` and of `prompts/rules-lean.md`, with, for each new declaration, the result of `python3 tools/search-decls.py sig` on its statement: an upstream declaration that already states it is a breach;
- a verdict for each item: *agree*, *same object, different presentation*, *mismatch* or *unsure*;
- for each Lean item, a verdict that rests on a blind reading (below), and then a check that its doc comment matches the code;
- for each definition that is not an `opaque`: whether a degenerate case (the zero category, an empty type, a trivial group) satisfies it and makes the main theorem empty or easy, and which example rules that case out;
- for each definition: whether it relies on a junk value of a total function, such as `Module.finrank` = 0 for a space that is not finite-dimensional, subtraction on ℕ that stops at 0, division by zero = 0, or an arbitrary choice by `Classical.choose`, where the paper means something else;
- for a Lean counterexample (`@[counterexample]`): whether it proves every hypothesis of the paper's claim, the implicit ones included, on a concrete object, refutes the claim's conclusion as the paper states it, avoids junk values and empty inputs, and has its repaired statement next to it; and whether the error entry in `GLCinLean.lean` names it;
- for a new or changed entry under "Errors and gaps found in the sources": whether its "Source location" is the line of the claim in the TeX, and whether the entry states the claim, its kind and the problem as the TeX has them;
- for a `Prop`-valued definition: whether its examples show it holding and failing on objects that are not degenerate;
- for each field that the change adds or changes among those of the line `prop-fields` of `lake env lean tools/check-declarations.lean` (the conditions, with values in `Prop`, of the structures of this library and of Tau Ceti that the statement uses): whether it says what the paper says, or, for a condition that no paper of `docs/references.bib` states, what the standard definition says;
- for a replaced placeholder: whether its instances `[CharZero k] [IsAlgClosed k]` are needed and enough, and whether a compiled example shows that the hypotheses of the statement can hold together (for `Setting k`, `Examples.exists_setting_rank_pos` once `RootDatumDuality` is replaced).

**Blind reading.** A blind reader gets only the Lean text of the items, without doc comments, inside its instructions, and opens no file. With each item it also gets the output of `#check @decl` and `#print decl` with `set_option pp.universes true`: they show the full names, the implicit and instance arguments and the universe levels that the source can hide. For a definition below them that is from Mathlib or Tau Ceti, or that was checked and has not changed, it gets the signature and the doc comment, and the body when these do not settle the meaning. It writes in plain mathematics what each object is, its hypotheses and quantifiers, and which parts are placeholders. Compare this reading with the paper's TeX. If you cannot start a blind reader, the session starts it and passes you its reading.

**Sources.** The `source` field of each plan node, `lake exe tracker show`, and `docs/papers.md`.

**The report.** The session commits it as `notes/checks/<short commit>.md` when it has a *mismatch* or *unsure*, or when the change is big. Otherwise it puts the summary in its commit message.
