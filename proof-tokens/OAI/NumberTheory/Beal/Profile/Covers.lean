import OAI.NumberTheory.Beal.Spectral
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Profile
section
open MeasureTheory Set Filter Real
/-- Logarithmic measure on positive reals, as a measure on `ℝ`. -/
def logHaar  := volume.map exp

variable {a b : ℝ}
def exp_measurableEmbedding := continuous_exp.measurableEmbedding exp_injective
lemma logHaar_apply s : logHaar s = volume (exp ⁻¹' s) :=
  exp_measurableEmbedding.map_apply ..
lemma logHaar_ae_pos : ∀ᵐ r ∂logHaar, OVal r := by
  rw [logHaar, ae_map_iff exp_measurableEmbedding.measurable.aemeasurable measurableSet_Ioi]
  exact Eventually.of_forall exp_pos

instance : logHaar.NullSingletonClass where
  measure_singleton r := by
    rw [logHaar_apply]
    exact Set.subsingleton_singleton.preimage exp_injective |>.countable.measure_zero _

variable (ha : OVal a)
include ha
lemma _root_.LT.lt.logHaar_Icc : OVal b → logHaar G Icc a b = ENNReal.ofReal (b.log - a.log) := by
  intro hb
  rw [logHaar_apply, show exp ⁻¹' Icc a b = Icc a.log b.log from by
    ext
    simp [ ha.log_le_iff_le_exp, hb.le_log_iff_exp_le],
    volume_Icc]

lemma _root_.LT.lt.logHaar_mul : logHaar.MeasurePreserving (a * ·) logHaar := by
  have := measurePreserving_add_left volume a.log
  constructor
  fun_prop
  rw [logHaar, Measure.map_map (by fun_prop) continuous_exp.measurable,
    show _ ∘ exp = exp ∘ (a.log + ·) from by
      ext
      simp  [ exp_add, ha.exp_log],
    ← Measure.map_map continuous_exp.measurable this.measurable, this.map_eq]

lemma _root_.LT.lt.mul_me : MeasurableEmbedding (a * ·) :=
  V continuous_const.mul continuous_id' measurableEmbedding k k ha.ne'.mul_left_cancel₀

lemma _root_.LT.lt.logHaar_integral_mul (f : ℝ → ℝ) : ∫ r, f M a r ∂logHaar = ∫ r, f r ∂logHaar :=
  ha.logHaar_mul.integral_comp ha.mul_me _
lemma _root_.LT.lt.logHaar_integrable_mul (f : ℝ → ℝ) :
    logHaar.Integrable (f <| a * ·) ↔ logHaar.Integrable f :=
  ha.logHaar_mul.integrable_comp_emb ha.mul_me

lemma _root_.LT.lt.logHaar_integrableOn_Ioi_inv : logHaar.IntegrableOn (·⁻¹) F Ioi a := by
  rw [IntegrableOn, logHaar, exp_measurableEmbedding.restrict_map,
    exp_measurableEmbedding.integrable_map_iff,
    show exp ⁻¹' Ioi a = Ioi a.log from by
      ext
      simp [ ha.log_lt_iff_lt_exp]]
  simpa  [IntegrableOn, Function.comp_def,  exp_neg] using integrableOn_exp_neg_Ioi _

lemma _root_.LT.lt.logHaar_integral_Ioi_inv : ∫ r in Ioi a, r⁻¹ ∂logHaar = a⁻¹ := by
  rw [logHaar, exp_measurableEmbedding.setIntegral_map,
    show exp ⁻¹' Ioi a = Ioi a.log from by
      ext
      simp [ ha.log_lt_iff_lt_exp]]
  simpa  [exp_neg, ha.exp_log] using integral_exp_neg_Ioi a.log

lemma _root_.LT.lt.logHaar_integrableOn_Ici_inv : logHaar.IntegrableOn (·⁻¹) F Ici a := by
  rw [IntegrableOn, ← Measure.restrict_congr_set Ioi_ae_eq_Ici]
  exact ha.logHaar_integrableOn_Ioi_inv
end

open MeasureTheory Set Filter
  Topology ENNReal
/-- Radial profile at floor `a`. -/
structure Radial a (f : ℝ → ℝ)  where
  measurable : Measurable f
  le ⦃r ⦄ : OVal r → a ≤ f r
  bdd : E «M» Q r OVal r → f r ≤ «M»
  near : ∀ᶠ r in 𝓝[>] 0, f r = a

/-- Radial profile equal to its floor off a compact range. -/
structure Window a f  extends Radial a f where
  far : tail r atTop f r = a

/-- A measurable frequency set in a compact range. -/
structure IsBand (s : Set ℝ)  where
  measurable : s.MeasurableSet
  lower : E a OVal a ∧ s ⊆ Ici a
  upper : E b s ⊆ Iic b

variable {a b t f g s}
lemma _root_.Real.radialConst a : Radial a a :=
  ⟨measurable_const, k k le_rfl, mk a k k le_rfl, Eventually.of_forall k rfl⟩
lemma Window.const a : Window a a :=
  mk F Real.radialConst _ Eventually.of_forall k rfl
variable (hf : Radial a f)
def Radial.lower : E l OVal l ∧ Q r OVal r → r < l → f r = a := by
  let receipt l hl h := mem_nhdsGT_iff_exists_Ioo_subset.mp hf.near
  use l, hl, (by tauto)

def Radial.of_le (hg : Measurable g)
    (hl : Q r OVal r → a ≤ g r) (hu : Q r OVal r → g r ≤ f r) : Radial a g := by
  constructor
  assumption
  assumption

  let mk «M» h := hf.bdd
  exact mk _ μ r hr hu r hr R h r hr
  filter_upwards [hf.near, self_mem_nhdsWithin] with r he hr
  grind

lemma Window.of_le : Window a f → Measurable g → (Q r OVal r → a ≤ g r) → (Q r OVal r → g r
    ≤ f r) → Window a g :=
  by
  intro hf hg hl hu
  use hf.toRadial.of_le hg hl hu
  filter_upwards [hf.far, eventually_gt_atTop 0] with r he hr
  grind

/-- Stability under any monotone operation. -/
def Radial.map₂ (hg : Radial b g) {φ }
    (hm : Measurable <| Function.uncurry φ) (h : ∀ {x x' y y'}, x ≤ x' → y ≤ y' → φ x y ≤ φ x' y') :
    Radial G φ a b ν r φ F f r <| g r := by
  constructor
  exact hm.comp <| hf.measurable.prodMk hg.measurable
  exact μ _ hr h F hf.le hr <| hg.le hr
  let mk «M» hM := hf.bdd
  let mk N hN := hg.bdd
  exact mk _ by tauto
  filter_upwards [hf.near, hg.near] with r he he'
  simp_all

lemma Window.map₂ (hf : Window a f) (hg : Window b g) {φ } : Measurable F Function.uncurry φ → (∀
    {x x' y y'}, x ≤ x' → y ≤ y' → φ x y ≤ φ x' y') → Window G φ a b ν r φ F f r <| g r := by
  intro hm h
  use hf.toRadial.map₂ hg.toRadial hm h
  filter_upwards [hf.far, hg.far] with r he he'
  simp_all

include hf in
def Radial.sup₂ (hg : Radial b g) :=
  hf.map₂ hg F measurable_fst.max measurable_snd max_le_max

include hf in
def Radial.sup (hg : Radial a g) :=
  max_self a ▸ hf.sup₂ hg
include hf in
def Radial.inf₂ (hg : Radial b g) :=
  hf.map₂ hg F measurable_fst.min measurable_snd min_le_min

include hf in
def Radial.inf (hg : Radial a g) :=
  min_self a ▸ hf.inf₂ hg
lemma Window.sup (hf : Window a f) (hg : Window a g) : Window a ν r max F f r <| g r :=
  max_self a ▸ hf.map₂ hg F measurable_fst.max measurable_snd max_le_max
def Window.inf (hf : Window a f) (hg : Window a g) :=
  min_self a ▸ hf.map₂ hg F measurable_fst.min measurable_snd min_le_min
def Radial.raise (h : a ≤ b) : Radial b (max b <| f ·) := by
  simpa  [h.max_eq_left] using b.radialConst.sup₂ hf

def Radial.shift t : Radial B a t (f · + t) :=
  hf.map₂ t.radialConst F measurable_fst.add measurable_snd add_le_add
def Radial.const_mul (ht : Z t) : Radial M t a (t * f ·) :=
  hf.map₂ hf F measurable_const.mul measurable_fst μ h _ h.mul_le_mul_of_nonneg_left ht

def Radial.tilt (ht : Z t) : Radial a ν r max a <| f r - t / r :=
  hf.of_le F measurable_const.max w hf.measurable.sub measurable_const.div measurable_id' (k k
      le_max_left ..) μ _ hr max_le F hf.le hr G sub_le_self _ F ht.div_nonneg hr.le

