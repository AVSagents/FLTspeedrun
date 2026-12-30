module -- Revised for ShortFLT9, adapted from OpenAI.
/-
Compare Mathlib.MeasureTheory.Integral.Bochner.Basic.
Integral monotonicity via almost-everywhere inequalities.

Copyright (c) 2019 Zhouhang Zhou. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Zhouhang Zhou, Yury Kudryashov, Sébastien Gouëzel, Rémy Degenne
-/
public import OAI.NumberTheory.Beal.Profile.Raster
@[expose] public noncomputable section
namespace OAI.NumberTheory.Beal.LocalModel.G
open Cone Profile ProbeCalculus MeasureTheory Filter Set
open scoped Topology ENNReal
variable {B : Type} [Field B] [CharZero B] {p : Nat.Primes}
variable {L : LocalModel B p} {I J : Sector} {S : Shape}
variable {a b h s t k : ℝ} {f g j : ℝ → ℝ}
def bend (h k : ℝ) (f : ℝ → ℝ) : ℝ → ℝ := fun r => max h (f r - k / r)
def line (a b s : ℝ) : ℝ → ℝ := bend a s (fun _ => b)
lemma radial_line (hs : 0 < s) : Radial a (line a b s) := .hinge _ _ hs
lemma radial_bend_pos (hf : Radial a f) (hk : 0 < k) : Radial h <| bend h k f := by
  obtain ⟨M, hM⟩ := hf.bdd
  apply (Radial.hinge h M hk).of_le _ (fun _ _ => le_max_left ..) fun r hr => by
    grind
  exact measurable_const.max <| hf.measurable.sub <| measurable_const.div measurable_id'

lemma radial_bend (hf : Radial a f) (hh : a ≤ h) (hk : 0 ≤ k) : Radial h (bend h k f) := by
  obtain hk | rfl := hk.lt_or_eq
  · exact radial_bend_pos hf hk
  · unfold bend
    simpa only [zero_div, sub_zero] using hf.raise hh

/-- Two successive bends. -/
lemma bend_bend (hh : a ≤ h) (hk : 0 ≤ k) {r : ℝ} (hr : 0 < r) :
    bend h k (bend a s f) r = bend h (s + k) f r := by
  simp only [bend, ← max_sub_sub_right, ← max_assoc,
    max_eq_left ((sub_le_self a (div_nonneg hk hr.le)).trans hh),
    sub_sub, add_div]

section
variable (h k f)
lemma bend_sup g : bend h k (f ⊔ g) = bend h k f ⊔ bend h k g := by
  grind [bend, Pi.sup_apply, max_sub_sub_right]

lemma bend_shift t :
    bend (h + t) k (f · + t) = (bend h k f · + t) := by
  grind [add_sub_right_comm, max_add_add_right, bend]
end

/-! ### Bose costs -/

class Spectrum (μ : Measure ℝ) : Prop where
  positive : ∀ᵐ r ∂μ, 0 < r
  tail (l : ℝ) : 0 < l → μ (Ici l) < ∞

variable (μ : Measure ℝ)
/-- Directed profile defect. -/
def cost (f g : ℝ → ℝ) : ℝ := ∫ r, max (f r - g r) 0 ∂μ
lemma cost_nonneg : 0 ≤ cost μ f g := integral_nonneg fun _ => le_max_right ..
@[simp] lemma cost_self (f : ℝ → ℝ) : cost μ f f = 0 := by simp [cost]
lemma cost_shift f g t :
    cost μ (f · + t) (g · + t) = cost μ f g := by simp [cost]

section
variable [Spectrum μ]
lemma integral_congr (h : ∀ r, 0 < r → f r = g r) : ∫ r, f r ∂μ = ∫ r, g r ∂μ :=
  integral_congr_ae (Spectrum.positive.mono h)
lemma cost_congr {F G : ℝ → ℝ} : (∀ r, 0 < r → max (f r - g r) 0 = max (F r - G r) 0) →
    cost μ f g = cost μ F G :=
  integral_congr μ
lemma cost_of_le (h : ∀ r, 0 < r → f r ≤ g r) : cost μ f g = 0 :=
    cost_self μ g ▸ cost_congr μ fun r hr => by rw [max_eq_right (sub_nonpos.mpr
    (h r hr)), sub_self, max_self]

