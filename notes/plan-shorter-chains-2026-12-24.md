# Shorter chains in the plan of the statement (study, 2026-12-24)

At commit `80576c9` the plan has 254 open nodes below the statement, the longest chain has 42 nodes, and waves 1 to 5 hold 66 nodes, 3 of them written here. Each figure below comes from the wave script on a changed copy of the graph. "Small" and "big" are the classes of `prompts/task-change.md`.

| Proposal | Longest chain | Waves 1–5 (written here) | Class | Risk |
|---|---|---|---|---|
| 1. Split modules whose nodes start at different times | 42 | 66 (3); by module, 10 → 16 startable | small | none |
| 2. Classical helper nodes | 42 | 71 (8) | small | low |
| 3. Carrier of the animated algebras before its theory | 41 | 81 (17) | small in form; new worker item | medium |
| 4. Regularity leaves the plan of the statement | 40 | 66 (3); 3 open nodes fewer | big | medium |
| 5. Naive Satake functor for the Tannakian group | 38 | 66 (3) | big | medium |
| 6. Split `Sheaves.Coherent` | 40 | 66 (3) | small | low |
| 7. Split `DModules.IsHolonomic` | 41 | 66 (3) | small | low |
| 8. `Infinity.mappingSpaces` keeps only its criterion | 41 | 67 (5) | small | low |
| Small ones together (2, 6, 7, 8) | 39 | 72 (10) | | |
| All | 33 | 86 (23) | | |

## Work that can start now

- **`Counterexamples.mvPolynomial_tor_one_map_quotient_mul_X_ne_zero`.** Its only input is proved, and it is commutative algebra. Its module is not ready, because the module's second node is in wave 10. No other open node written here has all inputs proved.
- **Proposal 1.** `tracker ready` lists modules. Seven nodes written here of waves 1 to 5 wait for a later node of their module: `Examples.trivialGroupSetting` (32 waves), `Whittaker.rhoTorsor` (13), the Tor node (9), `Examples.isAlgebraicStack_torsorStack_gm` (8), and three examples on `Vect` (2). Put each in a module with nodes of its own wave. In 21 modules the nodes are two or more waves apart.
- **Proposal 2.** Five nodes have classical content that does not use their open inputs. Give each a helper node in a ready module:
  - `Actions.hyperbolicInterpolation`: the fixed points, the attractor and the repeller of a 𝔾ₘ-action on a scheme. Mathlib and Tau Ceti have no attractor, at the pin or on `main`. Writable now.
  - `Whittaker.rhoTorsor`: the torus torsor that a cocharacter induces from a 𝔾ₘ-torsor, with the line bundle of a character. `TauCeti.GroupScheme.pushforwardTorsor` and `AlgebraicGeometry.Scheme.Modules.frameTorsor` are at the pin. Writable now.
  - `LocalSystems.nilpotentCone_closed_conical`: a function on S × X that is horizontal along a smooth connected curve in characteristic 0 is pulled back from S. Writable now.
  - `LoopGroups.LoopGroup` and `AffineGrassmannian`: the classical ind-schemes. `TauCeti.HopfAlgebra.poleBoundedCoconeIsColimit` is on `main` and not at the pin. Writable after the next pin move.
  - Risk: `Derived.Prestack` allows no second carrier, so each helper is a statement on set-valued functors, which the node transports.
- **At the next pin move.** `Stacks.gerbeContractedSum` has a declaration on `main` for every clause; delete it after the interface check.
- **Targets for the Worker.** `Satake.convolution_isSemisimple` and `Satake.semisimpleTannakaGroup` rest on general statements without geometry: in a neutral Tannakian category in characteristic 0 the semisimple objects are closed under tensor product and form a Tannakian subcategory. The decision of 2026-11-19 gives such statements to the Worker, so the target pass can add them now.

## The proposals that shorten the chain

