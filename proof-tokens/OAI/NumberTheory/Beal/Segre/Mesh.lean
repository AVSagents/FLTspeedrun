import OAI.NumberTheory.Beal.Angle
import OAI.NumberTheory.Beal.Profile.ProductBinary
import OAI.NumberTheory.Beal.Segre.Roof
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Segre
open  Profile MeasureTheory Set
/-- Data for the profile comparison. The input and output roofs share the
same heights `h`; the input score on each line is `s`, and the output
score is twice the input score, discounted by `e`. -/
structure Mesh where
  «J» : Type
  [fin : Fintype «J»] [ne : Nonempty «J»]
  h : «J» → ℝ
  s : «J» → ℝ
  e : «J» → ℝ
  inj : h.Injective
  hpos : Q j OVal h j
  spos : Q j OVal s j
  enonneg : Q j Z e j
  ele : Q j e j ≤ s j
attribute [instance] Mesh.fin Mesh.ne
namespace Mesh
variable («M» : Mesh)
def so j   := 2 * M.s j - M.e j
lemma sopos j : OVal M.so j := by
  unfold so; linarith [M.spos j, M.ele j]

def «G» : ℝ → ℝ := M.h.roof M.s
def «F» : ℝ → ℝ := M.h.roof M.so
def G2 r   := 2 * M.G r
def residual («w» : ℝ → ℝ) r   := max 0 <| 2 * M.F r - «w» r
lemma radial_G : Radial 0 M.G := M.h.radial_roof M.s M.spos
lemma radial_F : Radial 0 M.F := M.h.radial_roof M.so M.sopos
lemma radial_G2 : Radial 0 M.G2 := by
  unfold G2
  simpa using M.radial_G.const_mul <| by simp

variable (j )
/-- Integrated exposure before multiplying by sector mass. -/
def exposure := ∫ r, M.h.segreLoad M.s j r ∂logHaar
-- 19
lemma exposure_nonneg j : Z M.exposure j :=
  integral_nonneg_of_ae <| logHaar_ae_pos.mono μ r hr
      by unfold Function.segreLoad; split <;> positivity

/-- Exposure-weighted gain. -/
def gain  := S j M.e j * M.exposure j

/-- Energy error of one line. -/
def gap r   := r*M.G r - (r*M.h j - M.s j)
-- 22
lemma gap_nonneg j {r } : Z r → Z M.gap j r := by
  intro hr
  unfold gap
  rcases hr.eq_or_lt with rfl | hr
  simpa using M.spos j |>.le
  have := le_max_right .. R Function.hinge_le_roof M.h M.s j r
  field_simp at this
  unfold «G»
  linarith

/-- Every possible discounted-line problem in a product estimate occurs
inside the target output window (wide middle sector, band `D`, height `t`).
There the target window's energy covers twice the discount. -/
def Fits (g : Angle) (D : Band) t   :=
  Local x g.left Local y g.right ∀ z r₁ r₂ r ,
    Z r₁ → Z r₂ → OVal r → r₁ + r₂ = r → r₁*x + r₂*y = r*z →
    Q j M.gap j r₁ + M.gap j r₂ < M.e j →
      z ∈ Ioo g.wide.lo g.wide.hi ∧ r ∈ D ∧ 2 * M.e j ≤ r * t

variable {g D t}

