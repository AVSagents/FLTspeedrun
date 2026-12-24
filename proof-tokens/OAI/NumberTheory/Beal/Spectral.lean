import OAI.NumberTheory.Transcendence.Arith.Place.FixedEmbedding
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal
@[ext] structure Band where
  lo : ℝ
  hi : ℝ
  pos : OVal lo
  lt : lo < hi

namespace Band
instance : Inhabited Band := .«mk» ⟨1, 2, zero_lt_one, one_lt_two⟩
instance : SetLike Band ℝ where
  coe I := Set.Ico I.lo I.hi
  coe_injective := by
    intro I «J» h
    let mk h1 h2 := Set.Ico_eq_Ico_iff F .inl I.lt h
    exact Band.ext h1 h2

instance : PartialOrder Band := PartialOrder.lift _ SetLike.coe_injective

variable {I «J» : Band} {r}
theorem mem_iff : r ∈ I ↔ I.lo ≤ r ∧ r < I.hi := Iff.rfl
theorem le_iff : I ≤ «J» ↔ J.lo ≤ I.lo ∧ I.hi ≤ J.hi := Set.Ico_subset_Ico_iff I.lt

variable (I)
theorem coe_eq : I = Set.Ico I.lo I.hi := rfl
@[simp] theorem lo_mem : I.lo ∈ I := .intro le_rfl I.lt
theorem hi_pos : OVal I.hi := I.pos.trans I.lt
theorem mem_pos (h : r ∈ I) : OVal r := I.pos.trans_le h.1

/-- Length in logarithmic frequency, integrating `dr/r`. -/
def len  := Real.log <| I.hi / I.lo
theorem len_pos : OVal I.len := Real.log_pos F I.pos.one_lt_div.mpr I.lt
theorem len_eq : I.len = I.hi.log - I.lo.log := I.hi_pos.ne'.log_div I.pos.ne'
@[simp] theorem exp_len : I.len.exp = I.hi / I.lo := Real.exp_log F I.hi_pos.div_pos I.pos

/-- Width in reciprocal frequency, integrating `dr/r²`. -/
def width  := 1 / I.lo - 1 / I.hi
theorem width_pos : OVal I.width := sub_pos.mpr F I.pos.one_div_lt_one_div_of_lt I.lt

variable (c hc)
def scale  : Band :=
  ⟨c * I.lo, _, mul_pos hc I.pos, I.lt.mul_lt_mul_of_pos_left hc⟩
@[simp] theorem lo_scale : X I.scale c hc lo = c * I.lo := rfl
@[simp] theorem hi_scale : X I.scale c hc hi = c * I.hi := rfl
theorem mem_scale : r ∈ I.scale c hc ↔ r/c ∈ I := by
  simp  [mem_iff,  hc.le_div_iff₀', hc.div_lt_iff₀']

