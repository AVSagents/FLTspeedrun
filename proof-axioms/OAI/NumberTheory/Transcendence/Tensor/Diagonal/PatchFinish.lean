module -- Direct boundary support for ShortFLT4, adapted from OpenAI.

public import OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchSpec
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchInitial
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchStraighten

import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Algebra.BigOperators.Field

/-!
# From bounded integer tests to an exact patch

Average products of Fejér kernels over a complete period to find
simultaneous modular approximations. Round the coefficients only once,
after all crossings have been resolved. Both the error and the modular
carry have bounded height and can be decoded at the two edges.
-/

noncomputable section

namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
namespace Patch

section
open Finset
open scoped ComplexConjugate Real Classical
variable {X I G : Type} [Fintype X] [Fintype I] [Fintype G]

private def phase (t : ℝ) := Complex.exp ((t:ℂ) * (2 * ↑π * Complex.I))

private lemma pha_add (x y : ℝ) : phase (x+y) = phase x * phase y := by
  simp [phase, add_mul, Complex.exp_add]

private lemma pha_nat (x : ℝ) (n : ℕ) : phase (n*x) = phase x ^ n := by
  simp [phase,mul_assoc,Complex.exp_nat_mul]

private lemma pha_neg (x : ℝ) : phase (-x) = conj (phase x) := by
  simp [phase, ← Complex.exp_conj,map_ofNat]

private lemma pha_norm (x : ℝ) : ‖phase x‖ = 1 := by
  simp [phase, Complex.norm_exp]

private lemma pha_near (x : ℝ) : |x - round x| ≤ ‖phase x - 1‖ := by
  have h := Real.le_sin_mul (by positivity : 0 ≤ 2 * |x - round x|)
    (by linarith [abs_sub_round x])
  have he : phase x = Complex.exp (Complex.I * ((2 * π * (x - round x) : ℝ) : ℂ)) := by
    rw [show (Complex.I * ((2 * π * (x - round x) : ℝ) : ℂ)) =
        ((x:ℂ) * (2 * ↑π * Complex.I)) - (round x:ℂ) * (2 * ↑π * Complex.I) by push_cast; ring,
      Complex.exp_sub,Complex.exp_int_mul_two_pi_mul_I,div_one]
    rfl
  rw [he, Complex.norm_exp_I_mul_ofReal_sub_one, Real.norm_eq_abs, abs_mul,
    abs_of_pos (by norm_num : (0:ℝ)<2),Real.abs_sin_eq_sin_abs_of_abs_le_pi]
  · rw [show |2 * π * (x - round x) / 2| = π/2 * (2 * |x - round x|) by
      rw [abs_div, abs_mul, abs_of_pos (by positivity : 0 < 2*π),abs_of_pos (by norm_num : (0:ℝ)<2)]
      ring]
    linarith [abs_nonneg (x - round x)]
  · rw [abs_div, abs_mul, abs_of_pos (by positivity : 0 < 2*π),abs_of_pos (by norm_num : (0:ℝ)<2)]
    nlinarith [abs_sub_round x, Real.pi_pos]

/-- Unnormalized Fejér kernel for a phase measured in turns. -/
private def ker (T : ℕ) (t : ℝ) : ℝ := ‖∑ i ∈ range T, phase t ^ i‖^2

private lemma ker_le (T : ℕ) (t : ℝ) : ker T t * ‖phase t - 1‖ ^ 2 ≤ 4 := by
  rw [ker, ← mul_pow, ← norm_mul, geom_sum_mul]
  have h := norm_sub_le (phase t ^ T) 1
  rw [norm_pow, pha_norm,one_pow,norm_one] at h
  nlinarith [norm_nonneg (phase t ^ T - 1)]

private lemma ker_expand (T : ℕ) (t u : ℝ) :
    ker T t * (phase u).re =
    ∑ i ∈ range T, ∑ j ∈ range T, (phase (u + ((i:ℝ) - j)*t)).re := by
  rw [ker, Complex.sq_norm]
  simp only [← Complex.re_sum, sub_mul]
  simp only [sub_eq_add_neg, pha_add, pha_neg, pha_nat]
  simp only [← Finset.mul_sum, ← Finset.sum_mul, ← map_sum, Complex.mul_conj]
  simp [Complex.mul_re, mul_comm]

