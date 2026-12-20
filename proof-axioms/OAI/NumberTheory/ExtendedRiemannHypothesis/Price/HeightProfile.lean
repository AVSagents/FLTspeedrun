module -- Revised for ShortFLT6, adapted from OpenAI.

public import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Height.ArchOnly
public import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Height.Spec
public import OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.Obstruction
import OAI.NumberTheory.Transcendence.Tensor.Flat.Upgrade
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Arch
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Restrict
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Direct
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Soft

/-!
# A cold price from a height obstruction

Take as input `TensorHeight.HeightObstruction` from the OAI.NumberTheory.Transcendence library:
on number fields within `ℂ` containing `i`, it supplies a
`Flat.Profile` matching an arithmetic tensor price with an
archimedean and dyadic obstruction. Test that obstruction directly at
the required one-nat saving, with no dyadic loss on integral powers.
-/

namespace OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Height

noncomputable section

open OAI.NumberTheory.Transcendence Tensor Flat PeriodRelations Schanuel

variable (v : Profile) {X I : Type} [Fintype I]

open scoped Classical in
/-- Log-profile extended trivially on empty shapes. -/
private def fee (L : Layout Plane X) (T : X → ℂ) : WithBot ℝ :=
  if Nonempty X then logBot (v.ρ L T) else ⊥

private lemma fee_empty [IsEmpty X] (L : Layout Plane X) (T) :
    fee v L T = ⊥ := ite_eq_right (not_nonempty_iff.mpr inferInstance)

variable [Finite X]

private lemma fee_zero (L : Layout Plane X) : fee v L 0 = ⊥ := by
  rcases isEmpty_or_nonempty X with h | h
  · exact fee_empty ..
  · rw [fee, ite_eq_left h, v.zero, logBot_zero]

private lemma exp_fee [Nonempty X] (L : Layout Plane X) (T) :
    expBot (fee v L T) = v.ρ L T := by
  rw [fee, ite_eq_left (by infer_instance), expBot_logBot (v.nonneg ..)]

