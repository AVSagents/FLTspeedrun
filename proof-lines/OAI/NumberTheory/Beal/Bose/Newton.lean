module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Beal.Degree.PowerBody
import OAI.NumberTheory.Beal.Degree.LegSum

open scoped Classical
public noncomputable section

namespace OAI.NumberTheory.Beal.BoseSlice
open Real Filter Topology
variable {m n : ℕ}
/-- Total degree of a word. -/
@[expose] def degree (w : Fin n → Fin m) : Fin (n*m+1) :=
  ⟨∑ i, (w i).val, Nat.lt_add_one_of_le (by
    simpa using (Finset.sum_le_sum (s := Finset.univ) fun i _ => (w i).isLt.le))⟩

/-- Fixed-total-degree slice. -/
abbrev Slice m n D := {w : Fin n → Fin m // degree w = D}
theorem sum_val {D} (w : Slice m n D) : ∑ i, (w.val i).val = D.val := congrArg Fin.val w.property
theorem descent {D} {v w : Slice m n D} (h : v ≠ w) : ∃ i, v.val i < w.val i := by
  by_contra!
  have e := (Finset.sum_eq_sum_iff_of_le <| by grind).mp <| (sum_val w).trans (sum_val v).symm
  exact h.symm <| Subtype.ext <| by grind

private theorem slow a (h : ∀ n : ℕ, a^n ≤ n*m + (1 : ℝ)) : a ≤ 1 := by
  by_contra! ha
  have h0 : Tendsto (fun n : ℕ => (n*m+1) / a^n) atTop (𝓝 0) := by
    have c := (tendsto_pow_const_div_const_pow_of_one_lt 1 ha).mul_const (m : ℝ)
    simpa only [add_div, div_mul_eq_mul_div, pow_one, pow_zero, zero_mul, add_zero]
      using c.add (tendsto_pow_const_div_const_pow_of_one_lt 0 ha)
  exact not_le_of_gt zero_lt_one (ge_of_tendsto' h0 fun n =>
    (one_le_div (pow_pos (zero_lt_one.trans ha) n)).mpr (h n))

private theorem expansion (n : ℕ) (s d : ℝ) :
    (∑ j : Fin m, exp (-((j.val : ℝ) * s) / d)) ^ n =
      ∑ D, Nat.card (Slice m n D) * exp (-((D.val : ℝ) * s) / d) := by
  have e := Fintype.prod_sum (fun (_ : Fin n) (j : Fin m) =>
    exp (-((j.val : ℝ) * s) / d))
  rw [Finset.prod_const, Finset.card_univ, Fintype.card_fin] at e
  rw [e, ← Fintype.sum_fiberwise degree]
  refine Finset.sum_congr rfl fun D _ => ?_
  rw [Nat.card_eq_fintype_card, ← Finset.card_univ, ← nsmul_eq_mul, ← Finset.sum_const]
  exact Finset.sum_congr rfl fun w _ => by simp only
      [← exp_sum, div_eq_mul_inv, ← Finset.sum_mul, Finset.sum_neg_distrib, ← Nat.cast_sum,
      sum_val]

/-- Slice estimate implies sharp lower bound. -/
theorem lower {d s t : ℝ} (hd : 0 < d) (hs : 0 < s) (hm : 0 < m)
    (h : ∀ (n : ℕ) (D) [Nonempty (Slice m n D)],
      d * log (Nat.card (Slice m n D)) ≤ n*t + D.val*s) :
    boseCost d s - boseCost d (m*s) ≤ t := by
  have := NeZero.mk hm.ne'
  rw [boseCost_sub_nat hd.le hs hm, ← Fin.sum_univ_eq_sum_range, mul_comm d,
    ← le_div_iff₀ hd,
      log_le_iff_le_exp (Finset.sum_pos (fun _ _ => exp_pos _) Finset.univ_nonempty),
    ← div_le_one (exp_pos _)]
  apply slow (m := m)
  intro n
  rw [div_pow, expansion, div_le_iff₀ (pow_pos (exp_pos _) _), ← exp_nat_mul]
  calc
    _ ≤ ∑ _ : Fin (n*m+1), exp (n * (t / d)) := by
      refine Finset.sum_le_sum fun D _ => ?_
      rcases isEmpty_or_nonempty (Slice m n D) with hempty | hne
      · simpa only [Nat.card_of_isEmpty, Nat.cast_zero, zero_mul] using (exp_pos _).le
      · have hc : (0 : ℝ) < Nat.card (Slice m n D) := by exact_mod_cast Nat.card_pos
        rw [← log_le_iff_le_exp (mul_pos hc (exp_pos _)),
          log_mul hc.ne' (exp_pos _).ne', log_exp, ← mul_div_assoc, ← le_sub_iff_add_le,
          ← sub_div, le_div_iff₀ hd, sub_neg_eq_add, mul_comm _ d]
        exact h n D
    _ = _ := by simp

open Cone Finset
variable {L : PriceModel} {X D : Type} {M : Leg L X} {s : ℝ}
private theorem rescue_of_spikes [Costs] [Finite X] (c : Plane) : (∀ w : X, ∃ g ∈ M.space, L.av
    (g w) = exp (-s) ∧ ∀ v ≠ w, g v = 0) → (Body.tap L c id).FrameLE (M.atSite c) s :=
  fun h => by
    choose g hg hnorm hzero using h
    have hne (w : X) : g w w ≠ 0 := L.av.pos_iff.mp (by rw [hnorm]; positivity)
    suffices hp : ∀ f ∈ (Leg.tap L (id : X → X)).space, L.scl s • f ∈ M.space by
      simpa using Costs.leg_discount c _ (L.scl_ne_zero s) hp
    intro f hf
    let a (w : X) := (L.scl s / g w w) * f w
    have ha (w : X) : L.av (a w) ≤ 1 := by
      simpa [a, hnorm, map_div₀] using (L.mem_int.mp ((Leg.mem_tap.mp hf).1 w))
    let := Fintype.ofFinite X
    have eq : L.scl s • f = ∑ w, a w • g w := by
      funext v
      rw [Finset.sum_apply, sum_eq_single_of_mem v (mem_univ _)]
      · simp only [Pi.smul_apply, smul_eq_mul, a, mul_right_comm _ (f v) (g v v), div_mul_cancel₀ _
          (hne v)]
      · exact fun w _ hw => by rw [Pi.smul_apply, hzero w v hw.symm, smul_zero]
    simpa only [eq] using M.space.sum_mem (fun w _ => L.smul_mem (ha w) (hg w))

variable {u : L.K}
/-- A spike built from as many factors as the degree. -/
private theorem spike (hM : M.Closed) w [Fintype D] (hu : L.av u = exp (-s)) (t : D → X → L.K)
    (ht : ∀ d, u • t d ∈ M.space) (hnorm : ∀ d, L.av (t d w) = 1) (hk : ∀ v ≠ w, ∃ d, t d v = 0) :
    ∃ g ∈ M.space, L.av (g w) = exp (-(Fintype.card D * s)) ∧ ∀ v ≠ w, g v = 0 := by
  use ∏ d, u • t d, hM.subring.prod_mem fun d _ => ht d
  simp [prod_apply, map_prod, hnorm, hu, ← exp_nat_mul]
  intro v hv
  obtain ⟨d, hd⟩ := hk v hv
  simpa using prod_eq_zero (mem_univ d) <| by simp_all

private theorem factor_mem {y} (hy : u • y ∈ M.space) {z} (hz : L.av (u*z) ≤ 1) :
    u • (fun v => y v - z) ∈ M.space := by
  change u • (y - fun _ => z) ∈ _
  rw [smul_sub]
  exact M.space.sub_mem hy <| M.const_mem _ hz

private theorem int_mul (hs : 0 ≤ s) (hu : L.av u = exp (-s))
    {z : L.K} (hz : L.av z ≤ 1) : L.av (u*z) ≤ 1 := by
  simpa only [map_mul, hu] using (mul_le_of_le_one_left (L.av.nonneg _)
      (by simpa using hs)).trans hz

variable [Costs]


variable [Finite X] {Y : Type} [Finite Y] (c : Plane) (f : X → Y) in
/-- Single-coordinate rescue. -/
theorem rescue_label
    (hs : 0 ≤ s) (hu : L.av u = exp (-s)) {x : Y → L.K}
    (hx : ∀ i, L.av (x i) ≤ 1) (hsep : Pairwise fun i j => L.av (x i - x j) = 1) :
    (Body.tap L c f).FrameLE ((Leg.power L (fun z => u * x (f z))).atSite c)
      (((Nat.card Y : ℝ) - 1) * s) := by
  have h := (show (Body.tap L c id).FrameLE ((Leg.power L <| u • x).atSite c)
    <| (Nat.card Y - 1) * s from by
    apply rescue_of_spikes
    intro w
    let := Fintype.ofFinite Y
    have : Nonempty Y := .intro w
    exact (by simp [Fintype.card_pos] : (Nat.card Y : ℝ) - 1 = Fintype.card {v // v ≠ w}) ▸ spike
      (Leg.closed_power ..) w hu _
      (fun i => factor_mem (Leg.mem_power fun i => int_mul hs hu <| hx i) <| int_mul hs hu <| hx
        i.val)
      (fun i => hsep i.property.symm)
      fun v hv => ⟨.mk v hv, sub_self _⟩).comap f
  rw [Leg.comap_atSite, Leg.comap_power (f := u • x) (fun i => int_mul hs hu (hx i)),
    Body.comap_tap] at h
  exact h

/-- Multivariate rescue at the slice's total degree. -/
theorem rescue_slice (c : Plane) (hs : 0 ≤ s) (hu : L.av u = exp (-s)) {x : Fin m → L.K}
    (hx : ∀ i, L.av (x i) ≤ 1) (hsep : Pairwise fun i j => L.av (x i - x j) = 1) (k : Fin (n*m+1)) :
    (Body.tap L c id).FrameLE
      (∑ i, (Leg.power L (fun v : Slice m n k => u * x (v.val i))).atSite c)
      (k.val * s) := by
  let y (i) (v : Slice m n k) := x (v.val i)
  let M := ∑ i, Leg.power L (u • y i)
  rw [← Leg.place_sum]
  apply rescue_of_spikes (M := M)
  intro w
  have mem (i) : u • y i ∈ M.space := by
    have h : Leg.power L (u • y i) ≤ M :=
      single_le_sum (f := fun j => Leg.power L (u • y j)) (by simp) (mem_univ i)
    exact h (Leg.mem_power (fun v => int_mul hs hu (hx (v.val i))))
  let J := Σ i, Fin (w.val i).val
  let lab (j : J) : Fin m := ⟨j.2.val, j.2.isLt.trans (w.val j.1).isLt⟩
  exact (by simp [J, sum_val] : Fintype.card J = k.val) ▸ spike (Leg.Closed.sum
      (fun _ _ => Leg.closed_power ..)) w hu (fun j v => y j.1 v - x
      (lab j))
    (fun j => factor_mem (mem j.1) (int_mul hs hu (hx (lab j))))
    (fun j => hsep (Fin.ne_of_gt j.2.isLt)) fun v hv =>
        (descent hv).elim fun i hi => ⟨⟨i, ⟨_, hi⟩⟩, sub_self _⟩
end OAI.NumberTheory.Beal.BoseSlice
