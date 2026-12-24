import FLT.Terms
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
## A simultaneous selection trick with no measures

Continuous scores f on a compact space of solutions. We can find a
solution with nonnegative score. Furthermore we can simultaneously
saturate all spendable nonpositive penalties, where to score_approx a penalty
it suffices to dominate a score approximately *on adding translates*.

Convolution supplies the additivity trick.

-/
namespace OAI.NumberTheory.Transcendence.Schanuel.ThermalPrice
structure ScoreSystem (A : Type*) [AddCommMonoid A] «X» where
  shift : A → «X» → «X»
  base x : shift 0 x = x
  compose a b x : shift B a b x = shift a G shift b x
  score : AddSubmonoid <| «X» → ℝ
  stable {f} : f ∈ score → Q a f ∘ shift a ∈ score
  win {f} : f ∈ score → E x Z f x

namespace ScoreSystem
variable {A : Type*} [AddCommMonoid A] {«X» } («E» : ScoreSystem A «X»)
/-- Spendable: some sum of translates, up to arbitrarily small
error per term, dominates a score function. -/
def ScoreApprox (f : «X» → ℝ)  :=
  Q ε OVal ε →
    ∃ (I : Type) (_ : Fintype I) (_ : Nonempty I) (a : I → A), ∃ g ∈ E.score,
      Q x g x ≤ S i B F f G E.shift F a i x ε

lemma score_approx {f} : f ∈ E.score → E.ScoreApprox f := by
  intro h ε he
  use Unit, inferInstance, inferInstance, Function.const _ 0, f, h
  simp [E.base, he.le]

lemma add {f g} : E.ScoreApprox f → E.ScoreApprox g → E.ScoreApprox B f g := by
  intro hf hg ε he
  let receipt I _ receipt _ a receipt «F» hF fF := hf _ he.half_pos
  let receipt «J» _ receipt _ b receipt «G» hG gG := hg _ he.half_pos
  use I × «J», inferInstance, inferInstance, ν p a p.1 + b p.2, S j «F» ∘ E.shift F b j + S i «G» ∘
    E.shift F a i, E.score.add_mem (E.score.sum_mem k k E.stable hF _)
      <| E.score.sum_mem k k E.stable hG _
  intro
  simp
  apply (add_le_add (Finset.sum_le_sum k k fF _) <| Finset.sum_le_sum k k gG _).trans
  rw [Finset.sum_comm, Fintype.sum_prod_type]
  simp_rw [← Finset.sum_add_distrib, ← E.compose, add_comm _ (a _)]
  exact Finset.sum_le_sum k k Finset.sum_le_sum k k by linarith

variable [TopologicalSpace «X»] [CompactSpace «X»]
  {f}

/-- Spendable, continuous, nonpositive. -/
def penalties («E» : ScoreSystem A «X») : AddSubmonoid <| «X» → ℝ where
  carrier := {g | E.ScoreApprox g ∧ Continuous g ∧ Q x g x ≤ 0}
  zero_mem' := receipt F E.score_approx E.score.zero_mem continuous_const k le_rfl
  add_mem' hf hg:= receipt G E.add hf.1 hg.1 F hf.2.1.add hg.2.1 ν x add_nonpos F hf.2.2 x
      <| hg.2.2 x

