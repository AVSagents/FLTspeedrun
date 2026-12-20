module -- Mathematical specialization for ShortFLT3, adapted from OpenAI.
public import OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Mask
public import OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchCrossing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Algebra.BigOperators.Field
public import OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Extension
public import OAI.NumberTheory.Transcendence.Schanuel.Cube.Geodesic

/-!
# A direct modular crossing obstruction for arithmetic tensor prices

Assume every price is a tree metric. Then short probes cannot separate
the crossing from a small set of words made of the two side pairings.
The mask normal form makes each word a square contraction with entries
in {0,1}. Average finite products of Fejér kernels over all choices
of coefficients modulo RQ.
The resulting modular approximation contradicts NoCrossing.
-/

noncomputable section

namespace OAI.NumberTheory.Transcendence.Schanuel.TensorPrice

open Tensor Tensor.WireGeometry Tensor.Diagonal Tensor.Diagonal.Crossing
open scoped Classical Pointwise
open Filter Topology
namespace Square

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
    ∃ c : I → ℤ, (∀ i, |c i| ≤ (R:ℤ)*Q) ∧
    ∀ x, ∃ z : ℤ, |(Y x:ℝ) - (∑ i, (c i : ℝ) * w i x) / R - Q * z| ≤ (Q:ℝ)⁻¹ := by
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
  refine ⟨fun i => (c i).val, fun i => ?_, fun x => ⟨round (L c x), ?_⟩⟩
  · dsimp
    rw [abs_of_nonneg (by positivity)]
    exact_mod_cast (c i).isLt.le
  have h := mul_le_mul_of_nonneg_left ((pha_near _).trans (hc x))
    (show 0 ≤ (Q:ℝ) by positivity)
  rw [← abs_of_pos (show 0 < (Q:ℝ) by positivity), ← abs_mul, mul_sub] at h
  unfold L at *
  push_cast
  simpa only [abs_of_pos (show 0 < (Q:ℝ) by positivity),
    mul_div_cancel₀ _ (show (Q:ℝ) ≠ 0 by positivity),
    show (Q:ℝ) * ((Q:ℝ)^2)⁻¹ = (Q:ℝ)⁻¹ by field_simp] using h

end

abbrev S := Fin 4
abbrev bridge (a b : S) := (Raw.edge ℚ a b (Fin 2)).obj
abbrev Side₁ := bridge 0 1 * bridge 2 3
abbrev Side₂ := bridge 0 3 * bridge 2 1
abbrev diagonal := (Raw.edge ℚ (0 : S) 2 (Fin 2)).prod (Raw.edge ℚ (1 : S) 3 (Fin 2))
abbrev cross := diagonal.obj
def stock : Set (Obj ℚ S) := {Side₁, Side₂}

lemma live : Live stock :=
  ⟨Side₁, .inl rfl, mul_ne_zero (Raw.edge_ne ℚ _ _ (Fin 2)) (Raw.edge_ne ℚ _ _ (Fin 2))⟩

/-- A product of masked packets is itself a masked packet. -/
private lemma mask_mul {a b r s : Raw ℚ S} (h : Mask a r) (g : Mask b s) :
    Mask (a.prod b) (r.prod s) := by
  let := Fintype.ofFinite a.X
  let := Fintype.ofFinite b.X
  obtain ⟨i, hi, zi, ei⟩ := h
  obtain ⟨j, hj, zj, ej⟩ := g
  refine ⟨fun x => i (x.1.1, x.2.1) * j (x.1.2, x.2.2),
    (hi.tmul hj).pull (M := (a.prod b).lay.prod (r.prod s).lay)
      (f := fun x => ((x.1.1,x.2.1),(x.1.2,x.2.2))) (fun _ _ _ h => ⟨⟨h.1.1,h.2.1⟩,⟨h.1.2,h.2.2⟩⟩),
          ?_, ?_⟩
  · rintro ⟨⟨u,v⟩,x,y⟩
    rcases zi (u,x) with h|h <;> rcases zj (v,y) with k|k <;> simp [h,k]
  · rintro ⟨x,y⟩
    change r.val x * s.val y = ∑ᶠ u : a.X × b.X, a.val u.1 * b.val u.2 *
      ((i (u.1,x) * j (u.2,y) : ℤ):ℚ)
    rw [ei, ej, finsum_eq_sum_of_fintype, finsum_eq_sum_of_fintype,
      finsum_eq_sum_of_fintype, Fintype.sum_prod_type, Finset.sum_mul]
    exact Finset.sum_congr rfl fun u _ => by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun v _ => by rw [Int.cast_mul]; ring

