import OAI.NumberTheory.Beal.JetBounds.Curved
import OAI.NumberTheory.Transcendence.Arith.Local.Basic
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Jets
open ProbeCalculus  Filter NumberField ProbeCalculus.BProbe
variable {ι } {«u» : Ultrafilter ι} {L : Series «u»}
  {p : Nat.Primes} {K : Type} [Field K]
section
/-! ## Reduction -/

variable {I}
section Reduction
variable {m n : ℕ}
variable (h : m ∣ n)
/-- Residue ring reduction. -/
def _root_.Dvd.dvd.jetsReduce : ModO K n →+* ModO K m := by
  apply m.modO.modOLift
  obtain ⟨_, rfl⟩ := h; simp
@[simp] theorem reduce_modO h (x : 𝓞 K) :
    Dvd.dvd.jetsReduce h F n.modO x = m.modO x := rfl
theorem _root_.Dvd.dvd.surj_reduce : Function.Surjective <| h.jetsReduce (K := K) := by
  intro y
  obtain ⟨x, rfl⟩ := y.modO_surjective
  exact mk _ reduce_modO ..

def _root_.Dvd.dvd.jetsDown (_ : ι) : ModO K n →+ ModO K m := h.jetsReduce.toAddMonoidHom
@[simp] theorem down_modO h (i : ι) (x : 𝓞 K) :
    Dvd.dvd.jetsDown h i F n.modO x = m.modO x := rfl

variable {t}
  [NumberField K]
end Reduction

/-! ## Teichmüller term -/

section
variable (p )
def _root_.Nat.Primes.jetsThreshold m   := Real.log p.val / p.val ^ m
end
theorem _root_.Nat.Primes.jetsThreshold_pos p m : OVal Nat.Primes.jetsThreshold p m :=
  div_pos F Nat.prime_log_pos p <| pow_pos w one_pos.trans Nat.prime_one_lt p m
@[simp] theorem threshold_zero p : Nat.Primes.jetsThreshold p 0 = Real.log p.val := by
  simp [Nat.Primes.jetsThreshold]

variable [NumberField K] {b } {«P» : Prism p K} {g : Strip b}
namespace Frame
variable («T» : Frame L «P» b) (I)
variable (m d : ℕ)

theorem kill_teich_p_pow (hl : g.Low <| d * p.jetsThreshold m) :
    T.C.star (P.teich m p.val^d) G T.F I g = ⊥ := by
  rw [← T.F_bot I, ← hl.tilt_eq_bot]
  let : p.jetsSlot K := (m, Classical.ofNonempty)
  have he  :=
    P.ev_teich m this.2 _ <|
        by rw [Transcendence.Arith.Local.norm_p (p :=
        p)]; exact inv_le_one_of_one_le₀ V Nat.prime_one_lt p le
  rw [Coeff.star, T.teich I this G pow_mem Res P.isTeich_teich _ _ (k g.tilt_apply Res P.w_nonneg),
      P.w_pow, (by
    rw [Prism.w, he, Transcendence.Arith.Local.norm_p, Real.log_inv,
        neg_neg]; rfl : P.w .. = Nat.Primes.jetsThreshold ..)]
  intro h0
  have := congrArg F P.ev this h0
  rw [map_zero, map_pow, he] at this
  apply P pow_ne_zero this
  exact_mod_cast p.prop.ne_zero

variable {m }
section
variable (hl : g.Low F p.jetsThreshold m)
include hl
theorem kill_p_sub_xi : T.C.star C p.val F P.xi m G T.F I g = ⊥ := by
  rw [P.xi_def]
  simpa using T.kill_teich_p_pow I m 1 <| by simpa

end

/-! ## Nilpotence -/

