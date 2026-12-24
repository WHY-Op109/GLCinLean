Agreement with the replacements below

1. **`Satake/Twisting.toml:6`**, also used by `HalfTwistedHeart.toml:6` and `RegularSphericalObject.toml:6` (3)(iii). [BDHitchin] §4.2.1 (`QuantizationHitchin-excerpt.tex:39,49–53`) uses graded exchange. `RootTensorProduct.lean:98–105,115–119` uses ordinary invertible sheaves. For two odd factors the square maps differ by −1. The unadjusted comparison therefore fails `TauCeti/AlgebraicGeometry/LineBundle/Root/Basic.lean:81–88`.

   After “so the clauses hold for both.” insert

   > For comparisons in Stacks.rootGerbe, whose tensor product uses ordinary lines, multiply the maps of (d) and (f) from the line of the union or product to the two ordered factors by i^{pq}, where p and q are their degrees in {0,1} and i is the square root of −1 fixed in Stacks.determinantSquareRoot. Use the inverse maps in the reverse direction. These are arrows of ordinary roots because (i^{pq})² = (−1)^{pq}. The factors form a symmetric normalized 2-cocycle on ℤ/2, since pq + (p + q − 2pq)r = qr + p(q + r − 2qr). Thus they preserve associativity, the unit and the agreement of ordered convolution with factorization. The exchange still has sign (−1)^{pq}. All comparisons of ordinary roots in the users of this node use these maps.

2. **`Satake/Twisting.toml:6`**, agreement with (h). [BDHitchin] §4.2.11 (`QuantizationHitchin-excerpt.tex:155–160`) requires Λ ∩ L₋ = 0. The description of L₋ is at line 365. Replace “for a small lattice Λ_2 at S_2, contained in the lattices of the bundle and of the trivial bundle,” with

   > choose Λ_2 contained in both lattices at S_2 and meeting L₋ of S_2 in zero, by imposing sufficiently high vanishing at S_2. Since Λ is Lagrangian, the condition at S_1 in (178) says precisely that the sections extend across S_1. Thus

3. **`Stacks/Determinant.toml:13–14`**. The grading and reduction comparison need their providers (`plans/README.md:7–9`, `ReductiveGroupsPartII/DualGroup.toml:26–29`, `Whittaker/Reduction.toml:4–7`). [GLC1] `functor.tex:1501–1517,1605–1608` gives the constant square root. Replace “Include the compatibility on the N-reduction stack ([GLC1] §§1.3.3–1.3.4).” with

   > The grading above is Groups.coweightParity applied to λ. A separate obligation is to identify the restriction of λ′ to Whittaker.ReductionStack, as a square root, with the constant square root of [GLC1] Corollary 1.3.4.

   Replace line 14 with

   `deps = ['GLCinLean.Stacks.determinantBundle', 'GLCinLean.Curves.ThetaCharacteristic', 'GLCinLean.Groups.coweightParity', 'GLCinLean.Whittaker.ReductionStack']`

**Nonblocking remarks**

`GLCinLean.lean:322` should include §4.3.15 (202) among the fixed-point references (`QuantizationHitchin-excerpt.tex:357–372`). The retract argument, normalization, fixed-point square obligations and pullback construction agree. The proposed dependencies preserve the shorter route.

**Not checked**

Unconverted sections of [BDHitchin], Lean builds and implementation of the stated obligations. No files changed.