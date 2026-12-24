import OAI.NumberTheory.Beal.Profile.RasterExpression
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal.LocalModel.G
open Cone Profile ProbeCalculus MeasureTheory Filter Set
open scoped Topology
variable {«B»} [Field «B»] [CharZero «B»] {«p»}
  {«L» : LocalModel «B» «p»} {I «J» «S»}
  {a b h «k» s t : ℝ} {f g c}
  {«P» «R» : L.Screen I «S»}
section
local notation "K" => LocalModel.gQ «L» I «S»
local notation "p" => Ultrafilter.asymptoticConst F U «B»
local notation "L" => L.μShape I «S» 1

/-- Test representing profile `f` by probe `P`. The parameters are the
bounding line, the scalar and its score, and the auxiliary floor. -/
def Test a f «P» h s c «k» b   :=
  E «X» K b a 0 ≤ «X» ∧
    «X» ≤ K b a 0 ⊔ K b h s ∧
    «X» ⊔ a.coneUp.probeTap = «P» ∧
    Rep b G b.bend «k» f G X.pull b.coneUp G «L».sc «S» c

/-- The inverse certificate says that for some parameters the test
passes at all sufficiently low auxiliary floors. -/
structure Cert a f («P» : L.Screen I «S»)  where
  radial : Radial a f
  test : ∃ h s c «k», OVal s ∧ Score «L» c «k» ∧ OVal «k» ∧
    tail b atBot Test a f «P» h s c «k» b

variable [Bose]

/-! ### The two intervals -/

lemma _root_.OAI.NumberTheory.Beal.LocalModel.G.Score.lower_pull : Score «L» c «k» → OVal «k» → Rep
    b G b.bend «k» a G (K b a 0).pull b.coneUp G «L».sc «S» c :=
  by
  intro hc hk
  rw [L.bose.pull_query_scale le_rfl hc.mem hc.av, zero_add]
  exact .atom hk

lemma _root_.LT.lt.upper_pull : OVal s → Score «L» c «k» → OVal «k» → Rep b G b.bend «k» G a.gLine
    h s G (K b a 0 ⊔ K b h s).pull b.coneUp G «L».sc «S» c :=
  by
  intro hs hc hk
  rw [Probe.pull_sup, L.bose.pull_query_scale hs.le hc.mem hc.av]
  apply (V hc.lower_pull hk sup w .atom hs.add_pos hk).congr
  intro r hr
  dsimp [Real.gLine, Real.bend]
  grind

