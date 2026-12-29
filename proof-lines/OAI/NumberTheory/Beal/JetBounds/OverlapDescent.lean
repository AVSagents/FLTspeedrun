module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Beal.JetBounds.Mark
public import OAI.NumberTheory.Beal.JetBounds.Taper
@[expose] public noncomputable section
namespace OAI.NumberTheory.Beal.Jets
open ProbeCalculus Cone Filter NumberField ProbeCalculus.BProbe
variable {ι : Type} {u : Ultrafilter ι} {L : Series u}
open OAI.NumberTheory.Transcendence.Arith Spectral
variable {K : Type} [Field K] [NumberField K]
variable {v : FinPlace K} {P : Prism v.resPrime K} {s : Input K} {b : Budget v.resPrime}
section
variable (c : Clearing s v P) (T : Frame L P b) (I : Sector)
namespace Frame
def envelope (g : Strip b) := T.C.star c.a <| T.joint I 2 Finset.univ (fun σ => (0,σ)) g
theorem le_envelope g σ : T.C.star c.a (T.jet I (0,σ) 2 g) ≤ T.envelope c I g :=
  T.C.star_mono _ <| Finset.le_sup (f := fun σ => T.jet ..) <| Finset.mem_univ _
end Frame
namespace Clearing
/-- The envelope dominates a block profile. -/
theorem contains :
    ∃ B : ℝ, 0 ≤ B ∧
    ∀ {b : Budget v.resPrime}
      {ι : Type} {u : Ultrafilter ι} {L : Series u} (T : Frame L P b) (I : Sector) (g : Strip b),
      T.block I 0 2 (g.tilt B) ≤ T.envelope c I g := by
  obtain ⟨z, x, hz, hn, hd⟩ := P.bezout 0 c.a c.a_ne 2 (by decide)
  refine ⟨P.w (branch v 0 1) z, P.w_nonneg .., ?_⟩
  intro b ι u L T I g
  rw [← T.block_teich I _ _ _ hz hn,
    T.C.star_congr (T.C.kill_dvd (T.kill_block I (Nat.zero_le _) le_rfl g) hd)]
  refine (T.C.star_sum _ _ _).trans (Finset.sup_le fun σ _ => ?_)
  refine le_trans ?_ (T.le_envelope c I g σ)
  simpa only [Frame.jet, ← Coeff.star_mul] using T.C.star_anti (T.stable_block I 0 2 g)
      (dvd_mul_right ..)

/-- Capacity with the discriminant saving. -/
theorem discount :
    ∃ H : ℝ,
    ∀ {b : Budget v.resPrime}
      {ι : Type} {u : Ultrafilter ι} {L : Series u}
      (T : Frame L P b) (I : Sector) {g : Strip b} {D : Band},
      g.High D H →
      (T.envelope c I g).cap ≤
        Module.finrank ℚ K * (2*g.area - 2*(c.Z + s.δ v) * D.width)
          + 2 * (Real.log (v.abv (discr K))) * D.width := by
  let : LinearOrder (K →+* ℂ_[v.resPrime]) := IsWellOrder.linearOrder WellOrderingRel
  refine ⟨((2:ℕ):ℝ)^2 * P.contacts Finset.univ (fun σ => (0,σ)) +
    P.charge 2 Finset.univ (fun σ => (0,σ)) c.a, ?_⟩
  intro b ι u L T I g D hg
  simp only [Frame.envelope, T.cap_star_joint I (fun _ _ => (Nat.zero_le _))
    (fun _ _ _ _ he => congrArg Prod.snd he) (by decide) le_rfl
        (fun _ _ => c.a_ne _) hg, Prism.charge, c.a_w, Finset.sum_const, Finset.card_univ,
        Embeddings.card,
    nsmul_eq_mul, Nat.cast_ofNat]
  have he : -Real.log (v.abv (discr K)) ≤
      2 * P.contacts Finset.univ (fun σ => (0,σ)) := by
    simpa only [← discr_norm v, Prism.contacts, Prism.w, pow_zero, div_one,
        Finset.sum_neg_distrib, mul_neg] using neg_le_neg (P.contact_discr 0)
  have := D.width_pos
  linear_combination (2*D.width) * he
end Clearing
end

section
variable {Y : ι → Type} [∀ i, AddCommGroup (Y i)] [∀ i, Finite (Y i)] {I : Sector}
/-! ## Linear combinations with coefficients -/

