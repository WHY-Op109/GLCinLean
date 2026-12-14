# Independent check, round 3 — `4b5ba0d`

**Verdict — agree with the mathematical route. Two objections to the plan as written remain open.**

I checked `ad6ccf8`, `2df567d` and `4b5ba0d` against `main` at `2adc6b8`, including the answers in the commit message of `4b5ba0d`.

The statement can dispense with semisimplicity of the whole spherical heart. All six objections from round 2 have been answered. I find no remaining error in the signs, shifts, Hecke orientation or characteristic hypotheses.

The new objections concern the dependencies of the t-structure construction and the recording of existing upstream declarations. Both admit small corrections under `prompts/task-change.md`.

Plan paths below are relative to `plans/GLCinLean/` unless indicated otherwise. `Satake/` and `Hecke/` abbreviate the corresponding folders under `GeometricLanglands/`. Paper paths are relative to `references/papers/`.

## Open objections

### O8. Mismatch — missing prerequisites of the spherical t-structure

**Affects the plan's dependency order. The mathematical construction is sound.**

`Satake/Factorization.toml:6–7` now requires the construction of the perverse t-structure on the large half-twisted spherical category, its compatibility with filtered colimits, and the inclusion of the finite Schubert heart as a full subcategory closed under subquotients.

The added dependency `Infinity.tStructure` supplies the abstract notion of a t-structure. The other dependencies do not supply the particular t-structures and finite Schubert category with which this node must work.

In particular, none of the following is reachable from the node in the declaration graph.

| Required input | Where the plan constructs it |
|---|---|
| The right t-structure on crystals of finite-type schemes and t-exactness of closed pushforward | `AlgebraicGeometry/DModules/DifferentialOperators.toml:6–7` |
| The perverse heart of stratified regular holonomic complexes | `AlgebraicGeometry/DModules/Perverse.toml:6–7` |
| The finite Schubert stratifications | `plans/Roadmap/SheafTheoreticSmithTheory/SchubertStratification.toml:6–7` |
| The finite spherical heart | `Satake/Spherical.toml:6–7` |
| Extraordinary pullback of twisted crystals | `AlgebraicGeometry/DModules/Twisting.toml:11–14` |

The last declaration shares a module with an existing dependency. The first four are missing even from the transitive **module** dependencies.

`AlgebraicGeometry/DModules/EquivariantIndscheme.toml:6–7` gives descent and a fully faithful embedding. It supplies neither the specified t-structure nor the comparison of hearts.

The distinction matters already for the trivial group. At a point, the large heart contains all vector spaces. Every one of them has support on the single Schubert variety. The finite spherical heart consists of finite-dimensional vector spaces. The comparison requires the regular holonomic condition as well as finite support.

The paper inputs are [Crystals] §4.2.2, Proposition 4.2.5 and §§4.3.1–4, `1111.2087v4/src/Crystalstext.tex:2365–2370,2391–2393,2534–2597`. They construct the particular t-structure and establish the closed-embedding properties used in passing to indschemes.

One sufficient correction is to add `Satake.sphericalHeart` and `DModules.twistedExtraordinaryPullback` to the dependencies of `Satake.factorizationSphericalCategory`. The former brings in the finite-type and Schubert prerequisites. I tested these edges in memory. They preserve both declaration graphs, the acyclicity of the statement module graph, the reachability counts and the three existing components of the combined module graph.

Do not add a dependency on `Satake.halfTwistedHeart_equiv_untwistedHeart`. That node already depends on `Satake.factorizationSphericalCategory`.

### O9. Mismatch — two newly used constructions already have pinned declarations

**Concerns the upstream entries of the plan. The mathematics and the choice of providers are correct.**

`plans/README.md:12` requires the node using an upstream declaration to name it and its import module. `AGENTS.md:34–37` requires reuse.

**The cofree comodule and the map into it.**

`Satake/RegularSphericalObject.toml:6`, clause (3)(i), uses the comultiplication as a morphism into the cofree comodule on the underlying vector space of the regular representation.

The precise pinned declarations are

- `TauCeti.Comodule.cofree`
- `TauCeti.Comodule.Hom.cofreeUnit`

