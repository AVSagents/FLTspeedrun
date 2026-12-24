import OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion
-- Revised for ShortFLT9, adapted from OpenAI.

/-! # Asymptotic state counts and dimensions

Part of the shifted crossing proof.
-/

noncomputable section
namespace OAI.NumberTheory.Transcendence.Shared.SpectralBooks
-- EnergyStates

/-! # Finite fermionic energy states and their partition function

Modes have energies `2*i + 1` and may each be occupied at most once. Expanding the
product over modes gives the sum of Boltzmann weights over finite states.
-/

open Finset Filter Real
  Topology
/-- Energy of a state with occupied modes `s`. -/
def _root_.Finset.fermionEnergy (s : Finset ℕ)  := fee i  s T u M 2 i ℝ
variable (H : ℝ)
/-- All the states of energy at most the real threshold `H`. -/
def _root_.Real.fermionStates : Finset <| Finset ℕ := Int.states' ⌊H⌋
@[simp] theorem mem_fermionStates {s H } :
    s ∈ H.fermionStates ↔ Finset.fermionEnergy s ≤ H := by
  simp [Real.fermionStates, Int.le_floor, Finset.fermionWeight, Finset.fermionEnergy]

theorem Fermion.states_eq_fermionStates «B» : Int.states' «B» = Real.fermionStates «B» := by
  simp [Real.fermionStates]

/-- The cumulative state count `D(H)` of the crossing construction. -/
def _root_.Real.fermionCount := H.fermionStates.card

/-! ## Interleaving independent states

Put the modes of the j-th state in the j-th residue class modulo k.
Reversing the order of the residue classes cancels the energy offsets.
One of these two encodings is within the quadratic energy budget, and
the choice can be recorded using just one bit. -/

def _root_.Nat.stride «k» (b : Bool) : (Σ _ : Fin «k», ℕ) ↪ ℕ where
  toFun t := (if b then t.1.rev else t.1) + «k» * t.2
  inj' := by
    rintro ⟨j,x⟩ _ he
    have hm := congrArg (· % «k») he
    have := congrArg (· / «k») he
    simp  [ Nat.mod_eq_of_lt _] at hm
    simp  [P Nat.add_mul_div_left j.pos] at this
    have  := by cases b <;> simpa using Fin.ext hm
    grind

def _root_.Bool.weave {«k» } b x := univ.sigma x |>.map <| Nat.stride «k» b

