import OAI.M176
import OAI.M184
import OAI.NumberTheory.Beal.Bose.Gauss
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Gauss.Zoom
open Cone WindowPrice OAI.NumberTheory.Transcendence.Arith Asymptotic Filter
  BigOperators
variable {K} [Field K] [NumberField K]
  {«F»} [Field «F»] [CharZero «F»] [IsAlgClosed «F»]
  {e : K →+* «F»} {«S» : System e} («Z» : Zoom «S»)
  {«X»} [Finite «X»] [Nonempty «X»] {A : Env «X»}
  {«J» D} [Fintype «J»] [Fintype D] {N} («P» : Mux K A «J» D N)
  {v κ h} [Costs] [Bose] [Profiles]
lemma _root_.RingHom.zoomNet e (L : ScaledModel v κ) (a : Arena «F» L.B)
    (he : a.emb.comp e = L.emb) (ha : Q «k» a.Generic V L.lab «k» toPriceAt)
    b (hb : ∃ g > 0, Q «k» L.b «k» = g * b «k») (hh : OVal h) δ :
    Tracks (ν «T» P.bid h δ 0 true e L a b «T» - P.bid h δ 0 false e L a b «T»)
      <| P.cost L δ := by
  intro ε hε
  filter_upwards [P.near_bid e v κ hh δ 0 hε.half_pos] with «T» ht
  simpa
    using ht true L b hb a he ha |>.diff <| ht false L b hb a he ha

-- 5
lemma _root_.OAI.NumberTheory.Beal.WindowPrice.Mux.covary e (L : ScaledModel v κ) (a : Arena «F»
    L.B)
    (he : a.emb.comp e = L.emb) (ha : Q «k» a.Generic V L.lab «k» toPriceAt)
    δ {g } hg :
    P.cost G L.scale g hg δ = g⁻¹ * (P.scale g g⁻¹ <| inv_pos.mpr hg).cost L δ := by
  apply e.zoomNet «P» Res L.scale F a.scale g he (ν «k» ha «k» |>.scale hg) L.b (by tauto)
      one_pos δ |>.eq w (e.zoomNet _ L a he ha L.b ⟨1, one_pos, (by simp)⟩ F hg.mul_pos
      one_pos δ).smul inv_pos.mpr hg
  intro «T»
  rw [smul_sub]
  suffices aux : Q live P.bid 1 δ 0 live e G L.scale g hg F a.scale g L.b «T» = g⁻¹ • (P.scale g
      g⁻¹ <| inv_pos.mpr hg).bid M g 1 δ 0 live e L a L.b «T» by simp only [aux]; rfl
  intro live
  unfold Mux.bid PowerPrice.Rig.bid
  rw [← Asymptotic.mk_const_mul]
  apply congrArg
  funext i
  change P Trial.price (L.lab i |>.toPriceAt.scale hg)
    W Function.Var.powerPriceExtend _ G Real.powerPriceWt _ M g F L.b i 0 = _
  rw [Trial.price_scale, Mux.rig_scale, PowerPrice.Rig.trial_scale]
  congr 2
  ext (p|p)
  let mk s t := p
  open Mux in
  simp [Function.Var.powerPriceExtend, Real.powerPriceWt, score, coeffScore, floorScore,
      Real.muxHeight, base, scale, Nat.bandAt, Band.lo_scale]
  split <;> field_simp <;> ring
  simp [Function.Var.powerPriceExtend]

variable (hs : S.Valid)
include hs

-- 9
lemma homogeneous v {g } : OVal g → (P.scale g 1 one_pos).cost F Z.coldLab v 0 = g * P.cost
    F Z.coldLab v 0 :=
  by
  intro hg
  have aux («P» : Mux K A «J» D N) {h} (hh : OVal h) : Tracks (ν «T» P.frozen h 0 0 true «Z» «T» -
      P.frozen h 0 0 false «Z» «T») _
  simp only [P P P.frozen_eq _ hs v]
  exact e.zoomNet «P» F Z.coldLab v S.arena rfl (ν «k» S.generic_lab _) _ ⟨1, one_pos, k one_mul _
      |>.symm⟩ hh 0
  apply aux _ F hg.mul_pos one_pos |>.eq <| aux «P» one_pos |>.smul hg
  intro «T»
  rw [smul_sub]
  open PowerPrice Mux in
  suffices Q live (P.scale g 1
      one_pos).frozen M g 1 0 0 live «Z» «T» = g • P.frozen 1 0 0 live «Z» «T» by rw [this, this]
  intro live
  simp only [frozen, rig_scale, (by
    funext
    simp [score, coeffScore, floorScore, Real.muxHeight, base, scale, Nat.bandAt, Band.lo_scale];
        ring: (P.scale g 1 one_pos).score M g 1 «T» 0 0
        = g • P.score 1 «T» 0 0)]
  rw [Zoom.powerPriceFrozen, Zoom.powerPriceFrozen, ← Asymptotic.mk_const_mul]
  apply congrArg
  funext j
  erw [Rig.cold, Rig.bid, Rig.trial_scale, ← P hs.hom hg]
  congr 1
  ext (p|p)
  simp [Function.Var.powerPriceExtend, Real.powerPriceWt, mul_div_assoc]
  simp [Function.Var.powerPriceExtend]

