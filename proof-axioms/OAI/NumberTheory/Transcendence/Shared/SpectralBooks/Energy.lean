module -- Revised for ShortFLT6, adapted from OpenAI.

public import OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion
public import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Tactic.IntervalCases

/-! # Asymptotic state counts and dimensions

Part of the shifted crossing proof.
-/

@[expose] public section

namespace OAI.NumberTheory.Transcendence.Shared.SpectralBooks


section -- EnergyStates

/-! # Finite fermionic energy states and their partition function

Modes have energies `i + 1/2` and may each be occupied at most once. Expanding the
product over modes gives the sum of Boltzmann weights over finite states.
-/

open Finset Real

noncomputable section

/-- Energy of a state with occupied modes `s`. -/
def fermionEnergy (s : Finset ℕ) : ℝ := ∑ i ∈ s, ((i : ℝ) + 1 / 2)

/-- All the states of energy at most the real threshold `H`. -/
def fermionStates (H : ℝ) : Finset (Finset ℕ) := Fermion.states ⌊2 * H⌋

@[simp] theorem mem_fermionStates {s : Finset ℕ} {H : ℝ} :
    s ∈ fermionStates H ↔ fermionEnergy s ≤ H := by
  rw [fermionStates, Fermion.mem_states, Int.le_floor, Int.cast_natCast]
  have e : (Fermion.weight s : ℝ) = 2 * fermionEnergy s := by
    simp only [Fermion.weight, fermionEnergy, Nat.cast_sum, mul_sum, Nat.cast_add, Nat.cast_mul,
      Nat.cast_ofNat, Nat.cast_one]
    exact sum_congr rfl fun i _ ↦ by ring
  rw [e]
  constructor <;> intro h <;> linarith

theorem Fermion.states_eq_fermionStates (B : ℤ) : states B = fermionStates ((B : ℝ) / 2) := by
  rw [fermionStates, show 2 * ((B : ℝ) / 2) = B by ring, Int.floor_intCast]

/-- The cumulative state count `D(H)` of the crossing construction. -/
def fermionCount (H : ℝ) : ℕ := (fermionStates H).card

theorem fermionCount_pos {H : ℝ} (hH : 0 ≤ H) : 0 < fermionCount H :=
  Finset.card_pos.mpr ⟨∅, mem_fermionStates.mpr (by simpa [fermionEnergy] using hH)⟩

open Filter
open scoped Topology

/-! ## Interleaving independent states

Put the modes of the j-th state in the j-th residue class modulo k.
Reversing the order of the residue classes cancels the energy offsets.
One of these two encodings is within the quadratic energy budget, and
the choice can be recorded using just one bit. -/

private def stride (k : ℕ) (b : Bool) : (Σ _ : Fin k, ℕ) ↪ ℕ where
  toFun t := (if b then t.1.rev else t.1).val + k * t.2
  inj' := by
    rintro ⟨j,x⟩ ⟨l,y⟩ he
    have hm := congrArg (· % k) he
    have hd := congrArg (· / k) he
    have hk : 0 < k := Fin.pos j
    simp only [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (Fin.isLt _)] at hm
    simp only [Nat.add_mul_div_left _ _ hk, Nat.div_eq_of_lt (Fin.isLt _), zero_add] at hd
    have hj : j = l := by cases b <;> simpa using Fin.ext hm
    subst l y
    rfl

private def weave {k : ℕ} (b : Bool) (x : Fin k → Finset ℕ) :=
  (univ.sigma x).map (stride k b)

