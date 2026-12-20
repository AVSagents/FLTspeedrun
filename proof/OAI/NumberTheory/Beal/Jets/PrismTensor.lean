module -- Revised for ShortFLT6, adapted from OpenAI.

public import OAI.NumberTheory.Beal.Jets.FontaineBase
public import Mathlib.RingTheory.Discriminant
public import Mathlib.LinearAlgebra.Matrix.Nondegenerate
public import OAI.NumberTheory.Transcendence.Arith.Place.Padic

@[expose] public section
noncomputable section
set_option autoImplicit false

namespace OAI.NumberTheory.Beal.Jets

namespace Fontaine

open NumberField Module
open OAI.NumberTheory.Transcendence Arith

abbrev Branch (p : Nat.Primes) (K : Type) [Field K] := K →+* ℂ_[p]

variable {p : Nat.Primes} {K : Type} [Field K] [NumberField K]

/-! ## Arithmetic embeddings -/

lemma branch_norm (σ : Branch p K) (x : 𝓞 K) : ‖σ x‖ ≤ 1 := by
  rw [← PPlace.abv_ofHom p]
  exact (PPlace.ofHom p σ).val.abv_le_one x

omit [NumberField K] in
def restriction (σ : Branch p K) : 𝓞 K →+* ℂ_[p] :=
  σ.comp (algebraMap (𝓞 K) K)

lemma branch_ext {σ τ : Branch p K} (h : ∀ x : 𝓞 K, σ x = τ x) : σ = τ :=
  IsFractionRing.ringHom_ext (A := 𝓞 K) h

variable (p K) in
lemma branch_card : Fintype.card (Branch p K) = finrank ℤ (𝓞 K) := by
  rw [RingOfIntegers.rank]
  exact NumberField.Embeddings.card ..

variable (p K) in
def arithBasis : Basis (Branch p K) ℤ (𝓞 K) :=
  (Module.finBasis ℤ (𝓞 K)).reindex (Fintype.equivFinOfCardEq (branch_card p K)).symm

variable (p K) in
def evaluation := Matrix.of fun σ τ : Branch p K => σ (arithBasis p K τ)

lemma branch_det [DecidableEq (Branch p K)] :
    (evaluation p K).det ^ 2 = (discr K : ℂ_[p]) := by
  have h := Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two ℚ ℂ_[p]
    ((arithBasis p K).localizationLocalization ℚ (nonZeroDivisors ℤ) K)
    (RingHom.equivRatAlgHom K ℂ_[p])
  rw [Algebra.discr_localizationLocalization, discr_eq_discr,
      eq_intCast (algebraMap ℤ ℚ), map_intCast] at h
  rw [← Matrix.det_transpose, h]
  congr 2
  ext i j
  simp only [Algebra.embeddingsMatrixReindex, Matrix.reindex_apply, Matrix.submatrix_apply,
    Algebra.embeddingsMatrix_apply, Basis.localizationLocalization_apply]
  rfl

lemma branch_det_ne [DecidableEq (Branch p K)] : (evaluation p K).det ≠ 0 := by
  intro h
  have : (evaluation p K).det ^ 2 = 0 := by rw [h]; simp
  rw [branch_det] at this
  exact (discr_ne_zero K) (by exact_mod_cast this)

open IsLocalRing in
lemma unram_ext (hd : ‖(discr K : ℂ_[p])‖ = 1)
    {σ τ : Branch p K} (h : ∀ x : 𝓞 K, ‖σ x - τ x‖ < 1) : σ = τ := by
  classical
  let A : Matrix (Branch p K) (Branch p K) (OC p) :=
    Matrix.of fun i j => ⟨_, branch_norm i (arithBasis p K j)⟩
  have hu : IsUnit A.det := by
    rw [Local.isUnit_iff_norm, ← sq_eq_sq₀ (norm_nonneg _) zero_le_one, one_pow]
    change ‖algebraMap (OC p) ℂ_[p] A.det‖ ^ 2 = 1
    rw [RingHom.map_det, ← norm_pow]
    exact (congrArg norm branch_det).trans hd
  by_contra hn
  apply (hu.map (residue (OC p))).ne_zero
  rw [RingHom.map_det]
  refine Matrix.det_zero_of_row_eq hn (funext fun j => ?_)
  change residue (OC p) (A σ j) = residue (OC p) (A τ j)
  rw [← sub_eq_zero, ← map_sub, residue_eq_zero_iff, Local.mem_maximalIdeal_iff_norm]
  exact h _

