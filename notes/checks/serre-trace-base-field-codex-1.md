# Independent check of `change/serre-trace-base-field`

Commit `c5331abe` over `main` at `31a53c0b`. Tau Ceti pin `b38e00ea`.

**The decision to drop compatibility with extension of the base field is sound. I have two open objections to the branch as written.**

## Open objections

### 1. *Unsure* — The derived character needs a more precise construction

`plans/GLCinLean/GeometricLanglands/Whittaker/Character.toml:6–7`.

The two new dependencies supply the required derived base change and comparison of global sections. They leave a further step unspecified. A torsor on a derived test scheme belongs to a space of torsors, and taking its ordinary cohomology class loses higher homotopy.

For \(S=\operatorname{Spec}A\) derived, write \(C=R\Gamma(X,\omega_X)[1]\). The required construction on the additive torsor stack is the natural composite

\[
\begin{aligned}
\operatorname{Bun}_{(\mathbb G_a)_{\omega_X}}(S)
&\simeq \Omega^\infty(C\otimes_k A)\\
&\longrightarrow \Omega^\infty(H^1(X,\omega_X)\otimes_k A)\\
&\xrightarrow{\operatorname{tr}\otimes 1}\Omega^\infty A.
\end{aligned}
\]

The first arrow after the equivalence comes from the canonical truncation \(C\to H^0(C)=H^1(X,\omega_X)\), **before tensoring with \(A\)**. The equivalence requires identifying additive torsors with sections of the shifted quasi-coherent module.

This matters already for \(X=\mathbb P^1\) and \(A=k\oplus k[1]\), the square-zero derived algebra. The additive torsor space and the target both have \(\pi_1=k\), and the trace induces an isomorphism on it. Ordinary torsor classes alone cannot describe that map.

Evidence:

- [GLC2] §9.6.2, `Loc.tex:10604–10621`, gives the map of stacks. §12.7.3, `Loc.tex:14809–14815`, treats derived affine points as mapping spaces.
- `plans/GLCinLean/AlgebraicGeometry/Derived/Prestack.toml:6` requires space-valued functors.
- `plans/GLCinLean/AlgebraicGeometry/Sheaves/ProperPushforward.toml:6` and `QCohOfScheme.toml:6` give the two comparisons claimed by the branch.
- The pinned `CategoryTheory/Sites/NonabelianCohomology/SheafH/Basic.lean:207–215` gives a bijection of ordinary torsor classes.
- `plans-proof/GLCinLean/AlgebraicGeometry/Stacks/UnipotentTorsors.toml:6–7` already anticipates the comparison of additive torsor stacks with enhanced cohomology.

**Open.** Make the derived composite and its naturality explicit obligations of `Whittaker.character`, or factor out the shared additive-torsor comparison. The two added dependencies are appropriate. The comparison must be available in `plans/`, independently of the proof-only filtration. No extension-of-fields theorem is needed here.

### 2. *Mismatch* — The pull-request table overstates the earlier duality results

`docs/blueprint-providers.md:415–416`.

The description of #50425 omits the exact-constants hypothesis, the discrete valuation ring condition in codimension one and invertibility of relative differentials. An integral proper curve alone does not supply those hypotheses. Compare the pinned `AlgebraicGeometry/Modules/Differentials/SerreDuality/Quasicoherent.lean:37–47,59–64`.

Likewise, #50524 supplies the earlier residue cup pairing under additional hypotheses (`SerreDuality/CupProduct.lean:39–45,78–82`). The ground-field cup pairing in the new provider row comes from #56596 (`Curves/Cohomology/Trace/Duality/Basic.lean:174–225`). All three pull requests on line 416 are at the pin, although the row says “both”.

**Open.** Qualify the earlier results or refer to the precise provider rows, and correct the count. These inaccuracies were partly inherited from `main`.

## Other verdicts

### Compatibility with extension of the base field — *agree*

[GLC1] §1.3.6, `functor.tex:1618–1635`, constructs the sum of the simple-root extension characters. [GLC2] §9.6.2, `Loc.tex:10604–10621`, supplies its factorization through the vector group of \(H^1(X,\omega_X)\). Both work over a fixed field.

