# Independent check of `ee800df` — round 4

**Agreement. Both revised sentences are true as written.** I checked only the changes from `bf31527` to `ee800df`. No file was changed.

### D — agree, closed

`STATUS.md:146` now correctly guarantees an extension of \(F\oplus F[1]\) to a perfect object on \(\operatorname{Spec} A\). This is precisely [Stacks Lemma 36.13.8, tag 08EI](https://stacks.math.columbia.edu/tag/08EI), `perfect.tex:3398–3403`.

The stated route agrees with `docs/worker-targets/targets.md:234` and `plans/Roadmap/SchemeAndStackFoundations/PerfectGenerator.toml:6`. Lifting morphisms as roofs makes the class \(Q\) of restrictions triangulated. Localizing generation and compact factorization make \(F\) a retract of an object of \(Q\). Then `TauCeti/CategoryTheory/Triangulated/Dense.lean:62–65` gives \(F\oplus F[1]\in Q\).

### E — agree, closed

`docs/worker-targets/targets.md:78` now explicitly attributes the use of \(D(A)=\operatorname{Loc}(A)\) to the item `affine-perfect-extension`. Its third proof at line 234 uses exactly this equality to place \(F\) in the localizing closure of \(Q\).

The distinction is accurate. The published [proof of Stacks Lemma 36.13.8](https://stacks.math.columbia.edu/tag/08EI), `perfect.tex:3405–3424`, uses Lemmas 36.13.6 and 36.13.7 and takes the cone of a lifted projection.

no open objection.