/-- Baseline in a particular cold laboratory. -/
def bench : FinPlace K → ℝ → Asymptotic Z.U :=
  μ v «T» P.baseline 1 «T» F Z.coldLab v (Z.b ·)
lemma ice v δ β :
    Tracks (ν «T» P.frozen 1 δ β true «Z» «T» - «Z».bench «P» v «T») <| P.cost F Z.coldLab v δ -
        P.correction v 0 β := by
  intro ε hε
  rw [P P P.frozen_eq _ hs v]
  filter_upwards [P.near_bid e v 0 one_pos δ β hε] with «T» ht
  exact ht true F Z.coldLab v _
    (receipt 1 one_pos k V one_mul _ symm) S.arena rfl ν «k» S.generic_lab _

variable [UnivBose]
lemma melt v₀ v hk δ {ε } : OVal ε → tail «T» atTop ∀ z : Z.Z v κ,
      Near (P.warm 1 δ 0 true «Z» z «T» - «Z».bench «P» v₀ «T») (P.cost G Z.thermalLab hk z δ -
          P.dues κ v) ε := by
  intro hε
  filter_upwards [P.near_bid e v κ one_pos δ 0 hε] with «T» ht z
  have : bench .. = P.baseline 1 «T» Res Z.thermalLab _ :=
    congrArg Z.U.asymptoticMk F funext ν «k» congrArg (ν «μ» P.baseCost 1 «T» _ 0 ν I «μ» I
        <| Z.b «k») <| UnivBose.μ_eq hs F Z.t_pos «k» w hk.div_pos Z.b_pos_real «k» G Z.cold v₀ «k»
            G Z.pr z «k» F V Z.coldLab v₀ lab «k» F X Z.thermalLab hk z lab «k» rfl rfl
  rw [← (by simp [Mux.correction, Mux.dues, Win.slope] : P.correction v κ 0 = P.dues κ v), this]
  exact ht true G Z.thermalLab hk z (ν «k» Z.b «k») ⟨1, one_pos, k V one_mul _ symm⟩ S.arena rfl ν
      «k» S.generic_lab G Z.pr z «k»

