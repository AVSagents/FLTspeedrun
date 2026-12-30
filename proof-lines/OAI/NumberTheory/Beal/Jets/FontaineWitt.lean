module -- Revised for ShortFLT9, adapted from OpenAI.

/-
This construction uses Jiedong Jiang's implementation of Fontaine's theta map in Mathlib.
-/

public import OAI.NumberTheory.Beal.Jets.FontaineBase
import Mathlib.RingTheory.Perfectoid.FontaineTheta
import Mathlib.RingTheory.WittVector.DiscreteValuationRing
import Mathlib.RingTheory.AdicCompletion.Functoriality
noncomputable section
namespace OAI.NumberTheory.Beal.Jets
namespace WittBuild
open OAI.NumberTheory.Transcendence.Arith.Local
variable (p : Nat.Primes)
local instance : Fact (¬IsUnit (p.val : OC p)) := ⟨mem_maximalIdeal_iff_norm.mpr (norm_p_lt_one
    (↑p) (ℂ_[↑p]))⟩
abbrev B := PreTilt (OC p) p
abbrev W := WittVector p (B p)
local instance : IsDomain (B p) := PreTilt.isDomain _ _ _ valuation_integers _

open Perfection
def seq : B p ≃* Perfection (OC p) p := (quotientMulEquiv p (Ideal.span {(p.val : OC p)})).symm

variable {p}
lemma seq_zero (x : B p) : coeffMonoidHom _ _ 0 (seq p x) = x.untilt :=
  coeff_zero_symm_quotientMulEquiv _
lemma seq_dvd {x y : Perfection (OC p) p}
    (h : ‖coeffMonoidHom _ _ 0 y‖ ≤ ‖coeffMonoidHom _ _ 0 x‖) : x ∣ y := by
  let c := coeffMonoidHom (OC p) p
  have hi i : c i x ∣ c i y := dvd_iff_norm_le.mpr <| le_of_pow_le_pow_left₀
      (pow_ne_zero i p.prop.ne_zero) (norm_nonneg _) <| by rwa
      [← norm_pow, ← norm_pow, coeffMonoidHom_pow_p_pow_self, coeffMonoidHom_pow_p_pow_self]
  choose z hz using hi
  have pow i : c i x ^ (p.val ^ i) = c 0 x := coeffMonoidHom_pow_p_pow_self ..
  by_cases hx : c 0 x = 0
  · exact ⟨1, extMonoid fun i => (by rw [mul_one, hz, (eq_zero_of_pow_eq_zero
      ((pow i).trans hx)), zero_mul])⟩
  refine ⟨⟨z, fun i => ?_⟩, extMonoid (fun i => hz i)⟩
  apply mul_left_cancel₀ (a := c i x) (fun e => hx (by
    rw [← pow i, e, zero_pow (pow_ne_zero _ p.prop.ne_zero)]))
  rw [← hz, ← coeffMonoidHom_pow_p' x i, ← mul_pow, ← hz, coeffMonoidHom_pow_p']

lemma dvd_of_untilt {x y : B p} (h : ‖y.untilt‖ ≤ ‖x.untilt‖) : x ∣ y := by
  simpa using map_dvd (seq p).symm (seq_dvd <| by rwa [seq_zero, seq_zero] : seq p x ∣ seq p y)

