module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.FlexTopology
public import OAI.NumberTheory.Transcendence.Tensor.Price.Sums

/-!
# Plane prices and shared labels

Use ordinary prices for the trivial absolute value. The direct sum law
already gives the needed summation estimate. Tightness prescribes the
price of wires, and the cap argument will determine the width of every
nonempty set from these prices.
-/

@[expose] public section
noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Flat
open OAI.NumberTheory.ExtendedRiemannHypothesis
open scoped Classical
abbrev sh (s : Finset Plane) (I : Type) := Layout.shared (fun x : s => x.val) I
lemma log_two : 0 < Real.log 2 := Real.log_pos (by norm_num)
lemma bits_log I : bits I * Real.log 2 = Real.log (Nat.card I) := by
  rw [bits, Real.logb, div_mul_cancel₀ _ log_two.ne']

/-- Paying the prescribed cost of wires. -/
def Tight (W : Finset Plane → ℝ) : Prop := ∀ a b, W {a,b} = dist a b

/-- A bound in bits for every tight price. -/
def ProfileBound {K X} [Field K] [Finite X] (L : Layout ..)
    (T : X → K) (p : ℝ) := ∀ {W} (P : Price W <| trivAV K), Tight W → P.val L T ≤ ↑(p * Real.log 2)

variable {K : Type} [Field K] {W : Finset Plane → ℝ} (P : Price W (trivAV K)) in
lemma val_sh {s : Finset Plane}
    (hs : s.Nonempty) (I : Type) [Finite I] [Nonempty I] :
    P.val (sh s I) (shared _ _ K) = ↑(W s * Real.log (Nat.card I)) := by
  simp_all [hs.to_subtype, sh, P.val_shared]

/-! ### Dropping labels -/

section
variable {K : Type} [CommSemiring K] {s t : Finset Plane} {I : Type} [Fintype I]
  {a b : Plane}

/-- A special restriction by pushforward, useful also for integral
kernels with controlled error amplification. -/
def Push {X Y} [Fintype X] [Fintype Y]
    (L : Layout Plane X) (T : X → K) (M : Layout Plane Y) (U : Y → K) :=
  ∃ f, L.Local M f ∧ ∀ g : Y → K, ∑ x, T x * g (f x) = ∑ y, U y * g y

namespace Push
variable {X Y : Type} [Fintype X] [Fintype Y]
variable {L : Layout Plane X} {M : Layout Plane Y} {T : X → K} {U : Y → K}


lemma sh_drop (h : t ⊆ s) (ht : t.Nonempty) :
    Push (sh s I) (shared _ _ K) (sh t I) (shared _ _ K) := by
  have := ht.to_subtype
  have := (ht.mono h).to_subtype
  refine ⟨fun x i => x ⟨_, h i.property⟩, fun _ _ _ r i e => r _ e, fun g => ?_⟩
  rw [Layout.sum_shared_mul (fun x : s → I => g (fun i => x ⟨_, h i.property⟩)),
    Layout.sum_shared_mul]

lemma wire_mul (g : I × I → K) : ∑ x, wire I K x * g x = ∑ i, g (i, i) := by
  simp [Fintype.sum_prod_type, wire]

lemma sh_wire (ha : a ∈ s) (hb : b ∈ s) :
    Push (sh s I) (shared _ _ K) (Layout.wire a b I) <| wire I K := by
  have : Nonempty ↥s := .intro ⟨a, ha⟩
  use fun x => (x ⟨_, ha⟩, x ⟨_, hb⟩), fun _ _ _ r => ⟨r ⟨_, ha⟩, r ⟨_, hb⟩⟩
  exact fun g => by rw [Layout.sum_shared_mul _, wire_mul]
end Push
end
end OAI.NumberTheory.Transcendence.Tensor.Flat
