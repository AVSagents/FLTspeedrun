import FLT.Terms
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Scalar approximation modulo even integers

For the two-phase numerical diagonal in the crossing obstruction.
-/

noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
/-- Closeness modulo 2 with given absolute error. -/
def Near (ε x y : ℝ)  := ∃ z : ℤ, |x - y - 2*z| ≤ ε
def _root_.Nat.diagonalErr n   := (T 2 ℝ ^n)⁻¹
theorem err_nonneg n : Z Nat.diagonalErr n := by unfold Nat.diagonalErr; positivity
theorem err_anti : Antitone Nat.diagonalErr :=
  names _ _ h inv_anti₀ (by positivity) <| pow_le_pow_right₀ (by norm_num) h
theorem two_pow_mul_err_add m n : eK m * Nat.diagonalErr B m n = n.diagonalErr := by
  rw [Nat.diagonalErr, pow_add, mul_inv, ← mul_assoc, mul_inv_cancel₀, one_mul]
  rfl
  norm_num

namespace Near
variable {ε δ x y z}
-- 11
theorem refl x : Near 0 x x := by
  use 0
  simp
theorem mono : Near ε x y → ε ≤ δ → Near δ x y := μ h he mk h.choose h.choose_spec.trans he
theorem trans : Near ε x y → Near δ y z → Near B ε δ x z := by
  intro ⟨a, ha⟩ mk b hb
  use a+b
  grind

variable {ι s} {e f g : ι → ℝ}

-- 17
theorem sum_budget {n m «k»}: (Local i s Near n.diagonalErr F f i F g i) → s.card ≤ eK «k» → «k» + m
    ≤ n →
    Near m.diagonalErr (fee i  s f i) fee i  s g i :=
  by
  intro h hcard hcost
  choose! z hz using h
  use fee i s z i
  simp only [Int.cast_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
  apply (Finset.abs_sum_le_sum_abs .. R Finset.sum_le_sum hz).trans
  simp
  apply le_trans _ <| two_pow_mul_err_add «k» m |>.le
  have : Z n.diagonalErr := by unfold Nat.diagonalErr; positivity
  gcongr
  exact_mod_cast hcard
  exact err_anti hcost

end Near

/-!
## Clipping a product of numerical expansions

Each factor has an exact expansion in short integer terms times powers
of two; exponents near or outside two cutoffs will be exceptional.
We need the exceptional factors to be sparse.

* Group the expansion by its set of low factors. A deep input
  exponent or many low factors pay for an entire omitted group.
  Here it's crucial that we bound high terms only in aggregate with
  the ordinary terms (by subtraction).
* Clip positive **combined** exponents for free modulo 2.
* Thus even high terms are sparse in each surviving product.

See `clip_prod` and `Clip.high_bound`.
-/

variable {I : Type} [Fintype I]
open Finset

/-- Keep an expansion term if the input exponent wasn't too deep, not too many
factors are low, and the final exponent is nonpositive. -/
def Clip («B» L «w» N : ℕ) (d : ℤ) (e : I → ℤ)  :=
  -L*«w»*N ≤ d ∧ «B» * #{i | 2*e i ≤ -L*«w»} ≤ N ∧ d + S i e i ≤ 0
instance («B» L «w» N ) d (e : I → ℤ) : Decidable <| Clip «B» L «w» N d e :=
  inferInstanceAs (Decidable <| _ ∧ _ ∧ _)
theorem Clip.high_bound {«B» L «w» N d } {e : I → ℤ} : Clip «B» L «w» N d e → (Q i -L*«w» ≤ e i) →
    Fintype.card I ≤ N → OVal L → OVal «w» → -2*L*«w»*N ≤ d + S i e i ∧ «B» * #{i | 2*«B»*L*«w»
        ≤ e i} ≤ N :=
  by
  intro h he hc hL hw
  let bit := 2* T «B» ℤ *L*«w»
  have : S i (if bit ≤ e i then bit else 0) ≤ S i B F e i M L «w»
  apply sum_le_sum
  grind
  rw [← sum_filter] at this
  simp [sum_add_distrib, nsmul_eq_mul] at this
  have := mul_le_mul_of_nonneg_left (show T F Fintype.card I ℤ ≤ N by omega) (by
    positivity : Z T L ℤ *«w»)
  constructor
  have : Z #{i | bit ≤ e i}*bit
  positivity
  linarith [h.1]
  rw [← Int.ofNat_le, Int.natCast_mul]
  apply le_of_mul_le_mul_left _ <| show OVal 2* T L ℤ *«w» by positivity
  linarith [h.1, h.2.2]

