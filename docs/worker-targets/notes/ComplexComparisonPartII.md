The targets are in C5.1 "The ordinary comparison", the passage "Shared algebraic operators and principal parts - IsDifferentialOperator": its "localization/sheafification on schemes" of the order predicate, "Every individual finite-order operator extends uniquely to localized coefficient modules", and its principal-parts interface in algebra.

- Tau Ceti main already has the following; use it and do not write it again.
- The algebraic order predicate TauCeti.differentialOperators with mem_differentialOperators_iff_forall_list_prod and comp_mem_differentialOperators (TauCeti.RingTheory.Derivation.DifferentialOperator); a derivation extends to a localization by Derivation.extendOfIsLocalization.
- For a scheme X over Spec k, in TauCeti.AlgebraicGeometry.DifferentialOperator.Basic: Scheme.StructureEnd, Scheme.endApp, the subsheaf F_m D_X = Scheme.differentialOperators with mem_differentialOperators_iff, differentialOperators_mono, mul_mem_differentialOperators, restrictEnd_mem_differentialOperators, endApp_mem_differentialOperators_of_le_iSup and isSheaf_differentialOperators; F_0 D_X = O_X (toStructureEnd, mem_differentialOperators_zero_iff, differentialOperatorsZeroIso); D_X (differentialOperatorsSubring, sheafOfDifferentialOperators, toPresheafOfDifferentialOperators); and the empty scheme.
- In TauCeti.AlgebraicGeometry.DifferentialOperator.Spec: Derivation.specSections, Derivation.toStructureEnd and TauCeti.derivativeEnd with its four order lemmas on Spec k[X].
- Tau Ceti #62048 supplies extension of finite-order operators to localized modules and uniqueness.
- Use TauCeti.differentialOperators.eq_of_isLocalizedModule, extendOfIsLocalization, eq_extendOfIsLocalization and extendOfIsLocalizationEquiv in TauCeti.RingTheory.Derivation.DifferentialOperator.Localization for the affine comparison and localization of principal parts.
- The parent module remains TauCeti.RingTheory.Derivation.DifferentialOperator.
- The principal parts with jets, lifts, transitions and the polynomial case can use the retained branch roadmap/principal-parts-differential-operators-worker-53 of mo271/TauCeti (#43231, closed unmerged).
- Use only the needed results there and build on main.
- Include D_X = O_X for X = Spec k in the affine comparison.
- The retained branch roadmap/differential-operators-on-spec-of-a-field-author-dmodules (#45819) has its proof.
- Leave sheafified principal parts and other roadmap sections out of these targets.
- Check open pull requests on GitHub and Forgejo (git.taucetiproject.org) for overlap before writing.
