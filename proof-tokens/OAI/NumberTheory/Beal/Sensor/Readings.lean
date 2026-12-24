import OAI.NumberTheory.Beal.ProbeCalculus.Tuples
import OAI.NumberTheory.Beal.Sensor.Bracket
import OAI.NumberTheory.Beal.Sensor.Listening
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Readings for the sensor argument

We work in a concrete run of the sensor rig at zoom. The actual
transcript will consist of a *base* (the rig taps) and one reading
per sensor through the full profile (of that sensor's power leg).
Here we write this reading in sector pieces; it hears through the
focused profile on each piece. We also introduce readings on
individual inputs through other profiles, for comparison.

-/

noncomputable section
namespace OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run
open Cone Sensor ProbeCalculus Profile
  Classical
variable {K} [Field K] [NumberField K] {«X»} {A : Env «X»}
  {«J» D N} {«P» : Mux K A «J» D N} {v κ L}
  {«S» : «P».Schedule v κ} {«T»} («R» : S.Run «T» L)

/-! ## Conventions -/

/-- Assignments of all noise variables. -/
abbrev Random («k» : L.ι) := P.Noise → Seed F R.b «k».1

/-- Assignments of all variables. -/
abbrev Data «k» := («J» → «X») × R.Random «k»
abbrev onPage (_R : S.Run «T» L) (_ : L.ι) := A
abbrev atom («u» : P.Noise) («k» : L.ι) : Env w Seed R.b «k».1 := Env.atom «u».2.2.val _
abbrev pageEnv [Fintype «J»] («k» : L.ι) : Env <| «J» → «X» := Function.Each.envPi k R.onPage «k»
section
variable [Fintype D]
abbrev seedEnv «k» : Env <| R.Random «k» := Function.Each.envPi (R.atom · «k»)
abbrev env [Fintype «J»] «k» : Env <| R.Data «k» := R.pageEnv «k» |>.prod <| R.seedEnv «k»
end

/-- The focus for a piece. -/
abbrev _root_.OAI.NumberTheory.Beal.WindowPrice.Mux.runFocus («P» : Mux K A «J» D N) i (a : P.Piece
    i) : Cut :=
  .«mk» _ a <| P.win i |>.cut.partition_parts.le a.property

/-! ## The sum to be transmitted -/

/-- Factor divided out of each sensor polynomial. -/
def gauge : S.Run «T» L → D → L.I → L.B :=
  names _R i «k» L.lab «k» |>.lab.scl <| P.floorScore S.h «T» i / L.b «k»
def phase i t «k»   := R.z «k» i t / R.gauge i «k»
section
variable (i )
def sigCoeff (j : N.Fin) «k»  := L.red «k» <| R.phase i (j.castSucc, none) «k».1

/-- Signal on one page. -/
def sig «k» x   :=
  if R.live then L.glob «k» <| P.win i |>.x x else 0
def noiseCoeff i j a «k»  :=
  L.red «k» W R.phase i (j, some a) «k».1 * L.glob «k» V P.win i d

/-- Noise from one letter. -/
def noise «k» (x : Seed <| R.b «k».1) : L.R «k» := L.red «k» w R.σ x.value R.F
def sigMix «k» (x : «J» → «X»)  :=
  S j R.sigCoeff i j «k» * R.sig i «k» F x G P.page i j
def noiseMix i a  «k» (x : R.Random «k»)  :=
  S j R.noiseCoeff i j a «k» * R.noise «k» (x receipt i j a)
def mix «k» (x : R.Data «k»)  := R.sigMix i «k» x.1 + S a R.noiseMix i a «k» x.2
end

/-! ## Pages -/

section
variable [Finite «X»] [Nonempty «X»] [Fintype D] [Fintype «J»]
def bare (s : «J») : Read L.series R.onPage := (if R.live then P.tap s else 0).read ..

/-- Collection on a page, before raising. -/
def pageRead (f : D → N.Fin → ℝ → ℝ) s   :=
  R.bare s ⊔
    Finset.univ.sup ν i Finset.univ.sup ν j if P.page i j = s then L.view V P.win i cut .id 0 G f i
        j |>.read F R.sig i
      else ⊥

/-- Shifted bare readings. -/
def pageBase : Read L.series R.pageEnv := Read.pi ν s R.bare s |>.raise <| S.raiseBy «T» s

/-- Pages to bracket. -/
def pages (lower : Bool) : Read L.series R.pageEnv :=
  Read.pi ν s R.pageRead G S.depth «T» lower s |>.raise <| S.raiseBy «T» s

/-! ## Noise readings -/

/-- Profile heard on a particular noise input when requesting a given output profile. -/
def ear (_R : S.Run «T» L) «u» f :=
  Function.sensorListen W P.level S.h «T» «u» (S.curve «T» «u».1 «u».2.2 |>.slope «u».2.1) f
def noiseRead «u» (f : ℝ → ℝ) : Read L.series <| R.atom «u» :=
  L.win «u».2.2.val .id 0 G R.ear «u» f |>.read R.noise
def noiseBase : Read L.series R.seedEnv :=
  Read.pi (Read.raise ⊥ <| P.level S.h «T» ·)
def noises (f : P.Noise → ℝ → ℝ) : Read L.series R.seedEnv :=
  Read.pi ν «u» X R.noiseRead «u» F f «u» raise <| P.level S.h «T» «u»
def extraMode (_R: S.Run «T» L) («u» : P.Noise) : ℝ → ℝ := S.curve «T» «u».1 «u».2.2 |>.comp «u».2.1
def winMode (_R : S.Run «T» L) («u» : P.Noise) : ℝ → ℝ := S.curve «T» «u».1 «u».2.2 |>.full

/-! ## Combined readings -/

def base : Read L.series R.env := R.pageBase.prod R.noiseBase

/-- One sensor, sending the given profiles. -/
def send i (f : P.Piece i → ℝ → ℝ) : Read L.series R.env :=
  Finset.univ.sup ν a L.view G «P».runFocus i a .id 0 F f a |>.read F R.mix i
def transcript (f : Q i P.Piece i → ℝ → ℝ)  :=
  R.base ⊔ Finset.univ.sup ν i R.send i <| f i
def full (_R : S.Run «T» L) i (a : P.Piece i) : ℝ → ℝ := S.curve «T» i a |>.full
def «cap» (_R : S.Run «T» L) i (a : P.Piece i) : ℝ → ℝ := S.curve «T» i a |>.«cap»

/-- Full transcript plus complementary readings (excluding the paying pieces). -/
def padded  := R.transcript R.full ⊔ V R.noises R.extraMode right R.pageEnv

/-- Side information on pages: the full profile on the signal mix. -/
def side : Read L.series R.pageEnv :=
  Finset.univ.sup ν i Finset.univ.sup ν a L.view G «P».runFocus i a .id 0 G R.full i a |>.read F
      R.sigMix i
end

/-! ## Valuations, typing, level bounds. -/

section Phase
variable (i : D) (t «k»)
def gap (_R : S.Run «T» L) i t := P.score S.h «T» S.δ S.β i t - P.floorScore S.h «T» i

-- 60
theorem phase_O : R.phase i t «k» ∈ V L.lab «k» O := by
  apply L.lab «k» |>.mem_O_of_lt
  rw [phase, map_div₀, R.av, gauge, (L.lab «k»).lab.av_scl, ← Real.exp_sub, ← neg_sub',
      Real.exp_lt_one_iff, neg_neg_iff_pos]
  exact sub_pos.mpr <| div_lt_div_of_pos_right Res R.ok.score_gt F L.b_pos «k»

-- 61
-- 61
theorem val_phase : L.Val (ν j L.red j <| R.phase i t j.1) <| R.gap i t := by
  refine ⟨_, .of_forall ν «k» mk Res R.phase_O J, .of_forall k rfl, J⟩
  exact div_ne_zero (ne_zero_of_map (R.av .. |>.trans_ne V Real.exp_pos _ ne')) ((L.lab
      «k»).lab.scl_ne_zero _)
  apply tendsto_const_nhds.congr
  intro «k»
  rw [phase, map_div₀, R.av, gauge, (L.lab «k»).lab.av_scl, ← Real.exp_sub, gap, ← neg_sub', ←
      sub_div, Real.log_exp, neg_neg, mul_div_cancel₀ _ F L.b_pos «k»]

theorem val_sigCoeff j : L.Val G R.sigCoeff i j <| S.port «T» i |>.slope j := by
  simpa  [gap, score, add_sub_assoc] using! R.val_phase ..

def val_noiseCoeff j a := (by
    simp [ Mux.curve, γ, gap, score, add_assoc] : (S.curve «T» i a).slope j = R.gap i (j, some
      a) + V P.win i slope v κ) ▸ (R.val_phase ..).mul <| L.val_glob V P.win i ne

theorem sig_typed : tail j L.U A.Typed (P.win i).cut.I <| R.sig i j := by
  refine .of_forall fun j x y h => J
  rw [sig, sig, P.win i |>.typed h]

section
variable [Fintype «J»]
theorem sigMix_typed :
    tail j L.U V R.pageEnv j Typed (P.win i).cut.I <| R.sigMix i j := by
  filter_upwards [R.sig_typed i] with j h
  exact names x y e rfl.sum_congr (by tauto)

theorem mix_typed [Fintype D] :
    tail j L.U V R.env j Typed (P.win i).cut.I <| R.mix i j := by
  filter_upwards [R.sigMix_typed i] with j h
  intro x y e
  rw [mix, h e.1]
  congr 1
  congr with a
  apply rfl.sum_congr
  intro n _
  rw [e.2 _ (Mux.runFocus ..).le]
end

include «R»
theorem raise_nonneg s : Z S.raiseBy «T» s :=
  X mul_pos F P.off_pos _ F S.pos.mul_pos R.ok.t_pos le

theorem level_nonneg «u» : Z P.level S.h «T» «u» := R.ok.curve .. |>.level «u».2.1
theorem radial_full a : Radial 0 <| R.full i a := R.ok.curve .. |>.radial_full
theorem radial_cap a : Radial 0 <| R.cap i a := R.ok.curve .. |>.radial_cap
theorem radial_extra «u» : Radial 0 <| R.extraMode «u» :=
  R.ok.curve .. |>.radial_comp «u».2.1
theorem radial_win «u» : Radial 0 <| R.winMode «u» := R.radial_full ..
end Phase

open World
/-! ## Relating page readings to hearing the combined signal through the cap. -/
variable {«W» : World L.series} {I} {p : Probe L.series I L.R}
    {x y}

-- 85
/-- Isolate a term by subtraction. -/
theorem has_of_sum {ι : Type} [Fintype ι] j {f : ι → W.Val L.R} : W.Has p S i f i → (∀ i ≠ j, W.Has
    p <| f i) → W.Has p F f j := by
  intro hs hf
  rw [← P Finset.add_sum_erase <| Finset.mem_univ j] at hs
  have : W.Has p (fee i F Finset.univ.erase j f i) := has_sum (by simp_all)
  simpa using hs.sub this

/-! ## Pages -/

section
variable («W» : World L.series)
variable (x : W.Val k «J» → «X») (i )
def sIn (j : N.Fin) : W.Val L.R :=
  μ «k» «w» R.sig i «k» <| x «k» «w» <| P.page i j
def sOut (j : N.Fin) : W.Val L.R :=
  μ «k» «w» R.sigCoeff i j «k» * R.sIn «W» x i j «k» «w»
def sMix : W.Val L.R := μ «k» «w» R.sigMix i «k» <| x «k» «w»

variable {«W» x}
theorem sMix_eq i : R.sMix «W» x i = S j R.sOut «W» x i j := by
  funext
  simp [sMix, sOut, sIn, sigMix]

variable [Finite «X»] [Nonempty «X»] [Fintype «J»]

-- 97
-- 97
theorem sIn_tap (hx : W.Sees R.pageBase x) i j :
    W.Typed (P.win i).cut.I (R.sIn «W» x i j) ∧
    W.At w Real.coneUp X S.port «T» i level j (R.sIn «W» x i j) := by
  use assigns_pi.mp hx.assigns _ |>.typed <| R.sig_typed i
  have : W.shift _ |>.At .. :=
    (LE.le.sees_raise (R.raise_nonneg _)).mp (sees_pi.mp hx (P.page i j)) |>.assigns.zero.map F
        R.sig i
  rwa [shift_at, sub_neg_eq_add, zero_add, Mux.Schedule.raiseBy, P.page_off] at this

variable [Profiles]
def channel : S.Run «T» L → Bool → D → N.Fin → ℝ → ℝ :=
  names _R lower i S.port «T» i |>.channel W S.curve «T» i F P.core i lower

variable [Fintype D]
-- 101
-- 101
-- 101
theorem sees_pages lower :
    W.Sees F R.pages lower x ↔ W.Sees R.pageBase x ∧
      Q i Q j W.Has (L.view V P.win i cut .id 0 <| R.channel lower i j) <| R.sOut «W» x i j := by
  have auxLemma hx i j :
    W.Has _ (R.sOut «W» x i j) ↔
      (W.shift <| -Real.coneUp G S.raiseBy «T» G P.page i j).Has
        (L.view V P.win i cut .id 0 <| S.depth «T» lower i j) _
  rw [raiseBy, P.page_off]
  exact Radial.has_mul_iff F P (S.port ..).radial_channel Res R.ok.curve F V R.ok.port i level j
      Res R.val_sigCoeff (R.sIn_tap hx ..).1 (R.sIn_tap hx ..).2
  rw [pages, sees_pi]
  simp [LE.le.sees_raise <| R.raise_nonneg _, pageRead, sees_sup,
    sees_finset_sup]
  constructor
  intro h
  have hb := sees_pi.mpr (ν s V LE.le.sees_raise F R.raise_nonneg _ mpr (h s).1)
  use hb, μ i j auxLemma hb .. |>.mpr J
  have hh := (h <| P.page i j).2.2 i |>.2 j
  rw [ite_eq_left rfl, Filter.Eventually.worldSees_read <| R.sig_typed i] at hh
  tauto
  rintro ⟨hb, hh⟩ s
  have := V LE.le.sees_raise F R.raise_nonneg _ mp G sees_pi.mp hb s
  use this, this.assigns, ν i mk this.assigns ν j J
  split
  subst s
  exact V Filter.Eventually.worldSees_read F R.sig_typed i mpr mk this.assigns auxLemma hb .. |>.mp
      Res hh
  exact sees_bot.mpr this.assigns
end

/-! ## Noise readings and recovery. -/

section Noises
variable («W» : World L.series)
variable (x : W.Val R.Random)
def nIn («u» : P.Noise) : W.Val L.R := μ «k» «w» R.noise «k» <| x «k» «w» «u»
def nOut i (a : P.Piece i) (j : Fin u N) : W.Val L.R :=
  μ «k» «w» R.noiseCoeff i j a «k» * R.nIn «W» x ⟨i,j,a⟩ «k» «w»
def nBlock i a   := S j R.nOut «W» x i a j
def nMix i   := S a R.nBlock «W» x i a

variable {«W» x}
  [Fintype D]

section
variable (hx : W.Sees R.noiseBase x)
include hx
-- 116
theorem nIn_tap «u» :
    W.Typed «u».2.2.val W R.nIn «W» x «u» ∧ W.At F Real.coneUp W P.level S.h «T» «u» W R.nIn «W» x
        «u» := by
  use X assigns_pi.mp hx.assigns «u» typed etype
  simp only [noiseBase, sees_pi, LE.le.sees_raise <| R.level_nonneg _, sees_bot] at hx
  have : W.shift _ |>.At .. := hx «u» |>.zero.map R.noise
  rwa [shift_at, sub_neg_eq_add, zero_add] at this

/-- Other pieces are invisible. -/
theorem apart_block i
    a b (hne : b ≠ a) f :
    W.Has (L.view G «P».runFocus i a .id 0 f) <| R.nBlock «W» x i b := by
  apply has_sum
  intro j _
  have ha := P.win i |>.cut.partition_parts.apart a.property b.property (by grind)
  have hi := X «P».runFocus i b le
  refine hi.has_res.mp J |>.2
  rw [ScaledModel.view, P Probe.res_focus_apart X «P».runFocus i a le hi ha]
  apply World.has_tap.mpr
  use (R.nIn_tap hx _).1.map _
  simp
  exact hx.assigns.zero.map μ «k» y R.noiseCoeff .. * R.noise «k» F y _
end

variable [Profiles]
section
variable (hx : W.Sees R.noiseBase x)
include hx
/-- All noise terms through the cap are automatic. -/
theorem auto_cap i a :
    W.Has (L.view G «P».runFocus i a .id 0 G R.cap i a) W R.nMix «W» x i := by
  apply has_sum
  intro b _
  by_cases h : b = a
  subst b
  exact has_sum μ j _ Radial.has_mul_auto Res R.radial_cap F R.level_nonneg _ Res R.val_noiseCoeff
      F (R.nIn_tap hx _).1.mono (Mux.runFocus ..).le
      (R.nIn_tap hx _).2 μ r _ listen_eq_zero.mpr Res Sensor.Curve.cap_le_line
  exact R.apart_block hx _ _ _ h _

end

end Noises

/-! ## The combined transmission and its recovery bounds. -/

variable [Fintype «J»] [Fintype D] [Finite «X»] [Nonempty «X»]
  {«W» : World L.series} {z}
theorem sees_transcript f :
    W.Sees F R.transcript f z ↔
      W.Sees R.pageBase μ «k» «w» z «k» «w» |>.1 ∧
      W.Sees R.noiseBase μ «k» «w» z «k» «w» |>.2 ∧
      Q i Q a W.Has (L.view G «P».runFocus i a .id 0 G f i a) <| R.sMix «W» (μ «k» «w» z «k» «w»
          |>.1) i + R.nMix «W» (μ «k» «w» z «k» «w» |>.2) i := by
  rw [transcript, sees_sup, ← and_assoc, ← sees_prod]
  apply and_congr_right
  intro h
  simp only [send, sees_finset_sup, Filter.Eventually.worldSees_read <| R.mix_typed _,
      h.assigns,
    Finset.mem_univ, forall_true_left, true_and]
  congr! 3
  funext
  simp [mix,nMix,nBlock,sMix,nIn,nOut,noiseMix]

variable [Profiles]
/-- Sending through the cap costs at most the upper pages plus noise base. -/
theorem cap_upper : R.transcript R.cap ≤ V R.pages false prod R.noiseBase := by
  intro «W» z hz
  let mk hx hy := sees_prod.mp hz
  -- The separate upper slot readings suffice to hear the signal through the cap.
  let mk hb hs := R.sees_pages false hx
  refine R.sees_transcript _ |>.mpr receipt hb hy μ i a World.Has.add J <| R.auto_cap hy ..
  rw [sMix_eq]
  apply has_sum
  intro j _
  by_cases ha : a = P.core i
  subst a
  tauto
  exact Radial.has_mul_auto Res R.radial_cap F V R.ok.port i level j Res R.val_sigCoeff (R.sIn_tap
      hb ..).1 (R.sIn_tap hb ..).2 μ r hr listen_eq_zero.mpr <| R.ok.exterior i j ha r hr

-- 133
-- 133
-- 133
-- 133
-- 133
theorem padded_lower : V R.pages true cost + V R.noises R.winMode cost ≤ R.padded.cost :=
  LE.le.cost_decouple' ((by
    refine Read.le_iff.mpr names «W» z hz sees_left.mpr mk hz.assigns J
    let receipt hb hy h := R.sees_transcript _ hz
    refine R.sees_pages true |>.mpr mk hb μ i j J
    have hc := R.ok.curve i <| P.core i
    have hs := (h .. |>.mono W L.view_mono hc.radial_cap
        hc.radial_full μ r _ S.curve .. |>.cap_le_full r).sub (R.auto_cap hy ..)
    rw [add_sub_cancel_right, sMix_eq] at hs
    have := S.port «T» i |>.radial_channel true j hc
    -- At the lower channel profile all but one summand are automatic.
    refine has_of_sum j F hs.mono J J
    exact L.view_mono this hc.radial_cap k S.port .. |>.channel_le true j hc
    exact μ «k» hne this.has_mul_auto F V R.ok.port i level «k» Res R.val_sigCoeff (R.sIn_tap hb
        ..).1 (R.sIn_tap hb ..).2 k by
          intro hr
          apply listen_eq_zero.mpr
          unfold Port.channel
          split
          tauto
          exact R.ok.port i |>.line_nonneg «k» hr : V R.pages true left
        R.seedEnv ≤ R.transcript
          R.full) R le_sup_left) R.side <| by
  refine Read.le_iff.mpr names «W» z hz sees_right.mpr mk hz.assigns J
  rw [padded, sees_sup, sees_sup, R.sees_transcript, sees_right, sees_left] at hz
  have := hz.2.2
  simp only [side, sees_finset_sup, Filter.Eventually.worldSees_read <| R.sigMix_typed _,
      this.assigns, true_and,
    Finset.mem_univ, forall_true_left] at this
  have hb := hz.1.1.2.1
  have hn := hz.1.2.2
  simp only [noises, sees_pi, LE.le.sees_raise <| R.level_nonneg _, noiseRead,
      etype.worldSees_read] at hn ⊢
  let ear {f : «P».Noise → ℝ → ℝ} (hf : Q «u» Radial 0 <| f «u») i a j := (hf receipt i j
      a).has_mul_iff Res R.level_nonneg W R.val_noiseCoeff i j a F ((R.nIn_tap hb receipt i j
    a).1).mono X «P».runFocus i a le (R.nIn_tap hb ..).2 |>.trans w has_piece_iff shift_typed.mpr
    (R.nIn_tap hb ..).1
  have h i a j := (ear R.radial_extra i a j).mpr (hn _).2
  intro receipt i j a
  refine mk (hn _).1 (ear R.radial_win i a j J)
  have hc := R.ok.curve i a
  let c := S.curve «T» i a
  -- Hear through full = pay ∪ comp.
  have H := hc.radial_pay j
  rw [(funext ν r by
      unfold winMode; grind [Curve.pay,Curve.comp,Curve.full_nonneg] : R.winMode ⟨i,j,a⟩ = ν r max
      G c.pay j r G c.comp j r),
      ← L.view_sup H <| hc.radial_comp j, has_sup]
  refine mk J h ..
  -- Through pay, isolate this term of the sum, since the others are
  -- available from their complementary readings.
  have hm := (hz.1.1.2.2 i a).sub (this i a)
  erw [add_sub_cancel_left] at hm
  refine has_of_sum j F (has_of_sum a hm μ _ hne
      R.apart_block hb _ _ _ hne
      _).mono (L.view_mono H hc.radial_full μ r _
      by
        unfold Curve.pay
        split
        rfl
        exact c.full_nonneg r) J
  exact μ «k» hne h .. |>.mono
    <| L.view_mono H F hc.radial_comp «k» μ r _ (by grind [Curve.pay, Curve.comp,
        Curve.full_nonneg] : c.pay j
        r ≤ c.comp ..)
