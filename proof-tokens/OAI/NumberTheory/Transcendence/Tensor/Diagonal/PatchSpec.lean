import OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchCrossing
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Local rules and open partition functions

A rule per vertex and port matching by the map specify a summation.
Each vertex chooses one of finitely many states, which determines
its weight in the product, as well as its messages. Across each edge
the two message pairs must match, in opposite order.

An open map has certain designated stubs called legs. Its partition
function depends on the messages there. On stubs not designated, the
message must match itself.
-/

noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
/-- Single-vertex rule. -/
structure LocalRule where
  state : Type
  [finite : Finite state]
  msg : state → Port → ℕ × ℕ
  wt : state → ℤ
attribute [instance] LocalRule.finite
/-- States encodable in `w` bits, payloads of at most `w` bits in each
direction, weights in {-1,0,1}. -/
structure LocalRule.Small (r : LocalRule) «w»  where
  card : Nat.card r.state ≤ eK «w»
  fst s p : (r.msg s p).1 < eK «w»
  snd s p : (r.msg s p).2 < eK «w»
  wt s : |r.wt s| ≤ 1

theorem LocalRule.Small.mono {r : LocalRule} {«w» w' } : r.Small «w» → «w» ≤ w' → r.Small w' :=
  μ h hw let := hw.pow_le_pow_right <| by decide
  ⟨h.card.trans this,
   μ s p h.fst .. R this, μ s p h.snd .. R this, h.wt⟩

variable {«V» I : Type}
def _root_.Function.messages (r : «V» → LocalRule) (s : Q v r v |>.state) (d : Dart «V»)  :=
  r d.1 |>.msg F s d.1 d.2
theorem LocalRule.card_states [Finite «V»] {r: «V» → LocalRule} {«w» } (hr : Q v r v |>.Small «w») :
    Nat.card Q v r v |>.state ≤ eK  M «w» F Nat.card «V» := by
  let := Fintype.ofFinite «V»
  rw [Nat.card_pi, pow_mul, Nat.card_eq_fintype_card ,
    ← Finset.card_univ, ← Finset.prod_const]
  exact Finset.prod_le_prod μ v _ hr v |>.card

theorem LocalRule.abs_prod_wt [Fintype «V»] {r : «V» → LocalRule}
    {«w» } (hr : Q v r v |>.Small «w») (s : Q v r v |>.state) : |∏ v, V r v wt F s v| ≤ 1 := by
  rw [Finset.abs_prod]
  apply Finset.prod_le_one₀ _ μ v _ hr v |>.wt _
  simp

namespace Map
variable («G» : Map «V») (r leg ) (x : I → ℕ × ℕ)
structure Matched (m : Dart «V» → ℕ × ℕ)  where
  flip d : d ∉ Set.range leg → m F G.flip d = V m d swap
  leg i : m F leg i = x i

open Classical in
/-- Open partition function on a finite map with designated legs. -/
def partition  :=
  ∑ᶠ s ,
    if G.Matched leg x <| Function.messages r s then ∏ᶠ v, V r v wt F s v
    else 0

open Classical in
theorem partition_eq [Fintype «V»] [Fintype Q v r v |>.state] :
    G.partition r leg x =
      S s if G.Matched leg x F r.messages s then ∏ v, V r v wt F s v
        else 0 := by simp [partition, finsum_eq_sum_of_fintype, finprod_eq_prod_of_fintype]

end Map

/-!
## Patch rule

Every bounded-size patch with an arbitrary order on its designated legs
can be replaced by a short signed sum of disk patches of size linear
in the number of legs, with dyadic factors.

Ordinarily the replacement respects a narrow width cap; exceptionally,
at the edges of the exponent window, greater widths are permitted.
Unlike `CrossingRule`, `PatchRule` asks for exact equality. This is
convenient when composing many replacements.

This is a modular variant of the patch theorem in OpenAI,
*Exponential approximate stabilizer rank and Pauli tests for product
states*.
-/

namespace Patch
/-- Replacement summand with `s` legs. -/
structure Piece s where
  «V» : Type
  [finite : Finite «V»]
  size : Nat.card «V» ≤ 3*s
  «G» : Map «V»
  rule : «V» → LocalRule
  leg : s.Fin → Dart «V»
  inj : leg.Injective
  fixed i : G.flip F leg i = leg i
  preconn : G.Preconn
  disk : G.Disk <| List.ofFn leg
  e : ℤ
attribute [instance] Piece.finite
namespace Piece
variable {s}
/-- Integer-valued partition function, without the factor of `2^e`. -/
def eval (t : Piece s) : (s.Fin → ℕ × ℕ) → ℤ := t.G.partition t.rule t.leg
structure Bounds (t : Piece s) (K «M» L H «w» : ℕ)  where
  lower : -L*«w» ≤ t.e
  upper : t.e ≤ B H «M»*«w»
  wide v : t.rule v |>.Small <| 1000*u K*«w»
  narrow : (-L+«M»)*«w» < t.e → t.e < H*«w» → Q v t.rule v |>.Small <| 1000*«w»
end Piece

/-- All patches of size ≤ K and width w expand within given budgets. -/
def _root_.Nat.CanExpand K «M» L H «w»   :=
  ∀ {«V» } [Finite «V»] , Nat.card «V» ≤ K →
    ∀ («G» : Map «V») r, (Q v r v |>.Small «w») → ∀ {s }, OVal s →
    Q leg leg.Injective → (Q i G.flip F leg i = leg i) →
    ∃ (c : ℕ) (t : c.Fin → Piece s),
      c ≤ eK  M 2 «w» ∧
      Q i t i |>.Bounds K «M» L H «w» ∧
      Q x G.partition r leg x =
        S i T 2 ℝ ^ V t i e * V t i eval x
end Patch

def PatchRule  :=
  Q K E «M» OVal «M» ∧
    Q L Q H 2*«M» < L → 2*«M» < H →
      tail «w» Filter.atTop Nat.CanExpand K «M» L H «w»

/-- Assembly node supplying the patch rule from the crossing rule. -/
def CrossingImpliesPatch  := CrossingRule → PatchRule