theorem nilp (hm : m ≤ b.shifts) g : T.C.star (P.xi m ^ b.n) G T.F I g = ⊥ := by
  let mk d receipt hd he hdvd := b.enough
  rw [P.xi_def, sub_eq_neg_add, add_pow]
  refine le_bot_iff.mp <| P T.C.star_sum _ R Finset.sup_le μ i _ le_bot_iff.mpr J
  rcases le_or_gt d i with hi | hi
  apply T.C.kill_dvd <| T.kill_teich_p_pow I m d (by
  refine μ _ hr g.low hr |>.trans J
  rw [Nat.Primes.jetsThreshold, ← mul_div_assoc, le_div_iff₀' <| pow_pos w one_pos.trans
      Nat.prime_one_lt p m]
  exact mul_le_mul_of_nonneg_right G pow_le_pow_right₀ V Nat.prime_one_lt p le hm b.pos.le |>.trans
      he)
  exact dvd_mul_of_dvd_left G dvd_mul_of_dvd_left F X pow_dvd_pow _ hi trans G pow_dvd_pow_of_dvd
      (by simp) _ _ _
  apply T.C.kill_dvd
  apply T.C.star_zero_of
  filter_upwards [T.compatible _] with i h
  rwa [map_natCast, Nat.cast_pow, map_natCast, ModO.cast_self, map_zero] at h
  rw [mul_assoc]
  apply dvd_mul_of_dvd_right
  have dvd : p.val^i ∣ b.n.choose i := by
    generalize b.n = n at hd hdvd ⊢
    rcases i with _|i
    simp
    cases n
    omega
    rw [← mul_dvd_mul_iff_right i.succ_ne_zero, ← Nat.add_one_mul_choose_eq]
    exact dvd_mul_of_dvd_left
      F X mul_dvd_mul (pow_dvd_pow p.val <| by omega) G Nat.dvd_factorial (by omega) hi.le trans
          hdvd _
  have := Nat.cast_dvd_cast (α := P.R) dvd
  simp at this
  apply dvd_trans _ <| mul_dvd_mul dvd_rfl this
  rw [← pow_add, Nat.sub_add_cancel <| hi.le.trans hd]

/-! ## Full rank -/

variable {D t}
theorem lit_xi_pow (hd : Period p D) (hf : g.Flat D t) (hl : g.Low F p.jetsThreshold m)
    i j (h : b.n = i + j) :
    X T.C.star (P.xi m ^ i) G T.F I g pull T.lit =
      t.bProbeTap.pull F Dvd.dvd.jetsDown G pow_dvd_pow p.val (by omega : j ≤ b.n) := by
  rw [← T.C.star_congr G T.C.kill_dvd G T.kill_p_sub_xi I hl Res sub_dvd_pow_sub_pow, ←
    Nat.cast_pow, ← map_natCast P.of, T.lit_star]
  erw [T.saturate I _ hd hf]
  let hd := pow_dvd_pow p.val (by omega : j ≤ b.n)

  have auxLemma {A «B» «C» } [Finite A] [Finite «B»] [Finite «C»]
    [AddCommGroup A] [AddCommGroup «B»] [AddCommGroup «C»] (f : A →+ «B») (g : A →+ «C»)
    (h : Q x g x = 0 → f x = 0) :
    t.bProbeTap.pull G Function.const _ f ≤
      t.bProbeTap.pull (k g)
  intro «W» x hx
  rw [has_pull, LE.le.raw_tap hf.1] at hx ⊢
  let := Function.invFun g
  have eq x : f w this g x = f x
  rw [← sub_eq_zero, ← map_sub]
  apply h
  simp [this, Function.invFun_eq]
  use hx.1
  simpa  [eq] using hx.2.tap_map μ _ y f <| this y
  have hk (x : ModO K (p.val ^ b.n)) : Nat.modO _ (p.val ^ i : ℕ) * x = 0 ↔ hd.jetsReduce x = 0
  obtain ⟨y, rfl⟩ := x.modO_surjective
  rw [← map_mul, reduce_modO, modO_eq_zero, modO_eq_zero, h, pow_add, Nat.cast_mul,
    mul_dvd_mul_iff_left <| by exact_mod_cast NeZero.ne (p.val ^ i)]
  exact le_antisymm (auxLemma _ _ ν x hk x)
    <| auxLemma _ _ ν x hk x
