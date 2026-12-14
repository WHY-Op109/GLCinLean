# Independent check, round 5 — `3b0e2b6`

**Verdict — O10 is answered. I agree with the revised plan.** Two qualifications concern wording only. Neither affects the construction or requires a change of route.

I checked `git diff c9d3dc8 HEAD`, including the answers in commits `454c01f` and `3b0e2b6`. I confined the mathematical review to the changed claims.

Plan paths below are relative to `plans/GLCinLean/` unless indicated otherwise. `Satake/` abbreviates `GeometricLanglands/Satake/`. Paper paths are relative to `references/papers/`.

## 1. Wording qualifications

Both concern `Satake/Factorization.toml:6`.

### Step B — the finite-type exception

The assertion that \(\mathfrak L^+(G)_S\times_S Z\) is not of finite type needs the positive-dimension qualification stated before step A, and a nonempty stage.

For the trivial group the product is \(Z\) itself. For an empty stage it is empty. The trivial group is expressly within the plan, including `GeometricLanglands/Examples/Point.toml:13,20`.

See `AlgebraicGeometry/LoopGroups/Basic.toml:6`, clauses (2) and (5), `LoopGroups/Ran.toml:6`, clause (6), and [Crystals] §2.3.2, `1111.2087v4/src/Crystalstext.tex:1360–1370`.

**Exact replacement** for the sentence beginning “The scheme 𝔏⁺(G)_S”:

> When dim G > 0 and Z is nonempty, 𝔏⁺(G)_S ×_S Z is not locally of finite type, so DModules.RightCrystals does not apply to it. For every G, equivariance for 𝔏⁺(G)_S on Z is defined by the common equivariance for the sufficiently high jet groups, using the finite-type charts of DModules.EquivariantIndscheme.

**Wording only.** The jet construction works unchanged for the trivial group.

### Step C — pullbacks along unit sections

The assertion that these pullbacks are not t-exact up to a shift likewise needs qualification. For the trivial group every unit section is an identity.

For positive relative dimension \(r\), the intended warning is correct. Already for \(Z=\operatorname{Spec}k\), with projection \(p:H\to Z\) and unit \(s:Z\to H\), both \(s_*k\) and \(p^!k[-r]\) belong to the heart, whereas
\[
s^!s_*k\simeq k,\qquad s^!p^!k[-r]\simeq k[-r].
\]
No single shift makes both images lie in the heart.

See [Crystals] Proposition 4.2.5, `Crystalstext.tex:2382–2393`, and [RaskinCPSI] §1.48 and footnote 21, `RaskinCPSI-2018-09-05/src/cpsi.tex:558–560,579–580`.

**Exact replacement** for the clause beginning “the pullbacks along the unit sections”:

> The unit sections are closed embeddings. Their extraordinary pullbacks need not be t-exact up to any shift, and the construction does not use them.

**Wording only.** The restriction to face maps proves the required assertion independently of this warning.

## 2. O10 and `Satake.factorizationSphericalCategory`

**Agree**, subject to the two wording qualifications above.

### Closed embeddings of singular stages

`Satake/Factorization.toml:6`, introductory paragraph.

The argument is valid. The bounded stages admit quasi-projective presentations. For a closed embedding \(i:Z\hookrightarrow Z'\), choose a closed embedding \(j:Z'\hookrightarrow M\) into a smooth scheme. Both \(j_*\) and \((ji)_*\) are t-exact, and \(j_*\) is fully faithful. Consequently \(i_*\) is t-exact. For the twisting one can check this after étale-local trivialization on the larger stage.

[Crystals] Proposition 4.2.5, `Crystalstext.tex:2380–2393`, in fact states the result directly for arbitrary closed embeddings of DG schemes.

### A. Invariant stages and descent to jets

**Agree.**

The passage works over collisions. To see the uniform bound, take a faithful representation containing the adjoint representation as a summand and use bounded lattice charts. Writing \(\mathcal I\) for the ideal of \(D\), impose
\[
\mathcal I^N E\subseteq L\subseteq\mathcal I^{-N}E.
\]
The congruence kernel of level \(2N\), for \(N\geq1\), acts trivially on \(\mathcal I^{-N}E/\mathcal I^NE\). It therefore fixes the bounded lattice data. On the adjoint summand it also acts trivially on the finite quotients computing the relative determinant. The determinant linearization and its square-root gerbe thus descend to a sufficiently high common jet level.

