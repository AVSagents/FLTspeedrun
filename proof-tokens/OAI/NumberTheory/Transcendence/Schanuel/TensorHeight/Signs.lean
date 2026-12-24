import OAI.NumberTheory.Transcendence.Tensor.Price.Sums
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Transcendence.Schanuel.TensorHeight
open Tensor
variable {«S» «X» Y : Type} [Fintype «X»] [Fintype Y]
/-- Span the constant-one tensor by `n` pure integral tensors,
each contracting on a given stack. -/
def SignExpansion (L : Layout «S» «X») n   :=
  ∀ (I : Type) [Fintype I] (f : I → «X» → ℂ),
    ∃ c : n.Fin → ℤ, ∃ d : Fin n → «X» → ℤ,
      (Q x S j c j * d j x = 1) ∧
      Q j L.Pure F d j ∧
        S i ‖ S x d j x * f i x‖ ^ 2 ≤ S i S x ‖f i x‖ ^ 2

variable {I : Type} [Fintype I]

theorem _root_.Nat.tintMask [DecidableEq «X»] (f : I → «X» → ℂ)
    n (s : Finset «X») : s.card < eK n → ∃ c : n.Fin → ℤ, ∃ d : n.Fin → «X» → ℤ,
      (Q x S j c j * d j x = if x ∈ s then 1 else 0) ∧
      Q j S i ‖ S x d j x * f i x‖ ^ 2 ≤ S i S x ‖f i x‖ ^ 2 := by
  have auxLemma s :
    ∃ σ : «X» → ℤ, (Q x σ x = 1 ∨ σ x = -1) ∧
      S i ‖fee x  s σ x * f i x‖ ^ 2 ≤ S i fee x  s ‖f i x‖ ^ 2
  induction s using Finset.induction_on
  use 1
  simp
  rename_i x s hx ih
  obtain ⟨σ, hσ, h⟩ := ih
  let z i := fee y  s σ y * f i y
  obtain ⟨e, he, h'⟩ : ∃ e : ℤ, (e = 1 ∨ e = -1) ∧
      S i ‖z i + e * f i x‖ ^ 2 ≤ S i ‖z i‖ ^ 2 + S i ‖f i x‖ ^ 2
  by_contra! bad
  have p := by tauto
  have := bad _ <| Or.inr rfl
  simp  [← sub_eq_add_neg] at p this
  have := rfl.sum_congr (s₁ := Finset.univ) μ i _ parallelogram_law_with_norm ℂ F z i <| f i x
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_add_distrib] at this
  linarith
  use ν y if y = x then e else σ y
  constructor
  grind
  simp only [hx.sum_insert,  Finset.sum_add_distrib]
  have eq i : fee y  s (if y = x then e else σ y) * f .. = z i :=
    rfl.sum_congr μ y hy by rw [ite_eq_right <| by grind]
  simp_rw [eq]
  grind
  intro hs
  induction n generalizing s
  simp_all
  rename_i n ih
  let receipt σ hσ h := auxLemma s
  let d₀ x := if x ∈ s then σ x else 0
  obtain ⟨e,t,ht,ht'⟩: ∃ (e: ℤ) (t: Finset «X»),t.card < eK n ∧ Q x e * d₀ x + 2 *
      (if x ∈ t then 1 else 0) = if x ∈ s then 1 else 0
  have := Finset.card_filter_add_card_filter_not (s := s) (σ · = 1)
  by_cases b : V s.filter (σ · = 1) card < eK n
  refine ⟨-1, _, b, ν x J⟩
  grind
  use 1, s.filter (¬ σ · = 1)
  grind
  let mk c receipt d hc hd := ih t ht
  use Fin.cons e (2 * c ·), Fin.cons d₀ d
  constructor
  intro
  rw [Fin.sum_univ_succ]
  simpa [mul_assoc, ← Finset.mul_sum, hc] using ht' _
  intro j
  refine j.cases J ν j by tauto
  simpa [d₀] using
    h.trans <| Finset.sum_le_sum μ i _ by simp [Finset.sum_le_sum_of_subset_of_nonneg]

