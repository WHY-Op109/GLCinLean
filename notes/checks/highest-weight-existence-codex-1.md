# Independent review of `dfc55c1`

**Verdict — mismatch.** I would revise the worker instructions before accepting the change. The three proposed main results are mathematically correct over every field. The proof strategy works for reductive groups with a central torus, for every isogeny type, and in positive characteristic. It does not require a Bruhat decomposition.

The objections concern one incorrect identification of morphisms, an incomplete proof of the converse for induction, the generality supplied by the prerequisites, and the specification of the worker tasks. There is also a shorter proof of the extension step.

I compared `dfc55c140536e` with `834336d`, checked the declaration sources at Mathlib `a7bad5ae42e` and Tau Ceti `b38e00ea26`, inspected the declaration scan through Tau Ceti `main` at `57969e80abd2`, and read the ReductiveGroups roadmap at `e2c1577`. This is a source and mathematical review. There is no new Lean code in the commit to elaborate. I changed no file.

## 1. Findings requiring correction

### 1.1 The multiplication morphism is different from the orbit morphism

**Mismatch — mathematical error in the proof.** `docs/worker-targets/targets.md:178`.

Write \(U=U_G(\ell)\) and \(P=P_G(-\ell)\). Multiplication is \(m(u,p)=up\). The orbit morphism for the action specified in the item is \(o(u,p)=up^{-1}\). These morphisms are generally different, although their images agree.

The cited `TauCeti.Cocharacter.parabolic_inf_oppositeCocharacter` proves \(P_G(\ell)\cap P_G(-\ell)=Z_G(\ell)\). The further intersection with \(U\) uses `unipotent_le_parabolic` and `unipotent_inf_levi` in `Dynamic/Parabolic.lean:292–296`.

**Replacement words**

> For every commutative \(k\)-algebra \(R\), \(U(R)\cap P(R)=1\), by `parabolic_inf_oppositeCocharacter`, `unipotent_le_parabolic` and `unipotent_inf_levi`. Thus multiplication is a monomorphism. The orbit map of 1 for the action \((u,p)\cdot g=ugp^{-1}\) is multiplication precomposed with \(\mathrm{id}\times\mathrm{inv}\), an isomorphism of schemes. The opposite order follows by inversion on \(G\) and inversion and exchange of the two factors.

There are two further steps to spell out in the orbit argument.

* `SchemeAction.flat_toOrbit` requires geometric reducedness of the **acting group**. This follows from the smoothness of both dynamic subgroups. `Flat.isIso_of_surjective_of_mono` requires quasi-compactness. The instance is supplied by `GroupAction/Orbit/Scheme.lean:113`.
* A locally closed dense orbit is open as a subset. To conclude that its scheme immersion is open, use scheme-theoretic density, or reducedness of the ambient scheme.

The pins give a direct implementation of the latter step. `AlgebraicGeometry.isSchemeTheoreticallyDominant_SpecMap_iff` and `IsSchemeTheoreticallyDominant.isIso_imageι` are in Tau Ceti `Morphisms/SchemeTheoreticallyDominant.lean:153,99`. Mathlib `Morphisms/Immersion.lean:257` makes the map of a quasi-compact immersion to its scheme-theoretic image an open immersion.

**Replacement words**

> The acting group is smooth, hence geometrically reduced. The morphism to the orbit scheme is flat, quasi-compact, surjective and a monomorphism, hence an isomorphism. Consequently multiplication is an immersion. It is quasi-compact and scheme-theoretically dominant by injectivity of the coordinate map. Its scheme-theoretic image is therefore \(G\), and its map to that image is an open immersion.

These corrections make the proof valid over imperfect fields as well.

### 1.2 The converse for induction is missing a proof

**Mismatch — substantive proof gap.** `targets.md:182`.

The item constructs \(h\) under the hypothesis that \(\chi\) is dominant. It then asserts that whenever \(\nabla(\chi)\ne0\), its simple socle has highest weight \(\chi\).

The two cited declarations in `Representation/InducedSocle.lean:103,179` give the dimension of the fixed space and the existence and uniqueness of the simple subcomodule. Neither identifies its \(T\)-weight. Using the previously constructed \(h\) here would assume the dominance one is trying to prove.

The missing argument is available at the pin. See `Comodule/Induced/BigCell.lean:93,121,135–175`.

**Replacement words**