private lemma fee_eq_log (L : Layout Plane X) {T : X → ℂ} (h : T ≠ 0) :
    fee v L T = Real.log (v.ρ L T) := by
  have : Nonempty X := (Function.ne_iff.mp h).nonempty
  have hpos := zero_lt_one.trans_le (v.one_le L h)
  rw [fee, ite_eq_left this, logBot_of_ne_zero hpos.ne']

private def flex : FlexPrice Plane (trivAV ℂ) where
  val := fee v
  ultra := trivAV_ultra _
  val_eq_bot := by
    intro X _ L T
    rcases eq_or_ne T 0 with rfl | h
    · simp [fee_zero]
    · simp [fee_eq_log _ _ h, h]
  val_tmul := by
    intro X Y _ _ L M T U
    rcases isEmpty_or_nonempty X with hX | hX
    · simp [fee_empty]
    rcases isEmpty_or_nonempty Y with hY | hY
    · simp [fee_empty]
    rw [← expBot_eq_expBot, expBot_add, exp_fee, exp_fee, exp_fee, v.mul]
  val_smul := by
    intro X _ L c T
    rcases isEmpty_or_nonempty X with hX | hX
    · simp [fee_empty]
    rcases eq_or_ne c 0 with rfl | h
    · simp [fee_zero]
    rw [trivAV_eq_one h, logBot_one, zero_add, ← expBot_eq_expBot, exp_fee, exp_fee]
    refine (v.smul_le ..).antisymm ?_
    simpa [inv_smul_smul₀ h] using v.smul_le L (c • T) c⁻¹
  mono_kernel := by
    intro X Y _ _ L M T U f hf _ h
    rcases isEmpty_or_nonempty X with hX | hX
    · have hU : U = 0 := funext (by simp [h])
      simp [hU, fee_zero]
    rcases isEmpty_or_nonempty Y with hY | hY
    · simp [fee_empty]
    rw [← expBot_le_expBot, exp_fee, exp_fee]
    exact v.mono ((L.res_iff M ..).mpr ⟨f, hf, h⟩)

private lemma cap_exp (s : Finset Plane) (J : Type) [Fintype J] [Nonempty J] :
    2 ^ (v.overhead s * bits J) = Real.exp (v.overhead s * Real.log (Fintype.card J)) := by
  rw [mul_comm (v.overhead s), Real.rpow_mul (by norm_num : (0:ℝ) ≤ 2),
    rpow_bits, Real.rpow_def_of_pos (by positivity), mul_comm]

private lemma crude_fee (s : Finset Plane) : (flex v).Crude s := by
  refine ⟨v.overhead s, v.overhead_nn s, ?_⟩
  intro Y J _ _ L hL t b h
  change fee v L (∑ j, t j) ≤ _
  rcases isEmpty_or_nonempty Y with he|hne
  · simp [fee_empty]
  rcases isEmpty_or_nonempty J with he|hne
  · simp [fee_zero]
  obtain ⟨j,hj⟩ := v.sum hL t
  rw [cap_exp] at hj
  rw [← expBot_le_expBot, exp_fee, expBot_add, expBot_coe]
  exact hj.trans (mul_le_mul_of_nonneg_right
    ((exp_fee _ _ _).symm.trans_le (expBot_strictMono.monotone (h j))) (by positivity))

/-- Use the general direct-sum argument for flex prices, including
the zero-width case. -/
private lemma direct_fee {s : Finset Plane} {L : Layout Plane X} {T : I → X → ℂ}
    (hs : s.Nonempty) (hL : L.supp ⊆ s) (h : IsBlock s L T) :
    (flex v).val L (∑ i, T i) = soft (v.overhead s) (fun i => (flex v).val L (T i)) := by
  have shval (J : Type) [Fintype J] [Nonempty J] :
      (flex v).val (sh s J) (shared s J ℂ) = ↑(v.overhead s * Real.log (Fintype.card J)) := by
    change fee v _ _ = _
    rw [← expBot_eq_expBot, exp_fee, v.sh_eq_exp, cap_exp, expBot_coe]
  exact le_antisymm
    ((crude_fee v s).fold_of_shared hs (v.overhead_nn _) (fun J _ _ => (shval J).le) hL T)
    ((flex v).le_block_of_shared hs (v.overhead_nn _) (fun J _ _ => (shval J).ge) hL h)

private def cold (ht : v.Tight) (hv : Score.Conic v) : ColdPrice ℂ where
  toFlexPrice := flex v
  width_nonneg s _ := by rw [← ht.overhead]; exact v.overhead_nn s
  width_singleton x := by rw [← ht.overhead, v.overhead_subsingleton (by simp)]
  direct hs hL h := by rw [← ht.overhead]; exact direct_fee _ hs hL h
  hom := by
    intro X _ L T a ha
    change fee v _ T = scaleBot a (fee v L T)
    rcases eq_or_ne T 0 with rfl | h
    · simp [fee_zero]
    · have : Nonempty X := (Function.ne_iff.mp h).nonempty
      -- Homogeneity from Conic (also immediate by scaling back).
      have he : v.log (L.map (a • ·)) T = a * v.log L T := by
        simpa only [id_eq, Layout.map_id] using hv.log_smul L T id ha.le
      rw [fee_eq_log _ _ h, fee_eq_log _ _ h, scaleBot_coe,
        Score.logρ_eq, Score.logρ_eq, he, mul_assoc]

variable (ht : v.Tight) (hv : Score.Conic v) {K : Subfield ℂ}

private lemma tpUpper : ((cold v ht hv).restrict K.subtype).tpUpper := by
  intro X _ _ L T p hp
  rw [ColdPrice.restrict_val]
  change fee v _ _ ≤ _
  rw [← expBot_le_expBot, exp_fee, expBot_coe, mul_comm,
    ← Real.rpow_def_of_pos (by norm_num : (0 : ℝ) < 2)]
  exact hp v ht

open TensorHeight TensorPrice

private lemma archOnly [NumberField K] (P : TensorPrice.Price K Plane)
    (fence : FiniteObstruction K Plane P)
    (match_price : ∀ {Y} [Finite Y] [Nonempty Y] (L : Layout Plane Y) (T : Y → K),
      v.ρ L (K.subtype ∘ T) = P.ρ (Raw.of L T).obj) :
    ArchOnly ((cold v ht hv).restrict K.subtype) := by
  intro X _ L T hT hi hall
  let := Fintype.ofFinite X
  have : Nonempty X := (Function.ne_iff.mp hT).nonempty
  let H := (cold v ht hv).restrict K.subtype
  have price {Y} [Finite Y] [Nonempty Y] (M : Layout Plane Y) (U : Y → K)
      (nz : (Raw.of M U).obj ≠ 0) : H.val M U = ↑(P (Raw.of M U).obj * Real.log 2) := by
    have h : K.subtype ∘ U ≠ 0 := by simpa [funext_iff] using Raw.obj_ne.mp nz
    change fee v M (K.subtype ∘ U) = _
    rw [fee_eq_log _ _ h, match_price, P.ρ_of nz, Real.log_rpow (by norm_num)]
  have ht' : H.real L T = P (Raw.of L T).obj * Real.log 2 :=
    WithBot.coe_eq_coe.mp ((H.val_eq_real L hT).symm.trans (price L T (Raw.obj_ne.mpr hT)))
  have hp : 0 < Real.log 2 := Real.log_pos (by norm_num)
  let u : LocalIndex K → ℝ := fun i => i.elim 0 (fun _ => -(Real.log 2)⁻¹)
  have neg : tax u < 0 := by
    rw [tax_neg_iff]
    exact Finset.sum_neg (by simp [u, hp]) Finset.univ_nonempty
  apply fence L T hT hi u neg (Real.log 2)⁻¹ (by positivity)
  refine Filter.Eventually.of_forall fun n t => ?_
  cases t with
  | none =>
    refine ⟨tpow T n, fun i => ?_, ?_⟩
    · simpa [u] using DyadicBound.of_int (IntegralEntries.pow hi n i)
    · rw [sub_self]
      exact fun nz => (nz (Raw.obj_zero.mpr rfl)).elim
  | some σ =>
    obtain ⟨E, Z, heq, he, hz⟩ := hall n
    refine ⟨E, ?_, ?_⟩
    · have g := he (.mk σ)
      rw [archEu_mk] at g
      rw [LocalBound, Real.rpow_def_of_pos (by norm_num)]
      simp only [u, Option.elim, mul_neg, mul_left_comm (Real.log 2), mul_inv_cancel₀ hp.ne',
        mul_one]
      exact (EuclideanSpace.norm_sq_eq (WithLp.toLp 2 (σ ∘ E))).symm.trans_le
        (pow_le_pow_left₀ (norm_nonneg _) g 2)
    · rw [heq, add_sub_cancel_left]
      intro nz
      rw [price _ _ nz, WithBot.coe_le_coe, ht'] at hz
      apply le_of_mul_le_mul_right _ hp
      rwa [mul_assoc (n:ℝ), sub_mul, inv_mul_cancel₀ hp.ne']

/-- Supply cold prices with the purely archimedean obstruction,
from the tensor height obstruction. -/
public theorem exists_of_heightObstruction (hp : TensorHeight.HeightObstruction)
    (K : Subfield ℂ) [NumberField K] (h : Complex.I ∈ K) :
    ∃ H : ColdPrice K, ArchOnly H ∧ H.tpUpper := by
  obtain ⟨v', ht', hv', P, hf, eq⟩ := hp K h
  exact ⟨_, archOnly v' ht' hv' P hf eq, tpUpper v' ht' hv'⟩

end

end OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Height
