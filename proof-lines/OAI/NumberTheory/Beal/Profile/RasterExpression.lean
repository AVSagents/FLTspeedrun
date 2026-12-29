module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Beal.Profile.RasterBasic
@[expose] public noncomputable section
namespace OAI.NumberTheory.Beal.LocalModel.G
open Cone Profile ProbeCalculus MeasureTheory Filter Set
open scoped Topology ENNReal
variable {B : Type} [Field B] [CharZero B] {p : Nat.Primes} {L : LocalModel B p}
variable {I J : Sector} {S : Shape} {a b h k s t : ℝ}
variable {f g : ℝ → ℝ} {c : B} {P R : L.Screen I S}


lemma le_const_of_tendsto {α β} {u : Ultrafilter α} {x}
    {l : Filter β} [l.NeBot] {y} (hy : Tendsto y l <| 𝓝 a)
    (h : ∀ᶠ i in l, x ≤ Asymptotic.const u (y i)) : x ≤ Asymptotic.const u a := by
  refine Asymptotic.le_of_forall_le_add_const fun ε hε => ?_
  obtain ⟨i, hi, hy⟩ := (h.and (hy.eventually (ge_mem_nhds (lt_add_of_pos_right a hε)))).exists
  simpa only [← map_add] using hi.trans (Asymptotic.const_le.mpr hy)

lemma tendsto_cost (μ : Measure ℝ) [Spectrum μ]
    {α : Type*} {l : Filter α} [l.IsCountablyGenerated] {j : α → ℝ → ℝ}
    (hf : Radial a f) (hj : ∀ᶠ i in l, Measurable (j i) ∧ ∀ r, 0 < r → a ≤ j i r)
    (h : ∀ r, 0 < r → Tendsto (max (f r - j · r) 0) l (𝓝 (max (f r - g r) 0))) :
    Tendsto (fun i => cost μ f (j i)) l (𝓝 (cost μ f g)) := by
  refine tendsto_integral_filter_of_dominated_convergence _ ?_ ?_ (integrable_base μ hf)
    (Spectrum.positive.mono h)
  · exact hj.mono fun i hi =>
      ((hf.measurable.sub hi.1).max measurable_const).aestronglyMeasurable
  · refine hj.mono fun i hi => Spectrum.positive.mono fun r hr => ?_
    simpa only [Real.norm_of_nonneg (le_max_right ..)] using max_le (sub_le_sub_left
        (hi.2 r hr) _) (sub_nonneg.mpr (hf.le hr))

/-- Expressions built by joining or meeting vertical queries. The first
index (raw temperature) is given on the whole line in inverse-frequency
coordinates; we can use negative arguments when finding an intersection. -/
inductive Span (a : ℝ) : (ℝ → ℝ) → L.Screen I S → Prop
  | atom {b s : ℝ} (hs : 0 < s) : Span a (fun u => b - s * u) (q L I S a b s)
  | hi {f g : _} {P R : _} : Span a f P → Span a g R → Span a (f ⊔ g) (P ⊔ R)
  | lo {f g : _} {P R : _} : Span a f P → Span a g R → Span a (f ⊓ g) (P ⊓ R)

def clip (a : ℝ) (f : ℝ → ℝ) : ℝ → ℝ := fun r => max a (f r⁻¹)
lemma clip_hi : clip a (f ⊔ g) = clip a f ⊔ clip a g := by
  grind [Pi.sup_apply, clip]

lemma clip_lo : clip a (f ⊓ g) = clip a f ⊓ clip a g := funext fun _ => sup_inf_left ..


namespace Span
lemma radial (hf : Span a f P) : Radial h <| clip h f := by
  induction hf with
  | atom hs => exact radial_line hs
  | hi _ _ x y => exact clip_hi ▸ x.sup y
  | lo _ _ x y => exact clip_lo ▸ x.inf y

lemma anti (hf : Span a f P) : Antitone f := by
  induction hf with
  | atom hs => exact fun _ _ h => sub_le_sub_left (mul_le_mul_of_nonneg_left h hs.le) _
  | hi _ _ x y => exact x.max y
  | lo _ _ x y => exact x.min y

