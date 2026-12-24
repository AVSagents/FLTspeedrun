import OAI.NumberTheory.Beal.SpectralBound.Exchange
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.SpectralBound
open Calibration Spectral ProbeCalculus WindowPrice  Profile
  OAI.NumberTheory.Transcendence.Arith
  Classical BigOperators
variable {K } [Field K] [NumberField K] {s : Input K} {q A } [Fintype A]
  {«S» : State s q A} {v : FinPlace K}
namespace Cell
variable (L : ScaledModel v S.κ) (l : ℝ) (j : A × q.Fin) (b)
/-- One leaf window. -/
def _root_.OAI.NumberTheory.Beal.ScaledModel.cellWin : s.m.calibrationLetter → Slot K → Read
    L.series k S.P.env :=
  μ i o S.P.markerWin (j.1,i) o b j.2 |>.read L F S.P.angle.leaf o.band l 0
def _root_.OAI.NumberTheory.Beal.ScaledModel.cellLive  :=
  Finset.univ.sup ν τ L.cellWin l j b F .inl w .inl s.slot τ mk τ S.band

def full  :=
  (Finset.univ.sup fun o : S.old j.1 =>
    Finset.univ.sup (ScaledModel.cellWin L l j b · o)) ⊔ L.cellLive l j b

/-- Allowed capacity of each window after dividing by side mass. -/
def _root_.OAI.NumberTheory.Beal.Calibration.State.cellLimit («S» : State s q A) l := B s.band.len
    M 3 S.P.angle.η * l
structure Plan d (coupon : Slot K → ℝ)  where
  live_cost j b :
    Afford W L.cellLive l j b ⊥ <| S.P.angle.ω * (Module.finrank ℚ K * «S».cellLimit l - d)
  use_coupon j b o : o.band.len = s.band.len → E i Afford (L.cellWin l j b i o) W L.cellLive l j b
      <| S.P.angle.ω * («S».cellLimit l - coupon o)

theorem _root_.OAI.NumberTheory.Beal.ScaledModel.win_save [L.WindowLaws] (hl : Z l) i (o : Slot K)
    (hlen : o.band.len = s.band.len) {«B» g } (hg : Window 0 g) (hle : Q r OVal r → g r ≤
        V S.P.angle.leaf o.band up 0 l r)
    (hs : Q «W» Q x W.Sees «B» x →
      L.RealizesProfile «W» w Cone.Sector.cutFull S.P.angle.side b g
        (o.σ⁻¹ • μ n «w» S.P.sig (j.1,i) b j.2 <| x n «w»)) :
    Afford (L.cellWin l j b i o) «B» <| S.P.angle.ω * («S».cellLimit l - ∫ r, g r ∂logHaar) := by
  let «w» := S.P.markerWin (j.1,i) o b j.2
  let D := S.P.angle.leaf o.band
  rw [ScaledModel.cellWin, Win.read, Band.lid_zero]
  apply (w.glob_typed.probeRead_ub _ .. |>.mono le_rfl F Read.le_iff.mpr names «W» x hx
      w.glob_typed.worldSees_read.mpr mk hx.assigns
          (hs «W» x hx).has).weaken _
  change (L.view w.cut Shape.id 0 (D.up 0 l)).defect (L.view w.cut Shape.id 0 g) ≤ _
  rw [LE.le.probeDefect_of_ge <| L.view_mono hg.toRadial (D.window_up ..).toRadial hle,
    ← Probe.cap_zero, ← Probe.cap_zero, ScaledModel.view, ScaledModel.view, ← Cone.up_zero,
    P w.cut.le.cap_focus, P w.cut.le.cap_focus, ScaledModel.win_cap_up,
    ScaledModel.win_cap hg,  hl.max_eq_right, sub_zero, Nat.card_unique, Nat.cast_one, one_mul,
    ← map_sub, mul_assoc, mul_sub, Asymptotic.const_le]
  simp_rw [sub_zero]
  simp [«w», Packet.markerWin, Win.marker, Cone.Sector.cutFull, Angle.mass_side]
  gcongr
  exact S.P.angle.omega_pos.le
  apply mul_le_mul_of_nonneg_right _ hl
  grind [S.P.angle.leaf_len_le]