private lemma mask_iso {a b r s : Raw ℚ S} (h : Mask a b)
    (hs : s.obj = b.obj) (hr : r.obj = a.obj) (hn : r.obj ≠ 0) : Mask r s := by
  by_cases hz : s.obj = 0
  · refine ⟨fun _ => 0, Layout.pure_const _ _, fun _ => .inl rfl, fun i => ?_⟩
    simp [Raw.obj_zero.mp hz]
  let := Fintype.ofFinite a.X
  let := Fintype.ofFinite r.X
  obtain ⟨e, he, ve⟩ := Raw.iso_of hr hn
  obtain ⟨f, hf, vf⟩ := Raw.iso_of hs hz
  obtain ⟨k, hk, h01, val⟩ := h
  refine ⟨fun x => k (e x.1, f x.2), hk.pull (fun i _ _ h => ⟨he i h.1, hf i h.2⟩),
    fun x => h01 _, fun x => ?_⟩
  rw [vf,val, finsum_eq_sum_of_fintype,finsum_eq_sum_of_fintype]
  simpa only [ve] using (e.sum_comp (fun i => a.val i * (k (i, f x) : ℚ))).symm

def masked (n : ℕ) (x : Obj ℚ S) :=
  ∃ a b : Raw ℚ S, a.obj ∈ stock^n ∧ b.obj = x ∧ Mask a b

def alphabet : Alpha ℚ S := {p | masked p.1 p.2}

lemma receives : Receives alphabet stock := by
  intro m _ x hx
  obtain ⟨r,rfl⟩ := x.exists_rep
  refine ⟨r,rfl,fun n _ s h => ⟨r.power n,s,?_,rfl,h⟩⟩
  rw [Raw.power_obj, pow_mul]
  exact Set.pow_mem_pow hx

lemma masked_word {n : ℕ} {x : Obj ℚ S} (h : x ∈ Words alphabet n) : masked n x := by
  refine word_induction h ?_ (fun _ _ _ e => e) ?_
  · refine ⟨.one ℚ S,.one ℚ S,by simp,rfl,fun _ => 1,Layout.pure_const _ _,
      fun _ => .inr rfl, ?_⟩
    simp [Raw.one,Raw.of,finsum_eq_sum_of_fintype]
  · rintro m _ n _ ⟨a,b,ha,rfl,hb⟩ ⟨c,d,hc,rfl,hd⟩
    refine ⟨a.prod c,b.prod d, ?_,rfl,mask_mul hb hd⟩
    rw [pow_add]
    exact Set.mul_mem_mul ha hc

abbrev pair (a b c d : S) (n : ℕ) :=
  (Raw.edge ℚ a b (Label n)).prod (Raw.edge ℚ c d (Label n))
abbrev target (n) := pair 0 2 1 3 n
abbrev bdry (u v) := (pair 0 1 2 3 u).prod (pair 0 3 2 1 v)

lemma pair_power {a b c d : S} (n : ℕ) :
    (bridge a b * bridge c d) ^ n = (pair a b c d n).obj := by
  let e : (Fin n → Fin 2) ≃ Label n := Fintype.equivOfCardEq (by simp [Label])
  simp only [pair, bridge, Raw.prod_obj, mul_pow, Raw.edge_pow, Raw.edge_equiv ℚ _ _ e]

private lemma stock_split {x : Obj ℚ S} {n : ℕ} (h : x ∈ stock^n) :
    ∃ u v, u + v = n ∧ x = Side₁^u * Side₂^v := by
  induction n generalizing x with
  | zero => exact ⟨0,0,rfl, by simpa using h⟩
  | succ n ih =>
    rw [pow_succ] at h
    obtain ⟨a,ha,b,hb,rfl⟩ := h
    obtain ⟨u,v,rfl,rfl⟩ := ih ha
    rcases hb with rfl | hb
    · exact ⟨u+1,v,by omega,by rw [pow_succ, mul_right_comm]⟩
    · obtain rfl : b = Side₂ := hb
      exact ⟨u,v+1,by omega,by simp [pow_succ,mul_assoc]⟩

