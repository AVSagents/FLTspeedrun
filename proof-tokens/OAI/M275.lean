import OAI.M143
import OAI.NumberTheory.Beal.Calibration.PrimedEval
import OAI.NumberTheory.Beal.Packet.Bounds
import OAI.NumberTheory.Beal.ProbeCalculus.Residue
import OAI.NumberTheory.Beal.ProbeCalculus.ResidueBound
-- From OAI/NumberTheory/Beal/Calibration/TaperRamp.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/Calibration/TaperCollect.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/Calibration/TaperThermal.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Calibration.Taper
section
variable {q}

/-- Depth to try to reach for a leaf. -/
def _root_.Real.ramp (H : ℝ) (i : Fin q)  := H - H / q * i.val
variable (a : Angle) (H ) (i : Fin q)

/-- Depth received in output first jet. -/
def _root_.OAI.NumberTheory.Beal.Angle.top₁ := C 1 a.η / 2 * B H F H.ramp i

/-- Depth received in output second jet. -/
def _root_.OAI.NumberTheory.Beal.Angle.top₂ := C 1 a.η / 2 * Real.ramp H i
variable (a : Angle) (D : Band)

/-- Two-leaf charge at batch index i. -/
def _root_.OAI.NumberTheory.Beal.Angle.taperCharge e H «M»  (i : q.Fin)  :=
  e * 2 * V a.leaf D len * max C G Real.ramp H i «M» 0

/-- Two-jet rebate at index i (conservatively: subtract both layer capacities
through depth d, even if reporting a negative rebate). -/
def _root_.OAI.NumberTheory.Beal.Angle.taperRebate e H d  (i : q.Fin)  :=
  e * D.len * (a.top₁ H i + a.top₂ H i - 2 * d)

/-- Error bound for taper account. -/
def _root_.OAI.NumberTheory.Beal.Angle.waste e H «M»  (q : ℕ)  :=
  e * B M D.len (H / q / 2 + «M»^2 / H + 2 * a.η * H) M M 6 a.η H
variable {H}

theorem _root_.LT.lt.ramp_le (h : OVal H) (i : q.Fin) : Real.ramp H i ≤ H := by
  apply sub_le_self
  positivity

theorem _root_.OAI.NumberTheory.Beal.Angle.tops a (h : OVal H) (i : q.Fin) :
    Z a.top₂ H i ∧ a.top₂ H i ≤ a.top₁ H i ∧ Angle.top₁ a H i ≤ H := by
  have : Z Real.ramp H i
  rw [Real.ramp, sub_nonneg]
  have := i.pos
  field_simp
  gcongr
  omega
  have := h.ramp_le i
  have := a.small
  have := a.pos
  unfold Angle.top₁ Angle.top₂
  constructor <;> [nlinarith;constructor <;> nlinarith]
variable {i j «k» : q.Fin}

def _root_.Real.quad (H «M» z : ℝ)  := z * C H z / 2 + max C «M» z 0 ^ 2

end
open ProbeCalculus Cone
section

variable {ι «u» L}
  {«X» : ι → Type} [Finite.Each «X»] [Nonempty.Each «X»] {A : Env.Each «X»}
  {«J»} {«R» : «J» → Read L A} {e : «J» → ℝ} {«T»}

theorem collect' {s : Finset «J»} (h : Local j s V «R» j UB «T» w «u».asymptoticConst e j) :
    s.sup «R» |>.UB «T» <| Ultrafilter.asymptoticConst «u» <| s.sum e := by
  simpa  using Read.ub_finset_sup h |>.mono le_rfl <| Finset.sup_le k k le_rfl
variable [Fintype «J»]

