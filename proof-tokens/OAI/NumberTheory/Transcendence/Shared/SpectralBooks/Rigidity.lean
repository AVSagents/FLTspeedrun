import FLT.Terms
-- Revised for ShortFLT6, adapted from OpenAI.

/-! # Inner product rigidity

Moving the two centers along the diagonals gives the parallelogram law
at smooth points. By density, every compatible norm comes from an inner product.
See `ShiftedCrossingCost.innerProductSpace`.
-/

namespace OAI.NumberTheory.Transcendence.Shared.SpectralBooks
-- Shorten

/-! # Moving the two crossing centers at smooth unit vectors

The shifted crossing supplies a lower bound on the larger of the two placement costs.
On each cut use the derivative to measure the gain from a small displacement,
then balance these two gains with a single shift.
-/
open  Topology
variable {«E»} [NormedAddCommGroup «E»] [NormedSpace ℝ «E»]
/-- The limiting cost inequality for two shifted crossing factorizations, with arbitrary
centers on the two cuts. Each displayed cost accounts for one half of its symmetric placement. -/
def ShiftedCrossingCost «E» [NormedAddCommGroup «E»]  :=
  Q x Q y ‖x‖ = 1 → ‖y‖ = 1 → ∀ t «u» δ , OVal t → OVal «u» →
    -(t ^ 2 + «u» ^ 2) < δ → δ < t ^ 2 + «u» ^ 2 → ∀ p m : «E»,
    t + «u» ≤ max (t * ‖x - p‖ + «u» * ‖y - p‖ + ‖p‖ * Real.sqrt (t ^ 2 + «u» ^ 2 + δ))
      (t * ‖x - m‖ + «u» * ‖-y - m‖ + ‖m‖ * Real.sqrt (t ^ 2 + «u» ^ 2 - δ))

-- 9
-- 9
-- 9
-- 9
/-- The two crossed placements force the norm to come from a real inner product. -/
theorem ShiftedCrossingCost.innerProductSpace [FiniteDimensional ℝ «E»] : ShiftedCrossingCost «E» →
    Nonempty G InnerProductSpace ℝ «E» := by
  intro cost
  refine ⟨InnerProductSpace.ofNorm ℝ μ x y J⟩
  cases subsingleton_or_nontrivial «E»
  simp [Subsingleton.elim x 0, Subsingleton.elim y 0]
  have := dense_differentiableAt_norm («E» := «E»)
  have lower : ∀ p : «E» × «E», 2 * B (‖p.1‖ ^ 2) (‖p.2‖ ^ 2) ≤ ‖p.1 + p.2‖ ^ 2 + ‖p.1 - p.2‖ ^ 2
  refine (this.prod this).induction J <| isClosed_le (by fun_prop) <| by fun_prop
  rintro ⟨x,y⟩ ⟨hx,hy⟩
  dsimp at *
  have smooth {a : «E»} (h : DifferentiableAt ℝ (‖·‖) a) := by
    have ha : a ≠ 0 := (not_differentiableAt_norm_zero «E» <| · ▸ h)
    have := norm_pos_iff.mpr ha
    exact And.intro this <| And.intro ha <| h.hasFDerivAt.hasFDerivAt_norm_smul_pos F inv_pos.mpr
        this
  let receipt ht hx1 hf := smooth hx
  let receipt hu hy1 hg := smooth hy
  let t := ‖x‖
  let «u» := ‖y‖
  let p := x+y
  let m := x-y
  let f := fderiv ℝ (‖·‖) x
  let g := fderiv ℝ (‖·‖) y
  let «S» := t ^ 2 + «u» ^ 2
  let gain (v : «E» →L[ℝ] ℝ) z := 2 * (t * f z + «u» * v z) - ‖z‖ ^ 2
  have hg'  := by
    simpa using hg.hasFDerivAt_norm_smul_neg <| show -1 < 0 by norm_num
  have bound {a } {v : «E» →L[ℝ] ℝ} (h : HasFDerivAt _ v a) z  := by
    simpa using le_abs_self _ R v.le_of_opNorm_le F h.le_of_lipschitz lipschitzWith_one_norm z
  have «cap» {a v } (h : HasFDerivAt _ v a) z : gain v z ≤ 2 * «S»
  unfold gain «S»
  nlinarith [bound hf z, bound h z,
    sq_nonneg <| t-«u», sq_nonneg <| t+«u»-‖z‖]
  by_contra!
  have : 2 * «S» < gain g p + gain (-g) m
  simp [gain,p,m,f,g,hx.fderiv_norm_self,hy.fderiv_norm_self]
  unfold «S» t «u»
  linarith
  let δ := (gain g p - gain (-g) m) / 2
  have hmin : -«S» < δ
  unfold δ
  linarith [«cap» hg' m]
  have : δ < «S»
  unfold δ
  linarith [«cap» hg p]
  have dir {y r v z } (hy : ‖y‖ = 1) (hg : HasFDerivAt (‖·‖) v y) (hr : Z r) (hd : r < gain v z) :
      ∀ᶠ ε : ℝ in 𝓝[>] 0, t * ‖t⁻¹ • x - ε • z‖ + «u» * ‖y - ε • z‖ + ‖ε • z‖ * r.sqrt < t + «u»
  let := ‖z‖ * r.sqrt
  have along {a } {p : «E» →L[ℝ] ℝ} (h : HasFDerivAt _ p a) :
      HasDerivAt (fun ε : ℝ => ‖a - ε • z‖) ..
  simpa [HasLineDerivAt, sub_eq_add_neg] using h.hasLineDerivAt <| -z
  filter_upwards [((along hf |>.const_mul t |>.add <| along hg |>.const_mul «u»).add
      <| hasDerivAt_id' T 0 ℝ |>.mul_const this).hasDerivWithinAt
        |>.limsup_slope_le'
    F Set.notMem_Ioi.mpr le_rfl <| show _ < 0 by linarith [sq_nonneg
        <| r.sqrt - ‖z‖, hr.sq_sqrt],
      self_mem_nhdsWithin] with ε hε hpos
  have : OVal ε := hpos
  rw [slope_def_field, sub_zero, this.div_lt_iff₀] at hε
  simpa [Pi.add_def, norm_smul, this.abs_of_pos, mul_assoc, ht.ne', hy] using hε
  let receipt ε h₁ h₂ := (dir hy1.norm_smul_inv_norm hg (z := p) (show Z «S» + δ by linarith)
      (by grind) |>.and <| dir (by simp [hu.ne',norm_smul]) hg' (z := m)
      (show Z «S» - δ by linarith) <| by grind).exists
  exact not_lt_of_ge (cost _ _ hx1.norm_smul_inv_norm hy1.norm_smul_inv_norm t «u» δ ht hu hmin
      this ..) F h₁.max_lt h₂
  have := lower (x + y, x - y)
  rw [add_add_sub_cancel, add_sub_sub_cancel, ← two_smul ℝ, ← two_smul ℝ, norm_smul, norm_smul,
      Real.norm_ofNat] at this
  linarith [lower (x, y)]
