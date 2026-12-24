import OAI.M122
import OAI.NumberTheory.Beal.Profile.Saturation
import OAI.NumberTheory.Beal.ScaledModel.Val
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal
/-- Profile rules are derived directly from Bose, uniformly in the scaled model. -/
class Profiles  where
  bose : Bose
abbrev ScaledModel.WindowLaws {K } [Field K] [NumberField K]
    {v : OAI.NumberTheory.Transcendence.Arith.FinPlace K} {κ } (_Z : ScaledModel v κ) := Profiles

namespace ScaledModel.Zooming
open OAI.NumberTheory.Beal.LocalModel.G LocalModel Cone Profile ProbeCalculus MeasureTheory Filter
  OAI.NumberTheory.Transcendence.Arith
open scoped Topology
variable {K } [Field K] [NumberField K] {v : FinPlace K} {κ }
  («Z» : ScaledModel v κ)
  {I «J» «S» a b f g }
variable (i )
/-- Profile in physical frequencies. -/
abbrev _root_.OAI.NumberTheory.Beal.ScaledModel.phys (f : ℝ → ℝ) r   := f <| Z.b i * r
def _root_.OAI.NumberTheory.Beal.ScaledModel.zoomingRadial (hf : Radial a f) i := hf.dilate <|
    Z.b_pos i

/-- The inner stage. -/
abbrev _root_.OAI.NumberTheory.Beal.ScaledModel.zoomingFrame i I «S» a f   :=
  V Z.lab i raster I «S» a G «Z».phys i f
lemma win : Z.win I «S» a f = Z.u.probePack (ScaledModel.zoomingFrame «Z» · I «S» a f) := rfl
lemma view {D } :
    Z.view D «S» a f =
      Z.u.probePack ν i V Z.lab i layer D «S» a G «Z».phys i f := by
  rw [ScaledModel.view, win]
  symm
  apply D.le.eq_focus
  simp only [← P Probe.pack_res D.le, P D.le.res_focus]
  intro K «k» ha
  simp [← P Probe.pack_res «k», P Probe.res_focus_apart D.le «k» ha, Probe.pack_tap]

abbrev _root_.OAI.NumberTheory.Beal.ScaledModel.zooming_ν I «S»   := Z.lab i |>.μShape I «S» <| Z.b
    i
attribute [local instance] Profiles.bose
variable [Profiles]
lemma map i : Measure.map (Z.b i * ·) W V Z.lab i μShape I «S» 1 = «Z».zooming_ν i I «S» := by
  rw [μShape, Measure.map_sum <| by fun_prop]
  congr ; ext1
  rw [←Z.lab i |>.bose.μ_mul _ _ <| Z.b_pos i, div_mul_eq_mul_div, one_mul]

lemma _root_.OAI.NumberTheory.Beal.ScaledModel.tendsto_ν I «S» (hf : logHaar.Integrable f) :
    Tendsto (∫ r, f r ∂ScaledModel.zooming_ν «Z» · I «S») Z.u
      <| 𝓝 <| Nat.card S.D * I.mass * ∫ r, f r ∂logHaar := by
  unfold ScaledModel.zooming_ν μShape
  let := Fintype.ofFinite S.D
  simp_rw [Measure.sum_fintype, integral_finsetSum_measure k k hf.mono_measure P (Z.lab
      _).bose.μ_le_logHaar]
  rw [mul_assoc, Nat.card_eq_fintype_card, ← nsmul_eq_mul, ← Finset.card_univ, ← Finset.sum_const]
  apply tendsto_finsetSum
  intro d _
  exact P Bose.tends_μ (Z.tendsto_b.atTop_div_const <| by exact_mod_cast S.pos d) hf

variable {«Z»}
lemma win_const : Z.win I «S» a a = a.coneUp.probeTap := by
  simp [win,  raster_const, Probe.pack_tap]

section
variable (hf : Radial a f)
include hf
lemma win_mono_ae (hg : Radial b g) (hab : a ≤ b) (h : ∀ᵐ r ∂logHaar, f r ≤ g r) :
    Z.win I «S» a f ≤ Z.win I «S» b g := by
  refine Probe.pack_mono F .of_forall ν i Radial.raster_mono_ae G «Z».zoomingRadial hf i G
      «Z».zoomingRadial hg i hab J
  apply ae_of_ae_map (p := ν r f r ≤ g r) (by fun_prop)
  rw [map]
  exact Measure.ae_sum_iff.mpr k ae_mono P (Z.lab i).bose.μ_le_logHaar h

