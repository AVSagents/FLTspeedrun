import OAI.M143
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal
open NumberField OAI.NumberTheory.Transcendence.Arith ProbeCalculus
variable {K} [Field K] [NumberField K]
  {v : FinPlace K} {κ} {L : ScaledModel v κ} {«W» : World L.series}
  {s t}
theorem ScaledModel.RealizesProfile.untwist {c f }
    {τ : Gal(K/ℚ)} {x }
    (hx : L.RealizesProfile «W» c f <| τ⁻¹ • x) : W.Typed c.I x ∧ W.At 0 x := smul_inv_smul τ x ▸
      ⟨hx.typed.map μ _ z τ • z, hx.floor.map μ _ z τ • z⟩

namespace ScaledModel.Feeds
variable {c x y}
@[simp] theorem zero : L.Feeds «W» c s t 0 := .exact World.hasTapMod_zero

variable {α} {z : α → W.Val F 𝓞 K} {d}

theorem pointwise_sum (h : Local i d L.Feeds «W» c s t <| z i) :
    L.Feeds «W» c s t μ j «w» fee i  d z i j «w» := by
  suffices L.Feeds «W» c s t fee i d z i by simpa [← Finset.sum_apply]
  classical
  induction d using Finset.induction_on with
  | empty => simp
  | insert i d hi ih =>
    simpa [hi.sum_insert] using (h i <| by simp).add <| by simp_all
end ScaledModel.Feeds

namespace Packet
open  Matrix
/-- Packet output supplied from markers on both leaves. -/
theorem feeds_out {q A } («P» : Packet ..)
    (x : W.Val _) (a : A) {h } (le : 4*t ≤ h)
    (hx : Q b Q «k» L.RealizesProfile «W» w Cone.Sector.cutFull P.angle.side b G V P.angle.leaf
        s.band up 0 h μ i «w» s.σ⁻¹ • P.sig a b «k» G x i «w»)
    («k» : Fin q) : L.Feeds «W» P.angle.cut s t μ i «w» P.out a «k» <| x i «w» := by
  let y b i «w» := P.leaf a |>.sig <| x i «w» a b
  let z b i «w» := P.stage.M *ᵥ y b i «w»
  have hy j l : L.Feeds .. := .mul le G hx false j <| hx true l
  have hz j l : L.Feeds «W» P.angle.cut s t μ i «w» z false i «w» j * z true i «w» l
  simp [z, Matrix.mulVec, dotProduct, Finset.sum_mul, Finset.mul_sum]
  refine ScaledModel.Feeds.pointwise_sum k k ScaledModel.Feeds.pointwise_sum k k J
  simp_rw [mul_mul_mul_comm ..]
  exact hy .. |>.smul _
  unfold out Stage.gate
  refine ScaledModel.Feeds.pointwise_sum k k ScaledModel.Feeds.pointwise_sum k k J
  split_ifs
  tauto
  exact hz .. |>.smul P.stage.δ
  exact .exact World.hasTapMod_zero
