import OAI.NumberTheory.Beal.JetBounds.Gate
import OAI.NumberTheory.Beal.JetBounds.MarkerReadings
import OAI.NumberTheory.Beal.JetBounds.Separation
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Jets
open Cone ProbeCalculus  NumberField
  ProbeCalculus.BProbe OAI.NumberTheory.Transcendence.Arith Profile
variable {K : Type} [Field K] [NumberField K]
/-- The embedding for markers that apply τ⁻¹. -/
def _root_.OAI.NumberTheory.Transcendence.Arith.FinPlace.jetsEmb (v : FinPlace K) (τ : Gal(K / ℚ))
    : K →+* ℂ_[v.resPrime] :=
  algebraMap .. |>.comp <| v.embedding.comp τ.symm.toRingHom
theorem emb_apply v τ (x : K) : FinPlace.jetsEmb v τ x = v.embedding (τ⁻¹ x) := rfl

variable {v : FinPlace K} {κ} {L : ScaledModel v κ}
  {«P» : Prism v.resPrime K} {b}
/-- Ghost windows on global literals are the ordinary windows at
shifted frequencies. -/
def _root_.OAI.NumberTheory.Beal.Jets.Frame.Realized («F» : Frame L.series «P» b)  :=
  ∀ {n }, n ≤ b.shifts → ∀ τ g
    {«W» } c x,
    W.Typed c.I x → W.At 0 x →
    (W.Has G (F.ghost (n, v.jetsEmb τ) c.J g).raw.focus c.I 0 (μ i «w» F.literal i <| Nat.modO _ <|
        x i «w») ↔
      L.RealizesProfile «W» c (g <| · / (κ * v.resPrime.val ^ n)) (τ⁻¹ • x))

/-- Realizations for a fixed place and prism. -/
def _root_.OAI.NumberTheory.Transcendence.Arith.FinPlace.Available (v : FinPlace K) «P»   :=
  ∀ {κ } (L : ScaledModel v κ), OVal κ → Q b ∃ «F» : Frame L.series «P» b, «F».Realized

/-- Lower jet interface. -/
def Lower K [Field K] [NumberField K]  := ∀ v : FinPlace K, E «P» v.Available «P»

variable {«W» : World L.series}
  {«T» : Frame L.series «P» b} {x y}
/-! ## Choosing the budget -/

theorem exists_budget p «E» s n :
    ∃ b : Budget p, «E» ≤ b.energy ∧ s ≤ b.shifts ∧ n ≤ b.n := by
  obtain ⟨d, hd⟩ := exists_nat_gt <| p.val^s * max .. / Real.log p.val
  let := 2+n+d
  rw [div_lt_iff₀ <| Nat.prime_log_pos p] at hd
  use ⟨_, one_pos.lt_max_of_lt_right, s, _, J,
    d, J, hd.le, dvd_mul_right _ this⟩, le_max_left .., le_rfl
  all_goals
            apply le_trans _ G Nat.le_mul_of_pos_left this G mul_pos F p.prop.pos.pow_pos _
                d.factorial_pos
            omega

/-- Our interface with realized frames. -/
structure Ready («T» : Frame L.series «P» b)  where
  pos : OVal κ
  real : «T».Realized

theorem _root_.OAI.NumberTheory.Beal.ScaledModel.jetsAvailable (h : v.Available «P») (L :
    ScaledModel v κ) (hk : OVal κ) «E» s n :
    ∃ (b : Budget v.resPrime) («T» : Frame L.series «P» b),
      Ready «T» ∧ «E» ≤ b.energy ∧ s ≤ b.shifts ∧ n ≤ b.n := by
  obtain ⟨b, he, hs, hn⟩ := exists_budget ..
  let mk «T» r := h L hk b
  use b, «T», .«mk» hk r

/-! ## Embeddings -/

theorem _root_.OAI.NumberTheory.Transcendence.Arith.FinPlace.emb_norm v τ (x : K) :
    ‖FinPlace.jetsEmb v τ x‖ = v.abv (τ⁻¹ x) := by simp [emb_apply]
section
variable (v )
theorem _root_.OAI.NumberTheory.Transcendence.Arith.FinPlace.discr_norm : ‖(discr K :
    ℂ_[v.resPrime])‖ = v.abv F discr K := by
  simpa using v.emb_norm 1 F discr K

theorem _root_.OAI.NumberTheory.Transcendence.Arith.FinPlace.emb_inj : v.jetsEmb.Injective := by
  intro σ τ h
  rw [← inv_inj]
  ext x
  apply V v.jetsEmb 1 injective
  simpa [emb_apply] using DFunLike.congr_fun h x

