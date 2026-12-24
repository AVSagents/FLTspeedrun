import OAI.M226
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# TensorPrice: stretching sites, price extension.

We can insert sites and bound the extended price by the
average cost for two ways of moving the sites back.
-/
namespace OAI.NumberTheory.Transcendence.Schanuel.TensorPrice
open Tensor
open
  Pointwise
variable {K «S» S' I : Type} [Field K]

section
variable [Fintype I] [Nonempty I] (p : Price K «S»)
  (i) (f : I → S' → «S») (hf : Q j Function.LeftInverse F f j i)
  (t : I → ℝ) (ht : Q j Z t j) (hone : S j t j = 1)

include hf ht hone

lemma _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.stretch_finite [Finite S'] :
    ∃ q : Price .., q.pull i = p ∧
      Q x q x ≤ S j t j * p G Function.objMap F f j x := by
  let r x := S j t j * p G Function.objMap F f j x
  let L m b := E A i.menuMap A = m ∧ p.pay A = b
  let U (m : Menu ..) b := Local x m r x ≤ b
  have up {x} h : U G Not.menuSingle x h <| r x
  intro
  simp_all
  let mk v receipt hv he hb:= Menu.compatible.extend coin_unit F up coin_ne T ⟨receipt 1 F map_one _
      p.pay_one,
      by
        rintro _ _ ⟨A,rfl,rfl⟩ _ ⟨x,hx,rfl⟩
        simpa  [r,Function.objMap_map,ν j (hf j).id,Obj.map_id,←
            Finset.sum_mul,hone] using p.le_pay hx,
      by
        rintro _ _ _ _ ⟨A,rfl,rfl⟩ ⟨«B»,rfl,rfl⟩
        exact receipt _ (by simp) p.pay_mul ..,
      by
        rintro m n a b ha hb _ ⟨x,hx,y,hy,rfl⟩
        apply le_trans _ <| add_le_add G ha x hx <| hb y hy
        rw [← Finset.sum_add_distrib]
        refine Finset.sum_le_sum μ j _ J
        simpa  [map_mul, mul_add] using mul_le_mul_of_nonneg_left Res p.mul_le <| ht j,
      by
        rintro _ _ _ _ ha hb x (h|h)
        exact le_max_of_le_left <| ha x h
        exact le_max_of_le_right <| hb x h⟩ G Tropical.Constraints L U <| by
    rintro _ Y _ b ⟨A,rfl,rfl⟩
    have auxLemma (c : I → ℝ) : E j c j ≤ S l t l * c l
    let mk j hj := Finite.exists_min c
    use j
    simpa [← Finset.sum_mul,hone] using Finset.sum_le_sum (s := Finset.univ) μ l _
        mul_le_mul_of_nonneg_left (hj l) (ht l)
    intro hb h
    unfold U r at hb
    let «W» := Finset.univ.sup' Finset.univ_nonempty ν j Function.menuMap F f j Y
    have mem j y (hy : y ∈ Y) : Function.objMap F f j y ∈ «W» :=
      (Finset.le_sup' _ (Finset.mem_univ j) : _ ≤ «W») ⟨y,hy,rfl⟩
    let «M» := p.pay «W»
    apply Tropical.le_of_amortized «M»
    intro «k» hk
    -- Z = cheap k-bundles
    rw [← p.pay_pow]
    let «Z» := {x | x ∈ «W»^«k» ∧ p x ≤ «k»*b+«M»}
    suffices H : Menu.R _ ⟨«Z», «W»^«k» |>.finite.subset
      μ _ hx hx.1, by
        let receipt y hy z := Y.live
        obtain ⟨j,hj⟩ := auxLemma _
        refine receipt _ ⟨(mem j y hy).pow_mem_pow (n := «k»),J⟩ by simp_all
        simp
        exact mul_le_mul_of_nonneg_left F hj.trans (by simp_all) (by
            positivity) R le_add_of_nonneg_right F p.pay_nonneg _⟩ from
      p.pay_tx H R p.pay_le.mpr μ _ hx hx.2
    have g (m : ℕ) y (hy : y ∈ ((Y : Set _)^«k»)^m) : E j Function.objMap F f j y ∈ «Z»^m := by
      rw [← pow_mul] at hy
      obtain ⟨«w»,hw,rfl⟩ := Set.mem_pow_iff_prod.mp hy
      obtain ⟨j,hj⟩ := auxLemma ν j S l p G Function.objMap _ F «w» l
      simp_rw [Finset.mul_sum] at hj
      -- transpose averages, infer one cheap retraction for this word
      rw [Finset.sum_comm] at hj
      let := (Function.objMap F f j <| «w» ·)
      let cost l := p (this l)
      have hw' l : cost l ∈ Set.Icc 0 «M» := mk F p.nonneg _ p.le_pay <| by tauto
      have h := hj.trans <| Finset.sum_le_sum (g := ν _ b) μ l _ hb _ F hw l
      simp at h
      obtain _|«k» := «k»
      omega
      let e := Equiv.prodComm m.Fin (Fin u «k») |>.trans w finProdFinEquiv.trans Tuple.sort cost
      have he i : S l cost F e (i,l) ≤ (u «k» : ℕ)*b + «M» := by
        have dif i' : S j cost F e (i,j) ≤ S j cost F e (i',j) + «M»
        rw [Fin.sum_univ_castSucc, Fin.sum_univ_succ _]
        apply add_le_add w (Finset.sum_le_sum μ j _ J).trans le_add_of_nonneg_left (by grind)
        grind
        apply Tuple.monotone_sort cost
        change i.val + m*j.val ≤ i'.val + m*u j.val
        grind
        rw [← mul_le_mul_iff_right₀ F Nat.cast_pos.mpr i.isLt.zero_lt_of_lt]
        have := Finset.sum_le_sum (s := Finset.univ) μ i' _ dif i'
        simp [Finset.sum_add_distrib, Fintype.sum_prod_type _ |>.symm.trans <| e.sum_comp _] at this
        grind
      -- split into cheap k-bundles
      use j, Set.mem_pow_iff_prod.mpr ⟨_, ν «u» mk F Set.mem_pow_iff_prod.mpr (by tauto)
          p.prod_le .. R he «u»,J⟩
      rw [map_prod]
      exact Fintype.prod_prod_type _ |>.symm.trans <| e.prod_comp _
    have h := h.pow «k»
    erw [← Set.image_pow] at h
    intro «T» _ _ r m x hx s z hr
    let d : «T» → I → «T» := μ a _ a
    let ev j (a : I → «T») := a j
    have hed j : Function.LeftInverse F ev j d := k rfl
    let b  := μ s j r <| f j s
    have := hr.map d
    simp at this
    intro c ε he
    obtain ⟨A,hf,ha,t⟩ := h _ b m _ (by
      rw [← Set.image_pow] at hx
      simp only [← Set.image_pow]
      obtain ⟨x,hx,rfl⟩ := hx
      refine ⟨_, receipt x hx rfl,J⟩
      rw [Function.objMap_map,Function.objMap_map,
        show b ∘ i = d ∘ r from by grind]) _ _ this c ε he
    use A.pre d, hf.finite_pre (hed Classical.ofNonempty), J
    filter_upwards [t] with n tn
    rw [← map_pow] at tn
    exact tn.word_unmap (hed Classical.ofNonempty)
    intro _ hx
    let receipt «w» hw «k» := ha hx
    rw [mul_pow, Set.singleton_pow, ← pow_mul, ← Set.image_pow] at hw
    obtain ⟨_,rfl,_,⟨y,hy,rfl⟩,rfl⟩ := hw
    obtain ⟨j,hj⟩ := P g hy
    have := k.map F ev j
    simp [Function.objMap_map,(hed j).id,Obj.map_id] at this
    rw [show ev j ∘ b = r ∘ f j from rfl, ← Function.objMap_map] at this
    refine receipt _ J this
    rw [mul_pow,Set.singleton_pow, ← pow_mul, ← Set.image_pow]
    exact Set.mul_mem_mul rfl receipt _ hj rfl
  obtain ⟨q,rfl⟩ := hv.of_tropical
  use q
  constructor
  ext x
  by_cases h : x = 0
  simp_all
  simpa using q.pay_pull i (h.menuSingle x) R P he receipt _ rfl rfl
  intro this
  by_cases z : this = 0
  simp_all
  rw [← q.pay_single z]
  grind
end

