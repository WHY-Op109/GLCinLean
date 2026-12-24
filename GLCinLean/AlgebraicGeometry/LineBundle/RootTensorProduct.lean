/-
Copyright (c) 2026 The GLCinLean contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The GLCinLean contributors, Claude Opus 5.5
-/
module

public import GLCinLean.CategoryTheory.Monoidal.Functor
public import GLCinLean.CategoryTheory.Monoidal.TensorPow
public import TauCeti.AlgebraicGeometry.LineBundle.Monoidal
public import TauCeti.AlgebraicGeometry.LineBundle.Root.Basic

/-!
# The tensor product of roots of invertible sheaves

Let `X` be a scheme and `n` a natural number. An n-th root of an invertible sheaf `L` on `X` is a
pair (M, φ) of an invertible sheaf M and an isomorphism φ : M^{⊗n} ≅ L; with the isomorphisms of M
that respect φ, the roots form the groupoid `TauCeti.AlgebraicGeometry.LineBundle.Root L n`. For n >
0 invertible on the base, these groupoids are the values of the étale gerbe L^{1/n} of [GLys]
§1.4.2, from which [GLys] §1.4.2 builds the A-gerbes Lᵃ. For n = 0 they are in general not those of
a gerbe: a 0-th root is an invertible sheaf with an isomorphism 𝟙 ≅ L, and 0-th roots with different
isomorphisms are not isomorphic, even locally
(`TauCeti.AlgebraicGeometry.LineBundle.Root.zero_powerIso_eq`). [GLys] §1.4.4 forms the product ⨂ᵢ
𝒪(Zᵢ)^{aᵢ} of such gerbes Lᵃ by the group law of A-gerbes, not by a tensor product of roots, and
[GLys] §1.4.2 and Remark 1.4.3 say that a root of `L` trivializes L^{1/n}. The paper does not state
the following operations on roots, which relate these gerbes for different `L`: the tensor product
of a root of `L` and a root of `L'`, which is a root of `L ⊗ L'`, the comparison of the roots of `L`
with those of L⁻¹, and the action of the roots of 𝒪 by which any two roots of `L` differ. The first
is a functor on pairs of roots. A map to the gerbe of `L ⊗ L'` from the contracted sum of the gerbes
of `L` and `L'` needs more: that this functor is compatible with the multiplication μₙ × μₙ → μₙ of
the bands, and the universal property of the contracted sum. This file gives the first;
`GLCinLean.AlgebraicGeometry.LineBundle.RootDual` gives the second and
`GLCinLean.AlgebraicGeometry.LineBundle.RootTwist` the third. This file gives:

* the tensor product (M, φ) ⊗ (M', φ') = (M ⊗ M', (M ⊗ M')^{⊗n} ≅ M^{⊗n} ⊗ M'^{⊗n} ≅ L ⊗ L'),
  a functor `Root L n × Root L' n ⥤ Root (L ⊗ L') n`, with natural isomorphisms over the
  associator, the unitors and the braiding of invertible sheaves, and with the unit root
  (𝟙, 𝟙^{⊗n} ≅ 𝟙), which is isomorphic to the trivial root (𝒪, 𝒪^{⊗n} ≅ 𝒪) of Tau Ceti;
* the compatibility of the tensor product with the equivalence
  `TauCeti.AlgebraicGeometry.LineBundle.Root.mapIso` of roots for isomorphisms `L ≅ K` and
  `L' ≅ K'`.