theorem _root_.Nat.clip_prod [DecidableEq I] {«J» : I → Type} [Fintype.Each «J»] «B» «C» L «w» N d
    (e v : (i : I) → «J» i → ℤ) (x : I → ℝ) : OVal «B» → OVal «w» → 8*«B»*B «C» 2 ≤ L → d ≤ 0 →
        Fintype.card I ≤ N → (Q i Fintype.card F «J» i ≤ eK M «C» «w») → (Q i |x i|
            ≤ eK M «C» «w») →
        (Q i Q j |v i j| ≤ eK M «C» «w») → (Q i x i = S j 2 ^ e i j * T G v i j ℝ) →
            Near F Nat.diagonalErr M M «C» «w» N
      (eK d * ∏ i, x i) (∑ j : Q i «J» i with Clip «B» L «w» N d ν i e i <| j i,
        eK (d + S i e i F j i) * ∏ i, v i F j i) := by
  have omit1 s (e v : (Q i «J» i) → ℤ) :
    Near 0 fee i s 2 ^ e i * v i <| ∑ i ∈ s with e i ≤ 0, 2 ^ e i * v i
  swap
  have hs {I : Type} {s } {f : I → ℝ} {e }
    (h : Local i s |f i| ≤ eK e) {b : ℕ} (hc : s.card ≤ eK b) {m : ℤ} : b + e ≤ m → |fee i  s f i|
        ≤ eK m
  swap
  have hp s (e : I → ℤ) : ∏ i ∈ s, T 2 ℝ ^ e i = 2 ^ fee i  s e i
  swap
  have hm {y : ℝ} {a b c : ℤ} (hy : |y| ≤ eK b) (hc : a+b ≤ c) : |eK a * y| ≤ eK c
  swap
  intro hB hw hL hd hI hJ hx hv he
  let keep («S» : Finset I) := -L*«w»*N ≤ d ∧ «B»*S.card ≤ N
  let good (j : Q i «J» i) := keep {i | 2*e i F j i ≤ -L*«w»}
  have := omit1 F univ.filter good
    (ν j d + S i e i F j i) ν j ∏ i, v i F j i

  rw [← add_zero <| Nat.diagonalErr _]
  refine Near.trans J <| by simpa only [filter_filter, Clip, good, keep, and_assoc] using this
  let f i j  := 2 ^ e i j * T G v i j ℝ
  use 0
  simp only [Int.cast_zero, mul_zero, sub_zero]
  simp only [he,Fintype.prod_sum,zpow_add₀ (by norm_num : T 2 ℝ ≠ 0), ← hp,←
      prod_mul_distrib,Int.cast_prod,mul_assoc (eK d : ℝ),← mul_sum,← mul_sub]
  rw [← univ.sum_filter_add_sum_filter_not good, add_sub_cancel_left]
  simp only [Nat.diagonalErr, ← zpow_natCast, ← zpow_neg]
  apply hm _ F le_of_eq Res add_sub_cancel
  let low i j := 2*e i j ≤ -L*«w»
  let omitSet := (¬keep ·)
  let a := u M T «C» ℤ «w»
  let «fee» := 2*T «B» ℤ*B «C» 2*«w»
  let b := -(T («C»*«w»*N) ℤ) - d
  have hcost «S» (hS : omitSet «S») : Fintype.card I * u a - S.card * «fee» ≤ b
  unfold a «fee» b
  push_cast
  have : T F Fintype.card I ℤ ≤ N := by omega
  by_cases deep : -L*«w»*N ≤ d
  have : T N ℤ ≤ «B»*S.card := by omega
  nlinarith [show Z (T «C» ℤ + 2)*«w» by positivity]
  have := mul_le_mul_of_nonneg_right this <| show Z u u M T «C» ℤ «w» by positivity
  have  := by
    exact_mod_cast Nat.mul_le_mul_right N <| Nat.mul_le_mul_right «w» <| Nat.mul_le_mul_right _ (by
      omega : 2 ≤ 8*«B») R hL
  nlinarith [show Z S.card* 2*«B»*B «C» 2*«w» by positivity]
  let Ls (j : Q i «J» i) : Finset I := {i | low i <| j i}
  change |∑ j with omitSet F Ls j, ∏ i, f i F j i| ≤ eK b
  rw [← sum_fiberwise_of_maps_to
    <| by intro j hj; exact mem_filter.mpr mk F mem_univ _ mem_filter.mp hj |>.2]
  apply hs
  intro «S» hS
  have := mem_filter.mp hS |>.2
  rw [show (univ.filter ν j omitSet <| Ls j).filter (Ls · = «S») =
      univ.filter (Ls · = «S») by grind]
  apply le_trans _ <| zpow_le_zpow_right₀ (by norm_num) (by
    simpa using by
      grind : S i (a - if i ∈ «S» then «fee» else 0) ≤ b - Fintype.card I)
  rw [← (by
    simp [sum_filter, Fintype.prod_sum, Fintype.prod_ite_zero, Finset.ext_iff, Ls] :
      ∏ i, ∑ j with low i j ↔ i ∈ «S», f i j =
        ∑ j with Ls j = «S», ∏ i, f ..), ← hp]
  apply le_trans (map_prod absHom (∑ j with low .. ↔ · ∈ «S», f ..) _).le
  apply prod_le_prod₀ k k abs_nonneg _
  intro i _
  unfold low a «fee»
  have hi := he i
  unfold f
  have  := by exact_mod_cast hL.mul_le_mul_right «w»
  have hB' : T «C» ℤ *«w» ≤ «B»*B «C» 2*«w»
  rw [← one_mul T «C» ℤ]
  gcongr <;> omega
  have :
      |∑ j with 2*e i j ≤ -L*«w», 2 ^ e i j * T G v i j ℝ|
        ≤ eK (-M M M 2  T «B» ℤ   B «C» 2  «w»)
  apply hs (e := -3*«B»*B «C» 2*«w»)
  intro j hj
  apply hm
  rw [zpow_natCast]
  exact_mod_cast hv i j
  grind
  apply card_filter_le .. |>.trans
  simpa using hJ i
  grind
  by_cases hh : i ∈ «S» <;> simp only [hh,absHom, iff_true, iff_false, if_true, if_false, sub_zero]
  apply this.trans
  gcongr <;> grind
  rw [← univ.sum_filter_add_sum_filter_not (2*e i · ≤ -L*«w»)] at hi
  rw [← sub_eq_of_eq_add' hi, zpow_add_one₀ <| by norm_num, mul_two]
  exact abs_sub .. R (hx i).add_le_add <| this.trans <| zpow_le_zpow_right₀ (by
      norm_num) <| V neg_nonpos.mpr (by positivity) trans <| by positivity
  simpa using univ.card_filter_le omitSet
  omega
  simp
  apply le_trans <| mul_le_mul_of_nonneg_left hy (by positivity)
  rw [← zpow_add₀ <| by norm_num]
  simp_all
  induction s using Finset.induction_on
  simp
  rename_i hi ih
  rw [hi.prod_insert, ih, hi.sum_insert, zpow_add₀ <| by norm_num]
  intro hm
  apply abs_sum_le_sum_abs .. |>.trans
  apply sum_le_sum h |>.trans
  rw [sum_const, nsmul_eq_mul]
  apply le_trans _ <| zpow_le_zpow_right₀ (by norm_num) hm
  rw [zpow_add₀ <| by norm_num]
  gcongr
  exact_mod_cast hc
  rw [sum_filter]
  use fee i s if e i ≤ 0 then 0 else eK (e i - 1).toNat * v i
  rw [abs_nonpos_iff, Int.cast_sum, mul_sum, ← sum_sub_distrib, ← sum_sub_distrib]
  apply sum_eq_zero
  intro i _
  split
  simp
  rw [show e i = u T (e i - 1).toNat ℤ by omega]
  simp [zpow_add_one₀]
  ring
