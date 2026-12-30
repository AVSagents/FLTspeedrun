module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Beal.Profile.ProductUnary
public import OAI.NumberTheory.ABC.Witt.Shape
public import OAI.NumberTheory.Beal.ProbeCalculus.Push

public noncomputable section

namespace OAI.NumberTheory.Beal.LocalModel.H
open Cone Profile ProbeCalculus G Filter MeasureTheory OAI.NumberTheory.ABC.Witt
variable {B : Type} [Field B] [CharZero B] {p : Nat.Primes} {L : LocalModel B p}
variable {I : Sector} {a d : ℝ} {f : ℝ → ℝ} [Bose] {Ω : World L.series}


omit [Bose] in
@[expose] def Low (a d : ℝ) (f : ℝ → ℝ) := ∀ r, 0 < r → r * (f r - a) ≤ d
lemma has_low_congr (hf : Radial a f) {c} (hc : Score L c d) (he : Low a d f)
    {x y} (hx : Ω.Has (L.raster I Shape.id a f) x)
      (hy : Ω.Has (Probe.tap (up a) : L.Screen I Shape.id) y) (hd : ∀ᶠ i in U B, ∀ w,
        L.red i c ∣ y i w - x i w) :
    Ω.Has (L.raster I Shape.id a f) y := by
  rw [← sub_add_cancel y x]
  apply World.Has.add _ hx
  apply (World.has_pull.mp
    <| ((hy.sub <| hx.mono <| tap_le_raster hf).post_tap _).mono <| raster_pull hf le_rfl hc ▸
      raster_le_tap (radial_bend hf le_rfl hc.nonneg)
      fun _ hr => max_le le_rfl <| sub_le_comm.mpr <| (le_div_iff₀' hr).mpr <| he _ hr).2.congr
  exact hd.mono fun _ hi => funext fun w => Function.invFun_eq <| (hi w).imp fun _ h => h.symm

/-! ### Truncation lifts -/

variable {m n : ℕ}
local instance : Fact (Nat.Prime p) := ⟨p.prop⟩


lemma raster_pull_final (hf : Radial a f) :
    (L.raster I (W.shape p <| n + 1) a f).pull (up a) (fun _ => W.final) =
      L.raster I .id a fun r => f <| ((p : ℝ) ^ n)⁻¹ * r := by
  have hp := p.prop.pos
  simpa using
    raster_pull_unary (by positivity) one_pos hf _
      <| W.reflects_final p n

lemma raster_push_trunc_succ (hf : Radial a f) :
    (L.raster I (W.shape p (n + 1)) a f).push (fun _ => (W.trunc n.le_succ).toAddMonoidHom) =
      L.raster I (W.shape p n) a f := by
  refine Probe.push_eq_of_exact (fun _ => W.final)
    (fun _ => W.trunc_surjective _) (fun _ => W.exact_final) (tap_le_raster hf) ?_ ?_
  · simpa only [Nat.cast_one, div_one, one_mul] using
      raster_pull_unary_le (L := L) (I := I) one_pos one_pos hf (W.trunc_op p n.le_succ)
  have hp : 0 < p.val := p.prop.pos
  have ht : 0 < ((p : ℝ) ^ n)⁻¹ := by positivity
  rw [raster_pull_final hf, raster_cap hf, raster_cap hf, raster_cap (hf.dilate ht),
      (show L.μShape .. =
    L.μShape I (W.shape p n) 1 + L.μShape I .id (1 / (p ^ n : ℕ)) from by
    change Measure.sum _ =
      Measure.sum _ + _
    simp [Measure.sum_fintype, Fin.sum_univ_castSucc]),
    integral_add_measure (integrable_base _ hf) (integrable_base _ hf),
    Nat.cast_pow, one_div, map_add, μShape_id, μShape_id, ← one_mul (((p : ℝ) ^ n)⁻¹),
    L.bose.μ_mul I 1 ht, one_mul, integral_map (by fun_prop)]
  exact (hf.measurable.sub measurable_const).aestronglyMeasurable

lemma has_base_lift n (hf : Radial a f) {x} (hx : Ω.Has (L.raster I .id a f) x) :
    ∃ y, Ω.Has (L.raster I (W.shape p <| n + 1) a f) y ∧ (fun j ω => W.base <| y j ω) = x := by
  induction n with
  | zero =>
    have hh : Ω.Has ((L.raster I (W.shape p 1) a f).pull (up a) (fun _ => W.final)) x := by
      simpa only [raster_pull_final hf, pow_zero, inv_one, one_mul] using hx
    exact ⟨_, (World.has_pull.mp hh).2, rfl⟩
  | succ n ih =>
    obtain ⟨z, hz, rfl⟩ := ih
    rw [← raster_push_trunc_succ hf, World.has_push (fun _ => W.trunc_surjective _)] at hz
    obtain ⟨y, hy, rfl⟩ := hz
    exact ⟨y, hy, rfl⟩

theorem has_raster_frob (hf : Radial a f) (he : Low a (-Real.log (L.av p.val)) f)
    (q : ℕ) (hq : ∃ n : ℕ, q = p.val ^ n)
    {x} (hx : Ω.Has (L.raster I .id a (fun r => f (q * r))) x) :
    Ω.Has (L.raster I Shape.id a f) (fun i w => x i w ^ q) := by
  obtain ⟨n, rfl⟩ := hq
  have ht : 0 < ((p ^ n : ℕ) : ℝ) := by exact_mod_cast pow_pos p.prop.pos n
  obtain ⟨y, hy, rfl⟩ := has_base_lift n (hf.dilate ht) hx
  have hp : Score L p.val (-Real.log (L.av p.val)) :=
    ⟨natCast_mem _ _, by rw [neg_neg, Real.exp_log L.av_p_pos]⟩
  have h := raster_pull_unary_le (L := L) (I := I) one_pos
    (pow_pos p.prop.pos n) hf (W.ghost_op p n)
  simp only [Nat.cast_one, div_one] at h
  refine has_low_congr hf hp he (World.has_pull.mp (hy.mono h)).2
    ((hx.mono (tap_le_raster (hf.dilate ht))).post_tap _) ?_
  simpa [red_natCast] using Eventually.of_forall fun _ _ => W.ghost_dvd _
end OAI.NumberTheory.Beal.LocalModel.H

namespace OAI.NumberTheory.Beal.LocalModel.Saturation
open Cone Profile ProbeCalculus G H Filter Set MeasureTheory
open scoped Topology
variable {B : Type} [Field B] [CharZero B] {p : Nat.Primes}
variable {L : LocalModel B p} {F : Type} [Finite F] {q : ℕ}
structure Labels (L : LocalModel B p) (q : ℕ) (l : F → B) : Prop where
  mem : ∀ x, l x ∈ L.O
  fixed : ∀ x, L.av (l x ^ q - l x) < 1
  sep : ∀ x y, x ≠ y → L.av (l x - l y) = 1

variable {l : F → B}
@[expose] def code (L : LocalModel B p) (l : F → B) i x := L.red i <| l x
lemma Labels.sep_code (hl : Labels L q l) :
    ∀ᶠ i in U B, Pairwise (fun x y => L.av (L.lift i (code L l i x) - L.lift i (code L l i y)) =
      1) := by
  filter_upwards [eventually_all.mpr fun x => L.eventually_mem_S (hl.mem x)] with i hi x y hxy
  let u := L.lift i (code L l i x) - L.lift i (code L l i y)
  let v := l x - l y
  have hu : L.av (u - v) < 1 := by
    apply lt_of_le_of_lt _ (L.threshold_lt i)
    apply (L.red_eq_iff ((L.S i).sub_mem (L.lift_mem _) (L.lift_mem _))
      ((L.S i).sub_mem (hi x) (hi y))).mp
    rw [L.red_sub (L.lift_mem _) (L.lift_mem _), L.red_sub (hi x) (hi y), red_lift, red_lift]
    rfl
  have hv : L.av v = 1 := hl.sep x y hxy
  simpa only [sub_add_cancel, max_eq_right hu.le, hv]
    using L.ultra.add_eq_max_of_ne L.av.map_neg (hu.trans_eq hv.symm).ne

lemma Labels.inj (hl : Labels L q l) : ∀ᶠ i in U B, Function.Injective (code L l i) := by
  filter_upwards [hl.sep_code] with i hi x y h
  by_contra hn
  simpa [h] using hi hn

/-- Positive score sufficient for label errors as well as Witt ghost errors. -/
structure Margin (L : LocalModel B p) (q : ℕ) (l : F → B) (k : ℝ) : Prop where
  pos : 0 < k
  low : k ≤ -Real.log (L.av p.val)
  dvd : ∃ c, Score L c k ∧
    (∀ᶠ i in U B, ∀ x (n : ℕ), L.red i c ∣ code L l i x - code L l i x ^ (q ^ n))


variable [Bose] {I : Sector} {k A D a b t : ℝ} {s : Set ℝ}
@[expose] def Cover (q : ℕ) (s : Set ℝ) (A : ℝ) : Prop := ∀ r, A ≤ r → ∃ n : ℕ, r / (q : ℝ) ^ n ∈ s
omit [Bose] in
lemma radial (hs : IsBand s) : Radial a (rise a b s) := (hs.window_rise a b).toRadial


variable [Nonempty F]
variable (L I F) in
/-- The read of the identity at level `t`. -/
abbrev tapRead (t : ℝ) : Read L.series (fun _ => Env.atom I F) := Read.tap (up t) (fun _ => id)

variable (L I) in
/-- The read of the profile that rises to `t` on `s`, along the labels `l`. -/
abbrev riseRead (l : F → B) (t : ℝ) (s : Set ℝ) : Read L.series (fun _ => Env.atom I F) :=
  Probe.read (L.raster I Shape.id 0 (rise 0 t s)) (code L l)

lemma step (hl : Labels L q l) (hq : ∃ m : ℕ, q = p.val ^ m) (hk : Margin L q l k)
    (hs : IsBand s) (hA : 0 < A) (h : Cover q s A) (hD : 0 < D)
    (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ t) (hd : D * (b - a) ≤ k) :
    (tapRead L F I b).UB (tapRead L F I a ⊔ riseRead L I l t s)
      (Asymptotic.const (U B) (((((Nat.card F : ℝ) - 1) * A) + (L.μShape I Shape.id 1).real (Ici D))
        * (b - a))) := by
  have hr := mul_pos (sub_pos.mpr hab) hA
  have hv : (tapRead L F I b).UB ((L.raster I Shape.id a (line a b ((b - a) * A))).read (code L l))
      (Asymptotic.const (U B) ((((Nat.card F : ℝ) - 1) * A) * (b - a))) := by
    rw [mul_right_comm _ A, mul_assoc, raster_line hr]
    exact L.bose.ub_tap_read_ask (Eventually.of_forall fun _ => Env.typed_atom) hl.sep_code hr.le
  have hw : ∀ᶠ i in U B, (Env.atom I F).Typed I (code L l i) :=
    Eventually.of_forall fun _ => Env.typed_atom
  have prop : (L.raster I Shape.id a (rise a b (Icc A D))).read (code L l) ≤ tapRead L F I a ⊔
      riseRead L I l t s := by
    have hf : Radial 0 (rise 0 t s) := radial hs
    rw [Read.le_iff]
    intro W x
    rw [World.sees_sup, World.sees_tap, World.sees_read hw, World.sees_read hw]
    rintro ⟨⟨hy, ht⟩, _, hx⟩
    have hle : L.raster I Shape.id a (rise a b s) ≤ L.raster I Shape.id 0 (rise 0 t s) ⊔
        Probe.tap (up a) := by
      rw [raster_raise hf ha]
      refine raster_mono (radial hs) (hf.raise ha) fun r hr => ?_
      grind [rise]
    exact ⟨hy, by
      refine World.has_of_approx ((World.has_sup.mpr ⟨hx, World.has_tap.mpr ⟨hx.typed, ht.map
          (code L l)⟩⟩).mono hle).typed fun ε hε => ?_
      let p₀ j := W.Has (L.raster I Shape.id a j) (fun i w => code L l i (x i w))
      have hD := isBand_Icc hA D
      suffices ∃ j, Radial a j ∧ p₀ j ∧
          cost (L.μShape I .id 1) (rise a b (Icc A D)) j ≤ ε by
        obtain ⟨j, hj, hj', hc⟩ := this
        exact ⟨_, hj', by rwa [raster_defect (radial hD) hj, Asymptotic.const_le]⟩
      obtain ⟨m, hm⟩ := hq
      let s' (n : ℕ) := Icc A D ∩ ((fun r => r / (q : ℝ) ^ n) ⁻¹' s)
      obtain ⟨c, hc, hdiv⟩ := hk.dvd
      refine approx_of_countable _ (radial hD) p₀ ?_ (fun n => rise a b (s' n)) ?_ ?_ hε
      · intro _ _ hf hg pf pg
        simpa only [p₀, ← raster_sup hf hg, World.has_sup] using ⟨pf, pg⟩
      · intro n
        have hs' : IsBand (s' n) :=
          hD.subset inter_subset_left (hD.measurable.inter (hs.measurable.preimage (by fun_prop)))
        have hf : Radial a (rise a b (s' n)) := radial hs'
        have he : Low a k (rise a b (s' n)) := by
          intro r hr
          by_cases hr : r ∈ s' n
          · simpa only [rise_of_mem _ _ hr, max_eq_right hab.le] using
              (mul_le_mul_of_nonneg_right hr.1.2
              (sub_nonneg.mpr hab.le)).trans hd
          · simpa only [rise_of_notMem _ _ hr, sub_self, mul_zero] using hk.pos.le
        refine ⟨hf, has_low_congr hf hc he
          (has_raster_frob hf (fun r hr => (he r hr).trans hk.low) (q ^ n)
           ⟨m * n, by rw [pow_mul, hm]⟩ (((World.has_sup.mpr ⟨hx, World.has_tap.mpr ⟨hx.typed,
               ht.map (code L l)⟩⟩).mono hle).mono ?_))
          (((World.has_sup.mpr ⟨hx, World.has_tap.mpr ⟨hx.typed, ht.map
              (code L l)⟩⟩).mono hle).mono (tap_le_raster (radial hs)))
          (hdiv.mono fun _ hi w => hi _ _)⟩
        rw [Nat.cast_pow]
        have hqn : 0 < (q : ℝ) ^ n := by
          rw [hm]
          exact_mod_cast pow_pos (pow_pos p.prop.pos m) n
        refine raster_mono (hf.dilate hqn) (radial hs) fun r hr => ?_
        by_cases h : (q : ℝ) ^ n * r ∈ s' n
        · have hm : r ∈ s := by simpa only [mem_preimage, mul_div_cancel_left₀ _ hqn.ne'] using h.2
          rw [rise_of_mem _ _ h, rise_of_mem _ _ hm]
        · simpa only [rise_of_notMem _ _ h] using (radial hs).le hr
      · intro r _ t hat ht
        have hr : r ∈ Icc A D := by
          by_contra hn
          rw [rise_of_notMem _ _ hn] at ht
          exact hat.not_gt ht
        obtain ⟨n, hn⟩ := h r hr.1
        rw [rise_of_mem _ _ hr] at ht
        exact ⟨n, ht.le.trans_eq (rise_of_mem _ _ (show r ∈ s' n from ⟨hr, hn⟩)).symm⟩⟩
  rw [add_mul, map_add]
  refine hv.trans (((Probe.read_ub hw _ _).mono le_rfl prop).weaken ?_)
  simpa only [raster_defect (radial_line hr) (radial
      (isBand_Icc hA _)), Asymptotic.const_le] using by
        have hs := mul_pos (sub_pos.mpr hab) hA
        have hg : Radial a (rise a b (Ici D)) :=
          radial_rise _ _ measurableSet_Ici
            (((gt_mem_nhds hD).filter_mono nhdsWithin_le_nhds).mono fun _ h => not_le.mpr h)
        rw [← max_eq_right hab.le, ← integral_rise measurableSet_Ici, max_eq_right hab.le]
        refine integral_le (L.μShape I Shape.id 1) (cost_int (L.μShape I Shape.id 1)
            (radial_line hs) (radial (isBand_Icc hA _)))
            (integrable_base (L.μShape I Shape.id 1) hg) fun r hr => ?_
        have h₁ := div_nonneg hs.le hr.le
        have h₂ (h : r ≤ A) : b - a ≤ (b - a) * A / r :=
          (le_div_iff₀ hr).mpr (mul_le_mul_of_nonneg_left h (sub_nonneg.mpr hab.le))
        simp only [line, bend, rise, mem_Icc, mem_Ici]
        grind

omit [Bose] in
lemma tap_nonpos (ha : a ≤ 0) r :
    tapRead L F I a ≤ r := by
  simpa only [Read.le_iff] using fun W x hx => World.sees_tap.mpr ⟨hx.assigns,
      hx.assigns.zero.cool (by simpa)⟩


theorem bound (hl : Labels L q l) (hq : ∃ m : ℕ, q = p.val ^ m)
    (hs : IsBand s) (hA : 0 < A) (h : Cover q s A) :
      (tapRead L F I t).UB (riseRead L I l t s)
        (Asymptotic.const (U B) ((((Nat.card F : ℝ) - 1) * A) * max 0 t)) := by
  rcases le_or_gt t 0 with ht | ht
  · simpa [max_eq_left ht, mul_zero, map_zero] using Read.ub_zero (tap_nonpos ht _)
  rw [max_eq_right ht.le]
  obtain ⟨k, hk⟩ : ∃ k, Margin L q l k
  have ht : Tendsto (fun k : ℝ => Real.exp (-k)) (𝓝[>] 0) (𝓝 1) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds
    simpa using (show Continuous (fun k => Real.exp (-k)) by fun_prop).tendsto 0
  have ha : ∀ᶠ k in 𝓝[>] (0 : ℝ), ∀ x, L.av (l x ^ q - l x) < Real.exp (-k) :=
    eventually_all.mpr fun x => ht.eventually (lt_mem_nhds (hl.fixed x))
  obtain ⟨k, hk, hlow, ha⟩ :=
    ((show ∀ᶠ k in 𝓝[>] (0 : ℝ), 0 < k from self_mem_nhdsWithin).and
      ((eventually_le_nhds (neg_pos.mpr (Real.log_neg L.av_p_pos L.av_p_lt))).filter_mono
          nhdsWithin_le_nhds |>.and ha)).exists
  obtain ⟨c, hc⟩ := exists_score L hk
  refine ⟨k, hk, hlow, c, hc, eventually_all.mpr fun x => ?_⟩
  let y := (l x ^ q - l x) / c
  have hy : y ∈ L.O := by
    apply L.mem_O_of_lt
    rw [show y = _ from rfl, map_div₀, hc.av]
    exact (div_lt_one (Real.exp_pos _)).mpr (ha x)
  have hc0 : c ≠ 0 := fun h => (Real.exp_pos (-k)).ne (by rw [← hc.av, h, map_zero])
  filter_upwards [L.eventually_mem_S hy, L.eventually_mem_S hc.mem, L.eventually_mem_S (hl.mem x)]
    with i hy hc hx n
  have h : L.red i c ∣ code L l i x - code L l i x ^ q := by
    rw [← dvd_neg, neg_sub]
    refine ⟨L.red i y, ?_⟩
    rw [code, ← L.red_pow hx, ← L.red_sub ((L.S i).pow_mem hx _) hx,
      ← L.red_mul hc hy, show y = _ from rfl, mul_div_cancel₀ _ hc0]
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, pow_mul, ← sub_add_sub_cancel _ (code L l i x ^ q)]
    exact dvd_add h (dvd_trans ih (sub_dvd_pow_sub_pow ..))
  refine Read.ub_of_approx fun ε hε => ?_
  have htend : Tendsto (fun D => Measure.real (L.μShape I Shape.id 1) (Ici D)) atTop (𝓝 0) := by
    have hm := tendsto_measure_iInter_atTop (fun _ => measurableSet_Ici.nullMeasurableSet)
      (fun _ _ => Ici_subset_Ici.mpr)
      ⟨1, (Spectrum.tail (μ := L.μShape I Shape.id 1) _ one_pos).ne⟩
    have e : (⋂ x : ℝ, Ici x) = ∅ := by ext; simp [exists_gt]
    rw [e, measure_empty] at hm
    simpa only [ENNReal.toReal_zero] using!
      (ENNReal.tendsto_toReal (by simp : (0 : ENNReal) ≠ ⊤)).comp hm
  obtain ⟨D, hD, hD'⟩ := ((eventually_gt_atTop 0).and
    (htend.eventually (ge_mem_nhds (div_pos hε ht)))).exists
  refine (show (tapRead L F I t).UB (riseRead L I l t s)
    (Asymptotic.const (U B) (((((Nat.card F : ℝ) - 1) * A) + (L.μShape I Shape.id 1).real
      (Ici D)) * t)) from by
    obtain ⟨n, hn⟩ := exists_lt_nsmul hk.pos (D * t)
    rw [nsmul_eq_mul] at hn
    have hn0 : (0 : ℝ) < n := pos_of_mul_pos_left ((mul_pos hD ht).trans hn) hk.pos.le
    let z := t / n
    have hz : 0 < z := div_pos ht hn0
    have hz' : D * z ≤ k := by
      rw [show z = _ from rfl, ← mul_div_assoc]
      exact (div_le_iff₀' hn0).mpr hn.le
    have e : n * z = t := mul_div_cancel₀ _ hn0.ne'
    suffices ∀ m : ℕ, m * z ≤ t → (tapRead L F I (m * z)).UB (riseRead L I l t s)
        (Asymptotic.const (U B) (((((Nat.card F : ℝ) - 1) * A) + (L.μShape I Shape.id 1).real
            (Ici D))
          * (m * z))) by
      simpa only [e] using this n e.le
    intro m
    induction m with
    | zero =>
      simp [Nat.cast_zero, zero_mul, mul_zero, map_zero, Read.ub_zero, tap_nonpos]
    | succ m ih =>
      intro hb
      have hab : m * z < (m + 1 : ℕ) * z := by simp_all
      have hi := (ih (hab.le.trans hb)).sup_right (riseRead L I l t s)
      rw [sup_idem] at hi
      refine ((step hl hq hk hs hA h hD (by positivity) hab hb ?_).trans hi).weaken ?_
      · simpa [add_mul] using hz'
      · rw [← map_add, ← mul_add, sub_add_cancel]).weaken ?_
  simpa only [← map_add, Asymptotic.const_le, add_mul] using add_le_add le_rfl
      ((le_div_iff₀ ht).mp hD')
end OAI.NumberTheory.Beal.LocalModel.Saturation
