module -- Revised for ShortFLT7, adapted from OpenAI.

public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.Tactic.LinearCombination
public import OAI.NumberTheory.Beal.Cyclic.Gain
public import OAI.NumberTheory.Beal.Spectral.Basic
public import OAI.NumberTheory.Beal.Jets.Peel

@[expose] public noncomputable section

/-!
Basic identities for fourth roots of unity.
-/

namespace OAI.NumberTheory.Beal.Cyclic.Shape

section

variable (s : Shape) {K L : Type*} [Field K] [Field L]

lemma n_prime : s.n.Prime := by cases s; unfold n; decide

lemma n_pos : 0 < s.n := s.n_prime.pos

lemma map_row (σ : K →+* L) (w z : K) (i : Fin 2) :
    σ (s.row w z i) = s.row (σ w) (σ z) i := by
  rcases (show i = 0 ∨ i = 1 by omega) with rfl | rfl <;> simp [row]

lemma exists_root (K : Type*) [Field K] [CharZero K] [IsAlgClosed K] :
    ∃ w : K, s.Root w := by
  obtain ⟨d, hd⟩ := IsAlgClosed.exists_pow_nat_eq ((s.e:K)^2 - 4) (show 0 < 2 by decide)
  exact ⟨(d - s.e)/2, by unfold Root; linear_combination hd / 4⟩

lemma no_real_root (w : ℝ) : ¬ s.Root w := by
  cases s; simp [Root, e]; nlinarith [sq_nonneg (w + 1/2)]

namespace Root

variable {s} {w z : K}

lemma map (h : s.Root w) (σ : K →+* L) : s.Root (σ w) := by
  simpa [Root] using congrArg σ h

lemma cases (h : s.Root w) (hz : s.Root z) : z = w ∨ z = -w - s.e := by
  grind [Root]

open scoped ComplexConjugate

lemma conj_ne {w : ℂ} (h : s.Root w) : conj w ≠ w := by
  intro he
  obtain ⟨x, rfl⟩ := Complex.conj_eq_iff_real.mp he
  apply s.no_real_root x
  unfold Root at *
  exact_mod_cast h

lemma «conj» {w : ℂ} (h : s.Root w) : conj w = -w - s.e :=
  (h.cases (h.map (starRingEnd ℂ))).resolve_left h.conj_ne

end Root

end

open Real Spectral
open scoped ComplexConjugate Matrix

variable (s : Shape)

lemma delta_eq : s.delta = log 2 := by
  cases s; norm_num [delta, e]
  rw [show (4:ℝ) = 2^2 by norm_num, sqrt_sq (by norm_num)]

def Q (_s : Shape) (y : Fin 2 → ℂ) : ℝ := ‖y 0‖^2 + ‖y 1‖^2

lemma Q_pos {y : Fin 2 → ℂ} (hy : y ≠ 0) : 0 < s.Q y := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hy
  have h := norm_pos_iff.mpr (show y i ≠ 0 from hi)
  unfold Q
  fin_cases i <;> simp at h <;> positivity

lemma Q_smul (a : ℂ) (y : Fin 2 → ℂ) :
    s.Q (a • y) = ‖a‖^2 * s.Q y := by
  simp [Q, mul_pow, mul_add]

lemma Q_row {w : ℂ} (hw : s.Root w) (z : ℂ) :
    s.Q (s.row w z) = 2 * (1 + ‖z‖^2) := by
  cases s
  have hn : ‖w‖^2 = 1 := by
    have he : w^2 = -1 := by simpa [Root, e, eq_neg_iff_add_eq_zero] using hw
    rw [← norm_pow, he, norm_neg, norm_one]
  simp [Q, row, e, ← mul_one_add, mul_pow, hn]
  simp only [← Complex.normSq_eq_norm_sq, Complex.normSq_sub, Complex.normSq_add, map_one]
  ring

lemma Q_alpha (F : Flag) :
    s.Q (fun i ↦ F.α i) = (F.α 0 : ℝ)^2 + (F.α 1 : ℝ)^2 := by
  simp [Q]