namespace Coeff
variable {X : ι → Type} [∀ i, CommRing (X i)] {R : Type}
variable [CommRing R] (C : Coeff u R X) (f g : ∀ i, Y i →+ X i)


/-- Linear combination. -/
def row (x y : R) (i) : Y i →+ X i := (C.act x i).comp (f i) + (C.act y i).comp (g i)

omit [∀ i, Finite (Y i)] in
theorem row_apply (x y : R) (i) (a) :
    C.row f g x y i a = C.rep x i * f i a + C.rep y i * g i a := rfl

variable [∀ i, Finite (X i)] (Q : BProbe L I X)
theorem row_le (x y : R) : Q.pull (C.row f g x y) ≤ (C.star x Q).pull f ⊔ (C.star y Q).pull g := by
  simp only [star, pull_pull]
  exact pull_add_le _ _ _

theorem row_star (x y a : R) :
    (C.star a Q).pull (C.row f g x y) = Q.pull (C.row f g (a*x) (a*y)) := by
  rw [star, pull_pull]
  apply pull_congr
  filter_upwards [C.mul a x, C.mul a y] with i h k z
  simp [act_apply, row_apply, mul_add, h, k, mul_assoc]

theorem row_mod {x y x' y' a : R} (h : C.star a Q = ⊥) (hx : a ∣ x-x') (hy : a ∣ y-y') :
    Q.pull (C.row f g x y) ≤ Q.pull (C.row f g x' y') := by
  have hb := C.row_le f g Q (x-x') (y-y')
  rw [C.kill_dvd h hx, C.kill_dvd h hy, pull_bot, pull_bot, sup_idem, le_bot_iff] at hb
  have h : Q.pull (C.row f g x y) ≤ Q.pull (C.row f g (x-x') (y-y')) ⊔
      Q.pull (C.row f g x' y') := by
    refine (pull_congr _ ?_).trans_le (pull_add_le _ _ _)
    filter_upwards [C.add (x-x') x', C.add (y-y') y'] with i h k z
    rw [sub_add_cancel] at h k
    simpa only [Pi.add_apply, AddMonoidHom.add_apply, row_apply, h, k, add_mul] using
        add_add_add_comm ..
  rwa [hb, bot_sup_eq] at h
end Coeff

namespace Frame
variable (T : Frame L P b)
section Blocks
variable (I) {m : ℕ} {g h : Strip b}


theorem tilt_block (m j : ℕ) (g : Strip b) {x : P.R} {t : ℝ} (h : P.AtLeast x t) :
    T.C.star x (T.block I m j g) ≤ T.block I m j (g.tilt t) := by
  by_cases hx : x = 0
  · simpa only [hx, Coeff.star_zero] using bot_le
  rw [T.block_teich I _ _ (branch v m 1) h.1 hx]
  apply T.block_mono
  refine Strip.le_of_pos fun r hr => ?_
  simp only [Strip.tilt, Strip.lower]
  gcongr
  exact h.2 hx _

theorem ceil_block (m j : ℕ) {t : ℝ} (h : g.Ceil t) : (T.block I m j g).Ceil t :=
  (T.ceil_F I g h).of_le (T.block_le _ _ _ _)
end Blocks

/-! ## Band requests -/

variable (α β : ∀ i, Y i →+ T.X i)
/-- Requests on the linear rows of the slots. -/
def requests (I : Sector) (s : Input K) (D : Band) (U : ℝ) : BProbe L I Y :=
  Finset.univ.sup fun τ =>
    (T.jet I (branch v 0 τ) 2 (Strip.rect b D U)).pull
      (T.C.row α β (P.of (hot s v τ)) (P.of (cold s v τ)))

variable {D : Band} {A U H B : ℝ} (c : Clearing s v P)
/-- Common argument. -/
def common := T.C.row α β c.z (c.t₀ + P.xi 0 * c.t₁)
theorem cleared (R : Design b D (s.flag v) A U c.Z H B) :
    T.requests α β I s D U ≤
      (T.envelope c I R.g).pull (T.common α β c) := by
  refine Finset.sup_le fun τ _ => ?_
  let i := branch v 0 τ
  have ene : c.z ^ 2 ≠ 0 := fun he => by
    have := congrArg (P.ev i) he
    rw [map_pow, map_zero] at this
    exact pow_ne_zero _ (P.teich_ne c.teich c.ne _) this
  have ht : T.jet I i 2 (Strip.rect b D U) ≤ T.C.star (c.z^2) (T.jet I i 2 R.g) := by
    simpa only [T.jet_teich I _ _ (P.teich_pow c.teich _) ene, Prism.w_pow, c.w, Nat.cast_ofNat]
        using T.jet_mono I _ _ R.target
  refine (pull_mono _ ht).trans (le_trans ?_ (pull_mono _ (T.le_envelope c I _ (emb v τ))))
  rw [common, Coeff.row_star, Coeff.row_star]
  exact T.C.row_mod α β _ (T.kill_jet I (s := i) (Nat.zero_le _) le_rfl _) (c.alpha τ) (c.beta τ)

/-- Supply frame probes on a form up to height t. -/
def Covers (G : BProbe L I Y) (t : ℝ) := ∀ Q : BProbe .., Q.Ceil t → Q.pull α ≤ G

variable {α β} {G : BProbe L I Y}
variable (R : Design b D (s.flag v) A U c.Z H B)
/-- Extra first-layer request on β. -/
def extra (β : ∀ i, Y i →+ T.X i) := T.block I 0 1 R.extra |>.pull β

/-- Two shorter profiles. -/
def shorter : BProbe L I T.X := T.block I 0 1 R.h₁ ⊔ T.block I 0 2 R.h₂


theorem savings (ha : T.Covers α G <| A+(s.flag v).w/2)
    (hb : T.Covers β G <| A-(s.flag v).w/2) (h : T.block I 0 2 (R.g.tilt B) ≤ T.envelope c I R.g) :
    (T.requests α β I s D U).defect G ≤
      (T.envelope c I R.g).cap - Module.finrank ℚ K * (R.h₁.area + R.h₂.area)
       + Module.finrank ℚ K * (R.extra.area - R.free.area) := by
  refine (defect_triangle _ (T.extra c R β ⊔ G) _).trans <| add_le_add ?_ ?_
  refine (defect_mono (T.cleared α β c R)
    <| (show (T.shorter c R).pull (T.common α β c) ≤ T.extra c R β ⊔ G from by
      unfold shorter common extra
      refine (T.C.row_le _ _ _ _ _).trans (sup_le ?_ ?_)
      · apply le_sup_of_le_right
        have hz : T.C.star c.z (T.block I 0 2 R.h₁) ≤
            T.block I 0 2 (R.h₁.tilt c.Z) :=
          T.tilt_block I _ _ _ ⟨c.teich, fun _ i => (c.w i).ge⟩
        apply ha
        exact ((T.ceil_block I 0 2 R.alpha).of_le hz).of_le (T.C.star_mono _ (sup_le
            (T.block_one_le_two _ _ _) (T.block_mono I _ _ R.order)))
      refine (pull_mono _ (T.C.star_add _ _ _)).trans ?_
      have hk := T.kill_block I (Nat.zero_le _) (by decide : 1 ≤ 2) R.h₁
      rw [pow_one] at hk
      rw [pull_sup, Coeff.star_mul, Coeff.star_sup _ (P.xi 0), hk, bot_sup_eq, T.cancel_block]
      refine sup_le ?_ (le_sup_of_le_left (pull_mono _
        ((T.tilt_block I _ _ _ c.deriv).trans (T.block_mono I _ _ R.deriv))))
      rw [Coeff.star_sup, pull_sup]
      refine sup_le_sup ?_ ?_
      · exact pull_mono _ ((T.tilt_block I _ _ _ c.value).trans (T.block_mono I _ _ R.beta₁))
      · exact hb _ ((T.ceil_block I _ _ R.beta₂).of_le (T.tilt_block I _ _ _ c.value)))).trans <|
          (defect_pull_le ..).trans ?_
  rw [shorter, defect_of_ge, (show (T.block I 0 1 R.h₁ ⊔ T.block I 0 2 R.h₂).cap
      = Module.finrank ℚ K * (R.h₁.area + R.h₂.area) from by
    have hj : 1 ≤ b.n := le_trans (by decide) b.big
    have he := T.block_eq_ker I (Nat.zero_le _) hj R.h₁
    rw [pow_one] at he
    rw [T.C.cap_ker_sup he ((T.block_le _ _ _ _).trans (T.F_mono I R.order)), cancel_block,
      T.cap_block I (Nat.zero_le _) hj, T.cap_block I
          (Nat.zero_le _) hj, Nat.cast_one, one_mul, one_mul, add_comm, mul_add])]
  refine (sup_le ?_ ?_).trans h
  exact (T.block_one_le_two _ _ _).trans <| T.block_mono I _ _ R.shorter
  exact T.block_mono I _ _ <| R.order.trans R.shorter
  have hj : 1 ≤ b.n := le_trans (by decide) b.big
  rw [defect, sup_right_idem]
  refine (defect_mono le_rfl <| hb _ <| T.ceil_block I 0 1 R.cold).trans <| (defect_pull_le
    ..).trans ?_
  rw [defect_of_ge <| T.block_mono I _ _ R.free_le, T.cap_block I (Nat.zero_le _) hj,
    T.cap_block I (Nat.zero_le _) hj, Nat.cast_one, one_mul, one_mul, mul_sub]
end Frame

/-! ## Net band price -/

/-- Price of the slot requests after flag taps, for one frequency band. -/
def remainder (s : Input K) (v : FinPlace K) (A U : ℝ) (D : Band) : ℝ :=
  Module.finrank ℚ K * (2*(U-A)*D.len - (s.flag v).psi D - 2 * s.δ v * D.width)
    + 2 * Real.log (v.abv (discr K)) * D.width

/-- Condition for a budget, uniformly in the frame. -/
def Priced (s : Input K) (v : FinPlace K) : Prism v.resPrime K → Budget v.resPrime → ℝ → ℝ → Band →
    Prop :=
  fun P b A U D => ∀ {ι : Type} {u : Ultrafilter ι} {L : Series u} (T : Frame L P b)
    {I : Sector} {Y : ι → Type} [∀ i, AddCommGroup (Y i)] [∀ i, Finite (Y i)]
    {α β : ∀ i, Y i →+ T.X i} {G : BProbe L I Y},
    T.Covers α G (A+(s.flag v).w/2) →
    T.Covers β G (A-(s.flag v).w/2) →
    (T.requests α β I s D U).defect G ≤ remainder s v A U D

theorem eventually_priced s v (P : Prism v.resPrime K)
    {A} (hA : (s.flag v).w/2 ≤ A) D :
    ∀ᶠ U in atTop, ∀ᶠ b in ample v.resPrime, Priced s v P b A U D := by
  obtain ⟨c⟩ := Clearing.exists_clearing s ..
  rcases c.discount, c.contains with ⟨⟨H, discount⟩, ⟨B, hB, contains⟩⟩
  filter_upwards [Design.eventually v.resPrime D _ hA c.nonneg c.shift H hB] with U h
  filter_upwards [h] with b hd
  obtain ⟨R⟩ := hd
  intro ι u L T I Y _ _ α β G ha hb
  apply (T.savings c R ha hb <| contains T I R.g).trans
  apply (add_le_add (sub_le_sub_right (discount T I R.high) _) le_rfl).trans_eq
  rw [remainder]
  linear_combination Module.finrank ℚ K * R.net
end

namespace FlagOverlap
open ScaledModel (overlapCoords)
variable {I : Sector} {A U : ℝ}
/-! ## Coordinates and taps -/

abbrev Coord (s : Input K) (b : Budget v.resPrime) := overlapCoords s → b.alphabet K
def entry (r : s.Rows) : Coord s b →+ b.alphabet K := Pi.evalAddMonoidHom _ (.inl r)
def rows : Coord s b →+ (s.Rows → b.alphabet K) := AddMonoidHom.pi entry
def cipher (r : s.Rows) : Coord s b →+ b.alphabet K where
  toFun x := x (.inl r) - ∑ i, modO _ (s.L r i) * x (.inr i)
  map_zero' := by simp
  map_add' x y := by simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]; abel

def flag (f : Fin 2 → ℤ) : Coord s b →+ b.alphabet K where
  toFun x := ∑ i, (f i : b.alphabet K) * x (.inr i)
  map_zero' := by simp
  map_add' x y := by simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]

abbrev alpha s (b : Budget v.resPrime) : Coord s b →+ b.alphabet K := flag (s.flag v).α
abbrev beta s (b : Budget v.resPrime) : Coord s b →+ b.alphabet K := flag (s.flag v).β
theorem slot_eq τ x :
    entry (s.slot τ) x = cipher (s.slot τ) x +
      (modO _ (hot s v τ) * alpha s b x + modO _ (cold s v τ) * beta s b x) := by
  have he i : s.L .. = hot s .. * (s.flag v).α i + cold s v τ * (s.flag v).β i :=
    Flag.coords ..
  change x _ = x _ - ∑ i, modO _ _ * x _ +
    (_ * ∑ i, (s.flag v).α i * x _ +
     _ * ∑ i, (s.flag v).β i * x _)
  simp only [he, map_add, map_mul, map_intCast, add_mul, mul_assoc, Finset.sum_add_distrib,
     Finset.mul_sum, sub_add_cancel]

def listen (t : ℝ) (f : Coord s b →+ b.alphabet K) : BProbe L I fun _ => Coord s b :=
  tap t |>.pull fun _ => f
def taps (A U : ℝ) : BProbe L I fun _ => Coord s b := Finset.univ.sup (listen U <| cipher ·) ⊔
  (listen (A + (s.flag v).w/2) (alpha ..) ⊔ listen (A - (s.flag v).w/2) (beta ..))

/-! ## Markers -/

variable (T : Frame L P b)
def lit (f : Coord s b →+ b.alphabet K) i := T.lit i |>.comp f
theorem covers {Q : BProbe L I fun _ => Coord s b} f {t} : 0 ≤ t → listen t f ≤ Q → T.Covers
    (lit T f) Q t := by
  intro ht h R hr
  unfold lit
  simpa only [← pull_pull] using (pull_mono _ <| le_tap ht |>.mpr <| hr.pull ht _).trans h

def want I (U : ℝ) (D : Band) (τ : Gal(K/ℚ)) :=
  (T.jet I (branch v 0 τ) 2 <| Strip.rect b D U).pull <| lit T <| entry <| s.slot τ
def marker s I U := Finset.univ.sup <| want (s := s) T I U s.band
theorem cap_marker : (marker T s I U).cap = (T.mark s I 2 (Strip.rect b s.band U)).cap := by
  rw [← cap_pull (fun _ => rows) (T.mark s I 2 _)
    (Eventually.of_forall fun _ x => ⟨Sum.elim x 0, rfl⟩)]
  simp only [Frame.mark, pull_finset_sup, pull_pull]
  rfl

/-- The overlap meet over the high-precision alphabet, at floor zero. -/
def meet s I A U := marker T s I U ⊓ taps A U

/-! ## Defect -/

theorem supply_slot (hu : 0 ≤ U) (D : Band) :
    Finset.univ.sup (want T I U D) ≤ taps A U ⊔
      T.requests (lit T (alpha s b)) (lit T (beta s b)) I s D U := by
  refine Finset.sup_le fun τ _ => ?_
  let j := s.slot τ
  let f := lit T (cipher j)
  let g := T.C.row (lit T (alpha s b)) (lit T (beta s b)) (P.of (hot s v τ)) (P.of (cold s v τ))
  have he : ∀ᶠ i in u, ∀ x, lit T (entry j) i x = (f+g) i x := by
    filter_upwards [T.compatible (hot s v τ), T.compatible (cold s v τ)] with i h1 h2 x
    have lp (a) : lit T a i x = T.literal i (a x) := rfl
    simp only [f, g, lp, j, Pi.add_apply, AddMonoidHom.add_apply, Coeff.row_apply,
      slot_eq, map_add, map_mul, h1, h2]
  refine (pull_congr _ he).trans_le ((pull_add_le _ _ _).trans (sup_le_sup ?_ ?_))
  · apply covers T _ hu
    · exact le_sup_of_le_left (Finset.le_sup_of_le (Finset.mem_univ j) le_rfl)
    · exact T.ceil_jet _ _ _ ((Strip.le_rect hu).mp le_rfl).2
  · exact Finset.le_sup_of_le (Finset.mem_univ τ) le_rfl


/-- Target overlap. -/
def gain (s : Input K) (v : FinPlace K) (A loss : ℝ) : ℝ :=
  Module.finrank ℚ K * (2 * s.band.len * A + (s.flag v).psi s.band +
    2 * s.band.width * s.δ v) -
    2 * s.band.width * Real.log (v.abv (discr K)) - 4 * loss

theorem eventually_gain [IsGalois ℚ K] P
    (hA : (s.flag v).w/2 ≤ A) :
    ∀ᶠ U in atTop, ∀ᶠ b in ample v.resPrime,
      ∀ {ι} {u : Ultrafilter ι} {L : Series u} (T : Frame L P b) I,
        gain s v A (Marker.loss s P) ≤ (meet T s I A U).cap := by
  filter_upwards [eventually_priced s v P hA s.band, Marker.eventually_active s P 2 1 one_pos]
    with U hp ha
  filter_upwards [hp, ha] with b price active
  simp at active
  intro ι u L T I
  have hd : (marker T s I U).defect (taps A U) ≤ remainder s v A U s.band := by
    refine (defect_mono (supply_slot T (A := A) active.flat.1 s.band) le_rfl).trans ?_
    rw [sup_comm, defect, sup_right_idem, ← defect]
    apply price T
    · apply covers
      · linarith only [hA, (s.flag v).w_nonneg]
      · exact le_sup_of_le_right le_sup_left
    · exact covers T _ (sub_nonneg.mpr hA) (le_sup_of_le_right le_sup_right)
  rw [defect_inf, cap_marker, T.cap_mark active I (by decide) le_rfl, remainder] at hd
  grind [gain, meet]


section
omit [NumberField K]
def lower {n n' : ℕ} {α : Type} (h : n ∣ n') (i : ι) : (α → ModO K n') →+ (α → ModO K n) :=
  AddMonoidHom.pi (fun k => (down h i).comp (Pi.evalAddMonoidHom _ k))
theorem surj_lower {n n' : ℕ} (α : Type) (h : n ∣ n') :
    ∀ᶠ (i : ι) in u, Function.Surjective (lower (K := K) (α := α) h i) :=
  Eventually.of_forall fun _ => (surj_reduce h).comp_left


end

def mulAll (n : ℕ) (i : ι) : Coord s b →+ Coord s b :=
  AddMonoidHom.pi (fun k => (mulBy (n : 𝓞 K) i).comp (Pi.evalAddMonoidHom _ k))

variable (T : Frame L P b)
theorem kill_jet {i} (hi : i.1 ≤ b.shifts)
    {g e} (hl : g.Low <| e * threshold v.resPrime i.1) :
    T.C.star (v.resPrime.val ^ (e*2) : ) (T.jet I i 2 g) = ⊥ := by
  rw [Nat.cast_pow, pow_mul, T.C.star_congr <| T.C.kill_dvd (T.C.kill_down (T.jet_le I i 2 g) <|
    T.kill_teich_p_pow I _ _ hl) <| (dvd_of_eq (sub_sub_cancel ..).symm).trans <|
      sub_dvd_pow_sub_pow ..]
  exact T.C.kill_dvd (T.kill_jet I hi le_rfl g) <| pow_dvd_pow_of_dvd ((P.xi_def i.1 ▸ P.eta_dvd_xi
    i).trans <| sub_dvd_pow_sub_pow ..) 2

/-- Descend to precision fixed from U. -/
theorem descend (hu : 0 ≤ U)
    {e : ℕ} (h : s.band.hi * U ≤ e * Real.log v.resPrime.val)
    hd :
    ∃ Q : BProbe L I (fun _ => overlapCoords s → ModO K (v.resPrime.val ^ (e*2))),
      Q.pull (lower hd) = meet T s I A U ∧ Q.Ceil U := by
  have ceil : (marker T s I U).Ceil U :=
    ceil_finset_sup hu fun _ _ =>
      (T.ceil_jet I _ 2 ((Strip.le_rect hu).mp le_rfl).2).pull hu _
  refine exists_descend (ceil.of_le inf_le_left) (lower hd) (fun _ => (surj_reduce hd).comp_left)
    (mulAll (v.resPrime.val ^ (e*2))) ?_ ?_
  swap
  · intro i x hx
    choose y hy using fun k => down_ker hd i (x k) (congrFun hx k)
    exact ⟨y, funext hy⟩
  refine le_bot_iff.mp ((pull_mono _ inf_le_left).trans ?_)
  simp only [marker, pull_finset_sup]
  refine Finset.sup_le fun τ _ => ?_
  let i := branch v 0 τ
  let a := v.resPrime.val ^ (e*2)
  have hl : (Strip.rect b s.band U).Low (e * threshold v.resPrime 0) := by
    obtain ⟨onD, hc⟩ := (Strip.le_rect (b := b) (D := s.band) hu).mp le_rfl
    exact (onD.low hc).mono (by rwa [threshold_zero])
  let Q := T.jet I i 2 (Strip.rect b s.band U)
  have hk : (Q.pull T.lit).pull (mulBy (a : 𝓞 K)) = ⊥ := by
    rw [T.lit_mulBy, map_natCast, kill_jet T (i := i) (Nat.zero_le _) hl, pull_bot]
  have he := congrArg (fun q => q.pull (fun _ => entry (s.slot τ))) hk
  simp only [pull_pull, pull_bot] at he
  rw [want, pull_pull]
  exact he.le
end FlagOverlap
end OAI.NumberTheory.Beal.Jets
