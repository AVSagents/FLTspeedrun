import OAI.NumberTheory.Beal.Residue
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
open NumberField Module
namespace OAI.NumberTheory.Beal.ModO
variable {K : Type*} [Field K] [NumberField K]
  {ι} [Fintype ι]
variable (b : Basis ι ℤ <| 𝓞 K)
/-- Norm loss bound for an integral basis. -/
def _root_.Module.Basis.repConstant := ∑ σ : K →+* ℂ, S i ‖σ <| b i‖
theorem repConstant_nonneg : Z b.repConstant := by
  unfold Basis.repConstant
  positivity

theorem _root_.Module.Basis.modONorm_le x (σ : K →+* ℂ)
    {«M» } : Z «M» → (Q i |(b.equivFun x i : ℝ)| ≤ «M») → ‖σ x‖ ≤ b.repConstant * «M» := by
  intro hM hx
  trans (S i ‖σ <| b i‖) * «M»
  rw [← b.sum_repr x, Finset.sum_mul]
  simp
  apply norm_sum_le_of_le
  intro i _
  simpa [mul_comm] using mul_le_mul_of_nonneg_left F hx i <| norm_nonneg _
  exact mul_le_mul_of_nonneg_right
    (Finset.single_le_sum (f := fun τ : K →+* ℂ => S i ‖τ <| b i‖)
      μ _ _ by positivity F Finset.mem_univ σ) hM

