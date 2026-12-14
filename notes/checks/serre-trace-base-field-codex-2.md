# Independent check, round 2

Branch `change/serre-trace-base-field`, commits `c5331ab` and `edef9b6` over `31a53c0`.

**Both first-round objections are answered.** The decision to drop compatibility with extension of the base field remains sound. I have two open objections to the revised plan text.

## Open objections

### 1. *Mismatch* — The torsor equivalence is identified with the class map of [GLC2]

`plans/GLCinLean/AlgebraicGeometry/Stacks/VectorGroupTorsor.toml:6`, under “Reading of the source”, says that “this equivalence is that map there.”

[GLC2] §9.6.2, `Loc.tex:10607–10621`, gives the map
\[
\operatorname{Bun}_{(\mathbb G_a)_{\omega_X}}
\longrightarrow H^1(X,\omega_X).
\]
The proposed equivalence identifies its source, on \(S=\operatorname{Spec}A\), with
\[
\Omega^\infty R\Gamma(X\times S,\operatorname{pr}^*\omega_X)[1].
\]
The class map still requires base change and truncation, exactly as `Whittaker/Character.toml:6` now specifies.

For example, take an elliptic curve over \(\mathbb C\) and \(A=\mathbb C\). The trivial additive torsor has automorphism group \(H^0(X,\omega_X)=\mathbb C\). The target of the paper's class map is discrete. Consequently that map cannot be the equivalence. The dimension calculation is also available at the pin in `TauCeti/AlgebraicGeometry/Curves/Differentials.lean:174–187`.

**Open.** Describe the equivalence as the first step in constructing the paper's class map. The mathematical statement of the equivalence itself is correct.

### 2. *Mismatch* — The classical composite is attributed to the pin, and some upstream inputs are unnamed

`plans/GLCinLean/GeometricLanglands/Whittaker/Character.toml:6` says that the map on connected components “is stated at the pin.”

The pin supplies the ingredients of this map separately.

- `TauCeti/AlgebraicGeometry/Curves/Cohomology/Trace/Basic.lean:56–68` supplies the linear functional.
- `TauCeti/AlgebraicGeometry/Cohomology/FlatBaseChange.lean:642–665` supplies the equivalence and its pure-tensor formula.
- `Mathlib/LinearAlgebra/Dual/BaseChange.lean:41–48` supplies `Module.Dual.baseChange` and its evaluation on pure tensors.

I found no upstream declaration stating their composite. I independently elaborated the composite in Lean and proved the claimed pure-tensor formula for an arbitrary commutative \(k\)-algebra \(R\), without additional hypotheses on the curve.

Two further upstream inputs should be recorded under the rule in `plans/README.md:12`.

- The truncation used in `Whittaker.character` requires \(H^{>0}(C)=0\). This follows from `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_two_le_of_smooth`, in `TauCeti/AlgebraicGeometry/Curves/Cohomology/Disconnected/Basic.lean:60–73`.
- `Stacks.vectorGroupTorsorEquiv` uses the semidirect product, its section and projection. These already exist in `TauCeti/CategoryTheory/Monoidal/SemidirectProduct/Basic.lean:178–188,274–284` and `TauCeti/Algebra/AlgebraicGroup/CommHopfAlgCat/SemidirectProduct.lean:53–85`. The classical tensor coordinates of the vector group are in `TauCeti/Algebra/AlgebraicGroup/AdditiveGroup/TensorPoints.lean:33–41`. In Tau Ceti's convention one uses \(\operatorname{Sym}(V^\vee)\) for the vector group with points \(V\otimes_k A\).

**Open.** Attribute the classical composite to the construction here from the pinned ingredients, and name the relevant upstream declarations and modules in the two nodes. No additional roadmap node is needed.

## First-round objections

### 1. Derived character — *agree*, closed

`notes/checks/serre-trace-base-field-codex-1.md:9–38`.

`Whittaker/Character.toml:6–8` now specifies the natural map of spaces through the additive torsor comparison, derived base change, truncation **before** tensoring with \(A\), and the scalar extension of the trace.

It explicitly requires comparison with the upstream cohomology and agreement with classical flat base change. The new comparison is available in `plans/` independently of the proof-only filtration.

This answers the first objection, including its square-zero example. The incorrect attribution in the new node is the separate objection above.

### 2. Pull-request table — *agree*, closed

`notes/checks/serre-trace-base-field-codex-1.md:40–48`.

`docs/blueprint-providers.md:226,415–416` now records the exact-constants, discrete valuation ring and invertibility hypotheses of #50425, distinguishes the cup pairing of #50524 from the ground-field pairing of #56596, and correctly counts all three pull requests.

I checked the pinned sources and the commit messages and ancestry of `b3f4c7e2`, `ef4c8f52`, `a38af496` and `ddfdee73`.

The relevant sources are `Modules/Differentials/SerreDuality/Quasicoherent.lean:37–47,59–64`, `SerreDuality/CupProduct.lean:39–53,73–83` and `Curves/Cohomology/Trace/Duality/Basic.lean:47–48,153–162,174–225`, relative to `TauCeti/AlgebraicGeometry/`.

## Other verdicts

### `Stacks.vectorGroupTorsorEquiv` — *agree* on the mathematics, route and checks

`Stacks/VectorGroupTorsor.toml:4–8`.

The homotopy fibre correctly retains the identification of the induced \(H\)-torsor with \(P\). The split extension gives the distinguished zero lift. For the trivial torsor on an affine, connectivity gives the delooping
\[
B\Omega^\infty(V\otimes_k A)
\simeq \Omega^\infty((V\otimes_k A)[1]).
\]

This identification is equivariant for the action of \(H\), so descent gives the associated bundle \(V_P\). For arbitrary prestacks one uses the limit over affine points and étale descent. Naturality is in pairs \((Y,P)\) over \(BH\) and equivariant linear maps of representations.

