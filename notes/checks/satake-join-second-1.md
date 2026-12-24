Agreement with the replacements below

1. **Mismatch — `Satake/RegularSphericalObject.toml:6`, (3)(iii)(β) and (iv)(b).** The second boundary map has its arguments reversed for \(D_{23}\). `Satake/Fusion.toml:6` (e) fixes their order. [MV] Proposition 4.6 (`Satake.tex:2046–2059`) gives the associator. [GaitsgoryDeJong] §7.5 (`dejong.tex:2071–2082,2102–2110`) requires the signs in the complex.

   Replace the last clause of (β), beginning “where the comodules”, with

   > where the ordered pairs \((P,Q)\) on \(D_{12},D_{23},D_{13}\) are respectively \((V_1⊗V_2,V_3),(V_1,V_2⊗V_3),(V_1⊗V_3,V_2)\). Identify \(P⊗Q\) with \(V_1⊗V_2⊗V_3\) by associativity and, for \(D_{13}\), the exchange of \(V_3,V_2\).

   Replace the sentence beginning “By (α) the first boundary” with

   > By (α) the first boundary applies φ to the colliding factors and the identity to the remaining factor, with the signs of the shifts. The second applies φ_{P,Q} in the order of (β). To express the terms in cyclic order 231 and 312, exchange the two blocks for D_{23} and reverse the colliding pair for D_{13}, respectively. Each exchange contributes the minus sign of (a) after identifying the targets by (β).

2. **Mismatch — `Satake/RegularSphericalObject.toml:6`, (3)(iii), “The curve”.** The affine-line objects are untwisted. Intermediate extension alone cannot identify their pullbacks with the twisted objects. [MV] Remark 5.1 (`Satake.tex:2306–2316`), [GLys] §§7.4.2–3 (`text.tex:5727–5755,5764–5791`), [GLC2] Remark 1.1.12 (`Loc.tex:1842–1850`).

   Replace the sentence beginning “Over W_f^n” with

   > Prove coverage by prescribing distinct values and nonzero first derivatives at the distinct points of a closed tuple on a common affine neighbourhood. Over W_f^n identify the completed and punctured discs of the unions of graphs and apply Hecke.loopGroupAction (1) successively to both diagrams. For finite inputs first work untwisted. The spreads pull back by (2). On finite stages prove that étale pullback commutes with intermediate extension by t-exactness and base change for j_! and j_* in its image formula. Pull back the comparisons, then twist by ℒ_I on X^I using (d) and (f).

3. **Dependencies — `RegularSphericalObject.toml:7`, `HalfTwistedHeart.toml:7`.** `plans/README.md:7–9` requires immediate inputs. `PerverseStrata.toml:6,13` supplies smooth exactness and only open restriction of intermediate extension. `Convolution.toml:13` supplies closure and associativity.

   Append to the former, with prefix `GLCinLean.` on each entry,

   `Hecke.loopGroupAction`, `LoopGroups.RanLoopGroup`, `Satake.convolution`, `DModules.rightCrystals_hDescent`, `DModules.holonomic_isLE_iff_forall_starPullback_isLE`, `DModules.holonomicShriek`, `DModules.isHolonomic_extraordinaryPullback`, `DModules.TwistedCrystals`, `DModules.twistedExtraordinaryPullback`.

   Append `GLCinLean.Satake.convolution_preserves_perversity` to the latter. Remove `GLCinLean.Satake.fusion` from `ChiralHecke.toml:7` and `Cousin.toml:7`, and `GLCinLean.DModules.intermediateExtension` and `GLCinLean.DModules.holonomicShriek` from `Cousin.toml:7`. Their constructions use the supplied chiral multiplication (`:6` in both files).

**Nonblocking remarks**

The shifts and the \(D_{13}\) composite agree. Invoke braidedness after transport. The exchange signs multiply to \((-1)^{p_2p_3}\). The ordinary-root factors agree in both bracketings and their users ([BDHitchin] §4.2.1, `QuantizationHitchin-excerpt.tex:39,44,49–53`).

Both conflict resolutions agree. `STATUS.md:16–19` checks out, including 388 nodes, 229 proof nodes and longest chain 34. The dependency edits preserve acyclicity and length. Deleted facts remain in `GLCinLean.lean:362–373`, `plans/README.md:27`, `Hecke/Action.toml:6` and `STATUS.md:65`.

**Not checked**

Lean builds, implementation of outstanding obligations and independently agreed changes outside the join. No files changed.