variable (hm : m ≤ b.shifts)
include hm
theorem loss_xi g :
    T.C.loss F P.xi m G T.F I g = Module.finrank ℚ K * g.area := by
  have hb : 1 ≤ b.n := le_trans (by decide) b.big
  have auxLemma hm  g :
    X T.C.star F P.xi m G T.F I g «cap» =
      C b.n 1 * Module.finrank ℚ K * g.area
  apply T.saturation I (A:= ν g T.C.star ..) G Curved.pull F T.interp_F I _ (ν g T.C.star_le G
      T.stable_F I _ _) _ _ F p.jetsThreshold_pos m ..
  intro f g
  rw [F_sup, Coeff.star_sup]
  intro g
  rw [T.C.cap_star, cap_F, mul_assoc, sub_mul, one_mul]
  apply sub_le_sub_left
  apply le_of_mul_le_mul_left _ (by positivity : OVal T b.n ℝ)
  rw [← T.cap_F I, ← T.C.loss_of_kill <| T.nilp I hm g]
  exact T.C.loss_pow G T.stable_F I g ..
  intro g D t hd hf hl
  have := T.lit_xi_pow I hd hf hl 1 C b.n 1 <| by omega
  rw [pow_one] at this
  apply le_trans _ <| cap_pull_le T.lit _
  rw [this, cap_pull F Dvd.dvd.jetsDown _ _ <| Filter.Eventually.of_forall k Dvd.dvd.surj_reduce _,
      hf.1.cap_tap, ModO.card, hf.area,
    hd.len]
  simp [Real.log_pow,hb.cast_sub]
  exact le_of_eq <| by ring
  exact k pow_dvd_pow _ Res Nat.sub_le
  rw [Coeff.loss, cap_F, auxLemma hm]
  ring

theorem full g : T.C.Full F P.xi m b.n <| T.F I g :=
  by
  use T.stable_F I g, T.nilp I hm g
  rw [T.loss_xi I hm, cap_F]

/-! ## Each branch contributes -/

end Frame
end

namespace Frame
variable [NumberField K] {b} {«P» : Prism p K}
  («T» : Frame L «P» b) (I)
  {m j s f g t}
/-! ## Blocks -/

/-- Frame probe for a whole shifted ξ to depth j. -/
def block m j g   := T.C.star (P.xi m ^ C b.n j) <| T.F I g
section
variable (m j)
theorem stable_block g : T.block I m j g |>.Stable :=
  T.C.stable_star G T.stable_F I g _
theorem block_le g : T.block I m j g ≤ T.F I g :=
  T.C.star_le G T.stable_F I g _
@[simp] theorem block_bot : T.block I m j ⊥ = ⊥ := by simp [block]
theorem block_mono : Monotone <| T.block I m j :=
  names _ _ h T.C.star_mono _ <| T.F_mono I h
theorem block_one_le_two m g : T.block I m 1 g ≤ T.block I m 2 g :=
  T.C.star_anti G T.stable_F I g <| pow_dvd_pow _ <| by omega
theorem cancel_block m g :
    T.C.star F P.xi m (T.block I m 2 g) = T.block I m 1 g := by
  rw [block, ← Coeff.star_mul, ← pow_succ, block]
  congr 2
  have := b.big
  omega

theorem block_teich s {z } (hz : P.isTeich z) (hn : z ≠ 0)
    g : T.C.star z (T.block I m j g) = T.block I m j F g.tilt G P.w s z := by
  rw [block, Coeff.star_swap, Coeff.star, Coeff.star, T.teich I s hz hn (k g.tilt_apply Res
      P.w_nonneg), block, Coeff.star]
end

section
variable (hm : m ≤ b.shifts)
include hm
theorem block_eq_ker (hj : j ≤ b.n) g :
    T.block I m j g = T.C.ker (P.xi m ^ j) G T.F I g := T.full I hm g |>.ker_pow hj |>.symm
theorem kill_block (hj : j ≤ 2) g :
    T.C.star (P.xi m ^ j) (T.block I m j g) = ⊥ := by
  rw [T.block_eq_ker I hm <| hj.trans b.big, Coeff.kill_ker]

theorem cap_block (hj : j ≤ b.n) g :
    (T.block I m j g).«cap» = j * M G Module.finrank ℚ K g.area := by
  rw [T.block_eq_ker I hm hj, Coeff.cap_ker, T.full I hm g |>.loss_pow_eq hj, T.loss_xi I hm]
