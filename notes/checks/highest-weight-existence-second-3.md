## Verdict — one open objection

**`docs/worker-targets/targets.md:218,221` — the shared lemma on integral cocharacters lacks a dependency that prevents two workers from writing it independently.**

All three objections of round 2 are resolved. The Conrad source check closes. All three items named in the brief can start independently now.

## 1. Open objection

### 1.1 The shared lemma needs one owner

**Mismatch — `docs/worker-targets/targets.md:218,221`.**

Line 218 assigns the lemma on prescribed integral values on the simple roots to `highest-weight-root-order`. Line 221 instructs `dominant-weight-multiple-highest-weight` to state the same lemma whenever it is absent from main.

`RootPairing.Base.exists_forall_root'_eq`, `LinearAlgebra/RootSystem/Chamber.lean:672–679`, requires a field. The rational base change and clearing of denominators are necessary. I found no existing declaration supplying the integral conclusion.

Every prerequisite of line 218 is a transitive prerequisite of line 221. But line 218 itself is absent from the prerequisites of line 221. Consequently both workers can start while neither has published the lemma. They can also encounter the other's unmerged proof, which they cannot use under `targets.md:3` and `docs/worker-targets/README.md:44,47`.

**Replacement text — line 221, step (b)**

> Apply the lemma on prescribed values on the simple roots of `highest-weight-root-order`, with `a_α = 1` and `a_β = 0` for the other simple roots `β`. It gives a cocharacter `l` with `⟨α, l⟩ > 0` and `⟨β, l⟩ = 0` for the other simple roots.

Add `highest-weight-root-order` to the existing `needs:` list of line 221. Keep the general lemma at line 218.

I checked that the additional dependency preserves acyclicity. All 325 identifiers resolve.

## 2. The objections of round 2

### 2.1 Overlap with Forgejo #18508 — resolved

**Agree — `docs/worker-targets/targets.md:214`.**