lemma win_sup : Radial a g → Z.win I «S» a f ⊔ Z.win I «S» a g = Z.win I «S» a ν r max F f r <| g r
    := by
  intro hg
  rw [win, win, ← Probe.pack_sup]
  exact Probe.pack_congr F .of_forall ν i Radial.raster_sup G «Z».zoomingRadial hf i G
      «Z».zoomingRadial hg i

lemma win_raise : a ≤ b → Z.win I «S» a f ⊔ b.coneUp.probeTap = Z.win I «S» b (max b <| f ·) := by
  intro hab
  rw [← win_const , win, win, ← Probe.pack_sup]
  refine Probe.pack_congr <| .of_forall ν i J
  unfold ScaledModel.zoomingFrame
  rw [raster_const, hab.raster_raise G «Z».zoomingRadial hf i]

lemma win_res : «J» ≤ I → (Z.win I «S» a f).res «J» = Z.win «J» «S» a f := by
  intro h
  rw [win, ← P Probe.pack_res h]
  exact Probe.pack_congr F .of_forall ν i by
    let L := Z.lab i
    have hm : L.μShape «J» «S» 1 ≤ L.μShape I «S» 1
    · let := Fintype.ofFinite S.D
      simp [μShape]
      apply Finset.sum_le_sum
      intro j _
      induction h using Sector.subsector_induction
      rfl
      rename_i v _ _ ih
      apply ih.trans
      rcases v with v | v <;> rw [L.bose.μ_split v]
      all_goals intro; simp
    have hf := «Z».zoomingRadial hf i
    refine Completion.uniq J hf.raster_completion
    use hf
    intro ε hε
    let receipt g «R» receipt cg h₁ receipt h₂ h₃ h₄ := hf.raster_completion.step («L» := L)
        (I := I) («S»
        := «S») ε hε
    refine ⟨_, _, J,
      integral_mono_measure hm F Eventually.of_forall (by simp) G hf.cost_int _
          cg.radial R h₁,
      integral_mono_measure hm F Eventually.of_forall (by simp) G cg.radial.cost_int _
          hf R h₂,
      P h.defect_res_le R h₃,
      P h.defect_res_le R h₄⟩
    let receipt h₀ s receipt c₀ k₀ mk hs receipt hc₀ hk he := cg.test
    use cg.radial, h₀, s, c₀, k₀, hs, hc₀, hk
    filter_upwards [he]
    intro b receipt «X» xl receipt xu xa xp
    use X.res «J»
    constructor
    simpa [ L.bose.res_query le_rfl h] using h.res_mono xl
    constructor
    simpa [LocalModel.gQ, L.bose.res_query le_rfl h, L.bose.res_query hs.le h,  P Probe.res_sup h]
        using h.res_mono xu
    constructor
    rw [← xa, P Probe.res_sup h, h.res_tap _]
    rw [← P Probe.res_pull _ h]
    let receipt _ he he' := xp
    refine receipt _ J he'
    clear * - he h L
    generalize «X».pull b.coneUp ((Z.lab i).sc «S» c₀) = Y at he ⊢
    induction he
    rename_i hs
    rw [L.bose.res_query hs.le h]
    exact Span.atom hs
    rename_i x y
    rw [P Probe.res_sup h]
    exact x.hi y
    rename_i «P» «Q» _ _ x y
    suffices («P» ⊓ «Q»).res «J» = P.res «J» ⊓ Q.res «J» from this ▸ x.lo y
    apply le_antisymm G le_inf F h.res_mono inf_le_left F h.res_mono inf_le_right
    obtain ⟨«R»,rj,rk⟩ := h.surgery (P.res «J» ⊓ Q.res «J») _
    exact rj ▸ h.res_mono G le_inf (h.le_of_res F rj.le.trans inf_le_left names N «k» ha rk N «k» ha
        |>.le.trans F «k».res_mono inf_le_left) (h.le_of_res F rj.le.trans inf_le_right names N «k»
        ha rk N «k» ha |>.le.trans F «k».res_mono inf_le_right)

lemma win_shift t :
    (Z.win I «S» a f).shift t.coneUp = Z.win I «S» B a t (f · + t) := by
  rw [win, ← Probe.pack_shift]
  exact Probe.pack_congr F .of_forall ν i Radial.raster_shift G «Z».zoomingRadial hf i _

