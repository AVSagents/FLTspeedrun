import OAI.M151
import OAI.NumberTheory.Beal.Calibration.SweepDefinitions
import OAI.NumberTheory.Beal.Width.Laws
import OAI.NumberTheory.Beal.Rate.Tactic
-- From OAI/NumberTheory/Beal/Calibration/TreeDefinitions.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/Calibration/TreePrice.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/Calibration/TreeValidity.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-
The one-letter increment uses Mathlib's quadratic estimate for the exponential.
-/
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Calibration.Tree
open Real NumberField BigOperators Kronecker
section
variable {K } [Field K] [NumberField K]
variable {A A' «J» J' }

/-- A matrix, increments in depth and log-scale, residual length
certificates, and marker rebates. -/
structure Frame K [Field K] [NumberField K] (A «J» : Type) where
  mat : Matrix A A <| 𝓞 K
  h : A → ℝ
  /-- Column log-scales. In the full frame, twice packet widths. -/
  scale : A → ℝ
  len : (K →+* ℂ) → A → ℝ
  lo : (K →+* ℂ) → Matrix A A ℂ
  rank : A → ℕ
  reb : «J» → Rebate K A
namespace Frame
variable [Fintype A] [Fintype A'] [DecidableEq A] [DecidableEq A']
  (x : Frame K A «J») (y : Frame K A' J')

/-- Purely algebraic/archimedean certificate. -/
structure Sound  where
  unit : IsUnit x.mat
  diag : Q σ Q a x.lo σ a a = 1
  tri : ∀ σ a b, x.lo σ a b ≠ 0 → a = b ∨ x.rank b < x.rank a ∧ x.h a ≤ x.h b
  norm_sq : Q σ Q a S b ‖(x.lo σ * x.mat.map (σ ·)) a b‖ ^ 2 * exp M 2 F x.scale b ≤
      exp M 2 G x.len σ a
  total : Q σ S a x.len σ a = S a x.scale a
  rebate : Q j x.reb j |>.Valid x.mat x.h

/-- A slot propagated through the other factor on a tensor step is
witnessed by tensoring with this "passive" rebate, active everywhere. -/
def passive (z : Slot K) : Rebate K A := .«mk» z .univ x.h 1 x.mat x.mat⁻¹

def tensorReb : Rebate K A → Rebate K A' → Rebate K (A × A') := μ l r ⟨l.slot,
    l.active ×ˢ r.active,
    ν a l.f a.1 + r.f a.2,
    l.F ⊗ₖ r.F,
    l.C ⊗ₖ r.C,
    l.D ⊗ₖ r.D⟩