Both are in `TauCeti.Algebra.Coalgebra.Comodule.Cofree.Basic`, `TauCeti/Algebra/Coalgebra/Comodule/Cofree/Basic.lean:16–29,154–189,254–277`.

The categorical version is `TauCeti.ComoduleCat.cofreeAdjunction_unit_app_toLinearMap`, in `TauCeti.Algebra.Coalgebra.Comodule.Cofree.Adjunction`, `Adjunction.lean:112–119`.

`instSelf` supplies the regular comodule. The new clause also uses the cofree target and the bundled morphism into it. Record the existing declarations for that step.

**The positive-root sum and its pairing.**

`AlgebraicGeometry/Group/WeightsRootDatum.toml:6`, Step 5, now takes the sum of the positive roots of the actual group and uses its pairing \(2\) with each simple coroot.

The pin supplies exactly this construction and theorem.

- `TauCeti.twoWeylVector`
- `TauCeti.coroot'_twoWeylVector`

Their module is `TauCeti.LinearAlgebra.RootSystem.Weyl.Vector`, `TauCeti/LinearAlgebra/RootSystem/Weyl/Vector.lean:119–134,152–166`.

The coefficient ring for this application is the integral root datum's \(\mathbb Z\). The characteristic-zero instance of the upstream theorem therefore places no additional restriction on the representation field.

`docs/blueprint-providers.md:167,169` already records the positive-root sum and a related height theorem. The node needs the relevant upstream entries itself.

There is no duplicated Lean proof in this branch. O9 concerns the explicit reuse instructions for these two new steps.

## Disposition of round 2

| Objection | Verdict | Effect |
|---|---|---|
| O1a — commuting coaction | **Answered.** Same object, different presentation. | Correct weight and functor normalization |
| O1b — perverse object and its shift | **Answered. Agree.** | Corrected mathematical construction |
| O4 — characteristic hypotheses | **Answered. Agree.** | Correct generality and counterexample |
| O5 — readiness, counts and worker descriptions | **Answered. Agree.** | Documentation |
| O6 — loop-group chart | **Answered. Agree.** | Corrected scope of the geometric assertion |
| O7 — semisimple objects and reuse | **Answered. Agree.** | Correct provider, generality and previously requested upstream entries |

O9 concerns further inputs introduced by the answers to O1a and O4.

## 1. The regular spherical object

### Extension of the heart functor — agree

`Satake/RegularSphericalObject.toml:6–7`, clause (1).

Write \(H=\mathcal O(\check G)\). The regular comodule generally has infinite dimension. The finite heart functor extends by the filtered colimit of its values on finite subcomodules.

The directedness and exhaustion statements are at the pin in `TauCeti/Algebra/Coalgebra/Subcomodule/Finite.lean:171–188,256–280`. The coefficient coalgebra is projective over the ground field.

Finite comodules are finitely presentable in the comodule category. Consequently the extension preserves filtered colimits and agrees with the original functor on finite comodules. Exactness also follows directly from complete reducibility of arbitrary rational representations in characteristic zero, `TauCeti/Algebra/AlgebraicGroup/Reductive/CompleteReducibility.lean:107–113`.

The large heart required for these colimits is now an explicit construction obligation. O8 concerns its prerequisites.

### The two coactions — same object, different presentation

`Satake/RegularSphericalObject.toml:6`, clauses (3)(i), (ii) and (d), `AlgebraicGeometry/Ran/RegularObject.toml:6` and `RegularComodule.toml:6`.

There are three maps to distinguish in describing the two actions.

1. The input right comodule is \(H\) with coaction \(\Delta\). On functions this gives right translation \(f(x)\mapsto f(xb)\).
2. The map
   \[
   \Delta:H\longrightarrow U(H)\otimes H
   \]
   is a morphism into the cofree comodule, whose coaction is \(\mathrm{id}\otimes\Delta\). Its colinearity is coassociativity. Applying the extended heart functor gives a left coalgebra coaction on \(R_X\).
3. In the right-comodule convention for representations, the last coaction is expressed using the interchange of factors and the antipode,
   \[
   f\longmapsto\sum f_{(2)}\otimes S(f_{(1)}).
   \]
   This is left translation by the inverse, commuting with the input right translation.

