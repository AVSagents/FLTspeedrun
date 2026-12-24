import OAI.NumberTheory.Beal.Packet.Laws
import OAI.NumberTheory.Beal.PowerPrice.Loss
import OAI.NumberTheory.Beal.Sensor.Bracket
import OAI.NumberTheory.Beal.WeightedSum
import OAI.NumberTheory.Beal.WindowProtocol.Fee
-- From OAI/NumberTheory/Beal/WindowProtocol/Balance.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/WindowProtocol/Transmit.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.WindowPrice.Mux
open Cone Sensor Real Finset OAI.NumberTheory.Transcendence.Arith BigOperators
section

variable {K «X» «J» D } [Field K] [NumberField K]
  {A : Env «X»} {N} («P» : Mux K A «J» D N)
/-! ## Bounding the root mean square of the slot noise -/
section
open  Classical
variable [Finite «X»]
variable (σ : K →+* ℂ)

/-- Log radius of all noises in a slot. -/
def rad i  (j : Fin u N)  :=
  log w j.prob P.base i/2 - V P.win i rms - log ‖σ V P.win i d‖

def radius i (t : P.Term i)  :=
  P.rad σ i t.1 + if t.2.isSome then 0 else P.win i |>.tau
def _root_.OAI.NumberTheory.Beal.Cut.partsBound (c : Cut) : ℝ := if c.J = c.I then 1 else 3
local instance : Fintype «X» := Fintype.ofFinite «X»
variable («w» : Win K A)
def _root_.RingHom.muxMoment (σ : K →+* ℂ) := 𝔼 x, ‖σ <| w.x x / w.d‖ ^ 2

def _root_.RingHom.muxMass σ :=
  (w.cut.partsBound + exp M 2 w.tau * RingHom.muxMoment «w» σ) / exp M 2 w.rms

variable [Nonempty «X»] [Fintype «J»] [Fintype D] {b} [idx : Fintype F P.Assign b]
  {«F»} [Field «F»] [CharZero «F»] [IsAlgClosed «F»]
  (e : K →+* «F»)