This argument uses the Cartier divisor with its multiplicities and remains valid when graphs collide. It also applies to bounded nonreduced stages. The reduced Schubert varieties alone need not present the full Grassmannian.

Evidence:

- [GLys] §§2.3.2, 5.2.1 and Theorem A.3.7, `1608.00284v7/src/text.tex:2287–2290,4855–4881,6805–6808`.
- [GLC2] Proposition 10.1.11, proof, `2405.03648v3/src/Loc.tex:10970–10993`, for the common-lattice formula.
- [GLC2] §§B.14.1–B.14.2, `Loc.tex:26057–26063,26106–26135`.
- [DhillonLysenkoRan] §A.2.1, `2508.01527v2/src/SI_IC_parab_Ran_v4.tex:4923–4936`.

The division of work is correct. At a point the Schubert action is `plans/Roadmap/SheafTheoreticSmithTheory/SchubertStratification.toml:6`, clause (3). The supplied roadmap, `SheafTheoreticSmithTheory/README.md:549–551,571,593`, explicitly requires it. The family and twisting arguments remain obligations here.

### B. Independence of the jet level

**Agree.**

For successive levels the square-zero ideal \(\mathcal I^n/\mathcal I^{n+1}\) gives a kernel represented by the vector bundle associated with
\[
\pi_*\bigl(\mathfrak g\otimes_k
                 \mathcal I^n/\mathcal I^{n+1}\bigr),
\qquad \pi:D\to S.
\]
Consequently a higher-level kernel is an iterated extension of vector groups. This assertion allows nontrivial vector bundles over \(S\).

The maps between the corresponding terms of the action groupoids are torsors under products of these kernels. Extraordinary pullback is fully faithful, also after twisting, by local trivialization and descent.

The induced functor on totalizations is an equivalence. It is fully faithful in each degree and an equivalence in degree zero. Every component of a descent object is obtained by pullback from degree zero, so it belongs to the appropriate essential image. This also gives compatibility with further levels. For nested stages one uses a common sufficiently high level.

The finite-chart definition is legitimate. The comparison with full arc-group descent uses the pro-unipotent kernel acting trivially at the chosen stage.

Evidence:

- [ArinkinGaitsgory] §12.2.1, `1201.6343v4/src/singsupp.tex:8107–8123`, explicitly gives the pointwise equivalence.
- [DG2] Lemmas 10.3.3 and 10.3.6, `1108.5351v3/src/Finiteness.tex:8683–8697,8707–8736`, give full faithfulness and the corresponding equivalence for unipotent gerbes.
- [ChenNearbyCycles] §B.2.6 and the proof of Lemma B.4.1, `2008.09349v3/src/main.tex:4016–4020,4055–4056,4083–4084`, give the pro-unipotent invariance and the totalization argument.

### C. Relative dimension and descent of truncations

**Agree.**

The finite locally free divisor \(nD\) has degree \(n|I|\) over \(X^I\), including over collisions. Weil restriction of the smooth group gives the claimed relative dimension
\[
r=n\deg(D)\dim G.
\]
For a single fixed disc, \(\deg(D)=1\).

The stated automorphism identifies the action map with the projection. The other face maps are projections or multiplication maps between adjacent factors, again smooth of relative dimension \(r\). The normalization \(f^![-r]\) is correct for the right t-structure.

Equivalently, in simplicial degree \(m\) use the t-structure detected after shifting by \([-mr]\). Every coface pullback is then t-exact between the corresponding shifted t-structures. Truncations descend.

The restriction to injective maps is justified explicitly by [DhillonLysenkoRan] §A.1.4, `SI_IC_parab_Ran_v4.tex:4840–4854`, which cites the cofinality of the opposite inclusion. Its dual gives the required assertion about limits.

I checked the degree convention against the printed [RaskinCPSI], page 15, as well as `cpsi.tex:558–560,579–580`.

### D. Passage to the union and uniqueness

**Agree.**

The compatible limit along extraordinary restrictions is equivalently the colimit along closed pushforwards. The connective part is generated under colimits by the connective objects of the stages. Coconnectivity is detected by extraordinary restrictions. These descriptions give the asserted t-structure and compatibility with filtered colimits.