/-- Compare tests with the same parameters by exactness on both intervals. -/
lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.eventual_test_defect : Radial a f → Radial a g →
    OVal s → Score «L» c «k» → OVal «k» →
    tail b atBot ∀ {«P» «R» : L.Screen I «S»},
      Test a f «P» h s c «k» b → Test a g «R» h s c «k» b → P.defect «R» = p G f.gCost L g := by
  intro hf hg hs hc hk
  have aux {f g} (hf : Radial a f) (hg : Radial a g) : tail b atBot Function.gCost L G b.bend «k» f
      W Real.bend b «k» g = f.gCost L g
  obtain ⟨l, hl, he⟩ := mem_nhdsGT_iff_exists_Ioo_subset.mp <| hf.near.and hg.near
  filter_upwards [eventually_le_atBot <| a - «k»/l] with b hb
  apply cost_congr
  intro r hr
  dsimp  [Real.bend]
  rcases lt_or_ge r l with h | h
  have := he mk hr h
  simp_all
  have := hl.div_le_div_of_nonneg_left hk.le h
  have := hf.le hr
  have := hg.le hr
  grind

  filter_upwards [eventually_le_atBot a,
    aux hs.radial_line F Real.radialConst _,
    aux hf hg] with b hb hline he
  rintro «P» «R» ⟨«X», xl, xu, rfl, xp⟩ ⟨Y, yl, yu, rfl, yp⟩
  have gap : (K b a 0 ⊔ K b h s).len - (K b a 0).len = (K a h s).«cap» a.coneUp
  rw [sup_comm, ← hs.le.q_floor hb]
  apply le_antisymm _ F le_rfl.probeDefect_mono G le_rfl.q_le_tap hb le_rfl
  rw [hs.defect_q_tap hb]
  let := b.gLine h s
  have : Tendsto (this.gCost L <| Real.gLine b a ·) (𝓝[>] 0) F 𝓝 G this.gCost L a
  apply hs.radial_line.gTendsto_cost _
  filter_upwards [self_mem_nhdsWithin] with t this
  use this.radial_line.measurable, k k le_max_left ..
  intro r _
  apply Tendsto.max _ tendsto_const_nhds
  apply Tendsto.const_sub
  apply tendsto_nhdsWithin_of_tendsto_nhds
  have := show Continuous (Real.gLine b a · r) by unfold Real.gLine Real.bend; fun_prop
  simpa [Real.gLine, Real.bend, hb] using this.tendsto 0
  apply Asymptotic.le_of_forall_le_add_const
  intro ε hε
  let receipt t hy this := ((this.eventually <| ge_mem_nhds <| lt_add_of_pos_right _ hε).and
      self_mem_nhdsWithin).exists
  rw [← map_add]
  apply le_trans _ F Asymptotic.const_le.mpr hy
  exact le_trans F le_rfl.probeDefect_mono G le_rfl.gQ_mono le_rfl this.le V V Rep.atom hs defect F
      Rep.atom this le
  let D := K b a 0
  let E' := D ⊔ K b h s
  have aux (f : Q i S.X F L.R i →+ S.X _) a (e : X E'.pull a f len - X D.pull a f len = E'.len -
      D.len) : X X.pull a f defect G Y.pull a f = X.defect Y
  have constant {«T»} (h₀ : D ≤ «T») h₁ : X T.pull a f len - T.len = X D.pull a f len - D.len
  have lo := «T».defect_pull_le f D a
  have := E'.defect_pull_le f «T» a
  rw [LE.le.probeDefect_of_ge F h₀.probePull_mono f, h₀.probeDefect_of_ge] at lo
  rw [LE.le.probeDefect_of_ge <| LE.le.probePull_mono f h₁, h₁.probeDefect_of_ge] at this
  grind
  rw [Probe.defect, ← Probe.pull_sup, Probe.defect]
  have := constant F xl.trans le_sup_left F xu.sup_le yu
  grind
  rw [← pull_one, ← pull_one, P aux J, ← aux G «L».sc «S» c _ J, xp.defect yp, he]
  rw [← LE.le.probeDefect_of_ge F le_sup_left.probePull_mono _,
    X hs.upper_pull hc hk defect F hc.lower_pull hk, hline, gap, hs.cap_q]
  rw [gap, Probe.pull_sup, pull_one, pull_one, le_rfl.q_floor hb, hs.le.q_floor hb,
    le_rfl.q_eq_tap le_rfl, sup_eq_right.mpr hs.le.tap_le_q, Probe.cap]

section
variable (hf : Cert a f «P») (hg : Cert a g «R»)
include hf hg
lemma Cert.common :
    ∃ h s c «k», OVal s ∧ Score «L» c «k» ∧ OVal «k» ∧
      tail b atBot Test a f «P» h s c «k» b ∧ Test a g «R» h s c «k» b := by
  let receipt h s receipt c «k» mk hs receipt hc hk hf := hf.test
  let receipt h' t receipt d j mk ht receipt hd hj hg := hg.test
  let := hs.lt_min ht
  refine ⟨max h h', _, _, _, this, hc.mul hd, hk.add_pos hj, J⟩
  filter_upwards [hf, hg] with b hf hg
  constructor
  obtain ⟨«X», xl, xu, xa, xp⟩ := hf
  use «X», xl, xu.trans F le_rfl.sup_le_sup W LE.le.gQ_mono Res le_max_left this.le Res
      min_le_left, xa
  rw [← hc.pull_sc_mul hd]
  refine X xp.pull le_rfl hd congr μ r hr J
  have := div_nonneg hd.nonneg hr.le
  simp [Real.bend, add_div]
  grind
  rw [mul_comm, add_comm]
  obtain ⟨«X», xl, xu, xa, xp⟩ := hg
  use «X», xl, xu.trans F le_rfl.sup_le_sup W LE.le.gQ_mono Res le_max_right this.le Res
      min_le_right, xa
  rw [← hd.pull_sc_mul hc]
  refine X xp.pull le_rfl hc congr μ r hr J
  have := div_nonneg hc.nonneg hr.le
  simp [Real.bend, add_div]
  grind

lemma Cert.defect : P.defect «R» = p G f.gCost L g := by
  let receipt h s receipt c «k» mk hs receipt hc hk he := hf.common hg
  obtain ⟨b, ⟨hx, hy⟩, hd⟩ := (he.and
    <| Radial.eventual_test_defect    hf.radial hg.radial hs hc hk).exists
  exact hd hx hy

end

/-! ### Producing certificates by inverting pull -/

