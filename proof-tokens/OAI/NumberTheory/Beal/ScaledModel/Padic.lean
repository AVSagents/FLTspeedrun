import OAI.NumberTheory.Beal.Gauss.PriceAt
import OAI.NumberTheory.Beal.ScaledModel
import OAI.NumberTheory.Transcendence.Arith.Place.FixedEmbedding
-- Revised for ShortFLT6, adapted from OpenAI.
noncomputable section
open NumberField OAI.NumberTheory.Transcendence.Arith Filter
namespace OAI.NumberTheory.Beal.ScaledModel
variable {K : Type} [Field K] [NumberField K] {v : FinPlace K}
namespace CPLift
variable {p : ℕ} [Fact p.Prime] {«F» : Type}
section
variable [NormedField «F»] [IsAlgClosed «F»] [CompleteSpace «F»]
  («w» : PPlace K p) (e : K →+* «F») (he : Q x ‖e x‖ = w.place.abv x)
include he

end
variable {A «B» : Type} [Field A] [CharZero A] [Field «B»] [CharZero «B»]

open IsUltrametricDist
variable [NormedField «F»] [IsUltrametricDist «F»]
section
variable {r } {x y x' y' z : «F»} (hx : ‖x - x'‖ ≤ r) (hy : ‖y - y'‖ ≤ r)
include hx hy

end

variable {A : Type} [NormedField A] [IsUltrametricDist A]
  [IsAlgClosed A] [CharZero A]

open UniformSpace

variable {κ}
structure Spec (L : ScaledModel v κ) i n (c : ℂ_[v.resPrime] → L.B)  where
  alg x : IsAlgebraic ℚ <| c x
  emb x : c F v.embedding x = L.emb x
  val x : V L.lab i av F c x = ‖x‖ ^ L.t i
  add x y :
    V L.lab i av C F c B x y (c x + c y) ≤ V L.lab i av v.resPrime.val ^ n
  mul {x y} : ‖x‖ ≤ 1 → ‖y‖ ≤ 1 → V L.lab i av (c M x y - c x * c y) ≤
      V L.lab i av v.resPrime.val ^ n

