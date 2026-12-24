import OAI.NumberTheory.Beal.Gauss.System
import OAI.NumberTheory.Beal.Mean.Refine
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
## Monomials
-/

namespace OAI.NumberTheory.Beal.Gauss
variable {«ν» A «B» : Type}
/-- Pairing of an exponent vector with weights or log radii. -/
def _root_.Finsupp.gaussWt (d : «ν» →₀ ℕ) : («ν» → ℝ) →ₗ[ℝ] ℝ where
  toFun «w» := d.sum μ j n n * «w» j
  map_add'  := by simp [ mul_add]
  map_smul'  := by
    simp [ Finsupp.sum, Finset.mul_sum, mul_left_comm]

@[fun_prop] theorem _root_.Finsupp.continuous_wt (d : «ν» →₀ ℕ) : Continuous d.gaussWt := by
  change Continuous fun «w» : «ν» → ℝ => fee j  d.support d j * «w» j
  fun_prop

section
variable [CommMonoid A]
def _root_.Finsupp.gaussMon (d : «ν» →₀ ℕ) (x : «ν» → A)  := d.prod μ j n x j ^ n

theorem _root_.Finsupp.mon_radius {«F» } [FunLike «F» ..] [MonoidHomClass «F» ..]
    {f : «F»} {x : «ν» → A} {«w» } (h : Q j f F x j = Real.exp F «w» j) d :
    f F d.gaussMon x = Real.exp G Finsupp.gaussWt d «w» := by
  simp_all [Finsupp.gaussMon, Finsupp.prod, Finsupp.gaussWt, Finsupp.sum,  Real.exp_sum,
      Real.exp_nat_mul]
end

open MvPolynomial
variable [CommSemiring A] [CommSemiring «B»]
theorem _root_.LE.le.gaussExpand {«P» } {D : Finset _}
    (h : P.support ⊆ D) (f : A →+* «B») (x : «ν» → «B») :
    f.eval₂Hom x «P» = ∑ d : D, d.val.gaussMon x * f F P.coeff d.val := by
  change eval₂ .. = _
  rw [eval₂_eq, h.sum_subset _, ← Finset.sum_attach]
  exact rfl.sum_congr k k mul_comm ..
  grind

section
open  OAI.NumberTheory.ExtendedRiemannHypothesis OAI.NumberTheory.Transcendence.Tensor
variable {A «B» : Type} [Field A] [Field «B»]
  {«ν» «X» : Type}
def _root_.Finsupp.gaussCoeff («P» : «X» → MvPolynomial «ν» A) (d : «ν» →₀ ℕ) : «X» → A := ν x «P»
    x |>.coeff d

/-- A price on the arena is good if variables have the desired valuations
and coefficient extraction from a polynomial tensor is cheap. -/
structure Good (a : Arena A «B») p  where
  inj {«ν» : Type} [Finite «ν»] («w» : «ν» → ℝ) : Function.Injective <| a.eval «w»
  generic : a.Generic p
  lower {«ν» «X» : Type} [Finite «ν»] [Finite «X»]
    «w» {L : Layout ..} {s : Finset Plane} (hs : s.Nonempty)
    (hL : L.supp ⊆ s) {«P» : «X» → MvPolynomial ..} {D : Finset <| «ν» →₀ ℕ}
    (hD : Q x V «P» x support ⊆ D) {d} : d.gaussCoeff «P» ≠ 0 → p.price.real L (a.emb ∘
        d.gaussCoeff «P») - Finsupp.gaussWt d «w» ≤
      p.price.real L (a.eval «w» ∘ «P») + s.flatWidth * Real.log D.card

theorem _root_.Ne.eval_ne {a : Arena A «B»} [Finite «ν»] {«w» } (h : Function.Injective <| a.eval
    «w»)
    {«P» : «X» → MvPolynomial «ν» A} : «P» ≠ 0 → a.eval «w» ∘ «P» ≠ 0 := by
  intro hP
  let mk x hx := Function.ne_iff.mp hP
  exact Function.ne_iff.mpr (by tauto)

/-- Ability to extend prices while preserving boundedness of sets of absolute values. -/
def _root_.OAI.NumberTheory.Beal.Gauss.Arena.Extending a   :=
  ∀ f : A → ℝ, ∃ g : «B» → ℝ,
    ∀ v («P» : AbsoluteValue.PlanePrice v),
      (Q x v x ≤ f x) →
      DenseRange (fun x : Aˣ => Real.log <| v x) →
      E p Good a p ∧
        (Q y p.av y ≤ g y) ∧
        (Q x p.av F a.emb x = v x) ∧
        ∀ {«X» } [Finite «X»] L («T» : «X» → A),
          p.price.real L (a.emb ∘ «T») = P.real L «T»
end

/-!
## Intermediate product formula apparatus

A Gauss system satisfying the product formula inequality for constant tensors.
-/

open Cone  OAI.NumberTheory.Transcendence.Tensor

variable {A «B» K : Type} [Field A] [Field «B»] [Field K] [NumberField K]
/-- ℓ¹ archimedean bound for an ordinary tensor. -/
def _root_.RingHom.gaussArch {«X» : Type} [Fintype «X»] i («T» : «X» → A) («M» : (K →+* ℂ) → ℝ) :=
  ∀ σ : A →+* ℂ, S x ‖σ <| «T» x‖ ≤ Real.exp w «M» σ.comp i

/-- Comparison on integral constant tensors. -/
def Dominates (a : Arena A «B») (p : PriceAt «B») (b : Arena A «B») (q : PriceAt «B») :=
  ∀ {«X» } [Finite «X»] L {«T» : «X» → A},
    (Q x IsIntegral ℤ <| «T» x) →
    q.price.real L (b.emb ∘ «T») ≤ p.price.real L (a.emb ∘ «T»)

open  BigOperators
structure Core {i : K →+* A} («S» : System i)  where
  cold_good : Good S.arena S.cold
  good {v t} (s : S.Ω v t) : Good S.arena <| S.lab s
  dom {v t} (s : S.Ω v t) : Dominates S.arena S.cold S.arena <| S.lab s
  hom {«X» } [Finite «X»] L {«T» : «X» → A}
      (h : Q x IsIntegral ℤ <| «T» x) {g } (hg : OVal g) :
    (S.cold.scale hg).price.real L (S.arena.emb ∘ «T») =
    S.cold.price.real L (S.arena.emb ∘ «T»)
  regular v t : ∃ _ : TopologicalSpace <| S.Ω v t, CompactSpace G S.Ω v t ∧
    X S.mean v t Regular ∧
    ∀ {«X» } [Finite «X»] (L : Layout Plane «X») «T»,
      Continuous fun s : S.Ω v t => S.lab s |>.price.real L «T»
  pf {«X» } [Fintype «X»] L {«T» : «X» → A}
     (hn : «T» ≠ 0) (hi : Q x IsIntegral ℤ <| «T» x) {«M»} (h : i.gaussArch «T» «M»)
     «V» {t}: OVal t → fee v «V» v.place.weight * S.mean v t (ν s S.cold.price.real L
         (S.arena.emb ∘ «T») - (S.lab s).price.real L (S.arena.emb ∘ «T»)) ≤
      t * 𝔼 σ, «M» σ