private theorem weave_inj {k : ℕ} (b : Bool) : Function.Injective (weave (k := k) b) := by
  intro x y h
  have h' := Finset.map_injective (stride k b) h
  funext i; ext a
  simpa using (show (⟨i, a⟩ : Σ _ : Fin k, ℕ) ∈ univ.sigma x ↔ _ from
    Finset.ext_iff.mp h' ⟨i, a⟩)

private theorem pair_energy {k : ℕ} (x : Fin k → Finset ℕ) :
    fermionEnergy (weave false x) + fermionEnergy (weave true x) =
      2 * k * ∑ j, fermionEnergy (x j) := by
  simp only [fermionEnergy, weave, sum_map, sum_sigma, ← sum_add_distrib, mul_sum]
  refine sum_congr rfl fun j _ => sum_congr rfl fun a _ => ?_
  have e : (j.val : ℝ) + j.rev.val + 1 = k := by
    exact_mod_cast (show j.val + j.rev.val + 1 = k by rw [Fin.val_rev]; omega)
  simp [stride]
  linarith

private theorem count_pow_le {H T : ℝ} {k : ℕ} (h : (k : ℝ)^2 * H ≤ T) :
    (fermionCount H)^k ≤ 2 * fermionCount T := by
  have fits (x : Fin k → ↥(fermionStates H)) :
      ∃ b, weave b (fun i => (x i).val) ∈ fermionStates T := by
    have e := pair_energy (k := k) (fun i => (x i).val)
    have hi : ∑ j, fermionEnergy (x j).val ≤ k * H := by
      simpa using sum_le_sum (s := univ) fun j _ => mem_fermionStates.mp (x j).property
    rw [Bool.exists_bool, mem_fermionStates, mem_fermionStates]
    by_contra! hh
    linarith [mul_le_mul_of_nonneg_left hi (Nat.cast_nonneg k : (0:ℝ) ≤ k)]
  choose b hb using fits
  let f (x : Fin k → ↥(fermionStates H)) : Bool × ↥(fermionStates T) :=
    (b x, ⟨_, hb x⟩)
  have hf : Function.Injective f := by
    intro x y e
    have ew := congrArg (fun t => t.2.val) e
    simp only [f, ← (show b x = b y from congrArg Prod.fst e)] at ew
    exact funext fun j => Subtype.ext (congrFun (weave_inj _ ew) j)
  simpa [fermionCount] using Fintype.card_le_of_injective f hf

/-- A coarse finite product bound suffices. Bound the contribution of
mode i by the drop of an exponential across the i-th interval. -/
private theorem count_le (x : ℝ) (hx : 0 < x) :
    log (fermionCount (x^2)) / x ≤ 3 := by
  let u := 1 / x
  have hu : 0 < u := by unfold u; positivity
  let f (i : ℕ) := exp (-2 * u * (i + 1/2 : ℝ))
  let g (i : ℕ) := exp (-2 * u * (i : ℝ))
  have step (i) : u * f i ≤ g i - g (i+1) := by
    have h₁ : (u+1) * f i ≤ g i := by
      refine (mul_le_mul_of_nonneg_right (add_one_le_exp u) (exp_pos _).le).trans_eq ?_
      unfold g
      rw [← exp_add]
      congr 1
      ring
    have h₂ : g (i+1) ≤ f i := by
      apply exp_le_exp.mpr
      push_cast
      linarith
    linarith
  have bound (n : ℕ) : ∑ i ∈ range n, f i ≤ x := by
    rw [← mul_le_mul_iff_of_pos_left hu, mul_sum]
    refine (sum_le_sum fun i _ => step i).trans ?_
    rw [sum_range_sub']
    simpa [g, u, hx.ne'] using sub_le_self (1:ℝ) (exp_pos (-2 * u * n)).le
  let n := ⌊2 * x^2⌋.toNat
  have count : (fermionCount (x^2) : ℝ) * exp (-2*x) ≤ exp x := by
    calc
      _ = ∑ _ ∈ fermionStates (x^2), exp (-2*x) := by simp [fermionCount]
      _ ≤ ∑ s ∈ fermionStates (x^2), ∏ i ∈ s, f i := by
        refine sum_le_sum fun s hs => ?_
        unfold f
        rw [← exp_sum, ← mul_sum]
        refine exp_le_exp.mpr (le_trans ?_ (mul_le_mul_of_nonpos_left
          (mem_fermionStates.mp hs) (by linarith : -2*u ≤ 0)))
        exact le_of_eq (by unfold u; field_simp)
      _ ≤ ∑ s ∈ (range n).powerset, ∏ i ∈ s, f i :=
        sum_le_sum_of_subset_of_nonneg (filter_subset ..)
          (fun _ _ _ => prod_nonneg fun _ _ => (exp_pos _).le)
      _ = ∏ i ∈ range n, (f i + 1) := (prod_add_one _).symm
      _ ≤ exp (∑ i ∈ range n, f i) := by
        rw [exp_sum]
        exact prod_le_prod₀ (fun _ _ => add_nonneg (exp_pos _).le zero_le_one)
          fun _ _ => add_one_le_exp _
      _ ≤ _ := exp_le_exp.mpr (bound n)
  have hp : 0 < (fermionCount (x^2) : ℝ) := by exact_mod_cast fermionCount_pos (sq_nonneg x)
  have h := log_le_log (mul_pos hp (exp_pos _)) count
  rw [log_mul hp.ne' (exp_pos _).ne', log_exp, log_exp] at h
  exact (div_le_iff₀ hx).mpr (by linarith)

private def rates := {r : ℝ | ∃ x : ℝ, 0 < x ∧ log (fermionCount (x^2)) / x = r}

private theorem rates_bdd : BddAbove rates :=
  ⟨3, by rintro _ ⟨x,hx,rfl⟩; exact count_le x hx⟩

private theorem sup_pos : 0 < sSup rates := by
  have h : 1 < fermionCount (1^2) := by
    apply Finset.one_lt_card.mpr
    exact ⟨∅, by norm_num [fermionEnergy], {0}, by norm_num [fermionEnergy], by simp⟩
  refine lt_of_lt_of_le ?_ (le_csSup rates_bdd ⟨1, zero_lt_one, rfl⟩)
  exact div_pos (log_pos (by exact_mod_cast h)) zero_lt_one

/-- The interleaving inequality makes the asymptotic rate equal to the
supremum of all finite rates. Its numerical value is immaterial here. -/
private theorem limit_rates :
    Tendsto (fun x : ℝ => log (fermionCount (x^2)) / x) atTop (𝓝 (sSup rates)) := by
  apply tendsto_order.mpr
  constructor
  · intro b hb
    have ne : rates.Nonempty := ⟨_, 1, zero_lt_one, rfl⟩
    obtain ⟨_, ⟨x, hx, rfl⟩, hbx⟩ := exists_lt_of_lt_csSup ne hb
    have h := ((tendsto_nat_floor_mul_div_atTop (inv_pos.mpr hx).le).mul_const
      (log (fermionCount (x^2)))).sub ((tendsto_const_nhds (x := log 2)).div_atTop tendsto_id)
    rw [sub_zero, inv_mul_eq_div] at h
    filter_upwards [eventually_gt_atTop 0, h.eventually_const_lt hbx] with y hy hly
    let k := ⌊x⁻¹ * y⌋₊
    have hk : (k : ℝ) * x ≤ y := by
      rw [← le_div_iff₀ hx, ← inv_mul_eq_div]
      exact Nat.floor_le (by positivity)
    have e := count_pow_le (H := x^2) (T := y^2) (k := k)
      (by rw [← mul_pow]; gcongr)
    have ep : 0 < (fermionCount (x^2) : ℝ) := by exact_mod_cast fermionCount_pos (sq_nonneg x)
    have eq : 0 < (fermionCount (y^2) : ℝ) := by exact_mod_cast fermionCount_pos (sq_nonneg y)
    have he := log_le_log (pow_pos ep k) (show (fermionCount (x^2) : ℝ)^k ≤
      2 * fermionCount (y^2) by exact_mod_cast e)
    rw [log_pow, log_mul (by norm_num) eq.ne'] at he
    apply lt_of_lt_of_le hly
    rw [id_eq, div_mul_eq_mul_div, ← sub_div]
    exact div_le_div_of_nonneg_right (by dsimp [k] at he; linarith) hy.le
  · intro b hb
    filter_upwards [eventually_gt_atTop 0] with x hx
    exact lt_of_le_of_lt (le_csSup rates_bdd ⟨x,hx,rfl⟩) hb

private theorem tendsto_logb_fermionCount_div_sqrt :
    Tendsto (fun H : ℝ ↦ logb 2 (fermionCount H) / √H) atTop (𝓝 (sSup rates / log 2)) := by
  refine ((limit_rates.comp tendsto_sqrt_atTop).div_const (log 2)).congr' ?_
  filter_upwards [eventually_ge_atTop (0 : ℝ)] with H hH
  simp [Function.comp_apply, sq_sqrt hH, logb, div_right_comm]

end
end

section -- Fermion/FermionOverhead

/-! # Subexponential corrections to the fermionic state count

Removing the empty state changes the logarithm of a count of at least two by
at most one bit. The logarithm of the cubic overhead in a quadratic energy
cutoff is sublinear in the scaling parameter.
-/

namespace Fermion

open Filter Real
open scoped Topology

/-- Removing the empty state preserves the positive exponential growth rate. -/
theorem tendsto_label_log_of_states {H : ℕ → ℕ} {t : ℝ} (ht : 0 < t)
    (h : Tendsto (fun n : ℕ ↦ logb 2 ((states (H n)).card) / n) atTop (𝓝 t)) :
    Tendsto (fun n : ℕ ↦ logb 2 (Fintype.card (Label (H n))) / n) atTop (𝓝 t) := by
  have hcount : ∀ᶠ n : ℕ in atTop, 2 ≤ (states (H n)).card := by
    filter_upwards [h.eventually (eventually_gt_nhds ht)] with n hn
    by_contra! hsmall
    interval_cases (states (H n)).card <;> simp at hn
  have hbounds : ∀ᶠ n : ℕ in atTop,
      logb 2 (states (H n)).card - 1 ≤ logb 2 (Fintype.card (Label (H n))) ∧
      logb 2 (Fintype.card (Label (H n))) ≤ logb 2 (states (H n)).card := by
    filter_upwards [hcount] with n hn
    rw [card_label]
    have hc : (2 : ℝ) ≤ (states (H n)).card := by exact_mod_cast hn
    have hp : (0 : ℝ) < (states (H n)).card - 1 := by linarith
    rw [Nat.cast_sub (by omega : 1 ≤ (states (H n)).card), Nat.cast_one]
    constructor
    · have hhalf := logb_le_logb_of_le (b := (2 : ℝ)) (by norm_num)
          (show 0 < ((states (H n)).card : ℝ) / 2 by positivity)
          (show ((states (H n)).card : ℝ) / 2 ≤ (states (H n)).card - 1 by linarith)
      simpa [logb_div (show ((states (H n)).card : ℝ) ≠ 0 by positivity)
          (by norm_num : (2 : ℝ) ≠ 0),
        logb_self_eq_one] using hhalf
    · exact logb_le_logb_of_le (by norm_num) hp (by linarith)
  have hlow := h.sub (tendsto_const_div_atTop_nhds_zero_nat (1 : ℝ))
  rw [sub_zero] at hlow
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow h
  · filter_upwards [hbounds] with n hn
    simpa only [sub_div] using div_le_div_of_nonneg_right hn.1 (Nat.cast_nonneg n : (0 : ℝ) ≤ n)
  · filter_upwards [hbounds] with n hn
    exact div_le_div_of_nonneg_right hn.2 (Nat.cast_nonneg n)

/-- A cubic factor in a quadratically growing cutoff has zero log growth rate. -/
theorem tendsto_logb_cube_overhead {H : ℕ → ℕ} {q : ℝ} (hq : 0 ≤ q)
    (hH : ∀ n : ℕ, (H n : ℝ) ≤ q * (n : ℝ) ^ 2) :
    Tendsto (fun n : ℕ ↦ logb 2 ((H n + 1 : ℕ) ^ 3) / n) atTop (𝓝 0) := by
  have hlog : Tendsto (fun n : ℕ ↦ logb 2 (n : ℝ) / n) atTop (𝓝 0) := by
    simpa [Function.comp_def] using
      (tendsto_pow_logb_div_mul_add_atTop (b := 2) 1 0 1 one_ne_zero).comp
          tendsto_natCast_atTop_atTop
  have hup := (tendsto_const_div_atTop_nhds_zero_nat (logb 2 (q + 1))).add (hlog.const_mul 2)
  have hupper := hup.const_mul 3
  simp only [mul_zero, add_zero] at hupper
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hupper
  · exact Filter.Eventually.of_forall fun n ↦ div_nonneg
      (logb_nonneg (by norm_num)
          (by exact_mod_cast (Nat.one_le_pow 3 _ (by omega) : 1 ≤ (H n + 1) ^ 3)))
      (Nat.cast_nonneg n)
  · filter_upwards [eventually_ge_atTop 1] with n hn
    have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
    have hq' : 0 < q + 1 := by linarith
    have hm := logb_le_logb_of_le (b := (2 : ℝ)) (by norm_num)
      (show 0 < (H n : ℝ) + 1 by positivity)
      (show (H n : ℝ) + 1 ≤ (q + 1) * (n : ℝ) ^ 2 by nlinarith [hH n])
    rw [logb_mul hq'.ne' (by positivity), logb_pow] at hm
    push_cast
    rw [logb_pow]
    push_cast at hm ⊢
    have hh := div_le_div_of_nonneg_right hm (Nat.cast_nonneg n : (0 : ℝ) ≤ n)
    simpa only [add_div, mul_div_assoc] using
      mul_le_mul_of_nonneg_left hh (by norm_num : (0 : ℝ) ≤ 3)

end Fermion

end

section -- Fermion/FermionScales

/-! # Logarithmic dimensions of the shifted fermionic crossing

At quadratic cutoffs the state-count asymptotic gives linear logarithmic
dimensions. Rounding the cutoffs and shifting the two intermediate energies
gives the two different square-root rates.
-/

noncomputable section

namespace Fermion

open Filter Real
open scoped Topology

private abbrev countCoefficient : ℝ := sSup rates / log 2

private theorem countCoefficient_pos : 0 < countCoefficient :=
  div_pos sup_pos (log_pos (by norm_num))

private theorem tendsto_natCast_sq :
    Tendsto (fun n : ℕ ↦ (n : ℝ) ^ 2) atTop atTop :=
  (tendsto_pow_atTop (by norm_num : 2 ≠ 0)).comp tendsto_natCast_atTop_atTop

private theorem tendsto_floor_scaled (a : ℝ) :
    Tendsto (fun n : ℕ ↦ (⌊a * (n : ℝ) ^ 2⌋ : ℝ) / (n : ℝ) ^ 2) atTop (𝓝 a) := by
  have he : Tendsto (fun n : ℕ ↦ 1 / (n : ℝ) ^ 2) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_natCast_sq
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' (by simpa using tendsto_const_nhds.sub he)
    (tendsto_const_nhds (x := a))
  · filter_upwards [eventually_gt_atTop 0] with n hn
    have hn' : 0 < (n : ℝ) ^ 2 := by positivity
    rw [le_div_iff₀ hn', sub_mul, inv_mul_cancel₀ hn'.ne']
    linarith [Int.lt_floor_add_one (a * (n : ℝ)^2)]
  · filter_upwards [eventually_gt_atTop 0] with n hn
    exact (div_le_iff₀ (by positivity)).mpr (Int.floor_le _)

/-- A positive quadratic energy rate determines the normalized logarithmic
state count, including for signed integer cutoffs which are eventually positive. -/
private theorem tendsto_states_log {B : ℕ → ℤ} {w : ℝ} (hw : 0 < w)
    (hB : Tendsto (fun n : ℕ ↦ (B n : ℝ) / 2 / (n : ℝ)^2) atTop
      (𝓝 (w / countCoefficient ^ 2))) :
    Tendsto (fun n : ℕ ↦ logb 2 ((states (B n)).card) / n) atTop (𝓝 (√w)) := by
  have hc := countCoefficient_pos
  let X (n : ℕ) : ℝ := (B n : ℝ) / 2
  have hp : 0 < w / countCoefficient ^ 2 := by positivity
  have hX : Tendsto X atTop atTop := by
    refine (hB.pos_mul_atTop hp tendsto_natCast_sq).congr' ?_
    filter_upwards [eventually_gt_atTop 0] with n hn
    exact div_mul_cancel₀ _ (by positivity)
  have hs : Tendsto (fun n : ℕ ↦ √(X n) / n) atTop (𝓝 (√w / countCoefficient)) := by
    simpa only [Real.sqrt_div (show 0 ≤ w from hw.le), Real.sqrt_sq hc.le,
      Real.sqrt_div' _ (sq_nonneg (_ : ℝ)), Real.sqrt_sq (Nat.cast_nonneg _)] using hB.sqrt
  have ha := (tendsto_logb_fermionCount_div_sqrt.comp hX).mul hs
  change Tendsto _ _ (𝓝 (countCoefficient * (√w / countCoefficient))) at ha
  rw [show countCoefficient * (√w / countCoefficient) =
      √w by rw [mul_comm, div_mul_cancel₀ _ hc.ne']] at ha
  refine ha.congr' ?_
  filter_upwards [hX.eventually_gt_atTop 0] with n hn
  change logb 2 (fermionCount (X n)) / √(X n) * (√(X n) / n) = _
  rw [states_eq_fermionStates]
  unfold fermionCount
  field_simp [ne_of_gt (sqrt_pos.mpr hn)]
  rfl

private def scaledCutoff (x : ℝ) (n : ℕ) : ℕ :=
  ⌊(2 * x ^ 2 / countCoefficient ^ 2) * (n : ℝ) ^ 2⌋₊

private def scaledShift (δ : ℝ) (n : ℕ) : ℤ :=
  ⌊(δ / countCoefficient ^ 2) * (n : ℝ) ^ 2⌋

private theorem scaledCutoff_le (x : ℝ) (n : ℕ) :
    (scaledCutoff x n : ℝ) ≤ (2 * x ^ 2 / countCoefficient ^ 2) * (n : ℝ)^2 :=
  Nat.floor_le (by positivity)

private theorem tendsto_scaledCutoff (x : ℝ) :
    Tendsto (fun n : ℕ ↦ (scaledCutoff x n : ℝ) / 2 / (n : ℝ)^2) atTop
      (𝓝 (x ^ 2 / countCoefficient ^ 2)) := by
  have h := ((tendsto_nat_floor_mul_div_atTop
    (show 0 ≤ 2 * x ^ 2 / countCoefficient ^ 2 by positivity)).comp tendsto_natCast_sq).div_const 2
  convert h using 1
  · funext n
    dsimp [scaledCutoff]
    ring
  · congr 1
    ring

private theorem tendsto_scaledShift (δ : ℝ) :
    Tendsto (fun n : ℕ ↦ (scaledShift δ n : ℝ) / (n : ℝ)^2) atTop
      (𝓝 (δ / countCoefficient ^ 2)) :=
  tendsto_floor_scaled _

private theorem tendsto_shifted_cutoffs (t u δ : ℝ) :
    Tendsto (fun n : ℕ ↦ (((scaledCutoff u n : ℤ) + scaledCutoff t n +
      2 * scaledShift δ n : ℤ) : ℝ) / 2 / (n : ℝ)^2) atTop
        (𝓝 ((t^2 + u^2 + δ) / countCoefficient ^ 2)) ∧
    Tendsto (fun n : ℕ ↦ (((scaledCutoff u n : ℤ) + scaledCutoff t n -
      2 * scaledShift δ n : ℤ) : ℝ) / 2 / (n : ℝ)^2) atTop
        (𝓝 ((t^2 + u^2 - δ) / countCoefficient ^ 2)) := by
  have h := (tendsto_scaledCutoff t).add (tendsto_scaledCutoff u)
  constructor
  · convert h.add (tendsto_scaledShift δ) using 1
    · funext n
      push_cast
      ring
    · congr 1
      ring
  · convert h.sub (tendsto_scaledShift δ) using 1
    · funext n
      push_cast
      ring
    · congr 1
      ring

private theorem eventually_dim_pos {D : ℕ → ℕ} {l : ℝ} (hl : 0 < l)
    (h : Tendsto (fun n : ℕ ↦ logb 2 (D n) / n) atTop (𝓝 l)) :
    ∀ᶠ n in atTop, 0 < D n := by
  filter_upwards [h.eventually_const_lt hl] with n hn
  by_contra! h
  simp [Nat.eq_zero_of_le_zero h] at hn

private theorem tendsto_logb_product {D Q : ℕ → ℕ} {w : ℝ} (hw : 0 < w)
    (hD : Tendsto (fun n : ℕ ↦ logb 2 (D n) / n) atTop (𝓝 w))
    (hQ : Tendsto (fun n : ℕ ↦ logb 2 (Q n) / n) atTop (𝓝 0)) (hq : ∀ n, 0 < Q n) :
    Tendsto (fun n : ℕ ↦ logb 2 (Q n * D n : ℕ) / n) atTop (𝓝 w) := by
  refine (by simpa using hQ.add hD : Tendsto _ _ (𝓝 w)).congr' ?_
  filter_upwards [eventually_dim_pos hw hD] with n hn
  simp only [Nat.cast_mul, logb_mul (b := 2) (x := (Q n : ℝ)) (y := (D n : ℝ))
    (by exact_mod_cast (hq n).ne') (by exact_mod_cast hn.ne'), add_div]

/-- The label and state dimensions have the prescribed rates, and the two
tagged intermediate state spaces have the shifted square-root rates. -/
theorem exists_scaled_dimensions (t u δ : ℝ) (ht : 0 < t) (hu : 0 < u)
    (hlo : -(t^2 + u^2) < δ) (hhi : δ < t^2 + u^2) :
    ∃ (H E : ℕ → ℕ) (s : ℕ → ℤ),
      (∀ᶠ n in atTop, 0 < Fintype.card (Label (H n)) ∧ 0 < (states (E n)).card) ∧
      Tendsto (fun n : ℕ ↦ logb 2 (Fintype.card (Label (H n))) / n) atTop (𝓝 t) ∧
      Tendsto (fun n : ℕ ↦ logb 2 ((states (E n)).card) / n) atTop (𝓝 u) ∧
      Tendsto (fun n : ℕ ↦ logb 2 (((H n+1)^3 * (states ((E n : ℤ) + H n + 2*s n)).card : ℕ)) / n)
        atTop (𝓝 (√(t^2 + u^2 + δ))) ∧
      Tendsto (fun n : ℕ ↦ logb 2 (((H n+1)^3 * (states ((E n : ℤ) + H n - 2*s n)).card : ℕ)) / n)
        atTop (𝓝 (√(t^2 + u^2 - δ))) := by
  let H := scaledCutoff t
  let E := scaledCutoff u
  let s := scaledShift δ
  have hstate (x : ℝ) (hx : 0 < x) :
      Tendsto (fun n : ℕ ↦ logb 2 ((states (scaledCutoff x n)).card) / n) atTop (𝓝 x) := by
    have hx' := @tendsto_states_log (fun n ↦ (scaledCutoff x n : ℤ)) (x^2) (by positivity)
      (by simpa only [Int.cast_natCast] using tendsto_scaledCutoff x)
    simpa only [sqrt_sq hx.le] using hx'
  have hlabel := tendsto_label_log_of_states ht (hstate t ht)
  have htag := tendsto_logb_cube_overhead (by positivity : 0 ≤ 2 * t^2 / countCoefficient^2)
    (scaledCutoff_le t)
  obtain ⟨hp, hm⟩ := tendsto_shifted_cutoffs t u δ
  refine ⟨H, E, s, (eventually_dim_pos ht hlabel).and (eventually_dim_pos hu (hstate u hu)),
    hlabel, hstate u hu, ?_, ?_⟩
  · exact tendsto_logb_product (sqrt_pos.mpr (by linarith)) (tendsto_states_log (by linarith) hp)
      (by simpa only [H, Nat.cast_pow] using htag) (fun _ ↦ by positivity)
  · exact tendsto_logb_product (sqrt_pos.mpr (by linarith)) (tendsto_states_log (by linarith) hm)
      (by simpa only [H, Nat.cast_pow] using htag) (fun _ ↦ by positivity)

end Fermion

end

end

end OAI.NumberTheory.Transcendence.Shared.SpectralBooks