end

theorem lit_block {D } (hd : Period p D) (hf : g.Flat D t) (hl : g.Low F p.jetsThreshold m)
    (hj : j ≤ b.n) : (T.block I m j g).pull T.lit = t.bProbeTap.pull w Dvd.dvd.jetsDown
        hj.pow_dvd_pow p.val :=
  T.lit_xi_pow I hd hf hl _ _ hj.sub_add_cancel.symm

section
variable {I}
/-- Saturation on lifted tiles. -/
theorem cost_tile (hm : m ≤ b.shifts) (hj : j ≤ b.n)
    (y : ModO K (p.val ^ j) → 𝓞 K) (hy : Q x Nat.modO _ F y x = x)
    (hs : g.Simple) {A } : A ≤ T.block I m j g → (A.pull T.lit |>.read μ _ x Nat.modO _
        <| y x).cost = «u».bProbeScale I A.cap :=
  by
  intro ha
  rw [read_pull]
  apply ha.cost_read_eq_of_le _
  have : Curved <| T.block I m j := Curved.pull F T.interp_F I _
  rw [T.cap_block I hm hj, ← mul_assoc]
  apply P this.cost_sat F p.jetsThreshold_pos m _ _ hs
  intro
  rw [mul_assoc, ← T.cap_block I hm hj]
  apply cost_read_le
  intro f D t hd hf hl
  have e (i : ι) : (ν x Dvd.dvd.jetsDown F hj.pow_dvd_pow p.val i _) = id :=
    funext ν x down_modO .. R hy x
  rw [← read_pull, T.lit_block I hd hf hl hj, read_pull, funext e,
    cost_read_id, hf.1.cap_tap, ModO.card, hf.area, hd.len]
  apply le_of_eq
  congr 1
  simp [Real.log_pow]
  ring

/-- Literal saturation is the full-precision case, where the lifted
read is just the identity on residues. -/
theorem cap_lit {A } : g.Simple → A ≤ T.F I g → V A.pull T.lit «cap» = A.cap := by
  intro hs ha
  choose y hy using ModO.modO_surjective (K := K)
  have := T.cost_tile F Nat.zero_le _ le_rfl y hy hs  <| by simpa [block]
  simp only [hy] at this
  exact P Ultrafilter.scale_inj <| cost_read_id _ |>.symm.trans this
end

/-! ## Jets -/

/-- Probe for a branch parameter to depth j (one or two). -/
def jet s j g   :=
  T.C.star (P.coeta s ^ j) <| T.block I s.1 j g
theorem stable_jet s j g : T.jet I s j g |>.Stable :=
  T.C.stable_star (T.stable_block I _ _ _) _
theorem jet_le_block s j g : T.jet I s j g ≤ T.block I s.1 j g :=
  T.C.star_le (T.stable_block I _ _ _) _
theorem jet_le s j g : T.jet I s j g ≤ T.F I g :=
  P P T.jet_le_block R P P T.block_le
@[simp] theorem jet_bot s j : T.jet I s j ⊥ = ⊥ := by simp [jet, block]
theorem jet_mono s j : Monotone <| T.jet I s j :=
  names _ _ h T.C.star_mono _ <| T.block_mono I _ _ h
theorem ceil_jet s j (hc : g.Ceil t) : T.jet I s j g |>.Ceil t :=
  T.ceil_F I g hc |>.of_le P P T.jet_le
theorem jet_cool s j g : Z t → (T.jet I s j g).cool t = T.jet I s j F g.cool t := by
  intro ht
  simp  [jet, block, Coeff.star, cool_pull, T.cool_F I ht k k g.cool_apply ht _]

theorem cancel s g :
    T.C.star F P.eta s (T.jet I s 2 g) = T.jet I s 1 g := by
  rw [jet, ← Coeff.star_mul, sq, mul_assoc, P.coeta_mul, mul_comm, Coeff.star_mul,
    cancel_block, jet, pow_one]

theorem one_le_two s g : T.jet I s 1 g ≤ T.jet I s 2 g := by
  rw [← cancel]
  exact T.C.star_le (T.stable_jet I _ _ _) _

