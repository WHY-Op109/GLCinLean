No agreement

**The mathematical objection from the previous review is settled.** The new route proves stability for arbitrary coherent squares, including the degenerate ones. I have two objections to the instructions at `docs/worker-targets/targets.md:283`.

## Open objections

### 1. Mismatch — the reference to HA 1.4.2.27

The new outline calls this a proposition. It is **Corollary 1.4.2.27**, as HA Remark 1.1.2.15 confirms in `references/papers/LurieHA-2017-09-18/src/HA-stability-excerpt.tex:127`.

The description of the unused proof through homotopy pushouts of simplicial categories is also unnecessary.

**Exact wording.** Replace the sentence beginning “HA proves Proposition 1.3.2.10” with:

> For the stability of the differential graded nerve of all complexes, compare HA Proposition 1.3.2.10 and Corollary 1.4.2.27. Here prove stability directly by the assembly in (5).

### 2. Mismatch — the old prerequisites survive the change of proof

The remaining proof uses neither `limit-mapping-space-criterion` nor the Hom-complex comparison of `dg-nerve-mapping-cone-model`. The candidate squares needed in (6) belong to `dg-nerve-candidate-cone-squares`, line 266. Their formulas are in `DGNerve/ConeSquare/Basic.lean:51–140` and `ConeSquare/KInjective.lean:118–248`.

I checked the files of #62032 and #67067. Neither uses the mapping-space limit criterion. The latter does use `dg-nerve-left-mapping-space-model`, so keep that prerequisite while the first pull request is in flight.

**Exact wording.** Replace the `needs:` clause with:

> needs: `dg-nerve-candidate-cone-squares`, `dg-nerve-left-mapping-space-model`, `quasicategory-finite-limits-from-pullbacks`, `dg-nerve-cospan-limit-cones`, `mapping-cone-null-composite-comparison`

These are completed prerequisites apart from the two new items. The correction changes no immediate eligibility.

## Verdicts

### Line 284 — `mapping-cone-null-composite-comparison` — Agree

Both differentials in degree \(n\), in the indicated order of summands, are

\[
\begin{pmatrix}
d_X&0&0\\
-a&-d_E&0\\
h&b&d_T
\end{pmatrix}.
\]

The componentwise identification therefore gives an actual isomorphism of complexes. The sign of `−h` in `lift` and the shift by positive one are correct.

Mathlib's `MappingCone.lean:267–294,375–401` and `MappingCocone.lean:197–225,260–285`, together with Tau Ceti's `MappingCocone/Basic.lean:171–202,237–267`, provide the component formulas. `MappingCone.lean:768` and `ShiftSequence.lean:50` give (2).

I elaborated both identity cases in Lean, and the deduction of (2) assuming (1). For the second identity, the proof argument can be `by rw [mappingCocone.δ_snd, neg_add_cancel]`.

Neither zero maps nor zero complexes require exceptions. The hypotheses for (1) and (3) suffice without an abelian category. The existing `mappingCone.transposeIso` concerns a strictly commutative square and does not cover arbitrary `h`.

One reasonable pull request.

### Line 285 — `dg-nerve-cospan-limit-cones` — Agree

The hand proof is complete.

- **Coordinates.** `SSet.slice.isPullback_horn₂₂` gives the pair of simplices with exactly the required common face. In `DGNerve/Basic.lean:118–153`, adjoining the interior vertex `Y` reverses every old boundary sign. The new term has coefficient −1. Thus \(c=v\circ\mathbf a-(d+\mathfrak b)\varepsilon\), and likewise for the other leg.
- **Composition.** The order specified in the item includes the Koszul conversion. `CategoryTheory/DG/Basic.lean:284–288,340–343` then gives the stated Leibniz rule and associativity. In particular, \(\theta\circ\mathfrak b t=\mathfrak b(\theta\circ t)\). The equation proving that \(t\) is a cocone is correct.
- **Operators.** The appended vertices stay distinct from the base vertices. Consequently the injectivity test on \(\{i\}\cup S\) is exactly the test in `DGNerve/Basic.lean:314–326`, including repeated base vertices and empty \(S\).
- **Lifting.** The prescribed faces determine precisely the coordinates with proper support. Their overlaps agree. The remaining pair has full support. Choosing its \(\zeta=0\) works, also for \(n=0\), where the boundary is empty.
- **Terminality.** `Quasicategory/TerminalVertex.lean:284–295` and `Limit/Edge.lean:116–117` give (3). I elaborated the deduction from the lifting property in Lean.
- **Opposite.** `DGNerve/Opposite.lean:156–165` contributes sign \(+1\) to a triangle. Opposite composition multiplies the third coordinate by \((-1)^k\), an invertible factor, and contributes no sign to the comparison map of degree zero. Interchanging the legs negates both differences. The dual follows.
- **Squares.** `Quasicategory/Stable.lean:92–166` identifies the same two triangles on both sides, with the same diagonal. This includes squares with equal vertices, identity edges or nonzero homotopies between equal composites.