abbrev X (n : ℕ) := (Label n × Label n) × Label n × Label n

lemma direct {n : ℕ} {f : X n → ℚ} (h : masked n (Raw.of (target n).lay f).obj) :
    ∃ u v, u+v = n ∧ Mask (bdry u v) (Raw.of (target n).lay f) := by
  obtain ⟨a,b,ha,hb,m⟩ := h
  obtain ⟨u,v,e,r⟩ := stock_split ha
  refine ⟨u,v,e,mask_iso m hb.symm ?_ ?_⟩
  · rw [r, Side₁,Side₂,pair_power,pair_power]
    rfl
  · simp [bdry,pair]

variable {u v n : ℕ}

abbrev diag (i j : Label u) (a b : Label v) : (bdry u v).X :=
  (((i,i),(j,j)),((b,b),(a,a)))

abbrev same (t : Label n) : X n := ((t,t),(t,t))

private lemma diag_sum (f : (bdry u v).X → ℚ) :
    ∑ y : (bdry u v).X, (bdry u v).val y * f y =
      ∑ i, ∑ j, ∑ a, ∑ b, f (diag i j b a) := by
  change ∑ y, (wire _ ℚ y.1.1 * wire _ ℚ y.1.2 *
    (wire _ ℚ y.2.1 * wire _ ℚ y.2.2)) * f y = _
  simp only [Fintype.sum_prod_type, mul_assoc, ← Finset.mul_sum]
  simp [wire, diag]

/-- A pure zero-one mask factors into local zero-one masks by taking supports. -/
private lemma factor_mask {J : Type} {L : Layout S J} {k : J → ℤ}
    (h : L.Pure k) (h01 : ∀ x, k x = 0 ∨ k x = 1) :
    ∃ g : S → J → ℤ, (∀ i, L.At i (g i)) ∧ (∀ i x, |g i x| ≤ 1) ∧
      ∀ x, k x = ∏ i, g i x := by
  obtain ⟨f,hf,eq⟩ := h.factor_all
  refine ⟨fun i x => if f i x = 0 then 0 else 1,
    fun i x y h => by simp [hf i x y h], fun i x => by simp; split <;> simp, ?_⟩
  intro x
  rcases h01 x with z|z
  · have hz := (eq x).symm.trans z
    obtain ⟨i,hi,hu⟩ := Finset.prod_eq_zero_iff.mp hz
    rw [z]
    exact (Finset.prod_eq_zero (f := fun j => if f j x = 0 then (0:ℤ) else 1) hi
        (ite_eq_left hu)).symm
  · refine z.trans (Finset.prod_eq_one (fun i hi => ite_eq_right fun hn => ?_)).symm
    exact one_ne_zero
        (z.symm.trans ((eq x).trans (Finset.prod_eq_zero (f := fun j => f j x) hi hn)))

def rel (t : Term n) (x : X n) := t.contract x.1.1 x.2.1 x.1.2 x.2.2

/-- Contracting the mask with a stock word leaves four tables and two
pairs of summed labels. Each vertex can see only its incident labels. -/
lemma represent {f : X n → ℚ} (h : masked n (Raw.of (target n).lay f).obj) :
    ∃ t : Term n, t.Small 0 ∧ ∀ x, f x = (rel t x:ℚ) := by
  obtain ⟨u,v,e,k,hk,h01,hval⟩ := direct h
  obtain ⟨g, hg, small, hprod⟩ := factor_mask hk h01
  let G (s : S) : Table n u v := fun x i a => g s (diag i i a a,same x)
  have bound (s : S) x i a : |G s x i a| ≤ 2^(0*n) := by simpa using small s (diag i i a a,same x)
  refine ⟨⟨u,v,e.le,G 0,G 1,G 2,G 3,0⟩,⟨by simp,bound _,bound _,bound _,bound _⟩,fun x => ?_⟩
  have r : f x = ∑ᶠ y, (bdry u v).val y * (k (y,x) : ℚ) := hval x
  rw [r, finsum_eq_sum_of_fintype, diag_sum (fun y => (k (y,x) : ℚ))]
  simp only [rel,Term.contract,Int.cast_sum]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  rw [hprod, Fin.prod_univ_four]
  congr 1
  simp only [G]
  refine congrArg₂ (· * ·) (congrArg₂ (· * ·) (congrArg₂ (· * ·) ?_ ?_) ?_) ?_
  all_goals apply hg; simp +decide [diag,same,bdry,target,pair,Raw.prod,Raw.of,Raw.edge,Layout.wire]