/-! ## Tensor extension -/

open scoped TensorProduct

variable (F : Fontaine p)

section
omit [NumberField K]

variable (K) in
abbrev R := F.A ⊗[ℤ] 𝓞 K

variable (K) in
def incl := algebraMap F.A (F.R K)

variable (K) in
def const : 𝓞 K →+* F.R K :=
  Algebra.TensorProduct.includeRight.toRingHom

variable {S : Type} [CommRing S]

def pair (f : F.A →+* S) (g : 𝓞 K →+* S) : F.R K →+* S :=
  (Algebra.TensorProduct.lift f.toIntAlgHom g.toIntAlgHom (fun _ _ => Commute.all ..)).toRingHom

@[simp] lemma pair_incl (f : F.A →+* S) (g : 𝓞 K →+* S) (x) :
    F.pair f g (F.incl K x) = f x := by
  change f x * g 1 = _
  simp

@[simp] lemma pair_const (f : F.A →+* S) (g : 𝓞 K →+* S) (x) :
    F.pair f g (F.const K x) = g x := by
  change f 1 * g x = _
  simp

lemma pair_ext {f g : F.R K →+* S}
    (hi : ∀ x, f (F.incl K x) = g (F.incl K x))
    (hc : ∀ x, f (F.const K x) = g (F.const K x)) : f = g :=
  Algebra.TensorProduct.ringHom_ext (RingHom.ext hi) (RingHom.ext hc)

def ev (s : ℕ) (σ : Branch p K) : F.R K →+* ℂ_[p] :=
  F.pair (F.atShift s) (restriction σ)

@[simp] lemma ev_incl (s) (σ : Branch p K) (x) :
    F.ev s σ (F.incl K x) = F.atShift s x := F.pair_incl ..

@[simp] lemma ev_const (s) (σ : Branch p K) (x) :
    F.ev s σ (F.const K x) = σ x := F.pair_const ..

end

lemma norm_ev_le (s) (σ : Branch p K) (x) : ‖F.ev s σ x‖ ≤ 1 := by
  induction x using TensorProduct.inductionOn with
  | tmul a b =>
    change ‖F.atShift s a * σ b‖ ≤ 1
    rw [norm_mul]
    exact (mul_le_of_le_one_left (norm_nonneg _) (F.norm_atShift_le ..)).trans (branch_norm ..)
  | add x y hx hy =>
    rw [map_add]
    exact (IsUltrametricDist.norm_add_le_max ..).trans (max_le hx hy)

lemma norm_ev_le_of_dvd (s) (σ : Branch p K) {x y} (h : x ∣ y) :
    ‖F.ev s σ y‖ ≤ ‖F.ev s σ x‖ := by
  obtain ⟨_, rfl⟩ := h
  rw [map_mul, norm_mul]
  exact mul_le_of_le_one_right (norm_nonneg _) (F.norm_ev_le ..)

variable (K) in
def basis : Basis (Branch p K) F.A (F.R K) :=
  (arithBasis p K).baseChange F.A

lemma basis_apply (τ : Branch p K) :
    F.basis K τ = F.const K (arithBasis p K τ) :=
  Basis.baseChange_apply ..

open scoped Matrix

lemma ev_repr (s) (x : F.R K) :
    evaluation p K *ᵥ (fun j => F.atShift s ((F.basis K).repr x j)) =
      fun σ => F.ev s σ x := by
  funext σ
  conv_rhs => rw [← (F.basis K).sum_repr x, map_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Algebra.smul_def _ (F.basis K j)]
  change _ = F.ev _ _ (F.incl K _ * _)
  rw [map_mul, ev_incl, basis_apply, ev_const, mul_comm]
  rfl

lemma shift_norm (s) (x : F.R K) :
    F.atShift s (Algebra.norm F.A x) = ∏ σ, F.ev s σ x := by
  classical
  let M := Algebra.leftMulMatrix (F.basis K) x
  have h : evaluation p K * (F.atShift s).mapMatrix M =
      Matrix.diagonal (fun σ => F.ev s σ x) * evaluation p K := by
    ext σ τ
    rw [Matrix.diagonal_mul]
    simpa only [Matrix.mul_apply, M, RingHom.mapMatrix_apply, Matrix.map_apply,
      Algebra.leftMulMatrix_eq_repr_mul, Matrix.mulVec, dotProduct, map_mul,
      basis_apply, ev_const, evaluation, Matrix.of_apply] using
      congrFun (F.ev_repr s (x * F.basis K τ)) σ
  rw [Algebra.norm_eq_matrix_det (F.basis K), RingHom.map_det]
  apply mul_left_cancel₀ (branch_det_ne (p := p) (K := K))
  rw [← Matrix.det_mul, h, Matrix.det_mul, Matrix.det_diagonal, mul_comm]

