module -- Square frame for ShortFLT, adapted from OpenAI.

public import OAI.NumberTheory.Beal.Cyclic.BridgeMetric
public import OAI.NumberTheory.Beal.Weighted

@[expose] public section
noncomputable section
set_option autoImplicit false

namespace OAI.NumberTheory.Beal.Cyclic.Bridge

open Spectral Weighted NumberField OAI.NumberTheory.Transcendence.Arith
open Filter Topology Real
open scoped ComplexConjugate Matrix BigOperators

variable {K : Type} [Field K] [NumberField K]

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
  simp only [size, map_row, Q_row square (hw.map σ), square_D, Complex.ofReal_mul,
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
  · simp only [a, size, map_row, Q_row square (hw.map σ), square_D, map_mul, map_intCast,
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
  unfold Input.j at hb
  linear_combination hb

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

end OAI.NumberTheory.Beal.Cyclic.Bridge
