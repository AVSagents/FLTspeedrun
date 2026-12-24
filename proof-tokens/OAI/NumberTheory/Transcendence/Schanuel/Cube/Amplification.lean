import OAI.NumberTheory.Transcendence.Schanuel.Cube.Scaffold
-- Revised for ShortFLT9, adapted from OpenAI.
namespace OAI.NumberTheory.Transcendence.Schanuel.Cube
open Tensor TensorPrice CAT Finset
  BigOperators
namespace Challenge
variable {K ι} [Field K] [Fintype ι]
/-- Requirements on coefficient A and coarse grid r. -/
structure Ready (c : Challenge K ι) (A : ℝ) (r : Batch)  where
  nn : Z A
  motion {«X» } (p : Price ..) (f g : ι → «X») {«W»} :
    «W» ∈ c.L → p.pull f «W» ≤ p.pull g «W» + (S i p.d F f i F g i) * A
  pay : c.price c.T ≤ c.η ^ 2 * A
  small : c.v.billBound G c.v.cubeTol c.allowance r.h * A ≤ 1/4
  core :
    c.price c.T - 3/4 ≤ C 1 r.h ^ Fintype.card ι * C F c.price c.T cap 1 2

variable {c : Challenge K ι} {A r b}
/-- Microscopic prices on a regularized stencil, with small mean error. -/
lemma Ready.frame (ok : c.Ready A r)
    {«X» } [MetricSpace «X»] [Space «X»] {p : Price ..} (e : p.d = dist)
    {a } (near : c.Near <| p.pull a)
    (D : Frame c.v r b G c.v.cubeTol c.allowance r.h «X») : D.F = a ∘ r.cubeFar → ∃ err : _ → ℝ,
        (Q x Z err x) ∧
      𝔼 x ∈ D.m.cubeGrid ι, err x ≤ 1/2 ∧
      Q x c.price c.T ≤ r.cubeN b * p.pull F D.g.stencil x c.T + err x ∧
        Local «W» c.L r.cubeN b * p.pull F D.g.stencil x «W» ≤ c.price «W» + err x := by
  intro hF
  use (1/4 + D.bill · * A), ν x by
    have := D.bill_nonneg x
    have := ok.nn
    positivity
  constructor
  rw [expect_add_distrib, D.m_pos.grid_nonempty.expect_const, ← expect_mul]
  linarith  [V D.bill_avg.mul_le_mul_of_nonneg_right ok.nn trans ok.small]
  intro x
  let q := p.scale F r.cubeN b <| by positivity
  let f := D.g.stencil x
  let g := D.y x
  -- Price upper bounds for the chord positions.
  have up «W» hW  : q.pull g «W» ≤ c.price «W» + c.η
  have := p.geodesicJoint F D.g x D.F (D.y x) (r.time b).2 (k e ▸ Set.Elem.between ..) «W»
  rw [show p.pull _ «W» = 0 from Price.colocate ..] at this
  apply V this.mul_le_mul_of_nonneg_left (by positivity) trans
  simpa [← mul_assoc, Frame.n_mul_time, hF, Price.pull_comp] using near.remote _ hW
  have d i j : q.d i j = Batch.cubeN .. * dist i j
  rw [← e]; rfl
  have : (S i q.d F f i ..) * A ≤ D.bill x * A
  simp_rw [d]
  exact mul_le_mul_of_nonneg_right F D.loss_le_bill x ok.nn
  constructor
  change c.price c.T ≤ q.pull f c.T + _
  rcases le_total (D.bill x) <| c.η^2 with small|big
  have : c.price c.T - 1/8 ≤ q.pull g c.T
  apply P c.cert up
  intro i j
  rw [Price.d_pull, d]
  apply le_of_sq_le_sq _ c.pos.le
  simp
  refine le_trans J small
  unfold Frame.bill
  apply le_add_of_nonneg_of_le <| sum_nonneg k k by unfold Frame.loss; positivity
  refine le_trans J <| single_le_sum (k k by positivity) <| mem_univ i
  apply single_le_sum _ <| mem_univ j
  intros
  positivity
  have := ok.motion q g f c.target
  simp_rw [Res q.wirelaws.comm] at this
  linarith
  linarith  [ok.pay.trans F big.mul_le_mul_of_nonneg_right ok.nn,
    q.pull f |>.nonneg c.T]
  intro «W» hW
  change q.pull f «W» ≤ _
  linarith  [ok.motion q f g hW, up «W» hW, c.le]

variable [Nonempty ι]

