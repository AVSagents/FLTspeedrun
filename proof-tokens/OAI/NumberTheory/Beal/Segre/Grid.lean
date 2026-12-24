import OAI.NumberTheory.Beal.Segre.Mesh
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Segre
open  Set Filter
  Topology
namespace Mesh
structure Small (g : Angle) (D : Band) (d : ℝ)  where
  pos : OVal d
  dlo : 8*d < D.lo
  width : D.lo/2 + 4*d < D.hi/2 - 4*d
  low : 12*d < D.lo * C B g.left.lo g.right.lo M 2 g.wide.lo
  high : 12*d < D.lo * C M 2 g.wide.hi B g.left.hi g.right.hi

variable {g D d t}

structure Grid g D (d t : ℝ) where
  small : Small g D d
  ht : Z t
  «C» : ℝ
  pos : OVal «C»
  large : t * D.hi ≤ «C» * d^2
  net : Finset ℝ
  subset : T net F Set ℝ ⊆ Icc cap D.lo 2 cap D.hi 2
  dense : Local r G Icc cap D.lo 2 cap D.hi 2 ∃ j : net, |r-j.val| ≤ d

namespace Grid
variable («G» : Grid g D d t)
section
variable (j : G.net)
abbrev paid := D.lo/2 ≤ j.val - 3*d ∧ j.val + 3*d ≤ D.hi/2
def positive := D.pos.half_pos.trans_le (G.subset j.prop).1
def bonus :=
  if G.paid j then t * C j.val M 3 d else 0
end
lemma bonus_le j : G.bonus j ≤ t * D.hi := by
  unfold bonus
  split
  next h =>
            apply mul_le_mul_of_nonneg_left _ G.ht
            linarith [h.2, G.small.pos, D.hi_pos]
  exact G.ht.mul_nonneg D.hi_pos.le

abbrev mesh : Mesh where
  «J» := G.net
  ne := by
    obtain  := G.dense _ <| left_mem_Icc.mpr <| by linarith [D.lt]
    tauto
  h j := 2 * G.C * j.val
  s j := G.C * j.val^2
  e := G.bonus
  inj := names _ _ he Subtype.ext G mul_left_cancel₀ F two_pos.mul_pos G.pos he
  hpos j := mul_pos F two_pos.mul_pos G.pos F G.positive j
  spos j := G.pos.mul_pos w sq_pos_of_pos G.positive j
  enonneg j := by
    unfold bonus
    split
    next h => exact G.ht.mul_nonneg F D.pos.half_pos.le.trans h.1
    rfl
  ele j := by
    refine G.bonus_le j R G.large.trans G mul_le_mul_of_nonneg_left J G.pos.le
    exact pow_le_pow_left₀ G.small.pos.le
      (show d ≤ D.lo/2 by linarith [G.small.dlo, G.small.pos].trans (G.subset j.prop).1) _

end Grid

