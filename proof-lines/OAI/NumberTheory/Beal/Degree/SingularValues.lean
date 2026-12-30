-- Revised for ShortFLT9, adapted from OpenAI.
-- Revised for ShortFLT6, adapted from OpenAI.
-- Omitted unused declarations for ShortFLT, adapted from OpenAI.
/-
Compare Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer.
Case splits on swaps.

Copyright (c) 2023 Antoine Chambert-Loir. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Antoine Chambert-Loir
-/
/-
Compare Mathlib.RingTheory.DedekindDomain.Factorization.
Induction over a product indexed by a finset.

Copyright (c) 2022 María Inés de Frutos-Fernández. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: María Inés de Frutos-Fernández
-/
module -- Revised for ShortFLT9, adapted from OpenAI.
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.Algebra.Order.AbsoluteValue.Basic
public import Mathlib.Algebra.Order.Ring.IsNonarchimedean
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.LinearAlgebra.Matrix.Swap
import Mathlib.LinearAlgebra.Matrix.SchurComplement
@[expose] public section
noncomputable section
namespace OAI.NumberTheory.Beal.Degree
open Real Matrix
variable {K n : Type} [Field K]
/-- Finite sum version of the ultrametric bound. -/
theorem av_sum_le {v : AbsoluteValue ..} (hv : IsNonarchimedean v)
    {s} {f : n → K} {r : ℝ} : 0 ≤ r → (∀ i ∈ s, v (f i) ≤ r) → v (∑ i ∈ s, f i) ≤ r :=
        fun hr h => by
      rcases s.eq_empty_or_nonempty with rfl | hs
      simpa
      exact hv.apply_sum_le_sup hs |>.trans <| Finset.sup'_le _ _ h

variable (v : AbsoluteValue K ℝ)
section log
def sp (x : Kˣ) : ℝ := log (v x)
theorem exp_sp (x : Kˣ) : exp (sp v x) = v x := exp_log (v.pos x.ne_zero)
@[simp] theorem sp_one : sp v 1 = 0 := by simp [sp]
theorem sp_mul (x y : Kˣ) : sp v (x*y) = sp v x + sp v y := exp_injective <| by rw
    [exp_add, exp_sp, exp_sp, exp_sp, Units.val_mul, map_mul]

theorem sp_inv x : sp v x⁻¹ = -sp v x :=
  eq_neg_of_add_eq_zero_left (by rw [← sp_mul, inv_mul_cancel, sp_one])
theorem sp_prod (s : Finset n) (d : n → Kˣ) : sp v (∏ i ∈ s, d i) = ∑ i ∈ s, sp v (d i) := by
  simpa only [sp, Units.coe_prod, map_prod] using log_prod fun i _ => (v.pos (d i).ne_zero).ne'

theorem sp_surjective (h : ∀ x : ℝ, 0 < x → ∃ a, v a = x) : Function.Surjective (sp v) := by
  intro x
  obtain ⟨a, ha⟩ := h _ (exp_pos x)
  exact ⟨Units.mk0 a (v.pos_iff.mp <| ha.symm ▸ exp_pos x), exp_injective ((exp_sp ..).trans ha)⟩
end log

variable [DecidableEq n] [Fintype n]
def lcd (A : GL n K) : ℝ := sp v (GeneralLinearGroup.det A)
theorem exp_lcd (A : GL n K) : exp (lcd v A) = v A.val.det := exp_sp ..
theorem lcd_mul (A B : GL n K) : lcd v (A*B) = lcd v A + lcd v B := by
  simp only [lcd, map_mul, sp_mul]

theorem lcd_inv (A : GL n K) : lcd v A⁻¹ = -lcd v A := by
  simp only [lcd, map_inv, sp_inv]

/-- Left multiplication by this diagonal scales the rows. -/
def dia : (n → Kˣ) →* GL n K where
  toFun d := {
    val := diagonal (fun i => (d i : K))
    inv := diagonal (fun i => ((d i)⁻¹ : Kˣ))
    val_inv := by simp [diagonal_mul_diagonal]
    inv_val := by simp [diagonal_mul_diagonal] }
  map_one' := Units.ext diagonal_one
  map_mul' _ _ := Units.ext (diagonal_mul_diagonal _ _).symm