private lemma sum_abs {f : Label n → ℤ} {b : ℤ} (h : ∀ i, |f i| ≤ b) :
    |∑ i, f i| ≤ 2^n*b :=
  (Finset.abs_sum_le_sum_abs ..).trans (by
    simpa [Label] using Finset.sum_le_sum (s := Finset.univ) (fun i _ => h i))

lemma represent_bound {t : Term n} (h : t.Small 0) (x : X n) :
    |(rel t x : ℝ)| ≤ 2^(2*n) := by
  have aux : |rel t x| ≤ (2:ℤ)^t.u * (2^t.u * (2^t.v * (2^t.v * 1))) := by
    unfold rel Term.contract
    refine sum_abs fun i => sum_abs fun j => sum_abs fun a => sum_abs fun b => ?_
    simp only [Term.Small, zero_mul, pow_zero] at h
    obtain ⟨_,h₁,h₂,h₃,h₄⟩ := h
    simp only [abs_mul]
    have m {a b : ℤ} (ha : a ≤ 1) (hb : 0 ≤ b) (hc : b ≤ 1) :=
        (mul_le_of_le_one_left hb ha).trans hc
    exact m (m (m (h₁ ..) (abs_nonneg _) (h₂ ..))
      (abs_nonneg _) (h₃ ..)) (abs_nonneg _) (h₄ ..)
  simp only [mul_one,← pow_add] at aux
  exact_mod_cast aux.trans (pow_le_pow_right₀ (by decide) (show t.u+(t.u+(t.v+t.v)) ≤ 2*n
    from by have := t.width; omega))

def scaled (t : Term n) (k : ℕ) (c : ℤ) : Term n :=
  {t with t₁ := fun x i a => c * t.t₁ x i a, e := -(k:ℤ)}

lemma scaled_small {t : Term n} (h : t.Small 0) {k C : ℕ} (hk : k ≤ C*n)
    {c : ℤ} (hc : |c| ≤ 2^(C*n)) : (scaled t k c).Small C := by
  simp only [Term.Small, zero_mul, pow_zero] at h
  have one : (1:ℤ) ≤ 2^(C*n) := one_le_pow₀ (by decide)
  obtain ⟨_,h₁,h₂,h₃,h₄⟩ := h
  refine ⟨?_,fun x i a => ?_,fun _ _ _ => (h₂ ..).trans one,fun _ _ _ => (h₃ ..).trans one,
    fun _ _ _ => (h₄ ..).trans one⟩
  · simp [scaled]; exact_mod_cast hk
  · change |c * t.t₁ x i a| ≤ _
    rw [abs_mul]
    exact (mul_le_of_le_one_right (abs_nonneg _) (h₁ ..)).trans hc

lemma scaled_val (t : Term n) (k : ℕ) (c : ℤ) (x : X n) :
    (2 : ℝ)^(scaled t k c).e * rel (scaled t k c) x =
      (c:ℝ)*rel t x / 2^k := by
  have he : rel (scaled t k c) x = c * rel t x := by
    simp only [rel,scaled,Term.contract,mul_assoc,← Finset.mul_sum]
    rfl
  rw [he,Int.cast_mul,div_eq_inv_mul]
  simp [scaled]