/-- Buy all requests, putting one of them last to claim a rebate. -/
theorem last_rebate {b } j (h : Q i V «R» i UB «T» w «u».asymptoticConst e i)
    (h' : Q «S» «T» ≤ «S» → (∀ i ≠ j , «R» i ≤ «S») →
      V «R» j UB «S» F «u».asymptoticConst C F e j b) :
    Finset.univ.sup «R» |>.UB «T» <| Ultrafilter.asymptoticConst «u» <| S i e i - b := by
  classical
  let := Finset.univ.erase j
  rw [show Finset.univ = insert j this by grind,
    Finset.sup_insert, Finset.sum_insert <| by grind, add_sub_right_comm, map_add]
  apply X V (h' _ le_sup_left μ i hi le_sup_of_le_right <| Finset.le_sup <| by
     grind).sup_right _ mono le_rfl F le_rfl.sup_le le_sup_right trans
  simpa  using (collect'  μ i _ h i).sup_left «T»
end
open NumberField Filter OAI.NumberTheory.Transcendence.Arith Spectral
variable {K : Type} [Field K] [NumberField K]

structure Aux (s : Input K) (v : FinPlace K) y  where
  unram : v.abv F discr K = 1
  simple : s.band.hi ≤ v.resPrime.val * s.band.lo
  large : s.band.hi ≤ Real.log v.resPrime.val
  unit : v.abv F s.x y = 1

section
variable {v : FinPlace K} {κ} {L : ScaledModel v κ} {«W» : World L.series}
  {q a D H N} [NeZero N] («J» : L.TaperPack a D H N)
variable (i : Fin q)

/-- The taper jet in slot τ at batch coordinate i. -/
def _root_.OAI.NumberTheory.Beal.ScaledModel.TaperPack.taperPiece τ := J.jet τ G a.top₁ H i G
    a.top₂ H i

/-- Combine all slots and add floor d. -/
def _root_.OAI.NumberTheory.Beal.ScaledModel.TaperPack.crop d :=
  Finset.univ.sup' Finset.univ_nonempty F «J».taperPiece i ⊔ Transcendence.Tensor.Plane.probeTap F
      Real.coneUp d

theorem _root_.OAI.NumberTheory.Beal.ScaledModel.TaperPack.piece_le (h : OVal H) (i : q.Fin) τ :
    «J».taperPiece i τ ≤ H.coneUp.probeTap := by
  let receipt h₁ h₂ h₃ := a.tops h i
  exact J.ceil τ h₁ h₂ h₃ R Probe.tap_mono <| by simp_all
variable {d}

variable {x}

end
open WindowPrice BigOperators

variable {s : Input K} {q A } [Fintype A]
  («S» : State s q A)
section
variable {v : FinPlace K} {κ} (L : ScaledModel v κ)
open  Matrix

/-- Packet carrying slot τ at index x. -/
def _root_.OAI.NumberTheory.Beal.Spectral.Input.taperPacket (s : Input K) : A → Gal(K/ℚ) → A ×
    s.m.calibrationLetter := μ x τ (x, .inl w .inl s.slot τ)
variable (j : A × q.Fin) (τ b )

/-- Signal after transformation at the gate input. -/
def signal (z : S.P.Assign)  :=
  let := s.taperPacket j.1 τ
  (S.P.stage.M *ᵥ V S.P.leaf this sig G z this b) j.2

def _root_.OAI.NumberTheory.Beal.Calibration.State.tintWin :=
  Win.marker _ (ν z τ⁻¹ • signal ..) F X S.P.typed_proj G s.taperPacket j.1 τ b post ν x τ⁻¹ •
      (S.P.stage.M *ᵥ V S.P.leaf _ sig x) j.2

/-- Read all transformed leaves through the ramp. -/
def _root_.OAI.NumberTheory.Beal.Calibration.State.taperTint H   :=
  Finset.univ.sup ν j Finset.univ.sup ν τ Finset.univ.sup ν b «S».tintWin j τ b |>.read L F
      S.P.angle.leaf S.band G Real.ramp H j.2 0

variable {L «W» z}
  (L) [L.WindowLaws]

end
section
variable {v : FinPlace K} {κ } {L : ScaledModel v κ}
  {H N } [NeZero N] («J» : L.TaperPack S.P.angle S.band H N)

variable {«W» : World L.series} {z}
  (h : OVal H) (hδ : T v.resPrime.val F 𝓞 K ∣ S.P.stage.δ)
  (ht : W.Sees G «S».taperTint L H z)
include h hδ ht

/-- The reserve row to fill in last. -/
def _root_.OAI.NumberTheory.Beal.Spectral.Input.endpoint (s : Input K) (y : Fin 2) :
    s.m.calibrationLetter := .inl <| .inr y
variable {U t}

/-- The endpoint response gets all taper jets. -/
theorem _root_.OAI.NumberTheory.Beal.Calibration.State.harvest j {y } (hv : Aux s v y) {d }
    (floor : W.HasTapMod S.P.angle.cut d 0 μ n «w» S.resp G s.actPure U t j G z n «w» F s.endpoint
        y)
    (reserve : ∀ i ≠ s.endpoint y ,
      W.HasTapMod S.P.angle.cut H N μ n «w» S.resp G s.actPure U t j G z n «w» i) :
    W.HasResidue G X «J».crop j.2 d focus S.P.angle.all 0 μ n «w» S.resp G s.actPure U t j G z n
        «w» F s.endpoint y := by
  simp  [S.resp_pure, Input.endpoint] at floor ⊢

  rw [World.HasResidue, ScaledModel.TaperPack.crop, P Probe.focus_sup _ S.P.angle.mid_le,
    Finset.apply_sup'_eq_sup'_comp _ (Probe.focus · ..) μ «P» «Q» «P».focus_sup «Q» 0
        S.P.angle.mid_le,
    World.has_sup, World.has_sup']
  refine mk J F floor.hasResidue_exact le_rfl
  intro τ _
  let localVal := s.slot τ
  let receipt ha hb hc := S.P.angle.tops h j.2
  unfold ScaledModel.TaperPack.taperPiece
  dsimp
  rw [← J.unit τ G s.L localVal y (by
    rw [s.slot_eq]
    simpa using hv.unit) ha hb hc, ← P Probe.pull_focus _ S.P.angle.mid_le, World.has_pull]
  use World.has_tap.mpr mk F floor.typed.map _ floor.floor.map _
  let x i n «w» := S.X j G z n «w» i
  have: W.HasTapMod S.P.angle.cut H N μ n «w» S.X j G z n «w» F .inl localVal - s.L
      localVal y * S.X j G z n «w» F .inr y
  have := reserve w .inl .inl localVal <| by simp [Input.endpoint]
  simp  [S.resp_pure,  Input.cipherVal] at this
  refine this.add (by
    apply World.hasTapMod_pointwise_sum
    intro l hl
    have := reserve w .inl .inr l <| by grind [Input.endpoint]
    simp  [S.resp_pure] at this
    apply this.mul_left: W.HasTapMod S.P.angle.cut H N μ n «w» ∑ l ∈ Finset.univ.erase y,s.L
        localVal l * S.X ..) |>.congr
          <| .of_forall ν n funext ν «w» J
  simp
  have hx : W.HasResidue Res (ScaledModel.TaperPack.taperPiece «J» j.2
      τ).focus <| x _ - s.L .. • x _ :=
    this.hasResidue dvd_rfl W «J».piece_le h _ _
  have : W.HasResidue _ <| x _ :=
    (by
      have hp : ScaledModel.TaperPack.taperPiece .. |>.ScalarStable := (J.stable τ · ha hb hc)
      exact World.hasResidue_pointwise_sum μ x _ (by
          have leaf i b := by
            simp only [State.taperTint, World.sees_finset_sup, Win.sees_read, Band.lid_zero,
                Finset.mem_univ,
              forall_true_left] at ht
            exact ht.2 (x,i) |>.2 τ |>.2 b |>.2
          unfold Packet.out Stage.gate
          refine World.hasResidue_pointwise_sum μ i _ World.hasResidue_pointwise_sum μ l _ J
          have nn (i : q.Fin) : Z Real.ramp H i
          rw [Real.ramp, sub_nonneg]
          have := i.pos
          field_simp
          gcongr
          omega
          have send c := J.supply τ c G leaf i false G leaf l true ha hb hc F nn i F
              nn l
          split_ifs with he he'
          simpa using! send 1 F .inl (by
            have hf : H.ramp i + H.ramp l = H + H.ramp j.2
            simp [Real.ramp, ← he]
            ring
            rw [hf]
            use le_rfl
            apply mul_le_mul_of_nonneg_left _ <| by linarith [S.P.angle.small]
            apply le_min <;> linarith [h.ramp_le l,h.ramp_le i])
          refine send S.P.stage.δ F .inr mk hδ J
          have : OVal T q ℝ := Nat.cast_pos.mpr i.pos
          rw [Angle.top₂, (by
            have : i.val + l.val = T j.2.val ℝ + q
            exact_mod_cast he'
            grind [Real.ramp] : H.ramp i + H.ramp l = H.ramp j.2)]
          exact World.hasResidue_zero : W.HasResidue _
            μ n «w» S.P.out W Input.taperPacket s x τ j.2 <| z n «w») |>.smul F hp.focus
                S.P.angle.mid_le _ :
                W.HasResidue _ μ n «w» S.X j G z n «w» F .inl localVal)
  simpa [World.HasResidue] using! this.sub hx
end
variable {v H}

/-- Total normalized rebate minus charge, conservatively. -/
def _root_.OAI.NumberTheory.Beal.Calibration.State.taperGain H t   :=
  2 * Module.finrank ℚ K * s.band.len * (S.top - 𝔼 x, S.d x - t) -
    S.P.angle.waste s.band G Module.finrank ℚ K H S.top q

variable [Nonempty A]
  [IsGalois ℚ K] [JetAPI K] {y U t}

