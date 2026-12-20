module -- Omitted unused declarations for ShortFLT, adapted from OpenAI.

public import OAI.NumberTheory.Transcendence.Arith.Place.Defs
public import Mathlib.NumberTheory.NumberField.Completion.InfinitePlace

/-! # Infinite-place completions, orienting by a square root of -1

* Bridge `Place.inf` completions to Mathlib's `InfinitePlace` completions.
* Real normed-algebra structure, equivalences with ℝ or ℂ as appropriate.
* When `K` contains a square root of -1 (specified using `RootI`),
  `RootI.embedding` and `RootI.equiv` are oriented embeddings to ℂ.
-/

@[expose] public section
noncomputable section


open NumberField
open scoped Classical

namespace OAI.NumberTheory.Transcendence.Arith

variable {K L : Type*} [Field K] [NumberField K] [Field L] [NumberField L]

namespace Place.Infinity

open NumberField.InfinitePlace

variable (v : InfinitePlace K)

def equivMathlib :
    (Place.inf v).Completion ≃ₐ[K] v.Completion where
  __ := (Place.inf v).completionEquiv.trans (InfinitePlace.Completion.equiv v).symm
  commutes' _ := rfl

lemma isometry_equivMathlib : Isometry (equivMathlib v) :=
  Isometry.of_dist_eq fun _ _ => rfl

def embedding : (Place.inf v).Completion →+* ℂ :=
  (InfinitePlace.Completion.extensionEmbedding v).comp (equivMathlib v).toRingEquiv.toRingHom

lemma isometry_embedding : Isometry (embedding v) :=
  (InfinitePlace.Completion.isometry_extensionEmbedding v).comp (isometry_equivMathlib v)

@[simp] lemma norm_embedding (x) : ‖embedding v x‖ = ‖x‖ :=
  (isometry_embedding v).norm_map_of_map_zero (map_zero _) x

variable {v}

def ringEquivReal (hv : v.IsReal) : (Place.inf v).Completion ≃+* ℝ :=
  (equivMathlib v).toRingEquiv.trans
    (InfinitePlace.Completion.ringEquivRealOfIsReal hv)

@[simp] lemma coe_ringEquivReal (hv : v.IsReal) (x) :
    (ringEquivReal hv x : ℂ) = embedding v x :=
  InfinitePlace.Completion.extensionEmbeddingOfIsReal_apply hv _

def ringEquivComplex (hv : v.IsComplex) : (Place.inf v).Completion ≃+* ℂ :=
  (equivMathlib v).toRingEquiv.trans
    (InfinitePlace.Completion.ringEquivComplexOfIsComplex hv)

variable (v)

lemma exists_ofReal :
    ∃ f : ℝ →+* (Place.inf v).Completion, ∀ r, embedding v (f r) = r := by
  rcases v.isReal_or_isComplex with h | h
  · refine ⟨(ringEquivReal h).symm.toRingHom, fun r => ?_⟩
    rw [← coe_ringEquivReal h]
    exact congrArg (fun x : ℝ => (x:ℂ)) ((ringEquivReal h).apply_symm_apply r)
  · exact ⟨(ringEquivComplex h).symm.toRingHom.comp Complex.ofRealHom,
      fun r => (ringEquivComplex h).apply_symm_apply (r:ℂ)⟩

instance : NormedAlgebra ℝ (Place.inf v).Completion where
  toAlgebra := (exists_ofReal v).choose.toAlgebra
  norm_smul_le r x := by
    change ‖(exists_ofReal v).choose r * x‖ ≤ _
    rw [norm_mul, ←norm_embedding, (exists_ofReal v).choose_spec, Complex.norm_real]

@[simp] lemma embedding_algebraMap_real (r : ℝ) :
    embedding v (algebraMap ℝ _ r) = r :=
  (exists_ofReal v).choose_spec r

variable {v}

def equivReal (hv : v.IsReal) : (Place.inf v).Completion ≃ₐ[ℝ] ℝ where
  __ := ringEquivReal hv
  commutes' x := Complex.ofReal_injective
    ((coe_ringEquivReal hv _).trans (embedding_algebraMap_real v x))

