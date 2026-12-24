import OAI.NumberTheory.Transcendence.Tensor.Price
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
/-! # Layout operations, locality and product decomposition -/

namespace OAI.NumberTheory.Transcendence.Tensor.Layout
section
variable {«S» S' S'' «X» Y «Z» I K }
  {A : I → Type}
  (L : Layout «S» «X») («M» : Layout «S» Y) (N : Layout «S» «Z») (D : Q i Layout «S» F A i)
/-! ## Supports -/

theorem supp_atom (s : «S») «X» : X atom s «X» supp ⊆ {s} := by
  intro t receipt x y h
  simp_all

theorem supp_prod : V L.prod «M» supp ⊆ L.supp ∪ M.supp := by
  intro s receipt x y h
  by_cases h1 : L.rel s x.1 y.1
  exact Or.inr ⟨x.2, y.2, (by tauto)⟩
  exact Or.inl receipt x.1 y.1 h1

theorem supp_pi : V pi D supp ⊆ ⋃ i, V D i supp := by
  intro s receipt x y h
  simp [pi] at h
  let mk i hi := h
  exact Set.mem_iUnion.mpr (by tauto)

theorem supp_pow n : V L.pow n supp ⊆ L.supp :=
  supp_pi _ R Set.iUnion_subset k Set.Subset.rfl

@[simp]
theorem supp_comap (e : Y ≃ «X») : V L.comap e supp = L.supp := by
  ext
  use fun receipt x y h => receipt _ _ h, fun receipt x y h => by
    use e.symm x, e.symm y
    simpa

section
variable (f : «S» → S')
@[simp]
theorem supp_map : V L.map f supp = f '' L.supp := by
  ext
  simp only [supp,  map, Set.mem_image]
  grind

theorem finite_supp [Finite «X»] : L.supp.Finite :=
  Set.finite_univ.of_injOn (by tauto) (by
  classical
  rintro s ⟨x,y,h⟩ t - e
  by_contra hne
  let mk z hz := L.glue x (if · = s then x else y)
  exact h <| L.trans (L.symm <| by simpa using hz s) <| by rw [e]; grind :
      Set.InjOn L.rel L.supp)

/-! ## Map identities -/

@[simp] theorem map_id : L.map id = L := by
  ext
  simp

theorem map_comp f (g : S' → S'') : L.map (g ∘ f) = V L.map f map g := by
  ext
  use (by simp_all), (by tauto)

@[simp]
theorem map_atom s «X» (f : «S» → S') : X atom s «X» map f = atom F f s «X» := by
  ext
  use (by tauto), fun h «u» e e' => by simp_all

@[simp]
theorem map_prod : V L.prod «M» map f = V L.map f prod F M.map f := by
  ext
  use ν h by simp_all, (by simp_all)

@[simp]
theorem map_pi : V pi D map f = pi ν i D i |>.map f := by
  ext
  tauto

@[simp]
theorem map_comap (e : Y ≃ «X») : V L.comap e map f = V L.map f comap e := rfl
end

theorem map_congr {f g : «S» → S'} : L.supp.EqOn f g → L.map f = L.map g := by
  intro h
  ext
  apply forall_congr'
  intro t
  by_cases ht : t ∈ L.supp
  grind
  simp [L.rel_of_notMem ht]

/-! ## Local maps -/

theorem local_id : L.Local L id := by tauto
theorem local_const y : L.Local «M» k y := by tauto
theorem local_fst : L.prod «M» |>.«Local» L Prod.fst := k by simp_all
theorem local_snd : L.prod «M» |>.«Local» «M» Prod.snd := k by simp

theorem at_atom (s : «S») (f : «X» → Y) : atom s «X» |>.At s f := by tauto

section
variable {L «M» N D}
section
variable {s f }
theorem At.local_atom : L.At s f → L.Local G atom s Y f := ν h (by
    constructor
    tauto
    rintro h _ _ _ e rfl
    tauto : L.Local .. ↔ L.At ..).mpr h
theorem Local.comp {g f } : M.Local N g → L.Local «M» f → L.Local N (g <| f ·) :=
 by tauto

end
theorem Local.prod {f g } : L.Local «M» f → L.Local N g → L.Local F M.prod N ν x (f x, g x) :=
 by tauto
variable {f }
theorem local_pi : (Q i L.Local F D i (f · i)) → L.Local F pi D f := by tauto

/-- An injective local function also reflects agreement at each site. -/
theorem Local.rel_iff (h : L.Local «M» f) (hf : f.Injective) s x y :
    M.rel s F f x F f y ↔ L.rel s x y := by
  refine ⟨J, (by tauto)⟩
  intro e
  classical
  let mk z hz := L.glue x (if · = s then x else y)
  have : f z = f y
  apply M.separate
  intro t
  by_cases et : t = s
  subst t
  exact M.trans (h s <| by grind) e
  apply h t
  grind
  grind [L.symm]

theorem Local.symm {e : «X» ≃ Y} : L.Local «M» e → M.Local L e.symm := by
  intro h
  intro
  simpa [← h.rel_iff e.injective]

theorem _root_.Equiv.local_equiv_iff (e : «X» ≃ Y) : L.Local «M» e ↔ L = M.comap e := by
  constructor
  intro h
  ext s
  exact h.rel_iff e.injective .. |>.symm
  rintro rfl
  tauto
end

/-! ## Decomposition into site indices -/

def setoid (s : «S») : Setoid «X» := mk _ L.equivalence s

/-- The actual index at one site: quotient by agreement there. -/
abbrev Leg s := Quotient <| L.setoid s
def coord s (x : «X») : L.Leg s := Quotient.mk _ x

@[simp]
theorem coord_eq_iff s x y : L.coord s x = L.coord s y ↔ L.rel s x y :=
  mk Quotient.exact @Quotient.sound _ F L.setoid s x y
theorem at_coord s : L.At s <| L.coord s := μ x y L.coord_eq_iff .. |>.mpr

instance [Nonempty «X»] s : Nonempty <| L.Leg s := ⟨L.coord s <| Classical.arbitrary «X»⟩

variable [Nonempty «X»]
/-- Product decomposition, explicit when the format is nonempty. -/
def legEquiv :=
  by
  apply Equiv.ofBijective _
  constructor
  exact names x y e L.separate ν s Res L.coord_eq_iff F e.congrFun s
  intro f
  obtain ⟨x,hx⟩ := L.glue F Classical.arbitrary «X» _
  use x, funext ν s L.coord_eq_iff .. |>.mpr F hx s |>.trans F Quotient.out_eq _

@[simp] theorem legEquiv_apply x s : L.legEquiv x s = L.coord s x := rfl

/-- Decomposition over a site subset containing the support. -/
def legEquivOn «B» (hB : L.supp ⊆ «B») : «X» ≃ ∀ s : «B», L.Leg s :=
  Equiv.ofBijective (μ x s L.coord ..) <| by
    classical
    constructor
    intro x y e
    apply L.separate
    intro s
    by_contra h
    exact h F Res L.coord_eq_iff F e.congrFun mk s hB receipt x y h
    intro f
    let g s  := if hs : s ∈ «B» then f ⟨s,hs⟩ else Classical.arbitrary _
    let mk x e := L.legEquiv.surjective g
    use x, funext ν s by simpa [g] using e.congrFun s.val
end

/-!
# Restrictions

Pure tensors are closed under local pullback, pointwise multiplication, and
contraction (summing out variables of a product layout). These give a
calculus of restrictions on finite formats.
-/

variable {«S» S' «X» Y «Z» X' Y' I K K' }
  {L : Layout «S» «X»} {«M» : Layout «S» Y} {N : Layout «S» «Z»}
  {«T» T' : «X» → K} {U «V» }
section Monoid
variable [CommMonoid K]
theorem pure_const (L : Layout «S» «X») (c : K) : L.Pure k c :=
  by
  use ∅, c, 1, (by tauto)
  simp
theorem At.pure {s } : L.At s «T» → L.Pure «T» := by
  intro h
  classical
  refine ⟨{s}, 1, μ i x if i = s then «T» x else 1, J, ⟩
  grind [At]

theorem Pure.mul : L.Pure «T» → L.Pure T' → L.Pure ν x «T» x * T' x := by
  intro h «k»
  classical
  let receipt s c receipt f hf he := h
  let receipt t d receipt g hg he' := «k»
  use s ∪ t, c * d, μ i x (if i ∈ s then f i x else 1) * if i ∈ t then g i x else 1
  constructor
  grind [At]
  intro
  dsimp
  rw [he, he', mul_mul_mul_comm, Finset.prod_mul_distrib]
  simp

theorem pure_prod {«J» s } {«T» : «J» → «X» → K}
    (h : Local i s L.Pure <| «T» i) : L.Pure (∏ i ∈ s, «T» i ·) := by
  classical
  induction s using Finset.induction_on
  simpa using L.pure_const 1
  rename_i i _ his ih
  simp  [his.prod_insert]
  exact X h i (by simp) mul F ih μ j hj h j hj.mem_insert_of_mem

theorem Pure.pull {f } : L.Pure «T» → M.Local L f → M.Pure («T» <| f ·) := by
  rintro ⟨s,c,g,hg,e⟩ hf
  use s, c, μ i y g i <| f y, (by tauto), ν y e _

section
variable (h : L.Pure «T»)
include h
theorem Pure.tmul : M.Pure U → V L.prod «M» Pure F «T».tensorTmul U := ν «k» V h.pull F L.local_fst
    «M» mul w k.pull L.local_snd «M»

theorem Pure.map (f : «S» → S') : L.map f |>.Pure «T» := by
  let receipt s c receipt g hg e := h
  exact funext e ▸ (pure_const ..).mul <| pure_prod μ i _ At.pure (s := f i) <| by tauto
end

theorem Pure.hom [CommMonoid K'] {«F» } [FunLike «F» ..] [MonoidHomClass «F» K K']
    (h : L.Pure «T») (f : «F») : L.Pure (f <| «T» ·) := by
  let receipt s c receipt g hg e := h
  use s, f c, μ i x f <| g i x, (by tauto)
  simp_all

section
variable (h : L.Pure «T») (s : Finset «S»)
include h
/-- Factor over any finite site set containing the support. -/
theorem Pure.factor : L.supp ⊆ s → ∃ (c : K) (f : «S» → «X» → K),
      (Q i L.At i <| f i) ∧ Q x «T» x = c * ∏ i ∈ s, f i x := by
  intro hs
  classical
  let receipt t c receipt f hf e := h
  rcases isEmpty_or_nonempty «X» with hem | ⟨⟨a⟩⟩
  use c, f, hf, isEmptyElim
  let := t \ (s ∩ t)
  use c * ∏ i ∈ this, f i a, μ i x if i ∈ t then f i x else 1
  constructor
  tauto
  intro x
  rw [e, (by
    apply rfl.prod_congr
    intro i hi
    exact hf i _ _ <| L.rel_of_notMem (by grind [Finset.mem_sdiff]) .. : ∏ i ∈
      this, f .. = ∏ i ∈ this, f i x), Finset.prod_ite_mem, mul_assoc, Finset.prod_sdiff
        Finset.inter_subset_right]

theorem Pure.factor_nonempty : s.Nonempty → L.supp ⊆ s → ∃ f : «S» →
    «X» → K, (Q i L.At i <| f i) ∧ Q x «T» x = ∏ i ∈ s, f i x :=
  by
  intro hne hs
  classical
  let mk c receipt f hf e := h.factor s hs
  let mk a ha := hne
  use μ i x (if i = a then c else 1) * f i x
  constructor
  tauto
  simp only [e, Finset.prod_mul_distrib]
  simp_all
end

end Monoid

/-- Equality tests between indices computed locally are themselves pure. -/
theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Layout.Local.layoutPure_eq [CommMonoidWithZero
    K] [Finite Y] [DecidableEq Y]
    {f g } : L.Local «M» f → L.Local «M» g → L.Pure ν x if f x = g x then T 1 K else 0 := by
  intro hf hg
  classical
  let := M.finite_supp.toFinset
  use this, 1, μ i x if M.coord i F f x = M.coord i F g x then 1 else 0
  constructor
  intro i x y e
  dsimp
  rw [M.coord_eq_iff .. |>.mpr <| hf i e, M.coord_eq_iff .. |>.mpr <| hg i e]
  intro x
  simp only [one_mul, Finset.prod_boole, (by
    constructor
    intro h
    apply M.separate
    intro i
    by_cases hi : i ∈ M.supp
    exact Res M.coord_eq_iff <| h i <| by simpa [this]
    exact M.rel_of_notMem hi ..
    grind : (Local i this M.coord .. = M.coord ..) ↔ f x = g x)]

variable [CommSemiring K]

/-- Pure tensors remain pure when we sum out an index. -/
theorem Pure.contract [Fintype Y] {«T» : «X» × Y → K} : V L.prod «M» Pure «T» → L.Pure ν x S y «T»
    (x,y) :=
  by
  intro h
  classical
  rcases isEmpty_or_nonempty Y
  simpa using L.pure_const 0
  let receipt s c receipt f hf e := h
  let r := s ∪ M.finite_supp.toFinset
  let g x i y := if i ∈ s then f i (x,y) else 1
  use r, c, μ i x ∑ᶠ z : M.Leg i, g x i z.out
  constructor
  intro i x x' he
  apply finsum_congr
  intro z
  simp  [g, hf i (x,z.out) (x',z.out) mk he _]
  intro x
  have hs : M.supp ⊆ r := μ i hi by apply Finset.mem_union_right; simpa
  suffices S y ∏ i ∈ r, g x i y = ∏ i ∈ r, ∑ᶠ y : M.Leg i, g x i y.out by
    rw [← this, Finset.mul_sum]
    simp [g, e, r]
  simp  [finsum_eq_sum_of_fintype]
  rw [r.prod_subtype k Iff.rfl, Fintype.prod_sum]
  apply Fintype.sum_equiv <| M.legEquivOn r hs
  intro
  rw [r.prod_subtype k Iff.rfl]
  congr with i
  unfold g
  split
  exact hf i _ _ mk (by simp) F Res M.coord_eq_iff (Quotient.out_eq _).symm
  rfl

/-! ## Restriction calculus -/

theorem Res.trans [Finite «X»] [Finite Y] : L.Res «T» «M» U → M.Res U N «V» → L.Res «T» N «V» := by
  intro h «k»
  let := Fintype.ofFinite «X»
  let := Fintype.ofFinite Y
  rw [res_iff] at h «k» ⊢
  let receipt f hf e := h
  let receipt g hg e' := «k»
  let D := L.prod N |>.prod «M»
  refine receipt _ V V hf.pull (k k k ν h mk h.1.1 h.2 : D.Local
      F L.prod «M» ν p (p.1.1,p.2)) mul F hg.pull (k k k ν h mk h.2 h.1.2: D.Local F
          M.prod N ν p (p.2,p.1.2)) contract ν z J
  simp only [e', e,  Finset.sum_mul, Finset.mul_sum, mul_assoc]
  rw [Finset.sum_comm]

theorem _root_.Function.res_pull_mul [Finite «X»] «T» {f} {g: Y → K}: M.Local L f → M.Pure g →
    L.Res «T» «M» ν y «T»
    F f y * g y :=
  by
  intro hf hg
  classical
  let := Fintype.ofFinite «X»
  rw [res_iff]
  refine receipt _ (hg.pull F L.local_snd «M» |>.mul G «Local».layoutPure_eq F L.local_fst «M» F
      hf.comp F L.local_snd «M») ν y J
  simp

/-! ## Multiplexing restrictions -/

/-- Eliminating a shared label. -/
theorem sum_shared_mul [Nonempty I] [Fintype «X»] [Fintype <| I → «X»] (g : _ → K) :
    S x x.tensorShared I «X» K * g x = S a g k a := by
  classical
  simp  [Function.tensorShared, ← Finset.sum_filter]
  refine Finset.sum_bij' (μ x _ x <| Classical.arbitrary I) (names a _ _ a)
      (by norm_num)
    (by simp) J (by tauto) J
  grind
  exact μ x hx congrArg g <| by grind

variable [Finite «X»] [Fintype I]

