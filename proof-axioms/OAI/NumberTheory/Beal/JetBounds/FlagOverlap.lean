module -- Revised for ShortFLT7, adapted from OpenAI.

public import OAI.NumberTheory.Beal.JetBounds.OverlapDescent

@[expose] public noncomputable section

namespace OAI.NumberTheory.Beal.Jets

namespace FlagOverlap
open ProbeCalculus Cone Filter NumberField ProbeCalculus.BProbe
open ScaledModel (overlapCoords)

variable {c : Cut} {d : ℝ}

/-! ## Supply above the basal height -/

section

variable {ι : Type} {u : Ultrafilter ι} {L : Series u} {W : World L}
variable {X Y : ι → Type}
variable [∀ i, Finite (X i)] [∀ i, AddCommGroup (X i)]
variable [∀ i, Finite (Y i)] [∀ i, AddCommGroup (Y i)]
variable {P Q : BProbe L c.J X} {G : BProbe L c.J Y} {x : W.Val X}

def Gets (W : World L) (c : Cut) (d : ℝ) (P : BProbe L c.J X) (x : W.Val X) : Prop :=
  W.Has ((P.raw.shift (up d)).focus c.I 0) x

theorem Gets.mono (hx : Gets W c d P x) (h : Q ≤ P) : Gets W c d Q x :=
  World.Has.mono hx (Probe.focus_mono c.le (Probe.shift_le_shift_iff.mpr h))

theorem gets_sup : Gets W c d (P ⊔ Q) x ↔ Gets W c d P x ∧ Gets W c d Q x := by
  unfold Gets
  rw [raw_sup, Probe.shift_sup, Probe.focus_sup _ _ _ c.le, World.has_sup]

theorem gets_bot :
    Gets W c d ⊥ x ↔ W.Has (Probe.mask c.J 0 (up d) : Probe L c.I X) x := by
  rw [Gets, raw_bot, Probe.shift_tap, zero_add]; rfl

theorem gets_all {α : Type*} {S : Finset α} {f : α → BProbe L c.J X}
    (hx : Gets W c d ⊥ x) (h : ∀ i ∈ S, Gets W c d (f i) x) :
    Gets W c d (S.sup f) x := by
  classical
  induction S using Finset.induction_on with
  | empty => simpa
  | insert _ _ _ ih =>
    rw [Finset.sup_insert, gets_sup]
    grind

theorem gets_pull (hd : 0 ≤ d) {f : ∀ i, X i →+ Y i}
    (hx : Gets W c d ⊥ x) :
    Gets W c d (G.pull f) x ↔ Gets W c d G (fun i w => f i (x i w)) := by
  have h : ∀ r ∈ c.J, temp r 0 ≤ temp r (up d) := fun _ _ => by simpa
  rw [gets_bot] at hx
  unfold Gets
  rw [raw_pull, Probe.shift_pull, zero_add, Probe.pull_raise _ _ h, Probe.focus_sup _ _ _ c.le,
    ← Probe.pull_focus _ _ _ c.le, World.has_sup, World.has_pull]
  exact ⟨fun hh => hh.1.2, fun hy => ⟨⟨hx.mono (Probe.tap_le_mask c.le h), hy⟩, hx⟩⟩

theorem gets_cool (hd : 0 ≤ d) (hx : Gets W c d ⊥ x)
    (hp : W.SuppliesAtCut c P x) : Gets W c d (P.cool d) x := by
  rw [Gets, shift_cool P hd, Probe.focus_sup _ _ _ c.le, World.has_sup]
  exact ⟨hp, gets_bot.mp hx⟩

variable {K : Type} [Field K] [NumberField K]
variable {α : Type} {x : α → W.Val (fun _ => 𝓞 K)}

def reduceTuple (n : ℕ) (W : World L) (x : α → W.Val (fun _ => 𝓞 K)) :
    W.Val (fun _ => α → ModO K n) :=
  fun i w j => modO n (x j i w)

theorem basal [Finite α] (hx : ∀ i, W.HasTapMod c d 0 (x i)) (n : ℕ) [NeZero n] :
    Gets W c d ⊥ (reduceTuple n W x) :=
  gets_bot.mpr ((World.has_mask_pi (X := (fun _ _ => ModO K n)) c.le _).mpr fun i =>
    (hx i).send_exact (fun _ => (modO n).toAddMonoidHom))

theorem gets_lower [Finite α] {n m : ℕ} [NeZero m] [NeZero n]
    {P : BProbe L c.J (fun _ => α → ModO K m)}
    (hd : 0 ≤ d) (hx : ∀ i, W.HasTapMod c d 0 (x i)) (h : m ∣ n) :
    Gets W c d (P.pull (lower h)) (reduceTuple n W x) ↔ Gets W c d P (reduceTuple m W x) := by
  rw [gets_pull hd (basal hx n)]
  exact iff_of_eq (congrArg (Gets W c d P)
    (funext fun i => funext fun w => lower_modO h i (fun j => x j i w)))

