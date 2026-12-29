module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Beal.JetBounds.JetLaws
open scoped Classical
@[expose] public noncomputable section
namespace OAI.NumberTheory.Beal
open NumberField OAI.NumberTheory.Transcendence.Arith ProbeCalculus Cone Profile Filter
variable {K : Type} [Field K] [NumberField K] {v : FinPlace K}
variable {κ : ℝ} {L : ScaledModel v κ} {W : World L.series} {s : Slot K} {t : ℝ}


variable {c f} {τ : Gal(K/ℚ)} in
theorem ScaledModel.RealizesProfile.untwist {x}
    (hx : L.RealizesProfile W c f <| τ⁻¹ • x) : W.Typed c.I x ∧ W.At 0 x := smul_inv_smul τ x ▸
      ⟨hx.typed.map fun _ z => τ • z, hx.floor.map fun _ z => τ • z⟩

namespace ScaledModel.Feeds
variable {c : Cut} {x y : W.Val (fun _ => 𝓞 K)}
@[simp] theorem zero : L.Feeds W c s t 0 := .exact World.hasTapMod_zero


theorem sub (hx : L.Feeds W c s t x) (hy : L.Feeds W c s t y) : L.Feeds W c s t (x-y) := by
  simpa only [sub_eq_add_neg] using hx.add (by
    simpa only [neg_one_smul] using hy.smul (-1))

variable {α : Type*} {z : α → W.Val (fun _ => 𝓞 K)} {d : Finset α}


theorem pointwise_sum (h : ∀ i ∈ d, L.Feeds W c s t (z i)) :
    L.Feeds W c s t (fun j w => ∑ i ∈ d, z i j w) := by simpa only [← Finset.sum_apply] using
        (show L.Feeds W c s t (∑ i ∈ d, z i) from by
      induction d using Finset.induction_on with
      | empty => simp
      | @insert i d hi ih =>
        simpa [Finset.sum_insert hi] using (h i (by simp)).add (ih fun j hj => h j (by simp [hj])))
theorem basal (hx : L.Feeds W c s t x) : W.Typed c.I x ∧ W.At 0 x := by
  induction hx with
  | exact hx => exact ⟨hx.typed, hx.floor⟩
  | add _ _ ih jh => exact ⟨ih.1.add jh.1, ih.2.add jh.2⟩
  | smul _ a ih => exact ⟨ih.1.map fun _ z => a * z, ih.2.map fun _ z => a * z⟩
  | @mul a _ _ _ _ _ _ hx hy =>
    exact ⟨(hx.untwist.1.mono a.left_le).mul (hy.untwist.1.mono a.right_le),
      hx.untwist.2.mul hy.untwist.2⟩
end ScaledModel.Feeds

namespace Packet
open scoped Matrix
/-- Packet output supplied from markers on both leaves. -/
theorem feeds_out {q A} (P : Packet K ..)
    (x : W.Val _) (a : A) {h} (le : 4*t ≤ h)
    (hx : ∀ b k, L.RealizesProfile W (.full <| P.angle.side b)
        (P.angle.leaf s.band |>.up 0 h)
        fun i w => s.σ⁻¹ • P.sig a b k (x i w))
    (k : Fin q) : L.Feeds W P.angle.cut s t fun i w => P.out a k <| x i w := by
  let y (b i w) := (P.leaf a).sig (x i w a b)
  let z (b i w) := P.stage.M *ᵥ y b i w
  have hy (j l) : L.Feeds .. := .mul le (hx false j) (hx true l)
  have hz (j l) : L.Feeds W P.angle.cut s t (fun i w => z false i w j * z true i w l) := by
    simp only [z, Matrix.mulVec, dotProduct, Finset.sum_mul]
    simp only [Finset.mul_sum]
    refine ScaledModel.Feeds.pointwise_sum fun j' _ => ?_
    refine ScaledModel.Feeds.pointwise_sum fun l' _ => ?_
    simp_rw [mul_mul_mul_comm (P.stage.M j j') _ (P.stage.M l l') _]
    exact (hy j' l').smul (P.stage.M j j' * P.stage.M l l')
  unfold out Stage.gate Stage.mul
  refine ScaledModel.Feeds.pointwise_sum fun j _ => ?_
  refine ScaledModel.Feeds.pointwise_sum fun l _ => ?_
  split_ifs
  · exact hz j l
  · exact (hz j l).smul P.stage.δ
  · exact ScaledModel.Feeds.zero
end Packet
end OAI.NumberTheory.Beal
