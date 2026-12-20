module -- Revised for ShortFLT7, adapted from OpenAI.

public import OAI.NumberTheory.Beal.Cyclic.Directions
public import OAI.NumberTheory.Beal.WeightedSum
import Mathlib.Analysis.Real.Pi.Bounds

@[expose] public noncomputable section

namespace OAI.NumberTheory.Beal.Cyclic.Bridge

open Spectral Weighted NumberField OAI.NumberTheory.Transcendence.Arith
open Filter Topology Real
open scoped ComplexConjugate Matrix BigOperators
variable {K : Type} [Field K] [NumberField K]

section

variable (s : Shape)

def size (σ : K →+* ℂ) (y : Fin 2 → K) : ℝ :=
  s.Q (fun i ↦ σ (y i))

omit [NumberField K] in
lemma size_pos (σ : K →+* ℂ) {y : Fin 2 → K} (hy : y ≠ 0) :
    0 < size s σ y := by
  apply s.Q_pos
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hy
  exact Function.ne_iff.mpr ⟨i, (map_ne_zero σ).mpr hi⟩

omit [NumberField K] in
lemma size_smul (σ : K →+* ℂ) (a : K) (y : Fin 2 → K) :
    size s σ (a • y) = ‖σ a‖^2 * size s σ y := by
  simp only [size, Pi.smul_apply, smul_eq_mul, map_mul]
  exact s.Q_smul _ _

/-- Double logarithmic height with chosen metric. -/
def ht (y : Fin 2 → K) : ℝ :=
  (𝔼 σ : K →+* ℂ, log (size s σ y)) - 2 * wsum (fun v ↦ delta v y)

