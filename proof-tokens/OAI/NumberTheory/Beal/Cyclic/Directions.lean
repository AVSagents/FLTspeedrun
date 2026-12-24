import OAI.NumberTheory.Beal.Cyclic.Gain
import OAI.NumberTheory.Beal.Jets.Peel
import OAI.NumberTheory.Beal.Spectral.Basic
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
/-!
Basic identities for fourth roots of unity.
-/

namespace OAI.NumberTheory.Beal.Cyclic.Shape
section
variable {K L} [Field K] [Field L]
lemma _root_.RingHom.map_row (σ : K →+* L) «w» z i : σ G i.shapeRow «w» z = Fin.shapeRow F σ «w» F
    σ z i := by
  rcases show i = 0 ∨ i = 1 by omega with rfl | rfl <;> simp [Fin.shapeRow]

namespace Root
variable {«w» z : K}
lemma map (h : Root «w») (σ : K →+* L) : Root <| σ «w» := by simpa [Root] using congrArg σ h
lemma cases : Root «w» → Root z → z = «w» ∨ z = -«w» := by grind [Root]

open  ComplexConjugate
variable {«w» : ℂ} (h : Root «w»)
include h
lemma conj_ne : conj «w» ≠ «w» := by
  intro he
  obtain ⟨x, rfl⟩ := Complex.conj_eq_iff_real.mp he
  unfold Root at h
  have : x^2 = -1
  exact_mod_cast h
  nlinarith

def «conj» :=
  V h.cases F h.map _ resolve_left h.conj_ne
end Root
end

open Real Spectral
def _root_.Function.shapeQ (y : Fin 2 → ℂ)  := ‖y 0‖^2 + ‖y 1‖^2
lemma _root_.Ne.Q_pos {y } : y ≠ 0 → OVal Function.shapeQ y := by
  intro hy
  let mk i hi := Function.ne_iff.mp hy
  unfold Function.shapeQ
  fin_cases i <;> positivity

lemma Q_row {«w» } (hw : Root «w») z : Function.shapeQ G Fin.shapeRow «w» z = 2 * (1 + ‖z‖^2) := by
  simp [Function.shapeQ, Fin.shapeRow, ← mul_one_add, mul_pow, (by
      rw [← norm_pow, hw, norm_neg, norm_one] : ‖«w»‖^2 = 1), ←
    Complex.normSq_eq_norm_sq, Complex.normSq_sub, Complex.normSq_add]
  ring

lemma penalty_eq «F» : Flag.shapePenalty «F» = log F Function.shapeQ (F.α ·) / 2 :=
    by simp [Flag.shapePenalty,Function.shapeQ]

section
variable (p : ℕ)
theorem _root_.Nat.wild_nonneg : Z p.wild := by unfold Nat.wild; positivity

theorem _root_.Nat.vf_le b : p.vf b ≤ p.wild := by
  unfold Nat.vf
  split_ifs <;> linarith [p.wild_nonneg]

variable [Fact p.Prime]
variable {K } [Field K]
/-- Determinant of the rows at 0 and infinity. -/
def det («w» : K)  := «w» + «w»

variable {p} {«w» : p.PadicAlgCl}
  (hw : Root «w»)
include hw
theorem Root.sq : «w» ^ 2 = -1 := hw
theorem Root.jet : JExact «w» 0 <| -p.wild := by
  simpa   using (by rw [hw.sq, sub_self]; exact JExact.one.neg : JExact _ 0 <| 0-0).of_sq (b :=
      Nat.wild
    p) VExact.two

theorem Root.loss : JExact «w» 0 <| 0-1 := by
  apply hw.jet.mono
  linarith [(by unfold Nat.wild; grind : Nat.wild p ≤ 1)]
theorem Root.jet_det : JExact F det «w» p.wild <| p.wild - 1 := by
  rw [det, ← two_mul]
  simpa   using! VExact.two.two_of.mul_loss hw.loss
end

variable {p : ℕ} [Fact p.Prime]
/-- A spectral flag with only its matrix specified. -/
def _root_.Matrix.shapeBare («M»: Matrix _ F Fin 2 ℤ) (hM: M.det = 1) : Spectral.Flag := .«mk» «M»
    hM 0 0 0 le_rfl le_rfl le_rfl

variable {q} {«w» z : p.PadicAlgCl} {g a}

/-- Square of the content has good jet bounds even at a square long
flag at `p = 2`. -/
structure Content («M» : p.PadicAlgCl) r δ  where
  jet : JExact «M» r <| 2*r - δ - 1
  sq : JExact («M»^2) M 2 r <| 2*r - 1

structure TargetRow («w» x : p.PadicAlgCl) b «F» «M»  where
  pow : x ^ 2 = Bool.ε b
  unit : VExact p x 0
  penalty : Flag.shapePenalty «F» = b.weightLog
  left : 1 - x = «M» * F.α 0
  right : «w» + «w» * x = «M» * F.α 1
  content : Content «M» F p.vf b p.wild

variable {«w» : p.PadicAlgCl} {b}

theorem weightLog_nonneg b : Z Bool.weightLog b := by
  cases b <;>
    first | rfl |
                  apply div_nonneg <| log_nonneg <| by norm_num
                  norm_num