See `TauCeti/Algebra/Coalgebra/Comodule/Basic.lean:223–234`, `LeftRegular.lean:15–32,76–80,149–164,323–344`, and the cofree construction in O9.

The distinction between the second and third maps is especially important for a noncommutative group. The phrase “As a representation” in clause (i) permits precisely this conversion.

[GaitsgoryDeJong] Appendix B §7.1, `math-0402184v4/src/dejong.tex:1920–1930`, starts with the other translation convention. Inversion identifies the two presentations. [RaskinCPSI] Proposition 6.22.1, Lemmas 6.23.2, 6.31.1 and 6.32.1, and Remark 6.31.3, `RaskinCPSI-2018-09-05/src/cpsi.tex:1960–1973,1987–2002,2122–2132,2146–2169`, give the regular object and the reconstruction by invariants.

For the latter reconstruction, an invariant \(V\)-valued function satisfies \(s(ax)=a\,s(x)\). Evaluation at the identity identifies it with \(v=s(1)\), with inverse \(s(x)=xv\). Right translation becomes the original action on \(V\). Derived invariants give the same answer here by linear reductivity.

The multiplication and unit of \(H\) are equivariant for both translations.

**Multiplicative-group check.** With the standard chosen duality datum, \(z^n\) has input weight \(n\) and commuting weight \(-n\). Thus
\[
  (k_r\otimes R_X)^{\check G}=1_r.
\]
The multiplication takes components \(n,m\) to \(n+m\). This gives exactly the required sign. The calculation also agrees with the coefficient convention of `TauCetiRoadmap/ReductiveGroups/README.md:6275–6286`, §10D.

### The perverse spread and its shift — agree

`Satake/RegularSphericalObject.toml:6`, clause (2).

The coordinate-change equivariance needed to spread each IC object follows from the equivariant constant object on its orbit and uniqueness of intermediate extension. This argument applies to the image of the finite heart functor without assuming semisimplicity of the whole heart.

[MV] Proposition 2.2 and §5, `math-0401222v5/src/Satake.tex:1173–1189,2261–2282,2306–2315`, support the construction.

In a coordinate trivialization the normalizations are
\[
 A_V=\tau^*E T(V)[1]=\tau^!E T(V)[-1],
 \qquad
 i_x^!A_V[1]\simeq i_x^*A_V[-1]\simeq E_xT(V).
\]

Consequently \(A_V\) is perverse, while \(A_V[1]\) has ordinary extraordinary fibre \(E_xT(V)\).

The half twist over the curve is legitimate. [GLC2] Remarks 1.1.4, 1.1.7 and 1.1.12, `2405.03648v3/src/Loc.tex:1732–1739,1771–1777,1842–1850`, give the square root and explain the obstruction to regarding its trivialization as compatible with ordinary factorization.

### Fusion map and degree — agree

`Satake/RegularSphericalObject.toml:6`, clauses (3)(iii)–(iv).

For finite \(V,W\), let \(K\) be the stated fusion intermediate extension. The fusion identification and its Verdier dual give
\[
 \Delta^*K[-1]\simeq A_{V\otimes W}
 \simeq\Delta^!K[1].
\]
The localization triangle therefore gives the degree-zero morphism
\[
 j_*j^*K\longrightarrow
 \Delta_*\Delta^!K[1]\simeq\Delta_*A_{V\otimes W}.
\]

The complement of the diagonal is an affine open immersion, as is its base change to the Grassmannian. The terms have the required perversity. Filtered colimits extend the maps to arbitrary comodules. Composing with multiplication gives \(\mu\).

Shifting both inputs by one shifts the connecting morphism's target by two. The revised plan avoids that erroneous use of the shifted objects.

See [MV] §5, `Satake.tex:2261–2299`, and [GaitsgoryDeJong] §7.2, `dejong.tex:2071–2082`.

### Skew-symmetry — agree

`Satake/RegularSphericalObject.toml:6`, clause (a), and `Satake/HalfTwistedHeart.toml:6`.

The exchange contributes a minus sign from interchanging the two curve shifts. The additional component sign in the untwisted fusion constraint is the product of the two component parities. The graded determinant square root accounts for this latter sign, giving the ordinary symmetry of the representation category in the half-twisted comparison.

