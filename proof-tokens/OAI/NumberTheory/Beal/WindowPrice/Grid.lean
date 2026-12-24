import OAI.NumberTheory.Beal.Sensor.Read
import OAI.NumberTheory.Beal.WindowPrice.Factors
import OAI.NumberTheory.Beal.WindowPrice.Reduce
import OAI.NumberTheory.Beal.WindowProtocol.Fee
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.WindowPrice.Mux
open Cone OAI.NumberTheory.Transcendence.Arith ProbeCalculus
variable {K} [Field K] {«X»} {A : Env «X»} {D } («P» : Mux K A Unit D 1)
section
variable [NumberField K]
section
variable [Fintype D]
def windows g d   :=
  S i Real.testWin F P.win i F P.base i
    M g C G P.top i 0 M d cap V P.win i tau V P.base i hi

variable [Finite «X»] [Nonempty «X»]
/-- Solo protocol realizing a test (with scaled heights and discounts). -/
structure Match (t : Test K A)  where
  win : Q p t.All p → Q i p <| P.win i
  «fee» : S i X Cmd.win F P.win i F P.base i «fee» = t.fee
  read {v κ} (L : ScaledModel v κ) g d :
    (t.discount d |>.scale g).read L =
      (P.tap () |>.scale g).read .. ⊔ Test.read L G P.windows g d
end
def _root_.Function.muxSolo (tap : TapList «X») (win : D → Win K A) (base : D → Band) (top : D → ℝ)
    :
    Mux K A Unit D 1 where
  off _ := 2
  off_pos _ := by norm_num
  tap _ := tap
  win
  base
  start _ := 2
  start_gt _ := by norm_num
  page _ _ := ()
  page_off  := by simp
  top i _ := top i

variable [Finite «X»] [Nonempty «X»]

def solo_scale_one : P.scale 1 1 one_pos = «P» := by
  have tx (t : TapList «X») : t.scale 1 = t
  induction t using TapList.induct <;> simp_all
  simp [scale, tx]

def solo_scale_comm g h d hd :
    (P.scale h 1 one_pos).scale g d hd = (P.scale g d hd).scale h 1 one_pos := by
  have tx (t : TapList «X») : (t.scale h).scale g = (t.scale g).scale h
  induction t using TapList.induct <;> simp_all [mul_left_comm]
  simp [scale, tx, mul_left_comm]

def solo_scale_empty (he : D → False) g d hd :
    P.scale g d hd = P.scale g 1 one_pos := by
  have : IsEmpty D := .«mk» he
  simp [scale, funext_iff]

variable [Fintype D] {v : FinPlace K} {κ} (L : ScaledModel v κ)

namespace Match
variable {«P» t} (h : P.Match t)
include h
lemma scaled g : (P.scale g 1 one_pos).cost L 0 = L.testPrice.cost F t.scale g := by
  have e : t.discount 0 = t
  clear h
  induction t using Test.induct <;> simp_all
  have := h.read L g 0
  rw [e] at this
  simp [cost, ScaledModel.testPrice, this, Mux.read, slot, band, windows]

lemma cost₀ : P.cost L 0 = L.testPrice.cost t := by
  simpa  [solo_scale_one] using h.scaled L 1

end Match
end

open Filter Topology Sensor
variable {n }
abbrev _root_.Nat.WindowProtocol (D : Type) n := D → Fin u n
abbrev _root_.Nat.muxFiber n i := Nat.WindowProtocol {i' : D // i' ≠ i} n

variable [DecidableEq D]
variable (i : D)
def line : Fin u n × n.muxFiber i ≃ n.WindowProtocol D :=
  X Equiv.piSplitAt i F Fin _ symm

variable [Fintype D]
variable (s : Nat.WindowProtocol D n)
def _root_.Nat.WindowProtocol.gridOffset :=
  u (u n : ) + S i C T (u n : ) ℝ F s i

def _root_.Nat.WindowProtocol.lt_gridOffset : (u n : ) < s.gridOffset :=
  lt_add_of_lt_of_nonneg F lt_add_one _ <| Finset.sum_nonneg μ i _ sub_nonneg.mpr
      <| Nat.cast_le.mpr (by omega)

variable (g : Factor)
variable (s : n.WindowProtocol D)
def ratioProd : Factor :=
  ⟨∏ i, Band.ratio F P.base i ^ V s i val, Finset.prod_pos k k pow_pos F Band.sensorRatio_pos _ _⟩

/-- Scale of solo on sheet s. -/
def factor := g * P.ratioProd s

/-- Dilated solo (also stretches bands inversely). -/
def stretch  := P.scale g.val g.val⁻¹ <| inv_pos.mpr g.property

/-- Multiplex the entire grid. -/
def grid n : Mux K A F n.WindowProtocol D (Σ i : D, n.muxFiber i) u n where
  off := Nat.WindowProtocol.gridOffset
  off_pos s := lt_trans (by positivity) s.lt_gridOffset
  tap s := V P.stretch G P.factor g s tap ()
  win «F» := P.win «F».1
  base «F» := V P.stretch G P.factor g G line «F».1 (0, «F».2) base «F».1
  start «F» := Nat.WindowProtocol.gridOffset G line F.fst (0, F.snd)
  start_gt «F» := Nat.WindowProtocol.lt_gridOffset _
  page «F» j := line «F».1 (j, F.snd)
  page_off «F» j := by
    simp only [Nat.WindowProtocol.gridOffset, Fintype.sum_eq_add_sum_subtype_ne _ F.fst,
        Fin.val_zero]
    simp [line, show ∀ x : {i : D // i ≠ «F».1}, x.val ≠ «F».1 from ν x x.property]
    ring
  top «F» j := V P.stretch G P.factor g G line «F».1 (j, «F».2) top «F».1 0

variable [NumberField K] [Finite «X»]

/-- Fee per scaled sheet for the grid with n+1 slots, after division
by that sheet's scale factor. -/
def gridFee n   :=
  S i P.weight i * B w Real.windowPricePsi Band.ratio F P.base i V P.win i rms /
    ∑ j : Fin u n, Band.ratio F P.base i ^ j.val

def _root_.OAI.NumberTheory.Beal.WindowPrice.Mux.limit_gridFee [Nonempty «X»] {t } (hm : P.Match
    t) :
    atTop.Tendsto P.gridFee F 𝓝 t.fee := by
  rw [← hm.fee]
  apply tendsto_finsetSum
  intro i _
  let localVal := P.base i
  let q := localVal.ratio
  let := 1-q
  exact (show X Cmd.win _ localVal «fee» =
      P.weight i * B q.windowPricePsi V P.win i rms / this⁻¹ by
        simp  [ (by
    rw [Band.width, sub_div, show q = _ / _ from rfl,
      div_right_comm _, localVal.pos.ne'.div_self] : localVal.width = this / localVal.lo),
        weight, q, Band.ratio]; ring ▸ tendsto_const_nhds.div (by
    simp  [Fin.sum_univ_eq_sum_range _]
    exact hasSum_geometric_of_lt_one V Band.sensorRatio_pos _ le F Band.ratio_lt _
        |>.tendsto_sum_nat.comp F tendsto_add_atTop_nat 1)) F inv_ne_zero V sub_pos.mpr F
        Band.ratio_lt _ ne'
