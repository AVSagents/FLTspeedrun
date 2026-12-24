import OAI.NumberTheory.Beal.Degree.LegSum
import OAI.NumberTheory.Beal.Degree.PowerBody
import OAI.NumberTheory.Beal.LocalModel
import OAI.NumberTheory.Beal.ProbeCalculus.ReadingLaws
import OAI.NumberTheory.Beal.Profile.Shape
-- Revised for ShortFLT9, adapted from OpenAI.

noncomputable section

namespace OAI.NumberTheory.Beal.LocalModel
open Cone ProbeCalculus Profile
variable {«B»} [Field «B»] [CharZero «B»] {p}
  (L : LocalModel «B» p)
/-- Inner laboratory series. -/
abbrev series : Series <| U «B» := ⟨L.lab⟩
variable («S» : Shape)
/-- Leg of weighted power queries, for a state in arena coordinates. -/
def powerLeg {«X» } [Finite «X»] («u» : «B») (x : S.D → «X» → «B»)  :=
  letI := Fintype.ofFinite S.D
  S d L.lab.legPower («u» ^ S.w d * x d ·)

/-- Chosen power leg for the query device. -/
def queryLeg s  i  :=
  L.powerLeg «S» F L.lab.scl s μ d x L.lift i <| S.coord x d

/-- The device also includes the tap at floor `a`. -/
def queryBody a c s  i  :=
  L.lab.bodyTap a id + (L.queryLeg «S» s i).atSite c

/-- Query from `a` to `c`. Use with `0 ≤ s`. -/
def query I «S» a c s   := L.series.probeOfBody I <| L.queryBody «S» a c s
theorem query_def I «S» a c s :
    L.query I «S» a c s = L.series.probeOfBody I (L.queryBody «S» a c s) := rfl

/-- Scalar query. -/
abbrev ask I : Plane → Plane → ℝ → Probe L.series I L.R := L.query I .id

/-- Scalar capacity along a vertical line (for positive score). -/
def pot I h s   := Asymptotic.st <| L.ask I 0 F Real.coneUp h s |>.«cap» 0
end OAI.NumberTheory.Beal.LocalModel

namespace OAI.NumberTheory.Beal.LocalModel.BoseImpl
open Cone ProbeCalculus Profile Filter
variable {«B»} [Field «B»] [CharZero «B»] {p}
section
variable {L : LocalModel «B» p} {i «u» v «E» «F»} [Finite «E»]
  («S» «T»  : Shape)
/-- Chosen lift coordinatewise. -/
def _root_.OAI.NumberTheory.Beal.Profile.Shape.select (x : S.X <| L.R i) : S.X <| L.S i :=
  S.coord.symm (⟨L.lift i <| S.coord x ·, L.lift_mem _⟩)
-- 21
@[simp] theorem π_select x : S.map F L.π i F «S».select x = x := by
  apply S.ext
  intro
  simp [← red_coe, Shape.select]

/-- Scaled observation, one coordinate. -/
def _root_.OAI.NumberTheory.Beal.Profile.Shape.obs «u»  (x : S.X <| L.S i) d   := «u» ^ S.w d * X
    S.coord x d val
theorem _root_.OAI.NumberTheory.Beal.Profile.Shape.int_obs (hu : L.av «u» ≤ 1) (x : S.X <| L.S i) d
    : L.av W «S».obs «u» x d ≤ 1 :=
  L.int.mul_mem G L.int.pow_mem hu _ <| L.av_le_one_of_mem X S.coord x d property

/-- Power leg of chosen lifts. -/
def _root_.OAI.NumberTheory.Beal.Profile.Shape.weighted «u»  (x : «E» → S.X F L.S i)  :=
  L.powerLeg «S» «u» μ d e S.coord F x e d |>.val
theorem weighted_eq [Fintype S.D] «u» (x : «E» → S.X F L.S i) :
    «S».weighted «u» x = S d L.lab.legPower ν e «S».obs «u» F x e d := by
  cases Subsingleton.elim T inferInstance F Fintype S.D <| Fintype.ofFinite S.D
  rfl

-- 26
theorem queryLeg_eq (L : LocalModel «B» p) s i :
    L.queryLeg «S» s i = «S».weighted F L.lab.scl s «S».select := by
  unfold Shape.weighted queryLeg
  simp [Shape.select]

theorem weighted_id «u» (x : «E» → L.S i) :
    Shape.id.weighted «u» x = L.lab.legPower ν e «u» * F x e := by
  rw [weighted_eq]
  simp [ Shape.obs]