I checked the [Forgejo patch](https://git.taucetiproject.org/TauCetiProject/TauCeti/pulls/18508/files), still open at `774ce93b86a6`. It contains all four declarations named in the revised item, including the epimorphism argument in `Dynamic/BigCell.lean:190–192` and the reverse coordinate map and inversion comparison at lines 90 and 133.

The proposed local proofs work independently. The forward order uses `Dynamic/BigCell.lean:82` on the two tensor inclusions. The reverse order uses `Dynamic/Opposite.lean:103` and `Subgroup.mul_injective_of_disjoint`. Neither needs a declaration from the pending pull request.

The general fraction-field and positive-power lemmas and their applications remain outside that pull request. The numbering of (4) is preserved.

### 2.2 Roadmap justification for the rank-one consequence — resolved

**Agree — `docs/worker-targets/targets.md:211,223` and `plans/Roadmap/ReductiveGroups/HighestWeight.toml:6`.**

[§10A, lines 6673–6687](https://github.com/TauCetiProject/TauCetiRoadmap/blob/230c8bd5cadabbb469162d085af70679d5c63eda/TauCetiRoadmap/ReductiveGroups/README.md#L6673-L6687) requires the root coefficient operators, weight shifts, toral equations and actual root relations. [§7.6, lines 3377–3400](https://github.com/TauCetiProject/TauCetiRoadmap/blob/230c8bd5cadabbb469162d085af70679d5c63eda/TauCetiRoadmap/ReductiveGroups/README.md#L3377-L3400) supplies the rank-one normalization.

The differential comparison and commutator advance this target. The lowering assertion belongs in the same pull request. The four listed prerequisites suffice. The renamed item is referenced consistently.

### 2.3 Account of the pin — resolved

**Agree — `plans/Roadmap/ReductiveGroups/HighestWeight.toml:6`.**

The two diagonal root data exist at `GeneralLinear/Root/Datum.lean:125` and `SpecialLinear/DiagonalTorus/RootDatum.lean:110`.

The revised distinction between the open defined by minors and schematic density agrees with `Chevalley/BigCell/Open.lean:14–27,65–80` and `Chevalley/BigCell/Dense.lean:55–57,747`. The latter expressly leaves the scheme isomorphism open.

## 3. Other revised worker items

All line numbers refer to `docs/worker-targets/targets.md`.

| Line | Verdict | Reason |
|---|---|---|
| 200 | Agree | The algebraic-closure argument now uses the definition of the Borel property in `Borel/Basic.lean:148–150`. |
| 210 | Agree | `Dynamic/BigCell.lean:190,204,315,342` supplies both density statements and geometric connectedness. |
| 216 | Agree | `Subcomodule/ExteriorPower.lean:73–74,109–117` permits arbitrary ambient dimension. Finiteness of `N` excludes the junk `finrank`. `Dynamic/ClosedImmersion/Parabolic.lean:44–46` supplies the inclusion. |
| 218 | Agree | Rational base change and clearing denominators give the stated general lemma. |
| 220 | Agree | The real base change precedes the cone comparison. `BaseChange/Basic.lean:220–222` supplies the reflection comparison. |
| 221 | Mismatch | The mathematics is correct. The shared lemma requires the dependency in §1.1. |
| 222 | Agree | The induced rational comodule carries no unintended finite-dimensionality assumption. |

The other changed `needs:` lists are complete. I found the cited existing declarations at the pins or on Tau Ceti main, with the four pending Forgejo declarations correctly identified separately.

## 4. Conrad source check — closed

**Agree — `GLCinLean.lean:216–239`, `docs/papers.md:31`, `HighestWeight.toml:6,8`.**

I compared the converted pages with printed pages 43–45 of the pinned PDF. :codex-file-citation{path="/Users/why/Documents/Projects/GLCinLean/references/papers/ConradRGS/luminysga3.pdf" purpose="source"}

The evidence in `references/papers/ConradRGS/src/luminysga3-excerpt.tex` is complete.

| TeX lines | Evidence |
|---|---|
| 41–45 | The hypotheses and the closed chamber of (1.5.3). |
| 48–57 | Theorem 1.5.6 places the highest weight in \(C\), then asserts existence for every \(\lambda\in X(T)\). |
| 65–66, 72–74 | Theorems 1.5.7 and 1.5.8 impose dominance. |
| 93–95 | Example 1.5.10 gives the positive root \(2\), the nonnegative chamber and the characteristic-zero symmetric powers. |

`conversion-findings-luminysga3-excerpt.md:104–106,124–131` agrees with the printed text. The PDF checksum matches `docs/references.bib:122–127`. The proposed repair \(\lambda\in C\) is correct.

## 5. Independent starts

| Item | Can start now, alone? | Evidence |
|---|---|---|
| `simple-module-highest-weight`, line 213 | **Yes** | `dynamic-big-cell` is complete. Tau Ceti main `Dynamic/HighestWeight.lean:140,178,277,309,328,427` supplies the needed ingredients. |
| `dynamic-big-cell-fraction-field`, line 214 | **Yes** | The sole prerequisite is complete. The revised local argument removes the dependency on Forgejo #18508. |
| `adjoint-weights-kernel-central`, line 217 | **Yes** | `DiagonalizableGroup/Centralizer/Tangent.lean:357–367`, `Centralizer/Smooth.lean:177`, `HopfIdeal/Smooth/LieAlgebra.lean:89` and `DiagonalizableGroup/Central.lean:201` suffice without a root datum. |

## 6. Smaller remarks

**`docs/worker-targets/targets.md:223` — reuse the existing coefficient operators.** `AdditiveGroup/DividedPower.lean:328–346,417–420` already constructs the operators in every degree. `AdditiveGroup/ConjugationWeight.lean:281–287` gives the weight shift under the conjugation-weight hypothesis.

Suggested replacement for the account of the higher degrees:

> For the coordinate map `x` of each root subgroup use `TauCeti.AdditiveGroup.dividedPower V x.toCoalgHom 1`. The coefficient expansion exists in every degree, and `BialgHom.HasConjugationWeight.dividedPower_mem_weightSpace` gives the shifts under its hypothesis. Prove the degree-one differential comparison and commutator here. The higher toral and root relations remain outside this item.

**`docs/worker-targets/targets.md:223` — specify the normalization in the GL₂ check.** The diagonal torus alone leaves the parametrizations of the two root subgroups undetermined. Conjugating the rank-one homomorphism by \(\operatorname{diag}(u,1)\) scales the two operators by \(u\) and \(u^{-1}\).

Suggested replacement:

> For the standard module of `GL₂`, take the diagonal torus, `β = ε₁ − ε₂` and the standard inclusion `SL₂ ↪ GL₂`. Then `E_β = E₁₂` and `E_{−β} = E₂₁`.

## Review scope

I checked `4bafe2c` against its parent `4a57d1e`, Mathlib `3b556f815b81`, Tau Ceti `234714a1a489`, and the existing declaration scan of Tau Ceti `origin/main` at `98f1a4b6f141`.

The change adds no Lean declaration. No blind reading or new declaration-signature check applies. I changed no file and ran no build.