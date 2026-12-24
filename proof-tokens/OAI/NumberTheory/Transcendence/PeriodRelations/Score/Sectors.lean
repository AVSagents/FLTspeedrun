import OAI.NumberTheory.Transcendence.Tensor.Price.Sums
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Sector decomposition of tensor powers

Universal sector decomposition, compatible with all additive scores.
A word has a local type at each site, hence an overall marginal type
`sect` in an index set `Sector` (polynomial size for fixed tensor format).
Each sector gives a pure mask, usable not only at the original
layout but with the sites arbitrarily repositioned.

The multiplicative use is in `Beal.Gauss.Diagonal`.
-/

noncomputable section
namespace OAI.NumberTheory.Transcendence.PeriodRelations.Score
open Tensor
  Classical
variable {«S» «X»}
variable (L : Layout «S» «X»)
/-- Alphabet on which we count occurrences: site and local leg index. -/
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Layout.scoreKeys := Σ a : L.supp, L.Leg a.1
noncomputable instance [Finite «X»] (L : Layout «S» «X») : Fintype L.scoreKeys := by
  haveI : Finite L.supp := L.finite_supp
  exact Fintype.ofFinite _

/-- Sector index (including possibly empty sectors). -/
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Layout.scoreSector n := L.scoreKeys → Fin u n

variable {n}
/-- Fine sector decomposition by local types. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Layout.sect (L : Layout «S» «X») (x : n.Fin → «X»)
    : L.scoreSector n :=
  ν «k» Function.wordType (L.coord «k».1.1 <| x ·) «k».2

variable {L : Layout «S» «X»}
  [Finite «X»]
def _root_.OAI.NumberTheory.Transcendence.Tensor.Layout.scoreSector.scoreMask (K : Type) [Zero K]
    [One K] (q : L.scoreSector n) (x : n.Fin → «X») : K :=
  if L.sect x = q then 1 else 0

/-- Representative of a sector (if nonempty). -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Layout.scoreSector.sample [Nonempty «X»] (q :
    L.scoreSector n)  := L.sect.invFun q
variable {K} [CommSemiring K]
/-- Sector of a power. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Layout.scoreSector.scorePiece (q : L.scoreSector
    n) «T» := n.tpow «T» * q.scoreMask K
