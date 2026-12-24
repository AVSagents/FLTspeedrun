import OAI.NumberTheory.Beal.Profile.Covers
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Segre
open Profile Filter MeasureTheory Set
variable {«J»} [Fintype «J»] [Nonempty «J»]
  (h s : «J» → ℝ)
/-- Profile given by queries (heights `h`, scores `s`). -/
def _root_.Function.roof r   := Finset.univ.sup' Finset.univ_nonempty ν j max 0 <| h j - s j / r
lemma _root_.Function.hinge_le_roof j r : max 0 (h j - s j / r) ≤ h.roof s r :=
  Finset.le_sup' (ν j max 0 <| h j - s j / r) <| Finset.mem_univ j
def roof_nonneg r :=
  le_max_left .. R h.hinge_le_roof s Classical.ofNonempty r
lemma _root_.Function.roof_choice r : h.roof s r = 0 ∨ E j h.roof s r = h j - s j / r := by
  unfold Function.roof
  obtain  :=
    Finset.univ_nonempty.exists_mem_eq_sup' ν j max 0 <| h j - s j / r
  grind

lemma roof_as_sup : h.roof s =
    Finset.univ.sup' Finset.univ_nonempty μ j r max 0 <| h j - s j / r :=
  funext k by rw [Finset.sup'_apply]; rfl

lemma _root_.Function.radial_roof (hs : Q j OVal s j) : Radial 0 F h.roof s := by
  rw [roof_as_sup]
  exact P Finset.sup'_induction (names _ hx _ hx.sup) μ j _ P LT.lt.hinge F hs j

lemma measurable_roof : Measurable F h.roof s := by
  rw [roof_as_sup]
  fun_prop

/-- Weight on an active line. -/
def _root_.Function.segreLoad j r   := if h.roof s r = h j - s j / r then r⁻¹ else 0

variable [DecidableEq «J»]
def _root_.Function.segreRest j := Function.roof W Function.update h j 0 <| Function.update s j 0
-- 17
lemma _root_.Function.roof_single j t r :
    h.roof B s G Pi.single j t r =
      max W h.segreRest s j r C F h j cap B F s j t r := by
  apply le_antisymm
  refine P Finset.sup'_le μ i _ max_le F le_max_of_le_left Res roof_nonneg J
  by_cases hij : i = j
  simp_all
  apply le_max_of_le_left
  simpa [hij, Function.segreRest] using le_max_right .. R Function.hinge_le_roof W Function.update
      h j 0 W Function.update s
      j 0 i r
  refine max_le (Finset.sup'_le Finset.univ_nonempty _ μ i _ max_le Res roof_nonneg J) J
  by_cases hij : i = j
  simp [hij, roof_nonneg]
  apply le_trans _ <| le_max_right .. R P Function.hinge_le_roof i _
  simp_all
  apply le_trans _ <| le_max_right .. R P Function.hinge_le_roof j _
  simp

lemma _root_.Function.roof_lip j t «u» {r}: OVal r → |h.roof B s G Pi.single j t r - h.roof B s G
    Pi.single j «u» r|
    ≤ |t-«u»|/r :=
  by
  intro hr
  simp only [Function.roof_single, max_comm (h.segreRest s j r)]
  apply abs_max_sub_max_le_abs .. |>.trans
  rw [abs_sub_comm, sub_sub_sub_cancel_left, ← sub_div, add_sub_add_left_eq_sub,
    abs_div, hr.abs_of_pos]

-- 19
/-- Exposure derivative, integrated against logarithmic measure. -/
lemma _root_.Function.segreExposure (hh: h.Injective) j: OVal h j → OVal s j → logHaar.Integrable G
    h.segreLoad s j ∧
    HasDerivAt (ν t ∫ r, h.roof B s G Pi.single j t r - h.roof s r ∂logHaar) (-∫ r, h.segreLoad s j
        r ∂logHaar) 0 := by
  intro hp hs
  have auxLemma : ∀ᵐ r ∂logHaar,
    HasDerivAt (ν t h.roof B s G Pi.single j t r) (-h.segreLoad s j r) 0
  have auxLemma :
    ∀ᵐ r ∂logHaar, h j - s j / r ≠ h.segreRest s j r
  have auxLemma a b c d (h : a ≠ c) : ∀ᵐ r ∂logHaar, a - b/r ≠ c - d/r
  filter_upwards [(by
    rw [ae_iff]; simp : ∀ᵐ r ∂logHaar, r ≠ C b d/C a c), logHaar_ae_pos]
  grind
  filter_upwards [(ae_all_iff.mpr ν i by
    apply auxLemma
    grind: ∀ᵐ r ∂logHaar,Q i h j - s j / r ≠ Function.update h j 0 i - Function.update s j 0 i /
        r)] with r hr
  have := by simpa using hr j
  unfold Function.segreRest
  grind [Function.roof_choice]
  filter_upwards [auxLemma] with r hr
  let f t := h j - B F s j t/r
  have hf  := by
    simpa using V V hasDerivAt_id' 0 const_add F s j div_const r |>.const_sub <| h j
  rw [Function.segreLoad, (by simpa using h.roof_single s j 0 r : )]
  rcases hr.lt_or_gt with hr | hr
  rw [hr.le.max_eq_left, hr.ne'.ite_eq_right, neg_zero]
  apply hasDerivAt_const .. |>.congr_of_eventuallyEq
  filter_upwards [hf.continuousAt.eventually_lt continuousAt_const (by simpa using hr)] with t ht
  exact Function.roof_single .. R ht.le.max_eq_left
  rw [hr.le.max_eq_right, ite_eq_left rfl]
  apply hf.congr_of_eventuallyEq
  filter_upwards [continuousAt_const.eventually_lt hf.continuousAt (by simpa using hr)] with t ht
  exact Function.roof_single .. R ht.le.max_eq_right
  let := s j / 2 / h j
  rw [← integrable_neg_iff, ← integral_neg]
  apply hasDerivAt_integral_of_dominated_loc_of_lip (bound := Ici this |>.indicator
      _) w Ici_mem_nhds neg_lt_zero.mpr hs.half_pos
  exact Eventually.of_forall k measurable_roof .. |>.sub Res measurable_roof |>.aestronglyMeasurable
  simp
  exact measurable_inv.ite G measurableSet_eq_fun Res measurable_roof (by
      fun_prop) measurable_const |>.neg.aestronglyMeasurable
  filter_upwards [logHaar_ae_pos] with r hr
  refine .of_dist_le_mul fun t ht «u» hu => J
  simp
  rcases lt_or_ge r this with hr' | hr'
  have he v (hv : -cap F s j  2 ≤ v) : h.roof B s G Pi.single j v r = h.segreRest s j r
  rw [Function.roof_single, max_eq_left]
  refine le_trans w sub_nonpos.mpr hr.le_div_iff₀.mpr J Res roof_nonneg
  linarith  [lt_div_iff₀ hp hr']
  simp [he _ ht, he _ hu, mul_nonneg, dist_nonneg]
  rw [indicator_of_mem <| mem_Ici.mpr hr', abs_of_pos <| inv_pos.mpr hr, mul_comm]
  exact P P Function.roof_lip _ hr
  exact measurableSet_Ici.integrable_indicator_iff.mpr w LT.lt.logHaar_integrableOn_Ici_inv
      hs.half_pos.div_pos hp
  filter_upwards [auxLemma] with r hr
  simp_all