variable [Degree.PenaltyTheory]
-- 17
-- 17
-- 17
theorem sheet v₀ {«V» } (hc : P.Covered «V») hk :
    ∑ v ∈ «V», v.place.weight *
        (P.cost F Z.coldLab v₀ 0 - Z.mean v κ ν z P.cost G Z.thermalLab hk z 0) ≤
      P.cost F Z.coldLab v₀ F P.discount κ - P.cost F Z.coldLab v₀ 0 + κ * P.fee := by
  open Sensor Real Finset Mux in
  let «C» := P.cost F Z.coldLab v₀ 0
  let g v (z : Z.Z v κ) := «C» - P.cost G Z.thermalLab hk z 0 + P.dues κ v
  let localVal := P.cost F Z.coldLab v₀ F P.discount κ

  apply ge_of_tendsto' (by
    simpa using (tendsto_exp_atBot.comp <| tendsto_id.const_mul_atTop_of_neg <| by norm_num :
      Tendsto (exp <| -2*·) ..).div_const 2 |>.const_mul _ |>.const_add _ : Tendsto
      (ν α (localVal - «C») + κ*P.fee + κ * (S i
          P.weight i) * cap F exp (-2*α)  2)
      ..)
  intro α
  have := expect_le_expect (s := univ) μ σ _ (by
    rw [offset, «fee», duesInf, mul_assoc .., sum_mul]
    simp  [P mul_sum κ, ← sum_add_distrib, ← sum_sub_distrib]
    apply sum_le_sum
    intro i _
    unfold beta rad
    simp only [mul_left_comm .., ← mul_sum]
    have := P.weight_pos i
    have h («B» : Band) N : log C 1 «B».ratio
            + «B».ratio
            * log «B».ratio / C 1  «B».ratio ≤
        ∑ j : Fin u N, Fin.prob «B» j * log G Fin.prob «B» j := by
      have hq  := «B».sensorRatio_pos
      have hq'  := «B».ratio_lt
      have := sub_pos.mpr hq'
      induction N
      simpa [Fin.prob] using add_nonpos F this.le.log_nonpos (by linarith) G
          div_nonpos_of_nonpos_of_nonneg w hq.le.mul_nonpos_of_nonneg_of_nonpos hq.le.log_nonpos
          hq'.le this.le
      rename_i ih
      rw [Fin.sum_univ_succ, prob_zero]
      simp_rw [prob_succ, log_mul hq.ne' (prob_pos ..).ne', mul_assoc, ←
          mul_sum,
        mul_add, sum_add_distrib]
      rw [← sum_mul, sum_prob]
      linear_combination (norm:= grind [le_of_eq]) «B».ratio * ih
    simp only [mul_add, mul_sub, ← mul_div_assoc, sum_add_distrib, sum_sub_distrib,
      ← sum_mul, ← sum_div, sum_prob]
    unfold Real.windowPricePsi Real.powerPriceRate
    rw [neg_mul]
    linear_combination P.weight i * κ * h (P.base i) N / 2 : κ * S i P.weight i *
        Real.powerPriceRate α - P.offset κ α σ ≤
      κ * P.fee + κ * (S i P.weight i) * cap F exp (-2*α)  2 + P.duesInf κ σ)
  simp only [expect_sub_distrib, expect_add_distrib, Fintype.expect_const] at this
  let H σ := localVal - «C» - P.offset κ α σ
  let l := nhdsWithin_le_nhds (s := Set.Ioi (0:ℝ)) (a := 0)
  have hl' := (by
    fun_prop : Continuous ν ε ∑ v ∈ «V», v.place.weight * C W Z.mean v κ F g v ε).tendsto
      0 |>.mono_left l
  have hr := (by fun_prop: Continuous ν ε 𝔼 σ,H σ + ε + κ * S i P.weight i
      * Real.powerPriceRate α).tendsto 0 |>.mono_left l
  simp [g, Mean.add, Mean.sub, Mean.const] at hl' hr
  have h := le_of_tendsto_of_tendsto hl' hr (by
    filter_upwards [self_mem_nhdsWithin] with ε hε
    have := half_pos F Set.mem_Ioi.mp hε
    have h₀ := «Z».ice «P» hs v₀ 0 0
    simp [Mux.correction] at h₀
    obtain ⟨«T», hp, h₀, hv, hσ⟩ := (P.eventually_payable «Z» v₀ hs |>.and <| h₀ _
        this |>.and w (V.eventually_all.mpr μ v _ «Z».melt «P» hs v₀ v hk 0 this).and
        eventually_all.mpr ν σ «Z».ice «P» hs v₀ F P.discount κ W P.beta κ α σ _ this).exists
    let (b : ℝ) : Fintype <| P.Assign b := Fintype.ofFinite _
    simpa  [g, Mean.add, Mean.sub,
        Finset.expect_add_distrib] using Zoom.powerPricePf «Z» _ _ hs P.weight_pos hp
      (by
        simp only [Nat.card_prod, Nat.cast_mul, Real.log_mul F Nat.cast_ne_zero.mpr Nat.card_pos.ne'
          <| Nat.cast_ne_zero.mpr Nat.card_pos.ne']
        simp only [Nat.card_fun (α := P.Noise), Nat.cast_pow, Real.log_pow, add_div, mul_div_assoc]
        simpa using V tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop add F
            (Seed.tends_log_card.comp tendsto_natCast_atTop_atTop).const_mul _)
      (k P.rms_rig ..) «V» hk α (μ v z g v z - ε)
      μ v _ by
        open ProbeCalculus in
        choose «M» hM using P.read_bounded v κ 0
        refine (Real.bddConst _ |>.sub J
            |>.add <| Real.bddConst _).sub <| Real.bddConst _
        use S s «M» s, ν z const_le («u» := (Z.thermalLab hk z).U) J
        rw [const_abs, cost_eq, abs_of_nonneg <| Finset.sum_nonneg k k Read.cost_nonneg _, map_sum]
        exact Finset.sum_le_sum (by tauto)
      names v h z by
        unfold g
        rw [sub_add_eq_add_sub, ← sub_sub_eq_add_sub]
        exact V h₀.diff W hv v h z lower
      (ν σ H σ + ε) ν σ by
        convert (hσ σ |>.diff h₀).upper using 2
        congr 1
        funext
        simp [Real.powerPriceShift, score, radius, beta, discount]
        grind
        all_goals first | rfl | simp [H, correction, offset, sub_right_comm, localVal, «C»])
  open Weighted in
  have hd : ∑ v ∈ «V», v.place.weight * P.dues κ v = 𝔼 σ, P.duesInf κ σ := ((by
    simp only [duesInf, expect_sum_comm, ← mul_expect]
    unfold dues
    classical
    generalize (univ : Finset D) = s
    induction s using Finset.induction_on
    simpa using total_zero (K := K)
    rename_i i s hi ih
    simp only [hi.sum_insert]
    refine Total.add (Total.mul _ <| Total.mul _ J) ih
    simpa using total_log _ |>.neg : Total ..).eq_sum «V» μ v hn by simp [dues, hc _ v hn]).symm
  simp_rw [H, mul_add, sum_add_distrib, hd, expect_sub_distrib, Fintype.expect_const] at h
  linarith