/-- Tensor step, retaining the slot labels from both factors. -/
def tensor : Frame K (A × A') <| «J» ⊕ J' where
  mat := x.mat ⊗ₖ y.mat
  h a := x.h a.1 + y.h a.2
  scale a := x.scale a.1 + y.scale a.2
  len σ a := x.len σ a.1 + y.len σ a.2
  lo σ := x.lo σ ⊗ₖ y.lo σ
  rank a := x.rank a.1 + y.rank a.2
  reb := Sum.elim
    (ν j tensorReb F x.reb j <| y.passive V x.reb j slot)
    ν j tensorReb F x.passive V y.reb j slot <| y.reb j
variable {x y}

theorem _root_.OAI.NumberTheory.Beal.Calibration.Tree.Frame.Sound.sound_tensor (hx : x.Sound) (hy :
    y.Sound) : x.tensor y |>.Sound := by
  constructor
  simp  [tensor]
  rw [Matrix.isUnit_iff_isUnit_det, Matrix.det_kronecker]
  exact Matrix.isUnit_iff_isUnit_det _ hx.unit |>.pow _ |>.mul <| Matrix.isUnit_iff_isUnit_det _
      hy.unit |>.pow _
  simp [tensor,hx.diag,hy.diag]
  rintro σ ⟨⟩ ⟨⟩ h
  simp [tensor] at h ⊢
  have := hx.tri
  have := hy.tri
  grind
  intro σ mk a a'
  simp only [tensor, (by
    ext
    simp :
      (x.mat ⊗ₖ y.mat).map (σ ·) =
      x.mat.map (σ ·) ⊗ₖ y.mat.map (σ ·)), ← Matrix.mul_kronecker_mul,
        Fintype.sum_prod_type,
    Matrix.kronecker_apply, norm_mul, mul_pow, mul_add, exp_add]
  refine le_trans F le_of_eq J <| mul_le_mul Res hx.norm_sq Res hy.norm_sq
    (by positivity) V exp_pos _ le
  rw [Finset.sum_mul_sum]
  grind

  intro
  simp only [tensor, Fintype.sum_prod_type, Finset.sum_add_distrib, hy.total,
    Finset.sum_const, ← Finset.smul_sum, hx.total]
  have v {l r } : l.Valid x.mat x.h → r.Valid y.mat y.h → X tensorReb l r Valid
      V x.tensor y mat V x.tensor y h := by
    intro hl hr
    constructor
    simp  [tensor, tensorReb, ← Matrix.mul_kronecker_mul, hl.factor, hr.factor]
    simp  [tensorReb, ← Matrix.mul_kronecker_mul, hl.inv, hr.inv]
    all_goals
      rintro ⟨⟩ ha ⟨⟩ hab
      simp [tensorReb] at hab ⊢
      let mk ha₁ ha₂ := Finset.mem_product.mp ha
    exact ⟨hl.active_C _ ha₁ _ hab.1, hr.active_C _ ha₂ _ hab.2⟩
    exact ⟨hl.active_D _ ha₁ _ hab.1, hr.active_D _ ha₂ _ hab.2⟩
    exact add_le_add (hl.tri _ ha₁ _ hab.1) <| hr.tri _ ha₂ _ hab.2
  rintro (j|j) <;> first | refine v F hx.rebate j J | refine v J F hy.rebate j
  all_goals
    constructor
    exact one_mul _
    apply Matrix.nonsing_inv_mul
    rw [← Matrix.isUnit_iff_isUnit_det]
    first | exact hx.unit | exact hy.unit
    all_goals simp [passive, Matrix.one_apply]
variable (x y) [Fintype «J»] [Fintype J']

/-- Marker slots on a packet. -/
def slots (a : A) : Multiset <| Slot K := S j if a ∈ V x.reb j active then {x.reb j |>.slot} else 0

theorem slots_tensor a : V x.tensor y slots a = x.slots a.1 + y.slots a.2 := by
  simp [slots, tensor, Fintype.sum_sum_type, tensorReb, passive]

def card_slots_le a : V x.slots a card ≤ Fintype.card «J» := by
  simp [slots, apply_ite]
  grind

variable (top )

def row a   :=
  x.h a * S σ x.len σ a +
  S j if a ∈ V x.reb j active then
    2 * (x.reb j).slot.band.len * C top F V x.reb j f a else 0

/-- Per-row effective length after active slot correction. -/
def slope a   :=
  S σ x.len σ a -
  S j if a ∈ V x.reb j active then 2 * (x.reb j).slot.band.len else 0
def pred := 𝔼 a, x.row top a

theorem pred_tensor [Nonempty A] top :
    Fintype.card A' * (V x.tensor y pred top - x.pred top) =
      S i y.row top i
      + (𝔼 a, x.slope a) * S i y.h i
      + (𝔼 a, x.h a) * S i y.slope i := by
  have rt a : V x.tensor y row top a = x.row top a.1 + y.row top a.2 +
      (x.slope a.1 * y.h a.2 + x.h a.1 * y.slope a.2)
  simp [row, slope, tensor, Fintype.sum_sum_type, Finset.sum_add_distrib, tensorReb, passive]
  have shift p [Decidable p] b f h :
      (if p then b * C top B f h else 0) =
      (if p then b * C top f else 0) - (if p then b else 0) * h
  grind
  simp only [add_comm <| x.h a.1, shift, Finset.sum_sub_distrib, ← Finset.sum_mul]
  ring
  unfold pred
  rw [← Finset.univ_product_univ, Finset.expect_product, mul_sub, Finset.mul_expect]
  simp
  simp only [rt, Finset.sum_add_distrib,  ← Finset.mul_sum, Finset.expect_add_distrib]
  simp  [ Finset.mul_expect,  Finset.expect_mul]
  ring

def active_const a (c : ℝ) :
    (S j if a ∈ V x.reb j active then c else 0) = c * V x.slots a card := by
  simp only [slots, Multiset.card_sum, apply_ite, Multiset.card_singleton, Multiset.card_zero,
      Nat.cast_sum, Finset.mul_sum]
  simp

theorem mean_slope (hx : x.Sound) «B» (hb : Q j (x.reb j).slot.band.len = «B») :
    𝔼 a, x.slope a = Module.finrank ℚ K * 𝔼 a, x.scale a
      - 2 * «B» * 𝔼 a, T V x.slots a card ℝ := by
  simp only [slope, hb, x.active_const, Finset.expect_sub_distrib, ← Finset.mul_expect]
  rw [Finset.expect_sum_comm]
  simp [Fintype.expect_eq_sum_div_card, hx.total, Embeddings.card]

/-- Delete all marker slots. -/
def erase  := { x with reb := Empty.elim }

def sound_erase (hx : x.Sound) : x.erase.Sound where
  unit := hx.unit
  diag := hx.diag
  tri := hx.tri
  total := hx.total
  norm_sq := hx.norm_sq
  rebate := (Empty.elim ·)

/-- Scalar frame, to start the process. -/
def _root_.Real.frameRoot (H «w» : ℝ) : Frame K Unit Empty where
  mat := 1
  h _ := H
  scale _ := «w»
  len _ _ := «w»
  lo _ := 1
  rank _ := 0
  reb := Empty.elim

theorem sound_root H «w» : Real.frameRoot (K := K) H «w» |>.Sound where
  unit := isUnit_one
  diag _ _ := Matrix.one_apply_eq _
  tri _ _ _ _ := .inl Res Subsingleton.elim
  total _ := rfl
  norm_sq  := by simp [Real.frameRoot]
  rebate := (Empty.elim ·)

end Frame

/-!
# One-letter frames

How to turn an action with its volume certificate (`Act.Vol`) into
a frame, with optional markers. See `TreeFrame.lean` for context.
-/
open Spectral Filter
variable {m}

/-- Width increment: X packets expand twice, Z packets once. -/
def _root_.Nat.calibrationLetter.treeInc : Nat.calibrationLetter m → ℕ := Sum.elim (k 2) k 1

/-- Corresponding increment of output scale. -/
def _root_.Nat.calibrationLetter.treeShift (D : ℕ) (i : Nat.calibrationLetter m)  := 2 * (i.treeInc
    * log D)

/-- A move producing a sound frame. One may ask for marker
credit at increment `t` if the X rows of the inverse matrix
only involve rows tapped to at least that increment.
-/
structure Move (s : Input K) (D : ℕ) where
  act : Act K s.m
  vol : act.Vol <| -2 * log D
  mark : Bool
  t : ℝ
  unit : IsUnit act.mat
  cover : mark → Q i Q j act.mat⁻¹ F .inl i j ≠ 0 → t ≤ act.h j
namespace Move
variable {s : Input K} {D}
  (a : Move s D) (b)

def active (τ : Gal(K/ℚ)) : Finset s.m.calibrationLetter :=
  if a.mark then {.inl w .inl s.slot τ} else ∅

/-- One-letter frame. Each rebate uses just one active position
(and none, if markers are off). -/
def frame : Frame K s.m.calibrationLetter <| Gal(K/ℚ) := .«mk» a.act.mat a.act.h F
    Nat.calibrationLetter.treeShift D (μ σ i 4 * log D +
  a.vol.len σ i) a.vol.lo a.vol.rank ν τ ⟨.«mk» τ b,
      a.active τ,
      a.t,
      a.act.mat⁻¹,
      1,
      1⟩

theorem sound : a.frame b |>.Sound  := by
  have sh (i : s.m.calibrationLetter) : i.treeShift D = 4 * log D + Real.logScale (-2 * log D) i
  cases i <;> simp [Nat.calibrationLetter.treeShift, Nat.calibrationLetter.treeInc, Real.logScale]
      <;> ring
  refine ⟨a.unit,a.vol.diag,a.vol.tri,J,J,J⟩
  intro σ i
  simp only [frame, sh, mul_add, exp_add]
  refine le_trans J G mul_le_mul_of_nonneg_left Res a.vol.norm_sq V exp_pos _ le
  grind [Finset.mul_sum]
  simp [frame, sh, Finset.sum_add_distrib, a.vol.total]
  intro
  simp  [frame]
  constructor
  exact Matrix.nonsing_inv_mul _ G Matrix.isUnit_iff_isUnit_det _ a.unit
  exact one_mul _
  iterate 2 simp [Matrix.one_apply]
  intro i hi
  by_cases h : a.mark <;> simp [active, h] at hi
  subst i
  apply a.cover h

theorem slots i :
    V a.frame b slots i = if a.mark then s.currentSlots b i else 0 := by
  by_cases h : a.mark <;> simp [Frame.slots, frame, active, h, Input.currentSlots]
  rw [← Finset.sum_filter]
  apply Eq.trans _ <| Multiset.sum_map_singleton _
  simp
  rfl
section
variable [IsGalois ℚ K]

theorem count :
    S i V V a.frame b slots i card =
      if a.mark then Module.finrank ℚ K else 0 := by
  simp only [Frame.slots, Multiset.card_sum, apply_ite, Multiset.card_singleton, Multiset.card_zero]
  rw [Finset.sum_comm]
  by_cases h : a.mark <;> simp [frame, active, h, Nat.card_eq_fintype_card.symm.trans Res
      IsGalois.card_aut_eq_finrank]

theorem sum_slope :
    S i V a.frame b slope i =
      Module.finrank ℚ K * ∑ i : s.m.calibrationLetter, i.treeShift D
        - if a.mark then 2 * b.len * Module.finrank ℚ K else 0 := by
  rw [← Fintype.card_mul_expect, Frame.mean_slope _ F a.sound b b.len k rfl,
    mul_sub, mul_left_comm .., mul_left_comm _ <| 2 * b.len]
  simp only [Fintype.card_mul_expect, ← Nat.cast_sum, a.count]
  simp [frame]
end

/-- Size invariant for appending a move. -/
structure Small (g : Rate)  where
  h i : |a.act.h i| ≤ g.r 1
  len σ i : |4 * log D + a.vol.len σ i| ≤ g.r 1
  rebate : |a.t| ≤ g.r 1

theorem small_eventually : tail g atTop a.Small g := by
  filter_upwards [eventually_all.mpr (Rate.big_r |a.act.h ·|),
    eventually_all.mpr ν σ eventually_all.mpr (Rate.big_r |4 * log D
        + a.vol.len σ ·|), Rate.big_r _] with g h l r
  use h

/-- Idle move. -/
def _root_.OAI.NumberTheory.Beal.Spectral.Input.moveIdle (s : Input K) D : Move s D := by
  use .idle, Real.idleVol _, false, 0, Act.idle_unit
  simp

/-- Negative (opposite) move. -/
def _root_.OAI.NumberTheory.Beal.Calibration.Act.Vol.moveNeg {U t «T» } (v : s.actNeg U t «T»
    |>.Vol <| -2 * log D) : Move s D := by
  refine .«mk» _ v false 0 Res Act.neg_unit J
  simp

/-- Pure move, including markers. -/
def _root_.LE.le.movePure {U t } (htu : t ≤ U) (v : X s.actPure U t Vol <| -2 * log D) : Move s D
    where
  act := Input.actPure ..
  vol := v
  mark := true
  t
  unit := Input.pure_unit ..
  cover := by
    rintro _ i ((j|j)|j) h
    assumption
    rfl
    exfalso; apply h
    simpa [Matrix.mul_apply, Input.actPure, Matrix.xOnly, Matrix.one_apply] using congrArg (ν «M»
        «M»
      F Sum.inl i <| Sum.inr j) G Matrix.nonsing_inv_mul _ G Matrix.isUnit_iff_isUnit_det _ G
          s.pure_unit U t

/-- Mixed move. Uses the coarse rebate floor 0. -/
def mix {U t v } : Z t - V s.flag v «w» / 2 → t + V s.flag v «w» / 2 ≤ U →
    (s.actMix U t v).Vol (-2 * log D) → Move s D :=
  names ht htu «V» .«mk» _ «V» true 0 Res Act.mix_unit k k ν j k s.mix_h_mem v ht htu j |>.1
end Move
open WindowPrice

/-- Bounds for data fixed while choosing `g`. -/
structure Bounds (s : Input K) (D : ℕ) (g : Rate)  where
  letters : Fintype.card s.m.calibrationLetter ≤ g.r 1
  degree : Module.finrank ℚ K ≤ g.r 1
  band_lo : |s.band.lo.log| ≤ g.r 1
  band_hi : |s.band.hi.log| ≤ g.r 1
  band_len : s.band.len ≤ g.r 1
  step : log D ≤ g.r 1

/-- Inputs to the selection procedure. -/
structure Run (s : Input K) («C» : TestPrice K) D g ε where
  fam : Width.Family K
  good : fam.Good C.cost g D ε
  one : 1 < D
  log_one : 1 ≤ log D
  bounds : Bounds s D g
  width : Width.API C.cost
  sweep : g.SweepUpper K C.cost

/-- One node. -/
structure Node K [Field K] [NumberField K] A «J» where
  f : Frame K A «J»
  ix : A → ℕ

variable {s : Input K} {«C» D g ε}
  {A «J» : Type}
def Node.erase (x : Node K A «J») : Node K A Empty := .«mk» x.f.erase x.ix
section
variable (g : Rate)

/-- Band multiplier at a level. -/
def _root_.OAI.NumberTheory.Beal.Rate.treeFreq (l : ℕ)  := exp <| C F g.r 10000 l * g.r 50000
def _root_.OAI.NumberTheory.Beal.Spectral.Input.treeBand (s : Input K) g l   := s.band.scale G
    Rate.treeFreq g l <| exp_pos _
def _root_.OAI.NumberTheory.Beal.Rate.mgf [Fintype A] (h : A → ℝ)  := 𝔼 i, exp M F g.r (-5200) (𝔼
    j, h j - h i)
end
namespace Run
variable (r : Run s «C» D g ε)

def root : Node K Unit Empty where
  ix _ := g.n 500000
  f := Real.frameRoot F g.r 11000 <| 2 * V r.fam.leaf F g.n 500000 width

variable (l) [Fintype A] [DecidableEq A] [Fintype «J»]
  (x : Node K A «J»)

/-- Test priced at a node. Levels don't enter directly here.
Slots and widths have already been chosen. -/
def data: SweepData K r.fam.q A «J»:= .«mk» F r.fam.packet x.ix x.f.mat x.f.h F g.r 200000 x.f.slots
  x.f.reb x.f.len x.f.lo x.f.rank <| 𝔼 a, x.f.h a - g.r 6000
def denom (A : Type) [Fintype A]  := r.fam.angle.ω * r.fam.q * Fintype.card A
def price  := C.cost V r.data x test / r.denom A
def gap  := r.price x - x.f.pred F g.r 200000

/-- Invariant. `tags` witnesses each label is for a particular band
and conjugation, with no such pair used twice. -/
structure Valid  where
  level : l ≤ g.n 10000
  sound : x.f.Sound
  ix a : x.ix a ∈ Set.Icc F g.n 500000 B F g.n 500000 M 2 l
  scale a : x.f.scale a = 2 * V r.fam.leaf F x.ix a width
  tags : ∃ tag : «J» → ℕ, (Q j tag j < l ∧ (x.f.reb j).slot.band = s.treeBand g F tag j) ∧
    Function.Injective ν j (tag j, x.f.reb j |>.slot.σ)
  len σ a : |x.f.len σ a - 2 * V r.fam.leaf F g.n 500000 width| ≤ l * g.r 1
  h a : |x.f.h a - g.r 11000| ≤ l * g.r 1
  rebate j a : |V x.f.reb j f a - g.r 11000| ≤ l * g.r 1
  moment : g.mgf x.f.h ≤ exp M l F g.r (-10100)

/-- Snapshot for pricing moves. Packet width indices increment by
1 or 2. -/
def snap : State s r.fam.q A := ⟨r.fam.packet ν i x.ix i.1 + i.2.treeInc,
    x.f.mat,
    x.f.h,
    x.f.slots,
    g.treeFreq l,
    exp_pos _,
    g.r 200000⟩

/-- Child for one move (accepts non-bounded moves too, which needn't
give valid children). -/
def child (a : Move s D) : Node K (A × s.m.calibrationLetter) <| «J» ⊕ Gal(K/ℚ) where
  ix i := x.ix i.1 + i.2.treeInc
  f := x.f.tensor <| a.frame X r.snap l x band

/-- Baseline price to use on snapshot: parent price with a simple
width adjustment, using the deepened packet family. -/
def refPrice  :=
  Fintype.card s.m.calibrationLetter * r.price x +
  (𝔼 j, x.f.h j) * Module.finrank ℚ K * ∑ i : s.m.calibrationLetter, i.treeShift D

def heights  :=
  {y | E A E «J» ∃ (_ : Fintype A) (_ : DecidableEq A) (_ : Nonempty A) (_ : Fintype «J»)
      (x : Node K A «J»), r.Valid l x ∧ y = r.gap x}

structure Chosen  extends r.Valid l x where
  room : l < g.n 10000
  next y : y ∈ r.heights u l → y ≤ r.gap x + g.r (-2000)
end Run

/-! Selection target, without parent-node data. -/

variable [Fintype A] {q} («S» : State s q A)
variable (a : Move s D)

def Move.test :=
  (if a.mark then S.marks else S.oldMarks) + S.taps a.act

/-- Additional predicted price for one move. -/
def Move.charge :=
  S.b * S i a.act.h i + a.vol.pred +
  if a.mark then 2 * Module.finrank ℚ K * s.band.len * (S.top - 𝔼 x, S.d x - a.t)
  else 0

/-- Snapshot and price certificate. -/
structure Sharp «C» (D : ℕ) g ε base  extends S.Regular g ε where
  dvd_pow : E n T D F 𝓞 K ∣ S.P.stage.δ ^ n
  lower : base - g.r (-1500) ≤ S.resNet «C» .idle (D^2) F g.r 500000
  upper (a : Move s D) : a.Small g → S.cost «C» F a.test «S» ≤ base + a.charge «S» + g.r (-1500)
  bare (a : Move s D) : a.Small g → a.mark → S.cost «C» F S.taps a.act ≤ base
      + a.charge «S» - S.budget + g.r 30000
end
open Module WindowPrice
section

variable {K } [Field K] [NumberField K]
  {s } {«C» : TestPrice K} {D g ε A «J» } {l : ℕ}
namespace Run
variable (r : Run s «C» D g ε)
def q_pos := lt_of_lt_of_le F g.n_pos _ r.good.q_lo

lemma denom_pos A [Fintype A] [Nonempty A] : OVal r.denom A :=
  by
  apply mul_pos w r.fam.angle.omega_pos.mul_pos Nat.cast_pos.mpr r.q_pos
  positivity

lemma width_add n «k» : V r.fam.leaf B n «k» width = V r.fam.leaf n width + «k» * log D := by
  rw [r.good.width_eq, r.good.width_eq n, Nat.cast_add]; ring
variable [Fintype A] [DecidableEq A] [Fintype «J»]
/-! ### Across one width step -/
section
variable (x : Node K A «J»)
variable («w» )

def basic :=
  let «P» := r.fam.packet «w»
  C.cost (P.markers x.f.slots F g.r 200000 + P.taps x.f.mat x.f.h) / r.denom A

def net :=
  let «P» := r.fam.packet «w»
  C.cost (P.markers x.f.slots F g.r 200000 + P.taps x.f.mat x.f.h +
      P.taps x.f.mat F g.r 500000 (D^2)) / r.denom A -
    𝔼 a, (g.r 500000 - x.f.h a) * (finrank ℚ K * log (D^2 : ))

variable [Nonempty A]

end

/-! ### Prediction along an edge -/

variable {r} {x : Node K A «J»}
section
variable (hx : r.Valid l x)
include hx

def Valid.band_len j : (x.f.reb j).slot.band.len = s.band.len := by
  let receipt _ h _ := hx.tags
  exact (h j).2 ▸ Band.len_scale ..
end

variable [Nonempty A]
  (a : Move s D)

variable (r l x)

variable {r l x} [IsGalois ℚ K]

end Run
end

variable {K} [Field K] [NumberField K]
  {s} {«C» : TestPrice K} {D} {g : Rate} {ε A «J»} {l : ℕ}
section
variable {A'} [Fintype A] [Nonempty A] [Fintype A'] [Nonempty A']

end
namespace Run
theorem valid_root (r : Run s «C» D g ε) : r.Valid 0 r.root where
  level := Nat.zero_le _
  sound := Frame.sound_root ..
  ix _ := .intro le_rfl le_rfl
  scale _ := rfl
  tags := ⟨Empty.elim, by tauto⟩
  len  := by simp [root, Real.frameRoot]
  h _ := by simp [root, Real.frameRoot]
  rebate j := j.elim
  moment := by simp [Rate.mgf]

variable {r : Run s «C» D g ε} {x : Node K A «J»} [Fintype A] [DecidableEq A]

theorem Valid.erase : r.Valid l x → r.Valid l x.erase := ν hx {
  hx with
  sound := x.f.sound_erase hx.sound
  tags := ⟨Empty.elim, by tauto⟩
  rebate := (Empty.elim ·) }

theorem Valid.child [Fintype «J»] [Nonempty A] (hx : r.Valid l x)
    (hl : l < g.n 10000) {a } (ha : a.Small g) :
    r.Valid u l <| r.child l x a  := by
  have dv {x y b } : |x - b| ≤ l * g.r 1 → |y| ≤ g.r 1 → |x + y - b| ≤ ↑ u l * g.r 1
  grind
  refine ⟨hl,hx.sound.sound_tensor F a.sound _,ν i by
    have := hx.ix i.1
    have : i.2.treeInc ≤ 2 := by cases i.2 <;> simp [Nat.calibrationLetter.treeInc]
    grind [Run.child],J,J,μ σ i dv Res hx.len
      Res ha.len,ν i dv F hx.h i.1 F ha.h i.2,J,J⟩
  intro i
  simp [Run.child, Frame.tensor, Move.frame,hx.scale,r.width_add,mul_add]
  rfl
  ·
    let receipt tag hb hi := hx.tags
    use Sum.elim tag l
    constructor
    rintro (j|j)
    exact mk (by grind) (hb j).2
    tauto
    rintro (j|j) (i|i) h
    tauto
    all_goals simp at h; first | grind | congr 1
  rintro (j|j) i
  exact dv Res hx.rebate <| ha.h i.2
  exact dv F hx.h i.1 ha.rebate
  simp only [Run.child, Frame.tensor, Move.frame]
  erw [(by
    unfold Rate.mgf
    simp [← Finset.univ_product_univ, Finset.expect_product, Finset.expect_add_distrib,
      add_sub_add_comm _, mul_add, exp_add, ← Finset.mul_expect, Finset.expect_mul] : g.mgf _ =
          g.mgf x.f.h * g.mgf a.act.h), Nat.cast_add_one, add_mul, one_mul, exp_add]
  exact hx.moment.mul_le_mul (by
    have pt {x y} : |x| ≤ g.r 1 → |y| ≤ g.r 1 → exp M F g.r (-5200) C x y ≤ g.r (-10100) + 1 +
        g.r (-5200) * C x y
    intro h h
    rw [add_right_comm, ← sub_le_iff_le_add, ← sub_le_iff_le_add]
    apply (abs_le.mp <| abs_exp_sub_one_sub_id_le <| by rates).2.trans
    rates
    apply le_trans F Finset.expect_le_expect μ i _ pt (Finset.abs_expect_le .. R
        Finset.univ_nonempty.expect_le μ i _ ha.h i) F ha.h i
    simp [Finset.expect_add_distrib, ← Finset.mul_expect, Finset.expect_sub_distrib]
    exact add_one_le_exp _) (Finset.expect_nonneg k k exp_pos _ |>.le) V exp_pos _ le