The ordered fusion identifications require no exchange and acquire no such exchange sign. Commutativity of the multiplication of \(H\) then gives the required skew-symmetry of \(\mu\).

The relevant sources are [MV] §§5–6, `Satake.tex:2284–2303,2411–2441`, [GLC2] Remark 1.1.4, `Loc.tex:1732–1739`, and [GLys] §§9.1.1 and 9.2.1–2, `1608.00284v7/src/text.tex:6256–6275,6316–6357`.

### Jacobi identity — agree

`Satake/RegularSphericalObject.toml:6`, clause (b).

The three-step filtration of the finite triple fusion extension uses the distinct-point locus, the three partial diagonals away from the small diagonal, and the small diagonal. The successive extraordinary restrictions have the shifts prescribed by zero, one and two collisions.

The composition of consecutive Cousin differentials vanishes. In the ordinary ordered notation for the reduced Chevalley differential, the three contributions have the signs
\[
 [[1,2],3]-[[1,3],2]+[[2,3],1].
\]
Equivalently they are the cyclic Jacobi sum after skew-symmetry.

Associativity of the fusion comparison identifies the iterated targets. Associativity and commutativity of the multiplication identify the resulting maps to the regular object. This supplies the cancellation which the earlier description left implicit. Filtered colimits then give the assertion for \(R_X\).

[BDChiral] §3.4.11, `BDChiral-2004/src/cha_ch3-excerpt.tex:45–56`, gives the reduced Chevalley differential. The geometric identification with the successive boundary maps remains an explicit proof obligation, as the revised node says.

### Unit axiom — agree

`Satake/RegularSphericalObject.toml:6`, clause (c).

For \(V=k\), fusion with the unit section is the spread of the other factor with a free curve point. Its connecting map is the canonical residue operation. Naturality for \(k\to H\), followed by the identity \(m(u\otimes\mathrm{id})=\mathrm{id}\), proves the axiom.

This is exactly the input needed to lift the last possible unwanted cohomology class in [BDChiral] Lemma 3.4.12(iii), `cha_ch3-excerpt.tex:112–121`.

Here \(k_X[1]\) is the unit for the chiral operation on perverse objects. The dualizing object for the extraordinary tensor product is \(k_X[2]\). The revised construction distinguishes their uses correctly.

## 2. Cousin complex, chiral Hecke algebra and naive Satake functor

**Agree on the construction and the shifts.**

`Satake/Cousin.toml:6–8`, `ChiralHecke.toml:6–8` and `NaiveFactorization.toml:6–8`.

Let \(d=|I|\), \(s=|S|\).

| Step | Normalization |
|---|---|
| Regular perverse object | \(R_X\) in degree \(0\) |
| Term indexed by \(T\) | \(\Delta_*j_*j^*((R_X[1])^{\boxtimes T})\) in degree \(-|T|\) |
| Collision differential | Degree \(+1\), with the reduced Chevalley signs |
| Chiral Hecke algebra | \(\mathcal H_{X^I}=C(R_X)_{X^I}=R_{X^I}[d]\) |
| Extraordinary diagonal restriction | \(\Delta^!\mathcal H_{X^I}=\mathcal H_{X^S}\) |
| Restriction of the perverse objects | \(\Delta^!R_{X^I}=R_{X^S}[s-d]\) |
| Naive functor over the curve | \(V\otimes\omega_X\mapsto A_V[1]\) |
| Extraordinary fibre at \(x\) | \(T_x(V)\) in degree \(0\) |

The shifts of the individual factors already place the terms in degree \(-|T|\). There is no additional placement shift. The notation \(\mu[1]\) in the suspended differential has the degree-one meaning of [BDChiral] §3.4.11.

For concentration, factorization and induction confine the possible unwanted cohomology to the small diagonal. Removing a codimension-one diagonal gives the surjection from the smaller complex. The unit argument kills its possible contribution in degree \(1-d\).

The relevant references are:

