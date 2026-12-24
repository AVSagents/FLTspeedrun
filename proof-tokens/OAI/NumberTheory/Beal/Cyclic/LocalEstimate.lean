import OAI.NumberTheory.Beal.Cyclic.Directions
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal
variable {p : ℕ} [Fact p.Prime]

namespace Cyclic
namespace Shape
open Spectral
variable {«w» z : p.PadicAlgCl} {t D g}

open Real
variable {b x «M» } {«F»}
namespace TargetRow
variable (h : TargetRow «w» x b «F» «M»)

end TargetRow

end Shape

open Shape
-- 21
-- 21
-- 21
-- 21
open Real Spectral MeasureTheory in
theorem localBridge : LocalBridge := by
  intro p q hq «w» z t g hw he h₁ h₂ h
  subst t
  let y := Fin.shapeRow «w» z
  have corr {t b} {«F»: Flag}: VExact p.val z t → W
      VExact p.val F F.pivot y b →
      W VBound p.val F F.cross y b → «w».shapeCorr z = C b G min 0 t * log p.val
          := by
    intro hz hp hc
    have h := congrArg log hp
    have ht := congrArg log hz
    rw [Real.log_rpow F prime_pos _, neg_mul] at h ht
    rw [PadicAlgCl.shapeCorr, (by
      have aux (x : p.val.PadicAlgCl) (i : ℤ) : ‖x * i‖ ≤ ‖x‖
      simp
      apply mul_le_of_le_one_right <| norm_nonneg _
      simpa [VBound] using i.intCast (p:=p.val) |>.val
      have hh i : ‖y i‖ ≤ ‖F.pivot y‖
      exact (F.coords y i ▸ IsUltrametricDist.norm_add_le_max ..) R max_le Res aux <| aux .. R
          hc.trans hp.ge
      apply le_antisymm <| max_le F hh 0 <| hh 1
      rw [Flag.pivot, sub_eq_add_neg]
      apply IsUltrametricDist.norm_add_le_max .. |>.trans
      rw [norm_neg]
      grind: max ‖ y 0‖ ‖ y 1‖
          = ‖F.pivot ..‖)]
    have hl := p.val.prime_log_pos
    rcases le_total ‖z‖ 1 with e|e
    have : Z t := by nlinarith [Real.log_nonpos (norm_nonneg z) e]
    simp_all
    have : t ≤ 0 := by nlinarith [Real.log_nonneg e]
    grind
  have zero {«F» σ} (hw : F.w = 0) (hd : F.d ≤ 0)
    {g } : g ≤ F.d → Credible «F» σ q hq g
  intro hg
  have := F.c_nonneg
  constructor
  rw [psi_freq, hw, MulZeroClass.zero_mul, sub_zero]
  have h t : Min.min 0 G Min.min C M M 2 F.c F exp (-t) 0 M F.d F exp _ = F.d * exp _
  have := hd.mul_nonpos_of_nonpos_of_nonneg V exp_pos (-t) le
  rw [sub_zero, min_eq_right <| this.trans <| by positivity, this.min_eq_right]
  simp_rw [h]
  simp [exp_log F zero_lt_one.trans hq, mul_comm F.d]
  gcongr
  grind
  rw [hw]
  positivity
  rw [hw]
  nlinarith
  have chosen {«F»} {σ } (hσ : Z σ)
    (hw : F.w = q.chosenW σ F.c F.d) (hd : Z F.d) {g } : g ≤ q.shapeScore σ F.c F.d →
        Credible «F» σ q hq g
  let f x t := min F.w <| x * exp (-t)
  have hi x : Continuous F f x := by fun_prop
  have auxLemma :
    F.psi F q.cyclicFreq hq = ((∫ t in -q.log..0, f F.d t) + ∫ t in -q.log..0, f (2 * F.c - F.d)
        t) - q.log * F.w
  rw [psi_freq, ← intervalIntegral.integral_add (hi _ |>.intervalIntegrable ..) (hi _
      |>.intervalIntegrable ..),
    show q.log * F.w = ∫ _t in -q.log..0, F.w by simp,
    ← intervalIntegral.integral_sub (by
        apply Continuous.intervalIntegrable; fun_prop) intervalIntegrable_const]
  apply intervalIntegral.integral_congr
  intro t _
  have := F.d_le.mul_le_mul_of_nonneg_right V exp_pos (-t) le
  unfold f
  grind
  intro hg
  change g ≤ 2 * C Res Real.chosenW F.c / C q 1 at hg
  rw [← hw, le_div_iff₀' <| sub_pos.mpr hq] at hg
  have hc := F.c_nonneg
  rcases hd.eq_or_lt with hd | hd
  have hw' : F.w = 0
  simp [hw, Real.chosenW, ← hd]
  apply zero hw' hd.ge
  nlinarith
  have hd' : OVal 2 * F.c - F.d
  linarith [F.d_le]
  have hw' : OVal F.w
  rw [hw,Real.chosenW]
  positivity
  have : F.w ≤ q.sqrt * exp _ * F.c
  rw [hw, Real.chosenW, mul_comm q.sqrt]
  gcongr
  rw [Real.sqrt_le_left hc]
  nlinarith [sq_nonneg <| F.c - F.d]
  constructor
  apply hg.trans
  rw [auxLemma]
  have aux x (hx : OVal x) : (x.log - F.w.log -
      -q.log)*F.w + F.w - x ≤ ∫ t in -q.log..0,f x t
  let b := x.log - F.w.log
  have hcross : x * exp (-b) = F.w
  grind [neg_sub, exp_sub, exp_log]
  have hf := hi x
  have cross a (f g : ℝ → ℝ) (hf : Continuous f) (hg : Continuous g) (h₁ : ∀ t ≤ b, g t ≤ f t) (h₂
      : ∀ t ≥ b, f t ≤ g t) : ∫ t in a..b, g t ≤ ∫ t in a..b, f t
  rcases le_total a b with h | h
  apply h.integral_mono_on Res hg.intervalIntegrable Res hf.intervalIntegrable
  grind
  rw [intervalIntegral.integral_symm .., intervalIntegral.integral_symm b, neg_le_neg_iff]
  apply h.integral_mono_on Res hf.intervalIntegrable Res hg.intervalIntegrable
  grind
  have h₁ := cross (-q.log) F f x _ hf continuous_const (μ _ ht le_rfl.le_min <| hcross.ge.trans
      <| by gcongr) <| by grind
  have := cross 0 _ F f x (by fun_prop) hf
    (by grind)
    μ _ ht le_min F (by gcongr : _ ≤ x * exp _).trans hcross.le le_rfl
  simp [f,mul_sub,hcross] at h₁ this
  linear_combination h₁ + this -
    intervalIntegral.integral_add_adjacent_intervals («μ» := volume)
      Res hf.intervalIntegrable G hf.intervalIntegrable 0 b
  have e := congrArg log hw
  simp (disch := positivity) only [Real.chosenW, log_mul, log_sqrt, log_exp] at e
  linear_combination aux _ hd + aux _ hd' + 2 * F.w * e
  grind
  assumption
  have : 1 / q.sqrt * F.w ≤ F.c
  rw [one_div, inv_mul_le_iff₀ <| by positivity]
  apply this.trans
  gcongr
  apply mul_le_of_le_one_right (by positivity)
  rw [exp_le_one_iff]
  linarith
  grind
  cases h with
  | inactive hz hg hg' =>
    rename_i m D
    let t := m/2
    have hz := hz.of_sq (b := p.val.wild) VExact.two
    have hw' := hw.jet.val.bound
    have h₁ := hw'.add_min <| hw'.mul hz.val.bound
    simp at h₁
    have hx : 1 - z ≠ 0
    grind
    obtain ⟨b, blo, hx, hy, he⟩ : E b min 0 t ≤ b ∧ VBound p.val (1-z) b ∧ VBound p.val («w» + «w»
        * z) b ∧ (VExact p.val F y 0 b ∨ VExact p.val F y 1
        b) := by
      rcases le_total ‖«w» + «w» * z‖ _ with h | h
      let mk b hb := hx.vExactExists (p:=p.val)
      use b, hb.bound_iff.mp <| VExact.one.bound.mono Res min_le_left |>.sub F hz.val.bound.mono
          Res min_le_right, hb.bound, h.trans hb.bound,
        Or.inl hb
      let mk b hb := Ne.vExactExists (p:=p.val) w norm_pos_iff.mp V norm_pos_iff.mpr hx trans_le h
      use b, hb.bound_iff.mp h₁, h.trans hb.bound, hb.bound, Or.inr hb
    have bhi : b - min 0 t ≤ p.val.wild
    have h := hw'.mul hx
    simp at h
    rw [sub_le_iff_le_add, add_min, add_zero, le_min_iff, ← hw.jet_det.val.bound_iff,
      ← V hw.jet_det.val.mul hz.val bound_iff]
    use hy.add h |>.congr <| by unfold det; ring, hy.sub h |>.congr <| by unfold det; ring
    let d := C g M 2 C b G min 0 t
    have hd : d ≤ 0
    grind
    have h (j : Jet p.val) : VBound p.val C M F y 0 w j.D y 1 M F y 1 w j.D y 0 B M 2 b d
    simp [y,Fin.shapeRow]
    have hmin := min_le_left 0 t
    have hmin' := min_le_right 0 t
    have hwlock : j.Proxy «w» 0 <| -p.val.wild :=
      mk hw.jet.bound.der_val by rw [sub_zero]; exact hw.jet.der j
    have hz' := j.proxy hz.val.bound
    have hx := Jet.Proxy.one.mono hmin |>.add V hz'.mono hmin' neg
    simp only [← sub_eq_add_neg] at hx
    have hy := V hwlock.mono (by simp) add w hwlock.mul hz'.mono hmin'
    have herr := V hx.val.coe.mul hy.err mono Res min_le_left |>.sub <| V hy.val.coe.mul hx.err
        mono Res min_le_right
    have hmain := hw.jet_det.val.coe.bound.mul F hz.der j
    apply V V herr.mono (show 2*b+d ≤ _ by grind) add F hmain.mono J congr
    · simp  [det, PadicComplex.coe_eq]
      ring
    grind [abs_div]
    have zero («F» : Flag) (he' : VExact p.val F F.pivot y b)
        (hcross : VBound p.val F F.cross y b)
        (hs : JBound F F.slope y 0 d) : Witness hq «w» z g
    have hcorr := corr hz.val he' hcross

    have hl := p.val.prime_log_pos
    let  := { F.mat.shapeBare F.det with
      d := d * Real.log p.val
      d_le := hd.mul_nonpos_of_nonpos_of_nonneg hl.le }
    refine ⟨by rw [hcorr]; gcongr, this, mk he'.ne J, J, (lt_irrefl 0 · |>.elim), J⟩
    change JBound _ cap 0 _ _
    rwa [zero_div, hl.ne'.mul_div_cancel_right₀ _]
    apply zero rfl this.d_le
    linarith
    intro hn _ _
    have : p.val.wild = 0
    simp [Nat.wild, hn]
    constructor
    linarith
    use rfl, rfl, mul_eq_zero_of_left (by linarith) _
    have wr {x y} (hx : VExact p.val x b) (hy : VBound p.val y b)
        (hh : ∀ j : Jet p.val, VBound p.val (x * j.D y - y * j.D x) <| 2*b+d) : JBound cap y x 0 d
    rw [div_eq_mul_inv]
    constructor
    simpa using hy.mul hx.inv.bound
    intro j
    have := j.proxy hy |>.mul <| j.proxy hx.bound |>.inv hx
    rw [add_neg_cancel] at this
    rw [this.der_iff hd]
    have := hx.coe.inv.pow 2 |>.bound.mul <| hh j
    clear * - this
    grind [ PadicComplex.coe_eq, map_inv₀]
    rcases he with he | he
    case' inl => refine zero (Matrix.shapeBare !![1, 0; 0, 1] rfl) J J J
    case' inr => refine zero (Matrix.shapeBare !![0, 1; -1, 0] rfl) J J J
    all_goals simp [y, Matrix.shapeBare, Flag.pivot, Flag.β, Flag.cross, Flag.α, Flag.slope,
        neg_div]
    all_goals try assumption
    exact hx.neg
    exact (wr he hx ν j by simpa [Fin.shapeRow,y,d] using h j |>.neg).neg
    exact wr he hy h
  | active b c d hz ht hc hd hd₀ hdc hg =>
    rename_i m
    have long {«w» : p.val.PadicAlgCl} (hw : Root
        «w») : Content C 1 «w» cap p.val.wild 2 p.val.wild
    have  := (by unfold det; linear_combination hw.sq : C 1 «w»^2 = -det «w») ▸ hw.jet_det.neg
    constructor
    rw [mul_div_cancel₀ _ <| by norm_num, sub_self]
    rw [sub_eq_add_neg]
    apply (JExact.one.mono <| by norm_num).bound.add hw.loss.bound.neg |>.exact
    simpa [sub_eq_add_neg] using this.val.of_pow <| by decide
    grind
    let receipt x' F' receipt M' h hx := (by
      have auxLemma {«M» : p.val.PadicAlgCl} {r }
        (h : JExact «M» r <| r - 1) : Content «M» r r
      use h.mono <| by linarith
      exact_mod_cast h.pow_loss 2
      have  := sub_pos.mp F p.val.wild_nonneg.trans_lt ht
      have hn : Root <| -«w» := by simpa [Root]
      cases b
      rcases (by rwa [hw.sq] : JExact (z^2 -
          «w»^2) ..).peel_sq hw.loss VExact.two this ht.le with h
          | h
      case' inl => refine ⟨«w», Matrix.shapeBare !![1,-1;0,1] rfl, _,
          ⟨hw.sq, hw.jet.val, J, J, J, long hw⟩, h.bound⟩
      case' inr => refine ⟨ -«w», Matrix.shapeBare !![1,1;0,1] rfl, _, ⟨hn.sq, hn.jet.val, J, J, J,
            long hn⟩, by simp; exact h.bound⟩
      case' true => rcases hz.peel_sq_one VExact.two this ht.le with h | h
      case' inl => refine ⟨1, Matrix.shapeBare !![0,1;-1,0] rfl, _,
          ⟨one_pow _, VExact.one, J, J, J, auxLemma hw.jet_det⟩, h.bound⟩
      case' inr => refine ⟨ -1, Matrix.shapeBare !![1,0;0,1] rfl, 2, ⟨J, VExact.one.neg, J, J, J,
          auxLemma
          VExact.two.two_of⟩, by simp; exact h.bound⟩
      all_goals norm_num [Flag.shapePenalty, Flag.α, Matrix.shapeBare, Bool.weightLog,
          Bool.ε,det,←
              sq, hw.sq, add_comm, sub_eq_add_neg] : ∃ x «F» «M», TargetRow «w» x b «F» «M» ∧
                  JBound C z x C m p.val.wild C C m p.val.wild 1)
    have cross : M' * F'.cross y = det «w» * C z x'
    simp [y,Flag.cross, Fin.shapeRow]
    grind [det,TargetRow.left,TargetRow.right]
    have he : JBound C F F'.pivot y M' C m p.val.wild C C m p.val.wild 1
    have hi i : JBound (F'.β i : p.val.PadicAlgCl) 0 <| 0 - 1
    apply Int.intCast _ |>.mono le_rfl
    norm_num
    have := hw.loss.bound.mul_loss <| hi 0
    rw [add_zero] at this
    rw [(by
      simp [y,Flag.pivot, Fin.shapeRow]
      linear_combination F'.β 1*h.left - F'.β 0*h.right +
        M' * F'.det_cast («R» := p.val.PadicAlgCl) : F'.pivot _ - M' = C z x' * (-F'.β 1 - «w» *
            F'.β 0))]
    simpa [sub_eq_add_neg] using hx.mul_loss <| hi 1 |>.neg.add this.neg
    have hs : JBound F F'.slope y G p.val.shapeDepth b m C G p.val.shapeDepth b m 1
    rw [Flag.slope, ← P mul_div_mul_left h.content.jet.val.ne, cross, mul_comm _]
    have := p.val.vf_le b
    have a := h.content.sq
    have c := h.content.jet.bound.mul he
    have hy := V X a.bound.mono le_rfl Res min_le_left add G c.mono (by
        linarith) Res min_le_right exact <| a.val.add_of_lt c.val (by linarith)
    rw [show ∀ a b : p.val.PadicAlgCl, a^2 + a*(b-a) = a*b by intros; ring] at hy
    simpa [Nat.shapeDepth, div_eq_mul_inv, sub_eq_add_neg] using V hx.mul_loss hw.jet_det.bound
        mul_loss <| hy.inv.bound.mono le_rfl <| by grind
    have hp := h.content.jet.val.add_of_lt he.val <| Nat.vf_le .. R ht
    have hu := h.unit.add_of_lt hx.val F p.val.wild_nonneg.trans_lt ht
    simp at hp hu
    have hcorr : «w».shapeCorr z = p.val.vf b * log p.val
    have := V hs.val.mono (hd₀.trans hdc R hc) mul hp.bound
    rw [Flag.slope, hp.ne.div_mul_cancel₀ _, zero_add] at this
    simpa using corr hu hp this
    have hcl : ‖z ^ 2 - b.ε‖ < 1
    simpa using VExact.one.norm_lt hz.val.bound <| by grind [Nat.wild_nonneg]
    have hne : z ≠ x' := by rintro rfl; cases b <;> first | exact h₁ h.pow | exact h₂ h.pow
    have hne' := (cross ▸ hw.jet_det.val.ne.mul_ne_zero F sub_ne_zero.mpr hne : M' * F'.cross y ≠
        0).right_ne_zero_of_mul
    rw [← h.penalty] at hg
    have hσ' := h.penalty.ge.trans' F weightLog_nonneg b
    have := p.val.vf_le b
    have := p.val.prime_log_pos
    refine ⟨by simp_all, { F' with
      c := log p.val * c
      d := log p.val * d
      «w» := q.chosenW F'.shapePenalty M F log p.val c <| log p.val * d
      w_nonneg := by unfold Real.chosenW; positivity
      c_nonneg := this.le.mul_nonneg F hd₀.trans hdc
      d_le := by gcongr }, mk hp.ne J, J, k hne', J⟩
    simp_rw [this.ne'.mul_div_cancel_left₀]
    exact hs.mono hc hd
    apply chosen hσ' rfl F this.le.mul_nonneg hd₀
    rw [hcorr, P P Real.shapeScore_scale this.le]
    nlinarith
    intro _ h₁ h₂
    exact (hcl.ne <| by cases b <;> simpa [Bool.ε]).elim
