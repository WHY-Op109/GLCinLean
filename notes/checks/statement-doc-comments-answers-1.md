# Answers of the planner, round 1

Branch `change/statement-doc-comments`. The reports answered: the Codex report `notes/checks/statement-doc-comments-codex-1.md` (1 open objection) and the checker's report on commit `e686dee` (no *mismatch*, no *unsure*, 2 nits). The fixes are in one commit together with this file. They change doc comments and one row of `docs/papers.md`; no Lean code changes. `tools/check.sh` passes on the commit (28 placeholders, as before).

TeX paths are relative to `references/papers/`. Section numbers are from `tools/tex-locator.awk`.

## Codex, objection 1: the stack of the vacuum Poincaré object — right, fixed

The objection is right. `Poinc_{G,!}^{Vac,glob}` is an object of Dmod_½(Bun_G), not of Bun_{N,ρ(ω_X)}:

- [GLC2] §9.6.4, `2405.03648v3/src/Loc.tex:10637–10641`: "Let Poinc^{Vac,glob}_{G,!} ∈ Dmod_½(Bun_G) be the object 𝔭_! ∘ (χ^glob)^*(exp)."
- [GLC2] §9.6.1, `Loc.tex:10592–10601`: 𝔭 : Bun_{N,ρ(ω_X)} → Bun_G, and 𝔭^! : Dmod_½(Bun_G) → Dmod(Bun_{N,ρ(ω_X)}). So (χ^glob)^*(exp) is the object on Bun_{N,ρ(ω_X)}.
- [GLC1] §1.3.7, `2405.03599v3/src/functor.tex:1640–1644`, has the same form.

The fix, in the item "Reading" of `vacuumPoincare` (`GLCinLean/Statement/Conjecture.lean:380–384`). Before: "[GLC2] §§9.6.1–9.6.4 defines Poinc_{G,!}^{Vac,glob} on Bun_{N,ρ(ω_X)} with this T-bundle." Now: "[GLC2] §§9.6.1–9.6.4 defines Poinc_{G,!}^{Vac,glob} as 𝔭_! of the object (χ^glob)^*(exp) of Dmod(Bun_{N,ρ(ω_X)}), for this T-bundle." The text writes 𝔭_! and not "!-pushforward", because the bullets above it define 𝔭_! and use no other name for it.

The other places that speak of this object already had the right stack: the first sentence of the doc comment ("of Dmod_½(Bun_G)"), its bullets, and the item of `GLCinLean.lean`, which names only the T-bundle.

## Codex, remark on [LurieHA] — no change

Codex does not count it as an objection. `docs/papers.md` lists [LurieHA] as "not pinned" (a book), and its row names these four results with the content that the doc comments use. Two readers compared the four numbers with the author's PDF of 18 September 2017, the version of `docs/references.bib`: Codex (pages 1212, 1223, 1226–1227) and the checker (Theorem 7.1.2.13, Propositions 7.1.4.11 and 7.1.4.20, Warning 7.1.4.21). Both found that each says what the doc comment uses it for. The doc comments quote no formula of the book.

## Checker, nit 1: a source for "This is no further condition on G" — right, fixed

The sentence of the field `pinning` now ends "([ConradRGS] §3.1, the paragraph after Def. 3.1.1, and Exercise 3.4.1)" (`Conjecture.lean:208–210`).

Why this is the fact that is needed. `G : TauCeti.ReductiveCommHopfAlgCat k` tests reductivity on the base change to `AlgebraicClosure k` (`reductiveCommHopfAlgProperty_iff`, `TauCeti/Algebra/AlgebraicGroup/Reductive/Basic.lean:80–97`). The field `reductive` asks it for every algebraically closed field K over k (`reductiveCommHopfAlgPropertyOver_iff`, `Reductive/Over.lean:49–56`). Such a K contains an algebraic closure of k, so the step is from one algebraically closed field to a larger one. That is the statement of [ConradRGS] Exercise 3.4.1 ("Let K/k be an extension of algebraically closed fields, and G a connected reductive k-group … the smooth connected affine K-group G_K is reductive"), and the paragraph after Def. 3.1.1 draws the conclusion ("it suffices to check reductivity … for a single geometric point over each s ∈ S"). Tau Ceti's `Reductive/Over.lean` cites the same Def. 3.1.1.

How it was checked. I read PDF pages 81 and 104 of `ConradRGS/luminysga3.pdf` themselves; the text extraction served only to find them. These pages are not in the converted excerpt. `docs/papers.md` asks for a conversion of the pages before a formula is quoted from them; the doc comment quotes none. The row of [ConradRGS] in `docs/papers.md` now names the two places, their PDF pages, and that they are not converted. If the session wants them in the excerpt, it converts pages 81 and 104.

## Checker, nit 2: Vect_𝖾 in [AGKRRV] §0.9.6 — right, fixed

[AGKRRV] §0.9.6 (`2010.01906v2/src/text.tex:2204–2206`) writes "connective commutative algebras in Vect_𝖾", for its field of coefficients 𝖾. [AGKRRV] §0.9.1 (`text.tex:2092–2093`): "unless we work with D-modules, in which case k = 𝖾 is a field of characteristic zero". The doc comment of `QCohLS` (`Conjecture.lean:234–237`) and the item of `GLCinLean.lean` (lines 85–86) now read "the connective commutative algebra objects of Vect_e, for its field of coefficients e, which is k for D-modules ([AGKRRV] §0.9.1)". The letter is a plain "e", because no file of the repository uses the sans-serif letter. The doc comment of `IndCohNilp` refers to that of `QCohLS` for this comparison and needs no change.

## The checker's other items

All five verdicts are *agree*, with no finding to answer. The checker started no blind reader. The Lean text without comments is the same as on `main` apart from the rename, and this commit again changes comments only, so the session decides whether it wants a new blind reading.

## State of the branch

- Files changed by this commit: `GLCinLean/Statement/Conjecture.lean` (three doc comments), `GLCinLean.lean` (one item of the module doc comment), `docs/papers.md` (the row of [ConradRGS]), and this file.
- `tools/check.sh`: passes. No line is longer than 100 characters.
- `git status` marks the submodule `tools/tracker` with `?`: it has one untracked entry, the link `.lake` that the worktree setup of `prompts/rules-builds.md` makes. It is not part of this commit.