end

open OAI.NumberTheory.Transcendence.Arith Profile

variable {K : Type} [Field K] [NumberField K]
variable {v : FinPlace K} {κ : ℝ} {L : ScaledModel v κ} {W : World L.series}
variable {P : Prism v.resPrime K} {b : Budget v.resPrime}
variable {T : Frame L.series P b}

variable {s : Spectral.Input K} {F : Fold v.resPrime s.band}
variable {A U : ℝ} {x : overlapCoords s → W.Val (fun _ => 𝓞 K)}

/-! ## Taps -/

theorem gets_listen (hd : 0 ≤ d) (hx : ∀ i, W.HasTapMod c d 0 (x i)) {t : ℝ} (ht : 0 ≤ t)
    (f : Coord s b →+ b.alphabet K) {y} (hy : W.HasTapMod c (d+t) 0 y)
    (he : ∀ i w, f (reduceTuple _ W x i w) = modO _ (y i w)) :
    Gets W c d (listen t f) (reduceTuple _ W x) := by
  rw [listen, gets_pull hd (basal hx _), Gets, raw_tap ht, Probe.shift_tap, add_comm, ← up_add]
  simp_rw [he]
  exact hy.send_exact fun _ => (modO _).toAddMonoidHom

theorem gets_flag (hd : 0 ≤ d) (hx : ∀ i, W.HasTapMod c d 0 (x i)) {t : ℝ} (ht : 0 ≤ t)
    {f : Fin 2 → ℤ} (hy : W.HasTapMod c (d+t) 0 (∑ j, f j • x (.inr j))) :
    Gets W c d (listen t (flag (b := b) f)) (reduceTuple _ W x) := by
  refine gets_listen hd hx ht _ hy fun i w => ?_
  simp [flag, reduceTuple, zsmul_eq_mul]

theorem by_taps (hd : 0 ≤ d) (hu : 0 ≤ U) (hA : (s.flag v).w/2 ≤ A)
    (hx : ∀ i, W.HasTapMod c d 0 (x i))
    (hc : ∀ i, W.HasTapMod c (d+U) 0 (x (.inl i) - ∑ j, s.L i j • x (.inr j)))
    (ha : W.HasTapMod c (d+(A + (s.flag v).w/2)) 0 (∑ j, (s.flag v).α j • x (.inr j)))
    (hb : W.HasTapMod c (d+(A - (s.flag v).w/2)) 0 (∑ j, (s.flag v).β j • x (.inr j))) :
    Gets W c d (meet T F c.J A U) (reduceTuple _ W x) := by
  rw [meet]
  refine Gets.mono ?_ inf_le_right
  rw [taps, gets_sup, gets_sup]
  refine ⟨?_, gets_flag hd hx (by linarith only [hA, (s.flag v).w_nonneg]) ha,
    gets_flag hd hx (sub_nonneg.mpr hA) hb⟩
  refine gets_all (basal hx _) fun i _ => gets_listen hd hx hu _ (hc i) fun _ _ => ?_
  simp [cipher, reduceTuple]

/-! ## Markers -/

/-- The same active rectangles used in the price bound, at the higher basal level. -/
abbrev Sized (F : Fold v.resPrime s.band) (P : Prism v.resPrime K)
    (b : Budget v.resPrime) (d U : ℝ) :=
  F.Active P 2 (fun D => Strip.rect b D (d+U)) (d+U) 1 one_pos

theorem by_marker [Profiles] (h : Ready T) (hd : 0 ≤ d) (hu : 0 ≤ U) (hs : Sized F P b d U)
    (hx : ∀ i, W.HasTapMod c d 0 (x i))
    (hf : ∀ τ, L.Feeds W c ⟨τ, s.band.scale κ h.pos⟩ (d+U) (x (.inl (s.slot τ)))) :
    Gets W c d (meet T F c.J A U) (reduceTuple _ W x) := by
  rw [meet]
  refine Gets.mono ?_ inf_le_left
  refine gets_all (basal hx _) fun D hD => gets_all (basal hx _) fun m hm =>
    gets_all (basal hx _) fun τ _ => ?_
  rw [want, gets_pull hd (basal hx _)]
  let y := x (.inl (s.slot τ))
  change Gets W c d _ (T.push W y)
  have h₀ : Gets W c d ⊥ (T.push W y) :=
    gets_bot.mpr ((hx _).send_exact fun i => (T.global i).toAddMonoidHom)
  let g := Strip.rect b D (d+U)
  have flat : g.Flat D (d+U) := by simpa only [Band.scale_one] using hs.flat D hD
  have wants : g.Wants (freq v κ m) (s.band.scale κ h.pos) (d+U) := by
    refine ⟨flat.ceil, fun r _ hr => flat.onBand fun hmem => hr ?_⟩
    rw [freq, mul_assoc, Band.mul_mem_scale]
    exact F.tile_le hD hm ((D.mul_mem_scale ..).mpr hmem)
  refine (gets_cool hd h₀ (h.feeds (hs.shifts_ok D hD m hm) (hf τ) wants)).mono ?_
  rw [T.jet_cool _ _ _ _ hd]
  obtain ⟨ho,hc⟩ := (Strip.le_rect (b := b) (D := D) hu).mp le_rfl
  refine T.jet_mono _ _ _ (ho.le fun r hr => (hc r (D.mem_pos hr)).trans ?_)
  simp [g.cool_apply, hd, flat.of_mem, hr, add_sub_cancel_left]

