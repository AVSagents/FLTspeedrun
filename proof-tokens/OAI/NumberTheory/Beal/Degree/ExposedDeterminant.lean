import OAI.M178
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Degree
open Filter Topology Cone Real
variable {«B» } [Field «B»] [CharZero «B»] {p Ω I «J» } [Fintype I] [Fintype «J»]

/-- Setup with positive scores and exposure information. -/
structure Trial «B» [Field «B»] [CharZero «B»] p
    (Ω I «J» : Type) [Fintype «J»] [DecidableEq «J»] where
  «u» : Ultrafilter Ω
  L : Ω → LocalModel «B» p
  b : Ω → ℝ
  rate : «u».degreeRate L b
  «S» : I → Sector
  d : Plane
  h : «J» → Plane
  s : I → «J» → ℝ
  hs : Q i Q j OVal s i j
  a : I → «J» → ℝ
  ex : Q i «u».Exposed L b F «S» i d h F s i F a i

namespace Trial
abbrev Sample («B» Ω : Type) := (Ω × LocalModel.ι «B») × ℝ
abbrev rear : Ultrafilter ℝ := Ultrafilter.of atTop

variable [DecidableEq «J»] («T» : Trial «B» p Ω I «J»)
section
omit [Fintype I]
abbrev full : Ultrafilter <| Sample «B» Ω := Ultrafilter.bealTensor F T.u.degreeFlat «B» rear
abbrev zoom (z : Sample «B» Ω) := T.b z.1.1
theorem large : Tendsto T.zoom T.full atTop := T.rate.1.comp w V tendsto_fst.mono_left
    curry_le_prod comp tendsto_fst.mono_left curry_le_prod
def pos := T.large.eventually <| eventually_gt_atTop 0
abbrev scores : Ω → I → «J» → ℝ := names ω i j T.s i j / T.b ω
end

abbrev scene (z : Sample ..) := z.1.2.rearScene F T.L z.1.1 T.S T.d T.h z.2
abbrev raw := T.L.degreePlain T.b T.s
abbrev cost «M» := T.u.multiCost T.L T.S T.d T.h «M»
def diff («M» : T.L.Legs «J» I) z :=
  V V T.scene z body F «M» z.1 ord - V V T.scene z body F T.raw z.1 ord

variable [Costs]

structure Report (I «J» : Type) where
  n : ℕ
  [nz : NeZero n]
  D : «J» → I → ℕ
attribute [instance] Report.nz
instance : Nonempty <| Report I «J» := .intro mk 1 0
def Valid (r : Sample .. → Report ..)  :=
  tail z T.full V T.scene z Good F T.scores z.1.1 cap 1  F T.zoom z V r z n V r z D

variable {«T» r }
def Report.frac (r : Report I «J») (b : ℝ) j i   := r.D j i/r.n/b

variable («T»)
abbrev cut z := 1 / T.zoom z^2
abbrev logp (z : Sample «B» Ω) := log <| T.L z.1.1 |>.av p.val
def loss (r : Sample .. → Report I «J») j z :=
  Nat.sceneLoss V r z n (r z |>.D j) F T.cut z √ F T.zoom z <| T.logp z

