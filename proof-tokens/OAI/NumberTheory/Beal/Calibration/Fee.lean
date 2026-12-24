import OAI.M151
import OAI.NumberTheory.Beal.Rate.Tactic
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal
open WindowPrice Spectral Real
open scoped Classical
theorem WindowPrice.psi_mono_Ioo : MonotoneOn Real.windowPricePsi <| Set.Ioo 0 1 := by
  have h x (hx : x ∈ Set.Ioo 0 1) : HasDerivAt Real.windowPricePsi (-x.log / C 1 x^2 / 2) x
  have h1  := sub_pos.mpr hx.2
  have «X» := hasDerivAt_id' x
  have := X.const_sub 1
  convert! V V V this.log h1.ne' const_sub _ sub G V X.mul F X.log hx.1.ne' div this h1.ne'
      div_const 2 using 1
  grind [Pi.mul_apply]
  apply monotoneOn_of_hasDerivWithinAt_nonneg Res convex_Ioo
  exact μ x hx h x hx |>.continuousAt.continuousWithinAt
  exact μ x hx X h x hx.interior_subset hasDerivWithinAt
  intro x hx
  let mk a b := hx.interior_subset
  have := neg_nonneg.mpr F a.le.log_nonpos b.le
  positivity

namespace Angle
variable (a : Angle) (D)
theorem leaf_width_crude : V a.leaf D width ≤ 3 / D.lo := by
  let := a.leaf D
  calc
    _ ≤ 1 / this.lo := sub_le_self _ <| one_div_nonneg.mpr this.hi_pos.le
    _ ≤ _ := by
      rw [this.pos.div_le_div_iff₀ D.pos, leaf_lo]
      nlinarith [a.small, D.pos]

theorem leaf_width_sub : V a.leaf D width - 2 * D.width ∈ Set.Icc 0 cap M 6 a.η D.lo := by
  have := D.pos
  have := D.hi_pos
  have := a.pos
  have : OVal 1-a.η
  linarith [a.small]
  rw [show V a.leaf D width - 2 * D.width =
      2/C 1 a.η * a.η / D.lo + 2/B 1 a.η * a.η / D.hi by
        rw [Band.width, Band.width, leaf_lo, leaf_hi]; grind]
  constructor
  positivity
  calc
    _ ≤ 3 * a.η / D.lo + 3 * a.η / D.lo := by
      gcongr
      all_goals first | exact D.lt.le | field_simp; linarith [a.small]
    _ = _ := by ring
end Angle

namespace Calibration.State.Regular
variable {K} [Field K] [NumberField K] {s : Input K} {q A}
  [Fintype A] {«S» : State s q A} {g ε} (hr : S.Regular g ε)
include hr
theorem fee_marker i z : z.band.len = s.band.len → S.κ * (S.P.marker i z S.top).«fee» ≤
      S.P.angle.ω * q *
        M M 2 M S.κ V S.P.angle.leaf z.band width B V S.P.leaf i width
            (OAI.NumberTheory.ABC.logRootDiscriminant K / 2 + s.band.spectralTheta + ε):= by
  have auxLemma D :
    Band.spectralTheta D = Real.windowPricePsi cap D.lo D.hi - log M M 2 π F exp 1 / 2
  unfold Band.spectralTheta Real.windowPricePsi
  set q := D.hi / D.lo
  have h : 1 < q := D.pos.one_lt_div.mpr D.lt
  have := sub_pos.mpr h
  rw [← show q⁻¹ = D.lo / D.hi from inv_div .., show 1-q⁻¹ = C q 1/q
      by field_simp, this.ne'.log_div F zero_lt_one.trans h, log_inv]
  grind
  intro hlen
  let D := S.P.angle.leaf z.band
  rw [auxLemma]
  have hk := S.κ_pos
  have := S.P.angle.omega_pos
  have := D.width_pos
  apply mul_le_mul_of_nonneg_left (S.P.fee_marker_le i z S.top <| hr.shaped i) hk.le |>.trans
  linear_combination S.κ * 2 * S.P.angle.ω * q * D.width * (by
    have m (I : Band) : I.lo / I.hi ∈ Set.Ioo _ 1 :=
      mk F I.pos.div_pos I.hi_pos I.hi_pos.div_lt_one.mpr I.lt
    apply psi_mono_Ioo w m S.P.angle.leaf z.band <| m s.band
    simpa   using
      one_div_le_one_div_of_le F exp_pos _ F exp_le_exp.mpr w hlen.ge.trans S.P.angle.leaf_len_ge
          z.band: Real.windowPricePsi ..
          ≤ Real.windowPricePsi ..)

variable [Nonempty A]

end Calibration.State.Regular
end OAI.NumberTheory.Beal

namespace OAI.NumberTheory.Beal.Calibration.State
open  Spectral Real  Filter
variable {K} [Field K] [NumberField K] (s : Input K)
theorem _root_.OAI.NumberTheory.Beal.Spectral.Input.eventually_old_fee :
    tail g atTop ∀ {q A } [Fintype A] [Nonempty A]
      («S» : State s q A) {ε }, S.Regular g ε → ε ≤ 1 →
        S.κ * S.oldMarks.fee / S.denom ≤ g.r (-10000000) := by
  filter_upwards [Rate.big_n F Fintype.card s.m.calibrationLetter,
    Rate.big_r <| OAI.NumberTheory.ABC.logRootDiscriminant K, Rate.big_r s.band.spectralTheta] with
    g hcard hdisc htheta q A _ _ «S» ε hr hε
  classical
  refine le_trans (b := S.h * M F Fintype.card s.m.calibrationLetter M M 2 cap 3 w exp g.r 49000 G
      max 0 B F g.r
          510000
          (OAI.NumberTheory.ABC.logRootDiscriminant K / 2 + s.band.spectralTheta + ε)) J J
  · rw [hr.denom_pos.div_le_iff₀', h, Finset.expect_mul, ← S.sum_eq_denom, S.oldMarks_eq_sum]
    simp only [map_sum, Finset.mul_sum]
    apply Finset.sum_le_sum
    intro x _
    calc
      _ ≤ S _ S _ S.P.angle.ω * q * M M 2 cap 3 w exp g.r 49000 G max 0 B F g.r 510000
          (OAI.NumberTheory.ABC.logRootDiscriminant K / 2 + s.band.spectralTheta + ε):= by
        refine Finset.sum_le_sum μ z _ Finset.sum_le_sum μ i _ hr.fee_marker _ z W hr.len x z
            Multiset.coe_mem |>.trans J
        have := S.P.angle.omega_pos
        apply mul_le_mul_of_nonneg_left _ <| by positivity
        have hk := S.κ_pos
        have := S.P.angle.leaf z.1.band |>.width_pos
        apply P mul_le_mul_of_nonneg (by positivity) Res le_max_left
        apply mul_le_mul_of_nonneg_left _ <| by norm_num
        apply mul_le_mul_of_nonneg_left F S.P.angle.leaf_width_crude _ hk.le |>.trans
        rw [← mul_div_assoc, mul_comm S.κ, ← div_div_eq_mul_div]
        apply div_le_div_of_nonneg_left _ F exp_pos _ (hr.freq x z Multiset.coe_mem).1
        norm_num
        exact le_max_of_le_right <| add_le_add F hr.width_le _ le_rfl
      _ = _ := by
        simp
        linarith
  have : g.r _ ≤ exp F g.r 49000 := g.r_le_exp <| by rates
  rates [S.h_nonneg, hr.h_le]