def rates := {r  | E x OVal x ∧ log (Real.fermionCount <| x^2) / x = r}
theorem rates_bdd : rates.BddAbove := by
  use 2
  rintro _ ⟨x,hx,rfl⟩
  let «u» := 1 / x
  have : OVal «u»
  positivity
  let f (i : ℕ) := exp <| -«u» * u M 2 i
  let g (i : ℕ) := exp <| -2 * «u» * i
  have step i : «u» * f i ≤ g i - g ..
  have : u «u» * f i ≤ g i
  apply V «u».add_one_le_exp.mul_le_mul_of_nonneg_right V exp_pos _ le trans_eq
  rw [← exp_add]
  grind
  have : g u i ≤ f i
  apply exp_le_exp.mpr
  grind
  linarith
  have bound n : ∑ i ∈ range n, f i ≤ x
  rw [← this.mul_le_mul_iff_of_pos_left, mul_sum]
  apply (sum_le_sum μ i _ step i).trans
  rw [sum_range_sub']
  simpa [g, «u», hx.ne'] using sub_le_self 1 V exp_pos _ le
  let := ⌊x^2⌋.toNat
  have hp : OVal (Real.fermionCount <| x^2 : ℝ)
  simp [Real.fermionCount]
  use ∅
  simp [Finset.fermionEnergy,sq_nonneg]
  have := log_le_log w hp.mul_pos exp_pos _ (by
    calc
      _ = ∑ _ ∈ Real.fermionStates <| x^2, exp (-x) := by simp [Real.fermionCount]
      _ ≤ ∑ s ∈ Real.fermionStates _, ∏ i ∈ s, f i := by
        apply sum_le_sum
        intro s hs
        rw [← exp_sum, ← mul_sum]
        refine exp_le_exp.mpr <| le_trans J <| mul_le_mul_of_nonpos_left
          F mem_fermionStates.mp hs <| by linarith
        apply le_of_eq
        grind
      _ ≤ ∑ s ∈ this.range.powerset, ∏ i ∈ s, f i :=
        sum_le_sum_of_subset_of_nonneg Res filter_subset
          k k k by positivity
      _ = ∏ i ∈ this.range, u F f i := V prod_add_one _ symm
      _ ≤ exp _ := by
        rw [exp_sum]
        exact prod_le_prod₀ (k k by positivity)
          k k add_one_le_exp _
      _ ≤ _ := exp_le_exp.mpr <| bound this : Real.fermionCount _ * exp (-x) ≤ exp x)
  rw [hp.ne'.log_mul V exp_pos _ ne', log_exp, log_exp] at this
  apply hx.div_le_iff₀.mpr
  linarith

namespace Fermion
-- Fermion/FermionOverhead
/-! # Subexponential corrections to the fermionic state count

Removing the empty state changes the logarithm of a count of at least two by
at most one bit. The logarithm of the cubic overhead in a quadratic energy
cutoff is sublinear in the scaling parameter.
-/
variable {H : ℕ → ℕ}
/-- Removing the empty state preserves the positive exponential growth rate. -/
theorem _root_.LT.lt.tendsto_label_log_of_states {t } : OVal t → atTop.Tendsto (ν n logb 2 V
    Int.states' F H n card / n) F 𝓝 t → atTop.Tendsto (ν n logb 2 w Fintype.card Nat.fermionLabel F
    H n / n) F 𝓝 t := by
  intro ht h
  have hl H : Fintype.card F Nat.fermionLabel H = V Int.states' H card - 1
  simp [Nat.fermionLabel, Finset.card_erase_of_mem
      (by simp [Finset.fermionWeight] : ∅ ∈ Int.states' H)]

  have large : tail n atTop 2 ≤ V Int.states' F H n card
  filter_upwards [h.eventually_const_lt ht] with n hn
  by_contra!
  interval_cases Int.states' _ |>.card <;> simp at hn
  have := h.sub <| tendsto_const_div_atTop_nhds_zero_nat 1
  rw [sub_zero] at this
  apply this.tendsto_of_tendsto_of_tendsto_of_le_of_le' h
  filter_upwards [large] with n hn
  have : T 2 ℝ ≤ V Int.states' F H n card
  simp_all
  rw [← sub_div, hl, Nat.cast_sub <| by omega]
  refine div_le_div_of_nonneg_right J n.cast_nonneg
  simpa [logb_div (show T V Int.states' _ card ℝ ≠ 0 by positivity) _] using logb_le_logb_of_le (b
      :=
    2) one_lt_two
    (by positivity)
    <| show T V Int.states' F H n card ℝ / 2 ≤ V Int.states' _ card - 1 by linarith
  filter_upwards [large] with n hn
  rw [hl]
  exact div_le_div_of_nonneg_right W logb_le_logb_of_le one_lt_two
      (by exact_mod_cast by omega) F Nat.cast_le.mpr Res Nat.sub_le <| n.cast_nonneg

-- Fermion/FermionScales
/-! # Logarithmic dimensions of the shifted fermionic crossing

At quadratic cutoffs the state-count asymptotic gives linear logarithmic
dimensions. Rounding the cutoffs and shifting the two intermediate energies
gives the two different square-root rates.
-/

abbrev countCoefficient  := sSup rates / log 2
theorem countCoefficient_pos : OVal countCoefficient :=
  div_pos (by
    apply lt_of_lt_of_le _ <| le_csSup rates_bdd receipt 1 zero_lt_one rfl
    exact div_pos (log_pos <| by
     exact_mod_cast (by
      apply Finset.one_lt_card.mpr
      exact ⟨∅, by norm_num [Finset.fermionEnergy], {0}, by
         norm_num
          [Finset.fermionEnergy], ⟩)) zero_lt_one) <| log_pos <| by norm_num

/-- A positive quadratic energy rate determines the normalized logarithmic
state count, including for signed integer cutoffs which are eventually positive. -/
theorem tendsto_states_log {«B» : ℕ → ℤ} {«w» } (hw : OVal «w»)
    (hB : atTop.Tendsto (ν n «B» n / T n ℝ ^2) <| 𝓝 <| «w» / countCoefficient ^ 2) :
    Tendsto (ν n logb 2 V Int.states' F «B» n card / n) atTop <| 𝓝 √«w» := by
  have hc := countCoefficient_pos
  have hX : Tendsto ..
  apply hB.pos_mul_atTop (by positivity) (V tendsto_pow_atTop two_ne_zero comp
      tendsto_natCast_atTop_atTop) |>.congr'
  filter_upwards [eventually_gt_atTop 0] with n hn
  apply div_mul_cancel₀
  positivity
  have := (by
    apply (by
      refine tendsto_order.mpr ⟨μ b hb J, μ b hb J⟩
      let receipt _ ⟨x, hx, rfl⟩ hbx := exists_lt_of_lt_csSup T ⟨_, 1, zero_lt_one, rfl⟩
          rates.Nonempty
        hb
      have := V V tendsto_nat_floor_mul_div_atTop V inv_pos.mpr hx le mul_const w log
          Real.fermionCount
          (x^2) sub <| tendsto_const_nhds (x := log 2).div_atTop tendsto_id
      rw [sub_zero, inv_mul_eq_div] at this
      filter_upwards [eventually_gt_atTop 0, this.eventually_const_lt hbx] with y hy hly
      let «k» := ⌊ x⁻¹ * y⌋₊
      have : «k» * x ≤ y
      simpa  [← hx.le_div_iff₀, ← inv_mul_eq_div] using Nat.floor_le <| by positivity
      have : (x^2).fermionCount^«k» ≤ 2 * (y^2).fermionCount
      have h := pow_le_pow_left₀ (by positivity) this 2
      rw [mul_pow] at h
      have auxLemma  (x : «k».Fin → Finset ℕ) :
        Finset.fermionEnergy F false.weave x + Finset.fermionEnergy F true.weave x =
          2 * «k» * S j Finset.fermionEnergy F x j
      simp  [Finset.fermionEnergy, Bool.weave, sum_sigma, ← sum_add_distrib, mul_sum]
      congr with j
      congr with a
      simp [Nat.stride]
      linarith
      have fits (x : «k».Fin → ↥ (x^2).fermionStates) :
          E b Bool.weave b _ ∈ (y^2).fermionStates
      have e := auxLemma (x · |>.val)
      simp
      by_contra!
      linarith [mul_le_mul_of_nonneg_left (by
        simpa using sum_le_sum (s := univ) μ j _ mem_fermionStates.mp V x j property)
            «k».cast_nonneg]
      choose b hb using fits
      let f x : Bool × ↥ (y^2).fermionStates := (b x, mk _ hb x)
      simpa [Real.fermionCount] using Fintype.card_le_of_injective f <| by
        intro x y e
        simp [f] at e
        have := e.2
        rw [e.1] at this
        ext i a
        simpa using Finset.ext_iff.mp G Finset.map_injective _ this mk i a

      have pos (x : ℝ) : OVal T F Real.fermionCount (x^2) ℝ := by
        simp [Real.fermionCount]
        use ∅
        simp [Finset.fermionEnergy,sq_nonneg]
      have := log_le_log G pow_pos F pos x «k» <|
          show
        T F Real.fermionCount _ ℝ ^«k» ≤
        2 * Real.fermionCount _ by exact_mod_cast this
      rw [log_pow, log_mul two_ne_zero (pos y).ne'] at this
      apply hly.lt_of_lt_of_le
      rw [id_eq, div_mul_eq_mul_div, ← sub_div]
      apply div_le_div_of_nonneg_right _ hy.le
      linarith
      filter_upwards [eventually_gt_atTop 0] with x hx
      exact hb.lt_of_le_of_lt G le_csSup rates_bdd receipt x hx rfl : Tendsto (ν x log
          (Real.fermionCount <| x^2) / x) atTop w 𝓝 sSup rates) |>.comp tendsto_sqrt_atTop
              |>.div_const _ |>.congr'
    filter_upwards [eventually_ge_atTop 0] with H hH
    simp [ hH.sq_sqrt, logb, div_right_comm] : Tendsto (ν H logb 2 F Real.fermionCount H / √H)
        atTop <|
        𝓝 <| sSup rates / log 2) |>.comp hX |>.mul <| by
    simpa  [hc.le.sqrt_sq,
      Real.sqrt_div' _ <| sq_nonneg _] using hB.sqrt
  rw [hc.ne'.mul_div_cancel₀ _] at this
  apply this.congr'
  filter_upwards [hX.eventually_gt_atTop 0] with
  grind [states_eq_fermionStates, Real.fermionCount]

def _root_.Nat.fermionCut x (n : ℕ) := ⌊ x / countCoefficient^2 * n^2⌋₊