- [BDChiral] formulas (3.4.11.1), (3.4.11.3)–(3.4.11.5) and Lemma 3.4.12, `cha_ch3-excerpt.tex:45–56,75–121`.
- [GaitsgoryDeJong] Appendix B §7.2, Lemma 7.6, `dejong.tex:2102–2120`. Its complex has terms in degree \(d-|T|\), with cohomology in degree zero.
- [RaskinCPSI] §§1.48, 6.33–6.34 and footnote 38, `cpsi.tex:558–560,2170–2178,2194–2208`. The shift by \(d\) converts between the two conventions.

The comodule construction works with separate group actions over disjoint blocks and the diagonal action at a collision. The equivariance of multiplication is for this diagonal action. For \(\mathbb G_m\), a tuple of component characters \((-n_i)\) restricts on a colliding block to \(-\sum n_i\). This agrees with the character of its image under multiplication. The compatibility is the one required by [GaitsgoryDeJong] §7.4, `dejong.tex:2203–2209`, and [RaskinCPSI] Lemma 6.32.1, `cpsi.tex:2157–2169`.

**Trivial group.** The Grassmannian over \(X\) is \(X\). One has
\[
 R_X=k_X[1],\qquad K=k_{X^2}[2],\qquad
 \Delta^!K=k_X.
\]
The product is the residue map. The Cousin complex resolves \(k_{X^I}[2d]=\omega_{X^I}\), whose extraordinary restriction is \(\omega_{X^S}\). The resulting functor is the identity.

**Multiplicative group.** On component \(n\), the perverse object is \(k_X[1]\), its shifted object is \(\omega_X\), and its commuting character is \(-n\). Invariants select the component \(n\) for the character \(z^n\). Extraordinary restriction gives \(\delta_n\) in degree zero. No residual shift or dualization occurs.

I checked the converted formulas against the printed pages of [RaskinCPSI] :codex-file-citation{path="/Users/why/Documents/Projects/GLCinLean/.claude/worktrees/agent-a1c9844119c6dd366/references/papers/RaskinCPSI-2018-09-05/cpsi.pdf" purpose="source"} and [BDChiral] :codex-file-citation{path="/Users/why/Documents/Projects/GLCinLean/.claude/worktrees/agent-a1c9844119c6dd366/references/papers/BDChiral-2004/cha_ch3.pdf" purpose="source"}.

## 3. The spherical t-structure

**Agree mathematically, subject to O8.**

`Satake/Factorization.toml:6–8`.

The intended t-structure is the one detected by forgetting equivariance into twisted right crystals. Conservativity alone would not establish its existence. The additional geometry in this case supports the construction.

Over \(X^I\), the sum of graphs gives a finite locally free divisor, including at collisions. Restriction of the arc group to the divisor gives a finite-type group scheme. The higher congruence kernels have successive vector-group quotients by smoothness in characteristic zero. This provides the finite-type and pro-unipotent presentation used for equivariant descent. See `AlgebraicGeometry/LoopGroups/Ran.toml:6`, clauses (1) and (4).

The construction uses t-exact closed pushforwards on finite stages, smooth pullbacks with their dimension normalization in equivariant descent, and compatibility with filtered colimits. Étale-local trivializations of the gerbe preserve these properties. Finite-support regular holonomic objects are closed under subquotients. The resulting large heart has exact filtered colimits and direct sums.

[Crystals] §§4.2–4.3, `Crystalstext.tex:2355–2370,2391–2393,2534–2597`, supplies the underlying construction. [GLys] §9.2.1, `text.tex:6326–6337`, and [RaskinCPSI] §§6.30, 6.34, `cpsi.tex:2110–2119,2183–2208`, use the corresponding spherical t-structures.

No equivalence of the large hearts needs to be assumed.

## 4. Hecke action and chart

### Loop convention and global correspondence — agree

`Hecke/LoopGroupAction.toml:6`, clause (5), and `Hecke/SphericalAction.toml:6–8`.

For the standard character of \(\mathbb G_m\), the lattice \(t^n k[[t]]\) gives \(\mathcal O(-nx)\). The section \(1\) has order \(-n\) in the local frame \(t^n\). The correction to order \(-1\) for the uniformizer is right.