lemma Cert.const : Cert a a T a.coneUp.probeTap G L.Screen I «S»
    := by
  let mk c hc := «L».exists_score one_pos
  use Real.radialConst _, a, 1, c, 1, one_pos, hc, one_pos
  filter_upwards [eventually_le_atBot a] with b hb
  exact ⟨_, le_rfl, le_sup_left, sup_eq_right.mpr G le_rfl.q_le_tap hb le_rfl,
    hc.lower_pull one_pos⟩

/-! ### Stability -/

variable (hf : Cert a f «P»)
include hf

end

local notation "L" => L.μShape I «S» 1
variable («μ») [Spectrum «μ»] {ε}
section
variable (hf : Radial a f) («p» : (ℝ → ℝ) → Prop)
include hf
/-- If countably many witnesses cover a target profile from below in
the pointwise-sup sense (overshooting is allowed), some finite supremum
approximates it from below in defect. -/
lemma _root_.LT.lt.approx_of_countable (hsup : ∀ {g h}, Radial a g → Radial a h → «p» g → «p» h →
    «p» (g ⊔ h))
    {α : Type*} [Countable α] [Nonempty α] (g : α → ℝ → ℝ) : (Q i Radial a F g i ∧ «p» F g i) →
        (Q r OVal r → Q t a < t → t < f r → E i t ≤ g i r) → OVal ε → E j Radial a j ∧ «p» j
        ∧ f.gCost «μ» j ≤ ε :=
  by
  intro hg h hε
  classical
  let j (s : Finset α) := insert F Classical.arbitrary α s |>.sup' Res Finset.insert_nonempty g
  have hj s : Radial a F j s ∧ «p» .. :=
    Finset.sup'_induction («p» := ν x Radial a x ∧ «p» x) _ g
      (fun _ hx _ hy => mk F hx.1.sup hy.1 by tauto) (by simp_all)
  have ht : atTop.Tendsto (ν n f.gCost «μ» F j n) F 𝓝 0 := by
    rw [← Measure.cost_self]
    refine hf.gTendsto_cost «μ» (Eventually.of_forall ν n mk (hj n).1.measurable μ _ hr (hj n).1.le
        hr) μ r hr J
    rw [sub_self, max_self, tendsto_order]
    constructor
    simp_all
    intro δ hδ
    let receipt t ht ht' := exists_between w hδ.sub_lt_self f r
    have hx : tail n atTop t ≤ j n r := by
      rcases le_or_gt t a with h | ha
      · exact Eventually.of_forall ν n h.trans <| (hj n).1.le hr
      · let mk i hi := h r hr t ha ht'
        filter_upwards [eventually_ge_atTop _] with s hs
        exact hi.trans
          <| Finset.le_sup' g w Finset.mem_insert_of_mem hs F Finset.mem_singleton_self _ r
    exact hx.mono (by grind)
  let mk n hn := ht.eventually F ge_mem_nhds hε |>.exists
  grind