lemma tap_le_win : a.coneUp.probeTap ≤ Z.win I «S» a f := win_const («Z» := «Z») ▸
  win_mono_ae  F Real.radialConst _ hf le_rfl (logHaar_ae_pos.mono μ _ hr hf.le hr)
end

lemma view_shift {c } (hf : Radial a f) t :
    (Z.view c «S» a f).shift t.coneUp = Z.view c «S» B a t (f · + t) := by
  rw [view, view, ← Probe.pack_shift]
  exact Probe.pack_congr F .of_forall ν i Radial.layer_shift G «Z».zoomingRadial hf i _

lemma win_cap_μ : Radial a f → (Z.win I «S» a f).«cap» a.coneUp =
      Z.U.asymptoticMk ν j ∫ r, f r - a ∂«Z».zooming_ν j.1 I «S» := by
  intro hf
  rw [← LE.le.defect_tap_right <| tap_le_win  hf,
    ← win_const , win, win, Probe.defect_pack]
  rw [← Ultrafilter.pack_mk (f := ν i k ∫ r, f r - a ∂«Z».zooming_ν i I «S»)]
  congr with i
  have := «Z».zoomingRadial hf i
  erw [Radial.raster_defect this G «Z».zoomingRadial F Real.radialConst _ i, this.cost_base _, ←
      map, V LT.lt.mul_me F Z.b_pos i integral_map, ← Asymptotic.mk_const]

lemma win_len_sub : Radial a f → Radial a g → logHaar.Integrable (ν r f r - g r) →
    (Z.win I «S» a f).len - (Z.win I «S» a g).len =
      Z.U.asymptoticConst (Nat.card S.D * I.mass * ∫ r, f r - g r ∂logHaar) := by
  intro hf hg hi
  have : (Z.win ..).«cap» _ - (Z.win ..).«cap» a.coneUp =
      (Z.win I «S» a f).len - (Z.win I «S» a g).len := sub_sub_sub_cancel_right ..
  rw [← this, win_cap_μ  hf, win_cap_μ  hg,
    ← Asymptotic.mk_sub, Asymptotic.mk_eq_const]
  apply «Z».tendsto_ν I «S» hi |>.comp Z.tendsto_fst |>.congr
  simp [ ← integral_sub F hf.integrable_base _ F hg.integrable_base _]

lemma win_hinge {s } : OVal s → Z.win I «S» a (max a <| b - s / ·) =
      Z.u.probePack ν i V Z.lab i query I «S» a.coneUp b.coneUp <| s / Z.b i := by
  intro hs
  simp_rw [ScaledModel.win, ← div_div]
  exact Probe.pack_congr F .of_forall (LT.lt.raster_line <| hs.div_pos <| Z.b_pos ·)
end ScaledModel.Zooming
end OAI.NumberTheory.Beal

namespace OAI.NumberTheory.Beal.ScaledModel.Zooming
open OAI.NumberTheory.Beal.LocalModel.G LocalModel Cone Profile ProbeCalculus MeasureTheory Filter
  Set
  OAI.NumberTheory.Transcendence.Arith
open scoped Topology
variable {K} [Field K] [NumberField K] {v : FinPlace K} {κ}
  («Z» : ScaledModel v κ)
  {I «J»} {«S» : Shape} {a b f g}
section
lemma pull («T» : Shape) (g : Q j T.X F Z.R j →+ S.X _) :
    (Z.win I «S» a f).pull a.coneUp g =
      Z.u.probePack ν i «Z».zoomingFrame i I «S» a f |>.pull a.coneUp ν j g (i, j) := by
  simp only [win, Probe.pull, Probe.pack_ask, Probe.pack_tap]
attribute [local instance] Profiles.bose
variable {«Z»} [Profiles] {«T» «V» m n}
section
variable (hf : Radial a f) (g : Shape.Unary m n ..) (hm : OVal m) (hn : OVal n)
include hf hm hn
-- 50
lemma win_pull_unary_le :
    (Z.win I «T» a f |>.pull a.coneUp k g.f) ≤
      Z.win I «S» a (f <| n / m * ·) := by
  rw [pull, win]
  refine Probe.pack_mono <| .of_forall ν i J
  simpa  [ScaledModel.zoomingFrame, ScaledModel.phys, mul_left_comm] using hm.raster_pull_unary_le
      hn G
      «Z».zoomingRadial hf i g

