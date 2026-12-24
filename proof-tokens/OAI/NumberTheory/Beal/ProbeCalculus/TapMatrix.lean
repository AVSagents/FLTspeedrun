import OAI.NumberTheory.Beal.SectorTap.Basic
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal.ProbeCalculus.World
open NumberField Matrix
variable {ι} {«u» : Ultrafilter ι} {L : Series «u»} {«W» : World L}
  {K} [Field K] {c d m}
/-- Multiplication scaling the modulus too. -/
lemma HasTapMod.natCast_mul {x : W.Val k 𝓞 K} (h : W.HasTapMod c d m x) n :
    W.HasTapMod c d M m n μ i «w» T n F 𝓞 K * x i «w» where
  typed := h.typed.map _
  floor := h.floor.map _
  send φ hφ := h.send (ν i φ i |>.comp <| AddMonoidHom.mulLeft n) <| by
    intro i z
    change φ i M n _ = 0
    rw [← nsmul_eq_mul, ← mul_smul, mul_comm n, hφ]

variable {A «B» : Type} [Fintype «B»] {x : W.Val («B» → 𝓞 K)}
lemma _root_.Matrix.hasTapMod_mulVec «M»
    (h : Q j W.HasTapMod c d m μ i «w» x i «w» j) («k» : A) :
    W.HasTapMod c d m μ i «w» («M» *ᵥ x i «w») «k» :=
        hasTapMod_pointwise_sum μ j _ h j |>.mul_left
      _

lemma _root_.IsUnit.hasTapMod_mulVec_iff [DecidableEq «B»] {«M» : Matrix «B» ..} (hM : IsUnit «M») :
    (Q j W.HasTapMod c d m μ i «w» («M» *ᵥ x i «w») j) ↔
      Q j W.HasTapMod c d m μ i «w» x i «w» j := by
  refine mk J «M».hasTapMod_mulVec
  obtain ⟨«M», rfl⟩ := hM
  intro h
  simpa  using Matrix.hasTapMod_mulVec (A := «B») ↑«M»⁻¹ h
