import OAI.NumberTheory.Beal.Sensor.Readings
import OAI.NumberTheory.Beal.Sensor.Toll
import OAI.NumberTheory.Beal.Sensor.Trajectory
import OAI.NumberTheory.Beal.WindowProtocol.Near
-- From OAI/NumberTheory/Beal/Sensor/FormulaLimit.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Taking the large-spacing limit

 We finish the sensor formula, given the
bracket estimate.
-/
-- From OAI/NumberTheory/Beal/Sensor/Main.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-! Main theorem on sensor costs. -/
/-! Boundedness of the protocol reading's price. -/
noncomputable section
namespace OAI.NumberTheory.Beal.WindowPrice.Mux
open Cone Sensor MeasureTheory Profile Asymptotic Filter Topology Classical
section

variable {K} [Field K] [NumberField K] {«X»} {A : Env «X»}
  {«J» D N} {«P» : Mux K A «J» D N}
namespace Schedule
variable {v κ} («S» : «P».Schedule v κ)

def path i (a : P.Piece i) : Trajectory N := ⟨P.base i,
    S.h,
    S.pos,
    if a.val = (P.win i).cut.J then P.start i else N,
    by split; exact P.start_gt i |>.le; rfl,
    (if a.val = (P.win i).cut.J then Fin.lastCases 0 F P.top i · else 0),
    by simp⟩

variable [Fintype D]

/-- Exact residual reduction, across sensors and pieces. -/
def adjustment «T»   :=
  S i S a a.val.mass *
    ∫ r, X S.path i a reduction F S.γ i «T» r ∂logHaar

variable [Bose] {«T» L}
  [Fintype «J»]

end Schedule
end
open ProbeCalculus OAI.NumberTheory.Transcendence.Arith

variable {K} [Field K] [NumberField K] {«X»} [Finite «X»] [Nonempty «X»] {A : Env «X»}
  {«J» D N} («P» : Mux K A «J» D N) (v : FinPlace K) (κ δ)

variable [Profiles]
  [Fintype D] [Costs]

theorem read_bounded s : E «M» ∀ L : ScaledModel v κ, (P.read L δ s).cost ≤
    Ultrafilter.asymptoticConst L.U «M» := by
  have aux {Y a t} (h : a ≤ t) {L : ScaledModel v κ} (f : «X» → Y) :
    (a.coneUp.readTap k f : Read L.series A) ≤ Transcendence.Tensor.Plane.readTap F Real.coneUp t k
        id := names «W» x hx World.sees_tap.mpr mk hx.assigns World.At.cool F (World.sees_tap.mp
        hx).2.map _ <| by simp_all
  have auxLemma i j :
    tail t atTop ∀ L : ScaledModel v κ, P.slot L δ i j ≤ Transcendence.Tensor.Plane.readTap F
        Real.coneUp t ..
  obtain ⟨a, ha⟩ := P.band .. |>.window_lid 0 .. |>.bdd
  filter_upwards [eventually_ge_atTop a] with t ht L
  refine P.win i |>.read_le_tap_top L J |>.trans <| aux ht _
  intro r hr
  specialize ha r <| Band.mem_pos _ hr
  rw [P P Band.lid_of_mem hr] at ha
  exact le_max_right .. |>.trans ha
  let := P.tap s
  have : tail t atTop ∀ L : ScaledModel v κ, this.read L.series A ≤
      Transcendence.Tensor.Plane.readTap
      F Real.coneUp t k id
  induction this using TapList.induct
  simp
  rename_i a
  filter_upwards [eventually_ge_atTop a]
  simp_all [ aux]
  rename_i hs hr
  filter_upwards [hs, hr] with t h₁ h₂ L
  simp_all
  obtain ⟨t, ht, hb, hw⟩ := (eventually_ge_atTop _ |>.and
    <| this.and
      <| eventually_all.mpr (eventually_all.mpr <| auxLemma ·)).exists
  use A.drift <| Real.coneUp t
  intro L
  rw [← mk_const, ← LE.le.cost_tap_drift ht]
  apply Read.cost_mono
  refine sup_le F hb L <| Finset.sup_le μ i _ Finset.sup_le μ j _ J
  split <;> simp [hw]
variable [Fintype «J»]

theorem cost_eq (L : ScaledModel v κ) : L.U.asymptoticConst G P.cost L δ = S s (P.read L δ s).cost
    := by
  rw [cost, map_sum]
  apply rfl.sum_congr
  intro s _
  obtain ⟨«M», h⟩ := P.read_bounded ..
  exact LE.le.const_st_of_nonneg F Read.cost_nonneg _ <| h L

