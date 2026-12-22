## One open objection

**The direction of the character map in Satake — unsure.**

`plans/GLCinLean/GeometricLanglands/Satake/DualGroup.toml:13`, read with `plans/Roadmap/ReductiveGroupsPartII/DualGroup.toml:14` and `docs/worker-targets/targets.md:215–216,336`.

The restriction to identity lattice maps is gone. However, the worker calls the lattice map \(f^*\), whereas `Groups.dualityData` uses a forward `RootPairing.Equiv`. These maps have opposite directions. Conrad Definition 6.1.8 explicitly distinguishes them (`luminysga3-excerpt.tex:146–155`). Mathlib's `RootSystem/Hom.lean:66–76,288–289,427–432` fixes the direction of `weightEquiv`.

Inversion of \(\mathbb G_m\) cannot detect this error. On \(\mathbb G_m^2\), take the duality map \(A(x,y)=(x+y,y)\). The character \(A(0,1)=(1,1)\) must pull back to \((0,1)\). Applying \(A\) again gives \((2,1)\).

**Replacement in `Classification.toml:6` and `targets.md:215–216`**

> An isomorphism \(f:G\to G'\) induces a Mathlib equivalence from the based root datum of \(G'\) to that of \(G\), with weight map \(f^*\). This assignment reverses composition. The pinned lift of a forward equivalence \(E\) induces \(E^{-1}\) under this convention.

**Replacement in `Satake/DualGroup.toml:13`**

> Let \(E\) be `Satake.tannakaRootDatum_equiv_dual` followed by `Groups.dualityData`. The unique pinned identification \(i:H\to\check G\) has character pullback `E.weightEquiv.symm`. Compare the transported pinning using this change of coordinates.

## Smaller remarks

- **Lifting — agree.** `PinnedAutomorphisms.toml:6` and `targets.md:203–204,210` settle objection 1 completely, including divisibility, linear independence, the coset conclusion and empty simple-root systems. The extension theorem applies without finite generation (`Divisible/Extension.lean:106–114`).
- **Pinned isomorphisms — agree apart from the direction above.** The subgroup and root-vector conditions now match Conrad Definition 6.1.14 and Theorem 6.1.17 (`luminysga3-excerpt.tex:220–222,268–277`).
- **Existence — agree.** `targets.md:214` adds the required Borel prerequisite. Add `deps = ['GLCinLean.Groups.rootDatum']` at `PinnedRootData.toml:26–27` to record the new argument in the tracker.
- **Canonical transport — agree.** `ReductiveGroupsPartII/DualGroup.toml:21` and `targets.md:338` now require independence, composition and compatibility on both sides, as in Conrad Remark 7.1.2 (`luminysga3-excerpt.tex:376–378`).
- **Satake and conjugation — agree.** `Satake/DualGroup.toml:20` fixes the coordinates. `ChangePinning.toml:6` gets the direction and central ambiguity right. Leaving the sign for the worker to verify is acceptable. The cited differential conventions give \(\varepsilon=1\).

No file changed. No build ran.