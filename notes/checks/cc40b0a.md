# Check of `cc40b0a` against `475ea91`

## Mismatches in `docs/worker-targets/targets.md`

* Line 83, #62473. The rebase conflict includes a duplicate of
  `TauCeti.compactAlong.preservesColimitsOfShape`. Use the lemma from #63515
  (`b3eafc1a7be3`, `CategoryTheory/Triangulated/Compact/Basic.lean:118–123`)
  and keep the import of `Preadditive.Compact.Basic`.
* Line 184, #62447. The review on `Borel/Conjugacy/MaximalTorus.lean:135`
  asks for an existential claim. There exists a rational point of the normalizer
  of T fixing I under conjugation and carrying B to C.
* Line 50, #62470. The author comment of 2026-12-21 at 10:37:01 UTC gives the
  repair that passed the targeted build. The comment at 10:37:51 closes the
  pull request. The branch lacks the repair.

## Other verdicts

| Item | Verdict and evidence |
|---|---|
| Line 94, #62498 | Agree. The general one-square condition agrees with [Stacks 04RD](https://stacks.math.columbia.edu/tag/04RD) under the locality assumptions of [03MJ](https://stacks.math.columbia.edu/tag/03MJ). The instructions cover the counterexample, shared instances and source credit. |
| Line 118, #61075 | Agree. All five outstanding rubrics of the December 19 review are covered. |
| Line 150, #62381 | Agree. Use `Functor.mapRightDualIso` from `CategoryTheory/Monoidal/Rigid/Functor.lean:260`. |
| Line 268, #62464 | Agree. The instructions cover the shared family of finite hypercovers, generation, colimits, attribution, import placement and proof documentation. Parts (2) and (3) remain. |
| `workers.tsv:4,9–10,17,21–22,26–27` and `tools/deploy-worker-targets.py:64` | Agree. Seven authors are enabled. Author and repair builds have `LEAN_NUM_THREADS=1`. The protections against reviews remain in force. |
| `docs/worker-targets/README.md:65,69` and `STATUS.md:12,28,37–51,72,88,108,119` | Agree with the host observations. Two busy authors still need a deployment between rounds to pause. The open list matches the nine pull requests on GitHub. |

All seven branch names and tips match the closed pull requests and the latest
reviews. The ids, dependencies, sources and mathematical statements remain
intact. The 256 items include 173 done, 9 in flight, 32 eligible and 42 blocked.
The comparison with 1,233 open pull requests on GitHub and 177 on Forgejo
found no competing target.
