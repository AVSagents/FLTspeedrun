module -- Revised for ShortFLT7, adapted from OpenAI.

public import OAI.NumberTheory.Beal.JetBounds.Optimization
public import OAI.NumberTheory.Beal.JetBounds.Cover

@[expose] public noncomputable section

namespace OAI.NumberTheory.Beal.Jets

open ProbeCalculus Cone Filter NumberField
open ProbeCalculus.BProbe
variable {ι : Type} {u : Ultrafilter ι} {L : Series u}
open OAI.NumberTheory.Transcendence.Arith Spectral
variable {K : Type} [Field K] [NumberField K]
variable {v : FinPlace K} {P : Prism v.resPrime K} {s : Input K}
variable {b : Budget v.resPrime}

/-- Hot and cold coefficients in the row of the slot. -/
def hot (s : Input K) (v : FinPlace K) (τ : Gal(K/ℚ)) : 𝓞 K :=
  (s.flag v).pivot (s.L (s.slot τ))

def cold (s : Input K) (v : FinPlace K) (τ : Gal(K/ℚ)) : 𝓞 K :=
  (s.flag v).cross (s.L (s.slot τ))

/-- Slot in prism for frequency shift m. -/
def branch (v : FinPlace K) (m : ℕ) (τ : Gal(K/ℚ)) : Slot v.resPrime K :=
  (m, emb v τ)

def Prism.AtLeast {p : Nat.Primes} (P : Prism p K) (x : P.R) (c : ℝ) : Prop :=
  P.isTeich x ∧ (x ≠ 0 → ∀ i, c ≤ P.w i x)

structure Clearing (s : Input K) (v : FinPlace K) (P : Prism v.resPrime K) (m : ℕ) where
  Z : ℝ
  nonneg : 0 ≤ Z
  shift : 0 ≤ Z + (s.flag v).d
  /-- Common pivot coefficient, after clearing once. -/
  a : P.R
  a_ne σ : P.ev (m,σ) a ≠ 0
  a_w σ : P.w (m,σ) a = (Z + s.δ v) / factor v.resPrime m
  /-- Clearing Teichmüller representative. -/
  z : P.R
  teich : P.isTeich z
  ne : z ≠ 0
  w i : P.w i z = Z / factor v.resPrime m
  /-- Cleared slope jet t₀+ξ t₁. -/
  t₀ : P.R
  t₁ : P.R
  value : P.AtLeast t₀ ((Z + (s.flag v).c) / factor v.resPrime m)
  deriv : P.AtLeast t₁ ((Z + (s.flag v).d) / factor v.resPrime m)
  alpha τ : P.eta (branch v m τ) ^ 2 ∣ z^2 * P.of (hot s v τ) - a*z
  beta τ : P.eta (branch v m τ) ^ 2 ∣
    z^2 * P.of (cold s v τ) - a*(t₀ + P.xi m * t₁)

namespace Clearing
open Real

private def derivation {p : Nat.Primes} (P : Prism p K) : Jet p.val where
  D x := P.D x
  add x y := by
    rw [show ((x+y:PadicAlgCl p):ℂ_[p]) = _ from map_add (algebraMap _ ℂ_[p]) x y]
    simpa using! P.D_add x y
  mul x y := by
    rw [show ((x*y:PadicAlgCl p):ℂ_[p]) = _ from map_mul (algebraMap _ ℂ_[p]) x y]
    simpa using! P.D_mul x y

private theorem row (s : Input K) (v : FinPlace K) (P : Prism v.resPrime K) :
    ∃ r x : ℂ_[v.resPrime], r ≠ 0 ∧ ‖r‖ ≤ 1 ∧ -log ‖r‖ = s.δ v ∧
      ‖x‖ ≤ exp (-(s.flag v).c) ∧ ‖P.D x‖ ≤ exp (-(s.flag v).d) ∧
      (∀ τ, emb v τ (hot s v τ) = r) ∧
      ∀ τ, emb v τ (cold s v τ) = r*x := by
  let y : Fin 2 → K := fun i => s.x i
  let f := s.flag v
  let e := emb v 1
  have norm_e (x : K) : ‖e x‖ = v.abv x := by simp [e, emb_apply]
  have ne : f.pivot y ≠ 0 := (s.fits v).1
  have k (τ) (i) : emb v τ (s.L (s.slot τ) i) = e (y i) := by
    simp [s.slot_eq, emb_apply, e, y]
  refine ⟨e (f.pivot y), e (f.slope y), (map_ne_zero e).mpr ne, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [norm_e]; exact (f.abv_pivot_le ..).trans
      (max_le (v.abv_le_one _) (v.abv_le_one _))
  · rw [norm_e]; exact (s.fits v).delta_eq.symm
  · rw [norm_e]; exact (s.fits v).abv_slope
  · exact (s.fits v).der_slope (derivation P)
  · simp [hot, Flag.pivot, k, f]
  · intro τ
    rw [← map_mul, Flag.slope, mul_div_cancel₀ _ ne]
    simp [cold, Flag.cross, k, f]

