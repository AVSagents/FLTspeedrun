import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Arch
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Interface lemmas for the product formula
-/
namespace OAI.NumberTheory.ExtendedRiemannHypothesis.ColdPrice
open OAI.NumberTheory.Transcendence Tensor Arith
variable {K A «X»} [Field K] [NumberField K] [Field A] [Finite «X»]
/-- For any place, regardless of test, there exist samples. -/
lemma ProductFormulaAt.sample_nonempty {H : ColdPrice A} {i }
    (h : H.ProductFormulaAt i) {t } (ht : OVal t) (v : FinPlace K) :
    Nonempty <| H.Sample i t v := by
  obtain ⟨«P», _⟩ := h G Layout.atom 0 Unit
    (one_ne_zero <| congrFun · ()) G Function.const _ isIntegral_one _ ht
  exact ⟨«P» mk v Finset.mem_singleton_self v⟩

/-- Product formula indexed by any finite type of distinct places. -/
lemma ProductFormulaAt.query {H } {i : K →+* A}
    (h : H.ProductFormulaAt i) L {«T» : «X» → K}
    (hn : «T» ≠ 0) (hi : Q x IsIntegral ℤ <| «T» x) {I : Type} [Fintype I]
    {v: I → FinPlace K} (hv : v.Injective) {t } : OVal t → ∃ «P» : Q j Sample H i t <| v j,
      Z S j (v j).place.weight * ((«P» j).price.real L (i ∘ «T») - H.real L (i ∘ «T»)) +
        t * «T».priceArch := by
  intro ht
  classical
  let := Finset.univ.image v
  let mk «P» hP := h L hn hi this ht
  let : I ≃ this := .ofBijective ν j by
    use v j
    simp [this] ⟨
    names _ _ h hv <| congrArg Subtype.val h,
    by
      intro mk _ hx
      grind⟩
  rw [← this.sum_comp] at hP
  tauto
