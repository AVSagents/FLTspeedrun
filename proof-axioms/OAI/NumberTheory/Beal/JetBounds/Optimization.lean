module -- Revised for ShortFLT7, adapted from OpenAI.

public import OAI.NumberTheory.Beal.Spectral.Basic
public import OAI.NumberTheory.Beal.JetBounds.Aligned

@[expose] public noncomputable section

namespace OAI.NumberTheory.Beal.Jets

open Filter MeasureTheory Spectral Profile

section

variable {p : Nat.Primes} {I D : Band} {m : ℕ} {r : ℝ}

/-- Frequency shift factor. -/
def factor (p : Nat.Primes) (m : ℕ) : ℝ := p.val ^ m

theorem factor_pos (p : Nat.Primes) (m : ℕ) : 0 < factor p m := by
  exact pow_pos (zero_lt_one.trans (prime_gt p)) _

def tile (p : Nat.Primes) (D : Band) (m : ℕ) : Band := D.scale (factor p m) (factor_pos p m)

def base (p : Nat.Primes) (I : Band) : Band := Strip.period p I.lo I.pos

structure Fold (p : Nat.Primes) (I : Band) where
  parts : Finset Band
  sub : ∀ D ∈ parts, D ≤ base p I
  cover : ∀ r ∈ base p I, ∃ D ∈ parts, r ∈ D
  disjoint : (parts : Set Band).PairwiseDisjoint (fun D => (D : Set ℝ))
  shifts : Band → Finset ℕ
  iff_mem : ∀ D ∈ parts, ∀ r ∈ D, ∀ m, factor p m * r ∈ I ↔ m ∈ shifts D

namespace Fold

private theorem project (p : Nat.Primes) (hr : I.lo ≤ r) :
    ∃ m, r / factor p m ∈ base p I := by
  obtain ⟨m, h, h'⟩ := exists_nat_pow_near ((one_le_div I.pos).mpr hr) (prime_gt p)
  rw [le_div_iff₀ I.pos] at h
  rw [div_lt_iff₀ I.pos, pow_succ, mul_assoc] at h'
  exact ⟨m, (le_div_iff₀' (factor_pos ..)).mpr h, (div_lt_iff₀' (factor_pos ..)).mpr h'⟩

private theorem ordered {n : ℕ} {s : ℝ} (hr : r ∈ base p I) (hs : s ∈ base p I)
    (h : m < n) : factor p m * r < factor p n * s := by
  refine (mul_lt_mul_of_pos_left hr.2 (factor_pos ..)).trans_le ?_
  change (p.val : ℝ)^m * (p.val * I.lo) ≤ _
  rw [← mul_assoc, ← pow_succ]
  exact mul_le_mul (pow_le_pow_right₀ (prime_gt p).le h) hs.1 I.pos.le (factor_pos ..).le