lemma cross (hf : Span a f P) h : ∃ u, f u = h := by
  induction hf with
  | @atom b s hs =>
    use (b - h) / s
    simp [mul_div_cancel₀, hs.ne', sub_sub_cancel]
  | hi hf hg x y =>
    rcases x, y with ⟨⟨x, rfl⟩, ⟨y, hy⟩⟩
    rcases le_total y x with h | h
    use x, max_eq_left <| (hg.anti h).trans_eq hy
    use y, (max_eq_right <| (hf.anti h).trans_eq hy.symm).trans hy
  | lo hf hg x y =>
    rcases x, y with ⟨⟨x, rfl⟩, ⟨y, hy⟩⟩
    rcases le_total x y with h | h
    use x, min_eq_left <| hy.ge.trans <| hg.anti h
    use y, (min_eq_right <| hy.le.trans <| hf.anti h).trans hy

lemma lipschitz : Span a f P → ∀ᶠ s in atTop, Monotone fun u => f u + s * u := by
  intro hf
  induction hf with
  | @atom b t _ =>
    filter_upwards [eventually_ge_atTop t] with s hs x y h
    linarith [mul_nonneg (sub_nonneg.mpr hs) <| sub_nonneg.mpr h]
  | hi _ _ x y =>
    filter_upwards [x, y] with s x y
    simpa only [Pi.sup_apply, max_add_add_right] using x.max y
  | lo _ _ x y =>
    filter_upwards [x, y] with s x y
    simpa only [Pi.inf_apply, min_add_add_right] using x.min y

variable [Bose]
lemma tap_le (hf : Span a f P) : Probe.tap (up a) ≤ P := by
  induction hf with
  | atom hs => exact tap_le_q hs.le
  | hi _ _ x _ => exact x.trans le_sup_left
  | lo _ _ x y => exact le_inf x y

lemma res (hf : Span a f P) (h : J ≤ I) : Span a f (P.res J) := by
  induction hf with
  | atom hs => simpa only [res_q hs.le h] using atom hs
  | hi _ _ x y => simpa only [Probe.res_sup _ _ h] using hi x y
  | lo _ _ x y => simpa only [Probe.res_inf _ _ h] using lo x y

omit [Bose] in
lemma adjust : Span a f P → (∀ r, f r = g r) → Span a g P := fun hf h => funext h ▸ hf
lemma shift (hf : Span a f P) (t : ℝ) : Span (a + t) (fun u => f u + t) (P.shift (up t)) := by
  induction hf with
  | atom hs => simpa [shift_q hs.le] using (atom hs).adjust fun u => add_sub_right_comm ..
  | hi _ _ x y => simpa [Probe.shift_sup] using (hi x y).adjust fun _ => max_add_add_right ..
  | lo _ _ x y => simpa [Probe.shift_inf] using (lo x y).adjust fun _ => min_add_add_right ..

lemma majorant (hf : Span a f P) (hh : a ≤ h) {u : ℝ} (hu : f u ≤ h) :
    ∀ᶠ s in atTop, P ≤ q L I S h (h + s * u) s := by
  induction hf with
  | hi _ _ x y =>
    obtain ⟨x', y'⟩ := max_le_iff.mp hu
    filter_upwards [x x', y y'] with s x y using sup_le x y
  | lo _ _ x y =>
    rcases min_le_iff.mp hu with h | h
    · exact (x h).mono fun _ x => inf_le_left.trans x
    · exact (y h).mono fun _ y => inf_le_right.trans y
  | @atom b t ht =>
    filter_upwards [eventually_ge_atTop t] with s hts
    have hs := ht.trans_le hts
    calc
      _ ≤ q L I S h b t := le_sup_left.trans_eq (q_floor ht.le hh)
      _ ≤ q L I S h (h + t * u) t := q_mono (sub_le_iff_le_add.mp hu) ht.le le_rfl
      _ ≤ q L I S h h 0 ⊔ q L I S h (h + s * u) s := by
        have he : (1 - t / s) * h + t / s * (h + s * u) = h + t * u := by grind
        have H := L.bose.query_interp (I := I) (S := S) (a := up h)
          (c := up h) (d := up (h + s * u)) le_rfl hs.le (⟨(div_pos ht hs).le,
              (div_le_one hs).mpr hts⟩)
        rw [← up_mul, ← up_mul, ← up_add, he, mul_zero, zero_add, div_mul_cancel₀ _ hs.ne'] at H
        exact H
      _ ≤ _ := by simpa only [q_eq_tap le_rfl le_rfl] using sup_le (tap_le_q hs.le) le_rfl


omit [Bose] in
lemma layer_mono {X Y : L.Screen I S} (h : P ≤ R) (hxy : X ≤ Y) :
    P.defect X - P.defect Y ≤ R.defect X - R.defect Y := by
  have e : ∀ Z, R.defect (P ⊔ Z) = R.defect Z - P.defect Z := fun Z => by simp only
      [Probe.defect, ← sup_assoc, sup_eq_left.mpr h, sub_sub_sub_cancel_right]
  have he : R.defect (P ⊔ Y) ≤ R.defect (P ⊔ X) := Probe.defect_mono le_rfl (sup_le_sup_left hxy _)
  grind

omit [Bose] in
lemma layer_pt {u r δ : ℝ} (hf : Antitone f) (hu : f u = h) (hs : 0 ≤ s) (hd : 0 ≤ δ) :
    max (line h (h + s * u) s r - h) 0 - max (line h (h + s * u) s r - (h + δ)) 0 ≤
      max (clip b f r - (h - δ)) 0 - max (clip b f r - h) 0 := by
  rcases le_total r⁻¹ u with hl | hr
  · have : h ≤ clip b f r := (hu.ge.trans (hf hl)).trans (le_max_right ..)
    grind
  · have : line h (h + s * u) s r = h :=
      max_eq_left (by simp_all [div_eq_mul_inv, sub_le_iff_le_add, add_le_add,
          mul_le_mul_of_nonneg_left])
    grind

/-- The upper estimate on capacity. At mesh `δ`, we lag the floor in
the comparison integral by `δ`; then the bound follows layer by layer
without Riemann sums. -/
lemma lag (hf : Span a f P) {δ : ℝ} (hd : 0 < δ) (hb : b ≤ a - δ) (hh : a ≤ h) :
    P.defect (Probe.tap (up h)) ≤ Asymptotic.const (U B) (cost (L.μShape I S 1) (clip b f) (fun _ =>
      h - δ)) := by
  obtain ⟨n, hn⟩ := Archimedean.arch (f 0 - h) hd
  induction n generalizing h with
  | zero =>
    rw [zero_smul, sub_nonpos] at hn
    simpa only [Probe.defect_eq_zero.mpr (show P ≤ Probe.tap (up h) from by
      obtain ⟨s, hs, hs'⟩ := ((eventually_ge_atTop 0).and (hf.majorant hh hn)).exists
      rwa [mul_zero, add_zero, q_eq_tap hs le_rfl] at hs')] using Asymptotic.const_nonneg.mpr
        (cost_nonneg (L.μShape I S 1))
  | succ n ih =>
    have hh' : h ≤ h + δ := le_add_of_nonneg_right hd.le
    specialize ih (hh.trans hh') (by simpa only
        [← sub_sub, sub_le_iff_le_add, ← succ_nsmul] using hn)
    rw [add_sub_cancel_right] at ih
    apply sub_le_sub_iff_right _ |>.mp
    apply le_trans _ (sub_le_sub_left ih _)
    obtain ⟨u, hu⟩ := hf.cross h
    obtain ⟨s, hs, hq⟩ := ((eventually_gt_atTop 0).and (hf.majorant hh hu.le)).exists
    apply (layer_mono hq (Probe.tap_mono (up_le hh'))).trans
    rw [defect_q_tap hs le_rfl, defect_q_tap hs hh', ← map_sub, ← map_sub, Asymptotic.const_le]
    have hb' : b ≤ h - δ := hb.trans (sub_le_sub_right hh _)
    have hr : Radial h (line h (h + s * u) s) := radial_line hs
    have h₁ := cost_int (L.μShape I S 1) hr (.const _)
    have h₂ := cost_int_of_le (L.μShape I S 1) hr (.const _) hh'
    have h₃ := cost_int_of_le (L.μShape I S 1) hf.radial (.const _) hb'
    have h₄ := cost_int_of_le (L.μShape I S 1) hf.radial (.const _)
        (hb'.trans (sub_le_self _ hd.le))
    simp only [cost, ← integral_sub h₁ h₂, ← integral_sub h₃ h₄]
    exact integral_le (L.μShape I S 1) (h₁.sub h₂) (h₃.sub h₄) fun _ _ =>
      layer_pt hf.anti hu hs.le hd.le

lemma cap_le (hf : Span a f P) :
    P.cap (up a) ≤ Asymptotic.const (U B) (cost (L.μShape I S 1) (clip a f) (fun _ => a)) := by
  obtain ⟨b, hb⟩ := exists_lt a
  have he : cost (L.μShape I S 1) (clip a f) (fun _ => a) =
      cost (L.μShape I S 1) (clip b f) (fun _ => a) := cost_congr _ fun _ _ => by grind [clip]
  rw [he, ← Probe.defect_tap_right hf.tap_le]
  have hl : Tendsto (fun δ => a - δ) (𝓝[>] (0 : ℝ)) (𝓝 a) := tendsto_nhdsWithin_of_tendsto_nhds
      <| by simpa using (@tendsto_id ℝ (𝓝 0)).const_sub a
  have hb' := hl.eventually (le_mem_nhds hb)
  refine le_const_of_tendsto (tendsto_cost _ hf.radial
    (hb'.mono fun δ hd => ⟨measurable_const, fun _ _ => hd⟩)
    (fun _ _ => (hl.const_sub _).max tendsto_const_nhds)) ?_

  exact (hb'.and self_mem_nhdsWithin).mono fun _ hd => hf.lag hd.2 hd.1 le_rfl

private lemma cap_step (hf : Span a f P) (hg : Span a g R)
    (hp : P.cap (up a) = Asymptotic.const (U B) (cost (L.μShape I S 1) (clip a f) (fun _ => a)))
    (hr : R.cap (up a) = Asymptotic.const (U B) (cost (L.μShape I S 1) (clip a g) (fun _ => a))) :
    (P ⊔ R).cap (up a) = Asymptotic.const (U B)
      (cost (L.μShape I S 1) (clip a (f ⊔ g)) (fun _ => a)) ∧
    (P ⊓ R).cap (up a) = Asymptotic.const (U B)
      (cost (L.μShape I S 1) (clip a (f ⊓ g)) (fun _ => a)) := by
  apply (add_eq_add_iff_eq_and_eq (hi hf hg).cap_le (lo hf hg).cap_le).mp
  rw [← map_add, clip_hi, clip_lo, cost_sup_add_inf _ hf.radial hg.radial, map_add, ← hp, ← hr]
  simp [sub_add_sub_comm, Probe.len_sup_add_len_inf, Probe.cap]

lemma cap (hf : Span a f P) : P.cap (up a) =
    Asymptotic.const _ (cost (L.μShape I S 1) (clip a f) (fun _ => a)) := by
  induction hf with
  | atom hs => exact cap_q hs
  | hi hf hg x y => exact cap_step hf hg x y |>.1
  | lo hf hg x y => exact cap_step hf hg x y |>.2

lemma defect (hf : Span a f P) (hg : Span a g R) :
    P.defect R = Asymptotic.const (U B) (cost (L.μShape I S 1) (clip a f) (clip a g)) := by
  rw [cost_eq_sub (L.μShape I S 1) hf.radial hg.radial, map_sub, ← clip_hi,
    ← (hi hf hg).cap, ← hg.cap]
  simp only [Probe.defect, Probe.cap, sub_sub_sub_cancel_right]

lemma pull_le (hf : Span a f P) (hh : a ≤ h) (hc : Score L c k) :
    ∃ R, Span h (fun u => f u - k * u) R ∧ P.pull (up h) (sc L S c) ≤ R := by
  induction hf with
  | atom hs =>
    rw [pull_sc_raise hh, pull_q hc hs.le, q_floor (add_nonneg hs.le hc.nonneg) hh]
    exact ⟨_, (atom <| add_pos_of_pos_of_nonneg hs hc.nonneg).adjust
      fun u => by rw [add_mul, sub_sub], le_rfl⟩
  | hi _ _ x y =>
    rcases x, y with ⟨⟨_, hx, hx'⟩, ⟨_, hy, hy'⟩⟩
    simpa only [Probe.pull_sup] using ⟨_,
        (hi hx hy).adjust fun _ => max_sub_sub_right .., sup_le_sup hx' hy'⟩
  | lo _ _ x y =>
    rcases x, y with ⟨⟨_, hx, hx'⟩, ⟨_, hy, hy'⟩⟩
    exact ⟨_, (lo hx hy).adjust fun _ => min_sub_sub_right .., le_inf
      ((Probe.pull_mono _ inf_le_left).trans hx') <| (Probe.pull_mono _ inf_le_right).trans hy'⟩

omit [Bose] in
/-- Comparing with a steep line through a crossing point.
At frequencies at or to the left of the crossing (in
inverse-frequency coordinates), both curves lie above the floor
after the bend, and the line dominates; to the right both lie below,
with ordering reversed. -/
lemma through {x r} : a ≤ h → 0 ≤ k → (Antitone fun u => f u - k * u) → f x - k * x = h →
    (Monotone fun u => f u + s * u) → b = f x + s * x → 0 < r → max (clip a (fun u => b - s
    * u) r - clip a f r) 0 =
      clip h (b - (s + k) * ·) r - h - (clip h (fun u => f u - k * u) r - h) := by
  intro hh hk ha hx hs hb hr
  simp only [clip]
  have h₀ := mul_nonneg hk <| inv_nonneg.mpr hr.le
  rcases le_total r⁻¹ x with hl | hl <;>
    have h₁ := ha hl <;> have h₂ := hs hl <;> grind

lemma pull (hf : Span a f P) (hh : a ≤ h) (hc : Score L c k) :
    Span h (fun u => f u - k * u) (P.pull (up h) (sc L S c)) := by
  obtain ⟨R, hg, hl⟩ := hf.pull_le hh hc
  suffices R.len ≤ (P.pull (up h) (sc L S c)).len by
    rwa [Probe.eq_of_len_le hl this]
  rcases hg.cross h, ((eventually_gt_atTop 0).and hf.lipschitz).exists with ⟨⟨x, hx⟩, ⟨s, hpos, hs⟩⟩
  let b := f x + s * x
  have hk := add_pos_of_pos_of_nonneg hpos hc.nonneg
  have hq' : Span h _ (q L I S h b (s + k)) := atom hk
  exact (sub_le_sub_iff_left (q L I S h b (s + k)).len).mp <|
      (Probe.len_sub_le_defect _ _).trans <| by
    have he : (q L I S a b s).pull (up h) (sc L S c) = q L I S h b (s + k) := by
      rw [pull_sc_raise hh, pull_q hc hpos.le, q_floor hk.le hh]
    exact he ▸ by
      apply (Probe.defect_pull_le _ _ _ _).trans_eq
      rw [he, (atom hpos).defect hf,
        show (q L I S h b (s + k)).len - R.len = (q L I S h b (s + k)).cap (up h) - R.cap
            (up h) from
          (sub_sub_sub_cancel_right ..).symm,
        hq'.cap, hg.cap, ← map_sub,
        cost_base _ (hq'.radial (h := h)), cost_base _ (hg.radial (h := h)),
        ← integral_sub (integrable_base (L.μShape I S 1) (hq'.radial (h := h)))
          (integrable_base (L.μShape I S 1) (hg.radial))]
      exact congrArg _ <| integral_congr _ fun _ => through hh hc.nonneg hg.anti hx hs rfl
end Span

/-- Clipped representation by a lattice expression. -/
def Rep (a : ℝ) (f : ℝ → ℝ) (P : L.Screen I S) : Prop :=
  ∃ e, Span a e P ∧ ∀ r, 0 < r → clip a e r = f r

namespace Rep
lemma congr (hf : Rep a f P) (h : ∀ r, 0 < r → f r = g r) : Rep a g P := by
  obtain ⟨e, he, he'⟩ := hf
  exact ⟨e, he, fun r hr => (he' r hr).trans (h r hr)⟩

lemma atom (hs : 0 < s) : Rep a (line a b s) (q L I S a b s) :=
  ⟨_, .atom hs, fun _ _ => congrFun (funext fun r => by rw [clip, line, bend, div_eq_mul_inv]) _⟩
lemma sup : Rep a f P → Rep a g R → Rep a (f ⊔ g) (P ⊔ R) :=
    fun ⟨_, he, he'⟩ ⟨_, hj, hj'⟩ => ⟨_, .hi he hj, fun r hr => by rw
    [clip_hi, Pi.sup_apply, Pi.sup_apply, he' r hr, hj' r hr]⟩

lemma inf : Rep a f P → Rep a g R → Rep a (f ⊓ g) (P ⊓ R) :=
    fun ⟨_, he, he'⟩ ⟨_, hj, hj'⟩ => ⟨_, .lo he hj, fun r hr => by rw
    [clip_lo, Pi.inf_apply, Pi.inf_apply, he' r hr, hj' r hr]⟩

variable [Bose]
section
variable (hf : Rep a f P) (hg : Rep a g R)
include hf hg
lemma defect :
    P.defect R = Asymptotic.const (U B) (cost (L.μShape I S 1) f g) := by
  rcases hf, hg with ⟨⟨_, he, he'⟩, ⟨_, hj, hj'⟩⟩
  rw [he.defect hj]
  exact congrArg _ <| cost_congr _ fun r hr => by rw [he' r hr, hj' r hr]

lemma le (h : ∀ r, 0 < r → f r ≤ g r) : P ≤ R := by
  rw [← Probe.defect_eq_zero, hf.defect hg, cost_of_le _ h, map_zero]
end

lemma res (hf : Rep a f P) (h : J ≤ I) : Rep a f (P.res J) := by
  obtain ⟨_, he, he'⟩ := hf
  exact ⟨_, he.res h, he'⟩

lemma shift (hf : Rep a f P) t : Rep (a + t) (fun r => f r + t) <| P.shift <| up t := by
  obtain ⟨_, he, he'⟩ := hf
  exact ⟨_, he.shift t, fun r hr => by dsimp ; exact he' r hr ▸ max_add_add_right ..⟩

lemma pull (hf : Rep a f P) (hh : a ≤ h) (hc : Score L c k) :
    Rep h (bend h k f) (P.pull (up h) (sc L S c)) := by
  obtain ⟨_, he, he'⟩ := hf
  refine ⟨_, he.pull hh hc, fun r hr => ?_⟩
  rw [bend, ← he' r hr, clip, clip, ← max_sub_sub_right, ← max_assoc,
    max_eq_left ((sub_le_self _ (div_nonneg hc.nonneg hr.le)).trans hh), div_eq_mul_inv]

lemma raise (hf : Rep a f P) (hh : a ≤ h) :
    Rep h (fun r => max h (f r)) (P ⊔ Probe.tap (up h)) := by
  simpa [← pull_one] using (hf.pull hh score_one).congr (by simp [bend])
end Rep
end OAI.NumberTheory.Beal.LocalModel.G
