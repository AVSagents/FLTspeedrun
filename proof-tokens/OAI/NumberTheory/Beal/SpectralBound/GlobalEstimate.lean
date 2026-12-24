import OAI.M147
import OAI.NumberTheory.Beal.Calibration.Fee
import OAI.NumberTheory.Beal.Calibration.PrimedEval
import OAI.NumberTheory.Beal.SpectralBound.PrimeErrors
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Calibration.State
open WindowPrice Spectral  OAI.NumberTheory.Transcendence.Arith
variable {K} [Field K] [NumberField K] {s : Input K} {q A}
  [Fintype A] («S» : State s q A)

/-- Neutral signals with common increment t. -/
def signals (t : ℝ) : NeutralSubstitution.Signals K S.P.env <| A × q.Fin where
  cut := S.P.angle.cut
  y j x i := S.X j x <| .inr i
  typed _ := S.P.typed _
  t j := S.d j.1 + t
variable (U )
def lockTest :=
  S j S i S.ask (ν x s.cipherVal G S.X j x i) B F S.d j.1 U +
  S j S i S.ask (S.Z j · i) F S.d j.1

/-- Test with markers, cipher and Z. -/
def neutralTest := S.marks + S.lockTest U

/-- With exact flag taps on X. -/
def flagTest U t v   :=
  S.neutralTest U + V S.signals t flagTaps F s.flag v

/-- Archive: only old markers and basal taps. -/
def archive  := S.oldMarks + S.taps .idle

/-- Archive with reserve. -/
def archivePlus m H   := S.archive + S.reserve .idle m H

theorem neutralTest_pure U : S.neutralTest U |>.Pure :=
  Test.all_add .. |>.mpr mk S.marks_pure (by simp [lockTest, ask])
theorem fee_neutralTest U : V S.neutralTest U «fee» = S.marks.fee := by
  simp [neutralTest, lockTest, ask]

theorem archive_pure : S.archive.Pure :=
  Test.all_add .. |>.mpr mk S.oldMarks_pure S.taps_taps _ |>.pure
theorem archivePlus_pure m H : S.archivePlus m H |>.Pure :=
  Test.all_add .. |>.mpr mk S.archive_pure V P S.reserve_taps _ pure
open Cone
/-- Take X-side from the first assignment and Z-side from the second. -/
def splice (x y : S.P.Assign) : S.P.Assign
  | (a, .inl i) => x _
  | (a, .inr i) => y _

omit [Fintype A] in
@[simp] theorem splice_splice x y : S.splice G S.splice x y G S.splice y x = x := by
  funext mk a i
  cases i <;> rfl

/-- Swap Z-sides between paired assignments. -/
def swapZ : Equiv.Perm <| S.P.Assign × S.P.Assign where
  toFun p := (S.splice p.1 p.2, S.splice p.2 p.1)
  invFun p := (S.splice p.1 p.2, S.splice p.2 p.1)
  left_inv p := by ext ⟨a,i⟩ <;> cases i <;> rfl
  right_inv p := by ext ⟨a,i⟩ <;> cases i <;> rfl

theorem swapZ_isIso : S.P.env.prod S.P.env |>.IsIso F S.P.env.prod S.P.env S.swapZ := by
  rw [Env.isIso_iff]
  constructor <;> intro _ _ _ h <;> have := h.1 <;> have := h.2 <;> constructor <;> rintro ⟨a, i|i⟩
      <;> tauto
end OAI.NumberTheory.Beal.Calibration.State

namespace OAI.NumberTheory.Beal.SpectralBound
section
open WindowPrice Spectral Calibration NumberField Real OAI.NumberTheory.Transcendence.Arith
variable {K} [Field K] [NumberField K]
/-- Off the distinguished set there is no contribution to the spectral bound,
and no ramification. -/
structure Covers (s : Input K) (small : Finset _)  where
  flag v : v ∉ small → V s.flag v Null
  delta v : v ∉ small → s.δ v = 0
  disc v : v ∉ small → v.abv F discr K = 1

