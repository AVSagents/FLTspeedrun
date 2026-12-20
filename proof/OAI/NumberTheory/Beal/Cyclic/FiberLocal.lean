module -- Omitted unused declarations for ShortFLT, adapted from OpenAI.

public import OAI.NumberTheory.Beal.Cyclic.Score
public import OAI.NumberTheory.Beal.Cyclic.PrimeSum
public import OAI.NumberTheory.Beal.Jets.Peel

@[expose] public section
noncomputable section
set_option autoImplicit false

namespace OAI.NumberTheory.Beal.Cyclic

open Real Shape

namespace Fiber

def q : ℝ := 21/8

lemma one_lt_q : 1 < q := by norm_num [q]

def unitGain (M : ℝ) (short : Bool) : ℝ :=
  score q (square.weightLog short) 1 ((M-1)/M)

structure Valid (M j : ℝ) : Prop where
  lower : 4 ≤ M
  capped : j ≤ 5/6 * ((M-1)/M)
  tame : 2 * j ≤ unitGain M true + unitGain M false

section
variable {p : ℕ} [Fact p.Prime]

structure Pays (X : PadicAlgCl p) (x : ℝ) : Prop where
  nonneg : 0 ≤ x
  one : JExact X x (x - 1)
  rebate : JExact X x (x - x/4)

variable {M j : ℝ} {X Y : PadicAlgCl p} {x g : ℝ}

inductive Input (M j : ℝ) (X Y : PadicAlgCl p) (g : ℝ) : Prop where
  | mk {t x y : ℝ} (hx : Pays X x) (hy : Pays Y y) (cop : min x y = 0)
      (ht : JExact (X - Y) t (t - 1)) (hm : t = 0 ∨ M ≤ t) (eq : g = j*t)

lemma Input.padMin (h : Input M j X Y g) {a b : PadicAlgCl p}
    (ha : a ^ 2 = X) (hb : b ^ 2 = Y) :
    square.padMin a b = 0 := by
  subst X Y
  obtain ⟨hx,hy,cop,-,-,-⟩ := h
  have vx := hx.one.val.of_pow (by decide : (2:ℕ) ≠ 0)
  have vy := hy.one.val.of_pow (by decide : (2:ℕ) ≠ 0)
  rw [Shape.padMin, vx.padVal, vy.padVal, min_div_div_right (Nat.cast_nonneg _)]
  rw [cop, zero_div, mul_zero]

end

private def offset (p : ℕ) : ℝ := 3 * square.wild p

variable {p : Nat.Primes} {M j : ℝ} {X Y r : PadicAlgCl p.val} {x y t : ℝ}

private lemma inactive (hx : Pays X x) (hy : Pays Y y) (cop : min x y = 0)
    (hr : r ^ 2 = X / Y) : square.Local p q r (-square.vd p.val) := by
  have vx := hx.nonneg
  have vy := hy.nonneg
  have hp : JExact (r ^ 2) (x-y) (x-y - (x+y)/4) := by
    rw [hr]
    exact JExact.div_loss (hx.rebate.mono (by linarith)) (hy.rebate.mono (by linarith))
  have hk : VExact p.val ((2:ℕ) : PadicAlgCl p.val) (square.wild p.val) := by
    rw [Nat.cast_ofNat]; exact .two
  have h := hp.of_pow hk
  rw [sub_sub _ ((x+y)/4) _] at h
  have vu : 0 ≤ square.wild p.val := by unfold wild; split <;> norm_num
  refine .inactive h (by positivity) (le_min le_rfl ?_)
  have ab : |x-y| = x+y := by
    rcases le_total x y with h | h
    · rw [abs_of_nonpos (by linarith)]
      linarith only [cop, min_eq_left h]
    · rw [abs_of_nonneg (by linarith)]
      linarith only [cop, min_eq_right h]
  rw [abs_div, ab, abs_of_nonneg (Nat.cast_nonneg _)]
  norm_num [vd, n]
  linarith

