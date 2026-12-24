import OAI.NumberTheory.Beal.Profile.Existence
import OAI.NumberTheory.Beal.ScaledModel.Rate
import OAI.NumberTheory.Beal.Segre.Content
import OAI.NumberTheory.Beal.Segre.Grid
import OAI.NumberTheory.Beal.Segre.Labels
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Segre
section
open Profile Real
variable (g : Angle) {q «k» t}

-- 5
-- 5
lemma _root_.OAI.NumberTheory.Beal.Angle.periods : 2 ≤ q → OVal «k» → Z t → ∃ D «E» : Band,
      Covers q «E» ∧ E.len = q.log ∧
      C 1 M 6 g.η * q.log ≤ D.len ∧
      (Q r OVal r → r * C W D.up 0 t r 0 ≤ «k») ∧
      Q b EnergyLe F g.side b (g.side !b) g.wide
        G E.up 0 M 3 t (k 0) <| D.up 0 t := by
  intro hq hk ht
  have hq1 : 1 < q
  linarith
  have hq0  := zero_lt_one.trans hq1
  have := g.small
  let c := cap C 1 g.η 2
  have := g.pos
  let d := cap B 1 g.η 2
  have hc3 : 1/3 ≤ c
  grind
  have hc : OVal c
  linarith
  have hd : OVal d
  grind
  let a := «k»/u t
  have : OVal a
  positivity
  let «E» : Band := ⟨_, _, by positivity, div_lt_self F hd.mul_pos this hq1⟩
  let D : Band :=
    ⟨_, a, E.pos.div_pos hc, hc.div_lt_iff₀.mpr <| hq0.div_lt_iff₀.mpr <|
        by nlinarith [hq.mul_le_mul_of_nonneg_left hc.le, show d < 2*c by grind]⟩
  refine ⟨D,«E»,E.covers hq1 V hq0.ne'.mul_div_cancel₀ _ le,J,J,J,J⟩
  exact congrArg log <| show d*a/cap M d a  q = q by field_simp
  rw [Band.len, (by grind : D.hi/D.lo = q/cap d c), hq0.ne'.log_div F hd.div_pos hc,
    div_div_div_cancel_right₀ <| by norm_num]
  linarith  [by

    have : OVal 1 - g.η
    grind
    calc
      _ ≤ cap B 1 g.η C 1 g.η - 1 := log_le_sub_one_of_pos <| by positivity
      _ ≤ 6*g.η * cap 1 2 := by
        rw [sub_le_iff_le_add, this.div_le_iff₀]
        nlinarith
      _ ≤ _ := mul_le_mul_of_nonneg_left (calc
      _ = 1 - 2⁻¹ := by norm_num
      _ ≤ log 2 := one_sub_inv_le_log_of_pos <| by norm_num
      _ ≤ _ := hq.log_le_log <| by norm_num) <| by positivity]
  intro r hr
  by_cases h : r ∈ D
  rw [P D.up_of_mem h, ht.max_eq_right]
  linarith  [lt_div_iff₀ (by positivity) h.2]
  simpa [P D.up_of_notMem h] using hk.le
  intro b x hx y hy z hz r₁ r₂ r h₁ _ hr hadd hs
  simp
  by_cases h : r ∈ D
  have : r₁ ∈ Set.Icc M c r M d r
  cases b
  exact g.radii_wide hx hy hz hr.le hadd hs |>.1
  exact (g.radii_wide hy hx hz hr.le (by linarith) <| add_comm .. R hs).2
  rw [P D.up_of_mem h, P E.up_of_mem ⟨hc.div_le_iff₀'.mp h.1 R this.1,
     this.2.trans_lt F h.2.mul_lt_mul_of_pos_left hd⟩, ht.max_eq_right,
    max_eq_right <| by positivity, ← mul_assoc]
  apply mul_le_mul_of_nonneg_right _ ht
  linarith  [this.1, hc3.mul_le_mul_of_nonneg_right hr.le]
  rw [P D.up_of_notMem h, mul_zero]
  apply mul_nonneg h₁
  simp [Band.up, rise]
  grind
end

