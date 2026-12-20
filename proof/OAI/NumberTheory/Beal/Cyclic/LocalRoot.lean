module -- Omitted unused declarations for ShortFLT, adapted from OpenAI.

public import OAI.NumberTheory.Beal.Cyclic.Local
public import OAI.NumberTheory.Beal.Cyclic.Shape
public import OAI.NumberTheory.Beal.Jets.Peel

@[expose] public section
noncomputable section
set_option autoImplicit false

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

theorem exact_eps (b : Bool) : JExact (ε b : PadicAlgCl p) 0 0 := by
  cases b
  · exact JExact.one.neg
  · exact JExact.one

/-- Velocity of row coordinate 2. -/
def vel {K : Type*} [Field K] (w : K) : K := w + s.e

/-- Determinant of the rows at 0 and infinity. -/
def det {K : Type*} [Field K] (w : K) : K := w + s.vel w

theorem row_zero {K : Type*} [Field K] (w z : K) : s.row w z 0 = 1 - z := rfl

theorem row_one {K : Type*} [Field K] (w z : K) :
    s.row w z 1 = w + s.vel w * z := by simp [row, vel]; ring

variable {s p} {w : PadicAlgCl p}

theorem Root.sq (hw : s.Root w) : w ^ 2 = -1 := by
  cases s; simpa [Root, e, eq_neg_iff_add_eq_zero] using hw

theorem Root.jet (hw : s.Root w) : JExact w 0 (-s.vd p) := by
  cases s
  have h : JExact (w^2) 0 (0-0) := by rw [hw.sq, sub_self]; exact JExact.one.neg
  simpa only [vd, zero_div, sub_zero, zero_sub] using h.of_pow (square.val_n p)

theorem Root.jet_vel (hw : s.Root w) : JBound (s.vel w) 0 (-s.vd p) :=
  hw.jet.bound.add ((JBound.natCast s.e).mono le_rfl (neg_nonpos.mpr (s.vd_nonneg p)))

theorem Root.loss (hw : s.Root w) : JExact w 0 (0-1) :=
  hw.jet.mono (by linarith [s.vd_le p])

theorem Root.jet_det (hw : s.Root w) : JExact (s.det w) (s.vd p) (s.vd p - 1) := by
  cases s with
  | square =>
    rw [show square.det w = 2*w by simp [det, vel, e, two_mul]]
    have h := (JExact.two_of VExact.two).mul_loss hw.loss
    rw [add_zero] at h
    exact h

theorem Root.val_det (hw : s.Root w) : VExact p (s.det w) (s.vd p) := hw.jet_det.val

end Cyclic.Shape
end OAI.NumberTheory.Beal