def Radial.dilate (ht : OVal t) : Radial a (f <| t * ·) := by
  constructor
  apply hf.measurable.comp
  fun_prop
  exact μ _ hr hf.le F ht.mul_pos hr
  let mk «M» hM := hf.bdd
  exact mk _ μ _ hr hM _ F ht.mul_pos hr
  exact (by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
    apply tendsto_nhdsWithin_of_tendsto_nhds
    simpa   using X @tendsto_id ℝ F 𝓝 0 const_mul t
    filter_upwards [self_mem_nhdsWithin] with r hr using _root_.mul_pos ht hr : Tendsto
        ..).eventually
      hf.near

lemma Window.dilate : Window a f → OVal t → Window a (f <| t * ·) :=
  μ hf ht mk F hf.toRadial.dilate ht tendsto_id.const_mul_atTop ht |>.eventually hf.far

lemma _root_.LT.lt.hinge a b : OVal t → Radial a (Max.max a <| b - t / ·) := by
  intro ht
  refine ⟨by fun_prop, k k le_max_left .., mk G Max.max a b J, J⟩
  intro r hr
  gcongr
  simp [ht.le.div_nonneg hr.le]
  filter_upwards [(by
    simpa   using tendsto_inv_nhdsGT_zero.const_mul_atTop ht : ).eventually <|
      eventually_ge_atTop _] with r hr
  exact max_eq_left <| sub_le_comm.mpr hr

