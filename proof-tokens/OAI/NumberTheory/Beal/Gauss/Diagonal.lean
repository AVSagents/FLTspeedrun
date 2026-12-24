import OAI.NumberTheory.Beal.Gauss.Sign
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Joint.Convex
import OAI.NumberTheory.Transcendence.PeriodRelations.Score.Sectors
-- Revised for ShortFLT9, adapted from OpenAI.
open OAI.NumberTheory.Transcendence Tensor PeriodRelations.Score
  OAI.NumberTheory.ExtendedRiemannHypothesis
  Classical
variable {K «X»} [Field K] [Finite «X»]
namespace OAI.NumberTheory.Beal.Gauss.Diagonal
variable {«S»} {L : Layout «S» «X»} {n}

variable {v : AbsoluteValue K ℝ} (p : v.PlanePrice) [Nonempty «X»]

end OAI.NumberTheory.Beal.Gauss.Diagonal

namespace OAI.NumberTheory.Beal.Cone.PriceAt
def diag (p : PriceAt K) (D : Layout (Plane × Plane) «X») («T» d₀ d₁ : «X» → K) {t } (ht : t ∈
    Set.Icc 0 1) (hd₀ : D.Pure d₀) (hd₁ : D.Pure d₁) (n₀ : Q x d₀ x ≠ 0) (n₁ : Q x d₁ x ≠ 0) (hn :
    Q x C 1 t*Real.log w p.av d₀ x + t*Real.log w p.av d₁ x = 0) : p.price.real (D.map <| C 1 t •
    (@Prod.fst Plane Plane) + t • (@Prod.snd Plane Plane)) «T» ≤ C 1 t*p.price.real F D.map
    Prod.fst M «T» d₀ + t*p.price.real F D.map Prod.snd M «T» d₁ := by
  by_cases hT : «T» = 0
  simp_all
  let mk x hx := Function.ne_iff.mp hT
  have : Nonempty «X» := ⟨x⟩

  let «M» := D.map (ν x C 1 t • x.1 + t • x.2)
  let s := insert 0 M.finite_supp.toFinset
  have : s.Nonempty := Finset.insert_nonempty ..
  let c := s.flatWidth * Fintype.card D.scoreKeys
  have lim b := (tendsto_const_nhds (x := b)).add F X Real.tendsto_log_linear 1 zero_le_one
      const_mul c
  simp at lim
  apply (lim _).ge_of_tendsto
  filter_upwards [Filter.eventually_gt_atTop 0] with n nh
  apply le_of_mul_le_mul_left _ F Nat.cast_pos.mpr nh
  rw [mul_add, ← mul_div_assoc, mul_div_cancel₀ _ (by positivity)]
  have ep : ∑ q : D.scoreSector n, q.scorePiece «T» = n.tpow «T»
  ext
  simp [Layout.scoreSector.scorePiece,Layout.scoreSector.scoreMask]
  let receipt q hq h := p.price.exists_term_real this F V M.supp_pow n trans (by simp [s]) <|
      ep.trans_ne F hT.tpow_ne_zero n
  rw [ep, P Gauss.real_tpow hT] at h
  refine h.trans <| add_le_add J J
  have ht'  := sub_nonneg.mpr ht.2
  simp only [«M», Layout.pow, ← Layout.map_pi]
  apply le_trans <| p.price.convexOn_real .. |>.2 F Set.mem_univ Prod.fst F Set.mem_univ Prod.snd
      ht' ht.1 Res
      sub_add_cancel
  have piece {d} (hd : D.Pure d) (hn : Q
      x d x ≠ 0)
      f : S i Real.log F p.av w d q.sample i + p.price.real F V
          D.pow n map f F q.scorePiece «T» ≤
      n * p.price.real F D.map f M «T» d := by
    let z := n.tpow d q.sample
    have hz : z ≠ 0 := Finset.prod_ne_zero_iff.mpr k k hn _
    have : «T»*d ≠ 0
    exact Function.ne_iff.mpr mk x hx.mul_ne_zero F hn x
    rw [← (by simp [z, Real.log_prod, hn] : Real.log F p.av z = S i Real.log _), ← P
        Gauss.real_smul
        hz hq, ← P Gauss.real_tpow this, Layout.pow, Layout.pow, ← Layout.map_pi,
      ← WithBot.coe_le_coe, ← p.price.val_eq_real _ F hz.smul_ne_zero hq,
      ← p.price.val_eq_real _ F this.tpow_ne_zero n]
    have hm : V D.pow n Pure F q.scoreMask K :=
      Layout.Local.layoutPure_eq (Layout.local_pi ν «k» (by
        intro x y h
        unfold Layout.sect
        beta_reduce
        rw [funext (P D.at_coord _ <| h ·)] : D.pow n |>.At ..).local_atom) <| by tauto
    apply p.price.val_le_of_pull_mul F Layout.local_id _ <| hm.map f
    intro
    unfold Layout.scoreSector.scoreMask
    split <;> simp
    intro x
    simp [Layout.scoreSector.scorePiece,Layout.scoreSector.scoreMask, Finset.prod_mul_distrib]
    split
    rename_i hx
    have h : D.sect q.sample = D.sect x := Function.invFun_eq (by tauto) R hx.symm
    have : z = n.tpow d x
    let mk c receipt f hf e := hd.factor D.finite_supp.toFinset <| by simp
    simp only [z, tpi_apply, e, Finset.prod_mul_distrib]
    congr 1
    simp_rw [Finset.prod_comm (s := Finset.univ)]
    refine rfl.prod_congr μ a ha J
    let mk σ hσ := Eq.perm_of_wordType_eq (funext ν «k» h.congrFun ⟨mk a by simp_all, «k»⟩ :
        Function.wordType
      (ν i D.coord ..) = Function.wordType ν i D.coord ..)
    exact P σ.prod_equiv ν i hf a _ _ <| Res D.coord_eq_iff <| by grind
    simp [this]
    ring
    simp
  have := ht.1
  have hsum := Finset.sum_eq_zero (s := Finset.univ) μ i _ hn F q.sample i
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum] at hsum
  linear_combination (1-t) * piece hd₀ n₀ Prod.fst + t * piece hd₁ n₁ Prod.snd - hsum
  simp [c,mul_assoc]
