import OAI.NumberTheory.Beal.Degree.ExposedDeterminant
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Degree
open
  Filter Cone Real
variable {«B»} [Field «B»] [CharZero «B»] {p}
  (L : LocalModel «B» p)
abbrev _root_.OAI.NumberTheory.Beal.LocalModel.degreeModel (s : ℝ) i (v : Unit → L.R i) : «B» :=
  L.lab.scl s * L.lift i F v ()

variable {Ω} {«u» : Ultrafilter Ω}
def conclude {c d a b t }
    (model : Ultrafilter.asymptoticConst F «u».degreeFlat «B» (-t) ≤ Ultrafilter.asymptoticMk _ a -
        Ultrafilter.asymptoticMk _ b)
    {err } (he : Tendsto err «u» <| nhds 0)
    (actual : tail ω «u» tail i F LocalModel.U «B» c ω + a (ω,i) ≤ d ω + b (ω,i) + err ω) :
    «u».asymptoticMk c ≤ «u».asymptoticMk d + «u».asymptoticConst t := by
  rw [show Ultrafilter.degreeFlat .. = Ultrafilter.bealTensor .. from rfl, map_neg, neg_le,
      neg_sub] at model
  rw [← Asymptotic.outer_le , map_add, Asymptotic.outer_const]
  apply le_trans _ F le_rfl.add_le_add model
  rw [← add_sub_assoc, le_sub_iff_add_le, ← add_zero <| P Ultrafilter.asymptoticOuter F
      «u».asymptoticMk d +
    _,
    ← map_zero Res Ultrafilter.asymptoticOuter, ← Asymptotic.mk_eq_zero.mpr he]
  simp  [Asymptotic.outer_mk]
  exact Asymptotic.mk_mono actual

