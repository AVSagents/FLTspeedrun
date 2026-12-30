module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Beal.Cyclic.Directions
@[expose] public noncomputable section
namespace OAI.NumberTheory.Beal
variable {p : ℕ} [Fact p.Prime]
/-- Slope estimate from the jet Wronskian. -/
theorem JBound.of_wronskian {x y b d} : VExact p x b → VBound p y b → d ≤ 0 → (∀ j :
    Jet p, VBound p (x * j.D y - y * j.D x) <| 2*b+d) → JBound (y / x) 0 d := fun hx hy hd h => by
      rw [div_eq_mul_inv]
      constructor
      simpa using hy.mul hx.inv.bound
      intro j
      have hh := j.proxy hy |>.mul <| j.proxy hx.bound |>.inv hx
      rw [add_neg_cancel] at hh
      rw [hh.der_iff hd]
      have hf := hx.coe.inv.pow 2 |>.bound.mul <| h j
      grind [Nat.cast_ofNat, mul_neg, neg_add_cancel_left, PadicComplex.coe_eq, map_inv₀]

namespace Cyclic
namespace Shape
open Spectral
variable {w z : PadicAlgCl p} {t D g : ℝ}


private theorem inactive_aux {q : ℝ} (hq : 1 < q) (hw : Root w)
    (hz : JExact z t (t - D)) (hne : z ^ 2 ≠ 1) (hg : g = -wild p) (hg' : g ≤ wild p - D + |t|) :
    Witness hq w z g := by
  obtain ⟨b, blo, bhi, hx, hy, he⟩ : ∃ b : ℝ, min 0 t ≤ b ∧ b - min 0 t ≤ wild p ∧
    VBound p (row w z 0) b ∧ VBound p (row w z 1) b ∧
    (VExact p (row w z 0) b ∨ VExact p (row w z 1) b)
  rw [row_zero, row_one]
  have hw' := hw.jet.val.bound
  have h₁ := hw'.add_min (hw'.mul hz.val.bound)
  rw [zero_add] at h₁
  have hx : 1 - z ≠ 0 := sub_ne_zero.mpr (by grind)
  obtain ⟨b, hb, hb₀, hb₁, he⟩ : ∃ b, min 0 t ≤ b ∧
      VBound p (1-z) b ∧ VBound p (w + w * z) b ∧
      (VExact p (1-z) b ∨ VExact p (w + w * z) b) := by
    rcases le_total ‖w + w * z‖ ‖1-z‖ with h | h
    · obtain ⟨b, hb⟩ := VExact.exists (p:=p) hx
      exact ⟨b, hb.bound_iff.mp (VExact.one.bound.sub_min hz.val.bound), hb.bound,
          hb.bound.of_norm_le
          h, Or.inl hb⟩
    · obtain ⟨b, hb⟩ := VExact.exists (p:=p) (norm_pos_iff.mp ((norm_pos_iff.mpr hx).trans_le h))
      exact ⟨b, hb.bound_iff.mp h₁, hb.bound.of_norm_le h, hb.bound, Or.inr hb⟩
  refine ⟨b, hb, ?_, hb₀, hb₁, he⟩
  have h := hw'.mul hb₀
  rw [zero_add] at h
  rw [sub_le_iff_le_add, add_min, add_zero, le_min_iff, ← hw.val_det.bound_iff,
    ← (hw.val_det.mul hz.val).bound_iff]
  exact ⟨(hb₁.add h).congr (by grind [det]), (hb₁.sub h).congr (by grind [det])⟩
  have hd : g - 2*(b - min 0 t) ≤ 0 := by linarith [wild_nonneg p]
  have h (j : Jet p) := (show VBound p (row w z 0 * j.D (row w z 1) -
    row w z 1 * j.D (row w z 0)) (2 * min 0 t + g) from by
    rw [row_zero, row_one]
    have hn := wild_nonneg p
    have hmin := min_le_left 0 t
    have hmin' := min_le_right 0 t
    have hwlock : j.Proxy w 0 (-wild p) :=
      ⟨hw.jet.bound.der_val, by simpa only [sub_zero] using hw.jet.der j⟩
    have hz' := j.proxy hz.val.bound
    have hx := (Jet.Proxy.one.mono hmin).sub (hz'.mono hmin')
    have hy := (hwlock.mono (show -wild p + min 0 t ≤ _ by linarith)).add
      (hwlock.mul (hz'.mono hmin'))
    have herr := (hx.val.coe.mul hy.err).sub_min (hy.val.coe.mul hx.err)
    apply ((herr.mono (show 2 * min 0 t + g ≤ _ from le_min (by linarith) (by linarith))).add
      ((hw.val_det.coe.bound.mul (hz.der j)).mono ?_)).congr
    · simp only [det, PadicComplex.coe_eq, map_sub, map_add, map_mul, map_one]
      ring
    · grind).mono
    (show 2*b + (g - 2*(b - min 0 t)) ≤ _ by linarith)
  rcases he with he | he
  · let F := bare !![1, 0; 0, 1] (by simp [Matrix.det_fin_two])
    have hp : F.pivot (row w z) = row w z 0 := by simp [F, bare, Flag.pivot, Flag.β]
    have hc : F.cross (row w z) = row w z 1 := by simp [F, bare, Flag.cross, Flag.α]
    have he' : VExact p (F.pivot (row w z)) b := by rwa [hp]
    apply Witness.zero hq hg (corr_eq hz.val he' (by rwa [hc])) bhi F he'.ne hd
    simpa only [Flag.slope, hc, hp] using JBound.of_wronskian he hy hd h
  · let F := bare !![0, 1; -1, 0] (by simp [Matrix.det_fin_two])
    have hp : F.pivot (row w z) = row w z 1 := by simp [F, bare, Flag.pivot, Flag.β]
    have hc : F.cross (row w z) = -(row w z 0) := by simp [F, bare, Flag.cross, Flag.α]
    have he' : VExact p (F.pivot (row w z)) b := by rwa [hp]
    apply Witness.zero hq hg (corr_eq hz.val he' (by simp_all [hx.neg])) bhi F he'.ne hd
    rw [Flag.slope, hc, hp, neg_div]
    exact (JBound.of_wronskian he hx hd (fun j ↦ by simpa using (h j).neg)).neg

theorem witness_inactive {q m} (hq : 1 < q) : Root w → z ^ 2 ≠ 1 → (JExact (z ^ 2) m <| m - D) →
    g = -wild p → g ≤ |m| / 2 - D → Witness hq w z g := fun hw hne hz hg hg' => by
      have h := hz.of_sq (b := wild p) VExact.two
      grind [sub_sub, inactive_aux]

open Real
variable {b : Bool} {x M : PadicAlgCl p} {F : Flag}
namespace TargetRow
theorem cross_eq (h : TargetRow w x b F M) (z : PadicAlgCl p) :
    M * F.cross (row w z) = det w * (z - x) := by
  rw [Flag.cross, row_zero, row_one, det, mul_sub, ← mul_assoc, ← mul_assoc M, ← h.left, ← h.right]
  ring

theorem pivot_err (h : TargetRow w x b F M) (hw : Root w) {t : ℝ} : JBound (z - x) t (t - 1) →
    JBound (F.pivot (row w z) - M) t (t - 1) :=
  by
  intro hz
  have he : F.pivot (row w z) - M = (z - x) * (-(F.β 1 : PadicAlgCl p) - w * F.β 0) := by
    rw [Flag.pivot, row_zero, row_one]
    linear_combination (F.β 1 : PadicAlgCl p)*h.left - (F.β 0 : PadicAlgCl p)*h.right +
      M * F.det_cast (R := PadicAlgCl p)
  have hi (i) : JBound (F.β i : PadicAlgCl p) 0 (0 - 1) :=
    (JBound.intCast _).mono le_rfl (by norm_num)
  have hr := hw.loss.bound.mul_loss (hi 0)
  rw [add_zero] at hr
  exact he ▸ by simpa only [add_zero] using hz.mul_loss ((hi 1).neg.sub hr)

private theorem denom {P t r δ} : Content M r δ → (JBound (P - M) t <| t - 1) → r ≤ δ → δ < t →
    JExact
    (M * P) (2*r) (2*r - 1) :=
  fun h he hr ht => show M * P = M^2 + M * (P - M) by ring ▸ (h.sq.add_of_lt
      (h.jet.bound.mul he) <| by linarith).mono
    <| by grind

theorem slope (h : TargetRow w x b F M) (hw : Root w)
    {m} (hz : JBound (z - x) (m - wild p) <| m - wild p - 1) (ht : wild p < m - wild p) :
    JBound (F.slope <| row w z) (depth p b m) <| depth p b m - 1 := by
  rw [Flag.slope, ← mul_div_mul_left _ _ h.content.jet.val.ne, h.cross_eq, mul_comm _]
  simpa only [depth, sub_add_cancel] using (hz.mul_loss hw.jet_det.bound).div_loss <| denom
    h.content (h.pivot_err hw hz) (vf_le ..) ht
end TargetRow

private theorem active_slope (hw : Root w) {m} : (JExact (z ^ 2 - ε b) m <| m - 1) → wild p
    < m - wild p →
    z ^ 2 ≠ ε b → corr w z = vf p b * log p ∧ ‖z ^ 2 - ε b‖ < 1 ∧
    ∃ F, penalty F = weightLog b ∧
      F.pivot (row w z) ≠ 0 ∧ F.cross (row w z) ≠ 0 ∧
      JBound (F.slope <| row w z) (depth p b m) (depth p b m - 1) := by
  intro hz ht hne
  obtain ⟨x', F', M', h, hx⟩ := exists_near_target hw hz ht
  rcases h.slope hw hx ht, h.content.jet.val.add_of_lt (h.pivot_err hw hx).val
      <| vf_le .. |>.trans_lt ht with ⟨hs, hp⟩
  have hu := h.unit.add_of_lt hx.val <| wild_nonneg p |>.trans_lt ht
  simp at hp hu
  refine ⟨?_, ?_, F', h.penalty, hp.ne, ?_, hs⟩
  have hc := hs.val.mono (depth_pos p b ht).le |>.mul hp.bound
  rw [Flag.slope, div_mul_cancel₀ _ hp.ne, zero_add] at hc
  simpa using corr_eq hu hp hc
  simpa using VExact.one.norm_lt hz.val.bound <| by grind [wild_nonneg]
  intro he
  have he' := h.cross_eq z
  rw [he, mul_zero] at he'
  exact mul_ne_zero hw.val_det.ne (sub_ne_zero.mpr <| by grind [h.pow]) he'.symm
end Shape

open Shape
theorem localBridge : LocalBridge := fun p q hq w z t g hw he h₁ h₂ h => by
  subst t
  have hn (b : Bool) : z ^ 2 ≠ ε b := by cases b <;> assumption
  cases h with
  | inactive hz hg hd => exact witness_inactive hq hw h₁ hz hg hd
  | active b c d hz ht hc hd hd₀ hdc hg =>
    obtain ⟨hcorr, hcl, F, hσ, hp, hne, hs⟩ := active_slope hw hz ht (hn b)
    rw [← hσ] at hg
    exact Witness.mark hq hcorr (vf_le p.val b) F hp hne
      (hσ.ge.trans' (weightLog_nonneg b)) hd₀ hdc (hs.mono hc hd) hg b hcl
end Cyclic
end OAI.NumberTheory.Beal
