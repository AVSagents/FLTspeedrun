module -- Revised for ShortFLT6, adapted from OpenAI.

public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import OAI.Combinatorics.WeakComposition
public import Mathlib.RingTheory.MvPolynomial.Homogeneous
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.MvPolynomial.Coeff

@[expose] public section
noncomputable section
namespace OAI.NumberTheory.Beal.Degree

open OAI.Combinatorics

open Matrix

variable {n : ℕ}
variable {R S : Type} [CommSemiring R] [CommSemiring S]

namespace Homog

variable {d : ℕ}

def idx (m : WeakComposition n d) : Fin n →₀ ℕ :=
  Finsupp.equivFunOnFinite.symm m.val

@[simp] theorem idx_apply (m : WeakComposition n d) (j : Fin n) : idx m j = m.val j := rfl

theorem idx_inj : Function.Injective (idx (n := n) (d := d)) :=
  Finsupp.equivFunOnFinite.symm.injective.comp Subtype.val_injective

variable (d) (A B : Matrix (Fin n) (Fin n) R)

open MvPolynomial

/-- Evaluation on all monomials of exactly the chosen degree. -/
def mon (x : Fin n → R) (m : WeakComposition n d) : R :=
  ∏ j, x j ^ m.val j

def lin := A.map C *ᵥ (X : Fin n → MvPolynomial (Fin n) R)

/-- The homogeneous substitution matrix, with rows indexed by output monomials.
Use ordinary monomials throughout, including in positive characteristic. -/
def mat : Matrix (WeakComposition n d) (WeakComposition n d) R :=
  .of fun m l => (mon d (lin A) m).coeff (idx l)

private theorem expansion (m : WeakComposition n d) :
    mon d (lin A) m = ∑ l, monomial (idx l) (mat d A m l) := by
  have hom : (mon d (lin A) m).IsHomogeneous d := by
    refine Eq.mp (congrArg (mon d (lin A) m).IsHomogeneous m.property) ?_
    refine IsHomogeneous.prod _ _ m.val (fun i _ => ?_)
    have hi : (lin A i).IsHomogeneous 1 :=
      IsHomogeneous.sum _ _ _ (fun _ _ => isHomogeneous_C_mul_X ..)
    simpa only [one_mul] using hi.pow (m.val i)
  ext k
  by_cases e : k.degree = d
  · rw [Finsupp.degree_eq_sum] at e
    let l : WeakComposition n d := ⟨k,e⟩
    rw [show k = idx l by ext; rfl]
    simp [coeff_monomial, idx_inj.eq_iff, mat]
  · have ne l : idx (d := d) (n := n) l ≠ k := by
      rintro rfl
      exact e (by rw [Finsupp.degree_eq_sum]; exact l.property)
    simp [ne, coeff_monomial, hom.coeff_eq_zero e]

private theorem eval_mat (φ : R →+* S) (x : Fin n → S) (m : WeakComposition n d) :
    mon d (A.map φ *ᵥ x) m = ∑ l, φ (mat d A m l) * mon d x l := by
  have h := congrArg (eval₂Hom φ x) (expansion d A m)
  rw [map_sum] at h
  simp only [eval₂Hom_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), idx_apply] at h
  simpa [mon, lin, Matrix.mulVec, dotProduct] using h

theorem mat_mul : mat d (A*B) = mat d A * mat d B := by
  ext m l
  have e : lin (A * B) = A.map C *ᵥ lin B := by simp [lin, Matrix.map_mul]
  rw [mat, Matrix.of_apply, e, eval_mat, coeff_sum, Matrix.mul_apply]
  simp only [coeff_C_mul]
  rfl

theorem mat_map (φ : R →+* S) : (mat d A).map φ = mat d (A.map φ) := by
  ext m l
  simp [mat, ← coeff_map, mon, lin, Matrix.mulVec, dotProduct]

theorem action (x : Fin n → R) : mat d A *ᵥ mon d x = mon d (A *ᵥ x) :=
  funext fun m => (eval_mat d A (RingHom.id R) x m).symm

theorem mat_diagonal (x : Fin n → R) :
    mat d (diagonal x) = diagonal (mon d x) := by
  have h (m : WeakComposition n d) :
      mon d (lin (diagonal x)) m = monomial (idx m) (mon d x m) := by
    rw [monomial_eq, Finsupp.prod_fintype _ _ (fun _ => pow_zero _)]
    simp [lin, mon, diagonal_apply, Matrix.mulVec, dotProduct, apply_ite C, mul_pow,
      Finset.prod_mul_distrib]
  ext a b
  simp [mat, h, coeff_monomial, idx_inj.eq_iff, diagonal_apply]

