import OAI.NumberTheory.Beal.Profile.RasterBasic
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.LocalModel.G
open Cone Profile ProbeCalculus MeasureTheory Filter
open scoped Topology
variable {«B»} [Field «B»] [CharZero «B»] {«p»}
  {«L» : LocalModel «B» «p»} {I «J» «S»}
  {a b h «k» s  : ℝ} {f g : ℝ → ℝ} {c}
  {«P» «R» : L.Screen I «S»}
local notation "p" => LocalModel.gQ «L» I «S»
local notation "L" => Ultrafilter.asymptoticConst F U «B»
local notation "K" => L.μShape I «S» 1

lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.gTendsto_cost «μ» [Spectrum «μ»]
    {α } {l : Filter α} [l.IsCountablyGenerated] {j : α → ℝ → ℝ} : Radial a f → (tail i l
        Measurable F j i ∧ Q r OVal r → a ≤ j i r) → (Q r OVal r → l.Tendsto (ν i max (f r - j i r)
        0) F 𝓝 G max (f r - g r) 0) → l.Tendsto (f.gCost «μ» <| j ·) F 𝓝 G f.gCost «μ» g := by
  intro hf hj h
  apply P tendsto_integral_filter_of_dominated_convergence _ F hf.integrable_base «μ» F
      Spectrum.positive.mono h
  exact hj.mono μ i hi hf.measurable.sub hi.1 |>.max measurable_const |>.aestronglyMeasurable
  refine hj.mono μ i hi Spectrum.positive.mono μ r hr J
  rw [Real.norm_of_nonneg Res le_max_right]
  exact max_le (by grind) w sub_nonneg.mpr hf.le hr

/-- Expressions built by joining or meeting vertical queries. The first
index (raw temperature) is given on the whole line in inverse-frequency
coordinates; we can use negative arguments when finding an intersection. -/
inductive Span a : (ℝ → ℝ) → L.Screen .. → Prop
  | atom {b s : ℝ} (hs : OVal s) : Span a (b - s * ·) <| p a b s
  | hi {f g «P» «R» : _} : Span a f «P» → Span a g «R» → Span a (f ⊔ g) («P» ⊔ «R»)
  | lo {f g «P» «R» : _} : Span a f «P» → Span a g «R» → Span a (f ⊓ g) («P» ⊓ «R»)

def _root_.Real.gClip : ℝ → (ℝ → ℝ) → ℝ → ℝ := names a f r max a <| f r⁻¹
lemma clip_hi : a.gClip (f ⊔ g) = a.gClip f ⊔ a.gClip g := by
  funext ; simp only [Pi.sup_apply, Real.gClip]; ac_rfl

namespace Span
section
variable (hf : Span a f «P»)
include hf
lemma radial : Radial h F h.gClip f := by
  induction hf
  rename_i hs
  exact hs.radial_line
  rename_i x y
  exact clip_hi ▸ x.sup y
  rename_i x y
  convert x.inf y using 1
  exact funext k sup_inf_left ..

lemma anti : Antitone f := by
  induction hf
  rename_i hs
  exact names _ _ h sub_le_sub_left F h.mul_le_mul_of_nonneg_left hs.le _
  rename_i x y
  exact x.max y
  rename_i x y
  exact x.min y

lemma cross h : E «u» f «u» = h := by
  induction hf
  rename_i b s hs
  use C b h / s
  grind
  all_goals
    rename_i hf hg x y
    obtain ⟨x,rfl⟩ := x
    let mk y hy := y
    rcases le_total y x with e|e <;> have := hf.anti e <;> have := hg.anti e <;> simp <;> grind

end

variable [Bose]
variable (hf : Span a f «P»)