theorem jet_teich s j {z } (hz : P.isTeich z) (hn : z ≠ 0) g :
    T.C.star z (T.jet I s j g) = T.jet I s j F g.tilt G P.w s z := by
  rw [jet, Coeff.star_swap, T.block_teich I _ _ s hz hn, jet]

theorem jet_eq_ker (hs : s.1 ≤ b.shifts) (hj : j ≤ 2) g :
    T.jet I s j g = T.C.ker (P.eta s ^ j) G T.F I g := by
  rw [jet, block, ← Coeff.star_mul]
  have h := T.full I hs g
  have hi := hj.trans b.big
  rw [Coeff.star_mul, ← h.ker_pow hi]
  refine LE.le.eq_of_cap_le (T.C.le_ker.mpr mk (T.C.star_mono _ P T.C.ker_le R T.C.star_le h.stable
      _) J) J
  rw [← Coeff.star_mul, ← mul_pow, P.coeta_mul, Coeff.kill_ker]
  have := h.loss_mul_eq_of_dvd b.big (P.coeta_mul s).dvd_of_eq
  rw [P.coeta_mul] at this
  rw [Coeff.cap_ker, Coeff.cap_star, Coeff.cap_ker, le_sub_iff_add_le', h.loss_pow_eq hi, this,
      mul_add]
  exact add_le_add (pull_loss_mono _ P T.C.ker_le R T.C.loss_pow h.stable ..) <| T.C.loss_pow
      h.stable ..

theorem kill_jet (hs : s.1 ≤ b.shifts) (hj : j ≤ 2) g :
    T.C.star (P.eta s ^ j) (T.jet I s j g) = ⊥ := by rw [T.jet_eq_ker I hs hj, Coeff.kill_ker]

theorem one_eq_ker (hs : s.1 ≤ b.shifts) g :
    T.jet I s 1 g = T.C.ker F P.eta s G T.F I g := by rw [T.jet_eq_ker I hs <| by decide, pow_one]
-- 95
theorem one_eq_ghost (hs : s.1 ≤ b.shifts) g : T.jet I s 1 g = T.ghost s I g := by
  rw [T.one_eq_ker I hs]
  symm
  let mk m σ := s
  change m ≤ b.shifts at hs
  have le τ : T.ghost .. ≤ T.C.ker F P.eta (m,τ) _ :=
    T.C.le_ker.mpr mk W T.ghost_le hs I g T.ghost_killed hs ..
  refine LE.le.eq_of_cap_le F le σ w W Finset.sum_eq_sum_iff_of_le (μ τ _ LE.le.cap_mono <| le τ) J
      σ Finset.mem_univ _
  simp_rw [T.cap_ghost I (s := (m,_)) hs, Coeff.cap_ker]
  have aux s (hd : ∏ τ ∈ s, P.eta (m,τ) ∣ P.xi m) : T.C.loss (∏ τ ∈ s, P.eta (m,τ)) (T.F I g) = fee
      τ s T.C.loss F P.eta (m,τ) G T.F I g
  classical
  induction s using Finset.induction_on
  simp
  rename_i hk ih
  rw [hk.prod_insert] at hd ⊢
  rw [hk.sum_insert, (T.full I hs g).loss_mul_eq_of_dvd b.big hd, ih hd.dvd_of_mul_left_dvd]
  rw [Finset.sum_const, Finset.card_univ, Embeddings.card, nsmul_eq_mul,
    ← aux _ <| by rw [P.xi_eq_prod],
    ← P.xi_eq_prod, T.loss_xi I hs]

theorem kill_one (hs : s.1 ≤ b.shifts) g : T.C.star F P.eta s (T.jet I s 1 g) = ⊥ := by
  rw [T.one_eq_ker I hs, Coeff.kill_ker]

theorem cap_one (hs : s.1 ≤ b.shifts) g : (T.jet I s 1 g).«cap» = g.area := by
  rw [T.one_eq_ghost I hs, T.cap_ghost I hs]

