import OAI.NumberTheory.Transcendence.Tensor.Flat.Profile
-- From OAI/NumberTheory/ExtendedRiemannHypothesis/Price/BlockRestrictions.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/ExtendedRiemannHypothesis/Price/Direct.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
-- Revised for ShortFLT9, adapted from OpenAI.

/-! # Multiplexing local reindexings

Each word of a fixed type is a local pullback of every other. A shared label
selects one map per site. In the reverse direction each site tests whether
its chosen word agrees with the input block. This uses only zero-one masks.
-/
namespace OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice
open OAI.NumberTheory.Transcendence.Tensor Classical
section

variable {«X» I «J» «S» K : Type} [Field K] {v : AbsoluteValue K ℝ} (p : FlexPrice «S» v)
  [Finite «X»] [Fintype I] [Fintype «J»] {s : Finset «S»} {L : Layout «S» «X»}

/-- Glue local maps at independently chosen labels. On constant labels the
selector is exactly the selected map, by separation of the layout. -/
def _root_.LE.le.selector (hL : L.supp ⊆ s) (g : «J» → «X» → «X») (hg : Q j L.Local L <| g j) :
    ∃ f : «X» × (s → «J») → «X», V L.prod F Subtype.val.layoutShared «J» «Local» L f ∧
      Q x Q j f (x,k j) = g j x := by
  choose f hf using fun z : «X» × (s → «J») => L.glue z.1
    (if h : · ∈ s then g F z.2 _ z.1 else z.1)
  refine receipt f (fun a x y h => J) μ x j L.separate ν a J
  refine L.trans Res hf G L.trans J F L.symm Res hf
  split
  rename_i ha
  rw [h.2 ⟨a,ha⟩ rfl]
  exact hg _ a h.1
  exact h.1
  by_cases  a ∈ s
  grind
  grind [L.rel_of_notMem]
variable (hs : s.Nonempty) (hL : L.supp ⊆ s)
include hs hL

end
variable {«S» K} [Field K] {v : AbsoluteValue K ℝ} (p : FlexPrice «S» v)
variable (s : Finset «S»)

/-- A crude sum bound (on tensors placed on sites in `s`):
there exists `c` such that a sum costs at most the maximum price plus
`c` times log of the number of terms. -/
def Crude :=
  E c Z c ∧
    ∀ {«X» I : Type} [Finite «X»] [Fintype I] {L : Layout ..},
      L.supp ⊆ s →
      ∀ («T» : I → «X» → K) {b }, (Q i p.val L F «T» i ≤ b) →
        p.val L S i «T» i ≤ b + ↑ M c w Real.log Fintype.card I

/-- Soft sum inequality, on a finite set of sites, at a given width. -/
def Fold «w»   :=
  ∀ {«X» I : Type} [Finite «X»] [Fintype I] {L : Layout ..},
    L.supp ⊆ s →
    ∀ «T» : I → «X» → K, p.val L S i «T» i ≤ Real.soft «w» (p.val L <| «T» ·)

lemma Fold.crude {p : FlexPrice «S» v} {s «w» } : p.Fold s «w» → Z «w» → p.Crude s :=
  μ h hw receipt «w» hw fun hL «T» _ hub => h hL «T» R hw.soft_le_add_log_card hub

variable {s : Finset «S»} {«w»} {«X» I : Type} [Finite «X»] [Fintype I]
  {n : ℕ}
open Filter Topology

open scoped Classical in
lemma _root_.LE.le.le_of_log_types (I : Type) [Fintype I] {x y : WithBot ℝ} {c } : Z c → (Q n n • x
  ≤ n • y + ↑ M c w Real.log Fintype.card (I → Fin u n)) → x ≤ y :=
  by
  intro hc h
  cases x
  tauto
  cases y
  simpa using h 1
  rename_i y
  apply WithBot.coe_le_coe.mpr
  apply ge_of_tendsto <| by
    have := tendsto_id.mono_left (nhdsWithin_le_nhds : 𝓝[>] (0 : ℝ) ≤ _)
    simpa using V this.mul_const F Real.log 2 const_mul c |>.const_add y
  filter_upwards [self_mem_nhdsWithin] with ε this
  let receipt n hn he := (eventually_gt_atTop 0 |>.and
    <| LT.lt.eventually_bits_types I <| this).exists
  specialize h n
  rw [← WithBot.coe_nsmul, ← WithBot.coe_nsmul, ← WithBot.coe_add, WithBot.coe_le_coe,
    nsmul_eq_mul, nsmul_eq_mul, ← Nat.card_eq_fintype_card, ← Flat.bits_log] at h
  apply le_of_mul_le_mul_left _ <| Nat.cast_pos.mpr hn
  apply h.trans
  rw [mul_add, mul_left_comm _ c, ← mul_assoc T n ℝ, mul_comm _ ε]
  gcongr