/-- Mesh gains can approach logarithmic band length times target height. -/
lemma _root_.OAI.NumberTheory.Beal.Angle.exists_gain_gt g D {t b } : Z t → b < D.len * t → ∃ «M» :
    Mesh, M.Fits g D t ∧ b < M.gain :=
  by
  have  : ∀ᶠ d in 𝓝[>] 0, Small g D d
  have H (m a : ℝ) ha : ∀ᶠ d in 𝓝[>] 0, m*d < a :=
    V tendsto_nhdsWithin_of_tendsto_nhds F tendsto_id.const_mul m eventually
      <| gt_mem_nhds <| by simpa
  filter_upwards [self_mem_nhdsWithin,
    H 8 _ D.pos, H 16 _ <| sub_pos.mpr D.lt,
    H 12 _ F D.pos.mul_pos (by
      linarith [g.mean_lo] : OVal g.left.lo + g.right.lo - 2*g.wide.lo),
    H 12 _ F D.pos.mul_pos (by
      linarith [g.mean_hi] : OVal 2*g.wide.hi - B g.left.hi g.right.hi)] with d h1 h2 h3 h4 h5
  constructor <;> grind
  intro ht hb
  let f d := Real.log cap C cap D.hi 2 M 4 d B cap D.lo 2 M 4 d * M t C 1 cap M 8 d  D.lo
  let receipt d hd h := (this .. |>.and
    <| (by
    have := D.pos
    have := D.hi_pos
    fun_prop (disch := grind) : ContinuousAt ..).continuousWithinAt.eventually <| lt_mem_nhds <|
      hb.trans_eq (by
    simp [f, Band.len, div_div_div_cancel_right₀ _] : f 0 = D.len * t).symm).exists
  obtain ⟨«G»⟩ : Nonempty Res Grid
  let mk «C» hC := exists_gt <| max 0 <| t*D.hi / d^2
  let mk N receipt hN hf h := isCompact_Icc (a := D.lo/2) (b := D.hi/2).finite_cover_balls hd.pos
  let mk hp hC := max_lt_iff.mp hC
  refine ⟨hd,ht,«C»,hp,hd.pos.sq_pos_of_pos.div_le_iff₀.mp hC.le,hf.toFinset,
    by simp_all, J⟩
  intro r hr
  let receipt «w» hw hwr := mem_iUnion₂.mp <| h hr
  use mk «w» hf.mem_toFinset.mpr hw, hwr.le
  refine receipt G.mesh J h.trans_le J
  intro x hx y hy z r₁ r₂ r h₁ h₂ _ he hz j hb
  have := G.mesh.gap_nonneg j h₁
  have := G.mesh.gap_nonneg j h₂
  have hp : G.paid j
  grind [Grid.bonus]
  have aux {r } : Z r → G.mesh.gap j r < G.bonus j → |r-j.val| < 3*d
  intro hr hg
  by_contra! h
  obtain ⟨«k»,hk⟩ : ∃ «k» : G.net, |r - k.val| + d ≤ |r - j.val|
  have := G.small.pos
  obtain ⟨⟩ := G.dense (if j.val ≤ r then j.val + 2*d else j.val - 2*d) <| by grind
  grind
  apply hg.not_ge
  refine G.bonus_le j R G.large.trans J
  have := G.mesh.gap_nonneg «k» hr
  unfold Mesh.gap at this ⊢
  have h : d^2 ≤ (r-j.val)^2-(r-k.val)^2
  nlinarith [abs_nonneg C r k.val,G.small.pos,sq_abs C r k.val,sq_abs C r j.val]
  linarith [h.mul_le_mul_of_nonneg_left G.pos.le]
  have := abs_lt.mp <| aux h₁ <| by linarith
  have := abs_lt.mp <| aux h₂ <| by grind
  have hr : r ∈ D
  constructor
  grind
  grind
  use by
    have hxy : |x-y| ≤ 2
    obtain ⟨⟩ := g.left_le hx
    obtain ⟨⟩ := g.right_le hy
    grind [ g.all_lo, g.all_hi]
    subst r
    constructor <;> nlinarith [abs_le.mp
        hxy,hx.1,hx.2,hy.1,hy.2,G.small.low,G.small.high,hr.1,g.mean_lo,g.mean_hi], hr

  simp only [Grid.mesh, Grid.bonus, ite_eq_left hp]
  nlinarith

  let «M» := G.mesh
  let := M.ne
  let A : Band := ⟨D.lo/2+4*d,D.hi/2-4*d,by linarith [D.pos,G.small.pos], G.small.width⟩
  let c := t * (1-8*d/D.lo)
  change A.len * c ≤ M.gain
  open MeasureTheory Profile in

  let p j r := M.e j * M.h.segreLoad M.s j r
  have hp j : logHaar.Integrable F p j :=
    (P Function.segreExposure M.inj j F M.hpos j <| M.spos j).1.const_mul _
  have hn j {r } (hr : OVal r) : Z p j r := mul_nonneg F M.enonneg j <| by
      unfold Function.segreLoad; split <;> positivity
  calc
    _ = ∫ r, (A : Set ℝ).indicator .. ∂logHaar := by
        rw [A.measurableSet.integral_indicator, setIntegral_const, A.logHaar_real, smul_eq_mul]
    _ ≤ ∫ r, S j p j r ∂logHaar := by
        apply integral_mono_ae
        exact A.measurableSet.integrable_indicator_iff.mpr A.logHaar_lt_top.ne.integrableOn_const
        fun_prop
        filter_upwards [logHaar_ae_pos] with r hr
        by_cases hx : r ∈ A
        rw [hx.indicator_of_mem]
        change D.lo/2 + 4*d ≤ r ∧ r < D.hi/2 - 4*d at hx
        have := G.small.pos
        obtain ⟨«k»,hk⟩ := G.dense r <| by constructor <;> grind
        rcases G.mesh.h.roof_choice .. with hz | ⟨j,hj⟩
        have h := le_max_right .. R G.mesh.h.hinge_le_roof G.mesh.s «k» r
        rw [hz, sub_nonpos, hr.le_div_iff₀] at h
        have : k.val < 2*r
        linarith [hx.1,D.pos,abs_le.mp hk]
        exfalso
        apply h.not_lt_of_ge
        linear_combination this.mul_lt_mul_of_pos_left w G.pos.mul_pos G.positive «k»
        have hclose : |r-j.val| ≤ d
        refine le_trans J hk
        have := G.mesh.gap_nonneg «k» hr.le
        rw [gap, Mesh.G, hj, mul_sub r, hr.ne'.mul_div_cancel₀ _] at this
        apply sq_le_sq.mp
        apply G.pos.mul_le_mul_iff_right₀.mp
        linarith

        have hc : c * r ≤ G.bonus j
        unfold c
        rw [Grid.bonus, ite_eq_left <| by grind, mul_assoc]
        apply mul_le_mul_of_nonneg_left _ G.ht
        have := D.pos
        field_simp
        nlinarith [hx.1, abs_le.mp hclose]

        apply le_trans _ <| Finset.single_le_sum (by grind) <| Finset.mem_univ j
        unfold p
        rw [Function.segreLoad, ite_eq_left hj]
        exact hr.le_div_iff₀.mpr hc
        simp_all [Finset.sum_nonneg]
    _ = _ := by
        rw [integral_finsetSum _ <| by simp_all]
        grind [integral_const_mul, Mesh.gain, Mesh.exposure]
