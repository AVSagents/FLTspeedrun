import OAI.NumberTheory.Beal.Packet
import OAI.NumberTheory.Beal.WindowPrice.Standard
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal.Packet
open  OAI.NumberTheory.Transcendence.Arith Cone ProbeCalculus WindowPrice
variable {K} [Field K] [NumberField K] {q A} [Fintype A]
section
variable {v : FinPlace K} {κ} {L : ScaledModel v κ} {«W» : World L.series}
  («P» : Packet K q A) {x a s «u» h m}

theorem sees_taps {«B» h } :
    W.Sees (P.taps «B» h m |>.read L) x ↔ W.Assigns P.env x ∧
      Q a Q i W.HasTapMod P.angle.cut F h a m μ «k» «w» P.row F «B» a i <| x «k» «w» := by
  simp +contextual [taps, Test.read_sum, World.sees_finset_sup, tap, Test.read_tap, Tap.sees_read,
      rowTap]

variable {slots }
theorem sees_markers_iff :
    W.Sees (P.markers slots h |>.read L) x ↔ W.Assigns (k P.env) x ∧
      Q a Local s F slots a W.Sees (P.marker a s h |>.read L) x := by
  rw [markers, Test.read_sum, World.sees_finset_sup]
  refine and_congr_right ν hx forall_congr' ν a J
  simp
  induction slots a using Multiset.induction_on <;> simp_all

/-- Recognizing the marker reading with zero lid slope. -/
theorem read_marker (L : ScaledModel v κ) a s h :
    (P.marker a s h).read L =
      Finset.univ.sup ν b Finset.univ.sup ν i P.markerWin a s b i |>.read L F P.angle.leaf s.band
          h 0:= by
  simp only [marker, Test.read_sum, Test.read_win, rfl.slope_one («w» := P.markerWin ..)]

theorem sees_marker :
    W.Sees (P.marker a s h |>.read L) x ↔ W.Assigns P.env x ∧
      Q b Q i L.RealizesProfile «W» w Sector.cutFull P.angle.side b G V P.angle.leaf s.band up 0 h μ
          «k» «w» s.σ⁻¹ • P.sig a b i G x «k» «w» := by
  rw [P.read_marker, World.sees_finset_sup]
  apply and_congr_right
  intro hx
  simp [World.sees_finset_sup, Win.sees_read, hx, Band.lid_zero]
  rfl

theorem sees_markers :
    W.Sees (P.markers slots h |>.read L) x ↔ W.Assigns (k P.env) x ∧
      Q a Local s F slots a Q b Q i L.RealizesProfile «W» w Sector.cutFull P.angle.side b
          (P.angle.leaf s.band |>.up 0 h)
        μ «k» «w» s.σ⁻¹ • P.sig a b i G x «k» «w» := by
  simp +contextual [P.sees_markers_iff, P.sees_marker]
end

variable {v : FinPlace K} {κ}
  («P» : Packet K q A) (L : ScaledModel v κ) [L.WindowLaws]
  (a s) {g h}