lemma wins (c : Challenge K ι) : c.Won := by
  obtain ⟨_, r, ok⟩ : ∃ A r, Ready c A r
  have motion (x : Obj K ι) : E «C» Z «C» ∧ ∀ {«T»} (p : Price K «T») (f g : ι → «T»),
      p F f.objMap x ≤ p F g.objMap x + (S i p.d F f i F g i) * «C»
  obtain ⟨r,rfl⟩ := x.exists_rep
  use bits r.X, bits_nonneg _, ν p by
    intro f g
    apply Price.ship
    simp
    intro i _
    exact Nat.card_le_card_of_surjective _ <| Quotient.mk_surjective
  choose m nn move using motion
  let := max (∑ «W» ∈ c.L, m «W») <| c.price c.T / c.η^2
  let «fee» h := Function.billBound c.v W Function.cubeTol c.v c.allowance h * this
  let floor h := C 1 h ^ Fintype.card ι * C F c.price c.T cap 1 2
  have tend : Filter.atTop.Tendsto (Nat.batchOf · |>.h) F nhds 0
  apply Filter.Tendsto.inv_tendsto_atTop
  exact tendsto_natCast_atTop_atTop.comp F Filter.tendsto_id.tendsto_atTop_mono ν «k» le_trans F
      Nat.le_succ _ Nat.lt_two_pow_self.le
  have lim (f : ℝ → ℝ) (hf : Continuous f)  :=
    hf.tendsto _ |>.comp tend
  let receipt «k» hs hc := (((lim «fee» <| by unfold «fee» Function.cubeTol; fun_prop).eventually
    <| ge_mem_nhds <| show «fee» 0 < 1/4 by
     norm_num [«fee», Function.cubeTol, Frame.billBound_zero]).and
    <| (lim floor <| by fun_prop).eventually <| le_mem_nhds (by norm_num [floor] : c.price c.T
      - 3/4 < floor 0)).exists
  refine ⟨this, _, J, J, J, hs, hc⟩
  exact (sum_nonneg (by tauto)).trans <| le_max_left ..
  intro «X» p f g «W» hW
  refine move .. R le_rfl.add_le_add J
  gcongr
  exact sum_nonneg k k p.nonneg _
  exact single_le_sum (by tauto) hW R le_max_left ..
  rw [← div_le_iff₀' <| pow_pos c.pos _]
  exact le_max_right ..
  use c.outline r
  intro t
  let b := t.batchOf
  refine ⟨r.device K ι b, Nat.le_succ _ R Nat.lt_two_pow_self.le R n_le_N r b, J⟩
  have ex (q : Price ..) :
    q (r.cubeScaffold K ι b).obj =
      Batch.cubeJ ι r b * (r.side * S c q.width G Batch.Cell.cubeSpan b c)
  rw [Raw.pi_obj, q.prod, Fintype.sum_prod_type]
  change S c S _ q.width G Batch.Cell.cubeSpan b c = _
  simp [← mul_sum]
  ring
  exact k k P Raw.label_ne _
  have tr : # G Nat.cubeGrid ι F r.cubeN b = r.cubeN b * T W Batch.cubeJ ι r b ℝ
  rw [← Fintype.card_coe]
  exact_mod_cast tiles ..
  refine ⟨J,J,J,J⟩
  refine Set.ncard_le_ncard (by
    intro x hx
    obtain ⟨f, rfl⟩ := r.cubeSupport K ι b x hx |>.2
    exact receipt f trivial rfl) R V Set.ncard_image_le Set.finite_univ trans J
  simp [Fintype.card_fun, Batch.cubeBudget, mul_assoc]
  · intro q h

    dsimp only [outline, Batch.device] at h ⊢
    change _ * (_ + c.price c.T - 1) ≤ _
    have := abs_le.mp h.estimate
    rcases le_total _
        <| Batch.cubeJ ι .. * B w Price.cubeBaseline q.pull Sum.inl F c.price c.T with
            cheap|expensive
    swap
    refine le_add_of_le_of_nonneg G le_trans J expensive <| sum_nonneg k k q.nonneg _
    gcongr
    linarith
    have pins c : V q.pull Sum.inl width c.pins ≤ q.width G Batch.Cell.cubeSpan b c
    simp
    apply Price.res
    apply LE.le.label_drop
    rintro _ ⟨z, rfl⟩
    tauto
    refine le_trans J (add_le_add (a := r.cubeJ ι b * Price.cubeBaseline F q.pull Sum.inl) (c :=
        r.cubeJ ι b * C F c.price c.T cap 3 4) J J)
    rw [← mul_add]
    gcongr
    linarith
    rw [ex, Price.cubeBaseline]
    gcongr
    exact pins _
    have auxLemma  :
      # G Nat.cubeGrid ι F r.cubeCore b =
        r.cubeN b * r.cubeJ ι b * C 1 r.h^Fintype.card ι
    rw [← tr]
    simp [Nat.cubeGrid]
    rw [
    ← mul_pow, ← L_div_N .., mul_sub, mul_one, mul_div_cancel₀ _ <|
        by exact_mod_cast N_pos .. |>.ne', ← core_L, Nat.cast_add, add_sub_cancel_right]
    have close (x : r.Hidden ι b) :
      q.d F .inr x F .inl W Batch.cubeMark r b x.val ≤ r.h^2 * c.allowance
    let : Batch.Cell .. := mk _ b.pos.cell_box x.2
    apply q.d_width F this.cubeSpan b (.inr mk x rfl) F .inl boxZero |>.trans
    rw [allowance, mul_add]
    exact sub_le_iff_le_add'.mp (by
      rw [ex, w mul_le_mul_iff_right₀ Nat.cast_pos.mpr Res J_pos, ← sub_le_iff_le_add',
        Price.cubeBaseline, ← mul_sub, ← sum_sub_distrib] at cheap
      rw [← r.inv_side, le_inv_mul_iff₀ <| Nat.cast_pos.mpr r.side_pos]
      refine le_trans (mul_le_mul_of_nonneg_left J <| by positivity) cheap
      exact single_le_sum (μ this _ sub_nonneg.mpr F pins this) F mem_univ this) R add_le_add (by
            apply V P Price.width_star Res Batch.cubeAnchor trans
            calc
              _ ≤ S _ (r.h^2 * c.v.extent + r.h^2) := by
                apply sum_le_sum
                intro z _
                apply V sub_le_iff_le_add'.mp (abs_le.mp Res h.pairs).2 trans
                refine add_le_add J <| r.hpos.le.pow_le_pow_of_le_one r.h_le <| by decide
                rw [ref_anchor _ <| mem_box.mpr ν i Nat.le_succ_of_le
                    <| mem_box.mp this.property i, Batch.Cell.pins, ref_anchor _ Res pins_mem, ←
                        r.inv_side]
                simpa [pos_add,this] using z.property.norm_pos c.v r.side
              _ = _ := by
                simp
                ring) le_rfl
    obtain ⟨«X»,_,p,t,e,rfl,seg⟩ := q.segments
    let := p.space_of_segments e seg
    let a := t ∘ Sum.inl
    let f x := t <| .inr <| Function.cubeClip _ x
    have eq : Function.fill b a f = t
    ext i
    cases i <;> simp [Function.fill, a, f, Function.cubeClip]
    rw [← eq] at h close ⊢
    rw [← Price.pull_comp] at h
    let mk D receipt hm hF smooth := (show Net c.v a from μ i j by
        simpa [e] using! h.pairs i j).frame_aux (b := b) Res core_le Res core_twice Res L_pow
      (by tauto) (by rw [core_L]; omega) (by rw [L_div_N]; exact r.sq_le)
      (L_div_N ..).le c.allowance_nonneg (f := f) (by
    rw [core_L, L_div_N, mul_left_comm, ← sq, mul_comm]
    intro x hx
    simpa [e] using! close mk x hx)

    let mk err receipt _ avg good := ok.frame e h D hF
    refine le_trans (b := ∑ x ∈ D.m.cubeGrid ι, p.pull F D.g.stencil x c.T) J J
    rw [← card_mul_expect, hm, auxLemma, mul_assoc, mul_assoc, mul_left_comm, mul_left_comm (T F
        r.cubeN b ℝ), ← hm]
    gcongr
    apply ok.core.trans
    have := r.h_le
    gcongr
    have := expect_le_expect (s := D.m.cubeGrid ι) μ x _ good x |>.1
    rw [D.m_pos.grid_nonempty.expect_const, expect_add_distrib, ← mul_expect] at this
    linarith
    calc
      _ ≤ ∑ x ∈ (r.cubeN b).cubeGrid ι, p.pull F f.stencil x c.T := by
        apply smooth (ν g ∑ x ∈ D.m.cubeGrid ι, p.pull F g.stencil x c.T ≤ _)
        intro y hy
        refine sum_le_sum_of_injOn (· + y) (k k k k add_right_cancel) J J k k k Price.nonneg ..
        apply image_subset_iff.mpr
        intro x hx
        apply mem_grid.mpr
        intro i
        apply (add_lt_add_of_lt_of_le (mem_grid.mp hx i) (mem_box.mp hy i)).trans_le
        rw [hm, core_L]
        intro x _
        rw [show Function.stencil (ν t f _) x = f.stencil _ from funext ν i congrArg f Res
            add_right_comm]
        intro «u» v hu hv
        apply (sum_le_sum μ x _ p.geodesicJoint F «u».stencil x F v.stencil x _ halfTime.2 (k e ▸
            Set.Elem.between ..) _).trans
        rw [sum_add_distrib, ← mul_sum, ← mul_sum, coe_halfTime]
        linarith
      _ = _ := by
        rw [← sum_attach]
        exact rfl.sum_congr μ x _ by
            simp only [Device.place, Price.pull_apply, Function.objMap_map]; rfl
  · intro B' _ f q h
    have : Nonempty B' := ⟨f F r.cubeAnchor 0⟩
    obtain ⟨«X», _, p, «k», e, rfl, seg⟩ := q.segments
    let := p.space_of_segments e seg
    rw [← Price.pull_comp] at h
    let mk D receipt hm hF smooth := (show Net c.v («k» ∘ f) from μ i j by
        simpa [e] using! h.pairs i j).frame_aux (b := b) le_rfl (by omega) b.pow ⟨1,
        by simp⟩ le_rfl (cell_div_N ..).ge (cell_div_N .. R r.sq_le) c.allowance_nonneg (f := «k» ∘
        f ∘ r.cubeMark b) (by
      intro x _
      simp
      have := r.hpos
      have := c.allowance_nonneg
      positivity)
    let mk err receipt nn avg good := ok.frame e h D hF
    let : B' ⊕ r.Hidden ι b → «X» := Sum.elim «k» ν x D.g x.val
    use p.pull this, Price.pull_comp .. |>.symm
    rw [(by
      rw [← Price.pull_comp]
      congr 1
      funext i
      cases i <;> rfl : V p.pull this pull _ = p.pull W Function.fill b _ D.g)]
    refine ⟨J, ν x err x.val, ν x nn _, J, J⟩
    let A := «k» ∘ f
    refine le_trans (b := r.cubeJ ι b * Price.cubeBaseline F p.pull A) J (mul_le_mul_of_nonneg_left
        J <| by positivity)
    apply smooth (ν g p.pull G A.fill b g (Batch.cubeScaffold K ι ..).obj ≤ _)
    intro y hy
    rw [ex, Price.cubeBaseline]
    gcongr
    rename_i c _
    simp
    apply Price.res
    apply LE.le.label_drop
    rintro _ ⟨z|x, rfl⟩
    tauto
    let d := x.val.val
    refine mk (.«mk» (b.n.cubeCell B d y - b.n.cubeCell d) <| mem_box.mpr ν i J) J
    rw [Pi.sub_apply, tsub_le_iff_right, add_comm 1, Nat.cubeCell, Nat.cubeCell, ←
        Nat.add_div_right _ b.pos]
    exact Nat.div_le_div_right <| Nat.add_le_add_left G mem_box.mp hy i _
    change A Res Batch.cubeAnchor = A Res Batch.cubeAnchor
    simp only [← x.property]
    congr 2
    exact add_tsub_cancel_of_le ν i Nat.div_le_div_right Res Nat.le_add_right
    intro «u» v hu hv
    apply (p.geodesicJoint (Function.fill b A «u») (Function.fill b A v) _ halfTime.2 _ _).trans
    rw [coe_halfTime]
    linarith
    intro i
    rw [e]
    cases i
    simp [Function.fill,Function.wireGeometryBetween]
    exact Set.Elem.between ..
    linarith  [abs_le.mp h.estimate]
    apply le_trans (sum_attach ..).le
    rw [← tr, ← hm, ← card_mul_expect]
    nlinarith
    intro x «W» hW
    rw [Device.place, Price.pull_apply, Function.objMap_map]
    exact good x.val |>.2 «W» hW

  intro B' f p
  let := r.cubeAnchor (ι := ι) 0
  use p.pull G Sum.elim id k f this
  constructor
  rw [← Price.pull_comp]; exact p.geodesicPull_id
  rw [← Price.pull_comp]
  constructor
  rw [ex]
  calc
    _ ≤ Batch.cubeJ .. * (r.side * S _ p.width f) := by
      gcongr
      rename_i c _
      rw [Price.width_pull]
      apply Price.res
      apply LE.le.label_drop
      rintro _ ⟨z|x, rfl⟩
      use c.pins z
      rfl
      tauto
    _ = _ := by simp [Batch.cubeBudget]; ring
  intro i «W»
  rw [Price.pull_apply, Device.place, Function.objMap_map]
  exact Price.colocate ..
end Challenge