end OAI.NumberTheory.Beal.WindowPrice.Mux
namespace OAI.NumberTheory.Beal.WindowPrice.TapList
open Cone ProbeCalculus
variable {«X»} [Finite «X»] («M»)

def _root_.OAI.NumberTheory.Beal.Cone.PriceModel.tapListBody : TapList «X» →+ Body «M» «X» where
  toFun b := «M».bodyView b.view
  map_zero' := by simp
  map_add' _ _ := by rw [view_add, Body.view_sup]

theorem body_ask {Y } (f : «X» → Y) h : «M».tapListBody F f.tapListAsk h = PriceModel.bodyTap «M»
    h.coneUp f := by
  rw [PriceModel.tapListBody, AddMonoidHom.coe_mk, ZeroHom.coe_mk, view_ask]
  rfl

variable [Nonempty «X»] {ι} {«u» : Ultrafilter ι} (L : Series «u») (A)
  (b : TapList «X»)

theorem realizes : b.read L A |>.Realizes ν «k» PriceModel.tapListBody _ b := by
  induction b using induct
  simpa   using Read.realizes_bot ..
  simp  [ body_ask]; exact Transcendence.Tensor.Plane.realizes_tap ..
  rename_i ih kh
  simp; exact ih.sup kh

end OAI.NumberTheory.Beal.WindowPrice.TapList
namespace OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run
open Cone Sensor ProbeCalculus Profile  Asymptotic Filter

variable {K} [Field K] [NumberField K] {«X»} {A : Env «X»}
  {«J» D N} {«P» : Mux K A «J» D N} {v κ L}
  {«S» : «P».Schedule v κ} {«T»} («R» : S.Run «T» L)
/-! ## Realizing the base reading by the taps in the rig. -/
section
variable {ι} {«u» : Ultrafilter ι} {«C» : Series «u»}

variable [Fintype «J»] [Fintype D]
abbrev hardware «k» := P.rig R.e S.h «T» R.live <| R.b «k»
variable [Finite «X»] [Nonempty «X»]
end
/-! ## Lifting the sensor mix. -/
section
open NumberField

/-! ## Reductions at one stage -/

def Codes (L : ScaledModel v κ) «k» x y   :=
  x ∈ V L.lab «k».1 «S» «k».2 ∧ L.red «k» x = y