lemma norm_prod_ev (s) (x : F.R K) :
    ∏ σ, ‖F.ev s σ x‖ = ‖F.atShift s (Algebra.norm F.A x)‖ := by
  rw [F.shift_norm, norm_prod]

variable (K) in
def xi (s : ℕ) := F.incl K (F.ξ s)

omit [NumberField K] in
lemma norm_ev_xi_succ (s) (σ : Branch p K) :
    ‖F.ev (s+1) σ (F.xi K s)‖ = ‖(p.val : ℂ_[p])‖ := by
  rw [xi, ev_incl, F.norm_succ_ξ]

lemma xi_dvd (s) (x : F.R K) (h : ∀ σ, F.ev s σ x = 0) : F.xi K s ∣ x := by
  classical
  have hz : (fun j => F.atShift s ((F.basis K).repr x j)) = 0 :=
    Matrix.mulVec_injective_of_det_ne_zero branch_det_ne
      (by rw [F.ev_repr, Matrix.mulVec_zero]; exact funext h)
  rw [← (F.basis K).sum_repr x]
  refine Finset.dvd_sum fun τ _ => ?_
  rw [Algebra.smul_def _ ((F.basis K) τ)]
  apply dvd_mul_of_dvd_left
  apply map_dvd (F.incl K)
  apply F.dvd_of_atShift
  exact congrFun hz τ

variable (K) in
lemma xi_regular (s) : F.xi K s ∈ nonZeroDivisors _ := by
  rw [mem_nonZeroDivisors_iff_left, xi, incl]
  intro x hx
  rw [← Algebra.smul_def, smul_eq_zero] at hx
  exact hx.resolve_left (F.ξ_ne _)

lemma unit_of_prod (s) (x : F.R K) (h : 1 ≤ ∏ σ, ‖F.ev s σ x‖) : IsUnit x := by
  rw [norm_prod_ev] at h
  have hu := F.unit_atShift ((F.norm_atShift_le ..).antisymm h)
  rw [Algebra.norm_apply, ← LinearMap.isUnit_iff_isUnit_det, Module.End.isUnit_iff] at hu
  obtain ⟨y, hy⟩ := hu.2 1
  exact isUnit_iff_dvd_one.mpr ⟨y, hy.symm⟩

lemma kernel_prod_bound {s} {σ : Branch p K} {x}
    (h : F.ev s σ x = 0) : ∏ τ, ‖F.ev (s+1) τ x‖ ≤ ‖(p.val : ℂ_[p])‖ := by
  obtain ⟨z,hz⟩ : F.ξ s ∣ Algebra.norm F.A x := by
    apply F.dvd_of_atShift
    rw [F.shift_norm]
    exact Finset.prod_eq_zero (Finset.mem_univ σ) h
  rw [norm_prod_ev, hz, map_mul, norm_mul, norm_succ_ξ]
  exact mul_le_of_le_one_right (norm_nonneg _) (F.norm_atShift_le ..)

/-- The specialization determinant is no larger than that of the integral basis. -/
lemma ev_det_bound [DecidableEq (Branch p K)] (s) (x : Branch p K → F.R K) :
    ‖(Matrix.of fun σ τ => F.ev s σ (x τ)).det‖ ^ 2 ≤ ‖(discr K : ℂ_[p])‖ := by
  let E := evaluation p K
  let M := Matrix.of fun σ τ => (F.basis K).repr (x τ) σ
  have h : (Matrix.of fun σ τ => F.ev s σ (x τ)) = E * (F.atShift s).mapMatrix M := by
    ext σ τ
    exact (congrFun (F.ev_repr s (x τ)) σ).symm
  have he : E.det ^ 2 = discr K := branch_det
  rw [h, Matrix.det_mul, ← RingHom.map_det, norm_mul, mul_pow, ← norm_pow E.det, he]
  exact mul_le_of_le_one_right (norm_nonneg _) (pow_le_one₀ (norm_nonneg _)
    (F.norm_atShift_le ..))

end Fontaine
end OAI.NumberTheory.Beal.Jets