> First let \(\chi\) be arbitrary and suppose \(\nabla(\chi)\ne0\). Its unique simple subcomodule \(S\) is finite-dimensional by `TauCeti.Subcomodule.finite_of_isAtom`. Choose a nonzero \(U\)-fixed vector \(f\) of \(T\)-weight \(\mu\) in \(S\). On \(B^-\times U\) its restriction is \(\varepsilon(f)\chi'\otimes1\), by `GroupLike.map_comul_eq_counit_smul_tmul_of_mem_leftWeightSubcomodule`. Injectivity of restriction gives \(\varepsilon(f)\ne0\). Restricting \(f\) to \(T\) by its left and right weight equations gives \(\varepsilon(f)\chi=\varepsilon(f)\mu\) in \(k[T]\). Thus \(\mu=\chi\), and \(\chi\) is dominant by the dominance theorem for simple modules. For the other implication assume that \(\chi\) is dominant and choose \(n,L,v\) by the positive-multiple theorem.

The restriction argument is also the argument in [Humphreys, §31.4, pp. 192–193](https://djvu.online/file/Ssktnidc0Ejhx).

Use `GroupLike.mem_of_le_leftWeightSubcomodule_of_ne_bot`, `InducedSocle.lean:125`, for the assertion that the socle contains \(h\).

The words “its highest weight vectors are the multiples of \(h\)” include zero. The definition at line 179 excludes zero. Write “its \(U\)-fixed space is \(kh\), and its highest weight vectors are the nonzero multiples of \(h\).”

### 1.3 The items do not secure the all-field theorem

**Mismatch — hypotheses and dependencies.** `targets.md:159–160,165–169,179–182`, `STATUS.md:103`, `HighestWeight.toml:6`.

The new proofs have no characteristic-zero hypothesis. Nevertheless, the instruction to state the result for the fields for which the root datum and positive system happen to be on `main` permits a strictly weaker result than the plan requires.

There is a concrete problem in the dependency chain. The rank-one item at line 166 instructs the worker to use `IsSl2Triple.sl2GroupSchemeHom` and `IsSl2Triple.cocharacter`. Both require `[CharZero k]`, as seen in `Tangent/Lie/Sl2Triple/Basic.lean:50` and `Cocharacter.lean:59`. Lines 159–160 also explicitly restrict to algebraically closed fields of characteristic zero.

For example, in \(\mathrm{PGL}_2\) in characteristic two the coroot is represented by \(t\mapsto[\operatorname{diag}(t^2,1)]\). Its differential is zero. Requiring a Lie triple with that nonzero neutral element would fail. The roadmap at lines 3288–3292 expressly requires the actual rank-one group morphisms and allows their kernels.

There is a related error at line 165. `centralizerKerHopfIdeal` uses the scheme kernel of a character. That kernel need not be a torus. For the root of \(\mathrm{SL}_2\) in characteristic two it is \(\mu_2\). Tau Ceti distinguishes it from `centralizerKerTorusHopfIdeal` in `SplitTorus/KernelCentralizer.lean:22–43`.

**Replacement words for the new items**

> Let \(k\) be any field, \(G\) a split connected reductive group over \(k\), \(T\) a split maximal torus and \(B\supseteq T\) a Borel subgroup. Take the positive roots from \(\operatorname{Lie}B\) and put \(U=R_u(B)\). A module is a finite-dimensional rational \(G\)-module. A highest weight vector is a nonzero \(T\)-weight vector fixed by the subgroup scheme \(U\). State the theorem over arbitrary \(k\) using the root datum and positive system of this pair. If these inputs are available only with stronger field hypotheses, report the missing generality and leave the all-field statement open.

For line 166, add an all-field route through the rank-one group construction of 7C. For line 165, replace “kernel torus” by “scheme-theoretic kernel” if keeping the named declaration.

For `STATUS.md:103`, write “The representation-theoretic argument works over every field once the all-field root datum, normalizer reflections and Borel comparison are available.”

### 1.4 The induction convention needs its comparison with the roadmap

**Same object, different presentation.** `targets.md:182`, roadmap lines 6105–6124.

The roadmap uses \(f(gb)=\chi(b)^{-1}f(g)\) and left translation. The item uses \(h(bg)=\chi(b)h(g)\) and right translation. Both give highest weight \(+\chi\). The comparison is \(f(g)=h(g^{-1})\).

Tau Ceti already supplies the comodule isomorphism through `TauCeti.Comodule.leftWeightAntipodeHom` and `leftWeightAntipodeInv`, in `Comodule/Induced/LeftRegular.lean:387–439`.

**Replacement words**

> Use `GroupLike.leftWeightSubcomodule` with right translation. Transfer to the convention of §10B through `leftWeightAntipodeHom` and its inverse. Prove the nonvanishing criterion, the highest line and the simple socle. Finite-dimensionality of the whole induced module and its base-change theorem are separate obligations of §10B.

The parent’s note at `834336d:targets.md:270` included finite-dimensionality. Its exclusion is harmless for clause (5). Calling the reduced task “the statement of the roadmap” is inaccurate. Preserve the remaining obligation explicitly.

The \(\mathrm{SL}_2\) check is correct. The function \(h\) is the upper left entry \(a\), and its image under inversion is the lower right entry \(d\). The latter convention is already treated in `SpecialLinear/BinaryForm/Induced/Opposite.lean:16–44,139,243`.

## 2. The positive-multiple argument

**Agree with the mathematics of (a)–(d).** `targets.md:181`. The following additions would make it independently usable by a worker.

### (a) The determinant line

The perturbation argument is correct. Put \(R=\max_\mu|\langle\mu,\ell_0\rangle|\) over the weights of \(M\). Taking \(m>2R\) and \(c'=mc-R\) gives exactly the claimed cutoff, including ties.

There is a shorter proof. Apply `BialgHom.parabolicDefiningHopfIdeal_cocharacter_eq_bot_iff` from `Dynamic/Tangent/Smooth.lean:99` to \(B\). The nonnegative pairings imply \(P_B(\ell)=B\). Functoriality gives \(B\subseteq P_G(\ell)\), so `Dynamic/WeightFiltration.lean:220` proves stability directly.

`TauCeti.Subcomodule.exists_line_corestrict_exteriorPower` supplies the invariant line. It does not compute its weight. Its documentation at `Subcomodule/ExteriorPower.lean:103–109` explicitly warns about the infinite-dimensional `finrank` convention.

**Replacement words**

> Assume \(M\) finite-dimensional. Since \(B\subseteq P_G(\ell)\), the weight filtration makes \(N\) a \(B\)-submodule. Wedge a \(T\)-weight basis of \(N\) to obtain a generator of its top exterior image. Its character is the sum of the basis weights. The unipotent group \(U\) acts trivially on this line. Pass to a simple quotient of the \(G\)-submodule generated by this vector. The vector survives because it generates, and remains a highest weight vector.

This last argument needs neither uniqueness of the simple head nor multiplicity one. `TauCeti.Subcomodule.isSimpleOrder_quotient_iff_isCoatom` is available at `Subcomodule/Quotient.lean:369`.

The longer argument in the commit works too. Instantiate the dynamic highest-weight lemma with \(-\ell_0\), the restrictions to \(U^-\) and \(B\), and the limit identity `BialgHom.lTensor_comp_conjugationCoeff_zero_coact` at `WeightFiltration.lean:240`.

### (b) The characters annihilating the coroots

The conclusion is correct, including for a group with a positive-dimensional centre. The lift to \(k[G]\) needs clarification. A lift of a character as a regular function need not itself be a weight vector.

**Replacement words**

> Lift the monomial of \(x\) through the surjection \(k[G]\to k[T]\). Project the lift to its right \(T\)-weight component of weight \(x\). This projection still restricts to the monomial of \(x\), by equivariance of restriction, so it is nonzero. Take the finite cyclic \(G\)-subcomodule it generates and a simple quotient. Its generator survives and has weight \(x\).

The requisite projection and naturality are in `Comodule/MonoidAlgebra/Basic.lean:396,538,588`. Closedness is part of `TauCeti.SplitMaximalTorus` at `SplitTorus/Maximal.lean:64–70`.

The rest of (b) is sound. There is an exact pinned lemma for its last step, stronger for this purpose than the suggested Mathlib lemma.

> Apply `RootPairing.eq_zero_of_mem_rootSpan_of_forall_coroot'_eq_zero` to \(\sigma-(\dim L)x\) in the integral root datum.

This is Tau Ceti `LinearAlgebra/RootSystem/PairingInvariance.lean:108–116`. Its characteristic-zero coefficient ring is \(\mathbb Z\), independently of the characteristic of \(k\). Mathlib’s `disjoint_rootSpan_ker_rootForm` also exists, but requires the anisotropy hypothesis and the intermediate root-form calculation.

### (c) A weight on each fundamental ray

The argument is valid. Linear independence supplies a **rational** dual functional first. An integral fundamental coweight need not belong to the given cocharacter lattice.

**Replacement words**

> On the rational span of the simple roots take the functional which is 1 on \(\alpha\) and 0 on the other simple roots. Extend it to \(X^*(T)\otimes\mathbb Q\) and clear positive denominators to obtain a cocharacter \(\ell\).

There is no need to consume the theorem that every root space has dimension one. Keep multiplicities in the proposed sum:
\[
\nu_\alpha=
  \sum_{\langle\gamma,\ell\rangle=c}
       \dim_k(\mathfrak g_\gamma)\,\gamma .
\]
The pairing with \(\ell\) is \(c\dim N>0\) in \(\mathbb Z\). The other simple reflections preserve the summands with multiplicity, by `BialgHom.finrank_adjointWeightSpace_apply_of_mem_weylGroup` in `Normalizer/WeylGroup.lean:242`. Dominance and the integral root-span lemma give strict positivity at \(\alpha^\vee\).

This avoids any dependence on simplicity of the adjoint module or nonvanishing of a differential in bad characteristic.

### (d) Clearing the denominators

The arithmetic is correct. All divisions are exact divisions of integers, and all multipliers are nonnegative. Mathlib `RootPairing.Base.coroot_mem_span_int`, `RootSystem/Base.lean:270`, justifies passing from simple coroots to every coroot.

Add the empty-root-system case explicitly.

> Use the empty product 1 and empty sum 0. For a torus take the one-dimensional module of character \(\chi\), so \(n=1\).

There is **no circularity** in using clause (5) of the worker item at line 179. That clause is the tensor-product result, clause (4) of the plan node. Replace the numerical reference by “closure under addition of already occurring highest weights, by tensoring highest weight vectors.” This prevents confusion with the existence theorem being proved.

## 3. The extension of the matrix coefficient

**Agree, with missing details.** `targets.md:182`.

The proposed linear form exists because \(n\chi\) has multiplicity one. The cited graded-piece identity alone does not prove invariance of the entire linear form. The vanishing of the components in lower degrees is also needed.

A shorter calculation suffices.

**Replacement words**

> Let \(p\) be projection onto the \(-\ell\)-weight space containing \(v\), and choose \(\psi\) with \(\psi(v)=1\). Put \(\varphi=\psi\circ p\). For \(b=u^-t\) in \(B^-\) and \(u\) in \(U\), the graded-piece identity for \(U_G(-\ell)\) gives \(p(u^-v)=v\). Hence \(\varphi(buv)=\chi(t)^n\). Apply this identity to the universal points to obtain \(\iota c=(\chi'\otimes1)^n\).

This uses exactly `BialgHom.map_convolutionAction_coact_eq_tmul_one` at `WeightFiltration.lean:261`. The original assertion about invariance of \(\varphi\) follows by also using `map_convolutionAction_coact_eq_zero_of_lt` at line 220.

For the extension \(h\), give the argument behind the words “checked after \(\iota\).”

> Restriction remains injective after tensoring with any \(k\)-vector space. Check the left \(B^-\) equation and right \(U\) equation by multiplication on their respective factors. For the right \(T\) equation use \((bu)t=(bt)(t^{-1}ut)\). These are identities of morphisms over every commutative \(k\)-algebra. Evaluation at the identity gives \(h(1)=1\).

This matters over finite fields. Equality of functions on rational points would be insufficient.

The normality argument is valid even when the characteristic divides \(n\). It uses a monic polynomial satisfied by an element of the fraction field. It never requires taking a root in \(k\) or choosing a separable extension.

## 4. A shorter route that removes the open-immersion prerequisite

The most useful simplification is to replace the required part of line 178 by an algebraic assertion about the dense multiplication map. **Neither openness nor flatness is needed for clause (5).**

Let \(H=k[G]\), \(A=k[P_G(-\ell)\times U_G(\ell)]\), and let \(\iota:H\to A\) be the injective restriction from `dynamic-big-cell`.

Both rings are domains. For \(A\), use smoothness of the factors, geometric connectedness of the parabolic from line 177, geometric connectedness of the unipotent subgroup from `Dynamic/Unipotent/Connected.lean:144`, and `geometricallyConnectedCommHopfAlgProperty.tensorProduct` from `Connected/Product.lean:64`. The irreducibility theorem cited in line 178 then applies.

Multiplication is a monomorphism of schemes by the intersection calculation in §1.1. Equivalently, \(\iota\) is a ring epimorphism.

Put \(K=\operatorname{Frac}(H)\) and \(F=\operatorname{Frac}(A)\), with \(K\subseteq F\). Choose a \(K\)-linear map \(\lambda:F\to K\) with \(\lambda(1)=1\). For every \(a\in A\), the two maps \(A\rightrightarrows F\otimes_K F\) agree on \(H\). The epimorphism property gives
\[
a\otimes1=1\otimes a.
\]
Applying \(\mathrm{id}\otimes\lambda\) gives \(a=\lambda(a)\in K\). Therefore \(A\subseteq K\). If \(a^n=\iota(c)\) for \(n>0\), integral closedness of \(H\) gives \(a\in\iota(H)\).

The pins have unusually good support for this proof.

| Step | Existing declaration |
|---|---|
| Ring epimorphism | Mathlib `Algebra.isEpi_iff_forall_one_tmul_eq` |
| Bilinear form of the argument | Tau Ceti `Algebra.IsEpi.linearMap_apply_apply_eq`, `Algebra/Algebra/Epi.lean:51` |
| Choose \(\lambda\) | Mathlib `Module.Projective.exists_dual_eq_one` |
| Regularity | Tau Ceti `IsRegularRing.of_smooth` |
| Integral closedness | Tau Ceti `IsRegularRing.isIntegrallyClosed`, `RingTheory/RegularLocalRing/Normal.lean:55` |
| Descend a positive power | Mathlib `IsIntegrallyClosed.exists_algebraMap_eq_of_isIntegral_pow`, `IntegralClosure/IntegrallyClosed.lean:251` |

The bilinear lemma can be applied directly to \(\Phi(x,y)=x\lambda(y)\), with \(x=a,y=1\).

**Suggested replacement for the required result of line 178**

> For the restriction \(\iota:H\to A\) of `dynamic-big-cell`, prove that \(\iota\) is an algebra epimorphism and that \(H,A\) are domains. Every element of \(A\) belongs to the fraction field of \(H\). Consequently, if \(a\in A\), \(n>0\) and \(a^n=\iota(c)\), then \(a=\iota(h)\) for some \(h\in H\). Use the existing regularity, integral-closedness and integral-power lemmas.

The open-immersion theorem remains independently worthwhile. Its literature reference is correct. [Conrad–Prasad, Theorem 2.3.5(ii), pp. 21–22](https://sites.lsa.umich.edu/gprasad/wp-content/uploads/sites/1346/2024/08/pseudo-reductive-survey.pdf#page=22) explicitly attributes the general dynamic construction to CGP Proposition 2.1.8.

There is a second possible simplification of line 181(b). With \(Q\) the root lattice, use the central diagonalizable subgroup \(D(X^*(T)/Q)\) established for line 179(3). The pinned `BialgHom.exists_groupLike_map_eq_single_pow_of_weightSpace_ne_bot`, `DiagonalizableGroup/Central.lean:201`, extends a positive multiple of the restricted character to a character of \(G\). Its weight \(y\) is Weyl invariant and \(y-dx\in Q\). The integral root-span lemma gives \(y=dx\). This avoids the simple constituent and determinant calculation in (b), provided the centrality theorem is exported.

## 5. The four prerequisites

| Item | Verdict and correction |
|---|---|
| `dynamic-big-cell`, line 177 | **Agree.** Make injectivity a statement on points over all commutative algebras. Over an algebraic closure the differential of multiplication at 1 is an isomorphism by the adjoint weight decomposition. Translation gives the same conclusion on each component. Their disjoint images cannot each contain a nonempty open of the irreducible target. The Levi is connected as the image of the parabolic under the limit morphism. |
| `borel-subgroups-and-positive-systems`, line 169 | **Agree with a proof clarification.** Prove the containment in a Borel over an algebraic closure, compare positive systems there, and descend the Borel property of \(P_G(\ell)\). Use the dynamic parabolic of \(B\) to prove the reverse containment. Do not assume a rational maximality argument for solvable subgroups over arbitrary fields. |
| `simple-module-highest-weight`, line 179 | **Mismatch in proof attribution.** `weightSpace_eq_span_singleton_of_cocharacter` proves multiplicity one at a chosen weight. To prove uniqueness of the highest line, apply (3) to each of two highest vectors and use `RootPairing.rootLE_antisymm`. For (3), use the cyclic comodule, as in `Subcomodule/BigCell.lean:109`, in place of the span of rational translates. Prove centrality of \(D(X^*(T)/Q)\) using smoothness and the full Lie algebra of its centralizer, including when the subgroup is nonreduced. For (5), use `Comodule.formalCharacter_tensor` and `finrank_weightSpace_eq_add_of_exact` at `MonoidAlgebra/Character.lean:260,312`. The cited tensor-weight lemma alone proves the pure-tensor weight equation. |
| `simple-module-weights-weyl-orbit`, line 180 | **Agree with a quantifier clarification.** Write “let both \(\chi\) and \(\mu\) be dominant.” The proposed convexity lemma is false without dominance of \(\mu\), as \(\chi=0,\mu=-\alpha\) in type \(A_1\) shows. For the actual weight bound, move a linear functional into the dominant dual chamber, use Weyl invariance of the weight set and the highest-weight bound, then apply separation. A regular dominant functional and its translates expose the orbit vertices. This retains all central coordinates. |

The use of scheme-theoretic fixed vectors and weights is essential throughout. For example, the action of a split torus on its rational points over \(\mathbb F_2\) cannot distinguish its characters.

## 6. Declarations, duplication, dependencies and size

### Declaration check

All fully qualified Lean declarations cited in the three changed items and the plan node exist at the pins. Their significant additional hypotheses are addressed above.

I found two qualifications in the surrounding items.

* `TauCeti.Algebra.AlgebraicGroup.GeneralLinear.BigCell` at line 177 is a directory, not an importable module. Name `.BigCell.Open` and `.BigCell.InducedSocle`.
* `BialgHom.exists_mem_weightSpace_ne_zero_lTensor_coact_eq_tmul_one` at line 179 is absent at the pin and correctly identified as the subject of [#59853](https://github.com/TauCetiProject/TauCeti/pull/59853).

I found no existing general declaration at either pin or in the inspected changes on `main` proving any of the three proposed general targets. The existing special cases should be consumed. In particular, `GeneralLinear/UpperTriangular/Induced.lean:383,447` already has a nonvanishing criterion in its convention, and `SpecialLinear/BinaryForm/Induced/Opposite.lean` treats \(\mathrm{SL}_2\). [#59989](https://github.com/TauCetiProject/TauCeti/pull/59989) concerns the leading-minor construction for \(\mathrm{GL}_n\). Its exclusion is appropriate.

Replace the heading “On main, to use and not to prove again” at line 178 by “Use these declarations on main to prove the following steps.” The general multiplication monomorphism and its identification with the orbit construction still require proof.

### Dependencies and size

The `needs:` graph is acyclic. The three new dependency lists reach the mathematical inputs they use, provided the prerequisite items are completed in full and at the promised generality. Line 182 reaches lines 169, 177 and 179 transitively.

The counts in `STATUS.md:31` agree with the file. I obtain 215 targets, 126 complete, 19 in flight, 14 eligible and 56 blocked.

| Item | Assessment against 3,000 added lines |
|---|---|
| `dynamic-big-cell-open-immersion` | **Unsure** in its full form. The scheme action, comparison of affine coordinates, orbit factorization, fraction fields and explicit \(\mathrm{SL}_2\) calculation are substantial together. The shorter algebraic version is a credible single PR. |
| `dominant-weight-multiple-highest-weight` | **Unsure, high risk.** It combines filtration stability, determinant weights, simple quotients, central characters, integral root data, the adjoint representation and lattice arithmetic. I would split it before assignment. |
| `induced-module-of-dominant-weight` | **Agree as an estimated scope**, once the preceding results and the existing induction comparisons are available. The direct coefficient calculation and the independent converse keep its scope reasonable. |

For comparison, the pinned `Dynamic/WeightFiltration`, `Dynamic/HighestWeight`, `Representation/InducedSocle`, `Comodule/Induced/BigCell` and `Subcomodule/ExteriorPower` files contain 273, 241, 187, 222 and 146 lines respectively. These are existing components, not a reliable upper bound for combining them.

The instruction to stop line 181 after (a) and (b) conflicts with the complete-item rule at `targets.md:3`. In that event line 182 would still lack its positive-multiple theorem. The same problem affects the permitted early stopping point at line 179.

**Replacement words**

> Give the determinant-line construction its own complete item. Keep `dominant-weight-multiple-highest-weight` for the central-character argument, construction of the weights on the simple rays and assembly of the positive multiple. Make it depend on the determinant-line item. Keep the original id open until the positive-multiple theorem is on main.

Also separate Weyl invariance and dominance from the convex-hull theorem if the latter would delay this route. Only the former are required here. A merged partial result should be recorded with `partial:` under the worker rules.

## 7. Sources and the plan

**Mismatch in attribution.** `HighestWeight.toml:6,8`, `STATUS.md:103`, `targets.md:181–182`.

The supplied roadmap states the classification and induction obligations in §10B, lines 6105–6127. Sections 7.4 and 7C build Bruhat theory. I found no prescription in §10B that nonvanishing must be proved by extension across the complementary divisors. The attribution of that particular route to the roadmap is too strong.

[Humphreys, §31.4](https://djvu.online/file/Ssktnidc0Ejhx) supplies the positive-multiple strategy, the matrix coefficient, normality argument and socle calculation for semisimple groups over an algebraically closed field. His initial construction uses Chevalley stabilizer lines for maximal parabolics. The adjoint weight-space construction and the separate treatment of the centre in this commit are adaptations.

[Milne, Theorem 22.20 and Proposition 22.27](https://www.jmilne.org/math/Books/iAG2017.pdf#page=482) support the existence and induction statements. His Proposition 22.27 uses the already established existence theorem in its nonvanishing direction. It cannot serve as a proof of that direction here.

**Replacement words**

> Section 10B asks for classification by dominant characters and the nonvanishing criterion and simple socle of the induced module. The proof here adapts Humphreys §31.4 to arbitrary split connected reductive groups over a field. It constructs the preliminary highest weights from the adjoint weight spaces and treats the central characters separately. It avoids the Bruhat cells of §§7.4 and 7C. Milne Theorem 22.20 and Proposition 22.27 state the corresponding results, with the Borel convention transported as in §10B.

The claim about the pin having Tits systems only for Chevalley groups should also be narrowed. The roadmap itself at lines 3200–3203 names `TauCeti.glTitsSystem` and `TauCeti.slTitsSystem` with their unit-group hypothesis. Write “the pin lacks the general Tits system and scheme-theoretic Bruhat cells for a supplied split connected reductive group.”

Finally, there is a **pre-existing source error** relevant to the touched node. The final existence sentence of [Conrad, Theorem 1.5.6, PDF p. 43](https://math.stanford.edu/~conrad/papers/luminysga3.pdf#page=43) quantifies over all characters of \(T\). It must restrict to the closed dominant chamber defined immediately above. For \(\mathrm{SL}_2\) over \(\mathbb C\), weight \(-1\) cannot be highest, since Weyl invariance would also require weight \(1\).

The planned clause (5) already makes the correct restriction.

**Replacement source wording**

> [ConradRGS] Theorem 1.5.6, with the existence assertion restricted to the closed dominant chamber of (1.5.3). The split arbitrary-field version is roadmap ReductiveGroups §10B and Milne Theorem 22.20.

The project’s paper-error rules call for recording this misprint and planning the concrete counterexample under `GLCinLean.Counterexamples.ConradRGS`. The cited PDF page has no converted TeX line in the repository. The corrected plan theorem itself should remain unchanged.

## Open objections

1. Correct the multiplication/orbit-map identification and complete the scheme-immersion argument, or use the shorter algebraic extension proof.
2. Supply the independent converse for induction, the comparison of translation conventions and the precise highest-line statement.
3. Preserve the arbitrary-field quantifiers and address the characteristic-zero limitation of the rank-one prerequisites.
4. Make the determinant, character-lifting and highest-weight uniqueness arguments explicit enough for an independent worker.
5. Split the oversized or conditionally incomplete tasks and retain the missing finite-dimensionality obligation of §10B.
6. Correct the roadmap and literature attributions and record the missing dominance condition in Conrad’s printed theorem.