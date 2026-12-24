import OAI.NumberTheory.Beal.JetBounds.MarkerReadings
import OAI.NumberTheory.Beal.Packet.Bounds
import OAI.NumberTheory.Beal.ProbeCalculus.TapMatrix
import OAI.NumberTheory.Beal.ProbeCalculus.Tuples
import OAI.NumberTheory.Beal.SpectralBound.GlobalEstimate
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
/-!
Real-valued cost increments, for ease of adding up deterministic bounds.
See `OAI.NumberTheory.Beal.WindowPrice.Standard`.
-/

namespace OAI.NumberTheory.Beal.SpectralBound
section
open ProbeCalculus WindowPrice Cone  Profile
variable {ι «u»} {L : Series «u»}
  {«X» : ι → Type} [Finite.Each «X»] [Nonempty.Each «X»] {A : Env.Each «X»}
def Afford («R» «B» : Read L A) d   := R.UB «B» F «u».asymptoticConst d

namespace Afford
variable {«R» R' «B» B' : Read L A} {d d'}
section
variable (h : Afford «R» «B» d)
include h
def weaken (hle : d ≤ d') :=
  Read.UB.weaken h <| Asymptotic.const_le.mpr hle
theorem trans : Afford «B» B' d' → Afford «R» B' (d+d') := by
  grind [Afford,  Read.UB.trans]

theorem attach : Afford («R» ⊔ «B») «B» d :=
  by
  apply V h.sup_right «B» mono le_rfl
  simp
end

variable {«J»} [Fintype «J»] {f : «J» → Read L A}
theorem sum {c : «J» → ℝ} (h : Q j Afford F f j «B» <| c j) :
    Afford F Finset.univ.sup f «B» S j c j := by
  rw [Afford, map_sum]
  apply (Read.ub_finset_sup (by tauto)).mono le_rfl
  simp

variable {Y : ι → Type} [Finite.Each Y] [AddCommGroup.Each Y]
    {I g}

end Afford
end

open Calibration Spectral ProbeCalculus WindowPrice Cone
  NumberField OAI.NumberTheory.Transcendence.Arith
variable {K} [Field K] [NumberField K] {s : Input K} {q A} [Fintype A]
  {«S» : State s q A} {v : FinPlace K}
section

open Matrix
variable {κ} {L : ScaledModel v κ} {«W» : World L.series}
section
variable («W» )
def Tapped c d m  {«J» : Type}
    (x : W.Val k «J» → 𝓞 K)  := Q i W.HasTapMod c d m μ n «w» x n «w» i
def Flagged (z : Scene s) c d
    (x : W.Val k s.m.calibrationCoord → 𝓞 K)  :=
  Q i W.HasTapMod c (d + s.flagH z.U z.t v i) 0 μ n «w» (s.cipherFlag v *ᵥ x n «w») i
end

variable {z c d} {m : ℕ}
section
variable {x y : W.Val (s.m.calibrationCoord → 𝓞 K)}

theorem Flagged.left : Flagged «W» z c d (x+y) → Flagged «W» z c d y → Flagged «W» z c d x := by
  intro h hy
  rw [← add_sub_cancel_right x y]
  intro i
  simp only [Pi.sub_apply, mulVec_sub]
  exact h i |>.sub <| hy i

theorem flagged_of_at (ht : W.Typed c.I x) (hf : W.At 0 x)
    {H } : W.At H.coneUp x → d + z.U ≤ H → Flagged «W» z c d x := by
  intro ha hle i
  let := ν p (s.cipherFlag v *ᵥ p) i
  apply World.At.hasTapMod_of_at F ht.map _ F hf.map _ <| ha.map k this
  intro _ _
  simpa using! add_le_add_right (s.mix_h_mem v F sub_nonneg.mpr F z.flag_lt v F z.flag_add_lt v F
      .inl i).2 d R hle
end

variable {«J» : Type}
/-- Coordinatewise reduction. -/
def _root_.Nat.spectralBoundResidue m : («J» → 𝓞 K) →+ «J» → ModO K m where
  toFun x i := m.modO F x i
  map_zero' := funext <| by simp
  map_add' _ _ := funext <| by simp

variable [NeZero m]
variable {x y hk}
end

namespace Eval
variable {L : ScaledModel v S.κ} {«W» : World L.series}
  {x y : W.Val S.P.Assign} {z : Scene s} {m H}

section
variable («W» j ) (x : W.Val S.P.Assign)
def _root_.OAI.NumberTheory.Beal.ProbeCalculus.World.evalX :
    W.Val k s.m.calibrationCoord → 𝓞 K := μ n «w» S.X j <| x n «w»
def _root_.OAI.NumberTheory.Beal.ProbeCalculus.World.evalZ :
    W.Val k s.m.calibrationCoord → 𝓞 K := μ n «w» S.Z j <| x n «w»
end

open Calibration.State (archive flagTest mixTest)
theorem sees_archive :
    W.Sees F S.archive.read L x ↔
      W.Sees F S.oldMarks.read L x ∧
      (Q j Tapped «W» S.P.angle.cut F S.d j.1 0 G «W».evalX j x) ∧
      Q j Tapped «W» S.P.angle.cut F S.d j.1 0 G «W».evalZ j x := by
  rw [archive, Test.read_add, World.sees_sup, State.sees_taps]
  apply and_congr_right
  intro hx
  rw [and_iff_right hx.assigns, ← forall_and]
  refine forall_congr' ν j Sum.forall.trans J
  simp only [State.resp, Act.idle, Matrix.one_mulVec]
  simp only [Act.idle, add_zero]
  rfl

/-- Current markers give feeds on primed X packets. Works also at any
changed depth (used in neutral substitution). -/
theorem _root_.Prod.feeds_scaled {r t } (h : W.Sees (S.newMarks.scale r |>.read L) x)
    j (le : 4*t ≤ r*S.top) τ :
    L.Feeds «W» S.P.angle.cut ⟨τ,S.band⟩ t
      μ n «w» S.X j G x n «w» <| .inl <| s.slot τ := by
  simp  [State.newMarks_eq_sum,
    World.sees_finset_sup, Packet.sees_marker] at h
  apply ScaledModel.Feeds.pointwise_sum
  intro a _
  exact S.P.feeds_out x _ le
    (by simp_all) _ |>.smul _

end Eval

namespace Eval
open Real
variable {L : ScaledModel v S.κ} {«W» : World L.series}
  {x z} {m : ℕ} [NeZero m] {H}

/-- Probe on reduced coordinate tuples, on the middle sector. -/
abbrev _root_.OAI.NumberTheory.Beal.ScaledModel.Middle (L : ScaledModel v S.κ) (m : ℕ) [NeZero m] :=
  Probe L.series S.P.angle.mid k s.m.calibrationCoord → ModO K m
variable («Q» : L.Middle m)
def _root_.Function.peek (f : S.P.Assign → s.m.calibrationCoord → 𝓞 K) : Read L.series k S.P.env :=
  X Q.focus S.P.angle.all 0 read μ _ x m.spectralBoundResidue F f x

theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.World.Assigns.sees_peek_tap (hx : W.Assigns
    S.P.env x) f :
    W.Sees G Function.peek T H.coneUp.probeTap F L.Middle m f x ↔
      Tapped «W» S.P.angle.cut H m μ n «w» f <| x n «w» := by
  rw [Function.peek, Filter.Eventually.worldSees_read (.of_forall k S.P.typed _), and_iff_right hx]
  erw [S.P.angle.cut.le.has_mask_pi (b := H.coneUp) (a := 0)]
  symm
  exact forall_congr' ν i World.hasTapMod_iff_mod
    (hx.typed (.of_forall k S.P.typed f) |>.map μ _ a a i) <| hx.zero.map μ _ a f a i

def _root_.OAI.NumberTheory.Beal.Calibration.State.evalAllowance («S» : State s q A) (m : ℕ) d H :=
  ∑ _ : s.m.calibrationCoord,
    S.P.angle.ω * M C H d (Module.finrank ℚ K * log m)

theorem peek_upgrade (hle : «Q» ≤ H.coneUp.probeTap) {d gain }
    (hc : L.U.asymptoticConst gain ≤ Q.cap d.coneUp) f :
    Afford F f.peek T H.coneUp.probeTap F L.Middle m G Function.peek «Q» f <| «S».evalAllowance m d
        H - gain := by
  have  :
    ((H.coneUp.probeTap : L.Middle m)).«cap» d.coneUp = L.U.asymptoticConst W «S».evalAllowance m d
        H
  simp only [Probe.cap, Probe.len_tap, Asymptotic.mk_const, ← map_sub, Nat.card_fun, ModO.card,
      Nat.cast_pow, log_pow, Sector.dot_up, Angle.mass_mid, Nat.card_eq_fintype_card,
      State.evalAllowance, Finset.sum_const]
  grind
  apply Filter.Eventually.probeRead_ub (.of_forall k S.P.typed _) .. |>.weaken
  rw [P Probe.defect_focus _ S.P.angle.mid_le, hle.probeDefect_of_ge]
  unfold Probe.cap at *
  grind

abbrev _root_.OAI.NumberTheory.Beal.SpectralBound.Scene.Doors (z : Scene s) (L : ScaledModel v S.κ)
    (m : ℕ) [NeZero m] :=
  ∀ j : A × q.Fin, L.FlagOverlap S.κ_pos s S.P.angle.cut F S.d j.1 z.t z.U F z.loss v m

variable («P» : Scene.Doors z L m)
/-- Archive plus overlap probes on Z. -/
def _root_.OAI.NumberTheory.Beal.SpectralBound.Scene.Doors.reserveReading  :=
  S.archive.read L ⊔ Finset.univ.sup ν j Function.peek V «P» j probe <| S.Z j
theorem _root_.OAI.NumberTheory.Beal.SpectralBound.Scene.Doors.archive_le_reserveReading :
    S.archive.read L ≤ «P».reserveReading := le_sup_left

end Eval

open Eval
variable (L : ScaledModel v S.κ) {z m H}