lemma penalty_eq (F : Flag) :
    s.penalty F = log (s.Q (fun i ↦ F.α i)) / 2 := by rw [Q_alpha, penalty]

lemma wedge_le (x y : Fin 2 → ℂ) :
    ‖x 0 * y 1 - x 1 * y 0‖^2 ≤ s.Q x * s.Q y := by
  refine (pow_le_pow_left₀ (norm_nonneg _) (norm_sub_le _ _) 2).trans ?_
  rw [norm_mul, norm_mul, Q, Q]
  linear_combination sq_nonneg (‖x 0‖ * ‖y 0‖ - ‖x 1‖ * ‖y 1‖)

lemma scalar_fee (F : Flag) {r : ℝ} (hr : 0 < r) :
    F.fee ((r:ℂ) • (1 : Matrix (Fin 2) (Fin 2) ℂ)) = square.penalty F := by
  let a : Fin 2 → ℂ := fun i ↦ F.α i
  have hp : 0 < square.Q a := square.Q_pos F.α_ne_zero
  have ha : a ⬝ᵥ a = (square.Q a : ℂ) := by
    rw [Q_alpha]
    simp [dotProduct, Fin.sum_univ_two, a]
    ring
  rw [penalty_eq]
  let := invertibleOfNonzero (show (r:ℂ) ≠ 0 by exact_mod_cast hr.ne')
  change log ‖((r:ℂ) • (1 : Matrix (Fin 2) (Fin 2) ℂ)).det‖ / 4 +
      log ‖(a ᵥ* ((r:ℂ) • (1 : Matrix (Fin 2) (Fin 2) ℂ))⁻¹) ⬝ᵥ a‖ / 2 = _
  rw [Matrix.inv_smul _ _ (by simp), invOf_eq_inv, inv_one, Matrix.vecMul_smul, Matrix.vecMul_one,
    smul_dotProduct, smul_eq_mul, ha, norm_mul, norm_inv, Complex.norm_real,
    Complex.norm_real, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_pos hr, abs_of_pos hp,
    log_mul (by positivity) hp.ne', log_inv, Matrix.det_smul, Matrix.det_one, mul_one,
    norm_pow, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hr, log_pow, Fintype.card_fin]
  change _ = log (square.Q a) / 2
  push_cast
  ring

end OAI.NumberTheory.Beal.Cyclic.Shape

namespace OAI.NumberTheory.Beal

namespace Cyclic.Shape

variable (s : Shape) (p : ℕ)

theorem wild_nonneg : 0 ≤ s.wild p := by unfold wild; split <;> norm_num

theorem wild_le : s.wild p ≤ 1 := by unfold wild; split <;> norm_num

theorem vd_nonneg : 0 ≤ s.vd p := by
  have := s.wild_nonneg p
  cases s; simp [vd]; linarith

theorem vd_le : s.vd p ≤ 1 := by
  have := s.wild_le p
  cases s; simp [vd]; linarith

theorem vf_le (b : Bool) : s.vf p b ≤ s.vd p := by
  unfold vf
  split_ifs <;> linarith [s.vd_nonneg p]

theorem depth_pos (b : Bool) {m : ℝ} (h : s.vd p < m - s.wild p) :
    0 < s.depth p b m := by unfold depth; linarith [s.vf_le p b]

variable [Fact p.Prime]

theorem val_n : VExact p (s.n : PadicAlgCl p) (s.wild p) :=
  VExact.prime s.n_prime

/-- Determinant of the rows at 0 and infinity. -/
def det (_s : Shape) {K : Type*} [Field K] (w : K) : K := w + w

theorem row_zero {K : Type*} [Field K] (w z : K) : s.row w z 0 = 1 - z := rfl

theorem row_one {K : Type*} [Field K] (w z : K) :
    s.row w z 1 = w + w * z := by cases s; simp [row,e]

variable {s p} {w : PadicAlgCl p}

theorem Root.sq (hw : s.Root w) : w ^ 2 = -1 := by
  cases s; simpa [Root, e, eq_neg_iff_add_eq_zero] using hw

theorem Root.jet (hw : s.Root w) : JExact w 0 (-s.vd p) := by
  cases s
  have h : JExact (w^2) 0 (0-0) := by rw [hw.sq, sub_self]; exact JExact.one.neg
  simpa only [vd, zero_div, sub_zero, zero_sub] using h.of_pow (square.val_n p)

theorem Root.loss (hw : s.Root w) : JExact w 0 (0-1) :=
  hw.jet.mono (by linarith [s.vd_le p])

theorem Root.jet_det (hw : s.Root w) : JExact (s.det w) (s.vd p) (s.vd p - 1) := by
  cases s
  rw [det, ← two_mul]
  have h := (JExact.two_of VExact.two).mul_loss hw.loss
  rw [add_zero] at h
  exact h

theorem Root.val_det (hw : s.Root w) : VExact p (s.det w) (s.vd p) := hw.jet_det.val

end Cyclic.Shape

end OAI.NumberTheory.Beal

namespace OAI.NumberTheory.Beal.Cyclic.Shape

open Real Spectral
variable {p : ℕ} [Fact p.Prime]

section

/-- A spectral flag with only its matrix specified. -/
def bare (M : Matrix (Fin 2) (Fin 2) ℤ) (hM : M.det = 1) : Flag where
  mat := M
  det := hM
  w := 0
  c := 0
  d := 0
  w_nonneg := le_rfl
  c_nonneg := le_rfl
  d_le := le_rfl

theorem log_prime_pos (p : ℕ) [Fact p.Prime] : 0 < log p :=
  log_pos (by exact_mod_cast (Fact.out : p.Prime).one_lt)

/-- Given a pivot-valid flag, the pivot controls the matrix-row norm. -/
private theorem norm_pivot (F : Flag) (z : Fin 2 → PadicAlgCl p)
    (h : ‖F.cross z‖ ≤ ‖F.pivot z‖) :
    max ‖z 0‖ ‖z 1‖ = ‖F.pivot z‖ := by
  have aux (x : PadicAlgCl p) (i : ℤ) : ‖x * i‖ ≤ ‖x‖ := by
    rw [norm_mul]
    exact mul_le_of_le_one_right (norm_nonneg _)
      (by simpa [VBound] using (JBound.intCast (p:=p) i).val)
  have hh (i) : ‖z i‖ ≤ ‖F.pivot z‖ := by
    conv_lhs => rw [F.coords z i]
    exact (IsUltrametricDist.norm_add_le_max ..).trans (max_le (aux ..) ((aux ..).trans h))
  apply le_antisymm (max_le (hh 0) (hh 1))
  rw [Flag.pivot, sub_eq_add_neg]
  apply (IsUltrametricDist.norm_add_le_max ..).trans
  rw [norm_neg]
  exact max_le_max (aux ..) (aux ..)

def Witness (s : Shape) {q : ℝ} (hq : 1 < q) (w z : PadicAlgCl p) (g : ℝ) : Prop :=
  s.corr w z ≤ s.vd p * log p ∧
    ∃ F : Flag,
      F.FitsLocal (s.row w z) ∧
      Credible F (s.penalty F) q hq (g * log p - 2 * s.corr w z) ∧
      (0 < F.w → F.cross (s.row w z) ≠ 0) ∧
      (p ≠ s.n → ‖z ^ s.n - 1‖ = 1 → ‖z ^ s.n + 1‖ = 1 →
        g ≤ 0 ∧ (g = 0 → F.Null))

variable {s : Shape} {q : ℝ} {w z : PadicAlgCl p} {g a : ℝ}

theorem corr_eq {t b : ℝ} {F : Flag} (hz : VExact p z t)
    (hp : VExact p (F.pivot (s.row w z)) b)
    (hc : VBound p (F.cross (s.row w z)) b) :
    s.corr w z = (b - min 0 t) * log p := by
  have h := hp.log_eq
  have h' := hz.log_eq
  rw [div_eq_iff (log_prime_pos p).ne'] at h h'
  rw [corr, norm_pivot F _ (hc.trans hp.ge)]
  rcases le_total ‖z‖ 1 with hz' | hz'
  · have ht := hz.bound_iff.mp (by simpa [VBound] using hz' : VBound p z 0)
    simp_all [log_one]
  · have ht := (VExact.one (K := PadicAlgCl p) (p:=p)).bound_iff.mp
      (hz.bound.of_norm_le (by simpa using hz'))
    grind

theorem Witness.zero (hq : 1 < q)
    (hcorr : s.corr w z = a * log p) (ha : a ≤ s.vd p)
    (F : Flag) (hp : F.pivot (s.row w z) ≠ 0)
    (hd : g - 2*a ≤ 0) (hs : JBound (F.slope (s.row w z)) 0 (g - 2*a)) :
    s.Witness hq w z g := by
  have hl := log_prime_pos p
  let F' : Flag := { bare F.mat F.det with
    d := (g - 2*a) * log p
    d_le := mul_nonpos_of_nonpos_of_nonneg hd hl.le }
  refine ⟨by rw [hcorr]; gcongr, F', ⟨hp, ?_⟩, ?_, fun h ↦ (lt_irrefl 0 h).elim, ?_⟩
  · change JBound (F.slope _) (0 / _) ((g - 2*a) * _ / _)
    rwa [zero_div, mul_div_cancel_right₀ _ hl.ne']
  · exact Credible.zero hq _ rfl F'.d_le (by rw [hcorr]; dsimp [F']; exact le_of_eq (by ring))
  · intro hn _ _
    have h : s.vd p = 0 := by cases s; simp [vd, wild, hn]
    exact ⟨by linarith, fun hg ↦ ⟨rfl, rfl, mul_eq_zero_of_left (by linarith) _⟩⟩

theorem Witness.mark (hq : 1 < q)
    (hcorr : s.corr w z = a * log p) (ha : a ≤ s.vd p)
    (F : Flag) (hp : F.pivot (s.row w z) ≠ 0)
    (hn : F.cross (s.row w z) ≠ 0) (hσ : 0 ≤ s.penalty F)
    {c d : ℝ} (hd : 0 ≤ d) (hc : d ≤ c)
    (hs : JBound (F.slope (s.row w z)) c d)
    (hg : g ≤ 2*a + score q (s.penalty F) c d)
    (b : Bool) (hclose : ‖z ^ s.n - ε b‖ < 1) :
    s.Witness hq w z g := by
  have hl := log_prime_pos p
  let F' : Flag := { F with
    c := log p * c
    d := log p * d
    w := chosenW q (s.penalty F) (log p * c) (log p * d)
    w_nonneg := chosenW_nonneg ..
    c_nonneg := mul_nonneg hl.le (hd.trans hc)
    d_le := by gcongr }
  refine ⟨by rw [hcorr]; gcongr, F', ⟨hp, ?_⟩, ?_, fun _ ↦ hn, ?_⟩
  · change JBound (F.slope _) (_ * c / _) (_ * d / _)
    rwa [mul_div_cancel_left₀ _ hl.ne', mul_div_cancel_left₀ _ hl.ne']
  · apply Credible.chosen hq hσ rfl (mul_nonneg hl.le hd)
    change _ ≤ score q (s.penalty F) (log p * c) (log p * d)
    rw [hcorr, score_scale _ _ _ _ hl.le]
    linear_combination (log p) * hg
  · intro _ h₁ h₂
    exact (hclose.ne (by cases b <;> simpa [ε])).elim

end

/-- Square of the content has good jet bounds even at a square long
flag at `p = 2`. -/
structure Content (M : PadicAlgCl p) (r δ : ℝ) : Prop where
  jet : JExact M r (2*r - δ - 1)
  sq : JExact (M^2) (2*r) (2*r - 1)

theorem Content.of_loss {M : PadicAlgCl p} {r δ : ℝ}
    (h : JExact M r (r - 1)) (hr : r ≤ δ) : Content M r δ := by
  refine ⟨h.mono (by linarith), ?_⟩
  exact_mod_cast h.pow_loss 2

structure TargetRow (s : Shape) (w x : PadicAlgCl p) (b : Bool)
    (F : Flag) (M : PadicAlgCl p) : Prop where
  pow : x ^ s.n = ε b
  unit : VExact p x 0
  penalty : s.penalty F = s.weightLog b
  left : 1 - x = M * F.α 0
  right : w + w * x = M * F.α 1
  content : Content M (s.vf p b) (s.vd p)

variable {s : Shape} {w : PadicAlgCl p} {b : Bool}

private theorem long_content (hw : square.Root w) :
    Content (1 - w) (square.vd p / 2) (square.vd p) := by
  have hi : (1-w)^2 = -(square.det w) := by unfold det; linear_combination hw.sq
  have hs : JExact ((1-w)^2) (square.vd p) (square.vd p - 1) := hi.symm ▸ hw.jet_det.neg
  constructor
  · rw [mul_div_cancel₀ _ (by norm_num : (2:ℝ) ≠ 0), sub_self]
    apply (((JExact.one.mono (by norm_num)).bound).sub hw.loss.bound).exact
    simpa using hs.val.of_pow (by decide)
  · rw [mul_div_cancel₀ _ (by norm_num : (2:ℝ) ≠ 0)]
    exact hs

/-- The two signs of each square root give the coordinate axes and diagonals. -/
theorem exists_near_target {z : PadicAlgCl p} (hw : s.Root w)
    {m : ℝ} (hz : JExact (z ^ s.n - ε b) m (m - 1)) (hm : s.vd p < m - s.wild p) :
    ∃ x F M, s.TargetRow w x b F M ∧
      JBound (z - x) (m - s.wild p) (m - s.wild p - 1) := by
  cases s
  have H : square.wild p < m := sub_pos.mp ((square.vd_nonneg p).trans_lt hm)
  cases b
  · have hr : JExact (z^2 - w^2) m (m-1) := by rw [hw.sq]; exact hz
    rcases hr.peel_sq hw.loss VExact.two H hm.le with ⟨h,_⟩|⟨h,_⟩
    · refine ⟨w, bare !![1,-1;0,1] (by simp [Matrix.det_fin_two]), 1-w,
        ⟨hw.sq, hw.jet.val, ?_, ?_, ?_, long_content hw⟩, h.bound⟩
      all_goals norm_num [penalty, Flag.α, bare, weightLog]
      linear_combination hw.sq
    · have hn : square.Root (-w) := by simpa [Root,e] using hw
      refine ⟨-w, bare !![1,1;0,1] (by simp [Matrix.det_fin_two]), 1-(-w),
        ⟨hn.sq, hn.jet.val, ?_, ?_, ?_, long_content hn⟩, by rw [sub_neg_eq_add]; exact h.bound⟩
      all_goals norm_num [penalty, Flag.α, bare, weightLog]
      linear_combination -hw.sq
  · have hr : JExact (z^2 - 1) m (m-1) := hz
    rcases hr.peel_sq_one VExact.two H hm.le with ⟨h,_⟩|⟨h,_⟩
    · refine ⟨1, bare !![0,1;-1,0] (by simp [Matrix.det_fin_two]), square.det w,
        ⟨one_pow _, VExact.one, ?_, ?_, ?_, Content.of_loss hw.jet_det le_rfl⟩, h.bound⟩
      all_goals norm_num [penalty, Flag.α, bare, weightLog, det]
    · refine ⟨-1, bare !![1,0;0,1] (by simp [Matrix.det_fin_two]), 2,
        ⟨?_, VExact.one.neg, ?_, ?_, ?_, Content.of_loss (JExact.two_of VExact.two) le_rfl⟩,
        by rw [sub_neg_eq_add]; exact h.bound⟩
      all_goals norm_num [penalty, Flag.α, bare, weightLog, n, ε]

theorem weightLog_nonneg (s : Shape) (b : Bool) : 0 ≤ s.weightLog b := by
  cases s; cases b <;> simp only [weightLog] <;>
    first | exact le_rfl | exact div_nonneg (log_nonneg (by norm_num)) (by norm_num)

end OAI.NumberTheory.Beal.Cyclic.Shape