The finite-type and finite-dimensional hypotheses fit the existing classifying-stack and representation constructions. No reductivity assumption is necessary.

The checks are correct. For \(V=0\) both spaces are contractible. For \(H=1\), \(V=k\), \(A=k\oplus k[1]\), the space is connected with \(\pi_1=\pi_2=k\). The formulation by mapping spaces works for large prestacks as well, with the stated qualification on existence of global sections.

The dependencies supply the required constructions. In particular, see `Stacks/Classifying.toml:6–7`, `Group/Representations.toml:6–7`, `Derived/Sheafification.toml:6–7`, `Sheaves/Descent.toml:6–7`, `Sheaves/QCoh.toml:6–7`, `plans/Roadmap/AnalyticStacks/QCoh.toml:6–7` and `plans/Roadmap/EnhancedDerivedSheaves/AnimatedModules.toml:6–7`.

### Provider and duplication — *agree*

I searched the declaration index at Mathlib `a7bad5ae` and Tau Ceti `b38e00ea`. Signature searches for the fibre and shifted-module comparison gave no strong match, with best scores 0.25 and 0.34.

The Tau Ceti main scan at `eb945b647f3b8d24fbd29c052c22d9341c1cb84d` found 675 new declarations and no relevant addition. I verified that revision against GitHub and ran the scan in memory.

The nearest upstream comparison, `TauCeti/CategoryTheory/Sites/NonabelianCohomology/SheafH/Basic.lean:207–215`, classifies ordinary torsor classes.

I also checked the roadmaps through `e8d110da`. The nearby targets are:

- `SchemeAndStackFoundations/README.md:4603–4629`, ordinary torsor classes and sheaf cohomology.
- `AlgebraicModuliForArithmeticGeometry/README.md:2466–2474`, twisted quotients of algebraic spaces.
- `AnalyticStacks/README.md:393–397`, quasi-coherent sheaves on classifying stacks.
- `ReductiveGroups/README.md:2802–2806`, triviality of vector-group torsors on ordinary affine schemes.

None supplies the proposed derived equivalence of spaces. No other node of `plans/` states it. Its local provider and reuse by the proof plan are appropriate.

### `Whittaker.character` — *agree* on the construction and obligations

The homomorphism from the Borel is correct by the torus equivariance of the simple-root coordinate. The pairing of a simple root with \(2\rho\) gives the square, so the theta characteristic gives the required twist.

This agrees with [GLC1] §§1.3.1–1.3.2 and 1.3.6, `functor.tex:1501–1512,1618–1635`, and [GLC2] §§1.3.2 and 9.6.2, `Loc.tex:1956–1973,10604–10621`. The empty sum for a torus is correct.

The comparison of enhanced and ordinary cohomology has the required inputs:

- `Sheaves/QCohOfScheme.toml:6–7`, especially parts (3)–(5).
- `Sheaves/ProperPushforward.toml:6–7`.
- `TauCeti/AlgebraicGeometry/Modules/Derived/TotalDirectImage.lean:49–61`.
- `TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Spec.lean:50–61`.

The classical naturality argument is sound by `Cohomology/Pullback/Comp.lean:66–75` and `Cohomology/Pullback.lean:194–198,239–245`.

The residue trace has the required normalization, with no arbitrary value introduced by its construction. The checked trace, duality and base-change declarations use only standard axioms.

### Removal of `Curves.serreTrace` — *agree*

I checked the reverse dependencies through `Whittaker/Poincare.toml:4–8`, `Statement/Conjecture.toml:57–78`, `Satake/ChangePinning.toml:13–17` and `Examples/Point.toml:11–42`.

None requires comparison with an independently constructed trace over an extension field. The actual theorem takes one setting at a time (`GLCinLean/Statement/Conjecture.lean:437–442,495–499`). Its curve is connected and nonempty (`:193–197`), so the surjective trace on the one-dimensional differential cohomology is an isomorphism.

### Remaining edits — *agree*

- The user lists in `Derived/Sheafification.toml:6`, `Sheaves/Descent.toml:6` and `Sheaves/QCohOfScheme.toml:6` correctly record the new uses.
- `plans-proof/GLCinLean/AlgebraicGeometry/Stacks/UnipotentTorsors.toml:6–7` correctly uses the shared comparison for the additive graded pieces. See [GLC2] §§12.5.7 and 12.7.8, `Loc.tex:14429–14434,14888–14913`.
- The added references in `plans-proof/README.md:32` are correct. [GLC1] §2.5.4, `functor.tex:2501–2506`, invokes the reduction of §2.3.4, `:2262–2275`. §5.1.9, `:3511–3518`, assumes the restricted tempered equivalence over all extensions. The trace comparison is an implicit obligation. The related `trace_baseChange` of `SchemeAndStackFoundations/README.md:6045–6052` concerns the proper-duality counit and does not explicitly identify it with the normalized residue trace.
- `STATUS.md:26,33` has the correct node counts. There are 401 declarations in 226 modules containing nodes, with 299 local and 102 roadmap declarations in seventeen areas. The additional root plan contains no nodes.

Tracker lint reported only the 61 superseded-field warnings. The module check found zero cycles. I also checked the combined dependency graph for cycles through either new dependency, including the proof-only user. All 1,028 upstream declaration/module pairs were confirmed.

No Lean declaration changed. The brief supplied no separate blind reading of the upstream replacements. I checked their sources and the available elaborated signatures independently. No file was changed.

## Open objections

1. Correct the identification of the torsor equivalence with the class map of [GLC2] in `VectorGroupTorsor.toml:6`.
2. Correct the attribution of the classical composite in `Character.toml:6` and record the missing upstream inputs in both nodes.