/-- Scale the pair of unit score-tests by z=t−offset/(1−1/M),
so even in the wild branches both tests fit their depth budgets. -/
private lemma active_scale (h : Valid M j) (ht : M ≤ t) (p : Nat.Primes) :
    ∃ g : Bool → ℝ,
      (∀ (b : Bool) (r : PadicAlgCl p.val),
        JExact (r - ε b) (t - square.wild p.val) (t - square.wild p.val - 1) →
        square.Local p q r (g b)) ∧
      2 * (j*t - square.vd p.val) ≤ g true + g false := by
  have vu : 0 ≤ square.wild p.val ∧ square.wild p.val ≤ 1 := by
    unfold wild; split <;> norm_num
  let D := (M-1)/M
  let O := offset p.val
  let z := t - O/D
  have hm := h.lower
  have pm : 0 < M := by linarith only [hm]
  have pd : 0 < D := div_pos (by linarith only [hm]) pm
  have leD : D ≤ 1 := (div_le_one pm).mpr (by linarith)
  have md : M * D = M - 1 := mul_div_cancel₀ _ pm.ne'
  have off : O ≤ M-1 := by unfold O offset; linarith only [hm,vu.2]
  have pz : 0 ≤ z := by
    apply sub_nonneg.mpr
    rw [div_le_iff₀ pd]
    exact off.trans (by rw [← md]; gcongr)
  have od : O / D * D = O := div_mul_cancel₀ _ pd.ne'
  refine ⟨fun b => 2*square.vf p.val b + z*unitGain M b, ?_, ?_⟩
  · intro b r hr
    have dep : t - O ≤ square.depth p.val b (t - square.wild p.val) := by
      unfold O offset depth
      cases b <;> simp [vd, vf] <;> linarith [vu.1]
    refine Local.scaled b z D (unitGain M b) hr ?_ pz pd.le leD ?_ ?_ le_rfl le_rfl
    · unfold O offset at off; unfold vd
      linarith only [off,ht]
    · exact le_trans (sub_le_sub_left
        (le_div_self (show 0 ≤ O by unfold O offset; linarith only [vu.1]) pd leD) t) dep
    · unfold z
      linarith only [dep, od, md,
        mul_le_mul_of_nonneg_right ht (sub_nonneg.mpr leD)]
  · have e : O/D*j ≤ (5/6) * O := calc
      _ ≤ O/D * ((5/6) * D) :=
        mul_le_mul_of_nonneg_left h.capped
            (div_nonneg (show 0 ≤ O by unfold O offset; linarith only [vu.1]) pd.le)
      _ = _ := by rw [mul_left_comm, od]
    simp only [O, offset, vf, vd, ite_true, Bool.false_eq_true, ite_false] at e ⊢
    have tame := mul_le_mul_of_nonneg_left h.tame pz
    unfold z at *
    unfold O offset at tame ⊢; linarith only [tame,e]

/-- Mean local gain on the two roots. -/
lemma Input.gain (h : Valid M j) {g : ℝ} (inp : Input M j X Y g)
    (hr : r ^ 2 = X / Y) :
    ∃ a b, square.Local p q r a ∧ square.Local p q (-r) b ∧
      2 * (g - square.vd p.val) ≤ a + b := by
  obtain @⟨t,x,y,hx,hy,cop,ht,hm,rfl⟩ := inp
  rcases hm with h0 | hm
  · refine ⟨_, _, inactive hx hy cop hr,
      inactive hx hy cop ((neg_sq r).trans hr), ?_⟩
    rw [h0]; linarith
  have ht3 := h.lower.trans hm
  -- X and Y are units here.
  have vy : y = 0 := by
    by_cases eq : x = y
    · rwa [eq, min_self] at cop
    · have e := hx.one.val.sub_of_ne hy.one.val eq
      rw [cop] at e
      linarith only [ht3, ht.val.unique e]
  have close : JExact (r ^ 2 - 1) t (t - 1) := by
    have c := ht.div_loss hy.one
    rw [sub_div, div_self hy.one.val.ne, vy, sub_zero] at c
    rwa [hr]
  obtain ⟨G, good, total⟩ := active_scale h hm p
  have v : VExact p.val (2:PadicAlgCl p.val) (square.wild p.val) := VExact.two
  rcases close.peel_sq_one v (by linarith only [ht3,v.two_le])
      (by linarith only [ht3,v.two_le]) with ⟨e,_⟩|⟨e,_⟩
  · exact ⟨_, _, good true r e,
      good false (-r) (by simpa [ε, sub_eq_add_neg, add_comm] using e.neg), total⟩
  · rw [add_comm (G true)] at total
    exact ⟨_, _, good false r (by simpa [ε] using e),
      good true (-r) (by simpa [ε, sub_eq_add_neg, add_comm] using e.neg), total⟩

end Fiber
end OAI.NumberTheory.Beal.Cyclic
