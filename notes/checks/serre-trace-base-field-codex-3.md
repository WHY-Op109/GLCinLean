# Independent check, round 3

Branch `change/serre-trace-base-field`, commits `c5331ab`, `edef9b6` and `858a314` over `31a53c0`.

**Both objections from round 2 are closed.** The four orientation conventions agree with one another, the pinned constructions and the papers. I agree with removing `Curves.serreTrace` from the statement plan.

## 1. Objections from round 2

### Torsor equivalence and class map — *agree*, closed

`notes/checks/serre-trace-base-field-codex-2.md:9–26`.

`plans/GLCinLean/AlgebraicGeometry/Stacks/VectorGroupTorsor.toml:6` now correctly identifies the equivalence as the first step constructing the class map of [GLC2] §9.6.2, `Loc.tex:10607–10621`.

`plans/GLCinLean/GeometricLanglands/Whittaker/Character.toml:6` supplies the remaining steps. In particular, truncation of \(C=R\Gamma(X,\omega_X)[1]\) occurs before tensoring with the derived test algebra. This preserves the required natural map of spaces and resolves the elliptic-curve counterexample from round 2.

### Classical composite and upstream declarations — *agree*, closed

`notes/checks/serre-trace-base-field-codex-2.md:28–45`.

`Whittaker/Character.toml:6` correctly attributes the composite to this project and names its upstream ingredients. Writing \(e_R\) for the flat base-change equivalence, the composite is
\[
(\operatorname{tr}_X.\mathrm{baseChange}\ R)\circ e_R^{-1},
\qquad r\,g^*x\longmapsto r\,\operatorname{tr}_X(x).
\]

I elaborated the composite and proved this formula in Lean for an arbitrary commutative \(k\)-algebra \(R\).

The pinned evidence, with paths relative to `TauCeti/` unless indicated, is

- `AlgebraicGeometry/Cohomology/FlatBaseChange.lean:642–665`
- `Mathlib/LinearAlgebra/Dual/BaseChange.lean:41–48`
- `AlgebraicGeometry/Curves/Cohomology/Disconnected/Basic.lean:60–73` for the vanishing needed by truncation.

`Stacks/VectorGroupTorsor.toml:6` now names the semidirect product, inclusion, projection, coordinate Hopf algebra and tensor points. The choice \(\operatorname{Spec}(\operatorname{Sym}(V^\vee))\) is correct for finite-dimensional \(V\). See `CategoryTheory/Monoidal/SemidirectProduct/Basic.lean:178–188,274–284`, `Algebra/AlgebraicGroup/CommHopfAlgCat/SemidirectProduct.lean:53–85` and `Algebra/AlgebraicGroup/AdditiveGroup/TensorPoints.lean:33–41,57–62`.

## 2. Orientation

### `Groups.RepresentationCategory` — *agree*

`plans/GLCinLean/AlgebraicGeometry/Group/Representations.toml:6–8`.

The additional normalization is meaningful. Even a symmetric monoidal equivalence compatible with the forgetful functor permits inversion of \(\mathbb G_m\).

The pin uses left torsors and the diagonal quotient
\[
[h\cdot s,h\cdot v]=[s,v].
\]
For the trivial torsor the identification is \([a,v]\mapsto a^{-1}v\). A bar loop \(h\) acts on the trivial left torsor by \(a\mapsto ah^{-1}\), hence on its associated vector by \(h\). This agrees with the action obtained by evaluating the comodule.

Evidence in `CategoryTheory/Sites/NonabelianCohomology/ContractedProduct.lean:215–220,250–255,406–418,492–502`, `Algebra/Coalgebra/Comodule/PointsAction.lean:179–192` and `Algebra/AlgebraicGroup/Representation/PointsAction/Basic.lean:79–97,153–158`.

### `Whittaker.rhoTorsor` — *agree*

`plans/GLCinLean/GeometricLanglands/Whittaker/Reduction.toml:6–8`.

The pinned action on a frame \(\phi:\mathcal O\overset{\sim}{\to}L\) is \(g\cdot\phi=\phi\circ g^{-1}\). Consequently
\[
[\phi,x]\longmapsto\phi(x)
\]
is invariant under the diagonal action and identifies the associated line with \(L\). Extension of structure group introduces no further inversion.

See `AlgebraicGeometry/LineBundle/FrameTorsor.lean:167–172,184–198,334–344` and `ContractedProduct.lean:609–614,710–715`.

For the theta characteristic \(M\), the line associated to \(\lambda\) therefore is \(M^{\otimes\langle\lambda,2\rho\rangle}\). A simple root has height one, so its pairing with \(2\rho\) is **positive two**. The resulting line is \(M^{\otimes2}\simeq\omega_X\).

This follows from `Algebra/AlgebraicGroup/SplitTorus/RootDatum/TwoWeylCocharacter.lean:92–100,139–147` and agrees with [GLC2] §§1.2.4 and 9.6.2, `Loc.tex:1937–1939,10615–10617`.

### `Stacks.vectorGroupTorsorEquiv` — *agree*

`Stacks/VectorGroupTorsor.toml:6–8`.

Conjugation by \((0,h)\) in \(V\rtimes H\) sends \((v,1)\) to \((hv,1)\). This is precisely the action calculated above. See `Algebra/AlgebraicGroup/Representation/PointsAction/Semidirect.lean:74–79,97–102` and `Mathlib/GroupTheory/SemidirectProduct.lean:74–77,143–146`.