-- 51
lemma win_pull_unary : g.Reflects → (Z.win I «T» a f |>.pull a.coneUp k g.f) =
      Z.win I «S» a (f <| n / m * ·) := by
  intro hg
  rw [pull, win]
  refine Probe.pack_congr <| .of_forall ν i J
  simpa  [ScaledModel.zoomingFrame, ScaledModel.phys, mul_left_comm] using Radial.raster_pull_unary
      hm hn G
      «Z».zoomingRadial hf i g hg
end

/-- Plugging a constant coefficient (which may vary with the index) into a bilinear operation. -/
lemma win_pull_bilin_le (hf : Radial a f) (g : Shape.Bilin ..) (c : Q j S.X _) :
    (Z.win I «V» a f).pull a.coneUp (g.f <| c ·) ≤ Z.win I «T» a f := by
  rw [pull]
  refine Probe.pack_mono F .of_forall ν i J
  let L := Z.lab i
  let f' := «Z».phys i f
  have hf : Radial a f' := «Z».zoomingRadial hf i
  suffices H.Law («L» := L) I 1 (ν j g.f (c (i,j))) by
    simpa  [show Real.hRe 1 f' = f' by funext ; simp [Real.hRe]] using this.le hf
  constructor
  simp
  intro a b s hs
  simp
  intro «W» x hx
  refine World.has_pull.mpr mk F hx.mono hs.le.tap_le_q J
  simpa   using L.bose.has_query_bilin g le_rfl hs.le Res W.has_const hx
  intro «k» hk
  obtain ⟨_, h⟩ := L.exists_score hk
  rw [div_one]
  exact ⟨_, _, h, h, Eventually.of_forall k k g.scale_r ..⟩