lemma surj_untilt (z : OC p) : ∃ x : B p, x.untilt = z := by
  have H (x : OC p) : ∃ y, y ^ p.val = x := (IsAlgClosed.exists_pow_nat_eq (x :
      ℂ_[p]) p.prop.pos).elim fun a ha => ⟨⟨a, show ‖a‖
      ≤ 1 from le_of_pow_le_pow_left₀ p.prop.ne_zero zero_le_one
    (by rw [one_pow, ← norm_pow, ha]; exact x.property)⟩, Subtype.ext ha⟩
  choose f hf using H
  exact ((seq p).surjective (⟨fun i => f^[i] z, fun i => by
    simp_all [Function.iterate_succ_apply']⟩)).elim fun x hx => ⟨x, by rw [← seq_zero, hx]; rfl⟩

variable {R} [CommRing R] (c : R) [IsAdicComplete (Ideal.span {c}) R] (N : Ideal R) in
lemma adic_dvd {x} (hx : x ∈ N) (h : ∀ y ∈ N, ∃ a, ∃ z ∈ N, y - a * x = c * z)
    (y) (hy : y ∈ N) : x ∣ y := by
  let f : R →ₗ[R] N := LinearMap.toSpanSingleton R N ⟨x, hx⟩
  have : IsHausdorff (Ideal.span {c}) N := by
    refine AdicCompletion.of_injective_iff.mp (fun a b hab => N.injective_subtype ?_)
    apply AdicCompletion.of_injective (Ideal.span {c})
    rw [← AdicCompletion.map_of, ← AdicCompletion.map_of, hab]
  have hs : Function.Surjective f := by
    refine surjective_of_mkQ_comp_surjective (I := Ideal.span {c}) fun q => ?_
    obtain ⟨t, rfl⟩ := Submodule.mkQ_surjective _ q
    obtain ⟨a, z, hz, he⟩ := h t t.property
    refine ⟨a, Eq.symm ((Submodule.Quotient.eq _ (y := f a)).mpr ?_)⟩
    rw [show t - f a = c • (⟨z, hz⟩ : N) from Subtype.ext he]
    exact Submodule.smul_mem_smul (Ideal.mem_span_singleton_self _) trivial
  obtain ⟨a, ha⟩ := hs ⟨y, hy⟩
  exact ⟨a, (show y = a * x from congrArg Subtype.val ha.symm).trans (mul_comm ..)⟩

open WittVector
def θ p : W p →+* ℂ_[p] := algebraMap .. |>.comp <| fontaineTheta ..
lemma θ_t (x : B p) : θ p (WittVector.teichmuller p x) = x.untilt :=
  congrArg Subtype.val (fontaineTheta_teichmuller x)
lemma diff x : ‖θ p x - (constantCoeff x).untilt‖ ≤ ‖(p.val : ℂ_[p])‖ := dvd_iff_norm_le.mp (by
    rw [← Ideal.Quotient.eq_zero_iff_dvd, map_sub, mk_fontaineTheta,
      PreTilt.mk_untilt_eq_coeff_zero, constantCoeff_apply, sub_self] : (p.val : OC p) ∣
        fontaineTheta _ p x - (constantCoeff x).untilt)

lemma ker {u : B p} (hu : (u.untilt : ℂ_[p]) = p.val) x (hx : θ p x = 0) :
    p.val - WittVector.teichmuller p u ∣ x := by
  let ξ : W p := p.val - WittVector.teichmuller p u
  have hξ : θ p ξ = 0 := by simp [ξ, θ_t, hu]
  refine adic_dvd (p.val : W p) (RingHom.ker (θ p)) hξ ?_ x hx
  intro y hy
  obtain ⟨a,ha⟩ : u ∣ constantCoeff y := by
    apply dvd_of_untilt
    have := diff y
    simp_all
  obtain ⟨z,hz⟩ : (p.val : W p) ∣ y - -(WittVector.teichmuller p a) * ξ := by
    simp only [← Ideal.mem_span_singleton, ← ker_constantCoeff, RingHom.mem_ker, ξ, map_sub,
        map_mul, map_sub, map_neg, map_natCast, CharP.cast_eq_zero, ha]
    simp [mul_comm]
  refine ⟨_, z, ?_, hz⟩
  have := congrArg (θ p) hz.symm
  rw [map_mul, map_natCast, map_sub, hy, map_mul, hξ, mul_zero, sub_zero] at this
  exact (mul_eq_zero.mp this).resolve_left (norm_ne_zero_iff.mp (Fontaine.normP_pos p).ne')

variable (p)
abbrev φ (s) := iterateFrobeniusEquiv (B p) p s
def Φ (s : ℕ) : W p ≃+* W p :=
  RingEquiv.ofBijective (WittVector.map (φ p s).toRingHom)
    ⟨map_injective _ (φ p s).injective, map_surjective _ (φ p s).surjective⟩

abbrev t : B p →* W p := WittVector.teichmuller p
lemma Φ_t (s) (x) : Φ p s (t p x) = t p (φ p s x) := map_teichmuller p (φ p s).toRingHom x
def flat (x : ℂ_[p]) := if h : ‖x‖ ≤ 1 then (surj_untilt ⟨x,h⟩).choose else 0


def model : Fontaine p where
  A := W p
  θ := θ p
  norm_le x := (fontaineTheta (OC p) p x).property
  unit {x} hx := by
    have h : ‖(constantCoeff x).untilt‖ = 1 := by
      have := Fontaine.norm_sub_of_lt ((diff x).trans_lt ((norm_p_lt_one _ _).trans_eq hx.symm))
      simp_all
    have h₀ : IsUnit (constantCoeff x) := isUnit_iff_dvd_one.mpr
      (dvd_of_untilt (by simp_all))
    exact (mkUnit (A := x) (a := h₀.unit) rfl).isUnit
  T := MonoidHom.mrange (t p)
  T_zero := ⟨0, by simp [t]⟩
  T_dvd := by
    rintro _ _ ⟨x,rfl⟩ ⟨y,rfl⟩ h
    unfold t at h
    rw [θ_t, θ_t] at h
    exact map_dvd (t p) (dvd_of_untilt h)
  bracket x := t p (flat p x)
  bracket_mem _ := ⟨_, rfl⟩
  bracket_spec hx := (θ_t _).trans ((by
    simpa only [flat, dite_eq_left hx] using congrArg Subtype.val (surj_untilt _).choose_spec))
  ker := ker ((by
    simpa only [flat, dite_eq_left ((norm_p_lt_one _ _).le)] using congrArg Subtype.val
        (surj_untilt _).choose_spec))
  frob := Φ p
  frob_mem := by
    rintro s _ ⟨x,rfl⟩
    refine ⟨(φ p s).symm x, (Φ p s).injective ?_⟩
    rw [Φ_t, RingEquiv.apply_symm_apply, RingEquiv.apply_symm_apply]
  frob_teich := by
    rintro s _ ⟨x,rfl⟩
    rw [Φ_t, ← map_pow]
    rfl
  lift m _ _ hp c := by
    have hc : Ideal.span {(p.val : OC p)} ≤ RingHom.ker c := by
      rwa [Ideal.span_singleton_le_iff_mem, RingHom.mem_ker, map_natCast]
    let g := Ideal.Quotient.lift _ c hc
    let j := (g.comp (PreTilt.coeff 0)).comp (φ p m).symm.toRingHom
    refine ⟨WittVector.map j, ?_⟩
    rintro _ ⟨x,rfl⟩
    let y := (φ p m).symm x
    refine ⟨y.untilt, (map_teichmuller p j x).trans (congrArg _ ?_), (θ_t x).trans ?_⟩
    · exact congrArg g (PreTilt.mk_untilt_eq_coeff_zero y).symm
    · exact congrArg Subtype.val (show x.untilt = y.untilt ^ (p.val ^ m) from
        (congrArg PreTilt.untilt ((φ p m).apply_symm_apply x).symm).trans (map_pow _ y _))
  hom_ext hp f g h := eq_of_apply_teichmuller_eq f g hp (fun x => h _ ⟨x,rfl⟩)
end WittBuild

public theorem nonempty_fontaine (p : Nat.Primes) : Nonempty (Fontaine p) := ⟨WittBuild.model p⟩
end OAI.NumberTheory.Beal.Jets
