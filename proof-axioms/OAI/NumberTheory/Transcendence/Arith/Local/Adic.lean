module -- Omitted unused declarations for ShortFLT, adapted from OpenAI.

public import OAI.NumberTheory.Transcendence.Arith.Local.Basic
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.AdicCompletion.Topology
import Mathlib.RingTheory.Valuation.Integral
import Mathlib.RingTheory.DedekindDomain.IntegralClosure

/-! # Adic completeness of the integer ring for the Fontaine map -/

@[expose] public section
noncomputable section

namespace OAI.NumberTheory.Transcendence.Arith.Local

open Filter IsLocalRing
open scoped Topology

/-! ### Adic topology -/

section Adic

variable {K : Type*} [NormedField K] [IsUltrametricDist K]

variable {I : Ideal (integers K)} {x : integers K}

theorem coe_span_eq_closedBall (x : integers K) :
    (Ideal.span {x} : Set (integers K)) = Metric.closedBall 0 ‖x‖ := by
  ext y
  rw [SetLike.mem_coe, mem_span_iff_norm_le, Metric.mem_closedBall, dist_zero_right]

theorem isOpen_ideal (hI : I ≠ ⊥) : IsOpen (I : Set (integers K)) := by
  obtain ⟨x, hx, hx0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hI
  refine I.toAddSubgroup.isOpen_of_mem_nhds
    (mem_of_superset (Metric.closedBall_mem_nhds 0 (norm_pos_iff.mpr hx0)) ?_)
  rw [← coe_span_eq_closedBall]
  exact (Ideal.span_singleton_le_iff_mem ..).mpr hx

theorem isAdic_of_le_span (hI : I ≠ ⊥) (hx : ‖x‖ < 1) (h : I ≤ Ideal.span {x}) :
    IsAdic I := by
  refine isAdic_iff.mpr ⟨fun n => isOpen_ideal (pow_ne_zero n hI), fun s hs => ?_⟩
  obtain ⟨r, hr, hs⟩ := Metric.nhds_basis_closedBall.mem_iff.mp hs
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hr hx
  refine ⟨n, Set.Subset.trans (Ideal.pow_right_mono h n) ?_⟩
  rw [Ideal.span_singleton_pow, coe_span_eq_closedBall, norm_pow]
  exact (Metric.closedBall_subset_closedBall hn.le).trans hs

theorem isAdic_span (hx0 : x ≠ 0) (hx : ‖x‖ < 1) :
    IsAdic (Ideal.span {x}) :=
  isAdic_of_le_span (by simpa using hx0) hx le_rfl

theorem isAdic_maximalIdeal [IsDiscreteValuationRing (integers K)] :
    IsAdic (maximalIdeal (integers K)) := by
  obtain ⟨x, hx⟩ := (inferInstance : (maximalIdeal (integers K)).IsPrincipal).principal
  exact isAdic_of_le_span (IsDiscreteValuationRing.not_a_field _)
    (mem_maximalIdeal_iff_norm.mp ((Ideal.span_singleton_le_iff_mem ..).mp hx.ge)) hx.le

variable [CompleteSpace K]

theorem isAdicComplete_of_le_span (hx : ‖x‖ < 1) (h : I ≤ Ideal.span {x}) :
    IsAdicComplete I (integers K) := by
  obtain rfl | hI := eq_or_ne I ⊥
  · infer_instance
  · exact (isAdic_of_le_span hI hx h).isAdicComplete_iff.mpr ⟨inferInstance, inferInstance⟩

theorem isAdicComplete_span (hx : ‖x‖ < 1) :
    IsAdicComplete (Ideal.span {x}) (integers K) :=
  isAdicComplete_of_le_span hx le_rfl

end Adic

variable (p : ℕ) [Fact p.Prime]
variable (K : Type*) [NormedField K] [IsUltrametricDist K] [NormedAlgebra ℚ_[p] K]
variable [CompleteSpace K]

instance : IsAdicComplete (Ideal.span {(p : integers K)}) (integers K) :=
  isAdicComplete_span (norm_p_integers_lt_one p K)

end OAI.NumberTheory.Transcendence.Arith.Local
