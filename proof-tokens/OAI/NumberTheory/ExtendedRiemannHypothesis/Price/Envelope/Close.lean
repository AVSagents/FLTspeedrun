import OAI.M234
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Envelope.Wire
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
/-!
# From wire tightness to shared-label tightness

Use the cap construction from
`OAI.NumberTheory.Transcendence.Tensor.Flat.Upgrade`. Its zero-one
mask is defined over the number field and locally integral, so a price
below cost pays at most its cold price. The shared cap comparison
then converts wire tightness to a lower bound on every label.
-/

namespace OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope
section
open OAI.NumberTheory.Transcendence.Tensor Flat Flat.Cap
variable {K} [Field K] [CharZero K] {H}
    {v : AbsoluteValue K ℝ} {p : FlexPrice Plane v}

  (I) [Fintype I] [Nonempty I] {s : Finset Plane}
/-- Wire tightness and cost domination give the shared-label lower bound. -/
theorem _root_.OAI.NumberTheory.ExtendedRiemannHypothesis.ColdPrice.WireTight.envelopeLe_shared:
    H.BelowCost p → ColdPrice.WireTight H p → s.Nonempty →
    ↑ M s.flatWidth w Real.log Fintype.card I ≤
      p.val F Subtype.val.layoutShared I W Function.tensorShared s I K := by
  intro hp hw hs
  apply hs.capLe_shared I _ _
  intro «X» _ _ L «k» r hi tp
  exact Layout.envelopeUpper hp _ (ν i by grind) R tp H.toPrice
      Plane.width_pair
  intro a b «J» _ _
  rw [hw, H.val_wire, Plane.width_pair]
end

/-!
# Thermalization of the height bound

The height obstruction and the cap construction yield the desired
product formula at each field of interest (for the very same cold
price).
-/
variable {K} [Field K] [NumberField K]
/-- Wire-tight admissible prices have the full direct sum law. -/
def upgrade {H } {v : AbsoluteValue K ℝ}
    (p : H.Points v) (hw : ColdPrice.WireTight H p.val) : v.PlanePrice := ⟨p.val,
      H.width_nonneg,
      H.width_singleton,
      names hs hL hb le_antisymm (p.property.2 _ hs hL _) <| p.val.le_block_of_shared hs G
          H.width_nonneg _ hs (names I _ _ hw.envelopeLe_shared I p.property.1 hs) hL hb⟩

def Setting.samples («C» : Setting K)
    (p : C.Space) (hw : Q v C.H.WireTight V p v val) (v : C.s) :
    C.H.Sample F RingHom.id K C.t v := ⟨_,
    upgrade _ <| hw v,
    C.av_apply v,
    μ L _ Transcendence.Tensor.Layout.envelopeUpper (p v).property.1 L⟩