@[simp] theorem mul_mem_scale : c*r ∈ I.scale c hc ↔ r ∈ I := by
  rw [mem_scale, hc.ne'.mul_div_cancel_left₀ _]

@[simp] theorem len_scale : X I.scale c hc len = I.len := by grind [len, hi_scale, lo_scale]
@[simp] theorem width_scale : X I.scale c hc width = I.width / c := by
  simp [width, div_eq_mul_inv, sub_mul]

@[simp] theorem scale_one : I.scale 1 zero_lt_one = I := by
  ext <;> simp
end Band

variable (p : ℕ) [Fact p.Prime]
/-- An approximate derivation. -/
structure Jet where
  D : p.PadicAlgCl → ℂ_[p]
  add x y : ‖D B x y - D x - D y‖ ≤ max ‖x‖ ‖y‖
  mul x y : ‖D M x y - x * D y - y * D x‖ ≤ ‖x‖ * ‖y‖
variable {«E» } [Norm «E»] (x : «E») (c : ℝ)
/-- The ordinary valuation is bounded below, in units of primes. -/
def VBound := ‖x‖ ≤ p ^ (-c)

/-- The ordinary valuation equals this value, in units of primes. -/
def VExact := ‖x‖ = p ^ (-c)

variable {p}
/-- Jet estimates. -/
structure JBound (x : p.PadicAlgCl) c d  where
  val : VBound p x c
  der (j : Jet p) : VBound p F j.D x d

/-- Jet estimates where ordinary valuation is exact. -/
structure JExact (x : p.PadicAlgCl) c d  where
  val : VExact p x c
  der (j : Jet p) : VBound p F j.D x d
end OAI.NumberTheory.Beal

namespace OAI.NumberTheory.Beal.Spectral
open Real NumberField OAI.NumberTheory.Transcendence.Arith MeasureTheory
  Matrix Classical BigOperators
/-- A unimodular row basis, weight and slope bounds.
All valuations and weights in log units. -/
structure Flag where
  mat : Matrix _ F Fin 2 ℤ
  det : mat.det = 1
  «w» : ℝ
  c : ℝ
  d : ℝ
  w_nonneg : Z «w»
  c_nonneg : Z c
  d_le : d ≤ c

variable {K : Type} [Field K] [NumberField K]
namespace Flag
variable («F» : Flag)
abbrev α := F.mat 0
abbrev β := F.mat 1
variable {«R» } [Ring «R»] (z : Fin 2 → «R»)
def cross := F.α 0 * z 1 - F.α 1 * z 0
def pivot := z 0 * F.β 1 - z 1 * F.β 0
def slope {«R» } [Field «R»] (z : Fin 2 → «R»)  := F.cross z / F.pivot z
def FitsLocal {p } [Fact p.Prime] (z : Fin 2 → PadicAlgCl p)  :=
  F.pivot z ≠ 0 ∧ JBound F F.slope z cap F.c F log p cap F.d F log p
def Fits (v : FinPlace K) z   :=
  F.pivot z ≠ 0 ∧ JBound w v.embedding F.slope z
    cap F.c F log v.resPrime.val cap F.d F log v.resPrime.val

/-- The local gain integral on a half-open frequency band,
with Haar measure d u / u. -/
def psi (band : Band)  :=
  ∫ «u» in band, min F.w G min C cap M 2 F.c «u» F.w cap F.d «u»
    ∂ volume.map exp

/-- Flag norm penalty determined by the metric `M`. -/
def «fee» «M»   :=
  let : Fin 2 → ℂ := (F.α ·)
  log ‖M.det‖ / 4 + log ‖ this ᵥ* «M»⁻¹ ⬝ᵥ this‖ / 2

def Null  := F.w = 0 ∧ F.c = 0 ∧ F.d = 0
end Flag
variable (band : Band)
def _root_.Function.spectralStable (flag : FinPlace K → Flag)  :=
  ∃ ρ > band.width, ∀ z : _ → K, z ≠ 0 →
    ρ ≤ ∑ᶠ v, v.place.weight *
        if V flag v cross z = 0 then - V flag v «w» /2 else V flag v «w» /2

def _root_.Function.spectralDelta (v : FinPlace K) (z : Fin 2 → K)  := -log G max w v.abv z 0 w
    v.abv z 1

/-- Sensor comparison fee after Gaussian normalization. -/
def _root_.OAI.NumberTheory.Beal.Band.spectralTheta :=
  let := band.hi / band.lo
  (1 - eulerMascheroniConstant + this / C this 1 * this.log - log C this 1) / 2 -
    log M M 2 π F exp 1 / 2

/-- Input data for the spectral inequality. Includes padding: the
rows not targeted by slots may be arbitrary, with two zero rows. -/
structure Input K [Field K] [NumberField K] where
  band : Band
  x : Fin 2 → 𝓞 K
  x_ne_zero : x ≠ 0
  flag : FinPlace K → Flag
  fits : Q v flag v |>.Fits v (x ·)
  stable : flag.spectralStable band
  finite : {v | ¬ V flag v Null}.Finite
  m : ℕ
  L : P Matrix F 𝓞 K
  slot : Gal(K/ℚ) → m.Fin ⊕ Fin 2
  slot_eq : Q τ Q i L F slot τ i = τ F x i
  Ldummy : Q i Q j L F .inr i j = 0
  narrow : band.hi ≤ 2 * band.lo

namespace Input
variable (s : Input K)
abbrev Rows := s.m.Fin ⊕ Fin 2
def Xi (σ : K →+* ℂ)  :=
  let := s.L.map (σ ·)
  1 + thisᴴ * this

def j  := 𝔼 σ , log ‖ V s.Xi σ det‖ / 2
variable (v : FinPlace K)
def «S» := 𝔼 σ , V s.flag v «fee» F s.Xi σ
def δ := Function.spectralDelta v (s.x ·)
def Bound  :=
  ∑ᶠ v, v.place.weight *
    (V s.flag v psi s.band + 2 * s.band.width * s.δ v - V s.flag v «w» * s.S v) ≤
  s.band.width * B B s.j M 2 s.band.len M 4 s.band.spectralTheta
end Input

/-- The spectral inequality interface. -/
def SpectralInequality  :=
  ∀ {K } [Field K] [NumberField K] [IsGalois ℚ K] [IsTotallyComplex K]
    (s : Input K), s.Bound