def equivComplex (hv : v.IsComplex) : (Place.inf v).Completion ≃ₐ[ℝ] ℂ where
  __ := ringEquivComplex hv
  commutes' := embedding_algebraMap_real v

lemma isometry_equivComplex (hv : v.IsComplex) : Isometry (equivComplex hv) :=
  isometry_embedding v

variable (v)

lemma finrank : Module.finrank ℝ (Place.inf v).Completion = v.mult := by
  rw [InfinitePlace.mult]
  split
  · rename_i h; rw [(equivReal h).toLinearEquiv.finrank_eq, Module.finrank_self]
  · rename_i h
    rw [not_isReal_iff_isComplex] at h
    rw [(equivComplex h).toLinearEquiv.finrank_eq, Complex.finrank_real_complex]

instance : FiniteDimensional ℝ (Place.inf v).Completion :=
  FiniteDimensional.of_finrank_pos (by rw [finrank]; exact InfinitePlace.mult_pos)

lemma proper : ProperSpace (Place.inf v).Completion := inferInstance

end Place.Infinity

/-- A chosen square root of -1. -/
@[ext] structure RootI (K : Type*) [Field K] where
  val : K
  sq : val ^ 2 = -1

namespace RootI
open NumberField.InfinitePlace

variable (i : RootI K) (v : InfinitePlace K)
include i

section
omit i
variable {A B : Type*} [Field A] [Field B]

def map (f : A →+* B) (j : RootI A) : RootI B where
  val := f j.val
  sq := by rw [← map_pow, j.sq, map_neg, map_one]

end

omit [NumberField K] in
lemma isComplex : v.IsComplex := by
  rw [← not_isReal_iff_isComplex]
  intro h
  have hsq := (i.map (embedding_of_isReal h)).sq
  linarith [sq_nonneg (i.map (embedding_of_isReal h)).val]

lemma exists_equiv : ∃ e : (Place.inf v).Completion ≃ₐ[ℝ] ℂ, Isometry e ∧
    e (algebraMap K _ i.val) = Complex.I := by
  let e := Place.Infinity.equivComplex (i.isComplex v)
  let z := algebraMap K (Place.inf v).Completion i.val
  have he : Isometry e := Place.Infinity.isometry_equivComplex _
  have h : e z ^ 2 = Complex.I ^ 2 := by rw [← map_pow]; simp [z, ← map_pow, i.sq]
  rcases sq_eq_sq_iff_eq_or_eq_neg.mp h with h | h
  · exact ⟨e, he, h⟩
  · refine ⟨e.trans Complex.conjAe, Complex.conjLIE.isometry.comp he, ?_⟩
    change (starRingEnd ℂ) (e z) = _
    simp [h]

def algEquiv : (Place.inf v).Completion ≃ₐ[ℝ] ℂ :=
  (i.exists_equiv v).choose

def equiv : (Place.inf v).Completion ≃+* ℂ :=
  (i.algEquiv v).toRingEquiv

def embedding : K →+* ℂ :=
  (i.equiv v).toRingHom.comp (algebraMap K _)

lemma isometry_equiv : Isometry (i.equiv v) :=
  (i.exists_equiv v).choose_spec.1

@[simp] lemma equiv_algebraMap (x : K) :
    i.equiv v (algebraMap K _ x) = i.embedding v x := rfl

@[simp] lemma norm_equiv (x) : ‖i.equiv v x‖ = ‖x‖ :=
  (i.isometry_equiv v).norm_map_of_map_zero (map_zero _) x

@[simp] lemma norm_embedding (x) : ‖i.embedding v x‖ = v x := by
  rw [← equiv_algebraMap, norm_equiv, Place.norm_algebraMap]
  rfl

@[simp] lemma mk_embedding : InfinitePlace.mk (i.embedding v) = v :=
  InfinitePlace.ext _ _ (i.norm_embedding v)

end RootI

end OAI.NumberTheory.Transcendence.Arith