theorem _root_.OAI.NumberTheory.Transcendence.Arith.FinPlace.emb_surj [IsGalois ℚ K] :
    v.jetsEmb.Surjective := by
  refine V V Fintype.bijective_iff_injective_and_card _ mpr ⟨v.emb_inj, J⟩ surjective
  rw [Embeddings.card, ← Nat.card_eq_fintype_card, IsGalois.card_aut_eq_finrank]
end

/-! ## Global values -/

variable {c}
variable {A}
namespace Frame
section
variable («T» )
def global i  := T.literal i |>.comp <| Nat.modO _
def push  («W» : World L.series) : W.Val F 𝓞 K →+* W.Val T.X where
  toFun x i «w» := T.global i <| x i «w»
  map_zero' := funext ν i funext k map_zero _
  map_one' := funext ν i funext k map_one _
  map_mul' _ _ := funext ν i funext k map_mul ..
  map_add' _ _ := funext ν i funext k map_add ..

theorem push_smul x a :
    T.push «W» (a • x) = μ i «w» T.global i a * T.push «W» x i «w» :=
  funext ν i funext k map_mul F T.global i ..
end

theorem _root_.NumberField.RingOfIntegers.supply_smul (h : A.Stable) (hx : W.SuppliesAtCut c A <|
    T.push «W» x) (a : 𝓞 K) :
    W.SuppliesAtCut c A <| T.push «W» <| a • x := by
  rw [push_smul]
  exact V hx.mono F h _ image

theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.World.Known.supply_lit : W.Typed c.I x → W.At 0
    x → W W.SuppliesAtCut c A G T.push «W» x →
    W.SuppliesAtCut c F A.pull T.lit μ i «w» Nat.modO _ <| x i «w» :=
  names ht hf hx World.supplies_pull.mpr
    mk w World.supplies_bot.mpr World.has_tap.mpr ⟨ht.map _, hf.map _⟩ hx
end Frame

/-! ## Shifted frequencies -/

def _root_.OAI.NumberTheory.Transcendence.Arith.FinPlace.jetsFreq (v : FinPlace K) (κ : ℝ) m   := κ
    * v.resPrime.val ^ m
@[simp] theorem freq_zero : v.jetsFreq κ 0 = κ := by simp [FinPlace.jetsFreq]
section
variable (hk : OVal κ)
include hk
theorem _root_.LT.lt.freq_pos {m } : OVal v.jetsFreq κ m :=
  hk.mul_pos G pow_pos w one_pos.trans Nat.prime_one_lt _ _
theorem _root_.LT.lt.scaled_win m (g : Strip b) : Window 0 (g <| · / v.jetsFreq κ m) := by
  simpa  [div_eq_inv_mul] using g.win.dilate F inv_pos.mpr hk.freq_pos
end

namespace Ready
variable (h : Ready «T»)
  {m τ g f}
include h

variable [Profiles]
  (hm : m ≤ b.shifts)