variable {L : Layout «S» «X»} {«M» : Layout «S» Y}
/-- Sequential tinting. -/
theorem SignExpansion.prod {a b} : SignExpansion L a → SignExpansion «M» b → SignExpansion
    F L.prod «M» M b a :=
  by
  intro h «k» I _ f
  let mk c receipt d hc hd := «k» (I × «X») μ z y f z.1 (z.2, y)
  let g j i x := S y d j y * f i (x, y)
  choose «u» v hu hv using ν j h I _
  let «C» (p : b.Fin × a.Fin) := c p.1 * «u» p.1 p.2
  let D (p : b.Fin × a.Fin) := Function.tensorTmul G v p.1 p.2 <| d p.1
  let := finProdFinEquiv (m := b) (n := a)
  use («C» <| this.symm ·), (D <| this.symm ·)
  constructor
  intro mk x y
  rw [← this.sum_comp, Fintype.sum_prod_type]
  have row m n : «C» (m, n) * D (m, n) (x, y) = c m * d .. * («u» .. * v ..)
  unfold  D Function.tensorTmul
  ring
  simpa  [row, ← Finset.mul_sum, hu, mul_one] using hc y
  rintro j
  obtain ⟨⟨m,n⟩, rfl⟩ := this.surjective j
  simp
  use hv .. |>.1 |>.tmul F hd m
  simp only [Fintype.sum_prod_type, D, Function.tensorTmul, Int.cast_mul, mul_assoc, ←
      Finset.mul_sum]
  apply (hv ..).2.trans
  simpa only [Fintype.sum_prod_type] using hd m |>.2

theorem SignExpansion.pull {b} («k» : SignExpansion «M» b) (e : «X» ≃ Y) : L.Local «M» e →
    SignExpansion L b :=
  by
  intro he I _ f
  let mk c receipt d hc hd := «k» I μ i y f i <| e.symm y
  use c, μ j x d j <| e x, ν x hc _, ν j mk F (hd j).1.pull he J
  simpa [← e.sum_comp] using hd j |>.2

theorem tint_subsingleton [Subsingleton «X»] : SignExpansion L 1 := by
  intro I _ f
  refine ⟨1, 1, by simp, ν j mk F L.pure_const _ J⟩
  rcases isEmpty_or_nonempty «X»
  simp
  let : Unique «X» := mk F .«mk» Classical.ofNonempty k Subsingleton.elim ..
  simp

theorem tint_pi {A : I → Type} [Fintype.Each A] [DecidableEq I]
    (D : Q i Layout «S» <| A i) {b} (h : Q i SignExpansion F D i b) :
    SignExpansion F Layout.pi D <| b ^ Fintype.card I := by
  generalize hn : Fintype.card I = n
  induction n generalizing I
  have := Fintype.card_eq_zero_iff.mp hn
  simp_all [ tint_subsingleton]
  rename_i n ih _ _ _
  obtain ⟨i⟩ := Fintype.card_pos_iff.mp <| show OVal Fintype.card I by omega
  apply V V h i prod W ih _ (by tauto) (by simp [ hn]) pull Res Equiv.piSplitAt
  tauto

variable {K} [Field K] [Fintype «S»]
/-- Decompose the power of a pure tensor into polynomially many pure
indicator tensors. -/
theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Layout.Pure.mask_pow {m } (hm : L.Pure m) n :
    ∃ («B» : Type) (_ : Fintype «B»), Fintype.card «B» ≤ u n ^ Fintype.card «X» ∧
    ∃ c : «B» → K, ∃ mask : «B» → _ → ℤ,
      (Q z n.tpow m z = S i c i * mask i z) ∧
      (Q i L.pow n |>.Pure <| mask i) ∧
      Q i Q z mask i z = 0 ∨ mask i z = 1 := by
  classical
  let mk r receipt f hf h := hm.factor Finset.univ <| by simp
  let g (z : n.Fin → «X») s := ∏ j, f s F z j
  have hpow z : Nat.tpow m n z = r ^ n * ∏ s, g z s
  rw [Nat.tpow, tpi_apply]
  simp [h, Finset.prod_mul_distrib, g]
  exact .inl Res Finset.prod_comm
  -- Mask out each possible tuple `g z`. These are determined by histograms
  -- (as in Tensor/Dual/Symmetric).
  let hit z : Set.range g := receipt _ z rfl
  let mask i z : ℤ := if i = hit z then 1 else 0
  refine ⟨Set.range g, inferInstance, J, ν i r ^ n * ∏ s, i.val s, mask, ν z J,
    ν i J, by grind⟩
  choose p hp using fun i : Set.range g => i.property
  simpa using Fintype.card_le_of_injective _ (by
    intro i j e
    let mk σ hσ := e.perm_of_wordType_eq
    apply Subtype.ext
    rw [← hp, ← hp]
    funext
    apply σ.prod_equiv
    grind : Function.Injective (Function.wordType <| p ·))
  rw [Finset.sum_eq_single_of_mem F hit z F Finset.mem_univ _
    names i _ hi by simp [mask, hi]]
  grind
  let gate s z : ℤ := if i.val s = g z s then 1 else 0
  refine ⟨Finset.univ, 1, gate, J, ν z J⟩
  intro s x y e
  have : g .. = g .. := rfl.prod_congr μ j _ hf s _ _ <| e j
  grind
  simp  [gate, Fintype.prod_boole, one_mul]
  exact rfl.if_congr F Subtype.ext_iff.trans funext_iff rfl

variable [Nonempty «X»]

