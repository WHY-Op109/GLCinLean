# Plain-text mathematics in the Lean comments: report

This change aligns the doc comments of the Lean files of GLCinLean with the rule in "Writing" of `AGENTS.md` (commit `e5cf593`): mathematics is written in plain text with Unicode symbols, LaTeX only for a formula that plain text cannot show clearly, and Lean names in backticks. Only notation and line breaks changed. No word, order, citation or kind of difference changed, and no Lean code changed.

## 1. Summary

- Files changed: 6 of the 7 tracked Lean files at `e5cf593`: `GLCinLean.lean`, `GLCinLean/Statement/Conjecture.lean`, `GLCinLean/Statement/Enhanced.lean`, `GLCinLean/CategoryTheory/Monoidal/TensorPow.lean`, `GLCinLean/AlgebraicGeometry/LineBundle/RootTwo.lean` and `GLCinLean/AlgebraicGeometry/Curves/Theta.lean`. `GLCinLean/Placeholder.lean` has no mathematics and did not change.
- Comments changed: 97 of the 115 doc comments and module doc comments of the six files. No `--` comment changed.
- LaTeX formulas: 728 `$ … $` and `$$ … $$` spans. 726 became plain text with Unicode. 2 stay in LaTeX, both in `TensorPow.lean`, because each has an arrow with a label over it (section 3).
- Mathematics in backticks: 22 passages had mathematics that is not Lean code in backticks: 17 in the "Errors and gaps" section of `GLCinLean.lean`, the heading of `RootTwo.lean`, and 4 in `TensorPow.lean`. The backticks were removed. All other backtick spans are Lean names or Lean expressions and stay.
- In total, 748 passages changed. Section 2 lists every one.

The conversion follows these conventions:

- Upright names become plain words: `\mathrm{QCoh}` → QCoh, `\operatorname{Spec}` → Spec.
- Symbols become their Unicode characters: `\check G` → Ǧ, `\mathbb{L}` → 𝕃, `\mathcal{O}` → 𝒪, `\mathfrak{p}` → 𝔭, `\otimes` → ⊗, `\cong` → ≅, `\simeq` → ≃, `\to` → →, `\mapsto` → ↦, `\star` → ⋆, `\circ` → ∘, `\infty` → ∞, `\rightleftarrows` → ⇄, `\boxtimes` → ⊠, `\heartsuit` → ♥, a prime `'` → ′.
- A subscript or superscript is written with `_` or `^`. Braces stay only when the index has more than one word or symbol: `Rep(Ǧ)_Ran`, `Ψ_{Nilp,{0}}`, `X^{⊗n}`.
- A single digit or letter that has a Unicode subscript or superscript character uses it: `\mathbb{G}_m` → 𝔾ₘ, `\mathbb{G}_a` → 𝔾ₐ, `k_s` → kₛ, `μ_n` → μₙ, `μ_{n+1}` → μₙ₊₁, `X_1` → X₁, `\chi_i` → χᵢ, `\mu_2` → μ₂, `\Omega^1` → Ω¹, `\mathcal{P}^0` → 𝒫⁰, `^{-1}` → ⁻¹, `B^{\mathrm{op}}` → Bᵒᵖ (as in Mathlib).
- `\frac{1}{2}` becomes ½ (`Dmod_½(Bun_G)`, `det_{Bun_G}^½`). An index written `1/2` in the source stays `1/2` (`ω_X^{1/2}`, `ω_X^{⊗1/2}`).
- When a symbol has both a subscript and a superscript, the subscript comes first, so that it cannot be read as part of the superscript: `Loc_Ǧ^spec`, `det_{Bun_G}^½`, `Poinc_{G,!}^{Vac,glob}`. LaTeX renders both orders the same.
- The six display formulas (`$$ … $$`) became inline formulas in their sentences.

Two layout changes come with the conversion:

- Markdown escapes. In CommonMark, an underscore right after a punctuation character, as in `Rep(Ǧ)_Ran`, can open emphasis. Before the escapes, this happened in five doc comments of `Conjecture.lean`: the text between such an underscore and a later one, for example the one in `Ψ_{Nilp,{0}}`, rendered in italics. So each underscore that follows a punctuation or symbol character is written `\_`. There are 21: 2 in `GLCinLean.lean` and 19 in `Conjecture.lean` (`Rep(Ǧ)\_Ran`, `(pt/Ǧ)\_{Ran(X)}`, `G′\_{kₛ}`, `Bun_B ×\_{Bun_T} pt`). An underscore between two letters, as in `Bun_G`, never opens emphasis and is not escaped. The tables of section 2 show the source text, with the escapes.
- Refilled lines. Each paragraph or list item whose text changed was refilled to the 100-character limit, because the shorter formulas left very short lines. A line break never falls next to an operator (`:`, `→`, `≅`, `=`, `⊗`, …) or right after a citation key such as `[GLC1]`. Paragraphs whose text did not change were not touched. A check confirmed that the refill kept the sequence of words of every file the same.

## 2. Changed passages

The line numbers are those of the file at `e5cf593`. A range such as 22–23 is a formula over two lines; the table shows it on one line. Identical replacements are grouped into one row, with their count.

### `GLCinLean.lean`

34 rows, 50 changed passages.

