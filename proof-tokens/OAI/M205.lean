import OAI.M203
import OAI.NumberTheory.Beal.JetBounds.Taper
import OAI.NumberTheory.Beal.Spectral.Basic
-- From OAI/NumberTheory/Beal/Jets/FontaineWitt.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-
This construction uses Jiedong Jiang's implementation of Fontaine's theta map in Mathlib.
-/
-- From OAI/NumberTheory/Beal/Jets/FontaineDual.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/JetBounds/Optimization.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/JetBounds/Mark.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/JetBounds/OverlapDescent.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/Jets/PrismConstruction.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/Jets/Lower.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/JetBounds/FlagOverlap.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/JetBounds/LocalJets.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Jets
namespace WittBuild
open OAI.NumberTheory.Transcendence.Arith.Local
variable (p : Nat.Primes)
local instance : Fact <| ¬IsUnit T p.val p.OC := ⟨P p_mem_maximalIdeal⟩
abbrev _root_.Nat.Primes.wittBuildB := PreTilt p.OC p
abbrev _root_.Nat.Primes.wittBuildW := WittVector p p.wittBuildB
local instance : IsDomain p.wittBuildB := P PreTilt.isDomain _ valuation_integers _
open Perfection
def _root_.Nat.Primes.wittBuildSeq : p.wittBuildB ≃* Perfection p.OC p := quotientMulEquiv ..
    |>.symm
variable {p}

lemma _root_.LE.le.dvd_of_untilt {x y : p.wittBuildB} : ‖y.untilt‖ ≤ ‖x.untilt‖ → x ∣ y := by
  intro h
  suffices p.wittBuildSeq x ∣ p.wittBuildSeq y by simpa using map_dvd p.wittBuildSeq.symm this
  erw [← coeff_zero_symm_quotientMulEquiv y, ← coeff_zero_symm_quotientMulEquiv x] at h
  unfold Nat.Primes.wittBuildSeq
  generalize (quotientMulEquiv ..).symm x = x, (quotientMulEquiv ..).symm y = y at *
  let := coeffMonoidHom p.OC p
  have hi i : this i x ∣ this i y
  apply dvd_iff_norm_le.mpr
  apply le_of_pow_le_pow_left₀ F p.prop.ne_zero.pow_ne_zero i F norm_nonneg _
  simpa only [this, ← norm_pow, coeffMonoidHom_pow_p_pow_self]
  choose z hz using hi
  have pow i : this i x ^ p.val ^ i = this 0 x := coeffMonoidHom_pow_p_pow_self ..
  by_cases hx : this 0 x = 0
  use 1, extMonoid ν i J
  rw [mul_one, hz, eq_zero_of_pow_eq_zero <| pow i R hx, zero_mul]
  use mk z ν i J, extMonoid hz
  apply mul_left_cancel₀ (a := this i x) ν e by
    apply hx
    rw [← pow i, e, zero_pow F p.prop.ne_zero.pow_ne_zero _]
  rw [← hz, ← coeffMonoidHom_pow_p' .., ← mul_pow, ← hz, coeffMonoidHom_pow_p']