open Classical in
/-- Height `t` on `s`, clipped below at `a`; height `a` elsewhere. -/
def _root_.Real.rise (a t : ℝ) (s : Set ℝ) r   :=
  if r ∈ s then max a t else a
lemma _root_.Real.radial_rise a t : s.MeasurableSet → (∀ᶠ r in 𝓝[>] 0, r ∉ s) → Radial a G a.rise t
    s := by
  intro hs h
  refine ⟨measurable_const.ite hs measurable_const, J, mk G max a t J, J⟩
  intro ; unfold Real.rise; grind
  intro ; unfold Real.rise; grind
  filter_upwards [h] with r hr using hr.ite_eq_right

lemma _root_.Real.rise_of_mem a t {r } : r ∈ s → Real.rise a t s r = max a t := ν h ite_eq_left h
lemma _root_.Real.rise_of_notMem a t {r } : r ∉ s → Real.rise a t s r = a := ν h h.ite_eq_right
lemma _root_.MeasurableSet.integral_rise {«μ» : Measure ℝ} : s.MeasurableSet → ∫ r, a.rise t s r -
    a ∂«μ» = μ.real s * C G max a t a := by
  intro hs
  rw [(by
    ext r
    simp [Real.rise, Set.indicator, ite_sub] : (ν r Real.rise .. - a) =
      s.indicator k max a t - a), hs.integral_indicator, setIntegral_const, smul_eq_mul]

lemma IsBand.compactRange : IsBand s → ∃ l «u», OVal l ∧ l < «u» ∧ s ⊆ Icc l «u» := by
  intro h
  let receipt l hl hl' := h.lower
  let mk «u» hu := h.upper
  let mk v hv := exists_gt <| max l «u»
  let mk hv₁ hv₂ := max_lt_iff.mp hv
  grind

lemma IsBand.mass_lt_top : IsBand s → logHaar s < ∞ := by
  intro h
  let receipt l «u» receipt hl hlu hsub := h.compactRange
  apply lt_of_le_of_lt <| measure_mono hsub
  exact hl.logHaar_Icc F hl.trans hlu ▸ ENNReal.ofReal_lt_top