/-- Fixed setup for small-place estimates. -/
structure Scene s where
  small : Finset <| FinPlace K
  covers : Covers s small
  t : ℝ
  U : ℝ
  width_lt : s.band.width < t
  t_lt : t < U
  flag_lt v : V s.flag v «w» / 2 < t
  flag_add_lt v : t + V s.flag v «w» / 2 < U
  /-- Shallow marker depth -/
  low : ℝ
  low_pos : OVal low
  /-- Local balancing correction -/
  loss : FinPlace K → ℝ
  /-- Required modulus -/
  «M» : ℕ
  M_pos : OVal «M»

variable {s : Input K}
def Scene.gain (z : Scene s) v   :=
  Module.finrank ℚ K *
    (2 * s.band.len * z.t + V s.flag v psi s.band + 2 * s.band.width * s.δ v) -
    2 * s.band.width * log w v.abv discr K -
    4 * z.loss v

variable {q A}
/-- Conditions on a snapshot to record comparisons. -/
structure Ready (z : Scene s) («S» : State s q A) m H  where
  q_pos : OVal q
  m_pos : OVal m
  dvd : z.M ∣ m
  basal x : Z S.d x
  top x : 4 * B F S.d x z.U ≤ S.top
  ceil x : S.d x + z.U ≤ H
  len x a : a ∈ S.old x → a.band.len = s.band.len
  low_le : z.low ≤ S.top
  far_le : 2 / s.band.lo ≤ S.top

variable [Fintype A]
variable («S» : State s q A) (l )
/-- Either marker budget or a slight overestimate, allowing the band enlargement. -/
def _root_.OAI.NumberTheory.Beal.Calibration.State.capAt :=
  2 * B s.band.len M 3 S.P.angle.η * l *
    B M F Fintype.card s.m.calibrationLetter S.h G Module.finrank ℚ K

def _root_.OAI.NumberTheory.Beal.Calibration.State.shallow := S.marks.scale <| l / S.top

/-- Exact comparison record on a snapshot. -/
structure Record (z : Scene s) («S» : State s q A) m H
    «C» («W» : FinPlace K → TestPrice K)  where
  neutral «F» : Disjoint z.small «F» →
    ∑ v ∈ z.small, v.place.weight * (S.cost «C» G S.pureTest z.U z.t -
        S.cost F «W» v W S.flagTest z.U z.t v) +
      ∑ v ∈ «F», v.place.weight * (S.cost «C» G S.pureTest z.U z.t -
        S.cost F «W» v G S.pureTest z.U z.t) ≤
    S.cost «C» G S.pureTest z.U C z.t s.band.width -
      S.cost «C» G S.pureTest z.U z.t + S.κ * S.marks.fee / S.denom
  archive v :
    S.cost F «W» v S.archive ≤ S.cost «C» S.archive
  archivePlus v :
    v.place.weight * (S.cost «C» G S.archivePlus m H -
      S.cost F «W» v G S.archivePlus m H) ≤ S.κ * S.oldMarks.fee / S.denom
  recession v «T» : T.Taps → Q l Z l → l ≤ S.top →
    S.cost F «W» v B S.marks «T» ≤ S.cost F «W» v F «S».shallow l +
      C 1 cap l S.top * S.cost «C» B S.marks «T» + l / S.top * S.cost «C» «T»
  near v : v ∈ z.small →
    S.cost F «W» v F «S».shallow z.low ≤ «S».capAt z.low - 4 * z.loss v
  far v : v ∉ z.small →
    S.cost F «W» v w «S».shallow s.band.echoDepth v.resPrime ≤
      «S».capAt F s.band.echoDepth v.resPrime - S.rebate v.resPrime
  exchange v : v ∈ z.small →
    S.cost F «W» v W S.flagTest z.U z.t v +
      S.cost F «W» v G S.archivePlus m H - S.resCost .idle m H + z.gain v ≤
    S.cost F «W» v W S.mixTest z.U z.t v + S.cost F «W» v S.archive

/-- Ability to record the comparisons, for suitable setup. -/
def _root_.OAI.NumberTheory.Beal.Spectral.Input.spectralBoundSource (s : Input K) «C»   :=
  E z ∀ {q A } [Fintype A] [Nonempty A] («S» : State s q A) m H,
      Ready z «S» m H → E «W» Record z «S» m H «C» «W»
end

section
open  Spectral Calibration Weighted
  NumberField Real
variable {K } [Field K] [NumberField K] {s : Input K}
variable (z : Scene s)
def Scene.t_pos := s.band.width_pos.trans z.width_lt

