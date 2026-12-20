module -- Revised for ShortFLT4, adapted from OpenAI.

public import OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchUncross
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Order.Filter.AtTopBot.Archimedean

/-! # Propagating integer tests through a patch

Uncross one pair of wires at a time. The height of each polygon in
the resulting family is independent of the size of the tests. -/

@[expose] public section
noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch

open Filter

theorem tendsto_div_const (D : ℕ) (hD : 0 < D) :
    Tendsto (fun w : ℕ => w/D) atTop atTop :=
  tendsto_atTop.2 fun n =>
    (eventually_ge_atTop (n*D)).mono (fun _ h => (Nat.le_div_iff_mul_le hD).mpr h)

theorem eventually_exp (a b D : ℕ) (hD : 0 < D) :
    ∀ᶠ w : ℕ in atTop, a*w+b ≤ 2^(w/D) := by
  let d := D*2
  have hd : 0 < d := Nat.mul_pos hD (by decide)
  filter_upwards [(tendsto_div_const d hd).eventually
    (eventually_ge_atTop (a*d+b))] with w h
  let n := w/d
  change a*d+b ≤ n at h
  have hw : w ≤ d*(n+1) := by
    rw [mul_comm,add_mul,one_mul]
    exact (Nat.lt_div_mul_add hd).le
  calc
    a*w+b ≤ a*(d*(n+1))+b*(n+1) :=
      add_le_add (Nat.mul_le_mul_left _ hw) (Nat.le_mul_of_pos_right _ (by omega))
    _ ≤ 2^n * 2^n := by
      rw [← mul_assoc, ← add_mul]
      exact Nat.mul_le_mul (h.trans Nat.lt_two_pow_self.le) Nat.lt_two_pow_self
    _ ≤ _ := by
      rw [← pow_add]
      refine Nat.pow_le_pow_right (by decide) ?_
      have : n = w/D/2 := (Nat.div_div_eq_div_mul ..).symm
      omega

theorem div_lower (w D : ℕ) (hD : 0 < D) (hw : D ≤ w) :
    w ≤ (2*D)*(w/D) := by
  rw [mul_assoc,mul_comm D]
  have h : D ≤ w/D*D := Nat.le_mul_of_pos_left _ (Nat.div_pos hw hD)
  have := Nat.lt_div_mul_add (a := w) hD
  omega

namespace Polygon

open Crossing

variable {N w s k C B : ℕ}

def Spans (P : Polygon N w s) (A d B : ℕ) : Prop :=
  ∃ (I : Type) (_ : Fintype I) (t : I → Bdy w s → ℤ),
    Fintype.card I ≤ 2^d ∧
    (∀ i, Thin (t i) (100*w) (List.ofFn id)) ∧
    (∀ i x, |t i x| ≤ 2^(B*w)) ∧
    ∀ f : Bdy w s → ℤ, (∀ x, |f x| ≤ 2^(A*w)) →
      (∀ i, ∑ x, f x * t i x = 0) → ∑ x, f x * P.eval x = 0