local instance  : Fintype S.D := Fintype.ofFinite S.D
theorem _root_.OAI.NumberTheory.Beal.Profile.Shape.closed_weighted «u» (x : «E» → S.X F L.S i) : X
    «S».weighted «u» x Closed := by
  simp_all [weighted_eq, Leg.Closed.sum]

-- 31
theorem _root_.OAI.NumberTheory.Beal.Profile.Shape.weighted_mono (hv : L.av v ≤ 1) (huv : L.av «u»
    ≤ L.av v) (x : «E» → S.X F L.S i) :
    «S».weighted «u» x ≤ «S».weighted v x := by
  apply Finset.sum_le_sum
  intro d _
  apply PriceModel.closed_power .. |>.power_le <| L.lab.shrink _ <| Leg.mem_power ν e «S».int_obs
      hv ..
  simp_all [ pow_le_pow_left₀]

theorem _root_.OAI.NumberTheory.Beal.Profile.Shape.component_le («u» : «B») (x : «E» → S.X F L.S i)
    d :
    L.lab.legPower (ν e «S».obs «u» F x e d) ≤ «S».weighted «u» x:= by
  rw [weighted_eq]
  apply Finset.single_le_sum _ F Finset.mem_univ d
  simp
variable {«M» : Leg L.lab «E»} (hM : M.Closed)
def _root_.OAI.NumberTheory.Beal.Cone.Leg.Closed.boseImplEval e   :=
  X Pi.evalRingHom «B» e comp hM.subring.subtype
def _root_.OAI.NumberTheory.Beal.Profile.Shape.Presents «u»  (x : «E» → S.X ..) x'   :=
  Q e S.map F hM.boseImplEval e x' = S.scale «u» G S.map V L.S i subtype F x e
theorem _root_.OAI.NumberTheory.Beal.Profile.Shape.le_of_presents {x : «E» → S.X F L.S i}
    x' : «S».Presents hM «u» x x' → «S».weighted «u» x ≤ «M» := by
  intro hx
  refine hM.sum_le μ d _ hM.power_le J
  exact (by
    funext e
    simpa  using congrArg (S.coord · d) F hx e) ▸ X S.coord x' d property

theorem _root_.OAI.NumberTheory.Beal.Profile.Shape.presents_of_le (hu : L.av «u» ≤ 1) {x : «E» →
    S.X F L.S i} : «S».weighted «u» x ≤ «M» →
    E x' «S».Presents hM «u» x x' :=
  by
  intro h
  let f d : hM.subring :=
    mk _ h <| «S».component_le «u» x d F Leg.mem_power ν e «S».int_obs hu ..
  use S.coord.symm f, ν e S.ext ν d by
    simp [f, Leg.Closed.boseImplEval, Shape.obs]

theorem _root_.OAI.NumberTheory.Beal.Profile.Shape.weighted_sub_le (hu : L.av «u» ≤ 1) (x y : «E» →
    S.X F L.S i) :
    «S».weighted «u» (ν e x e - y e) ≤ «S».weighted «u» x + «S».weighted «u» y := by
  have := X «S».closed_weighted «u» x add G «S».closed_weighted «u» y
  let mk x' hx := «S».presents_of_le this hu Res Leg.le_add_left
  let mk y' hy := «S».presents_of_le this hu Res Membership.mem.le_add_right
  apply «S».le_of_presents this <| x' - y'
  intro e
  rw [map_sub, hx e, hy e, map_sub, map_sub]

variable {m n}

end

variable {L : LocalModel «B» p} {i «u» s}
  {a c} {«S» : Shape} {I}
section
variable (L : LocalModel «B» p)
theorem _root_.OAI.NumberTheory.Beal.LocalModel.int_scl : Z s → L.av F L.lab.scl s ≤ 1 :=
    L.lab.scl_mem_int.mpr
theorem av_scl s : L.av F L.lab.scl s = Real.exp (-s) := L.lab.av_scl s
end
open Real  Topology
variable {«E» «F»} [Finite «E»]
section
variable (L )
def _root_.OAI.NumberTheory.Beal.LocalModel.boseImplFee («S» : Shape) (a c : Plane) i   :=
  Nat.card S.D * Real.boseCost G dist a c (-log F L.threshold i)
theorem tends_fee «S» a c :
    Tendsto W L.boseImplFee «S» a c F U «B» F 𝓝 0 := by
  unfold LocalModel.boseImplFee
  simpa  using V V Real.boseCost_tendsto_atTop _ comp w
      tendsto_neg_atBot_atTop.comp tendsto_log_nhdsGT_zero.comp (tendsto_nhdsWithin_iff.mpr
      mk L.tendsto_threshold .of_forall L.threshold_pos) const_mul _
