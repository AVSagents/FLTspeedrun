module -- Revised for ShortFLT6, adapted from OpenAI.
public import OAI.NumberTheory.Transcendence.Arith.Gauge.NFLaws
public import OAI.NumberTheory.Transcendence.Arith.Place.Product
import OAI.NumberTheory.Transcendence.Arith.Gauge.Minkowski
import Mathlib.LinearAlgebra.FreeModule.ModN
import OAI.NumberTheory.Transcendence.Arith.Place.Approx

@[expose] public section
noncomputable section

namespace OAI.NumberTheory.Beal.NeutralSubstitution

open Real NumberField OAI.NumberTheory.Transcendence.Arith Filter
open scoped Classical

variable {K : Type} [Field K] [NumberField K]

open OAI.NumberTheory.Transcendence.Arith.Gauge
open Module (finrank)

/-- A (two-entry) row. -/
abbrev Row (R : Type*) := Fin 2 → R

/-- Bounds parallel to a frame. The two rows need not be orthogonal. -/
structure Box (K : Type) where
  b : Fin 2 → Row K
  w : Fin 2 → ℝ

namespace Box

omit [NumberField K] in
/-- Standard box. -/
def std : Box K := ⟨Pi.basisFun K _, 0⟩

variable (B : Box K) (v : FinPlace K)

omit [NumberField K] in
def det : K := B.b 0 0 * B.b 1 1 - B.b 0 1 * B.b 1 0

omit [Field K] [NumberField K] in
def vol : ℝ := ∑ i, B.w i

def UnitDet : Prop := v.abv B.det = 1

def Exact : Prop := ∀ i, ∃ a : K, v.abv a = exp (B.w i)

def Contains (x : Row K) : Prop :=
  ∃ c : Fin 2 → K, (∀ i, v.abv (c i) ≤ exp (B.w i)) ∧ x = ∑ i, c i • B.b i

@[simp] lemma unitDet_std : UnitDet std v := by simp [UnitDet, det, std]

omit [NumberField K] in
@[simp] lemma vol_std : (std : Box K).vol = 0 := by simp [std, vol]

@[simp] lemma exact_std : Exact std v := fun _ => ⟨1, by simp [std]⟩

lemma integral_std {x : Row K} (h : Contains std v x) (i : Fin 2) :
    v.abv (x i) ≤ 1 := by
  obtain ⟨c, hc, rfl⟩ := h
  simpa [std, Finset.sum_apply, Pi.single_apply] using hc i

/-!
## Triangularization

Scale the frame rows by elements whose absolute values are the two rounded
radii. Pivot on the larger first entry. In the resulting triangle, fixing
the first coordinate leaves just one scalar condition on the second.
-/