/-- Nonnegative correlations on a finite frequency box force simultaneous
approximation to the origin. Each extra Fejér factor increases the total
mass by at least T. A bad coordinate costs at most 4 Q⁴ times the mass
with that factor omitted, so even the union of all bad sets misses a point. -/
private lemma simultaneous [Nonempty G] (L : G → X → ℝ) {T Q : ℕ}
    (hq : 0 < Q) (ht : 4 * (Fintype.card X : ℝ) * (Q:ℝ)^4 < T)
    (corr : ∀ f : X → ℤ, (∀ x, |f x| ≤ (T:ℤ)) →
      0 ≤ ∑ c, (phase (∑ x, (f x:ℝ) * L c x)).re) :
    ∃ c, ∀ x, ‖phase (L c x) - 1‖ ≤ ((Q:ℝ)^2)⁻¹ := by
  let p (s : Finset X) (c : G) := ∏ x ∈ s, ker T (L c x)
  let m (s : Finset X) (f : X → ℤ) := ∑ c, p s c * (phase (∑ x, (f x:ℝ) * L c x)).re
  let ok (s : Finset X) := ∀ f : X → ℤ, (∀ x, |f x| ≤ (T:ℤ)) → (∀ x ∈ s, f x = 0) → 0 ≤ m s f
  have step (s : Finset X) (hs : ok s) (x : X) (hx : x ∉ s)
      (f : X → ℤ) (hf : ∀ x, |f x| ≤ (T:ℤ)) (hz : ∀ y ∈ insert x s, f y = 0) :
      (T:ℝ) * m s f ≤ m (insert x s) f := by
    let g (i j : ℕ) (y : X) := f y + if y=x then ((i:ℤ)-j) else 0
    have expansion : m (insert x s) f =
        ∑ i ∈ range T, ∑ j ∈ range T, m s (g i j) := by
      unfold m
      conv_rhs =>
        enter [2, i]; rw [Finset.sum_comm]
      rw [Finset.sum_comm (s := range T)]
      refine sum_congr rfl fun c _ => ?_
      unfold p
      rw [prod_insert hx, mul_comm (ker T _) _, mul_assoc,ker_expand]
      simp only [
        mul_sum, g, Int.cast_add, Int.cast_ite, Int.cast_sub, Int.cast_natCast,
        Int.cast_zero, add_mul, sum_add_distrib, ite_mul,zero_mul,sum_ite_eq',mem_univ, ite_true]
    rw [expansion, ← nsmul_eq_mul, ← card_range T, ← sum_const, card_range]
    refine sum_le_sum fun i hi => ?_
    have lower : ∀ j ∈ range T, 0 ≤ m s (g i j) := by
      refine fun j hj => hs _ (fun y => ?_) (fun y hy => ?_)
      · by_cases h : y=x
        · simp only [g,h,hz _ (mem_insert_self ..),ite_true,zero_add]
          rw [mem_range] at hi hj
          rw [abs_le]; omega
        · simpa [g,h] using hf y
      · simp [g, hz y (mem_insert_of_mem hy), show y ≠ x from fun h => hx (h ▸ hy)]
    exact le_trans (by simp [show g i i = f by ext; simp [g]] : m s f ≤ m s (g i i))
      (single_le_sum lower hi)
  have good (s : Finset X) : ok s := by
    induction s using Finset.induction_on with
    | empty => intro f hf _; simpa [m,p] using corr f hf
    | @insert x s hx ih =>
      intro f hf hz
      exact le_trans (mul_nonneg (Nat.cast_nonneg _) (ih f hf fun y hy =>
        hz _ (mem_insert_of_mem hy))) (step s ih x hx f hf hz)
  have growth (s : Finset X) (x : X) (hx : x ∉ s) :
      (T:ℝ) * (∑ c, p s c) ≤ ∑ c, p (insert x s) c := by
    simpa [m,phase] using step s (good s) x hx 0 (by simp) (by simp)
  have tp : 0 < (T:ℝ) := lt_of_le_of_lt (by positivity) ht
  have pos (s : Finset X) : 0 < ∑ c, p s c := by
    induction s using Finset.induction_on with
    | empty => simp [p, Fintype.card_pos]
    | @insert x s hx ih => exact (mul_pos tp ih).trans_le (growth s x hx)
  by_contra! bad
  have h (c : G) : p univ c ≤ 4 * (Q:ℝ)^4 * ∑ x, p (univ.erase x) c := by
    obtain ⟨x,hx⟩ := bad c
    have pw (x : X) : 0 ≤ p (univ.erase x) c := prod_nonneg fun _ _ => sq_nonneg _
    have kw : ker T (L c x) ≤ 4 * (Q:ℝ)^4 := by
      have z := (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) hx.le 2)
        (show 0 ≤ ker T (L c x) from sq_nonneg _)).trans (ker_le ..)
      rw [inv_pow,← pow_mul, mul_inv_le_iff₀ (by positivity)] at z
      exact z
    apply le_trans _ (mul_le_mul_of_nonneg_left
      (single_le_sum (fun y _ => pw y) (mem_univ x)) (by positivity))
    exact (show p univ c = ker T (L c x) * p (univ.erase x) c from
      (mul_prod_erase _ _ (mem_univ _)).symm).trans_le (mul_le_mul_of_nonneg_right kw (pw x))
  have h' := mul_le_mul_of_nonneg_left (sum_le_sum (s:=univ) (fun c _ => h c)) tp.le
  rw [← mul_sum, sum_comm (s := (univ : Finset G)) (t := (univ : Finset X)),
    mul_left_comm, mul_sum (s := (univ : Finset X)) (a := (T:ℝ))] at h'
  refine (not_le.mpr (mul_lt_mul_of_pos_right ht (pos univ))) (h'.trans ?_)
  have a : ∑ x : X, (T:ℝ) * ∑ c, p (univ.erase x) c ≤
      ∑ _ : X, ∑ c, p univ c := sum_le_sum fun x _ => by
    simpa using growth (univ.erase x) x (by simp)
  exact (mul_le_mul_of_nonneg_left a (show (0:ℝ) ≤ 4 * (Q:ℝ)^4 by positivity)).trans_eq
      (by simp; ring)
private lemma phase_sum {S : Type} [Fintype S] (f : S → ℝ) :
    phase (∑ x, f x) = ∏ x, phase (f x) := by
  simp [phase,Complex.exp_sum,Finset.sum_mul]

private lemma ortho (N : ℕ) (hp : 0 < N) (a : ℤ) (ha : |(a:ℝ)| < N) (hz : a ≠ 0) :
    ∑ i : Fin N, phase ((-(a:ℝ)) / N) ^ i.val = 0 := by
  let x := -(a:ℝ) / N
  have en : phase x - 1 ≠ 0 := by
    intro h
    have hn := pha_near x
    rw [h,norm_zero,abs_nonpos_iff] at hn
    have ne : x ≠ 0 := by
      unfold x; exact div_ne_zero (by exact neg_ne_zero.mpr (by exact_mod_cast hz)) (by positivity)
    have hs : |x| < 1 := by
      unfold x;
        rwa [abs_div,abs_neg,abs_of_pos (by positivity : (0:ℝ)<N),div_lt_one (by positivity)]
    rw [sub_eq_zero.mp hn] at hs ne
    have z : |round x| < 1 := by exact_mod_cast hs
    apply ne
    exact_mod_cast (show round x = 0 by rw [abs_lt] at z; omega)
  rw [Fin.sum_univ_eq_sum_range (fun i => phase x ^ i)]
  apply (mul_eq_zero.mp ?_).resolve_right en
  rw [geom_sum_mul, ← pha_nat, show (N:ℝ) * x = -(a:ℝ) by unfold x; field_simp, sub_eq_zero]
  simpa [phase] using Complex.exp_int_mul_two_pi_mul_I (-a)

/-- The coefficient box is a complete period for every phase. Orthogonality
therefore kills each nontrivial correlation. The size bound and the test
hypothesis make all remaining phases trivial. -/
private theorem quantize (w : I → X → ℤ) (Y : X → ℤ) {R Q T : ℕ}
    {M : ℝ} (hp : 0 < R) (hq : 0 < Q)
    (size : ∀ i x, |(w i x : ℝ)| ≤ M)
    (gap : Fintype.card X * ((T:ℝ) * M) < R*Q)
    (weight : 4 * (Fintype.card X : ℝ) * (Q:ℝ)^4 < T)
    (tests : ∀ f : X → ℤ, (∀ x, |(f x:ℝ)| ≤ T) →
      (∀ i, ∑ x, f x * w i x = 0) → ∑ x, f x * Y x = 0) :
    ∃ b : I → ℤ, (∀ i, |b i| ≤ (Q:ℤ)) ∧
    ∀ x, ∃ z : ℤ, |(Y x:ℝ) - ∑ i, (b i:ℝ) * w i x - Q * z| ≤
      1 + Fintype.card I * M := by
  let N := R * Q
  have hn : 0 < N := by unfold N; positivity
  let _ : NeZero N := ⟨hn.ne'⟩
  let L (c : I → Fin N) (x : X) :=
    ((Y x:ℝ) - (∑ i, ((c i).val:ℝ) * w i x) / R) / Q
  obtain ⟨c,hc⟩ := simultaneous L hq weight (by
    intro f hf
    have hf' (x : X) : |(f x:ℝ)| ≤ T := by exact_mod_cast hf x
    let a i := ∑ x, f x * w i x
    let b := ∑ x, f x * Y x
    have expand (c : I → Fin N) : (∑ x, (f x:ℝ) * L c x) =
        (b:ℝ)/Q + ∑ i, ((c i).val:ℝ) * (-(a i:ℝ) / N) := by
      simp only [L,a,b,Int.cast_sum,Int.cast_mul,Finset.sum_div,mul_sum,
        neg_div,← Finset.sum_neg_distrib]
      rw [Finset.sum_comm (s := (univ : Finset I)) (t := (univ : Finset X)),
        ← sum_add_distrib]
      refine sum_congr rfl fun x _ => ?_
      rw [sub_div,mul_sub,sub_eq_add_neg, ← mul_div_assoc, Finset.sum_div, mul_sum,
          ← sum_neg_distrib]
      congr 1
      refine sum_congr rfl fun i _ => ?_
      unfold N
      push_cast
      ring
    simp only [← Complex.re_sum,expand, pha_add,phase_sum (S:=I),pha_nat,
      ← mul_sum, ← Fintype.prod_sum (fun (i : I) (j : Fin N) =>
        phase (-(a i:ℝ) / N) ^ j.val)]
    by_cases h : ∀ i, a i = 0
    · have hb : b = 0 := tests f hf' h
      simp [hb,h,phase,← Nat.cast_pow]
    · push Not at h
      obtain ⟨i,hi⟩ := h
      have bound : |(a i : ℝ)| < N := by
        simp only [a,Int.cast_sum,Int.cast_mul,N,Nat.cast_mul]
        refine (Finset.abs_sum_le_sum_abs ..).trans_lt (lt_of_le_of_lt ?_ gap)
        simpa using sum_le_sum (s := univ) (fun x _ => show
          |(f x:ℝ) * w i x| ≤ T * M by
            rw [abs_mul]; exact mul_le_mul (hf' _) (size ..) (abs_nonneg _) (Nat.cast_nonneg _))
      rw [prod_eq_zero (mem_univ i) (ortho N hn (a i) bound hi)]
      simp)
  let d (i) : ℝ := ((c i).val:ℝ) / R
  refine ⟨fun i => ⌊d i⌋, fun i => ?_, fun x => ⟨round (L c x), ?_⟩⟩
  · rw [abs_of_nonneg (Int.floor_nonneg.mpr (by unfold d; positivity))]
    refine (Int.cast_le (R := ℝ)).mp ((Int.floor_le _).trans ?_)
    unfold d
    rw [Int.cast_natCast,div_le_iff₀ (by positivity),mul_comm]
    exact_mod_cast (c i).isLt.le
  have h := mul_le_mul_of_nonneg_left ((pha_near _).trans (hc x))
    (show 0 ≤ (Q:ℝ) by positivity)
  rw [← abs_of_pos (show 0 < (Q:ℝ) by positivity), ← abs_mul, mul_sub,
    abs_of_pos (show 0 < (Q:ℝ) by positivity)] at h
  unfold L at h
  rw [mul_div_cancel₀ _ (show (Q:ℝ) ≠ 0 by positivity),
    show (Q:ℝ) * ((Q:ℝ)^2)⁻¹ = (Q:ℝ)⁻¹ by field_simp] at h
  have err : |∑ i, (d i - ⌊d i⌋) * w i x| ≤ Fintype.card I * M := by
    refine (Finset.abs_sum_le_sum_abs ..).trans ?_
    simpa using sum_le_sum (s := univ) (fun i _ => show
      |(d i - ⌊d i⌋) * w i x| ≤ M by
        rw [abs_mul, abs_of_nonneg (sub_nonneg.mpr (Int.floor_le _))]
        exact (mul_le_of_le_one_left (abs_nonneg _)
          (sub_le_iff_le_add'.mpr (Int.lt_floor_add_one _).le)).trans (size ..))
  have hi : (Q:ℝ)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by exact_mod_cast hq)
  refine le_trans ?_ (add_le_add (h.trans hi) err)
  refine le_trans (le_of_eq ?_) (abs_add_le ..)
  congr 1
  simp only [sub_mul,sum_sub_distrib,d,div_mul_eq_mul_div,← sum_div]
  ring

end

variable {K M L H w s B : ℕ}

/-- The modular carry has height controlled by the number and
height of the tables, independently of both precision parameters. -/
private theorem carry {I : Type} [Fintype I] {q h m : ℕ}
    (t b : I → ℤ) (x y z : ℤ)
    (ht : ∀ i, |t i| ≤ 2^h) (hb : ∀ i, |b i| ≤ 2^q)
    (hx : |x| ≤ 2^q * 2^m) (hy : |y| ≤ 2^m)
    (hc : (Fintype.card I:ℤ) * 2^h ≤ 2^m)
    (he : x - ∑ i, b i * t i - 2^q * z = y) :
    |z| ≤ 2^(m+2) := by
  have hs : |∑ i, b i * t i| ≤ 2^q * 2^m := by
    refine (Finset.abs_sum_le_sum_abs ..).trans ?_
    refine (Finset.sum_le_sum (g := fun _ => (2:ℤ)^q * 2^h) (fun i _ => ?_)).trans ?_
    · rw [abs_mul]
      exact mul_le_mul (hb _) (ht _) (abs_nonneg _) (by positivity)
    rw [Finset.sum_const, nsmul_eq_mul, Finset.card_univ, mul_left_comm]
    exact mul_le_mul_of_nonneg_left hc (by positivity)
  have hy' := hy.trans (le_mul_of_one_le_left (by positivity) (one_le_pow₀
    (show 1 ≤ (2:ℤ) by decide) (n := q)))
  have bound : |2^q * z| ≤ 2^q * 2^m + 2^q * 2^m + 2^q * 2^m := by
    rw [show 2^q * z = x - ∑ i, b i * t i - y by omega]
    exact (abs_sub ..).trans (add_le_add ((abs_sub ..).trans (add_le_add hx hs)) hy')
  rw [abs_mul, abs_of_pos (by positivity : (0:ℤ)<2^q)] at bound
  apply le_of_mul_le_mul_left _ (show (0:ℤ) < 2^q by positivity)
  rw [pow_add,← mul_assoc]
  linarith [show (0:ℤ) ≤ 2^q * 2^m by positivity]

private theorem Polygon.Spans.digits {P : Polygon (4*K) w s}
    (ha : P.Spans (8*K+4*(L+H)+3) (w/2) B) (hp : P.Small K)
    (hs : s ≤ 4*K) (hw : 0 < w) (hm : (B+2*K+1)*w+3 ≤ M*w) :
    ∃ (I : Type) (_ : Fintype I) (v : I → Bdy w s → ℤ) (y z : Bdy w s → ℤ),
      Fintype.card I ≤ 2^(w/2) ∧
      (∀ i, Thin (v i) (100*w) (List.ofFn id)) ∧
      (∀ i x, |v i x| ≤ 2^((L+H+M)*w)) ∧
      (∀ x, |y x| ≤ 2^(M*w)) ∧ (∀ x, |z x| ≤ 2^(M*w)) ∧
      ∀ x, 2^(L*w) * P.eval x = ∑ i, v i x + y x + 2^((L+H)*w) * z x := by
  obtain ⟨I,_,t,hc,ht,hb,test⟩ := ha
  let A := 8*K+4*(L+H)+3
  let q := (L+H)*w
  let m := (B+2*K+1)*w+1
  let R := 2^((8*K+A+B+1)*w)
  let Q := 2^q
  let T := 2^(A*w)
  let X := Bdy w s
  have cx : (Fintype.card X:ℝ) ≤ 2^(8*K*w) := by
    unfold X
    rw [card_bdy]
    push_cast
    apply pow_le_pow_right₀ (by norm_num)
    exact (Nat.mul_le_mul_left (2*w) hs).trans (le_of_eq (by ring))
  have gap : (Fintype.card X:ℝ)*((T:ℝ)*2^(B*w)) < (R:ℝ)*Q := by
    refine (mul_le_mul_of_nonneg_right cx (by positivity)).trans_lt ?_
    unfold T R Q
    push_cast
    rw [← pow_add, ← pow_add, ← pow_add]
    apply pow_lt_pow_right₀ (by norm_num)
    simp only [add_mul]
    omega
  have weight : 4 * (Fintype.card X:ℝ) * (Q:ℝ)^4 < T := by
    refine (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left cx (by norm_num))
      (by positivity)).trans_lt ?_
    unfold T A Q q
    push_cast
    rw [show (4:ℝ) = 2^2 by norm_num, ← pow_mul, ← pow_add, ← pow_add]
    apply pow_lt_pow_right₀ (by norm_num)
    rw [mul_comm ((L+H)*w) 4,add_mul (8*K+_) 3,add_mul (8*K),mul_assoc 4]
    omega
  let Y x := 2^(L*w) * P.eval x
  obtain ⟨b,hb',close⟩ := quantize t Y (Q:=Q) (by unfold R; positivity)
    (by unfold Q; positivity) (fun i x => by exact_mod_cast hb i x) gap weight (by
      intro f hf hz
      have h := test f (fun x => by exact_mod_cast hf x) hz
      simp only [Y,mul_left_comm (f _) ((2:ℤ)^_),← Finset.mul_sum,h,mul_zero])
  choose z hz using close
  let y (x) := Y x - ∑ i, b i * t i x - 2^q * z x
  have hm' : m+2 ≤ M*w := hm
  have hc' : (Fintype.card I:ℤ) * 2^(B*w) ≤ 2^((B+2*K+1)*w) := by
    exact_mod_cast (Nat.mul_le_mul_right (2^(B*w)) hc).trans (by
      rw [← pow_add]
      apply Nat.pow_le_pow_right (by decide)
      rw [add_mul,add_mul]
      omega : 2^(w/2)*2^(B*w) ≤ 2^((B+2*K+1)*w))
  have hy (x) : |y x| ≤ 2^m := by
    have e : |y x| ≤ 1 + (Fintype.card I:ℤ) * 2^(B*w) := by
      unfold y
      exact_mod_cast hz x
    rw [show m = _ + 1 from rfl,pow_succ,mul_two]
    exact e.trans (add_le_add (one_le_pow₀ (by decide)) hc')
  have hbi (i) : |b i| ≤ 2^q := by exact_mod_cast hb' i
  refine ⟨I, inferInstance, fun i x => b i * t i x, y, z, hc, ?_, ?_,
    fun x => (hy x).trans (pow_le_pow_right₀ (by decide) (by omega)), ?_, ?_⟩
  · intro i
    obtain ⟨a,D,hD,e⟩ := ht i
    refine ⟨a,D,hD,fun x u => ?_⟩
    dsimp only
    rw [e,Finset.mul_sum]
    simp [mul_assoc]
  · intro i x
    rw [abs_mul,add_mul,pow_add]
    refine mul_le_mul (hbi i) ((hb i x).trans ?_) (abs_nonneg _) (by positivity)
    apply pow_le_pow_right₀ (by decide)
    simp only [add_mul] at hm
    omega
  · intro x
    refine (carry (fun i => t i x) b (Y x) (y x) (z x) (fun i => hb i x) hbi ?_ (hy x)
      (hc'.trans (pow_le_pow_right₀ (by decide) (Nat.le_succ _))) rfl).trans
      (pow_le_pow_right₀ (by decide) hm')
    unfold Y
    rw [abs_mul,abs_of_pos (by positivity : (0:ℤ)<2^(L*w))]
    refine mul_le_mul (pow_le_pow_right₀ (by decide) ?_) ((hp.eval_bound x).trans ?_)
      (abs_nonneg _) (by positivity)
    · unfold q; rw [add_mul]; omega
    · apply pow_le_pow_right₀ (by decide)
      unfold m; simp only [add_mul]; omega
  · intro x
    change Y x = _
    dsimp only [y,q]
    omega

theorem edge_expansion (hs : 0 < s) (hsK : s ≤ 4*K)
    (τ : Bdy w s → ℤ) (b : ∀ x, |τ x| ≤ 2^(M*w))
    (e : ℤ) (he : e = -((L*w : ℕ) : ℤ) ∨ e = ((H*w : ℕ) : ℤ)) :
    ∃ t : Fin (M*w+1) → Piece s,
      (∀ i, (t i).Bounds K M L H w ∧ (t i).supported w) ∧
      ∀ x, (2:ℝ)^e * τ x = ∑ i, (t i).term x := by
  obtain ⟨t,tw,te,eq⟩ := (thin_wide τ hs).expand e _ b
  have widen : 3*(2*w*s)+2*w ≤ 1000*(K+1)*w := by
    have : w*s ≤ 4*(K*w) := calc
      _ ≤ w*(4*K) := Nat.mul_le_mul_left _ hsK
      _ = _ := by ring
    rw [mul_assoc 2, mul_assoc 1000, add_mul,one_mul]
    omega
  refine ⟨t,fun i => ?_,eq⟩
  have ilo : 0 ≤ (i.val:ℤ) := by omega
  have ihi : (i.val:ℤ) ≤ (M:ℤ)*w := by exact_mod_cast Nat.le_of_lt_succ i.isLt
  have lo : 0 ≤ (L:ℤ)*w := by exact_mod_cast Nat.zero_le _
  have hi : 0 ≤ (H:ℤ)*w := by exact_mod_cast Nat.zero_le _
  simp only [Nat.cast_mul] at he
  refine ⟨⟨?_, ?_, ((tw i).mono widen).1, ?_⟩, (tw i).2⟩
  · rw [te, neg_mul]; omega
  · rw [te, add_mul]; omega
  · rw [te, add_mul, neg_mul]
    intro h₁ h₂
    exfalso
    omega

end Patch

open Patch Filter

public theorem CrossingImpliesPatch.assemblyStep : CrossingImpliesPatch := by
  classical
  intro cross K
  obtain ⟨B,span⟩ := Polygon.straighten cross (4*K) K
  let M := B+2*K+1+3
  refine ⟨M, by omega, fun L H _ _ => ?_⟩
  filter_upwards [span (8*K+4*(L+H)+3), eventually_ge_atTop 1,
    eventually_exp (L+H+M) 1 2 (by decide), eventually_exp (2*M) 2 1 (by decide)]
    with w straighten hw hsize grow
  intro V _ hK G r hr s hs leg hinj _
  have hsK := leg_bound hK hinj
  have hm : (B+2*K+1)*w+3 ≤ M*w := by
    unfold M
    rw [add_mul (B+2*K+1)]
    omega
  obtain ⟨P,hp,pe⟩ := initial hK G r hr leg hinj
  obtain ⟨I,_,v,y,z,hc,ht,hv,hy,hz,dec⟩ :=
    (straighten s hs hsK P hp).digits (L:=L) (H:=H) hp hsK hw hm
  obtain ⟨a,ba,ey⟩ := edge_expansion (L:=L) (H:=H) hs hsK y hy _ (.inl rfl)
  obtain ⟨b,bb,ez⟩ := edge_expansion (L:=L) (H:=H) hs hsK z hz _ (.inr rfl)
  choose t tw te et using fun i => (ht i).expand (-((L*w : ℕ) : ℤ)) _ (hv i)
  let J := I × Fin ((L+H+M)*w+1) ⊕ Fin (M*w+1) ⊕ Fin (M*w+1)
  let u : J → Piece s := Sum.elim (fun i => t i.1 i.2) (Sum.elim a b)
  have hu (j) : (u j).Bounds K M L H w ∧ (u j).supported w := by
    rcases j with ⟨i,d⟩|i|i
    · have narrow := (tw i d).mono (show 3*(100*w)+2*w ≤ 1000*w by omega)
      have wide := narrow.mono (show 1000*w ≤ 1000*(K+1)*w by
        exact Nat.mul_le_mul_right _ (by omega))
      change (t i d).Bounds K M L H w ∧ (t i d).supported w
      refine ⟨⟨?_,?_,wide.1,fun _ _ => narrow.1⟩, narrow.2⟩
      · rw [te,Nat.cast_mul,neg_mul]; omega
      · have bd : (d.val:ℤ) ≤ ((L:ℤ)+H+M)*w := by exact_mod_cast Nat.le_of_lt_succ d.isLt
        rw [te,Nat.cast_mul,add_mul (H:ℤ)]; rw [add_mul ((L:ℤ)+H),add_mul (L:ℤ)] at bd; omega
    · exact ba i
    · exact bb i
  let σ := (Fintype.equivFin J).symm
  refine ⟨_, fun i => u (σ i), ?_, fun i => (hu _).1, fun x => ?_⟩
  · simp only [J,Fintype.card_sum,Fintype.card_prod,Fintype.card_fin]
    rw [Nat.div_one, mul_assoc] at grow
    have bound := Nat.mul_le_mul hc hsize
    rw [← pow_add] at bound
    calc
      _ ≤ 2^w + 2^w := add_le_add (bound.trans
        (Nat.pow_le_pow_right (by decide) (by omega))) (by omega)
      _ = 2^(w+1) := by rw [pow_succ, mul_two]
      _ ≤ _ := Nat.pow_le_pow_right (by decide) (by omega)
  · by_cases hx : ∀ i, Fits w (x i)
    · let p : Bdy w s := fun i => (⟨_,(hx i).1⟩, ⟨_,(hx i).2⟩)
      change (G.partition r leg (encode p) : ℝ) = _
      rw [← pe]
      refine Eq.trans ?_ (σ.sum_comp (fun i => (u i).term p)).symm
      simp only [J,u,Fintype.sum_sum_type,Fintype.sum_prod_type,Sum.elim_inl,Sum.elim_inr,
        ← et,← ey,← ez,← Finset.mul_sum,← Int.cast_sum,zpow_neg,zpow_natCast]
      have h := congrArg (Int.cast : ℤ → ℝ) (dec p)
      rw [add_mul L,pow_add] at h
      push_cast at h ⊢
      field_simp
      linarith
    · have hn : G.partition r leg x = 0 := by
        refine finsum_eq_zero_of_forall_eq_zero fun a => ite_eq_right fun h => hx ?_
        intro i
        rw [← h.leg]
        exact ⟨(hr _).fst _ _,(hr _).snd _ _⟩
      simp [hn, fun i => (hu i).2 x hx]

end OAI.NumberTheory.Transcendence.Tensor.Diagonal