private theorem depth_lemma (cross : CrossingRule) (N J : ℕ)
    (hJ : 0 < J) (hN : N*N ≤ J) (depth : ℕ) :
    ∀ (C A D : ℕ), 0 < D → ∀ᶠ w in atTop,
      ∀ s : ℕ, 0 < s → s ≤ N →
      ∀ P : Polygon N w s, P.Small C → P.energy < depth * (w/J) →
        P.Spans A (w/D) (2*(C+4*depth)) := by
  induction depth with
  | zero => simp
  | succ depth ih =>
    intro C A D hD
    let R := (2*N+C+A+C) * (2*J)
    have hcross := cross R (D*2) (by omega)
    have hchild := ih (C+4) A (D*2) (by omega)
    filter_upwards [(tendsto_div_const J hJ).eventually hcross,
      hchild, eventually_ge_atTop J, eventually_exp (2*C+100) 2 D hD] with w hw child ge grows
    intro s hs hsN P hP hen
    let k := w/J
    have hk : k ≤ w := Nat.div_le_self ..
    have hwpos : 0 < w := hJ.trans_le ge
    by_cases plan : Noncrossing (P.web.Fat k)
    · have hkN : (N*N)*k ≤ w :=
        (Nat.mul_le_mul_right k hN).trans (Nat.mul_div_le ..)
      rw [add_mul] at grows
      have gd : w/D ≤ w := Nat.div_le_self ..
      have save := grows.trans (Nat.pow_le_pow_right (by decide)
        (show w/D ≤ 35*w by omega))
      refine ⟨Unit, inferInstance, fun _ => P.eval,
          by simpa using (one_le_pow₀ (show 1 ≤ (2:ℕ) by decide) (n := w/D)),
          fun _ => hP.thin hkN hs hsN save plan,
        fun _ x => (hP.eval_bound x).trans ?_, fun _ _ hz => hz ()⟩
      exact pow_le_pow_right₀ (by decide) (Nat.mul_le_mul_right w (by omega))
    obtain ⟨S⟩ := spot plan
    obtain ⟨r,t,hr,test⟩ := hw
    choose Q hQ drop eq using fun i => S.child (t i) hk hP
    rw [Nat.succ_mul] at hen
    choose I fin v hc ht hb htest using fun i => child s hs hsN (Q i) (hQ i)
      (Nat.add_lt_add_iff_right.mp ((drop i).trans_lt hen))
    refine ⟨Sigma I, inferInstance, fun p => v p.1 p.2, ?_, fun p => ht p.1 p.2, ?_, ?_⟩
    · rw [Fintype.card_sigma]
      refine (Finset.sum_le_sum (fun i _ => hc i)).trans ?_
      rw [Finset.sum_const, smul_eq_mul, Finset.card_univ, Fintype.card_fin]
      refine (Nat.mul_le_mul_right _ hr).trans ?_
      rw [← pow_add]
      have kd : k/(D*2) ≤ w/(D*2) := Nat.div_le_div_right hk
      apply Nat.pow_le_pow_right (by decide)
      change k/(D*2)+_ ≤ _
      rw [← Nat.div_div_eq_div_mul w] at kd ⊢
      omega
    · intro p x
      convert hb p.1 p.2 x using 3
      omega
    intro f hf zero
    have pull (u : P.All.el → ℤ) :
        ∑ z : Bdy w s × P.Ω.el, f z.1 * S.kernel z * u z =
          ∑ x, f x * (∑ y : P.Ω.el, S.kernel (x,y) * u (x,y)) := by
      simp only [Fintype.sum_prod_type, Finset.mul_sum, mul_assoc]
      rfl
    simp_rw [S.eval_test]
    rw [← pull]
    apply test (Bdy w s × P.Ω.el) S.a S.b S.c S.d (fun z => f z.1 * S.kernel z)
    · refine (Finset.sum_le_sum (g := fun _ => (2:ℤ)^(A*w)*2^(C*w)) (fun z _ => ?_)).trans ?_
      · rw [abs_mul]
        refine mul_le_mul (hf _) ?_ (abs_nonneg _) (by positivity)
        unfold Spot.kernel
        split
        · exact hP.weight _
        · simp
      rw [Finset.sum_const,nsmul_eq_mul,Finset.card_univ,Fintype.card_prod,card_bdy]
      have big := Nat.mul_le_mul (Nat.pow_le_pow_right (by decide : 0 < 2)
        (Nat.mul_le_mul_left (2*w) hsN)) hP.card
      refine (mul_le_mul_of_nonneg_right (by exact_mod_cast big :
        ((2^(2*w*s)*Fintype.card P.Ω.el:ℕ):ℤ) ≤ 2^(2*w*N)*2^(C*w)) (by positivity)).trans ?_
      simp only [← pow_add]
      apply pow_le_pow_right₀ (by decide)
      change _ ≤ R*k
      rw [show R*k = (2*N+C+A+C)*(2*J*k) from mul_assoc ..]
      refine le_trans ?_ (Nat.mul_le_mul_left _ (div_lower w J hJ ge))
      exact le_of_eq (by ring)
    · intro i
      have h := htest i f hf (fun j => zero ⟨i,j⟩)
      simp_rw [eq] at h
      exact (pull (S.resolved (t i))).trans h

theorem straighten (cross : CrossingRule) (N C : ℕ) :
    ∃ B, ∀ A, ∀ᶠ w in atTop,
      ∀ s : ℕ, 0 < s → s ≤ N →
      ∀ P : Polygon N w s, P.Small C → P.Spans A (w/2) B := by
  let J := N*N+1
  have hJ : 0 < J := Nat.succ_pos _
  let cap := (N*N) * (32 * (N*N))
  refine ⟨2*(C+4*(cap*(2*J)+1)), fun A => ?_⟩
  filter_upwards [depth_lemma cross N J hJ (Nat.le_succ _) (cap*(2*J)+1)
    C A 2 (by decide), eventually_ge_atTop J] with w h hw
  intro s hs hsN P hP
  have he : P.energy < (cap*(2*J)+1) * (w/J) := calc
    _ ≤ (N*N) * (32*w*(N*N)) := energy_le P.web hP.load
    _ = cap*w := by unfold cap; ring
    _ ≤ cap*(2*J) * (w/J) := by
      rw [mul_assoc cap]
      exact Nat.mul_le_mul_left _ (div_lower w J hJ hw)
    _ < _ := Nat.mul_lt_mul_of_pos_right (Nat.lt_succ_self _) (Nat.div_pos hw hJ)
  exact h s hs hsN P hP he

end Polygon
end OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch
