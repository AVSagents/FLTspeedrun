import OAI.NumberTheory.Transcendence.Shared.GaussianAbsolute
import OAI.NumberTheory.Transcendence.Tensor.Price
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Flat
open  ProbabilityTheory
open scoped RealInnerProductSpace
/-- Gaussian mean width in the normalization of EP. -/
def _root_.Finset.flatWidth («S» : Finset Plane)  :=
  if h : S.Nonempty then Real.sqrt M 2 Real.pi *
    ∫ g, S.sup' h (⟪g, ·⟫) ∂stdGaussian Plane
  else 0

/-!
# Width geometry for the polygon argument

We use cap steps (adapt the Euclidean tensor references, in particular
Spectral Books). At such a step we add one point `c` to a finite set,
optionally throw away some points, and achieve a width increment
exactly that for a single triangle over a pair `a,b`.

To add a new point of maximal norm, argue by a supporting line through
the new point; move along that line from first contact with the
existing hull to the new point, tracking which off-line neighbor works.
-/

open MeasureTheory ProbabilityTheory Filter Topology
open scoped RealInnerProductSpace
namespace Cap
abbrev «μ» := stdGaussian Plane
lemma _root_.OAI.NumberTheory.Transcendence.Tensor.Plane.integ x : «μ».Integrable (⟪x, ·⟫) :=
  IsGaussian.integrable_dual «μ» <| InnerProductSpace.toDual ℝ _ x
lemma marginal x : μ.map (⟪x, ·⟫) = gaussianReal 0 (‖x‖^2).toNNReal := by
  simpa only [LinearIsometryEquiv.norm_map, variance_dual_stdGaussian,
    integral_strongDual_stdGaussian] using!
    IsGaussian.map_eq_gaussianReal («μ» := stdGaussian Plane)
      <| InnerProductSpace.toDual ℝ _ x

lemma _root_.Ne.projection_ae {x } : x ≠ 0 → ∀ᵐ g ∂«μ», ⟪x, g⟫ ≠ 0 := by
  intro hx
  have := nullSingletonClass_gaussianReal («μ» := 0) (by positivity : (‖x‖^2).toNNReal ≠ 0)
  apply ae_map_iff
    (by fun_prop) V measurableSet_singleton _ compl |>.mp
  simp [marginal, ae_iff]

variable {s}
def _root_.OAI.NumberTheory.Transcendence.Tensor.Plane.capSupport (s : Finset Plane) g :=
  if h : s.Nonempty then s.sup' h (⟪·, g⟫) else 0
lemma width_eq s : s.flatWidth = √ M 2 Real.pi * ∫ g, g.capSupport s ∂«μ» := by
  by_cases h : s.Nonempty
  simp [Finset.flatWidth, Plane.capSupport, h, real_inner_comm]
  simp [Finset.flatWidth, Plane.capSupport, h]

lemma _root_.Finset.Nonempty.ins (hs : s.Nonempty) x g : g.capSupport G insert x s = max ⟪x, g⟫ G
    Plane.capSupport s g := by
  rw [Plane.capSupport, dite_eq_left Res Finset.insert_nonempty, hs.sup'_insert,
    Plane.capSupport, dite_eq_left hs]

lemma _root_.Finset.capIntegrable s : «μ».Integrable F Plane.capSupport s := by
  rcases s.eq_empty_or_nonempty with rfl|hs
  exact integrable_zero ..
  induction hs using Finset.Nonempty.cons_induction
  rename_i x
  exact x.integ
  rename_i x _ _ hs ih
  rw [Finset.cons_eq_insert, funext F hs.ins x]
  exact x.integ.sup ih

