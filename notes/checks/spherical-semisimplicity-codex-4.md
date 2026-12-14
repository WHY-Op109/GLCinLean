# Independent check, round 4 — `c9d3dc8`

**Verdict — O8 and O9 are answered. One new objection remains open.**

I checked the changes from `4b5ba0d` to `c9d3dc8`, including the answers in the commit message. I confined the mathematical review to the changed claims.

Plan paths below are relative to `plans/GLCinLean/` unless indicated otherwise. `Satake/` abbreviates `GeometricLanglands/Satake/`. Paper paths are relative to `references/papers/`.

## 1. Open objection

### O10. Mismatch — smoothness of the action and projection of the arc group

**The proposed existence argument is wrong as written. The intended t-structure and the mathematical route are sound.**

`Satake/Factorization.toml:6` now says that on each Schubert piece the action map and the projection are smooth of the same relative dimension, so their extraordinary pullbacks are t-exact up to the same shift.

For the stated group \(\mathfrak L^+(G)\), this is false.

Take \(G=\mathbb G_m\), a fixed point \(x\) and the Schubert variety \(Z=\mathrm{Gr}^{\leq 0}=\operatorname{Spec}k\). Both maps are then the structure map
\[
\mathfrak L^+(\mathbb G_m)\times Z\longrightarrow Z.
\]
After choosing a coordinate, its source is
\[
\operatorname{Spec} k[a_0,a_0^{-1},a_1,a_2,\ldots].
\]
This map is not locally of finite presentation. Its tangent space at the identity has infinite dimension. Restricting the Grassmannian to a finite-dimensional Schubert variety has left the full arc group in the source.

The relevant evidence is as follows.

- `AlgebraicGeometry/LoopGroups/Basic.toml:6`, clause (2), records the failure of finite type for positive-dimensional groups.
- `AlgebraicGeometry/LoopGroups/Ran.toml:6`, clauses (1) and (4), presents the arc group as a limit of smooth finite-type group schemes.
- `Mathlib/AlgebraicGeometry/Morphisms/Smooth.lean:126–136,234–238` gives the finite-presentation requirement for smoothness and smoothness of specified relative dimension.
- [GLC2] §§B.14.1–B.14.2, `2405.03648v3/src/Loc.tex:26057–26063,26106–26135`, gives the pro-smooth presentation and the unipotent kernels between the finite quotients.

The missing step is passage to a **sufficiently high finite jet quotient on each bounded stage**.

At a point, [ArinkinGaitsgory] §12.2.1, `1201.6343v4/src/singsupp.tex:8107–8123`, makes exactly this passage. The action on each invariant finite-dimensional closed subscheme factors through a finite-dimensional quotient with pro-unipotent kernel. Equivariance for that quotient gives the same category.

The local factorization of the action is also an obligation of `plans/Roadmap/SheafTheoreticSmithTheory/SchubertStratification.toml:6`, clause (3). The required jet level depends on the Schubert bound.

For families, [DhillonLysenkoRan] §A.4.1, `2508.01527v2/src/SI_IC_parab_Ran_v4.tex:4968–4979`, explicitly assumes such a finite-type quotient for each invariant stage over the base. The presentation of the group alone does not establish this property of its action.

**Sufficient correction.** In `Satake.factorizationSphericalCategory`, require the following argument.

1. On each bounded invariant stage \(Z\) over \(S=X^I\), including over collisions, and on the fibre at a point, pass to a smooth finite-type jet quotient \(H\) through which the action and its twisting descend.
2. Justify the equivalence of equivariance for \(H\) and for the full arc group using the pro-unipotent congruence kernel, compatibly with increasing the jet level and the stage.
3. The action and projection \(H\times_S Z\rightrightarrows Z\) are then smooth of the same relative dimension \(r\). The automorphism \((h,z)\mapsto(h,hz)\) identifies the two maps. Consequently \(a^![-r]\) and \(p^![-r]\) are t-exact, and the truncations descend.

This correction can be made within the existing node. It does not require changing the intended spherical category or its t-structure.

## 2. Disposition of round 3

### O8. Prerequisites of the spherical t-structure — answered

**Agree.**

`Satake/Factorization.toml:7` adds both requested dependencies.

- `Satake.sphericalHeart` brings in the finite Schubert stratifications, the perverse heart, regular holonomicity and the finite-type right t-structure.
- `DModules.twistedExtraordinaryPullback` supplies the pullbacks used in twisted equivariant descent.

The dependency on `Satake.halfTwistedHeart_equiv_untwistedHeart` is correctly absent. `Satake/HalfTwistedHeart.toml:7` already has the dependency in the opposite direction.

The new edges resolve the dependency objection. O10 concerns the new mathematical explanation of existence.

### O9. Pinned declarations — answered

**Agree.**