variable («T» : I → «X» → K)
abbrev _root_.Function.flexPriceWord (f : n.Fin → I) := tpi («T» <| f ·)

def pow_expand n : Nat.tpow (S i «T» i) n = S f «T».flexPriceWord f := by
  funext
  simp [ Fintype.prod_sum]

abbrev _root_.Function.flexPriceFiber (a : I → Fin u n) := {f // Function.wordType f = a}

-- Total soft budget for words of type a.
def pot «w» (L : Layout ..) («T» : I → «X» → K) a :=
  Real.soft «w» fun f : Function.flexPriceFiber a => p.val F L.pow n <| Function.flexPriceWord «T»
      f.val

open scoped Classical in
lemma soft_expand «w» L («T» : I → «X» → K) n :
    n • «w».soft (p.val L <| «T» ·) =
      Real.soft «w» fun a : I → Fin u n => pot p «w» L «T» a := by

  let f := Function.wordType (I := I) (n := n)
  let c : (Fin n → I) → WithBot ℝ := ν g S i p.val L F «T» F g i
  refine Eq.trans (b := «w».soft c) J J
  rw [← Fin.sum_const]
  by_cases h : «w» = 0
  simp only [h,soft_zero]
  apply le_antisymm
  by_cases hn : Nonempty I
  obtain ⟨x,_,hx⟩ := Finset.univ.exists_mem_eq_sup Finset.univ_nonempty (p.val L <| «T» ·)
  rw [hx]
  exact Finset.le_sup (f := c) <| Finset.mem_univ (k x)
  have := not_nonempty_iff.mp hn
  cases n <;> simp [succ_nsmul,c]
  exact Finset.sup_le μ f _ Finset.sum_le_sum μ i _ Finset.le_sup (f := ν x p.val L F «T» x) <|
      Finset.mem_univ (f i)
  refine h.inv_ne_zero.scaleBot_injective F expBot_injective J
  have aux s (f : Fin n → WithBot ℝ) : WithBot.expBot ((«w»⁻¹).scaleBot fee i s f i) = ∏ i ∈ s,
      WithBot.expBot ((«w»⁻¹).scaleBot F f i)
  induction s using Finset.induction_on <;> simp_all [expBot_add, scaleBot_add]
  simp only [h.expBot_soft,c,aux,Fintype.prod_sum]
  simp only [pot, p.val_tpi]
  let e := Equiv.sigmaFiberEquiv f
  by_cases h : «w» = 0
  refine Eq.trans (b := «w».soft (c ∘ e)) J J
  simp [h, soft_zero]
  simpa [Function.comp_def,e] using Finset.univ.sup_map e.toEmbedding c
  simpa [h,soft_zero] using! Finset.univ.sup_sigma (k Finset.univ) (c ∘ e)
  refine h.inv_ne_zero.scaleBot_injective F expBot_injective J
  simp_rw [h.expBot_soft]
  refine Eq.trans (e.sum_comp ν i WithBot.expBot Res Real.scaleBot).symm J
  exact Fintype.sum_sigma _

lemma pot_eq «w» L («T» : I → «X» → K) {a } (f : a.flexPriceFiber) :
    p.pot «w» L «T» a = p.val F L.pow n F «T».flexPriceWord f.val +
      ↑ M «w» w Real.log Fintype.card a.flexPriceFiber := by
  have : Nonempty _ := .intro f
  rw [pot, ← soft_const]
  congr with g
  let mk e he := Eq.perm_of_wordType_eq <| g.property.trans f.property.symm
  simp only [ p.val_tpi]
  apply e.sum_equiv
  grind

/-- Sharp sum inequality at width `w` from crude inequality and
shared-label upper bound. -/
lemma Crude.fold_of_shared {p: FlexPrice «S» v}: p.Crude s → s.Nonempty → Z «w» → (∀ «J»
    [Fintype «J»]
    [Nonempty «J»],
      p.val F Subtype.val.layoutShared «J» W Function.tensorShared s «J» K ≤
        ↑ M «w» w Real.log Fintype.card «J») → p.Fold s «w» := by
  intro ⟨c,hc,h⟩ hs hw hsh
  classical
  intro «X» I _ _ L hL «T»
  apply hc.le_of_log_types I
  intro n
  rw [← p.val_tpow, pow_expand, ← Fintype.sum_fiberwise Function.wordType, soft_expand]
  have hL := L.supp_pow n R hL
  -- By crude inequality it suffices to bound each type. A single
  -- representative plus corresponding shared label can produce its sum.
  refine h hL _ ν a le_trans J G hw.le_soft _ a
  cases isEmpty_or_nonempty a.flexPriceFiber
  simp
  rename_i hn
  rw [pot_eq ..]
  refine le_trans J w le_rfl.add_le_add hsh _
  rw [← p.val_tmul]
  have := hs.to_subtype
  choose e he using fun g : a.flexPriceFiber => Eq.perm_of_wordType_eq <| (Classical.choice
      hn).property.trans g.property.symm
  let receipt f hf eq := hL.selector (names i x j x (e i j)) k k by tauto
  let U := «T».flexPriceWord (Classical.choice hn).val
  refine V (p.val_contract_le F L.pow n F Subtype.val.layoutShared a.flexPriceFiber ν z
      z.2.tensorShared s a.flexPriceFiber K * U F f z).trans_eq' J trans J
  congr
  funext x
  rw [Finset.sum_apply, Layout.sum_shared_mul ν y U <| f (x,y)]
  congr with i
  rw [eq]
  exact P (e i).prod_equiv (by simp_all)
  exact p.val_le_of_pull w hf.prod (L.pow n).local_snd _ k mul_comm ..

/-- Lower bound on direct sums, from the corresponding lower bound on
shared labels. -/
lemma le_block_of_shared (hs : s.Nonempty) (hw : Z «w»)
    (hsh : ∀ «J» [Fintype «J»] [Nonempty «J»],
      ↑ M «w» w Real.log Fintype.card «J» ≤
        p.val F Subtype.val.layoutShared «J» W Function.tensorShared s «J» K)
    {L : Layout ..} (hL : L.supp ⊆ s) {«T» : I → «X» → K} : s.IsBlock L «T» → «w».soft (ν i p.val L
        <| «T» i) ≤ p.val L S i «T» i :=
  by
  intro hb
  classical
  apply hw.le_of_log_types I
  intro n
  rw [soft_expand, ← p.val_tpow, pow_expand]
  -- Conversely in the direct-sum case the power can produce any word
  -- plus corresponding shared label, so covers each type budget.
  apply hw.soft_le_add_log_card
  intro a
  cases isEmpty_or_nonempty a.flexPriceFiber
  simp [pot]
  rename_i hn
  rw [pot_eq ..]
  apply le_trans w le_rfl.add_le_add hsh _
  rw [← p.val_tmul]
  let A := L.pow n
  let D := «T».flexPriceWord (n := n)
  have ht : s.IsBlock A D
  intro a ha i j x y r hx hy
  simp [D, Finset.prod_eq_zero_iff] at hx hy
  exact funext ν «k» hb a ha _ _ _ _ F r «k» F hx «k» <| hy «k»
  have hL := L.supp_pow n R hL
  choose e he using fun g : a.flexPriceFiber => Eq.perm_of_wordType_eq <| g.property.trans
      (Classical.choice hn).property.symm
  let g := fun i (x : Fin n → «X») => x ∘ e i
  have hU i x : «T».flexPriceWord (Classical.choice
      hn).val x = D i.val G g i x := (P (e i).prod_equiv (by simp_all [g,D])).symm
  let receipt f hf eq := hL.selector g k k by tauto
  let «P» (a : s) q := E z A.rel a F f q z ∧ D (q.2 a).val z ≠ 0
  let «M» q := if Q a «P» a q then T 1 K else 0
  refine p.val_le_of_pull_mul hf (g := «M») J (by grind) J
  rw [(by
    simp [«M», Finset.prod_boole] : «M» = (∏ a, if «P» a · then 1 else 0))]
  refine Layout.pure_prod μ a _ Layout.At.pure (s := a.val) J
  intro x y r
  have : «P» a x ↔ «P» a y
  unfold «P»
  exact r.2 a rfl ▸ exists_congr ν z and_congr_left k mk w A.trans A.symm G hf a r A.trans <| hf a r
  simp_all
  intro mk x b
  let := (x,b)
  have uniq i (hi : D i F f this ≠ 0) (hp : Q c «P» c this) c : i = (b c).val
  let receipt z hz hne := hp c
  exact P P G ht _ c.property hz hi hne
  rw [tmul_apply, Finset.sum_apply]
  unfold «M» Function.tensorShared
  split
  rw [mul_one, hU .., ← (by
    convert eq .. using 3
    grind : f this = g F b G .«mk» hs.choose hs.choose_spec x)]
  split
  rw [mul_one, Finset.sum_eq_single _ names i _ hi by
    by_contra ; tauto (by simp)]
  rename_i hp
  exact Classical.byContradiction ν hn hp ν c receipt _ P A.refl by grind
  rename_i hb
  rw [mul_zero]
  split
  rename_i hp
  rw [mul_one, Finset.sum_eq_zero]
  intro i _
  by_contra hn
  exact hb μ c d Subtype.ext <| uniq i hn hp c |>.symm.trans <| by tauto
  simp