private theorem atLeast {p : Nat.Primes} (P : Prism p K) {t : P.R} (ht : P.isTeich t)
    (m : ℕ) (σ : K →+* ℂ_[p]) {c : ℝ} (h : ‖P.ev (m,σ) t‖ ≤ exp (-c)) :
    P.AtLeast t (c / factor p m) := by
  refine ⟨ht, fun hn i => ?_⟩
  rw [P.teich_w ht i (m,σ)]
  have he := Real.log_le_log (norm_pos_iff.mpr (P.teich_ne ht hn _)) h
  rw [log_exp, ← neg_le_neg_iff, neg_neg] at he
  exact div_le_div_of_nonneg_right he (factor_pos ..).le

theorem exists_clearing (s : Input K) (v : FinPlace K) (P : Prism v.resPrime K) (m : ℕ) :
    Nonempty (Clearing s v P m) := by
  obtain ⟨r, x, nr, hr, wr, hx, hdx, er, ex⟩ := row s v P
  have hx' : ‖x‖ ≤ 1 := hx.trans (exp_le_one_iff.mpr (neg_nonpos.mpr (s.flag v).c_nonneg))
  obtain ⟨y, hp, hy⟩ := NormedField.exists_norm_lt ℂ_[v.resPrime]
    (lt_min (exp_pos (s.flag v).d) (one_div_pos.mpr (show 0 < 1 + ‖P.D r‖ from by positivity)))
  have ⟨hys, hyr⟩ := le_min_iff.mp hy.le
  let Z := -log ‖y‖
  have hy' : ‖y‖ ≤ 1 := hyr.trans (div_le_self zero_le_one (by simp))
  have ey : ‖y‖ = exp (-Z) := by rw [show -Z = log ‖y‖ from neg_neg _, exp_log hp]
  rw [ey, exp_le_exp] at hys
  have shift : 0 ≤ Z + (s.flag v).d := by linarith only [hys]
  have sm {a : ℂ_[v.resPrime]} {c : ℝ} (ha : ‖a‖ ≤ exp (-c)) :
      ‖y*a‖ ≤ exp (-(Z+c)) := by
    simpa only [norm_mul, neg_add, exp_add, ← ey] using mul_le_mul_of_nonneg_left ha hp.le
  have hxy : ‖y * P.D x‖ ≤ 1 :=
    (sm hdx).trans (exp_le_one_iff.mpr (neg_nonpos.mpr shift))
  have hry : ‖y * P.D r‖ ≤ 1 := by
    rw [norm_mul]
    exact (mul_le_mul_of_nonneg_left (le_add_of_nonneg_left zero_le_one) hp.le).trans
      ((le_div_iff₀ (by positivity)).mp hyr)
  let z := P.teich m y
  have ez σ : P.ev (m,σ) z = y := P.ev_teich _ _ _ hy'
  let a := z * P.teich m r + P.xi m * P.teich m (y * P.D r)
  have ea σ : P.ev (m,σ) a = y*r := by
    have e : P.ev (m,σ) (P.xi m) = 0 := (P.ker ..).mpr (P.eta_dvd_xi _)
    unfold a
    rw [map_add, map_mul, map_mul, ez, P.ev_teich _ _ _ hr, e, zero_mul, add_zero]
  have dv τ : P.eta (branch v m τ)^2 ∣ z * P.of (hot s v τ) - a := by
    have he : emb v τ (hot s v τ) = emb v τ (1 : 𝓞 K) * r := by simp [er]
    have := P.clear (branch v m τ) 1 _ r y hr hy' hry he
    rw [map_one, one_mul] at this
    exact this
  let t₀ := z * P.teich m x
  let t₁ := P.teich m (y * P.D x)
  let σ := emb v 1
  have ny := norm_pos_iff.mp hp
  have tz := P.isTeich_teich m y
  refine ⟨⟨Z, neg_nonneg.mpr (log_nonpos hp.le hy'), shift, a,
    fun ρ => by rw [ea]; exact mul_ne_zero ny nr, ?_, z, tz, ?_, ?_, t₀, t₁, ?_, ?_, ?_, ?_⟩⟩
  · intro ρ
    rw [Prism.w, ea, norm_mul, log_mul hp.ne' (norm_ne_zero_iff.mpr nr), neg_add, wr]
    rfl
  · intro h0; exact ny (by rw [← ez σ, h0, map_zero])
  · intro i
    rw [P.teich_w tz i (m,σ), Prism.w, ez]
    rfl
  · refine atLeast _ (P.teich_mul tz (P.isTeich_teich ..)) m σ ?_
    rw [map_mul, ez, P.ev_teich _ _ _ hx']
    exact sm hx
  · refine atLeast _ (P.isTeich_teich ..) m σ ?_
    simpa only [P.ev_teich _ _ _ hxy] using sm hdx
  · intro τ
    rw [sq z, mul_assoc, mul_comm a, ← mul_sub]
    exact dvd_mul_of_dvd_right (dv τ) _
  · intro τ
    let t := t₀ + P.xi m * t₁
    have h : P.eta (branch v m τ)^2 ∣ z * P.of (cold s v τ) - P.of (hot s v τ) * t :=
      P.clear _ _ _ x y hx' hy' hxy ((ex τ).trans (by rw [← er τ]; rfl))
    have := dvd_add (dvd_mul_of_dvd_right h z) (dvd_mul_of_dvd_left (dv τ) t)
    rw [mul_sub, sub_mul, mul_assoc z (P.of (hot s v τ)), sub_add_sub_cancel,
      ← mul_assoc, ← sq] at this
    exact this

end Clearing

/-! ## Preliminaries -/

instance ample_neBot (p : Nat.Primes) : (ample p).NeBot :=
  comap_neBot fun _ h => by
    obtain ⟨⟨E, m, n⟩, h⟩ := mem_atTop_sets.mp h
    obtain ⟨b, hb⟩ := exists_budget p E m n
    exact ⟨b, h _ hb⟩

variable {I : Sector}

abbrev Budget.alphabet {p : Nat.Primes} (b : Budget p) (K : Type) [Field K] :=
  ModO K (p.val ^ b.n)

variable (F : Fold v.resPrime s.band)

/-! ## Marker -/

namespace Frame

variable (T : Frame L P b)

def entry (i : s.Rows) (k) : (s.Rows → b.alphabet K) →+ T.X k :=
  (T.lit k).comp (Pi.evalAddMonoidHom _ i)

/-- Marker of depth j. A profile for each folded piece. -/
def mark (I : Sector) (j : ℕ) (g : Band → Strip b) :
    BProbe L I (fun _ => s.Rows → b.alphabet K) :=
  F.parts.sup fun D =>
    (F.shifts D).sup fun m =>
      Finset.univ.sup fun τ =>
        (T.jet I (branch v m τ) j (g D)).pull (T.entry (s.slot τ))

theorem mark_le {j : ℕ} {g : Band → Strip b} {Q} :
    T.mark F I j g ≤ Q ↔
      ∀ D ∈ F.parts, ∀ m ∈ F.shifts D, ∀ τ,
        (T.jet I (branch v m τ) j (g D)).pull (T.entry (s.slot τ)) ≤ Q := by
  simp [mark, Finset.sup_le_iff]

end Frame

/-! ## Regrouping by rows -/

namespace Fold

/-- Channels occupying a row on a folded piece. -/
def group (D : Band) (i : s.Rows) : Finset (ℕ × Gal(K/ℚ)) :=
  ((F.shifts D) ×ˢ Finset.univ).filter fun k => s.slot k.2 = i

theorem group_mem {D : Band} {i : s.Rows} {k} :
    k ∈ F.group D i ↔ k.1 ∈ F.shifts D ∧ s.slot k.2 = i := by simp [group]

theorem group_card [IsGalois ℚ K] (D : Band) :
    ∑ i, ((F.group D i).card : ℝ) =
      (F.shifts D).card * (Module.finrank ℚ K : ℝ) := by
  simpa [group, ← Nat.card_eq_fintype_card, IsGalois.card_aut_eq_finrank] using
    Finset.sum_fiberwise ((F.shifts D) ×ˢ Finset.univ)
      (fun k => s.slot k.2) (fun _ => (1:ℝ))

def channel (v : FinPlace K) (k : ℕ × Gal(K/ℚ)) : Slot v.resPrime K :=
  branch v k.1 k.2

theorem channel_inj (v : FinPlace K) : Function.Injective (channel v) :=
  fun _ _ he =>
    let h := congrArg Prod.fst he
    Prod.ext h (emb_inj v (congrArg Prod.snd he))

def collisions (P : Prism v.resPrime K) (D : Band) (i : s.Rows) : ℝ :=
  letI : LinearOrder (ℕ × Gal(K/ℚ)) := IsWellOrder.linearOrder WellOrderingRel
  P.contacts (F.group D i) (channel v)

/-- Contact loss at scale 1, depth 1. -/
def loss (P : Prism v.resPrime K) : ℝ :=
  ∑ D ∈ F.parts, D.width * ∑ i, F.collisions P D i

theorem loss_nonneg (P : Prism v.resPrime K) : 0 ≤ F.loss P := by
  let : LinearOrder (ℕ × Gal(K/ℚ)) := IsWellOrder.linearOrder WellOrderingRel
  exact Finset.sum_nonneg fun D _ => mul_nonneg D.width_pos.le
    (Finset.sum_nonneg fun i _ => P.contacts_nonneg (F.group D i) (channel v))

end Fold

namespace Frame

variable (T : Frame L P b)

def batch (I : Sector) (j : ℕ) (g : Band → Strip b) (D : Band) (i : s.Rows) :
    BProbe L I T.X :=
  T.joint I j (F.group D i) (Fold.channel v) (g D)

theorem regroup (I : Sector) (j : ℕ) (g : Band → Strip b) :
    T.mark F I j g =
      Finset.univ.sup fun i =>
        ((F.parts.sup (fun D => T.batch F I j g D i)).pull T.lit).pull
          (fun _ => Pi.evalAddMonoidHom _ i) := by
  apply eq_of_forall_ge_iff
  intro Q
  simp only [mark_le, pull_pull, batch, joint, pull_finset_sup, Finset.sup_le_iff,
    Finset.mem_univ, true_implies, F.group_mem]
  constructor
  · rintro h _ D hd ⟨m,τ⟩ ⟨hm, rfl⟩
    exact h D hd m hm τ
  · exact fun h D hd m hm τ => h _ D hd (m, τ) ⟨hm, rfl⟩

end Frame

/-! ## Height and budget thresholds -/

namespace Fold

structure Active (P : Prism v.resPrime K) (j : ℕ) (g : Band → Strip b)
    (t x : ℝ) (hx : 0 < x) : Prop where
  pos : 0 ≤ t
  shifts_ok D : D ∈ F.parts → ∀ m ∈ F.shifts D, m ≤ b.shifts
  flat D : D ∈ F.parts → (g D).Flat (D.scale x hx) t
  high D : D ∈ F.parts → ∀ i, (g D).High (D.scale x hx) ((j:ℝ)^2 * F.collisions P D i)

theorem eventually_active (P : Prism v.resPrime K) (j : ℕ) (x : ℝ) (hx : 0 < x) :
    ∀ᶠ t in atTop, ∀ᶠ b in ample v.resPrime,
      F.Active P j (fun D => Strip.rect b (D.scale x hx) t) t x hx := by
  have h : ∀ᶠ t in atTop, ∀ D ∈ F.parts, ∀ i,
      (j:ℝ)^2 * F.collisions P D i / (D.scale x hx).lo ≤ t := by
    simp only [eventually_all_finset]
    exact fun _ _ => eventually_all.mpr fun _ => eventually_ge_atTop _
  filter_upwards [eventually_ge_atTop 0, h] with t ht h
  have flat : ∀ᶠ b in ample v.resPrime, ∀ D ∈ F.parts,
      (Strip.rect b (D.scale x hx) t).Flat (D.scale x hx) t :=
    (eventually_all_finset _).mpr fun _ _ => ample_rect _ _ ht
  have sh : ∀ᶠ b in ample v.resPrime, ∀ D ∈ F.parts, ∀ m ∈ F.shifts D, m ≤ b.shifts := by
    simp only [eventually_all_finset]
    exact fun _ _ _ _ => ample_shifts ..
  filter_upwards [sh, flat] with b hsh hf
  refine ⟨ht, hsh, hf, fun D hd i => ⟨(hf D hd).onBand, fun r hr => ?_⟩⟩
  rw [(hf D hd).of_mem hr]
  exact ((div_le_iff₀' (D.scale x hx).pos).mp (h D hd i)).trans
    (mul_le_mul_of_nonneg_right hr.1 ht)

end Fold

variable {F} {j : ℕ} {g : Band → Strip b} {t x : ℝ} {hx : 0 < x}

namespace Fold.Active
variable (a : F.Active P j g t x hx)
include a

theorem separated : (F.parts : Set Band).Pairwise fun D E => Disjoint (g D) (g E) :=
  fun D hd E he ne =>
    (a.flat D hd).onBand.disjoint (a.flat E he).onBand
      (Set.disjoint_left.mpr fun _ hr hr' =>
        Set.disjoint_left.mp (F.disjoint hd he ne)
          ((D.mem_scale _ _).mp hr) ((E.mem_scale _ _).mp hr'))

theorem bound (D) (hd : D ∈ F.parts) :
    g D ≤ Strip.rect b ((base v.resPrime s.band).scale x hx) t := by
  refine (Strip.le_rect a.pos).mpr ⟨(a.flat D hd).onBand.mono ?_, (a.flat D hd).ceil⟩
  exact fun _ hr => (Band.mem_scale ..).mpr (F.sub D hd ((D.mem_scale ..).mp hr))

theorem simple : (F.parts.sup g).Simple := by
  refine ⟨(base v.resPrime s.band).scale x hx, ?_,
    ((Strip.le_rect a.pos).mp (Finset.sup_le a.bound)).1⟩
  exact mul_left_comm ..

end Fold.Active

/-! ## Capacity -/

namespace Frame

variable (T : Frame L P b)
variable (a : F.Active P j g t x hx)
include a

theorem sum_batch (I : Sector) :
    (T.mark F I j g).cap = ∑ D ∈ F.parts, ∑ i, (T.batch F I j g D i).cap := by
  rw [regroup, cap_tuple, Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => ?_
  have le (D) (_ : D ∈ F.parts) : T.batch F I j g D i ≤ T.F I (g D) :=
    T.joint_le _ _ _ _ _
  rw [T.cap_lit a.simple (T.le_F_sup _ _ le)]
  exact T.additive_split _ _ le a.separated

theorem cap_batch (I : Sector) (hj₀ : 1 ≤ j) (hj : j ≤ 2)
    (D) (hd : D ∈ F.parts) (i : s.Rows) :
    (T.batch F I j g D i).cap =
      (j:ℝ) * (F.group D i).card * (D.len * t : ℝ)
      - ((j:ℝ)^2 / x) * (D.width * F.collisions P D i) := by
  let : LinearOrder (ℕ × Gal(K/ℚ)) := IsWellOrder.linearOrder WellOrderingRel
  have high : (g D).High (D.scale x hx)
      ((j:ℝ)^2 * P.contacts (F.group D i) (Fold.channel v)) :=
    a.high D hd i
  rw [batch, T.cap_joint I
      (fun k hk => a.shifts_ok D hd _ ((F.group_mem).mp hk).1)
      (Fold.channel_inj v).injOn hj₀ hj high,
    (a.flat D hd).area, Band.len_scale, Band.width_scale, Fold.collisions]
  ring

theorem cap_mark [IsGalois ℚ K] (I : Sector) (hj₀ : 1 ≤ j) (hj : j ≤ 2) :
    (T.mark F I j g).cap =
      (j:ℝ) * Module.finrank ℚ K * s.band.len * t - ((j:ℝ)^2 / x) * F.loss P := by
  rw [T.sum_batch a, ← F.sum_len', Finset.mul_sum, Finset.sum_mul, Fold.loss,
    Finset.mul_sum, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun D hd => ?_
  simp_rw [T.cap_batch a I hj₀ hj D hd]
  rw [Finset.sum_sub_distrib, ← Finset.sum_mul, ← Finset.mul_sum, F.group_card,
    ← Finset.mul_sum, ← Finset.mul_sum]
  ring

end Frame

end OAI.NumberTheory.Beal.Jets