private lemma pivot (a b : Row K)
    (hd : a 0 * b 1 - a 1 * b 0 ≠ 0) (hp : v.abv (b 0) ≤ v.abv (a 0))
    {P : Row K → Prop}
    (hP : ∀ c d, v.abv c ≤ 1 → v.abv d ≤ 1 → P (c • a + d • b)) :
    ∃ l t z : K, l * t = a 0 * b 1 - a 1 * b 0 ∧
      ∀ x, v.abv (x 0) ≤ v.abv l → v.abv (x 1 - z * x 0) ≤ v.abv t → P x := by
  have h : a 0 ≠ 0 := by
    intro h
    rw [h, map_zero] at hp
    have h' := v.abv.eq_zero.mp (le_antisymm hp (v.abv.nonneg _))
    simp [h, h'] at hd
  let z := a 1 / a 0
  let t := b 1 - z * b 0
  have ht : a 0 * t = a 0 * b 1 - a 1 * b 0 := by
    dsimp [t, z]; field_simp
  have ht' : t ≠ 0 := right_ne_zero_of_mul (ht.trans_ne hd)
  refine ⟨a 0, t, z, ht, fun x hx hy => ?_⟩
  let d := (x 1 - z * x 0) / t
  let c := (x 0 - d * b 0) / a 0
  have hd' : v.abv d ≤ 1 := by
    rw [map_div₀, div_le_one (v.abv.pos ht')]
    exact hy
  have hc : v.abv c ≤ 1 := by
    rw [map_div₀, div_le_one (v.abv.pos h), sub_eq_add_neg]
    refine (v.isNonarchimedean ..).trans (max_le hx ?_)
    rw [map_neg_eq_map, map_mul]
    exact (mul_le_of_le_one_left (v.abv.nonneg _) hd').trans hp
  suffices x = c • a + d • b from this.symm ▸ hP c d hc hd'
  have e : c * a 0 = x 0 - d * b 0 := div_mul_cancel₀ _ h
  have f : d * (b 1 - z * b 0) = x 1 - z * x 0 := div_mul_cancel₀ _ ht'
  have g : z * a 0 = a 1 := div_mul_cancel₀ _ h
  funext i
  change x i = c * a i + d * b i
  fin_cases i
  · change x 0 = c * a 0 + d * b 0
    rw [e, sub_add_cancel]
  · change x 1 = c * a 1 + d * b 1
    linear_combination c * g - z * e - f

/-- Round down, charging at most one value-group step. -/
private lemma round_rate (r E : ℝ) (h : E = log v.step ∨ (E = 0 ∧ ∃ a, v.abv a = exp r)) :
    ∃ a : K, v.abv a ≤ exp r ∧ exp (r - E) ≤ v.abv a := by
  rcases h with rfl | ⟨rfl, a, ha⟩
  · obtain ⟨n, h₁, h₂⟩ := exists_mem_Ico_zpow (exp_pos r) v.one_lt_step
    obtain ⟨a, ha⟩ := v.exists_abv_eq_step_zpow n
    rw [zpow_add_one₀ v.step_pos.ne'] at h₂
    exact ⟨a, ha.trans_le h₁, by
      rw [ha, exp_sub, exp_log v.step_pos, div_le_iff₀ v.step_pos]; exact h₂.le⟩
  · exact ⟨a, ha.le, by rw [sub_zero, ha]⟩

private lemma triangle (hd : B.UnitDet v) {E : ℝ}
    (he : E = log v.step ∨ (E = 0 ∧ B.Exact v)) :
    ∃ l t : ℝ, ∃ z : K, (E = 0 → B = std → l = 0 ∧ t = 0 ∧ z = 0) ∧
      B.vol ≤ l + t + 2 * E ∧ (∃ a, v.abv a = exp l) ∧ (∃ a, v.abv a = exp t) ∧
      ∀ x : Row K, v.abv (x 0) ≤ exp l → v.abv (x 1 - z * x 0) ≤ exp t → B.Contains v x := by
  by_cases hs : E = 0 ∧ B = std
  · obtain ⟨rfl, rfl⟩ := hs
    refine ⟨0, 0, 0, by simp, by simp, ⟨1, by simp⟩, ⟨1, by simp⟩, fun x hx hy =>
      ⟨x, ?_, ?_⟩⟩
    · intro i
      fin_cases i
      · exact hx
      · simpa [std] using hy
    · simpa [std] using ((Pi.basisFun K _).sum_repr x).symm
  choose u hu hl using fun i => round_rate v (B.w i) E (he.imp_right fun h => ⟨h.1, h.2 i⟩)
  let a (i) := u i • B.b i
  let D := a 0 0 * a 1 1 - a 0 1 * a 1 0
  have hD : v.abv D = v.abv (u 0) * v.abv (u 1) := by
    rw [show D = u 0 * u 1 * B.det by simp [D, a, det]; ring, map_mul, map_mul, hd, mul_one]
  have hD' : exp (B.vol - 2 * E) ≤ v.abv D := by
    rw [hD, vol, Fin.sum_univ_two, show B.w 0 + B.w 1 - 2 * E =
      (B.w 0 - E) + (B.w 1 - E) by ring, exp_add]
    exact mul_le_mul (hl 0) (hl 1) (exp_pos _).le (v.abv.nonneg _)
  have hn : D ≠ 0 := v.abv.pos_iff.mp ((exp_pos _).trans_le hD')
  have lift (c d : K) (hc : v.abv c ≤ 1) (hd : v.abv d ≤ 1) :
      B.Contains v (c • a 0 + d • a 1) := by
    refine ⟨fun i => ![c,d] i * u i, fun i => ?_, ?_⟩
    · rw [map_mul]
      exact (mul_le_of_le_one_left (v.abv.nonneg _) (by fin_cases i; exact hc; exact hd)).trans
          (hu i)
    · simp [Fin.sum_univ_two, a, mul_smul]
  have tri : ∃ l t z : K, v.abv (l * t) = v.abv D ∧
      ∀ x : Row K, v.abv (x 0) ≤ v.abv l → v.abv (x 1 - z * x 0) ≤ v.abv t → B.Contains v x := by
    rcases le_total (v.abv (a 1 0)) (v.abv (a 0 0)) with h|h
    · obtain ⟨l,t,z,e,g⟩ := pivot v _ _ hn h lift
      exact ⟨l,t,z,congrArg v.abv e,g⟩
    · have h' : a 1 0 * a 0 1 - a 1 1 * a 0 0 = -D := by unfold D; ring
      obtain ⟨l,t,z,e,g⟩ := pivot v (a 1) (a 0) (by rw [h']; exact neg_ne_zero.mpr hn) h
        (P := B.Contains v) (fun c d hc hd => by rw [add_comm]; exact lift d c hd hc)
      exact ⟨l,t,z,by rw [e, h', map_neg_eq_map],g⟩
  obtain ⟨l,t,z,e,g⟩ := tri
  have hlt := (exp_pos _).trans_le (hD'.trans_eq e.symm)
  rw [map_mul] at hlt
  have hp := pos_of_mul_pos_left hlt (v.abv.nonneg _)
  have hq := pos_of_mul_pos_right hlt (v.abv.nonneg _)
  refine ⟨log (v.abv l), log (v.abv t), z, fun h h' => (hs ⟨h,h'⟩).elim, ?_,
    ⟨l, (exp_log hp).symm⟩, ⟨t, (exp_log hq).symm⟩, by rwa [exp_log hp, exp_log hq]⟩
  rw [← sub_le_iff_le_add, ← exp_le_exp, exp_add, exp_log hp, exp_log hq, ← map_mul, e]
  exact hD'

/-!
## Returning from a large box to a small one

Two rows in the same class modulo N in their integral span differ by N times
a row satisfying all the finite-place constraints. At infinity we gain N.
-/

private lemma collision {ι : Type} [Fintype ι] (f : ι → Row K)
    (hf : Function.Injective f) {N : ℕ} (hN : 0 < N)
    (hc : N ^ (2 * finrank ℚ K) < Fintype.card ι)
    {F : FinPlace K → Box K} (hfin : ∀ i v, (F v).Contains v (f i))
    {R : ℝ} (hinf : ∀ i (w : InfinitePlace K) j, w (f i j) ≤ N * exp R) :
    ∃ x : Row K, x ≠ 0 ∧ (∀ v, (F v).Contains v x) ∧
      ∀ (w : InfinitePlace K) j, w (x j) ≤ 2 * exp R := by
  let M := Submodule.span ℤ (Set.range f)
  have : Module.Finite ℤ M := Module.Finite.span_of_finite ℤ (Set.finite_range f)
  have : Module.Free ℤ M := by infer_instance
  have : NeZero N := ⟨hN.ne'⟩
  have hr : finrank ℤ M ≤ 2 * finrank ℚ K := by
    have h := (Module.finBasis ℤ M).linearIndependent.map' M.subtype
      (LinearMap.ker_eq_bot.mpr M.subtype_injective)
    simpa [Row, Module.finrank_pi_fintype] using
      ((LinearIndependent.iff_fractionRing ℤ ℚ).mp h).fintype_card_le_finrank
  let g (i) : M := ⟨_, Submodule.subset_span (Set.mem_range_self (f := f) i)⟩
  have hbad : ¬ Function.Injective (fun i => ModN.mkQ N (g i)) := by
    intro hi
    have h := Nat.card_le_card_of_injective _ hi
    rw [ModN.natCard_eq, Nat.card_eq_fintype_card] at h
    exact hc.not_ge (h.trans (Nat.pow_le_pow_right hN hr))
  obtain ⟨i, j, he, hij⟩ := Function.not_injective_iff.mp hbad
  obtain ⟨z,hz⟩ := (Submodule.Quotient.eq _).mp he
  have e : (N : K) • z.val = f i - f j := by
    rw [← Int.cast_natCast, Int.cast_smul_eq_zsmul]
    exact congrArg Subtype.val hz
  refine ⟨z, fun h => hij <| hf <| sub_eq_zero.mp (e.symm.trans (by rw [h, smul_zero])),
    fun v => ?_, fun w k => ?_⟩
  · let S := AddSubgroup.ofSub {x | (F v).Contains v x} ⟨_, hfin i v⟩ (by
      rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
      refine ⟨a-b, fun t => ?_, ?_⟩
      · rw [Pi.sub_apply, sub_eq_add_neg]
        exact (v.isNonarchimedean ..).trans (max_le (ha t) ((map_neg_eq_map ..).trans_le (hb t)))
      · simp_rw [Pi.sub_apply, sub_smul, Finset.sum_sub_distrib, sub_eq_add_neg])
    have h : M ≤ S.toIntSubmodule := Submodule.span_le.mpr (by
      rintro _ ⟨k,rfl⟩
      exact hfin k v)
    exact h z.prop
  · apply le_of_mul_le_mul_left _ (Nat.cast_pos.mpr hN : 0 < (N : ℝ))
    change ↑N * w.1 _ ≤ _
    have hcast : w.1 (N : K) = (N : ℝ) := w.map_natCast N
    nth_rw 1 [← hcast]
    rw [← map_mul, show (N : K) * z.val k = f i k - f j k by exact congrFun e k,
      sub_eq_add_neg]
    exact (w.1.add_le ..).trans (by
      rw [map_neg_eq_map, two_mul, mul_add]
      exact add_le_add (hinf ..) (hinf ..))

/-- Minkowski bound.

Given local boxes with frames of unit determinant at the finite places, find
a simultaneous nonzero row whose archimedean size (sup norm) is controlled
by mean log-volume. The constant is uniform if the radii are realizable off
a fixed finite set; the boxes are standard off a variable finite set. -/
lemma minkowski (A : Set (FinPlace K)) (hA : A.Finite) :
    ∃ C : ℝ, ∀ (F : FinPlace K → Box K),
      (∀ᶠ v in cofinite, F v = std) →
      (∀ v, (F v).UnitDet v) →
      (∀ v ∉ A, (F v).Exact v) →
      ∀ {r : Place K → ℝ} {m}, HasMean r m →
        (∀ v, r (.fin v) ≤ (F v).vol) → (∀ v, r (.inf v) ≤ 0) →
        ∃ x : Row K, x ≠ 0 ∧ (∀ v, (F v).Contains v x) ∧
          ∀ (v : InfinitePlace K) (i : Fin 2), v (x i) ≤ exp (C - m / 2) := by
  let E (v : FinPlace K) := if v ∈ A then log v.step else 0
  have hE : ∀ᶠ v in cofinite, E v = 0 :=
      hA.eventually_cofinite_notMem.mono fun _ h => ite_eq_right h
  refine ⟨log 2 + (fieldLoss K + mean (away E)), ?_⟩
  intro F hc hd he r m hm hf hi
  choose l t z hs hv hl ht hbox using fun v => triangle (F v) v (hd v) (E := E v) (by
    by_cases h : v ∈ A
    · exact Or.inl (ite_eq_left h)
    · exact Or.inr ⟨ite_eq_right h, he v h⟩)
  have h0 := (hE.and hc).mono (fun v h => hs v h.1 h.2)
  have hl0 := h0.mono fun _ h => h.1
  have ht0 := h0.mono fun _ h => h.2.1
  have hm' : m ≤ mean (away l) + mean (away t) + 2 * mean (away E) := by
    refine hm.le (((light_away hl0).hasMean.add (light_away ht0).hasMean).add
      ((light_away hE).hasMean.const_mul 2)) ?_
    rintro (v|v)
    · simpa [away] using hi v
    · exact (hf v).trans (hv v)
  let R := fieldLoss K + mean (away E) - m / 2
  obtain ⟨N, hN, h⟩ := ((eventually_gt_atTop (0:ℕ)).and
    ((tendsto_log_atTop.comp tendsto_natCast_atTop_atTop).eventually
      (eventually_ge_atTop (fieldLoss K - R - min (mean (away l)) (mean (away t)))))).exists
  change _ ≤ log N at h
  let T := log N + R
  obtain ⟨X,hX,hx⟩ := scalar_count hl0 hl (T := T) (by
    unfold T; linarith [min_le_left (mean (away l)) (mean (away t))])
    (c := fun _ => 0) (Eventually.of_forall fun _ => rfl)
  choose Y hY hy using fun x : K => scalar_count ht0 ht (T := T) (by
    unfold T; linarith [min_le_right (mean (away l)) (mean (away t))])
    (c := fun v => z v * x) (h0.mono fun v h => by rw [h.2.2, zero_mul])
  let I := (x : X) × ↥(Y x)
  let f (i : I) : Row K := ![i.1.val, i.2.val]
  have hinj : Function.Injective f := by
    rintro ⟨x,y⟩ ⟨u,v⟩ e
    have h : x = u := Subtype.ext (congrFun e 0)
    subst u
    exact congrArg (Sigma.mk x) (Subtype.ext (congrFun e 1))
  have hcard : N ^ (2 * finrank ℚ K) < Fintype.card I := by
    let L := mean (away l) + T - fieldLoss K
    let U := mean (away t) + T - fieldLoss K
    have hLU : 2 * log N ≤ L + U := by unfold L U T R; linarith
    rw [← Nat.cast_lt (α := ℝ), Nat.cast_pow, ← exp_log (Nat.cast_pos.mpr hN : 0 < (N : ℝ)),
      ← exp_nat_mul]
    calc
      _ ≤ exp (finrank ℚ K * (L + U)) := by
        push_cast
        apply exp_le_exp.mpr
        linear_combination (finrank ℚ K : ℝ) * hLU
      _ = exp (finrank ℚ K * L) * exp (finrank ℚ K * U) := by rw [mul_add, exp_add]
      _ < X.card * exp (finrank ℚ K * U) := mul_lt_mul_of_pos_right hX (exp_pos _)
      _ = ∑ _x : X, exp (finrank ℚ K * U) := by simp
      _ ≤ _ := by
        rw [Fintype.card_sigma, Nat.cast_sum]
        exact Finset.sum_le_sum fun x _ => by simpa using (hY x).le
  obtain ⟨x,hx0,hfin,hinf⟩ := collision f hinj hN hcard (F := F) (R := R) (fun i v =>
    hbox v (f i) (by simpa [f] using (hx i.1 i.1.prop).1 v)
      ((hy i.1 i.2 i.2.prop).1 v)) (by
    intro i w j
    rw [← exp_log (Nat.cast_pos.mpr hN : 0 < (N : ℝ)), ← exp_add]
    fin_cases j
    · exact (hx i.1 i.1.prop).2 w
    · exact (hy i.1 i.2 i.2.prop).2 w)
  exact ⟨x,hx0,hfin,fun v i => by rw [add_sub_assoc, exp_add, exp_log zero_lt_two]; exact hinf v i⟩

end Box

end OAI.NumberTheory.Beal.NeutralSubstitution