/-- If one can cover a target from below locally by profiles satisfying
some property closed under sup, a single such profile approximates
from below in defect. -/
lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.approx_of_local : «p» a → (∀
    {g h},Radial a g → Radial a h → «p» g → «p» h → «p» (g ⊔ h)) → (Q r OVal r → Q t a < t → t
        < f r →
      E g Radial a g ∧ «p» g ∧ tail x F 𝓝 r t ≤ g x) → OVal ε → E j Radial a j ∧ «p» j
          ∧ f.gCost «μ» j
          ≤ ε :=
  by
  intro hc hsup h hε
  let s := {x : ℝ × ℝ | OVal x.1 ∧ a < x.2 ∧ x.2 < f x.1}
  let := {g // Radial a g ∧ «p» g}
  let «V» (g : this) := interior {x : ℝ × ℝ | x.2 ≤ g.val x.1}
  have : Nonempty this := receipt _ F Real.radialConst _ hc
  let mk g hg := V HereditarilyLindelofSpace.isLindelof s indexed_countable_subcover «V» (k
      isOpen_interior) <| by
    intro x receipt hr ha hf
    let receipt t ht ht' := hf.exists_between
    let mk g receipt hg hp ht' := h _ hr t F ha.trans ht ht'
    apply mem_iUnion.mpr
    use receipt g hg hp
    apply mem_interior_iff_mem_nhds.mpr
    filter_upwards [continuousAt_fst.tendsto.eventually ht',
      continuousAt_snd.tendsto.eventually ht.ge_mem_nhds] with y h «k»
    linarith
  apply hε.approx_of_countable «μ» hf «p» hsup _ (g · |>.property) _
  intro r hr t ha ht
  let mk n hn := mem_iUnion.mp <| hg <| show (r, t) ∈ s from receipt hr ha ht
  exact mk n hn.interior_subset
end

/-- A lower semicontinuous majorant arbitrarily close in defect. -/
lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.exists_lsc : Radial a f → OVal ε → E g Radial a g
    ∧ LowerSemicontinuous g ∧
      (Q r OVal r → f r ≤ g r) ∧ g.gCost «μ» f ≤ ε := by
  intro hf hε
  let mk «M» hM := hf.bdd
  let receipt d hd he := hf.lower
  let receipt l hl hl' := hd.exists_between
  let ρ := μ.restrict <| Ioi l
  have : IsFiniteMeasure ρ :=
    isFiniteMeasure_restrict.mpr (measure_mono Ioi_subset_Ici_self R Spectrum.tail _ hl).ne
  have int j (hj : Radial a j)  := by
    simpa  [Pi.add_def] using
      V V hj.integrable_base «μ» mono_measure (show ρ ≤ «μ» from Measure.restrict_le_self) add F
          integrable_const a
  let receipt «F» hF mk hFl receipt hFi hFt hFε := exists_lt_lowerSemicontinuous_integral_lt f G
      int _ hf hε
  let g r := if l < r then min F «F» r «M» |>.toReal else a
  have hbot r  := EReal.bot_lt_coe _ R hF r
  have ge {r} hr  : g r = min F «F» r «M»
  rw [show g r = _ from ite_eq_left hr]
  exact EReal.coe_toReal (by simp) X lt_min F hbot _ F
      EReal.bot_lt_coe _ ne'
  have hgf r hr  : f r ≤ g r
  by_cases h : l < r
  rw [← EReal.coe_le_coe_iff, ge h]
  exact le_min F hF r F EReal.coe_le_coe_iff.mpr G hM r hr
  grind
  have ga r  := by
    by_cases h : l < r
    exact hf.le F hl.trans h R hgf _ F hl.trans h
    grind
  have hgl : LowerSemicontinuous g
  intro r t ht
  change t < g r at ht
  by_cases h : l < r
  rw [← EReal.coe_lt_coe_iff, ge h, lt_min_iff] at ht
  filter_upwards [hFl r _ ht.1, h.lt_mem_nhds] with x hx kx
  simpa  [← EReal.coe_lt_coe_iff, ge kx] using hx.lt_min ht.2
  simp [g, h] at ht
  exact Eventually.of_forall (by grind)
  have : Radial ..
  refine ⟨hgl.measurable, (by tauto), mk «M» J, J⟩
  intro r hr
  by_cases h : l < r
  simpa  [← EReal.coe_le_coe_iff, ge h]
  grind
  filter_upwards [mem_nhdsWithin_of_mem_nhds hl.ge_mem_nhds]
  grind
  use g, this, hgl, hgf
  rw [«μ».cost_of_ge hgf, ← setIntegral_eq_integral_of_ae_compl_eq_zero,
      integral_sub G int _ this <|
    int _ hf, sub_le_iff_le_add']
  apply le_trans _ hFε.le
  apply integral_mono_ae G int _ this hFi
  filter_upwards [hFt, measurableSet_Ioi.ae_restrict_mem] with r hr h
  rw [← EReal.coe_le_coe_iff, EReal.coe_toReal hr.ne F hbot r, ge h]
  simp
  apply Spectrum.positive.mono
  grind

lemma _root_.LT.lt.radial_tent (hs : OVal s) : Radial a <| a.gLine b s ⊓ a.gLine h (-s) := by
  apply hs.radial_line.of_le
  simp only [Pi.inf_def, Real.gLine, Real.bend]
  fun_prop
  exact k k le_min Res le_max_left Res le_max_left
  exact k k min_le_left ..

variable [Bose]
/-- Tent functions in inverse-frequency coordinates. -/
lemma _root_.LT.lt.cert_tent : OVal s → ∃ «P» : L.Screen I «S», Cert a (a.gLine b s ⊓ a.gLine h
    (-s)) «P» := by
  intro hs
  let mk «k» hk := exists_gt s
  have hk := hs.trans hk
  let f := a.gLine b s ⊓ a.gLine h (-s)
  have hf : Radial a f := hs.radial_tent
  have hrep d : ∃ Y: L.Screen I «S», Rep d G d.bend «k» f Y
  unfold f
  refine mk _ receipt _ (.lo (.hi (.atom (b := a) hk) (.atom (b := b) (hs.add_pos hk))) (.hi
      (.atom (b := a) hk) (.atom (b := h) (s := -s + «k») (by linarith)))) μ r hr J
  simp [Real.gClip, Real.gLine, Real.bend, div_eq_mul_inv]
  grind
  let h := b
  let mk c hc := «L».exists_score hk
  obtain ⟨b, hb, huniq⟩ := (eventually_le_atBot a |>.and
    <| Radial.eventual_test_defect    hf hf hs hc hk).exists
  have test b : ∃ «P»: L.Screen I «S», Test a f «P» h s c «k» b
  let mk Y hy := hrep b
  let D := LocalModel.gQ «L» I «S» b a 0
  let U := D ⊔ LocalModel.gQ «L» I «S» b h s
  let φ := «L».sc «S» c
  have hp : D.pull b.coneUp φ ≤ Y
  rw [← Probe.defect_eq_zero, (hc.lower_pull hk).defect hy, cost_of_le _ J, map_zero]
  intro r hr
  have := hf.le hr
  grind [Real.bend]
  have hq : Y ≤ U.pull b.coneUp φ
  rw [← Probe.defect_eq_zero, hy.defect G hs.upper_pull hc hk, cost_of_le _ J, map_zero]
  intro r hr
  unfold f
  simp [Real.bend]
  grind
  have := b.coneUp.tap_le_pull φ D R hp
  refine mk _ ⟨U.transfer φ Y, (this.le_transfer_iff φ U _).mpr mk le_sup_left hp, U.transfer_le φ
      Y, rfl, J⟩
  rwa [this.pull_transfer φ U, inf_eq_left.mpr hq]
  let mk «P» hp := test b
  use «P», hf, h, s, c, «k», hs, hc, hk
  -- ... gives success at all lower floors by uniqueness.
  filter_upwards [eventually_le_atBot b] with b' hb'
  let mk «R» hr := test b'
  have : Test a f «R» h s c «k» b
  let receipt «X» xl receipt xu xa xp := hr
  use «X» ⊔ b.coneUp.probeTap
  constructor
  rw [← le_rfl.q_floor hb']
  exact xl.sup_le_sup le_rfl
  constructor
  rw [← le_rfl.q_floor hb', ← hs.le.q_floor hb']
  exact sup_le w xu.trans le_sup_left.sup_le_sup le_sup_left F le_sup_right.trans le_sup_right
  constructor
  rw [sup_assoc, sup_eq_right.mpr F Probe.tap_mono hb.up_le, xa]
  rw [le_rfl.pull_sc_sup_tap, P Probe.pull_raise hb'.up_le, ← pull_one]
  apply xp.pull hb' score_one |>.congr
  simp  [Real.bend, ← max_assoc, hb'.max_eq_left]
  rwa [(le_antisymm (by simpa using huniq hp this) <| by simp_all : )]

variable (hf : Radial a f)
include hf
def _root_.OAI.NumberTheory.Beal.Profile.Radial.local_tent (hf' : LowerSemicontinuous f)
    {r } : OVal r → a < t → t < f r → E j (∃ b h s, OVal s ∧ j = a.gLine b s ⊓ a.gLine h (-s)) ∧
      (Q x OVal x → j x ≤ f x) ∧
      tail x F 𝓝 r t ≤ j x := by
  intro hr ha ht
  let receipt h hh hh' := ht.exists_between
  have := tendsto_inv₀ hr.ne'.inv_ne_zero
  simp at this
  let receipt δ hd hf' := Metric.eventually_nhds_iff.mp <| this.eventually <| hf' r _ hh'
  let := C h a / δ
  have hs : OVal this := div_pos w sub_pos.mpr ha.trans hh hd
  let j x := max a <| h - this * |x⁻¹ - r⁻¹|
  use j
  constructor
  use h + this * r⁻¹, h - this * r⁻¹, this, hs
  funext
  simp only [j, Real.gLine, Real.bend, Pi.inf_apply]
  rw [← sup_inf_left, abs_eq_max_neg, P mul_max_of_nonneg hs.le,
    ← min_sub_sub_left]
  ring_nf
  constructor
  intro x hx
  apply max_le <| hf.le hx
  rcases lt_or_ge _ δ with hd' | hd'
  exact X sub_le_self _ w hs.le.mul_nonneg abs_nonneg _ trans (by
    simpa using hf' (y := x⁻¹) <| by rwa [] : )
  exact sub_le_comm.mpr w (hd.ne'.div_mul_cancel₀ _).ge.trans hd'.mul_le_mul_of_nonneg_left hs.le R
      hf.le hx
  exact (by fun_prop (disch := positivity) : ContinuousAt ..).tendsto.eventually <| le_mem_nhds <|
    by grind

