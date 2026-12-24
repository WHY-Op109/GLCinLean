# Second checker (Codex): compact objects and presentable quasicategories by left fibrations

## Round 3, at `4d488d3`

No agreement

1. `Vect.toml:6–7` now uses `compactObject_iff_homotopyCategory`, but `CompactObjectHomotopyCategory.toml:7` depends on `derivedVect` for its checks. The tracker reverses the proof order. Move the vector-space checks from that node and `targets.md:406` to `Vect.toml` and line 400. Remove `derivedVect` and `compactGeneration` from the criterion’s deps and add the criterion and `compactGeneration` to `Vect.toml`’s deps. Add `enhanced-derived-category` and `compactly-generated-stable-category` to line 400’s waits and needs. Update the check locator in `CompactGeneration.toml`. Write “In D(k) every complex is equivalent to a coproduct of shifts of k.” The complex \(k\xrightarrow{1}k\) rules out literal splitting.

2. `targets.md:391,395`. HTT 5.3.5.11 requires only a fully faithful functor from a small category. A literal small full subcategory need not exist. Write “For a fully faithful \(i:D\to C\) with D small and image in \(C^\kappa\), its κ-continuous Ind-extension is fully faithful and is an equivalence exactly when its image on D generates C under small κ-filtered colimits.”

3. Line 395 assumes closure of the chosen generating family. HTT 5.4.2.2(2), 5.4.2.4 and 5.5.1.1 give instead “For κ-accessible C, \(C^\kappa\) is essentially small and C is the κ-Ind-completion of a small model of \(C^\kappa\). When C admits small colimits, \(C^\kappa\) is closed under κ-small colimits.” Include this comparison at 391.

4. `CompactGeneration.toml:6`, line 405. Finite colimits alone miss negative shifts. Write “All integer shifts preserve compactness because they are equivalences. Close these shifts under finite colimits by (iii).”

## Round 4, at `a991a94`

Agreement

## Round 5, at `d500f5b`

Agreement