end

-- 59
theorem _root_.LE.le.change_lift [Costs] (hu : L.av «u» ≤ 1)
    {x y } (h : Q e S.map F L.π i F x e = S.map F L.π i F y e)
    {v : «E» → «F»} (hx : Q e Q e' v e = v e' → x e = x e')
    (hy : Q e Q e' v e = v e' → y e = y e') a c :
    (L.lab.bodyTap a v + X «S».weighted «u» x atSite c).FrameLE (L.lab.bodyTap a v + X «S».weighted
        «u» y atSite c) <| L.boseImplFee «S» a c i := by
  let := Fintype.ofFinite S.D
  apply (by
    rw [weighted_eq, Leg.place_sum, LocalModel.boseImplFee, Nat.card_eq_fintype_card,
      ← Finset.card_univ, ← nsmul_eq_mul, ← Finset.sum_const]
    refine P Body.frameLE_pay_sum μ d _ LT.lt.wire_power names e e' he by
       rw
        [hx e e' he,hy e e' he] F neg_pos.mpr G log_neg F L.threshold_pos i F L.threshold_lt i
        (ν e J) ..
    rw [neg_neg, exp_log <| L.threshold_pos i, Shape.obs, map_mul]
    apply X mul_le_of_le_one_left F L.av.nonneg _ G L.int.pow_mem hu _ trans
    apply L.π_eq_zero _ |>.mp
    rw [← S.coord_map,map_sub,h e,sub_self]
    simpa [V S.pos d ne'] using S.coord_scale T 0 (L.R i) 0 d:
        PriceModel.bodyTap .. +
        (Shape.weighted «S» «u» ν e y e - x e).atSite c |>.FrameLE
      _ <| LocalModel.boseImplFee L «S» a ..).add_right _ |>.sandwich _ le_rfl
  rw [add_assoc, ← Leg.atSite_add]
  refine le_rfl.add_le_add G Leg.atSite_mono J _
  simpa [add_comm] using «S».weighted_sub_le hu y ν e y e - x e

theorem _root_.LE.le.comap_queryBody (hs : Z s) (f : «E» → S.X _) :
    (L.queryBody «S» a c s i).comap f =
      L.lab.bodyTap a f + X «S».weighted F L.lab.scl s («S».select ∘ f) atSite c := by
  simp [queryBody, queryLeg_eq]
  congr 2
  apply map_sum (AddMonoidHom.mk ⟨(Leg.comap · f), Leg.ext <| Submodule.map_one _⟩ k k Leg.ext Res
      Submodule.map_mul) ..
      |>.trans
  exact rfl.sum_congr k k Leg.comap_power (k «S».int_obs F L.int_scl hs ..) f

-- 61
theorem queryBody_le_taps: L.queryBody «S» a c s i ≤ L.lab.bodyTap a id + L.lab.bodyTap c id := by
  rw [ ← c.tap_atSite]
  exact le_rfl.add_le_add G Leg.atSite_mono (V Function.closed_tap _ sum_le k k by
    unfold PriceModel.legPower
    split
    rename_i h
    rw [Leg.series_zero_pen h]
    exact Function.closed_tap _ |>.power_le mk h by simp
    simp) _

variable [Costs]
-- 64
theorem _root_.LE.le.valid_query : Z s → L.series.probeCalculusValid (L.queryBody «S» a c s) := by
  intro hs ε he
  filter_upwards [tends_fee .. |>.eventually he.gt_mem_nhds] with i hi
  refine ⟨a.sep_tap.add_right _, J, J⟩
  use {a} ∪ {c}
  grind [Body.taps_union, Body.taps_singleton, queryBody_le_taps]
  simp only [hs.comap_queryBody]
  have h : ∀ e : S.X _ × S.X _,
      S.map F L.π i F «S».select C e.1 e.2 =
        S.map F L.π i («S».select e.1 - «S».select e.2)
  simp
  let := L.int_scl hs
  apply LE.le.change_lift this h
    (by simp) names x y (e : x = y)  by simp_all .. |>.mono hi.le |>.add_left
      _ |>.sandwich
  rw [add_add_add_comm, ← Body.tap_pair, add_left_comm F X «S».weighted _ («S».select ∘
    Prod.fst) atSite c]
  exact add_le_add (P Body.tap_mono (by simp)) le_rfl
  rw [add_add_add_comm _,  Body.tap_pair,
    add_left_comm _, ← Leg.atSite_add, ← Leg.atSite_add]
  refine le_rfl.add_le_add G Leg.atSite_mono J _
  exact add_le_add Res Leg.le_add_left («S».weighted_sub_le this ..) R V (Shape.closed_weighted
      ..).add Res Shape.closed_weighted le

theorem _root_.LE.le.boseImplShift_query (hs : Z s) d :
    (L.query I «S» a c s).shift d = L.query I «S» B a d B c d s := by
  rw [query_def, Probe.shift, show X L.series.probeOfBody I _ shiftSeq (k d) = L.series.probeOfBody
      I ν i (L.queryBody «S» a c s i).shift d by
        simp [← hs.valid_query.mk_ofBody, ← Series.probeCalculusValid.mk_ofBody F
            hs.valid_query.valid_shift (k d), ← Probe.mk_shift,
            Series.probeCalculusValid.rawOfBody]]
  congr
  funext
  simp only [queryBody, Body.add_shift, Body.shift_tap]
  congr 1
  exact Leg.map_atSite ..

theorem _root_.LE.le.boseImplRes_query {«J» } : Z s → «J» ≤ I → (L.query I «S» a c s).res «J» =
    L.query «J» «S» a c s :=
  by
  intro hs hji
  rw [query_def, ← hs.valid_query.mk_ofBody, ← hji.mk_res _, Series.probeCalculusValid.mk_ofBody]
  rfl

variable {«X» : ι «B» → Type} [Finite.Each «X»] [Nonempty.Each «X»]
  {A : Env.Each «X»} {f}
theorem _root_.LE.le.realizes_query_body : Z s → (tail i F U «B» V A i Typed I <| f i) →
    (L.query I «S» a c s |>.read f : Read L.series A).Realizes
      ν i L.queryBody «S» a c s i |>.comap <| f i :=
  by
  intro hs hf
  rw [query_def, ← hs.valid_query.mk_ofBody, hf.read_mk _]
  exact Read.realizes_mk_ofBody ..

variable {x : Q i «X» i → S.X F L.S i}

/-- Realize a reading (floor 0) using weights on any stage lifts. -/
theorem _root_.Filter.Eventually.realizes_weighted : Z s → L.av «u» = Real.exp (-s) → (tail i F U
    «B» V A i Typed I <| f i) →
    (tail i F U «B» Q z S.map F L.π i G x i z = f i z) → (L.query I «S» 0 c s |>.read f :
    Read L.series A).Realizes
      ν i (Shape.weighted «S» «u» <| x i).atSite c := by
  intro hs hu hf hx
  rw [← Read.realizes_add_tap_zero_iff x, ← bot_sup_eq <| L.query .. |>.read f,
    ← Read.tap_zero x]
  apply Transcendence.Tensor.Plane.realizes_tap .. |>.sup F hs.realizes_query_body hf |>.of_frame
  intro ε he
  filter_upwards [hx, tends_fee .. |>.eventually he.gt_mem_nhds]
    with i hi hfee
  have hvf z «w» (h : x i z = x i «w») : f i z = f i «w»
  rw [← hi, ← hi, h]
  let localVal := L.int_scl hs
  have e : L.av F L.lab.scl s = L.av «u» := av_scl .. R hu.symm
  rw [hs.comap_queryBody,← add_assoc, le_antisymm F V le_rfl.add_le_add F P Body.tap_mono hvf
      trans_eq Res Body.tap_add_self w le_add_of_nonneg_right Body.nonneg _,
    ← le_antisymm W «S».weighted_mono (e ▸ localVal) e.le F x i W «S».weighted_mono localVal e.ge F
        x i]
  let := «S».select ∘ f i
  have hs' z «w» h :
      this z = this «w» := congrArg «S».select F P hvf h
  have heq z : P S.map = S.map _ G x i z :=
    π_select .. R V hi _ symm
  use localVal.change_lift heq hs' (by simp) .. |>.mono hfee.le, localVal.change_lift (heq
      · |>.symm) (by simp)
      hs' .. |>.mono hfee.le

/-- Pick a stage element matching `x` if available. -/
noncomputable def _root_.OAI.NumberTheory.Beal.LocalModel.approxStage (L : LocalModel «B» p) i :
    «B» → L.S i := by
  intro x
  classical
  exact if h : x ∈ L.S i then .«mk» x h else 0

section
variable {y } (hy : y ∈ L.S i)
include hy
def _root_.Membership.mem.approxStage_val : G L.approxStage i y = y := by
  simp [LocalModel.approxStage, hy]

def _root_.Membership.mem.π_approxStage : L.π i G L.approxStage i y = L.red i y := by
  rw [← red_coe, hy.approxStage_val]
end