Write \(K^+=\mathfrak L^+(G)\). On the indicated chart, fix the outgoing loop \(g\). The incoming bundle has representative \(gh^{-1}K^+\), where \(h\in K^+\backslash\mathfrak L(G)\). Replacing \(h\) by \(ah\), \(a\in K^+\), leaves that representative unchanged. Its relative position with the outgoing bundle is represented by
\[
 (gh^{-1})^{-1}g=h.
\]
This gives precisely the stated right convolution.

The chart reaches the bundles trivial away from \(x\). For an elliptic curve and \(\mathbb G_m\), a nontrivial degree-zero line bundle is excluded, as required. The global construction uses the twisted Grassmannian over each incoming bundle.

See [GLC2] §§B.1.8, B.4.10, `Loc.tex:23089–23095,23546–23559`, and [WhittakerPatternsFGV] §§1.1, 5.3.2, `math-9907133v5/src/FGV.tex:407–422,1984–2001`.

### Action, orientation and shifts — agree

`Hecke/Action.toml:6–8` and `STATUS.md:148`.

The three points added to the explanation are justified.

1. [GLC2] Remark 1.7.8, `Loc.tex:2592–2605`, identifies the left action of naive Satake on the Whittaker vacuum with inverse Casselman–Shalika. The labels in §§1.4.4, 1.7.4 and 1.7.6, `2150–2156,2560–2581`, and [WhittakerPatternsFGV] §1.2.4, `FGV.tex:633–646`, agree with this reading.
2. [GLC2] §9.4.6, `Loc.tex:10436–10445`, gives compatibility of the Poincaré functor with the spherical actions. Section 18.1.2, `20325–20335`, uses that action on the automorphic category. The flip of §1.5.4, `2297–2306`, turns the left kernel \(\mathrm{IC}_{-w_0\lambda}\) into the right kernel \(\mathrm{IC}_\lambda\).
3. The determinant identity in [GLC1] Proposition 1.3.3, `2405.03599v3/src/functor.tex:1571–1586`, gives
   \[
    \operatorname{Weil}(\mathcal O(x),L)
      \simeq L(x)|_x\otimes\mathcal O(x)|_x^{-1}
      \simeq L_x.
   \]
   This fixes the sign in §1.5.1. Section 1.5.3 specifies the composition with inversion, `functor.tex:1750–1755,1782–1786`.

For \(\mathbb G_m\), the outgoing bundle is \(L(-nx)\) for incoming bundle \(L\). Integration over incoming bundles gives pullback along
\[
 L\longmapsto L(nx).
\]
This is an automorphism, so no dimension shift arises. Its eigenvalue on the multiplicative object associated to \(\sigma\) is \(\sigma_x^{\otimes n}\), in agreement with the specified duality datum and the normalization of `AlgebraicGeometry/Group/Representations.toml:6`.

For the trivial group, the integrated action gives \(\Gamma_c(\operatorname{Ran},S)\otimes M\). At a fixed point the unit acts by the identity.

The Fourier–Mukai discussion supplies the orientation check. The determinant computation suffices for that check without needing a separate assertion about the absolute cohomological normalization of a skyscraper on the local-system stack.

## 5. Characteristic hypotheses

### `Groups.simpleModule_highestWeight` — agree

`plans/Roadmap/ReductiveGroups/HighestWeight.toml:6–8`, clause (6).

For a highest vector \(v\), write \(m=\langle\chi,\beta_j^\vee\rangle\). Choose the rank-one root vectors with bracket the differential of the coroot. Then
\[
 e_{\beta_j}f_{\beta_j}v=mv
\]
because \(e_{\beta_j}v=0\).

If the image of \(m\) in the ground field is nonzero, \(f_{\beta_j}v\ne0\). Its torus character is \(\chi-\beta_j\). This argument uses torus weights, which retain the required distinction in positive characteristic.

The example of the Frobenius twist of the standard \(SL_2\)-module in characteristic two has weights \(2,-2\) and no zero weight. It verifies the necessity of the qualification.

The provider remains correct. `TauCetiRoadmap/ReductiveGroups/README.md:6103–6127,6148–6154` gives the split-field classification and weight bounds. The rank-one addition is explicitly identified as pending.

### `Groups.basedRootDatum_eq_of_simpleModule_weights` — agree