The n-th tensor power is the braided monoidal functor
`GLCinLean.CategoryTheory.tensorPowFunctor (InvertibleSheaf X) n`, and a root of `L` is an object
of its fibre over `L`. Each operation and each compatibility is the corresponding structure of
this functor: the isomorphism (M ⊗ M')^{⊗n} ≅ M^{⊗n} ⊗ M'^{⊗n} is the inverse of its tensor
comparison, which is `TauCeti.tensorPowTensorIso`
(`GLCinLean.LineBundle.Root.tensorProduct_obj_powerIso_eq_tensorPowTensorIso`), and the
compatibilities with the associator, the unitors and the braiding are the associativity, the
unitality and the braiding axiom of the functor, stated for any monoidal functor in
`CategoryTheory.Functor.Monoidal.mapIso_associator_trans`, `mapIso_rightUnitor_trans` and
`mapIso_braiding_trans`, and for the left unitor in Tau Ceti's
`CategoryTheory.Functor.OplaxMonoidal.δ_comp_η_tensorHom_comp_leftUnitor_hom`. An arrow of
roots is determined by its isomorphism of invertible sheaves (`Root.hom_ext`), and the underlying
isomorphisms of these natural isomorphisms are the associator, the unitors and the braiding of
`InvertibleSheaf X` (`tensorProductAssociator_hom_app_left_iso` and the lemmas after it), so an
equation between them reduces to the same equation in `InvertibleSheaf X`; this file does not
state the pentagon and hexagon equations.

Generalization: [GLys] §1.4 assumes, for A = μ_n, that n is positive and prime to the characteristic
of the base field, which L^{1/n} needs to be an étale gerbe. The operations on the groupoids of
roots in this file, in `GLCinLean.AlgebraicGeometry.LineBundle.RootDual` and in
`GLCinLean.AlgebraicGeometry.LineBundle.RootTwist` need no hypothesis on n, so none is made.

## Main definitions

* `GLCinLean.LineBundle.Root.tensorProduct L L' n`: the tensor product of roots, with the
  natural isomorphisms `tensorProductAssociator`, `tensorProductLeftUnitor`,
  `tensorProductRightUnitor`, `tensorProductBraiding`, and `tensorProductMapIso` for
  isomorphisms `L ≅ K` and `L' ≅ K'`.
* `GLCinLean.LineBundle.Root.unit X n` and `trivialIsoUnit X n`: the unit root and its
  isomorphism with the trivial root `TauCeti.AlgebraicGeometry.LineBundle.Root.trivial X n`.

## References

* [GLys] D. Gaitsgory and S. Lysenko, *Parameters and duality for the metaplectic geometric
  Langlands theory*, `arXiv:1608.00284v7`, §1.4.2, Remark 1.4.3 and §1.4.4.
-/

@[expose] public section

universe u

open CategoryTheory MonoidalCategory Functor.OplaxMonoidal
open _root_.AlgebraicGeometry TauCeti.AlgebraicGeometry

noncomputable section

namespace GLCinLean.LineBundle.Root

open TauCeti.AlgebraicGeometry.LineBundle (Root)
open GLCinLean.CategoryTheory (tensorPowFunctor tensorPowFunctor_mapIso)

variable {X : Scheme.{u}} {n : ℕ} {L L' L'' : InvertibleSheaf X}

/-! ### The tensor product of roots -/

/-- **The tensor product of n-th roots.** For invertible sheaves `L` and `L'` on a scheme `X`
and `n : ℕ`, the functor from pairs of an n-th root (M, φ) of `L` and an n-th root
(M', φ') of `L'` to the n-th roots of `L ⊗ L'`: it sends the pair to M ⊗ M' with the
isomorphism (M ⊗ M')^{⊗n} ≅ M^{⊗n} ⊗ M'^{⊗n} ≅ L ⊗ L', the inverse tensor comparison of the
tensor power functor followed by φ ⊗ φ', and a pair of arrows of roots ρ, ρ' to ρ ⊗ ρ'.
The inverse tensor comparison is `TauCeti.tensorPowTensorIso M M' n`
(`tensorProduct_obj_powerIso_eq_tensorPowTensorIso`). The tensor product `L ⊗ L'` is that of the
monoidal category `InvertibleSheaf X`; Tau Ceti's `InvertibleSheaf.tensorProduct L L'` is
isomorphic to it by `InvertibleSheaf.tensorProductIsoTensor`, and the roots of the two are
equivalent by `TauCeti.AlgebraicGeometry.LineBundle.Root.mapIso`. For n > 0 invertible on the base,
the roots are those of the gerbe L^{1/n} of [GLys] §1.4.2, from which [GLys] §1.4.2 builds the
A-gerbes Lᵃ. [GLys] §1.4.4 forms the product ⨂ᵢ 𝒪(Zᵢ)^{aᵢ} of such gerbes Lᵃ by the group law of
A-gerbes; it uses no tensor product of roots, and the paper does not state this functor. Its source
is the product of the two groupoids, not a value of the contracted sum of the two gerbes.
Generalization: [GLys] §1.4 assumes, for A = μ_n, that n
is positive and prime to the characteristic of the base field, which L^{1/n} needs to be an étale
gerbe; this functor needs no hypothesis on n. -/
def tensorProduct (L L' : InvertibleSheaf X) (n : ℕ) :
    Root L n × Root L' n ⥤ Root (L ⊗ L') n where
  obj R := Root.mk (R.1.lineBundle ⊗ R.2.lineBundle)
    ((Functor.Monoidal.μIso (tensorPowFunctor (InvertibleSheaf X) n) _ _).symm ≪≫
      (R.1.powerIso ⊗ᵢ R.2.powerIso))
  map {R S} f := Root.homMk (f.1.left.iso ⊗ᵢ f.2.left.iso) (by
    have h₁ := congrArg Iso.hom (Root.arrow_w f.1)
    have h₂ := congrArg Iso.hom (Root.arrow_w f.2)
    have := δ_natural (tensorPowFunctor (InvertibleSheaf X) n) f.1.left.iso.hom f.2.left.iso.hom
    apply Iso.ext
    simp only [Iso.trans_hom, TauCeti.tensorPowMapIso_hom, tensorIso_hom, Iso.symm_hom,
      Functor.Monoidal.μIso_inv, Root.powerIso_mk] at h₁ h₂ ⊢
    rw [← reassoc_of% this, tensorHom_comp_tensorHom, h₁, h₂])
  map_id R := Root.hom_ext (by ext; simp)
  map_comp f g := Root.hom_ext (by ext; simp)

@[simp]
lemma tensorProduct_obj_lineBundle (R : Root L n × Root L' n) :
    ((tensorProduct L L' n).obj R).lineBundle = R.1.lineBundle ⊗ R.2.lineBundle := rfl

@[simp]
lemma tensorProduct_obj_powerIso (R : Root L n × Root L' n) :
    ((tensorProduct L L' n).obj R).powerIso =
      (Functor.Monoidal.μIso (tensorPowFunctor (InvertibleSheaf X) n) _ _).symm ≪≫
        (R.1.powerIso ⊗ᵢ R.2.powerIso) := rfl

@[simp]
lemma tensorProduct_map_left_iso {R S : Root L n × Root L' n} (f : R ⟶ S) :
    ((tensorProduct L L' n).map f).left.iso = f.1.left.iso ⊗ᵢ f.2.left.iso :=
  Root.homMk_left_iso _ _

/-- The isomorphism of the tensor product of two roots (M, φ) and (M', φ') is
`TauCeti.tensorPowTensorIso M M' n` followed by φ ⊗ φ'. -/
lemma tensorProduct_obj_powerIso_eq_tensorPowTensorIso (R : Root L n × Root L' n) :
    ((tensorProduct L L' n).obj R).powerIso =
      TauCeti.tensorPowTensorIso R.1.lineBundle R.2.lineBundle n ≪≫
        (R.1.powerIso ⊗ᵢ R.2.powerIso) := by
  ext
  simp [GLCinLean.CategoryTheory.tensorPowFunctor_δ]

/-- **The tensor product of roots commutes with the change of the invertible sheaves.** For
isomorphisms `e : L ≅ K` and `e' : L' ≅ K'` of invertible sheaves, the natural isomorphism, for
roots (M, φ) of `L` and (M', φ') of `L'`, from (M, φ) ⊗ (M', φ') carried along `e ⊗ e'`, to
the tensor product of (M, φ) carried along `e` and (M', φ') carried along `e'`; its underlying
isomorphism is the identity of M ⊗ M'. -/
def tensorProductMapIso {K K' : InvertibleSheaf X} (e : L ≅ K) (e' : L' ≅ K') (n : ℕ) :
    tensorProduct L L' n ⋙ (Root.mapIso (e ⊗ᵢ e') n).functor ≅
      (Root.mapIso e n).functor.prod (Root.mapIso e' n).functor ⋙ tensorProduct K K' n :=
  Root.natIsoMk (fun _ ↦ Iso.refl _)
    (fun R ↦ by
      dsimp only [Functor.comp_obj, Functor.prod_obj]
      rw [Root.mapIso_powerIso, tensorProduct_obj_powerIso, tensorProduct_obj_powerIso,
        Root.mapIso_powerIso, Root.mapIso_powerIso]
      refine ((congrArg (· ≪≫ _) (TauCeti.tensorPowMapIso_refl _ n)).trans
        (Iso.refl_trans _)).trans ?_
      apply Iso.ext
      change δ (tensorPowFunctor (InvertibleSheaf X) n) R.1.lineBundle R.2.lineBundle ≫
          ((R.1.powerIso.hom ≫ e.hom) ⊗ₘ (R.2.powerIso.hom ≫ e'.hom)) =
        (δ (tensorPowFunctor (InvertibleSheaf X) n) R.1.lineBundle R.2.lineBundle ≫
          (R.1.powerIso.hom ⊗ₘ R.2.powerIso.hom)) ≫ (e.hom ⊗ₘ e'.hom)
      rw [Category.assoc, tensorHom_comp_tensorHom])
    (fun R S f ↦ by
      dsimp only [Functor.comp_map, Functor.comp_obj, Functor.prod_map, Functor.prod_obj]
      simp only [CostructuredArrow.mapIso_functor_map_left, tensorProduct_map_left_iso]
      apply Iso.ext
      change (f.1.left.iso.hom ⊗ₘ f.2.left.iso.hom) ≫ 𝟙 _ =
        𝟙 _ ≫ (f.1.left.iso.hom ⊗ₘ f.2.left.iso.hom)
      rw [Category.comp_id, Category.id_comp])

@[simp]
lemma tensorProductMapIso_hom_app_left_iso {K K' : InvertibleSheaf X} (e : L ≅ K) (e' : L' ≅ K')
    (R : Root L n × Root L' n) :
    ((tensorProductMapIso e e' n).hom.app R).left.iso = Iso.refl _ :=
  Root.natIsoMk_hom_app_left_iso _ _ _ _

/-- **The tensor product of roots is associative.** The natural isomorphism, for roots (M, φ),
(M', φ') and (M'', φ'') of `L`, `L'` and `L''`, from ((M, φ) ⊗ (M', φ')) ⊗ (M'', φ''),
carried to a root of `L ⊗ (L' ⊗ L'')` along the associator of `L`, `L'` and `L''`, to
(M, φ) ⊗ ((M', φ') ⊗ (M'', φ'')); its underlying isomorphism is the associator of M, M' and
M'' (`tensorProductAssociator_hom_app_left_iso`). -/
def tensorProductAssociator (L L' L'' : InvertibleSheaf X) (n : ℕ) :
    (tensorProduct L L' n).prod (𝟭 (Root L'' n)) ⋙ tensorProduct (L ⊗ L') L'' n ⋙
        (Root.mapIso (α_ L L' L'') n).functor ≅
      prod.associator _ _ _ ⋙ (𝟭 (Root L n)).prod (tensorProduct L' L'' n) ⋙
        tensorProduct L (L' ⊗ L'') n :=
  Root.natIsoMk (fun R ↦ α_ R.1.1.lineBundle R.1.2.lineBundle R.2.lineBundle)
    (fun R ↦ by
      dsimp only [Functor.comp_obj, Functor.prod_obj, Functor.id_obj, prod.associator_obj,
        tensorProduct_obj_lineBundle, Root.mapIso_lineBundle, tensorProduct_obj_powerIso]
      rw [Root.mapIso_powerIso]
      have := Functor.Monoidal.mapIso_associator_trans (tensorPowFunctor (InvertibleSheaf X) n)
        R.1.1.powerIso R.1.2.powerIso R.2.powerIso
      rwa [tensorPowFunctor_mapIso] at this)
    (fun _ _ f ↦ by ext; simp)

@[simp]
lemma tensorProductAssociator_hom_app_left_iso (R : (Root L n × Root L' n) × Root L'' n) :
    ((tensorProductAssociator L L' L'' n).hom.app R).left.iso =
      α_ R.1.1.lineBundle R.1.2.lineBundle R.2.lineBundle :=
  Root.natIsoMk_hom_app_left_iso _ _ _ _

/-- **The unit root.** The n-th root (𝟙, 𝟙^{⊗n} ≅ 𝟙) of the unit 𝟙 of the monoidal
category `InvertibleSheaf X`, with `TauCeti.tensorPowUnitIso n`, the inverse unit comparison of the
tensor power functor (`GLCinLean.CategoryTheory.tensorPowFunctor_εIso`). It is the unit of the
tensor product of roots (`tensorProductLeftUnitor` and `tensorProductRightUnitor`), and it is
isomorphic to the trivial root of 𝒪 (`trivialIsoUnit`). -/
abbrev unit (X : Scheme.{u}) (n : ℕ) : Root (𝟙_ (InvertibleSheaf X)) n :=
  Root.mk (𝟙_ _) (TauCeti.tensorPowUnitIso n)

/-- **The unit root is isomorphic to the trivial root.** The isomorphism from the trivial root
(𝒪, 𝒪^{⊗n} ≅ 𝒪) of Tau Ceti (`TauCeti.AlgebraicGeometry.LineBundle.Root.trivial X n`), carried
to a root of 𝟙 along `InvertibleSheaf.trivialIsoTensorUnit X` : 𝒪 ≅ 𝟙, to the unit root; its
underlying isomorphism is `InvertibleSheaf.trivialIsoTensorUnit X`. -/
def trivialIsoUnit (X : Scheme.{u}) (n : ℕ) :
    (Root.mapIso (InvertibleSheaf.trivialIsoTensorUnit X) n).functor.obj (Root.trivial X n) ≅
      unit X n :=
  Root.isoMk (InvertibleSheaf.trivialIsoTensorUnit X) (by
    rw [Root.mapIso_powerIso]
    ext
    simp [InvertibleSheaf.tensorPowTrivialIso_def])

/-- **The unit root is a left unit.** The natural isomorphism, for a root (M, φ) of `L`, from
`unit X n` ⊗ (M, φ), carried to a root of `L` along the left unitor of `L`, to (M, φ); its
underlying isomorphism is the left unitor of M. -/
def tensorProductLeftUnitor (L : InvertibleSheaf X) (n : ℕ) :
    Prod.sectR (unit X n) (Root L n) ⋙ tensorProduct _ L n ⋙
        (Root.mapIso (λ_ L) n).functor ≅ 𝟭 (Root L n) :=
  Root.natIsoMk (fun R ↦ λ_ R.lineBundle)
    (fun R ↦ by
      dsimp only [Functor.comp_obj, Prod.sectR_obj, Functor.id_obj,
        tensorProduct_obj_lineBundle, Root.mapIso_lineBundle, tensorProduct_obj_powerIso]
      rw [Root.mapIso_powerIso]
      have : (tensorPowFunctor (InvertibleSheaf X) n).mapIso (λ_ R.lineBundle) ≪≫ R.powerIso =
          ((Functor.Monoidal.μIso (tensorPowFunctor (InvertibleSheaf X) n) _ _).symm ≪≫
            ((Functor.Monoidal.εIso (tensorPowFunctor (InvertibleSheaf X) n)).symm ⊗ᵢ
              R.powerIso)) ≪≫ λ_ L :=
        Iso.ext (by simpa using (δ_comp_η_tensorHom_comp_leftUnitor_hom
          (tensorPowFunctor (InvertibleSheaf X) n) R.powerIso.hom).symm)
      rwa [tensorPowFunctor_mapIso, GLCinLean.CategoryTheory.tensorPowFunctor_εIso,
        Iso.symm_symm_eq] at this)
    (fun _ _ f ↦ by
      dsimp only [Functor.comp_map, Functor.comp_obj, Prod.sectR_map, Prod.sectR_obj,
        Functor.id_map, Functor.id_obj]
      simp only [CostructuredArrow.mapIso_functor_map_left, tensorProduct_map_left_iso]
      apply Iso.ext
      change (𝟙 _ ⊗ₘ f.left.iso.hom) ≫ (λ_ _).hom = (λ_ _).hom ≫ f.left.iso.hom
      rw [id_tensorHom, leftUnitor_naturality])

/-- **The unit root is a right unit.** The natural isomorphism, for a root (M, φ) of `L`, from
(M, φ) ⊗ `unit X n`, carried to a root of `L` along the right unitor of `L`, to (M, φ); its
underlying isomorphism is the right unitor of M. -/
def tensorProductRightUnitor (L : InvertibleSheaf X) (n : ℕ) :
    Prod.sectL (Root L n) (unit X n) ⋙ tensorProduct L _ n ⋙
        (Root.mapIso (ρ_ L) n).functor ≅ 𝟭 (Root L n) :=
  Root.natIsoMk (fun R ↦ ρ_ R.lineBundle)
    (fun R ↦ by
      dsimp only [Functor.comp_obj, Prod.sectL_obj, Functor.id_obj,
        tensorProduct_obj_lineBundle, Root.mapIso_lineBundle, tensorProduct_obj_powerIso]
      rw [Root.mapIso_powerIso]
      have := Functor.Monoidal.mapIso_rightUnitor_trans (tensorPowFunctor (InvertibleSheaf X) n)
        R.powerIso
      rwa [tensorPowFunctor_mapIso, GLCinLean.CategoryTheory.tensorPowFunctor_εIso,
        Iso.symm_symm_eq] at this)
    (fun _ _ f ↦ by
      dsimp only [Functor.comp_map, Functor.comp_obj, Prod.sectL_map, Prod.sectL_obj,
        Functor.id_map, Functor.id_obj]
      simp only [CostructuredArrow.mapIso_functor_map_left, tensorProduct_map_left_iso]
      apply Iso.ext
      change (f.left.iso.hom ⊗ₘ 𝟙 _) ≫ (ρ_ _).hom = (ρ_ _).hom ≫ f.left.iso.hom
      rw [tensorHom_id, rightUnitor_naturality])

/-- **The tensor product of roots is commutative.** The natural isomorphism, for roots (M, φ)
and (M', φ') of `L` and `L'`, from (M, φ) ⊗ (M', φ'), carried to a root of `L' ⊗ L` along the
braiding of `L` and `L'`, to (M', φ') ⊗ (M, φ); its underlying isomorphism is the braiding of
M and M'. -/
def tensorProductBraiding (L L' : InvertibleSheaf X) (n : ℕ) :
    tensorProduct L L' n ⋙ (Root.mapIso (β_ L L') n).functor ≅
      CategoryTheory.Prod.swap _ _ ⋙ tensorProduct L' L n :=
  Root.natIsoMk (fun R ↦ β_ R.1.lineBundle R.2.lineBundle)
    (fun R ↦ by
      dsimp only [Functor.comp_obj, CategoryTheory.Prod.swap_obj, tensorProduct_obj_lineBundle,
        Root.mapIso_lineBundle, tensorProduct_obj_powerIso]
      rw [Root.mapIso_powerIso]
      have := Functor.Monoidal.mapIso_braiding_trans (tensorPowFunctor (InvertibleSheaf X) n)
        R.1.powerIso R.2.powerIso
      rwa [tensorPowFunctor_mapIso] at this)
    (fun _ _ f ↦ by
      dsimp only [Functor.comp_map, Functor.comp_obj, CategoryTheory.Prod.swap_map,
        CategoryTheory.Prod.swap_obj]
      simp only [CostructuredArrow.mapIso_functor_map_left, tensorProduct_map_left_iso]
      apply Iso.ext
      change (f.1.left.iso.hom ⊗ₘ f.2.left.iso.hom) ≫ (β_ _ _).hom =
        (β_ _ _).hom ≫ (f.2.left.iso.hom ⊗ₘ f.1.left.iso.hom)
      exact BraidedCategory.braiding_naturality _ _)

/-! ### The underlying isomorphisms -/

@[simp]
lemma trivialIsoUnit_hom_left_iso (X : Scheme.{u}) (n : ℕ) :
    (trivialIsoUnit X n).hom.left.iso = InvertibleSheaf.trivialIsoTensorUnit X :=
  Root.isoMk_hom_left_iso _ _

@[simp]
lemma tensorProductLeftUnitor_hom_app_left_iso (R : Root L n) :
    ((tensorProductLeftUnitor L n).hom.app R).left.iso = λ_ R.lineBundle :=
  Root.natIsoMk_hom_app_left_iso _ _ _ _

@[simp]
lemma tensorProductRightUnitor_hom_app_left_iso (R : Root L n) :
    ((tensorProductRightUnitor L n).hom.app R).left.iso = ρ_ R.lineBundle :=
  Root.natIsoMk_hom_app_left_iso _ _ _ _

@[simp]
lemma tensorProductBraiding_hom_app_left_iso (R : Root L n × Root L' n) :
    ((tensorProductBraiding L L' n).hom.app R).left.iso = β_ R.1.lineBundle R.2.lineBundle :=
  Root.natIsoMk_hom_app_left_iso _ _ _ _

/-! ### Examples -/

/-- For n = 0, the isomorphism of the tensor product of two roots (M, φ) and (M', φ') is
𝟙 ≅ 𝟙 ⊗ 𝟙 followed by φ ⊗ φ': the inverse tensor comparison of the 0-th tensor power is
the inverse left unitor of 𝟙. -/
example (R : Root L 0 × Root L' 0) :
    ((tensorProduct L L' 0).obj R).powerIso =
      (λ_ (𝟙_ (InvertibleSheaf X))).symm ≪≫ (R.1.powerIso ⊗ᵢ R.2.powerIso) := by
  ext1
  simp [tensorProduct_obj_powerIso]

end GLCinLean.LineBundle.Root

end
