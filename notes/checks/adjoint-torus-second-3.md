**no open objection**

All seven items agree. Commit `6f4e0ed` resolves the direction issue and introduces no new error.

### Smaller remarks

- **Classification and pinned isomorphisms — agree.** `Classification.toml:6` and `targets.md:215–216` correctly distinguish the contravariant pullback \(f^*\) from the forward equivalence \(E\). The lift has \(f^*=E.\mathrm{weightEquiv}^{-1}\). This matches Conrad Definition 6.1.8 and Theorem 6.1.17 (`luminysga3-excerpt.tex:146–155,268–277`) and Mathlib (`RootSystem/Hom.lean:288–289,427–432`).
- **Both torus checks — agree.** \(A\circ B(x,y)=(2x+y,x+y)\), whereas \(B\circ A(x,y)=(x+y,x+2y)\). Also \(A^{-1}(1,1)=(0,1)\), whereas \(A(1,1)=(2,1)\).
- **Satake and duality — agree.** `Satake/DualGroup.toml:13` and `targets.md:336` give the correct forward equivalence, inverse character pullback and coordinate change.
- **Change of pinning — agree.** `ReductiveGroupsPartII/DualGroup.toml:21` and `targets.md:338` consistently reverse composition, in accordance with Conrad Remark 7.1.2 (`luminysga3-excerpt.tex:376–378`).
- The added dependency in `PinnedRootData.toml:27` is correct and creates no cycle.

No file changed. No build ran.