`AlgebraicGeometry/Group/WeightsRootDatum.toml:6–8`, Step 5.

After Steps 1–4, the two dominant chambers agree and \(\beta_i=c_i\delta_i\) with \(c_i>0\). The sum of the positive roots of the actual group is an integral dominant character pairing to \(2\) with every actual simple coroot.

In characteristic different from two, clause (6) gives the weight \(\lambda-\beta_i\). By (H2), \(\beta_i\in Q\), so \(c_i\) is a positive integer. Apply the lowest-weight bound to the possibly different dominant weight in (H3). It gives \(1\in c_i\mathbb N\), hence \(c_i=1\).

The proposed characteristic-two counterexample works. On pullback from \(PGL_2\) to \(SL_2\), the simple of highest weight \(n\) has highest weight \(2n\) and is the Frobenius twist of the simple of highest weight \(n\). Returning to the \(PGL_2\) lattice gives weights congruent to \(n\) modulo two, between \(-n\) and \(n\), with both extremes and a one-dimensional highest line. Classification supplies (H1), these bounds give (H2), and \(n=1\) gives (H3). The two root data differ.

The auxiliary theorem has the requested natural generality. [MV] Theorem 7.3, `Satake.tex:2718–2722,2781–2791`, gives the motivating recovery argument. The more economical hypotheses here are an independent obligation of the plan. O9 records the pinned positive-root calculation.

## 6. Semisimple objects and provider

**Agree.**

`plans/Roadmap/EtaleDualityAndPerverseSheaves/SemisimpleObject.toml:6–8`, `GeometricLanglands/Examples/Semisimple.toml:6–8,13–15` and `docs/blueprint-providers.md:83–85`.

The roadmap explicitly owns the finite-decomposition definition and its elementary closure properties. See `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/README.md:5200–5205,5221–5227,5256–5260`, §5.5.

The pinned declarations have the stated division of responsibilities.

- `Mathlib/CategoryTheory/Simple.lean:47–55` requires zero morphisms.
- `TauCeti/CategoryTheory/Semisimple/Basic.lean:73–78,104–140` gives the whole-category condition and the three elementary decomposition results with their weaker hypotheses.
- `TauCeti/CategoryTheory/Semisimple/Coproduct.lean:69–100,122–126` gives the coproduct characterization with the relevant size, existence, exactness and compact-generation hypotheses.
- `TauCeti/CategoryTheory/Preadditive/ModCat/Semisimple.lean:43–51` and `Mathlib/RingTheory/SimpleModule/Basic.lean:68–75` give the complemented-lattice conditions.

The proposed object property is appropriately general. Its decomposition condition requires zero morphisms and existence of the indicated biproduct. The abelian consequences can be proved with no assumption of exact filtered colimits.

A finite sum of simples has finite length. A simple subobject splits by projection to a summand on which it maps nontrivially. Induction gives splitting and semisimplicity of subobjects and quotients. Conversely, a complemented subobject lattice on a finite-length object permits successive removal of simple direct summands. The whole-category assertion follows from the field of `IsFiniteSemisimpleCategory`. In `ModuleCat`, the finite qualification is equivalent to imposing finite length alongside `IsSemisimpleModule`.

For \(A=\mathbb C[x]/(x^2)\), the double of the residue module is nonzero, nonsimple and semisimple. On every simple module \(x\) acts by zero. On the regular module it sends \(1\) to the nonzero element \(x\). The two planned examples establish both truth values on concrete nondegenerate objects.

These checks satisfy `prompts/goal-statement.md:13–14` and `prompts/rules-lean.md:19–23`. I found no reliance on a junk value.

## 7. Wording observations

These have consistent readings in the revised construction and do not constitute further open objections.

