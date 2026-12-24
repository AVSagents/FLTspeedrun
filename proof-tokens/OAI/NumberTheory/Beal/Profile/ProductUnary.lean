import OAI.NumberTheory.Beal.Cut
import OAI.NumberTheory.Beal.Profile.RasterComplete
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.LocalModel
section
open Cone Profile ProbeCalculus MeasureTheory
variable {«B» } [Field «B»] [CharZero «B»] {«p» }
  {«L» : LocalModel «B» «p»} {I «J» } {«S» : Shape}
open «G»
section
abbrev layer («L» : LocalModel «B» «p») (D : Cut) «S» (a : ℝ) (f : ℝ → ℝ) : L.Screen D.I «S» :=
  L.raster D.J «S» a f |>.focus D.I a.coneUp

variable {a b «k» s  : ℝ} {f g : ℝ → ℝ} {c D } [Bose]
local notation "K" => L.raster I «S»
local notation "ΣK" "ν" => L.μShape I «S» 1
local notation "p" => L.layer D «S»
lemma raster_const : K a a = a.coneUp.probeTap :=
  V Radial.raster_completion F Real.radialConst _ uniq <| .of_cert .const
lemma _root_.LT.lt.raster_line : OVal s → K a G a.gLine b s = «L».gQ I «S» a b s := by
  intro hs
  refine
    hs.radial_line.raster_completion.uniq F .of_cert J
  obtain ⟨c,hc⟩ := «L».exists_score one_pos
  use hs.radial_line, b, s, c, 1, hs, hc, one_pos
  filter_upwards [Filter.eventually_le_atBot a] with b hb
  refine ⟨_, le_sup_left, le_rfl, J, hs.upper_pull hc one_pos⟩
  rw [sup_comm <| «L».gQ I «S» b .., sup_assoc, sup_eq_right.mpr G le_rfl.q_le_tap hb le_rfl,
      hs.le.q_floor hb]
section
variable (hf : Radial a f)
include hf
lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.raster_defect : Radial a g → X K a f defect G K a
    g = Ultrafilter.asymptoticConst _ W Function.gCost ΣK ν f g := ν hg hf.raster_completion.defect
    hg.raster_completion

open Filter in
lemma _root_.LE.le.raster_pull : a ≤ b → Score «L» c «k» → X K a f pull b.coneUp G «L».sc «S» c = K
    b G b.bend «k» f := by
  intro hh hc
  refine Completion.uniq J <| Radial.raster_completion G hf.radial_bend hh hc.nonneg
  have hf : Completion a f G K a f := hf.raster_completion
  use hf.radial.radial_bend hh hc.nonneg
  intro ε hε
  let receipt g «R» receipt cg h₁ receipt h₂ h₃ h₄ := hf.step ε hε
  refine ⟨b.bend «k» g, R.pull b.coneUp G L.sc «S» c, J,
    le_trans J h₁, le_trans J h₂,
    P P Probe.defect_pull_le R h₃,
    P P Probe.defect_pull_le R h₄⟩
  let receipt h₀ s receipt c₀ k₀ receipt hs hc₀ mk hk he := cg.test
  use cg.radial.radial_bend hh hc.nonneg, h₀, s, c₀, k₀, hs, hc₀, hk
  filter_upwards [he, eventually_le_atBot b]
  rintro z ⟨«X», _, xu, xa, xp⟩ hb
  use L.gQ I «S» z b 0 ⊔ X.pull z.coneUp G «L».sc «S» c, le_sup_left
  constructor
  apply le_sup_left.sup_le
  apply V xu.probePull_mono _ trans
  rw [Probe.pull_sup, L.bose.pull_query_scale le_rfl hc.mem hc.av, L.bose.pull_query_scale hs.le
      hc.mem hc.av]
  exact sup_le_sup G hh.gQ_mono le_rfl hc.nonneg.le_add_of_nonneg_right G le_rfl.gQ_mono hs.le
      hc.nonneg.le_add_of_nonneg_right
  constructor
  rw [sup_comm <| L.gQ I «S» z .., sup_assoc,
    sup_eq_right.mpr G le_rfl.q_le_tap hb le_rfl,
    ← xa, hh.pull_sc_sup_tap,  P Probe.pull_raise hb.up_le]
  rw [Probe.pull_sup, hc.pull_sc_mul hc₀, mul_comm .., ← hc₀.pull_sc_mul hc]
  apply V V hc₀.lower_pull hk sup G xp.pull le_rfl hc congr
  intro r hr
  have := div_nonneg hc.nonneg hr.le
  simp  [Real.bend, add_div]
  grind
  all_goals
    have := hf.radial
    have := cg.radial
    apply MeasureTheory.Measure.integral_le
    apply Radial.cost_int <;> exact Radial.radial_bend (by tauto) hh hc.nonneg
    exact Radial.cost_int _ (by tauto) (by tauto)
    grind [Real.bend]

lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.raster_shift t :
    X K a f shift t.coneUp = K B a t (f · + t) := by
  refine Completion.uniq J w Radial.raster_completion hf.shift t
  have hf : Completion a f G K a f := hf.raster_completion
  use hf.radial.shift _
  intro ε hε
  let receipt g «R» receipt cg h₁ mk h₂ h₃ := hf.step ε hε
  refine ⟨(g · + t), R.shift t.coneUp, J, J, J, J⟩
  let receipt h s receipt c «k» receipt hs hc mk hk he := cg.test
  use cg.radial.shift t, h + t, s, c, «k», hs, hc, hk
  filter_upwards [(P Filter.tendsto_atBot_add_const_right Filter.tendsto_id : Filter.Tendsto (· - t)
    ..).eventually he] with b hb
  rw [← sub_add_cancel b t]
  let receipt «X» xl receipt xu xa xp := hb
  use X.shift t.coneUp
  constructor
  rwa [← le_rfl.shift_q, Probe.shift_le_shift_iff]
  constructor
  rwa [← le_rfl.shift_q, ← hs.le.shift_q, ← Probe.shift_sup, Probe.shift_le_shift_iff]
  constructor
  rw [← xa, up_add, Probe.shift_sup, Probe.shift_tap]
  rw [up_add, ← Probe.shift_pull]
  apply (xp.shift t).congr
  grind [Real.bend]
  all_goals simp_all [Function.gCost, Probe.Close]

lemma _root_.LE.le.raster_raise : a ≤ b → K a f ⊔ b.coneUp.probeTap = K b (max b <| f ·) := by
  intro hab
  rw [← pull_one, hab.raster_pull hf score_one]
  unfold Real.bend
  simp

lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.raster_mono_ae (hg : Radial b g) (hab : a ≤ b) (h
    : ∀ᵐ r ∂ΣK ν, f r ≤ g r) :
    K a f ≤ K b g := by
  apply le_sup_left (b := Transcendence.Tensor.Plane.probeTap _).trans
  rw [hab.raster_raise hf, ← Probe.defect_eq_zero, Radial.raster_defect F hf.raise hab hg,
    Asymptotic.const_eq_zero]
  apply integral_eq_zero_of_ae
  filter_upwards [h, Spectrum.positive] with r h hr
  exact max_eq_right <| sub_nonpos.mpr <| max_le F hg.le hr h

lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.raster_mono : Radial b g → (Q r OVal r → f
    r ≤ g r) → K a f ≤ K b g := by
  intro hg h
  let receipt r e hr := hg.near.and self_mem_nhdsWithin |>.exists
  exact hf.raster_mono_ae hg (hf.le hr R h r hr R e) F Spectrum.positive.mono h
lemma raster_congr : Radial b g → (Q r OVal r → f r = g r) → K a f = K b g := μ hg h le_antisymm
    (hf.raster_mono hg (by simp_all)) G hg.raster_mono hf (by simp_all)

lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.tap_le_raster : a.coneUp.probeTap ≤ K a f := by
  rw [← raster_const]
  exact Radial.raster_mono F Real.radialConst _ hf μ _ hr hf.le hr

lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.raster_cap' :
    X K a f «cap» a.coneUp = Ultrafilter.asymptoticConst _ G f.gCost (ΣK ν) a := by
  rw [← hf.tap_le_raster.defect_tap_right, ← raster_const, hf.raster_defect F Real.radialConst _]

lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.raster_sup : Radial a g → K a f ⊔ K a g = K
    a (f ⊔ g) := by
  intro hg
  have : Radial a <| f ⊔ g := hf.sup hg
  apply LE.le.eq_of_len G sup_le (hf.raster_mono this k k le_max_left ..) G hg.raster_mono this k k
      le_max_right ..
  apply sub_left_inj.mp
  rw [← Probe.defect, hf.raster_defect hg, Radial.cost_eq_sub ΣK ν hf hg,
    map_sub, ← this.raster_cap', ← hg.raster_cap', Probe.cap, Probe.cap, sub_sub_sub_cancel_right]

lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.raster_inf : Radial a g → K a f ⊓ K a g = K
    a (f ⊓ g) := by
  intro hg
  have  := hf.inf hg
  symm
  apply LE.le.eq_of_len G le_inf (this.raster_mono hf k k min_le_left ..) G this.raster_mono hg k k
      min_le_right ..
  apply sub_right_inj (a := K a f |>.len).mp
  rw [← LE.le.probeDefect_of_ge G this.raster_mono hf k k min_le_left .., ← Probe.defect_eq_sub_inf,
      hf.raster_defect this, hf.raster_defect hg]
  exact congrArg _ G cost_congr _ k by
    grind
end

lemma layer_const : p a a = a.coneUp.probeTap := by
  rw [layer, raster_const, D.le.focus_tap _]

variable (hf : Radial a f)
include hf
lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.layer_shift t :
    X p a f shift t.coneUp = p B a t (f · + t) := by
  rw [P Probe.shift_focus _ D.le, hf.raster_shift, ← up_add]

lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.layer_raise : a ≤ b → p a f ⊔ b.coneUp.probeTap =
    p b (max b <| f ·) := by
  intro hab
  rw [D.le.focus_raise _ hab.up_le, hab.raster_raise hf]

end

variable [Bose]
end

open OAI.NumberTheory.Beal.LocalModel.G Cone Profile ProbeCalculus  Filter
variable {«B» } [Field «B»] [CharZero «B»] {«p» }
  {«L» : LocalModel «B» «p»} {I «J» «S» }
  {a  h «k» s t : ℝ} {c } {f g : ℝ → ℝ} [Bose]
namespace H
def _root_.Real.transferred «k» (f g : ℝ → ℝ) r := min F f r <| g r + «k» / r

end H
open H
local notation "K" => L.raster I «S»