include hm
theorem of_realizesProfile : L.RealizesProfile «W» c f (τ⁻¹ • x) → Window 0 f → (Q r OVal r → g r ≤
    f M G v.jetsFreq κ m r) → W.SuppliesAtCut c (T.jet c.J (m,v.jetsEmb τ) 1 g) G T.push «W» x := by
  intro hx hw le
  rw [T.one_eq_ghost c.J hm]
  apply h.real hm _ _ _ _ hx.untwist.1 hx.untwist.2 |>.mpr
  apply hx.mono hw.toRadial (h.pos.scaled_win ..).toRadial
  intro r hr
  apply X le _ F hr.div_pos h.pos.freq_pos trans
  rw [h.pos.freq_pos.ne'.mul_div_cancel₀ _]

theorem realizesProfile_iff τ
    (hf : Window 0 f) (eq : Q r OVal r → g r = f M G v.jetsFreq κ m r) :
    L.RealizesProfile «W» c f (τ⁻¹ • x) ↔ W.Typed c.I x ∧ W.At 0 x ∧
      W.SuppliesAtCut c (T.jet c.J (m,v.jetsEmb τ) 1 g) G T.push «W» x := by
  use ν hx receipt hx.untwist.1 hx.untwist.2 h.of_realizesProfile hm hx hf (by simp_all)
  intro receipt ht ha hx
  rw [T.one_eq_ghost c.J hm] at hx
  apply h.real hm _ _ _ _ ht ha hx |>.mono (h.pos.scaled_win ..).toRadial hf.toRadial
  intro r hr
  erw [eq _ F hr.div_pos h.pos.freq_pos, h.pos.freq_pos.ne'.mul_div_cancel₀ _]
end Ready

section
variable {q t l «u» : ℝ} {D} {a : Angle}
namespace Strip
variable {p} {b : Budget p} {g f f' : Strip b}
/-- Jet profile on a band through height t (at the given
relative-to-absolute frequency conversion factor). -/
def Wants (g : Strip b) q  (D : Band) t   :=
  g.Ceil t ∧ Q r OVal r → q*r ∉ D → g r = 0

/-- Maximal leaf request, clipped to the budget. -/
def _root_.OAI.NumberTheory.Beal.Jets.Budget.stripLeaf (b : Budget p) (hq : OVal q) (a : Angle) (D
    : Band) (t : ℝ)  :=
  b.stripClip _ F X V a.leaf D window_up 0 t dilate hq
section
variable (a : Angle)
theorem _root_.OAI.NumberTheory.Beal.Angle.stripRatio_pos : OVal C 1 a.η/2 := by linarith [a.small]
def _root_.OAI.NumberTheory.Beal.Angle.Lit (f : Strip b) q  (D : Band) t   :=
  ∀ {r r' }, OVal r → q*r ∈ D →
    r' ∈ Set.Icc M cap C 1 a.η 2  r M cap B 1 a.η 2  r →
    min M r M cap C 1 a.η 2  t b.energy ≤ r' * f r'
end

theorem _root_.LE.le.lit_leaf (hq : OVal q) : Z t → a.Lit (b.stripLeaf hq a D t) q D t := by
  intro ht r r' hr hd h
  let localVal := a.stripRatio_pos
  have := localVal.mul_pos hr R h.1
  simp only [Budget.stripLeaf, Budget.stripClip, ite_eq_left this, P V a.leaf D up_of_mem <| by
    constructor
    exact hd.1.mul_le_mul_of_nonneg_left localVal.le R mul_left_comm .. R
        h.1.mul_le_mul_of_nonneg_left hq.le
    apply V h.2.mul_le_mul_of_nonneg_left hq.le trans_lt
    simpa  [mul_left_comm] using hd.2.mul_lt_mul_of_pos_left <|
        by linarith [a.pos], ht.max_eq_right,
    P mul_min_of_nonneg this.le, this.ne'.mul_div_cancel₀ _,
    mul_left_comm r, ← mul_assoc]
  exact min_le_min F h.1.mul_le_mul_of_nonneg_right ht le_rfl

theorem Wants.gate : g.Wants q D t → t ≤ C 1 a.η/2 * B l «u» → a.Lit f q D l → a.Lit f' q D «u» →
    a.Gate f f' g :=
  by
  intro hg ht hl hu r₁ r₂ r hr _ h₁ h₂
  have n₁ : Z r₁ * f r₁ := mul_nonneg F V a.stripRatio_pos.mul_pos hr trans_le h₁.1 F f.nonneg _
  have : Z r₂ * f' r₂ := mul_nonneg F V a.stripRatio_pos.mul_pos hr trans_le h₂.1 F f'.nonneg _
  by_cases hd : q*r ∈ D
  have := mul_le_mul_of_nonneg_left F X hg.1 r hr trans ht hr.le
  have := hl hr hd h₁
  have := hu hr hd h₂
  have := g.low hr
  grind [min_le_iff]
  simpa [hg.2 r hr hd] using n₁.add_nonneg this
end Strip

namespace Ready
variable [Profiles] (h : Ready «T»)
  {m} {τ : Gal(K/ℚ)} {g : Strip b}
include h
theorem leaf {I } : m ≤ b.shifts → L.RealizesProfile «W» F Sector.cutFull I G V a.leaf D up 0 t
    (τ⁻¹ • x) → W.Has (T.jet I (m, FinPlace.jetsEmb v τ) 1 <| Budget.stripLeaf b (LT.lt.freq_pos (v
    := v) (m := m) h.pos) a D t).raw G T.push «W» x := μ hm hx World.supplies_full.mp <|
    h.of_realizesProfile hm hx (a.leaf D |>.window_up ..)
    μ r hr by simp [Budget.stripLeaf, Budget.stripClip, hr]

section
variable (hm : m ≤ b.shifts)
  (hx : L.RealizesProfile «W» a.left.cutFull G V a.leaf D up 0 l (τ⁻¹ • x))
  (hy : L.RealizesProfile «W» a.right.cutFull G V a.leaf D up 0 «u» (τ⁻¹ • y))
  (hl : Z l) (hu : Z «u») (hg : g.Wants G v.jetsFreq κ m D t)
include hm hx hy hl hu hg

theorem mul_two (ht : t ≤ C 1 a.η/2 * min l «u») :
    W.SuppliesAtCut a.cut (T.jet a.mid (m,v.jetsEmb τ) 2 g) <| T.push «W» <| x*y := by
  simp
  rw [P mul_min_of_nonneg a.stripRatio_pos.le, le_min_iff] at ht
  have : a.Lit ⊥ G v.jetsFreq κ m D 0
  intro _ ; simp
  let hx := h.leaf hm hx
  let hy := h.leaf hm hy
  let receipt x' e receipt hx' he ex := T.correct hm hx
  let receipt y' z receipt hy' hz ey := T.correct hm hy
  rw [T.mul_expand ex ey]
  refine V (T.gate_F (hg.gate (by linarith) F hl.lit_leaf _ this) hx' <| by
      simpa using hy'.mono F floor _).mono P P T.jet_le add F T.supply_eta J
  rw [Frame.cancel]
  refine T.gate_one hm (hg.gate (by linarith) this F hu.lit_leaf _) (by simp_all) hy |>.add <|
      T.gate_F (hg.gate (by linarith) F hl.lit_leaf _ this) hx' J |>.mono P P T.jet_le
  simp_all
end

theorem feeds (hm : m ≤ b.shifts) {c s } : L.Feeds «W» c s t x → g.Wants G v.jetsFreq κ m s.band t →
    W.SuppliesAtCut c (T.jet c.J (m,v.jetsEmb s.σ) 2 g) G T.push «W» x :=
  by
  intro hx hg
  induction hx with
  | @exact c _ _ _ hx =>
    exact V hx.send_exact (T.global
        · |>.toAddMonoidHom) mono F c.le.focus_mono G P T.ceil_jet _ hg.1
  | add _ _ ih jh => simp; exact ih hg |>.add <| jh hg
  | smul _ z ih => exact z.supply_smul P P T.stable_jet F ih hg
  | @mul a s t «u» x y ht hx hy =>
    have  := le_trans G mul_nonneg (by norm_num) hg.1.nonneg ht
    apply h.mul_two hm hx hy this this hg
    simp
    nlinarith [a.small]
end Ready
end

/-! ## Frobenius shift -/

variable {f}
theorem _root_.LE.le.supply_of_cool {A «B» t}: Z t → W.HasTapMod c t 0 x →
    W W.SuppliesAtCut c «B» G T.push «W» x → A.cool t ≤ B.cool t →
    W.SuppliesAtCut c A G T.push «W» x :=
  by
  intro ht basal hx hle
  apply World.Has.mono _ w c.le.focus_mono le_sup_left.trans (by
    rwa [← A.shift_cool ht, ← «B».shift_cool ht, Probe.shift_le_shift_iff] : A.raw ⊔
        Transcendence.Tensor.Plane.probeTap _ ≤
      B.raw ⊔ Transcendence.Tensor.Plane.probeTap _)
  rw [P Probe.focus_sup _ c.le, World.has_sup]
  use hx, basal.send_exact (T.global · |>.toAddMonoidHom)

theorem _root_.OAI.NumberTheory.Beal.ScaledModel.frame_one (av : v.Available «P») (L : ScaledModel
    v κ) : OVal κ → Window 0 f → ∃ (b :
    Budget v.resPrime) («T» : Frame L.series «P» b) (g : Strip b),
      Ready «T» ∧ 1 ≤ b.shifts ∧ Q r OVal r → g r = f M G v.jetsFreq κ 1 r := by
  intro hk hf
  have «w» := hf.dilate <| hk.freq_pos (v := v) (m := 1)
  let mk «M» hM := w.bdd
  let receipt _ «u» receipt hp hu high := w.band.compactRange
  obtain ⟨b, «T», hr, he, hs, _⟩ := L.jetsAvailable av hk _ 1 0
  use b, «T», b.stripClip _ «w», hr, hs, μ r h J
  simp only [Budget.stripClip,ite_eq_left h]
  apply min_eq_left <| h.le_div_iff₀'.mpr J
  by_cases hn : f M G v.jetsFreq κ 1 r = 0
  simpa [hn] using b.pos.le
  exact mul_le_mul (high mk h hn).2 G hM _ h F w.le h F hp.trans hu R he

theorem freq_step (v : FinPlace K) κ r :
    v.resPrime.val * M G v.jetsFreq κ 0 r = v.jetsFreq κ 1 * r := by grind [FinPlace.jetsFreq]
theorem _root_.LT.lt.step_threshold {r d «C»}: OVal κ → v.jetsFreq κ 1 * r * d ≤ κ * «C» → r * d
    ≤ «C» / v.resPrime.val :=
  by
  intro hk h
  rw [le_div_iff₀' <| prime_pos _]
  apply hk.le_of_mul_le_mul_left _
  rwa [FinPlace.jetsFreq, pow_one, mul_assoc, mul_assoc] at h

variable [IsGalois ℚ K]
/-- Twisting the slot to multiply frequency by p. -/
def _root_.OAI.NumberTheory.Transcendence.Arith.FinPlace.jetsTwist (v : FinPlace K) τ   := τ *
    v.bealFrob⁻¹

namespace Frame

/-- Contact with the next-shift slot moves its first jet inside
this slot's j-jet, under a j-fold energy bound. -/
theorem jet_twist (hu : v.abv F discr K = 1) (hs : 1 ≤ b.shifts)
    I τ {j } (hj : j ≤ 2) {g }
    (low : g.Low <| j * v.resPrime.jetsThreshold 1) :
    T.jet I (1,v.jetsEmb F v.jetsTwist τ) 1 g ≤ T.jet I (0,v.jetsEmb τ) j g := by
  have hf : ∀ x : 𝓞 K, v.abv (v.bealFrob x - x ^ v.resPrime.val) < 1 := by
    let mk σ hσ := IsArithFrobAt.exists_of_isInvariant ℤ Gal(K/ℚ) v.asIdeal
    suffices ∃ σ : Gal(K/ℚ), ∀ x : 𝓞 K, v.abv (σ x - x ^ v.resPrime.val) < 1 from
      Classical.epsilon_spec this
    use σ, ν x (v.abv_lt_one_iff <| σ • x - x ^ v.resPrime.val).mpr <| hσ x
  rw [T.jet_eq_ker I  F Nat.zero_le _ hj]
  refine T.C.le_ker.mpr ⟨P P T.jet_le, J⟩
  rw [T.one_scalar I  hs <| by
    simpa  using pow_ne_zero _ <| P.ev_eta_ne <| by simp , P.w_pow, (by
    rw [Prism.w, P.contact_frob F v.discr_norm.trans hu 0 _ _ <| by
      intro x
      let := τ⁻¹ • x
      rw [(by
        simp
        rfl : FinPlace.jetsEmb v _ x - FinPlace.jetsEmb v τ x ^ v.resPrime.val = FinPlace.jetsEmb v
            1
            (FinPlace.bealFrob v this - this^v.resPrime.val)), FinPlace.emb_norm]
      exact hf _, Transcendence.Arith.Local.norm_p,
      Real.log_inv, neg_neg]
    rfl : P.w .. = Nat.Primes.jetsThreshold ..), low.tilt_eq_bot, jet_bot]
end Frame

variable [Profiles]
section
variable (lower : Lower K) (hk : OVal κ) (hu : v.abv F discr K = 1) (hf : Window 0 f)
include lower hk hu hf
theorem _root_.OAI.NumberTheory.Beal.Jets.Lower.realizesProfile_frob_iff (low : Q r OVal r → r * f
    r ≤ κ * Real.log v.resPrime.val) :
    L.RealizesProfile «W» c (f <| v.resPrime.val * ·) x ↔
      L.RealizesProfile «W» c f (FinPlace.bealFrob v • x) := by
  let mk «P» av := lower v
  let receipt b «T» mk g receipt h hs hg := ScaledModel.frame_one av L hk hf
  have := h.realizesProfile_iff (c := c) (x := x)  F Nat.zero_le _ 1
    F hf.dilate F prime_pos _
    <| by intro r hr; rw [freq_step, hg _ hr]
  simp at this
  rw [show FinPlace.bealFrob v = (FinPlace.jetsTwist v 1)⁻¹ by simp [FinPlace.jetsTwist],
    this, h.realizesProfile_iff hs _ hf hg, (by
    refine LE.le.eq_of_cap_le (T.jet_twist hu hs c.J 1 (by decide) J) J
    intro r hr
    rw [hg _ hr, Nat.cast_one, one_mul, Nat.Primes.jetsThreshold, pow_one]
    exact hk.step_threshold <| low _ <| mul_pos hk.freq_pos hr
    rw [T.cap_one c.J  <| Nat.zero_le _, T.cap_one c.J  hs] : T.jet c.J (1,FinPlace.jetsEmb ..) ..
        = T.jet c.J _
      1 g)]

end

/-! ## Covering a period -/

variable {I}

variable {t}
  (lower : Lower K) (hk : OVal κ) (hu : v.abv F discr K = 1)
include lower hk hu