section
open OAI.NumberTheory.Transcendence.Arith Cone ProbeCalculus Profile ScaledModel Degree Filter
  MeasureTheory Real
variable {K } [Field K] [NumberField K] {v : FinPlace K} {κ }
  («Z» : ScaledModel v κ) (g : Angle) (n : ℕ) (D : Band) (t)
/-! ## Discounted monomials in the convolution legs -/

section
variable {n}
variable (L : PriceModel) {«X» : Type}

/-- Exact convolution lift for the multi-input space. -/
def _root_.OAI.NumberTheory.Beal.ScaledModel.convLift n z : ℕ → (Bool × Fin n → Z.R z) → Z.B :=
  Function.segreCoeff μ i x Z.lab z.1 |>.lift z.2 <| x i

namespace Mesh
variable («M» : Mesh)
/-- The trial legs: input powers together with discounted exact-convolution powers. -/
def trialLegs n : Z.lab.Legs M.J <| Bool × Fin n :=
  μ z j let := Z.lab z.1 |>.lab
    Z.lab.degreePlain Z.b G Function.const _ M.s z j +
      ∑ «k» : Fin <| 2*n-1, this.legPower (this.scl (M.so j / Z.b z.1) • «Z».convLift n z «k»)

end Mesh
end

/-! ## Cost and exposure bounds for the trial -/

/-- Same profile on all inputs. -/
def _root_.OAI.NumberTheory.Beal.ScaledModel.segreFresh (f : ℝ → ℝ) : Read Z.series G g.envs n Z.R
    := g.segreInputs n k Z.win _ .id 0 f

namespace Mesh
/-- Joint trial reading. -/
def trial («M» : Mesh)  :=
  «Z».segreFresh g n M.G ⊔ g.outputs n (Z.win g.all .id 0 M.F)

variable («M» : Mesh) [Z.WindowLaws]
variable {I} {«X» : Z.ι → Type} [Finite.Each «X»] [Nonempty.Each «X»]
    {A}

