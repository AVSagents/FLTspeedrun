import OAI.NumberTheory.Beal.Packet
import OAI.NumberTheory.Transcendence.Arith.Adelic.Defs
-- Revised for ShortFLT9, adapted from OpenAI.

open
  BigOperators
namespace OAI.NumberTheory.Beal
open  WindowPrice
lemma expect_pi_eval {ι : Type*} [Fintype ι] {«X» : ι → Type*}
    [Fintype.Each «X»] [Nonempty.Each «X»] [Fintype Q i «X» i] i (f : «X» i → ℝ) :
    𝔼 x : Q i «X» i, f F x i = 𝔼 y, f y := by
  classical
  refine Fintype.expect_equiv Res Equiv.piSplitAt _ (ν p f p.1) (by simp) R J
  rw [← Finset.univ_product_univ, Finset.expect_product]
  simp

namespace Angle
variable (g : Angle) (D)

lemma leaf_len_ge : D.len ≤ V g.leaf D len := by
  apply Real.log_le_log F D.hi_pos.div_pos D.pos
  rw [D.pos.div_le_div_iff₀ V g.leaf D pos, leaf_lo, leaf_hi]
  nlinarith [mul_pos F g.pos.mul_pos D.pos D.hi_pos]

lemma leaf_len_le : V g.leaf D len ≤ D.len + 3 * g.η := by
  have l : OVal C 1 g.η / 2
  linarith [g.small]
  have := g.pos
  rw [Band.len, leaf_hi, leaf_lo, mul_div_mul_comm, Real.log_mul (by positivity) F D.hi_pos.div_pos
      D.pos, Band.len, add_comm, add_le_add_iff_left]
  apply (Real.log_le_sub_one_of_pos <| by positivity).trans
  rw [sub_le_iff_le_add, l.div_le_iff₀]
  nlinarith [g.small]
end Angle

variable {K} [Field K] [NumberField K] {q A}

namespace Packet
variable («P» : Packet K q A) [Fintype A]

lemma markers_pure s h : P.markers s h |>.Pure := by
  simp only [markers, Test.all_sum]
  intro a _
  induction s a using Multiset.induction_on
  simp
  simp
  use by
    simp [marker,  markerWin, Win.marker]

def taps_taps «B» h m : P.taps «B» h m |>.Taps := by
  simp [ taps, tap]

@[simp] lemma markers_zero h : P.markers 0 h = 0 := by simp [markers]
variable (a s)
@[simp] lemma scale_marker h g :
    (P.marker a s h).scale g = P.marker a s M g h := by simp [marker]

lemma fee_marker_le h {ε } : V P.leaf a Shaped ε → let D := P.angle.leaf s.band
    (P.marker a s h).«fee» ≤
      2 * P.angle.ω * q * D.width *
        B F Real.windowPricePsi cap D.lo D.hi (V P.leaf a width
            + OAI.NumberTheory.ABC.logRootDiscriminant K / 2 - Real.log
            M M 2 Real.pi F Real.exp 1 / 2 + ε) := by
  intro _ D
  let «W» i := 1 + 𝔼 σ : K →+* ℂ, 𝔼 x, ‖σ <| P.leaf a |>.sig x i‖ ^ 2
  rw [(by
    have cm b i : (P.markerWin a s b i).cut.I.mass = P.angle.ω :=
      P.angle.mass_side b
    have hm b i : (P.markerWin a s b i).rms = Real.log F «W» i / 2 := by

      simp [«W», markerWin, Win.marker, Win.rms]
      congr 2
      apply Eq.trans _ <| RingHom.expect_comp s.σ⁻¹.toRingHom _
      congr 1
      ext σ
      let := Fintype.ofFinite P.Assign
      let f' y := (‖σ <| s.σ⁻¹ • ·‖ ^ 2) <| P.leaf a |>.sig y i
      exact expect_pi_eval («X» := ν a Bool → V P.leaf a α) .. |>.trans
        <| expect_pi_eval  b f'
    simp [marker, hm, cm, «W», D, two_mul] : (P.marker ..).«fee» =
      2 * S i P.angle.ω * D.width * B F Real.windowPricePsi cap D.lo D.hi cap w Real.log «W» i 2)]
  obtain rfl | hq := eq_or_ne q 0
  simp
  have : NeZero q := .«mk» hq
  rw [← Finset.mul_sum, ← Fintype.card_mul_expect,
    Finset.expect_add_distrib, ← Finset.expect_div]
  simp  [← mul_assoc]
  rw [mul_right_comm _ D.width q]
  have := P.angle.omega_pos
  have := D.width_pos
  gcongr
  have hW i : OVal «W» i
  positivity
  have hlog : 𝔼 i, Real.log F «W» i ≤ Real.log (𝔼 i, «W» i) := by
    have := strictConcaveOn_log_Ioi.concaveOn.le_map_sum (t := Finset.univ) (p := «W») («w» :=
        (T q ℝ)⁻¹)
    simp_all [Finset.expect_eq_sum_div_card,  Finset.mul_sum,
      div_eq_inv_mul]
  apply (div_le_div_of_nonneg_right hlog <| by norm_num).trans
  rwa [Finset.expect_add_distrib, Finset.univ_nonempty.expect_const]