end FlagOverlap

open ProbeCalculus Cone Filter NumberField
open ProbeCalculus.BProbe
open OAI.NumberTheory.Transcendence.Arith Profile
variable {K : Type} [Field K] [NumberField K]
variable {v : FinPlace K} {κ : ℝ} {L : ScaledModel v κ} {W : World L.series}
variable {P : Prism v.resPrime K} {b : Budget v.resPrime}
variable {T : Frame L.series P b} {x y : W.Val (fun _ => 𝓞 K)}

section

variable [Profiles] {s : Spectral.Input K} {F : Fold v.resPrime s.band}

set_option maxHeartbeats 800000 in
theorem Ready.leafPack [IsGalois ℚ K] {g : Band → Strip b} {t : ℝ}
    (h : Ready T) (a : F.Active P 1 g t (1/2) (by norm_num)) (I : Sector) :
    Nonempty (L.LeafPack h.pos s I t (F.loss P)) := by
  let M := T.mark F I 1 g
  refine ⟨⟨v.resPrime.val ^ b.n, M.raw, M.floor, ?_, ?_⟩⟩
  · rw [Probe.cap_zero, M.len_raw, T.cap_mark a I le_rfl (by decide)]
    norm_num
  intro W x ht hf hp τ
  let D₀ := s.band.scale (κ/2) (div_pos h.pos (by norm_num))
  refine ScaledModel.RealizesProfile.of_cover (s := F.parts.sigma F.shifts)
    (f := fun i r => g i.1 (r / freq v κ i.2)) ?_
    (fun _ _ => (scaled_win h.pos _ _).toRadial) (D₀.window_up ..).toRadial ?_
  · rintro ⟨D, m⟩ hi
    obtain ⟨hd, hm⟩ := Finset.mem_sigma.mp hi
    refine (h.iff_realizesProfile (W := W) (c := .full I) (g := g D) (τ := τ)
      (a.shifts_ok D hd m hm) (ht (s.slot τ)) (hf (s.slot τ))).mp ?_
    apply World.supplies_full.mpr
    have sl := (T.mark_le F (Q := M)).mp le_rfl D hd m hm τ
    exact (has_pull.mp (hp.mono (raw_mono sl))).2
  · intro r _
    by_cases hr : r ∈ D₀
    · obtain ⟨D, hd, m, hm, he⟩ := F.tile_cover ((Band.mem_scale ..).mp hr)
      refine ⟨⟨D,m⟩, Finset.mem_sigma.mpr ⟨hd,hm⟩, ?_⟩
      rw [D₀.up_of_mem _ _ hr, max_eq_right a.pos]
      apply le_of_eq
      symm
      apply (a.flat D hd).of_mem
      rw [Band.mem_scale]
      rw [tile, Band.mem_scale] at he
      rwa [show r / freq v κ m / (1/2) = r / (κ/2) / factor v.resPrime m by
        simp only [freq, factor, div_eq_mul_inv, mul_inv_rev, inv_inv]; ring]
    · obtain ⟨D, hd, m, hm, _⟩ := F.tile_cover s.band.lo_mem
      refine ⟨⟨D,m⟩, Finset.mem_sigma.mpr ⟨hd,hm⟩, ?_⟩
      rw [D₀.up_of_notMem _ _ hr]
      exact (g D).nonneg _

theorem eventually_leaf [IsGalois ℚ K] (h : Available v P) (F : Fold v.resPrime s.band) :
    ∀ᶠ t in atTop, ∀ {κ : ℝ} (L : ScaledModel v κ) (hk : 0 < κ) (I : Sector),
      Nonempty (L.LeafPack hk s I t (F.loss P)) := by
  filter_upwards [F.eventually_active P 1 (1/2) (by norm_num)] with t ht
  obtain ⟨b, hb⟩ := ht.exists
  intro κ L hk I
  obtain ⟨T, hr⟩ := h L hk b
  exact Ready.leafPack (T := T) ⟨hk, hr⟩ hb I

