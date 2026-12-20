module -- Revised for ShortFLT6, adapted from OpenAI.

public import OAI.NumberTheory.Beal.Jets.LateGhost
public import OAI.NumberTheory.Beal.Jets.WittView
public import OAI.NumberTheory.Beal.ScaledModel.Padic
import OAI.NumberTheory.Transcendence.Arith.Local.Basic

public section
noncomputable section
set_option autoImplicit false

namespace OAI.NumberTheory.Beal.ScaledModel

open OAI.NumberTheory.Transcendence.Arith Cone ProbeCalculus Profile Filter
open OAI.NumberTheory.ABC.Witt Jets

variable {K : Type} [Field K] [NumberField K] {v : FinPlace K} {κ : ℝ}
variable (L : ScaledModel v κ)
local notation "p" => v.resPrime.val
variable {x : ℂ_[v.resPrime.val]}

/-- A fixed-precision section lifts its valuation from a single lab element. -/
private lemma cp_ne (h : x ≠ 0) (i n) : L.cp i n x ≠ 0 := by
  intro h0
  have hp : (0:ℝ) < ‖x‖ ^ L.t i := by positivity
  rwa [← L.av_cp i n, h0, map_zero, lt_self_iff_false] at hp

lemma val_sec (m : ℕ) (hx : ‖x‖ ≤ 1) (h : x ≠ 0) :
    L.Val (L.sec m x) (κ * (-Real.log ‖x‖)) := by
  refine ⟨fun i => L.cp i m x, Eventually.of_forall fun _ => ⟨L.cp_mem_O _ _ hx, cp_ne L h _ _⟩,
    Eventually.of_forall fun _ => rfl, ?_⟩
  apply (L.tendsto_bt.mul_const _).congr
  intro i
  rw [L.av_cp, Real.log_rpow (norm_pos_iff.mpr h), mul_assoc, mul_neg]

variable {L} [WindowLaws L]
variable {c : Cut} {a : ℝ} {f : ℝ → ℝ}
variable {n : ℕ} {Ω : World L.series}

omit [WindowLaws L] in
private lemma pow_root (L : ScaledModel v κ) (n : ℕ) :
    ∃ y, L.Val y (κ * (Real.log p / (p : ℝ)^n)) ∧
      ∀ᶠ j in L.U, y j ^ (p ^ n) ∣ (p : L.R j) := by
  have hp := pow_pos v.resPrime.prop.pos n
  obtain ⟨x, hx⟩ := IsAlgClosed.exists_pow_nat_eq (p : ℂ_[p]) hp
  have hx₀ : x ≠ 0 := by
    intro h
    rw [h, zero_pow hp.ne'] at hx
    exact (Nat.cast_ne_zero.mpr v.resPrime.prop.ne_zero) hx.symm
  have hx₁ : ‖x‖ ≤ 1 := by
    rw [← pow_le_one_iff_of_nonneg (norm_nonneg x) hp.ne', ← norm_pow, hx]
    exact (Local.norm_p_lt_one ..).le
  refine ⟨L.sec 0 x, ?_, ?_⟩
  · have he := congrArg (fun x => Real.log ‖x‖) hx
    rw [norm_pow, Real.log_pow, Nat.cast_pow, Local.norm_p, Real.log_inv] at he
    have hp' : 0 < (p : ℝ)^n := by exact_mod_cast hp
    rw [show Real.log p / (p : ℝ)^n = -Real.log ‖x‖ from
      (div_eq_iff hp'.ne').mpr (by rw [neg_mul, mul_comm, he, neg_neg])]
    exact L.val_sec _ hx₁ hx₀
  · refine L.eventually_iff.mpr (Eventually.of_forall fun i => ?_)
    have ha := L.cp_mem_O i 0 hx₁
    have hd := L.dvd_red i (pow_mem ha (p^n)) (pow_ne_zero _ (cp_ne L hx₀ _ _))
      (b := p) (by
        rw [div_eq_mul_inv]
        exact (isAlgebraic_natCast ..).mul ((L.cp_alg ..).pow _).inv) (by
          rw [map_pow, L.av_cp, ← Real.rpow_mul_natCast (norm_nonneg _), mul_comm,
            Real.rpow_natCast_mul (norm_nonneg _), ← norm_pow, hx]
          simpa only [map_natCast, v.abv_resPrime, Local.norm_p] using (L.av_emb i (p : K)).le)
    filter_upwards [hd, (L.lab i).eventually_mem_S ha] with j hd hj
    rw [LocalModel.red_pow _ hj, LocalModel.red_natCast] at hd
    exact hd

lemma has_view_witt_kernel (hf : Radial a f)
    (he : ∀ r, 0 < r → r * (f r - a) ≤ κ * (Real.log p / (p : ℝ)^n))
    {z} (hz : Ω.Has (Probe.tap (up a) :
      Probe L.series c.I (fun j => W p n (L.R j))) z)
    (hk : ∀ j ω, W.map (Red.mk p) (z j ω) = 0) :
    Ω.Has (L.view c (W.shape p n) a f) z := by
  obtain ⟨_,hv,hd⟩ := pow_root L n
  obtain ⟨ht,ha⟩ := World.has_tap.mp hz
  refine has_view_of_range hf hv he ht ha (hd.mono fun j hd ω => ?_)
  obtain ⟨y,hy⟩ := W.teich_dvd_of_reduction hd _ (hk j ω)
  exact ⟨y,hy.symm⟩

lemma has_view_scalar_kernel (hf : Radial a f)
    (he : ∀ r, 0 < r → r * (f r - a) ≤ κ * (n * Real.log p))
    {z} (hz : Ω.Has (Probe.tap (up a) : Probe L.series c.I L.R) z)
    (hk : ∀ j ω, Red.mk (p^n) (z j ω) = 0) :
    Ω.Has (L.view c .id a f) z := by
  obtain ⟨ht,ha⟩ := World.has_tap.mp hz
  refine has_view_of_dvd hf (L.val_p.pow n) (by rwa [mul_left_comm]) ht ha
    (Eventually.of_forall fun j ω => ?_)
  simpa only [Nat.cast_pow] using Red.mk_eq_zero.mp (hk j ω)

end OAI.NumberTheory.Beal.ScaledModel
