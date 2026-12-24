import OAI.NumberTheory.Beal.Cone.Ordinary
import OAI.NumberTheory.Beal.Gauss.Diagonal
-- From OAI/NumberTheory/Beal/Cone/Rear.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/Cone/Back.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/Cone/Entropy.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Cone.Proof
open OAI.NumberTheory.Transcendence.Tensor MeasureTheory Filter Topology
section
variable {I «J» «S» «T» r}
section
variable (I : Sector)

/-- Rear sites at scale r. -/
def _root_.Real.proofTail (r : ℝ) := I.rear.image (r • ·)
theorem _root_.OAI.NumberTheory.Beal.Cone.Sector.rear_ne : I.rear.Nonempty :=
    Finset.insert_nonempty ..
end

theorem tail_ne I r : Real.proofTail I r |>.Nonempty :=
  I.rear_ne.image _

theorem _root_.Finset.Nonempty.top_union (hs : S.Nonempty) (ht : T.Nonempty) s :
    s.topTemp («S» ∪ «T») = max F s.topTemp «S» G Real.topTemp «T» s := by
  simp [Real.topTemp,hs,ht,Finset.sup'_union]

theorem _root_.LE.le.top_smul (hr : Z r) (hs : S.Nonempty) s :
    s.topTemp F S.image (r • ·) = r * Real.topTemp «S» s := by
  simp [Real.topTemp,hs,hr.mul₀_sup']

theorem neg_smul («S» : Finset Plane) (r : ℝ) :
    (S.image (r • ·)).image (-·) = (S.image (-·)).image (r • ·) := by
  simp  [Finset.image_image, Function.comp_def]

theorem width_mono : S.Nonempty → «S» ⊆ «T» → «S».flatWidth ≤ Finset.flatWidth «T» := by
  intro hs h
  rw [width_eq_integral_add,width_eq_integral_add]
  apply add_le_add <;> apply integral_mono F Finset.integrable_topTemp _ F
      Finset.integrable_topTemp _
  exact hs.topTemp_mono h
  exact G Finset.Nonempty.topTemp_mono F hs.image _ h.image_subset_image

/-! ### Rear support values -/

def _root_.Real.proofX («u» : ℝ) := (1 + max «u» 0)⁻¹
theorem xpos «u» : OVal Real.proofX «u» := by unfold Real.proofX; positivity
def _root_.Real.proofHigh s «u» := C s «u» * Real.proofX «u»
def _root_.Real.proofLow s «u» := -u s * Real.proofX «u» + 1

theorem top_both (I : Sector) s :
    s.topTemp I.rear = max (-1) G max F s.proofHigh I.hi G Real.proofHigh (-s) (-I.lo) ∧
    s.topTemp F I.rear.image (-·) = max 1 G max F s.proofLow I.hi G Real.proofLow (-s) (-I.lo) := by
  have e d «u» :
      s.topTemp F d.rearSide «u» = Real.proofHigh M d s «u» ∧
      s.topTemp F V d.rearSide «u» image (-·) = Real.proofLow M d s «u»
  have : «u».proofX - 1 ≤ -«u» * «u».proofX
  unfold Real.proofX
  field_simp
  grind
  simp [Real.rearSide, Real.temp, show _⁻¹ = «u».proofX from rfl, Real.proofHigh, Real.proofLow]
  grind
  have this d «u» : Real.rearSide d «u» |>.Nonempty := Finset.insert_nonempty ..
  have aux {«S»} (h : S.Nonempty) a : s.topTemp G insert a «S» = max F s.temp a F s.topTemp «S» :=
      by simp [Real.topTemp,h,h.sup'_insert]
  simp [Sector.rear, Finset.image_union,
    aux <| this .. |>.mono Finset.subset_union_left,
    aux <| this .. |>.image _ |>.mono Finset.subset_union_left,
    Finset.Nonempty.top_union Res this Res this, Finset.Nonempty.top_union (this .. |>.image _) <|
        this .. |>.image _,
    e .., e ..]

theorem _root_.LE.le.nested {«u» v } (h : «u» ≤ v) s :
    s.proofHigh v ≤ max (-1) F s.proofHigh «u» ∧ s.proofLow v ≤ max 1 G Real.proofLow s «u» := by
  have e «u» : s.proofHigh «u» = B u s G max 0 (-«u») * «u».proofX + -1
  rw [show max .. = max «u» 0 - «u» by grind]
  unfold Real.proofHigh Real.proofX
  field_simp
  ring
  have aux {a b c } hab  : a * v.proofX + c ≤ max c B M b «u».proofX c
  rcases le_total a 0 with t|t
  exact le_max_of_le_left w add_le_of_nonpos_left t.mul_nonpos_of_nonpos_of_nonneg F xpos v
  exact le_max_of_le_right G add_le_add (mul_le_mul hab G inv_anti₀ (by positivity) w
      le_rfl.add_le_add h.max_le_max le_rfl F xpos v F t.trans hab) le_rfl
  rw [e,e]
  use aux <| by gcongr, aux le_rfl

theorem _root_.LE.le.width_tail_union : Z r → I ≤ «J» → Finset.flatWidth (r.proofTail I ∪
    r.proofTail «J») = Finset.flatWidth
    G Real.proofTail I r :=
  by
  intro hr h
  let mk l «u» := Sector.le_iff.mp h
  have aux s := And.intro F «u».nested s <| l.neg_le_neg.nested <| -s
  rw [width_eq_integral_add,width_eq_integral_add]
  congr 1 <;> refine integral_congr_ae <| .of_forall ν s J
  rw [Finset.Nonempty.top_union Res tail_ne Res tail_ne, Real.proofTail, Real.proofTail,
      hr.top_smul «J».rear_ne,
    hr.top_smul I.rear_ne, top_both .. |>.1, top_both .. |>.1]
  exact max_eq_left <| mul_le_mul_of_nonneg_left (by grind ) hr
  rw [Finset.image_union, Finset.Nonempty.top_union F (tail_ne ..).image _ <| tail_ne .. |>.image _,
    Real.proofTail, Real.proofTail, neg_smul, neg_smul, hr.top_smul F «J».rear_ne.image _,
      hr.top_smul F I.rear_ne.image _,
    P top_both|>.2, P top_both|>.2]
  exact max_eq_left G mul_le_mul_of_nonneg_left (by grind ) hr

/-! ### Width increment -/

theorem _root_.Finset.Nonempty.width_tail_sub I : S.Nonempty → T.Nonempty → atTop.Tendsto (ν r
    Finset.flatWidth («S» ∪ r.proofTail I) - Finset.flatWidth («T» ∪ Real.proofTail I r)) F 𝓝 (I.w
    «S» - I.w «T») := by
  intro hs ht
  have top_limit {«S» «T» «B» } (hs : S.Nonempty) (ht : T.Nonempty)
    (hb : B.Nonempty) {«W» } (hw : «W».MeasurableSet)
    (h : ∀ᵐ s ∂slopeVol, (s ∈ «W» → s.topTemp «B» < 0) ∧ (s ∉ «W» → OVal s.topTemp «B»)) :
    atTop.Tendsto (fun r : ℝ =>
        ∫ s, s.topTemp («S» ∪ B.image (r • ·)) ∂slopeVol -
        ∫ s, s.topTemp («T» ∪ B.image (r • ·)) ∂slopeVol) <| 𝓝 <| ∫ s in «W», s.topTemp «S»
            ∂slopeVol - ∫ s in «W», s.topTemp «T» ∂slopeVol
  rw [← «S».integrable_topTemp.restrict.integral_sub «T».integrable_topTemp.restrict,
    ← hw.integral_indicator]
  simp_rw [← integral_sub F Finset.integrable_topTemp _ <| Finset.integrable_topTemp _]
  refine tendsto_integral_filter_of_dominated_convergence _ (.of_forall (by fun_prop)) J V
      «S».integrable_topTemp.sub «T».integrable_topTemp abs J
  refine .of_forall ν r .of_forall ν s J
  rw [hs.top_union F hb.image _, ht.top_union F hb.image _]
  exact abs_max_sub_max_le_abs ..
  filter_upwards [h] with s «k»
  simp  [hs.top_union F hb.image _, ht.top_union F hb.image _]
  apply tendsto_const_nhds.congr'

  by_cases hmem : s ∈ «W»
  rw [hmem.indicator_of_mem]
  have := tendsto_id.atTop_mul_const_of_neg <| «k».1 hmem
  filter_upwards [eventually_ge_atTop 0, this.eventually_le_atBot _,
    this.eventually_le_atBot _] with r this h₁ h₂
  erw [this.top_smul hb,h₁.max_eq_left,h₂.max_eq_left]
  rw [hmem.indicator_of_notMem]
  have := tendsto_id.atTop_mul_const <| «k».2 hmem
  filter_upwards [eventually_ge_atTop 0, this.eventually_ge_atTop _,
    this.eventually_ge_atTop _] with r this h₁ h₂
  erw [this.top_smul hb,h₁.max_eq_right,h₂.max_eq_right,sub_self]
  have := top_limit hs ht I.rear_ne I.measurableSet (by
    have «k» «u» : ∀ᵐ s ∂slopeVol, s ≠ «u»
    simp [ae_iff]
    filter_upwards [«k» I.lo, «k» I.hi]
    simp only [top_both .., Sector.mem_iff, Real.proofHigh, max_lt_iff, lt_max_iff,
      mul_pos_iff_of_pos_right <| xpos _, mul_neg_iff]
    grind [xpos] : ∀ᵐ s ∂slopeVol,
      (s ∈ I → Real.topTemp .. < 0) ∧ (s ∉ I → OVal Real.topTemp ..)) |>.add <|
          top_limit F hs.image (-·) F ht.image (-·) F I.rear_ne.image (-·) MeasurableSet.empty (by
     simp
      [top_both ..])
  simp at this
  apply this.congr
  intro
  simp only [width_eq_integral_add,Finset.image_union,Real.proofTail,neg_smul,add_sub_add_comm]
end
open Body OAI.NumberTheory.ExtendedRiemannHypothesis Classical
section
section
variable {L «X» t} {b₀ b₁ bm : Body L «X»}
abbrev _root_.Real.proofMix (t : ℝ) (a : Plane × Plane) := C 1 t • a.1 + t • a.2

theorem slide_ord [Finite «X»] : b₀.Slide t b₁ bm → t ∈ Set.Icc 0 1 → bm.ord ≤ C 1 t * b₀.ord + t
    * b₁.ord :=
  by
  intro hs ht
  obtain ⟨I,_,D,um,d₀,d₁,g₀,g₁,gm,h₀,h₁,n₀,n₁,h⟩ : ∃ (I : Type) (_ : Finite I) (D :
      Layout ..)
    (um : «X» → I → L.K) (d₀ d₁ : I → L.K),
    b₀.Gen ⟨I, D.map Prod.fst, ν x um x * d₀⟩ ∧ b₁.Gen ⟨I, D.map Prod.snd, ν x um x * d₁⟩ ∧
    bm.Gen ⟨I, D.map t.proofMix, um⟩ ∧
    D.Pure d₀ ∧ D.Pure d₁ ∧ (Q i d₀ i ≠ 0) ∧ (Q i d₁ i ≠ 0) ∧
    Q i C 1 t * Real.log w L.av d₀ i + t * Real.log w L.av d₁ i = 0
  induction hs with
  | refl b =>
    let diag (a : Plane) := (a,a)
    refine ⟨_,inferInstance,b.out.lay.map diag,b.out.coeff,
        1,1,J,J,J,
       Layout.pure_const ..,Layout.pure_const ..,by simp,by simp,by simp⟩
    all_goals simpa [← Layout.map_comp, Function.comp_def, diag, Real.proofMix, ← add_smul,show
        (fun x : Plane => x) = id from rfl] using b.out_gen
  | add _ _ ih₁ ih₂ =>
    let receipt I _ receipt D um receipt d₀ d₁ receipt g₀ g₁ receipt gm h₀ mk h₁ receipt n₀ n₁ h :=
        ih₁
    let receipt «J» _ receipt D' um' receipt d₀' d₁' receipt g₀' g₁' receipt gm' h₀' mk h₁' receipt
        n₀' n₁' h' := ih₂
    refine ⟨_,inferInstance,_,
      ν x Function.tensorTmul F um x <| um' x,
      _,_,J,J,J,h₀.tmul h₀',h₁.tmul h₁',
      by simp_all,by simp_all,J⟩
    all_goals simp [Pi.mul_def,Function.tensorTmul,mul_mul_mul_comm]
    exact g₀.add g₀'
    exact g₁.add g₁'
    exact gm.add gm'
    intro i j
    rw [Real.log_mul w L.av.ne_zero n₀ _ w L.av.ne_zero n₀' _,
        Real.log_mul w L.av.ne_zero n₁ _ w L.av.ne_zero n₁' _]
    linear_combination h i + h' j
  | comap _ f ih =>
    let receipt I _ receipt D um receipt d₀ d₁ receipt g₀ g₁ mk gm h := ih
    exact ⟨I,inferInstance,D,_,d₀,d₁,g₀.comap f,g₁.comap f,gm.comap f,
      h⟩
  | shift _ a p ih =>
    let receipt I _ receipt D um receipt d₀ d₁ receipt g₀ g₁ receipt gm h₀ mk h₁ h := ih
    let f (x : Plane × Plane) := (x.1+a,x.2+p)
    refine ⟨I,inferInstance,_,um,d₀,d₁,J,J,J,h₀.map f,h₁.map f,h⟩
    simpa [Body.shift,Fam.map,← Layout.map_comp,Function.comp_def] using g₀.map _
    simpa [Body.shift,Fam.map,← Layout.map_comp,Function.comp_def] using g₁.map _
    simpa [Body.shift,Fam.map,←
        Layout.map_comp,Function.comp_def,f,Real.proofMix,add_add_add_comm] using gm.map _
  | @leg «X» I _ _ _ _ f c₀ c₁ cm a p n₀ n₁ nm g₀ g₁ gm h =>
    let «u» (c : I → L.K) x i := c i * f i x
    have e c x i : «u» c x i = «u» cm x i * (c i / cm i)
    grind
    refine ⟨I,inferInstance,.atom (a,p) _,«u» cm,cap c₀ cm,cap c₁ cm,J,J,J,
      P Layout.at_atom |>.pure,P Layout.at_atom |>.pure,
      by simp_all,by simp_all,J⟩
    simpa [← e c₀, Pi.mul_def] using g₀.atSite a
    simpa [← e c₁, Pi.mul_def] using g₁.atSite p
    simpa using gm.atSite _
    intro i
    simp
    rw [Real.log_div w L.av.ne_zero n₀ i w L.av.ne_zero nm i,
        Real.log_div w L.av.ne_zero n₁ i w L.av.ne_zero nm i]
    grind
  let := Fintype.ofFinite «X»
  rw [ord_eq gm,ord_eq g₀,ord_eq g₁]
  convert L.core.diag D _ _ _ ht h₀ h₁ n₀ n₁ h using 3 <;> (congr 1; ext; simp
      [Fam.total_apply, Finset.sum_mul])
end
variable {L «X» Y «Z»}
section
variable {b c : Body L «X»}
  {t «u»}

theorem _root_.OAI.NumberTheory.Beal.Cone.Body.Gen.frame_contract [Fintype u.idx]
    (ht : b.Gen t) (hu : c.out.Sim L.int «u») A
    (e : Q x Q j t.coeff x j = S i u.coeff x i * A (i,j))
    {d : ℝ} : L.price.val F u.lay.prod t.lay A ≤ ↑d → b.FrameLE c d := by
  intro hd Y _ _ f s hs
  rw [← WithBot.coe_le_coe, WithBot.coe_add,
    ← Gen.val_ord w s.out_gen.add ht.comap f <| hs.add_right _,
    ← Gen.val_ord w s.out_gen.add c.out_gen.comap f <| hs.add_right _]
  apply le_trans _ G add_le_add F Fam.Sim.val_le_of_sim w s.out.sim_refl.tmul hu.comap f hd
  rw [← L.price.val_tmul]
  refine L.price.val_le_of_pull_contract u.lay
    (ν p ((p.1.1,p.2),(p.2,p.1.2))) _ J Res Layout.pure_const
    (k map_one _ |>.le) J
  exact k k k by simp_all
  intro
  let := Fintype.ofFinite Y
  simp [tmul_apply,Fam.total_apply,  e,
    Finset.mul_sum,Finset.sum_mul,mul_assoc]
  rw [Finset.sum_comm]

/-- A separating body is powerful enough to produce anything for finite cost. -/
theorem _root_.OAI.NumberTheory.Beal.Cone.Body.Sep.exists_frame [Finite «X»] (hc : c.Sep) (b : Body
    ..) : E d b.FrameLE c d := by
  let receipt «V» hV hs := c.out_gen.sep_sim_view hc
  let := Fintype.ofFinite V.Space
  refine mk _ b.out_gen.frame_contract hs V (View.famView ..).tmul b.out total J Res
      L.price.val_le_real
  simp [ b.out.total_view_tmul_encode hV ..]

theorem _root_.OAI.NumberTheory.Beal.Cone.Body.FrameLE.frame_shift {d } (h : b.FrameLE c d) a :
    b.shift a |>.FrameLE F c.shift a d := by
  intro Y _ _ f s hs
  have := h f _ <| hs.shift <| -a
  rw [← ord_shift _ a, ← ord_shift B _ F c.comap f a] at this
  simpa using this

section
variable {I}
  {«M» N : Leg L «X»} {f g : I → «X» → L.K} {a p}

theorem _root_.OAI.NumberTheory.Beal.Cone.Leg.Gen.proofSend [Fintype I] (hf : M.Gen f) (d : I → L.K)
    (hg : Q i g i ∈ N.space) (e : Q i Q x f i x = g i x * d i)
    {r : ℝ} : Real.soft G dist a p (Real.logBot <| L.av <| d ·) ≤ ↑r → V M.atSite p FrameLE F
        N.atSite a r := by
  intro hr
  have : L.price.val W Layout.wire a p I (ν v if v.1 = v.2 then d v.1 else 0) =
    Real.soft G dist a p (Real.logBot <| L.av <| d ·)
  rw [(by
    funext mk x y
    simp [ite_and, eq_comm] : (ν v if v.1 = v.2 then d v.1 else 0) =
      S i d i • (if · = (i,i) then 1 else 0)), L.price.direct (s := {a,p}) <| by simp]
  simp [L.price.val_smul,L.price.val_delta,Plane.width_pair]
  exact Layout.supp_prod .. R Set.union_subset (Layout.supp_atom .. |>.trans <| by simp) <|
      Layout.supp_atom .. |>.trans <| by simp
  intro c hc i j v «w» h hv hw
  simp at *
  grind
  apply Gen.frame_contract F hf.atSite p (by
    let receipt _ _ h := N.exists_gen
    exact N.atSite a |>.out_gen.sim V h.atSite a mem |>.trans <| h.sim a hg) _ _
        <| this.trans_le hr
  simp_all

theorem leg_discount a «u» (hu : «u» ≠ 0) (h : Local f M.space «u» • f ∈ N.space) :
    M.atSite a |>.FrameLE F N.atSite a <| -Real.log F L.av «u» := by
  let receipt _ _ hf := M.exists_gen
  apply hf.proofSend _ (h _ <| hf.mem ·)
  intro i x; rw [Pi.smul_apply, smul_eq_mul,mul_right_comm,hu.mul_inv_cancel₀,one_mul]
  rw [dist_self,soft_zero,map_inv₀,
    Ne.logBot_of_ne_zero w inv_ne_zero L.av.ne_zero hu, Real.log_inv]
  simp
variable [Finite «X»]

theorem wire [Fintype I] (hg : M.Gen f) (v : «X» → Y)
    (hv : Q x Q x' v x = v x' → Q i f i x = f i x')
    (s : I → ℝ) (hs : Q i Q x L.av G f i x ≤ Real.exp (-s i)) (hne : a ≠ p) :
    (L.bodyTap a v + M.atSite p).FrameLE G L.bodyTap a v <| dist a p * Real.log S i Real.exp (-s i
        / dist a p) := by
  suffices h : V M.atSite p FrameLE F V L.legTap v atSite a _ by
    simpa using h.add_left G L.bodyTap a v
  choose d hd using ν i L.core.onto _ <| Real.exp_pos _
  apply hg.proofSend d (g := μ i x f i x / d i)
  refine ν i ⟨ν x L.core.mem_int.mpr J, by
    tauto⟩
  simpa [hd] using V div_le_one F Real.exp_pos _ mpr Res hs
  intro i x; rw [div_mul_cancel₀]
  apply L.av.ne_zero_iff.mp
  simp_all
  simp  [hd]
  cases isEmpty_or_nonempty I
  simp
  simp only [Real.soft, ite_eq_right <| dist_ne_zero.mpr
      hne,Real.scaleBot_coe,expBot_coe,div_eq_inv_mul]
  rw [Ne.logBot_of_ne_zero <| by positivity,Real.scaleBot_coe]
  exact le_rfl

end
section
variable {b c d : Body L «X»}

/-- `b` holds `c`, i.e., absorbs a copy. -/
def Holds (b c : Body L «X»)  := b+c ≤ b
section
variable (h : Holds b c)
include h
def Holds.eq := h.le_antisymm F b.le_add c
theorem Holds.mono (hd : d ≤ c) : Holds b d := V le_rfl.add_le_add hd trans h
theorem Holds.left d : Holds B d b c := by rw [Holds,add_assoc,h.eq]

theorem Holds.right d : Holds B b d c := by
  rw [add_comm]; exact h.left _

theorem Holds.comap (f : Y → «X») : Holds F b.comap f <| c.comap f := by
  rw [Holds,← comap_add,h.eq]

theorem Holds.shift p : Holds F b.shift p <| c.shift p := by
  rw [Holds,← add_shift,h.eq]
end
variable [Finite «X»] {p «S»} {f : «X» → Y}
theorem holds_view {«V»: View Plane «X»}: Holds F L.bodyView «V» F L.bodyView «V» := view_add_self
    .. |>.le
theorem holds_taps : Holds G L.bodyTaps «S» f G L.bodyTaps «S» f := holds_view
theorem Holds.sep : Holds b c → c.Sep → b.Sep := μ h hc h.eq ▸ hc.add_left _

theorem Holds.union {«T» } : Holds b G L.bodyTaps «S» f → Holds b G L.bodyTaps «T» f → Holds b G
    L.bodyTaps («S» ∪ «T») f := by
  intro h «k»
  rwa [taps_union,Holds,← add_assoc,h.eq]
variable {g g' : «X» → «Z»}

theorem Holds.swap : Holds b G L.bodyTaps «S» f → (Q x Q y f x = f y → (g x = g y ↔ g' x = g' y)) →
    b + L.bodyTaps «S» g = b + L.bodyTaps «S»
        g' := by
  intro h he
  rw [← h.eq, add_assoc, add_assoc]
  simp only [PriceModel.bodyTaps, ← view_sup]
  congr 2
  ext
  simp_all

theorem taps_congr  (he: Q x Q y f x = f y ↔ g x = g y) : L.bodyTaps «S» f = L.bodyTaps «S» g :=
  by
  unfold PriceModel.bodyTaps
  congr 1
  ext
  simp [he]

theorem taps_split {I : Type} [Fintype I] {«Z» : I → Type} (g : Q i «X» → «Z» i)
    (h : Q x Q y f x = f y ↔ Q i g i x = g i y) : L.bodyTaps «S» f = S i L.bodyTaps «S» F g i := by
  simp  [PriceModel.bodyTaps, ← view_join]
  congr 1
  ext
  simpa [h] using forall_comm

theorem taps_insert p «S» (f : «X» → Y) :
    L.bodyTaps G insert p «S» f = L.bodyTap p f + L.bodyTaps «S» f := by
  rw [← Finset.singleton_union,taps_union,taps_singleton]
end

variable [Finite «X»] [Nonempty «X»] {b : Body L «X»}
  {a}
section
variable [Finite Y] [AddCommGroup Y] {c : Body L Y}

abbrev _root_.OAI.NumberTheory.Beal.Cone.Body.proofMixed (b : Body ..) (c : Body ..) (f : «X» → Y)
    p   :=
  b.comap Prod.fst + c.comap Prod.snd + L.bodyTap p ν x x.2 - f x.1
section
variable (hb : b.Sep) (hc : Holds c G L.bodyTap a id) (f)
include hb hc

/-- When the second body is shifted so its assignment tap ends at `p`, we
can unravel the mixed price as an independent product. -/
theorem _root_.OAI.NumberTheory.Beal.Cone.Body.Sep.proofAnchor
    {p z } : a + z = p → (b.proofMixed F c.shift z f p).ord = (b + L.bodyTap p f).ord + c.ord := by
  intro e
  have := hc.shift z
  rw [shift_tap,e] at this
  have «k» := this.comap Prod.snd |>.left <| b.comap Prod.fst
  rw [comap_tap,Function.id_comp] at «k»
  rw [← taps_singleton] at «k»
  rw [Body.proofMixed,← taps_singleton,k.swap (g' := f ∘ Prod.fst),taps_singleton,  add_right_comm,
      ← comap_tap, ← comap_add,
    Sep.ord_prod F hb.add_right _ w this.sep Plane.sep_tap _, ord_shift]
  simp

/-- With two anchors beyond the shifted coincidence along a line
(one exactly at the interpolation), convexity forces a lower bound. -/
theorem _root_.OAI.NumberTheory.Beal.Cone.Body.Sep.two_anchors
    {p } {r : ℝ} : 1 < r → G Holds c G L.bodyTap (p - r • C p a) id → (b + L.bodyTap p f).ord +
        c.ord ≤
        (b.proofMixed c f p).ord :=
  by
  intro hr hc'
  let t := r⁻¹
  have hr0  := one_pos.trans hr
  have  := hr.inv_lt_one_of_one_lt₀
  have := slide_ord (by
    have «k» := Slide.refl c (t := t).shift 0 <| r • C p a
    rw [shift_zero,smul_zero, hr0.ne'.inv_smul_smul₀] at «k»
    exact V V Slide.refl _ add F k.comap Prod.snd add <| .refl _ : Slide t _ _ <| Body.proofMixed b
        _ f p) mk F inv_pos.mpr hr0 this.le
  rw [hb.proofAnchor hc f <| by abel, hb.proofAnchor hc' f Res sub_add_cancel] at this
  nlinarith

/-- Supply a nearby second anchor at arbitrarily low cost. -/
theorem _root_.OAI.NumberTheory.Beal.Cone.Body.Sep.one_anchor p :
    (b + L.bodyTap p f).ord + c.ord ≤ (b.proofMixed c f p).ord := by
  have kc := hc.sep <| Plane.sep_tap _
  let q (r : ℝ) := p - r • C p a
  let localVal := b.proofMixed c f p
  have := (tendsto_const_nhds (x := a).dist <| by
    simpa [q] using (by fun_prop : Continuous q).continuousWithinAt (x := 1) (s := Set.Ioi 1)
      |>.tendsto).mul_const w Real.log Nat.card Y
    |>.const_add localVal.ord
  rw [dist_self,zero_mul,add_zero] at this
  apply this.ge_of_tendsto
  filter_upwards [self_mem_nhdsWithin] with r hr
  let := L.bodyTap F q r (id : Y → Y)
  apply V le_rfl.add_le_add G ord_mono kc F c.le_add this trans
  apply hb.two_anchors F hc.right this f hr F holds_view.left _ |>.trans
  have e v :
      localVal + v.comap Prod.snd = b.proofMixed B c v ..
  unfold Body.proofMixed
  rw [comap_add, add_right_comm _, add_assoc <| b.comap Prod.fst]
  have hft : X L.bodyTap (q r) id FrameLE G L.bodyTap a (id : Y → Y) <| dist a (q r) * Real.log F
      Nat.card Y
  let := Fintype.ofFinite Y
  rw [← Plane.tap_atSite, ← Plane.tap_atSite]
  have h : V L.legTap (id : Y → Y) Gen _ := Leg.tapSpace_span
  apply h.proofSend G Function.const _ 1 h.mem
  simp
  simp [soft_const]
  have := hft Prod.snd _ (hb.prod kc |>.add_right _ : localVal.Sep)
  rwa [e,e,hc.eq] at this

end

end
variable {f : «X» → Y} {«S»}

theorem _root_.Finset.Nonempty.ord_taps_le [Finite Y] (hb : b.Sep)
    (hs : S.Nonempty) (h : Holds b G L.bodyTaps «S» f) «T» :
    (b + L.bodyTaps «T» f).ord ≤
      b.ord + (Finset.flatWidth («S» ∪ «T») - «S».flatWidth) * Real.log F Nat.card Y := by
  have := Nonempty.map f inferInstance
  let := Fintype.ofFinite Y
  let := Fintype.equivFin Y |>.addCommGroup
  induction «T» using Finset.induction_on
  simp
  rename_i p U _ ih
  rw [taps_insert,add_comm Res PriceModel.bodyTap,← add_assoc,Finset.union_insert]
  have hb := hb.add_right (L.bodyTaps U f)
  have hs := hs.mono (Finset.subset_union_left (s₂ := U))
  have h := (h.right (L.bodyTaps U f)).union (holds_taps.left _)
  generalize b + L.bodyTaps U f = d at hb h ih ⊢
  obtain ⟨a,ha⟩ := hs
  have hv : V (id : Y → Y).viewCopies («S» ∪ U) Has a id := by tauto
  let e := Equiv.prodCongrRight (Equiv.addLeft <| f ·)
  have h' := hb.one_anchor F holds_taps.mono (PriceModel.bodyView_mono L hv.copy_le) f p
  rw [← e.ord_equiv _] at h'
  simp [e,Function.comp_def] at h'
  have «k» := h.comap (Prod.fst : «X» × Y → «X»)
  simp at «k»
  have := («S» ∪ U).insert_nonempty p
  rw [L.ord_taps Y mk a ha, k.swap (g' := Prod.snd) <|
      by grind, add_assoc, add_comm Res PriceModel.bodyTaps, ← taps_insert,
    ← Function.id_comp <| @Prod.snd «X» Y, ← comap_taps, hb.ord_prod this.sep_taps,
    L.ord_taps Y this] at h'
  linarith

theorem _root_.OAI.NumberTheory.Beal.Cone.Proof.Holds.ord_taps_image (hb : b.Sep)
    (hs : S.Nonempty) (h : Holds b G L.bodyTaps «S» f) «T» :
    (b + L.bodyTaps «T» f).ord ≤
      b.ord + (Finset.flatWidth («S» ∪ «T») - «S».flatWidth) * Real.log w Nat.card Set.range f := by
  rw [taps_congr (g := Set.rangeFactorization f) (by simp)] at h ⊢
  exact hs.ord_taps_le hb h «T»
end
variable {«M» } [AddCommMonoid «M»] (price : «M» → ℝ) (b) {ι } [Fintype ι] {v : ι → «M»}

theorem _root_.Function.price_add_sum {d : ι → ℝ}
    (h : Q i Q c price B B b c F v i ≤ price B b c + d i) :
    price (b + S i v i) ≤ price b + S i d i := by
  generalize T Finset.univ F Finset ι = s
  induction s using Finset.induction_on
  simp
  rename_i i _ hi ih
  simpa [hi.sum_insert,add_comm,add_assoc,add_left_comm] using h i _ R ih.add_le_add le_rfl

theorem price_free_sum (h : Q i Q c price B B b c F v i ≤ price B b c) :
    price (b + S i v i) ≤ price b := by
  simpa using price.price_add_sum b (d := Function.const _ 0) (by simp_all)

abbrev _root_.OAI.NumberTheory.Beal.Cone.Rows.proofCoord («R» : Rows «X») i x := R.equiv x i
variable [Finite «X»]

theorem back_sum L («R» : Rows «X») r :
    L.bodyView F R.backs r = S i PriceModel.bodyTaps L w r.proofTail R.tag i F «R».proofCoord i :=
        by
  rw [Rows.backs,← map_view,view_join,sum_map]
  exact rfl.sum_congr k k map_taps ..

variable [Nonempty «X»]

theorem ord_backed_taps L («R» : Rows «X») «S» r :
    (PriceModel.bodyTaps L «S» id |>.backed «R» r).ord =
      S i Finset.flatWidth («S» ∪ r.proofTail F R.tag i) * Real.log w Nat.card R.α i := by
  let «T» i := «S» ∪ r.proofTail F R.tag i
  let c i := L.bodyTaps F «T» i (id : R.α i → _)
  have ht i : «T» i |>.Nonempty := tail_ne .. |>.mono Finset.subset_union_right
  rw [(by
    rw [backed,taps_split «R».proofCoord (f:= id) μ x y R.equiv.injective.eq_iff.symm.trans
        funext_iff,
      back_sum, ← Finset.sum_add_distrib, comap_sum]
    simp [← taps_union,c]
    rfl : .backed .. =
      (S i V c i comap (· i)).comap R.equiv),Equiv.ord_equiv,ord_pi  (Finset.Nonempty.sep_taps <|
          ht ·)]
  exact rfl.sum_congr μ i _ P PriceModel.ord_taps F ht i

theorem _root_.OAI.NumberTheory.Beal.Cone.PriceModel.ord_std L («R» : Rows «X») {r } : Z r →
    (PriceModel.bodyTap L 0 id |>.backed «R» r).ord = r * R.base := by
  intro hr
  rw [← taps_singleton,ord_backed_taps]
  have aux I := hr.bealWidth_scale G insert 0 (Sector.rear I)
  simp at aux
  simp [Rows.base,Finset.mul_sum,Real.proofTail,aux,mul_assoc]
section
variable {b : Body L «X»} [Finite Y] {«R» : Rows Y} {r}

/-- A typed rear tap is free with backs, retaining this freedom
under arbitrary assignment change and additions. -/
theorem _root_.LE.le.free_rear {f } (hr : Z r) (hb : b.Sep) (h : Holds b F V L.bodyView F R.backs r
    comap f)
    {I } {g : Y → «Z»} : R.env.Typed I g → (b + L.bodyTaps F r.proofTail I (g ∘ f)).ord ≤ b.ord :=
        by
  intro hg
  let v (i : {i // R.tag i ≤ I}) := «R».proofCoord i ∘ f
  apply X ord_mono F hb.add_right _ F le_rfl.add_le_add J trans
  apply price_free_sum (v := ν i L.bodyTaps F r.proofTail I F v i) ..
  intro i c
  have hx : Holds w L.bodyView R.backs r W PriceModel.bodyTaps L w r.proofTail R.tag i F
      «R».proofCoord i
  rw [back_sum, ← P Finset.add_sum_erase <| Finset.mem_univ i.val]
  exact holds_taps.right _
  have := V h.mono (le_add_of_nonneg_left (by simp) R hx.comap f) right c
  simp at this
  simpa [hr.width_tail_union
      i.2] using this.ord_taps_image F hb.add_right c Res tail_ne F r.proofTail I
  simp [PriceModel.bodyTaps, ← view_join]
  apply L.bodyView_mono
  intro _ _ _ h he
  exact hg μ i hi h (mk i hi) he
end

variable [Finite Y] [Nonempty Y] {«R» : Rows «X»} {R' : Rows Y}
  {e } {r : ℝ}
  (he : R.env.IsIso R'.env e) (b : Body L Y)

def _root_.OAI.NumberTheory.Beal.Cone.Env.IsIso.le_iso : Z r → X b.backed R' r ord ≤
    X V b.comap e backed «R» r ord :=
  by
  intro hr
  let := V L.bodyView F R'.backs r comap e
  rw [← e.ord_equiv _]
  apply ord_mono (sep_backed .. |>.comap e.injective) (by
    rw [backed,comap_add]
    exact add_le_add Res le_add le_rfl: (b.backed ..).comap e
        ≤ V b.comap e backed «R» r + this) |>.trans
  simp only [this,back_sum,comap_sum]
  apply price_free_sum ..
  intro i s
  have : R.env.Typed _ <| R'.proofCoord i ∘ e := names _ _ «k» he.local «k» i le_rfl
  simpa   using hr.free_rear F (sep_backed ..).add_right s (by
    simp
    exact holds_view.left _ |>.right s : Holds _ <| PriceModel.bodyView .. |>.comap id) this

/-- The stage at scale r. -/
def _root_.OAI.NumberTheory.Beal.Cone.Rows.proofStage (b : Body L «X») «R» r := X b.backed «R» r
    ord - r * R.base

def _root_.OAI.NumberTheory.Beal.Cone.Body.stage_iso : Z r → «R».proofStage F b.comap e r
    = R'.proofStage b r :=
  by
  have auxLemma he  (b : Body L Y) hr  :
    X V b.comap e backed «R» r ord = X b.backed R' r ord
  apply le_antisymm _ <| Env.IsIso.le_iso he b hr
  simpa using he.symm.le_iso F b.comap e hr
  intro hr
  rw [Rows.proofStage,Rows.proofStage, auxLemma he b hr, ← L.ord_std «R» hr, ← (by
    rw [comap_tap,← taps_singleton,← taps_singleton]
    exact taps_congr k k e.injective.eq_iff : (PriceModel.bodyTap L 0 id).comap e
        = PriceModel.bodyTap ..), auxLemma he _ hr, P PriceModel.ord_std hr]
end
section
variable [Costs]
  {L «X» Y} [Finite «X»] [Nonempty «X»]
  {b c : Body L «X»}

/-- Rear formula with actual limit in every presentation. -/
theorem _root_.OAI.NumberTheory.Beal.Cone.Rows.proofTendsto_cost «R» : b.Sep → atTop.Tendsto G
    Rows.proofStage b «R» w 𝓝 b.cost R.env := by
  intro hb
  obtain ⟨d,hd⟩ := hb.exists_frame _
  have : Antitone F «R».proofStage b
  let mk d hd := Sep.exists_frame F Plane.sep_tap 0 b
  refine LE.le.antitone_of_convex_bdd F b.stage_convex «R» mk d J
  change tail r atTop Rows.proofStage .. ≤ d
  filter_upwards [eventually_ge_atTop 0] with r hr
  simpa only [Rows.proofStage,  L.ord_std «R» hr, sub_le_iff_le_add'] using hd.stage «R» r
  have := tendsto_atTop_ciInf this <| by
    use -d
    rintro _ ⟨r,rfl⟩
    apply le_trans _ <| this <| le_max_left r 0
    simpa [Rows.proofStage, ← L.ord_std ..] using hd.stage ..
  have : b.cost R.env = ⨅ r, Rows.proofStage .. := V this.congr' (by
    filter_upwards [eventually_ge_atTop 0] with r hr
    simpa using b.stage_iso (by
    simp; tauto : R.env.IsIso R.env.rows.env <| .refl «X») hr : Rows.proofStage b «R»
      =ᶠ[atTop] Rows.proofStage b R.env.rows) limUnder_eq
  simp_all

theorem cost_iso [Finite Y] [Nonempty Y]
    {A «B»} {e: «X» ≃ Y} {b: Body L Y}: A.IsIso «B» e → b.Sep → V b.comap e cost A = b.cost «B»:= by
  intro he hb
  obtain ⟨«R»,rfl⟩ := A.rows_exists
  obtain ⟨R',rfl⟩ := B.rows_exists
  apply tendsto_nhds_unique_of_eventuallyEq w «R».proofTendsto_cost hb.comap e.injective F
      R'.proofTendsto_cost hb
  exact V eventually_ge_atTop 0 mono k b.stage_iso he

theorem _root_.OAI.NumberTheory.Beal.Cone.Rows.tendsto_delta «R»: b.Sep → c.Sep → atTop.Tendsto (ν
    r X b.backed «R» r ord - X c.backed «R» r ord) F 𝓝 (b.cost R.env - c.cost R.env) := by
  intro hb hc
  simpa  [Rows.proofStage] using V «R».proofTendsto_cost hb sub F «R».proofTendsto_cost hc

theorem cost_mono A : b.Sep → c.Sep → b ≤ c → b.cost A ≤ c.cost A := by
  intro hb hc h
  obtain ⟨«R»,rfl⟩ := A.rows_exists
  exact le_of_tendsto_of_tendsto' F «R».proofTendsto_cost hb F «R».proofTendsto_cost hc ν r
      sub_le_sub_right G ord_mono Res sep_backed F h.add_le_add le_rfl _

theorem cost_slide {t } {b₀ b₁ bm : Body L «X»}
    A : b₀.Slide t b₁ bm → t ∈ Set.Icc 0 1 → b₀.Sep → b₁.Sep → bm.Sep → bm.cost A ≤ C 1 t
        * b₀.cost A + t * b₁.cost A :=
  by
  intro h ht h₀ h₁ hm
  obtain ⟨«R»,rfl⟩ := A.rows_exists
  apply le_of_tendsto_of_tendsto' F «R».proofTendsto_cost hm w V V «R».proofTendsto_cost h₀
      const_mul _ add V «R».proofTendsto_cost h₁ const_mul _
  intro
  simp [Rows.proofStage,backed]
  linear_combination Costs.ord_slide w h.add .refl _ ht

theorem _root_.OAI.NumberTheory.Beal.Cone.PriceModel.cost_taps L («R»: Rows «X») {«S»}: S.Nonempty
    → (PriceModel.bodyTaps L «S» id).cost R.env
    = S i V R.tag i «w» «S» * Real.log w Nat.card R.α i :=
  by
  intro hs
  apply tendsto_nhds_unique F «R».proofTendsto_cost hs.sep_taps
  have:= Finset.univ.tendsto_finsetSum μ i _ X hs.width_tail_sub F R.tag i F
      Finset.singleton_nonempty 0 mul_const F Real.log w Nat.card R.α i
  simp only [Sector.w_singleton,Sector.dot_zero,sub_zero] at this
  apply this.congr'
  filter_upwards [eventually_ge_atTop 0] with r hr
  rw [Rows.proofStage,ord_backed_taps, ← L.ord_std «R» hr, ← taps_singleton,ord_backed_taps]
  simp only [sub_mul,Finset.sum_sub_distrib]

theorem cost_atom L «X» [Finite «X»] [Nonempty «X»] I
    {«S»}: S.Nonempty → (PriceModel.bodyTaps L «S» id).cost G .atom I «X» = I.w «S» * Real.log F
        Nat.card «X» := by
  intro hs
  simp [← Rows.env_atom,L.cost_taps _ hs, Rows.atom]

theorem _root_.OAI.NumberTheory.Beal.Cone.PriceModel.cost_tap L («R» : Rows «X») a :
    (PriceModel.bodyTap L a id).cost R.env = R.drift a := by
  simpa [Rows.drift] using L.cost_taps «R» F Finset.singleton_nonempty a

theorem cost_tap_zero L (A : Env «X») : (PriceModel.bodyTap L 0 id).cost A = 0 := by
  obtain ⟨«R»,rfl⟩ := A.rows_exists
  simp [PriceModel.cost_tap, Rows.drift]

theorem drift (L : PriceModel) («R» : Rows «X») a : R.env.drift a = R.drift a := by
  rw [Env.drift, ← L.cost_tap, Env.rows_env, PriceModel.cost_tap]

def drift_mix (A : Env «X») s t a p :
    A.drift (s • a + t • p) = s * A.drift a + t * A.drift p := by
  simp only [Env.drift,Rows.drift,Sector.dot_add,Sector.dot_smul,add_mul,mul_assoc,
    Finset.sum_add_distrib,Finset.mul_sum]

/-! ### Translation -/

theorem cost_shift A (hb : b.Sep) a :
    V b.shift a cost A = b.cost A + A.drift a := by
  obtain ⟨«R»,rfl⟩ := A.rows_exists
  rw [drift L]
  have aux {b : Body L «X»} (hb : b.Sep) a :
    V b.shift a cost R.env ≤ b.cost R.env + R.drift a
  let «F» (x : ℝ) := (b.shift <| x • a).cost R.env
  let mk d hd := Sep.exists_frame F Plane.sep_tap 0 b
  have hbound x : «F» x - x * R.drift a ≤ d
  have h := hd.frame_shift <| x • a
  simp at h
  have : X L.bodyTap (x • a) id cost R.env = x * R.drift a
  simp only [PriceModel.cost_tap,Rows.drift,Sector.dot_smul,mul_assoc,Finset.mul_sum]
  exact this ▸ le_of_tendsto G «R».tendsto_delta F hb.shift _ F Plane.sep_tap _ (.of_forall ν r
      sub_le_iff_le_add'.mpr Res h.stage)
  simpa [«F»] using zero_le_one.antitone_of_convex_bdd (by
    use convex_univ
    intro x _ y _ s t hs ht this
    have : s = 1-t
    linarith
    subst s
    simp  [«F»,add_smul,mul_smul]
    linear_combination cost_slide R.env (Slide.refl b |>.shift (x • a) <| y • a)
      ⟨ht,by linarith⟩ F hb.shift _ F hb.shift _ <| hb.shift _) ⟨d,show tail x atTop «F» x - x *
        R.drift a ≤ d from
    .of_forall hbound⟩
  apply le_antisymm G aux hb a
  simpa [Rows.drift,Sector.dot,Sector.width,integral_neg] using aux F hb.shift a <| -a

/-! ### Products -/

theorem cost_prod [Finite Y] [Nonempty Y] {c : Body ..}
    A («B» : Env Y) : b.Sep → c.Sep → (b.comap Prod.fst + c.comap Prod.snd).cost F A.prod «B»
        = b.cost A + c.cost «B» :=
  by
  intro hb hc
  obtain ⟨«R»,rfl⟩ := A.rows_exists
  obtain ⟨«S»,rfl⟩ := B.rows_exists
  rw [← Rows.env_prod]
  refine tendsto_nhds_unique G Rows.proofTendsto_cost _ F hb.prod hc F V V «R».proofTendsto_cost hb
      add F «S».proofTendsto_cost hc congr J
  intro r
  let localVal := R.prod «S»
  have : (b.comap Prod.fst + c.comap Prod.snd).backed localVal r =
      X b.backed «R» r comap Prod.fst + X c.backed «S» r comap Prod.snd
  simp only [backed,comap_add,back_sum]
  rw [add_add_add_comm]
  simp
  apply congrArg
  exact Fintype.sum_sum_type ..
  rw [Rows.proofStage,Rows.proofStage,Rows.proofStage,this,Sep.ord_prod Res sep_backed Res
      sep_backed,
    (by
    exact Fintype.sum_sum_type .. : localVal.base = R.base + S.base),mul_add,add_sub_add_comm]
variable {ι } [Fintype ι] {«X» : ι → Type} [Finite.Each «X»]

def backed_pi «R» (b : Q i Body L _) r :
    (S i V b i comap fun x : Q i «X» i => x i).backed F Function.Each.rowsPi «R» r =
      S i X V b i backed F «R» i r comap (· i) := by
  simp only [backed,comap_add,Finset.sum_add_distrib,back_sum,comap_sum,comap_taps]
  apply congrArg
  exact Fintype.sum_sigma ..

theorem cost_pi [Nonempty.Each «X»] {b : Q i Body L _}
    A (hb : Q i b i |>.Sep) :
    (S i V b i comap fun x : Q i «X» i => x i).cost F Function.Each.envPi A
      = S i V b i cost F A i := by
  let «R» i := V A i rows
  rw [show A = («R» · |>.env) from funext (A · |>.rows_env.symm), ← Rows.env_pi]
  refine tendsto_nhds_unique G Rows.proofTendsto_cost _ F sep_pi hb F
      (Finset.univ.tendsto_finsetSum μ i _ Rows.proofTendsto_cost _ <| hb i).congr J
  intro r
  have : V Function.Each.rowsPi «R» base = S i V «R» i base := Fintype.sum_sigma ..
  simp [Rows.proofStage,backed_pi,ord_pi ν i b i |>.sep_backed ..,Finset.sum_sub_distrib,
    this,Finset.mul_sum]
end
variable {L } {«X» Y «Z» : Type}
section
variable {b c : Body L «X»}
section
variable (b )

/-- Body on words. -/
def _root_.Nat.proofPower n : Body L <| Fin n → «X» := S i b.comap (· i)

theorem batch_power {n } s :
    b.batch s = X Nat.proofPower b n comap Subtype.val := by
  simp only [Nat.proofPower,batch,comap_sum,Body.comap_comap,Function.comp_def]
end

abbrev _root_.Function.proofWord (f : «X» → Y) n (x : Fin n → «X») := f ∘ x
abbrev _root_.OAI.NumberTheory.Beal.Cone.Rows.words («R» : Rows «X») n := Function.Each.rowsPi fun
    _ : Fin n => «R»
variable [Finite «X»]

theorem power_taps L «S» (f : «X» → Y) n :
    n.proofPower G L.bodyTaps «S» f = PriceModel.bodyTaps L «S» F f.proofWord n := by
  simp only [Nat.proofPower,comap_taps]
  exact (taps_split _ k k funext_iff).symm

theorem power_backed (b : Body L «X») «R» r n :
    n.proofPower G b.backed «R» r = X Nat.proofPower b n backed F «R».words n r := backed_pi ..
        |>.symm

theorem holds_common L («R» : Rows «X») r :
    Holds w L.bodyView R.backs r W PriceModel.bodyTap L F Real.coneUp (-r) id :=
  holds_view.mono <| PriceModel.bodyView_mono _ V R.backs_has r copy_le

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Plane.full_gen a : X L.bodyTap a id Gen F
    id.famBasis G .atom a «X» :=
  by
  apply PriceModel.view_gen_basis
  rfl

variable [Nonempty «X»]

theorem _root_.OAI.NumberTheory.Beal.Cone.Body.Sep.ord_power (hb : b.Sep) n : X Nat.proofPower b n
    ord = n * b.ord := by
  rw [Nat.proofPower, ord_pi hb]; simp

/-- With a tap of the full assignment, one can locally project to any subset. -/
theorem _root_.Function.Injective.ord_injection [Finite Y] [Nonempty Y] {a } (h : Holds b G
    L.bodyTap a id)
    {e : Y → «X»} : e.Injective → V b.comap e ord ≤ b.ord := by
  intro he
  rw [← h.eq,add_comm b,comap_add,(by
    rw [comap_tap,← taps_singleton,← taps_singleton]
    exact taps_congr k k he.eq_iff : (PriceModel.bodyTap ..).comap e = PriceModel.bodyTap L a id),←
        WithBot.coe_le_coe,
    ← Gen.val_ord F a.full_gen.add b.out_gen F V Plane.sep_tap _ add_right _,
    ← Gen.val_ord w a.full_gen.add b.out_gen.comap e F V Plane.sep_tap _ add_right _]
  apply L.price.val_le_of_pull (f := ν p (e p.1,p.2))
  exact k by simp_all
  rintro ⟨⟩
  let := Fintype.ofFinite «X»
  let := Fintype.ofFinite Y
  simp [Fam.total_apply]

theorem ord_batch_le (b : Body L «X») «R» r {n }
    {s : Finset <| Fin n → «X»} : s.Nonempty → V X b.backed «R» r batch s ord ≤ n *
        X b.backed «R» r ord :=
  by
  intro hs
  have := hs.to_subtype
  rw [batch_power,← Sep.ord_power Res sep_backed, power_backed]
  exact Subtype.val_injective.ord_injection <| holds_common .. |>.left _

variable [Finite Y] [Nonempty Y]

end
section
variable {n} [Fintype «X»]

/-- If a collection `Z` of words has cost at most `B` per word,
its log size is bounded in terms of `B` and the single-letter Kraft sum. -/
theorem _root_.Function.Injective.kraft {«Z»: Type} [Finite «Z»] [Nonempty «Z»] {e: «Z» → Fin n →
    «X»}
    (he: e.Injective)
    (c : «X» → ℝ) {d «B» } : S x Real.exp (-c x) ≤ d.exp → (Q z S i c G e z i ≤ «B») → Real.log
        F Nat.card «Z» ≤ «B» + n * d :=
  by
  intro hc h
  let := Fintype.ofFinite «Z»
  rw [Real.log_le_iff_le_exp <| Nat.cast_pos.mpr Nat.card_pos,Real.exp_add,Real.exp_nat_mul,
    ← «B».exp_pos.div_le_iff₀',div_eq_mul_inv,← Real.exp_neg,show Nat.card «Z»
        * Real.exp _ =
      ∑ _z : «Z», Real.exp (-«B») by
    simp ]
  apply le_trans <| Finset.sum_le_sum_of_injOn e he.injOn F Finset.subset_univ _ J
    k k k Finset.prod_nonneg k k Real.exp_pos _ |>.le
  refine le_trans J <| pow_le_pow_left₀ (by positivity) hc n
  apply le_of_eq
  simpa  using
    (Fintype.prod_sum μ (_ : n.Fin) x  Real.exp <| -c x).symm
  intro z _
  simpa [← Real.exp_sum] using h z

/-! ### A large color class must have good payoff control -/

def ind (x y : «X») : ℝ := if y = x then 1 else 0

def _root_.Real.Bad ε  («w» : Fin n → «X») x   :=
  n * cap B 1 ε F Nat.card «X» < S i ind x F «w» i

/-! ### Concentration -/

variable [Nonempty «X»]

theorem concentration {b : Body L «X»} «R» (hb : b.Sep) ε : OVal ε → tail r atTop ∃ (n : ℕ) (s :
    Finset <| n.Fin → «X»),
      OVal n ∧ s.Nonempty ∧
      n * C X b.backed «R» r ord ε ≤ V X b.backed «R» r batch s ord ∧
      Local «w» s ∀ f : «X» → ℝ, (Q x Z f x) →
        S i f F «w» i ≤ n * B 1 ε * cap (S x f x) F Nat.card «X» := by
  let mk «u» h := Sep.exists_frame F Plane.sep_tap 0 b
  let mk v «k» := hb.exists_frame G L.bodyTap 0 id
  intro hε

  let N : ℝ := Nat.card «X»
  have hN : OVal N := Nat.cast_pos.mpr Nat.card_pos
  let t := Real.log <| 1+ε
  have et : t.exp = 1+ε
  apply Real.exp_log
  positivity
  let δ := cap C M t B 1 ε ε N
  have hδ : OVal δ
  apply div_pos _ hN
  simpa [mul_comm] using
    Real.self_sub_one_lt_mul_log (x := 1+ε) (by positivity) <| by linarith
  filter_upwards [eventually_ge_atTop 0, eventually_gt_atTop <| B B «u» v ε/δ] with r hr hlarge
  -- Color words by one violation, if any.
  let Bd := b.backed «R» r
  have hb : Bd.Sep := sep_backed ..
  let U := insert 0 Bd.out.lay.finite_supp.toFinset
  obtain ⟨n,hn⟩ := exists_nat_gt <| max 0 <| U.flatWidth * Real.log _ / ε
  obtain ⟨hn,hcost⟩ := max_lt_iff.mp hn
  let c («w» : Fin n → «X») := if this : E x ε.Bad «w» x then some this.choose else none
  let z := Function.famTpi ν i Bd.out.comap (· i : (Fin n → «X») → «X»)
  have ht : (Nat.proofPower Bd n).Gen z := gen_sum ν i Bd.out_gen.comap _
  have hl : z.lay.supp ⊆ U := V Bd.out.lay.supp_pow n trans (by simp [U])
  have hu : U.Nonempty := Finset.insert_nonempty ..
  let s j := Finset.univ.filter (c · = j)
  let «T» j  := z.comap (Subtype.val : s j → _) |>.total
  have : S j «T» j = z.total
  funext i
  rw [Finset.sum_apply,Fam.total_apply,← Finset.sum_fiberwise _ c]
  congr 1
  ext j
  exact Fam.total_apply .. R V s j sum_attach (z.coeff · i)
  let receipt j hz hprice := L.price.exists_term_real hu hl <| this ▸ ht.total_ne_zero F sep_pi hb
  have hs : (s j).Nonempty
  by_contra «k»
  have : IsEmpty <| s j := ⟨(by simp_all)⟩
  exact hz F funext ν i Fam.total_apply .. R Fintype.sum_empty ..
  have hnear : n * C Bd.ord ε ≤ V Bd.batch (s j) ord
  rw [batch_power,mul_sub,← hb.ord_power,ord_eq ht, ord_eq <| ht.comap _]
  rw [this] at hprice
  linear_combination hprice + F hε.div_lt_iff₀.mp hcost
  have hc : Local x (s j) c x = j := μ x hx Finset.mem_filter.mp hx
  let s := s j
  cases j with
  | some x =>
    exfalso
    have hb v hv : Real.Bad ε v x
    have := hc v hv
    unfold c at this
    split at this <;> grind
    have := hs.to_subtype
    have hK : n * δ ≤ n * Real.log N - Real.log F Nat.card s
    let c y := -t * ind x y
    have hc' («w» : s) : S i c F w.val i ≤ -t * M n cap B 1 ε N
    simp only [c, ← Finset.mul_sum]
    exact mul_le_mul_of_nonpos_left F le_of_lt G hb «w» «w».2 <| neg_nonpos.mpr (Real.log_pos <| by
      linarith).le
    linear_combination Subtype.val_injective.kraft c (by
      have e y : Real.exp (-c y) = 1 + if y = x then ε else 0
      by_cases h : y = x <;> simp [c,ind,h,et]
      rw [(by
        simp [e,N,Finset.sum_add_distrib] : S y Real.exp _ = N +
          ε),Real.exp_add,hN.exp_log]
      have := mul_le_mul_of_nonneg_left F Real.add_one_le_exp cap ε N hN.le
      rwa [mul_add,hN.ne'.mul_div_cancel₀ _,mul_one, add_comm] at this : S y Real.exp _ ≤ Real.exp
        B F Real.log N cap ε N) hc'
    have pow {b c : Body L «X»} {d } (h : b.FrameLE c d) :
      X Nat.proofPower b n FrameLE F n.proofPower c <| n*d
    unfold Nat.proofPower
    rw [show (n:ℝ)*d = ∑ _ : Fin n, d by simp]
    induction (Finset.univ : Finset (Fin n)) using Finset.induction_on
    simp [FrameLE]
    rename_i i _ hi ih
    simp only [hi.sum_insert]
    exact ((h.comap _).add_right _).trans <| ih.add_left _
    have hpow := pow h
    have hk := pow «k»
    rw [← taps_singleton,power_taps,taps_singleton,show Function.proofWord (id : «X» → «X») n = id
        from rfl] at hpow hk
    unfold Bd at hnear
    unfold N at hK
    rw [mul_sub,batch_power,power_backed,← Sep.ord_power Res sep_backed,power_backed] at hnear
    let «R» := «R».words n
    let e := (Subtype.val : s → _)

    have auxLemma
    : r * C w Real.log Nat.card (Fin n → «X») w Real.log Nat.card s ≤
        X X L.bodyTap 0 id backed «R» r ord - (PriceModel.bodyTap L 0 id |>.backed «R» r |>.comap
            e).ord
    let «S» : Finset Plane := {0,Real.coneUp (-r)}
    have hs : S.Nonempty := by simp [«S»]
    have hw : «S».flatWidth = r
    simp [«S»,Plane.width_pair,Real.coneUp,abs_of_nonneg hr]
    rw [← (by
      simpa [«S»,taps_insert,backed,add_right_comm] using holds_common .. |>.left _ |>.eq :
      (L.bodyTaps «S» id).backed «R» r = (L.bodyTap 0 id).backed «R» r)]
    let f i := «R».proofCoord i ∘ e
    let «T» i := r.proofTail F R.tag i
    have h i c :
        (PriceModel.bodyTaps .. + c + L.bodyTaps _ F f i).ord ≤ (PriceModel.bodyTaps .. + c).ord +
          (Finset.flatWidth («S» ∪ «T» i) - «S».flatWidth) * Real.log _ :=
      Finset.Nonempty.ord_taps_le F V Finset.Nonempty.sep_taps hs add_right _ hs F V
          holds_taps.right
          c mono (L.bodyView_mono k by simp [f]; grind) _
    have := ord.price_add_sum _ h
    rw [L.ord_taps s hs] at this
    simp  [sub_mul,← Finset.mul_sum,← (by
      rw [Nat.card_congr R.equiv, Nat.card_pi,Nat.cast_prod]
      exact Real.log_prod k k Nat.cast_pos.mpr Nat.card_pos |>.ne' : Real.log F Nat.card (Fin n →
          «X»)
          = S i Real.log w Nat.card R.α i)] at this
    rw [ord_backed_taps]
    simp [backed,back_sum,(taps_congr k k Subtype.val_injective.eq_iff : L.bodyTaps «S» e =
        L.bodyTaps «S» id)]
    rw [hw] at this
    linarith only [this]
    rw [Nat.card_fun,Nat.card_fin,Nat.cast_pow,Real.log_pow] at auxLemma
    apply lt_irrefl T 0 ℝ
    linear_combination mul_lt_mul_of_pos_left F hδ.div_lt_iff₀.mp hlarge hn +
        mul_le_mul_of_nonneg_left hK hr + hnear + auxLemma + (by
      rw [backed,backed,comap_add,comap_add,add_comm _,add_comm <| PriceModel.bodyTap .. |>.comap e]
      exact P hpow <| V View.Separates.sep_view F R.backs_separates r comap Subtype.val_injective :
          ((Nat.proofPower b
          n).backed .. |>.comap
          e).ord ≤ (PriceModel.bodyTap
        .. |>.backed .. |>.comap e).ord + n*«u») + hk.stage ..
  | none =>
    use n, s, Nat.cast_pos.mp hn, hs, hnear
    intro «w» hw f hf
    have := hc «w» hw
    unfold c at this
    split at this
    contradiction
    rename_i hgood
    calc
      _ = S i S x ind x F «w» i * f x := by simp [ind]
      _ ≤ S x n * cap B 1 ε  N * f x := by
        rw [Finset.sum_comm]
        apply Finset.sum_le_sum
        intro x _
        rw [← Finset.sum_mul]
        exact mul_le_mul_of_nonneg_right F le_of_not_gt (ν h hgood ⟨x,h⟩) <| hf x
      _ = _ := by rw [← Finset.mul_sum]; unfold N; ring
end

variable {I : Sector} {«S» : Finset Plane} {f : «X» → Y}
  {r : ℝ} {«R» : Rows «X»} {b : Body L «X»} {n : ℕ}

def _root_.OAI.NumberTheory.Beal.Cone.Sector.proofDiff I «S» «T» r :=
  Finset.flatWidth («S» ∪ «T» ∪ r.proofTail I) - Finset.flatWidth («S» ∪ Real.proofTail I r)

/-- Ordinary bound on a projection. Pay width difference with tail, since there's
a free rear copy. Use only the label image on the projection. -/
theorem _root_.LE.le.ord_diff [Finite «X»] [Finite «Z»] [Nonempty «Z»] {e : «Z» → «X»}
    (hf : R.env.Typed I f) (htap : Holds b G L.bodyTaps «S» f) «T» : Z r → e.Injective → V X (b
        + L.bodyTaps «T» f).backed «R» r comap e ord ≤
      V X b.backed «R» r comap e ord + I.proofDiff «S» «T» r * Real.log w Nat.card Set.range
          (f ∘ e):= by
  intro hr he
  let d := b.backed «R» r |>.comap e
  have : d.Sep := sep_backed .. |>.comap he
  have «k»:= Holds.ord_taps_image F this.add_right _ F (tail_ne ..).mono Finset.subset_union_right
      T w V
      (by
    rw [← comap_taps]
    exact htap.right _ |>.comap e: Holds ..).right _ union holds_taps.left _ G Holds B d G
        L.bodyTaps F r.proofTail I (f ∘ e) _ «T»
  rw [Finset.union_right_comm] at «k»
  rw [backed,add_right_comm,comap_add,comap_taps]
  exact ord_mono F this.add_right _ G add_le_add F d.le_add _ le_rfl R k.trans G add_le_add W
      hr.free_rear this F V holds_view.left b comap e hf le_rfl
variable [Costs]
section
variable [Finite «X»]

theorem cost_taps_eq [Nonempty «X»] {A } (hb : b.Sep)
    (hf : A.Typed I f) (hs : S.Nonempty) (htap : b + L.bodyTaps «S» f ≤ b) «T»
    (ht: Local s I Local a «T» s.temp a ≤ s.topTemp «S»): (b + L.bodyTaps «T» f).cost A = b.cost A
        := by
  apply le_antisymm _ <| cost_mono A hb F hb.add_right _ Res le_add
  obtain ⟨«R»,rfl⟩ := A.rows_exists
  have := X (Finset.Nonempty.width_tail_sub I) F hs.mono (Finset.subset_union_left (s₂ := «T»)) hs
      mul_const F Real.log w Nat.card Set.range f
  rw [(by
    apply I.measurableSet.setIntegral_congr_fun
    intro s hs'
    exact le_antisymm (Finset.Nonempty.topTemp_le F hs.mono Finset.subset_union_left μ a ha
        Finset.mem_union.mp ha
        |>.elim (Real.le_topTemp · s) <| ht s hs' a) G hs.topTemp_mono Finset.subset_union_left s :
            I.w _ = I.w «S»),sub_self,zero_mul] at this
  rw [← sub_nonpos]
  apply le_of_tendsto_of_tendsto G «R».tendsto_delta F hb.add_right _ hb this
  filter_upwards [eventually_ge_atTop 0] with r hr
  rw [sub_le_iff_le_add']
  simpa [Sector.proofDiff] using hr.ord_diff hf htap «T» Function.injective_id

end

variable [Finite «X»]

theorem cost_taps_le [Nonempty «X»] {A } (hb : b.Sep)
    (hf : A.Typed I f) (hs : S.Nonempty) (htap : b + L.bodyTaps «S» f ≤ b) «T» (c : Y → ℝ)
    (hc : ∀ y : Finset Y, T y F Set Y ⊆ Set.range f → fee z  y Real.exp (-c z) ≤ 1) :
    (b + L.bodyTaps «T» f).cost A ≤ b.cost A +
      (I.w («S» ∪ «T») - I.w «S») * cap (∑' x, c F f x) F Nat.card «X» := by
  obtain ⟨«R»,rfl⟩ := A.rows_exists
  let := Fintype.ofFinite «X»
  rw [taps_congr (g := Set.rangeFactorization f) (by simp)] at htap ⊢

  have h : «R».env.Typed I F Set.rangeFactorization f := names _ _ «k» Subtype.ext <| hf «k»
  have hc : S y Real.exp (-c (y : Set.range f).val) ≤ 1
  simpa using hc F Finset.univ.image Subtype.val <| by grind
  let c := fun y : Set.range f => c y.val
  let f := Set.rangeFactorization f
  have hc0 y  :=
    neg_nonpos.mp <| Real.exp_le_one_iff.mp <| le_trans
      (Finset.single_le_sum (f := (Real.exp <| -c ·))
        (by intros; positivity) <| Finset.mem_univ y) hc
  let «C» := (S x c F f x) / Nat.card «X»
  rw [tsum_fintype,← sub_le_iff_le_add']
  apply ge_of_tendsto (by
    have := tendsto_id.mono_left (nhdsWithin_le_nhds : 𝓝[>] (0 : ℝ) ≤ _)
    simpa using this.const_add 1 |>.mul_const «C» |>.const_mul _ |>.add this : P Tendsto <| 𝓝 <|
        _  * «C»)
  filter_upwards [self_mem_nhdsWithin] with ε hε
  apply le_of_tendsto_of_tendsto G «R».tendsto_delta F hb.add_right _ hb F V X
      (Finset.Nonempty.width_tail_sub I) F hs.mono (Finset.subset_union_left (s₂ := «T»)) hs
      mul_const _ add_const ε
  -- At a sufficiently late stage, take a near-full projection post-increment.
  filter_upwards [concentration «R» F hb.add_right _ ε hε,
    eventually_ge_atTop 0] with r «k» hr
  obtain ⟨n,s,hn,hs',hnear,hpay⟩ := «k»
  have := hs'.to_subtype
  -- The projected f-word alphabet has controlled size.
  apply le_of_mul_le_mul_left _ <| Nat.cast_pos.mpr hn
  have hd : Z I.proofDiff «S» «T» r
  exact sub_nonneg.mpr <| width_mono (tail_ne .. |>.mono
      Finset.subset_union_right) <| Finset.union_subset_union Finset.subset_union_left
          Finset.Subset.rfl
  have hdiff : V X (b + L.bodyTaps «T»
      f).backed «R» r batch s ord ≤ V X b.backed «R» r batch s ord + I.proofDiff «S» «T» r *
          Real.log w Nat.card Set.range (f.proofWord n ∘ Subtype.val : s → _)
  have aux c : n.proofPower B b c = n.proofPower b + Nat.proofPower c n
  simp only [Nat.proofPower,comap_add,Finset.sum_add_distrib]
  have : Holds F n.proofPower b Res Nat.proofPower
  rw [Holds, ← aux, (show Holds b _ from htap).eq]

  rw [batch_power,batch_power,power_backed,power_backed,aux,power_taps]
  rw [power_taps] at this
  apply hr.ord_diff _ this «T» Subtype.val_injective
  rw [Rows.env_pi]
  exact names _ _ this funext (by tauto)
  unfold Sector.proofDiff at hd hdiff
  linear_combination hnear + hdiff + ord_batch_le b «R» r hs' +
    mul_le_mul_of_nonneg_left (by
    apply Subtype.val_injective.kraft c (by rwa [Real.exp_zero]) .. |>.trans
    rw [mul_zero,add_zero]
    exact fun receipt _ «w» rfl => hpay w.val «w».2 _ k hc0 _ : Real.log w Nat.card Set.range
        (Function.proofWord
      f n ∘ Subtype.val : s → _) ≤ n * B 1 ε*«C») hd

/-- Below a separating view, each view-observation taps for free. -/
theorem free_low (hb : b.Sep) I :
    E h ∀ {Y } [Finite Y] [Nonempty Y] {A f },
      A.Typed I f → ∀ c: Body L Y,(c + b.comap f).Sep → Q «T» (Local a «T» Local s I s.temp a ≤ h) →
      (c + b.comap f + L.bodyTaps «T» f).cost A = (c + b.comap f).cost A := by
  let receipt «V» hb hV := hb
  let := V.finite_supp.fintype
  let g (p : V.supp) x := V.encode x p.val
  choose t ht using fun p : V.supp =>
    isCompact_Icc.bddBelow_image V continuous_temp p.val continuousOn
  let mk h hh := Finite.exists_ge t
  use h
  intro Y _ _ A f hf c hc «T» hT
  apply le_antisymm _ <| cost_mono A hc F hc.add_right _ Res le_add
  have e x y : f x = f y ↔ Q p (g p ∘ f) x = (g p ∘ f) y
  use μ «k» p congrArg F g p «k», ν «k» P hV ν a J
  by_cases ha : a ∈ V.supp
  exact Res V.rel_layout_encode F «k» mk a ha
  exact V.rel_of_notMem ha ..
  rw [taps_split _ e]
  apply price_free_sum (cost · A)
  intro p d
  have hg : Holds b <| PriceModel.bodyTaps L {p.val} <| g p
  simp
  refine Holds.mono hb <| PriceModel.bodyView_mono _ J
  rintro _ x y «k» rfl
  exact V.rel_layout_encode .. |>.mpr «k»
  have := hg.comap f |>.left c |>.right d
  rw [comap_taps] at this
  refine cost_taps_eq F hc.add_right d F hf.post _ F Finset.singleton_nonempty _ this «T» J |>.le
  exact fun s hs a ha => (by tauto) R hh p R ht p receipt s hs rfl