`Satake/RegularSphericalObject.toml:6`, clause (3)(i), now names `TauCeti.Comodule.cofree` and `TauCeti.Comodule.Hom.cofreeUnit` with the correct module.

At the pin, `TauCeti/Algebra/Coalgebra/Comodule/Cofree/Basic.lean:154–189,254–277` gives the cofree comodule and the bundled comodule morphism whose underlying linear map is the coaction. For the regular comodule that map is comultiplication. See also `TauCeti/Algebra/Coalgebra/Comodule/Basic.lean:223–235`.

`AlgebraicGeometry/Group/WeightsRootDatum.toml:6`, Step 5, now names `TauCeti.twoWeylVector` and `TauCeti.coroot'_twoWeylVector` with the correct module.

`TauCeti/LinearAlgebra/RootSystem/Weyl/Vector.lean:115–134,152–166` supplies the positive-root sum and its pairing \(2\) with each simple coroot. The application uses the integral root datum. The characteristic-zero hypothesis on the coefficient ring is satisfied by \(\mathbb Z\) and imposes no additional condition on \(k\).

## 3. Other changed claims

### `Satake.factorizationSphericalCategory` — agree apart from O10

`Satake/Factorization.toml:6–8`.

**Right t-structure.** The convention is correct. [RaskinCPSI] §1.48 and footnote 21, `RaskinCPSI-2018-09-05/src/cpsi.tex:553–560,579–580`, explicitly identify the perverse t-structure with the right one, with \(\omega_S\) in degree \(-d\) on a smooth scheme of pure dimension \(d\).

[Crystals] §4.2.2 and Proposition 4.2.5, `1111.2087v4/src/Crystalstext.tex:2365–2370,2391–2393`, give the finite-type t-structure, compatibility with filtered colimits and t-exact closed pushforward. Sections 4.3.1–4.3.4, `2534–2554,2567–2593`, describe the passage to indschemes.

[FactorizableDerivedSatake] §6.2, `2310.19734v2/src/satake.tex:2408–2412`, characterizes the spherical t-structure by t-exactness of the forgetful functor.

**Twisting.** Étale-local trivialization is appropriate. The change of trivialization acts by the rank-one local system attached to the torsor and character, preserving the t-structure. See `AlgebraicGeometry/DModules/Twisting.toml:6,13` and [GLys] §§1.7.2–1.7.4, `1608.00284v7/src/text.tex:1992–2008,2022–2039`.

**Finite heart.** The revised condition of regular holonomicity and finite Schubert support agrees with `Satake/Spherical.toml:6–7` and `AlgebraicGeometry/DModules/RegularHolonomic.toml:6–7`. Both properties pass to subquotients. The exact forgetful functor and local untwisting give the corresponding assertion for the half-twisted heart.

**Trivial group.** At a point, the large heart is all vector spaces. Regular holonomicity on the point requires finite dimension. Every vector space has the same finite support, including an infinite direct sum of copies of \(k\). The example now distinguishes the two hearts correctly.

**Citation precision — wording only, no open objection.** In `Factorization.toml:8`, extending the [Crystals] citation through Lemma 4.3.5 would identify the exact assertion of t-exactness for a closed embedding of a scheme into an indscheme. Section 4.3.4 introduces it, and the lemma itself is at `Crystalstext.tex:2595–2597`.

### Nonempty finite sets — agree

`Satake/Factorization.toml:6`, `Cousin.toml:6`, `ChiralHecke.toml:6` and `NaiveFactorization.toml:6`.

The restriction agrees with [GLC2] §B.1.3, `Loc.tex:23028–23033`, [GLys] §9.2.1, `text.tex:6318–6322`, and `AlgebraicGeometry/Ran/Basic.toml:6`. These geometric Ran diagrams require no arity-zero construction.

### `Satake.chiralCousinComplex_concentrated` — same object, different presentation

`Satake/Cousin.toml:6`.