-- Project the upper endpoint into the base period. The last shift covers
-- exactly the part of the period strictly below that endpoint.
theorem exists_fold (p : Nat.Primes) (I : Band) : Nonempty (Fold p I) := by
  classical
  obtain ⟨n, hc⟩ := project p I.lt.le
  let c := I.hi / factor p n
  have h : factor p n * c = I.hi := mul_div_cancel₀ _ (factor_pos ..).ne'
  have hit {r} (hr : r ∈ base p I) (m) :
      factor p m * r ∈ I ↔ m < n ∨ (m = n ∧ r < c) := by
    have lo : I.lo ≤ factor p m * r :=
      hr.1.trans (le_mul_of_one_le_left ((base p I).mem_pos hr).le (one_le_pow₀ (prime_gt p).le))
    rw [Band.mem_iff, and_iff_right lo, ← h]
    rcases lt_trichotomy m n with hl | rfl | hg
    · exact iff_of_true (ordered hr hc hl) (.inl hl)
    · simp [mul_lt_mul_iff_right₀ (factor_pos p m)]
    · exact iff_of_false (ordered hc hr hg).not_gt (by omega)
  have upper {D : Band} (sub : D ≤ base p I) (le : c ≤ D.lo) (r) (hr : r ∈ D) (m) :
      factor p m * r ∈ I ↔ m ∈ Finset.range n := by
    simp [hit (sub hr), (le.trans hr.1).not_gt]
  rcases hc.1.eq_or_lt with h' | h'
  · exact ⟨⟨{base p I}, by simp, fun _ hr => ⟨_, by simp, hr⟩, by simp, fun _ => Finset.range n,
      by simpa only [Finset.mem_singleton, forall_eq] using upper le_rfl h'.ge⟩⟩
  let A : Band := ⟨I.lo, c, I.pos, h'⟩
  let B : Band := ⟨c, _, I.pos.trans h', hc.2⟩
  have ha : A ≤ base p I := Band.le_iff.mpr ⟨le_rfl, hc.2.le⟩
  have hb : B ≤ base p I := Band.le_iff.mpr ⟨h'.le, le_rfl⟩
  have dis : Disjoint (A : Set ℝ) (B : Set ℝ) :=
    Set.disjoint_left.mpr fun _ x y => x.2.not_ge y.1
  have ne : B ≠ A := fun e => h'.ne' (congrArg Band.lo e)
  refine ⟨⟨{A, B}, by simp [ha, hb], ?_, by simp [Set.pairwiseDisjoint_insert, dis],
    (fun D => if D = A then Finset.range (n+1) else Finset.range n), ?_⟩⟩
  · intro r hr
    rcases lt_or_ge r c with h | h
    · exact ⟨A, by simp, hr.1, h⟩
    · exact ⟨B, by simp, h, hr.2⟩
  · simp only [Finset.forall_mem_insert, Finset.mem_singleton, forall_eq, ite_true, ite_eq_right ne]
    refine ⟨fun _ hr m => ?_, upper hb le_rfl⟩
    rw [hit (ha hr), and_iff_left (show _ < c from hr.2), Finset.mem_range]
    omega

variable (F : Fold p I)

