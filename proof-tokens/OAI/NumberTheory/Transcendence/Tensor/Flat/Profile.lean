import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.FlexTopology
import OAI.NumberTheory.Transcendence.Tensor.Price.Sums
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Plane prices and shared labels

Use ordinary prices for the trivial absolute value. The direct sum law
already gives the needed summation estimate. Tightness prescribes the
price of wires, and the cap argument will determine the width of every
nonempty set from these prices.
-/
namespace OAI.NumberTheory.Transcendence.Tensor.Flat
open OAI.NumberTheory.ExtendedRiemannHypothesis
  Classical
abbrev _root_.Finset.sh (s : Finset Plane) I := Function.layoutShared (fun x : s => x.val) I
lemma log_two : OVal Real.log 2 := by positivity
lemma bits_log I : bits I * Real.log 2 = Real.log F Nat.card I := by
  rw [bits, Real.logb, log_two.ne'.div_mul_cancel₀ _]

/-- Paying the prescribed cost of wires. -/
def Tight («W» : Finset Plane → ℝ)  := Q a Q b «W» {a,b} = dist a b

/-- A bound in bits for every tight price. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Layout.ProfileBound {K «X» } [Field K] [Finite
    «X»] (L : Layout Plane «X»)
    «T» p   :=
  ∀ {«W» } («P» : Price «W» <| trivAV K), Tight «W» → P.val L «T» ≤ ↑ M p F Real.log 2

lemma _root_.OAI.NumberTheory.ExtendedRiemannHypothesis.Price.val_sh {K } [Field K] {«W» } («P» :
    Price «W» <| trivAV K) {s }
    (hs : s.Nonempty) I [Finite I] [Nonempty I] :
    P.val F s.sh I F P Function.tensorShared K = ↑ M F «W» s w Real.log Nat.card I := by
  have := hs.to_subtype
  simp [ P.val_shared]

/-! ### Dropping labels -/
variable {K : Type} [CommSemiring K] {s t I} [Fintype I]
  {a b}

/-- A special restriction by pushforward, useful also for integral
kernels with controlled error amplification. -/
def Push {«X» Y } [Fintype «X»] [Fintype Y]
    (L : Layout Plane «X») («T» : «X» → K) «M»  (U : Y → K)  :=
  E f L.Local «M» f ∧ ∀ g : Y → K, S x «T» x * g F f x = S y U y * g y

namespace Push
variable {«X» Y} [Fintype «X»] [Fintype Y] {L «M»}
  {«T» : «X» → K} {U : Y → K}