@[simp] theorem mat_one : mat d (1 : Matrix (Fin n) (Fin n) R) = 1 := by
  rw [← diagonal_one, mat_diagonal]
  ext; simp [mon, diagonal_apply, Matrix.one_apply]

variable [NeZero n]

def hub : WeakComposition n d :=
  ⟨Pi.single 0 d, by simp [Pi.single_apply]⟩

theorem mon_zero (x : Fin n → R) : mon d x (hub d) = x 0 ^ d := by
  simp [mon, hub, Pi.single_apply]

theorem mon_single : mon d (Pi.single (0 : Fin n) (1 : R)) = Pi.single (hub d) 1 := by
  funext m
  by_cases hm : m = hub d
  · rw [hm, Pi.single_eq_same, mon_zero, Pi.single_eq_same, one_pow]
  rw [Pi.single_eq_of_ne hm]
  obtain ⟨i, hi, hp⟩ : ∃ i ≠ 0, m.val i ≠ 0 := by
    by_contra! h
    apply hm
    have e : m.val 0 = d :=
      (Finset.sum_eq_single_of_mem 0 (Finset.mem_univ _) (fun _ _ hi => h _ hi)).symm.trans m.2
    exact Subtype.ext (funext fun i => by
      by_cases hi : i = 0 <;> simp [hub, hi, e, h])
  exact Finset.prod_eq_zero (Finset.mem_univ i) (by rw [Pi.single_eq_of_ne hi, zero_pow hp])

theorem toHub (h : ∀ i, A i 0 = 1) (m : WeakComposition n d) :
    mat d A m (hub d) = 1 := by
  have e := congrFun (action d A (Pi.single 0 1)) m
  rw [mon_single] at e
  simpa [mon, h] using e

open MvPolynomial in
theorem fromHub (h : ∀ i, A 0 i = 1) (m : WeakComposition n d) :
    mat d A (hub d) m = (Nat.multinomial Finset.univ m.val : R) := by
  have ha : lin A 0 = ∑ i, X i := by simp [lin, Matrix.mulVec, dotProduct, h]
  rw [mat, Matrix.of_apply, mon_zero, ha]
  rw [coeff_sum_X_pow_of_fintype,
    Finsupp.sum_fintype _ _ (fun _ => rfl)]
  simp only [idx_apply, m.property, ↓reduceIte]
  rw [← Finsupp.multinomial_of_support_subset (Finset.subset_univ _)]
  rfl

end Homog

/-- Matrix indices in a block. -/
abbrev Keys {I : Type} (n : ℕ) (d : I → ℕ) := ∀ i, WeakComposition n (d i)

variable {I : Type} [Fintype I] (d : I → ℕ)
variable (G : I → GL (Fin n) R)

def blockMon (x : I → Fin n → R) (m : Keys n d) : R :=
  ∏ i, ∏ j, x i j ^ (m i).val j

variable [DecidableEq I]

/-- Finite Kronecker product of the substitution matrices. -/
def rep : (I → GL (Fin n) R) →* GL (Keys n d) R :=
  MonoidHom.toHomUnits {
    toFun := fun G => Matrix.of fun m l => ∏ i, Homog.mat (d i) (G i).val (m i) (l i)
    map_one' := by
      ext
      simp [Matrix.one_apply, Fintype.prod_ite_zero, ← funext_iff]
    map_mul' := by
      intro G H
      ext m l
      simp only [Pi.mul_apply, Units.val_mul, Matrix.of_apply, Homog.mat_mul,
        Matrix.mul_apply, Fintype.prod_sum, Finset.prod_mul_distrib] }

theorem rep_apply (m l : Keys n d) :
    rep d G m l = ∏ i, Homog.mat (d i) (G i).val (m i) (l i) := rfl

theorem rep_action (x : I → Fin n → R) :
    (rep d G).val *ᵥ blockMon d x = blockMon d (fun i => (G i).val *ᵥ x i) := by
  funext m
  change _ = ∏ i, Homog.mon (d i) ((G i).val *ᵥ x i) (m i)
  simp_rw [← Homog.action]
  simp only [Matrix.mulVec, dotProduct, rep_apply, Fintype.prod_sum,
    Finset.prod_mul_distrib, Homog.mon, blockMon]

theorem rep_diagonal (x : I → Fin n → R) (hg : ∀ i, (G i).val = diagonal (x i)) :
    (rep d G).val = diagonal (blockMon d x) := by
  ext m l
  simp only [rep_apply, hg, Homog.mat_diagonal, diagonal_apply, Fintype.prod_ite_zero,
    ← funext_iff, blockMon, Homog.mon]

end OAI.NumberTheory.Beal.Degree