end

variable [Profiles] {s : Spectral.Input K}

namespace FlagOverlap
open ScaledModel (overlapCoords)

variable {F : Fold v.resPrime s.band} {A U d : ℝ} {c : Cut} {N : ℕ} [NeZero N]

theorem build (h : Ready T)
    (hA : (s.flag v).w/2 ≤ A) (hu : 0 ≤ U) (hd : 0 ≤ d) (hs : Sized F P b d U)
    {e : ℕ} (he : s.band.hi * U ≤ e * Real.log v.resPrime.val) (hb : e*2 ≤ b.n)
    (dvd : v.resPrime.val ^ (e*2) ∣ N)
    (hg : gain s v A (F.loss P) ≤ (meet T F c.J A U).cap) :
    Nonempty (L.FlagOverlap h.pos s c d A U (F.loss P) N) := by
  have bd := pow_dvd_pow v.resPrime.val hb
  obtain ⟨Q, hq, ceil⟩ := descend (A := A) (I := c.J) T hu hs.shifts_ok he bd
  let R := Q.pull (lower dvd)
  have hc : gain s v A (F.loss P) ≤ R.cap := by
    unfold R
    rwa [cap_pull _ _ (surj_lower ..), ← cap_pull (lower bd) Q (surj_lower ..), hq]
  have via {W : World L.series} {x : overlapCoords s → W.Val (fun _ => 𝓞 K)}
      (hx : ∀ i, W.HasTapMod c d 0 (x i)) :
      Gets W c d R (reduceTuple _ W x) ↔
      Gets W c d (meet T F c.J A U) (reduceTuple _ W x) := by
    simpa only [← hq, gets_lower hd hx bd] using gets_lower hd hx dvd
  refine ⟨⟨R.raw.shift (up d), ?_, ?_, ?_, ?_, ?_⟩⟩
  · simpa only [Probe.shift_tap, zero_add] using
      (Probe.shift_le_shift_iff (a := up d)).mpr R.floor
  · rw [add_comm d U, up_add, ← Probe.shift_tap]
    exact Probe.shift_le_shift_iff.mpr (ceil.pull hu _)
  · rw [Probe.cap, Probe.len_shift, add_sub_cancel_right, ← R.scale_cap]
    exact (scale_le _ _).mpr hc
  · intro W x hx hf
    exact (via hx).mpr (by_marker h hd hu hs hx hf)
  · intro W x hx hc ha hb
    exact (via hx).mpr (by_taps hd hu hA hx hc ha hb)

end FlagOverlap

open FlagOverlap

theorem flagOverlap [IsGalois ℚ K] (lower : Lower K)
    (s : Spectral.Input K) (v : FinPlace K) (A : ℝ) (hA : (s.flag v).w/2 ≤ A) :
    ∃ loss : ℝ, 0 ≤ loss ∧
    (∀ᶠ t in atTop, ∀ {κ : ℝ} (L : ScaledModel v κ) (hk : 0 < κ) (I : Sector),
      Nonempty (L.LeafPack hk s I t loss)) ∧
    (∀ᶠ U in atTop, ∃ q : ℕ, 0 < q ∧
      ∀ {κ : ℝ} (L : ScaledModel v κ) (hk : 0 < κ)
        (N : ℕ) [NeZero N] (_ : q ∣ N) (c : Cut) (d : ℝ) (_ : 0 ≤ d),
        Nonempty (L.FlagOverlap hk s c d A U loss N)) := by
  obtain ⟨P, hp⟩ := lower v
  obtain ⟨F⟩ := Fold.exists_fold v.resPrime s.band
  refine ⟨F.loss P, F.loss_nonneg P, eventually_leaf hp F, ?_⟩
  obtain ⟨a, ha⟩ := eventually_atTop.mp (F.eventually_active P 2 1 one_pos)
  simp only [Band.scale_one] at ha
  filter_upwards [eventually_ge_atTop 0, eventually_ge_atTop a, eventually_gain P F hA]
    with U hu hau hg
  obtain ⟨e, he⟩ := exists_nat_gt (s.band.hi * U / Real.log v.resPrime.val)
  rw [div_lt_iff₀ (log_prime_pos _)] at he
  refine ⟨v.resPrime.val ^ (e*2), pow_pos v.resPrime.prop.pos _, ?_⟩
  intro κ L hk N _ dvd c d hd
  have sized := ha (d+U) (hau.trans (le_add_of_nonneg_left hd))
  obtain ⟨b, price, size, _, _, big⟩ :=
    (hg.and (sized.and (ample_ge _ 0 0 (e*2)))).exists
  obtain ⟨T, hr⟩ := hp L hk b
  exact FlagOverlap.build ⟨hk, hr⟩ hA hu hd size he.le big dvd (price T _)

end OAI.NumberTheory.Beal.Jets