The forgetful functor is conservative and t-exact. Such a functor detects both truncation bounds, proving uniqueness.

See [Crystals] §§4.3.1–4.3.2 and Lemmas 4.3.3 and 4.3.5, `Crystalstext.tex:2532–2554,2561–2589,2591–2597`. The spherical characterization is also stated in [FactorizableDerivedSatake] §6.2, `2310.19734v2/src/satake.tex:2408–2412`.

**Disposition of O10.** The revised node supplies all three steps requested in round 4. It explicitly requires descent of both the action and the twisting, establishes independence of the jet level, and applies the smoothness argument to the finite-type quotient. O10 is answered.

## 3. Other changed nodes

### `Satake.halfTwistedHeart_equiv_untwistedHeart` — agree

`Satake/HalfTwistedHeart.toml:6`.

The specified source of the equivalence is now exactly the regular holonomic, finite-Schubert-support part of the half-twisted heart. Untwisting preserves these conditions. The restriction agrees with `Satake/Spherical.toml:6–7` and `AlgebraicGeometry/DModules/RegularHolonomic.toml:6`.

[MV] §2, `math-0401222v5/src/Satake.tex:903–908,1146–1157`, presents the spherical perverse category through its finite-dimensional invariant stages. [GLC2] Remarks 1.1.4, 1.1.7 and 1.1.12, `Loc.tex:1732–1740,1771–1779,1842–1850`, distinguish the trivialization from its factorization compatibility.

For the trivial group the restricted equivalence concerns finite-dimensional vector spaces, as required.

### `CategoryTheory.IsSemisimpleObject` — agree

`plans/Roadmap/EtaleDualityAndPerverseSheaves/SemisimpleObject.toml:6`.

The revised list of hypotheses for `TauCeti.complementedLattice_iff_exists_iso_sigma` is accurate. See `TauCeti/CategoryTheory/Semisimple/Coproduct.lean:69,87,100,122–126` at the pin.

The attribution to roadmap §5.5 is also accurate. I checked the supplied checkout at `e2c15778`, `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/README.md:5200–5205,5221–5227,5253–5260`.

The roadmap states the finite decomposition, finite biproduct closure and finite-length-category subquotient result. Its checks include the zero object and finite-dimensional modules over a field. The additional comparisons are correctly identified. `STATUS.md:33,111` and `docs/worker-targets/targets.md:293` agree with the worker-item qualification.

The existing simple-object, zero-object and binary-biproduct constructions remain correctly assigned to `TauCeti/CategoryTheory/Semisimple/Basic.lean:104–140`.

## 4. Dependencies, citations and checks

`Satake/Factorization.toml:7–8`.

Both added dependencies are appropriate. Both were already reachable through `Satake.sphericalHeart`, with the crystal comparison reached through `DModules.IsRegularHolonomic`. Neither adds a reverse path or changes the transitive dependency set.

All newly added paper locators resolve correctly. In particular, [DhillonLysenkoRan] §A.4.1, `SI_IC_parab_Ran_v4.tex:4968–4979`, assumes the finite-type quotient in families, exactly as the revised source field says. The plan retains responsibility for establishing that hypothesis.

| Check | Result |
|---|---:|
| Statement-plan declarations | 385 |
| Statement-plan modules | 215 |
| Statement module cycles | 0 |
| Combined declarations | 607 |
| Combined declaration cycles | 0 |
| Unconfirmed upstream declaration/module pairs | 0 of 1,060 |

The combined module graph retains the three documented nontrivial strongly connected components of sizes 2, 2 and 30. The difference introduces no cycle.

Tracker lint with the existing read-only cache reports no errors and the 61 documented superseded-field warnings. `tools/check-module-cycles.py`, `tools/check-upstream-names.py` and `git diff --check` pass.

I checked Mathlib at `a7bad5ae42e3`, Tau Ceti at `b38e00ea26b2` and local Tau Ceti `origin/main` at `36c3a6a1a733119b5df3dc6028e26d69ecca6a8c`. An in-memory scan reproduced the existing list of 1,875 new declarations exactly. Signature search found the previously identified elementary decomposition results and no duplicate of the proposed single-object predicate.

I found no further breach of the source, writing, generality or example requirements. The difference introduces no Lean declaration, placeholder, proposition field or doc comment requiring a blind reading. I changed no file.

no open objection