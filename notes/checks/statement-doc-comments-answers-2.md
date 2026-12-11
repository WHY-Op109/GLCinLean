# Answers of the planner, round 2

Branch `change/statement-doc-comments`. The report answered: the Codex report `notes/checks/statement-doc-comments-codex-2.md` (three open findings, no objection to the mathematics). All three findings are right, and all three are fixed. The fixes are in one commit together with this file. They change `docs/papers.md`, `docs/references.bib` and one line of `notes/checks/statement-doc-comments-answers-1.md`. No Lean file changes, and no doc comment changes: the TeX confirms each cited statement as the doc comments use it. `tools/check.sh` passes on the commit (28 placeholders, as before).

The converted TeX is in the git-ignored folder `references/papers/` of the main checkout, as `docs/papers.md` says. Paths below are relative to that folder. Line numbers are those of the files as they are now.

## Finding 1: the [ConradRGS] passages had no TeX — right, fixed

The finding is right. `docs/papers.md` says to work from TeX, and round 1 read PDF pages 81 and 104 in the PDF only.

The fix. PDF pages 81 and 104 of `ConradRGS/luminysga3.pdf` are converted with the skill `converting-math-documents` and are now in the excerpt `ConradRGS/src/luminysga3-excerpt.tex`, before page 191. The text of the two pages is the unedited Mathpix output. Added to it: the `% PDF PAGE n` markers, the boundary comments, four `\cite` commands, and the entries [Oes] and [DR] of the bibliography (PDF pages 384 and 382).

The two passages in TeX:

- `luminysga3-excerpt.tex:40`, the paragraph after Definition 3.1.1 (line 38): "In this definition, it suffices to check reductivity (resp. semisimplicity) for a single geometric point over each s ∈ S because for any linear algebraic group H over an algebraically closed field k and any algebraically closed extension K/k the inclusions ℛ_u(H)_K ⊂ ℛ_u(H_K) and ℛ(H)_K ⊂ ℛ(H_K) are equalities (see Exercise 3.4.1)."
- `luminysga3-excerpt.tex:52`, Exercise 3.4.1: "Let K/k be an extension of algebraically closed fields, and G a connected reductive k-group. This exercise proves by contradiction that the smooth connected affine K-group G_K is reductive; the same method also handles semisimplicity."

Both say what the doc comment of the field `pinning` uses them for (`GLCinLean/Statement/Conjecture.lean:206–210`), so the doc comment does not change.

How the conversion was checked. Each page was read once against its 180 DPI image, and the compiled TeX was read once against the same images. The automated comparison finds the same 60 formulas in the same order in the raw Mathpix text and in the excerpt. The two cited passages have no difference from the PDF. The reading found two differences elsewhere on the pages, and they are recorded and not corrected, as `docs/papers.md` asks: "transposeinverse" for "transpose-inverse" (page 81), and a plain arrow for the two-headed arrow 𝒰_{i+1} ↠ G_a in part (ii) of Exercise 3.4.1 (page 104, certain after a 350 DPI crop). The findings are in the section "Pages 81 and 104" of `ConradRGS/src/conversion-findings-luminysga3-excerpt.md`. The record of the conversion (raw Mathpix output, page images, the review with its evidence, the result `PASS` of the alignment check, and the excerpt as it was before) is in `ConradRGS/audit/2026-12-11-pages-81-104/`.

The row of [ConradRGS] in `docs/papers.md` now lists pages 81 and 104 among the converted pages and no longer says that they are not converted.

## Finding 2: the [LurieHA] results had no TeX — right, fixed

The finding is right for the same reason. [LurieHA] was "not pinned", so the four results could only be read in the author's PDF.

The fix. The author's PDF is now a pinned source: `LurieHA-2017-09-18/HA.pdf`, 1553 pages, the version of 18 September 2017 that `docs/references.bib` names (the date is on its title page and in its metadata), SHA256 `112b145a95a62daefb8275851cac9ab6430004cfc8f751a33a8d981fd7ad68c3`, from the URL of the bibliography entry. PDF pages 1212, 1223, 1226 and 1227 are converted into the new excerpt `LurieHA-2017-09-18/src/HA-excerpt.tex`. A text extraction with page markers, `LurieHA-2017-09-18/HA.txt`, serves to find a place.

The four results in TeX, with what each gives:

