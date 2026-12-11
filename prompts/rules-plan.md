# The plan

- The plan is in `plans/`, in the format of the tracker (`tools/tracker`, a git submodule; read `tools/tracker/README.md` before touching the plan, and `plans/README.md` for the layout and the fields of the nodes). `lake exe tracker lint` checks the plan against the code.
- The plan says what to formalise: `lake exe tracker ready` lists the modules that can be written now, and `lake exe tracker show <module>` shows the plan of one. A module under `GLCinLean.` is written here. A module under `Roadmap.<area>.` is a target of the Tau Ceti workers. The nodes under "Held" in `STATUS.md` and the main theorem's module are left alone.
- Once a declaration exists, the Lean code and its doc comment are the truth.
- `plans-proof/` holds the nodes that only the proof of the main theorem needs (`plans-proof/README.md`). The tracker does not read it, and no node in `plans/` depends on it.
- Correct the nodes needed for the current work: the nodes that are about to be written and the nodes these use. Leave the other nodes until the work reaches them.
- A node of `plans/Roadmap/` is deleted only when its declaration is at the pin, its interface is checked, and a checker has checked its meaning. In the same commit, the nodes that used it name the upstream declaration and its module in their `desc`.
- A node found false or unprovable as stated is marked `wrong`, with the reason (`tools/tracker/README.md`). Changing its claim is a big change (`prompts/task-change.md`).
- A Lean counterexample to a false claim of a paper is a node of kind `theorem` in the module `GLCinLean.Counterexamples.<key of the paper>` (`prompts/rules-lean.md`, "Errors found in papers"). Its `desc` states the claim it refutes, the concrete object, and the repaired statement; its `source` is the claim's locator.
- Before a commit that changes the plan or adds a module, `lake exe tracker lint` has no errors and `python3 tools/check-module-cycles.py` finds no cycle; `tools/check.sh` runs both.