variable [L.WindowLaws]
theorem _root_.OAI.NumberTheory.Beal.ScaledModel.win_full (hl : Z l) i o (hlen : o.band.len =
    s.band.len) :
    Afford (L.cellWin l j b i o) ⊥ <| S.P.angle.ω * «S».cellLimit l := by
  apply Afford.weaken <| Win.read_ub_bot L _ hl le_rfl
  simp [Packet.markerWin, Win.marker, Cone.Sector.cutFull, Angle.mass_side]
  gcongr
  exact S.P.angle.omega_pos.le
  apply mul_le_mul_of_nonneg_right _ hl
  grind [S.P.angle.leaf_len_le]

namespace Plan
variable {L l z m H d coupon}
  (h : Plan L l d coupon) (hl : Z l) (hr : Ready z «S» m H)
include h hl hr

theorem bound [Nonempty A] :
    S.cost L.testPrice F «S».shallow l ≤
      «S».capAt l - 2*d - 2 * 𝔼 x, ∑ o : S.old x, coupon o := by
  rw [State.cost, (S.denom_pos hr.q_pos).div_le_iff₀', ← Asymptotic.const_le, L.const_testPrice]
  have ub := Afford.sum ν j Afford.sum ν b (by
    rw [mul_add]
    refine Afford.trans F Afford.attach J Res h.live_cost
    rw [← Multiset.card_coe, ← nsmul_eq_mul, ← Finset.card_univ, ← Finset.sum_const,
      ← Finset.sum_sub_distrib, Finset.mul_sum]
    exact Afford.sum ν o by
      have hlen := hr.len j.1 o.1 Multiset.coe_mem
      rw [mul_sub, mul_left_comm]
      let mk i hi := h.use_coupon j b o hlen
      have := Afford.sum (f := (L.cellWin l j b · o)) («B» := L.cellLive l j b) (c := (S.P.angle.ω
          * «S».cellLimit l - if · = i then S.P.angle.ω * coupon o else 0)) <| by
        intro t
        split
        rw [← mul_sub]
        grind
        simpa using! Read.UB.mono (L.win_full l j b hl t o hlen) le_rfl (show ⊥ ≤ L.cellLive l j b
            from
            bot_le)
      simpa using this : Afford (full L l j b) ⊥
      <| S.P.angle.ω * (Multiset.card F S.old j.1 * M w Fintype.card Nat.calibrationLetter s.m G
          State.cellLimit «S» l
        - ∑ o : S.old j.1, coupon o + _))
  refine (Read.UB.cost W Read.UB.mono ub (by
    rw [State.shallow, State.marks, S.oldMarks_eq_sum, S.newMarks_eq_sum]
    simp only [map_add, map_sum, Packet.scale_marker, (z.low_pos.trans_le
        hr.low_le).ne'.div_mul_cancel₀ _,
      Test.read_add, Test.read_sum, Packet.read_marker, sup_le_iff, Finset.sup_le_iff,
      Finset.mem_univ, forall_true_left]
    constructor
    intro x o i b «k»
    refine Finset.le_sup_of_le F Finset.mem_univ (x,«k») G Finset.le_sup_of_le F Finset.mem_univ b
        F le_sup_of_le_left G Finset.le_sup_of_le F Finset.mem_univ o w le_rfl.le_sup_of_le
        Finset.mem_univ i
    intro x τ b «k»
    refine Finset.le_sup_of_le F Finset.mem_univ (x,«k») G Finset.le_sup_of_le F Finset.mem_univ b
        F le_sup_of_le_right w le_rfl.le_sup_of_le Finset.mem_univ τ : X State.shallow «S» l read L
            ≤ Finset.univ.sup ..) le_rfl).trans J
  rw [Read.cost_bot, zero_add, Asymptotic.const_le]
  apply le_of_eq
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  rw [Fintype.card_bool, ← Finset.mul_sum,
    S.sum_j_denom ν x Multiset.card .. *
    M F Fintype.card s.m.calibrationLetter F «S».cellLimit l - ∑ o : S.old x, coupon o +
      (Module.finrank .. * State.cellLimit .. - d),
    Finset.expect_add_distrib, Finset.expect_sub_distrib,
    Finset.univ_nonempty.expect_const, ← Finset.expect_mul, ← State.h]
  unfold State.capAt State.cellLimit
  ring
end Plan
end Cell

open Cell
variable {z m } {H } [IsGalois ℚ K] (L : ScaledModel v S.κ) [L.WindowLaws]
section Far
variable [JetAPI K]

end Far