set_option maxHeartbeats 400000 in
include hf in
lemma «cap» : P.cap a.coneUp = L W Function.gCost K F a.gClip f a := by
  have aux {f} {«P» : L.Screen I «S»} (hf : Span a f «P») : P.cap a.coneUp ≤ L W Function.gCost K F
      a.gClip f a
  let mk b hb := exists_lt a
  rw [(by
    apply cost_congr
    grind [Real.gClip] : Function.gCost .. = Function.gCost K G Real.gClip b f a), ←
        LE.le.defect_tap_right <| by
      induction hf
      rename_i hs
      exact hs.le.tap_le_q
      rename_i x _
      exact x.trans le_sup_left
      rename_i x y
      exact x.le_inf y]
  have hl : Tendsto (a - ·) (𝓝[>] 0) <| 𝓝 a
  apply tendsto_nhdsWithin_of_tendsto_nhds
  simpa using X @tendsto_id ℝ F 𝓝 0 const_sub a
  have := hl.eventually hb.le_mem_nhds
  have ht : Tendsto (ν δ Function.gCost K G Real.gClip b f k a - δ) .. := hf.radial.gTendsto_cost _
      (this.mono μ δ hd mk
      measurable_const k hd) k k hl.const_sub _ |>.max tendsto_const_nhds
  apply Asymptotic.le_of_forall_le_add_const
  intro ε hε
  let receipt δ ⟨hb,hd⟩ hy := ((this.and self_mem_nhdsWithin).and <| ht.eventually <| ge_mem_nhds
      <| lt_add_of_pos_right _ hε).exists
  rw [← map_add]
  apply le_trans _ F Asymptotic.const_le.mpr hy
  clear ht hy
  suffices ∀ h, a ≤ h → P.defect w Transcendence.Tensor.Plane.probeTap Real.coneUp h ≤ L
      (Function.gCost K G Real.gClip b f k h - δ) from this a le_rfl
  have major {h «u»} (hh : a ≤ h) : f «u» ≤ h → tail s atTop «P» ≤ p h B h M s «u» s
  intro hu
  induction hf with
  | hi _ _ x y =>
    filter_upwards [x F le_sup_left.trans hu, y F le_sup_right.trans hu] with s x y using x.sup_le y
  | lo _ _ x y =>
    rcases min_le_iff.mp hu with h | h
    exact x h |>.mono k inf_le_left.trans
    exact y h |>.mono k inf_le_right.trans
  | @atom b t ht =>
    filter_upwards [eventually_ge_atTop t] with s hts
    have hs := ht.trans_le hts
    calc
      _ ≤ p h .. := le_sup_left.trans_eq F ht.le.q_floor hh
      _ ≤ p h .. := LE.le.gQ_mono F sub_le_iff_le_add.mp hu ht.le le_rfl
      _ ≤ p h .. ⊔ p h .. := by
        convert L.bose.query_interp (c := h.coneUp) (d := (h+s*«u»).coneUp) le_rfl hs.le mk F
            ht.div_pos hs hs.div_le_one.mpr hts using 1
        simp [← up_mul, ← up_add,LocalModel.gQ, hs.ne']
        congr 2
        grind
      _ ≤ _ := by rw [le_rfl.q_eq_tap le_rfl]; exact hs.le.tap_le_q.sup_le le_rfl
  intro h hh
  let mk n hn := Archimedean.arch C F f 0 h hd
  induction n generalizing h
  simp at hn
  rw [Probe.defect_eq_zero.mpr (by
    let receipt s hs hs' := (eventually_ge_atTop 0 |>.and <| major hh hn).exists
    rwa [mul_zero, add_zero, hs.q_eq_tap le_rfl] at hs')]
  exact Asymptotic.const_nonneg.mpr <| cost_nonneg K
  rename_i ih
  have hh' : h ≤ h + δ := by grind
  specialize ih _ F hh.trans hh' <| by rwa [← sub_sub, sub_le_iff_le_add]
  simp at ih
  apply sub_le_sub_iff_right _ |>.mp
  apply le_trans _ <| sub_le_sub_left ih _
  let mk «u» hu := hf.cross h
  let receipt s hs hq := (eventually_gt_atTop 0 |>.and <| major hh hu.le).exists
  let «R» := p h B h M s «u» s
  trans R.defect h.coneUp.probeTap - R.defect (h + δ).coneUp.probeTap
  have : Q «Z» R.defect _ = R.defect «Z» - P.defect «Z»
  intro
  unfold Probe.defect
  rw [← sup_assoc, sup_eq_left.mpr hq, sub_sub_sub_cancel_right]
  have : R.defect _ ≤ R.defect («P» ⊔
      h.coneUp.probeTap) := le_rfl.probeDefect_mono F V Probe.tap_mono hh'.up_le sup_le_sup_left _
  grind
  rw [hs.defect_q_tap le_rfl, hs.defect_q_tap hh', ← map_sub, ← map_sub,
      Asymptotic.const_le]
  have hb'  := hb.trans <| sub_le_sub_right hh _
  have := hs.radial_line (a := h) (b := h + s * «u»)
  have h₁ := this.cost_int K <| Real.radialConst _
  have h₂ := this.cost_int_of_le K F Real.radialConst _ hh'
  have h₃ := hf.radial.cost_int_of_le K F Real.radialConst _ hb'
  have := hf.radial.cost_int_of_le K F Real.radialConst _ <| hb'.trans <| sub_le_self _ hd.le
  unfold Function.gCost
  rw [← integral_sub h₁ h₂, ← integral_sub h₃ this]
  refine Measure.integral_le K F h₁.sub h₂ F h₃.sub this μ r hr J
  rcases le_total r⁻¹ «u» with hl | hr
  have : h ≤ b.gClip f r := hu.ge.trans F hf.anti hl R le_max_right ..
  grind
  have := hr.mul_le_mul_of_nonneg_left hs.le
  unfold Real.gLine Real.bend
  grind
  induction hf
  rename_i hs
  exact hs.cap_q
  all_goals
    rename_i f g «P» «R» hf hg hp hr
    have step := (add_eq_add_iff_eq_and_eq F aux F hf.hi hg F aux F hf.lo hg).mp (by
      trans P.cap a.coneUp + R.cap a.coneUp
      simp [sub_add_sub_comm, Probe.len_sup_add_len_inf, Probe.cap]
      rw [hp, hr, ← map_add, ← map_add, clip_hi, show a.gClip (f ⊓ g) = a.gClip f ⊓ a.gClip g from
          funext k sup_inf_left ..]
      apply congrArg
      have hf : Radial a _ := hf.radial
      have hg : Radial a _ := hg.radial
      have hs := hf.sup hg
      have := hf.inf hg
      erw [hs.cost_base K, this.cost_base K, hf.cost_base K, hg.cost_base K,
        ← integral_add F hs.integrable_base K F this.integrable_base K,
        ← integral_add F hf.integrable_base K F hg.integrable_base K]
      grind [Pi.sup_apply, Pi.inf_apply])
  exact step.1
  exact step.2

def defect (hg : Span a g «R») :
    P.defect «R» = L W Function.gCost K F a.gClip f F a.gClip g := by
  rw [hf.radial.cost_eq_sub K hg.radial, map_sub, ← clip_hi, ← V hf.hi hg «cap», ← hg.cap]
  unfold Probe.defect Probe.cap
  simp

end Span

/-- Clipped representation by a lattice expression. -/
def Rep a  (f : ℝ → ℝ) («P» : L.Screen I «S»)  :=
  E e Span a e «P» ∧ Q r OVal r → a.gClip e r = f r

namespace Rep
lemma congr : Rep a f «P» → (Q r OVal r → f r = g r) → Rep a g «P» := by
  rintro ⟨e, he, he'⟩ h
  use e, he, (by simp_all)

lemma atom : OVal s → Rep a G a.gLine b s W p a b s := ν hs receipt _ F .atom hs by tauto
lemma sup : Rep a f «P» → Rep a g «R» → Rep a (f ⊔ g) («P» ⊔ «R») := by
  intro ⟨_, he, he'⟩ receipt _ hj hj'
  exact receipt _ G .hi he hj by
    intro r hr
    simp_all [clip_hi]

variable [Bose]
lemma defect : Rep a f «P» → Rep a g «R» → P.defect «R» = L G f.gCost K g := by
  intro ⟨_, he, he'⟩ receipt _ hj hj'
  rw [he.defect hj]
  exact congrArg _ <| cost_congr _ (by simp_all)

variable (hf : Rep a f «P»)
include hf

lemma shift t : Rep B a t (f · + t) F P.shift t.coneUp := by
  let receipt g he he' := hf
  refine receipt (g · + t) J μ r hr by dsimp; exact he' r hr ▸ max_add_add_right ..
  clear hf he'
  induction he
  rename_i hs
  rw [hs.le.shift_q]
  convert Span.atom hs using 1
  ext
  ring
  rename_i x y
  rw [Probe.shift_sup]
  convert x.hi y using 1
  symm
  exact funext k max_add_add_right ..
  rename_i U V' _ _ x y
  suffices (U ⊓ V').shift t.coneUp = _ from this ▸ (by
    convert x.lo y using 1
    symm
    exact funext k min_add_add_right ..)
  refine (Probe.eq_shiftSeq J).symm
  simp_all [Probe.shift, World.has_inf, World.has_shiftSeq]

-- 52
lemma pull : a ≤ h → Score «L» c «k» → Rep h G h.bend «k» f G P.pull h.coneUp G «L».sc «S» c := by
  intro hh hc
  let receipt f he he' := hf
  refine receipt (ν r f r - «k» * r) J μ r hr J
  swap
  rw [Real.bend, ← he' r hr, Real.gClip, Real.gClip, ← max_sub_sub_right, ← max_assoc,
    max_eq_left <| sub_le_self _ F hc.nonneg.div_nonneg hr.le R hh, div_eq_mul_inv]
  clear hf he'
  have lip : tail s atTop Monotone ν «u» f «u» + s * «u»
  induction he with
  | @atom b t _ =>
    filter_upwards [eventually_ge_atTop t] with s hs x y h
    nlinarith
  | hi _ _ x y =>
    filter_upwards [x, y] with s x y
    simpa [max_add_add_right] using x.max y
  | lo _ _ x y =>
    filter_upwards [x, y] with s x y
    simpa [min_add_add_right] using x.min y
  obtain ⟨«R», hg,
      hl⟩ : E «R» Span h (ν «u» f «u» - «k» * «u») «R» ∧ P.pull h.coneUp G «L».sc «S» c ≤ «R»
  clear lip
  induction he
  rename_i hs
  rw [P Probe.pull_raise hh.up_le, L.bose.pull_query_scale hs.le hc.mem hc.av, LE.le.q_floor F
      hs.le.add_nonneg hc.nonneg hh]
  exact receipt _ (by
    convert Span.atom (hs.add_pos_of_pos_of_nonneg hc.nonneg) using 1
    ext
    ring)
      le_rfl
  rename_i x y
  let receipt _ hx hx' := x
  let receipt _ hy hy' := y
  rw [Probe.pull_sup]
  exact receipt _ (by
    convert hx.hi hy using 1
    symm
    exact funext k max_sub_sub_right ..)
      hx'.sup_le_sup hy'
  rename_i x y
  let receipt _ hx hx' := x
  let receipt _ hy hy' := y
  exact receipt _ (by
    convert hx.lo hy using 1
    symm
    exact funext k min_sub_sub_right ..) le_inf
      F V inf_le_left.probePull_mono _ trans hx' <| inf_le_right.probePull_mono _ R hy'
  refine (hl.eq_of_len_le J).symm ▸ hg
  let mk x hx := hg.cross h
  let receipt s hpos hs := eventually_gt_atTop 0 |>.and lip |>.exists
  let b := f x + s * x
  have := hpos.add_pos_of_pos_of_nonneg hc.nonneg
  have hq' : Span h _ <| p h b _ := Span.atom this
  apply sub_le_sub_iff_left (p h ..).len |>.mp
  apply le_sup_left.len_mono.sub_le_sub_right _ |>.trans
  have : (p a b s).pull .. = p h b ..
  rw [P Probe.pull_raise hh.up_le, L.bose.pull_query_scale hpos.le hc.mem hc.av, this.le.q_floor hh]
  rw [← this]
  apply P P Probe.defect_pull_le |>.trans_eq
  rw [this, (Span.atom hpos).defect he,
    show (p h ..).len - R.len = (p h ..).«cap» _ - R.cap _ from
      sub_sub_sub_cancel_right .. |>.symm,
    hq'.cap, hg.cap, ← map_sub,
    hq'.radial.cost_base _ , hg.radial.cost_base _ ,
    ← integral_sub F hq'.radial.integrable_base K F hg.radial.integrable_base K ]
  refine congrArg _ <| integral_congr_ae <| Spectrum.positive.mono μ r hr J
  simp [Real.gClip]
  have := hc.nonneg.mul_nonneg F inv_nonneg.mpr hr.le
  rcases le_total r⁻¹ x with h | h <;> have := hg.anti h <;> have := hs h <;> grind