- **Finite sets.** `Satake/Factorization.toml:6`, `Cousin.toml:6`, `ChiralHecke.toml:6` and `NaiveFactorization.toml:6` should say *nonempty finite sets* where they refer to the geometric Ran diagrams. This is the scope of `AlgebraicGeometry/Ran/Basic.toml:6`, `RegularComodule.toml:6`, [GLys] §9.2.1, `text.tex:6318–6322`, and [GLC2] §B.1.3, `Loc.tex:23028–23033`. No arity-zero construction is needed.
- **The pointwise heart.** `Satake/NaiveFactorization.toml:6` should qualify the failure of DG equivalence by “in general”, since its trivial-group check gives the identity. Its restriction to the whole pointwise heart is the filtered-colimit extension of the finite heart functor in `RegularSphericalObject.toml:6`, clause (1). The same finite-heart qualification would clarify `HalfTwistedHeart.toml:6`.
- **The coproduct theorem.** In `SemisimpleObject.toml:6`, clause (4), and `docs/blueprint-providers.md:84`, the description of `complementedLattice_iff_exists_iso_sigma` abbreviates the smallness, coproduct and wide-pullback hypotheses visible in `Coproduct.lean:69,87,100`. The proposed finite-length assertion has the direct abelian proof above and remains valid in its stated generality.

## 8. Dependencies, providers and mechanical checks

I independently computed the declaration and module graphs from the TOML files.

| Check | `2adc6b8` | `2df567d` | `4b5ba0d` |
|---|---:|---:|---:|
| Statement-plan declarations | 401 | 385 | 385 |
| Statement-plan modules | 226 | 215 | 215 |
| Local declarations | 299 | 293 | 292 |
| Roadmap declarations | 102 | 92 | 93 |
| Reachable from statement declarations | 310 | 294 | 294 |
| Reachable from `heckeActionRight` | 259 | 243 | 243 |
| Reachable from `Loc` | 121 | 121 | 121 |
| Reachable from `RepRan` | 76 | 76 | 76 |
| Proof-plan declarations | 195 | 222 | 222 |

The final counts agree with `STATUS.md:25–27` and `docs/blueprint-providers.md:285–302`.

- The statement plan uses sixteen roadmap areas. The proof plan uses eight. Six occur in both, giving eighteen in total.
- All 26 moved declarations retain their claims and dependencies.
- All 607 declarations admit a topological ordering. There are no dangling dependencies, statement-to-proof dependencies or roadmap-to-local dependencies.
- The statement module graph has zero cycles.
- The combined module graph has the three documented nontrivial strongly connected components of sizes 2, 2 and 30. `plans-proof/README.md:9` now gives the correct size.
- The only eight local declarations with no roadmap ancestor are the eight already proved. The local readiness description and the pending roadmap worker descriptions in `STATUS.md:25–26,33,111` agree with the tracker.
- Tracker lint reports no error. The 61 superseded-field warnings are the documented ones.
- `tools/check-module-cycles.py` confirms 215 modules, 385 declarations and zero cycles.
- `tools/check-upstream-names.py` confirms all 1,057 recorded declaration/module pairs. This check cannot detect the omissions in O9.
- `git diff --check 2adc6b8..4b5ba0d` passes.

The declaration order from the regular object through the Cousin theorem, chiral Hecke algebra and naive functor to the Hecke action is correct. The theorem `Satake.sphericalHeart_semisimple` is outside statement reachability.

I checked Mathlib at `a7bad5ae42e3`, Tau Ceti at `b38e00ea26b2`, and the available local Tau Ceti `origin/main` at `36c3a6a1a733119b5df3dc6028e26d69ecca6a8c`. The read-only scan agreed with the existing scan of 1,875 new declarations. The signature search for the finite decomposition condition found the elementary Tau Ceti theorems and no existing named single-object predicate of the proposed scope.

The supplied roadmap checkout is `e2c15778c98d874fad7da5202df24a98163fa14d`. The roadmap locators above refer to that checkout. I could not independently compare the historical roadmap commit `5131b48b` in its shallow history. Page 43 of [ConradRGS] has no converted TeX in the checkout. The characteristic checks above rely on the split-field roadmap statements and the direct mathematical arguments.

The branch changes no Lean source. There are no new Lean declarations requiring individual signature checks or blind readings, no changed Lean doc comments or proposition fields, and no replaced placeholders. I made no file changes.

## Open objections

1. **O8** — Supply the missing dependencies of `Satake.factorizationSphericalCategory` for the concrete t-structure and finite Schubert heart.
2. **O9** — Record the pinned cofree-comodule morphism and positive-root pairing declarations in the two nodes that now use them.