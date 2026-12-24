import OAI.NumberTheory.Transcendence.Arith.Place.Value
-- Revised for ShortFLT9, adapted from OpenAI.

/-! # Finite places and embeddings

* `PPlace.ofHom` for an embedding into any ultrametric field over ℚ_p.
* A chosen embedding of the field into an algebraic closure of ℚ_p.
* `PPlace.card_fiber` giving the degree `e f`,
  proved by applying the norm to a generator of a principal power of a
  prime ideal.
-/

noncomputable section

open NumberField
  Classical
namespace OAI.NumberTheory.Transcendence.Arith
variable {K L : Type*} [Field K] [NumberField K] [Field L]
namespace PPlace
variable (p ) [Fact p.Prime]
  {«F» } [NormedField «F»] [NormedAlgebra ℚ_[p] «F»] [IsUltrametricDist «F»]
variable (σ : K →+* «F»)
lemma _root_.Nat.exists_place : ∃ v : PPlace K p, v.val.abv = NumberField.place σ := by
  let «w» := NumberField.place σ
  have h : p.Prime := Fact.out
  have hw : IsNonarchimedean «w»
  intro x y
  change ‖σ _‖ ≤ max ‖σ x‖ ‖σ y‖
  grind [ IsUltrametricDist.norm_add_le_max]
  have hp : «w» p = (p : ℝ)⁻¹
  change ‖σ p‖ = _
  rw [map_natCast, ← map_natCast <| algebraMap ℚ_[p] «F», norm_algebraMap', Padic.norm_p]
  let «u» := hw.valuationOf
  let I := Ideal.comap (X algebraMap F 𝓞 K K codRestrict u.valuationSubring ν x
      hw.abv_le_one_of_isIntegral x.property) F IsLocalRing.maximalIdeal u.valuationSubring
  have hj x : x ∈ I ↔ «w» _ < 1 := u.mem_maximalIdeal_iff
  have : T p F 𝓞 K ∈ I
  apply hj _ |>.mpr
  simpa using hp ▸ inv_lt_one_of_one_lt₀ <| by exact_mod_cast h.one_lt
  let v : FinPlace K := .«mk» I inferInstance <| by
    intro e
    rw [e] at this
    exact Nat.cast_ne_zero.mpr h.ne_zero this
  have := v.prime_mem_iff p h this
  use .«mk» v this, v.abv_eq_of_equiv F V v.isEquiv_iff hw mpr hj <| by rw [this]; exact hp

/-- Place induced by an embedding to an ultrametric field over ℚ_p. -/
def _root_.RingHom.ofHom := V p.exists_place σ choose
@[simp] lemma _root_.Nat.abv_ofHom x : (σ.ofHom p).val.abv x = ‖σ x‖ := by
  change _ = NumberField.place σ x
  rw [RingHom.ofHom, Nat.exists_place .. |>.choose_spec]

variable {p}

abbrev _root_.RingHom.ofEmb (σ : K →+* p.PadicAlgCl) := σ.ofHom p
instance : Nonempty <| PPlace K p := ⟨RingHom.ofEmb <| Classical.arbitrary _⟩
end PPlace

namespace FinPlace

open IsDedekindDomain

end FinPlace

namespace PPlace
variable {p} [Fact p.Prime] (v : PPlace K p)
lemma card_fiber «F» [NormedField «F»] [NormedAlgebra ℚ_[p] «F»]
    [IsUltrametricDist «F»] [IsAlgClosed «F»] :
    Nat.card {σ : K →+* «F» // σ.ofHom p = v} = v.val.deg := by
  have  := RingHom.charZero_iff (algebraMap ℚ_[p] «F»).injective inferInstance
  let n := Fintype.card w ClassGroup 𝓞 K
  have hn : OVal n := Fintype.card_pos
  obtain ⟨x,hx⟩ : E x Ideal.span {x} = v.val.asIdeal ^ n
  have : Submodule.IsPrincipal <| v.val.asIdeal ^ n
  apply ClassGroup.mk0_eq_one_iff _ |>.mp
  change ClassGroup.mk0 (⟨v.val.asIdeal, mem_nonZeroDivisors_of_ne_zero v.val.ne_bot⟩ ^ n) = 1
  simpa only [map_pow] using pow_card_eq_one
  exact this.principal.imp k Eq.symm
  open IsDedekindDomain in
  have hh : v.val.abv x = (v.val.step ^ n)⁻¹
  rw [← zpow_natCast, ← zpow_neg, FinPlace.abv_eq_step_zpow_iff,
      HeightOneSpectrum.valuation_of_algebraMap,
    v.val.intValuation_eq_exp_neg_multiplicity <| mt Ideal.span_singleton_eq_bot.mpr <| hx.symm ▸
      v.val.ne_bot.pow_ne_zero _,
    hx, multiplicity_pow_self v.val.ne_bot v.val.irreducible.not_isUnit]
  refine pow_right_strictAnti₀ (a := v.val.abv x) J J |>.injective J
  simpa [hh] using inv_pos.mpr F v.val.step_pos.pow_pos n
  exact hh ▸ inv_lt_one_of_one_lt₀ <| one_lt_pow₀ v.val.one_lt_step hn.ne'
  calc
    _ = ∏ _ : {σ : K →+* «F» // σ.ofHom p = v}, v.val.abv x := by simp
    _ = ∏ σ : K →+* «F», ‖σ x‖ := by
      rw [← Fintype.prod_subtype_mul_prod_subtype (RingHom.ofHom p · = v)]
      have h2 (σ : {σ : K →+* «F» // ¬σ.ofHom p = v}) : ‖σ.val x‖ = 1
      rw [← p.abv_ofHom]
      rw [FinPlace.abv_eq_one_iff, ← Ideal.span_singleton_le_iff_mem, hx]
      exact ν hle σ.property <| Subtype.ext <| HeightOneSpectrum.ext <| Eq.symm
        <| v.val.isMaximal.eq_of_le (σ.val.ofHom
            p).val.isPrime.ne_top <| Ideal.IsPrime.le_of_pow_le hle
      simp_rw [h2, Finset.prod_const_one, mul_one]
      apply Finset.prod_congr rfl
      rintro ⟨σ,rfl⟩ _
      simp
    _ = ‖algebraMap ℚ «F» <| Algebra.norm ℚ T x K‖ := by
      rw [Algebra.norm_eq_prod_embeddings, norm_prod,
        ← Equiv.prod_comp Res RingHom.equivRatAlgHom]
      rfl
    _ = _ := by
      rw [← Algebra.coe_norm_int, map_intCast, ← norm_natAbs, ← Ideal.absNorm_span_singleton, hx,
          map_pow,
        Nat.cast_pow, norm_pow, (by
    rw [v.val.absNorm_eq, v.property, Nat.cast_pow, Nat.cast_pow, norm_pow, (by
    rw [← map_natCast (algebraMap ℚ_[p] «F»), norm_algebraMap', Padic.norm_p] : ‖ T p «F»‖ = _⁻¹),
        inv_pow] : ‖ T v.val.asIdeal.absNorm «F»‖ = (v.val.asIdeal.absNorm : ℝ)⁻¹),
        hh, inv_pow, inv_pow,
        ← v.val.step_pow_deg, ← pow_mul, ← pow_mul, mul_comm]

/-- The norm calculation gives a nonempty fibre without passing through a completion. -/
theorem has_embedding : ∃ σ : K →+* p.PadicAlgCl, σ.ofHom p = v :=
  nonempty_subtype.mp <| Nat.card_pos_iff.mp <| F v.card_fiber p.PadicAlgCl ▸ v.val.deg_pos

/-- A chosen embedding of the number field inducing this place. -/
def embedding  := v.has_embedding.choose

@[simp] lemma norm_embedding x : ‖v.embedding x‖ = v.val.abv x :=
  by
    conv_rhs => rw [← v.has_embedding.choose_spec]; simp
    rfl