| Lines (at `e5cf593`) | Before | After | Count |
|---|---|---|---|
| 22, 38, 78 | `$0$` | `0` | 3 |
| 37, 75 | `$k$` | `k` | 2 |
| 39, 49 | `$\mathbb{L}_G$` | `𝕃_G` | 2 |
| 43 | `$\mathrm{Maps}(V \star \mathrm{Poinc}, M) \simeq \mathrm{Maps}(\mathrm{Loc}(V), \Psi(F(M)))$` | `Maps(V ⋆ Poinc, M) ≃ Maps(Loc(V), Ψ(F(M)))` | 1 |
| 44 | `$V$` | `V` | 1 |
| 44, 52 | `$M$` | `M` | 2 |
| 45 | `$\Psi_{\mathrm{Nilp},\{0\}} \circ F \simeq \mathbb{L}_{G,\mathrm{coarse}}$` | `Ψ_{Nilp,{0}} ∘ F ≃ 𝕃_{G,coarse}` | 1 |
| 47 | `$\infty$` | `∞` | 1 |
| 48, 77 | `$\mathrm{Vect}_k$` | `Vect_k` | 2 |
| 51, 56 | `$\mathrm{Rep}(\check G)_{\mathrm{Ran}}$` | `Rep(Ǧ)\_Ran` | 2 |
| 52 | `$\mathrm{Loc}^{\mathrm{spec}}_{\check G}$` | `Loc_Ǧ^spec` | 1 |
| 53 | `$V \mapsto V \star M$` | `V ↦ V ⋆ M` | 1 |
| 57 | `$\mathrm{Rep}(\check G)$` | `Rep(Ǧ)` | 1 |
| 59, 63, 64, 66, 66, 68 | `$G$` | `G` | 6 |
| 61 | `$\mathbb{G}_m^r$` | `𝔾ₘ^r` | 1 |
| 62, 63, 64, 68, 74 | `$\check G$` | `Ǧ` | 5 |
| 73 | `$\mathrm{LS}_{\check G}$` | `LS_Ǧ` | 1 |
| 85 | `` the category `C_{X^I}` are `` | `the category C_{X^I} are` | 1 |
| 88 | `` rigid category `C` (Lemma `` | `rigid category C (Lemma` | 1 |
| 89 | `` self-duality of `C_{X^I}` as `` | `self-duality of C_{X^I} as` | 1 |
| 90 | `` D-modules on `X^I` `` | `D-modules on X^I` | 1 |
| 95 | `` the `!`-tensor product `` | `the !-tensor product` | 1 |
| 101 | `` `!`-pullbacks `` | `!-pullbacks` | 1 |
| 107 | `` degree-zero `Hom` from `` | `degree-zero Hom from` | 1 |
| 110 | `` a field `k`, the smallest `` | `a field k, the smallest` | 1 |
| 111 | `` containing `k` is the whole `` | `containing k is the whole` | 1 |
| 112 | `` `Hom(k, k[1]) = 0` and `k[1]` is nonzero `` | `Hom(k, k[1]) = 0 and k[1] is nonzero` | 1 |
| 115 | `` anti-involution `A ↦ 𝔻(i^*A)` `` | `anti-involution A ↦ 𝔻(i^*A)` | 1 |
| 121 | `` the prestacks `𝔏⁺(Z)` and `𝔏(Z)` of arcs `` | `the prestacks 𝔏⁺(Z) and 𝔏(Z) of arcs` | 1 |
| 122 | `` every prestack `Z`. `` | `every prestack Z.` | 1 |
| 122 | `` needs that `Z` sends `` | `needs that Z sends` | 1 |
| 127 | `` for a map `f : Y′ → Y` of prestacks `` | `for a map f : Y′ → Y of prestacks` | 1 |
| 128 | `` prints `f^* : QCoh(Y′) → QCoh(Y)`. `` | `prints f^* : QCoh(Y′) → QCoh(Y).` | 1 |
| 130 | `` `f^* : QCoh(Y) → QCoh(Y′)`, as `` | `f^* : QCoh(Y) → QCoh(Y′), as` | 1 |

### `GLCinLean/Statement/Conjecture.lean`

95 rows, 352 changed passages.

| Lines (at `e5cf593`) | Before | After | Count |
|---|---|---|---|
| 19, 20, 20, 72, 73, 104, 107, 111, 113, 114, 115, 135, 136, 138, 140, 147, 151, 157, 159, 169, 188, 189, 189, 191, 198, 200, 212, 233, 235, 241, 250, 257, 272, 280, 294, 300, 311, 319, 332, 338, 351, 359, 379, 387, 443, 452, 462, 473, 504 | `$k$` | `k` | 49 |
| 19, 72, 77, 136, 189, 190, 233, 241, 257, 280, 300, 319, 338, 359, 387, 452, 474, 504, 507 | `$0$` | `0` | 19 |
| 19, 37, 38, 149, 155, 194, 198, 200, 202, 214, 218, 231, 240, 301 | `$X$` | `X` | 14 |
| 20, 37, 38, 104, 105, 106, 109, 113, 117, 126, 127, 132, 133, 134, 151, 152, 153, 158, 160, 167, 172, 173, 184, 186, 186, 187, 204, 208, 208, 209, 212, 222, 223, 240, 243, 246, 509, 510 | `$G$` | `G` | 38 |
| 20, 38, 39, 133, 134, 157, 158, 160, 167, 184, 185, 191, 220, 222, 223, 231, 301, 509, 510 | `$\check G$` | `Ǧ` | 19 |
| 22–23 | `$$\mathbb{L}_G : \mathrm{Dmod}_{\frac{1}{2}}(\mathrm{Bun}_G) \to \mathrm{IndCoh}_{\mathrm{Nilp}}(\mathrm{LS}_{\check G})$$` | `𝕃_G : Dmod_½(Bun_G) → IndCoh_Nilp(LS_Ǧ)` | 1 |
| 25, 432, 434, 441, 491, 492, 493, 495, 498 | `$\mathbb{L}_G$` | `𝕃_G` | 9 |
| 31, 43, 299, 306, 324, 326, 327, 328, 336, 340, 346, 347, 399, 501 | `$\mathrm{Rep}(\check G)_{\mathrm{Ran}}$` | `Rep(Ǧ)\_Ran` | 14 |
| 32, 412, 418 | `$\mathbb{L}_{G,\mathrm{coarse}}$` | `𝕃_{G,coarse}` | 3 |
| 37, 155, 214, 217, 247, 364 | `$\omega_X^{1/2}$` | `ω_X^{1/2}` | 6 |
| 41, 239, 306, 337, 339, 340, 358, 392, 400, 411, 438 | `$\mathrm{Dmod}_{\frac{1}{2}}(\mathrm{Bun}_G)$` | `Dmod_½(Bun_G)` | 11 |
| 42, 254, 283, 394 | `$\mathrm{IndCoh}_{\mathrm{Nilp}}(\mathrm{LS}_{\check G})$` | `IndCoh_Nilp(LS_Ǧ)` | 4 |
| 43, 230, 259, 282, 411, 417 | `$\mathrm{QCoh}(\mathrm{LS}_{\check G})$` | `QCoh(LS_Ǧ)` | 6 |
| 45, 258, 262, 285, 403, 436 | `$\Psi_{\mathrm{Nilp},\{0\}}$` | `Ψ_{Nilp,{0}}` | 6 |
| 45 | `$\mathrm{Loc}^{\mathrm{spec}}_{\check G}$` | `Loc_Ǧ^spec` | 1 |
| 45, 336, 349 | `$V \mapsto V \star M$` | `V ↦ V ⋆ M` | 3 |
| 46 | `$\mathrm{Poinc}^{\mathrm{Vac,glob}}_{G,!}$` | `Poinc_{G,!}^{Vac,glob}` | 1 |
| 47, 433, 434 | `$F$` | `F` | 3 |
| 104, 106, 107, 109, 110, 111, 126, 127, 140, 141 | `$G'$` | `G′` | 10 |
| 107, 114, 138, 138 | `$k_s$` | `kₛ` | 4 |
| 108, 115, 115, 124 | `$G_{k_s}$` | `G_{kₛ}` | 4 |
| 108, 123 | `$G'_{k_s}$` | `G′\_{kₛ}` | 2 |
| 141, 142, 143 | `$\mathbb{R}$` | `ℝ` | 3 |
| 141, 181 | `$G = \mathbb{G}_m$` | `G = 𝔾ₘ` | 2 |
| 141 | `$G' = \mathbb{G}_m$` | `G′ = 𝔾ₘ` | 1 |
| 142, 149, 198 | `$1$` | `1` | 3 |
| 142 | `$\mathbb{C}$` | `ℂ` | 1 |
| 149 | `$\operatorname{Spec} k$` | `Spec k` | 1 |
| 152, 180, 206, 208 | `$\mathbb{G}_m^r$` | `𝔾ₘ^r` | 4 |
| 153, 206, 209 | `$r$` | `r` | 3 |
| 156, 216 | `$\omega_X^{1/2} \otimes \omega_X^{1/2} \cong \Omega_{X/k}$` | `ω_X^{1/2} ⊗ ω_X^{1/2} ≅ Ω_{X/k}` | 2 |
| 172, 177, 179, 182, 362 | `$B$` | `B` | 5 |
| 173, 362 | `$N$` | `N` | 2 |
| 173, 363 | `$T = B/N$` | `T = B/N` | 2 |
| 174 | `$\chi_i : \mathrm{Bun}_{N_i,\rho_i(\omega_X)} \to \mathbb{G}_a$` | `χᵢ : Bun_{Nᵢ,ρᵢ(ω_X)} → 𝔾ₐ` | 1 |
| 178, 373 | `$\mathbb{G}_a$` | `𝔾ₐ` | 2 |
| 178 | `$\chi_i$` | `χᵢ` | 1 |
| 181 | `$\mathbb{G}_m$` | `𝔾ₘ` | 1 |
| 196 | `$X \to \operatorname{Spec} k$` | `X → Spec k` | 1 |
| 217 | `$\mathcal{O}_X$` | `𝒪_X` | 1 |
| 231, 255 | `$\mathrm{LS}_{\check G}$` | `LS_Ǧ` | 2 |
| 240 | `$\mathrm{Bun}_G$` | `Bun_G` | 1 |
| 241 | `$\mu_2$` | `μ₂` | 1 |
| 242 | `$\det^{\frac{1}{2}}_{\mathrm{Bun}_G}$` | `det_{Bun_G}^½` | 1 |
| 243, 247 | `$\det_{\mathrm{Bun}_G}$` | `det_{Bun_G}` | 2 |
| 243 | `$\mathcal{P}$` | `𝒫` | 1 |
| 244–245 | `$\det \Gamma(X, \mathfrak{g}_{\mathcal{P}}) \otimes \det \Gamma(X, \mathfrak{g}_{\mathcal{P}^0})^{\otimes -1}$` | `det Γ(X, 𝔤_𝒫) ⊗ det Γ(X, 𝔤_{𝒫⁰})^{⊗-1}` | 1 |
| 246 | `$\mathcal{P}^0$` | `𝒫⁰` | 1 |
| 248, 342 | `$\mathrm{Dmod}(\mathrm{Bun}_G)$` | `Dmod(Bun_G)` | 2 |
| 264 | `$A$` | `A` | 1 |
| 265–266 | `$\Psi_{\mathrm{Nilp},\{0\}}(\tau^{\geq 1} A) \simeq \tau^{\geq 1} \Psi_{\mathrm{Nilp},\{0\}}(A) = 0$` | `Ψ_{Nilp,{0}}(τ^{≥1} A) ≃ τ^{≥1} Ψ_{Nilp,{0}}(A) = 0` | 1 |
| 267 | `$\tau^{\geq 1} A = 0$` | `τ^{≥1} A = 0` | 1 |
| 267 | `$\tau^{\geq 1} A$` | `τ^{≥1} A` | 1 |
| 269 | `$\mathrm{IndCoh}_Y(Z)$` | `IndCoh_Y(Z)` | 1 |
| 269, 291 | `$Z$` | `Z` | 2 |
| 270, 292 | `$Y$` | `Y` | 2 |
| 270, 292 | `$\mathrm{Sing}(Z)$` | `Sing(Z)` | 2 |
| 278–279 | `$$\Psi_{\mathrm{Nilp},\{0\}} : \mathrm{IndCoh}_{\mathrm{Nilp}}(\mathrm{LS}_{\check G}) \to \mathrm{QCoh}(\mathrm{LS}_{\check G})$$` | `Ψ_{Nilp,{0}} : IndCoh_Nilp(LS_Ǧ) → QCoh(LS_Ǧ)` | 1 |
| 281 | `$\Xi_{\{0\},\mathrm{Nilp}}$` | `Ξ_{{0},Nilp}` | 1 |
| 290 | `$\Xi_Z^Y : \mathrm{QCoh}(Z) \rightleftarrows \mathrm{IndCoh}_Y(Z) : \Psi_Z^Y$` | `Ξ_Z^Y : QCoh(Z) ⇄ IndCoh_Y(Z) : Ψ_Z^Y` | 1 |
| 301, 324 | `$\mathrm{Rep}(\check G)$` | `Rep(Ǧ)` | 2 |
| 303 | `$(\mathrm{pt}/\check G)_{\mathrm{Ran}(X)}$` | `(pt/Ǧ)\_{Ran(X)}` | 1 |
| 316–317 | `$$\mathrm{Loc}^{\mathrm{spec}}_{\check G} : \mathrm{Rep}(\check G)_{\mathrm{Ran}} \to \mathrm{QCoh}(\mathrm{LS}_{\check G})$$` | `Loc_Ǧ^spec : Rep(Ǧ)\_Ran → QCoh(LS_Ǧ)` | 1 |
| 338, 345, 347, 349, 399, 403, 422, 459 | `$M$` | `M` | 8 |
| 339, 400 | `$\star$` | `⋆` | 2 |
| 357 | `$\mathrm{Poinc}^{\mathrm{Vac,glob}}_{G,!} = \mathfrak{p}_! \chi^*(\exp)$` | `Poinc_{G,!}^{Vac,glob} = 𝔭_! χ^*(exp)` | 1 |
| 361 | `$\mathrm{Bun}_{N,\rho(\omega_X)} = \mathrm{Bun}_B \times_{\mathrm{Bun}_T} \mathrm{pt}$` | `Bun_{N,ρ(ω_X)} = Bun_B ×\_{Bun_T} pt` | 1 |
| 363 | `$\mathrm{Bun}_T$` | `Bun_T` | 1 |
| 363 | `$T$` | `T` | 1 |
| 363 | `$\rho(\omega_X)$` | `ρ(ω_X)` | 1 |
| 365 | `$\mathfrak{p} : \mathrm{Bun}_{N,\rho(\omega_X)} \to \mathrm{Bun}_G$` | `𝔭 : Bun_{N,ρ(ω_X)} → Bun_G` | 1 |
| 366–367 | `$\mathfrak{p}^! : \mathrm{Dmod}_{\frac{1}{2}}(\mathrm{Bun}_G) \to \mathrm{Dmod}(\mathrm{Bun}_{N,\rho(\omega_X)})$` | `𝔭^! : Dmod_½(Bun_G) → Dmod(Bun_{N,ρ(ω_X)})` | 1 |
| 370, 376 | `$\mathfrak{p}_!$` | `𝔭_!` | 2 |
| 370 | `$\mathfrak{p}^!$` | `𝔭^!` | 1 |
| 371 | `$\chi : \mathrm{Bun}_{N,\rho(\omega_X)} \to \mathbb{G}_a$` | `χ : Bun_{N,ρ(ω_X)} → 𝔾ₐ` | 1 |
| 373 | `$\exp$` | `exp` | 1 |
| 374 | `$\mathrm{add}^*(\exp) \simeq \exp \boxtimes \exp$` | `add^*(exp) ≃ exp ⊠ exp` | 1 |
| 375 | `$\exp \in \mathrm{Dmod}(\mathbb{G}_a)^{\heartsuit}[-1]$` | `exp ∈ Dmod(𝔾ₐ)^♥[-1]` | 1 |
| 376 | `$\chi^*(\exp)$` | `χ^*(exp)` | 1 |
| 388–389, 454–455, 477–478, 481–482 | `$F : \mathrm{Dmod}_{\frac{1}{2}}(\mathrm{Bun}_G) \to \mathrm{IndCoh}_{\mathrm{Nilp}}(\mathrm{LS}_{\check G})$` | `F : Dmod_½(Bun_G) → IndCoh_Nilp(LS_Ǧ)` | 4 |
| 392, 394, 395, 435, 457 | `$c$` | `c` | 5 |
| 393, 395, 435, 456 | `$F(c)$` | `F(c)` | 4 |
| 397–398 | `$$\mathrm{Maps}(V \star \mathrm{Poinc}, M) \simeq \mathrm{Maps}(\mathrm{Loc}(V), \Psi(F(M)))$$` | `Maps(V ⋆ Poinc, M) ≃ Maps(Loc(V), Ψ(F(M)))` | 1 |
| 399, 422, 459 | `$V$` | `V` | 3 |
| 401 | `$\mathrm{Poinc}$` | `Poinc` | 1 |
| 402, 416, 427 | `$\mathrm{Loc}$` | `Loc` | 3 |
| 402 | `$\Psi$` | `Ψ` | 1 |
| 409, 423, 426 | `$\Psi_{\mathrm{Nilp},\{0\}} \circ F \simeq \mathbb{L}_{G,\mathrm{coarse}}$` | `Ψ_{Nilp,{0}} ∘ F ≃ 𝕃_{G,coarse}` | 3 |
| 417 | `$\mathrm{Loc}(V) \star M \simeq V \star M$` | `Loc(V) ⋆ M ≃ V ⋆ M` | 1 |
| 419 | `$E \mapsto E \star \mathrm{Poinc}$` | `E ↦ E ⋆ Poinc` | 1 |
| 420–421 | `$\mathrm{Maps}(V \star \mathrm{Poinc}, M) \simeq \mathrm{Maps}(\mathrm{Loc}(V), \mathbb{L}_{G,\mathrm{coarse}}(M))$` | `Maps(V ⋆ Poinc, M) ≃ Maps(Loc(V), 𝕃_{G,coarse}(M))` | 1 |
| 427, 434, 439 | `$\infty$` | `∞` | 3 |
| 429 | `$\mathrm{Vect}_k$` | `Vect_k` | 1 |
| 435 | `$\mathbb{L}_G(c)$` | `𝕃_G(c)` | 1 |
| 458 | `$\mathrm{Maps}(V \star \mathrm{Poinc}, M) \simeq \mathrm{Maps}(\mathrm{Loc}(V), \Psi(F(M)))$` | `Maps(V ⋆ Poinc, M) ≃ Maps(Loc(V), Ψ(F(M)))` | 1 |

### `GLCinLean/Statement/Enhanced.lean`

37 rows, 121 changed passages.

| Lines (at `e5cf593`) | Before | After | Count |
|---|---|---|---|
| 14, 16, 21, 23, 81, 82, 83, 88, 91, 94, 98, 102, 109, 118, 123, 128, 135, 141, 145, 149, 154, 158, 165, 173, 179, 184, 188, 192, 197, 205, 220, 229 | `$k$` | `k` | 32 |
| 15, 16, 82, 83, 135, 138, 150, 166, 214 | `$\infty$` | `∞` | 9 |
| 15, 83, 168, 175, 199, 215 | `$\mathrm{Vect}_k$` | `Vect_k` | 6 |
| 26, 165, 173, 179 | `$C \to D$` | `C → D` | 4 |
| 28, 196 | `$F \simeq G$` | `F ≃ G` | 2 |
| 30 | `$\mathrm{Maps}(H(b), c) \simeq \mathrm{Maps}(J(b), T(c))$` | `Maps(H(b), c) ≃ Maps(J(b), T(c))` | 1 |
| 30, 207 | `$b$` | `b` | 2 |
| 31, 149, 158, 160, 184, 207 | `$c$` | `c` | 6 |
| 32, 197 | `$F$` | `F` | 2 |
| 58, 88, 95, 110 | `$0$` | `0` | 4 |
| 102, 102, 135, 136, 138, 141, 145, 149, 158, 184, 192, 193, 207 | `$C$` | `C` | 13 |
| 121 | `$\mathrm{IndCoh}_{\mathrm{Nilp}}(\mathrm{LS}_{\check G})$` | `IndCoh_Nilp(LS_Ǧ)` | 1 |
| 150 | `$\mathrm{Maps}_C(c, -) : C \to \mathrm{Spc}$` | `Maps_C(c, -) : C → Spc` | 1 |
| 159 | `$C^{>-\infty} = \bigcup_n C^{\geq -n}$` | `C^{>-∞} = ⋃ₙ C^{≥-n}` | 1 |
| 160 | `$n$` | `n` | 1 |
| 161 | `$c \in C^{\geq -n}$` | `c ∈ C^{≥-n}` | 1 |
| 167, 174, 189, 193, 198, 223 | `$\mathrm{DGCat}$` | `DGCat` | 6 |
| 183 | `$F(c)$` | `F(c)` | 1 |
| 183, 187, 220, 229 | `$F : C \to D$` | `F : C → D` | 4 |
| 187 | `$G \circ F : C \to E$` | `G ∘ F : C → E` | 1 |
| 187 | `$G : D \to E$` | `G : D → E` | 1 |
| 192 | `$\mathrm{id}_C$` | `id_C` | 1 |
| 196 | `$F, G : C \to D$` | `F, G : C → D` | 1 |
| 197 | `$G$` | `G` | 1 |
| 204 | `$H : B \to C$` | `H : B → C` | 1 |
| 204 | `$J : B \to D$` | `J : B → D` | 1 |
| 204 | `$T : C \to D$` | `T : C → D` | 1 |
| 206 | `$$\mathrm{Maps}_C(H(b), c) \simeq \mathrm{Maps}_D(J(b), T(c))$$` | `Maps_C(H(b), c) ≃ Maps_D(J(b), T(c))` | 1 |
| 207 | `$B$` | `B` | 1 |
| 208 | `$B^{\mathrm{op}} \times C \to \mathrm{Spc}$` | `Bᵒᵖ × C → Spc` | 1 |
| 210, 216 | `$H$` | `H` | 2 |
| 210, 215 | `$J$` | `J` | 2 |
| 210, 216 | `$T$` | `T` | 2 |
| 215 | `$B = D$` | `B = D` | 1 |
| 221, 230 | `$G : D \to C$` | `G : D → C` | 2 |
| 222, 231 | `$G \circ F \simeq \mathrm{id}_C$` | `G ∘ F ≃ id_C` | 2 |
| 222, 231 | `$F \circ G \simeq \mathrm{id}_D$` | `F ∘ G ≃ id_D` | 2 |

### `GLCinLean/CategoryTheory/Monoidal/TensorPow.lean`

61 rows, 78 changed passages.

| Lines (at `e5cf593`) | Before | After | Count |
|---|---|---|---|
| 21, 211 | `$X^{\otimes 0} = 𝟙$` | `X^{⊗0} = 𝟙` | 2 |
| 21 | `$X^{\otimes (n+1)} = X \otimes X^{\otimes n}$` | `X^{⊗(n+1)} = X ⊗ X^{⊗n}` | 1 |
| 24 | `$ε_n : 𝟙 \to 𝟙^{\otimes n}$` | `εₙ : 𝟙 → 𝟙^{⊗n}` | 1 |
| 25 | `$μ_n : X^{\otimes n} \otimes Y^{\otimes n} \to (X \otimes Y)^{\otimes n}$` | `μₙ : X^{⊗n} ⊗ Y^{⊗n} → (X ⊗ Y)^{⊗n}` | 1 |
| 26–27 | `` with `ε₀ = 𝟙` and `μ₀` the left unitor `` | `with ε₀ = 𝟙 and μ₀ the left unitor` | 1 |
| 30 | `$$μ_{n+1}(X, Y) = \mathrm{tensorμ}(X, X^{\otimes n}, Y, Y^{\otimes n}) ≫ (X ⊗ Y) ◁ μ_n(X, Y),$$` | `` μₙ₊₁(X, Y) = `tensorμ`(X, X^{⊗n}, Y, Y^{⊗n}) ≫ (X ⊗ Y) ◁ μₙ(X, Y), `` | 1 |
| 31, 286 | `$(X ⊗ X^{\otimes n}) ⊗ (Y ⊗ Y^{\otimes n})$` | `(X ⊗ X^{⊗n}) ⊗ (Y ⊗ Y^{⊗n})` | 2 |
| 32, 38, 368, 393 | `$β_{X^{\otimes n}, Y}$` | `β_{X^{⊗n}, Y}` | 4 |
| 34, 501 | `$ε_n$` | `εₙ` | 2 |
| 35, 38 | `$μ_n(X, Y)$` | `μₙ(X, Y)` | 2 |
| 37, 370, 394 | `$β_{Y, X^{\otimes n}}^{-1}$` | `β_{Y, X^{⊗n}}⁻¹` | 3 |
| 37 | `$μ_{n+1}(X, Y)$` | `μₙ₊₁(X, Y)` | 1 |
| 42 | `$G(X^{\otimes n}) \cong G(X)^{\otimes n}$` | `G(X^{⊗n}) ≅ G(X)^{⊗n}` | 1 |
| 45, 76 | `$(X^{\otimes n})^{-1} \cong (X^{-1})^{\otimes n}$` | `(X^{⊗n})⁻¹ ≅ (X⁻¹)^{⊗n}` | 2 |
| 47–48 | `` of a line bundle `L`, whose values `` | `of a line bundle L, whose values` | 1 |
| 48 | `` a line bundle `L'` and `` | `a line bundle L′ and` | 1 |
| 49 | `$L'^{\otimes n} \cong L$` | `L′^{⊗n} ≅ L` | 1 |
| 146 | `$(X_1 ⊗ X_2) ⊗ (Y_1 ⊗ Y_2)$` | `(X₁ ⊗ X₂) ⊗ (Y₁ ⊗ Y₂)` | 1 |
| 146, 148, 148 | `$X_1$` | `X₁` | 3 |
| 146 | `$Y_1$` | `Y₁` | 1 |
| 146 | `$X_2$` | `X₂` | 1 |
| 146, 148, 148 | `$Y_2$` | `Y₂` | 3 |
| 147 | `$X_1 ⊗ X_2$` | `X₁ ⊗ X₂` | 1 |
| 147 | `$Y_1 ⊗ Y_2$` | `Y₁ ⊗ Y₂` | 1 |
| 148 | `$(Y_1 ⊗ Y_2) ⊗ (X_1 ⊗ X_2)$` | `(Y₁ ⊗ Y₂) ⊗ (X₁ ⊗ X₂)` | 1 |
| 171 | `$N \cong N ⊗ 𝟙 \cong N ⊗ (X ⊗ M) \cong (N ⊗ X) ⊗ M \cong 𝟙 ⊗ M \cong M$` | `N ≅ N ⊗ 𝟙 ≅ N ⊗ (X ⊗ M) ≅ (N ⊗ X) ⊗ M ≅ 𝟙 ⊗ M ≅ M` | 1 |
| 186 | `$F(X) ⊗ F(M) \cong F(X ⊗ M) \cong F(𝟙) \cong 𝟙$` | `F(X) ⊗ F(M) ≅ F(X ⊗ M) ≅ F(𝟙) ≅ 𝟙` | 1 |
| 211 | `$X^{\otimes (n+1)} = X ⊗ X^{\otimes n}$` | `X^{⊗(n+1)} = X ⊗ X^{⊗n}` | 1 |
| 211 | `$f^{\otimes 0} = 𝟙_{𝟙}$` | `f^{⊗0} = 𝟙_{𝟙}` | 1 |
| 212 | `$f^{\otimes (n+1)} = f ⊗ f^{\otimes n}$` | `f^{⊗(n+1)} = f ⊗ f^{⊗n}` | 1 |
| 254 | `$𝟙 → 𝟙^{\otimes 0}$` | `𝟙 → 𝟙^{⊗0}` | 1 |
| 258 | `$𝟙^{\otimes 0} → 𝟙$` | `𝟙^{⊗0} → 𝟙` | 1 |
| 262 | `$X^{\otimes 0} ⊗ Y^{\otimes 0} → (X ⊗ Y)^{\otimes 0}$` | `X^{⊗0} ⊗ Y^{⊗0} → (X ⊗ Y)^{⊗0}` | 1 |
| 268 | `$(X ⊗ Y)^{\otimes 0} → X^{\otimes 0} ⊗ Y^{\otimes 0}$` | `(X ⊗ Y)^{⊗0} → X^{⊗0} ⊗ Y^{⊗0}` | 1 |
| 287 | `$X^{\otimes n} ⊗ Y^{\otimes n}$` | `X^{⊗n} ⊗ Y^{⊗n}` | 1 |
| 294 | `$(X ⊗ Y)^{\otimes n}$` | `(X ⊗ Y)^{⊗n}` | 1 |
| 313–314 | `$μ_n(X, Y) ≫ (β_{X,Y})^{\otimes n} = β_{X^{\otimes n}, Y^{\otimes n}} ≫ μ_n(Y, X)$` | `μₙ(X, Y) ≫ (β_{X,Y})^{⊗n} = β_{X^{⊗n}, Y^{⊗n}} ≫ μₙ(Y, X)` | 1 |
| 344 | `$ε_n : 𝟙 → 𝟙^{\otimes n}$` | `εₙ : 𝟙 → 𝟙^{⊗n}` | 1 |
| 353 | `$𝟙 ≅ 𝟙^{\otimes n}$` | `𝟙 ≅ 𝟙^{⊗n}` | 1 |
| 359 | `$η_n : 𝟙^{\otimes n} → 𝟙$` | `ηₙ : 𝟙^{⊗n} → 𝟙` | 1 |
| 365, 387 | `$μ_n(X, Y) : X^{\otimes n} ⊗ Y^{\otimes n} → (X ⊗ Y)^{\otimes n}$` | `μₙ(X, Y) : X^{⊗n} ⊗ Y^{⊗n} → (X ⊗ Y)^{⊗n}` | 2 |
| 367 | `$X ⊗ Y ≅ Y ⊗ X$` | `X ⊗ Y ≅ Y ⊗ X` | 1 |
| 367 | `$β_{Y,X}^{-1}$` | `β_{Y,X}⁻¹` | 1 |
| 368, 514 | `$X^{\otimes n}$` | `X^{⊗n}` | 2 |
| 390 | `` the two can differ: `μ_n(X, Y)` is the `` | `the two can differ: μₙ(X, Y) is the` | 1 |
| 402 | `$X^{\otimes n} ⊗ Y^{\otimes n} ≅ (X ⊗ Y)^{\otimes n}$` | `X^{⊗n} ⊗ Y^{⊗n} ≅ (X ⊗ Y)^{⊗n}` | 1 |
| 410 | `$δ_n(X, Y) : (X ⊗ Y)^{\otimes n} → X^{\otimes n} ⊗ Y^{\otimes n}$` | `δₙ(X, Y) : (X ⊗ Y)^{⊗n} → X^{⊗n} ⊗ Y^{⊗n}` | 1 |
| 420 | `$X ⊗ 𝟙 ≅ X$` | `X ⊗ 𝟙 ≅ X` | 1 |
| 435, 483 | `$G(X^{\otimes n}) ≅ G(X)^{\otimes n}$` | `G(X^{⊗n}) ≅ G(X)^{⊗n}` | 2 |
| 448 | `$G(X)^{\otimes n} ≅ G(X^{\otimes n})$` | `G(X)^{⊗n} ≅ G(X^{⊗n})` | 1 |
| 499 | `$X^{\otimes n} ⊗ M^{\otimes n} ≅ 𝟙$` | `X^{⊗n} ⊗ M^{⊗n} ≅ 𝟙` | 1 |
| 501 | `$μ_n(X, M)$` | `μₙ(X, M)` | 1 |
| 501 | `$e^{\otimes n}$` | `e^{⊗n}` | 1 |
| 509 | `$(X^{\otimes n})^{-1} ≅ (X^{-1})^{\otimes n}$` | `(X^{⊗n})⁻¹ ≅ (X⁻¹)^{⊗n}` | 1 |
| 513 | `$μ_n$` | `μₙ` | 1 |
| 514 | `$M^{\otimes n}$` | `M^{⊗n}` | 1 |
| 521 | `$N ≅ M^{\otimes n}$` | `N ≅ M^{⊗n}` | 1 |
| 522 | `$𝟙 ≅ X^{\otimes n} ⊗ M^{\otimes n}$` | `𝟙 ≅ X^{⊗n} ⊗ M^{⊗n}` | 1 |
| 523 | `$N ⊗ X^{\otimes n}$` | `N ⊗ X^{⊗n}` | 1 |
| 532 | `$N ≅ 𝟙$` | `N ≅ 𝟙` | 1 |
| 571 | `$((x_1, x_2), (y_1, y_2)) \mapsto ((x_1, y_1), (x_2, y_2))$` | `((x₁, x₂), (y₁, y₂)) ↦ ((x₁, y₁), (x₂, y₂))` | 1 |

### `GLCinLean/AlgebraicGeometry/LineBundle/RootTwo.lean`

20 rows, 71 changed passages.

| Lines (at `e5cf593`) | Before | After | Count |
|---|---|---|---|
| 13 | `` as isomorphisms `M ⊗ M ≅ L` `` | `as isomorphisms M ⊗ M ≅ L` | 1 |
| 15, 15, 22, 32, 72, 113, 128, 164 | `$L$` | `L` | 8 |
| 15, 50, 72 | `$X$` | `X` | 3 |
| 16, 50, 54, 54, 72, 121, 121, 128, 165 | `$M$` | `M` | 9 |
| 17 | `$\varphi : M^{\otimes 2} \cong L$` | `φ : M^{⊗2} ≅ L` | 1 |
| 17, 73 | `$M^{\otimes 2}$` | `M^{⊗2}` | 2 |
| 18, 52 | `$= M \otimes (M \otimes \mathcal{O}_X)$` | `= M ⊗ (M ⊗ 𝒪_X)` | 2 |
| 20, 33, 112, 129, 165 | `$\psi : M \otimes M \cong L$` | `ψ : M ⊗ M ≅ L` | 5 |
| 20, 30, 74, 112, 129, 165 | `$\mathcal{O}_X$` | `𝒪_X` | 6 |
| 20, 74, 113, 129, 166 | `$M \otimes M$` | `M ⊗ M` | 5 |
| 22, 33, 164, 168 | `$(M, \psi)$` | `(M, ψ)` | 4 |
| 27, 51 | `$M^{\otimes 2} \cong M \otimes M$` | `M^{⊗2} ≅ M ⊗ M` | 2 |
| 29, 73 | `$M^{\otimes 2} \cong L$` | `M^{⊗2} ≅ L` | 2 |
| 29, 74 | `$M \otimes M \cong L$` | `M ⊗ M ≅ L` | 2 |
| 76, 83, 89, 114, 121, 131, 143 | `$\varphi$` | `φ` | 7 |
| 76 | `$\varphi \circ e^{-1}$` | `φ ∘ e⁻¹` | 1 |
| 77, 96, 144 | `$e$` | `e` | 3 |
| 95, 131, 168 | `$\psi$` | `ψ` | 3 |
| 95, 143 | `$\psi \circ e$` | `ψ ∘ e` | 2 |
| 113, 128, 167 | `$(M, \varphi)$` | `(M, φ)` | 3 |

### `GLCinLean/AlgebraicGeometry/Curves/Theta.lean`

30 rows, 76 changed passages.

| Lines (at `e5cf593`) | Before | After | Count |
|---|---|---|---|
| 14, 66, 87 | `$R$` | `R` | 3 |
| 14, 16, 19, 33, 65, 68, 77, 87, 121, 163, 164, 175, 176 | `$X$` | `X` | 13 |
| 15, 66, 87 | `$\operatorname{Spec} R$` | `Spec R` | 3 |
| 15, 16, 20, 67, 70, 88, 175 | `$\Omega^1_{X/R}$` | `Ω¹_{X/R}` | 7 |
| 17, 67, 110, 110, 121, 164 | `$M$` | `M` | 6 |
| 17, 68 | `$\varphi : M^{\otimes 2} \cong \Omega^1_{X/R}$` | `φ : M^{⊗2} ≅ Ω¹_{X/R}` | 2 |
| 18 | `$\omega_X^{\otimes 1/2}$` | `ω_X^{⊗1/2}` | 1 |
| 22, 69, 82 | `$M^{\otimes 2}$` | `M^{⊗2}` | 3 |
| 23, 82 | `$M \otimes (M \otimes \mathcal{O}_X)$` | `M ⊗ (M ⊗ 𝒪_X)` | 2 |
| 25 | `$M \otimes M \cong \Omega^1_{X/k}$` | `M ⊗ M ≅ Ω¹_{X/k}` | 1 |
| 25, 99, 122, 165 | `$\mathcal{O}_X$` | `𝒪_X` | 4 |
| 25, 83, 100, 123 | `$M \otimes M$` | `M ⊗ M` | 4 |
| 28 | `$L = \Omega^1_{X/R}$` | `L = Ω¹_{X/R}` | 1 |
| 28 | `$L$` | `L` | 1 |
| 37, 163, 166 | `$(M, \psi)$` | `(M, ψ)` | 3 |
| 37, 122, 164 | `$\psi : M \otimes M \cong \Omega^1_{X/R}$` | `ψ : M ⊗ M ≅ Ω¹_{X/R}` | 3 |
| 69 | `$= M \otimes (M \otimes \mathcal{O}_X)$` | `= M ⊗ (M ⊗ 𝒪_X)` | 1 |
| 72 | `$(M, \varphi) \to (M', \varphi')$` | `(M, φ) → (M′, φ′)` | 1 |
| 72 | `$e : M \cong M'$` | `e : M ≅ M′` | 1 |
| 73 | `$\varphi' \circ e^{\otimes 2} = \varphi$` | `φ′ ∘ e^{⊗2} = φ` | 1 |
| 74 | `$2$` | `2` | 1 |
| 77 | `$k$` | `k` | 1 |
| 77, 78 | `$0$` | `0` | 2 |
| 90 | `$S$` | `S` | 1 |
| 99 | `$M \otimes M \cong \Omega^1_{X/R}$` | `M ⊗ M ≅ Ω¹_{X/R}` | 1 |
| 100, 121, 165 | `$(M, \varphi)$` | `(M, φ)` | 3 |
| 110, 139 | `$\varphi$` | `φ` | 2 |
| 125, 166 | `$\psi$` | `ψ` | 2 |
| 139 | `$\psi \circ e$` | `ψ ∘ e` | 1 |
| 140 | `$e$` | `e` | 1 |

## 3. Formulas kept in LaTeX

Both are in `GLCinLean/CategoryTheory/Monoidal/TensorPow.lean`:

| Line | Declaration | Formula | Reason |
|---|---|---|---|
| 274 | `tensorPowFunctor_ε_succ` | `$𝟙 ≅ 𝟙 ⊗ 𝟙 \xrightarrow{𝟙 ◁ ε_n} 𝟙 ⊗ 𝟙^{\otimes n}$` | The arrow has the label 𝟙 ◁ εₙ written over it. Unicode has no arrow with a label, and a plain form would need new words, such as "followed by the map 𝟙 ◁ εₙ". |
| 280 | `tensorPowFunctor_η_succ` | `$𝟙 ⊗ 𝟙^{\otimes n} \xrightarrow{𝟙 ◁ η_n} 𝟙 ⊗ 𝟙 ≅ 𝟙$` | The same reason, with the label 𝟙 ◁ ηₙ. |

No formula with nested sub- and superscripts, fraction or large operator needed LaTeX. With the conventions of section 1, each reads clearly in plain text: the nested forms keep their grouping by braces (`Bun_{N,ρ(ω_X)}`, `β_{X^{⊗n}, Y}`, `𝔤_{𝒫⁰}`), the only fraction is ½, and the only large operator has a one-letter index (`⋃ₙ C^{≥-n}`).

## 4. Places where the plain-text form may not keep the exact meaning

1. Braces with two jobs. In `Ψ_{Nilp,{0}}` (`Conjecture.lean` 45, 258, 262, 285, 403 and 436 alone, and in the longer formulas at 265, 278, 409, 423 and 426; `GLCinLean.lean` 45, in a longer formula) and `Ξ_{{0},Nilp}` (`Conjecture.lean` 281), the outer braces group the subscript and the inner braces are the set {0}. LaTeX before: `$\Psi_{\mathrm{Nilp},\{0\}}$`, `$\Xi_{\{0\},\mathrm{Nilp}}$`. Plain text now: `Ψ_{Nilp,{0}}`, `Ξ_{{0},Nilp}`. A reader who knows [GLC1] reads it correctly, but the two kinds of braces look the same.
2. The shift after a superscript. `Conjecture.lean` 375: before `$\exp \in \mathrm{Dmod}(\mathbb{G}_a)^{\heartsuit}[-1]$`, now `exp ∈ Dmod(𝔾ₐ)^♥[-1]`. In LaTeX, only ♥ is a superscript and [-1] is the shift of the heart. In plain text, [-1] could be read as part of the superscript.
3. Subscript before superscript. `GLCinLean.lean` 52 and `Conjecture.lean` 45, 316–317: before `$\mathrm{Loc}^{\mathrm{spec}}_{\check G}$`, now `Loc_Ǧ^spec`. `Conjecture.lean` 242: before `$\det^{\frac{1}{2}}_{\mathrm{Bun}_G}$`, now `det_{Bun_G}^½`. `Conjecture.lean` 46 and 357: before `$\mathrm{Poinc}^{\mathrm{Vac,glob}}_{G,!}$`, now `Poinc_{G,!}^{Vac,glob}`. LaTeX renders both orders the same, so the meaning is the same, but the source order differs from the papers' usual writing.
4. A Lean name inside a formula. `TensorPow.lean` 30, the display of the module doc comment: before `$$μ_{n+1}(X, Y) = \mathrm{tensorμ}(X, X^{\otimes n}, Y, Y^{\otimes n}) ≫ (X ⊗ Y) ◁ μ_n(X, Y),$$`, now ``μₙ₊₁(X, Y) = `tensorμ`(X, X^{⊗n}, Y, Y^{⊗n}) ≫ (X ⊗ Y) ◁ μₙ(X, Y),``. The original used `tensorμ`, which is the Mathlib name `CategoryTheory.MonoidalCategory.tensorμ`, as a function in mathematical notation. Now it is in backticks, because the rule puts Lean names in backticks, and it is applied with parentheses, as the formula has it.
5. Mathematics that was in backticks and is now plain text:
   - `TensorPow.lean` 26–27: before ``with `ε₀ = 𝟙` and `μ₀` the left unitor``, now `with ε₀ = 𝟙 and μ₀ the left unitor`. ε₀ and μ₀ are the comparisons for n = 0, in the notation εₙ and μₙ of the same paragraph, and not Lean names. I left `` `n = 0` ``, `` `n + 1` `` and `` `𝟙_ C` `` in backticks, because they are Lean expressions.
   - `GLCinLean.lean` 128 and 130 ([GRQCoh] item): before ``prints `f^* : QCoh(Y′) → QCoh(Y)`.``, now `prints f^* : QCoh(Y′) → QCoh(Y).`. The backticks may have marked a literal quotation of the misprinted display. The plain text still says "prints", but it no longer marks the quotation as literal text.
   - `GLCinLean.lean` 95 and 101: before ``the `!`-tensor product`` and `` `!`-pullbacks``, now `the !-tensor product` and `!-pullbacks`. The `!` is the upper shriek of the papers.
6. A word that is also a Lean name. `Enhanced.lean` 167, 174, 189, 193, 198 and 223: before `$\mathrm{DGCat}$`, now `DGCat`, the ∞-category of DG categories of [AGKRRV]. The Lean type `DGCat k` of the same file has the same name. In LaTeX, the upright font told the two apart; in plain text, only the backticks of the Lean name do.

## 5. Results of the checks

All checks ran in the worktree, on the final state of the files.

- Comment-stripping comparison. The script `strip_compare.py` (in the session scratchpad) removes `--` comments to the end of the line and nested `/- … -/`, `/-- … -/` and `/-! … -/` comments, and keeps string literals. It compares each of the 7 files at `e5cf593` with the new version. Result: identical for all 7 files (`GLCinLean.lean`: 309 characters of code, `Placeholder.lean`: 208, `Conjecture.lean`: 3347, `Enhanced.lean`: 2397, `TensorPow.lean`: 14034, `RootTwo.lean`: 3843, `Theta.lean`: 3136). As a negative test, a copy of `Conjecture.lean` with `rank : ℕ` changed to `rank : ℤ` gave "DIFFERENT".
- `lake build`: passed (10051 jobs). The only warning is "declaration uses `sorry`" for the main theorem.
- `lake lint`: passed ("Linting passed for GLCinLean").
- `lake exe tracker lint`: no errors. It prints 61 warnings, all about `desc` and `deps` fields in `plans/` for declarations that exist. This change does not touch `plans/`.
- `lake env lean tools/check-statement-axioms.lean`: 31 declarations checked. Only `GLCinLean.Statement.exists_isLanglandsFunctor_and_forall_isLanglandsFunctor_imp_isEquivalence` shows `sorryAx`, and its axioms are `propext`, `sorryAx`, `Classical.choice` and `Quot.sound`. All other declarations depend only on `propext`, `Classical.choice` and `Quot.sound`.
- Markdown rendering. Each changed doc comment, before and after, was rendered with Pandoc's CommonMark reader with `$` math enabled. The paragraphs, list items, headings, emphasis and links are the same before and after in all 97 changed comments. The number of code spans differs only by the 22 passages of section 1 and the one `tensorμ` of section 4, item 4.
- No line is longer than 100 characters.

## 6. Problems of content noticed and not fixed

1. Two notations for one sheaf. The doc comments of `Setting` in `Conjecture.lean` (lines 156 and 216 at `e5cf593`) write the relative differentials as Ω_{X/k} (before `$\Omega_{X/k}$`). `Theta.lean` writes them as Ω¹_{X/R} and Ω¹_{X/k} (before `$\Omega^1_{X/R}$`). The square root is ω_X^{1/2} in `Conjecture.lean` and ω_X^{⊗1/2} in `Theta.lean` line 18 (the latter quotes the papers' notation). This was so before the change.
2. The ∞-category DGCat and the Lean type `DGCat` share a name (section 4, item 6). A different word in the prose, such as "the ∞-category of DG categories", would remove the ambiguity, but it would change the wording.
3. The first paragraph of the module doc comment of `Conjecture.lean` begins "Let k be an algebraically closed field of characteristic 0" and then states what [GLC1] Cor. 1.6.5 and Conj. 1.6.7 say. [GLC1] §0.1.1 takes a field of characteristic 0 that need not be algebraically closed. The section "The ground field" of the same doc comment records this restriction, so nothing is wrong, but a reader of the first paragraph alone could take algebraic closure as a hypothesis of [GLC1].
4. The plain-text formulas with `^*` (`χ^*(exp)` and `add^*(exp)` in `Conjecture.lean`, `𝔻(i^*A)` and `f^*` in `GLCinLean.lean`) render correctly now, because no paragraph or list item has two asterisks that CommonMark would pair. A later edit that puts two such formulas into one paragraph could turn the text between them into italics. Writing `^\*` would prevent this; I did not add these escapes, because no rendering is wrong now.
