module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Transcendence.Arith.Place.Product
open scoped Classical
@[expose] public noncomputable section
/-!
A small API for bookkeeping sums over finite places; product formula in
this notation. Wraps `OAI.NumberTheory.Transcendence.Arith.Place.Product`.
-/

namespace OAI.NumberTheory.Beal.Weighted
open Function Filter Topology Real OAI.NumberTheory.Transcendence.Arith
open scoped BigOperators
variable {K : Type*} [Field K] [NumberField K]
/-- Weighted `finsum` over finite places. -/
def wsum (f : FinPlace K → ℝ) : ℝ := ∑ᶠ v, v.place.weight * f v

/-- States a value for `wsum` with finiteness. -/
structure Total (f : FinPlace K → ℝ) (a : ℝ) : Prop where
  finite : f.HasFiniteSupport
  eq : wsum f = a

variable {f g : FinPlace K → ℝ} {a b : ℝ}
lemma total_wsum (h : f.HasFiniteSupport) : Total f (wsum f) := ⟨h, rfl⟩
lemma total_wsum' (h : ∀ᶠ v in cofinite, f v = 0) : Total f (wsum f) :=
  total_wsum (eventually_cofinite.mp h)
lemma total_zero : Total (fun _ : FinPlace K ↦ 0) 0 := ⟨hasFiniteSupport_zero, by simp [wsum]⟩

namespace Total
lemma eventually (h : Total f a) : ∀ᶠ v in cofinite, f v = 0 := eventually_cofinite.mpr h.finite
lemma finite' (h : Total f a) : HasFiniteSupport (fun v ↦ v.place.weight * f v) :=
  h.finite.mul_right (fun v ↦ v.place.weight)
lemma congr (h : Total f a) (he : ∀ v, f v = g v) : Total g a := funext he ▸ h
lemma le (hf : Total f a) (hg : Total g b) (h : ∀ v, f v ≤ g v) : a ≤ b := by
  rw [← hf.eq, ← hg.eq]
  exact finsum_le_finsum hf.finite' hg.finite' fun v ↦
    mul_le_mul_of_nonneg_left (h v) v.place.weight_pos.le

lemma add (hf : Total f a) (hg : Total g b) : Total (fun v ↦ f v + g v) (a + b) := by
  exact ⟨hf.finite.add hg.finite, (by simpa only
      [← hf.eq, ← hg.eq, wsum, mul_add] using finsum_add_distrib hf.finite' hg.finite')⟩

lemma mul c (hf : Total f a) : Total (c * f ·) <| c * a := by
  use hf.finite.mul_right _
  simpa only [← hf.eq, wsum, wsum, mul_finsum] using finsum_congr fun v ↦ mul_left_comm ..

lemma neg (hf : Total f a) : Total (-f ·) (-a) := by simpa using hf.mul (-1)
lemma sub (hf : Total f a) (hg : Total g b) : Total (fun v ↦ f v - g v) (a - b) := by
  simpa only [sub_eq_add_neg] using hf.add hg.neg

lemma div (hf : Total f a) b : Total (fun v ↦ f v / b) <| a / b := by
  simpa [div_eq_inv_mul] using hf.mul _

variable {ι s} {f : ι → FinPlace K → ℝ} in
lemma sum {a : ι → ℝ}
    (h : ∀ i ∈ s, Total (f i) <| a i) : Total (∑ i ∈ s, f i ·) <| ∑ i ∈ s, a i := by
  induction s using Finset.induction_on with
  | empty => exact total_zero
  | insert i s hi ih =>
    simp [Finset.sum_insert hi]
    exact (h i <| Finset.mem_insert_self ..).add <| ih fun j hj ↦ h j <| Finset.mem_insert_of_mem hj
end Total