variable {z q } {A } {«S» : State s q A} {m H }

variable (s)
variable (v )
/-- Local contribution to target spectral inequality. -/
def _root_.OAI.NumberTheory.Beal.Spectral.Input.summand :=
  V s.flag v psi s.band + 2 * s.band.width * s.δ v - V s.flag v «w» * s.S v

/-- Charged contribution. -/
def _root_.OAI.NumberTheory.Beal.Spectral.Input.spectralBoundCharge :=
  Module.finrank ℚ K * s.summand v -
    2 * s.band.width * log w v.abv discr K

def _root_.OAI.NumberTheory.Beal.Spectral.Input.targetL  :=
  Module.finrank ℚ K * s.summand.wsum +
    2 * s.band.width * (Module.finrank ℚ K * OAI.NumberTheory.ABC.logRootDiscriminant K)

def _root_.OAI.NumberTheory.Beal.Spectral.Input.targetR  :=
  Module.finrank ℚ K * M s.band.width B B s.j M 2 s.band.len M 4 s.band.spectralTheta +
    2 * s.band.width * (Module.finrank ℚ K * OAI.NumberTheory.ABC.logRootDiscriminant K)

end

section
open  Spectral
  NumberField OAI.NumberTheory.Transcendence.Arith Filter
variable {K} [Field K] [NumberField K] (s : Input K)
variable (v )
def _root_.OAI.NumberTheory.Beal.Spectral.Input.LeafReady l loss   :=
  ∀ {κ} (L : ScaledModel v κ) hk I,
    Nonempty <| L.LeafPack hk s I l loss

def _root_.OAI.NumberTheory.Beal.Spectral.Input.HasOverlap t U loss «M»   :=
  ∀ {κ} (L : ScaledModel v κ) hk
    m [NeZero m] (_ : «M» ∣ m) c d (_ : Z d),
    Nonempty <| L.FlagOverlap hk s c d t U loss m

structure Prepared {s : Input K} (z : Scene s)  where
  leaf v : v ∈ z.small → s.LeafReady v z.low F z.loss v
  flagOverlap v : v ∈ z.small → s.HasOverlap v z.t z.U F z.loss v z.M

end

open  Calibration Spectral Weighted
  NumberField Real OAI.NumberTheory.Transcendence.Arith Filter
variable {K} [Field K] [NumberField K] {s : Input K}
  {q A} [Fintype A] (z : Scene s) («S» : State s q A)

def Scene.change v   :=
  Module.finrank ℚ K * B M M 2 s.band.len z.t M V s.flag v «w» F s.S v

/-- Old-slot bill. -/
def _root_.OAI.NumberTheory.Beal.Calibration.State.backlog  := 4 * s.band.width * s.band.len * S.h

/-- Depth-proportional slack required in recession. -/
def _root_.OAI.NumberTheory.Beal.Calibration.State.margin (g : Rate)  :=
  6 * S.P.angle.η * B M F Fintype.card s.m.calibrationLetter S.h G Module.finrank ℚ K +
    g.r 40000 / S.top

/-- Final fixed cost of errors, in units of ε. -/
def Scene.penalty  :=
  2 + 4 * Module.finrank ℚ K * s.band.width + 1 +
    fee v  z.small u M 3 v.place.weight

/-- Bounds on error terms and net ability to pay backlog. -/
structure Balanced g ε  where
  oldFee : S.κ * S.oldMarks.fee / S.denom ≤ ε
  «fee» : S.κ * S.marks.fee / S.denom ≤
    4 * Module.finrank ℚ K * s.band.width *
      B S.width (OAI.NumberTheory.ABC.logRootDiscriminant K / 2 + s.band.spectralTheta + ε) + ε
  low v : v ∈ z.small →
    «S».margin g * z.low - z.low / S.top * B F z.change v ε ≤ ε
  solvency : E «P» Disjoint z.small F «P».overPrimes K ∧
    «S».backlog - ε ≤ ∑ p ∈ «P», (S.rebate p - «S».margin g * s.band.echoDepth p)

structure Settled (g : Rate) ε m «C»
    «W»  where
  ready : Ready z «S» m <| g.r 500000
  record : Record z «S» m F g.r 500000 «C» «W»
  good : S.Good «C» z.U z.t z.small g ε m
  balanced : Balanced z «S» g ε