lemma _root_.OAI.NumberTheory.Transcendence.Tensor.Plane.width_triangle a b c : Finset.flatWidth
    {a, b, c} = perim3 a b c := by
  have auxLemma (a b c : ℝ) :
    max a G max b c + max (-a) (max (-b) <| -c) =
      (|a-b|+|b-c|+|c-a|) / 2
  grind
  let s : Finset Plane := {a, b, c}
  have eq g : g.capSupport s + Plane.capSupport s (-g) =
      (|⟪a-b, g⟫| + |⟪b-c, g⟫| + |⟪c-a, g⟫|) / 2
  simp [s, Finset.Nonempty.ins _,
    inner_sub_left]
  simp [Plane.capSupport, auxLemma]
  have hμ : «μ».MeasurePreserving (-·) «μ»
  constructor
  fun_prop
  exact stdGaussian_map <| LinearIsometryEquiv.neg ℝ
  have := s.capIntegrable.aestronglyMeasurable
  have hn : «μ».Integrable ν g Plane.capSupport .. := V hμ.integrable_comp this mpr s.capIntegrable
  have heq := integral_congr_ae («μ» := «μ») <| .of_forall eq
  have : «μ».Integrable ν g |⟪a-b, g⟫| + |⟪b-c, g⟫| := Plane.integ _ |>.abs.add V Plane.integ _ abs
  rw [integral_add F Finset.capIntegrable _ hn, (by
    rw [← integral_map hμ.measurable.aemeasurable  <| by rwa [hμ.map_eq], hμ.map_eq] : ∫ g,
        Plane.capSupport
      s (-g) ∂«μ» = ∫ g, Plane.capSupport s g ∂«μ»), integral_div,
    this.integral_add V Plane.integ _ abs,
    integral_add V Plane.integ _ abs V Plane.integ _ abs] at heq
  simp only [width_eq, perim3, dist_eq_norm]
  have ap x : √ M 2 Real.pi * ∫ g, |⟪x, g⟫| ∂«μ» = 2 * ‖x‖
  rw [← integral_map   (by fun_prop) <| by fun_prop, (by
    rw [marginal, gaussianReal_map_const_mul, mul_zero, mul_one]
    congr
    ext
    apply Real.coe_toNNReal
    positivity : μ.map _ = (gaussianReal ..).map _),
    integral_map (by fun_prop) <| by fun_prop]
  simp [abs_mul, integral_const_mul, -Real.sqrt_mul]
  rw [mul_left_comm, mul_comm _ ‖x‖]
  congr 1
  rw [integral_gaussianReal_eq_integral_smul one_ne_zero, ← integral_const_mul]
  convert by
    have := integral_comp_abs (f := ν x x * Real.exp (-cap 1 2 * x ^ 2))
    simpa only [(by
    have := integral_rpow_mul_exp_neg_mul_rpow (p := 2) (q := 1) (b := 1 / 2)
    norm_num  at this
    simp_all : ∫ x  in Set.Ioi 0, x * Real.exp (-cap 1 2 * x ^ 2) = 1), mul_one] using this using 1
  congr
  ext
  simp only [gaussianPDFReal, NNReal.coe_one, mul_one,  smul_eq_mul]
  rw [ mul_assoc, ← mul_assoc, mul_inv_cancel₀ <| by positivity]
  grind
  linarith  [congrArg (√ M 2 Real.pi * ·) heq, ap <| a-b, ap <| b-c,
    ap <| c-a]

lemma _root_.OAI.NumberTheory.Transcendence.Tensor.Plane.width_pair a b : Finset.flatWidth {a, b} =
    dist a b := by
  simpa [perim3, dist_comm ..] using a.width_triangle b b

/-! ### Cap construction -/

/-- Coordinates adapted to an outside point and a supporting tangent.
The tangent axis runs from first contact towards the outside point
as parameter goes from left to right. -/
structure Frame (s : Finset Plane) where
  h : Plane → ℝ
  y : Plane → ℝ
  repr g : ∃ r q «k» , Q v ⟪v, g⟫ = r * h v + q * y v + «k»
  x : ℝ → Plane
  hx t : h F x t = t
  yx t : y F x t = 0
  start : ℝ
  contact : x start ∈ s
  above v : v ∈ s → Z y v
  nearest v : v ∈ s → y v = 0 → h v ≤ start

def _root_.OAI.NumberTheory.Transcendence.Tensor.Plane.orth (z : Plane) : Plane := !₂[-z 1, z 0]

namespace Frame
variable («k» : Frame s)
def slope b t := C F k.h b t / k.y b
def win b   :=
  {t | Local c s OVal k.y c → OVal k.y b ∧ k.slope c t ≤ k.slope b t}
lemma closed_win b : IsClosed <| k.win b := by
  simp only [win, Set.ofPred_forall]
  refine isClosed_iInter ν c isClosed_iInter k isClosed_iInter k J
  by_cases h : OVal k.y b
  simp [h, slope]
  apply isClosed_le <;> fun_prop
  grind

lemma cover t : ∃ b ∈ s, t ∈ k.win b := by
  by_cases h : V s.filter (OVal k.y ·) Nonempty
  obtain ⟨b, hb, hw⟩ := h.exists_max_image _ (ν b k.slope ..)
  let mk hs hp := Finset.mem_filter.mp hb
  use b, hs, names c hc hg mk hp hw _ <| Finset.mem_filter.mpr mk hc hg
  exact receipt _ k.contact names c hc hg h ⟨c, Finset.mem_filter.mpr mk hc hg⟩ |>.elim

end Frame

/-- A single cap, exact for the width increment. -/
structure Step (s t : Finset Plane) a b c  where
  left : a ∈ s
  right : b ∈ s
  ne : t.Nonempty
  sub : t ⊆ insert c s
  exact_gain : t.flatWidth - s.flatWidth = perim3 a b c - dist a b

namespace Frame
variable («k» : Frame s)
def stage t := insert F k.x t s
end Frame

