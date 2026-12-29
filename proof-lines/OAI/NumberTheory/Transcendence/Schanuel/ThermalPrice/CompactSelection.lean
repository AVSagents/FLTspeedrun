module -- Revised for ShortFLT9, adapted from OpenAI.
public import Mathlib.Topology.Algebra.InfiniteSum.Real
public import Mathlib.Tactic.Linarith

/-!
## A simultaneous selection trick with no measures

Continuous scores f on a compact space of solutions. We can find a
solution with nonnegative score. Furthermore we can simultaneously
saturate all spendable nonpositive penalties, where to score_approx a penalty
it suffices to dominate a score approximately *on adding translates*.

Convolution supplies the additivity trick.

-/

@[expose] public noncomputable section
namespace OAI.NumberTheory.Transcendence.Schanuel.ThermalPrice
structure ScoreSystem (A : Type*) [AddCommMonoid A] (X : Type*) where
  shift : A → X → X
  base (x) : shift 0 x = x
  compose (a b x) : shift (a+b) x = shift a (shift b x)
  score : AddSubmonoid (X → ℝ)
  stable {f} : f ∈ score → ∀ a, f ∘ shift a ∈ score
  win {f} : f ∈ score → ∃ x, 0 ≤ f x

namespace ScoreSystem
variable {A : Type*} [AddCommMonoid A] {X : Type*} (E : ScoreSystem A X)
/-- Spendable: some sum of translates, up to arbitrarily small
error per term, dominates a score function. -/
def ScoreApprox (f : X → ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ (I : Type) (_ : Fintype I) (_ : Nonempty I) (a : I → A), ∃ g ∈ E.score,
      ∀ x, g x ≤ ∑ i, (f (E.shift (a i) x) + ε)

lemma score_approx {f} (h : f ∈ E.score) : E.ScoreApprox f :=
  fun ε he => ⟨Unit, inferInstance, inferInstance, fun _ => 0, f, h, fun x => by simp
      [E.base, he.le]⟩

lemma add {f g} : E.ScoreApprox f → E.ScoreApprox g → E.ScoreApprox (f + g) := by
  intro hf hg ε he
  obtain ⟨I,_,_,a,F,hF,fF⟩ := hf _ <| half_pos he
  obtain ⟨J,_,_,b,G,hG,gG⟩ := hg _ <| half_pos he
  use I × J, inferInstance, inferInstance, fun p => a p.1 + b p.2, ∑ j, F ∘ E.shift (b j) + ∑ i, G ∘
    E.shift (a i), E.score.add_mem (E.score.sum_mem fun _ _ => E.stable hF _)
      <| E.score.sum_mem fun _ _ => E.stable hG _
  intro
  simp
  apply (add_le_add (Finset.sum_le_sum fun _ _ => fF _) <| Finset.sum_le_sum fun _ _ => gG _).trans
  rw [Finset.sum_comm, Fintype.sum_prod_type, ← Finset.sum_add_distrib]
  exact Finset.sum_le_sum <| fun i _ => by
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_le_sum fun j _ => by
      simpa [← E.compose, ← E.compose, add_comm _ <| a i] using le_of_eq <| by ring

variable [TopologicalSpace X] [CompactSpace X]
lemma pick {f} (cf : Continuous f) (hf : E.ScoreApprox f) : ∃ x, 0 ≤ f x := by
  obtain ⟨y,_⟩ := E.win E.score.zero_mem
  obtain ⟨x,_,hx⟩ := isCompact_univ.exists_isMaxOn ⟨y,trivial⟩ cf.continuousOn
  refine ⟨x, ?_⟩
  by_contra! h
  obtain ⟨I,_,_,a,g,hg,hgf⟩ := hf (-f x / 2) (by linarith)
  obtain ⟨z,hz⟩ := E.win hg
  apply not_lt_of_ge (hz.trans (hgf z))
  refine Finset.sum_neg (fun i _ => ?_) Finset.univ_nonempty
  have : f (E.shift (a i) z) ≤ f x := hx trivial
  linarith

/-- Spendable, continuous, nonpositive. -/
def penalties (E : ScoreSystem A X) : AddSubmonoid (X → ℝ) where
  carrier := {g | E.ScoreApprox g ∧ Continuous g ∧ ∀ x, g x ≤ 0}
  zero_mem' := ⟨E.score_approx E.score.zero_mem, continuous_const, fun _ => le_rfl⟩
  add_mem' hf hg := ⟨E.add hf.1 hg.1, hf.2.1.add hg.2.1,
    fun x => add_nonpos (hf.2.2 x) (hg.2.2 x)⟩


end ScoreSystem
end OAI.NumberTheory.Transcendence.Schanuel.ThermalPrice