namespace Settled
variable {z «S» g ε m «C» «W»}
  (h : Settled z «S» g ε m «C» «W»)
include h

theorem bound : s.targetL ≤ s.targetR + z.penalty * ε := by
  let localVal' := S.cost «C» <| S.pureTest z.U z.t
  have rec v «T» (ht : T.Taps) {change }
    (moved : S.cost «C» B S.marks «T» ≤ localVal' + change)
    (bare : S.cost «C» «T» ≤ localVal' - S.budget + g.r 40000) {l saving } : Z l → l ≤ S.top →
        S.cost
        F «W» v F «S».shallow l ≤ «S».capAt l - saving →
            saving - change - C M F «S».margin g l M cap l S.top change ≤
      localVal' - S.cost F «W» v B S.marks «T»
  intro hn hl shallow_bound
  rw [(by
    unfold State.margin State.capAt State.budget
    grind : State.margin .. * l = State.capAt «S» l + l / S.top * C F g.r 40000 S.budget)]
  have := h.record.recession v «T» ht l hn hl
  have ht := z.low_pos.trans_le h.ready.low_le
  have := hn.div_nonneg ht.le
  have := ht.div_le_one.mpr hl
  nlinarith
  have auxLemma' v (hv : v ∉ z.small) :
    S.rebate v.resPrime - «S».margin g * s.band.echoDepth v.resPrime ≤
      localVal' - S.cost ..
  simpa   using!
  rec v _ F S.taps_taps _ (change := 0) (by simp<;>rfl) h.good.pureBare (Band.echoDepth_pos
      ..).le (Echo.depth_le .. R h.ready.far_le) G h.record.far v hv
  have auxLemma v : v ∈ z.small → v.place.weight * s.spectralBoundCharge v - u M 3 v.place.weight *
      ε ≤
    v.place.weight *
      C localVal' G S.cost F «W» v W S.flagTest z.U z.t v
  intro hv
  have := v.place.weight_pos
  rw [show s.spectralBoundCharge v = z.gain v + 4 * z.loss v - z.change v by
    unfold Input.spectralBoundCharge Input.summand Scene.gain Scene.change
    ring]
  linear_combination (norm := (grind [le_of_eq, State.archivePlus, State.archive]))
    V h.record.archivePlus v trans h.balanced.oldFee + v.place.weight *
    (h.good.sharp + h.record.archive v + h.record.exchange v hv + (by
      apply le_trans _ <| rec v _ F S.taps_taps _ (by
        rw [← add_assoc]
        exact h.good.mixed v hv : S.cost .. ≤ S.cost .. + B F z.change v ε) G h.good.mixedBare v hv
          z.low_pos.le h.ready.low_le <| h.record.near v hv
      linear_combination h.balanced.low v hv : 4 * z.loss v - z.change v - 2*ε ≤
        localVal' - S.cost F «W» v W S.mixTest z.U z.t v))
  let receipt «P» hd hb := h.balanced.solvency
  have := Finset.sum_le_sum auxLemma
  rw [Finset.sum_sub_distrib, (by
    have hs v (hv : v ∉ z.small) : s.summand v = 0
    have := z.covers.flag v hv
    simp [Input.summand, this.psi_eq_zero, this.1, z.covers.delta v hv]
    exact ((by
      have : Total (fun v : FinPlace K => log <| v.abv <| discr K)
        <| -(Module.finrank ℚ K * OAI.NumberTheory.ABC.logRootDiscriminant K)
      rw [OAI.NumberTheory.ABC.logRootDiscriminant,
        mul_div_cancel₀ _ <| Nat.cast_ne_zero.mpr Module.finrank_pos.ne']
      simpa using total_log T F discr K K
      simpa   using!
        (total_wsum' <| z.small.finite_toSet.eventually_cofinite_notMem.mono
            <| by omega).mul _ |>.sub
          <| this.mul _ : Total ..).eq_sum z.small μ v hv by
           simp [Input.spectralBoundCharge, hs v hv,
            z.covers.disc v hv]).symm : ∑ v ∈ z.small, v.place.weight * Input.spectralBoundCharge ..
                = Input.targetL s), ← Finset.sum_mul] at this
  unfold Scene.penalty
  have h₁ := this.add_le_add (by
    apply hb.trans
    rw [← sum_overPrimes K]
    refine Finset.sum_le_sum μ v hv mul_le_mul_of_nonneg_left G auxLemma' v J v.place.weight_pos.le
    exact (Finset.disjoint_left.mp hd · hv)) R h.record.neutral _ hd
  have := h.good.pure
  unfold State.b at this
  unfold Input.targetR State.backlog at *
  linear_combination h₁ + this + h.balanced.fee
end Settled

/-- Logarithmic resonance range. -/
def rangeOf (g : Rate) := Real.echoPrimes F g.r 48000 <| g.r 71000

variable [IsGalois ℚ K]

theorem _root_.OAI.NumberTheory.Beal.PrimeEstimate.Result.spectralBoundBound (hp :
    PrimeEstimate.Result) {«C» } : Input.spectralBoundSource s «C» → Input.Calibrated s «C» →
    s.Bound := by
  rintro ⟨z,hz⟩ hcold
  suffices s.targetL ≤ s.targetR by
    rw [Input.targetL, Input.targetR, add_le_add_iff_right, mul_le_mul_iff_right₀ <|
        Nat.cast_pos.mpr Module.finrank_pos] at this
    exact this
  apply ge_of_tendsto <| by
    simpa using tendsto_const_nhds  |>.add
      <| (Rate.tendsto_zero («k» := -500) <| by decide).const_mul z.penalty
  filter_upwards [hcold z.U z.t z.width_lt z.t_lt z.flag_lt z.flag_add_lt
    z.small z.M z.M_pos] with r hr
  apply (eventually_const (f := atTop (α := Rate))).mp
  let ε := r.r <| -500
  filter_upwards [hr, Rate.small F r.r_pos _, Rate.big_r z.U, Rate.big_r z.low, Rate.big_r (2 /
      s.band.lo),
    s.eventually_old_fee, Rate.big_r <| OAI.NumberTheory.ABC.logRootDiscriminant K,
      Rate.big_r s.band.spectralTheta,
    Rate.big_n F Fintype.card s.m.calibrationLetter, Rate.big_n <| Module.finrank ℚ K, Rate.both
        z.low_pos, (z.small.eventually_all.mpr μ v _ Rate.big_r _ :
      tail g atTop Local v z.small |z.change v| ≤ g.r 1), (by
        simp only [Finset.disjoint_left, mem_overPrimes]
        apply z.small.eventually_all.mpr
        intro v _
        filter_upwards [Rate.big_r _] with g h hv
        apply not_lt.mpr <| (Echo.mem_primes.mp hv).1.trans h
        rates : tail g atTop Disjoint z.small <| Finset.overPrimes K <| rangeOf g),
    (by
        let receipt c hc h := hp.mertens
        filter_upwards [(Rate.tendsto_atTop («k» := 48000) <| by decide).eventually F
            eventually_forall_ge_atTop.mpr h,
          Rate.small hc] with g hg hc' x y hx hxy
        have : g.r 24000 ≤ √ F g.r 48000
        apply le_sqrt_of_sq_le
        rates
        apply (hg x hx y hxy _ (names _ a b Echo.mem_primes.mpr mk a.le b) μ _ h
            ⟨Echo.mem_primes.mp h, Echo.mem_primes.mp h⟩).trans
        exact (g.exp_le_r <| by rates [this.trans hx.sqrt_le_sqrt]).trans <|
            by rates : ∀ᶠ g : Rate in atTop, Echo.Clear
            F g.r 48000 <| g.r <| -1000000), Rate.both s.band.pos,
        Rate.big_r s.band.hi.log, Rate.big_r _,
        Rate.big_r s.band.len, Rate.both s.band.width_pos] with g ⟨q,A,_,_,«S»,m,hm,hM,hgood⟩ hε hU
            hlow hfar hold hdisc
            htheta hcard hrank hlow
            hchange hdis hc
            hlo hhi hlog hlen hw
  have hr := hgood.toRegular
  have : Ready z «S» m F g.r 500000
  · refine ⟨J, hm, hM, (hr.d_bounds · |>.1), ν x J, ν x J, hr.len, J, J⟩
    rates [hr.q_lo]
    all_goals try rates [hr.d_bounds x,hr.top]
    all_goals rates [hr.top]
  let mk «W» hrecord := hz «S» m _ this
  refine Settled.bound ⟨this,hrecord,hgood,J⟩
  change g.r (-1) ≤ ε at hε
  have h1 : ε ≤ 1 := by rates
  have hold := hold «S» hr h1
  have hm : State.margin «S» g ∈ Set.Icc 0 (g.r <| -150000)
  unfold State.margin
  constructor <;> rates [hr.top, hr.eta, S.h_nonneg, hr.h_le]
  refine ⟨hold.trans <| by rates,
    J,
    μ v hv by rates [hm, hr.top, hchange v hv], _, hdis, J⟩
  · rw [State.marks, map_add, mul_add, add_div]
    let «C» := OAI.NumberTheory.ABC.logRootDiscriminant K / 2 + s.band.spectralTheta + ε
    refine (hold.add_le_add (d := Module.finrank ℚ K * M M 2 V S.P.angle.leaf s.band width B
        S.width «C») J).trans J
    ·
      rw [hr.denom_pos.div_le_iff₀', State.width,
        ← Finset.univ_nonempty.expect_const (s := T Finset.univ F Finset A) «C»,
        ← Finset.expect_add_distrib, Finset.mul_expect, Finset.mul_expect,
        ← S.sum_eq_denom, S.newMarks_eq_sum]
      simp  [ Finset.mul_sum]
      apply Finset.sum_le_sum
      intro x _
      rw [mul_left_comm _, ← IsGalois.card_aut_eq_finrank,
        Nat.card_eq_fintype_card, ← nsmul_eq_mul, ← Finset.card_univ, ← Finset.sum_const]
      refine Finset.sum_le_sum μ τ _ V P hr.fee_marker G s.band.len_scale _ S.κ_pos trans J
      rw [hr.width_flat .., State.band, (show S.P.angle.leaf (s.band.scale _ _) = V S.P.angle.leaf
          s.band scale _ S.κ_pos by ext <;> simp <;> ring), Band.width_scale,
          S.κ_pos.ne'.mul_div_cancel₀
          _]
    linear_combination (by rates [S.P.angle.leaf_width_sub s.band, hr.eta, hr.avg_width_le] : g.r
      (-10000000) +
        Module.finrank ℚ K *
          2 * C V S.P.angle.leaf s.band width M 2 s.band.width *
            B S.width «C» ≤
        ε)

  have := sub_le_iff_le_add'.mp <| le_of_abs_le <| hc _ (g.r 71000) le_rfl <| by rates
  rw [Finset.sum_sub_distrib, ← Finset.mul_sum, State.backlog, rangeOf]
  let m := C s.band.len (g.r (-1000000)) * M 2 s.band.width
  refine le_trans J (sub_le_sub_right (a := 2*M S.h m) J _)
  swap
  · classical
    simp only [State.rebate, ← Finset.mul_sum]
    apply mul_le_mul_of_nonneg_left _ zero_lt_two.le
    rw [State.h, Finset.expect_mul, ← Finset.expect_sum_comm]
    apply Finset.expect_le_expect
    intro x _
    rw [Finset.sum_comm, ← Multiset.card_coe, ← nsmul_eq_mul, ← Finset.card_univ, ←
        Finset.sum_const]
    apply Finset.sum_le_sum
    intro z _
    have hh := hr.len x z Multiset.coe_mem
    let mk ha hb := hr.freq x z Multiset.coe_mem
    have := z.1.band.pos.div_pos S.κ_pos
    rw [← this.le_log_iff_exp_le] at ha
    rw [← this.log_le_iff_le_exp] at hb
    rw [show m = C z.1.band.len (g.r (-1000000)) * M 2 s.band.width by grind]
    apply hc.sum_amount _ S.κ_pos
    apply le_trans _ (sub_le_sub_right ha _)
    rates
    rw [hh, sub_eq_add_neg]
    apply X add_le_add F hb.add_le_add hlog hlen trans
    rates

  unfold m
  simp only [Band.echoDepth, ← Finset.mul_sum]
  linear_combination (by
    rates [hr.h_le] :
      4 * s.band.width * g.r (-1000000) * S.h +
        State.margin «S» g * (2 / s.band.lo * ∑ p ∈ Real.echoPrimes F g.r 48000 <| g.r 71000, cap F
            log p.val p.val ) ≤ ε)