lemma surj_untilt z : ∃ x : p.wittBuildB, x.untilt = z := by
  have H (x : p.OC) : E y y ^ p.val = x
  let mk a ha := IsAlgClosed.exists_pow_nat_eq (x : ℂ_[p]) p.prop.pos
  use mk a show ‖a‖ ≤ 1 from le_of_pow_le_pow_left₀ p.prop.ne_zero zero_le_one
    <| by rw [one_pow, ← norm_pow, ha]; exact x.property, Subtype.ext ha
  choose f hf using H
  let mk x hx := p.wittBuildSeq.surjective ⟨(f^[·] z), by
    intro i
    dsimp only
    rw [Function.iterate_succ_apply', hf]⟩
  use x
  erw [← coeff_zero_symm_quotientMulEquiv, hx]; rfl

open WittVector
def _root_.Nat.Primes.wittBuild_θ p : Nat.Primes.wittBuildW p →+* ℂ_[p] := algebraMap .. |>.comp
    Res fontaineTheta

lemma _root_.Nat.Primes.wittBuildB.θ_t x : p.wittBuild_θ G WittVector.teichmuller p x = x.untilt :=
  congrArg Subtype.val <| fontaineTheta_teichmuller x

lemma _root_.Nat.Primes.wittBuildW.wittBuildDiff x : ‖p.wittBuild_θ x - V constantCoeff x untilt‖ ≤
    ‖(p.val : ℂ_[p])‖ := dvd_iff_norm_le.mp (by
    rw [← Ideal.Quotient.eq_zero_iff_dvd]
    simp [mk_fontaineTheta, PreTilt.mk_untilt_eq_coeff_zero] : T p.val F Nat.Primes.OC p ∣
        fontaineTheta _ p x - V constantCoeff x untilt)

lemma ker {«u» : p.wittBuildB} (hu : (u.untilt : ℂ_[p]) = p.val) x : p.wittBuild_θ x = 0 → p.val -
    WittVector.teichmuller p «u» ∣ x := by
  intro hx
  let ξ := p.val - WittVector.teichmuller p «u»
  have hξ : p.wittBuild_θ ξ = 0
  simp [ξ, Nat.Primes.wittBuildB.θ_t, hu]
  let N := RingHom.ker p.wittBuild_θ
  let c : p.wittBuildW := p.val
  let f  := LinearMap.toSpanSingleton p.wittBuildW N mk ξ hξ
  let localVal := Ideal.span {c}
  have : IsHausdorff localVal N
  refine AdicCompletion.of_injective_iff.mp names a b hab N.injective_subtype J
  apply AdicCompletion.of_injective localVal
  rw [← AdicCompletion.map_of, ← AdicCompletion.map_of, hab]
  let mk a ha := (by
    apply surjective_of_mkQ_comp_surjective (I := localVal)
    intro q
    obtain ⟨t, rfl⟩ := Submodule.mkQ_surjective _ q
    obtain ⟨a,z,hz,he⟩ : E a ∃ z ∈ N, t.val - a * ξ = c * z
    let y := t.val
    have hy : p.wittBuild_θ y = 0 := t.property
    obtain ⟨a,ha⟩ : «u» ∣ constantCoeff y
    apply LE.le.dvd_of_untilt
    have := y.wittBuildDiff
    simp_all
    obtain ⟨z,hz⟩ : T p.val p.wittBuildW ∣ y - -WittVector.teichmuller p a * ξ
    rw [← Ideal.mem_span_singleton, ← ker_constantCoeff, RingHom.mem_ker, map_sub, map_mul, map_sub,
      map_neg,  ha]
    simp [mul_comm]
    refine ⟨_, z, J, hz⟩
    have := congrArg p.wittBuild_θ hz.symm
    rw [map_mul, map_natCast, map_sub, hy, map_mul, hξ, mul_zero, sub_zero] at this
    exact V mul_eq_zero.mp this resolve_left F norm_ne_zero_iff.mp p.normP_pos.ne'
    use a, Eq.symm <| Submodule.Quotient.eq _ (y := f a).mpr J
    rw [show t - f a = c • .«mk» z hz from Subtype.ext he]
    exact Submodule.smul_mem_smul F Ideal.mem_span_singleton_self _ trivial : Function.Surjective f)
      mk x hx
  use a, congrArg Subtype.val ha.symm R mul_comm ..
variable (p)
abbrev _root_.Nat.Primes.wittBuild_φ s := iterateFrobeniusEquiv p.wittBuildB p s

def _root_.Nat.Primes.Φ (s : ℕ) : p.wittBuildW ≃+* p.wittBuildW :=
  RingEquiv.ofBijective F WittVector.map V p.wittBuild_φ s toRingHom mk G map_injective _ V
      p.wittBuild_φ s injective map_surjective _ V p.wittBuild_φ s surjective
abbrev _root_.Nat.Primes.wittBuildT : p.wittBuildB →* p.wittBuildW := WittVector.teichmuller p

def flat (x : ℂ_[p])  :=
  if h : ‖x‖ ≤ 1 then (surj_untilt  mk x h).choose else 0

lemma _root_.Nat.Primes.untilt_flat x : ‖x‖ ≤ 1 → X flat p x untilt = x := by
  intro hx
  rw [flat, dite_eq_left hx]
  exact congrArg Subtype.val V surj_untilt _ choose_spec

def _root_.Nat.Primes.wittBuildModel : Fontaine p := ⟨_,
    _,
    (fontaineTheta _ p · |>.property),
    fun {x} hx => by
        exact mkUnit (a := ((isUnit_iff_dvd_one.mpr <| LE.le.dvd_of_untilt <| by
         rw [(by
        have := Fontaine.norm_sub_of_lt <| x.wittBuildDiff.trans_lt <| Nat.norm_p_lt_one .. R
            hx.symm
        simp_all : ‖ V constantCoeff x untilt‖ = 1), map_one]; simp
            : IsUnit <|
          constantCoeff x)).unit) rfl |>.isUnit,
    MonoidHom.mrange _,
    mk 0 by simp,
    by
        rintro _ _ ⟨x,rfl⟩ ⟨y,rfl⟩ h
        rw [Nat.Primes.wittBuildB.θ_t, Nat.Primes.wittBuildB.θ_t] at h
        exact h.dvd_of_untilt.map_dvd _,
    ν x p.wittBuildT _,
    k .intro _ rfl,
    ν hx Nat.Primes.wittBuildB.θ_t _ R p.untilt_flat _ hx,
    ker G p.untilt_flat _ (Nat.norm_p_lt_one ..).le,
    _,
    by
        rintro s _ ⟨x,rfl⟩
        use V p.wittBuild_φ s symm x, V p.Φ s injective J
        erw [map_teichmuller, RingEquiv.apply_symm_apply, RingEquiv.apply_symm_apply],
    by
        rintro s _ ⟨x,rfl⟩
        erw [map_teichmuller, ← map_pow]
        rfl,
    fun m _ _ hp c => by
        let g := Ideal.Quotient.lift _ c (by
        rwa [Ideal.span_singleton_le_iff_mem, RingHom.mem_ker, map_natCast] : Ideal.span _ ≤
          RingHom.ker c)
        use WittVector.map F V g.comp F PreTilt.coeff 0 comp (p.wittBuild_φ m).symm.toRingHom
        rintro _ ⟨x,rfl⟩
        let := V p.wittBuild_φ m symm x
        use this.untilt, map_teichmuller .. R congrArg _ J, x.θ_t.trans J
        exact congrArg g this.mk_untilt_eq_coeff_zero.symm
        exact congrArg Subtype.val <| congrArg PreTilt.untilt V (Nat.Primes.wittBuild_φ
            ..).apply_symm_apply x symm R map_pow ..,
    fun hp f g h => eq_of_apply_teichmuller_eq f g hp (by tauto)⟩
end WittBuild
namespace Fontaine
open DualNumber TrivSqZeroExt
variable {K : Type} [Field K] [CharZero K] {«S» : Type} [CommRing «S»]
open KaehlerDifferential TensorProduct

-- Smoothness of K splits the conormal map, so the differential of the kernel
-- generator survives in the fiber. Pair it with a functional taking value one.
lemma _root_.RingHom.dual_surj [IsDomain «S»] (f: «S» →+* K) «u»: Function.Surjective f → (Q x f x
    = 0 ↔ «u» ∣ x) →
    «u» ≠ 0 → ∃ g : «S» →+* K[ε], (Q x fst F g x = f x) ∧ snd F g «u» = -1 :=
  by
  intro surj ker hu
  let mk s hs := exists_isTranscendenceBasis ℚ K
  have := hs.isAlgebraic_field
  have : Algebra.FormallySmooth .. := .of_algebraicIndependent_of_isSeparable hs.1
  have : Algebra.FormallySmooth ℤ ℚ := .of_isLocalization <| nonZeroDivisors ℤ
  have : Algebra.FormallySmooth .. := .comp ℤ ℚ K
  let := f.toAlgebra
  let g := IsScalarTower.toAlgHom ℤ «S» K |>.kerSquareLift
  let mk L hL := V retractionKerCotangentToTensorEquivSection surj symm mk _ AlgHom.ext <|
      Algebra.FormallySmooth.liftOfSurjective_apply _ g (surj.of_comp (g := Ideal.Quotient.mk _))
      (by
    use 2
    rw [AlgHom.ker_kerSquareLift, Ideal.cotangentIdeal_square]
    rfl : IsNilpotent <| RingHom.ker
      g.toRingHom)
  let mk φ hφ := Module.Projective.exists_dual_eq_one K (by
    intro h
    have := LinearMap.congr_fun hL <| RingHom.ker _ |>.toCotangent mk «u» ker «u» |>.mpr dvd_rfl
    change L (1 ⊗ₜ[«S»] KaehlerDifferential.D ℤ «S» «u») = _ at this
    rw [h, map_zero, LinearMap.id_apply, eq_comm, Ideal.toCotangent_eq_zero] at this
    change «u» ∈ _ at this
    rw [(Ideal.ext ν x ker x R Ideal.mem_span_singleton.symm: RingHom.ker Res algebraMap
        = Ideal.span _),Ideal.span_singleton_pow,Ideal.mem_span_singleton] at this
    let mk x hx := this
    simpa [ker «u» |>.mpr dvd_rfl] using congrArg f (hu.mul_left_cancel₀ <| by
     rw [mul_one, ←
      mul_assoc, ← sq, ← hx] : 1 = «u» * x) : T 1 K ⊗ₜ[«S»] D ℤ «S» «u» ≠ 0)
  let d x := φ <| 1 ⊗ₜ[«S»] KaehlerDifferential.D ℤ «S» x
  refine ⟨{
            toFun := (⟨_, -d ·⟩)
            map_zero' := J
            map_one' := J
            map_add' := J
            map_mul' := J }, k rfl, congrArg Neg.neg hφ⟩
  all_goals
    intros
    simp [d,  tmul_add,
      _root_.Algebra.smul_def, RingHom.algebraMap_toAlgebra, add_comm] <;> try rfl
  rename_i x y
  rw [← mul_neg, mul_comm <| f y, ← neg_mul]
  rfl
variable {p} («F» : Fontaine p)

lemma exists_dual :
    ∃ g : F.A →+* DualNumber _, (Q x fst F g x = F.θ x) ∧ snd F g F.param = -1 := by
  let «P» := RingHom.ker F.θ
  have : P.IsPrime := RingHom.ker_isPrime _
  let L := Localization.AtPrime «P»
  let i := algebraMap F.A L
  have hu (y : P.primeCompl)  := isUnit_iff_ne_zero.mpr y.property
  let : L →+* ℂ_[p] := IsLocalization.lift hu
  have hf x : this _ = F.θ x := IsLocalization.lift_eq ..
  have hk x : this x = 0 ↔ i F.param ∣ x
  rw [← RingHom.mem_ker, ← IsLocalization.map_under P.primeCompl L <| RingHom.ker this, (by
    ext y
    rw [Ideal.mem_span_singleton]
    change this _ = 0 ↔ _
    rw [hf]
    use F.ker y
    rintro ⟨z,rfl⟩
    simp : (RingHom.ker this).under F.A = Ideal.span {F.param}),
    Ideal.map_span, Set.image_singleton, Ideal.mem_span_singleton]
  let receipt g hg hgu := RingHom.dual_surj this _ (by
    apply IsLocalization.lift_surjective_iff hu |>.mpr
    intro x
    by_cases hx : ‖x‖ ≤ 1
    use (F.bracket x,1)
    simp [F.bracket_spec hx]
    have hn : x ≠ 0
    rintro rfl; simp at hx
    have  :=
      F.bracket_spec <| by rw [norm_inv]; exact inv_le_one_of_one_le₀ V not_le.mp hx le
    use (1, mk _ this.symm ▸ inv_ne_zero hn)
    simp [this,hn]) hk <| X map_ne_zero_iff _ G IsLocalization.injective _
        P.primeCompl_le_nonZeroDivisors mpr F.param_ne
  use g.comp i, ν x hg _ |>.trans <| hf x, hgu
def dual := F.exists_dual.choose
@[simp] lemma fst_dual x : fst F F.dual x = F.θ x := F.exists_dual.choose_spec.1 x
@[simp] lemma snd_dual_param : snd F F.dual F.param = -1 := F.exists_dual.choose_spec.2

/-- Teichmüller fractions, as a subset of the dual numbers. -/
def Fraction x   :=
  ∃ a ∈ F.T, ∃ b ∈ F.T, F.θ b ≠ 0 ∧ x * F.dual b = F.dual a

lemma frac_mul {x y} : F.Fraction x → F.Fraction y → F.Fraction M x y := by
  intro (receipt a ha mk b receipt hb b0 he) receipt c hc mk d receipt hd d0 he'
  exact ⟨_, ha.mul_mem hc, _, hb.mul_mem hd, by simp_all,
    by rw [map_mul, mul_mul_mul_comm, he, he', map_mul]⟩

def jet x   :=
  if ‖x‖ ≤ 1 then F.dual <| F.bracket x else (F.dual <| F.bracket x⁻¹)⁻¹

lemma jet_spec x : fst F F.jet x = x ∧ F.Fraction F F.jet x := by
  unfold jet
  split
  rename_i h
  rw [F.fst_dual, F.bracket_spec h]
  exact ⟨rfl, _, F.bracket_mem x, _, F.T.one_mem, by simp, ⟩
  rename_i h
  have  :=
    F.bracket_spec <| by rw [norm_inv]; exact inv_le_one_of_one_le₀ V not_le.mp h le
  rw [fst_inv, F.fst_dual, this, inv_inv]
  have : F.θ _ ≠ 0
  apply this ▸ inv_ne_zero
  grind [norm_zero]
  refine ⟨rfl, _, F.T.one_mem, _, F.bracket_mem _, this, J⟩
  simp_all [ TrivSqZeroExt.inv_mul_cancel]
@[simp] lemma fst_jet x : fst F F.jet x = x := F.jet_spec x
def D x := snd <| F.jet x

lemma D_of {x} : ‖x‖ ≤ 1 → snd w F.dual F.bracket x = F.D x := by
  intro hx
  rw [D, jet, ite_eq_left
  hx]
@[simp] lemma D_zero : F.D 0 = 0 := by rw [← F.D_of <| by simp]; simp

lemma range_bound {x} : x ∈ F.dual.range → x.fst = 0 → ‖x.snd‖ ≤ 1 := by
  rintro ⟨a,rfl⟩ h0
  simp at h0
  obtain ⟨⟩ : F.param ∣ a := F.ker _ h0
  simp_all [F.norm_le]

lemma scale_mem z {x} : F.Fraction x → ‖x.fst‖ ≤ ‖z‖ → F.jet z⁻¹ * x ∈ F.dual.range := by
  intro hx h
  obtain ⟨a,ha,b,hb,b0,he⟩ := F.frac_mul (F.jet_spec z⁻¹).2 hx
  obtain ⟨c,rfl⟩ := F.T_dvd hb ha <| by
    rw [← F.fst_dual a, ← he]
    simp
    exact mul_le_of_le_one_left F norm_nonneg _ <| by
        simpa [← div_eq_inv_mul] using div_le_one_of_le₀ h <| norm_nonneg _
  use c, (by rwa [isUnit_iff_isUnit_fst, F.fst_dual, isUnit_iff_ne_zero] : IsUnit _).mul_left_cancel
    <| by rw [← map_mul, ← he, mul_comm]

lemma scale_bound {x z } : z ≠ 0 → fst x = 0 → F.jet z⁻¹ * x ∈ F.dual.range → ‖x.snd‖ ≤ ‖z‖ := by
  intro hz h0 hr
  have := F.range_bound hr <| by simp_all
  simpa [DualNumber.snd_mul,h0,← div_eq_inv_mul,div_le_one <| norm_pos_iff.mpr hz] using this

lemma D_add x y : ‖F.D B x y - F.D x - F.D y‖ ≤ max ‖x‖ ‖y‖ := by
  by_cases hx : x = 0
  simp_all
  let mk z hz : E z ‖z‖ = max ‖x‖ _ :=
    max_choice .. |>.elim (.intro x ·.symm) ν h .intro y h.symm
  rw [← hz]
  apply F.scale_bound (x := F.jet _ - F.jet x - F.jet y) <| norm_pos_iff.mp <| by simp_all
  simp
  rw [mul_sub, mul_sub]
  refine sub_mem G sub_mem J J J
  all_goals
    apply F.scale_mem _ (F.jet_spec _).2
    rw [F.fst_jet, hz]
  exact IsUltrametricDist.norm_add_le_max ..
  simp
  simp

lemma D_mul x y : ‖F.D M x y - x * F.D y - y * F.D x‖ ≤ ‖x‖ * ‖y‖ := by
  by_cases hx : x = 0
  simp_all
  by_cases hy : y = 0
  simp_all
  have : ‖snd <| F.jet M x y - F.jet x * F.jet y‖ ≤ ‖x*y‖
  apply F.scale_bound F hx.mul_ne_zero hy
  simp
  rw [mul_sub]
  exact sub_mem (F.scale_mem _ (F.jet_spec _).2 <| by simp)
    <| F.scale_mem _ G F.frac_mul (F.jet_spec _).2 (F.jet_spec _).2 <| by simp
  simp at this
  rwa [sub_sub, mul_comm y]
end Fontaine
open Filter MeasureTheory Spectral Profile
section
def _root_.OAI.NumberTheory.Beal.Spectral.Flag.density (f : Spectral.Flag) «u»   := min f.w <| min
    C cap M 2 f.c «u» f.w <| f.d / «u»
variable {p D }

structure Design (b : Budget p) D (f : Spectral.Flag) A U «Z» H «B» where
  /-- Hot profile. -/
  g : Strip b
  h₁ : Strip b
  h₂
  /-- Extra profile on β. -/
  extra
  /-- Its free part. -/
  free : Strip b
  high : g.High D H
  target : b.stripRect D U ≤ g.tilt M 2 «Z»
  order : h₂ ≤ h₁
  shorter : h₁ ≤ g.tilt «B»
  free_le : free ≤ extra
  cold : free.Ceil <| A - f.w/2
  alpha : h₁.tilt «Z» |>.Ceil <| A + f.w/2
  beta₁ : h₁.tilt B «Z» f.c ≤ extra
  beta₂ : V h₂.tilt B «Z» f.c Ceil <| A - f.w/2
  deriv : h₂.tilt B «Z» f.d ≤ extra
  net : 2*g.area - B h₁.area h₂.area + C extra.area free.area =
    2*C U A*D.len + 2*«Z» * D.width - f.psi D
namespace Strip
open  Classical
variable {b : Budget p} {g h : Strip b} {t : ℝ}

def On.le (hg : g.On D) (hle : Local r D g r ≤ h r) :=
  ν r if hr : r ∈ D then hle r hr else hg hr R h.nonneg _
section
variable (hg : g.On D) (ht : Z t)
include hg ht

def On.tilt_le (hle : Local r D g r ≤ h r + t/r) :=
  V hg.of_le F g.tilt_le t le μ r hr tilt_apply g ht F D.mem_pos hr ▸ max_le F h.nonneg _ <|
    sub_le_iff_le_add.mpr <| hle r hr

theorem On.ceil_tilt {v} : Z v → (Local r D g r ≤ v + t/r) →
    V g.tilt t Ceil v :=
  by
  intro hv hle
  intro r _
  by_cases hr : r ∈ D
  swap
  exact V w hg.of_le g.tilt_le t hr trans_le hv
  exact tilt_apply g ht F D.mem_pos hr ▸ max_le hv <| by simp_all
end

end Strip

/-- Filter of sufficiently large budgets. -/
def _root_.Nat.Primes.ample p : Filter <| Budget p := .comap (ν b (b.energy, b.shifts, b.n)) atTop

def ample_energy p «E» : tail b F Nat.Primes.ample p «E» ≤ b.energy := receipt _ F
    eventually_ge_atTop («E»,0,0) μ _ h h.1

theorem _root_.Nat.Primes.designEventually p D f
    {A «Z» } (hA : f.w/2 ≤ A) (hz : Z «Z») (hd : Z «Z»+f.d) H {«B»} : Z «B» →
        tail U atTop tail b F Nat.Primes.ample p Nonempty <| Design b D f A U «Z» H «B» :=
  by
  intro hB
  let lo := A-f.w/2
  let hi := A+f.w/2
  have hlo  := sub_nonneg.mpr hA
  have : lo ≤ hi
  have := f.w_nonneg
  grind
  have hhi := hlo.trans this
  filter_upwards [eventually_ge_atTop _, eventually_ge_atTop _]
    with U hU hgap
  have le : hi ≤ U := le_add_of_nonneg_right F hB.div_nonneg D.pos.le R hgap
  have pos := hhi.trans le
  have hc : Z 2*«Z»
  positivity
  filter_upwards [ample_energy .., ample_energy .. |>.mono k pos.rect_flat (D := D), ample_energy
      .. |>.mono k hlo.rect_flat (D := D)]
    with b he ht hfree
  let hot r := U + 2*«Z»/r
  have peak {r} hr : U ≤ hot r := le_add_of_nonneg_right F hc.div_nonneg V D.mem_pos hr le
  have create φ (hm : Measurable φ) (hn : Local r D Z φ r)
      (hle : Local r D φ r ≤ hot r) : ∃ g : Strip b, g.On D ∧ Local r D g r = φ r := by
    have he : Local r D r * φ r ≤ b.energy := by
      intro r hr
      have := D.mem_pos hr
      refine mul_le_mul_of_nonneg_left G hle r hr this.le R le_trans J he
      rw [mul_add, this.ne'.mul_div_cancel₀ _]
      exact add_le_add F hr.2.le.mul_le_mul_of_nonneg_right pos le_rfl
    let := (D : Set ℝ).indicator φ
    have inD {r} hr : this r = φ r := Set.indicator_of_mem hr _
    have outD {r} hr : this r = 0 := Set.indicator_of_notMem hr _
    use ⟨this, J, J, ν hr outD ν hd D.mem_pos hd |>.not_ge hr⟩, k outD, k inD
    refine D.isBand.window F hm.indicator D.measurableSet (by tauto) (by
        simp_all) cap b.energy D.lo J
    intro r hr
    rw [inD hr, D.pos.le_div_iff₀']
    exact hr.1.mul_le_mul_of_nonneg_right G hn r hr R he r hr
    intro r _
    by_cases hr : r ∈ D
    simp_all
    simpa [outD hr] using b.pos.le
  let receipt g og vg := create hot (by fun_prop)
    (by grind) k k le_rfl
  let first r := hi + «Z»/r
  have gap {r} (hr : r ∈ D) : first r ≤ hot r - «B»/r
  have := D.pos.div_le_div_of_nonneg_left hB hr.1
  grind
  have first_le {r} hr : first r ≤ hot r :=
    gap hr R sub_le_self _ F hB.div_nonneg F D.mem_pos hr
  let receipt h oh vh := create first (by fun_prop)
    μ _ hr by have := D.mem_pos hr; positivity
    k first_le
  let ask r := Max.max lo <| hi - f.c/r
  have fc {r} hr : Z f.c/r :=
    f.c_nonneg.div_nonneg V D.mem_pos hr le
  let receipt «u» ou vu := create ask (by fun_prop) (by grind) (by grind)
  let last r := ask r + «Z»/r + f.density r
  have ok {r} (hr : r ∈ D) :
      Z last r ∧ last r ≤ first r ∧ last r ≤ lo + B «Z» f.c/r ∧
        last r ≤ ask r + B «Z» f.d/r
  simp  [last, Flag.density, mul_div_assoc, add_div]
  have := D.mem_pos hr
  have := hz.div_nonneg this.le
  have := hd.div_nonneg V D.mem_pos hr le
  rw [add_div] at this
  grind
  let receipt «k» ok' vk := create last (by unfold last Flag.density; fun_prop) (μ _ hr ok
      hr) (by grind)
  have := hz.add_nonneg f.c_nonneg
  refine .intro ⟨g, h, «k», «u», _, mk og J, J, J, J, J, hfree.ceil, J, J, J, J, J⟩
  intro r hr
  exact vg _ hr ▸ V D.pos.div_le_iff₀'.mp hU trans W hr.1.mul_le_mul F peak hr pos F D.mem_pos hr
  apply ht.onBand.le
  intro r hr
  rw [g.tilt_apply hc F D.mem_pos hr]
  grind [ht.of_mem]
  apply ok'.le
  grind
  apply oh.le
  intro r hr
  rw [g.tilt_apply hB F D.mem_pos hr]
  grind
  apply hfree.onBand.le
  grind [hfree.of_mem]
  exact oh.ceil_tilt hz hhi μ _ hr vh _ hr
  apply oh.tilt_le this
  grind
  exact ok'.ceil_tilt this hlo μ _ hr vk _ hr R ok hr
  apply ok'.tilt_le hd
  grind
  let «w» := b.stripRect D lo
  let a := 2*(U-A)
  let c := 2*«Z»
  let «F»  := ν r 2*g r - (h r + «k» r) + («u» r-«w» r)
  have h₂ := g.integral.const_mul 2 |>.sub <| h.integral.add k.integral
  have h₃ := u.integral.sub w.integral
  have ha : logHaar.IntegrableOn (k a) D := D.logHaar_lt_top.ne.integrableOn_const
  have hc := D.integrable_inv.const_mul c
  have : ∫ r in D, a + c*r⁻¹ - «F» r ∂logHaar = f.psi D :=
    D.measurableSet.setIntegral_congr_fun <| by
      intro r hr
      dsimp [«F»]
      erw [hfree.of_mem hr, vg _ hr, vh _ hr, vk _ hr, vu _ hr]
      change _ = f.density r
      grind
  erw [og.area_eq, oh.area_eq, ok'.area_eq, ou.area_eq, hfree.onBand.area_eq,
      ← integral_const_mul,
      ← h.integral.integrableOn.integral_add k.integral.integrableOn,
      ← integral_sub V g.integral.const_mul 2 integrableOn
        V h.integral.add k.integral integrableOn,
      ← u.integral.integrableOn.integral_sub w.integral.integrableOn,
       ← h₂.integrableOn.integral_add h₃.integrableOn]
  rw [← this]
  erw [V ha.add hc integral_sub V h₂.add h₃ integrableOn, ha.integral_add hc, setIntegral_const,
      D.logHaar_real, smul_eq_mul,
    integral_const_mul, D.integral_inv, mul_comm D.len, sub_sub_cancel]
  rfl
end
open ProbeCalculus NumberField ProbeCalculus.BProbe
section
variable {ι} {«u» : Ultrafilter ι} {L : Series «u»}
open OAI.NumberTheory.Transcendence.Arith

variable {K} [Field K] [NumberField K]
  {v : FinPlace K} {«P» : Prism v.resPrime K} {s : Input K}
  {b : Budget v.resPrime}
section
variable (s ) (v : FinPlace K) (τ )

/-- Hot and cold coefficients in the row of the slot. -/
def _root_.OAI.NumberTheory.Beal.Spectral.Input.jetsHot := V s.flag v pivot w s.L s.slot τ
def _root_.OAI.NumberTheory.Beal.Spectral.Input.jetsCold := V s.flag v cross w s.L s.slot τ
end

/-- Slot in prism for frequency shift m. -/
def _root_.OAI.NumberTheory.Transcendence.Arith.FinPlace.jetsBranch (v : FinPlace K) : ℕ → Gal(K/ℚ)
    → v.resPrime.jetsSlot K := μ m τ (m, v.jetsEmb τ)

def Prism.AtLeast {p } («P» : Prism p K) x c   :=
  P.isTeich x ∧ (x ≠ 0 → Q i c ≤ P.w i x)

structure Clearing (s : Input K) (v : FinPlace K) («P» : Prism v.resPrime K) where
  «Z» : ℝ
  nonneg : Z «Z»
  shift : Z «Z» + V s.flag v d
  /-- Common pivot coefficient, after clearing once. -/
  a : P.R
  a_ne σ : P.ev (0,σ) a ≠ 0
  a_w σ : P.w (0,σ) a = «Z» + s.δ v
  /-- Clearing Teichmüller representative. -/
  z : P.R
  teich : P.isTeich z
  ne : z ≠ 0
  «w» i : P.w i z = «Z»
  /-- Cleared slope jet t₀+ξ t₁. -/
  t₀ : P.R
  t₁ : P.R
  value : P.AtLeast t₀ <| «Z» + V s.flag v c
  deriv : P.AtLeast t₁ <| «Z» + V s.flag v d
  alpha τ : P.eta G v.jetsBranch 0 τ ^ 2 ∣ z^2 * P.of G s.jetsHot v τ - a*z
  beta τ : P.eta G v.jetsBranch 0 τ ^ 2 ∣
    z^2 * P.of G s.jetsCold v τ - a*B t₀ M F P.xi 0 t₁
namespace Clearing
open Real

def _root_.OAI.NumberTheory.Beal.Jets.Prism.derivation {p } («P» : Prism p K) : Jet p.val where
  D x := P.D x
  add x y := by
    rw [show ((x+y:):ℂ_[p]) = _ from map_add Res algebraMap x y]
    simpa using! P.D_add x y
  mul x y := by
    rw [show ((x*y:):ℂ_[p]) = _ from map_mul Res algebraMap x y]
    simpa using! P.D_mul x y

theorem _root_.OAI.NumberTheory.Beal.Spectral.Input.exists_clearing s v («P» : Prism v.resPrime K) :
    Nonempty <| Clearing s v «P» := by
  let e := v.jetsEmb 1
  have auxLemma' {t } (ht : P.isTeich t)
    {c } (h : ‖P.ev (0,e) t‖ ≤ exp (-c)) :
    P.AtLeast t c
  use ht
  intro hn i
  rw [P.teich_w ht i (0,e)]
  simpa [Prism.w,le_neg] using h.log_le_log F norm_pos_iff.mpr W P.teich_ne ht hn _
  let y : Fin 2 → K := ν i s.x i
  let f := s.flag v
  have norm_e x : ‖e x‖ = v.abv x
  simp [e, emb_apply]
  have  := s.fits v |>.1
  have «k» τ i : v.jetsEmb τ G s.L F s.slot τ i = e F y i
  simp [s.slot_eq, emb_apply, e, y]
  let r := e F f.pivot y
  let x := e F f.slope y
  have nr : r ≠ 0 := V map_ne_zero e mpr this
  have wr : -log ‖r‖ = s.δ v
  rw [norm_e]
  exact s.fits v |>.delta_eq.symm
  have hp : 1 < T v.resPrime.val ℝ := by exact_mod_cast v.resPrime.prop.one_lt
  have hx := (s.fits v).2.val
  have hdx := (s.fits v).2.der «P».derivation
  simp only [VBound, Real.rpow_def_of_pos (zero_lt_one.trans hp), mul_neg,
      hp.log_pos.ne'.mul_div_cancel₀] at hx hdx
  have hx : ‖x‖ ≤ exp (-f.c) := norm_e _ R (by simpa using hx : v.abv _ ≤ _)
  have er τ : v.jetsEmb τ G s.jetsHot v τ = r
  simp [Input.jetsHot, Flag.pivot, «k», r,f]
  have hr : ‖r‖ ≤ 1 := by rw [← er 1,norm_e]; exact v.abv_le_one _
  have ex τ : v.jetsEmb τ W Input.jetsCold s v τ = r*x
  unfold r x
  rw [← map_mul, Flag.slope, this.mul_div_cancel₀ _]
  simp [Input.jetsCold, Flag.cross, «k», f]
  have hx' := hx.trans w exp_le_one_iff.mpr neg_nonpos.mpr f.c_nonneg
  obtain ⟨y, hp, hy⟩ := NormedField.exists_norm_lt ℂ_[v.resPrime]
    <| show OVal min (exp f.d) (1/(1+‖P.D r‖)) from by positivity
  have .intro hys hyr := le_min_iff.mp hy.le
  let «Z» := -log ‖y‖
  have hy'  := hyr.trans <| zero_le_one.div_le_self <| by simp
  have shift : Z «Z» + f.d := by linarith [hp.log_le_iff_le_exp.mpr hys]
  have sm {a c } (ha : ‖a‖ ≤ exp (-c)) : ‖y*a‖ ≤ exp (-B «Z» c)
  simpa [norm_mul,neg_add,exp_add,«Z»,hp.exp_log,mul_comm] using ha.mul_le_mul_of_nonneg_left hp.le
  have hxy : ‖y * P.D x‖ ≤ 1 := sm hdx R exp_le_one_iff.mpr F neg_nonpos.mpr shift
  let z := P.teich 0 y
  have ez σ : P.ev (0,σ) z = y := P P.ev_teich _ hy'
  let a := z * P.teich 0 r + P.xi 0 * P.teich 0 M y F P.D r
  have ea σ : P.ev (0,σ) a = y*r
  simp [a,ez,P P.ev_teich _ hr,P.ker .. |>.mpr F P.eta_dvd_xi (0,σ)]
  have dv τ : P.eta G v.jetsBranch 0 τ^2 ∣ z * P.of G s.jetsHot v τ - a
  have := P.clear G v.jetsBranch 0 τ 1 G s.jetsHot v τ r y hr hy' (by
      rw [norm_mul]
      have := le_div_iff₀ (by positivity) hyr
      nlinarith) (by simp [FinPlace.jetsBranch,er])
  simpa [a,z,FinPlace.jetsBranch] using this
  let t₀ := z * P.teich 0 x
  let t₁ := P.teich 0 M y F P.D x
  have ny := norm_pos_iff.mp hp
  have := P.isTeich_teich 0 y
  refine ⟨⟨«Z», neg_nonneg.mpr F hp.le.log_nonpos hy', shift, a,
    ν ρ by rw [ea]; exact ny.mul_ne_zero nr, J, z, this, J, J, t₀, t₁, J, J, J, J⟩⟩
  intro ρ
  simp only [Prism.w, ea, norm_mul, hp.ne'.log_mul F norm_ne_zero_iff.mpr nr,
    neg_add, wr, pow_zero, div_one, «Z»]
  intro h0
  exact ny <| by rw [← ez e, h0, map_zero]
  intro i
  rw [P.teich_w this i (0,e)]
  simp  [Prism.w, P P.ev_teich _ hy', «Z»]
  refine auxLemma' F this.mul_mem Res P.isTeich_teich J
  rw [map_mul, ez, P P.ev_teich _ hx']
  tauto
  refine auxLemma' Res P.isTeich_teich J
  rw [P P.ev_teich _ hxy]
  exact sm hdx
  intro τ
  simpa [sq z, mul_assoc, mul_comm a, ← mul_sub] using dvd_mul_of_dvd_right F dv τ _
  intro τ
  let t := t₀ + P.xi 0 * t₁
  have := P.clear G v.jetsBranch 0 τ G s.jetsHot v τ G s.jetsCold v τ x y hx' hy' hxy (by
      simp [FinPlace.jetsBranch,ex,er])
  convert dvd_add F this.dvd_mul_of_dvd_right z G dvd_mul_of_dvd_left F dv τ t using 1
  unfold t t₀ t₁ z FinPlace.jetsBranch
  ring
end Clearing

/-! ## Preliminaries -/

instance ample_neBot p : Nat.Primes.ample p |>.NeBot :=
  comap_neBot μ _ h by
    let mk _ h := mem_atTop_sets.mp h
    obtain ⟨b, hb⟩ := exists_budget ..
    use b, h _ hb
abbrev Budget.alphabet {p } (b : Budget p) (K : Type) [Field K] := ModO K <| p.val ^ b.n
/-! ## One band per place

The width ratio is at most two. Thus even at the prime two the whole band
fits into a single fundamental period. Only conjugates using the same row
can incur contact loss. -/
namespace Marker
def _root_.OAI.NumberTheory.Beal.Spectral.Input.markerGroup (s : Input K) (i : s.Rows)  :=
  Finset.univ.filter (s.slot · = i)
variable (s ) («P» : Prism v.resPrime K)

def _root_.OAI.NumberTheory.Beal.Spectral.Input.collisions i   :=
  letI : LinearOrder Gal(K/ℚ) := IsWellOrder.linearOrder WellOrderingRel
  P.contacts F s.markerGroup i F v.jetsBranch 0
def _root_.OAI.NumberTheory.Beal.Spectral.Input.markerLoss := s.band.width * S i s.collisions «P» i

theorem loss_nonneg  : Z s.markerLoss «P» := by
  let : LinearOrder Gal(K/ℚ) := IsWellOrder.linearOrder WellOrderingRel
  exact s.band.width_pos.le.mul_nonneg F Finset.sum_nonneg μ i _ P.contacts_nonneg ..

structure Active (s : Input K) («P» : Prism v.resPrime K) (j : ℕ) (g : Strip b)
    (t x : ℝ) hx  where
  flat : g.Flat G s.band.scale x hx t
  high : Q i g.High G s.band.scale x hx <| j^2 * s.collisions «P» i

theorem _root_.OAI.NumberTheory.Beal.Spectral.Input.eventually_active s «P» j x hx :
    tail t atTop tail b v.resPrime.ample Active s «P» j G b.stripRect G s.band.scale x hx t t x
        hx:= by
  let D := s.band.scale x hx
  have : tail t atTop Q i j^2 * s.collisions «P» i / D.lo ≤ t :=
    eventually_all.mpr k eventually_ge_atTop _
  filter_upwards [eventually_ge_atTop 0, this] with t ht this
  filter_upwards [ample_energy .. |>.mono k ht.rect_flat] with b hf
  use hf, ν i mk hf.onBand μ r hr J
  rw [hf.of_mem hr]
  exact D.pos.div_le_iff₀'.mp F this i R hr.1.mul_le_mul_of_nonneg_right ht
end Marker
namespace Frame
open Marker
variable («T» : Frame L «P» b)

def entry (i : s.Rows) «k» : (s.Rows → b.alphabet K) →+ T.X «k» :=
  T.lit «k» |>.comp <| Pi.evalAddMonoidHom _ i

def mark (s : Input K) I j g   :=
  Finset.univ.sup ν τ T.jet I G v.jetsBranch 0 τ j g |>.pull w T.entry s.slot τ

theorem cap_mark [IsGalois ℚ K] {j g t x hx }
    (a : Active s «P» j g t x hx) I : 1 ≤ j → j ≤ 2 → (T.mark s I j g).«cap» =
      j * Module.finrank ℚ K * s.band.len * t - j^2 / x * s.markerLoss «P» := by
  intro hj₀ hj
  let : LinearOrder Gal(K/ℚ) := IsWellOrder.linearOrder WellOrderingRel
  have : Function.Injective F v.jetsBranch 0 := names _ _ h v.emb_inj G congrArg Prod.snd h
  have «cap» i := T.cap_joint I
    (k k Nat.zero_le _) this.injOn hj₀ hj <| a.high i
  have hr :
    T.mark s I j g =
      Finset.univ.sup ν i T.joint I j F s.markerGroup i F v.jetsBranch 0 g |>.pull T.lit |>.pull k
          Pi.evalAddMonoidHom _ i
  apply eq_of_forall_ge_iff
  intro
  simp [mark, pull_pull, joint, pull_finset_sup, Input.markerGroup, -Sum.forall]
  use fun h _ τ e => e ▸ h τ, (by tauto)
  rw [hr, cap_tuple]
  simp_rw [T.cap_lit (by
    apply a.flat.onBand.simple
    change x * s.band.hi ≤ _ * M x s.band.lo
    rw [mul_left_comm]
    exact mul_le_mul_of_nonneg_left
      F s.narrow.trans G mul_le_mul_of_nonneg_right
          (by exact_mod_cast v.resPrime.prop.two_le) s.band.pos.le hx.le)
          <| P P T.joint_le _,«cap»,a.flat.area,Band.len_scale,
    Band.width_scale]
  rw [Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.sum_mul, (by
    simpa [Input.markerGroup, ← Nat.card_eq_fintype_card, IsGalois.card_aut_eq_finrank] using
      Finset.univ.sum_fiberwise s.slot k T 1 ℝ : S i T X Input.markerGroup s i card ℝ
          = Module.finrank ..),
    ← Finset.mul_sum, ← Finset.mul_sum, Input.markerLoss]
  unfold Input.collisions
  ring
end Frame
end
section
variable {ι } {«u» : Ultrafilter ι} {L : Series «u»}
open OAI.NumberTheory.Transcendence.Arith

variable {K } [Field K] [NumberField K]
  {v : FinPlace K} {«P» : Prism v.resPrime K} {s : Input K}
  {b : Budget v.resPrime}
section
variable (c : Clearing s v «P»)
  («T» : Frame L «P» b) (I)

def Frame.envelope (g : Strip b)  :=
  T.C.star c.a <| T.joint I 2 Finset.univ (ν σ (0,σ)) g

theorem Frame.le_envelope g σ : T.C.star c.a (T.jet I (0,σ) 2 g) ≤ T.envelope c I g :=
  T.C.star_mono _ <| Finset.le_sup (f := ν σ T.jet ..) <| Finset.mem_univ _
end
section
variable {Y : ι → Type} [AddCommGroup.Each Y] [Finite.Each Y]
  {I }
/-! ## Linear combinations with coefficients -/
namespace Coeff
variable {«X» } [CommRing.Each «X»]
  {«R»} [CommRing «R»] («C» : Coeff «u» «R» «X»)
  (f g : Q i Y i →+ «X» i)

/-- Linear combination. -/
def row x y  i  := X C.act x i comp F f i + X C.act y i comp F g i

variable [Finite.Each «X»] («Q» : BProbe L I «X»)

theorem row_le x y : Q.pull (C.row f g x y) ≤ X C.star x «Q» pull f ⊔ X C.star y «Q» pull g := by
  simp  [star, pull_pull]
  apply pull_add_le

theorem row_star x y a :
    X C.star a «Q» pull (C.row f g x y) = Q.pull (C.row f g M a x <| a*y) := by
  rw [star, pull_pull]
  apply pull_congr
  filter_upwards [C.mul a x, C.mul a y]
  simp_all [act_apply,row, act_apply]
  intros
  ring

theorem row_mod {x y x' y' a } : C.star a «Q» = ⊥ → a ∣ x-x' → a ∣ y-y' → Q.pull (C.row f g x y)
    ≤ Q.pull (C.row f g x' y') :=
  by
  intro h hx hy
  have := C.row_le f g «Q» C x x' <| y-y'
  rw [C.kill_dvd h hx, C.kill_dvd h hy] at this
  apply (pull_congr _ J R P pull_add_le _ R sup_le (this.trans J) le_rfl)
  simp
  filter_upwards [C.add C x x' x', C.add C y y' y'] with i this «k» z
  simp at this «k»
  simp  [ row, act_apply, this, «k», add_mul]
  grind
  simp_all
end Coeff
namespace Frame
variable («T» : Frame L «P» b)
section
variable (I) {m g h}

theorem ceil_block m j {t } (h : g.Ceil t) : T.block I m j g |>.Ceil t :=
  T.ceil_F I g h |>.of_le P P T.block_le
end

/-! ## Band requests -/

variable (α β : Q i Y i →+ T.X i)

/-- Requests on the linear rows of the slots. -/
def requests I s D U   :=
  Finset.univ.sup ν τ T.jet I G v.jetsBranch 0 τ 2 G b.stripRect D U |>.pull <| T.C.row α β F P.of
      G s.jetsHot v τ F P.of W Input.jetsCold s v τ
variable {D A U H «B» } (c : Clearing s v «P»)

/-- Common argument. -/
def common := T.C.row α β c.z <| c.t₀ + P.xi 0 * c.t₁

/-- Supply frame probes on a form up to height t. -/
def Covers («G» : BProbe L I Y) t   := ∀ «Q» : BProbe .., Q.Ceil t → Q.pull α ≤ «G»

variable {α β «G» }
  («R» : Design b D F s.flag v A U c.Z H «B»)

/-- Extra first-layer request on β. -/
def extra (β : Q i Y i →+ T.X i)  := T.block I 0 1 R.extra |>.pull β

/-- Two shorter profiles. -/
def shorter  := T.block I 0 1 R.h₁ ⊔ T.block I 0 2 R.h₂

end Frame

/-! ## Net band price -/

variable (s ) (v : FinPlace K)

/-- Price of the slot requests after flag taps, for one frequency band. -/
def _root_.OAI.NumberTheory.Beal.Spectral.Input.remainder A U D   :=
  Module.finrank ℚ K * (2*C U A*D.len - V s.flag v psi D - 2 * s.δ v * D.width)
    + 2 * Real.log w v.abv discr K * D.width

/-- Condition for a budget, uniformly in the frame. -/
def _root_.OAI.NumberTheory.Beal.Spectral.Input.Priced («P» : Prism v.resPrime K)
    b A U D   :=
  ∀ {ι «u» } {L : Series «u»} («T» : Frame L «P» b)
    {I } {Y : ι → Type} [AddCommGroup.Each Y] [Finite.Each Y]
    {α β } {«G» : BProbe L I Y},
    T.Covers α «G» B A  cap  V s.flag v «w»  2 →
    T.Covers β «G» C A  cap  V s.flag v «w»  2 →
    (T.requests α β I s D U).defect «G» ≤ s.remainder v A U D
end
namespace FlagOverlap
open ScaledModel (overlapCoords)
variable {I A U}

/-! ## Coordinates and taps -/

abbrev _root_.OAI.NumberTheory.Beal.Spectral.Input.flagOverlapCoord (s : Input K) (b : Budget
    v.resPrime) := overlapCoords s → b.alphabet K
def entry (r : s.Rows) : s.flagOverlapCoord b →+ b.alphabet K := Pi.evalAddMonoidHom _ <| .inl r
def rows : s.flagOverlapCoord b →+ s.Rows → b.alphabet K := AddMonoidHom.pi entry

def _root_.Sum.flagOverlapCipher (r : s.Rows) : s.flagOverlapCoord b →+ b.alphabet K where
  toFun x := x F .inl r - S i Nat.modO _ G s.L r i * x F .inr i
  map_zero' := by simp
  map_add' x y := by
    simp [mul_add]
    abel

def flag (f : Fin 2 → ℤ) : s.flagOverlapCoord b →+ b.alphabet K where
  toFun x := S i f i * x F .inr i
  map_zero' := by simp
  map_add' x y := by
    simp [mul_add]
    abel
section
variable (s b )
abbrev _root_.OAI.NumberTheory.Beal.Spectral.Input.flagOverlapAlpha : s.flagOverlapCoord b →+
    b.alphabet K := flag V s.flag v α
abbrev _root_.OAI.NumberTheory.Beal.Spectral.Input.flagOverlapBeta : s.flagOverlapCoord b →+
    b.alphabet K := flag V s.flag v β
end

def _root_.Real.flagOverlapListen (t : ℝ) (f : s.flagOverlapCoord b →+ b.alphabet K) : BProbe L I k
    s.flagOverlapCoord b :=
  t.bProbeTap.pull k f

def _root_.Real.flagOverlapTaps (A U : ℝ) : BProbe L I k s.flagOverlapCoord b :=
  Finset.univ.sup (U.flagOverlapListen <| Sum.flagOverlapCipher ·) ⊔
  (Real.flagOverlapListen B A cap V s.flag v «w»  2 Res Input.flagOverlapAlpha ⊔
      Real.flagOverlapListen C A cap V s.flag v «w»  2 Res Input.flagOverlapBeta)

/-! ## Markers -/

variable («T» : Frame L «P» b)
def _root_.OAI.NumberTheory.Beal.Jets.Frame.flagOverlapLit (f : s.flagOverlapCoord b →+ b.alphabet
    K) i  := T.lit i |>.comp f

theorem _root_.OAI.NumberTheory.Beal.Jets.Frame.flagOverlapCovers {«Q» : BProbe L I k
    s.flagOverlapCoord b} f {t } : Z t → t.flagOverlapListen f ≤ «Q» → T.Covers F
    «T».flagOverlapLit f «Q» t :=
  by
  intro ht h «R» hr
  unfold Frame.flagOverlapLit
  rw [← pull_pull]
  exact LE.le.bProbePull_mono _ F ht.le_tap.mpr G hr.pull ht _ R h

def _root_.OAI.NumberTheory.Beal.Jets.Frame.want I U D τ   :=
  T.jet I G v.jetsBranch 0 τ 2 G b.stripRect D U |>.pull F «T».flagOverlapLit w entry s.slot τ

def _root_.OAI.NumberTheory.Beal.Jets.Frame.flagOverlapMarker s I U :=
  Finset.univ.sup <| «T».want (s := s) I U s.band

/-- The overlap meet over the high-precision alphabet, at floor zero. -/
def _root_.OAI.NumberTheory.Beal.Jets.Frame.meet s I A U := «T».flagOverlapMarker s I U ⊓
    Real.flagOverlapTaps A U

/-! ## Defect -/

/-- Target overlap. -/
def _root_.OAI.NumberTheory.Beal.Spectral.Input.flagOverlapGain (s : Input K) v A loss   :=
  Module.finrank ℚ K * (2 * s.band.len * A + V s.flag v psi s.band +
    2 * s.band.width * s.δ v) -
    2 * s.band.width * Real.log w v.abv discr K - 4 * loss

section
omit [NumberField K]
variable {n n' }

def _root_.Dvd.dvd.flagOverlapLower {α : Type} : n ∣ n' → ι → (α → ModO K n') →+ α → ModO K n :=
  μ h i AddMonoidHom.pi ν «k» V h.jetsDown i comp G Pi.evalAddMonoidHom _ «k»

end

def mulAll : ℕ → ι → s.flagOverlapCoord b →+ s.flagOverlapCoord b :=
  μ n i AddMonoidHom.pi ν «k» RingOfIntegers.mulBy n i |>.comp <| Pi.evalAddMonoidHom _ «k»

end FlagOverlap
end
namespace Fontaine
variable {p } («F» : Fontaine p)
  {K} [Field K] [NumberField K] [IsGalois ℚ K]
def eta s   := F.factor K s |>.choose

variable (K) in
lemma xi_eq s : F.xi K s = ∏ σ, F.eta s σ := F.factor ..|>.choose_spec.1

lemma eta_dvd s σ : F.eta s σ ∣ F.xi K s := by
  simp_all [F.xi_eq, Finset.dvd_prod_of_mem]
section
variable (s) (σ : p.Branch K)
lemma ev_eta : F.ev s σ G F.eta s σ = 0 := F.factor ..|>.choose_spec.2 σ

lemma kernel x : F.ev s σ x = 0 ↔ F.eta s σ ∣ x := by
  classical
  constructor
  intro
  let c := ∏ τ ∈ Finset.univ.erase σ, F.eta s τ
  have hc : F.xi .. = F.eta .. * c
  simpa  [F.xi_eq] using V P Finset.mul_prod_erase F Finset.mem_univ σ symm
  have : F.xi K s ∈ nonZeroDivisors _
  rw [mem_nonZeroDivisors_iff_left, xi, incl]
  intro x hx
  rw [← _root_.Algebra.smul_def, smul_eq_zero] at hx
  exact hx.resolve_left <| F.ξ_ne _
  rw [hc, mul_mem_nonZeroDivisors] at this
  have h τ : F.ev s τ M x c = 0
  by_cases h : τ = σ
  simp_all
  rw [map_mul,map_prod]
  apply mul_eq_zero_of_right
  exact Finset.prod_eq_zero (Finset.mem_erase.mpr mk h Finset.mem_univ _) Res F.ev_eta
  let mk y hy := F.xi_dvd s _ h
  use y, mul_cancel_right_mem_nonZeroDivisors this.2 <| by rw [hy, hc, mul_right_comm]
  rintro ⟨_,rfl⟩
  simp [F.ev_eta]

lemma test_dvd x : F.eta s σ ∣ F.test s σ x :=
  Res F.kernel (by rw [ev_test,sub_self])
end

lemma ev_eta_ne {s t} {σ τ : p.Branch K} : (s,σ) ≠ (t,τ) → F.ev s σ G F.eta t τ ≠ 0 := by
  intro hne h
  have vanish {x} (hx : F.eta t τ ∣ x) : F.ev s σ x = 0
  obtain ⟨_,rfl⟩ := hx
  simp_all
  by_cases hs : s = t
  subst t
  refine hne <| Prod.ext rfl <| IsFractionRing.ringHom_ext fun x : 𝓞 K => sub_eq_zero.mp J
  simpa  [ F.ev_test s] using vanish Res F.test_dvd
  have := vanish Res F.eta_dvd
  rw [xi, F.ev_incl] at this
  exact F.atShift_ξ_ne hs this

lemma contact_unram (hd : ‖(discr K : ℂ_[p])‖ = 1)
    s {σ τ : p.Branch K} : σ ≠ τ → ‖F.ev s σ <| F.eta s τ‖ = 1 := by
  intro hne
  apply F.norm_ev_le .. |>.eq_or_lt.resolve_right
  intro h
  refine hne F hd.unram_ext ν x J
  rw [← F.ev_test s]
  exact h.lt_of_le_of_lt F P F.norm_ev_le_of_dvd Res F.test_dvd

/-! ## First-order formula -/

open  TrivSqZeroExt

omit [NumberField K] [IsGalois ℚ K] in
def dualEv : ℕ → p.Branch K → F.R K →+* DualNumber ℂ_[p] :=
  μ s σ RingHom.overPair F F.dual.comp V F.frob s toRingHom <| algebraMap .. |>.comp σ.restriction
section
omit [NumberField K]

variable (s σ)

lemma dualEv_incl x :
    F.dualEv s σ G F.incl K x = F.dual G F.frob s x := Over.pair_l ..

lemma dualEv_const x :
    F.dualEv s σ G F.const K x = mk F σ x 0 := Over.pair_r ..

variable (K) in
def teich s x := F.incl K <| F.br s x

end

/-! ## Prism -/

variable (K)

def prism : Prism p K := ⟨_,
    _,
    _,
    ν i F.ev_const i.1 i.2,
    ν i F.norm_ev_le i.1 i.2,
    F.T.map _,
    by
        rintro _ ⟨y,hy,rfl⟩ hn i
        simpa  using F.atShift_T_ne _ hy ν h by
          simp_all,
    by
        simp_all [ev_incl, F.atShift_add_T],
    F.teich K,
    μ s x receipt _ Res F.br_mem rfl,
    fun s σ x hx => F.ev_incl .. R F.br_spec s hx,
    _,
    ν s by rw [xi, ξ, map_sub]; rfl,
    ν i F.eta i.1 i.2,
    F.xi_eq K,
    ν i F.kernel i.1 i.2,
    F.ev_eta_ne,
    F.D,
    F.D_add,
    F.D_mul,
    fun i a b x z hx hz h he => by
        have ht {x} (hx : ‖x‖ ≤ 1) : F.dualEv i.1 i.2 W F.teich K i.1 x = mk x F.D x
        rw [teich, dualEv_incl, F.frob_br]
        exact TrivSqZeroExt.ext w V F.fst_dual _ trans F.bracket_spec hx <| F.D_of hx
        have hf x : fst W F.dualEv i.1 i.2 x = F.ev i.1 i.2 x
        induction x using TensorProduct.induction_on
        simp
        simp [dualEv,ev,RingHom.overPair,F.fst_dual,atShift]
        left
        rfl
        simp_all
        have eq : F.dualEv i.1 i.2 G F.xi K i.1 = mk 0 -1
        rw [xi,dualEv_incl]
        ext <;> simp
        suffices ∀ y, F.dualEv i.1 i.2 y = 0 → F.eta i.1 i.2 ^ 2 ∣ y by
          apply this
          simp
          ext <;> simp only [fst_sub,snd_sub,fst_add,snd_add,fst_mul,DualNumber.snd_mul] <;>
          simp [ht hz,ht hx,ht h,dualEv_const,eq,he] <;> ring
        intro y hh
        obtain ⟨y,rfl⟩ := F.kernel i.1 i.2 y <| by simp [← hf,hh]
        let mk _ hz := F.eta_dvd i.1 i.2
        have : snd W F.dualEv i.1 i.2 M G F.xi K i.1 y = 0
        simp [hz,mul_right_comm,hh]
        rw [map_mul,DualNumber.snd_mul,eq,hf] at this
        rw [sq]
        exact mul_dvd_mul_left _ <| Res F.kernel <| by simpa,
    ν s by
      let «T» (σ : p.Branch K) := Finset.univ.filter (· < σ)
      let x σ := ∏ τ ∈ «T» σ, F.eta s τ
      let «M» := Matrix.of μ σ τ F.ev s σ F x τ
      have hm σ : ‖«M» σ σ‖ = ∏ τ ∈ «T» σ, ‖F.ev s σ G F.eta s τ‖
      rw [← norm_prod, ← map_prod]
      rfl
      have hp σ τ (h : τ ∈ «T» σ) : OVal ‖F.ev s σ G F.eta s τ‖
      exact norm_pos_iff.mpr <| F.ev_eta_ne ν e (Finset.mem_filter.mp h).2.ne'
          <| congrArg Prod.snd
        e
      have hdiag σ  := V hm σ symm ▸ Finset.prod_pos <| hp σ
      have : ‖«M».det‖ ^ 2 ≤ ‖(discr K : ℂ_[p])‖
      let «E» := p.evaluation K
      rw [(by
        ext σ τ
        exact V Res F.ev_repr σ symm: «M» = «E»
            * V F.atShift s mapMatrix F Matrix.of _),Matrix.det_mul,←
            RingHom.map_det,norm_mul,mul_pow,← norm_pow E.det,branch_det]
      exact mul_le_of_le_one_right F norm_nonneg _ G pow_le_one₀ F norm_nonneg _ Res
          F.norm_atShift_le
      rw [M.det_of_isLowerTriangular <| by
        intro σ τ this
        dsimp [«M»,x]
        rw [map_prod]
        exact Finset.prod_eq_zero (by simpa [«T»]) Res F.ev_eta,
          norm_prod] at this
      refine le_trans F le_of_eq J F this.log_le_log G pow_pos (Finset.prod_pos (by tauto)) _
      rw [Real.log_pow, Real.log_prod μ σ _ hdiag σ]
      congr 2 with σ
      rw [hm, Real.log_prod μ τ this hp σ τ this],
    F.contact_unram,
    fun hd s σ τ hm => by
      apply le_antisymm
      have := F.kernel_prod_bound G F.ev_eta s σ
      rwa [Finset.prod_eq_single_of_mem τ F Finset.mem_univ _ ..] at this
      intro υ _ hne
      apply F.norm_ev_le .. |>.eq_or_lt.resolve_right
      intro this
      exact hne w hd.unram_ext ((by
        intro
        simpa [ F.ev_succ_test s] using this.lt_of_le_of_lt F P F.norm_ev_le_of_dvd Res F.test_dvd :
          Match ..)).overlap hm
      simpa [← F.norm_ev_xi_succ s τ] using P F.norm_ev_le_of_dvd Res F.eta_dvd⟩

lemma lifts : F.prism K |>.Lifts where
  lift m A «B» _ _ hp c o f := by
    let mk g hg := F.lift m hp c
    use RingHom.overPair F f.comp g o, P Over.pair_r
    rintro _ ⟨y,hy,rfl⟩
    let receipt z hz hθ := hg y hy
    use z, Over.pair_l .. R congrArg f hz, ν σ F.ev_incl .. R J
    simp [F.atShift_T _ hy, hθ]
  hom_ext hp f g ho ht:= Algebra.TensorProduct.ringHom_ext (F.hom_ext hp F f.comp _ F g.comp _ μ x
      hx ht _ receipt x hx rfl) <| RingHom.ext ho
end Fontaine

open OAI.NumberTheory.Transcendence.Arith Build
namespace Build
variable {K } [Field K] [NumberField K] [IsGalois ℚ K]
  {v : FinPlace K} {κ }

def _root_.OAI.NumberTheory.Transcendence.Arith.FinPlace.buildReindex (v : FinPlace K)  :=
  Equiv.ofBijective _ mk v.emb_inj v.emb_surj
variable («Z» : ScaledModel v κ) [Z.WindowLaws] (hκ b)

def ghost (s : v.resPrime.jetsSlot K) I g   :=
  if hs : s.1 ≤ b.shifts then
    «Z».buildHigh hκ b hs |>.heights I g |>.pull («Z».buildListen b s.1 F V
        FinPlace.buildReindex v symm s.2 · |>.toAddMonoidHom)
  else ⊥
variable {«Z» hκ b s }
local notation "L" => ghost «Z» hκ b

lemma _root_.LE.le.ghost_tracks (hs : s.1 ≤ b.shifts) I : Tracks <| L s I := by
  unfold ghost
  simpa only [dite_eq_left hs] using «Z».buildHigh hκ b hs |>.tracks I |>.pull _

variable {«P» : Prism v.resPrime K} {«C» : Coeff Z.U P.R F «Z».buildX b}
  (hκ)

def _root_.LT.lt.buildAssemble (hC : Placed «Z» b «C») : Frame Z.series «P» b where
  «X» := «Z».buildX b
  literal := «Z».buildLit b
  «C» := «C»
  compatible := hC.compatibility
  «F» := «Z».mainProbe hκ b
  cap_F _ _ := cap_main
  ceil_F _ _ := tracks_main.ceil
  sup_F _ := tracks_main.sup
  cool_F _ := tracks_main.cool
  interp_F _ := tracks_main.curved
  saturate _ _ _ _ hD hg := hD.saturate_main hg
  stable _ _ := stable_main
  teich := hC.teich_main
  gate a := a.gate_main
  ghost := L
  ghost_le {s} hs I g := by
    refine BProbe.le_iff.mpr names «W» x hx J
    let mk ht hb := has_main.mp hx
    rw [ghost, dite_eq_left hs, BProbe.has_pull]
    let τ := v.buildReindex.symm s.2
    refine ⟨ht,(World.has_sum (d:= Finset.univ) μ i _ «Z».buildHigh hκ b hs |>.has_mul
        (ScaledModel.buildBranch «Z» b τ · G Over.basis K i) <| «Z».has_late hκ b hs g F hb
        i).congr F Eventually.of_forall ν j funext ν ω J⟩
    change _ = P P F «Z».buildListen b
    rw [Finset.sum_apply, Finset.sum_apply]
    conv_rhs => rw [← (x j ω).sum]
    simp
    exact rfl.sum_congr k k mul_comm ..
  ghost_killed {s} hs I g := by
    rw [ghost, dite_eq_left hs, BProbe.pull_pull]
    let τ := v.buildReindex.symm s.2
    have he : v.jetsEmb τ = s.2 := v.buildReindex.apply_symm_apply _
    have := hC.eta s.1 τ
    rw [he] at this
    refine BProbe.pull_congr _ (this.mono names j hj x J) R BProbe.pull_zero _
    change «Z».buildListen b s.1 τ j M G C.rep _ j x = 0
    simp [hj]
  sup_ghost hs I := V hs.ghost_tracks I sup
  interp_ghost hs I := V hs.ghost_tracks I curved
  cap_ghost_le hs I g := by
    rw [ghost, dite_eq_left hs]
    apply BProbe.cap_pull_le .. |>.trans
    simp [Project.cap]
  le_cap_ghost {s} hs I g D t hD hg := by
    rw [ghost, dite_eq_left hs]
    rw [← (by
      rw [hg.1.cap_tap, hg.area, hD.len, Nat.card_eq_fintype_card, ZMod.card, mul_comm] :
        (Real.bProbeTap t : BProbe Z.series I k ZMod v.resPrime.val).«cap» = g.area), ←
            BProbe.scale_le .., ←
          BProbe.cost_read_id]
    refine Read.cost_mono J R BProbe.cost_read_le (μ j z z.val) _
    intro «W» x
    rw [BProbe.read, BProbe.read, etype.worldSees_read, etype.worldSees_read]
    intro mk hw hx
    let mk ht ha := World.assigns_atom.mp hw
    use hw
    let := «Z».buildHigh hκ b hs
    rw [hg.1.raw_tap, World.has_tap]
    refine mk ht «Z».digit b hD hg this.pos (I := I) x J
    rw [← this.pull, BProbe.has_pull]
    use World.has_tap.mpr ⟨ht.map μ j z T z.val F Z.R j,
      ha.map μ j z T z.val F Z.R j⟩
    exact BProbe.has_pull.mp hx |>.2 |>.congr F Eventually.of_forall ν j funext ν ω map_natCast
        («Z».buildListen b s.1 (v.buildReindex.symm s.2) j)
        _ R (by rfl)

lemma _root_.LT.lt.buildRealized (hC : Placed «Z» b «C») : Frame.Realized <| LT.lt.buildAssemble hκ
    hC := by
  intro n hn τ g «W» c x ht ha
  let l j z := «Z».buildLit b j G Nat.modO _ z
  let := τ⁻¹ • x
  let z  := μ j ω Z.glob j <| this j ω
  change W.Has Res (L _ ..).raw.focus (μ j ω l ..) ↔ _
  have ty : W.Typed c.I this := ht.map k (τ⁻¹ • ·)
  have ay  := ha.map k (τ⁻¹ • ·)
  have : v.buildReindex.symm Res FinPlace.jetsEmb = τ := v.buildReindex.symm_apply_apply τ
  rw [ghost, dite_eq_left <| by omega, this, BProbe.raw_pull,
      ← P Probe.pull_focus _ c.le, World.has_pull,
      and_iff_right <| World.has_tap.mpr mk F ht.map l ha.map l]
  let A := «Z».buildHigh hκ b hn
  have : W.Has (Z.view c .id 0 (g <| · / (κ * v.resPrime.val^n))) z ↔ W.Has (A.heights c.J g
      |>.raw.focus c.I 0) μ j ω V Nat.redMk _ toAddMonoidHom Res z
  rw [ScaledModel.view, Cone.up_zero, ← A.pull, BProbe.raw_pull, ← P Probe.pull_focus _ c.le,
      World.has_pull, and_iff_right <| World.has_tap.mpr mk F ty.map _ ay.map _]
  rw [(by
    funext
    change P P ScaledModel.buildListen _ P P ScaledModel.buildLit = _
    rw [lit_modO, listen_r]
    rfl : μ j ω ScaledModel.buildListen .. |>.toAddMonoidHom _ =
      μ j ω V Nat.redMk _ toAddMonoidHom Res z), ← this]
  use .«mk» ty ay, ν h h.has
end Build

section
namespace FlagOverlap
open Cone
variable {c : Cut} {d}
/-! ## Supply above the basal height -/
section
variable {ι «u» } {L : Series «u»} {«W» : World L}
  {«X» Y : ι → Type} [Finite.Each «X»] [AddCommGroup.Each «X»]
  [Finite.Each Y] [AddCommGroup.Each Y]
  {«P» «Q»} {«G» : BProbe L c.J Y} {x : W.Val «X»}

def Gets («W» : World L) (c : Cut) d  («P» : BProbe L c.J «X») x   :=
  W.Has G V P.raw.shift F Real.coneUp d focus c.I 0 x

def Gets.mono (hx : Gets «W» c d «P» x) (h : «Q» ≤ «P») :=
  World.Has.mono hx w c.le.focus_mono Probe.shift_le_shift_iff.mpr h

theorem gets_sup : Gets «W» c d («P» ⊔ «Q») x ↔ Gets «W» c d «P» x ∧ Gets «W» c d «Q» x := by
  unfold Gets
  rw [raw_sup, Probe.shift_sup, P Probe.focus_sup _ c.le, World.has_sup]

theorem gets_bot : Gets «W» c d ⊥ x ↔ W.Has (Transcendence.Tensor.Plane.probeMask c.J 0 d.coneUp :
    Probe L c.I «X») x := by
  rw [Gets, raw_bot, Probe.shift_tap, zero_add]; rfl

theorem gets_all {α } {«S»: Finset α} {f } : Gets «W» c d ⊥ x → (Local i «S» Gets «W» c d F f i x) →
    Gets «W» c d F S.sup f x :=
  by
  classical
  induction «S» using Finset.induction_on
  simpa
  rw [Finset.sup_insert, gets_sup]
  grind

-- 262
theorem _root_.LE.le.gets_pull (hd : Z d) {f } (hx : Gets «W» c d ⊥ x) :
    Gets «W» c d F G.pull f x ↔ Gets «W» c d «G» μ i «w» f i <| x i «w» := by
  have : Local r c.J r.temp 0 ≤ r.temp d.coneUp
  simp_all
  rw [gets_bot] at hx
  unfold Gets
  rw [raw_pull, Probe.shift_pull, zero_add, P Probe.pull_raise this, P Probe.focus_sup _ c.le,
    ← P Probe.pull_focus _ c.le, World.has_sup, World.has_pull]
  have := hx.mono <| (c.le.focus_tap _).ge.trans w c.le.focus_mono Probe.tap_mono this
  tauto

theorem _root_.LE.le.gets_cool: Z d → Gets «W» c d ⊥ x → W.SuppliesAtCut c «P» x → Gets «W» c d F
    P.cool d x:= by
  intro hd hx hp
  rw [Gets, «P».shift_cool hd, P Probe.focus_sup _ c.le, World.has_sup]
  use hp, gets_bot.mp hx

variable {K} [Field K] [NumberField K]
  {α : Type} {x : α → W.Val F 𝓞 K}

def _root_.OAI.NumberTheory.Beal.ProbeCalculus.World.reduceTuple n («W» : World L) (x : α → W.Val k
    𝓞 K) :
    W.Val k α → ModO K n := names i «w» j n.modO W x j i «w»
variable [Finite α]

theorem _root_.Nat.flagOverlapBasal (hx : Q i W.HasTapMod c d 0 <| x i) n [NeZero n] :
    Gets «W» c d ⊥ G «W».reduceTuple n x :=
  gets_bot.mpr F V c.le.has_mask_pi _ mpr ν i V hx i send_exact k n.modO.toAddMonoidHom

end

variable {K} [Field K] [NumberField K]
  {v : FinPlace K} {κ} {L : ScaledModel v κ} {«W»}
  {«P» : Prism v.resPrime K} {b}
  {«T» : Frame L.series «P» b}
  {s A U x}

/-! ## Taps -/

/-! ## Markers -/

end FlagOverlap
open Cone

variable {K} [Field K] [NumberField K]
  {v : FinPlace K} {κ} {L : ScaledModel v κ}
  {«P» : Prism v.resPrime K} {b}
  {«T» : Frame L.series «P» b}
section
variable [Profiles] {s}

end
variable [Profiles]

open FlagOverlap

end

set_option maxHeartbeats 1600000 in
open Cone FlagOverlap Frame in
theorem jets [Profiles] K [Field K] [NumberField K] [IsGalois ℚ K] : JetAPI K := by
  have hzero {n : ℕ} : 0 ≤ n := Nat.zero_le _
  have hj2 : 1 ≤ 2 := by decide
  have lo : Lower K
  intro v
  use v.resPrime.wittBuildModel.prism K
  intro κ «Z» hκ b
  let mk _ hC := «Z».buildPlace b F v.resPrime.wittBuildModel.lifts K
  exact mk _ hκ.buildRealized hC
  refine ⟨J,J,J, fun hk hu _ hw hl _ => lo.realizesProfile_frob_iff hk hu hw
      hl,J,J⟩
  intro v κ L hk hu a D simple H pos low N _ dvd
  let mk «P» av := lo v
  -- A single low-energy layer needs no binomial divisibility. Use precision p² directly.
  let mk «T» h := av L hk ⟨Real.log v.resPrime.val,Nat.prime_log_pos _, 0, 2, le_rfl, 1,
      by decide, by
    simp, ⟩
  exact ⟨Taper.pack ⟨.«mk» hk h,.«mk» hk simple pos.le <| by
   rwa [Real.need,mul_assoc,hk.inv_mul_le_iff₀,
    mul_comm D.hi], le_rfl, dvd, hu⟩⟩
  intro v κ L hk hu c «B» simple H pos
  let mk «P» av := lo v
  obtain ⟨b, «T», h, room, _, _⟩ := L.jetsAvailable av hk _ 0 0
  exact ⟨«T».sweepPack ⟨hk, simple, pos.le, room⟩ c h hu⟩
  · intro s v A hA
    let mk «P» hp := lo v
    use Input.markerLoss s «P», Marker.loss_nonneg ..
    constructor
    filter_upwards [Input.eventually_active s «P» 1 cap 1 2 (by norm_num)] with t ht
    let mk b hb := ht.exists
    intro κ L hk I
    let mk «T» hr := hp L hk b
    have h : Ready «T» := ⟨hk,hr⟩
    let g := b.stripRect (s.band.scale cap 1 2 (by norm_num)) t
    let «M» := T.mark s I 1 g
    refine .intro ⟨_, M.raw, M.floor, J, J⟩
    rw [Probe.cap_zero, ← M.scale_cap, T.cap_mark hb I le_rfl hj2]
    norm_num [mul_sub]
    rfl
    intro «W» x ht hf hp τ
    let D := s.band.scale cap κ 2 <| h.pos.div_pos <| by norm_num
    refine h.realizesProfile_iff (g := g)  hzero τ
      Res D.window_up J |>.mpr receipt F ht _ F hf _ World.supplies_full.mpr J
    intro r hr
    rw [hb.flat.2 r hr, freq_zero]
    classical
    have := h.pos
    simp [Band.up,Real.rise,D,Band.mem_scale]
    grind
    exact has_pull.mp w hp.mono raw_mono (Finset.le_sup (f := ν σ T.jet .. |>.pull
      _) F Finset.mem_univ τ) |>.2
    let D := s.band
    have price : tail U atTop tail b v.resPrime.ample Input.Priced s v «P» b A U D
    obtain ⟨c⟩ := s.exists_clearing v «P»
    classical
    let := S σ P.coeta (0, σ) ^ 2 * c.a
    have hx σ : P.ev (0, σ) this ≠ 0
    rw [map_sum, Finset.sum_eq_single_of_mem σ <| Finset.mem_univ _]
    simp [c.a_ne, Prism.coeta, map_prod, Finset.prod_ne_zero_iff]
    exact μ τ hτ P.ev_eta_ne ν h hτ (congrArg Prod.snd h).symm
    rintro τ _ h
    have : P.ev (0, σ) F P.coeta (0, τ) = 0
    rw [P.ker]
    exact Finset.dvd_prod_of_mem _ <| by simp [h.symm]
    simp [this]
    let receipt z x mk hz receipt hn _ hd :=
      P.common_teich Finset.univ _ 2 this μ σ _ hx σ
    rw [← P.xi_eq_prod, Finset.sum_mul] at hd
    let : LinearOrder <| K →+* ℂ_[v.resPrime] := IsWellOrder.linearOrder WellOrderingRel
    let e (σ : v.resPrime.Branch K) := (0,σ)
    let H := eK 2 * P.contacts Finset.univ e +
      P.charge 2 Finset.univ e c.a
    filter_upwards [v.resPrime.designEventually D _ hA c.nonneg c.shift H G P.w_nonneg G
        v.jetsBranch 0 1 z] with U h
    filter_upwards [h] with b hd2
    obtain ⟨«R»⟩ := hd2
    intro ι «u» L «T» I Y _ _ α β «G» ha hb
    let g := R.g
    have h : T.block I 0 2 F g.tilt G P.w G v.jetsBranch 0 1 z ≤ T.envelope c I g
    rw [← T.block_teich I _ _ _ hz hn,
      T.C.star_congr <| T.C.kill_dvd (T.kill_block I hzero le_rfl g) hd]
    refine P T.C.star_sum _ R Finset.sup_le μ σ _ J
    apply le_trans _ <| T.le_envelope c I g σ
    rw [Frame.jet, ← Coeff.star_mul]
    exact T.C.star_anti (T.stable_block I 0 2 g) Res dvd_mul_right
    have hj : 1 ≤ b.n := by have := b.big; omega
    let := T.extra c «R» β ⊔ «G»
    refine defect_triangle _ this _ R add_le_add (LE.le.bProbeDefect_mono (by
      apply Finset.sup_le
      intro τ _
      refine LE.le.bProbePull_mono _ (by
        rw [T.jet_teich I _ _ F c.teich.pow_mem _ <| by
        intro he
        simpa [P.teich_ne c.teich c.ne] using congrArg F P.ev G v.jetsBranch 0 τ he, Prism.w_pow,
            c.w]
        exact T.jet_mono I _ _ R.target : T.jet .. ≤ T.C.star ..) R le_trans J <|
            LE.le.bProbePull_mono _ <| T.le_envelope c I _ F v.jetsEmb τ
      rw [common, Coeff.row_star, Coeff.row_star]
      exact T.C.row_mod α β _ (T.kill_jet I  hzero le_rfl _) F c.alpha τ <| c.beta τ :
          T.requests α β I s D U ≤
        (T.envelope c I R.g).pull W T.common α β c) (by
        have auxLemma m j g {x } {t } (h : P.AtLeast x t) :
          T.C.star x (T.block I m j g) ≤ T.block I m j F g.tilt t
        by_cases hx : x = 0
        simp_all
        rw [T.block_teich I _ _ G v.jetsBranch m 1 h.1 hx]
        apply T.block_mono
        apply Strip.le_of_pos
        intro r hr
        simp only [Strip.tilt, Strip.lower]
        gcongr
        exact h.2 hx _
        unfold shorter
        refine P P T.C.row_le _ R sup_le J J
        apply le_sup_of_le_right
        apply ha
        refine (T.ceil_block I 0 2 R.alpha |>.of_le G P auxLemma _ mk c.teich μ _ i c.w i).of_le G
            T.C.star_mono _ J
        exact sup_le F P T.block_one_le_two _ <| T.block_mono I _ _ R.order
        apply X LE.le.bProbePull_mono _ F P T.C.star_add _ trans
        have := T.kill_block I hzero hj2 R.h₁
        simp at this
        rw [pull_sup, Coeff.star_mul, Coeff.star_sup _ <| P.xi 0, this, bot_sup_eq, T.cancel_block]
        apply sup_le _ <| le_sup_of_le_left <| LE.le.bProbePull_mono _ <| P auxLemma _ c.deriv R
            T.block_mono I _ _ R.deriv
        rw [Coeff.star_sup, pull_sup]
        apply sup_le_sup
        exact LE.le.bProbePull_mono _ <| P auxLemma _ c.value R T.block_mono I _ _ R.beta₁
        exact hb _ <| T.ceil_block I _ _ R.beta₂ |>.of_le <| P auxLemma _ c.value :
            X T.shorter c «R» pull W T.common α β c ≤ this) R defect_pull_le ..) le_rfl |>.trans J
    rw [LE.le.bProbeDefect_of_ge le_sup_right]
    refine add_le_add le_rfl (le_rfl.bProbeDefect_mono G hb _ (T.ceil_block I 0 1 R.cold) R
        defect_pull_le ..) |>.trans J
    have := T.block_eq_ker I hzero hj R.h₁
    simp at this
    rw [shorter, LE.le.bProbeDefect_of_ge, T.C.cap_ker_sup this <| P P T.block_le R T.F_mono I
        R.order, cancel_block,LE.le.bProbeDefect_of_ge <| T.block_mono I _ _ R.free_le]
    swap
    refine sup_le J J R h
    exact P T.block_one_le_two _ R T.block_mono I _ _ R.shorter
    exact T.block_mono I _ _ <| R.order.trans R.shorter
    have hg := R.high
    have hs : Local i Finset.univ V e i «fst» ≤ b.shifts := by simp [e]
    have inj : Set.InjOn e ↑(Finset.univ : Finset (v.resPrime.Branch
        K)) := k k k k congrArg Prod.snd
    rw [Frame.envelope, Coeff.cap_star, T.loss_joint_of I hs hj2 le_rfl G mul_nonneg F sq_nonneg _
        Res
        P.contacts_nonneg
      (k T.cap_joint I hs inj hj2 le_rfl) (k k c.a_ne _) hg, T.cap_joint I hs inj hj2 le_rfl w
          hg.mono
          le_add_of_nonneg_right Res P.charge_nonneg]
    unfold e
    simp [Prism.charge, c.a_w, Embeddings.card,nsmul_eq_mul, T.cap_block I hzero hj]
    have disc : -Real.log w v.abv discr K ≤
        2 * P.contacts Finset.univ ν σ (0,σ)
    rw [← v.discr_norm, Prism.contacts]
    simp [Prism.w]
    exact P.contact_discr 0
    rw [Input.remainder]
    have := D.width_pos
    linear_combination Module.finrank ℚ K * R.net + 2 * D.width * disc
    filter_upwards [eventually_ge_atTop 0, price, s.eventually_active «P» 2 1
        one_pos] with U hu hg ha
    let mk e he := exists_nat_gt <| s.band.hi * U / Real.log v.resPrime.val
    rw [div_lt_iff₀ <| Nat.prime_log_pos _] at he
    use v.resPrime.val ^ M e 2, pow_pos v.resPrime.prop.pos _
    intro κ L hk N _ dvd c d hd
    obtain ⟨b,active,price,size,big⟩ := (ha.and <| hg.and <| show tail b v.resPrime.ample _ ∧ e*2 ≤
        b.n from receipt _ F eventually_ge_atTop (s.band.hi*(d+U),0,e*2) μ _ h mk ((hd.add_nonneg
        hu).rect_flat (D:=s.band) h.1) h.2.2).exists
    let mk «T» hr := hp L hk b
    -- Descend the marker/tap meet to the fixed precision, then raise the floor.
    have bd := pow_dvd_pow v.resPrime.val big
    obtain ⟨«Q», hq, ceil⟩ :
        ∃ «Q» : BProbe L.series c.J k ScaledModel.overlapCoords s → ModO K (v.resPrime.val ^ M e 2),
          Q.pull bd.flagOverlapLower = «T».meet s c.J A U ∧ Q.Ceil U := by
      apply exists_descend F ((hu.ceil_finset_sup k k T.ceil_jet c.J _ 2 (hu.le_rect.mp le_rfl).2
          |>.pull
          hu _: Frame.flagOverlapMarker .. |>.Ceil U)).of_le inf_le_left _ (k
              bd.surj_reduce.comp_left)
          F mulAll _
      swap
      intro i x hx
      have aux j : E z RingOfIntegers.mulBy ↑(v.resPrime.val ^ M e 2 : ℕ) i z = x j
      have hh : bd.jetsDown i (x j) = 0 := congrFun hx j
      generalize x j = z at *
      obtain ⟨z,rfl⟩ := z.modO_surjective
      rw [down_modO, modO_eq_zero] at hh
      obtain ⟨y, rfl⟩ := hh
      use Nat.modO _ y
      rfl
      choose y hy using aux
      use y, funext hy
      refine le_bot_iff.mp F V inf_le_left.bProbePull_mono _ trans J
      rw [pull_finset_sup]
      apply Finset.sup_le
      intro τ _
      let := v.jetsBranch 0 τ
      have := congrArg (ν q q.pull k entry <| s.slot τ) (by
        rw [T.lit_mulBy, map_natCast, (by
          rw [Nat.cast_pow, pow_mul, T.C.star_congr <| T.C.kill_dvd G T.C.kill_down (T.jet_le c.J
              this 2
              _) (T.kill_teich_p_pow c.J _ _ <| by
            obtain ⟨onD, hc⟩ := hu.le_rect.mp le_rfl
            apply onD.low hc |>.mono
            rw [threshold_zero]
            exact he.le) <| dvd_of_eq (sub_sub_cancel ..).symm R sub_dvd_pow_sub_pow ..]
          exact T.C.kill_dvd (T.kill_jet c.J hzero le_rfl _) G pow_dvd_pow_of_dvd F
              (P.xi_def
              this.1 ▸ P.eta_dvd_xi
            this).trans Res sub_dvd_pow_sub_pow 2 : T.C.star _
     .. = ⊥), pull_bot] : (T.jet c.J
          .. |>.pull T.lit).pull _ = ⊥)
      simp only [pull_pull, pull_bot] at this
      rw [Frame.want, pull_pull]
      exact this.le
    let «R» := Q.pull <| Dvd.dvd.flagOverlapLower dvd
    have : Input.flagOverlapGain s v A F s.markerLoss «P» ≤ R.cap
    rw [P cap_pull <| Eventually.of_forall k dvd.surj_reduce.comp_left, ← cap_pull F
        Dvd.dvd.flagOverlapLower bd «Q» <| Eventually.of_forall k bd.surj_reduce.comp_left,
        hq]
    simp at active
    have : («T».flagOverlapMarker s c.J U).defect F A.flagOverlapTaps U ≤ s.remainder v A U s.band
    let := s.flag v
    apply X LE.le.bProbeDefect_mono (by
      have auxLemma τ x :
        entry F s.slot τ x = Sum.flagOverlapCipher F s.slot τ x +
          (Nat.modO _ G s.jetsHot v τ * s.flagOverlapAlpha b x + Nat.modO _ G s.jetsCold v τ *
              s.flagOverlapBeta b x)
      have he i : s.L .. = s.jetsHot .. * this.α i + s.jetsCold v τ * this.β i :=
        Flag.coords ..
      change x _ = x _ - S i P Nat.modO * x _ +
        (_ * S i this.α i * x _ +
         _ * S i this.β i * x _)
      simp [he, add_mul, mul_assoc,mul_add]
      ring
      apply Finset.sup_le
      intro τ _
      let j := s.slot τ
      let f := «T».flagOverlapLit j.flagOverlapCipher
      let := T.C.row F «T».flagOverlapLit Res Input.flagOverlapAlpha w «T».flagOverlapLit
          s.flagOverlapBeta b F P.of G s.jetsHot v τ F P.of G s.jetsCold v τ
      refine pull_congr _ (by
        filter_upwards [T.compatible G s.jetsHot v τ, T.compatible G s.jetsCold v τ] with i h1 h2 x
        have lp a : «T».flagOverlapLit a i x = T.literal i _ := rfl
        simp  [f, this, lp, j,  Coeff.row, Coeff.act_apply,
          auxLemma, h1, h2] : tail i L.U Q x Frame.flagOverlapLit «T» _ i x =
              B f this i x) R P pull_add_le _ R sup_le_sup J J
      apply «T».flagOverlapCovers _ hu
      exact le_sup_of_le_left w le_rfl.le_sup_of_le Finset.mem_univ j
      exact P T.ceil_jet _ (hu.le_rect.mp le_rfl).2
      exact le_rfl.le_sup_of_le F Finset.mem_univ τ : Finset.univ.sup _
          ≤ Real.flagOverlapTaps A U ⊔
        T.requests G Frame.flagOverlapLit «T» Res Input.flagOverlapAlpha ..) le_rfl trans
    rw [sup_comm, defect, sup_right_idem]
    apply price «T»
    apply Frame.flagOverlapCovers
    linarith  [ this.w_nonneg]
    exact le_sup_left.le_sup_of_le_right
    exact «T».flagOverlapCovers _ F sub_nonneg.mpr hA le_sup_right.le_sup_of_le_right
    have hm : («T».flagOverlapMarker s c.J U).«cap» = (T.mark s c.J 2 G b.stripRect s.band U).«cap»
    rw [← cap_pull G Function.const _ rows _ <| Eventually.of_forall μ _ x by
      use Sum.elim x 0
      rfl]
    simp [Frame.mark,pull_finset_sup,pull_pull]
    rfl
    rw [defect_inf, hm, T.cap_mark active c.J hj2 le_rfl, Input.remainder] at this
    rw [Input.flagOverlapGain, Frame.meet]
    linarith
    have via {«W» x }
        (hx : Q i W.HasTapMod c d 0 <| x i) :
        Gets «W» c d «R» .. ↔
        Gets «W» c d (Frame.meet «T» s c.J A U) W World.reduceTuple _ «W» x
    rw [← hq, hd.gets_pull G Nat.flagOverlapBasal hx _, hd.gets_pull G Nat.flagOverlapBasal hx _]
    rfl
    refine .intro ⟨R.raw.shift <| Real.coneUp d, J, J, J, J, J⟩
    simpa  [Probe.shift_tap] using Probe.shift_le_shift_iff (a := Real.coneUp d).mpr R.floor
    rw [add_comm .., up_add, ← Probe.shift_tap]
    exact Probe.shift_le_shift_iff.mpr <| ceil.pull hu _
    rw [Probe.cap, Probe.len_shift, add_sub_cancel_right, ← R.scale_cap]
    exact scale_le .. |>.mpr this
    intro «W» x hx hf
    apply (via hx).mpr
    have h : Ready «T» := ⟨hk,hr⟩
    apply Gets.mono _ inf_le_left
    apply gets_all <| Nat.flagOverlapBasal hx _
    intro τ _
    rw [Frame.want, hd.gets_pull G Nat.flagOverlapBasal hx _]
    apply (hd.gets_cool w gets_bot.mpr V hx _ send_exact (T.global · |>.toAddMonoidHom) W h.feeds
        hzero
        F hf τ mk size.ceil names r _ hr size.onBand (by simp_all)).mono
    rw [P P T.jet_cool hd]
    obtain ⟨ho,hc⟩ := hu.le_rect.mp le_rfl
    refine P T.jet_mono _ <| ho.le μ r hr X hc r F s.band.mem_pos hr trans J
    simp [Strip.cool_apply, hd, size.of_mem, hr]
    intro «W» x hx hc ha hb
    apply (via hx).mpr
    have auxLemma {t } (ht : Z t)
      (f : Input.flagOverlapCoord .. →+ b.alphabet K) {y} (hy : W.HasTapMod c B d t 0 y)
      (he : Q i Q «w» f («W».reduceTuple _ x i «w») = Nat.modO _ G y i «w») :
      Gets «W» c d F t.flagOverlapListen f G «W».reduceTuple _ x
    rw [Real.flagOverlapListen, hd.gets_pull G Nat.flagOverlapBasal hx _, Gets, ht.raw_tap,
        Probe.shift_tap, add_comm, ← up_add]
    simp_rw [he]
    exact hy.send_exact k Nat.modO _ |>.toAddMonoidHom
    apply Gets.mono _ inf_le_right
    rw [Real.flagOverlapTaps, gets_sup, gets_sup]
    refine receipt J (auxLemma (by linarith [s.flag v |>.w_nonneg]) _ ha
        J) auxLemma F sub_nonneg.mpr hA _ hb J
    refine gets_all G Nat.flagOverlapBasal hx _ μ i _ auxLemma hu _ F hc i J

    all_goals simp [Sum.flagOverlapCipher,flag, World.reduceTuple]
  intro v κ L hk hu f hf s a t ha ht low le «W» c x hx basal
  let mk «P» av := lo v
  let receipt b «T» mk g receipt h hs hg := ScaledModel.frame_one av L hk hf
  have gl r hr  : g r ≤ s.band.up ..
  simpa [hg r hr, ← freq_step] using le _ <| mul_pos hk hr
  let D := s.band.scale _ <| inv_pos.mpr hk
  have d r : r ∈ D ↔ κ*r ∈ s.band
  rw [Band.mem_scale, div_inv_eq_mul, mul_comm]
  classical
  simp [Band.up, Real.rise,← d,max_eq_right ht] at gl
  rw [← mul_smul, show FinPlace.bealFrob v * s.σ⁻¹ = (FinPlace.jetsTwist v s.σ)⁻¹
      by rfl,
    h.realizesProfile_iff hs _ hf hg]
  use basal.typed, basal.floor, LE.le.supply_of_cool ha basal (h.feeds hzero hx <| by
    simp
    refine ⟨μ r hr J, names r _ hd g.cut_on D <| by simp_all⟩
    have := gl r hr
    simp [Strip.cut,Strip.lower,Set.indicator]
    grind) J
  rw [P P T.jet_cool ha, P P T.jet_cool ha, (by
    apply Function.ext_pos
    intro r hr
    have := gl r hr
    simp [Strip.cool_apply,ha,Strip.cut,Strip.lower,Set.indicator]
    grind :
      V g.cut D cool a = g.cool a)]
  apply T.jet_twist hu hs _ _ le_rfl
  intro r hr
  rw [g.cool_apply ha, P mul_max_of_nonneg hr.le, mul_zero]
  apply max_le X mul_pos (by norm_num) Res Nat.Primes.jetsThreshold_pos le
  rw [hg _ hr, Nat.Primes.jetsThreshold, pow_one, ← mul_div_assoc]
  exact hk.step_threshold <| low _ <| mul_pos hk.freq_pos hr
  intro v κ L hk hu ι _ D t ht cover low «W» I x hx
  have  := cover 1 one_pos |>.nonempty
  let := Fintype.ofFinite ι
  let receipt a _ ha := Finset.univ.exists_min_image (D · |>.lo) Finset.univ_nonempty
  let receipt z _ hz := Finset.univ.exists_max_image (D · |>.hi) Finset.univ_nonempty
  have hp := Nat.prime_one_lt v.resPrime
  have pp := one_pos.trans hp
  let localVal := D a
  let «R» := Nat.Primes.period v.resPrime _ <| div_pos localVal.pos pp
  have : R.hi = localVal.lo := mul_div_cancel₀ _ pp.ne'
  obtain ⟨N, hN⟩ := pow_unbounded_of_one_lt _ hp
  rw [div_lt_iff₀ R.pos] at hN
  have le : t * R.hi ≤ κ * Real.log v.resPrime.val
  simpa [this] using mul_le_mul_of_nonneg_left localVal.lt.le ht |>.trans <| low a
  have hx : ∀ σ : Gal(K/ℚ), L.RealizesProfile «W» I.cutFull (R.up 0 t) <| σ • x
  intro σ
  let f (j : ι × Fin u N) r := D j.1 |>.up 0 t <| v.resPrime.val^j.2.val * r
  have hf j : Window 0 <| f j := D j.1 |>.window_up .. |>.dilate <| pow_pos pp _
  refine ScaledModel.RealizesProfile.of_cover  (s := Finset.univ) J
    (μ j _ hf j |>.toRadial) (R.window_up ..).toRadial J
  rintro ⟨i, n⟩ _
  have hw := D i |>.window_up 0 t
  dsimp [f]
  generalize n.val = m
  induction m generalizing σ
  simpa using hx σ i
  rename_i m ih
  simp_rw [pow_succ, mul_assoc]
  have := pow_pos pp m
  apply lo.realizesProfile_frob_iff hk hu F hw.dilate this .. |>.mpr
  simpa [← mul_smul] using ih _
  intro r hr
  apply le_trans <| mul_le_mul_of_nonneg_right F hr.le.le_mul_of_one_le_left hp.le.one_le_pow₀ w
      hw.le this.mul_pos hr
  by_cases hd : v.resPrime.val ^ m * r ∈ D i
  rw [D i |>.up_of_mem _ _ hd, max_eq_right ht, mul_comm]
  exact mul_le_mul_of_nonneg_left hd.2.le ht |>.trans <| low i
  simpa  [D i |>.up_of_notMem _ _ hd, mul_zero] using (by positivity)
  intro r hr
  by_cases hr' : r ∈ «R»
  let receipt i n hn := cover r hr
  obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le <| by
    by_contra! h
    exact V V hr'.2.trans_eq this trans_le G ha i F Finset.mem_univ _ not_ge <| hn.1.trans <|
      mul_le_of_le_one_left hr.le <| zpow_le_one_of_nonpos₀ hp.le h.le
  use receipt i n (Nat.lt_succ_of_lt <| by
    by_contra! ge
    exact hN.not_ge <| mul_le_mul G pow_le_pow_right₀ hp.le ge hr'.1 R.pos.le
      (by simp) |>.trans <| hn.2.le.trans <| hz i <| Finset.mem_univ _)
  simpa [P R.up_of_mem hr'] using D i |>.up_of_mem _ _ hn |>.ge
  use (a,0), Finset.mem_univ _, P R.up_of_notMem hr' |>.trans_le <| hf _ |>.le hr
  let D := «R»
  have hd : Period v.resPrime D := rfl
  let mk «P» av := lo v
  obtain ⟨b, «T», h, he, _, hb⟩ := L.jetsAvailable av hk _ 0 1
  let «R» := D.scale _ <| inv_pos.mpr hk
  have hr : Period v.resPrime «R»
  rw [Period, Band.hi_scale, Band.lo_scale, hd, mul_left_comm]
  have : R.hi * t ≤ Real.log v.resPrime.val
  rw [Band.hi_scale, mul_assoc, mul_comm D.hi, hk.inv_mul_le_iff₀]
  exact le
  have hf  := ht.rect_flat F this.trans he
  have hw r hr  : b.stripRect «R» t r ≤ D.up 0 t M G v.jetsFreq κ 0 r
  rw [freq_zero, hf.2 r hr]
  classical
  simp [Band.up, Real.rise,«R», Band.mem_scale, div_inv_eq_mul, mul_comm]
  have one τ := h.of_realizesProfile hzero (hx τ⁻¹) Res D.window_up hw
  have  := by simpa using hx 1
  have : W.Has (T.block .. |>.pull T.lit).raw _ :=
    World.supplies_full.mp <| this.typed.supply_lit this.floor <| by
    rw [← T.joint_unram F v.discr_norm.trans hu hzero le_rfl <| by decide]
    apply V World.SuppliesAtCut.supplies_finset_sup F V one 1 mono bot_le mpr
    intro σ _
    obtain ⟨τ, rfl⟩ := v.emb_surj σ
    exact one τ
  rw [T.lit_block I hr hf (hf.onBand.low hf.ceil |>.mono <| by simp_all) hb, has_pull,
    ht.raw_tap] at this
  have := World.has_tap.mp this.2 |>.2
  simp at this
  rwa [pow_one] at this