- `HA-excerpt.tex:45`, Theorem 7.1.2.13: for a commutative ring R with abelian category 𝒜 of R-modules, "there is a canonical equivalence of symmetric monoidal ∞-categories Mod_R → 𝒟(𝒜)". So the commutative algebra objects of Vect_k are the E_∞-algebras over k.
- `HA-excerpt.tex:58–64`, Proposition 7.1.4.11: for R containing ℚ, the ∞-category of the commutative differential graded algebras over R, localized at the quasi-isomorphisms, is equivalent to CAlg_R.
- `HA-excerpt.tex:96–107`, Proposition 7.1.4.20: for R containing ℚ, the underlying ∞-category of the simplicial commutative R-algebras "is canonically equivalent to the ∞-category CAlg_R^cn of connective E_∞-algebras over R".
- `HA-excerpt.tex:109`, Warning 7.1.4.21: for any commutative ring R, the simplicial commutative R-algebras have this model structure, their underlying ∞-category is 𝒫_Σ(N(Poly_R)), and the functor to CAlg_R "is generally not an equivalence unless R contains the field Q of rational numbers".

These are the statements that the doc comment of `QCohLS` (`Conjecture.lean:233–240`) and the item of `GLCinLean.lean` (lines 83–90) cite for the comparison over a field of characteristic 0, so neither text changes.

How the conversion was checked. Each of the four pages was read once against its 180 DPI image, and the compiled TeX was read once against the same images. The automated comparison finds the same 207 formulas in the same order in the raw Mathpix text and in the excerpt. The four cited statements have no difference of content from the PDF. The reading found 11 differences on the four pages and 3 errors of the PDF itself; none is corrected. Those that touch a cited statement change no meaning: the category A and the field Q are plain letters where the PDF has bold ones (Proposition 7.1.4.20, Warning 7.1.4.21), "∞ category" has lost its hyphen (the last sentence of Proposition 7.1.4.11), and Theorem 7.1.2.13 and Proposition 7.1.4.11 run on in the paragraph of the sentence before them. The PDF itself prints the category of commutative differential graded algebras as CAlg with the superscript dg, a subscript "(" and then "R)", where CAlg^dg(R) is meant; the TeX keeps this printed form. All findings are in `LurieHA-2017-09-18/src/conversion-findings-HA-excerpt.md`, and the record of the conversion is in `LurieHA-2017-09-18/audit/2026-12-11-pages-1212-1223-1226-1227/`.

These pages print no bracketed citation label. Their references "HTT.5.5.8.23" and the like point to Higher Topos Theory by the book's own convention (PDF page 12), so the excerpt keeps them as text and closes with entry [98] of the book's bibliography under the key `LurieHTT`.

In `docs/papers.md`, the row of [LurieHA] now names the PDF, the excerpt with its pages and results, and the text extraction, and the item "Text extractions" names [LurieHA] among the sources that are converted only in the pages of the table. The other results of [LurieHA] that the plan cites stay read in the PDF only; a writer who quotes a formula from one of them converts its page first, as that item says. The note of the entry in `docs/references.bib` records the hash, the retrieval date and the conversion.

## Finding 3: the line range of [AGKRRV] §0.9.1 — right, fixed

The sentence "The above two kinds of algebro-geometric objects do not generally mix unless we work with D-modules, in which case k = 𝖾 is a field of characteristic zero" is at `2010.01906v2/src/text.tex:2092–2093`; line 2093 has the equality. `notes/checks/statement-doc-comments-answers-1.md` now cites 2092–2093 in place of 2091–2092. The other line ranges of that file were compared with the files again and are right: `Loc.tex:10637–10641` and `10592–10601`, `functor.tex:1640–1644`, and `text.tex:2204–2206`.

## The whole-diff findings

Codex marks the vacuum Poincaré object as closed and agrees on the animated algebras, the field restrictions and `DGCat.ObjCarrier`. There is nothing to answer.

## State of the branch

- Files changed by this commit: `docs/papers.md` (the rows of [ConradRGS] and [LurieHA], and the item "Text extractions"), `docs/references.bib` (the note of [LurieHA]), `notes/checks/statement-doc-comments-answers-1.md` (one line range), and this file.
- Files changed outside git, in `references/papers/` of the main checkout: `ConradRGS/src/luminysga3-excerpt.tex` and `ConradRGS/src/conversion-findings-luminysga3-excerpt.md` (pages 81 and 104 added), the new folder `LurieHA-2017-09-18/`, and the two `audit/` folders.
- The conversions used 6 pages of the Mathpix Snip plan (2 for [ConradRGS], 4 for [LurieHA]); 9252 pages remain.
- `tools/check.sh`: passes.
- `git status` marks the submodule `tools/tracker` with `?`: it has one untracked entry, the link `.lake` that the worktree setup of `prompts/rules-builds.md` makes. It is not part of this commit.
