import OAI.NumberTheory.Beal.Cyclic.PrimeSum
import OAI.NumberTheory.Beal.Spectral
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Cyclic.Shape
open Real
/-- Valuation of the row determinant, equal to the loss in extracting square roots. -/
def _root_.Nat.wild (p : ℕ) : ℝ := if p = 2 then 1 else 0
variable (p ) (short : Bool)
/-- Value of content of a flag row (cyclic matrix at flag root). -/
def _root_.Nat.vf :=
  if short then p.wild else Nat.wild p / 2

/-- Depth in flag coordinates. -/
def _root_.Nat.shapeDepth m   := m - 2 * Nat.vf p short

/-- Active sign: short flags near +1. -/
def _root_.Bool.ε {«R» } [One «R»] [Neg «R»] (short : Bool) : «R» :=
  if short then 1 else -1

/-- Weight estimate per unit in jet parameters c,d. -/
def _root_.Real.shapeScore q σ c d   := 2 * (exp (-σ / 2) * q.sqrt * sqrt M d C M 2 c d - c) / C q 1

/-- Local estimates available in cyclic height inequality. -/
inductive «Local» (p : Nat.Primes) q (x : p.val.PadicAlgCl) gain : Prop
  | inactive {m D } (h : JExact x m <| m - D) (hg : gain = -p.val.wild)
      (hd : gain ≤ |m|/2 - D)
  | active short {m } c d
      (h : JExact C x short.ε m <| m - 1) (hm : p.val.wild < m - p.val.wild)
      (hc : c ≤ p.val.shapeDepth short m) (hd : d ≤ p.val.shapeDepth short m - 1) (hd0 : Z d) (hdc
          : d ≤ c)
      (hg : gain ≤ 2 * p.val.vf short + Real.shapeScore q short.weightLog c d)

theorem _root_.Real.shapeScore_scale q σ c d {t } : Z t → q.shapeScore σ M t c M t d = t *
    Real.shapeScore q σ c d := by
  intro ht
  unfold Real.shapeScore
  rw [show t*d * C M 2 M t c   M t d = t^2 * M d C M 2 c  d by ring,
    Real.sqrt_mul <| sq_nonneg t, ht.sqrt_sq]
  ring

end OAI.NumberTheory.Beal.Cyclic.Shape

namespace OAI.NumberTheory.Beal.Cyclic
open Real Spectral Shape
def _root_.Real.cyclicFreq (q : ℝ) (hq : 1 < q) : Band := ⟨q⁻¹,
    1,
    by positivity,
    hq.inv_lt_one_of_one_lt₀⟩

/-- A guaranteed contribution at a flag. The other inequalities on
`F.w` and `g` are to handle instability. -/
structure Credible («F» : Spectral.Flag) (σ q : ℝ) hq g  where
  gain : C q 1 * g ≤ F.psi F q.cyclicFreq hq - F.w * σ
  nonneg : OVal F.w → Z σ
  bound_w : F.w ≤ q.sqrt * exp (-σ / 2) * F.c
  bound_g : C q 1 * g ≤ 2 * C 1 cap 1 q.sqrt * F.w

def _root_.OAI.NumberTheory.Beal.Spectral.Flag.shapePenalty («F» : Spectral.Flag)  := log (F.α 0^2
    + F.α 1^2) / 2

/-- Height correction at a finite place. -/
def _root_.PadicAlgCl.shapeCorr {p } [Fact p.Prime] («w» z : PadicAlgCl p)  :=
  log G Max.max 1 ‖z‖ - log G Max.max ‖Fin.shapeRow «w» z 0‖ ‖Fin.shapeRow «w» z 1‖
def Shape.Witness {p } [Fact p.Prime] {q } hq  («w» z : PadicAlgCl p) g   :=
  «w».shapeCorr z ≤ p.wild * log p ∧
    E «F» F.FitsLocal G Fin.shapeRow «w» z ∧
      Credible «F» «F».shapePenalty q hq (g * log p - 2 * «w».shapeCorr z) ∧
      (OVal F.w → F.cross G Fin.shapeRow «w» z ≠ 0) ∧
      (p ≠ 2 → ‖z ^ 2 - 1‖ = 1 → ‖z ^ 2 + 1‖ = 1 →
        g = 0 ∧ F.Null)

def LocalBridge  :=
  ∀ p  q (hq : 1 < q) «w» z t d,
    Root «w» → z ^ 2 = t → t ≠ 1 → t ≠ -1 → «Local» p q t d → Witness hq «w» z d

open Real Spectral MeasureTheory
variable {q}
/-- Use logarithmic frequency `t = log u`. -/
theorem psi_freq («F» : Spectral.Flag) hq :
    F.psi F q.cyclicFreq hq = ∫ t in -log q..0,
      min F.w G min C M M 2 F.c F exp (-t) F.w M F.d F exp (-t) := by
  rw [Flag.psi, setIntegral_map (by exact measurableSet_Ico)
    (by fun_prop) <| by fun_prop, (by
    ext t
    simp [Real.cyclicFreq, Band.mem_iff, ← exp_zero]
    intro
    rw [← exp_le_exp (x := -log q), exp_neg, exp_log F zero_lt_one.trans hq] : exp ⁻¹'
        Real.cyclicFreq .. = Set.Ico (-log q) 0),
        integral_Ico_eq_integral_Ioc,
    intervalIntegral.integral_of_le <| by linarith [hq.log_pos]]
  simp  [div_eq_mul_inv, exp_neg]

variable {«F» }

def _root_.Real.chosenW q σ c d   := exp (-σ / 2) * sqrt q * sqrt M d C M 2 c  d

