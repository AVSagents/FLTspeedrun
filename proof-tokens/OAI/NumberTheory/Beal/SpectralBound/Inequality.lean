import OAI.M149
import OAI.M205
import OAI.M208
import OAI.M246
import OAI.M248
import OAI.NumberTheory.Beal.Calibration.Calibrate
import OAI.NumberTheory.Beal.Degree.Penalty
import OAI.NumberTheory.Beal.SpectralBound.Markers
import OAI.NumberTheory.Beal.WindowPrice.Existence
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal.SpectralBound
open Calibration Spectral ProbeCalculus WindowPrice
variable {K} [Field K] [NumberField K] {s : Input K} {q A} [Fintype A]
  {«S» : State s q A} {v z m H}
section
variable (hr : Ready z «S» m H)
include hr

end

variable [IsGalois ℚ K] [JetAPI K] [Profiles]
set_option maxHeartbeats 500000 in
open Eval in
theorem _root_.OAI.NumberTheory.Beal.WindowPrice.System.spectralBoundRecord [Nonempty A] «P» (hz :
    Prepared z) (hr : Ready z «S» m H)
    (rule : System.neutralSubstitutionRule «P» s) :
    Record z «S» m H P.C (P.W · S.κ) := by
  have hpos := S.denom_pos hr.q_pos
  have hk := S.κ_pos
  exact {
  neutral «F» hd := by
    simp only [State.cost, ← sub_div, ← mul_div_assoc, ← Finset.sum_div, ← add_div]
    apply div_le_div_of_nonneg_right _ hpos.le
    have hn c : S.neutralTest z.U + V S.signals z.t taps c = S.pureTest z.U C z.t c
    rw [State.neutralTest, add_assoc]
    congr
    rw [State.lockTest, add_right_comm, State.taps, State.packet_taps_eq,
        NeutralSubstitution.Signals.taps, ←
        Finset.sum_add_distrib,
      ← Finset.sum_add_distrib]
    congr with j
    conv_rhs =>
      rw [Fintype.sum_sum_type]
      lhs; rw [Fintype.sum_sum_type]
    simp only [State.resp_pure]
    simp only [Input.actPure, Matrix.xOnly, Input.pureH, Sum.elim_inl, Sum.elim_inr, add_zero, ←
        add_sub_assoc]
    rfl
    simpa only [hn, sub_zero, State.fee_neutralTest, State.flagTest]
      using rule F S.signals z.t _ ⟨ν j z.width_lt.le.trans w le_add_of_nonneg_left hr.basal j.1,
       μ j v z.flag_lt v |>.le.trans w le_add_of_nonneg_left hr.basal j.1⟩ F S.neutralTest_pure z.U
           S.κ_pos F sub_pos.mpr z.t_lt (.of_forall ν v by
              intro a ha _ L «W» x hx j τ
              simp [State.signals]
              simp at hx
              simp only [State.neutralTest, State.marks, State.lockTest, map_add, Test.read_add,
                World.sees_sup] at hx
              have hs := Prod.feeds_scaled hx.1.1.2 j (mul_left_comm a 4 _ ▸
                  mul_le_mul_of_nonneg_left F hr.top j.1 ha.le) τ
              simp only [map_sum, State.scale_ask, Test.read_sum, World.sees_finset_sup,
                State.sees_ask, Finset.mem_univ, forall_true_left] at hx
              simpa [Input.cipherVal, Pi.add_def, Pi.neg_def] using! hs.add
                  ((ScaledModel.Feeds.exact (hx.1.2.1.2 j
                  |>.2 (s.slot τ) |>.2)).smul (-1))) z.small «F» (μ v hv by_contra ν h hv
           (z.covers.flag v h).1) hd
  archive v := div_le_div_of_nonneg_right W P.dom v S.κ_pos S.archive_pure hpos.le
  archivePlus v := by
    simp [State.cost, ← sub_div, ← mul_div_assoc]
    apply div_le_div_of_nonneg_right _ hpos.le
    simpa  [State.archivePlus, State.archive, S.taps_taps _ |>.«fee», P S.reserve_taps _ |>.«fee»]
        using
      P.pf_pure S.κ_pos {v} <| S.archivePlus_pure m H
  recession v «T» ht l h0 hl := by
    simp  [State.cost, ← mul_div_assoc, ← add_div, add_comm S.marks]
    apply div_le_div_of_nonneg_right _ hpos.le
    let a := l / S.top
    have hp := z.low_pos.trans_le hr.low_le
    let m := S.marks
    apply P.recession v S.κ_pos F «T».pad_left.add (by
      simpa using m.mixScale (s := 1-a) (t := 1) <| by ring) |>.trans
    rw [(P.W_transfer v hk).cost_congr (t' := m.scale a) J,add_assoc]
    apply add_le_add_right
    rw [← P.C_transfer.cost_congr (t := «T» + m.scale 0) (t' := «T») J]
    apply P.C_transfer.mix (mk F h0.div_nonneg hp.le F hp.div_le_one.mpr hl)
    apply Test.Mix.refl .. |>.add
    simpa using m.mixScale (r := 1) <| by ring
    intro L
    simp [L.read_scale_zero_of (x := m) (k by simp)]
    simp [ht.pure.read_scale_zero]
  near v hv := by
    apply P.W_transfer v S.κ_pos |>.le G .div_const F .cost _ _ F .const _
    intro L
    rw [show (4 : ℝ) = 2*2 by norm_num, mul_assoc]
    simpa using! ((by
      use μ j b by
        obtain ⟨p⟩ := hz.leaf _ hv L hk <| S.P.angle.side b
        let f i := S.P.sig (j.1, .inl <| .inl i) b j.2
        let y (_ : L.ι) x i := p.N.modO G f i x
        have ty : tail n L.U S.P.env.Typed _ <| y n :=
          .of_forall k k k ν h funext k congrArg _ <| P S.P.typed_sig _ h
        let := s.band.scale cap S.κ 2 <| by positivity
        have hle r (hr : OVal r) : this.up 0 z.low r ≤ V S.P.angle.leaf S.band up 0 ..
        by_cases hd : r ∈ this
        rw [P this.up_of_mem hd, Band.up_of_mem]
        apply S.P.angle.mem_leaf_of_double
        rw [State.band, Band.mem_scale, show 2*r/S.κ = r/cap S.κ 2 by field_simp]
        exact Res Band.mem_scale hd
        exact P this.up_of_notMem hd ▸ (Band.window_up ..).le hr
        have ht := ty.probeRead_ub_bot p.probe
        rw [LE.le.defect_tap_right p.floor, p.cap, Angle.mass_side] at ht
        apply (by
          rw [← (by
          simpa  [z.low_pos.le.max_eq_right, this] using this.integral_up 0 z.low : ), ←
            IsGalois.card_aut_eq_finrank, Nat.card_eq_fintype_card, ← nsmul_eq_mul, ←
                Finset.card_univ, ← Finset.sum_const]
          refine Afford.sum ν τ P L.win_save _ z.low_pos.le _ _ G s.band.len_scale _ hk Res
              this.window_up hle J
          intro «W» x hx
          let mk ha hp := ty.worldSees_read.mp hx
          exact p.supply _
            (k ha.typed <| .of_forall k S.P.typed_sig ..)
            (ν i ha.zero.map _) hp τ : P Afford
            <| Module.finrank ℚ K * M S.P.angle.ω C Res State.cellLimit M s.band.len
                z.low) |>.trans ht |>.weaken
        grind
      intro j b o hlen
      simp only [sub_zero]
      use .inl <| .inr 0, Read.UB.mono (P L.win_full _ z.low_pos.le _ _ hlen) le_rfl bot_le :
          Cell.Plan L z.low _
        k 0)).bound z.low_pos.le hr
  far v hv := by
    apply P.W_transfer v S.κ_pos |>.le G .div_const F .cost _ _ F .const _
    intro L
    have hl := s.band.echoDepth_pos v.resPrime
    have hLocal : Cell.Plan L F s.band.echoDepth v.resPrime 0 ν o Band.echoAmount ..
    constructor
    intro j b
    rw [sub_zero, mul_left_comm, ← IsGalois.card_aut_eq_finrank, Nat.card_eq_fintype_card, ←
        nsmul_eq_mul, ← Finset.card_univ, ← Finset.sum_const]
    exact Afford.sum k L.win_full _ j b hl _ _ G s.band.len_scale _ S.κ_pos
    intro j b o hlen
    let τ := o.σ * v.bealFrob
    have hw := S.κ_pos.echoWindow s.band o.band v.resPrime
    use .inl w .inl s.slot τ, L.win_save _ j b hl _ o hlen hw J J
    intro r _
    by_cases h : r ∈ S.P.angle.leaf o.band
    simpa [P Band.up_of_mem _ h] using le_max_of_le_right <| s.band.le_depth S.κ_pos ..
    rw [P Band.up_of_notMem _ h, Band.echoProfile, ite_eq_right ν he h <|
        S.P.angle.mem_leaf_of_double he.1]
    intro «W» x hx
    have h := World.sees_finset_sup.mp hx |>.2 τ <| Finset.mem_univ _
    rw [ScaledModel.cellWin, Win.sees_read, Band.lid_zero] at h
    rw [show o.σ⁻¹ = v.bealFrob * τ⁻¹ by simp [τ], mul_smul]
    apply JetAPI.realizesProfile_frob S.κ_pos G z.covers.disc v hv hw
    intro r hr
    rw [Band.echoProfile, mul_ite, hr.ne'.mul_div_cancel₀ _, mul_zero]
    split
    rfl
    positivity
    refine h.2.mono (Band.window_up ..).toRadial V hw.dilate F prime_pos _ toRadial μ r _
        J
    by_cases h : r ∈ S.P.angle.leaf S.band
    simpa [P Band.up_of_mem _ h] using le_max_of_le_right <| s.band.le_depth S.κ_pos ..
    rw [P Band.up_of_notMem _ h, Band.echoProfile, ite_eq_right]
    intro
    have := prime_pos v.resPrime
    apply h ∘ S.P.angle.mem_leaf_of_double
    rw [State.band, Band.mem_scale]
    grind
    simpa [State.rebate] using!
      hLocal.bound hl.le hr
  exchange v hv := by
    apply P.W_transfer v S.κ_pos |>.le G .add G .sub G .add G .div_const F .cost _ _ G .div_const
        F .cost _ _ F .const _ F .const _ <| .add G .div_const F .cost _ _ <| .div_const F .cost _ _
    intro L
    have : NeZero m := .«mk» hr.m_pos.ne'
    let «P» : z.Doors L m:= ν j hz.flagOverlap v hv L S.κ_pos m hr.dvd S.P.angle.cut _ F hr.basal
        j.1 |>.some
    have h :
      (S.flagTest z.U z.t v |>.read L).cost + «P».reserveReading.cost ≤
        (S.mixTest z.U .. |>.read L).cost + V S.archive.read L cost
    conv_rhs => rw [← Read.prod_cost, ← Filter.Eventually.cost_comap <| .of_forall k S.swapZ_isIso]
    · refine LE.le.cost_decouple J (H.coneUp.readTap k id) J
      all_goals
        intro «W» x
        try rw [World.sees_sup]
        rw [Filter.Eventually.sees_comap F .of_forall S.swapZ_isIso.local, World.sees_prod]
        first | rw [World.sees_left, World.sees_right, World.sees_tap] | rw [World.sees_right]
        first | rintro ⟨⟨ha,h,«k»⟩,-,-,ht⟩ | rintro ⟨ha,h,«k»⟩
        let mk hx hy := World.assigns_prod.mp ha
        refine mk ha J
        simp only [State.mixTest, State.marks, add_assoc, Test.read_add, World.sees_sup,
            State.sees_taps] at h
        conv at h =>
          rhs
          rhs
          rhs
          enter [j]
          rw [Sum.forall]
        simp only [State.resp, Input.actMix, Matrix.fromBlocks_mulVec, ← Matrix.mulVec_add,
          Matrix.zero_mulVec, Matrix.one_mulVec, zero_add, Sum.elim_inr, add_zero, forall_and] at h
        obtain ⟨ho,hn,-,hf,hz⟩ := h
        rw [sees_archive] at «k»
        rw [State.oldMarks, Packet.sees_markers] at ho «k»
      refine World.sees_sup.mpr mk (sees_archive.mpr ⟨J, «k».2.1, hz⟩)
          World.sees_finset_sup.mpr mk
          hy μ j _ Filter.Eventually.worldSees_read (.of_forall k S.P.typed
              _) |>.mpr mk hy J
      · rw [State.oldMarks, Packet.sees_markers]
        use hy
        rintro ⟨a,i|i⟩ <;> tauto
      have h := hf j
      let y := «W».evalZ j (μ n a (x n a).2)
      change «W».Has _ (μ n a m.spectralBoundResidue G y n a)
      rw [← add_sub_cancel_left («W».evalX j (μ n a (S.swapZ (x n a)).1)) y]
      simp only [Pi.sub_apply, map_sub]
      have hb := IsUnit.hasTapMod_mulVec_iff G cipherFlag_unit s v ν i World.HasTapMod.mono F h i <|
          le_add_of_nonneg_right (s.mix_h_mem v F sub_nonneg.mpr V z.flag_lt v le V z.flag_add_lt v
              le F .inl i).1
      refine World.Has.sub J <| («P» j).by_marker _ J J
      · simp only [Sum.elim_inl, cipherFlag_mulVec] at h
        let mk hc hf := Sum.forall.mp h
        apply («P» j).by_taps _ hb
        exact hc
        all_goals
          first | apply hf 0 |>.congr | apply hf 1 |>.congr
          exact .of_forall (by tauto)
      · intro i
        simpa [Pi.sub_def] using! (hb i).sub (hz j i)
      exact j.feeds_scaled (r := 1) (by simpa) <| by simp; exact hr.top _
      rw [State.flagTest, State.neutralTest, add_assoc, State.lockTest, add_right_comm ..,
        NeutralSubstitution.Signals.flagTaps, State.marks, add_assoc, Test.read_add, World.sees_sup]
      refine mk J J
      · rw [State.oldMarks, Packet.sees_markers]
        use hx
        rintro ⟨a,i|i⟩ <;> tauto
      simp only [Test.read_add, World.sees_sup, Test.read_sum, World.sees_finset_sup,
        State.sees_ask, hx, true_and, Finset.mem_univ, forall_true_left,
        forall_and]
      have h j := Flagged.left F hf j <| flagged_of_at (x := «W».evalZ j
          (μ n a (x n a).2)) F hy.typed (.of_forall k S.P.typed
          _) F hy.zero.map _ F ht.map _ F hr.ceil _
      simp only [Flagged, cipherFlag_mulVec] at h
      refine receipt J (forall_and.mp ν j mk (Sum.forall.mp F h j).1 J) «k».2.2
      swap
      intro i
      have := (Sum.forall.mp F h j).2 i
      rw [Real.testTap, Test.read_tap]
      refine (Cone.Env.Typed.sees_tapMod F S.P.typed _).mpr mk hx J
      fin_cases i <;> simpa [State.signals, Input.flagH, Input.flagVal, add_assoc, sub_eq_add_neg]
          using! this
      simp only [State.newMarks_eq_sum, Test.read_sum, World.sees_finset_sup,
          Packet.sees_marker] at hn ⊢
      use hx, μ a ha mk hx μ τ ht mk hx hn.2 a ha |>.2 τ ht |>.2

    rw [sub_add_eq_add_sub, ← sub_sub_eq_add_sub, sub_le_iff_le_add,
        ← add_div, ← add_div, hpos.div_le_iff₀', mul_add, hpos.ne'.mul_div_cancel₀
        _,
      ← Asymptotic.const_le («u» := L.U)]
    simp  [ L.const_testPrice]
    have hu : Afford (S.archivePlus m H |>.read L) «P».reserveReading <| S.denom * (S.resCost .idle
        m H - z.gain v)
    · rw [mul_sub, ← S.sum_j_const <| z.gain v, S.denom_mul_resCost, ← Finset.sum_sub_distrib,
        State.archivePlus, add_comm, Test.read_add]
      refine Read.UB.mono (Afford.sum J |>.attach) G sup_le_sup (by
        refine Read.le_iff.mpr names «W» x hx J
        have h := hx.assigns
        simp only [State.reserve, State.packet_taps_eq, Test.read_sum, World.sees_finset_sup,
            State.sees_ask, h, true_and, Finset.mem_univ, forall_true_left]
        intro j
        rw [Sum.forall]
        simp only [State.resp, Act.idle, Matrix.one_mulVec]
        obtain ⟨a,b⟩ := World.sees_sup.mp <| World.sees_finset_sup.mp hx |>.2 j <| Finset.mem_univ j
        exact mk ((h.sees_peek_tap (S.X j)).mp a) ((h.sees_peek_tap (S.Z j)).mp b)) F
            Scene.Doors.archive_le_reserveReading «P» le_rfl
      intro j
      rw [Fintype.sum_sum_type, add_sub_assoc]
      simp only [Act.idle, add_zero]
      unfold Afford
      rw [← sup_idem «P».reserveReading, map_add]
      apply Read.UB.sup
      let d := S.d j.1
      have : d ≤ H := le_add_of_nonneg_right (z.t_pos.trans z.t_lt).le |>.trans <| hr.ceil _
      rw [← sub_zero <| ∑ _, _]
      apply Read.UB.mono (peek_upgrade w Transcendence.Tensor.Plane.probeTap Real.coneUp d
        (Probe.tap_mono <| by simp_all) (by grind [Probe.cap]) _) le_rfl
      apply le_trans _ <| Scene.Doors.archive_le_reserveReading «P»
      exact Read.le_iff.mpr names «W» x hx World.Assigns.sees_peek_tap hx.assigns _ |>.mpr
        ν i F (sees_archive.mp hx).2.1 j i |>.dvd
            <| dvd_zero _
      refine Read.UB.mono (peek_upgrade _ («P» j |>.ceil.trans
          <| Probe.tap_mono  k k by simpa using hr.ceil j.1)
        J _) le_rfl
        <| le_sup_of_le_right <| Finset.le_sup_of_le F Finset.mem_univ j le_rfl
      simpa  using! «P» j |>.le_cap
    have := Read.UB.cost hu
    grind
  }

end OAI.NumberTheory.Beal.SpectralBound

namespace OAI.NumberTheory.Beal.Spectral
set_option maxHeartbeats 500000 in
open OAI.NumberTheory.Beal.Calibration OAI.NumberTheory.Beal.Calibration.PolarAux ProbeCalculus
    Cone Profile Real ScaledModel Probe World Classical Segre Degree NumberField Filter
        SpectralBound WindowPrice Spectral Matrix
        OAI.NumberTheory.Transcendence.Arith in
theorem inequality : OAI.NumberTheory.Transcendence.Tensor.Diagonal.NoCrossing →
    SpectralInequality :=
  by
  intro hc K _ _ _ _ s
  have := bose
  have := LocalModel.BoseImpl.universality
  have := profiles
  have := Degree.penaltyTheory
  let ⟨«P»⟩ := WindowPrice.from_inputs hc.existence K
  have := Jets.jets K
  exact PrimeEstimate.result.spectralBoundBound (by
    obtain ⟨z,hz⟩ : ∃ z : Scene s, Prepared z
    obtain ⟨«S», hS⟩ : E small Covers s small
    have := eventually_cofinite.mpr s.finite |>.and
        <| eventually_cofinite.mpr s.finite_δ |>.and
        <| Place.eventually_iff_fin.mp <| Not.eventually_one <|
            (by exact_mod_cast discr_ne_zero K : T (discr K) K ≠ 0)
    let := eventually_cofinite.mp this |>.toFinset
    use this
    constructor <;> simp [this] <;> grind
    obtain ⟨b,h⟩ := s.finite.image (s.flag · |>.«w») |>.insert 0 |>.bddAbove
    have hb v : V s.flag v «w» ≤ b
    apply h
    grind [Flag.Null]
    obtain ⟨t,hwt,hbt⟩ := (eventually_gt_atTop s.band.width |>.and <| eventually_gt_atTop <|
      b/2).exists
    have ht v : V s.flag v «w» / 2 < t
    grind
    choose loss _ leaf flagOverlap using ν v JetAPI.flagOverlap s v t V ht v le
    obtain ⟨l,hlpos,hleaf⟩ := (eventually_gt_atTop 0 |>.and <| S.eventually_all.mpr μ v _ leaf
      v).exists
    obtain ⟨U,hU',htu,hu⟩ := ((S.eventually_all.mpr μ v _ flagOverlap v).and <|
      w V eventually_gt_atTop t and eventually_gt_atTop B t cap b 2).exists
    choose! q hq hp using hU'
    use .«mk» «S» hS t U hwt htu ht ν v by linarith [hb v] l hlpos loss _ <| Finset.prod_pos hq,
      hleaf
    exact fun v hv κ L hk m _ dvd => hp v hv L hk m <| Finset.dvd_prod_of_mem q hv |>.trans dvd

    use z, fun «S» m H hr => mk _ «P».spectralBoundRecord hz hr G
        PrimeEstimate.result.neutralSubstitutionRule «P» s) <| by
        have  := Degree.segreTheory
        exact Tree.calibration_of_selection G s.treeSelection F «P».of_saturated (by
          intro «Z» h g n «F» _ _ t ht
          have : Fact _ := ⟨CharP.char_is_prime «F» _⟩
          let p : PPlace K (ringChar «F») := Classical.ofNonempty
          let «w» := p.1
          obtain ⟨τ,hτ,hr⟩ :
            ∃ τ : Test K <| Angle.segreEnv g n «F», τ.Taps ∧
              ∀ {v κ } («Z» : ScaledModel v κ),
                Ultrafilter.asymptoticConst Z.U F Z.testPrice.cost τ = (Series.segreTaps Z.series g
                    n «F»
                    t).cost
          let p := ringChar «F»
          obtain ⟨m,e,he⟩ : ∃ (n : ℕ) (e : «F» →+ Fin n → ModO K p), Function.Injective e
          have : Nontrivial <| ModO K p
          rw [← Finite.one_lt_card_iff_nontrivial, ModO.card]
          exact one_lt_pow₀ (Fact.out (p := p.Prime)).one_lt Module.finrank_pos.ne'
          let i : ZMod p →+* ModO K p := ZMod.castHom w ringChar.dvd ModO.cast_self _ _
          let := ZMod.castHom F dvd_refl p «F» |>.toAlgebra
          let := Module.finBasis F ZMod p «F»
          exact ⟨_, AddMonoidHom.pi ν j i.toAddMonoidHom.comp V this.coord j toAddMonoidHom,
            names _ _ h this.equivFun.injective <| funext (i.injective <| congrFun h ·)⟩
          choose ff hl using ModO.modO_surjective (K := K)
          let f (j : Fin <| 2*n-1) (x : Bool × Fin n → «F») := x.segreCoeff j
          let τ j i : Tap .. := ⟨⟨_,_,g.mid_le⟩,ν x ff (e (f j x) i),typed _,p⟩
          use S j S i Real.testTap G τ j i t
          constructor
          simp
          intro v κ «Z»
          have hr j : (S i Real.testTap G τ j i t).read «Z» = (Transcendence.Tensor.Plane.probeMask
              (I := g.all) g.mid 0 t.coneUp).read k f j
          simp only [Test.read_sum, Test.read_tap, Tap.read, Cut.tapMod_ne_zero, τ, hl]
          apply Read.ext
          intro «W» x hx
          have hg i : tail _ Z.U.toFilter (Angle.segreEnv g n «F»).Typed g.all ν y e (f j y) i :=
              .of_forall k typed _
          rw [World.sees_finset_sup, Filter.Eventually.worldSees_read <| .of_forall k typed _]
          simp [Filter.Eventually.worldSees_read <| hg _, hx]
          apply g.mid_le.has_mask_pi _ |>.symm.trans
          use g.mid_le.has_mask_of_injective _ <| .of_forall k he, ν h h.mask_map g.mid_le _
          simp [ScaledModel.testPrice, hr]
          let L := Z.series
          let «P» : Probe L g.all «F» := Transcendence.Tensor.Plane.probeMask g.mid 0 t.coneUp
          have := (Read.ub_finset_sup
              μ «k» _ Filter.Eventually.probeRead_ub_bot F typed_output «k» «P» : Series.segreTaps
                  .. |>.UB
              _ <| ∑ _ : Fin <| 2*n-1, P.defect _).cost
          unfold «P» Transcendence.Tensor.Plane.probeMask at this
          rw [Finset.sup_bot, Read.cost_bot, zero_add,
            ← g.mid_le.focus_tap 0, P Probe.defect_focus _ g.mid_le,
            Transcendence.Tensor.Plane.probeTap, Transcendence.Tensor.Plane.probeTap,
                Probe.defect_tapSeq,
                Asymptotic.mk_const, ← map_sum] at this
          exact LE.le.const_st_of_nonneg F Read.cost_nonneg _ this

          have : w.resPrime.val.CharP «F» := p.2 ▸ inferInstanceAs Res CharP
          rw [← hr «Z», Asymptotic.const_le, h hτ, ← show (P.W «w» 1).cost τ = P.C.cost τ by
            apply le_antisymm <| P.dom «w» one_pos hτ.pure
            simpa [hτ.fee] using P.pf_single «w» one_pos hτ.pure]
          apply P.W_transfer «w» one_pos |>.le F .const _ <| .cost τ
          intro L
          rw [← Asymptotic.const_le , hr]
          have {p «R» } [CommRing «R»] [Finite
              «R»] : Finite <| Nat.Primes.Modp p «R» := Finite.of_surjective _
                  Ideal.Quotient.mk_surjective
          let localVal := Nat.card «F»
          have : T 2 ℝ ≤ localVal
          exact_mod_cast Nat.succ_le_of_lt Finite.one_lt_card
          let receipt D «E» receipt hc hlen receipt hD hl he := g.periods this (one_pos.mul_pos <|
              log_pos <| by
           exact_mod_cast
            w.resPrime.prop.one_lt : OVal 1 * log w.resPrime.val) ht
          have : L.U.asymptoticConst M n.mainTerm M g.ω M D.len t ≤
            X g.outputs n W L.segreWindow g D t cost
          apply Asymptotic.le_of_forall_le_add_const
          intro ε hε
          let receipt b hb hf := (eventually_mem_nhdsWithin.and <| (show ContinuousWithinAt (ν b
              n.mainTerm * M g.ω b) (Set.Iio <| D.len*t) (D.len*t) by fun_prop).eventually <|
              lt_mem_nhds <| sub_lt_self _ hε).exists
          let receipt «M» hfit hg := g.exists_gain_gt D ht hb
          rw [← sub_le_iff_le_add]
          exact Asymptotic.const_le.mpr F hf.le_of_lt.trans G mul_le_mul_of_nonneg_left F
              hg.le.mul_le_mul_of_nonneg_left g.omega_pos.le n.mainTerm_nonneg R L.meshCompare n
                  hfit
          let wide := L.segreWide g «F» t
          let err := L.U.asymptoticConst M M 2 n M M M g.η g.ω t F log localVal
          refine le_of_add_le_add_right (a := err) <| le_trans J <| this.trans <| le_trans (b :=
              (Angle.outputs g n wide).cost) J J
          swap
          unfold localVal at hc hlen
          choose l hla hlb using ν i labels F L.lab i «F»
          let label j x := L.red j <| l j.1 x
          refine Twin.compare («A» := ν b L.win F g.side b .id 0 G E.up 0 M 3 t)
            («B» := k w Transcendence.Tensor.Plane.probeTap Real.coneUp M 3 t) (label := label)
            ⟨k by
            have ht : Z 3*t := by positivity
            rw [LE.le.probeDefect_of_ge <| tap_le_win_zero (E.window_up ..).toRadial,
              LE.le.probeDefect_of_ge <| Probe.tap_mono <| by simp_all,
              Probe.len_tap_zero, Probe.len_tap_zero, sub_zero, sub_zero, Probe.len_tap,
                  Asymptotic.mk_const,
              ← Probe.cap_zero, ← up_zero, win_cap_up, ht.max_eq_right, sub_zero, hlen,
              Sector.dot_up, mul_right_comm],J,J,J⟩
          intro «W» b y hy h
          exact World.has_tap.mpr mk hy.typed at_of_win E.isBand (by
          let := Fintype.ofFinite «F»
          obtain ⟨n,-,hn⟩ := FiniteField.card «F» w.resPrime.val
          simp
          use n, n.pos) hc l F .of_forall hla h
          intro «W» b x y hx hy
          apply ScaledModel.has_view_bilin_mixed  (E.window_up
              ..).toRadial F Real.radialConst _ (D.window_up
              ..).toRadial le_rfl le_rfl F g.side_le b
            F g.side_le _ F he b Shape.mul hx
          rwa [win_const, up_zero]
          intro «W» y «k» hy h
          apply World.Has.mono _ <| (by
            rw [ScaledModel.segreWindow, view, up_zero, Transcendence.Tensor.Plane.probeMask, P
                Probe.pull_focus _ g.wide_le]
            apply LE.le.focus_mono g.wide_le
            rw [← view_full]
            refine Probe.le_iff.mpr names «W» x hx J
            let mk h₀ h₁ := World.has_pull.mp hx
            let mk ht₀ ha₀ := World.has_tap.mp h₀
            let mk ht₁ ha₁ := World.has_tap.mp h₁
            let f (j ) := Function.invFun (Nat.Primes.modp («R» := L.R j) w.resPrime)
            have hy := World.has_tap.mpr mk F ht₁.map f ha₁.map f
            have := D.window_up 0 t |>.toRadial
            rw [← sub_add_cancel x _]
            refine World.Has.add (this.has_view_of_dvd L.val_p hl F ht₀.sub F ht₁.map f F
                (up_zero.symm ▸
                ha₀).sub G World.At.cool F ha₁.map f (by simp_all) J) <| hy.mono G (μ hf h
                    view_le_win hf
                |>.trans <|
                win_le_tap hf h) this J
            refine .of_forall μ j ω (P Ideal.Quotient.eq_zero_iff_dvd).mp J
            simpa using sub_eq_zero.mpr V Function.invFun_eq F Set.mem_range_self _ symm
            intro r _
            by_cases hr : r ∈ D
            rw [P D.up_of_mem hr, max_eq_right ht]
            rwa [P D.up_of_notMem hr] :
                  ScaledModel.segreWindow L g D t ≤
              (Transcendence.Tensor.Plane.probeMask g.wide 0 F Real.coneUp t).pull 0 k
                  Nat.Primes.modp
                  w.resPrime |>.toAddMonoidHom)
          refine World.has_pull.mpr mk F World.has_tap.mpr J J
          let f j (x : Bool × Fin n → «F») := Function.segreCoeff (label j ∘ x) «k»
          use hy.typed (f := f) <| .of_forall k typed _
          exact hy.zero.map f
          have hlabel : tail j L.U ∃ φ : «F» →+* Nat.Primes.Modp ..,
              Q x Nat.Primes.modp w.resPrime G label j x = φ x := eventually_tensor.mpr <|
                  .of_forall hlb
          let receipt «S» hS H := hlabel.exists_mem
          let f j  :=
            if hj : j ∈ «S» then H j hj|>.choose.toAddMonoidHom else 0
          apply h.mask_map g.wide_le f |>.congr
          filter_upwards [hS] with j hj
          funext ω
          simp only [f, dite_eq_left hj]
          change X H j hj choose _ = Nat.Primes.modp w.resPrime _
          simp [Function.segreCoeff, apply_ite]
          congr 1
          grind
          swap
          let «P» := wide
          let : Probe L.series g.all «F» := Transcendence.Tensor.Plane.probeMask g.mid 0
              t.coneUp
          have len I hI  :
              ((Transcendence.Tensor.Plane.probeMask I 0 t.coneUp : Probe L.series g.all
                  «F»)).len =
                L.U.asymptoticConst M M I.mass t F log localVal
          rw [← Probe.cap_zero, Transcendence.Tensor.Plane.probeMask, P LE.le.cap_focus hI,
              Probe.cap_zero,
            Probe.len_tap, Asymptotic.mk_const, Sector.dot_up]
          have hub : (Angle.outputs g n «P»).UB (Angle.outputs g n
              this) <| ∑ _ : Fin <| 2*n-1, «P».defect this := Read.ub_finset_sup μ «k» _
                  Eventually.probeRead_ub F typed_output «k» ..
          apply hub.cost.trans
          unfold err
          rw [Finset.sum_const, Finset.card_univ,Fintype.card_fin, ← Nat.cast_ofNat («R» := ℝ) (n
              := 2), ← Nat.cast_mul, ← nsmul_eq_mul, map_nsmul]
          apply add_le_add le_rfl
          apply X nsmul_le_nsmul_left F P.defect_nonneg this Res Nat.sub_le trans
          apply nsmul_le_nsmul_right
          rw [LE.le.probeDefect_of_ge <| by
          unfold this «P»  Transcendence.Tensor.Plane.probeMask
          rw [← P Probe.focus_focus g.mid_le_wide g.wide_le]
          exact g.wide_le.focus_mono <| (ν hab V g.mid_le_wide.focus_le_iff F tap_mono hab
              mpr V
              g.mid_le_wide.res_tap _ ge) <| by simp_all, len _ g.wide_le, len _
              g.mid_le, g.mass_mid, ← map_sub, Asymptotic.const_le,
            ← sub_mul, ← sub_mul]
          have : Z log localVal := log_nonneg <| by linarith
          gcongr
          linarith [g.mass_wide_le]
          unfold err
          rw [← map_add, Asymptotic.const_le]
          apply le_trans _ G mul_le_mul_of_nonneg_left G mul_le_mul_of_nonneg_left F
              hD.mul_le_mul_of_nonneg_right ht g.omega_pos.le n.mainTerm_nonneg
          unfold Nat.mainTerm
          linear_combination (by
            have := g.pos
            have := g.omega_pos
            positivity : Z (6*n + 6*√ M 2 n) * g.η * t * g.ω * log localVal)) Res sweepUpper (by
            intro q hq A _ _ «S» U t «T» m «M» H ht hU hH hM hm
            apply «P».C_transfer.le G .add G .const_mul 2 G .sub G .div_const F .cost _ _ F .const
                _ F
                .const _ <| .add G .sub G .div_const F .cost _ _ F .const _ <| .div_const F .cost _
                    _
            intro L
            let r j : Row .. := {
              c := S.P.angle.cut
              sig := S.primed j
              typed := S.P.typed _
              d := S.d j.1
              U, t, «T», m, «M», H, ht, hU, hM, hm
              hH := hH j.1
            }
            have path a : (S.taps a).read L = Finset.univ.sup ν j r j |>.path a
            simp only [State.taps, State.packet_taps_eq, Test.read_sum, State.ask, Test.read_tap]
            rfl
            have endpt a n : (S.oldMarks + S.taps a + S.reserve a n H).read L =
                S.oldMarks.read L ⊔ Finset.univ.sup ν j r j |>.endpt ..
            simp only [Test.read_add, path, State.reserve, State.packet_taps_eq, Test.read_sum,
                State.ask, Test.read_tap]
            rw [sup_assoc, ← Finset.sup_sup]
            rfl
            have price a n : S.denom * S.resCost a n H = S j V r j price a n
            simp only [S.denom_mul_resCost, Row.price, r, Angle.cut_J, Angle.mass_mid]
            have hn {x y z p q b : ℝ} : x ≤ 1 / 2 * y + 1 / 2 * z + C M S.denom p cap B M S.denom q
                M S.denom
                b 2 → 2 * C cap x S.denom p + b ≤ y / S.denom - q + z / S.denom
            intro h
            have := S.denom_pos <| NeZero.pos _
            field_simp
            linarith
            apply hn
            rw [price, price, ← S.sum_j_const, ← Finset.sum_add_distrib, Finset.sum_div,
              ← Finset.sum_sub_distrib, ← S.P.angle.mass_mid]
            apply Asymptotic.const_le («u» := L.U).mp
            simp only [map_add, Asymptotic.const_mul,L.const_testPrice,endpt,Test.read_add,path]
            choose «D» hI hu using (ν j (r j).polar (L := L.series))
            rw [map_sum]
            apply (Read.ub_finset_sup (μ j _ hu j)).sup_left (S.oldMarks.read L) |>.cost.trans
            apply add_le_add _ le_rfl
            convert (Real.interp_refl _ (S.oldMarks.read L) |>.sup <| Read.interp_finset_sup (d :=
                Finset.univ) μ j _ hI
                j).cost (by norm_num) using 3
            all_goals norm_num [r, Row.fwd, Row.bwd]) Res taper
