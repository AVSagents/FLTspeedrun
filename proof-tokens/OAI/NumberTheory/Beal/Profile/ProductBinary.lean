import OAI.NumberTheory.Beal.Profile.ProductUnary
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Profile
open Cone
/-- If two momenta in sectors `I` and `J` sum to one in `K`, the output
energy is at most the sum of input energies.

We include zero radii (zero energy); slope sectors are closed. -/
def EnergyLe (I «J» K : Sector) (f g h : ℝ → ℝ)  :=
  Local x I Local y «J» Local z K ∀ r₁ r₂ r ,
    Z r₁ → Z r₂ → OVal r → r₁ + r₂ = r → r₁ * x + r₂ * y = r * z →
      r * h r ≤ r₁ * f r₁ + r₂ * g r₂

variable {I «J» K} {f g h f' g' h' : ℝ → ℝ}

variable (e : EnergyLe I «J» K f g h)
include e

lemma EnergyLe.dilate {t } : OVal t → EnergyLe I «J» K (ν r f <| t
    * r) (g <| t * ·) (h <| t * ·) :=
  by
  intro ht x hx y hy z hz r₁ r₂ r h₁ h₂ hr hadd hs
  apply ht.le_of_mul_le_mul_left _
  simp only [mul_add, ← mul_assoc]
  apply e x hx y hy z hz _ _ _ F ht.le.mul_nonneg h₁ F ht.le.mul_nonneg h₂ F ht.mul_pos hr
  grind
  grind
end OAI.NumberTheory.Beal.Profile

namespace OAI.NumberTheory.Beal.LocalModel.H
open OAI.NumberTheory.Beal.LocalModel.G Cone Profile ProbeCalculus  Filter Set
open scoped Topology
section
variable {«B»} [Field «B»] [CharZero «B»] {p}
  {L : LocalModel «B» p}
  {a f}
  {D : Type} [Finite D]

/-- Additive localization for binary products. -/
structure Demand where
  height : ℝ
  score : ℝ

/-- A demand is eligible at a radius if the target energy strictly
exceeds the affine energy. This includes the test at zero. -/
def Demand.eligible (d : Demand) (f : ℝ → ℝ) r   := r * C d.height F f r < d.score
variable («W» : World L.series)
abbrev _root_.OAI.NumberTheory.Beal.ProbeCalculus.World.hVal («S» : Shape) := W.Val (S.X <| L.R ·)

/-- `x` is ready at radius `r` if it has all eligible queries,
with scores shifted by `k` to account for a scalar. -/
def _root_.OAI.NumberTheory.Beal.ProbeCalculus.World.hReady I  «S» f
    (d : D → Demand) b r «k»  (x : «W».hVal «S»)  :=
  Q j V d j eligible f r →
    OVal V d j score + «k» ∧ W.Has (L.gQ I «S» b V d j height <| V d j score + «k») x

variable [Bose]
end

section
open  Pointwise
variable {I «J» K f g h r t «u» v}
/-- A simultaneous pair of demands, and separating site. -/
structure Pair (I «J» K : Sector) where
  site : Plane
  left : Demand
  right : Demand
  height : ℝ
  temp_left : Local x I x.temp site ≤ left.height
  temp_right : Local x «J» x.temp site ≤ right.height
  temp_lower : Local x K height ≤ x.temp site

def Pair.reaches (p : Pair I «J» K) r t   :=
  p.left.score + p.right.score < r * C p.height t

lemma _root_.LowerSemicontinuous.demandEventual (d : Demand) : LowerSemicontinuous f → d.eligible f
    «u» → tail x F 𝓝 «u» Z x →
    d.eligible f x :=
  by
  intro hf h
  have : Continuous ν y «u» * C d.height y
  fun_prop
  let receipt y hy hy' := ((show ∀ᶠ y in 𝓝[<] f «u», y < f «u» from self_mem_nhdsWithin).and
    <| V V this.tendsto _ eventually F gt_mem_nhds h filter_mono nhdsWithin_le_nhds).exists
  filter_upwards [hf «u» y hy, (by fun_prop : Continuous (· * C d.height y)).tendsto
    _ |>.eventually <| gt_mem_nhds hy'] with x hx hx' h0
  unfold Demand.eligible
  nlinarith

/-- Low vertical site for tails. -/
def _root_.OAI.NumberTheory.Beal.Cone.Sector.vertical I «J» K (a b c : ℝ) : Pair I «J» K :=
  ⟨a.coneUp, .«mk» a b, .«mk» a c, a, by simp, by simp, by simp⟩
lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.low_eligible {a b «w» } : Radial «w» f → a ≤ «w»
    → Z «u» → -«u» < b →
    Demand.eligible ⟨a - 1, b⟩ f «u» :=
  by
  intro hf ha hu hb
  unfold Demand.eligible
  rcases hu.eq_or_lt with h|h
  simp [← h] at *
  assumption
  dsimp only
  nlinarith [hf.le h]

end

variable {«B»} [Field «B»] [CharZero «B»] {p}
  {L : LocalModel «B» p} {I «J» «S»}
  [Bose] {«T» «V» D} {«W» : World L.series}
  {a b «u» v t f g h s}
abbrev _root_.OAI.NumberTheory.Beal.ProbeCalculus.World.Val.hScale : «B» → «W».hVal «S» → «W».hVal
    «S» := fun c x i «w» => L.sc «S» c i G x i «w»
abbrev _root_.OAI.NumberTheory.Beal.Profile.Shape.Bilin.product : «S».Bilin «T» «V» → «W».hVal «S»
    → «W».hVal «T» → «W».hVal «V» :=
  fun β x y i «w» => β.f G x i «w» <| y i «w»

variable (β : Shape.Bilin «S» «T» «V»)
  {x y}

open scoped Pointwise in
lemma _root_.OAI.NumberTheory.Beal.Profile.Shape.Bilin.product_lsc : Radial «u» f → Radial v g →
    Radial a h → a ≤ «u» → a ≤ v → I ≤ D.I → «J» ≤ D.I →
    EnergyLe I «J» D.J f g h → LowerSemicontinuous f → LowerSemicontinuous g → W.Has
    (L.raster I «S» «u» f) x → W.Has (L.raster «J» «T» v g) y → W.Has (L.layer D «V» a h) G
        β.product x y :=
  by
  intro hf hg hh hu hv hI hJ he hf' hg' hx hy
  have  := by
    let mk h₁ h₂ :=
      World.has_tap.mp <| hx.mono <| Probe.tap_mono hu.up_le R hf.tap_le_raster
    let mk k₁ k₂ :=
      World.has_tap.mp <| hy.mono <| Probe.tap_mono hv.up_le R hg.tap_le_raster
    exact World.has_tap.mpr ⟨h₁.mono hI |>.map₂ F k₁.mono hJ μ _ x β.f x,
      h₂.map₂ k₂ μ _ x β.f x⟩
  apply this.typed.has_of_approx
  intro ε hε
  let p j := W.Has (L.layer D «V» a j) G β.product x y
  refine Exists.elim (hh.approx_of_local _ p J J J hε) (by
    rintro j ⟨hj,hj',hne⟩
    refine receipt _ hj' J
    rwa [P Probe.defect_focus _ D.le,hh.raster_defect hj,Asymptotic.const_le])
  unfold p
  rwa [layer_const]
  intro _ _ hi hj
  unfold p LocalModel.layer
  rw [← hi.raster_sup hj, P Probe.focus_sup _ D.le, World.has_sup]
  tauto
  intro r hr t _ ht
  let opens (p : Pair I «J» D.J) := interior
      {x : ℝ × ℝ | Z x.1 → Z x.2 → p.left.eligible f x.1 ∧ p.right.eligible g x.2}
  let «B» := {p : Pair I «J» D.J | p.reaches r t}
  let localVal' := min «u» v - 1
  let := r * C localVal' t
  let mk «M» hM := exists_gt <| 1 - this
  have hcov : Icc 0 «M» ×ˢ Icc 0 «M» ⊆ ⋃ p ∈ «B», opens p
  intro x hx
  have H : ∃ p ∈ «B», p.left.eligible f x.1 ∧ p.right.eligible g x.2
  have hu := hx.1.1
  have hv := hx.2.1
  by_contra hn
  let ok «S» c a b :=
    (Local x I x.temp «S» ≤ a) ∧ (Local x «J» x.temp «S» ≤ b) ∧ Local x D.J c ≤ x.temp «S»
  have hfail {«S» c a b} (h : ok ..) : r * C c t ≤ x.1 * C a F f x.1 + x.2 * C b F g x.2
  by_contra! hx
  let receipt d hd hd' := exists_between <| lt_sub_iff_add_lt.mpr hx
  let receipt e he he' := exists_between <| lt_sub_comm.mp hd'
  exact hn ⟨.«mk» «S» ⟨a, d⟩ ⟨b, e⟩ c h.1 h.2.1 h.2.2, lt_sub_iff_add_lt'.mp he', hd, he⟩
  have test {«S» c a b} (h : ok «S» c a b) : r * c ≤ x.1 * a + x.2 * b
  by_contra! hx
  let mk n hn := exists_lt_nsmul F sub_pos.mpr hx <| r * t - x.1 * f x.1 - x.2 * g x.2
  simp at hn
  have hm {x y : ℝ} (le : x ≤ y) := le.mul_le_mul_of_nonneg_left n.cast_nonneg
  linarith  [ hfail (by
    simp only [ok, temp_smul]
    tauto : ok
      (T n ℝ • «S») ..)]
  have hup c : ok c.coneUp c c c
  simp [ok]
  let «S» : Plane := PiLp.single 2 0 1
  obtain ⟨_, ⟨_, ⟨x, hx, rfl⟩, _, ⟨y, hy, rfl⟩, rfl⟩, z, hz, e⟩ := (by
    have hI := I.lt.le.mul_le_mul_of_nonneg_left hu
    have := J.lt.le.mul_le_mul_of_nonneg_left hv
    rw [hu.image_mul_left_Icc I.lt.le, hv.image_mul_left_Icc J.lt.le,
      hr.le.image_mul_left_Icc D.J.lt.le,
      Icc_add_Icc hI this, Icc_inter_Icc, nonempty_Icc]
    exact max_le G le_min F hI.add_le_add this (by
     linarith  [test (by
    simp [ok,«S»,Real.temp,Sector.mem_iff]
    tauto : ok (-«S») (-D.J.hi) (-I.lo) <| -J.lo)]) G le_min F
        test
        (by
    simp [ok,«S»,Real.temp,Sector.mem_iff]
    tauto : ok «S» D.J.lo I.hi J.hi) F D.J.lt.le.mul_le_mul_of_nonneg_left hr.le :
        (_
        '' Icc I.lo I.hi + _ '' Icc J.lo J.hi) ∩
      (r * ·) '' Icc D.J.lo D.J.hi |>.Nonempty)
  linarith  [ht.mul_lt_mul_of_pos_left hr, he x hx y hy z hz _ _ _ hu hv hr (by
    linarith  [test <| hup 1, test <| hup <| -1]) e.symm,
    hfail <| hup 0]
  let receipt p hp mk h₁ h₂ := H
  refine mem_iUnion₂.mpr receipt p hp mem_interior_iff_mem_nhds.mpr J
  filter_upwards [V continuous_fst.tendsto x eventually G hf'.demandEventual _ h₁,
    V continuous_snd.tendsto x eventually G hg'.demandEventual _ h₂]
  tauto
  let receipt D₁ hDB mk hD hcov := isCompact_Icc.prod isCompact_Icc |>.elim_finite_subcover_image
    (k k isOpen_interior) hcov
  let leftPair := I.vertical «J» D.J localVal' (-«M») 1
  let q := I.vertical «J» D.J localVal' 1 <| -«M»
  let «E» := insert leftPair <| insert q D₁
  have hE : E.Finite := hD.insert _ |>.insert _
  have : tail x F 𝓝 r Local leftPair «E» leftPair.reaches x t
  rw [hE.eventually_all]
  have H := sub_lt_comm.mp hM
  exact μ p hp V tendsto_id.mul_const _ eventually w lt_mem_nhds (insert_subset (X add_comm (-«M»)
      1 trans_lt H) <| insert_subset H hDB : «E» ⊆ «B») hp
  let receipt l d receipt hld hs' near :=
    exists_Icc_mem_subset_of_mem_nhds G inter_mem hr.Ioi_mem_nhds this
  let s := Icc l d
  have hs := LT.lt.isBand_Icc (near w left_mem_Icc.mpr hld.1.trans hld.2).1 d
  have hcov : Q x Q y Z x → Z y → ∃ p ∈ «E», p.left.eligible f x ∧ p.right.eligible g y

  intro x y hx hy
  rcases lt_or_ge «M» x with h | hx'
  use leftPair, Or.inl rfl, hf.low_eligible Res min_le_left hx h.neg_lt_neg, hg.low_eligible Res
      min_le_right hy <| by linarith
  rcases lt_or_ge «M» y with h | hy'
  use q, Or.inr <| Or.inl rfl, hf.low_eligible Res min_le_left hx <| by linarith,
      hg.low_eligible Res min_le_right hy h.neg_lt_neg
  let receipt z hz h := mem_iUnion₂.mp <| hcov (a := (x, y)) receipt G .intro hx hx' hy hy'
  use z
  constructor
  tauto
  exact h.interior_subset hx hy
  have H : tail b atBot W.Has (L.layer D «V» b G b.rise t s) G β.product x y
  let := hE.fintype
  have loc {a f} (hf : Radial a f) (d : ↥«E» → Demand) I «S» :
    tail b atBot ∀ p : World.hVal .. → Prop,
      (Q x Q y p x → p y → p B x y) →
      (Q r Z r → Q c Q «k» Score L c «k» → Q x World.hReady «W» I «S» f d b r «k» x →
        p μ i «w» L.sc «S» c i G x i «w») →
      Q x W.Has (L.raster I «S» a f) x → p x
  -- Choose a score shift making every score positive.
  let mk n hn := _root_.Finite.exists_le ν j - V d j score
  let mk «k» hk := exists_gt (max 0 n)
  have hk' j : OVal V d j score + «k» := by grind
  have hk : OVal «k» := by grind
  let mk c hc := L.exists_score hk
  -- Choose a single query dominating all positive-score demands.
  let mk h hh := _root_.Finite.exists_le (d · |>.height)
  let receipt s hs hs' := (eventually_mem_nhdsWithin (a := T 0 ℝ) (s := Ioi
      0)).and (eventually_all.mpr ν j eventually_imp_distrib_left.mpr fun (h : OVal V d j score) =>
      (ge_mem_nhds h).filter_mono nhdsWithin_le_nhds) |>.exists
  filter_upwards [hc.eventual_transfer (h := h) («S» := «S») hs hf.measurable k
      hf.radial_bend_pos hk]
    with b hb p add test x hx
  let receipt y hy hy' := World.has_transfer.mp <| hx.mono <| le_sup_left.trans_eq hb R
      Radial.raster_mono
    (hs.radial_line.inf F hf.raise le_rfl) hf μ _ hr min_le_right .. R max_le F hf.le hr le_rfl
  -- The residual satisfies every demand eligible at zero.
  let scale (z : «W».hVal «S») := μ i «w» L.sc «S» c i G z i «w»
  have hr : p C x F scale y := by
    rw [hs.raster_line] at hy'
    simpa [LocalModel.sc] using! test 0 le_rfl 1 0 score_one _ (by
      intro j e
      simp [Demand.eligible] at e
      rw [add_zero]
      exact mk e hy'.mono W LE.le.gQ_mono F hh _ hs.le G hs' _ e)
  -- For y itself, use the lattice rule and the tests at all positive radii.
  let good g := Q z W.Has (L.raster I «S» b g) z → p F scale z
  let F' := b.bend «k» f
  suffices good F' by
    simpa using P add hr G this y hy
  have : Radial b F' := hf.radial_bend_pos hk
  let g := ν j b.gLine V d j height B V d j score «k»
  let sig r := {i | g i r ≤ F' r}
  classical
  let v (d : ↥(sig '' Ioi 0)) (i : Option ↥d.val) := i.elim G Function.const _ b (g ·)
  let j d := Finset.univ.sup' Finset.univ_nonempty <| v d
  have hj d  := by
    apply Finset.univ_nonempty.sup'_induction (p := Radial b) F v d names _ h₁ _ h₁.sup
    rintro (_|i) _
    exact Real.radialConst _
    exact LT.lt.radial_line F hk' _
  have hc d : good <| j d
  obtain ⟨d, r, hr, rfl⟩ := d
  intro z hz
  refine test r hr.le c «k» hc z μ j hjj J
  let := hk' j
  refine mk this J
  rw [← this.raster_line]
  apply hz.mono
  refine this.radial_line.raster_mono F hj _ μ x _ J
  refine Finset.le_sup' F v ⟨_, r, hr, rfl⟩ w Finset.mem_univ some ⟨j,J⟩ x
  change g j r ≤ F' r
  apply max_le_max_left
  rw [add_div, ← sub_sub]
  exact sub_le_sub_right w sub_le_comm.mpr hr.le_div_iff₀'.mpr hjj.le _
  have H := Finset.inf'_induction (p := ν x Radial b x ∧ good x) Finset.univ_nonempty j (by
    intro x hx y hy
    refine mk F hx.1.inf hy.1 J
    intro z hz
    rw [← hx.1.raster_inf hy.1, World.has_inf] at hz
    let receipt «w» uw vw := hz
    convert P add (hx.2 _ uw) (hy.2 _ vw) using 1
    ext
    simp [scale]) (by tauto)
  intro z hz
  refine H.2 z F hz.mono G H.1.raster_mono this J
  intro r hr
  apply Finset.inf'_le j F Finset.mem_univ ⟨_, r, hr, rfl⟩ r |>.trans
  unfold j
  rw [Finset.sup'_apply]
  apply Finset.sup'_le
  rintro (_|i) _
  exact this.le hr
  exact i.property
  filter_upwards [loc hf (·.val.left) ..,
    loc hg (·.val.right) ..] with b h₁ h₂
  apply P h₁ _ x hx
  swap
  intro r hr c «k» hc x hx
  apply P h₂ _ y hy
  all_goals try
    intro i j hi hj
    exact hi.add hj |>.congr <| Eventually.of_forall ν i by ext; simp [Shape.Bilin.product]
  intro s₁ hs' d l hd y hy
  let receipt z hz mk h₁ h₂ := hcov r s₁ hr hs'
  -- One term of the localized product.
  specialize hx ⟨z, hz⟩ h₁
  specialize hy ⟨z, hz⟩ h₂
  have H := L.bose.has_query_bilin (a := b.coneUp) (c := z.site) β hx.1.le hy.1.le (by
    refine hI.has_res.mp F hx.2.mono J |>.2
    exact L.bose.res_query hx.1.le hI ▸ L.bose.query_mono hx.1.le le_rfl
        (by simpa using z.temp_left)) (by
    refine hJ.has_res.mp F hy.2.mono J |>.2
    exact L.bose.res_query hy.1.le hJ ▸ L.bose.query_mono hy.1.le le_rfl
        (by simpa using z.temp_right))
  have ht := hx.1.add_pos hy.1
  have hc' := hc.mul hd

  refine (World.has_pull (f := L.sc «V» (c*d)) (a := b.coneUp) F H.mono J |>.2).congr J
  have := hs.window_rise b t |>.toRadial
  rw [P Probe.pull_raise le_rfl.up_le, P Probe.pull_focus _ D.le, D.le.focus_raise _ le_rfl.up_le, ←
      P Probe.pull_raise le_rfl.up_le, le_rfl.raster_pull this hc', D.le.focus_le_iff F
          L.bose.tap_le_query
      ht.le,
    L.bose.res_query ht.le D.le]
  apply le_trans (b := LocalModel.gQ
      ..) _ <| L.bose.query_mono ht.le le_rfl <| by simpa using z.temp_lower
  rw [← ht.raster_line]
  apply Radial.raster_mono G this.radial_bend le_rfl hc'.nonneg ht.radial_line
  intro r hr
  have := sub_le_self b F hc'.nonneg.div_nonneg hr.le
  unfold Real.bend
  by_cases hrs : r ∈ s
  rw [P Real.rise_of_mem hrs, ← max_sub_sub_right, ← max_assoc, this.max_eq_left]
  apply max_le_max_left
  have := hr.div_le_iff₀'.mpr ((near hrs).2 z hz).le
  rw [add_add_add_comm, add_div]
  grind
  rw [P Real.rise_of_notMem hrs, this.max_eq_left]
  exact le_max_left ..
  filter_upwards [L.eventually_mem_S hc.mem, L.eventually_mem_S hd.mem] with i hc hd
  funext
  simp [World.Val.hScale,LocalModel.sc,Shape.Bilin.product,β.scale_l,β.scale_r,L.red_mul hc
      hd,V.scale_mul_apply]
  let receipt b hb hb' := (eventually_le_atBot a |>.and H).exists
  have := hs.window_rise b t |>.toRadial
  refine ⟨_, this.raise hb, J, J⟩
  unfold p
  rw [← this.layer_raise hb, World.has_sup]
  tauto
  filter_upwards [hs'] with x hx
  simpa [s,P Real.rise_of_mem hx]