The universe is `SSet.{max u v}` for `C : Type u` and `R : Type v`. In the Lean statement, read the vertex denoted by `L` as `(TauCeti.dgNerveEquiv R C).symm L`.

This is the largest item. One pull request is plausible, with the 1,250-line limit per new file being the principal risk.

### Line 283 — `enhanced-derived-stable` — Agree mathematically

All six steps work.

1. I elaborated the binary biproduct instance from `isKInjective_of_isLimit_fan` and `BinaryBiproduct.isLimit`.
2. `−snd b` has the required differential. The comparison is exactly `lift b a (-h)`.
3. The negative second inclusion gives the required difference. The comparison is exactly `desc a h b`.
4. Both comparisons use the same homotopy. Line 284 gives the equivalence of their quasi-isomorphism conditions.
5. The zero vertex and the preceding results supply every hypothesis of [the stability assembly](https://github.com/TauCetiProject/TauCeti/blob/ab545a05a8f149e6a5c012f878b38163c490dc31/TauCeti/AlgebraicTopology/Quasicategory/Stable.lean#L691-L702).
6. The actual lifted candidate triangles have coherences `inl f` and `−snd f`, respectively. The claimed universal properties and fibre and cofibre conclusions follow.

The Grothendieck case is true. For the Lean theorem use the natural generality `A : Type u`, `[Category.{v} A] [Abelian A]`, `R : Type v`, `[CommRing R] [Linear R A]`. Neither Grothendieckness nor a chosen derived category nor existence of K-injective resolutions enters this proof.

One further pull request is reasonable. The later triangulated comparison remains with `enhanced-derived-category`, line 286, consistently with [E0.6 and E1.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/EnhancedDerivedSheaves/README.md#e13-the-enhanced-derived-category).

### Lines 287–288 — additional `serves:` clauses — Agree

Both prerequisites serve stability under the submitted proof. The new items require no `held:` or `waits for:` clause. The release instruction for [#67067](https://github.com/TauCetiProject/TauCeti/pull/67067) remains correct.

**Operational note.** [#68001](https://github.com/TauCetiProject/TauCeti/pull/68001) is now open with our marker `dg-nerve-simplex-cocones`. Mark line 287 `[~]` with `in flight: #68001` at the session's `OPENED` update. This is the planned prerequisite. I found no competing implementation of the new targets.

## A shorter route

The submitted slice proof is preferable to my earlier mapping-space route. There is also a way to shorten its dependency chain by one item.

`SSet.slice.hasLiftingProperty_map_δ_one`, `Quasicategory/Slice.lean:213–216`, says that restricting cones over an edge to its source is a trivial fibration. I elaborated its application to the required boundary lifting problem.

The following alternative removes the dependency of line 285 on `dg-nerve-cocone-coordinates`.

> Retain the common cocone `c` into `T` as a coordinate. A simplex over `v` is a cocone `𝐚` into `Y`, a cocone `c` into `T`, and a family `ε` satisfying `v ∘ 𝐚 − c = (d + 𝔟) ε`. This follows in both directions by separating the coherences through `Y` from those avoiding `Y` in the cocone equations. Likewise for `w`. Define `Ψ` as above. For a boundary lifting problem over `t`, form `𝐚 = p_Y ∘ t` and `𝐛 = p_Z ∘ t`. Lift the prescribed boundary over `w` with source `𝐛` by `SSet.slice.hasLiftingProperty_map_δ_one`. This supplies `c` and `ζ`. Put `ε = θ ∘ t + ζ`. Then `(d + 𝔟) ε = v ∘ 𝐚 − c` by the equation for `t` and the equation for `ζ`. The two simplices have the same common face and restrict to the prescribed boundary.

This uses the simplex-cocone structure alone. If adopted, remove `dg-nerve-cocone-coordinates` from line 285's `needs:` and undo its additional `serves:` at line 288. The localization proof still needs that item.

## What I did not check

I checked `51b75dc..3319a08`, Mathlib at `3b556f815b81`, and Tau Ceti `origin/main` at `ab545a05a8f149e6a5c012f878b38163c490dc31`. The open-pull-request comparison covered the file lists of 2,757 GitHub and 465 Forgejo pull requests.

I did not formalize the entire slice construction or the three-summand isomorphism, measure the resulting Lean line counts, or run a build. HA Construction 1.3.1.6 and Proposition 1.3.2.10 lack converted TeX in the checkout. I checked their relevant formal content against Tau Ceti and the roadmap. The diff check passed. I changed no files.