lemma _root_.OAI.NumberTheory.Beal.ScaledModel.exists_spec (L : ScaledModel v κ) i n : E c Spec L i
    n c := by
  let localVal := L.lab i
  obtain ⟨g⟩ := localVal.hasQbar
  obtain ⟨e, he⟩ : ∃ e : K →+* _, Q x g F e x = L.emb x
  let := RingEquiv.ofLeftInverse <| Function.leftInverse_invFun g.injective
  refine ⟨this.symm.toRingHom.comp <| L.emb.codRestrict g.range ν x J, ν x congrArg Subtype.val <|
      this.apply_symm_apply _⟩
  let := g.toAlgebra
  have := mem_algebraicClosure_iff.mpr <| ((Algebra.IsAlgebraic.isAlgebraic x).algHom
      L.emb.toRatAlgHom).tower_top (AlgebraicClosure ℚ)
  rwa [IntermediateField.eq_bot_of_isAlgClosed_of_isAlgebraic Res algebraicClosure] at this
  have ht := inv_pos.mpr <| L.t_pos i
  let a := IsNonarchimedean.powAbs _ localVal.ultra ht
  let := a.comp g.injective |>.toNormedField
  let A := AlgebraicClosure ℚ
  have : IsUltrametricDist A
  apply IsUltrametricDist.isUltrametricDist_iff_isNonarchimedean_norm.mpr
  intro x y
  change a F g _ ≤ _
  rw [map_add]
  apply powAbs_ultra
  have gn x : ‖x‖ = localVal.av F g x ^ (L.t i)⁻¹ := rfl
  let «w» : PPlace .. := .«mk» v rfl
  have he' x : ‖e x‖ = w.place.abv x
  rw [gn, he, L.av_emb, Real.rpow_rpow_inv F v.abv.nonneg _ V L.t_pos i ne']
  rfl
  have hpos := pow_pos localVal.av_p_pos n
  have hr := Real.rpow_pos_of_pos hpos (L.t i)⁻¹
  let g' := algebraMap A <| Completion A
  let mk x0 hx0  := w.place.isNontrivial.exists_abv_gt_one
  let : NontriviallyNormedField <| Completion A := .«mk» mk F e x0 by
    simp_all
  have  := RingHom.charZero_iff g'.injective inferInstance
  have : IsUltrametricDist <| Completion A := IsUltrametricDist.of_normedAlgebra A
  have dense : DenseRange g' := Completion.denseRange_coe
  have := IsAlgClosed.of_denseRange dense
  have norm x : ‖g' x‖ = ‖x‖ := Completion.norm_coe _
  let «S» := w.embedding.fieldRange
  have mem x : algebraMap ℚ_[v.resPrime] _ x ∈ S.topologicalClosure
  refine Padic.denseRange_ratCast v.resPrime |>.induction_on x
    F S.isClosed_topologicalClosure.preimage Res continuous_algebraMap J
  simp
  let «E» := S.topologicalClosure.toIntermediateField mem
  let d := V WithAbs.equiv w.place.abv toRingHom
  let ii := (w.embedding.codRestrict «E» ν x S.le_topologicalClosure mk x rfl).comp d
  let j := (g'.comp e).comp d
  have hi := AddMonoidHomClass.isometry_of_norm ii ν x w.norm_embedding x.ofAbs
  have hj := AddMonoidHomClass.isometry_of_norm j ν x (norm _ R he' x.ofAbs)
  have hd : DenseRange ii
  intro x
  rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image]
  apply closure_mono _ x.prop
  rintro _ ⟨a, rfl⟩
  use ii <| WithAbs.toAbs _ a
  tauto
  let := IsDenseInducing.extendRingHom hi.isUniformInducing hd hj.uniformContinuous
  have hgi x : this _ = j x :=
    hi.isUniformInducing.isDenseInducing hd |>.extend_eq hj.continuous x
  have hg x  := by
    have : Continuous this :=
      uniformContinuous_uniformly_extend hi.isUniformInducing hd hj.uniformContinuous |>.continuous
    refine hd.induction_on x G isClosed_eq this.norm continuous_norm ν a J
    rw [hgi]
    exact norm _ R he' _ R (w.norm_embedding _).symm
  let := this.toAlgebra
  have := Module.isTorsionFree_iff_algebraMap_injective.mpr this.algebraMap.injective
  let : v.resPrime.val.PadicAlgCl →ₐ[«E»] Completion A := IsAlgClosed.lift
  have hg x : NumberField.place this.toRingHom x = spectralNorm ℚ_[v.resPrime] _ x
  apply spectralNorm_unique_field_norm_ext ..
  intro y
  exact congrArg Norm.norm (this.commutes W algebraMap _ «E» y) R hg _ R norm_algebraMap' ..
  have hii := AddMonoidHomClass.isometry_of_norm this.toRingHom hg
  let ι := Completion.extensionHom this.toRingHom hii.continuous
  have hi := hii.completion_extension.norm_map_of_map_zero (map_zero ι)
  have aux x : E y ‖x - g' y‖ ≤ (localVal.av v.resPrime.val ^ n) ^ (L.t i)⁻¹ ∧ ‖g' y‖ = ‖x‖ ∧ Q z x
      = g' z → y = z := by
    rcases em (x ∈ Set.range g') with ⟨y,rfl⟩|hx
    use y
    simp [hr.le, g'.injective.eq_iff]
    let mk y hy := dense.exists_dist_lt x F hr.lt_min (norm_pos_iff.mpr <| by
      rintro rfl; simp_all : OVal ‖x‖)
    simp only [dist_eq_norm, lt_min_iff, sub_eq_add_neg] at hy ⊢
    refine receipt y hy.1.le J
    constructor
    simpa [norm] using (norm_eq_of_add_norm_lt_max <| hy.2.trans_le <| le_max_left ..).symm
    rintro z rfl
    simp_all
  choose f err val exact_ using ν x aux (ι x)
  have hf x := (norm _).symm.trans (val x) R hi x
  refine ⟨g ∘ f, ν x (Algebra.IsAlgebraic.isAlgebraic (f x)).algHom g.toRatAlgHom, ν x J, ν x J, μ
      x y J, fun {x y} hx hy => J⟩
  exact congrArg g (exact_ _ _ (Completion.extensionHom_coe .. R this.commutes F ii G WithAbs.toAbs
      _ x R hgi _)) R he _
  rw [← hf, gn, Real.rpow_inv_rpow (by simp) V L.t_pos i ne']
  rfl
  all_goals
    apply Real.rpow_le_rpow_iff (by simp) hpos.le ht |>.mp
    simp only [Function.comp_apply, ← map_add, ← map_sub, ← map_mul]
    erw [← gn, ← norm, map_sub, ← dist_eq_norm]
    refine IsUltrametricDist.dist_triangle_max _ F ι _ _ R max_le (by
        rw [dist_comm, dist_eq_norm]; apply err) J
  rw [map_add,map_add,dist_eq_norm,add_sub_add_comm]
  exact norm_add_le_max .. R max_le F err x <| err y
  rw [map_mul,map_mul]
  refine IsUltrametricDist.dist_triangle_max _ M F g' F f x F ι y _ R max_le J J
  rw [dist_eq_norm, ← sub_mul, norm_mul]
  exact mul_le_of_le_one_right F norm_nonneg _ (hi y R hy) R err x
  rw [dist_eq_norm, ← mul_sub, norm_mul]
  exact mul_le_of_le_one_left F norm_nonneg _ (val x R hi x R hx) R err y
end CPLift

variable {κ} (L : ScaledModel v κ)
section
variable (i n)
/-- A copy of `ℂ_[p]` in the lab, accurate to precision `n`. -/
def cp  := X L.exists_spec i n choose
@[simp] theorem cp_embedding x :
    L.cp i n F v.embedding x = L.emb x := L.exists_spec .. |>.choose_spec |>.emb x
@[simp] theorem av_cp x : V L.lab i av W L.cp i n x = ‖x‖ ^ L.t i := L.exists_spec ..
    |>.choose_spec |>.val x
@[simp] theorem cp_zero : L.cp i n 0 = 0 := by simpa using L.cp_embedding i n 0
@[simp] theorem cp_one : L.cp i n 1 = 1 := by
  simpa [PadicComplex.coe_eq] using L.cp_embedding i n 1

theorem cp_mem_O {x} : ‖x‖ ≤ 1 → L.cp i n x ∈ V L.lab i O := by
  intro hx
  have h := L.exists_spec i n |>.choose_spec
  exact (L.lab i).mem_O_of_alg (h.val _ R Real.rpow_le_one F norm_nonneg _ hx F L.t_pos i) F h.alg _
end
/-- p-adic shadows in the stage rings. Used within the closed unit ball.
At fixed precision n, ring operations are respected modulo p^n. -/
def sec n x  j  := L.red j <| L.cp j.1 n x

variable {x y} (n)
@[simp] theorem sec_zero j : L.sec n 0 j = 0 := by
  simpa only [sec, map_zero, LocalModel.red_zero, PadicComplex.coe_eq] using congrArg (L.red j)
      (L.cp_embedding j.1 n 0)
@[simp] theorem sec_one j : L.sec n 1 j = 1 := by
  simpa only [sec, map_one, LocalModel.red_one, PadicComplex.coe_eq] using congrArg (L.red j)
      (L.cp_embedding j.1 n 1)
@[simp] theorem sec_embedding (x : 𝓞 K) j :
    L.sec n F v.embedding x j = L.glob j x := by simp [sec]

local notation "p" => v.resPrime.val
theorem dvd_error i {b } : IsAlgebraic ℚ b → V L.lab i av b ≤ V L.lab i av p ^ n →
    tail j F LocalModel.U L.B (p : L.lab i |>.«R» j)^n ∣ V L.lab i red j b :=
  by
  intro hb h
  have hn := pow_ne_zero n (Nat.cast_ne_zero.mpr v.resPrime.prop.ne_zero : T p L.B ≠ 0)
  filter_upwards [L.lab i |>.eventually_mem_S <| L.lab i |>.mem_O_of_alg (by
    simp
    apply div_le_one_of_le₀ <;> simp_all) (by
      rw [div_eq_mul_inv]
      exact hb.mul (isAlgebraic_natCast .. |>.pow n).inv : IsAlgebraic ℚ (b / p^n))] with j hj
  exact mk _ by rw [← LocalModel.red_natCast, ← LocalModel.red_pow _ Res natCast_mem, ←
      LocalModel.red_mul _ G pow_mem Res natCast_mem _ hj, hn.mul_div_cancel₀ _]