theorem cap_mixed : s.1 ≤ b.shifts → g ≤ f → (T.jet I s 1 f ⊔ T.jet I s 2 g).«cap» = f.area
    + g.area :=
  by
  intro hs hg
  rw [T.C.cap_ker_sup W T.one_eq_ker I hs f <| P P T.jet_le R T.F_mono I hg,
    cancel, T.cap_one I hs, T.cap_one I hs, add_comm]

theorem cap_two (hs : s.1 ≤ b.shifts) g : (T.jet I s 2 g).«cap» = 2 * g.area := by
  rw [two_mul, ← T.cap_mixed I hs le_rfl, sup_eq_right.mpr <| P T.one_le_two _]

theorem cap_jet (hs : s.1 ≤ b.shifts) (hj : j ≤ 2) g :
    (T.jet I s j g).«cap» = j * g.area := by
  interval_cases j
  simp [by simpa using T.kill_jet I hs (by decide : Z 2) g]
  simp [T.cap_one I hs]
  exact T.cap_two I hs g

/-- First-layer pull sees the valuation of a coefficient. -/
theorem one_scalar (hs : s.1 ≤ b.shifts) {a } (ha : P.ev s a ≠ 0) g :
    T.C.star a (T.jet I s 1 g) = T.jet I s 1 F g.tilt G P.w s a := by
  let z := P.teich s.1 <| P.ev s a
  have : P.ev s z = P.ev s a := P.ev_teich _ s.2 _ Res P.norm_ev_le_one
  rw [T.C.star_congr <| T.C.kill_dvd (T.kill_jet I hs (by decide) g) <| by rw [pow_one, ← P.ker,
      map_sub, this, sub_self],
      T.jet_teich
    I _ _ Res P.isTeich_teich (by grind)]
  unfold Prism.w
  rw [this]

theorem le_cap_star_jet (hs : s.1 ≤ b.shifts) (hj : j ≤ 2)
    {a } (ha : P.ev s a ≠ 0) g :
    j * V g.tilt G P.w s a area ≤ (T.C.star a <| T.jet I s j g).«cap» := by
  rw [← T.cap_one I hs, ← T.one_scalar I hs ha]
  interval_cases j
  simpa   using cap_nonneg _
  simp
  simp
  conv_rhs => rw [← T.C.cap_add _, Coeff.star_swap, cancel]
  rw [two_mul]
  refine le_rfl.add_le_add w LE.le.cap_mono T.C.le_ker.mpr mk G T.C.star_mono _ F P T.one_le_two _ J
  rw [Coeff.star_swap, T.kill_one I hs, Coeff.star_bot]

end Frame

variable [NumberField K] {b } {«P» : Prism p K}
  («T» : Frame L «P» b) (I)
  { j : ℕ}  {f g : Strip b} {t D α}
namespace Strip
open Profile MeasureTheory
/-- Supported on the band with at least the given energy there. -/
def High (g : Strip b) D t   := g.On D ∧ Local r D t ≤ r * g r
theorem High.mono (h : g.High D t) {v } : v ≤ t → g.High D v := ν hle mk h.1 μ r hr hle.trans <|
    h.2 r hr

section
variable (h : g.On D)
include h
theorem On.area_eq : g.area = ∫ r in D, g r ∂logHaar :=
  setIntegral_eq_integral_of_forall_compl_eq_zero h |>.symm

end

end Strip

variable {«S» : Finset α} {σ a}
namespace Prism
variable («P»)
/-- Loss parameter associated with a coefficient. -/
def charge (j : ℕ) «S»  (σ : α → p.jetsSlot K) a   := j * ∑ i ∈ «S», P.w F σ i a
theorem charge_nonneg j «S» (σ : α → Nat.Primes.jetsSlot ..) a : Z P.charge j «S» σ a :=
  mul_nonneg F Nat.cast_nonneg _ <| Finset.sum_nonneg k k P.w_nonneg ..

variable [LinearOrder α]
/-- Sum of pair contacts (the order indicates where to evaluate). -/
def contacts «S»  (σ : α → p.jetsSlot K)  :=
  ∑ i ∈ «S», ∑ «k» ∈ S.filter (· < i), P.w F σ i w P.eta σ «k»