The affine delooping argument is equivariant, and étale descent gives the stated fibre equivalence. The projective-line test distinguishes the two orientations correctly. \(H^1(\mathcal O(-2))=k\) whereas \(H^1(\mathcal O(2))=0\). See `AlgebraicGeometry/Cohomology/ProjectiveSpace/TopDual.lean:164–175` and `AlgebraicGeometry/LineBundle/ProjectiveLine/Cohomology.lean:38–45`.

The split lift, zero representation and derived square-zero algebra checks are correct. The generality is appropriate. No reductivity hypothesis is needed.

### `Whittaker.character` — *agree*

`Whittaker/Character.toml:6–8`.

The equivariance of the simple-root coordinate makes \((n,t)\mapsto(\psi_i(n),\alpha_i(t))\) a homomorphism for the stated semidirect product. The preceding calculations give \(\operatorname{pr}^*\omega_X\).

This agrees with `plans/Roadmap/ReductiveGroups/PinnedRootData.toml:6,12–13,19–20`, [GLC1] §1.3.6, `functor.tex:1618–1635`, and [GLC2] §§1.3.2 and 9.6.2, `Loc.tex:1956–1973,10604–10621`. The sign qualification in [GLC1] §1.3.8, `functor.tex:1667–1669`, concerns the exponential coefficient formula. It does not reverse the associated line.

The empty sum for a torus is correct.

## 3. Dependencies — *agree*

`Group/Representations.toml:7` adds `Stacks.groupTorsor`. `Whittaker/Character.toml:7` adds `Whittaker.rhoTorsor` and `Groups.RepresentationCategory`. All three dependencies are justified.

I checked the complete branch against the base commit.

- The statement plan has 401 nodes in 226 modules, with no cycle.
- The combined statement and proof plans have 596 nodes, with no dependency cycle or missing dependency.
- The combined module graph retains exactly the three cyclic components already present at `31a53c0` and documented in `plans-proof/README.md:9`. No new edge creates a cycle.

The upstream-name check confirmed all 1,035 declaration and module pairs.

## 4. Trace and remaining edits — *agree*

The ground-field trace and its Serre duality characterization are supplied by `AlgebraicGeometry/Curves/Cohomology/Trace/Basic.lean:56–74,79–108` and `Trace/Duality/Basic.lean:113–126,146–162,174–225`. Independence of the separating function is established in `AlgebraicGeometry/Modules/Differentials/Trace.lean:284–315,331–364`.

On the connected nonempty curve of the statement the trace is a surjection from a one-dimensional space, hence an isomorphism. See `AlgebraicGeometry/Curves/Differentials.lean:181–187` and `GLCinLean/Statement/Conjecture.lean:193–197,437–442,495–499`. I found no reliance on a junk value or degenerate input.

The statement uses one setting at a time. Its character needs scalar extension of the fixed trace. Comparison with the separately constructed trace of \(X_{k'}\) belongs to the proof obligations. The removal of `plans/Roadmap/JacobianChallenge/SerreDuality.toml:4–7` at the base is sound.

**`plans-proof/README.md:32` is correct.** [SchemeAndStackFoundations §2.21, lines 6045–6052](https://github.com/TauCetiProject/TauCetiRoadmap/blob/e8d110dab430f264836e2cab3b6491478129e0bd/TauCetiRoadmap/SchemeAndStackFoundations/README.md#L6045-L6052) gives base change of the duality counit. Applying it to the residue trace requires the compatible smooth dualizing identification and the normalization of that counit on both curves. The comparisons in §§2.20 and 3.3 refer to the line-bundle duality theorem, whose pinned statement explicitly leaves the canonical pairing unspecified (`AlgebraicGeometry/LineBundle/SerreDuality.lean:102–109`).

The proof's field-extension arguments are present in [GLC1] §§2.3.4, 2.5.4 and 5.1.9, `functor.tex:2262–2275,2501–2506,3511–3518`. The trace comparison is an implicit requirement of transporting these constructions.

I also agree with the provider entries in `docs/blueprint-providers.md:101,103–108,188–189,231,343,419–421`, the user lists in `Derived/Sheafification.toml:6`, `Sheaves/Descent.toml:6` and `Sheaves/QCohOfScheme.toml:6`, and the corresponding proof-plan edits in `DModules/CommutativeAlgebra.toml:13–15`, `Factorization/ChiralHomology.toml:34–36`, `LocalSystems/CompleteIntersection.toml:13–15` and `Stacks/UnipotentTorsors.toml:6–8`.

## 5. Separate observation and verification scope

The suspicion recorded in `858a314` about `plans/GLCinLean/GeometricLanglands/Examples/Torsors.toml:6` is justified. With positive scaling, the punctured plane identifies equivariantly with the pinned frame torsor of \(\mathcal O(1)\) by sending \(v\) to the dual frame taking \(v\) to \(1\). Its identification with frames of \(\mathcal O(-1)\) holds after forgetting the action. This unchanged example lies outside the branch's dependency changes and is not an objection to this branch.

The signature searches at Mathlib `a7bad5ae` and Tau Ceti `b38e00ea`, the in-memory scan of Tau Ceti `origin/main` at `eb945b647f3b8d24fbd29c052c22d9341c1cb84d`, and inspection of subsequent upstream changes through `ab237fe9` revealed no duplicate derived torsor equivalence, classical composite or residue-trace base-change theorem.

No Lean declaration changed. No separate blind reading of the upstream replacements was supplied. I checked their source and elaborated the trace composite directly. The frame and contracted-product checks used pinned source because their cached build artifacts were absent or incompatible.

No files were changed.

no open objection