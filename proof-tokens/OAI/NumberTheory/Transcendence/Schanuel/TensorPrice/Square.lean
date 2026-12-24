import OAI.NumberTheory.Transcendence.Schanuel.Cube.Geodesic
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchCrossing
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# A bounded integer test obstruction for arithmetic tensor prices

Assume every price is a tree metric. Then short probes cannot separate
the crossing from a small set of words made of the two side pairings.
The mask normal form makes each word a square contraction with entries
in {0,1}, contradicting NoCrossing. The separating probes and contraction
tables are integral, so the argument works in any characteristic-zero field.
-/

noncomputable section
namespace OAI.NumberTheory.Transcendence.Schanuel.TensorPrice
open Tensor Tensor.WireGeometry Tensor.Diagonal Tensor.Diagonal.Crossing
  Pointwise
open Filter
namespace Square
abbrev «S» := Fin 4

variable (K) [Field K]
abbrev _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Square.S.bridge (a b : «S») :=
    Raw.edge K a b F Fin 2 |>.obj
abbrev Side₁ := «S».bridge K 0 1 * «S».bridge K 2 3
abbrev Side₂ := «S».bridge K 0 3 * «S».bridge K 2 1
abbrev diagonal := Raw.edge K 0 2 F Fin 2 |>.prod <| Raw.edge K T 1 «S» 3 F Fin 2
abbrev cross := diagonal K |>.obj
def stock : Set <| Obj K «S» := {Side₁ K, Side₂ K}
lemma live : Live <| stock K :=
  receipt _ F .inl rfl by simp

abbrev _root_.Nat.squarePair (a b c d : «S») n := Raw.edge K a b n.crossingLabel |>.prod <|
    Raw.edge K c d F Nat.crossingLabel n
abbrev target n := Nat.squarePair K 0 2 1 3 n
abbrev _root_.Nat.bdry «u» v := Nat.squarePair K 0 1 2 3 «u» |>.prod <| Nat.squarePair K 0 3 2 1 v
lemma pair_power {a b c d } n :
    (a.bridge K b * c.bridge K d) ^ n = (Nat.squarePair K a b c d n).obj := by
  have edge (a b : «S») : a.bridge K b ^ n = (Raw.edge K a b n.crossingLabel).obj
  let e : (n.Fin → Fin 2) ≃ n.crossingLabel := Fintype.equivOfCardEq (by simp)
  rw [«S».bridge, ← Raw.power_obj, Raw.obj_eq]
  refine .inl receipt ((Equiv.arrowProdEquivProdArrow ..).trans <| e.prodCongr e) (k k k
      by simp_all) J
  simp [wire, funext_iff]
  intro x
  split
  simp_all
  simp [Finset.prod_eq_zero_iff]
  grind
  simp [mul_pow,edge]

lemma _root_.Membership.mem.stock_split {x } {n : ℕ} : x ∈ stock K ^ n → ∃ «u» v, «u» + v = n ∧ x =
    Side₁ K ^ «u»
    * Side₂ K ^ v :=
  by
  intro h
  induction n generalizing x
  simpa
  rename_i ih
  obtain ⟨a,ha,b,hb,rfl⟩ := h
  obtain ⟨«u»,v,rfl,rfl⟩ := ih ha
  rcases hb with rfl | hb
  use u «u», v
  constructor
  omega
  rw [pow_succ, mul_right_comm]
  obtain rfl  := hb
  use «u», u v
  constructor
  omega
  simp [pow_succ,mul_assoc]

abbrev _root_.Nat.squareX n := (n.crossingLabel × n.crossingLabel) × n.crossingLabel ×
    Nat.crossingLabel n

variable {«u» v n}
abbrev _root_.Nat.crossingLabel.squareDiag (i j : «u».crossingLabel) (a b : v.crossingLabel) :
    Nat.bdry K «u» v |>.«X» := (((i,i),(j,j)),((b,b),(a,a)))
abbrev _root_.Nat.crossingLabel.squareSame (t : n.crossingLabel) : Nat.squareX n := ((t,t),(t,t))

def _root_.Prod.squareRel (t : Term n) (x : n.squareX) := t.contract x.1.1 x.2.1 x.1.2 x.2.2

variable [CharZero K]
end Square

open OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Square in
/-- Planar prices exist despite dual tests only asking about small functionals. -/
lemma plane [NoCrossing] K [Field K] [CharZero K] :
    ∃ q : Price K Plane, q.d = dist := by
  obtain ⟨p,h⟩ := (by
    by_contra! h
    apply NoCrossing.impossible
    have h : AsymptoticSpan F cross K F stock K := by
      have auxLemma {a b } : «S».bridge K a b ≠ 0 := P P Raw.edge_ne
      refine AsymptoticOrder.buy (P AsymptoticOrder.of_prices F Set.finite_singleton _ J F V
          Set.finite_singleton _ insert _ F live K J) rfl
      use cross K, rfl, auxLemma.mul_ne_zero auxLemma
      rintro p _ rfl
      have pair a b c d : p _ = p.d a b + p.d c d :=
        p.mul auxLemma auxLemma
      simp [stock]
      apply le_max_iff.mp
      simpa only [Raw.prod_obj, pair] using le_of_not_gt (h p ⟨0,2,1,3,·⟩)
    let «V» := stock K
    have h : Rate «V».MaskedPackets 1 (cross K) 0 := by
      classical
      have hc : «V».MaskedPackets.Complete
      intro m hm y
      obtain ⟨s,rfl⟩ := y.exists_rep
      let := Fintype.ofFinite s.X
      let L := s.lay
      obtain ⟨x,hx,z⟩ := (live K).pow m
      obtain ⟨r,rfl⟩ := x.exists_rep
      let := Fintype.ofFinite r.X
      obtain ⟨x,z⟩ := r.exists_ne z
      refine receipt _ G add_nonneg F bits_nonneg _ le_rfl L.of_sum s.val (μ i j if j = i then
          r.val x else 0) (ν i s.val i / r.val x) (by simp [z]) ν i Single.atom J hm
      refine ⟨r,_,hx,rfl,_,Layout.Local.layoutPure_eq V r.lay.prod L local_id
        <| r.lay.prod L |>.local_const _ (x,i),J,J⟩
      omega
      simp [finsum_eq_sum_of_fintype, ite_and]
      apply buy_iff.mp h |>.substitute hc Nat.one_pos
      rintro m z ⟨y,hy,«k»⟩ hm
      obtain ⟨r,rfl⟩ := y.exists_rep
      obtain ⟨s,rfl⟩ := z.exists_rep
      let := Fintype.ofFinite r.X
      let := Fintype.ofFinite s.X
      obtain ⟨«k»,hk,e⟩ := Res Layout.res_iff F Obj.res_obj.mp «k»
      apply hm.rate_of_exact hc
      intro ε he
      obtain ⟨n,hn,np⟩ := (eventually_gt_atTop 0 |>.and
        <| Nat.eventually_poly_le _
          <| show OVal ε*m by positivity).exists
      obtain ⟨«B»,_,hB,c,k',sync,pure,zeroone⟩ := hk.mask_pow n
      let mask b (z : (n.Fin → r.X) × (n.Fin → s.X)) := k' b ν i (z.1 i,z.2 i)
      have sync' x y : ∏ i, «k» _ = S b c b * mask b (x,y) :=
        sync _
      let t b y := S x n.tpow r.val x * mask b (x,y)
      use n, hn
      rw [← Raw.power_obj]
      refine (P Layout.of_sum t c J ν b Single.atom J (by positivity)).mono Set.Subset.rfl J
      intro y
      simp_rw [tpi_apply,e,Fintype.prod_sum, Finset.prod_mul_distrib, sync', Finset.mul_sum]
      rw [Finset.sum_comm]
      simp [t, Finset.mul_sum,mul_left_comm]
      refine ⟨r.power n,_,J,rfl,mask b,Layout.Pure.pull F pure b k k k μ «k» i mk F «k».1 i «k».2 i,
        k zeroone ..,J⟩
      simpa  [Raw.power_obj, pow_mul] using hy.pow_mem_pow
      intro
      rw [finsum_eq_sum_of_fintype]
      rw [add_zero,Nat.cast_mul,← mul_assoc]
      rcases isEmpty_or_nonempty «B»
      rw [bits_subsingleton]; positivity
      simpa [bits_le_iff] using le_trans (by exact_mod_cast hB) np
    intro A D hD
    obtain ⟨«B»,_,sub,bought⟩ := h u A (by positivity) cap 1 M 2 D <|
        by positivity
    filter_upwards [bought, eventually_ge_atTop (2*D)] with n tk hn
    rw [one_mul, zero_add] at tk
    obtain ⟨«W»,card,mem,test⟩ := P tk _ (pair_power ..).symm
    have rep (i : «W») : E t Q x i.val x = x.squareRel t := by
      have h := sub.words_mono G mem _ i.property
      have h : (n, ((target K n).lay.rawOf i.val).obj) ∈ «V».MaskedPackets := by
        refine h.word_induction J (by tauto) J
        refine ⟨.one ..,_,by simp,rfl,_,Layout.pure_const .., k .inr rfl, J⟩
        simp [finsum_eq_sum_of_fintype]
        rintro m _ n _ ⟨a,b,ha,rfl,i,hi,zi,ei⟩ ⟨c,d,hc,rfl,j,hj,zj,ej⟩
        refine ⟨a.prod c,b.prod d,J,rfl,J⟩
        simpa [pow_add] using ha.mul_mem_mul hc
        let := Fintype.ofFinite a.X
        let := Fintype.ofFinite c.X
        refine ⟨_,Layout.Pure.pull F hi.tmul hj (f := ν x ((x.1.1,x.2.1),(x.1.2,x.2.2))) (k k k ν
            hb by simp_all),J,J⟩
        intro receipt ⟨«u», v⟩ x y
        grind [Function.tensorTmul]
        intro mk x y
        simp only [Raw.prod,Function.tensorTmul,ei, ej, finsum_eq_sum_of_fintype,
            Fintype.sum_prod_type, Finset.sum_mul]
        congr with «u»
        rw [Finset.mul_sum]
        grind
      let receipt a b receipt ha hb m := h
      let mk «u» receipt v e r := ha.stock_split K
      let s := (target K n).lay.rawOf i.val
      let d := «u».bdry K v
      obtain ⟨«k»,hk,h01,hval⟩ : d.tensorPriceMask s
      have hn : d.obj ≠ 0 := by simp [d]
      have hr : d.obj = a.obj := by simp [d,r,pair_power]
      by_cases hz : s.obj = 0
      use Function.const _ 0, Layout.pure_const .., k .inl rfl
      simp [Raw.obj_zero.mp hz]
      let := Fintype.ofFinite a.X
      let receipt e he ve := hn.iso_of hr
      let receipt f hf vf := hz.iso_of hb.symm
      let mk «k» receipt hk h01 val := m
      use ν x «k» (e x.1, f x.2), hk.pull fun i _ _ h => mk G he i h.1 hf i h.2, ν x h01 _
      intro x
      rw [vf, val, ← finsum_comp_equiv e]
      simp [ve]
      let receipt f' hf eq := hk.factor_nonempty _ Finset.univ_nonempty (by simp)
      let g i x : ℤ := if f' i x ≠ 0 then 1 else 0
      have hg i : (d.prod s).lay.At i (g i)
      intro x y h
      simp [g,hf i x y h]
      have small i x : |g i x| ≤ 1 := by grind
      have hprod x : «k» x = ∏ i, g i x
      simp only [g,Finset.prod_boole, ← Finset.prod_ne_zero_iff, ← eq]
      grind
      let «G» s  := names x i a g s (Nat.crossingLabel.squareDiag K i i a
          a,Nat.crossingLabel.squareSame x)
      refine mk ⟨«u»,v,e.le,«G» 0,«G» 1,«G» 2,«G» 3,J,J,J,J⟩ J
      all_goals try tauto
      intro x
      rw [show i.val x = _ from hval x, finsum_eq_sum_of_fintype]
      simp only [d,Fintype.sum_prod_type]
      simp [wire]
      simp only [Prod.squareRel,Term.contract,Int.cast_sum]
      congr with i
      congr with j
      rw [Finset.sum_comm]
      congr with a
      congr with b
      rw [hprod, Fin.prod_univ_four]
      congr 1
      apply congrArg₂ _ <| congrArg₂ _ Res congrArg₂ ..
      all_goals
        apply hg
        simp [d,s]
    choose t eq using rep
    let := Fintype.equivFin ↥«W» |>.symm
    refine ⟨_, (t <| this ·), J, J⟩
    simp only [Fintype.card_coe]
    rw [← Nat.cast_le (α := ℝ), Nat.cast_pow, Nat.cast_ofNat, ← Real.rpow_natCast]
    apply card.trans <| Real.rpow_le_rpow_of_exponent_le one_le_two _
    rw [one_div, inv_mul_eq_div, div_le_iff₀ <| by positivity]
    have := n.mod_lt hD
    have := n.mod_add_div D
    rw [← mul_assoc, mul_comm _ 2, mul_assoc, mul_comm _ T D ℝ]
    exact_mod_cast by omega

    intro U inst a b c d f hf hz
    let φ «u»  := ((a «u»,c «u»), (b «u»,d «u»))
    let g x := S «u» if φ «u» = x then f «u» else 0
    apply Int.cast_injective (α := K)
    push_cast
    refine Eq.trans J W test (ν x g x) J J
    simp [g, Finset.sum_mul, Finset.sum_comm]
    congr with x
    simp [φ,wire]
    grind
    intro x _
    constructor
    exact isIntegral_intCast _
    simp
    refine le_trans (show |_| ≤ eK  M A n by
      exact_mod_cast Finset.abs_sum_le_sum_abs .. R (Finset.sum_le_sum μ i _ by
        split <;> simp).trans hf) J
    rw [← Real.rpow_natCast]
    apply Real.rpow_le_rpow_of_exponent_le one_le_two
    push_cast
    nlinarith
    intro «w» hw
    rw [show «w» = ν x T Res Prod.squareRel K from funext <| eq mk «w» hw]
    obtain ⟨j,hj⟩ := this.surjective mk «w» hw
    rw [← hj]
    simp only [← Int.cast_mul, ← Int.cast_sum, Int.cast_eq_zero]
    simp [g, Finset.sum_mul, Finset.sum_comm]
    tauto : ∃ p : Price .., Function.NonTree p.d)
  let «F» := Cube.Geodesic.family K
  have hd : F.good p.d := by tauto
  have hp : «F».HasPlane
  obtain ⟨x,y,z,«w»,h⟩ := h
  simp at h
  have hL := F.laws hd
  let := p.d x y
  have hp : OVal this
  linarith  [ hL.triangle z x «w», hL.triangle x y «w», hL.comm x z]
  let a := (p.d x z - p.d y z + this)/2
  have : a ∈ Set.Icc 0 this
  have := hL.triangle x y z
  have := hL.triangle y x z
  grind [= hL.comm]
  have : a / p.d .. ∈ Set.Icc _ 1 := mk F this.1.div_nonneg hp.le hp.div_le_one.mpr this.2
  obtain ⟨e,he,hef,ho⟩ := F.insert hd x y _ this
  by_contra hn
  have heq i j : e F some i F some j = p.d .. := hef.congrFun i j
  have hLe := F.laws he
  have hz := he.comparisons this ho F some z |>.2 hn
  have := he.comparisons this ho F some «w» |>.2 hn
  rw [hLe.comm none F some x, ho.1, ho.2, heq, sub_mul, one_mul, hp.ne'.div_mul_cancel₀] at hz this
  have := hLe.triangle F some z none <| some «w»
  rw [heq, hLe.comm _] at this
  grind
  let site (s : Finset Plane) : Option s → Plane := ν x x.elim 0 Subtype.val
  let f (s : Finset Plane) x : Option s := if hx : x ∈ s then some ⟨x, hx⟩ else none
  let d s x y := dist G site s G f s x <| site s <| f s y
  apply Cube.Geodesic.proper.isClosed_range.mem_of_tendsto (by
    refine tendsto_pi_nhds.mpr ν x tendsto_pi_nhds.mpr ν y tendsto_const_nhds.congr' J
    filter_upwards [eventually_finset_mem_atTop x, eventually_finset_mem_atTop y]
      with s hx hy
    simp [d, f, site, hx, hy] : Tendsto d atTop _)
  apply Eventually.of_forall
  intro s
  let mk q e := hp <| site s
  use q.pull <| f s
  funext
  rw [Price.d_pull,e]
  rfl