lemma integral_le : Integrable f μ → Integrable g μ → (∀ r, 0 < r → f r ≤ g r) → ∫ r, f r ∂μ
    ≤ ∫ r, g r ∂μ :=
  fun hf hg h => integral_mono_ae hf hg (Spectrum.positive.mono h)

lemma cost_of_ge (h : ∀ r, 0 < r → g r ≤ f r) : cost μ f g = ∫ r, f r - g r ∂μ :=
  integral_congr μ fun r hr => max_eq_left (sub_nonneg.mpr (h r hr))
lemma cost_base (hf : Radial a f) : cost μ f (fun _ => a) = ∫ r, f r - a ∂μ :=
  cost_of_ge μ fun _ hr => hf.le hr
lemma integrable_base (hf : Radial a f) : Integrable (fun r => f r - a) μ :=
  hf.integrable Spectrum.positive Spectrum.tail
lemma cost_int_of_le (hf : Radial a f) (hg : Radial b g) (hab : a ≤ b) :
    Integrable (fun r => max (f r - g r) 0) μ := by
  apply integrable_base μ hf |>.mono'
    (hf.measurable.sub hg.measurable |>.max measurable_const).aestronglyMeasurable
  filter_upwards [Spectrum.positive ] with r hr
  simpa [Real.norm_of_nonneg <| le_max_right ..] using max_le (sub_le_sub_left (hab.trans
      <| hg.le hr) _) <| sub_nonneg.mpr <| hf.le hr

section
variable (hf : Radial a f) (hg : Radial a g)
include hf hg
lemma cost_int : Integrable (fun r => max (f r - g r) 0) μ :=
  cost_int_of_le μ hf hg le_rfl
lemma cost_triangle (hj : Radial a j) :
    cost μ f j ≤ cost μ f g + cost μ g j := by
  rw [cost, cost, cost, ← integral_add (cost_int μ hf hg) <| cost_int μ hg hj]
  apply integral_le μ (cost_int μ hf hj) <| cost_int μ hf hg |>.add <| cost_int μ hg hj
  grind [Pi.add_apply]

lemma cost_bend_le (hh : a ≤ h) (hk : 0 ≤ k) :
    cost μ (bend h k f) (bend h k g) ≤ cost μ f g := by
  apply integral_le μ (cost_int μ (radial_bend hf hh hk) (radial_bend hg hh hk)) (cost_int μ hf hg)
  simpa [bend] using fun _ _ => by grind

lemma cost_mono_measure {ν : Measure ℝ} (h : ν ≤ μ) :
    cost ν f g ≤ cost μ f g :=
  integral_mono_measure h (Eventually.of_forall fun _ => le_max_right ..) (cost_int μ hf hg)
end

lemma cost_sup_add_inf (hf : Radial a f) (hg : Radial a g) :
    cost μ (f ⊔ g) (fun _ => a) + cost μ (f ⊓ g) (fun _ => a) =
      cost μ f (fun _ => a) + cost μ g (fun _ => a) := by
  have hs : Radial a (f ⊔ g) := hf.sup hg
  have hi : Radial a (f ⊓ g) := hf.inf hg
  rw [cost_base μ hs, cost_base μ hi, cost_base μ hf, cost_base μ hg,
    ← integral_add (integrable_base μ hs) (integrable_base μ hi),
    ← integral_add (integrable_base μ hf) (integrable_base μ hg)]
  exact integral_congr μ fun r _ => by grind [Pi.sup_apply, Pi.inf_apply]

lemma cost_eq_sub (hf : Radial a f) (hg : Radial a g) :
    cost μ f g = cost μ (f ⊔ g) (fun _ => a) - cost μ g fun _ => a := by
  have hs : Radial a <| f ⊔ g := hf.sup hg
  rw [cost_base μ hs, cost_base μ hg, ← integral_sub (integrable_base μ hs) <| integrable_base μ hg]
  exact integral_congr μ <| by grind [Pi.sup_apply]
end

/-! ### Shape measure -/

section
variable [Bose]
instance : Spectrum (L.μShape I S b) where
  positive := Measure.ae_sum_iff.mpr fun _ =>
    ae_mono (L.bose.μ_le_logHaar _ _) logHaar_ae_pos
  tail l hl := by
    let := Fintype.ofFinite S.D
    simpa only [μShape, Measure.sum_apply _ measurableSet_Ici, tsum_fintype] using
        ENNReal.sum_lt_top.mpr fun _ _ => L.bose.μ_Ici_lt_top _ _ hl

