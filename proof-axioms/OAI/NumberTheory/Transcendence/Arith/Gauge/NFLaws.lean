module -- Revised for ShortFLT6, adapted from OpenAI.

public import OAI.NumberTheory.Transcendence.Arith.Place.Product
public import Mathlib.NumberTheory.NumberField.Discriminant.Defs

/-!
# Weighted means over the places of a number field

Only finitely supported real functions enter the height and counting arguments.
We use the normalization in which every rational place has total weight one.
-/

@[expose] public section
noncomputable section

namespace OAI.NumberTheory.Transcendence.Arith.Gauge

open Real Filter
open scoped Classical

variable {K : Type*} [Field K] [NumberField K]

/-- A cost paid at infinity only. -/
def arch (v : Place K) (c : ℝ) : ℝ := if v.IsInf then c else 0

lemma arch_eq {v : Place K} (h : v.IsInf) (c : ℝ) : arch v c = c := ite_eq_left h
lemma arch_eq_zero {v : Place K} (h : ¬v.IsInf) (c : ℝ) : arch v c = 0 := ite_eq_right h

def mean (f : Place K → ℝ) : ℝ := ∑ᶠ v, v.weight * f v

theorem mean_place (f : Place K → ℝ) :
    mean f = ∑ᶠ v, v.weight * f v := rfl

def Light (f : Place K → ℝ) : Prop := Function.HasFiniteSupport f

structure HasMean (f : Place K → ℝ) (m : ℝ) : Prop where
  light : Light f
  eq : mean f = m

variable {f g : Place K → ℝ} {a b : ℝ}

omit [NumberField K] in
theorem light_iff_eventually : Light f ↔ ∀ᶠ v in cofinite, f v = 0 := Iff.rfl

omit [NumberField K] in
theorem Light.hasFiniteSupport (hf : Light f) : Function.HasFiniteSupport f := hf

omit [NumberField K] in
theorem Light.eventually (hf : Light f) : ∀ᶠ v in cofinite, f v = 0 := hf

theorem Light.hasMean (hf : Light f) : HasMean f (mean f) := ⟨hf, rfl⟩

omit [NumberField K] in
theorem Light.abs (hf : Light f) : Light (fun v => |f v|) :=
  hf.eventually.mono fun _ h => abs_eq_zero.mpr h

omit [NumberField K] in
theorem Light.neg (hf : Light f) : Light (fun v => -f v) :=
  hf.eventually.mono fun _ h => neg_eq_zero.mpr h

theorem mean_neg (_hf : Light f) : mean (fun v => -f v) = -mean f := by
  simp only [mean, mul_neg, finsum_neg_distrib]

theorem HasMean.le (hf : HasMean f a) (hg : HasMean g b) (h : ∀ v, f v ≤ g v) : a ≤ b := by
  rw [← hf.eq, ← hg.eq]
  exact finsum_le_finsum (hf.light.hasFiniteSupport.mul_right Place.weight)
    (hg.light.hasFiniteSupport.mul_right Place.weight)
    (fun v => mul_le_mul_of_nonneg_left (h v) v.weight_pos.le)

theorem hasMean_arch (c : ℝ) : HasMean (fun v : Place K => arch v c) c := by
  refine ⟨Place.finite_isInf.subset fun v hv => of_not_not fun h => hv (arch_eq_zero h c), ?_⟩
  rw [mean]
  refine Eq.trans ?_ ((congrArg (· * c) (Place.sum_weight_base K none)).trans (one_mul _))
  rw [finsum_mul]
  exact finsum_congr fun v => by by_cases h : v.base = none <;> simp [arch, Place.IsInf, h]

theorem hasMean_log (x : K) : HasMean (fun v : Place K => log (v.abv x)) 0 :=
  ⟨Place.hasFiniteSupport_log _, Place.product_formula _⟩

theorem HasMean.add (hf : HasMean f a) (hg : HasMean g b) :
    HasMean (fun v => f v + g v) (a + b) := by
  refine ⟨hf.light.hasFiniteSupport.add hg.light.hasFiniteSupport, ?_⟩
  simp only [← hf.eq, ← hg.eq, mean, mul_add]
  exact finsum_add_distrib (hf.light.hasFiniteSupport.mul_right _)
      (hg.light.hasFiniteSupport.mul_right _)

theorem HasMean.sub (hf : HasMean f a) (hg : HasMean g b) :
    HasMean (fun v => f v - g v) (a - b) := by
  simp only [sub_eq_add_neg]
  exact hf.add ⟨hg.light.neg, by rw [mean_neg hg.light, hg.eq]⟩

theorem HasMean.const_mul (c : ℝ) (hf : HasMean f a) :
    HasMean (fun v => c * f v) (c * a) := by
  refine ⟨hf.light.hasFiniteSupport.mul_right (fun _ => c), ?_⟩
  rw [← hf.eq, mean, mean, mul_finsum]
  exact finsum_congr fun _ => mul_left_comm ..

end OAI.NumberTheory.Transcendence.Arith.Gauge
