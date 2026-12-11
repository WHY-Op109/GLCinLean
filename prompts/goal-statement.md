# The first goal: the statement

**The goal.** The faithful formalisation of the definitions: every placeholder of the statement is replaced by a real definition, and the done check (`prompts/rules-builds.md`) passes. The proof of the main theorem waits for the second goal.

## The statement

- The only `sorry` is the proof of the main theorem. Everything the statement uses (definitions, instances, lemmas, well-definedness) is fully proved. The conjecture is stated through the characterisation of `𝕃_G`: a functor with the two properties of [GLC1] Cor. 1.6.5 exists, and every such functor is an equivalence. The second property is stated with the Hecke action of `Rep(Ǧ)_Ran`, which needs no action of `QCoh(LS_Ǧ)`. By [GLC1] Thm. 1.2.4 it is the paper's property in an equivalent form for the underlying functors of ∞-categories.
- A checker checks every new or changed definition, planned or helper, with `prompts/task-check.md`. A *mismatch* or *unsure* verdict is handled as `prompts/task-change.md` says.

## Placeholders

- An object not defined yet is a placeholder: an `opaque`, a definition built over one, or a definition whose value is an arbitrary choice (`Classical.choice`, `Classical.ofNonempty` and the like), marked `@[placeholder]` (`GLCinLean/Placeholder.lean`); an instance on a placeholder is written by hand with the tag, not made by `deriving`. Its doc comment follows `prompts/rules-lean.md`. The declaration check (`tools/check-declarations.lean`) enforces these rules. Placeholders live only in the statement, never in the library or in code meant for Tau Ceti: library code must be real mathematics, or a gap would hide below the statement.
- A placeholder is replaced only when every node below it is proved and none of them is a placeholder (`lake exe tracker show <id>`), and together with the examples of the plan that rule out a trivial reading.
- The plan holds these examples as nodes, in `plans/GLCinLean/GeometricLanglands/Examples/`: for each property that the statement uses, a concrete case where it holds and one where it fails, over ℂ and on named objects, with no hypotheses; the examples of a property that a Tau Ceti roadmap defines are nodes here too; and for the statement, a concrete setting in which its two categories are nonzero, so that it is not true for a trivial reason. When the session merges such an example, it adds its name to `statementExamples` in `tools/check-declarations.lean`, which checks that each one stays a theorem without hypotheses.
- The tracker counts a placeholder as proved, since it has no `sorry`. `tools/check.sh` prints the number of placeholders left, the declarations with the tag `placeholder`.