lemma total_resPrime (K : Type*) [Field K] [NumberField K]
    {f : Nat.Primes → ℝ} (hf : f.HasFiniteSupport) :
    Total (fun v : FinPlace K ↦ f v.resPrime) (∑ᶠ p, f p) := by
  let g (o : Option Nat.Primes) := o.elim 0 f
  have hg : g.HasFiniteSupport := by
    refine (hf.image some).subset ?_
    rintro (_ | p) hp
    exacts [(hp rfl).elim, ⟨p, hp, rfl⟩]
  have h := Place.hasFiniteSupport_base (K := K) hg
  refine ⟨h.preimage Place.fin_injective.injOn, ?_⟩
  have h' := Place.weighted_base K hg
  erw [finsum_option (f := g) hf, Place.finsum_split (h.mul_right Place.weight)] at h'
  simpa [g, wsum] using h'

/-- Product formula in terms of finite places and complex embeddings. -/
lemma total_log x : Total (log <| ·.abv x) <| -𝔼 σ : K →+* ℂ, log ‖σ x‖ := by
  have h := Place.hasFiniteSupport_log x
  use h.preimage Place.fin_injective.injOn
  apply eq_neg_of_add_eq_zero_right
  have he : 𝔼 σ : K →+* ℂ, log ‖σ x‖ =
      ∑ᶠ v : Place K, if v.base = none then v.weight * log _ else 0 :=
    Emb.expect_place none fun v ↦ log <| v.abv x
  rw [he, Place.finsum_split]
  have hp := Place.product_formula x
  erw [Place.finsum_split <| h.mul_right Place.weight] at hp
  simpa [wsum]
  exact Place.finite_base .. |>.subset
    fun v hv ↦ Classical.byContradiction (hv <| ite_eq_right ·)

/-!
Finset version of product formula helper `total_resPrime`.
Cf. also `OAI.NumberTheory.Beal.NeutralSubstitution.LocalBoxes` for analogous gauge lemmas.
-/

open scoped Classical
theorem Total.eq_sum {f : FinPlace K → ℝ} {c : ℝ} (hf : Total f c)
    (s : Finset (FinPlace K)) : (∀ v ∉ s, f v = 0) → c = ∑ v ∈ s, v.place.weight * f v :=
        fun hs => hf.eq ▸ finsum_eq_sum_of_support_subset _ (fun v hv =>
      by_contra fun h => hv (by simp [hs v h]))

theorem finite_preimage (s : Finset Nat.Primes) : {v : FinPlace K | v.resPrime ∈ s}.Finite :=
  -- as in Neutral.LocalBoxes
  s.finite_toSet.preimage' fun p _ =>
    (FinPlace.finite_resPrime K p.val).subset fun _ h => congrArg Subtype.val h

variable (K) in
/-- Finite places over s. -/
def overPrimes (s : Finset Nat.Primes) : Finset (FinPlace K) := (finite_preimage s).toFinset
@[simp] theorem mem_overPrimes {s : Finset Nat.Primes} {v : FinPlace K} :
    v ∈ overPrimes K s ↔ v.resPrime ∈ s := Set.Finite.mem_toFinset _

variable (K) in
theorem sum_overPrimes s (f : Nat.Primes → ℝ) :
    ∑ v ∈ overPrimes K s, v.place.weight * f v.resPrime = ∑ p ∈ s, f p := by
  have hg : support ((s : Set Nat.Primes).indicator f) ⊆ s := Set.support_indicator_subset ..
  have he := (total_resPrime K <| s.finite_toSet.subset hg).eq_sum _
    fun v hv => Set.indicator_of_notMem (mt mem_overPrimes.mpr hv) _
  rw [finsum_eq_sum_of_support_subset _ hg] at he
  refine (Finset.sum_congr rfl fun v hv =>
    congrArg _ (Set.indicator_of_mem (mem_overPrimes.mp hv) _).symm).trans <| he.symm.trans ?_
  exact Finset.sum_congr rfl fun p hp => Set.indicator_of_mem hp _
end OAI.NumberTheory.Beal.Weighted