/-- Existence of a cold price with the product formula inequality,
for each number field, from the height input. -/
theorem localProductFormula_of_height : Price.HeightInput → Price.LocalProductFormula := by
  intro h K _ _
  let mk H height := h K
  use H, by
    intro «X» _ L «T» hT h s t ht
    let «C» : Setting K := .«mk» H height s t ht
    open Transcendence.Tensor Setting in
    let f := C.score L «T»
    have cf : Continuous f := C.continuous_balance .. |>.add continuous_const
    have hf := C.scoreSystem.score_approx ⟨_, inferInstance, L, «T»,
        hT, h, rfl⟩
    let t (p : C.scoreSystem.penalties)  := {x | Z f x + p.1 x}
    have htc p : IsClosed <| t p := isClosed_le continuous_const <| cf.add p.property.2.1
    let mk p hx := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed t (by
      intro p q
      refine ⟨p+q, J, J⟩ <;> intro x h <;>
        simp [t] at * <;> linarith [p.property.2.2 x, q.property.2.2 x])
      (ν p by
      let r := f + p.val
      have := C.scoreSystem.win C.scoreSystem.score.zero_mem
      let receipt x _ hx := isCompact_univ.exists_isMaxOn (by tauto) (cf.add
          p.property.2.1).continuousOn
      use x
      change Z r x
      by_contra!
      let receipt I _ receipt _ a receipt g hg hgf := C.scoreSystem.add hf p.property.1 (-r x / 2)
          <| by linarith
      let mk z hz := C.scoreSystem.win hg
      apply not_lt_of_ge w hz.trans hgf z
      apply Finset.univ_nonempty.sum_neg _
      intro i _
      have : r G C.scoreSystem.shift F a i z ≤ r x := hx trivial
      unfold r at *
      linarith)
      (htc · |>.isCompact) htc
    replace hx := Set.mem_iInter.mp hx
    have sat g (hg : g ∈ C.scoreSystem.penalties) : g p = 0
    by_contra! he
    let mk n hn := exists_nat_gt <| f p / -g p
    rw [div_lt_iff₀ w neg_pos.mpr V hg.2.2 p lt_of_ne he] at hn
    have : Z f p + (n • g) p := hx ⟨_, C.scoreSystem.penalties.nsmul_mem hg n⟩
    simp at this
    linarith
    suffices hw : Q v C.H.WireTight V p v val
        by use C.samples p hw; simpa [t] using! hx 0
    intro v a b «J» _ _
    have hw0 := Transcendence.Schanuel.TensorPrice.Raw.obj_ne.mp <|
        Transcendence.Schanuel.TensorPrice.Raw.edge_ne K () () «J»
    rw [(p v).val.val_eq_real _ hw0, C.H.val_eq_real _ hw0,
      WithBot.coe_eq_coe]
    have hnz a b p v :
      C.gap W Layout.wire a b «J» G wire «J» K v p ≤ 0
    unfold gap
    rw [sub_nonpos, ← WithBot.coe_le_coe, ← (p v).val.val_eq_real _ hw0,
      ← C.H.val_eq_real _ hw0]
    apply Layout.envelopeUpper (p v).property.1
    intro
    grind [wire]
    have hnp a b p : C.wireBal «J» a b p ≤ 0 := Finset.sum_nonpos μ v _
        v.val.place.weight_pos.le.mul_nonpos_of_nonneg_of_nonpos Res hnz
    have := sat _ <| by
      refine receipt J Res C.continuous_balance hnp a b
      obtain ⟨d, rfl⟩ : E d b = a + d := mk _ add_sub_cancel .. |>.symm
      intro ε hε
      let receipt n hn h := exists_nat_gt G max 0 cap M C.t F Function.priceArch G wire «J» K ε
        |>.imp k max_lt_iff.mp
      have : NeZero n := ⟨by exact_mod_cast hn.ne'⟩
      refine ⟨n.Fin, inferInstance, inferInstance, ν i i.val • d, _,
        ⟨_, inferInstance, Layout.wire a (a + n • d) «J», _, hw0, J, rfl⟩, ν p J⟩
      grind [wire, isIntegral_one, isIntegral_zero]
      simp [Finset.sum_add_distrib]
      refine add_le_add J F hε.div_lt_iff₀.mp h
      clear this hn h
      unfold scoreSystem
      induction n
      exact hnp ..
      rename_i n ih
      have : a + d + n • d = a + u n • d := by rw [succ_nsmul',add_assoc]
      rw [Fin.sum_univ_castSucc]
      refine le_trans J (add_le_add ih le_rfl)
      simp [C.balance_shift,this]
      unfold balance
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_le_sum μ v _ J
      rw [← mul_add]
      apply mul_le_mul_of_nonneg_left _ v.val.place.weight_pos.le
      unfold gap
      simp only [FlexPrice.real, C.H.val_wire, Plane.width_pair, WithBot.unbotD_coe]
      rw [← add_sub_add_comm]
      refine sub_le_sub J J
      classical
      let := Fintype.ofFinite «J»
      rw [← WithBot.coe_le_coe]
      simp [← FlexPrice.real.eq_def, ← (p v).val.val_eq_real _ hw0, ← (p v).val.val_tmul]
      exact (p v |>.val).val_le_of_pull_contract _
        (fun ((x, z), y) => ((x, y), (y, z))) G Function.const _ 1
        (k k k ν h receipt (by simp_all) h.2 h.1.2) Res Layout.pure_const
        (by simp) <| by simp [wire]
      rw [← add_mul,dist_self_add_right,dist_self_add_right,←
          this,dist_add_right,dist_self_add_right]
      simp [← Nat.cast_smul_eq_nsmul ℝ,norm_smul]
      rw [abs_of_nonneg (by positivity)]
      grind
    unfold wireBal balance at this
    rw [Finset.sum_eq_zero_iff_of_nonpos μ «w» _
        w.val.place.weight_pos.le.mul_nonpos_of_nonneg_of_nonpos Res hnz] at this
    exact sub_eq_zero.mp <| V mul_eq_zero.mp G this v F Finset.mem_univ _ resolve_left
      v.val.place.weight_pos.ne'

