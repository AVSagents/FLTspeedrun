import OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Merging parts by heavy arcs

Given a connected partition p (i.e., each part is connected), merge according
to a star forest on the quotient, via an idempotent f on part names. Each
merger must use an arc whose weight (number of parallel edges) is "heavy" for
the source: at least a constant fraction of its load, where

    load = boundary degree + size / Q.

This ensures the loads are controlled (hence sizes are, too). Choose the stars
greedily, in descending load order, each part becoming a center just if no
earlier center has enough parallel edges to it. Then all arcs between distinct
centers are light for *both* endpoints. A layer-cake argument exploits sparsity
of simple minors to bound the total weight of these arcs by a small fraction of
all crossing darts plus error. The incident weight at non-centers is controlled
by progress: charging it to the heavy merging arcs. Thus the cross-edge count
decreases geometrically to a floor.

Here we prove the requisite estimates for one round. To keep everything
integral the `load` definition is scaled by Q throughout.
-/
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
namespace Separator
open Finset
variable {«V» I : Type}
structure Led («G» : Map «V») (n p : «V» → I)  where
  part : G.Part p
  leader : Q v E «w» p «w» = p v ∧ n «w» = p v

variable [DecidableEq I] [Fintype «V»]
def vol (p : «V» → I) i   := S v if p v = i then 1 else 0
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.separatorWt («G» : Map «V») (p : «V»
    → I) i j   :=
  S d if p d.1 = i ∧ i ≠ j ∧ p (G.flip d).1 = j then 1 else 0

variable {«G» } {n p : «V» → I}

theorem wt_symm «G» (p : «V» → I) i j : «G».separatorWt p i j = Map.separatorWt «G» p j i :=
  by
  apply G.involutive.toPerm.sum_equiv
  intro d
  change _ = if p (G.flip d).1 = j ∧ j ≠ i ∧ p (G.flip <| G.flip d).1 = i then _ else _
  grind [G.flip_flip]

variable [Fintype I]
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.separatorDegree «G» (p : «V» → I) i
    := S j Map.separatorWt «G» p i j
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.separatorLoad «G» (p : «V» → I) «Q» i
    := «Q» * Map.separatorDegree «G» p i + vol p i

/-- Predicate isolating the sufficient properties of a round. -/
structure Step «G» (p : «V» → I) «Q» (f : I → I)  where
  idem : Q i f F f i = f i
  heavy : Q i f i ≠ i → «G».separatorLoad p «Q» i < 1024 * «Q» * Map.separatorWt «G» p i F f i
  light : Q i Q j f i = i → f j = j → 1024 * «Q» * «G».separatorWt p i j ≤ «G».separatorLoad p «Q» i

variable {f «Q»}

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.hist «G» (p : «V» → I) i «P»
    [DecidablePred «P»] :
    S j (if «P» j then Map.separatorWt «G» p i j else 0) =
      S v if p v = i then
        S t if i ≠ p (G.flip (v, t)).1 ∧ «P» F p (G.flip (v, t)).1 then 1 else 0
      else 0 := by
  simp only [Map.separatorWt, Fintype.sum_prod_type]
  rw [← sum_filter, sum_comm]
  congr with v
  rw [sum_comm]
  by_cases hv : p v = i
  simp [hv,@and_comm (i ≠ _) _, ite_and]
  simp_all

def _root_.Nat.separatorLayer m (a : I → ℕ) (ha : Q i a i ≤ m) :
    S i a i = ∑ t ∈ m.range, V univ.filter (t < a ·) card := by
  simp_rw [card_filter]
  rw [sum_comm]
  apply rfl.sum_congr
  intro i _
  rw [←card_filter, show m.range.filter _ = range _ by
    ext; simp; exact and_iff_right_of_imp (by grind),
    card_range]

/-! ## Iterating -/