lemma _root_.OAI.NumberTheory.Beal.LocalModel.G.Score.eventual_transfer : Score «L» c «k» → OVal s
    → Measurable f → (Q b Radial b G b.bend «k» f) →
    tail b atBot X K b G b.gLine h s transfer G «L».sc «S» c G K b G b.bend «k» f ⊔
        a.coneUp.probeTap =
        K a (a.gLine h s ⊓ (max a <| f ·)) := by
  intro hc hs hm hf
  have hd : Radial a G a.gLine h s := hs.radial_line
  let receipt l hl he := hd.lower
  filter_upwards [eventually_le_atBot a, eventually_le_atBot _] with b ha hb
  have he' : Radial b G b.gLine h s := hs.radial_line
  let localVal := hf b
  have : Radial b G «k».transferred _ _ :=
  he'.of_le F he'.measurable.min w localVal.measurable.add measurable_const.div measurable_id' (μ _
      hr
      le_min F he'.le hr <| localVal.le hr R le_add_of_nonneg_right F hc.nonneg.div_nonneg hr.le) k
          k
      min_le_left ..

  rw [(by
    have hl : P K ≤ P K := this.raster_mono he' k k min_le_left ..
    symm
    apply LE.le.eq_of_len
    rw [P localVal.tap_le_raster.le_transfer_iff _, le_rfl.raster_pull this hc]
    use hl, Radial.raster_mono G this.radial_bend le_rfl hc.nonneg localVal μ _ hr max_le F
        localVal.le hr F sub_le_iff_le_add.mpr Res min_le_right
    rw [P localVal.tap_le_raster.len_transfer, eq_sub_iff_add_eq, ← eq_sub_iff_add_eq',
      ← hl.probeDefect_of_ge,
      le_rfl.raster_pull he' hc, he'.raster_defect this,
        Radial.raster_defect G he'.radial_bend le_rfl hc.nonneg localVal]
    refine congrArg _ <| cost_congr _ μ r hr J
    unfold Real.bend Real.transferred
    grind : X K _ _ transfer W LocalModel.sc «L» «S» c .. = K _ ..), ha.raster_raise this]
  apply raster_congr F this.raise ha W hd.of_le w hd.measurable.min measurable_const.max hm (μ _ hp
      le_min F hd.le hp Res le_max_left) k k min_le_left ..
  intro r hp
  simp [Real.transferred, Real.gLine, Real.bend, ← max_add_add_right, sup_inf_left, ← max_assoc,
      ha.max_eq_left]
  rcases lt_or_ge r l with hlt | hrl
  have : max .. = a := he r hp hlt
  simp_all
  rw [max_eq_left <| le_rfl.add_le_add G hl.div_le_div_of_nonneg_left hc.nonneg hrl R
      le_sub_iff_add_le.mp hb]

lemma _root_.OAI.NumberTheory.Beal.LocalModel.G.Score.eventual_transfer_lines (hc : Score «L» c
    «k») (hs : OVal s) (ht : OVal t + «k») {j } :
    tail b atBot X K b G b.gLine h s transfer G «L».sc «S» c G K b G b.gLine j B t «k» ⊔
        a.coneUp.probeTap =
        K a (a.gLine h s ⊓ a.gLine j t) := by
  let f := (j - t / ·)
  have : Q b b.bend «k» f = Real.gLine b j B t «k»
  intro ; funext
  dsimp  [ Real.bend, Real.gLine]
  grind
  simpa only [this] using!
    hc.eventual_transfer (f := f) hs (by fun_prop) ν b F this b ▸ ht.radial_line
end OAI.NumberTheory.Beal.LocalModel

namespace OAI.NumberTheory.Beal.LocalModel.H
open OAI.NumberTheory.Beal.LocalModel.G Cone Profile ProbeCalculus  Filter Set
variable {«B» } [Field «B»] [CharZero «B»] {«p» }
  {«L» : LocalModel «B» «p»} {I «J» } {«S» «T» : Shape} {a d f }
def _root_.Real.hRe d (f : ℝ → ℝ) r := f <| d * r
lemma re_line a b s d : d.hRe G a.gLine b s = Real.gLine a b cap s d := by
  funext
  simp only [Real.hRe, Real.gLine, Real.bend, div_eq_mul_inv, mul_inv, mul_assoc]

variable (φ : Q i S.X F L.R i →+ T.X F L.R i)
local notation "K" => L.raster I «S»
local notation "L" => L.raster I «T»
/-- Rescale degree `d`. -/
structure Law I (d : ℝ) (φ : Q i S.X F L.R i →+ T.X F L.R i)  where
  pos : OVal d
  pull {a b s } : OVal s → («L».gQ I «T» a b s).pull a.coneUp φ ≤ «L».gQ I «S» a b cap s d
  homogeneous {«k» } : OVal «k» → ∃ c c', Score «L» c «k» ∧ Score «L» c' cap «k» d ∧
      tail i F U «B» Q x φ i («L».sc «S» c' i x) = «L».sc «T» c i G φ i x

variable {φ} [Bose]
namespace Law
variable (law : Law I d φ)
include law

variable (hf : Radial a f)
include hf
lemma le : X L a f pull a.coneUp φ ≤ K a F d.hRe f := by
  rw [← Probe.defect_eq_zero]
  refine le_antisymm (Asymptotic.le_of_forall_le_add_const μ ε hε J) P Probe.defect_nonneg
  have : Radial a F d.hRe f := hf.dilate law.pos
  obtain ⟨g, hg, hg', hle, hc⟩ := this.exists_lsc Res L.μShape hε
  apply le_trans <| LE.le.probeDefect_mono  J le_rfl
  rwa [hg.raster_defect this, zero_add, Asymptotic.const_le]
  have hd := inv_pos.mpr law.pos
  rw [← (funext k by
      unfold Real.hRe; rw [law.pos.ne'.inv_mul_cancel_left₀] : d.hRe G Real.hRe _ g = g)]
  have  := hg.dilate hd
  refine LE.le.probePull_mono φ G hf.raster_mono this J |>.trans J
  intro r hr
  simpa  [Real.hRe, law.pos.ne'.mul_inv_cancel_left₀] using hle _ F hd.mul_pos hr
  have auxLemma {s b h } (hs : OVal s) :
    (L a <| Real.gLine a b s ⊓ Real.gLine a h _).pull .. ≤
      K a F d.hRe (a.gLine b s ⊓ a.gLine h _)
  change _ ≤ K a (d.hRe G a.gLine b s ⊓ d.hRe G a.gLine h _)
  rw [re_line, re_line]
  let mk «k» hk := exists_gt s
  let receipt c c' receipt hc hc' scale := law.homogeneous <| hs.trans hk
  have : OVal -s + «k»
  linarith
  obtain ⟨e, h₁, h₂⟩ :=
    (Score.eventual_transfer_lines hc hs this |>.and <| hc'.eventual_transfer_lines F hs.div_pos
        law.pos <| by rw [← add_div]; exact this.div_pos law.pos).exists
  rw [← h₁, ← h₂, ← add_div]
  intro «W» x
  rw [World.has_pull, World.has_sup, World.has_sup,
    World.has_transfer, World.has_transfer, World.has_tap, World.has_tap]
  intro mk ⟨y, hy, hx⟩ ht
  rw [this.raster_line, hs.raster_line]
  rw [LT.lt.raster_line F this.div_pos law.pos] at hy
  rw [LT.lt.raster_line F hs.div_pos law.pos] at hx
  refine ⟨ht, receipt _ (World.has_pull.mp w hy.mono law.pull this).2 (World.has_pull.mp w hx.mono
      law.pull hs).2.congr J, ht.1.map _, ht.2.map _⟩
  filter_upwards [scale] with i hi
  funext
  rw [map_sub, hi]
  have hf := this
  let f := Real.hRe d⁻¹ g
  have hf' : LowerSemicontinuous f := hg'.comp F continuous_const.mul continuous_id'
  intro «W» x hx
  have hf₂  := hf.dilate law.pos
  have := hx.mono hf₂.tap_le_raster
  rw [World.has_pull]
  use this, World.Typed.has_of_approx F hx.typed.map _ μ ε hε J
  let «p» j := W.Has G L a j μ i «w» φ i <| x i «w»
  suffices E j Radial .. ∧ «p» j ∧ Function.gCost .. ≤ ε by
    obtain ⟨j, hj, hj', hc⟩ := this
    refine receipt _ hj' J
    rwa [hf.raster_defect hj, Asymptotic.const_le]
  apply hf.approx_of_local _ «p» _ _ _ hε
  unfold «p»
  rw [raster_const, World.has_tap]
  use hx.typed.map _
  exact (World.has_tap.mp this).2.map _
  intro _ _ hg hj pg pj
  unfold «p»
  rw [← hg.raster_sup hj, World.has_sup]
  tauto
  intro r hr t ha this
  obtain ⟨_,⟨_, _, _, hs, rfl⟩, hle, «k»⟩ := hf.local_tent hf' hr ha this
  exact ⟨_, hs.radial_tent, World.has_pull.mp <| hx.mono <| auxLemma hs R Radial.raster_mono F
      hs.radial_tent.dilate law.pos hf₂ μ _ hr hle _ F law.pos.mul_pos hr, «k»⟩

end Law

variable {m n } (hm : OVal m) (hn : OVal n)

def _root_.LT.lt.unary_law (g : «S».Unary m n «T») : Law («L» := «L») I cap n m k g.f where
  pos := by positivity
  pull  hs := by
    have hn : T 0 ℝ < n
    positivity
    simpa  [hn.ne'.mul_div_cancel₀ _, div_div_eq_mul_div, ← mul_div_assoc, mul_comm _ (m : ℝ)] using
      L.bose.pull_query_unary_le g V hs.div_pos hn le
  homogeneous  hk := by
    have hn : T 0 ℝ < n
    positivity
    let mk c hc := «L».exists_score F hk.div_pos hn
    have pow (i : ℕ) : Score «L» (c ^ i) <| i * ( _ / n)
    constructor
    exact L.O.pow_mem hc.mem _
    rw [map_pow, hc.av, ← Real.exp_nat_mul, mul_neg]
    rw [div_div_eq_mul_div, mul_comm, mul_div_assoc]
    refine ⟨c ^ n, _, J, pow m, J⟩
    simpa  [hn.ne'.mul_div_cancel₀ _] using pow n
    filter_upwards [L.eventually_mem_S hc.mem] with i hi x
    rw [LocalModel.sc, LocalModel.sc, L.red_pow hi, L.red_pow hi, g.f_scale]

section
variable (hf : Radial a f) (g : Shape.Unary m n ..)
include hf
def _root_.LT.lt.raster_pull_unary_le :
    X L a f pull a.coneUp (k g.f) ≤ K a (f <| n / m * ·) :=
  X hm.unary_law hn g le hf

def _root_.OAI.NumberTheory.Beal.Profile.Radial.raster_pull_unary : g.Reflects → X L a f pull
    a.coneUp (k g.f) = K a (f <| n / m * ·) :=
  by
  intro reflg
  let law := hm.unary_law (I := I) («L» := «L») hn g
  let d : ℝ := n / m

  let line' (b : ℚ) := a.gLine b 1
  let s b := {r | line' b r ≤ f r}
  let j b := V s b piecewise F line' b a
  apply le_antisymm <| law.le hf
  rw [← Probe.defect_le_zero]
  apply Asymptotic.le_of_forall_le_add_const
  intro ε hε
  let «p» j := K a j ≤ X L a f pull a.coneUp (k g.f)
  have : Radial a F d.hRe f := hf.dilate law.pos
  refine Exists.elim (hε.approx_of_countable W L.μShape I «S» 1 this «p» J (d.hRe <| j ·) J J) J
  intro _ _ hi hj pi pj
  unfold «p»
  rw [← hi.raster_sup hj]
  exact pi.sup_le pj
  intro b
  classical
  let s := s b
  let f := line' b
  have hf' := hf
  have hf : Radial a f := one_pos.radial_line
  have hs : MeasurableSet s := measurableSet_le hf.measurable hf'.measurable
  let gg («u» : Set ℝ) := u.piecewise f a
  have lo «u» r (hr : OVal r) : gg «u» r ≤ f r
  simp [gg, Set.piecewise]
  grind [Radial.le]
  have rad «u» hu  :=
    hf.of_le G hf.measurable.piecewise hu measurable_const (μ _ hr iteInduction F hf.le hr k
        le_rfl) F lo «u»
  have hg := rad s hs
  have hh := rad _ hs.compl
  let localVal := hg.dilate law.pos
  have hl : K a w d.hRe gg s ≤ K a F d.hRe f :=
    localVal.raster_mono F hf.dilate law.pos μ _ hr lo s _ F law.pos.mul_pos hr
  rw [show K a F d.hRe f = X L a f pull a.coneUp (k g.f) by
    unfold f line'
    rw [re_line, one_pos.raster_line, LT.lt.raster_line <| one_div_pos.mpr law.pos]
    have hn : T 0 ℝ < n
    positivity
    symm
    simpa [hn.ne', div_eq_mul_inv, d
        ] using L.bose.pull_query_unary reflg V
        one_div_pos.mpr hn le, ← (by
    rw [hg.raster_sup hh]
    apply raster_congr F hg.sup hh hf
    intro x hx
    by_cases h : x ∈ s <;> simp [gg, h, hf.le hx] : L a _ ⊔ L a _ = L a f),
      Probe.pull_sup] at hl
  refine mk localVal G le_trans J G LE.le.probePull_mono _ G hg.raster_mono hf' J
  intro «W» x hx
  have ht := hx.mono (P Transcendence.Tensor.Plane.tap_le_pull _)
  rw [← (by
    rw [inf_comm, localVal.raster_inf F hh.dilate law.pos, ← raster_const]
    apply raster_congr w localVal.inf hh.dilate law.pos F Real.radialConst _
    intro x hx
    by_cases h : T n ℝ / m*x ∈ s <;> simp [gg, h, hf.le F law.pos.mul_pos hx, Real.hRe] : _ ⊓ _
        = Transcendence.Tensor.Plane.probeTap _)] at ht
  let receipt y hy hz := World.has_inf.mp ht
  refine World.Has.mono (World.has_inf.mpr receipt y (World.has_sup.mpr ⟨J, hy⟩) hz) G le_inf
      (hl.trans w le_rfl.sup_le_sup law.le hh) le_rfl
  simpa using hx.sub F hz.mono F law.le hg
  intro r hr
  simp [gg, Set.piecewise, s, f]
  grind [Radial.le]
  intro r hr t _ ht
  obtain ⟨b, hb, hb'⟩ := exists_rat_btwn <| add_lt_add_left ht _
  have : d * r ∈ s b := max_le w hf.le law.pos.mul_pos hr F sub_le_iff_le_add.mpr hb'.le
  use b
  unfold Real.hRe j
  exact P piecewise_eq_of_mem _ this ▸ V le_sub_iff_add_le.mpr hb.le trans Res le_max_right
  intro j receipt hj hj' hc
  apply le_trans F le_rfl.probeDefect_mono hj'
  rwa [this.raster_defect hj, zero_add, Asymptotic.const_le]
end