lemma μ_mono (h : J ≤ I) : L.μ J b ≤ L.μ I b := by
  induction h using Sector.subsector_induction with
  | self => rfl
  | split v _ _ ih =>
    apply ih.trans
    rcases v with v | v <;> rw [L.bose.μ_split v]
    intro ; simp
    intro ; simp

lemma μShape_mono : J ≤ I → L.μShape J S b ≤ L.μShape I S b := by
  let := Fintype.ofFinite S.D
  simp_all [μShape, Measure.sum_fintype, Finset.sum_le_sum, μ_mono]
end

/-- Short for a vertical query. -/
abbrev q (L : LocalModel B p) I S (a b s : ℝ) : L.Screen I S := L.query I S (up a) (up b) s
lemma up_le : a ≤ h → ∀ r ∈ I, temp r (up a) ≤ temp r (up h) := by
  simp_all

section
variable [Bose]
lemma tap_le_q (hs : 0 ≤ s) : Probe.tap (up a) ≤ q L I S a b s := L.bose.tap_le_query hs
lemma q_floor (hs : 0 ≤ s) (hh : a ≤ h) : q L I S a b s ⊔ Probe.tap (up h) = q L I S h b s :=
  L.bose.query_floor hs (up_le hh)
lemma q_le_tap (hs : 0 ≤ s) (ha : a ≤ h) (hb : b ≤ h) : q L I S a b s ≤ Probe.tap (up h) :=
  (L.bose.query_le_taps hs).trans
    (sup_le (Probe.tap_mono (up_le ha)) (Probe.tap_mono (up_le hb)))

lemma q_eq_tap : 0 ≤ s → b ≤ a → q L I S a b s = Probe.tap (up a) :=
  fun hs h => le_antisymm (q_le_tap hs le_rfl h) (tap_le_q hs)
lemma q_mono (hb : b ≤ h) (ht : 0 ≤ t) (hs : t ≤ s) : q L I S a b s ≤ q L I S a h t :=
  L.bose.query_mono ht hs (up_le hb)
lemma shift_q (hs : 0 ≤ s) (t : ℝ) :
    (q L I S a b s).shift (up t) = q L I S (a + t) (b + t) s := by
  simp only [q, L.bose.shift_query hs, up_add, up_add]

lemma res_q (hs : 0 ≤ s) (h : J ≤ I) : (q L I S a b s).res J = q L J S a b s :=
    L.bose.res_query hs h
lemma cap_q (hs : 0 < s) :
    (q L I S a b s).cap (up a) =
      Asymptotic.const (U B) (cost (L.μShape I S 1) (line a b s) (fun _ => a)) := by
  let := Fintype.ofFinite S.D
  rw [(by
    rw [cost_base _ <| radial_line hs]
    apply integral_congr
    exact fun r _ => by rw [line, bend, ← max_sub_sub_right, sub_self, sub_right_comm, max_comm] :
        cost .. =
      ∫ r, max _ 0 ∂L.μShape ..), μShape, Measure.sum_fintype,
    integral_finsetSum_measure fun _ _ => L.bose.integrable_hinge _ _ _ hs,
    map_sum, L.bose.cap_query S hs.le]
  refine Finset.sum_congr rfl fun d _ => ?_
  simpa only [up_sub, add_sub_cancel, div_one, div_div_eq_mul_div, mul_comm s]
    using L.bose.cap_ask I (up a) (b - a) (one_div_pos.mpr <| by exact_mod_cast S.pos d) hs

lemma defect_q_tap (hs : 0 < s) (hh : a ≤ h) :
    (q L I S a b s).defect (Probe.tap (up h)) =
      Asymptotic.const (U B) (cost (L.μShape I S 1) (line a b s) (fun _ => h)) := by
  rw [Probe.defect, q_floor hs.le hh, ← Probe.cap, cap_q hs]
  refine congrArg _ (cost_congr _ fun r _ => ?_)
  unfold line bend
  grind
end

/-! ### Pulls and scalars -/

section
variable {α : Type} {u : Ultrafilter α} {s : Series u} {X Y Z : α → Type}
variable [∀ i, Finite (X i)] [∀ i, AddCommGroup (X i)] [∀ i, Finite (Y i)]
variable [∀ i, AddCommGroup (Y i)] [∀ i, Finite (Z i)] [∀ i, AddCommGroup (Z i)]

variable {P R : Probe s I X} in
lemma probe_ext (h : ∀ (W : World s) x, W.Has P x ↔ W.Has R x) : P = R :=
  le_antisymm (Probe.le_iff.mpr fun W x => (h W x).mpr) (Probe.le_iff.mpr fun W x => (h W x).mp)
lemma pull_id (P : Probe s I X) (a : Plane) :
    P.pull a (fun i => AddMonoidHom.id (X i)) = P ⊔ Probe.tap a := probe_ext <| by simp_all
        [World.has_pull, World.has_sup, and_comm]

lemma pull_comp (P : Probe s I Z) a g
    (f : ∀ i, X i →+ Y i) j (h : ∀ᶠ i in u, ∀ x, g i (f i x) = j i x) :
    (P.pull a g).pull a f = P.pull a j := by
  refine probe_ext fun W x => ?_
  rw [World.has_pull, World.has_pull, World.has_pull, and_congr_right_iff]
  intro hx
  rw [and_iff_right]
  · have he : ∀ᶠ i in u, (fun w => g i _) = (fun w => j i (x i w)) :=
      h.mono fun _ hi => funext fun _ => hi _
    exact ⟨fun hx => hx.congr he, fun hx => hx.congr (he.mono fun _ => Eq.symm)⟩
  · rw [World.has_tap] at hx ⊢
    exact ⟨hx.1.map _, hx.2.map _⟩
end

structure Score (L : LocalModel B p) (c : B) (k : ℝ) : Prop where
  mem : c ∈ L.O
  av : L.av c = Real.exp (-k)

variable {c d : B}
lemma Score.nonneg (hc : Score L c k) : 0 ≤ k := by simpa [hc.av] using L.av_le_one hc.mem
lemma Score.mul (hc : Score L c k) (hd : Score L d t) : Score L (c * d) (k + t) :=
    ⟨L.O.mul_mem hc.mem hd.mem, by rw [map_mul, hc.av, hd.av, neg_add, Real.exp_add]⟩

lemma score_one : Score L 1 0 := ⟨L.O.one_mem, by simp⟩
lemma exists_score (L : LocalModel B p) (hk : 0 < k) : ∃ c, Score L c k := (L.onto _ (Real.exp_pos
    (-k))).elim fun c hc => ⟨c, L.mem_O_of_lt (by simpa [hc] using hk), hc⟩

abbrev sc (L : LocalModel B p) (S : Shape) (c : B) i := S.scale <| L.red i c
lemma pull_one (P : L.Screen I S) a : P.pull (up a) (sc L S 1) = P ⊔ Probe.tap (up a) := by
  rw [← pull_id]
  congr
  ext
  simp [sc]

lemma pull_sc_mul (hc : Score L c k) (hd : Score L d t) (P : L.Screen I S) a :
    (P.pull (up a) <| sc L S c).pull (up a) (sc L S d) =
      P.pull (up a) (sc L S <| c * d) := by
  apply pull_comp
  filter_upwards [L.eventually_mem_S hc.mem, L.eventually_mem_S hd.mem] with i hc hd x
  rw [sc, sc, sc, L.red_mul hc hd, S.scale_mul_apply]

lemma pull_sc_raise (hh : a ≤ h) (P : L.Screen I S) (c : B) :
    P.pull (up h) (sc L S c) = P.pull (up a) (sc L S c) ⊔ Probe.tap (up h) :=
  Probe.pull_raise _ _ (up_le hh)

lemma pull_sc_sup_tap (hh : a ≤ h) (P : L.Screen I S) c :
    (P ⊔ Probe.tap (up a)).pull (up h) (sc L S c) = P.pull (up h) (sc L S c) := by
  simpa only [Probe.pull_sup, sup_eq_left] using (Probe.pull_mono _ <| Probe.tap_mono
      <| up_le hh).trans
    <| Probe.pull_tap .. |>.le.trans <| Probe.tap_le_pull _ _ _

lemma pull_q [Bose] (hc : Score L c k) (hs : 0 ≤ s) :
    (q L I S a b s).pull (up a) (sc L S c) = q L I S a b (s + k) :=
      L.bose.pull_query_scale hs hc.mem hc.av
end OAI.NumberTheory.Beal.LocalModel.G