lemma win_pull_scale (hf : Radial a f) {c d} : Z.Val c d → (Z.win I «S» a f).pull a.coneUp (S.scale
    <| c ·) =
      Z.win I «S» a ν r max a <| f r - d / r := by
  let φ (l : _ → _) := Z.u.probePack ν i «Z».zoomingFrame i I «S» a G a.bend F l i f
  have auxLemma {«k» l }
    (hk : tail i Z.u Z «k» i) (hl : tail i Z.u Z l i)
    {d } (ht : Tendsto «k» Z.u <| 𝓝 d) (ht' : Tendsto l Z.u <| 𝓝 d) :
    φ «k» ≤ φ l
  unfold φ
  let receipt m hm hfm := hf.lower
  let g := Ici m |>.indicator (·⁻¹)
  have hg  :=
    measurableSet_Ici.integrable_indicator_iff.mpr hm.logHaar_integrableOn_Ici_inv
  let e := ν i |l i - «k» i| * ∫ r, g r ∂«Z».zooming_ν i I «S»
  rw [← Probe.defect_le_zero, Probe.defect_pack, ← (by
    rw [Asymptotic.pack_const, Asymptotic.mk_eq_const.mpr <| by
      simpa using ht'.sub ht |>.abs.mul W «Z».tendsto_ν I «S» hg,map_zero,map_zero]:
          Ultrafilter.asymptoticPack
        Z.u _ (Ultrafilter.asymptoticConst _ <| e ·) = 0)]
  apply EventuallyLE.asymptoticPack_mono
  filter_upwards [hk, hl] with i hk hl
  have h₁ := hf.radial_bend le_rfl hk
  have := hf.radial_bend le_rfl hl
  unfold e
  rw [Radial.raster_defect G «Z».zoomingRadial h₁ i G «Z».zoomingRadial this i,
      Asymptotic.const_le, ← integral_const_mul]
  trans Function.gCost W «Z».zooming_ν i I «S» G a.bend F «k» i f G a.bend F l i f
  rw [Function.gCost, Function.gCost, ← map, V LT.lt.mul_me F Z.b_pos i integral_map]
  apply Measure.integral_le _ G h₁.cost_int _ this <| (by
    let := Fintype.ofFinite S.D
    rw [ScaledModel.zooming_ν, μShape, Measure.sum_fintype]
    exact integrable_finsetSum_measure.mpr k k hg.mono_measure P (Z.lab i).bose.μ_le_logHaar:
        Integrable g _) |>.const_mul _
  intro r hr
  unfold g Real.bend
  by_cases h : r ∈ Ici m
  rw [h.indicator_of_mem]
  apply max_le (max_sub_max_le_max .. |>.trans _) (by positivity)
  rw [sub_self, sub_sub_sub_cancel_left, ← sub_div, ← div_eq_mul_inv]
  exact max_le (by positivity) G div_le_div_of_nonneg_right F le_abs_self _ hr.le
  rw [h.indicator_of_notMem, mul_zero, hfm r hr <| not_le.mp h,
    max_eq_left G sub_le_self _ F hk.div_nonneg hr.le]
  simp
  intro hc
  have hd := hc.nonneg
  let mk x receipt hx hc ht := hc
  let := ν i -Real.log <| Z.lab i |>.av <| x i
  have hk : tail i Z.u Score F Z.lab i F x i <| this i
  filter_upwards [hx] with i hi
  use hi.1
  rw [show -this i = _ from neg_neg _, Real.exp_log <| by simp_all]
  have  := hk.mono μ i hi mul_nonneg V Z.b_pos i le hi.nonneg
  rw [pull]
  apply Eq.trans _ <| le_antisymm
    (auxLemma this hd ht tendsto_const_nhds)
    <| auxLemma hd this tendsto_const_nhds ht
  apply Probe.pack_congr
  filter_upwards [hk, eventually_tensor.mp hc] with i hk hi
  unfold ScaledModel.zoomingFrame
  rw [(by
    funext
    unfold ScaledModel.phys Real.bend
    rw [P mul_div_mul_left F Z.b_pos i] : ScaledModel.phys «Z» i W Real.bend a _ f = Real.bend
        a _ _), ← le_rfl.raster_pull G «Z».zoomingRadial hf i hk]
  apply Probe.ext
  intro «W» y
  simp only [World.has_pull, and_congr_right_iff]
  intro
  constructor <;> exact ν h h.congr <| hi.mono (by grind)
end

section
variable {D : Cut} {h «T» «V»}
  {«X» : Z.ι → Type} [Finite.Each «X»] [Nonempty.Each «X»]
    {A : Env.Each «X»} {x}

attribute [local instance] Profiles.bose
variable [Profiles]
  {«Z»}
-- 62
-- 62
/-- Joint price convexity through pointwise profile interpolation. -/
lemma interp_view {c m t}: Radial a f → Radial b g → Radial m h → t ∈ Set.Icc 0 1 → (Q r OVal r →
    h r ≤ C 1 t * f r + t * g r) → (tail j Z.U V A j Typed c.I <| x j) → Read.Interp t
    (Z.view c «S» a f |>.read x : Read Z.series A)
      (Z.view c «S» b g |>.read x) (Z.view c «S» m h |>.read x) := by
  intro hf hg hh _ht hle hx
  simp only [view, ← Read.pack_read _ <| eventually_tensor.mp hx]
  refine Read.interp_pack F V eventually_tensor.mp hx mono μ i hx J
  let L := Z.lab i
  let f' := «Z».phys i f
  let g' := «Z».phys i g
  let h' := «Z».phys i h
  have hf := «Z».zoomingRadial hf i
  have hg := «Z».zoomingRadial hg i
  have hh := «Z».zoomingRadial hh i
  have hle r (hr : OVal r) := hle _ (mul_pos F Z.b_pos i hr)
  let y := ν j x (i, j)
  let «p» («P» : L.Screen c.I «S») :=
    Read.Interp t (L.layer c «S» a f' |>.read y : Read L.series ν j A (i, j))
      (L.layer c «S» b g' |>.read y) <| P.read y
  have psup {«P» «R»} (hp : «p» «P») (hr : «p» «R») : «p» <| «P» ⊔ «R»
  unfold «p»
  rw [hx.read_sup]
  simpa using hp.sup hr
  -- Suffices that two balanced shifts fit under the endpoints.
  let := t - 1
  have fit {n j} (hj : Radial n j) d
      (h₀ : Q r OVal r → j r ≤ f' r + t * d) (h₁ : Q r OVal r → j r ≤ g' r + this * d)  := by
    have h := hx.interp_read_shift (L.layer c «S» n j) <| by
      rw [← up_mul, ← up_mul, ← up_add,
        show C 1 t * -M t d + t * -M this d = 0 by ring, up_zero]
    rw [Probe.shift_zero, Radial.layer_shift hj, Radial.layer_shift hj] at h
    have aux {a b f g} (hf : Radial a f) (hg : Radial b g) (h : Q r OVal r → f r ≤ g r) : L.layer c
        «S» a f ≤ L.layer c «S» b g
    let receipt r e hr := (hg.near.and self_mem_nhdsWithin).exists
    have := hf.le hr R h r hr R e
    apply le_sup_left (b := Transcendence.Tensor.Plane.probeTap _).trans
    rw [hf.layer_raise this]
    exact c.le.focus_mono W Radial.raster_mono F hf.raise this hg μ r hr max_le F hg.le hr <| h r hr
    refine h.mono (hx.read_mono <| aux F hj.shift _ hf J) (hx.read_mono <| aux F hj.shift _ hg J)
        le_rfl <;> simp_all [f',g']
  -- This gives the tap, since m is also bounded by the combination.
  let j d r := min F h' r <| min B F f' r M t d <| g' r + this * d
  let j' d r := max m <| j d r
  intro ε hε
  obtain ⟨j, hj, hp, he⟩ := LT.lt.approx_of_countable Res L.μShape hh
    (ν j «p» W (L.layer c) «S» m j)
    (by
      intro f g hf hg
      unfold LocalModel.layer
      rw [← hf.raster_sup hg, P Probe.focus_sup _ c.le]
      exact psup)
    (fun d : ℚ => j' d) (by
      intro d
      have hj : Radial _ <| j d :=
        hh.inf₂ <| hf.shift _ |>.inf₂ <| hg.shift _
      use hj.raise <| min_le_left ..
      rw [← Radial.layer_raise hj <| min_le_left ..]
      apply psup
      apply fit hj d <;> simp [j]
      let receipt r ea mk eb hr := (hf.near.and <| hg.near.and self_mem_nhdsWithin).exists
      have := hh.le hr R hle r hr
      rw [ea,eb] at this
      exact layer_const («L» := L) .. ▸ fit F Real.radialConst _ C b a μ r hr by
          linarith  [hf.le hr]
        μ r hr by linarith  [hg.le hr]
      ) (by
      intro r hr y _ hy
      obtain ⟨d, hd⟩ := Rat.denseRange_cast.exists_mem_open (isOpen_lt continuous_const <| by
          fun_prop :
        IsOpen {d | y < j' d r})
        ⟨g' r - f' r, by have := hle r hr; unfold j' j; grind⟩
      use d, le_of_lt hd
      ) hε.half_pos
  let receipt _ _ receipt _ bk receipt k₀ k₁ km := hp _ hε.half_pos
  rw [← add_halves ε, map_add]
  refine ⟨_,_,_, bk, k₀.weaken J, k₁.weaken J, Read.UB.trans J km⟩
  all_goals try simp [Asymptotic.const_nonneg.mpr hε.half_pos.le]
  apply hx.probeRead_ub .. |>.weaken
  rwa [P Probe.defect_focus _ c.le, hh.raster_defect hj, Asymptotic.const_le]

variable («Z»)
/-!
To transport a rule `Has input → Has output` (or binary variant),
pack a Reading inequality, then infer the rule in the zoomed world
by assigning letters with the input sector types. To assign these
letters, first translate to make freely available floor taps on the
inputs be at nonnegative temperature.
-/

variable {«W» : World Z.series}
variable {«u» v'} (hf : Radial «u» f) (hg : Radial v' g) (hh : Radial a h)
    (hu : a ≤ «u») (hv : a ≤ v') (hI : I ≤ D.I) (hJ : «J» ≤ D.I) (he : EnergyLe I «J» D.J f g h)
    (β : «S».Bilin «T» «V»)
include hf hg hh hu hv hI hJ he
lemma _root_.OAI.NumberTheory.Beal.ScaledModel.has_bilin (ha : Z a) {x y } : W.Has (Z.win I «S» «u»
    f) x → W.Has (Z.win «J» «T» v' g) y →
    W.Has (Z.view D «V» a h) μ j ω β.f G x j ω <| y j ω :=
  by
  intro hx hy
  let A j := X Env.atom I w S.X Z.R j prod <| Env.atom «J» <| T.X <| Z.R j
  have h₁ : tail j Z.U (A j).Typed .. := Eventually.of_forall k k k ν h h.1 le_rfl
  have h₂ : tail j Z.U (A j).Typed .. := Eventually.of_forall k k k ν h h.2 le_rfl
  have h₃ : tail j Z.U V A j Typed D.I ν «w» β.f «w».1 «w».2 :=
    Eventually.of_forall k k k ν h by simp [h.1 hI, h.2 hJ]
  have ht : W.Assigns A μ j ω (x .., y ..)
  rw [World.assigns_prod, World.assigns_atom, World.assigns_atom, ← World.has_tap, ← World.has_tap,
      ← up_zero]
  exact mk (hx.mono <| Probe.tap_mono V ha.trans hu up_le R tap_le_win
      hf) hy.mono <| Probe.tap_mono V ha.trans hv up_le R tap_le_win hg
  have := Read.le_iff.mp (by
    rw [view, ← Read.pack_read _ <| eventually_tensor.mp h₃, win («S» := «S»), ← Read.pack_read _
        <| eventually_tensor.mp h₁,
        win, ← Read.pack_read _ <| eventually_tensor.mp h₂, ← Read.pack_sup, Read.le_iff_ub_zero, ←
            map_zero Res
            Ultrafilter.asymptoticPack]
    apply Read.ub_pack
    filter_upwards [eventually_tensor.mp h₁, eventually_tensor.mp h₂, eventually_tensor.mp h₃]
      with i hx hy hz
    let L := Z.lab i
    have hf := «Z».zoomingRadial hf i
    have hg := «Z».zoomingRadial hg i
    have hh := «Z».zoomingRadial hh i
    have he₁ := he.dilate F Z.b_pos i
    refine Read.ub_of_approx μ ε hε J
    let receipt f' h₁ receipt k₁ l₁ n₁ := hf.exists_lsc W L.μShape I «S» 1 hε.half_pos
    let receipt g' h₂ receipt k₂ l₂ n₂ := hg.exists_lsc W L.μShape «J» «T» 1 hε.half_pos
    refine (Read.UB.sup (hx.probeRead_ub (L.raster I «S» «u» f') _) (hy.probeRead_ub (L.raster «J»
        «T» v' g') _)).mono J le_rfl |>.weaken J
    ·
      intro «W» x
      rw [World.sees_sup, hx.worldSees_read, hy.worldSees_read, hz.worldSees_read]
      intro receipt ⟨a, hx⟩ _ hy
      refine mk a β.product_lsc h₁ h₂ hh hu hv hI hJ J k₁ k₂ hx hy
      intro x hx y hy z hz r₁ r₂ r h₁ h₂ hr hadd hs
      refine (he₁ x hx y hy z hz _ _ _ h₁ h₂ hr hadd hs).trans G add_le_add J J
      rcases h₁.eq_or_lt with h|h
      simp [← h]
      exact mul_le_mul_of_nonneg_left G l₁ _ h h₁
      rcases h₂.eq_or_lt with h|h
      simp [← h]
      exact mul_le_mul_of_nonneg_left G l₂ _ h h₂
    · rw [h₁.raster_defect hf, h₂.raster_defect hg, Pi.zero_apply, zero_add, ← map_add,
        Asymptotic.const_le]
      linarith : (Z.view ..).read _ ≤
      (Z.win I «S» ..).read (k Prod.fst) ⊔ (Z.win ..).read k Prod.snd) «W» μ j ω (x j ω, y j ω)
  rw [World.sees_sup, Eventually.worldSees_read h₁, Eventually.worldSees_read h₂,
      Eventually.worldSees_read h₃] at this
  tauto

variable {«Z»}
/-- Profile product rule. -/
lemma has_view_bilin_mixed {x y}: W.Has (Z.win I «S» «u» f) x → W.Has (Z.win «J» «T» v' g) y → W.Has
    (Z.view D «V» a h) μ j ω β.f G x j ω <| y j ω :=
  by
  intro hx hy
  rw [← World.has_shift (a := Real.coneUp <| -a)] at hx hy ⊢
  simp only [win_shift hf, win_shift hg, view_shift hh] at hx hy ⊢
  apply «Z».has_bilin F hf.shift _ F hg.shift _ F hh.shift _ _ _ hI hJ J β _ hx hy
  gcongr
  gcongr
  intro x hx y hy z hz r₁ r₂ r h₁ h₂ hr hadd hs
  simp only [mul_add]
  rw [add_add_add_comm, ← add_mul, hadd]
  exact add_le_add (he x hx y hy z hz _ _ _ h₁ h₂ hr hadd hs) le_rfl
  simp
end

open Saturation
variable {«F»} [Finite «F»] [Nonempty «F»] {s q t}
attribute [local instance] Profiles.bose
variable [Profiles]
  (hs : IsBand s) (hq : ∃ n : ℕ, OVal n ∧ q = v.resPrime.val ^ n)
    (hc : Covers q s) (l : Z.I → «F» → Z.B)
include hs hq hc

variable {«Z»}
/-- Reading one logarithmic period taps residue labels. -/
theorem at_of_win (hl : tail i Z.u (Q x l i x ∈ V Z.lab i O) ∧
      (Q x V Z.lab i av (l i x ^ q - l i x) < 1) ∧
      Q x Q y x ≠ y → V Z.lab i av (l i x - l i y) = 1)
    {«W» : World Z.series} {x }
    (hx : W.Has (Z.win I .id 0 <| Real.rise 0 t s)
      μ j ω Z.red j <| l j.1 <| x j ω) :
    W.At F Real.coneUp t x := by
  have hl : tail i Z.u Labels _ q <| l i := hl.mono μ _ h receipt h.1 h.2.1 h.2.2
  have h := World.has_tap.mp <| hx.mono <| tap_le_win (hs.window_rise ..).toRadial
  rw [up_zero] at h

  have hi : tail j Z.U Q «w» Q w' Z.red j G l j.1 G x j «w» = Z.red j G l j.1 G x j w' →
      x j «w» = x j w' := eventually_tensor.mpr <| hl.mono μ j h h.sep_code.mono μ i hi by
    intro ω ω' e
    by_contra hn
    have := hi hn
    unfold LocalModel.saturationCode at this
    simp [ScaledModel.red] at e
    simpa [e] using this
  have := Read.le_iff.mp (by
    let receipt l₀ d receipt _ _ hd := hs.compactRange
    let mk A hA := exists_gt <| max d 0
    let mk hAd hA := max_lt_iff.mp hA
    have hq' : 1 < (q : ℝ) := by
      obtain ⟨n, hn, rfl⟩ := hq
      exact_mod_cast one_lt_pow₀ v.resPrime.prop.one_lt hn.ne'
    have : Ultrafilter.readPack Z.u (ν i (Transcendence.Tensor.Plane.readTap .. :
      Read V Z.lab i series k Env.atom I «F»)) = Transcendence.Tensor.Plane.readTap F Real.coneUp t
          _ := Read.pack_eq_mk (p := ν i ProbeRequest.tap G Function.const _ _ (k id)) _ <|
              .of_forall k rfl
    rw [win, ← Read.pack_read (f := names i j x Z.red (i,j) G l i x) _ <| .of_forall k .of_forall
        k Env.typed_atom, ← this,
        Read.le_iff_ub_zero, ← (by
      rw [Asymptotic.pack_const, Asymptotic.mk_eq_const.mpr <| by
      simpa using tendsto_const_nhds.div_atTop Z.tendsto_b (a := A).const_mul _ |>.mul_const _,
        map_zero,map_zero]: Ultrafilter.asymptoticPack Z.u _ (ν i Ultrafilter.asymptoticConst _ <|
            C F Nat.card «F» 1 * cap A F Z.b i * max 0 t) = 0)]
    apply Read.ub_pack
    filter_upwards [hl] with i hi
    apply Labels.saturationBound hi (by tauto) w hs.dilate Z.b_pos i <| div_pos hA <|
        Z.b_pos i
    intro r this
    have hr := (div_le_iff₀' (Z.b_pos i)).mp this
    let mk n hn := hc _ (hA.trans_le hr)
    have : n ≤ 0
    by_contra! hn'
    have := (hd hn).2
    have := one_le_zpow₀ hq'.le hn'.le
    nlinarith
    obtain ⟨n, rfl⟩ : ∃ j : ℕ, n = -j := ⟨(-n).toNat, by omega⟩
    rw [zpow_neg, zpow_natCast, ← div_eq_inv_mul] at hn
    use n, mem_preimage.mpr <| by rwa [← mul_div_assoc] : (Transcendence.Tensor.Plane.readTap .. ) ≤
      (Z.win I .id 0 <| Real.rise 0 t s).read μ j x Z.red j <| l j.1 x) «W» x
  rw [World.sees_tap, Eventually.worldSees_read <| Eventually.of_forall k Env.typed_atom,
    World.assigns_atom] at this
  exact this ⟨mk F h.1.of_factors hi h.2.of_factors hi, hx⟩ |>.2
