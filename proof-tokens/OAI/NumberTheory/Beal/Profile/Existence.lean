import OAI.NumberTheory.Beal.Profile.ZoomSaturation
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal.ScaledModel
export Zooming
    (tap_le_win view_shift win_const win_mono_ae win_sup win_raise win_res win_shift win_len_sub
  win_cap_μ win_hinge
  win_pull_scale win_pull_unary_le win_pull_unary win_pull_bilin_le
  has_view_bilin_mixed at_of_win interp_view)

open OAI.NumberTheory.Transcendence.Arith Cone ProbeCalculus Profile  MeasureTheory
variable {K} [Field K] [NumberField K] {v : FinPlace K} {κ}
section
variable {«Z» : ScaledModel v κ} [«Z».WindowLaws] {«W» : World Z.series}
  {I «J» : Sector} {c : Cut} {«S» «T» «V» : Shape}
  {a b t : ℝ} {f g h : ℝ → ℝ}
def view_full : Z.view I.cutFull «S» a f = Z.win I «S» a f := Probe.focus_self ..
section
variable (hf : Radial a f) (hg : Radial a g)
include hf hg
lemma win_mono : (Q r OVal r → f r ≤ g r) → Z.win I «S» a f ≤ Z.win I «S» a g := ν h win_mono_ae hf
    hg le_rfl F logHaar_ae_pos.mono h
lemma win_congr (h : Q r OVal r → f r = g r) :
    Z.win I «S» a f = Z.win I «S» a g := by
  apply le_antisymm <;> apply win_mono <;> grind
end

lemma tap_le_win_zero : Radial 0 f → Transcendence.Tensor.Plane.probeTap 0 ≤ Z.win I «S» 0 f :=
    up_zero ▸ tap_le_win
lemma win_le_tap : Radial a f → (Q r OVal r → f r ≤ t) → Z.win I «S» a f ≤ t.coneUp.probeTap := μ
    hf h win_mono_ae hf F Real.radialConst _ F V hf.le one_pos trans (by grind) F
        logHaar_ae_pos.mono h R win_const.le
lemma view_const : Z.view c «S» a a = a.coneUp.probeTap := by
  rw [view, win_const, c.le.focus_tap _]

def view_res : (Z.view c «S» a f).res c.J = Z.win c.J «S» a f := P c.le.res_focus
section
variable (hf : Radial a f)
include hf
lemma tap_le_view : a.coneUp.probeTap ≤ Z.view c «S» a f := by
  rw [← c.le.focus_tap _]
  exact c.le.focus_mono F tap_le_win hf

lemma view_le_win: Z.view c «S» a f
    ≤ Z.win c.I «S» a f:= V c.le.focus_le_iff F tap_le_win hf mpr X win_res hf c.le ge

lemma view_mono : Radial a g → (Q r OVal r → f r ≤ g r) → Z.view c «S» a f ≤ Z.view c «S» a g := by
  intro hg h
  apply V c.le.focus_le_iff w V Probe.tap_mono (k k le_rfl) trans tap_le_view hg mpr
  simpa [view_res] using win_mono_ae hf hg le_rfl F logHaar_ae_pos.mono h
lemma view_congr : Radial a g → (Q r OVal r → f r = g r) → Z.view c «S» a f = Z.view c «S» a g := by
  intro hg h
  unfold view
  rw [win_congr hf hg h]

lemma view_sup : Radial a g → Z.view c «S» a f ⊔ Z.view c «S» a g = Z.view c «S» a ν r max F f r <|
    g r := by
  intro hg
  unfold view
  rw [← P Probe.focus_sup _ c.le, win_sup hf hg]

lemma view_pull_scale {x d} : Z.Val x d → (Z.view c «S» a f).pull a.coneUp (S.scale <| x ·) =
      Z.view c «S» a ν r max a <| f r - d / r := by
  intro hx
  unfold view
  rw [P Probe.pull_focus _ c.le, win_pull_scale hf hx]

lemma view_pull_unary_le {m n} (g : Shape.Unary m n ..) : OVal m → OVal n →
    (Z.view c «T» a f |>.pull a.coneUp k g.f) ≤
      Z.view c «S» a (f <| n / m * ·) := by
  intro hm hn
  rw [view, P Probe.pull_focus _ c.le]
  exact c.le.focus_mono <| win_pull_unary_le hf g hm hn

lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.has_view_const_mul (x : Q j Z.R j) {y : W.Val
    Z.R} : W.Has
    (Z.view c .id a f) y → W.Has (Z.view c .id a f) μ j ω x j * y j ω :=
  by
  intro hy
  have := c.le.focus_mono (a := a.coneUp) W win_pull_bilin_le hf Shape.mul x
  rw [← P Probe.pull_focus _ c.le] at this
  exact World.has_pull.mp F hy.mono this |>.2

lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.has_view_of_range {x d} (hx : Z.Val x d)
    (he : Q r OVal r → r * C F f r a ≤ d) {y : W.Val ν j S.X _} : W.Typed c.I y → W.At a.coneUp y →
        (tail j Z.U Q ω y j ω ∈ Set.range w S.scale x j) → W.Has
        (Z.view c «S» a f) y :=
  by
  intro hy hy' hr
  let := (Function.invFun <| S.scale <| x ·)
  refine (World.has_pull.mp (World.Has.mono J (view_pull_scale (c := c) («S» := «S») hf
      hx).le)).2.congr F hr.mono μ _ hj funext k Function.invFun_eq <| hj _
  rw [view_congr F hf.tilt hx.nonneg a.radialConst μ r hr max_eq_left w sub_le_comm.mpr
      hr.le_div_iff₀'.mpr G he r hr,view_const]
  exact World.has_tap.mpr mk F hy.map this hy'.map this

lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.has_view_of_dvd {x d} (hx : Z.Val x d) (he : Q r
    OVal r → r * C F f r a ≤ d)
    {y } : W.Typed c.I y → W.At a.coneUp y → (tail j Z.U Q ω x j ∣ y j ω) → W.Has
        (Z.view c .id a f) y :=
  names hy hy' hr hf.has_view_of_range hx he hy hy' F hr.mono names _ hj ω hj ω |>.imp μ _ h h.symm

/-! ## Capacity and defect -/

lemma _root_.MeasureTheory.Integrable.view_len_sub : Radial a g → logHaar.Integrable (ν r f r - g
    r) → (Z.view c «S» a f).len - (Z.view c «S» a g).len =
      Z.U.asymptoticConst (Nat.card S.D * c.J.mass * ∫ r, f r - g r ∂logHaar) := by
  intro hg hi
  rw [← sub_sub_sub_cancel_right .., ← Probe.cap, ← Probe.cap,
    view, view, P c.le.cap_focus, P c.le.cap_focus,
    Probe.cap, Probe.cap, sub_sub_sub_cancel_right, win_len_sub hf hg hi]

lemma view_defect : Radial a g → logHaar.Integrable (ν r max (f r - g r) 0) → (Z.view c «S» a
    f).defect (Z.view c «S» a g) =
      Z.U.asymptoticConst (Nat.card S.D * c.J.mass * ∫ r, max (f r - g r) 0 ∂logHaar) := by
  intro hg hi
  rw [(by grind : (ν r max ..) = ν r max F f r F g r - g r)] at hi ⊢
  rw [Probe.defect, view_sup hf hg, hi.view_len_sub F hf.sup hg hg]
end

lemma win_cap : Window a f → (Z.win I «S» a f).«cap» a.coneUp =
      Z.U.asymptoticConst (Nat.card S.D * I.mass * ∫ r, f r - a ∂logHaar) := by
  intro hf
  rw [Probe.cap, ← win_const]
  exact win_len_sub hf.toRadial F Real.radialConst _ hf.logIntegrable

variable (D : Band)
lemma win_cap_up :
    (Z.win I .id a G D.up a t).«cap» a.coneUp =
      Z.U.asymptoticConst M M I.mass D.len C G max a t a := by
  simp [win_cap Res D.window_up, D.integral_up, mul_assoc]

end

variable {«Z» : ScaledModel v κ} [«Z».WindowLaws] [Bose]
  {I t s}
lemma realizes_hinge (hs : OVal s)
    {«u» : Z.I → Z.B} (hu : tail i Z.u V Z.lab i av F «u» i = Real.exp (-cap s F Z.b i))
    {«X» : Z.ι → Type} [Finite.Each «X»] [Nonempty.Each «X»] {A }
    {x : Q j «X» j → Z.B} (hx : tail j Z.U V A j Typed I F x j ∧ Q z x j z ∈ V Z.lab j.1 «S» j.2) :
    (Z.win I .id 0 (max 0 <| t - s / ·) |>.read μ j z Z.red j <| x j z
        : Read Z.series A) |>.Realizes ν j X PriceModel.legPower _ («u» j.1 * x j ·) atSite
            t.coneUp := by
  rw [win_hinge hs, ← Read.pack_read
    (A := k k A _)
    (f := names i «k» z Z.red (i, «k») <| x (i, «k») z)]
  simp
  apply Read.realizes_pack (b := μ i «k» PriceModel.legPower (Z.lab i |>.series.lab «k»)
      («u» i * x _ ·) |>.atSite _)
  filter_upwards [hu, eventually_tensor.mp hx] with i hu hx
  exact Z.lab i |>.bose.realizes_read_ask hx hu w hs.div_pos Z.b_pos i
  filter_upwards [eventually_tensor.mp hx] with i hx
  filter_upwards [hx]
  tauto
end OAI.NumberTheory.Beal.ScaledModel

namespace OAI.NumberTheory.Beal
theorem profiles [Bose] : Profiles := by tauto