lemma bridge_ne {a b : S} : bridge a b ≠ 0 := Raw.edge_ne _ _ _ _
lemma buy (h : ∀ p : Price ℚ S, ¬ NonTree p.d) : AsymptoticSpan cross stock := by
  refine AsymptoticOrder.buy (AsymptoticOrder.of_prices {cross} stock (Set.finite_singleton _) ?_
    ((Set.finite_singleton _).insert _) live ?_) rfl
  · exact ⟨cross, rfl, mul_ne_zero bridge_ne bridge_ne⟩
  rintro p _ (rfl : _ = cross)
  have pair (a b c d : S) : p (bridge a b * bridge c d) = p.d a b + p.d c d :=
    p.mul bridge_ne bridge_ne
  have g : p cross ≤ max (p Side₁) (p Side₂) := by
    unfold cross diagonal Side₁ Side₂
    rw [Raw.prod_obj, pair, pair, pair]
    exact le_of_not_gt fun e => h p ⟨0,2,1,3,e⟩
  rcases le_max_iff.mp g with g|g
  · exact ⟨Side₁, .inl rfl, g⟩
  · exact ⟨Side₂, .inr rfl, g⟩

private def Y {n : ℕ} (x : X n) : ℤ := if x.1.1 = x.1.2 ∧ x.2.1 = x.2.2 then 1 else 0

private lemma target_val {n : ℕ} (x : X n) : (target n).val x = (Y x:ℚ) := by
  change wire _ ℚ x.1 * wire _ ℚ x.2 = _
  by_cases h : x.1.1 = x.1.2 <;> by_cases g : x.2.1 = x.2.2 <;> simp [Y,wire,h,g]

private lemma small_card {n D N : ℕ} (hD : 0 < D) (hn : 2*D ≤ n)
    (h : (N:ℝ) ≤ 2^((1/(2*(D:ℝ)))*n)) : N ≤ 2^(n/D) := by
  suffices he : 1 / (2*(D:ℝ)) * n ≤ ↑(n/D) by
    have := h.trans (Real.rpow_le_rpow_of_exponent_le (by norm_num) he)
    rw [Real.rpow_natCast] at this
    exact_mod_cast this
  rw [one_div, inv_mul_eq_div, div_le_iff₀ (by positivity)]
  have x := Nat.mod_lt n hD
  have y := Nat.mod_add_div n D
  rw [← mul_assoc, mul_comm _ (2:ℝ), mul_assoc, mul_comm _ (D:ℝ)]
  exact_mod_cast (show n ≤ 2 * (D * (n / D)) by omega)