lemma _root_.OAI.NumberTheory.Beal.ScaledModel.realizes_roof [Bose] {s } (hs : Q j OVal s j)
    (x : Q z «X» z → Z.B) (y : Q z «X» z → Z.R z) (hx : Q z A z |>.Typed I <| x z)
    (hy : Q z Q «w» x z «w» ∈ V Z.lab z.1 «S» z.2 ∧ Z.red z G x z «w» = y z «w») :
    (Z.win I .id 0 F M.h.roof s |>.read y : Read Z.series A) |>.Realizes ν z S j
        (PriceModel.legPower _
        <| V Z.series.lab z scl (s j / Z.b z.1) • x z).atSite w Real.coneUp M.h j := by
  have auxLemma {«J» } {x : Q z «X» z → Z.R z} hx
    f (hf : Q j Radial 0 <| f j) {s : Finset «J»} hs :
    (Z.win I .id 0 <| s.sup' hs f).read x  =
      s.sup ν j Z.win I .id 0 F f j |>.read x
  induction hs using Finset.Nonempty.cons_induction
  simp
  rename_i j _ _ hs ih
  rw [hs.sup'_cons, Finset.sup_cons, ← ih, ← Eventually.read_sup hx, win_sup F hf j <|
    P Finset.sup'_induction (names _ hx _ hx.sup) μ j _ hf j]
  rfl
  rw [← funext ν z funext (hy z · |>.2), roof_as_sup, auxLemma (.of_forall (by tauto)) _ (P
      LT.lt.hinge <| hs ·)]
  exact Read.realizes_finset_sup μ j _ realizes_hinge  F hs j
      (.of_forall ν i Z.lab i |>.lab.av_scl _)
      <| .of_forall ν z mk F hx z ν «w» hy .. |>.1

variable [Bose]

end Mesh

/-! ## Comparison with the rectangular window -/

/-- Rectangular output probe in the comparison. -/
def _root_.OAI.NumberTheory.Beal.ScaledModel.segreWindow : Probe Z.series g.all Z.R := Z.view ⟨_,
    _, g.wide_le⟩ .id 0 <| D.up 0 t
/-- Square-root degree loss applied. -/
def _root_.Nat.mainTerm   := 2*n - √ M 2 n
lemma _root_.Nat.mainTerm_nonneg : Z n.mainTerm := by
  rcases n with _ | n
  simp [Nat.mainTerm]
  refine sub_nonneg.mpr <| (sqrt_le_left <| by positivity).mpr J
  push_cast
  nlinarith

/-! ## Gluing a condition (joint interpolation) across a cut -/

/-! ## Joint trial interpolation -/

variable [Z.WindowLaws]
lemma half_mem : T cap 1 2 ℝ ∈ Set.Icc 0 1 := by norm_num

namespace Mesh

variable {g D t} {«M» : Mesh}

set_option maxHeartbeats 400000 in
lemma _root_.OAI.NumberTheory.Beal.ScaledModel.meshCompare [Bose] [SegreTheory]: M.Fits g D t →
    Z.U.asymptoticConst M n.mainTerm M g.ω M.gain ≤
      X g.outputs n W «Z».segreWindow g D t cost := by
  intro h
  let localVal := «Z».segreFresh g n M.G2
  let localVal' := g.outputs n W «Z».segreWindow g D t
  have hLocal : localVal'.Interp cap 1 2 localVal Res M.trial
  let «C» «P» :=
    localVal'.Interp cap 1 2 localVal G g.outputs n «P»
  suffices ho : «C» _ by
    have hLocal : Read.Interp cap 1 2 ⊥ localVal W «Z».segreFresh g n M.G
    rw [← inputs_tap_zero ..]
    apply Read.interp_finset_sup
    intro i _
    simpa  [view_full,win_const] using!
      Z.interp_view (c := Sector.cutFull _) («S» := .id) F Real.radialConst 0 M.radial_G2
          M.radial_G half_mem (k k
          by unfold G2; simp) (.of_forall (by tauto))
    simpa  [ trial] using hLocal.sup ho
  let «P» := Z.win g.all .id 0 M.F
  let good I := E «Q» «C» «Q» ∧ P.res I ≤ Q.res I
  have pieces : ∀ I ≤ g.all, g.wide = I ∨ g.wide.Apart I → good I
  intro I hi hi'
  use Z.view ⟨_,_,hi⟩ .id 0 M.F
  constructor
  obtain ⟨«w»,hw,ok,useWindow⟩ : ∃ «w», Radial 0 «w» ∧
    (Local z I z ∈ Set.Ioo g.wide.lo g.wide.hi → Local r D t ≤ «w» r) ∧ Z.view ⟨_,_,hi⟩ .id 0 «w»
    ≤ «Z».segreWindow g D t
  have hw := D.window_up 0 t |>.toRadial
  rcases hi' with rfl | ha
  refine receipt _ hw mk J le_rfl
  intro _ _ _ _ hr
  simpa  [P D.up_of_mem hr]
  refine receipt _ F Real.radialConst 0 mk J J
  intro z hz hzw
  let mk h₁ h₂ := hz
  grind [Sector.Apart]
  exact view_const ▸ Z.tap_le_view   hw
  have := by
    have h : Radial 0 (2 * M.F ·)
    simpa using M.radial_F.const_mul <| by simp
    exact h.of_le w measurable_const.max h.measurable.sub hw.measurable
      (by simp)
      μ _ hr max_le F h.le hr <| sub_le_self _ <| hw.le hr
  refine Read.Interp.mono J useWindow.outputs_le (show g.outputs n (Z.view ⟨_,_,hi⟩ .id 0
      F M.residual «w») ≤ ScaledModel.segreFresh .. from J) le_rfl
  exact Read.interp_finset_sup μ «k» _ interp_view hw this M.radial_F half_mem
      (k k by unfold residual; grind) <| typed_output «k»
  refine Read.le_iff.mpr names «W» _ hx J
  have hb := sees_inputs.mp hx
  refine sees_outputs.mpr mk hb.1 ν «k» J
  rw [← sub_zero G «W».prodCoeff _ «k», ← (by
    funext
    simp [Function.segreCoeff] : World.prodCoeff «W» 0 «k» = 0)]
  apply has_coeff_diff
  intro i j
  change W.Has _ <| _ - 0 * 0
  rw [zero_mul, sub_zero]
  refine ScaledModel.has_view_bilin_mixed M.radial_G2 M.radial_G2 this le_rfl le_rfl g.left_le
      g.right_le J Shape.mul F hb.2 (false, i) <| hb.2 (true, j)
  intro x hx y hy z hz r₁ r₂ r h₁ h₂ hr hadd hs
  simp only [G2, Pi.sub_apply, P mul_max_of_nonneg hr.le, mul_zero, max_le_iff]
  have hn : Q r Z M.G r := k roof_nonneg ..
  have := hn r₁
  have := hn r₂
  constructor
  positivity
  unfold «F»
  have  := hr.le.mul_nonneg F hw.le hr
  rcases M.h.roof_choice .. with he | ⟨j,he⟩
  nlinarith
  have : 2 * M.e j ≤ 2 * B G M.gap j r₁ G M.gap j r₂ + r * «w» r
  rcases lt_or_ge _ <| M.e j with ha | ha
  let receipt hz' hr' he' := h x hx y hy z _ _ _ h₁ h₂ hr hadd hs j ha
  nlinarith [M.gap_nonneg j h₁,M.gap_nonneg j h₂,ok z hz hz' r hr']
  grind
  rw [he, mul_sub, mul_left_comm, mul_sub, hr.ne'.mul_div_cancel₀ _, so]
  unfold gap at this
  subst r
  grind
  exact win_res M.radial_F hi |>.le.trans (view_res (c := .«mk» ..)).ge
  suffices aux : Q I g.wide ≤ I → I ≤ g.all → good I by
    let receipt «Q» hQ hPQ := aux _ g.wide_le le_rfl
    apply hQ.mono le_rfl le_rfl
    apply LE.le.outputs_le
    simpa using hPQ
  intro I hI
  induction hI using Sector.subsector_induction
  exact ν hi pieces _ hi <| .inl rfl
  rename_i I «J» Kx s hJ _ ih
  intro hi
  let receipt «Q» hQ hPQ := ih <| s.left_le.trans hi
  let receipt «R» hR hPR := pieces Kx F s.right_le.trans hi <| .inr <| s.apart.mono hJ le_rfl
  use «Q» ⊔ «R»
  constructor
  simpa [«C»,outputs_sup] using hQ.sup hR
  classical
  have hl := hPQ.trans <| LE.le.res_mono F s.left_le.trans hi (le_sup_left (b := «R»))
  have hr := hPR.trans <| LE.le.res_mono F s.right_le.trans hi (le_sup_right (a := «Q»))
  rcases s with s|s <;> rw [s.bisect.pair.le_partition] <;> simp [hi.res_res _ s.left_le,
      hi.res_res _ s.right_le,hl,hr]
  have hu := hLocal.cost half_mem
  have hd : localVal.cost = T 2 ℝ • («Z».segreFresh g n M.G).cost
  simp only [localVal, ScaledModel.segreFresh, inputs_cost, up_zero, Finset.smul_sum]
  congr with i
  rw [LE.le.probeDefect_of_ge F tap_le_win_zero M.radial_G2,LE.le.probeDefect_of_ge F
      tap_le_win_zero M.radial_G, ← up_zero, ← Probe.cap, ← Probe.cap]
  rw [win_cap_μ M.radial_G2, win_cap_μ M.radial_G]
  simpa [G2, integral_const_mul] using Asymptotic.mk_const_mul ..
  norm_num [hd,smul_smul] at hu
  rw [← sub_le_iff_le_add] at hu
  let localVal'' := M.trial «Z» g n
  have hLocal' : Z.U.asymptoticConst M cap _ 2 M g.ω M.gain ≤
    localVal''.cost - («Z».segreFresh g n M.G).cost
  classical
  have hs z «k» x :
    «Z».convLift n z «k» x ∈ V Z.lab z.1 «S» z.2 ∧
      Z.red z («Z».convLift n z «k» x) = x.segreCoeff «k»
  let := Z.lab z.1
  let y i : this.S z.2 := mk G this.lift z.2 F x i this.lift_mem _
  have he : «Z».convLift n z «k» x = X Function.segreCoeff y «k» val
  simp [ScaledModel.convLift,Function.segreCoeff,y,ite_apply,apply_ite,this]
  rw [he]
  use V y.segreCoeff «k» prop, this.red_coe _ R J
  simp only [Function.segreCoeff, map_sum, map_mul, apply_ite, map_zero]
  simp [y, ← this.red_coe, this.red_lift]
  have aux {D : Type} [Fintype D] {«R» : D → Read Z.series G g.envs n Z.R}
    (p : Q z M.J → D → Leg _ (Bool × n.Fin → Z.R z))
    (h : Q d «R» d |>.Realizes ν z S j (p z j d).atSite w Real.coneUp M.h j) :
    Finset.univ.sup «R» |>.Realizes ν z S j (S d p z j d).atSite w Real.coneUp M.h j
  refine (Read.realizes_finset_sup (by tauto)).congr <| .of_forall ν z J
  rw [Finset.sum_comm]
  congr with j
  exact map_sum (⟨⟨(·.atSite _), Leg.atSite_zero _⟩, (by simp)⟩ : Leg .. →+ Body
    ..) ..|>.symm
  have hr : «Z».segreFresh g n M.G |>.Realizes ν z S j (Z.lab.degreePlain Z.b M.s z j).atSite w
      Real.coneUp
        M.h j
  apply aux ..
  intro i
  exact «Z».realizes_roof «M» M.spos _ _ (by tauto) μ z _ ⟨Z.lab z.1
      |>.lift_mem _, (by simp)⟩
  have hLocal : localVal''.Realizes ν z S j (M.trialLegs «Z» n z j).atSite w Real.coneUp M.h j
  refine (hr.sup <| aux (D := Fin C M 2 n 1) _ ν «k» «Z».realizes_roof «M» M.sopos _ _ (k typed _)
      k hs _ «k»).congr F .of_forall ν z J
  rw [← Finset.sum_add_distrib]
  exact rfl.sum_congr μ j _ Leg.atSite_add .. |>.symm
  rw [hLocal.cost, hr.cost, gain, Finset.mul_sum]
  simp_rw [mul_left_comm g.ω _]
  apply SegreTheory.bound Z.u Z.lab Z.b Z.rate _ 0 _ M.s _ M.e _ M.spos M.ele M.enonneg
      (g.omega_pos.le.mul_nonneg <| M.exposure_nonneg ·) _ F Eventually.of_forall μ z j by
      intro «k»
      let L := Z.lab z.1 |>.lab
      let x i (y : Bool × n.Fin → Z.R z) := Z.lab z.1 |>.lift z.2 <| y i
      let s := M.s j / Z.b z.1
      let e := M.e j / Z.b z.1
      have auxLemma' {I } [Fintype I]
        (y : I → (Bool × n.Fin → Z.R z) → L.K) (hy : Q i Q x y i x ∈ L.int) {s } (hs : OVal s)  i :
        L.scl cap s F Z.b z.1 • y i ∈ (S j L.legPower (L.scl cap s F Z.b z.1 • y j)).space
      apply Leg.le_iff.mp <| Finset.single_le_sum (by simp) <| Finset.mem_univ i
      exact Leg.mem_power ν x L.int.mul_mem F L.scl_mem_int.mpr G div_nonneg hs.le V Z.b_pos z.1 le
          Res hy
      apply L.shrink (b := L.scl (-e) ^ «k».segreCount)
      erw [L.av_scl, map_pow, L.av_scl, neg_neg, neg_neg, ← exp_nat_mul, mul_comm]
      let D := Leg.Closed.subring («M» := M.trialLegs «Z» n z j) <| (Leg.Closed.sum k k
          PriceModel.closed_power ..).add
        <| Leg.Closed.sum k k PriceModel.closed_power ..
      let y := (L.scl s • x ·)
      let r := L.scl (-e)
      have hx : Q i y i ∈ D
      exact ν i P Leg.le_add_left <| auxLemma' x (k k Z.lab _ |>.lift_av _) F M.spos _ i
      have hc : ∀ i : Fin C M 2 n  1, r * Function.segreCoeff y i ∈ D
      intro j
      apply Membership.mem.le_add_right
      change r • y.segreCoeff j ∈ _
      erw [show y.segreCoeff j = L.scl s ^ 2 • x.segreCoeff j by
        simp [y,Function.segreCoeff, Finset.smul_sum, smul_smul, sq], smul_smul]
      apply L.shrink _ <| auxLemma' (fun i : Fin (2*n-1) => «Z».convLift n z i) (μ i x Z.lab z.1
          |>.av_le_one_of_mem (hs ..).1) F M.sopos _ j
      simp [r, L.av_scl, ← exp_nat_mul, ← exp_add, so, sub_div, mul_div_assoc, s, e]
      let x := y
      open Finset in
      change r ^ «k».segreCount * ∏ i, F x i ^ «k» i ∈ D
      generalize hd : «k».segreCount = d
      replace hd := hd.ge
      unfold Function.segreCount Nat.segreLoss at hd
      induction d generalizing «k» with
      | zero => simp; exact D.prod_mem μ i _ D.pow_mem F hx i _
      | succ d ih =>
      let «w» (z : ℕ) := 3^ C u M 2 n   z
      let pen («u» : Bool × n.Fin → ℕ) := S b S i «w» F «u» (b,i)
      induction «k» using measure pen |>.wf.induction
      rename_i «k» rec
      let receipt t ht gap := exists_mem_notMem_of_card_lt_card <| show # F univ.image «k» < # F
          range u M
          2 n from card_image_le.trans_lt <| by simp
      simp at ht gap
      have large (b : Bool) : (univ.filter fun i : Fin n => t < «k» (b,i)).Nonempty := by
        simp [Finset.Nonempty]
        by_contra! h
        have : (S i «k» (b,i)) ≤ n*M 2 n := by
          simpa using sum_le_sum (s := univ) μ i _ h i R ht
        cases b <;> omega
      choose a ha hmin using ν b exists_min_image _ id F large b
      simp [-Bool.forall_bool] at ha hmin
      let «u» (p : Bool × n.Fin) := «k» p - if p.2 = a p.1 then 1 else 0
      let bump (c : Bool → n.Fin) (p : Bool × n.Fin) := «u» p + if p.2 = c p.1 then 1 else 0
      have hk : bump a = «k» := by
        ext ⟨b,i⟩
        grind
      have total c b : S i bump c (b,i) = u (S i «u» (b,i)) := by simp [bump, sum_add_distrib]
      rw [← hk, total, total] at hd
      have hbase := ih «u» <| by omega
      -- Adding one copy drops the weight by L. The two selected drops
      -- together are smaller than the drop from any earlier index.
      have mono : Antitone «w» := names i j h Nat.pow_le_pow_right (by decide) <| by omega
      let L p := «w» F «u» p - «w» u F «u» p
      have drop c : pen F bump c + S b L (b,c b) = pen «u» := by
        rw [show (S b L (b,c b)) = S b S i if i = c b then L (b,i) else 0 by simp]
        simp only [pen, ← sum_add_distrib]
        congr with b
        congr with i
        by_cases h : i = c b <;> simp [bump,h,L,«w»]
        exact Nat.add_sub_of_le <| Nat.pow_le_pow_right (by decide) <| by omega
      have big b : L (b,a b) < «w» t := by
        have := mono (show t ≤ «u» (b,a b) by grind)
        grind
      have small b i (hi : i < a b) : 2*«w» t ≤ L (b,i) := by
        have : u F «u» (b,i) ≤ t := by
          cases b <;> grind
        have := mono this
        unfold L
        unfold «w» at this ⊢
        rw [show u M 2 n  -«u» (b,i) = u C u M 2 n   u F «u» (b,i)  by omega, pow_succ]
        omega
      -- Subtract the desired monomial from the paid convolution coefficient.
      let s := V a false val + V a true val
      let z := r^d * ∏ i, F x i^«u» i
      have prod (c : Bool → n.Fin) : z * M r (x (false,c false) * x (true,c true)) =
          r^ u d * ∏ i, F x i^bump c i := by
        simp only [bump, pow_add, prod_mul_distrib]
        simp [Fintype.prod_prod_type, apply_ite, z]
        ring
      rw [← sub_sub_cancel (z * M r F x.segreCoeff s) (r^ _ * _)]
      apply D.sub_mem
      exact D.mul_mem hbase F hc mk s by unfold s; omega
      rw [← hk, ← prod]
      generalize htarg : z * (_ * (_ * _)) = y
      rw [show y = S i S j if i = a false ∧ j = a true then y else 0 by
        simp [ite_and]]
      simp only [Function.segreCoeff, mul_sum, ← sum_sub_distrib, mul_ite]
      refine D.sum_mem μ i _ D.sum_mem μ j _ J
      by_cases hij : i = a false ∧ j = a true
      · obtain ⟨rfl,rfl⟩ := hij
        simp [s, htarg]
      rw [hij.ite_eq_right, sub_zero]
      split_ifs with hsum
      · let c (b : Bool) := cond b j i
        erw [prod c]
        apply rec F bump c
        change pen F bump c < pen «k»
        have dc := drop c
        have := drop a
        simp [c] at dc this ⊢
        have := big true
        have := big false
        rw [← hk]
        have := small false i
        have := small true j
        omega
        rwa [total,total]
      simp
  intro i
  let I := g.side i.1
  have auxLemma {s } hs  :
    Z.u.oneCost Z.lab Z.b I 0 _ s =
      (Z.win I .id 0 F M.h.roof s).«cap» 0
  rw [Probe.cap, ← LE.le.probeDefect_of_ge w tap_le_win_zero P Function.radial_roof hs, ←
    Probe.cost_read_id]
  symm
  exact («Z».realizes_roof «M» hs _ _ (k Env.typed_atom) μ z x ⟨Z.lab z.1 |>.lift_mem x, Z.lab z.1
      |>.red_lift x⟩).cost
  intro j
  have := (P Function.segreExposure M.inj j F M.hpos j <| M.spos j).2.const_mul I.mass
  simp [I] at this
  refine receipt _ this J
  filter_upwards [lt_mem_nhds w neg_lt_zero.mpr M.spos j] with t ht
  have hs i : OVal (M.s + Pi.single j t : ) i
  have := M.spos i
  simp
  grind
  have h₁ := M.h.radial_roof _ hs
  have := M.h.radial_roof M.s M.spos
  apply congrArg₂ _ F auxLemma hs F auxLemma M.spos |>.trans
  refine sub_sub_sub_cancel_right .. |>.trans F (win_len_sub h₁ this W h₁.logIntegrable_sub this _
      μ _ hr by
    simpa using M.h.roof_lip M.s j t 0 hr).trans J
  simp [I]
  rfl

  have hb := smul_le_smul_of_nonneg_left F hLocal'.trans hu zero_le_two (α := ℝ)
  norm_num [Nat.mainTerm, smul_smul, ← map_smul, smul_eq_mul, ← mul_assoc] at hb ⊢
  convert hb using 2
  ring
end Mesh

end

open OAI.NumberTheory.Transcendence.Arith Cone ProbeCalculus Profile ScaledModel Degree  Real
variable {K} [Field K] [NumberField K] {v : FinPlace K} {κ}
  («Z» : ScaledModel v κ) [Z.WindowLaws] (g : Angle) (n : ℕ) (D «E» : Band) {t}
  («F») [Field «F»] [Finite «F»]
local instance {p «R» } [CommRing «R»] [Finite «R»] : Finite <| Nat.Primes.Modp p «R» :=
  Finite.of_surjective _ Ideal.Quotient.mk_surjective

abbrev _root_.OAI.NumberTheory.Beal.ScaledModel.segreWide (t : ℝ) : Probe Z.series g.all «F» :=
    Transcendence.Tensor.Plane.probeMask g.wide 0 t.coneUp