theorem tile_le (hd : D ∈ F.parts) (hm : m ∈ F.shifts D) :
    tile p D m ≤ I := by
  intro r hr
  change r ∈ tile p D m at hr
  rw [tile, Band.mem_scale] at hr
  have := (F.iff_mem D hd _ hr m).mpr hm
  rwa [mul_div_cancel₀ _ (factor_pos ..).ne'] at this

theorem tile_cover (hr : r ∈ I) :
    ∃ D ∈ F.parts, ∃ m ∈ F.shifts D, r ∈ tile p D m := by
  obtain ⟨m, he⟩ := project p (I := I) hr.1
  obtain ⟨D, hd, hx⟩ := F.cover _ he
  refine ⟨D, hd, m, (F.iff_mem D hd _ hx m).mp ?_, (Band.mem_scale ..).mpr hx⟩
  rwa [mul_div_cancel₀ _ (factor_pos ..).ne']

theorem tile_unique {E : Band} {n : ℕ} (hd : D ∈ F.parts) (he : E ∈ F.parts)
    (h : r ∈ tile p D m) (k : r ∈ tile p E n) : D = E ∧ m = n := by
  rw [tile, Band.mem_scale] at h k
  have aux {m n} (x : r / factor p m ∈ base p I) (y : r / factor p n ∈ base p I) :
      n ≤ m := by
    by_contra! hl
    have := ordered x y hl
    simp only [mul_div_cancel₀ _ (factor_pos ..).ne', lt_self_iff_false] at this
  have x := F.sub D hd h
  have y := F.sub E he k
  obtain rfl := (aux y x).antisymm (aux x y)
  exact ⟨by_contra fun hn => Set.disjoint_left.mp (F.disjoint hd he hn) h k, rfl⟩

theorem sum_integral {f : ℝ → ℝ} (h : ∀ D : Band, IntegrableOn f D logHaar) :
    ∑ D ∈ F.parts, ∑ m ∈ F.shifts D, ∫ r in tile p D m, f r ∂logHaar =
      ∫ r in I, f r ∂logHaar := by
  have e : (I : Set ℝ) = ⋃ i ∈ F.parts.sigma F.shifts, (tile p i.1 i.2 : Set ℝ) := by
    ext r
    rw [Set.mem_iUnion₂]
    constructor
    · intro hr
      obtain ⟨D, hd, m, hm, hx⟩ := F.tile_cover hr
      exact ⟨⟨D, m⟩, Finset.mem_sigma.mpr ⟨hd, hm⟩, hx⟩
    · rintro ⟨i, hi, hx⟩
      obtain ⟨hd, hm⟩ := Finset.mem_sigma.mp hi
      exact F.tile_le hd hm hx
  rw [Finset.sum_sigma', e, integral_biUnion_finset _ (fun _ _ => Band.measurableSet _) ?_
      (fun _ _ => h _)]
  rintro ⟨D, m⟩ hi ⟨E, n⟩ hj hn
  refine Set.disjoint_left.mpr fun r x y => hn ?_
  have he : D = E ∧ m = n :=
    F.tile_unique (Finset.mem_sigma.mp hi).1 (Finset.mem_sigma.mp hj).1 x y
  rw [he.1, he.2]

theorem sum_len :
    ∑ D ∈ F.parts, ∑ m ∈ F.shifts D, (tile p D m).len = I.len := by
  simpa only [setIntegral_const, Band.logHaar_real, smul_eq_mul, mul_one] using
    F.sum_integral (f := fun _ => 1) (fun D => integrableOn_const D.logHaar_lt_top.ne)

theorem sum_len' :
    ∑ D ∈ F.parts, (F.shifts D).card * D.len = I.len := by
  simpa [tile] using F.sum_len

theorem sum_width :
    ∑ D ∈ F.parts, ∑ m ∈ F.shifts D, (tile p D m).width = I.width := by
  simpa only [Band.integral_inv] using F.sum_integral Band.integrable_inv

end Fold

def density (f : Flag) (u : ℝ) : ℝ :=
  min f.w (min (2 * f.c / u - f.w) (f.d / u))

theorem density_integrable (f : Flag) (D : Band) : IntegrableOn (density f) D logHaar := by
  have c (x : ℝ) : IntegrableOn (fun _ => x) D logHaar :=
    integrableOn_const D.logHaar_lt_top.ne
  unfold density
  simp only [div_eq_mul_inv]
  exact (c _).inf (((D.integrable_inv.const_mul _).sub (c _)).inf (D.integrable_inv.const_mul _))

theorem Fold.sum_psi (F : Fold p I) (f : Flag) :
    ∑ D ∈ F.parts, ∑ m ∈ F.shifts D, f.psi (tile p D m) = f.psi I :=
  F.sum_integral (density_integrable f)

theorem psi_scale (f : Flag) (D : Band) {q : ℝ} (hq : 0 < q) :
    f.psi (D.scale q hq) = ∫ r in D, density f (q*r) ∂logHaar := by
  change (∫ r in D.scale q hq, density f r ∂logHaar) = _
  conv_lhs => rw [← (logHaar_mul hq).map_eq, (mul_me hq).setIntegral_map]
  rw [show (fun r => q * r) ⁻¹' (D.scale q hq : Set ℝ) = D
    from Set.ext fun _ => D.mul_mem_scale ..]

end

variable {p : Nat.Primes} {D : Band}

structure Design (b : Budget p) (D : Band) (m : ℕ) (f : Flag) (A U Z H B : ℝ) where
  /-- Hot profile. -/
  g : Strip b
  h₁ : Strip b
  h₂ : Strip b
  /-- Extra profile on β. -/
  extra : Strip b
  /-- Its free part. -/
  free : Strip b
  high : g.High D H
  target : Strip.rect b D U ≤ g.tilt (2*Z / factor p m)
  order : h₂ ≤ h₁
  shorter : h₁ ≤ g.tilt B
  free_le : free ≤ extra
  cold : free.Ceil (A - f.w/2)
  alpha : (h₁.tilt (Z / factor p m)).Ceil (A + f.w/2)
  beta₁ : h₁.tilt ((Z+f.c) / factor p m) ≤ extra
  beta₂ : (h₂.tilt ((Z+f.c) / factor p m)).Ceil (A - f.w/2)
  deriv : h₂.tilt ((Z+f.d) / factor p m) ≤ extra
  net : 2*g.area - (h₁.area+h₂.area) + (extra.area-free.area) =
    2*(U-A)*D.len + 2*Z / factor p m * D.width - f.psi (tile p D m)

namespace Strip
open scoped Classical

variable {b : Budget p} {g h : Strip b} {t : ℝ}

theorem On.le (hg : g.On D) (hle : ∀ r ∈ D, g r ≤ h r) : g ≤ h :=
  fun r => if hr : r ∈ D then hle r hr else (hg hr).trans_le (h.nonneg _)

theorem On.ceil' (hg : g.On D) (ht : 0 ≤ t) (hle : ∀ r ∈ D, g r ≤ t) : g.Ceil t :=
  fun r _ => if hr : r ∈ D then hle r hr else (hg hr).trans_le ht

theorem On.tilt_le (hg : g.On D) (ht : 0 ≤ t) (hle : ∀ r ∈ D, g r ≤ h r + t/r) :
    g.tilt t ≤ h :=
  (hg.of_le (g.tilt_le t)).le fun r hr => by
    rw [tilt_apply g ht (D.mem_pos hr)]
    exact max_le (h.nonneg _) (sub_le_iff_le_add.mpr (hle r hr))

theorem On.le_tilt (hg : g.On D) (ht : 0 ≤ t) (hle : ∀ r ∈ D, g r ≤ h r - t/r) :
    g ≤ h.tilt t :=
  hg.le fun r hr => by
    simpa only [tilt_apply h ht (D.mem_pos hr)] using le_max_of_le_right (hle r hr)

theorem On.ceil_tilt (hg : g.On D) (ht : 0 ≤ t) {v} (hv : 0 ≤ v)
    (hle : ∀ r ∈ D, g r ≤ v + t/r) : (g.tilt t).Ceil v := by
  apply (hg.of_le (g.tilt_le t)).ceil' hv
  intro r hr
  rw [tilt_apply g ht (D.mem_pos hr)]
  exact max_le hv (sub_le_iff_le_add.mpr (hle r hr))

theorem exists_band (φ : ℝ → ℝ) (hm : Measurable φ) (hn : ∀ r ∈ D, 0 ≤ φ r)
    (he : ∀ r ∈ D, r * φ r ≤ b.energy) :
    ∃ g : Strip b, g.On D ∧ ∀ r ∈ D, g r = φ r := by
  let x := (D : Set ℝ).indicator φ
  have inD {r} (hr : r ∈ D) : x r = φ r := Set.indicator_of_mem hr _
  have outD {r} (hr : r ∉ D) : x r = 0 := Set.indicator_of_notMem hr _
  refine ⟨⟨x, ?_, ?_, fun hr => outD (fun hd => (D.mem_pos hd).not_ge hr)⟩,
    (fun _ => outD), fun _ => inD⟩
  · refine D.isBand.window (hm.indicator D.measurableSet) (fun _ _ => outD)
      (fun r hr => (hn r hr).trans_eq (inD hr).symm) (b.energy / D.lo) ?_
    intro r hr
    rw [inD hr, le_div_iff₀' D.pos]
    exact (mul_le_mul_of_nonneg_right hr.1 (hn r hr)).trans (he r hr)
  · intro r _
    by_cases hr : r ∈ D
    · rw [inD hr]; exact he _ hr
    · rw [outD hr, mul_zero]; exact b.pos.le

end Strip

/-- Filter of sufficiently large budgets. -/
def ample (p : Nat.Primes) : Filter (Budget p) :=
  .comap (fun b => (b.energy, b.shifts, b.n)) atTop

theorem ample_ge (p : Nat.Primes) (E : ℝ) (m n : ℕ) :
    ∀ᶠ b in ample p, E ≤ b.energy ∧ m ≤ b.shifts ∧ n ≤ b.n :=
  ⟨_, eventually_ge_atTop (E,m,n), le_rfl⟩

theorem ample_energy (p : Nat.Primes) (E : ℝ) :
    ∀ᶠ b in ample p, E ≤ b.energy := (ample_ge p E 0 0).mono fun _ h => h.1

theorem ample_shifts (p : Nat.Primes) (m : ℕ) :
    ∀ᶠ b in ample p, m ≤ b.shifts := (ample_ge p 0 m 0).mono fun _ h => h.2.1

theorem ample_rect (p : Nat.Primes) (D : Band) {t : ℝ} (ht : 0 ≤ t) :
    ∀ᶠ b in ample p, (Strip.rect b D t).Flat D t :=
  (ample_energy p _).mono (fun _ => Strip.rect_flat ht)

namespace Design

/-- Pointwise optimization: second-layer profile fitting under all
three constraints. After the extra first-layer profile has been paid
for, it contributes exactly the spectral gain density plus a shift. -/
private theorem optimum {a w c d z : ℝ} (hw : 0 ≤ w) (ha : w/2 ≤ a)
    (hc : 0 ≤ c) (hz : 0 ≤ z) (hd : 0 ≤ z+d) :
    let l := a - w/2
    let h := a + w/2
    let u := max l (h-c)
    let v := u + z + min w (min (2*c-w) d)
    0 ≤ v ∧ v ≤ h + z ∧ v ≤ l + (z+c) ∧ v ≤ u + (z+d) := by
  -- With each linear bound exposed this is linear arithmetic.
  grind

private theorem integrate {b : Budget p} {g h k u w : Strip b}
    (og : g.On D) (oh : h.On D) (ok : k.On D) (ou : u.On D) (ow : w.On D)
    (f : Flag) {q : ℝ} (hq : 0 < q) {a c : ℝ}
    (eq : ∀ r ∈ D, a + c*r⁻¹ - (2*g r - (h r + k r) + (u r-w r)) =
      density f (q*r)) :
    2*g.area - (h.area+k.area) + (u.area-w.area) =
      a*D.len + c*D.width - f.psi (D.scale q hq) := by
  let F : ℝ → ℝ := fun r => 2*g r - (h r + k r) + (u r-w r)
  have h₂ := (g.integral.const_mul 2).sub (h.integral.add k.integral)
  have h₃ := u.integral.sub w.integral
  have hF : IntegrableOn F D logHaar := (h₂.add h₃).integrableOn
  have he : 2*g.area - (h.area+k.area) + (u.area-w.area) = ∫ r in D, F r ∂logHaar := by
    erw [og.area_eq, oh.area_eq, ok.area_eq, ou.area_eq, ow.area_eq,
      ← integral_const_mul,
      ← integral_add h.integral.integrableOn k.integral.integrableOn,
      ← integral_sub (g.integral.const_mul 2).integrableOn
        (h.integral.add k.integral).integrableOn,
      ← integral_sub u.integral.integrableOn w.integral.integrableOn,
      ← integral_add h₂.integrableOn h₃.integrableOn]
    rfl
  have ha : IntegrableOn (fun _ => a) D logHaar := integrableOn_const D.logHaar_lt_top.ne
  have hc := D.integrable_inv.const_mul c
  have hnet : (∫ r in D, a + c*r⁻¹ - F r ∂logHaar) = f.psi (D.scale q hq) :=
    (setIntegral_congr_fun D.measurableSet eq).trans (psi_scale ..).symm
  rw [he, ← hnet]
  have hi : IntegrableOn (fun r => a + c*r⁻¹) D logHaar := ha.add hc
  rw [integral_sub hi hF, integral_add ha hc, setIntegral_const, D.logHaar_real, smul_eq_mul,
    integral_const_mul, D.integral_inv, mul_comm D.len, sub_sub_cancel]

theorem eventually (p : Nat.Primes) (D : Band) (m : ℕ) (f : Flag)
    {A Z : ℝ} (hA : f.w/2 ≤ A) (hz : 0 ≤ Z) (hd : 0 ≤ Z+f.d) (H : ℝ) {B} (hB : 0 ≤ B) :
    ∀ᶠ U in atTop, ∀ᶠ b in ample p, Nonempty (Design b D m f A U Z H B) := by
  let lo := A-f.w/2
  let hi := A+f.w/2
  have hlo : 0 ≤ lo := sub_nonneg.mpr hA
  have hlh : lo ≤ hi := by unfold lo hi; linarith only [f.w_nonneg]
  have hhi := hlo.trans hlh
  let q := factor p m
  have hq : 0 < q := factor_pos ..
  filter_upwards [eventually_ge_atTop (H / D.lo), eventually_ge_atTop (hi + B/D.lo)]
    with U hU hgap
  have le : hi ≤ U :=
    (le_add_of_nonneg_right (div_nonneg hB D.pos.le)).trans hgap
  have pos := hhi.trans le
  let c := 2*Z/q
  have hc : 0 ≤ c := by unfold c; positivity
  filter_upwards [ample_energy p (D.hi*U+c), ample_rect p D pos, ample_rect p D hlo]
    with b he ht hfree
  let hot (r : ℝ) := U + c/r
  have peak {r} (hr : r ∈ D) : U ≤ hot r :=
    le_add_of_nonneg_right (div_nonneg hc (D.mem_pos hr).le)
  have create (φ : ℝ → ℝ) (hm : Measurable φ) (hn : ∀ r ∈ D, 0 ≤ φ r)
      (hle : ∀ r ∈ D, φ r ≤ hot r) :=
    Strip.exists_band (b := b) φ hm hn fun r hr => by
      have hp := D.mem_pos hr
      refine (mul_le_mul_of_nonneg_left (hle r hr) hp.le).trans (le_trans ?_ he)
      unfold hot; rw [mul_add, mul_div_cancel₀ _ hp.ne']
      exact add_le_add (mul_le_mul_of_nonneg_right hr.2.le pos) le_rfl
  obtain ⟨g, og, vg⟩ := create hot (by unfold hot; fun_prop)
    (fun _ hr => pos.trans (peak hr)) (fun _ _ => le_rfl)
  let first r := hi + Z/q/r
  have gap {r} (hr : r ∈ D) : first r ≤ hot r - B/r := by
    have h₁ : hi ≤ U - B/r :=
      le_sub_iff_add_le.mpr ((add_le_add le_rfl
        (div_le_div_of_nonneg_left hB D.pos hr.1)).trans hgap)
    grind
  have first_le {r} (hr : r ∈ D) : first r ≤ hot r :=
    (gap hr).trans (sub_le_self _ (div_nonneg hB (D.mem_pos hr).le))
  obtain ⟨h, oh, vh⟩ := create first (by unfold first; fun_prop)
    (fun _ hr => by unfold first; have := D.mem_pos hr; positivity)
    (fun _ => first_le)
  let ask r := max lo (hi - f.c/q/r)
  have mq : Measurable ask := by unfold ask; fun_prop
  have fc {r} (hr : r ∈ D) : 0 ≤ f.c/q/r :=
    div_nonneg (div_nonneg f.c_nonneg hq.le) (D.mem_pos hr).le
  obtain ⟨u, ou, vu⟩ := create ask mq (fun _ _ => le_max_of_le_left hlo)
    (fun _ hr => (max_le hlh (sub_le_self _ (fc hr))).trans (le.trans (peak hr)))
  let last r := ask r + Z/q/r + density f (q*r)
  have ok {r} (hr : r ∈ D) :
      0 ≤ last r ∧ last r ≤ first r ∧ last r ≤ lo + ((Z+f.c)/q/r) ∧
        last r ≤ ask r + ((Z+f.d)/q/r) := by
    simp only [last, density, div_mul_eq_div_div, mul_div_assoc, add_div]
    have hp := D.mem_pos hr
    exact optimum f.w_nonneg hA (fc hr) (z := Z/q/r) (d := f.d/q/r) (by positivity)
      (by rw [← add_div, ← add_div]; positivity)
  obtain ⟨k, ok', vk⟩ := create last (by unfold last density; fun_prop)
    (fun _ hr => (ok hr).1) (fun _ hr => (ok hr).2.1.trans (first_le hr))
  have cz := div_nonneg (add_nonneg hz f.c_nonneg) hq.le
  refine ⟨⟨g, h, k, u, _, ⟨og, ?_⟩, ?_, ?_, ?_, ?_, hfree.ceil, ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro r hr
    rw [vg _ hr]
    exact ((div_le_iff₀' D.pos).mp hU).trans (mul_le_mul hr.1 (peak hr) pos (D.mem_pos hr).le)
  · apply ht.onBand.le_tilt hc
    intro r hr
    rw [ht.of_mem hr, vg _ hr]; exact (add_sub_cancel_right ..).ge
  · apply ok'.le; intro r hr
    rw [vk _ hr, vh _ hr]; exact (ok hr).2.1
  · apply oh.le_tilt hB; intro r hr
    rw [vh _ hr, vg _ hr]; exact gap hr
  · apply hfree.onBand.le; intro r hr
    rw [hfree.of_mem hr, vu _ hr]; exact le_max_left ..
  · exact oh.ceil_tilt (div_nonneg hz hq.le) hhi (fun _ hr => (vh _ hr).le)
  · apply oh.tilt_le cz; intro r hr
    grind
  · exact ok'.ceil_tilt cz hlo (fun _ hr => (vk _ hr).trans_le (ok hr).2.2.1)
  · apply ok'.tilt_le (div_nonneg hd hq.le); intro r hr
    rw [vk _ hr, vu _ hr]; exact (ok hr).2.2.2
  · apply integrate og oh ok' ou hfree.onBand f hq
    intro r hr
    rw [vg _ hr, vh _ hr, vk _ hr, vu _ hr, hfree.of_mem hr]
    grind

end Design

end OAI.NumberTheory.Beal.Jets