theorem dia_val (d : n → Kˣ) : (dia d).val = diagonal fun i => (d i : K) := rfl
theorem dia_mul (d : n → Kˣ) (A : GL n K) (i j : n) : (dia d * A) i j = d i * A i j :=
  diagonal_mul ..
theorem mul_dia (A : GL n K) (d : n → Kˣ) (i j : n) : (A * dia d) i j = A i j * d j :=
  mul_diagonal ..
theorem lcd_dia (d : n → Kˣ) : lcd v (dia d) = ∑ i, sp v (d i) := exp_injective <| by simp
    [exp_lcd, dia_val, det_diagonal, exp_sum, exp_sp]

/-- Bound on all entries of a GL member. -/
def Size (A : GL n K) (b : ℝ) : Prop := ∀ i j, v (A i j) ≤ b

/-- Column Hadamard bound. -/
theorem av_det_le (hv : IsNonarchimedean v) (A : Matrix n n K)
    (b : n → ℝ) : (∀ i j, v (A i j) ≤ b j) → v A.det ≤ ∏ j, b j := by
  intro h
  rw [det_apply']
  refine av_sum_le hv (Finset.prod_nonneg fun i _ => (v.nonneg _).trans (h i i)) fun σ _ => ?_
  have : v (σ.sign : ℤ) = 1 := by
    rcases Int.units_eq_one_or (σ.sign) with h | h <;> rw [h] <;> simp [v.map_neg]
  simpa only [map_mul, this, one_mul, map_prod] using Finset.prod_le_prod₀
      (fun i _ => v.nonneg _) fun i _ => h _ _

variable {v} {A B : GL n K} {a b : ℝ}
theorem Size.det_le (hA : Size v A a) (hv : IsNonarchimedean v) :
    exp (lcd v A) ≤ a ^ Fintype.card n := by
  simpa only [exp_lcd, Finset.prod_const, Finset.card_univ] using av_det_le v hv _ (fun _ => a) hA

theorem Size.mul (hA : Size v A a) (hv : IsNonarchimedean v) (hB : Size v B b) :
    Size v (A * B) (a * b) := fun i j => by
      rw [Units.val_mul, Matrix.mul_apply]
      have ha := (v.nonneg _).trans (hA i j)
      refine av_sum_le hv (mul_nonneg ha ((v.nonneg _).trans (hB i j))) fun k _ => ?_
      simpa only [map_mul] using mul_le_mul (hA i k) (hB k j) (v.nonneg _) ha

theorem size_one : Size v (1 : GL n K) 1 := fun i j => by
  rw [Units.val_one, Matrix.one_apply]
  split <;> simp

theorem size_dia (d : n → Kˣ) (h : ∀ i, sp v (d i) ≤ b) : Size v (dia d) (exp b) :=
    fun i j => by by_cases hij : i = j <;> simp [dia_val, hij, ← exp_sp, h, (exp_pos _).le]

/-- Isometry for the standard sup norm. -/
def Iso (v : AbsoluteValue K ℝ) (A : GL n K) : Prop := Size v A 1 ∧ Size v A⁻¹ 1

theorem Iso.inv (hA : Iso v A) : Iso v A⁻¹ := ⟨hA.2, inv_inv A ▸ hA.1⟩
theorem Iso.mul : Iso v A → IsNonarchimedean v → Iso v B → Iso v (A * B) :=
    fun hA hv hB => ⟨by simpa using hA.1.mul hv hB.1, by simpa using hB.2.mul hv hA.2⟩

theorem Iso.lcd_zero (hA : Iso v A) (hv : IsNonarchimedean v) : lcd v A = 0 :=
  le_antisymm (by simpa only [one_pow, exp_le_one_iff] using hA.1.det_le hv)
    (by simpa only [one_pow, exp_le_one_iff, lcd_inv, neg_nonpos] using hA.2.det_le hv)

theorem Iso.mk (hv : IsNonarchimedean v) (hA : Size v A 1) (h : v A.val.det = 1) : Iso v A := by
  refine ⟨hA, fun i j => ?_⟩
  rw [← mul_one (v _), ← h, ← map_mul, ← smul_eq_mul,
    ← det_updateCol_sum A.val i (fun k => (A⁻¹) k j), h,
    ← Finset.prod_const_one (s := Finset.univ (α := n))]
  refine av_det_le v hv _ (fun _ => 1) fun k l => ?_
  rw [updateCol_apply]
  split
  · have hone : (A * A⁻¹) k j = ∑ i, (A⁻¹) i j • A k i := by
      simp only [Units.val_mul, Matrix.mul_apply, smul_eq_mul, mul_comm]
    simpa only [← hone, mul_inv_cancel] using size_one k j
  · exact hA k l

/-- Triangular support, expressed without choosing an order. A permutation
which uses only supported off-diagonal entries has to be the identity.
Allowing arbitrary diagonal entries keeps this stable under row replacement. -/
def Tri (M : Matrix n n K) : Prop := ∀ σ : Equiv.Perm n, (∀ i, σ i ≠ i → M (σ i) i ≠ 0) → σ = 1
theorem Tri.det {M : Matrix n n K} (h : Tri M) : M.det = ∏ i, M i i := by
  rw [det_apply', Finset.sum_eq_single_of_mem (1 : Equiv.Perm n) (Finset.mem_univ _) ?_]
  · simp
  intro σ _ hσ
  apply mul_eq_zero_of_right
  by_contra hn
  exact hσ (h σ fun i _ => Finset.prod_ne_zero_iff.mp hn i (Finset.mem_univ _))

section echelon
private theorem mul_swap_col (A : GL n K) (i j k l : n) :
    (A * GeneralLinearGroup.swap K i j) k l = A k (Equiv.swap i j l) :=
  congrFun (vecMul_swap i j (A k)) l

private theorem iso_swap (i j : n) : Iso v (GeneralLinearGroup.swap K i j) := by
  have H : Size v (GeneralLinearGroup.swap K i j) 1 := fun k l => by
    rw [← one_mul (GeneralLinearGroup.swap K i j), mul_swap_col]
    exact size_one k _
  exact ⟨H, H⟩

/-- The matrix determinant lemma certifies both column shears and the small
rank-one perturbations used for interpolation. -/
theorem iso_rank_one (hv : IsNonarchimedean v) (x y : n → K)
    (hx : ∀ i, v (x i) ≤ 1) (hy : ∀ i, v (y i) ≤ 1) (hd : v (1 + y ⬝ᵥ x) = 1) :
    ∃ U : GL n K, Iso v U ∧ U.val = 1 + vecMulVec x y := by
  have h : v (1 + vecMulVec x y).det = 1 := by
    rw [vecMulVec_eq Unit, det_one_add_replicateCol_mul_replicateRow, hd]
  let U := GeneralLinearGroup.mkOfDetNeZero (1 + vecMulVec x y) (v.pos_iff.mp (h.symm ▸ one_pos))
  refine ⟨U, Iso.mk hv (fun i j => (hv _ _).trans (max_le (size_one i j) ?_)) h, rfl⟩
  simpa only [vecMulVec_apply, map_mul] using (mul_le_of_le_one_left (v.nonneg _) (hx i)).trans
      (hy j)

/-- Add multiples of column i to each column. -/
private theorem shear (hv : IsNonarchimedean v) (i : n) (x : n → K)
    (h : ∀ j, v (x j) ≤ 1) (h0 : x i = 0) :
    ∃ Q : GL n K, Iso v Q ∧ ∀ (A : GL n K) k l, (A*Q) k l = A k l + A k i * x l := by
  obtain ⟨Q,hQ,e⟩ := iso_rank_one hv (Pi.single i 1) x
    (fun j => by
      grind [Pi.single_apply]) h (by simp [h0])
  exact ⟨Q,hQ,fun A k l => by simp [Units.val_mul,e,mul_add,mul_vecMulVec,vecMulVec_apply]⟩


private theorem echelon (hv : IsNonarchimedean v) A
    (s : Finset n) (hzero : ∀ k l, k ∉ s → l ∈ s → A k l = 0) :
    ∃ Q, Iso v Q ∧
      (∀ k l, l ∉ s → (A*Q) k l = A k l) ∧
      (∀ k l, l ∈ s → v ((A*Q) k l) ≤ v ((A*Q) l l)) ∧
      ∀ σ : Equiv.Perm n, (∀ l ∈ s, σ l ≠ l → (A*Q) (σ l) l ≠ 0) → ∀ l ∈ s, σ l = l := by
  induction s using Finset.strongInductionOn generalizing A with | _ s ih =>
  rcases s.eq_empty_or_nonempty with rfl | hs
  use 1, ⟨size_one, inv_one (G := GL n K) ▸ size_one⟩; simp
  obtain ⟨i,hi,Y,iy,yoff,yz,yz',yi⟩ : ∃ i ∈ s, ∃ Q : GL n K, Iso v Q ∧
    (∀ k l, l ∉ s → (A*Q) k l = A k l) ∧
    (∀ k l, k ∉ s → l ∈ s → (A*Q) k l = 0) ∧
    (∀ l ∈ s, i ≠ l → (A*Q) i l = 0) ∧
    (∀ k, v ((A*Q) k i) ≤ v ((A*Q) i i))
  obtain ⟨⟨i,j⟩, hij, hmax⟩ :=
    Finset.exists_max_image _ (fun r : n × n => v (A r.1 r.2)) (hs.product hs)
  obtain ⟨hi,hj⟩ := Finset.mem_product.mp hij
  have perm {l} (hl : l ∈ s) : Equiv.swap i j l ∈ s := by
    rw [Equiv.swap_apply_def]
    split_ifs <;> assumption
  let W := GeneralLinearGroup.swap K i j
  let B := A * W
  have b k l : B k l = A k (Equiv.swap i j l) := mul_swap_col ..
  have bz k l hk hl : B k l = 0 := (b k l).trans (hzero _ _ hk (perm hl))
  have bm k l (hl : l ∈ s) : v (B k l) ≤ v (B i i) := by
    by_cases hk : k ∈ s
    · simpa only [b, b, Equiv.swap_apply_left] using hmax (k,Equiv.swap i j l)
        (Finset.mem_product.mpr ⟨hk, perm hl⟩)
    simpa only [bz k l hk hl, map_zero] using v.nonneg _
  let x l := if l ∈ s ∧ i ≠ l then -(B i l / B i i) else 0
  have hx l : v (x l) ≤ 1 := by
    unfold x
    split
    · rename_i hl
      simpa only [v.map_neg, map_div₀] using div_le_one_of_le₀ (bm _ _ hl.1) (v.nonneg _)
    · simp
  obtain ⟨Y, iy, Hy⟩ := shear hv i x hx (by simp [x])
  have col k l : (A*(W*Y)) k l = B k l + B k i * x l := by
    simpa only [← mul_assoc] using Hy ..
  refine ⟨i, hi, W*Y, (iso_swap ..).mul hv iy, ?_, ?_, ?_, ?_⟩
  · intro k l hl
    simp [col, x, hl, b, Equiv.swap_apply_def, ne_of_mem_of_not_mem hi hl |>.symm,
      ne_of_mem_of_not_mem hj hl |>.symm]
  · grind
  · intro l hl hil
    by_cases h : B i i = 0
    · simpa [col, h] using (show B i l = 0 by simpa [h] using (bm i l hl))
    · grind
  · simpa [col, x] using fun k => bm k i hi
  obtain ⟨Z,iz,zoff,zb,zt⟩ := ih _ (Finset.erase_ssubset hi) (A*Y) <| by grind
  use Y*Z, iy.mul hv iz
  refine ⟨fun k l hl => ?_, fun k l hl => ?_, fun σ hn l hl => ?_⟩
  grind
  grind
  have inj := σ.injective
  grind
end echelon

/-- Specified singular values: isometries on both sides of a diagonal. -/
def Sing (v : AbsoluteValue K ℝ) (A : GL n K) (d : n → Kˣ) : Prop :=
  ∃ P Q, Iso v P ∧ Iso v Q ∧ A = P * dia d * Q

/-- Specified triangular diagonal after isometry on the right only. -/
def TDiag (v : AbsoluteValue K ℝ) (A : GL n K) (e : n → Kˣ) : Prop :=
  ∃ Q, Iso v Q ∧ Tri (A*Q).val ∧ ∀ i, (A*Q) i i = (e i : K)
theorem exists_sing_tri (hv : IsNonarchimedean v) (A : GL n K) : ∃ d, Sing v A d ∧ TDiag v A d := by
  obtain ⟨Q,iq,_,hb,ht⟩ := echelon hv A Finset.univ (by simp)
  let B := A*Q
  have t : Tri B.val := fun σ h => Equiv.ext (ht σ (fun j _ => h j) · (Finset.mem_univ _))
  have hb' i j : v (B i j) ≤ v (B j j) := hb i j (Finset.mem_univ _)
  have nd : B.val.det ≠ 0 := (GeneralLinearGroup.det B).ne_zero
  rw [t.det, Finset.prod_ne_zero_iff] at nd
  let d i := Units.mk0 (B i i) (nd i (Finset.mem_univ _))
  refine ⟨d, ?_, Q, iq, t, fun _ => rfl⟩
  let P := B * dia (d⁻¹)
  have bp : P * dia d = B := by dsimp only [P]; rw [map_inv, inv_mul_cancel_right]
  have pd : P.val.det = 1 := by
    apply mul_right_cancel₀ (show (dia d).val.det ≠ 0 from (GeneralLinearGroup.det (dia d)).ne_zero)
    rw [one_mul, ← det_mul, ← Units.val_mul, bp, t.det, dia_val, det_diagonal]
    rfl
  refine ⟨P,Q⁻¹,Iso.mk hv ?_ (by rw [pd,map_one]),iq.inv,?_⟩
  · intro i j
    apply le_of_mul_le_mul_right _ (v.pos (d j).ne_zero)
    rw [one_mul, ← map_mul, ← mul_dia, bp]
    exact hb' i j
  · simpa only [bp] using (mul_inv_cancel_right A Q).symm

variable {d : n → Kˣ}
theorem exists_sing (hv : IsNonarchimedean v) (A : GL n K) : ∃ d, Sing v A d :=
  (exists_sing_tri hv A).imp fun _ h => h.1
section
variable (h : Sing v A d) (hv : IsNonarchimedean v)
include h hv
theorem Sing.sum : ∑ i, sp v (d i) = lcd v A := by
  obtain ⟨P,Q,hp,hq,rfl⟩ := h
  rw [lcd_mul, lcd_mul, hp.lcd_zero hv, hq.lcd_zero hv, add_zero, zero_add, lcd_dia]

theorem Sing.size (hbound : ∀ i, sp v (d i) ≤ b) : Size v A (exp b) := by
  obtain ⟨P,Q,hp,hq,rfl⟩ := h
  simpa only [one_mul, mul_one] using (hp.1.mul hv (size_dia d hbound)).mul hv hq.1
end

theorem Sing.left : Sing v A d → IsNonarchimedean v → Iso v B → Sing v (B*A) d := by
  rintro ⟨P,Q,hp,hq,rfl⟩ hv hB
  exact ⟨_, Q, hB.mul hv hp, hq, by simp [mul_assoc]⟩

theorem Sing.right : Sing v A d → IsNonarchimedean v → Iso v B → Sing v (A*B) d := by
  rintro ⟨P,Q,hp,hq,rfl⟩ hv hB
  exact ⟨P, _, hp, hq.mul hv hB, mul_assoc ..⟩

theorem TDiag.left (h : TDiag v A d) e : TDiag v (dia e * A) <| e*d := by
  obtain ⟨Q,hq,t,hd⟩ := h
  refine ⟨Q,hq,?_,?_⟩
  · intro σ hn
    simp [mul_assoc, dia_mul] at hn
    exact t σ hn
  · simp [mul_assoc, dia_mul, hd]
end OAI.NumberTheory.Beal.Degree