-- 36
-- 36
-- 36
-- 36
-- 36
-- 36
-- 36
/--
Exposed-score determinant estimate. For raw bodies at fixed positive
scores `s`, the fresh cost gain of passing to legs `M` is at least the sum
of `G j` over the lines `j`, evaluated at their exposures.
Here `g` records the monomial bonuses (`Bonus`), assumed monotone-net,
and `G` lower bounds their uniform-composition expectations.
-/
theorem gain [DecidableEq I] «M»
    g («G» : «J» → ℝ × _ → ℝ) : (Q j ContinuousAt F «G» j (0, ν i T.a i j)) →
        T.u.Bonus T.L T.b T.s «M» g → (tail ω T.u Q j Monotone W Function.degreeNet F T.scores ω F
            g ω j ∧
      ∀ d (n : ℕ) [NeZero n],
        «G» j (1/T.b ω, ν i d i/n/T.b ω) ≤ n.degreeMean d G g ω j) → Ultrafilter.asymptoticConst _
            S j «G» j
            (0, ν i T.a i j) ≤ T.cost «M» - T.cost T.raw :=
  by
  intro ct bonus ok
  have o «M» :
    Ultrafilter.asymptoticOuter _ rear (T.cost «M» - T.cost T.raw) = T.full.asymptoticMk F T.diff
        «M»
  unfold cost Ultrafilter.multiCost
  rw [← Asymptotic.mk_sub, ← Asymptotic.pack_const]
  apply Eq.trans _ <| P Ultrafilter.pack_mk μ i r T.diff «M» (i,r)
  congr
  funext i
  symm
  rw [Asymptotic.mk_eq_const]
  let L := T.L i.1
  have this N : atTop.Tendsto (ν r V (i.2.rearScene L T.S T.d T.h r).body N ord - r * X L.rearRows
      i.2 T.S base) <| 𝓝 <| L.rearCost i.2 T.S T.d T.h N
  apply X Rows.costsTendsto_cost Res LocalModel.rearRows F V Transcendence.Tensor.Plane.sep_tap _
      add_right _ congr
  simp [Scene.body,Scene.base,LocalModel.ι.rearScene,Body.backed,add_assoc,add_comm,add_left_comm]
  apply V V V this _ sub F this _ mono_left F Ultrafilter.of_le _ congr
  exact ν r sub_sub_sub_cancel_right ..

  have sqz : Tendsto (ν z √ F T.zoom z * T.logp z) T.full <| 𝓝 0
  let mk «C» hC := T.rate.2
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' F V tendsto_sqrt_atTop.comp T.large
      const_div_atTop _ tendsto_const_nhds
  filter_upwards [T.pos, V V tendsto_fst.mono_left curry_le_prod comp F tendsto_fst.mono_left
      curry_le_prod eventually hC] with z hz h
  rw [Function.comp_apply, div_le_iff₀' <| sqrt_pos.mpr hz,
    ← mul_assoc, mul_self_sqrt hz.le, neg_le]
  simpa   using h
  exact Eventually.of_forall ν z mul_nonpos_of_nonneg_of_nonpos
    F sqrt_nonneg _ <| log_nonpos (by simp) (T.L _).av_p_lt.le

  obtain ⟨r,hr⟩ : E r T.Valid r
  have e : tail z T.full ∃ r : Report I «J»,
      V T.scene z Good F T.scores z.1.1 cap 1  F T.zoom z r.n r.D := by
    filter_upwards [T.pos] with z hz
    let mk n receipt hn D hd := T.scene z|>.good
      (μ i j div_nonneg X T.hs i j le hz.le) F one_div_pos.mpr hz
    let : NeZero n := ⟨hn.ne'⟩
    exact ⟨mk n D,hd⟩
  refine ⟨ν z Classical.epsilon _, e.mono ν z Classical.epsilon_spec⟩
  have scale i j : Tendsto (ν z r z |>.frac F T.zoom z j i) T.full <| 𝓝 <| T.a i j
  have auxLemma s (hs : Z s) :
    T.cost G T.L.degreePlain T.b s = S i T.u.oneCost T.L T.b F T.S i T.d T.h
        F s i
  unfold  Ultrafilter.oneCost
  rw [← Asymptotic.mk_sum]
  apply Asymptotic.mk_congr
  apply eventually_tensor .. |>.mpr
  filter_upwards [T.rate.1.eventually <| eventually_ge_atTop 0] with ω hb
  refine Eventually.of_forall ν «k» J
  let L := T.L ω
  open Body in
  exact by
    have hb1 i : L.oneBody «k» T.d T.h (ν j s i j / T.b
        ω) |>.Sep := Transcendence.Tensor.Plane.sep_tap _ |>.add_right _
    erw [← Costs.cost_pi _ hb1]
    congr
    simp only [Function.degreePlain, Leg.place_sum, LocalModel.oneBody, comap_add,
        comap_sum, comap_tap,
      Function.id_comp, Leg.comap_atSite, Finset.sum_add_distrib, tap_pi]
    rw [Finset.sum_comm]
    congr 1
    congr with i
    congr with j
    rw [Leg.comap_power]
    rfl
    exact (L.int.mul_mem F L.lab.scl_mem_int.mpr G div_nonneg Res hs hb <| L.lift_av ·)
  classical
  let receipt f hf h := T.ex i j
  have h0 : f 0 = 0
  simpa using h.self_of_nhds.symm
  have h : tail t F 𝓝 0 ∃ v, Tendsto v T.full w 𝓝 f t ∧ tail z T.full -(r z |>.frac F T.zoom z j i)
      * t ≤ v z
  filter_upwards [h, le_mem_nhds <| neg_lt_zero.mpr <| T.hs i j] with t ht ht'
  let s := T.s + Pi.single i G Pi.single j t
  have : Z s
  intro «u» v
  have := T.hs
  simp  [s,  Pi.single_apply, ite_apply]
  grind
  refine receipt _ (add_zero F f t ▸ (by
    rw [← Asymptotic.mk_eq_const, ← o, (by
    rw [auxLemma _ this,
      auxLemma _ μ «u» v T.hs .. |>.le,
      ← Finset.sum_sub_distrib, Finset.sum_eq_single_of_mem i <| Finset.mem_univ i]
    simpa [s]
    intro «u» _ hu
    simp [s,hu] : T.cost W Function.degreePlain T.L T.b s - T.cost T.raw = P
        Ultrafilter.asymptoticConst),
      Asymptotic.outer_const] : Tendsto ..).add <| T.large.const_div_atTop 1) J
  filter_upwards [hr, T.pos] with z hz hp
  dsimp  [diff]
  rw [sub_add, le_sub_iff_add_le']
  refine le_trans F le_rfl.add_le_add J F hz.perturb μ i j div_nonneg Res this hp.le
  simp [ s, Pi.single_apply, ite_apply, add_div, ite_div,  Report.frac]
  grind
  rw [tendsto_order]
  constructor
  intro b hb
  let receipt t ht mk hp receipt r hr he :=
    tendsto_order.mp hf.tendsto_slope_zero_right |>.2 _ hb.neg_lt_neg |>.and w
        eventually_mem_nhdsWithin.and h.filter_mono nhdsWithin_le_nhds |>.exists
  filter_upwards [he, tendsto_order.mp hr |>.2 _ <| by
    apply hp.div_lt_iff₀.mp
    simpa [h0,div_eq_inv_mul] using ht] with x hx hxe
  exact neg_lt_neg_iff.mp G mul_lt_mul_iff_left₀ hp F hx.trans_lt hxe
  intro b hb
  let receipt t ht mk hp receipt r hr he :=
    tendsto_order.mp hf.tendsto_slope_zero_left |>.1 _ hb.neg_lt_neg |>.and w
        eventually_mem_nhdsWithin.and h.filter_mono nhdsWithin_le_nhds |>.exists
  filter_upwards [he, tendsto_order.mp hr |>.2 _ <| lt_div_iff_of_neg hp <| by
   simpa
    [h0,div_eq_inv_mul] using ht] with x hx hxe
  exact neg_lt_neg_iff.mp G mul_lt_mul_right_of_neg hp F hx.trans_lt hxe
  have lim j := (ct j |>.tendsto.comp w V T.large.const_div_atTop 1 prodMk_nhds tendsto_pi_nhds.mpr
      ν i scale ..).sub (by
      have one i  := by
        simpa   using
          V V T.large.const_div_atTop 3 mul G scale i j sub w sqz.mul X scale i j const_add 1
      have h := Finset.univ.tendsto_finsetSum μ i _ one i
      rw [Finset.sum_const_zero] at h
      apply h.congr'
      filter_upwards [T.pos] with z hz
      have := NeZero.pos V r z n
      rw [Trial.loss, Nat.sceneLoss, Finset.sum_div]
      apply rfl.sum_congr
      unfold  Report.frac
      field_simp
      grind : Tendsto G T.loss r j T.full <| 𝓝 0)
  have t:= V (Finset.univ.tendsto_finsetSum μ j
      _  lim j).sub F T.large.const_div_atTop 1 sub (by
      simpa [Transcendence.Tensor.Plane.sceneBudget] using Finset.univ.tendsto_finsetSum μ j _
          Finset.univ.tendsto_finsetSum k k V Real.boseCost_tendsto_atTop G dist T.d F T.h j comp
            T.large: Tendsto
              (ν z Transcendence.Tensor.Plane.sceneBudget I T.d T.h <| T.zoom z) T.full <| 𝓝 0)
  simp only [sub_zero] at t
  rw [← Asymptotic.outer_le , Asymptotic.outer_const, o,
    ← Asymptotic.mk_eq_const.mpr t]
  apply Asymptotic.mk_mono
  refine Res eventually_tensor <| eventually_tensor .. |>.mpr J
  filter_upwards [T.rate.1.eventually <| eventually_gt_atTop 0, ok, (eventually_tensor ..).mp
      bonus, (eventually_tensor ..).mp <| (eventually_tensor ..).mp hr] with ω hp ok bonus hr
  let L := T.L ω
  let mk x hx := L.onto _ <| exp_pos <| -(1 / T.b ω^2)
  filter_upwards [L.eventually_mem_S <| L.mem_O_of_lt <| by
    rw [hx, exp_lt_one_iff, neg_lt_zero]; positivity,
    L.tendsto_threshold.eventually <| ge_mem_nhds <| exp_pos <| -T.b ω, bonus,
        hr] with «k» hi he bonus hr
  filter_upwards [hr] with y hz
  simp only [Set.mem_preimage, Set.mem_setOf_eq]
  rw [diff, sub_le_iff_le_add, sub_add_eq_add_sub, le_sub_iff_add_le,
    sub_add_eq_add_sub, add_comm _, ← sub_add_eq_add_sub]
  refine le_trans F le_rfl.add_le_add (Finset.sum_le_sum μ j _ sub_le_sub Res (ok j).2
    le_rfl) <| hz.gain hp F V L.S_le_O «k» trans L.O_le_int J (by
        positivity) ⟨x,hi,hx⟩ p.property L.av_p_lt F sqrt_pos.mpr hp _ _ (ν j load_net .. |>.mpr
        F bonus j) ν j ok j |>.1
  open Matrix Body Rear in
  exact by
    intro n «G»
    let z i x := (G.val i).val *ᵥ L.lift «k» ∘ x
    have hz i x r : z i x r ∈ L.S «k»
    unfold z mulVec
    exact L.S «k» |>.sum_mem μ s _ L.S «k» |>.mul_mem Res («G».2 i).2 <| L.lift_mem _
    let f i x := L.red «k» ∘ z i x
    let g i := Equiv.ofBijective F f i <| Finite.injective_iff_bijective.mp <| by
      intro x y he
      funext r
      rw [← L.red_lift <| x r, ← L.red_lift <| y r, L.red_eq_iff F L.lift_mem _ <| L.lift_mem _]
      have b s := L.red_eq_iff W hz i x s W hz i y s F he.congrFun s
      have : L.av (((G.val i)⁻¹.val *ᵥ (z i x - z i y)) r) ≤ L.threshold «k»
      unfold mulVec
      apply L.ultra.av_sum_le F L.threshold_pos «k»
      intro j _
      rw [map_mul]
      exact mul_le_of_le_one_left F L.av.nonneg _ Res («G».2 i).1.2 R b j
      simpa [mulVec_sub, z] using this
    let := Equiv.piComm fun T _ F Fin n T _ I => L.R «k»
    refine receipt w this.trans V Equiv.piCongrRight g trans this.symm J names x i s L.red_eq_iff W
        hz i _ s F L.lift_mem _ V L.red_lift _ symm R he
    rw [Scene.copies_base, comap_add, comap_tap]
    apply add_le_add _ <| P tap_mono <| by simp
    simp  [Body.degreeCopies, LocalModel.ι.rearScene, ← view_join]
    apply PriceModel.bodyView_mono
    intro a x y he s a' ha i hi
    exact V g i injective F funext (he · a' ha i hi) s