lemma ht_smul {a : K} (ha : a ≠ 0) {y : Fin 2 → K} (hy : y ≠ 0) :
    ht s (a • y) = ht s y := by
  have he (σ : K →+* ℂ) : log (size s σ (a • y)) =
      2 * log ‖σ a‖ + log (size s σ y) := by
    rw [size_smul, log_mul (by simp [ha]) (size_pos s σ hy).ne', log_pow]
    norm_num
  have hd := (total_log a).neg.add (total_wsum (finite_delta y))
  rw [neg_neg] at hd
  unfold ht
  rw [(hd.congr (fun v ↦ (delta_smul v hy ha).symm)).eq]
  simp only [he, Finset.expect_add_distrib, ← Finset.mul_expect]
  ring

open Shape
open scoped nonZeroDivisors

/-- For rational fourth powers, all the possible conjugates have the same norm. -/
structure Framed (y : Fin 2 → K) (L : ℝ) : Prop where
  ne_zero : y ≠ 0
  square_case : s = square
  factor : L = 4.001
  data : ∃ w z : K, square.Root w ∧ y = square.row w z ∧
    ∀ τ : Gal(K/ℚ), (τ z)^4 = z^4

variable {s}

variable {ι : Type} [Fintype ι]

private def lift (x : Fin 2 → 𝓞 K) : Fin 2 → K :=
  fun i ↦ x i

private def orbit (v : ι → Fin 2 → 𝓞 K) (i : ι) : Prop :=
  ∀ τ : Gal(K/ℚ), ∃ j, ∀ k, (v j k : K) = τ (v i k)

private theorem clear_denoms {κ : Type} [Finite κ] (u : κ → K) :
    ∃ d : ℤ, d ≠ 0 ∧ ∃ v : κ → 𝓞 K, ∀ i, v i = d * u i := by
  obtain ⟨⟨b, d, hd, hb⟩, hi⟩ := IsLocalization.exist_integer_multiples_of_finite
    (Algebra.algebraMapSubmonoid (𝓞 K) ℤ⁰) u
  subst b
  choose v hv using hi
  refine ⟨d, nonZeroDivisors.ne_zero hd, v, fun i ↦ ?_⟩
  simpa [Algebra.smul_def] using hv i

private def outer (σ : K →+* ℂ) (y : Fin 2 → K) (r t : Fin 2) : ℂ :=
  conj (σ (y r)) * σ (y t)

private def gram (σ : K →+* ℂ) (v : ι → Fin 2 → 𝓞 K) : Matrix (Fin 2) (Fin 2) ℂ :=
  1 + Matrix.of (fun r t ↦ ∑ j, outer σ (lift (v j)) r t)


private abbrev J := Bool × Bool × Bool

private def rows (w z : K) (j : J) :=
  let a := bif j.2.2 then w*z else z
  square.row (bif j.1 then -w else w) (bif j.2.1 then -a else a)

private def base : J := (false, false, false)

private lemma closed {w z : K} (hw : square.Root w)
    (hz : ∀ τ : Gal(K/ℚ), (τ z)^4 = z^4) (τ : Gal(K/ℚ)) :
    ∃ j, ∀ k, rows w z j k = τ (square.row w z k) := by
  have h₁ : ∃ b : Bool, (bif b then -w else w) = τ w := by
    rcases hw.cases (hw.map τ.toRingHom) with h|h
    · exact ⟨false,h.symm⟩
    · exact ⟨true,by simpa [e] using h.symm⟩
  have h₂ : ∃ c : Bool, (bif c then w*z else z)^2 = (τ z)^2 := by
    have h := hz τ
    rw [show 4 = 2*2 by decide, pow_mul, pow_mul, sq_eq_sq_iff_eq_or_eq_neg] at h
    rcases h with h|h
    · exact ⟨false,h.symm⟩
    · refine ⟨true, ?_⟩
      have hw' : w^2 = -1 := by simpa [Root, e, eq_neg_iff_add_eq_zero] using hw
      simp [mul_pow, hw', h]
  obtain ⟨b,hb⟩ := h₁
  obtain ⟨c,hc⟩ := h₂
  obtain ⟨d,hd⟩ : ∃ d : Bool,
      (bif d then -(bif c then w*z else z) else (bif c then w*z else z)) = τ z := by
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp hc with h|h
    · exact ⟨false,h⟩
    · exact ⟨true,neg_eq_iff_eq_neg.mpr h⟩
  exact ⟨(b,d,c),
      fun k ↦ by simp only [rows, hb, hd]; exact (square.map_row τ.toRingHom _ _ _).symm⟩

omit [NumberField K] in
private lemma sum_rows (σ : K →+* ℂ) {w : K} (hw : square.Root w) (z : K) (r t : Fin 2) :
    ∑ j, outer σ (rows w z j) r t =
      4 * (size square σ (square.row w z) : ℂ) * (1 : Matrix (Fin 2) (Fin 2) ℂ) r t := by
  have hc : conj (σ w) = -σ w := by simpa [e] using (hw.map σ).conj
  have he : σ w ^ 2 = -1 := by simpa [Root, e, eq_neg_iff_add_eq_zero] using hw.map σ
  simp only [size, map_row, Q_row square (hw.map σ), Complex.ofReal_mul,
    Complex.ofReal_ofNat, Complex.ofReal_add, Complex.ofReal_one, Complex.ofReal_pow,
    ← Complex.conj_mul', Fintype.sum_prod_type, Fintype.sum_bool]
  fin_cases r <;> fin_cases t <;>
    simp [outer, rows, row, e, hc] <;> ring_nf <;>
    simp [he, show σ w ^ 4 = 1 by linear_combination (σ w ^ 2 - 1) * he] <;> ring

/-- A single common denominator preserves the exact Gram identity. -/
private lemma frame {w : K} (hw : square.Root w) (z : K)
    (hz : ∀ τ : Gal(K/ℚ), (τ z)^4 = z^4) :
    ∃ u : J → Fin 2 → 𝓞 K, orbit u base ∧
      (∃ a : K, a ≠ 0 ∧ lift (u base) = a • square.row w z) ∧
      ∀ σ : K →+* ℂ, let H := size square σ (lift (u base))
                     1000 ≤ H ∧ gram σ u = ((1 + 4*H : ℝ) : ℂ) • 1 := by
  obtain ⟨d,hd,v,hv⟩ := clear_denoms (K := K) (fun i : J × Fin 2 ↦ rows w z i.1 i.2)
  let a := 32 * (d:K)
  let u (j : J) (k : Fin 2) : 𝓞 K := 32 * v (j,k)
  have hu (j : J) (k : Fin 2) : (u j k : K) = a * rows w z j k := by
    simp [u, hv, a, mul_assoc, map_ofNat]
  have hb : lift (u base) = a • square.row w z := funext (hu base)
  refine ⟨u, ?_, ⟨a, by simp [a,hd], hb⟩, fun σ ↦ ?_⟩
  · intro τ
    obtain ⟨j,hj⟩ := closed hw hz τ
    exact ⟨j, fun k ↦ by rw [hu, hu, hj, map_mul]; simp [a, map_ofNat, rows, base]⟩
  dsimp only
  rw [hb, size_smul]
  constructor
  · simp only [a, size, map_row, Q_row square (hw.map σ), map_mul, map_intCast,
      map_ofNat, norm_mul, Complex.norm_ofNat, Complex.norm_intCast, mul_pow]
    have hd' : (1 : ℝ) ≤ |(d:ℝ)| := by exact_mod_cast Int.one_le_abs hd
    nlinarith [sq_nonneg ‖σ z‖, mul_nonneg (sq_nonneg |(d:ℝ)|) (sq_nonneg ‖σ z‖)]
  · ext r t
    have h (j : J) : outer σ (lift (u j)) r t =
        (‖σ a‖:ℂ)^2 * outer σ (rows w z j) r t := by
      rw [← Complex.conj_mul']
      simp only [outer, lift, hu, map_mul]
      ring
    simp only [gram, Matrix.add_apply, Matrix.of_apply, h, ← Finset.mul_sum,
      sum_rows σ hw, Matrix.smul_apply, smul_eq_mul]
    push_cast
    ring

private def rebate (s : Shape) (y : Fin 2 → K) (σ : K →+* ℂ)
    (M : Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  log ‖M.det‖ / 2 - log (size s σ y)

private def charge (band : Band) (F : Flag) (c : ℝ) : ℝ :=
  F.psi band - F.w * c

private lemma input_le (s : Shape) (b : Input K) (hb : b.Bound) :
    wsum (fun v ↦ charge b.band (b.flag v) (b.S v)) ≤
      b.band.width * (ht s (lift b.x) + (𝔼 σ, rebate s (lift b.x) σ (b.Xi σ))
        + 2 * b.band.len + 4 * theta b.band) := by
  have hc := total_wsum (f := fun v ↦ charge b.band (b.flag v) (b.S v))
    (b.finite_psi.sub (b.finite_w.mul_left b.S))
  have h := hc.add ((total_wsum b.finite_δ).mul (2 * b.band.width))
  have he (v) : charge b.band (b.flag v) (b.S v) + 2 * b.band.width * b.δ v =
      (b.flag v).psi b.band + 2 * b.band.width * b.δ v - (b.flag v).w * b.S v := by
    unfold charge; ring
  have he' := (h.congr he).eq
  rw [wsum] at he'
  rw [Input.Bound, he'] at hb
  unfold rebate ht
  rw [Finset.expect_sub_distrib]
  change _ + 2 * b.band.width * wsum (fun v ↦ delta v (lift b.x)) ≤ _ at hb
  grind [Input.j]

private lemma padded_le [IsGalois ℚ K] [IsTotallyComplex K] (hsi : SpectralInequality)
    (s : Shape) (band : Band) (F : FinPlace K → Flag) (u : ι → Fin 2 → 𝓞 K) (i : ι)
    (hstable : Stable band F) (hf : ∀ᶠ v in cofinite, (F v).Null)
    (hor : orbit u i)
    (hu : lift (u i) ≠ 0)
    (hfits : ∀ v, (F v).Fits v (lift (u i))) :
    wsum (fun v ↦ charge band (F v) (𝔼 σ, (F v).fee (gram σ u))) ≤
      band.width * (ht s (lift (u i)) + (𝔼 σ, rebate s (lift (u i)) σ (gram σ u))
        + 2 * band.len + 4 * theta band) := by
  choose j hj using hor
  let e := Fintype.equivFin ι
  let L := Matrix.of (Sum.elim (u ∘ ⇑e.symm) (fun _ : Fin 2 ↦ 0))
  let b : Input K := {
    band
    x := u i
    x_ne_zero := fun h ↦ hu (by rw [h]; rfl)
    flag := F
    fits := hfits
    stable := hstable
    finite := eventually_cofinite.mp hf
    m := Fintype.card ι
    L
    slot := fun τ ↦ .inl (e (j τ))
    slot_eq := fun τ k ↦ by simpa [L] using hj τ k
    Ldummy := fun _ _ ↦ rfl
  }
  have hXi (σ) : b.Xi σ = gram σ u := by
    unfold Input.Xi gram
    dsimp only
    congr 1
    ext r t
    rw [Matrix.mul_apply, Fintype.sum_sum_type]
    simpa [b, L, outer, lift] using e.symm.sum_comp (fun i ↦ outer σ (lift (u i)) r t)
  simpa only [Input.S, hXi] using input_le s b (hsi b)

/-- Stable frame bound. -/
theorem stable_le [IsGalois ℚ K] [IsTotallyComplex K] (hsi : SpectralInequality)
    (band : Band) (F : FinPlace K → Flag) {y : Fin 2 → K} {L : ℝ}
    (hy : Framed s y L)
    (hstable : Stable band F) (hf : ∀ᶠ v in cofinite, (F v).Null)
    (hfits : ∀ v, (F v).Fits v y) :
    wsum (fun v ↦ (F v).psi band - (F v).w * s.penalty (F v)) ≤
      band.width * (ht s y + log L + 2 * band.len + 4 * theta band) := by

  obtain ⟨hne,rfl,rfl,w,z,hw,rfl,hz⟩ := hy
  obtain ⟨u,ho,⟨a,ha,hu⟩,hg⟩ := frame hw z hz
  have hn : lift (u base) ≠ 0 := by rw [hu]; exact smul_ne_zero ha hne
  have h := padded_le hsi square band F u base hstable hf ho hn (by
    rw [hu]; exact fun v ↦ (hfits v).smul ha)
  have fee (v : FinPlace K) (σ : K →+* ℂ) :
      (F v).fee (gram σ u) = square.penalty (F v) := by
    rw [(hg σ).2, scalar_fee _ (by linarith only [(hg σ).1])]
  simp only [fee, Finset.expect_const Finset.univ_nonempty, hu, ht_smul square ha hne] at h
  apply h.trans
  have hb := band.width_pos
  have hreb : (𝔼 σ, rebate square (a • square.row w z) σ (gram σ u)) ≤ log 4.001 := by
    apply Finset.expect_le Finset.univ_nonempty
    intro σ _
    let H := size square σ (lift (u base))
    have hH : 1000 ≤ H := (hg σ).1
    have hp : 0 < H := by linarith
    have hp' : 0 < 1 + 4*H := by positivity
    rw [rebate, ← hu, (hg σ).2, Matrix.det_smul, Matrix.det_one, mul_one, norm_pow,
      log_pow, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hp', Fintype.card_fin]
    change (↑(2:ℕ) : ℝ) * log (1+4*H) / 2 - log H ≤ _
    rw [Nat.cast_ofNat, mul_div_cancel_left₀ _ (by norm_num : (2:ℝ) ≠ 0),
      ← log_div hp'.ne' hp.ne']
    exact log_le_log (by positivity) ((div_le_iff₀ hp).mpr (by linarith))
  gcongr

end

section

private lemma log_lower : 3.65 ≤ 2 * log (2 * π) := by
  have cmp := log_le_sub_one_of_pos (show (0:ℝ) < 2^5 / (2*π)^2 by positivity)
  have bound : (2:ℝ)^5 / (2*π)^2 ≤ 0.812 := by
    rw [div_le_iff₀ (by positivity)]
    nlinarith [pi_gt_d2]
  rw [log_div (by positivity) (by positivity), log_pow, log_pow] at cmp
  linarith only [cmp, bound, log_two_gt_d9]

private lemma budget_lower {q : ℝ} (hq : 1 < q) :
    2 * (freq q hq).len + 4 * theta (freq q hq) ≤ budget q := by
  simp [freq, Band.len, theta, budget]
  rw [log_mul (by positivity) (by positivity), log_exp]
  linarith only [log_lower, one_half_lt_eulerMascheroniConstant]

private lemma width_eq {q : ℝ} (hq : 1 < q) : (freq q hq).width = q - 1 := by
  simp [freq, Band.width]

private def depth (A : Flag) (y : Fin 2 → K) (v : FinPlace K) : ℝ :=
  -log (v.abv (A.cross y)) - delta v y

variable {y : Fin 2 → K}

private lemma depth_nonneg (A : Flag) (hA : A.cross y ≠ 0) (v : FinPlace K) :
    0 ≤ depth A y v :=
  sub_nonneg.mpr (neg_le_neg (log_le_log (v.abv.pos hA) (A.abv_cross_le ..)))

private lemma total_depth (s : Shape) (A : Flag) (hA : A.cross y ≠ 0) (hy : y ≠ 0) :
    ∃ D, Weighted.Total (depth A y) D ∧ D ≤ ht s y / 2 + s.penalty A := by
  refine ⟨_, (total_log (A.cross y)).neg.sub (total_wsum (finite_delta y)), ?_⟩
  have h (σ : K →+* ℂ) : log ‖σ (A.cross y)‖ ≤ log (size s σ y) / 2 + s.penalty A := by
    have hw : ‖σ (A.cross y)‖^2 ≤ s.Q (fun k ↦ A.α k) * size s σ y := by
      rw [A.map_cross]
      exact s.wedge_le (fun i ↦ A.α i) (fun i ↦ σ (y i))
    have hl := log_le_log (pow_pos (norm_pos_iff.mpr ((map_ne_zero σ).mpr hA)) 2) hw
    rw [log_pow, log_mul (s.Q_pos A.α_ne_zero).ne' (size_pos s σ hy).ne'] at hl
    grind [s.penalty_eq, Nat.cast_ofNat]
  have he := Finset.expect_le_expect (s := Finset.univ) (fun σ _ ↦ h σ)
  rw [Finset.expect_add_distrib, Finset.expect_const Finset.univ_nonempty,
    ← Finset.expect_div] at he
  unfold ht
  linarith only [he]

private lemma depth_ge (A B : Flag) (hA : A.cross y ≠ 0)
    {z : Fin 2 → K} (hz : z ≠ 0) (ha : A.cross z = 0) (hb : B.cross z = 0)
    (v : FinPlace K) (hf : B.Fits v y) :
    B.c ≤ depth A y v := by
  let a : Fin 2 → K := fun i ↦ A.α i
  have hz' : z = A.pivot z • a := funext fun i ↦ by
    simpa only [ha, zero_mul, add_zero, Pi.smul_apply, smul_eq_mul, a] using A.coords z i
  have hp : A.pivot z ≠ 0 := fun he ↦ hz (by rw [hz', he, zero_smul])
  rw [hz', B.cross_smul] at hb
  have hu (i) : (A.α i : K) = B.pivot a * B.α i := by
    simpa only [show B.cross a = 0 from (mul_eq_zero.mp hb).resolve_left hp,
      zero_mul, add_zero] using B.coords a i
  have he : A.cross y = B.pivot a * B.cross y := by
    rw [Flag.cross, hu, hu, mul_assoc, mul_assoc, ← mul_sub, Flag.cross]
  have hx : v.abv (A.cross y) ≤ v.abv (B.cross y) := by
    have hc (i) : v.abv (a i) ≤ 1 := (v.isNonarchimedean.apply_intCast_le_one (map_zero_le v.abv 1)
        (map_one v.abv) v.abv.map_neg)
    rw [he, map_mul]
    exact mul_le_of_le_one_left (v.abv.nonneg _)
      ((B.abv_pivot_le ..).trans (max_le (hc _) (hc _)))
  have hl := log_le_log (v.abv.pos hA) (hx.trans hf.abv_cross)
  rw [log_mul (by positivity) (v.abv.pos hf.1).ne', log_exp] at hl
  grind [depth, hf.delta_eq]

structure Admissible (s : Shape) (q : ℝ) (hq : 1 < q)
    (y : Fin 2 → K) (F : FinPlace K → Flag) (g : FinPlace K → ℝ) : Prop where
  fits : ∀ v, (F v).Fits v y
  cross : ∀ v, 0 < (F v).w → (F v).cross y ≠ 0
  credible : ∀ v, Credible (F v) (s.penalty (F v)) q hq (g v)
  finite : ∀ᶠ v in cofinite, (F v).Null

namespace Admissible

variable {s : Shape} {q : ℝ} {hq : 1 < q} {F : FinPlace K → Flag} {g : FinPlace K → ℝ}

private lemma exp_factor {H σ : ℝ} (hH : 8 ≤ H) (hσ : 0 ≤ σ) :
    exp (-σ / 2) * (H / 2 + σ) ≤ H / 2 := by
  have hH' : 4 ≤ H := by linarith
  have hH'' : 0 ≤ H := by linarith
  rw [neg_div, exp_neg, inv_mul_le_iff₀ (exp_pos _)]
  linear_combination (σ / 4) * hH' + (H / 2) * add_one_le_exp (σ / 2)

open scoped Classical

private lemma line_le (h : Admissible s q hq y F g)
    (hy : y ≠ 0) {H : ℝ} (hH : 8 ≤ H) (hh : ht s y ≤ H)
    (z : Fin 2 → K) (hz : z ≠ 0) :
    ∃ l ≤ sqrt q * (H / 2), Weighted.Total
      (fun v ↦ if (F v).cross z = 0 then (F v).w else 0) l := by
  let f v := if (F v).cross z = 0 then (F v).w else 0
  have ht : Weighted.Total f (wsum f) := total_wsum' (by
    filter_upwards [h.finite] with v hv
    simp [f, hv.1])
  refine ⟨_, ?_, ht⟩
  let S : Set (FinPlace K) := {v | (F v).cross z = 0 ∧ 0 < (F v).w}
  have ho (v) (hv : v ∉ S) : f v ≤ 0 := by
    grind
  by_cases hem : ¬S.Nonempty
  · have hH' : 0 ≤ H := by linarith
    exact (ht.le total_zero (fun v ↦ ho v (fun hv ↦ hem ⟨v, hv⟩))).trans (by positivity)
  have hf : S.Finite :=
    (eventually_cofinite.mp h.finite).subset (fun v hv hn ↦ hv.2.ne' hn.1)
  obtain ⟨w, ⟨hw, hp⟩, hw'⟩ :=
    Set.exists_min_image S (fun v ↦ s.penalty (F v)) hf (not_not.mp hem)
  obtain ⟨D, hD, hle⟩ := total_depth s (F w) (h.cross w hp) hy
  let σ := s.penalty (F w)
  refine (ht.le (hD.mul (sqrt q * exp (-σ / 2))) ?_).trans ?_
  · intro v
    have hd := depth_nonneg (F w) (h.cross w hp) v
    by_cases hv : v ∈ S
    · simp only [f, ite_eq_left hv.1]
      refine (h.credible v).bound_w.trans ?_
      have := (F v).c_nonneg
      gcongr
      · exact hw' v hv
      · exact depth_ge _ _ (h.cross w hp) hz hw hv.1 v (h.fits v)
    exact (ho v hv).trans (by positivity)
  · rw [mul_assoc]
    apply mul_le_mul_of_nonneg_left _ (sqrt_nonneg _)
    apply le_trans _ (exp_factor hH ((h.credible w).nonneg hp))
    exact mul_le_mul_of_nonneg_left (hle.trans (by gcongr)) (exp_pos _).le

private lemma stable_of_large (h : Admissible s q hq y F g) (hy : y ≠ 0)
    {H W : ℝ} (hH : 8 ≤ H) (hh : ht s y ≤ H)
    (hw : Weighted.Total (fun v ↦ (F v).w) W)
    (hl : sqrt q * H + 2 * (q - 1) < W) :
    Stable (freq q hq) F := by
  refine ⟨W / 2 - sqrt q * (H / 2), ?_, fun z hz ↦ ?_⟩
  · rw [width_eq]; linarith only [hl]
  obtain ⟨l, hle, ht⟩ := h.line_le hy hH hh z hz
  apply (sub_le_sub_left hle (W / 2)).trans
  apply le_of_eq
  rw [← ((hw.div 2).sub ht).eq]
  exact finsum_congr fun v ↦ by dsimp only; split <;> ring

private lemma small_bound {q H W : ℝ} (hq : 1 < q) (hH : 8 ≤ H)
    (hW : W ≤ sqrt q * H + 2 * (q - 1)) :
    2 * (1 - 1 / sqrt q) * W ≤ (q - 1) * H := by
  obtain ⟨r, hr, hr', hrq⟩ : ∃ r : ℝ, r = sqrt q ∧ 1 < r ∧ q = r^2 :=
    ⟨_, rfl, (lt_sqrt zero_le_one).mpr (by linarith), (sq_sqrt (by linarith)).symm⟩
  have hr0 : 0 < r := by linarith
  rw [← hr, hrq] at hW ⊢
  rw [one_sub_div hr0.ne', ← mul_div_assoc, div_mul_eq_mul_div, div_le_iff₀ hr0]
  have : 0 < r - 1 := by linarith
  linear_combination 2 * (r - 1) * hW + (r - 1)^2 * r * hH + 4 * (r - 1)^2 * hr'.le

/-- Global bound for admissible frame data with no stability hypothesis. -/
theorem bound [IsGalois ℚ K] [IsTotallyComplex K]
    (h : Admissible s q hq y F g) (hsi : SpectralInequality)
    {H L G : ℝ} (hy : Framed s y L) (hH : 8 ≤ H) (hh : ht s y ≤ H)
    (hg : Weighted.Total g G) :
    G ≤ H + max 0 (log L + budget q) := by
  have hq' : 0 < q - 1 := sub_pos.mpr hq
  let W := wsum (fun v ↦ (F v).w)
  have hw : Weighted.Total (fun v ↦ (F v).w) W :=
    total_wsum' (h.finite.mono fun v hv ↦ hv.1)
  rcases le_or_gt W (sqrt q * H + 2 * (q - 1)) with hW | hW
  · apply le_trans _ (le_add_of_nonneg_right (le_max_left ..))
    exact le_of_mul_le_mul_left
      (((hg.mul _).le (hw.mul _) (fun v ↦ (h.credible v).bound_g)).trans
        (small_bound hq hH hW)) hq'
  have hu := stable_le hsi (freq q hq) F hy
    (h.stable_of_large hy.ne_zero hH hh hw hW) h.finite h.fits
  rw [width_eq] at hu
  apply le_of_mul_le_mul_left _ hq'
  refine (((hg.mul _).le (total_wsum' ?_) (fun v ↦ (h.credible v).gain)).trans hu).trans ?_
  · filter_upwards [h.finite] with v hv
    simp [hv.1, hv.psi_eq_zero]
  · apply mul_le_mul_of_nonneg_left _ hq'.le
    linear_combination hh + budget_lower hq + le_max_right 0 (log L + budget q)

end Admissible

end

private def lp (v : FinPlace K) := log v.resPrime.val

private lemma lp_pos (v : FinPlace K) : 0 < lp v :=
  log_pos (by exact_mod_cast v.resPrime.property.one_lt)

private lemma total_primes (K : Type) [Field K] [NumberField K]
    {g : Nat.Primes → ℝ} (hg : g.HasFiniteSupport) :
    Weighted.Total (fun v : FinPlace K ↦ g v.resPrime * lp v) (primeSum g) :=
  total_resPrime K (hg.mul_left (fun p ↦ log p.val))

open Shape

variable {w z : K} {X Y : ℤ} {A q : ℝ}

private def corr (w z : K) (v : FinPlace K) : ℝ :=
  square.corr (v.embedding w) (v.embedding z)

/-- For the primitive pair X,Y, the height correction at every finite place
is determined by the single denominator Y. -/
private lemma finite_eq (hy : Y ≠ 0) (hz : z^4 * Y = (X:K))
    (v : FinPlace K) (hp : max ‖v.embedding X‖ ‖v.embedding Y‖ = 1) :
    2 * delta v (square.row w z) - log (v.abv Y) / 2 = 2 * corr w z v := by
  rw [v.norm_embedding, v.norm_embedding, ← hz, map_mul, map_pow] at hp
  have he : (max 1 (v.abv z))^4 * v.abv Y = 1 := by
    rw [show (max 1 (v.abv z))^4 = max (v.abv z ^ 4) 1 by
      rcases le_total 1 (v.abv z) with h | h
      · rw [max_eq_right h, max_eq_left (one_le_pow₀ h)]
      · rw [max_eq_left h, one_pow, max_eq_right (pow_le_one₀ (v.abv.nonneg _) h)],
      max_mul_of_nonneg _ _ (v.abv.nonneg _), one_mul]
    exact hp
  have hl := congrArg log he
  rw [log_mul (by positivity) (v.abv.pos (by exact_mod_cast hy)).ne', log_pow,
    log_one, Nat.cast_ofNat] at hl
  rw [corr, Shape.corr, ← square.map_row, ← square.map_row]
  simp only [v.norm_embedding, Spectral.delta]
  linear_combination -hl / 2

private lemma total_correction (hw : square.Root w) (hy : Y ≠ 0) (hz : z^4 * Y = (X:K))
    (hp : ∀ v : FinPlace K, max ‖v.embedding X‖ ‖v.embedding Y‖ = 1)
    (hA : log (√‖(X:ℂ)‖ + √‖(Y:ℂ)‖) ≤ A) :
    ∃ C, Weighted.Total (fun v ↦ 2 * corr w z v) C ∧
      ht square (square.row w z) ≤ A + square.delta - C := by
  have hd := (total_wsum (finite_delta (square.row w z))).mul 2
  refine ⟨_, (hd.sub ((total_log (Y:K)).div 2)).congr (fun v ↦ finite_eq hy hz v (hp v)), ?_⟩
  have he (σ : K →+* ℂ) :
      log (size square σ (square.row w z)) + log ‖σ Y‖ / 2 ≤ square.delta + A := by
    have h : ‖(X:ℂ)‖ = ‖σ z‖^4 * ‖(Y:ℂ)‖ := by
      simpa using congrArg (fun x ↦ ‖σ x‖) hz.symm
    refine le_trans ?_ (add_le_add le_rfl hA)
    have hp' : 0 < ‖(Y:ℂ)‖ := norm_pos_iff.mpr (by exact_mod_cast hy)
    simp only [size, map_row]
    rw [h, sqrt_mul (by positivity), show 4 = 2*2 by decide, pow_mul, sqrt_sq (by positivity),
      ← add_one_mul, Q_row square (hw.map σ), square.delta_eq,
      map_intCast, log_mul (by norm_num) (by positivity), log_mul (by positivity) (by positivity),
      log_sqrt hp'.le, add_comm (‖σ z‖^2), add_assoc]
  have h := Finset.expect_le Finset.univ_nonempty (fun σ _ ↦ he σ)
  rw [Finset.expect_add_distrib, ← Finset.expect_div] at h
  unfold ht
  linear_combination h

private lemma eventually_norm (x : K) (hx : x ≠ 0) :
    ∀ᶠ v : FinPlace K in cofinite, ‖v.embedding x‖ = 1 := by
  simpa using Place.eventually_iff_fin.mp (Place.eventually_one hx)

private lemma single_bound [IsGalois ℚ K] [IsTotallyComplex K]
    (hsi : SpectralInequality) (hlb : LocalBridge) (hq : 1 < q)
    (hx : X ≠ 0) (hy : Y ≠ 0) (hne : X ≠ Y) (hw : square.Root w) (hz : z^4 * Y = (X:K))
    (hp : ∀ v : FinPlace K, max ‖v.embedding X‖ ‖v.embedding Y‖ = 1)
    (hA : log (√‖(X:ℂ)‖ + √‖(Y:ℂ)‖) ≤ A) (hbig : 9 ≤ A)
    {d : FinPlace K → ℝ}
    (hd : ∀ v : FinPlace K, square.Local v.resPrime q (v.embedding (z^2)) (d v)) :
    (∀ᶠ v in cofinite, d v ≤ 0) ∧
    ((∀ᶠ v in cofinite, d v = 0) →
      wsum (fun v ↦ d v * lp v) ≤ A + square.delta + max 0 (log 4.001 + budget q)) := by
  have hz4 : (z^2)^2 = (X:K) / Y := by
    rw [← pow_mul]; exact (eq_div_iff (by exact_mod_cast hy)).mpr hz
  have h₀ : z^2 ≠ 0 := by
    intro h; rw [h, zero_pow (by decide)] at hz4
    exact div_ne_zero (by exact_mod_cast hx) (by exact_mod_cast hy) hz4.symm
  have h₁ : z^2 ≠ 1 ∧ z^2 ≠ -1 := by
    have h : (X:K) / Y ≠ 1 :=
        mt (div_eq_one_iff_eq (by exact_mod_cast hy)).mp (by exact_mod_cast hne)
    constructor <;> intro e <;> apply h <;> simp [← hz4, e]
  have hh (v : FinPlace K) :=
    hlb square v.resPrime q hq (v.embedding w) (v.embedding z) (v.embedding (z^2)) (d v)
      (hw.map _) (by rw [map_pow]; rfl) ((map_ne_zero _).mpr h₀)
      (by simpa using v.embedding.injective.ne h₁.1)
      (by simpa using v.embedding.injective.ne h₁.2) (hd v)
  choose F hfits hc hn he using fun v ↦ (hh v).2
  have hf : ∀ᶠ v in cofinite, d v ≤ 0 ∧ (d v = 0 → (F v).Null) := by
    have ht : ∀ᶠ v : FinPlace K in cofinite, v.resPrime.val ≠ square.n := by
      simpa [eventually_cofinite] using FinPlace.finite_resPrime K square.n
    filter_upwards [ht, eventually_norm (z^2 - 1) (sub_ne_zero.mpr h₁.1),
      eventually_norm (z^2 + 1) (by simpa only [← sub_neg_eq_add, ne_eq, sub_eq_zero]
        using h₁.2)] with v hv ha hb
    rw [map_sub, map_one] at ha
    rw [map_add, map_one] at hb
    exact he v hv ha hb
  refine ⟨hf.mono (fun v h ↦ h.1), fun he' ↦ ?_⟩
  have hF : Admissible square q hq (square.row w z) F
      (fun v ↦ d v * lp v - 2 * corr w z v) := by
    refine ⟨?_, ?_, hc, ?_⟩
    · intro v
      rw [Flag.fits_iff]
      simpa only [square.map_row v.embedding] using hfits v
    · intro v hv h
      apply hn v hv
      simpa only [Flag.map_cross, square.map_row v.embedding, map_zero] using congrArg v.embedding h
    · filter_upwards [hf, he'] with v hv h
      exact hv.2 h
  have hfr : Framed square (square.row w z) 4.001 := by
    refine ⟨?_, rfl, rfl, w, z, hw, rfl, ?_⟩
    · exact Function.ne_iff.mpr ⟨0, sub_ne_zero.mpr fun h ↦ h₁.1 (by rw [← h, one_pow])⟩
    · rw [← pow_mul] at hz4
      intro τ
      rw [← map_pow, show z^4 = (X:K) / Y from hz4, map_div₀, map_intCast, map_intCast]
  obtain ⟨C, hC, hht⟩ := total_correction hw hy hz hp hA
  have hcle := hC.le ((total_primes K HasPrimeSum.two.fin).mul 2) fun v ↦
    mul_le_mul_of_nonneg_left (hh v).1 (by norm_num)
  rw [HasPrimeSum.two.eq] at hcle
  have hH : 8 ≤ A + square.delta - C := by
    rw [square.delta_eq]; linarith only [hcle,hbig,log_two_lt_d9]
  have hG := total_wsum' (f := fun v ↦ d v * lp v)
    (he'.mono fun v h ↦ by rw [h,zero_mul])
  linear_combination hF.bound hsi hfr hH hht (hG.sub hC)

/-- A single fourth root and its rotation supply the two local tests. -/
theorem field_bound [IsGalois ℚ K] [IsTotallyComplex K]
    (hsi : SpectralInequality) (hlb : LocalBridge) (hq : 1 < q)
    (hx : X ≠ 0) (hy : Y ≠ 0) (hne : X ≠ Y) (hw : square.Root w) (hz : z^4 * Y = (X:K))
    {g : Nat.Primes → ℝ} (hg : g.HasFiniteSupport)
    (hA : log (√‖(X:ℂ)‖ + √‖(Y:ℂ)‖) ≤ A)
    (hl : ∀ (p : Nat.Primes), max ‖(X : PadicAlgCl p.val)‖ ‖(Y : PadicAlgCl p.val)‖ = 1 ∧
      ∀ r : PadicAlgCl p.val, r^2 = X / Y →
        ∃ a b, square.Local p q r a ∧ square.Local p q (-r) b ∧ 2 * g p ≤ a + b)
    (hbig : 9 ≤ A) :
    primeSum g ≤ A + square.delta + max 0 (log 4.001 + budget q) := by
  have hp (v : FinPlace K) : max ‖v.embedding X‖ ‖v.embedding Y‖ = 1 := by
    rw [map_intCast, map_intCast]; exact (hl v.resPrime).1
  have hr (v : FinPlace K) : (v.embedding (z^2))^2 = (X : PadicAlgCl v.resPrime.val) / Y := by
    rw [← map_pow, ← pow_mul, show z^(2*2) = (X:K) / Y from
      (eq_div_iff (by exact_mod_cast hy)).mpr hz, map_div₀, map_intCast, map_intCast]
  choose a b ha hb hs using fun v : FinPlace K ↦ (hl v.resPrime).2 _ (hr v)
  have hw' : w^2 = -1 := by simpa [Root, e, eq_neg_iff_add_eq_zero] using hw
  have hz' : (w*z)^4 * Y = (X:K) := by
    rw [mul_pow, show w^4 = 1 by rw [show 4 = 2*2 by decide, pow_mul, hw']; norm_num,
      one_mul, hz]
  have h₁ := single_bound hsi hlb hq hx hy hne hw hz hp hA hbig ha
  have h₂ := single_bound hsi hlb hq hx hy hne hw hz' hp hA hbig
    (d := b) (fun v ↦ by rw [mul_pow, hw', neg_one_mul, map_neg]; exact hb v)
  have hG := total_primes K hg
  have he : ∀ᶠ v in cofinite, a v = 0 ∧ b v = 0 := by
    filter_upwards [hG.eventually, h₁.1, h₂.1] with v hv h₁ h₂
    have := (mul_eq_zero.mp hv).resolve_right (lp_pos v).ne'
    constructor <;> linarith [hs v]
  have ht := (hG.mul 2).le
    ((total_wsum' (f := fun v ↦ a v * lp v) (he.mono fun v h ↦ by rw [h.1,zero_mul])).add
      (total_wsum' (f := fun v ↦ b v * lp v) (he.mono fun v h ↦ by rw [h.2,zero_mul])))
    (fun v ↦ by rw [← add_mul, ← mul_assoc]; exact mul_le_mul_of_nonneg_right (hs v) (lp_pos v).le)
  linarith only [ht, h₁.2 (he.mono fun _ h ↦ h.1), h₂.2 (he.mono fun _ h ↦ h.2)]

end OAI.NumberTheory.Beal.Cyclic.Bridge