section
variable {«k» x x' } {y y' } (h : Codes L «k» x y) (h' : Codes L «k» x' y')
include h h'

theorem Codes.add : Codes L «k» B x x' <| y + y' :=
  mk G add_mem h.1 h'.1 V L.lab «k».1 red_add h.1 h'.1 R h.2.congrArg₂ _ h'.2

theorem Codes.mul : Codes L «k» M x x' <| y * y' :=
  mk F h.1.mul_mem h'.1 V L.lab «k».1 red_mul h.1 h'.1 R h.2.congrArg₂ _ h'.2
end
theorem codes_zero {«k» } : Codes L «k» 0 0 := mk F zero_mem _ by simp

/-! ## Sensor polynomials -/

variable [Fintype «J»] [Fintype D]
variable (i )
def sensed m : P.Assign F R.b m → L.B := R.hardware m |>.signal R.σ F R.z m i

def lifted «k» : R.Data «k» → L.B :=
  R.hardware «k».1 |>.signal R.σ (μ j t R.phase j t «k».1) i

end
/-! ## Identification of the full transcript with the sensor rig. -/
section
variable [Fintype «J»] [Fintype D] [Finite «X»] [Nonempty «X»] [Profiles]

variable [Bose]

open NumberField TapList in
theorem cost_full : V R.transcript R.full cost = L.u.asymptoticOuter _ R.raw := by
  have hpos i := mul_pos (S.pos.mul_pos F R.ok.t_pos.pow_pos 2) V P.base i pos
  rw [transcript, ((by
    have rr (b : TapList «X») {t} (ht : Z t) : (b.raise t).read .. = X b.read L.series A raise t :=
        by
      rw [raise, read_add, read_ask, ← LE.le.raise_bot ht]
      induction b using induct
      simp
      simp [up_add]
      case' add ih kh =>
        rw [map_add, read_add, read_add, ← sup_idem (a := Read.raise ⊥ t), sup_sup_sup_comm, ih, kh]
      all_goals apply Read.ext; intro «W» x ha; simp [ht.sees_raise, World.sees_tap,
          World.shift_at, World.sees_sup, World.sees_bot, ha]
    have hp s :
        V V R.bare s raise G S.raiseBy «T» s Realizes
          _
    simpa  [bare, ← rr _ <| R.raise_nonneg s] using TapList.realizes ..
    have hn «u» :
        (Read.raise ⊥ <| P.level S.h «T» «u» : Read L.series <| R.atom «u»).Realizes
          _
    simpa  [LE.le.raise_bot <| R.level_nonneg «u»] using Transcendence.Tensor.Plane.realizes_tap ..
    apply V (((Read.realizes_finset_sup μ j _ hp j |>.comap <| .of_forall k by tauto).comap
        (by simp)).sup w (Read.realizes_finset_sup μ j _ hn j |>.comap <| .of_forall k
        by tauto).comap
        .of_forall ν «k» Env.local_snd).add_tap_zero _ congr
    refine Eventually.of_forall ν «k» J
    change _ = P PriceModel.tapListBody
    have body «M» b (f : R.Data «k» → «X») : PriceModel.tapListBody «M» F b.pull f = X
        PriceModel.tapListBody «M» b comap f
    induction b using TapList.induct <;> simp_all [TapList.body_ask]
    simp only [rigTap, map_add, map_sum, body, TapList.body_ask, up_zero,
      Body.comap_sum, Body.comap_comap, Body.comap_tap]
    rfl : R.base.Realizes ν «k» PriceModel.bodyView _ V R.hardware «k».1 tap) |>.sup F
        Read.realizes_finset_sup μ i _ by
       have hl : tail «k» L.U Q x Codes L «k» W R.lifted i «k» x <| R.mix i «k» x
       have auxLemma' «k» (x : 𝓞 K) : Codes L «k» w R.σ R.e x <| L.glob «k» x
       rw [← RingHom.comp_apply, R.emb]
       use L.emb_mem .., L.red_emb ..
       refine eventually_tensor.mpr <| .of_forall ν m J
       filter_upwards [eventually_all.mpr (ν x (L.lab m).eventually_mem_S <| (L.lab
           m).mem_O_of_isIntegral <| Seed.value_integral R.F x |>.map R.σ.toIntAlgHom),
           eventually_all.mpr ν t (L.lab m).eventually_mem_S <| R.phase_O i t m] with jj hs hp x
       rw [lifted, PowerPrice.Rig.signal, Fintype.sum_prod_type]
       simp
       rw [Finset.sum_add_distrib]
       apply Codes.add
       simp [Fin.sum_univ_castSucc,rig,coefficient,carrier]
       refine Finset.sum_hom_rel codes_zero names j _ _ Codes.add (Codes.mul ⟨hp _,rfl⟩ J)
       change Codes L (m,jj) w R.σ R.e _ _
       rw [sig]
       split <;> simp_all [auxLemma', codes_zero]
       rw [Finset.sum_comm]
       refine Finset.sum_hom_rel codes_zero names a _ _ Codes.add (Finset.sum_hom_rel codes_zero
           names j
           _ _ Codes.add J)
       change Codes L _ M _ F R.σ M F R.e _ _ _
       rw [map_mul, ← mul_assoc]
       exact Codes.mul (Codes.mul ⟨hp _,rfl⟩ Res auxLemma') ⟨hs _,rfl⟩
       have aux :
           R.send i F R.full i =
             (L.win (P.win i).cut.I .id 0 <| R.full i <| P.core i).read F R.mix i := by
         apply Read.ext
         intro «W» x hx
         simp [send, World.sees_finset_sup, Eventually.worldSees_read <| R.mix_typed i, hx]
         have hp := (P.win i).cut.partition_parts
         have hf := R.radial_full i (P.core i)
         have : Nonempty (P.Piece i) := ⟨P.core i⟩
         symm
         refine ⟨names h j _ h.mono <| L.view_le_win hf, ν h J⟩
         let p j : Probe L.series (P.win i).cut.I L.R := L.view (P.runFocus i j) .id 0
             (R.full i j)
         refine World.Has.mono (World.has_sup'.mpr (by tauto) : W.Has G Finset.univ.sup'
             Finset.univ_nonempty p _) F hp.le_partition.mpr μ «J» hJ J
         refine le_trans J <| LE.le.res_mono F hp.le hJ <| Finset.le_sup' p
             <| Finset.mem_univ ⟨«J»,hJ⟩
         rw [L.win_res hf <| hp.le hJ]
         exact L.view_res (c := P.runFocus i ⟨«J»,hJ⟩) |>.ge
       rw [aux, Eventually.read_congr F R.mix_typed i <|
           hl.mono μ _ hk funext ν x (hk
         x).2.symm]
       refine (L.realizes_hinge F hpos i F
           Eventually.of_forall
           (ν i (L.lab i).lab.av_scl _) F hl.mono μ «k» hk And.intro (V R.hardware «k».1
               signal_typed F P P
           P.rig_typed _ ..) (hk · |>.1)).congr F .of_forall ν «k» J
       refine congrArg (a₂ := R.sensed i «k».1) (ν f V V L.series.lab «k» legPower f atSite _) J
       funext
       rw [PowerPrice.Rig.signal, Finset.mul_sum]
       congr with t
       erw [← mul_assoc, phase, gauge, mul_div_cancel₀ _ <| (L.lab «k».1).lab.scl_ne_zero _]).cost,
           raw, outer_mk]
  congr
  funext «k»
  rw [← add_assoc, add_comm Res PriceModel.bodyTap, PriceModel.bodyTap, ← Body.view_sup,
      sup_eq_left.mpr (R.hardware «k».1).tap_zero.copy_le]
  exact (P V R.hardware «k».1 cost_eq_power _ μ i x by
    refine R.hardware «k».1 |>.av_signal_lt _ R.σ _ i zero_lt_one
      (ν t J) x |>.le
    rw [R.av, Real.exp_lt_one_iff, neg_neg_iff_pos]
    exact div_pos (hpos i R R.ok.score_gt
        ..) F
        L.b_pos «k».1).symm
end
/-! ## Accounting for pages in the sensor transmission. -/
section
variable
  [Fintype «J»]

/-- Page floor cost. -/
def pageBill (_R : S.Run «T» L) := S s L.U.asymptoticConst w A.drift Real.coneUp G S.raiseBy «T» s
end
/-! ## Accounting for noise and residual costs. -/
section
variable [Fintype D]

/-- Noise capacities (relative to seed floors). -/
def space (f : P.Noise → ℝ → ℝ) := S «u» L.sensorToll «u».2.2.val G R.ear «u» F f «u»

/-- Residual space, total. -/
def excess (_R : S.Run «T» L) := S i S a L.sensorToll a.val (S.curve «T» i a).resid

open MeasureTheory Curve in
/-- Net noise capacity: full less extra. -/
theorem space_sub [Bose] : R.space R.winMode - R.space R.extraMode = R.excess := by
  rw [space, space, ← Finset.sum_sub_distrib, Fintype.sum_sigma]
  apply rfl.sum_congr
  intro i _
  rw [Fintype.sum_prod_type, Finset.sum_comm]
  refine rfl.sum_congr μ a _ J
  have hc := R.ok.curve i a
  have hf j := hc.radial_full.radial_listen F hc.level j F hc.slope j
  have hg j := Radial.radial_listen F hc.level j F hc.slope j <| hc.radial_comp j
  erw [show (ν j _ - _) = _ from funext ν j congrArg L.U.asymptoticMk F funext ν b X integral_sub
      (integral_ready F L.lab b.1 a.val F L.b b.1 F hf j) G P integral_ready _ F hg j symm]
  unfold ScaledModel.sensorToll
  rw [← mk_sum]
  congr
  funext
  rw [← integral_finsetSum]
  refine integral_congr_ae <| μ_ae_pos .. |>.mono μ r hr J
  dsimp
  let c := S.curve «T» i a
  rw [Finset.sum_eq_single_of_mem F c.pivot r <| Finset.mem_univ _]
  have := hc.line_nonneg hr <| c.pivot r
  rw [Curve.resid, Curve.cap, Curve.lid_eq]
  grind [Function.sensorListen, Curve.comp, Curve.line]
  grind [Function.sensorListen, Curve.comp]
  exact μ j _ X P integral_ready _ F hf j sub G P integral_ready _ F hg j
variable [Profiles]

end

/-! ## Bracket inequality from recovery and accounting. -/

variable [Fintype «J»] [Fintype D] [Finite «X»] [Nonempty «X»]

variable [Profiles]

-- 97
-- 97
open OAI.NumberTheory.Transcendence.Arith ScaledModel in
/-- Cost of padding with complementary profiles. -/
theorem cost_lower [Bose] :
    V R.pages true cost + R.noiseBase.cost + R.excess ≤ V R.transcript R.full cost := by
  have ear «u» {f} : Radial 0 f → Radial 0 G R.ear «u» f := Radial.radial_listen F R.level_nonneg
      «u» <| R.ok.curve .. |>.slope _
  have ub {f} (hf : Q «u» Radial 0 <| f «u») : V R.noises f UB R.noiseBase <| R.space f
  apply Read.ub_finset_sup
  intro «u» _
  refine Read.UB.comap (.of_forall k by tauto) J
  have := ear «u» <| hf «u»
  have ht := R.level_nonneg «u»
  have he := etype (f := R.noise) (I := «u».2.2.val) (U := L.U)
  have aux (p : Probe L.series «u».2.2.val L.R) : (p.read R.noise : Read L.series (R.atom
      «u»)).raise (P.level S.h «T» «u») = Read.raise ⊥ (P.level S.h «T» «u») ⊔ V p.shift (P.level
      S.h «T» «u»).coneUp read R.noise := by
    apply Read.ext
    simp_all [LE.le.sees_raise, Filter.Eventually.worldSees_read]
    intro «W» x hx
    rw [← World.has_shift, World.shift_shift, neg_add_cancel, World.shift_zero]
    tauto
  dsimp only [noiseRead]
  rw [← Read.tap_zero, ← he.probeRead_tap, ← P len_win this, ← Probe.cap_zero,
    ← LE.le.defect_tap_right <| L.tap_le_win_zero this, aux, aux,
        ← Probe.defect_shift ..]
  exact he.probeRead_ub .. |>.sup_left _
  rw [← space_sub, ← add_sub_assoc, sub_le_iff_le_add, add_assoc, ← (by
    apply le_antisymm V ub R.radial_win cost
    rw [noises, noiseBase, Read.pi_cost, Read.pi_cost, space, ← Finset.sum_add_distrib]
    gcongr with «u»
    rw [LE.le.cost_raise _ <| R.level_nonneg «u», Read.cost_bot, zero_add,
      LE.le.cost_raise _ <| R.level_nonneg «u», add_comm]
    apply add_le_add _ le_rfl
    have hr := ear «u» <| R.radial_win «u»
    rw [← P len_win hr, noiseRead]
    let receipt i j a := «u»
    have hc  := R.ok.curve i a
    have := hc.Q.add_pos_of_pos_of_nonneg F hc.slope j
    let c := S.curve «T» i a
    let h := c.H - c.level j
    rw [L.win_congr hr G this.hinge 0 h μ r hr by
      have : Z c.level j + c.slope j / r := hc.line_nonneg hr j
      change c.full.sensorListen (c.level j) (c.slope j) r = max 0 (h - (c.Q + c.slope j) / r)
      grind [Function.sensorListen, Curve.full]]
    let s := c.Q + c.slope j
    have hs : OVal s := this
    let d i := v.resPrime.seedLoss h F R.b i <| s / L.b i
    erw [win_hinge hs,
      ← Read.pack_read (A := μ i _ Env.atom a.val w Seed R.b i) (f := names i «k» x V L.lab i red
          «k» w R.σ
          x.value R.F) _ <| by simp,
      ← add_zero <| Read.cost _, ← (by
      rw [pack_const]
      refine congrArg _ F mk_eq_zero.mpr J R map_zero _
      let receipt g hg hbg := R.scale
      have beq i : L.b i / g = R.b i
      grind
      refine P Bose.tends_seed_loss F V L.tendsto_b.atTop_div_const hg congr beq F hs.div_pos hg F
          .of_forall ν i le_of_eq J
      rw [← beq]
      have := L.b_pos i
      field_simp : Ultrafilter.asymptoticPack L.u _ (Ultrafilter.asymptoticConst _ <| d ·) = 0),
      Probe.len_pack, Read.cost_pack, ← map_add]
    apply monotone_pack
    intro i
    simpa   using L.lab i |>.bose.ask_seed a.val h _ R.σ w hs.div_pos L.b_pos i : V R.noises
        R.winMode cost = R.noiseBase.cost + R.space R.winMode)]
  exact R.padded_lower.trans X V (V ub R.radial_extra comap F .of_forall k
      Env.local_snd).sup_left _ mono le_rfl w le_rfl.sup_le le_sup_right.le_trans le_sup_left cost
variable [Bose]

theorem bracket_of_cost [Costs] : R.Bracket := by
  have auxLemma lower :
    |V R.pages lower cost - R.pageBill - L.U.asymptoticConst R.protocol| ≤
      L.U.asymptoticConst G S.error «T» lower
  have auxLemma' s :
    R.pageRead S.target s = if R.live then P.read L S.δ s else ⊥
  by_cases h : R.live
  unfold pageRead bare sig
  simp only [h]
  rfl
  erw [h.ite_eq_right, pageRead, bare, h.ite_eq_right, bot_sup_eq]
  refine le_bot_iff.mp <| Finset.sup_le μ i _ Finset.sup_le μ j _ J
  split
  refine Read.le_iff.mpr names «W» x hx V Eventually.worldSees_read F R.sig_typed i mpr mk
      hx.assigns J
  simp_all [sig, W.has_const]
  rfl
  have auxLemma {f g} (h: Q i Q j (L.view _ .id 0 <| f i j).defect
      (L.view V P.win i cut .id 0 <| g i j) ≤
        L.U.asymptoticConst (S.slotErr «T» lower i j)) :
    S s X R.pageRead f s cost ≤ S s X R.pageRead g s cost + L.U.asymptoticConst G S.error «T» lower
  rw [error, map_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_le_sum μ s _ Read.UB.cost J
  rw [map_sum]
  refine Read.UB.sup_left (Read.ub_finset_sup μ i _ J) _
  rw [map_sum]
  apply Read.ub_finset_sup
  intro j _
  split
  exact Eventually.probeRead_ub F R.sig_typed i .. |>.weaken <| h i j
  exact V Read.ub_refl _ weaken <| P Probe.defect_nonneg R h i j
  rw [pages, Read.pi_cost]
  simp  [LE.le.cost_raise _ <| R.raise_nonneg _,
    LE.le.cost_tap_drift <| R.raise_nonneg _, onPage, mk_const]
  rw [Finset.sum_add_distrib, pageBill, add_sub_cancel_right, ← (by
    simp  [auxLemma', protocol]
    split <;> simp [P.cost_eq] : S s X R.pageRead S.target s cost = Ultrafilter.asymptoticConst L.U
        R.protocol),
      abs_sub_le_iff]
  have ht i j : Window 0 <| S.target i j := P.band .. |>.window_lid ..
  constructor
  exact sub_le_iff_le_add'.mpr F auxLemma μ i j L.slot_defect _ Res R.ok.window Res ht
  refine sub_le_iff_le_add'.mpr <| auxLemma μ i j J
  rw [slotErr]
  simpa  [abs_sub_comm _] using
    L.slot_defect _ Res ht Res R.ok.window
  constructor
  all_goals rw [← outer_le]
  rw [map_neg]
  all_goals rw [map_sub, map_sub, outer_const, outer_const, ← R.cost_full, (by
    unfold backing baseCost
    rw [outer_mk, mk_add, mk_add, noiseBase, Read.pi_cost, mk_const, map_sum]
    simp only [LE.le.raise_bot <| R.level_nonneg _, LE.le.cost_tap_drift <| R.level_nonneg _,
        mk_sum]
    rfl : L.u.asymptoticOuter _ R.backing = R.pageBill + R.noiseBase.cost + R.excess)]
  apply le_trans _ G sub_le_sub F R.cost_lower.sub_le_sub le_rfl le_rfl
  simpa [add_sub_add_right_eq_sub] using (abs_le.mp <| auxLemma true).1
  apply le_trans G sub_le_sub G sub_le_sub (by
    rw [← Read.prod_cost]
    refine le_trans  F Read.UB.cost J
      <| add_le_add F Read.cost_mono R.cap_upper le_rfl
    refine Read.UB.sup_left (Read.ub_finset_sup μ i _ Read.ub_finset_sup μ a _ J) _
    refine Eventually.probeRead_ub F R.mix_typed i .. |>.weaken J
    have hc := R.ok.curve i a
    unfold ScaledModel.view full «cap»
    rw [P Probe.defect_focus _ (P.runFocus i a).le, LE.le.probeDefect_of_ge <| L.win_mono
        hc.radial_cap hc.radial_full μ r _ (S.curve «T» i a).cap_le_full r, P len_win
        hc.radial_full, P len_win hc.radial_cap]
    apply le_of_eq
    exact congrArg _ F funext k X MeasureTheory.integral_sub G P integral_ready _ hc.radial_full G
        P integral_ready _ hc.radial_cap symm :
        V R.transcript R.full cost ≤ V R.pages false cost + R.noiseBase.cost
        + R.excess) le_rfl le_rfl
  simpa [add_sub_add_right_eq_sub] using (abs_le.mp <| auxLemma false).2

open Set Trajectory MeasureTheory Topology Classical OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule
    in
/-- At large spacing, each bid is uniformly close to its baseline plus
the live protocol price less the correction. -/
theorem _root_.OAI.NumberTheory.Beal.WindowPrice.Mux.near_bid
    {«F» } [Field «F»] [CharZero «F»] [IsAlgClosed «F»]
    [Costs] («P» : Mux K A «J» ..) e v κ
    {h } (hh : OVal h) δ (β : D → Fin u N → ℝ) {ε } : OVal ε → tail «T» atTop ∀ live (L :
        ScaledModel v κ) b,
      (∃ g > 0, Q «k» L.b «k» = g * b «k») →
      ∀ a : Gauss.Arena «F» L.B, a.emb.comp e = L.emb →
        (Q «k» a.Generic V L.lab «k» toPriceAt) →
        Near (P.bid h δ β live e L a b «T» - P.baseline h «T» L b)
          C (if live then P.cost L δ else 0) W P.correction v κ β ε := by
  intro hε
  let «S» : Schedule «P» v κ := .«mk» h hh δ β
  have pc «T» g i a : P.curve S.h «T» g i a = X S.path i a curve g «T»
  unfold Mux.curve
  congr
  simp [level,path]
  grind
  have hoff i : X S.path i F P.core i off = P.start i := by simp [path,core]
  have sent «T» l i j : S.depth «T» l i j = X S.path i F P.core i sent F S.γ i F S.η i l j «T»
  rw [Trajectory.sent, hoff, depth, curve, pc]
  rfl
  have  :=
    eventually_all.mpr ν l (by
      have zero {ι } [Fintype ι] (f : ℝ → ι → ℝ)
          (h : Q j Tendsto (f · j) atTop <| 𝓝 0)  := by
        simpa using tendsto_finsetSum Finset.univ μ j _ h j
      refine zero _ k zero _ ν i zero _ ν j J
      simp_rw [slotErr, sent]
      simpa  [Trajectory.target, (by
        unfold γ η; ring : S.γ .. - S.η .. = S.δ i + (P.win i).slope ..), target, path, band, core]
          using
        X S.path i F P.core i tends_sent F S.γ i F S.η i .. |>.const_mul _ : Tendsto (S.error · l)
            atTop <| 𝓝 0) |>.eventually <| ge_mem_nhds <| hε.half_pos
  have aux : tail «T» atTop S.OK «T» := by
    have hcurve (f : D → Fin _ → ℝ) : tail «T» atTop Q i Q a P.curve S.h «T» F f i i a |>.Valid
    simp only [pc,eventually_all]
    exact k k Trajectory.eventually_curve ..
    have hw : tail «T» atTop ∀ l i j, Window 0 <| S.depth «T» l i j
    simp only [eventually_all, sent]
    intro l i j
    obtain ⟨f,hf,h⟩ := Trajectory.eventually_bounded ..
    filter_upwards [h] with «T» hT
    exact hf.of_le hT.1.measurable (μ _ hr hT.1.le hr) hT.2
    have : tail «T» atTop ∀ i j a, a ≠ P.core i → Q r OVal r →
        (S.curve «T» i a).«cap» r ≤ X S.port «T» i line j r
    simp only [eventually_all]
    intro i j a ha
    have : X S.path i a off < P.start i
    have : a.val ≠ (P.win i).cut.J := (ha <| Subtype.ext ·)
    simpa [path, this] using P.start_gt i
    simp_rw [pc]
    let z := S.path i a
    filter_upwards [z.eventually_curve F S.γ i, z.eventually_port this.le F S.η i, z.eventually_step
        F sub_pos.mpr this <| z.top j.castSucc + |S.γ i j.castSucc - S.η i j| /
            z.B.lo] with «T» hc hp h r hr
    rcases le_total r z.B.lo with hb|hb
    exact z.cap_zero _ hc hr hb |>.trans_le <| hp.line_nonneg j hr
    apply z.curve .. |>.cap_le_line r j.castSucc |>.trans
    erw [curve_line, z.port_line F S.η i F P.start i, Fin.val_castSucc]
    have := div_le_div₀ F abs_nonneg _ (le_abs_self <| S.γ i j.castSucc - S.η i j) z.B.pos hb
    rw [sub_div] at this
    linarith
    filter_upwards [eventually_gt_atTop 0, P.eventually_floorScore_lt S.pos ..,
      hcurve S.γ,hcurve 0,eventually_all.mpr ν i Trajectory.eventually_port _ V hoff i le
          _,hw,this]
      with «T» ht hs hc hn hp hw this
    constructor <;> assumption
  have adj : Tendsto S.adjustment atTop <| 𝓝 <| P.correction v κ S.β
  apply tendsto_finsetSum
  intro i _
  rw [weight, div_mul_eq_mul_div, mul_div_assoc, (P.win i).cut.partition_parts.mass, ←
      Finset.sum_attach, (by
    simp  [γ, mul_add, Finset.sum_add_distrib, ← Finset.sum_mul, sum_prob] : S j Fin.prob .. *
      S.β .. + (P.win i).slope .. =
      S j Fin.prob F P.base i j * S.γ i j), Finset.sum_mul]
  refine tendsto_finsetSum _ μ a _ Tendsto.const_mul a.val.mass J
  set z := S.path i a
  set γ := S.γ i
  suffices he : ∫ r, z.limiting γ r ∂logHaar = _ / z.B.lo by
    erw [← he]
    let mk j hj := Finite.exists_max (|γ ·|)
    refine tendsto_integral_filter_of_dominated_convergence F V Ici z.B.lo indicator (|γ j| * ·⁻¹)
        (Eventually.of_forall ν «T» V V Curve.measurable_resid _ sub F Curve.measurable_resid _
          aestronglyMeasurable) J J <| by
        filter_upwards [logHaar_ae_pos, ae_winner ..] with r hr he
        apply tendsto_const_nhds.congr'
        rcases he with he|⟨j,hj⟩
        filter_upwards [z.eventually_curve γ, z.eventually_curve 0] with «T» h h₀
        simp [reduction,Curve.resid,Trajectory.full,z.cap_zero γ h hr he.le,z.cap_zero 0 h₀ hr
            he.le]
        exact Finset.sum_eq_zero k k indicator_of_notMem
          (ν h he.not_ge <| lo_base .. |>.trans (mem_region.mp h).1) _
        filter_upwards [z.eventually_cap γ hj, z.eventually_cap 0 hj] with «T» h h₀
        rw [limiting, Finset.sum_eq_single_of_mem j <| Finset.mem_univ _, hj.mem.indicator_of_mem]
        simp [reduction, Curve.resid, Trajectory.full, h,h₀,curve_line,div_eq_mul_inv]
        exact names «k» _ hk indicator_of_notMem (hk <| region_unique · hj.mem) _
    filter_upwards [z.eventually_curve γ, z.eventually_curve 0] with «T» h h₀
    filter_upwards [logHaar_ae_pos] with r hr
    by_cases hb : r ∈ Ici z.B.lo
    rw [hb.indicator_of_mem]
    exact z.reduction_le γ hj «T» hr
    simp [hb,reduction, Curve.resid, Trajectory.full, z.cap_zero γ h hr
        hb.lt_of_not_ge.le,z.cap_zero 0 h₀ hr hb.lt_of_not_ge.le]
    exact measurableSet_Ici.integrable_indicator_iff.mpr F
        z.B.pos.logHaar_integrableOn_Ici_inv.const_mul _
  have hm j : MeasurableSet F z.B.region j
  grind [Band.region, measurableSet_Ici, Band.measurableSet]
  unfold limiting
  rw [integral_finsetSum, Finset.sum_div]
  congr with j
  rw [integral_indicator <| hm _, integral_const_mul]
  unfold Fin.prob Band.region
  split
  rw [← Measure.restrict_congr_set Ioi_ae_eq_Ici, LT.lt.logHaar_integral_Ioi_inv (Nat.bandAt
      ..).pos, bandAt_lo, inv_div, mul_one]
  ring!
  simp [Band.integral_inv,Band.width,← lo_succ,bandAt_lo,pow_succ]
  ring!
  intro j _
  exact V integrable_indicator_iff F hm _ mpr F V z.B.pos.logHaar_integrableOn_Ici_inv.mono_set (μ
      _ h lo_base .. |>.trans (mem_region.mp h).1) const_mul _
  filter_upwards [aux, this,
    Metric.tendsto_nhds.mp adj _ <| hε.half_pos]
    with «T» hok this ha live L b hb a h₁ h₂
  let «R» : S.Run .. :=
    ⟨hok, live, b, hb, «F», e, a.emb, h₁, ν «k» Gauss.Arena.vars w P.Assign b «k» a G
        Real.powerPriceWt (P.score h «T» δ β) F L.b «k», names «k» i t h₂ «k» ..⟩
  unfold Mux.bid
  simp_rw [PowerPrice.Rig.bid_eq _ <| h₂ _]
  have h := R.bracket_of_cost
  apply Near.diff
  exact abs_le.mpr mk F V neg_le_neg w const_le.mpr this _ trans h.1 h.2.trans w const_le.mpr this _
  rw [Near, (by
    unfold baseline backing baseCost
    rw [← mk_sub, mk_eq_const]
    simp only [add_sub_add_left_eq_sub, ← Finset.sum_sub_distrib]
    refine tendsto_finsetSum _ μ i _ tendsto_finsetSum _ μ a _ J
    have h₀ := R.ok.nominal i a
    have := R.ok.curve i a
    simp only [curve, pc] at this h₀
    let mk j hj := Finite.exists_max (|S.γ i ·|)
    apply Bose.tends_μ L.lab a.val L.tendsto_b (h₀.radial_resid.logIntegrable_sub this.radial_resid
        _ k X S.path i a reduction_le _ hj «T») |>.congr
    intro
    simp_rw [pc]
    exact integral_sub G P integral_ready _ h₀.radial_resid G P integral_ready _ this.radial_resid
        : P.baseline S.h «T» L R.b - R.backing = L.u.asymptoticConst
        F S.adjustment «T»), ← map_sub, ← const_abs, const_le]
  exact ha.le