theorem penaltyTheory [Costs] [Bose] : PenaltyTheory where
  bound {«B»} _ _ {p Ω} «u» L b rate {«X»} _ _ A c «S» «Z» d h s hd hs pen «G» ct ok := by
    let «T» : Trial «B» p Ω Unit Unit := ⟨«u», L, b, rate, «S», d.coneUp, h.coneUp, k k s, k k hs,
        k k C h d*S.mass/s, k by
        open Profile MeasureTheory Segre ProbeCalculus in
        exact by
          have auxLemma s : OVal s () → «u».oneCost L b «S» d.coneUp h.coneUp s =
              «u».asymptoticPack _ ν ω (L ω |>.ask «S» d.coneUp h.coneUp <| s .. / b ω).len
          intro hs
          refine Eq.trans G Eq.trans J X «u».pack_mk _ (μ ω i (L ω |>.queryBody .id d.coneUp
              h.coneUp (s () / b ω) i).cost <| Env.atom «S» _) symm J
          simp [Ultrafilter.oneCost, LocalModel.queryBody, LocalModel.queryLeg,
              LocalModel.powerLeg]
          rfl
          apply Asymptotic.pack_congr
          filter_upwards [rate.1.eventually <| eventually_ge_atTop 0] with ω hω
          rw [LocalModel.ask, LocalModel.query_def,
            Probe.len_ofBody _ <| LE.le.valid_query <| by positivity]
          rintro ⟨⟩
          let s : Unit → ℝ := k s
          have hh := sub_pos.mpr hd
          let H : Unit → ℝ := k h-d
          have := (Function.segreExposure H s (by tauto) () hh hs).2.const_mul S.mass
          rw [(by
            rw [← inv_div,
              ← LT.lt.logHaar_integral_Ioi_inv <| by
                  positivity, ← Measure.restrict_congr_set Ioi_ae_eq_Ici.symm,
              ← measurableSet_Ici.integral_indicator]
            apply integral_congr_ae
            filter_upwards [logHaar_ae_pos] with r hr
            simp  [Function.segreLoad, Function.roof, max_comm (0 : ℝ), hr.div_le_iff₀,
               hh.div_le_iff₀', Set.indicator] : ∫ r, Function.segreLoad (k C h d) s
         .. ∂logHaar = C h d / s ()), mul_neg, ← mul_div_assoc, mul_comm S.mass] at this
          refine receipt _ this J
          filter_upwards [lt_mem_nhds <| neg_lt_zero.mpr hs] with t ht
          let t'  := s + Pi.single () t
          have : OVal t' ()
          simpa [t'] using neg_lt_iff_pos_add'.mp ht
          apply congrArg₂ _ G auxLemma t' this G auxLemma s hs |>.trans
          apply map_sub .. |>.symm.trans
          apply Eq.trans _ Res Asymptotic.outer_const
          rw [← Asymptotic.mk_eq_const.mpr <| Bose.tends_μ L «S» rate.1 W X H.radial_roof t' (by
            grind) logIntegrable_sub G H.radial_roof s (by grind) _ μ _ hr by
              simpa  using H.roof_lip s _ t 0 hr, ← Asymptotic.pack_const]
          apply Asymptotic.pack_congr
          filter_upwards [rate.1.eventually <| eventually_gt_atTop 0] with ω hω
          have «cap» := L ω |>.bose
          simp  [H, Function.roof, max_comm (0 : ℝ)]
          rw [integral_sub G P cap.integrable_hinge _ this G P cap.integrable_hinge _ hs,
            map_sub, ← P cap.cap_ask _ hω this, ← P cap.cap_ask _ hω hs,
            Probe.cap, Probe.cap, sub_sub_sub_cancel_right, up_sub, add_sub_cancel]
    ⟩
    have := rate.1.eventually <| eventually_gt_atTop 0
    let g ω (_ : Unit) («k» : Unit → ℕ) := -pen ω F «k» ()
    refine conclude (by
      apply le_trans _ <| T.gain (μ q _ PriceModel.legSeries _ (LocalModel.degreeModel F L q.1 (s/b
          q.1) q.2) <| pen q.1) g (k ν q -«G» (q.1, q.2 ())) J J J
      rw [Fintype.sum_unique]
      fun_prop
      apply eventually_tensor .. |>.mpr
      filter_upwards [ok,this] with ω hw hb
      refine .of_forall names i _ «k» J
      simp  [g, neg_neg]
      exact X hw.2.2.2.1.gen_series (ν x (L ω).lab.int.mul_mem F (L ω).lab.scl_mem_int.mpr
          (by positivity) <| (L ω).lift_av _) hw.2.2.2.2.1 mem _
      filter_upwards [ok,this] with ω hw hb
      intro j
      constructor
      intro «k» k' h
      simp only [Function.degreeNet,  Fintype.sum_unique]
      exact sub_le_sub G mul_le_mul_of_nonneg_right w Nat.cast_le.mpr h _ (by positivity) F
          neg_le_neg w hw.2.2.2.2.1 h _
      intro d n _
      apply w le_trans neg_le_neg Res hw.2.2.2.2.2
      rw [← Finset.expect_neg_distrib]
      exact (Fintype.expect_equiv F Equiv.piUnique _
        (g ω j <| Nat.degreeKeys.degreeParts · 0) _ k rfl).ge) F V Real.boseCost_tendsto_atTop G
            dist d.coneUp h.coneUp comp rate.1 J
    filter_upwards [ok,this] with ω hw hb
    have := hs.le.div_nonneg hb.le
    let M' := L ω
    let «u»  := M'.lab.scl (s / b ω)
    have hzO x : «Z» ω x / «u» ∈ M'.O
    apply M'.mem_O_of_lt
    rw [map_div₀, M'.lab.av_scl _, div_lt_one <| exp_pos _]
    grind
    filter_upwards [eventually_all.mpr (M'.eventually_mem_S <| hzO ·),
      M'.tendsto_threshold.eventually w ge_mem_nhds exp_pos (-b ω)] with i hi hb'
    let σ : «B» → Equiv.Perm (Unit → M'.R i) := ν t Equiv.subRight k M'.red i <| t/«u»
    have eY Y : Function.Each.envPi G Env.atom «S» Y = Env.atom «S» (Unit → Y) := Env.ext k k k by
      constructor
      exact μ h e funext (by tauto)
      tauto
    simp  [ Function.degreePlain, «T», eY]
    apply «S».penaltyTransfer _ hw.1 _ hw.2.1 (ν x M'.lab.int.mul_mem F M'.lab.scl_mem_int.mpr this
        <|
        M'.lift_av _) hw.2.2.2.1 hw.2.2.2.2.1 hb σ J ..
    intro x
    apply hw.2.2.1 x |>.le.trans
    simpa
    intro x v
    nth_rw 1 [← mul_div_cancel₀ («Z» ω x) F M'.lab.scl_ne_zero _]
    rw [← mul_sub, ← mul_sub, map_mul]
    refine mul_le_of_le_one_left F M'.av.nonneg _ F M'.lab.scl_mem_int.mpr this R le_trans J hb'
    rw [← M'.red_eq_iff G V M'.S i sub_mem F M'.lift_mem _ F hi x F M'.lift_mem _,
      M'.red_sub F M'.lift_mem _ <| hi x, M'.red_lift, M'.red_lift]
    rfl