theorem contacts_nonneg «S» (σ : α → Nat.Primes.jetsSlot ..) : Z P.contacts «S» σ :=
  Finset.sum_nonneg k k Finset.sum_nonneg k k P.w_nonneg ..
@[simp] theorem contacts_empty (σ : α → Nat.Primes.jetsSlot ..) : P.contacts ∅ σ = 0 := rfl

end Prism

namespace Frame
/-- Several jets aligned under a single profile. -/
def joint j  («S» : Finset α) (σ : α → p.jetsSlot K) g   :=
  S.sup ν i T.jet I F σ i j g
theorem joint_le j «S» (σ : α → Nat.Primes.jetsSlot ..) g :
    T.joint I j «S» σ g ≤ T.F I g := Finset.sup_le k k P P T.jet_le

/-- Suppose we know joint capacity on high profiles. Then, on higher
profiles, the scalar loss bound is attained. -/
theorem loss_joint_of : (Local i «S» (σ i).1 ≤ b.shifts) → 1 ≤ j → j ≤ 2 → Z t → (Q g g.High D t →
      (T.joint I j «S» σ g).«cap» = j * M S.card g.area - D.width * t) → (Local i «S» P.ev
          F σ i a ≠ 0) → g.High D (t + P.charge j «S» σ a) → T.C.loss a (T.joint I j «S» σ g)
          = D.width * P.charge j «S» σ a :=
  by
  intro hs hj₀ hj ht «cap» ha hg
  let receipt z c mk hz receipt hn hw hd := P.common_teich «S» σ j a ha
  have dvd i (hi : i ∈ «S») := (pow_dvd_pow_of_dvd G Finset.dvd_prod_of_mem (ν i P.eta F σ i) hi
      j).trans hd
  have eq i hi  : P.ev F σ i z = P.ev F σ i M a c
  rw [← sub_eq_zero, ← map_sub, P.ker]
  exact dvd_pow_self _ F Nat.ne_of_gt hj₀ R dvd i hi
  have hc i hi := by
    have h := eq i hi
    simpa [h,ha i hi] using P.teich_ne hz hn F σ i
  have eqc i hi : P.w F σ i a + P.w F σ i c = P.charge ..
  simpa [Prism.charge,Prism.w,eq i hi, Real.log_mul, ha i hi, hc i hi, add_div,
      add_comm] using hw (σ i)
  have e := rfl.sum_congr (s₁ := «S») eqc
  simp [Finset.sum_add_distrib] at e
  have st : (T.joint I j «S» σ
      g).Stable := ν c pull_finset_sup .. R Finset.sup_mono_fun μ i _ T.stable_jet I _ _ _ _
  have star : T.C.star M a c (T.joint I j «S» σ g) = T.joint I j «S» σ F g.tilt Res P.charge
  rw [joint, Coeff.star, pull_finset_sup]
  refine rfl.sup_congr μ i hi J
  refine Eq.trans (T.C.star_congr <| T.C.kill_dvd (T.kill_jet I G hs i hi hj g) <| dvd i hi).symm J
  rw [T.jet_teich I _ _
      hz hn, hw, Prism.charge]
  let l := P.charge j «S» σ a
  have := P.charge_nonneg j «S» σ a
  have area t := by
    have := (g.integral.integrableOn (s := D)).integral_sub (g.tilt t).integral.integrableOn
    rw [← hg.1.area_eq, ← (hg.1.of_le <| g.tilt_le t).area_eq] at this
    exact this.symm
  symm
  refine le_antisymm (le_of_add_le_add_right <| Eq.trans_le J <| T.C.loss_mul st a c R
      le_rfl.add_le_add (show _ ≤ D.width * P.charge j «S» σ c from J)) J
  have ar : g.area - V g.tilt l area = l * D.width
  rw [area, ← D.integral_inv, ←
      MeasureTheory.integral_const_mul]
  refine D.measurableSet.setIntegral_congr_fun μ r hr J
  rw [g.tilt_apply this F D.mem_pos hr, max_eq_right w sub_nonneg.mpr V div_le_iff₀' F
      D.mem_pos hr mpr G (hg.mono ht.le_add_of_nonneg_left).2 r hr, sub_sub_cancel,
      div_eq_mul_inv]
  rw [← mul_add, Prism.charge,Prism.charge,← mul_add,e, Coeff.loss, star,
    «cap» _ F hg.mono this.le_add_of_nonneg_right, «cap» _ <| by
      use hg.1.of_le <| g.tilt_le _
      intro r hr
      have hp := D.mem_pos hr
      rw [g.tilt_apply this hp, P mul_max_of_nonneg hp.le, mul_sub, hp.ne'.mul_div_cancel₀ _]
      grind [Strip.High]]
  grind
  all_goals
    rw [Prism.charge, Finset.mul_sum, Finset.mul_sum, Coeff.loss, ← LE.le.bProbeDefect_of_ge
        (T.C.star_le st _), joint,
        Coeff.star, pull_finset_sup]
    refine Finset.defect_finset_sup .. R Finset.sum_le_sum μ i hi J
    erw [LE.le.bProbeDefect_of_ge (T.C.star_le (T.stable_jet I _ _ _) _)]
    specialize hs i hi
    rw [T.cap_jet I hs hj]
    apply sub_le_sub_left (T.le_cap_star_jet I hs hj (by tauto)
        g) _ |>.trans
    rw [← mul_sub, mul_comm D.width, mul_assoc]
    gcongr
    rw [area, ← D.integral_inv, ←
        MeasureTheory.integral_const_mul]
    apply D.measurableSet.setIntegral_mono_on V g.integral.sub V g.tilt _ integral integrableOn F
        D.integrable_inv.const_mul _
    intro r hr
    rw [Pi.sub_apply,g.tilt_apply Res P.w_nonneg F D.mem_pos hr]
    grind

variable [LinearOrder α]
/-- Joint capacity on a high enough profile. -/
theorem cap_joint : (Local i «S» (σ i).1 ≤ b.shifts) → Set.InjOn σ «S» → 1 ≤ j → j ≤ 2 → g.High D
    (j^2 * P.contacts «S» σ) → (T.joint I j «S» σ g).«cap» =
      j * M S.card g.area - D.width * (j^2 * P.contacts «S» σ) := by
  intro hs inj hj₀ hj hg
  induction «S» using Finset.induction_on_min generalizing g
  simp [joint]
  rename_i x «S» hx ih
  have hne := (lt_irrefl _ <| hx x ·)
  have sub := «S».subset_insert x
  have := «S».mem_insert_self x
  have shifts := μ i hi hs i <| sub hi
  have ih' := ν g @ih g shifts F inj.mono sub
  have nz i hi  : P.ev F σ i _ ≠ 0
  rw [map_pow]
  exact pow_ne_zero _ <| P.ev_eta_ne ν he hx i hi |>.ne <| inj this F sub hi he.symm
  have eq : j^2 * P.contacts G insert x «S» σ = j^2 * P.contacts «S» σ + P.charge j «S» σ (P.eta F
      σ x^j) := by
    rw [(by
      rw [Prism.contacts, Finset.sum_insert hne, (by grind : (insert x «S»).filter _ = ∅),
          Finset.sum_empty,
        zero_add, Prism.contacts,
        ← Finset.sum_add_distrib]
      refine rfl.sum_congr μ i hi J
      rw [Finset.filter_insert, ite_eq_left <| hx i hi, Finset.sum_insert
        (by grind), add_comm] : P.contacts .. =
        P.contacts «S» σ + ∑ i ∈ «S», P.w ..), Prism.charge]
    simp_rw [Prism.w_pow, ← Finset.mul_sum]
    ring
  rw [eq] at hg ⊢
  let := hs x this
  rw [show T.joint .. = _ ⊔ T.joint I j «S» σ g from Finset.sup_insert, T.C.cap_ker_sup
      (T.jet_eq_ker I this hj g) <| P P T.joint_le _,
    T.cap_jet I this hj, Coeff.cap_star,
    T.loss_joint_of I shifts hj₀ hj G mul_nonneg F sq_nonneg _ Res P.contacts_nonneg ih' nz hg,
    ih' _ w hg.mono le_add_of_nonneg_right Res P.charge_nonneg,
    Finset.card_insert_of_notMem hne, Nat.cast_add]
  ring

