import OAI.M163
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
/-!
## Tensor presentations of trials and batches

Place tap labels alongside tensor products of trial coefficients; the total
over assignments is the polynomial tensor used at a finite rear stage.
For batches take products first and sum only over prescribed assignment words.
-/

namespace OAI.NumberTheory.Beal.Gauss.Trial
open Cone
variable {A «B» «ν» «X»} [Field A] [Field «B»]
    («T» : Trial A «ν» «X»)

abbrev gears  := Function.famTpi ν s .atom F T.site s <| T.coeff s
theorem gears_unit : E «k» Q x T.gears.coeff x «k» = 1 := by
  choose «k» hk using T.unit
  use «k», (by simp_all)

variable [Finite «X»] («R» : Rows «X») (r : ℝ)
def listen  := T.tap ⊔ R.backs r

def listen_sep : T.listen «R» r |>.Separates := names _ _ h P T.sep (h · |>.1)
def tape  := X ExtendedRiemannHypothesis.View.famView _ G T.listen «R» r tmul T.gears

variable {n}
variable (s : Finset <| Fin n → «X»)
def batchTape := T.tape «R» r |>.batch s

theorem tape_coeff_int x i : X T.tape «R» r coeff x i ∈ intPoly .. := by
  apply intPoly .. |>.mul_mem _ <| intPoly «ν» A |>.prod_mem μ s _ T.integral ..
  simp
  split
  simp
  simp

variable [Finite «ν»] (a) (p : PriceAt «B») («w»)

theorem tape_gen : T.body a p «w» |>.backed «R» r |>.Gen F X ExtendedRiemannHypothesis.View.famView
    _ G T.listen «R» r tmul w T.gears.mapCoeff a.eval «w» := by
  rw [Body.backed, body, add_right_comm, ← Body.view_sup]
  exact Body.view_gen .. |>.add <| by
    refine (Body.gen_sum ν s T.gen_leg .. |>.atSite _).reindex
      F Equiv.refl _ (by tauto) J
    simp

theorem tape_ord :
    (T.body a p «w» |>.backed «R» r).ord =
    a.poly p (T.tape ..).lay X T.tape «R» r total «w» := by
  rw [Costs.ord_eq Res T.tape_gen]
  congr 1
  ext
  let := Fintype.ofFinite «X»
  simp [Fam.total_apply, Function.comp_def, Trial.tape, apply_ite]

end OAI.NumberTheory.Beal.Gauss.Trial
end

namespace OAI.NumberTheory.Beal.Gauss.Trial
open Cone
  BigOperators
variable {A K «ν» «X» } [Field A] [Field K] {«T» : Trial A «ν» «X»}
    {i : K →+* A} {n} {s : Finset (Fin n → «X»)}
    [Fintype «X»] [Nonempty «X»]

variable («R» r) [Fintype (T.batchTape «R» r s).idx]

end OAI.NumberTheory.Beal.Gauss.Trial

noncomputable section
/-!
## Stages of the trials

Dominance, homogeneity and convergence in mean.
-/

namespace OAI.NumberTheory.Beal.Gauss
open Cone Filter Topology
variable {A «B» K «ν» «X»} [Field A] [Field «B»] [Field K] [NumberField K]
    {i : K →+* A} [Finite «ν»] [Finite «X»] («T» : Trial A «ν» «X»)

def Trial.stage a «R» r (p : PriceAt «B») «w» :=
  (T.body a p «w» |>.backed «R» r).ord - r * R.base

variable [Costs] [Nonempty «X»]

theorem Dominates.price_le {a b } {p q : PriceAt «B»} (h : Dominates a p b q)
    (hp : Good a p) (hq : Good b q) «w» : T.price b q «w» ≤ T.price a p «w» := by
  let mk «R» hR := T.env.rows_exists
  rw [Trial.price, Trial.price, ← hR]
  apply le_of_tendsto_of_tendsto' («R».costsTendsto_cost Res T.body_sep) <| «R».costsTendsto_cost
      Res T.body_sep
  intro r
  simp only [Trial.stage, T.tape_ord]
  have hne : X T.tape «R» r total ≠ 0
  let mk «k» hk := T.gears_unit
  unfold Trial.tape
  refine Function.ne_iff.mpr mk (T.listen .. |>.encode Classical.ofNonempty, «k») J
  rw [Fam.total_view_tmul_encode _ Res T.listen_sep, hk]
  simp
  exact sub_le_sub_right (h.eval hp _ (ν i by
    let := Fintype.ofFinite «X»
    rw [Fam.total_apply]
    exact intPoly .. |>.sum_mem k k T.tape_coeff_int ..) _ _ F hq.generic.av_x «w» w hne.eval_ne
        hq.inj «w») _

namespace Core
variable {«S» : System i} (hs : Core «S»)
include hs

def price_le «w» {v t} (s : S.Ω v t) :=
  Dominates.price_le «T» F hs.dom s hs.cold_good F hs.good s «w»
theorem bounded_price: «S».gaussBounded F T.price S.arena:= names _ _ «w» Mean.Bdd.of_interval (ν s
    le_trans (neg_le_neg W hs.price_le F T.scale (-1) «w» s) <| by
  let p := S.lab s
  let U := T.scale (-1)
  open Body OAI.NumberTheory.ExtendedRiemannHypothesis in
  have : Slide (1/2) w p.lab.bodyView T.tap.map id w p.lab.bodyView T.tap.map ((-1:ℝ) • ·) G
      PriceModel.bodyView p.lab F T.tap.map k T 0 Plane
  let := T.tap.finite_supp.fintype
  rw [(by
    ext a x y
    simp [View.join, View.copy, Function.viewSignal]
    have : T.tap.encode x a = T.tap.encode y a ↔ T.tap.rel a x y := T.tap.rel_layout_encode ..
    grind [T.tap.rel_of_notMem] : T.tap = .join fun a : T.tap.supp => .copy a.val (T.tap.encode
        · a))]
  have eq (V' : T.tap.supp → View Plane «X») (p : Plane → Plane) : V View.join V' map p = View.join
      ν i V' i |>.map p := View.ext k by tauto
  simp only [eq, view_join, View.map_copy]
  refine slide_sum _ μ i _ J
  simpa [PriceModel.bodyTap,show (1:ℝ)-2⁻¹ = 2⁻¹ by norm_num] using slide_tap (L:=p.lab) (1/2)
      (T.tap.encode · i) i.val (-i.val)
  have h : T.tap.map (k T 0 Plane) = .copy 0 id
  ext z x y
  use μ h hz T.sep _ _ (by simp_all)
  simp_all
  rw [h, View.map_id] at this
  change P Slide G PriceModel.bodyView _ U.tap <| PriceModel.bodyTap .. at this
  have := Costs.cost_slide T.env this (by norm_num)
    (View.Separates.sep_view k k P T.sep)
    (View.Separates.sep_view k k P U.sep) <| Transcendence.Tensor.Plane.sep_tap _
  rw [Costs.cost_tap_zero] at this
  refine (neg_le_neg <| Costs.cost_mono _ (View.Separates.sep_view k k P U.sep) Res U.body_sep Res
      Body.le_add).trans <| le_trans J <| Costs.cost_mono _ (View.Separates.sep_view k k P
      T.sep) Res T.body_sep Res Body.le_add
  rw [show U.env = T.env from rfl]
  linarith) G hs.price_le «T» «w»

def bounded_stage «R» r : «S».gaussBounded W T.stage S.arena «R» r := by
  intro v t «w»
  simp  [Trial.stage, T.tape_ord]
  exact hs.bdd_real .. |>.sub <| Real.bddConst _

