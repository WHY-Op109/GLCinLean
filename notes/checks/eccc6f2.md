# Check of `eccc6f2` against `1f5f675`

## Mismatches

* `docs/worker-targets/workers.tsv:7,11` assigns two authors to
  SchemeAndStackFoundations. With `targets.md:83` in flight, only
  `etalelocal` at line 94 can start. Lines 85 and 96 are blocked.
  Reassign one author under `docs/worker-targets/README.md:33`.
* `docs/blueprint-providers.md:550` dates the table 12:54–12:58 UTC.
  That snapshot ends at #64688. Lines 557, 569 and 572 use later checks.
  Give the time of the additional checks.
* `STATUS.md:28` reports a deployment before it occurred. The proposed
  configuration and target counts agree with the validation. Confirm
  deployment on the host.

## Other verdicts

* Agree on the assignments to AlgebraicModuliForArithmeticGeometry and
  ComplexComparisonPartII at `workers.tsv:9–10` and
  `targets.md:119,123,159–161`. The GitHub and Forgejo lists show no
  competing work.
* Agree on the three open pull requests, the partial scope of #64709 and
  the equivalence to torsors of #64556 at `targets.md:30,83,268`,
  `STATUS.md:37–45,89,94,119` and `blueprint-providers.md:557,568–569,572`.
* Agree on the head of #60672 and both outstanding requests at
  `targets.md:41` and `blueprint-providers.md:558`. The Borel case at
  `targets.md:185` follows from ReductiveGroups §7.6(3), lines 3374–3387,
  and `Solvable/MaximalTorus.lean:137–165`.
* The host memory readings agree at `STATUS.md:12`.