[BDChiral] §3.4.11, equation (3.4.11.1), `BDChiral-2004/src/cha_ch3-excerpt.tex:45–56`, calls the differential component \(d_{T,T'}\) and denotes the suspended chiral product by \(\mu_A[1]\).

Write
\[
 B=j_*j^*(R_X\boxtimes R_X),\qquad D=\Delta_*R_X.
\]
The unshifted chiral product is a degree-zero map \(\mu:B\to D\). Its contribution to the differential is a degree-one map
\[
 B[2]\longrightarrow D[1],
\]
represented as a degree-zero map by \(\mu[2]:B[2]\to D[2]\).

Thus the revised description correctly expresses the suspended chiral product. The other factors carry the identity and the Chevalley signs. The degree increases from \(-|T|\) to \(-|T'|=-|T|+1\).

I checked the formula against the printed text of [BDChiral] :codex-file-citation{path="/Users/why/Documents/Projects/GLCinLean/.claude/worktrees/agent-a1c9844119c6dd366/references/papers/BDChiral-2004/cha_ch3.pdf" purpose="source"}.

### `Satake.naiveFactorizationFunctor` — agree

`Satake/NaiveFactorization.toml:6–7`.

The qualification “in general” is correct. For the trivial group the functor is the identity. For \(\mathbb G_m\), the spherical unit has a nonzero degree-two self-extension supplied by \(H^2_{\mathrm{dR}}(B\mathbb G_m)\), whereas the unit in the derived representation category has none.

See [RaskinCPSI] Remark 6.30.1, Lemmas 6.31.1 and 6.32.1 and §6.33, `cpsi.tex:2110–2132,2157–2178`, and [ArinkinGaitsgory] §§12.2.2 and 12.4.9, `singsupp.tex:8137–8162,8391–8412`.

The finite-dimensional restriction and filtered-colimit extension on the whole pointwise heart are also correct. Every comodule is the directed union of its finite-dimensional subcomodules. Continuity and compatibility of the target t-structure with filtered colimits give precisely the extension in `Satake/RegularSphericalObject.toml:6`, clause (1). The pinned finite-subcomodule results are in `TauCeti/Algebra/Coalgebra/Subcomodule/Finite.lean:171–188,256–280`.

I checked the relevant conventions and formulas against [RaskinCPSI] :codex-file-citation{path="/Users/why/Documents/Projects/GLCinLean/.claude/worktrees/agent-a1c9844119c6dd366/references/papers/RaskinCPSI-2018-09-05/cpsi.pdf" purpose="source"}.

### `CategoryTheory.IsSemisimpleObject` and the provider description — agree

`plans/Roadmap/EtaleDualityAndPerverseSheaves/SemisimpleObject.toml:6` and `docs/blueprint-providers.md:84,304`.

The revised account of `TauCeti.complementedLattice_iff_exists_iso_sigma` includes the required hypotheses. At the pin, `TauCeti/CategoryTheory/Semisimple/Coproduct.lean:69,87,100,122–126` requires an abelian category, local smallness, well-poweredness, small coproducts, wide pullbacks, filtered colimits and AB5 at the indicated size, and compact generation of the object's subobject lattice.

The finite-length comparison in clause (4) remains valid in an arbitrary abelian category. It has a direct finite-length argument.

I checked [roadmap §5.5 at `5131b48b`](https://github.com/TauCetiProject/TauCetiRoadmap/blob/5131b48bcac8de7a3094451bea50636395ba1055/TauCetiRoadmap/EtaleDualityAndPerverseSheaves/README.md#L5200-L5260) against the supplied checkout, `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/README.md:5200–5205,5221–5227,5256–5260`.

The revised attribution is correct. The finite-decomposition definition and the finite-length-category closure result are explicit roadmap targets. The unrestricted abelian version of (2), the complemented-lattice comparison (4) and the arbitrary-ring comparison (5) are additions. The roadmap's comparison example is over a field. The worker status agrees with `STATUS.md:33` and `docs/worker-targets/targets.md:293`.

The provider remains appropriate.

## 4. Dependencies and mechanical checks

| Check | Result at `c9d3dc8` |
|---|---:|
| Statement-plan declarations | 385 |
| Statement-plan modules | 215 |
| Combined declarations | 607 |
| Reachable from statement declarations | 294 |
| Statement module cycles | 0 |
| Unconfirmed upstream declaration/module pairs | 0 of 1,060 |

Both declaration graphs admit a topological ordering. There are no dangling dependencies, statement-to-proof dependencies or roadmap-to-local dependencies. The combined module graph retains the three documented nontrivial strongly connected components of sizes 2, 2 and 30. The new edges introduce no cycle.

Tracker lint reports no errors and the 61 documented superseded-field warnings. `tools/check-module-cycles.py`, `tools/check-upstream-names.py` and `git diff --check` pass.

I checked Mathlib at `a7bad5ae42e3`, Tau Ceti at `b38e00ea26b2` and the available local Tau Ceti `origin/main` at `36c3a6a1a733119b5df3dc6028e26d69ecca6a8c`. The read-only scan agreed with the existing scan of 1,875 new declarations. The signature search found the elementary decomposition theorems and no matching single-object predicate of the proposed scope.

I found no further breach of the source, writing, generality or example requirements. The changed claims introduce no reliance on junk values or degenerate witnesses.

This commit changes no Lean declaration, doc comment, proposition field or placeholder. No blind reading is required. I changed no file.

## Open objections

1. **O10 — `Satake/Factorization.toml:6`.** Justify passage to smooth finite-type jet quotients on bounded invariant stages, including over collisions, before using equal relative dimensions and shifted t-exactness in equivariant descent.