/-- At width n use Q = 2^(A n), R = 2^((4A+15)n), T = 2^((4A+7)n).
Then T exceeds 4 |X| Q⁴ and every tested pairing is smaller than RQ. -/
private lemma to_rule (h : AsymptoticSpan cross stock) :
    CrossingRule := by
  intro A D hD
  let C := (4*A+15)+A
  obtain ⟨B,_,sub,bought⟩ := h.mask live receives (4*(A:ℝ)+7) (by positivity)
    (1/(2*(D:ℝ))) (by positivity)
  refine ⟨C, ?_⟩
  filter_upwards [bought, eventually_ge_atTop (2*D)] with n tk hn
  rw [one_mul, zero_add] at tk
  have he : (target n).obj = cross^n := (pair_power (a:=0) (b:=2) (c:=1) (d:=3) n).symm
  obtain ⟨W,card,mem,test⟩ := tk (X n) (target n).lay (target n).val he
  choose t small eq using fun i : W => represent (n:=n) (f:=i.val)
    (masked_word (words_mono sub (mem _ i.property)))
  let k := (4*A+15)*n
  let Q : ℕ := 2^(A*n)
  let R : ℕ := 2^k
  let T : ℕ := 2^((4*A+7)*n)
  have cx : (Fintype.card (X n):ℝ) = 2^(4*n) := by
    simp only [X,Label,Fintype.card_prod,Fintype.card_fin]
    push_cast
    rw [← pow_add, ← pow_add]
    congr 1
    omega
  have gap : (Fintype.card (X n):ℝ)*(T*2^(2*n)) < R * Q := by
    unfold R T k Q
    push_cast
    rw [cx, ← pow_add, ← pow_add, ← pow_add]
    apply pow_lt_pow_right₀ (by norm_num)
    simp only [add_mul]
    omega
  have weight : 4 * (Fintype.card (X n):ℝ) * (Q:ℝ)^4 < T := by
    unfold Q T
    push_cast
    rw [cx,show (4:ℝ) = 2^2 by norm_num, ← pow_mul, ← pow_add, ← pow_add]
    apply pow_lt_pow_right₀ (by norm_num)
    rw [mul_comm (A*n) 4,add_mul,mul_assoc 4]
    omega
  obtain ⟨c, hc, close⟩ := quantize (fun i => rel (t i)) (Y (n := n))
    (Q := Q) (by unfold R; positivity) (by unfold Q; positivity)
    (fun i => represent_bound (small i)) gap weight (by
      intro f hf hz
      have hsize (x) : ShortEntry ((4*(A:ℝ)+7)*n) (f x:ℚ) := by
        refine ShortEntry.int _ ((hf x).trans ?_)
        unfold T
        push_cast
        rw [← Real.rpow_natCast]
        push_cast
        exact le_of_eq (by ring_nf)
      have a := test (fun x => f x) hsize (fun w hw => by
        rw [show w = (fun x => (rel (t ⟨w,hw⟩) x:ℚ)) from funext (eq ⟨w,hw⟩)]
        simpa only [Int.cast_sum,Int.cast_mul,Int.cast_zero] using
          congrArg (Int.cast : ℤ → ℚ) (hz ⟨w,hw⟩))
      change ∑ x, (f x:ℚ) * (target n).val x = 0 at a
      apply Int.cast_injective (α := ℚ)
      push_cast
      refine Eq.trans (Finset.sum_congr rfl fun x _ => ?_) a
      exact congrArg ((f x:ℚ) * ·) (target_val x).symm)
  let e := (Fintype.equivFin (↥W)).symm
  refine ⟨_, fun j => scaled (t (e j)) k (c (e j)), ?_, fun i => ?_, ?_⟩
  · rw [Fintype.card_coe]
    exact small_card hD hn card
  · refine scaled_small (small _) (Nat.mul_le_mul_right _ (Nat.le_add_right ..)) ?_
    rw [add_mul, pow_add]
    simpa [R,Q,k] using hc (e i)
  intro x₁ x₂ x₃ x₄
  let x : X n := ((x₁,x₃),(x₂,x₄))
  obtain ⟨z,hz⟩ := close x
  have cy : (Y x:ℝ) = if x₁=x₃ ∧ x₂=x₄ then 1 else 0 := by simp [Y,x]
  have sum : ∑ j, (2 : ℝ)^(scaled (t (e j)) k (c (e j))).e *
      rel (scaled (t (e j)) k (c (e j))) x = (∑ i, (c i : ℝ) * rel (t i) x) / R := by
    rw [e.sum_comp (fun i => (2:ℝ)^(scaled (t i) k (c i)).e * rel (scaled (t i) k (c i)) x)]
    simp only [scaled_val, R, Nat.cast_pow, Nat.cast_ofNat, Finset.sum_div]
  refine ⟨z, ?_⟩
  rw [cy, ← sum] at hz
  unfold Q at hz
  push_cast at hz
  exact hz

lemma nonTree [NoCrossing] :
    ∃ p : Price ℚ S, NonTree p.d := by
  by_contra! h
  exact NoCrossing.impossible (to_rule (buy h))

end Square

lemma plane [NoCrossing] [PriceGeometry] (K : Type) [Field K] [CharZero K] :
    ∃ q : Price K Plane, q.d = dist := by
  obtain ⟨p,h⟩ := Square.nonTree
  have : Cube.Geodesic.Geometry ℚ := ⟨wirelaws (Rat.castHom ℂ), Price.compact, stretch⟩
  obtain ⟨u,e⟩ := Cube.Geodesic.plane p h
  obtain ⟨q,g⟩ := extend_field (Rat.castHom K) u
  exact ⟨q, (extended_d _ u q g).trans e⟩

public theorem of_estimates [NoCrossing] [PriceGeometry] :
    Laws where
  splice := splice
  compare := AsymptoticOrder.of_prices
  wirelaws := wirelaws
  stretch := stretch
  plane K := plane K
  compact := Price.compact
  lift := extend_field
  profile := profile
  summation p := p.summation
  wire p a b _ := p.edge a b
  label p := fun g _ => p.label g
  width_mono p := fun _ _ => p.width_mono
  d_width p := p.d_width
  width_star p := p.width_star
  cost p r := p.cost r
  colocate := Price.colocate
  move := Price.move

end OAI.NumberTheory.Transcendence.Schanuel.TensorPrice