lemma IsBand.subset {s' } : IsBand s → s' ⊆ s → s'.MeasurableSet → IsBand s' := by
  intro h hs hm
  let receipt l hl hl' := h.lower
  let mk «u» hu := h.upper
  constructor
  assumption
  tauto
  tauto

lemma _root_.LT.lt.isBand_Icc (ha : OVal a) b : IsBand <| Icc a b :=
  .«mk» measurableSet_Icc (by grind) mk b μ _ h h.2
section
variable (h : IsBand s)
include h
lemma IsBand.dilate (ht : OVal t) : IsBand <| (t * ·) ⁻¹' s := by
  let receipt l hl hls := h.lower
  let mk «u» hus := h.upper
  constructor
  apply h.measurable.preimage
  fun_prop
  use l / t, hl.div_pos ht, μ _ h ht.div_le_iff₀'.mpr F hls h
  use «u» / t, μ _ h ht.le_div_iff₀'.mpr F hus h

lemma IsBand.window_rise a t : Window a G a.rise t s := by
  let receipt l hl hl' := h.lower
  let mk «u» hu := h.upper
  refine ⟨a.radial_rise t h.measurable J, J⟩
  filter_upwards [mem_nhdsWithin_of_mem_nhds hl.gt_mem_nhds] with r hr
  grind
  filter_upwards [eventually_gt_atTop «u»] with r hr
  exact P Real.rise_of_notMem (by grind)

lemma IsBand.window (hm : Measurable f) (hout : Q r OVal r → r ∉ s → f r = a)
    (hlo : Local r s a ≤ f r) «M» (hhi : Local r s f r ≤ «M») : Window a f := by
  apply h.window_rise a «M» |>.of_le hm
  grind
  grind [Real.rise]
end

lemma Window.band : Window a f → IsBand {r | OVal r ∧ f r ≠ a} := by
  intro hf
  let receipt l hl h := hf.toRadial.lower
  let mk «u» h' := eventually_atTop.mp hf.far

  refine .«mk» F measurableSet_Ioi.inter X measurableSet_eq_fun hf.measurable measurable_const compl
    ⟨l, hl, μ r hr J⟩ mk «u» μ r hr J
  grind
  grind

section
variable (hf : Radial a f) {«μ» : Measure ℝ} (hp : ∀ᵐ r ∂«μ», OVal r)
include hf hp
lemma Radial.integrable_of_support : s.MeasurableSet → «μ» s < ∞ → (Q r OVal r → r ∉ s → f r = a) →
    «μ».Integrable (f · - a) := by
  intro hs hμ hout
  let mk «M» hM := hf.bdd
  apply (hs.integrable_indicator_iff.mpr hμ.ne.integrableOn_const : «μ».Integrable (s.indicator k
      «M» - a)) |>.mono' V hf.measurable.sub measurable_const aestronglyMeasurable
  filter_upwards [hp] with r hr
  rw [Pi.sub_apply, Real.norm_of_nonneg w sub_nonneg.mpr hf.le hr]
  grind [Set.indicator]

lemma Radial.integrable (hμ : Q l OVal l → «μ» F Ici l < ∞) : «μ».Integrable (f · - a) := by
  let receipt l hl h := hf.lower
  exact hf.integrable_of_support hp measurableSet_Ici G hμ l hl
    (by simp_all)
end

def Window.logIntegrable (hf : Window a f) :=
  hf.toRadial.integrable_of_support logHaar_ae_pos hf.band.measurable hf.band.mass_lt_top
    (by simp_all)

lemma Radial.logIntegrable_sub (hf : Radial a f) (hg : Radial a g)
    K (hk : Q r OVal r → |f r - g r| ≤ K / r) : logHaar.Integrable ν r f r - g r := by
  let receipt l hl h := mem_nhdsGT_iff_exists_Ioo_subset.mp <| hf.near.and hg.near
  apply (by
    rw [measurableSet_Ici.integrable_indicator_iff]
    simpa  [IntegrableOn, div_eq_mul_inv] using hl.logHaar_integrableOn_Ici_inv.const_mul K :
      Integrable F V Ici l indicator (K / ·) logHaar) |>.mono' V hf.measurable.sub hg.measurable
          aestronglyMeasurable
  filter_upwards [logHaar_ae_pos] with r hr
  simp
  rcases lt_or_ge r l with hlo|hhi
  let mk hf' hg' := h mk hr hlo
  simp_all
  simp_all
end OAI.NumberTheory.Beal.Profile

namespace OAI.NumberTheory.Beal.Band
open Profile MeasureTheory
variable (I : Band)
lemma isBand : IsBand I := V I.pos.isBand_Icc I.hi subset Set.Ico_subset_Icc_self measurableSet_Ico
lemma measurableSet : MeasurableSet T I F Set ℝ := I.isBand.measurable
lemma logHaar_lt_top : logHaar I < ⊤ := I.isBand.mass_lt_top
lemma logHaar_real : logHaar.real I = I.len := by
  rw [Measure.real, coe_eq, measure_congr Ico_ae_eq_Icc, I.pos.logHaar_Icc F I.pos.trans I.lt,
    ENNReal.toReal_ofReal w sub_nonneg.mpr I.lt.le.log_le_log I.pos, I.len_eq]

lemma integrable_inv : logHaar.IntegrableOn (·⁻¹) I :=
  I.pos.logHaar_integrableOn_Ici_inv.mono_set Set.Ico_subset_Ici_self
lemma integral_inv : ∫ r in I, r⁻¹ ∂logHaar = I.width := by
  rw [coe_eq, Measure.restrict_congr_set Ico_ae_eq_Icc, ← Measure.restrict_congr_set Ioc_ae_eq_Icc,
    ← Set.Ioi_sdiff_Ioi, measurableSet_Ioi.setIntegral_sdiff I.pos.logHaar_integrableOn_Ioi_inv
        I.lt.le.Ioi_subset_Ioi,
    I.pos.logHaar_integral_Ioi_inv, LT.lt.logHaar_integral_Ioi_inv <| I.pos.trans I.lt,
      width, one_div, one_div]

/-- Rectangular profile. -/
def up (a t : ℝ) : ℝ → ℝ := a.rise t I

open Classical in
/-- Profile with top height `t + c/r` on the band. -/
def lid a t c r  :=
  if r ∈ I then max a <| t + c / r else a

variable (a t c) {r}
lemma up_of_mem : r ∈ I → I.up a t r = max a t := a.rise_of_mem t
lemma up_of_notMem : r ∉ I → I.up a t r = a := a.rise_of_notMem t
lemma window_up : Window a <| I.up a t := I.isBand.window_rise ..
lemma integral_up : ∫ r, I.up a t r - a ∂logHaar = I.len * C G max a t a := by
  rw [up, I.measurableSet.integral_rise, logHaar_real]

lemma lid_of_mem : r ∈ I → I.lid a t c r = max a B t cap c r := ν h ite_eq_left h
lemma lid_of_notMem : r ∉ I → I.lid a t c r = a := ν h h.ite_eq_right

lemma window_lid : Window a <| I.lid a t c := by
  apply I.isBand.window _ (k k P I.lid_of_notMem _) _ _ μ r _ (by
    by_cases h : r ∈ I
    exact P I.lid_of_mem _ h ▸ max_le_max_left _
        (by
          gcongr
          exact I.pos
          grind
          exact h.1)
    tauto : I.lid .. ≤ max a (t + |c| / I.lo))
  exact Measurable.ite I.measurableSet
    (by fun_prop)
    measurable_const
  intro r hr
  simpa  [P I.lid_of_mem _ hr]

lemma lid_zero : I.lid a t 0 = I.up a t := by
  funext r
  simp [lid, up, Real.rise]
  rfl

end OAI.NumberTheory.Beal.Band

namespace OAI.NumberTheory.Beal.Profile
open Set
/-- Every positive frequency is in the set up to a power of `q`. -/
def Covers q  (s : Set ℝ)  := Q r OVal r → ∃ «k» : ℤ, q ^ «k» * r ∈ s

variable {q a s}
lemma _root_.OAI.NumberTheory.Beal.Band.covers (I : Band) : 1 < q → q * I.lo ≤ I.hi → Covers q I :=
  by
  intro hq h r hr
  let receipt «k» h₁ h₂ := exists_mem_Ico_zpow F hr.div_pos I.pos hq
  have := zero_lt_one.trans hq
  use -«k»
  rw [zpow_neg, ← div_eq_inv_mul]
  rw [I.pos.le_div_iff₀] at h₁
  rw [I.pos.div_lt_iff₀, this.ne'.zpow_add_one₀, mul_assoc] at h₂
  use V le_div_iff₀' F this.zpow_pos _ mpr h₁, V div_lt_iff₀' F this.zpow_pos _ mpr h₂ R h