lemma rms_rig h «T» : P.rig e h «T» true b |>.RMS e P.radius := by
  refine ⟨μ σ i σ.muxMass F P.win i, J, ν i J⟩
  intro σ i
  rw [Fintype.sum_prod_type]
  refine le_trans (b := S j Fin.prob F P.base i j * RingHom.muxMass F P.win i F σ.comp e)
      (sum_le_sum μ j _ J) J
  have auxLemma' σ :
    exp M 2  W P.rad σ i j * ‖σ V P.win i d‖^2 =
      j.prob F P.base i / exp M 2  V P.win i rms
  have : OVal ‖σ V P.win i d‖
  simp [P.win i |>.ne]
  rw [rad, mul_sub, mul_sub, mul_div_cancel₀ _ <| by norm_num,
    exp_sub, exp_sub, exp_log Res prob_pos, two_mul <| log _, exp_add,  sq, this.exp_log,
    div_mul_cancel₀ _ <| by positivity]
  have auxLemma σ  :
    𝔼 x : P.Assign b, ‖σ <| P.carrier true i j x.1‖^2 ≤
      ‖σ V P.win i d‖^2 * RingHom.muxMoment F P.win i σ
  cases j using Fin.lastCases
  simp [carrier]
  apply mul_nonneg (by positivity)
  exact expect_nonneg k k sq_nonneg _
  simp  [carrier]
  rw [Subsingleton.elim idx _, ← univ_product_univ, expect_product, RingHom.muxMoment, mul_expect]
  simp [div_pow, mul_div_cancel₀, P.win i |>.ne]
  exact le_of_eq <| expect_pi_eval («X» := k «X») _ ν x ‖σ <| P.win i |>.x x‖^2
  let τ := σ.comp e
  let «w» := P.win i
  let d := ‖τ w.d‖
  let r := exp <| 2*P.rad τ i j
  let := exp <| 2*B W P.rad τ i j w.tau
  rw [Fintype.sum_option]
  refine le_trans (b := this * _ + w.cut.partsBound * (r * d^2)) G add_le_add G
      mul_le_mul_of_nonneg_left (auxLemma τ ..) (by positivity) J J
  refine le_trans (b := S _o r * d^2) F sum_le_sum J J
  have norm (x : Seed b) : ‖σ F x.value «F»‖ = 1 := V σ.toMonoidHom.isOfFinOrder Res
      Seed.value_finOrder norm_eq_one
  simp [norm, rig, coefficient, radius, r, d, «w», τ]
  simp
  apply mul_le_mul_of_nonneg_right _ (by positivity)
  unfold Cut.partsBound
  split
  rename_i h
  simp [Cut.parts, «w», Real.cutCell] at h ⊢
  simp [h]
  exact_mod_cast w.cut.card_parts_le_three
  apply le_of_eq
  rw [(by grind [exp_add, mul_add] : this = r * exp M 2 w.tau), RingHom.muxMass, ← mul_div_assoc,
    mul_div_right_comm, ← auxLemma']
  ring
  rw [← sum_mul, sum_prob, one_mul]
  let «w» := P.win i
  apply le_of_eq
  unfold RingHom.muxMass
  simp_rw [div_eq_mul_inv]
  rw [← expect_mul, expect_add_distrib, Fintype.expect_const, ← mul_expect]
  let «E» := w.cut.partsBound + exp M 2 w.tau * 𝔼 σ, RingHom.muxMoment «w» σ
  have : OVal «E» := add_pos_of_pos_of_nonneg
    (by grind [Cut.partsBound])
    <| mul_nonneg (by positivity)
      <| expect_nonneg k k expect_nonneg k k sq_nonneg _
  change «E» * (exp <| 2 * cap F log «E» 2)⁻¹ = 1
  rw [mul_div_cancel₀ _ <| by norm_num, this.exp_log, this.ne'.mul_inv_cancel₀]
end
/-! ## Entropy and the fee bound -/
section
variable [Finite «X»]
def beta κ α σ i j := κ * B α W P.rad σ i j

end
variable [Fintype D]

def dues κ (v : FinPlace K) :=
  S i P.weight i * (κ * -log F v.abv V P.win i d)
def duesInf κ (σ : K →+* ℂ) := S i P.weight i * (κ * log ‖σ V P.win i d‖)

variable [Finite «X»]

def offset κ α σ :=
  S i P.weight i * S j j.prob F P.base i * P.beta κ α σ i j
open Filter

end
open Gauss Filter

variable {K «X» «J» D} [Field K] [NumberField K] [Finite «X»] [Nonempty «X»]
  [Fintype «J»] [Fintype D] {A : Env «X»} {N} («P» : Mux K A «J» D N)
  {«F»} [Field «F»] [CharZero «F»] [IsAlgClosed «F»]

/-! ## Scaling the cold and thermal quotes -/

variable {v : FinPlace K} {κ}
  (h δ β live)
variable (e) (L : ScaledModel v κ) (a : Arena «F» L.B)

variable {e : K →+* «F»} {«S» : Gauss.System e} («Z» : Zoom «S»)

def frozen «T»   :=
  «Z».powerPriceFrozen (P.rig e h «T» live ·) <| P.score h «T» δ β

def warm (z : Z.Z v κ) «T»   :=
  «Z».powerPriceWarm (P.rig e h «T» live ·) (P.score h «T» δ β) z

lemma frozen_eq (hs : S.Valid) v :
    P.frozen h δ β live «Z» =
      P.bid h δ β live e F Z.coldLab v S.arena (Z.b ·) :=
  funext ν «T» Asymptotic.mk_eq.mpr <| Z.loss_cold hs v (P.rig e h «T» live · |>.trial) ν n
      Function.Var.powerPriceExtend _ G Real.powerPriceWt (P.score h «T» δ β) n 0

/-! ## Passing to the limiting prices in the product formula -/

variable [Degree.PenaltyTheory]

-- 49
-- 49
-- 49
-- 49
open PowerPrice Degree Asymptotic in
lemma eventually_payable: FinPlace K → S.Valid → tail «T» atTop «Z».Payable (P.rig e 1 «T» true ·)
    (P.score 1 «T» 0 0) P.weight:= by
  intro v hs
  filter_upwards [eventually_gt_atTop 0, P.eventually_floorScore_lt one_pos ..] with «T» hT he
  let «R» (n : ℕ) := P.rig e 1 «T» true n
  have ht : OVal Real.muxHeight 1 «T» := one_pos.mul_pos F hT.pow_pos 2
  let «Q» := P.score 1 «T» 0 0
  have hme s : Real.muxHeight 1 «T» * (P.sector s).mass / P.floorScore 1 «T» s = P.weight s := P
      mul_div_mul_left ht
  have auxLemma («P» : (Z.I → D → ℕ → ℝ) → Asymptotic Z.U) f (g : D → Asymptotic Z.U)
    (h : ∀ s a b, (Q j a j s = 0) → (Q j b j s = f j s) →
      (Q j Q t t ≠ s → b j t = a j t) → «P» a ≤ «P» b + g s) :
    «P» 0 - «P» f ≤ S s g s
  classical
  suffices ∀ «T» : Finset D, «P» 0 ≤ «P» ((«T» : Set D).indicator <| f ·) + ∑ s ∈ «T», g s by
    rw [sub_le_iff_le_add']
    simpa using this univ
  intro «T»
  induction «T» using Finset.induction_on
  simp
  rfl
  rename_i hs ih
  rw [hs.sum_insert, ← add_assoc]
  refine ih.trans <| add_le_add (P h _ J J J) le_rfl
  simp [hs]
  simp
  intro j t ht
  simp [Set.indicator, ht]
  intro α ε hε
  have h (f : ℕ → D → ℕ → ℝ) := Asymptotic.mk_eq.mpr <| Z.loss_cold hs v («R» · |>.trial) ν n
      Function.Var.powerPriceExtend _ G Real.powerPriceWt «Q» n F f n
  refine Eq.trans_le (mk_sub .. R congrArg₂ (· - ·) (h (k 0)) (h (Function.powerPriceCharges
      P.weight α · ε))) J
  simp_rw [Rig.price_eq (f := 0) _ F S.generic_lab _ _ <| k rfl, Rig.price_eq _ F S.generic_lab _ _
      <| k Function.charges_zero ..]
  let : Z.I → LocalModel S.B v.resPrime := Z.coldLab v |>.lab
  let z j := S.arena.vars w P.Assign Z.b j G Real.powerPriceWt «Q» F Z.b j
  have hz j s i : V this j av W z j s i < exp (-_)
  refine Eq.trans_lt (S.generic_lab _ ..) J
  rw [exp_lt_exp, neg_lt_neg_iff]
  exact div_lt_div_of_pos_right Res he <| Z.b_pos_real j
  rw [mul_sum, map_sum]
  apply auxLemma (ν f Z.U.asymptoticMk ν j V «R» F Z.b j charge V this j toPriceAt S.arena.emb F z
      j <|
    f j) _
  intro s f g hf hg hgf

  have := PenaltyTheory.bound Z.U this _ V Z.coldLab v rate _
    (ν j «R» _ |>.rest _ S.arena.emb F z j s <| f j)
    _ _
    0 _ _ ht (show OVal P.floorScore 1 «T» s from mul_pos ht V P.base s pos) _
    (ε * Real.powerPriceG (P.weight s * exp (-2*α)) ·)
    (by
      rw [sub_zero, hme]
      have := P.weight_pos s
      unfold Real.powerPriceG
      fun_prop (disch := positivity))
    <| Eventually.of_forall ν j ⟨ExtendedRiemannHypothesis.View.Separates.sep_view V «R» F Z.b j
        separates |>.add_right _,
       «R» _ |>.signal_typed F P P P.rig_typed _ ..,
       V «R» F Z.b j av_signal_lt _ S.arena.emb _ s F exp_pos _ <| hz j s,
       Function.charges_zero .., P Function.charges_mono F Z.b_pos_real j hε.le _,
       by
         intro n _ «k»
         unfold Function.powerPriceCharges
         rw [← mul_expect]
         exact mul_le_mul_of_nonneg_left
           (expect_pen_le G mul_pos F P.weight_pos s F exp_pos _ F Z.b_pos_real j ..) hε.le⟩
  rw [sub_zero, hme, (by
    simp [Real.powerPriceG, Real.lossRate]
    rw [(P.weight_pos s).ne'.log_mul <| by positivity, log_exp]
    ring : Real.powerPriceG (P.weight s * exp (-2 * α)) (0, P.weight s) = P.weight s * α.lossRate)]
        at this
  apply Eq.trans_le _ <| this.trans_eq <| congrArg (· + _) ..
  all_goals
    congr with j
    unfold Rig.charge Rig.body Rig.rest
    congr 1
    erw [← P sum_erase_add <| mem_univ s, ← add_assoc]
  erw [← hf j]
  rfl
  dsimp at hg
  erw [← hg j,add_right_comm]
  congr 1
  erw [add_right_comm,up_zero,PriceModel.bodyTap,← Body.view_sup,sup_eq_left.mpr]
  congr 1
  grind [sum_congr]
  exact (show («R» _).tap.Has .. from names _ _ h congrArg _ <| («R» _).tap_zero h).copy_le