**3. Carrier of the animated algebras.** `Derived.affineScheme` and `Derived.Prestack` use the quasicategory of animated algebras with π₀ and the discrete algebras. They do not use presentability or the extension from polynomial algebras, for which the worker item `animated-algebras` waits through `nonabelian-derived-category`. The carrier is a full subcategory of a functor quasicategory; `SSet.spaces` and `SSet.fullEnhancedSubcategory` are at the pin. Split `Derived.commutativeAlgebra` into the carrier and its theory, as the decision of 2026-11-19 split off its comparison. `Derived.Prestack` moves from wave 6 to wave 3. Risk: the Yoneda embedding still waits for straightening, so only the definitions that need the carrier alone gain. The split needs a new item in the target pass and Tau Ceti's agreement.

**4. Regularity.** `DModules.IsRegularHolonomic` (wave 23) has two users, `DModules.perverseHeart` and `Satake.sphericalHeart`. `GLCinLean/Statement/` does not name regularity. [GLC2] §1.5 defines the spherical category from the half-twisted D-modules on L⁺G\LG/L⁺G, with no regularity. The node itself proves that an equivariant holonomic module on an orbit with connected stabilizers is regular. Change: in seven nodes "regular holonomic" becomes "holonomic"; `DModules.perverseHeart` becomes the heart of the standard t-structure on holonomic complexes, and its description by strata becomes a theorem. `DModules.IsRegularHolonomic` and the three roadmap nodes on regular holonomic modules go to `plans-proof/`, where the Riemann–Hilbert nodes use them. The change settles three open points: the Riemann–Hilbert input of the Schubert example, the descent of regularity in `Satake.convolution`, and the widening that `Whittaker.nonzeroZastava_whittakerCohomology_vanishes` needs. Risk: [MV] works with constructible sheaves, so each cited step needs its proof for holonomic equivariant modules.

**5. Naive Satake functor.** `Satake.regularSphericalObject`, `Satake.chiralCousinComplex_concentrated`, `Satake.chiralHeckeAlgebra` and `Satake.naiveFactorizationFunctor` use the dual group only through its Hopf algebra and complete reducibility. Build them for the group of `Satake.semisimpleTannakaGroup`. Then `Satake.tannakaRootDatum_equiv_dual`, `Satake.tannakaPinning` and `Satake.dualIdentification` run beside them and enter only `Hecke.action`, whose meaning stays. The proof that the Tannakian group is of finite type moves to `Satake.semisimpleTannakaGroup`. Four nodes outside the chain need new wording. Risk: the identification of the two groups must be carried through the factorization structure in `Hecke.action`.

**6–8.** `Sheaves.IndCohAffine` needs the coherent modules of a noetherian animated algebra and not their descent to Artin stacks, so split `Sheaves.Coherent`. The definition of `DModules.IsHolonomic` needs `DModules.rightCrystals_equiv_dModules` and `DModules.holonomicDModule`; its clauses on coherence and on !-pullback become a theorem node. Every definition of `Infinity.mappingSpaces` is at the pin; only the criterion for a categorical equivalence is open, and no definition uses it, so only a theorem node stays.

## The end of the chain, from `Satake.convolution` to `Hecke.action`

The definition of the action of Rep(Ǧ)_Ran on Dmod_½(Bun_G) needs each of these theorems: convolution preserves perversity ([MV] 4.2), for the monoidal heart; the fibre functor is exact and faithful ([MV] 3.5, 3.6, 6.3), for the reconstruction; the semisimple objects are closed under convolution, for a Tannakian category without the parity of stalks; the weights of the IC sheaves and [MV] 7.3, for the identification with Ǧ; the concentration of the chiral cousin complex, for the functor over Ran. [GLC1] §1.2.1 names the naive geometric Satake functor without a construction; [GLC2] §1.7 takes it from [MV] and [RaskinCPSI] §6. No published construction with fewer inputs was found; the derived Satake and Casselman–Shalika routes need more. Two cuts would change the statement and are not proposed: Ǧ defined as the Tannakian group, and the action only on the vacuum Poincaré object.

## Looked at, no proposal

- `Infinity.homotopyCategoryPretriangulated`: no split, because a t-structure needs the triangulated structure.
- `Groups.rootDatum`: no split; the pin has only its parts, and its item is in flight.
- Clauses that only the proof needs: none besides proposal 4. The nodes already name such clauses as nodes of `plans-proof/`.