I followed the reverse dependencies through `Whittaker/Poincare.toml:4–8`, `plans/GLCinLean/Statement/Conjecture.toml:57–78`, the change-of-pinning theorem and the trivial-group examples. None compares the independently constructed characters of \(X/k\) and \(X_K/K\). The actual statement quantifies over one setting at a time (`GLCinLean/Statement/Conjecture.lean:437–442,495–499`).

Evaluating a character at a \(K\)-point uses the scalar extension of its defining linear form. Identifying that form with the separately constructed canonical trace over \(K\) is a further theorem. Removing this requirement from the statement plan respects natural generality.

### Pinned trace and duality — *agree*

Paths below are relative to `.lake/packages/TauCeti/TauCeti/AlgebraicGeometry/`.

- `Curves/Cohomology/Trace/Basic.lean:39–40,56–74,81–108` defines the ground-field linear functional, sums over disconnected components, gives zero on the empty scheme and proves surjectivity for nonempty curves.
- `Curves/Cohomology/Trace/Connected.lean:209–235,278–301` constructs it using the residue trace over the constants followed by the field trace.
- `Modules/Differentials/Trace.lean:284–315,331–364` establishes the residue normalization and independence of the separating function. The choice introduces no arbitrary value.
- `Curves/Cohomology/Trace/Duality/Basic.lean:113–126,146–162` proves precisely the claimed unique representation of every linear functional for every quasi-coherent sheaf.

For the statement’s connected curve over an algebraically closed field, the constants are \(k\) and \(H^1(X,\omega_X)\) is one-dimensional (`Curves/Differentials.lean:85–87,181–187`). Surjectivity therefore makes the trace an isomorphism. The empty curve is excluded by `Conjecture.lean:193–197`. The empty sum for a torus is correct.

### Classical affine families — *agree*

`Cohomology/FlatBaseChange.lean:642–665` gives exactly the stated equivalence and pure-tensor formula. Naturality follows by composition on the top open (`Cohomology/Pullback/Comp.lean:66–75`), its comparison with whole-scheme cohomology and semilinearity (`Cohomology/Pullback.lean:194–198,239–245`).

I independently elaborated the proposed \(R\)-linear functional in Lean for an arbitrary commutative \(k\)-algebra \(R\). The inspected trace, duality and base-change declarations use only standard axioms.

### Proof plan and status — *agree*

- `plans-proof/GLCinLean/AlgebraicGeometry/DModules/CommutativeAlgebra.toml:13–15` and `Factorization/ChiralHomology.toml:34–36` correctly retain the trace as an input to the de Rham construction. [BDChiral] §4.6.5, `cha_ch4-excerpt.tex:163–188`, uses the trace with coefficients and the indicated shift.
- `LocalSystems/CompleteIntersection.toml:13–15` retains the duality needed for the cotangent calculation. [ArinkinGaitsgory] Proposition 10.6.6(a), `singsupp.tex:7777–7832`, checks smoothness at \(k\)-points.
- `plans-proof/README.md:32` identifies a genuine comparison obligation for reproducing the canonical construction after base change in [GLC1] §2.3.4, `functor.tex:2253–2275`. The paper invokes base change of everything there and leaves the trace comparison implicit.
- `STATUS.md:26,33` has the correct counts. I verified 400 nodes in 225 modules, including 298 local nodes and 102 roadmap nodes in seventeen areas. The proof plan has 195 nodes. Tracker lint reported only superseded-field warnings. The module check found zero cycles, and the upstream-name check confirmed all 1,024 declaration/module pairs.

No Lean declaration was added or changed. The brief supplied no blind reading of the upstream replacements, as contemplated by `prompts/task-check.md:23`. I checked their source and elaborated signatures independently. No file was changed.

**Open objections**

1. Specify the space-valued additive torsor comparison and truncation defining the derived Whittaker character.
2. Correct the hypotheses and attribution of the duality results in `docs/blueprint-providers.md:415–416`.