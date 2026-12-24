import OAI.NumberTheory.Beal.Cone.Costs
import OAI.NumberTheory.Beal.Gauss.Trial
-- From OAI/NumberTheory/Beal/Gauss/Zoom.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/Gauss/Mirror.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-! Calm comparison consequences for integral trials. -/
noncomputable section
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
## Existence of a simultaneous zoom

An abstract refinement lemma applied to all laws (thermal and cold-simulating)
simultaneously, over an iterated-limit filter.
-/
namespace OAI.NumberTheory.Beal.Gauss
open OAI.NumberTheory.Transcendence.Arith Filter

theorem _root_.OAI.NumberTheory.Beal.Gauss.System.exists_zoom {K A } [Field K] [NumberField K]
    [Field A]
    {i : K →+* A} («S» : System i) : Nonempty <| Zoom «S» := by
  let «F» : Filter <| ℕ × ℕ := atTop.curry atTop
  have : F.NeBot := Mean.curry_neBot ..
  let b (x : ℕ × ℕ) := u x.1
  let t (m : ℕ)  := 1 / T u m ℝ
  have tp m : OVal t m
  positivity
  have tt : Tendsto t .. := tendsto_one_div_add_atTop_nhds_zero_nat
  let r (o : Option ℝ) x := o.elim F t x.2 (· / b x)
  obtain ⟨«R»⟩:= Filter.exists_refinement «F» fun (p: FinPlace K × Option ℝ) x => S.mean p.1
      <| r p.2 x
  let z v := Classical.choice V R.mean (v, none) nonempty
  refine ⟨R.I,
      R.U,
      _,
      k Nat.succ_pos _,
      V V tendsto_add_atTop_nat 1 comp F tendsto_fst.mono_left curry_le_prod comp R.tendsto,
      _,
      k tp _,
      (by
        intro s hs
        apply mem_curry_iff.mpr
        apply Eventually.of_forall
        intro n
        have := tt.const_mul ↑ u n
        rw [mul_zero] at this
        tauto : Tendsto (ν x b x * t x.2) ..).comp R.tendsto,
      (R.pr <| z ·),
      J,
      _,
      _,
      _,
      fun {v κ} f hb hn {g} => R.fatou (p := (v,some κ)) f hb hn g⟩
  intro v f hb hn this
  apply R.calm F z v _ (by grind) ν x hn _ F Nat.succ_pos _ _
    <| tp _
  intro s hs
  exact mem_curry_iff.mpr F Eventually.of_forall ν n X this _ n.succ_pos comp
      (tendsto_nhdsWithin_iff.mpr mk tt Eventually.of_forall tp) hs
open Cone BigOperators
section

variable {K A «B»} [Field K] [NumberField K] [Field A] [Field «B»] {i : K →+* A}
  {«ν» «X»} [Finite «ν»] [Finite «X»]
namespace Trial
variable («T» : Trial A «ν» «X») (a) (p : PriceAt «B») («w»)
def body  := p.lab.bodyView T.tap + S s (T.leg a p «w» s).atSite F T.site s

theorem body_sep : T.body a p «w» |>.Sep :=
  (ExtendedRiemannHypothesis.View.Separates.sep_view  k k P T.sep).add_right _
def price  := T.body a p «w» |>.cost T.env
end Trial
namespace System
variable («S» : System i) («T» : Trial A «ν» «X»)
def coldPrice «w» := T.price S.arena S.cold «w»

def loss «w» {v t} (s : S.Ω v t) :=
  S.coldPrice «T» «w» - T.price S.arena F S.lab s «w»

structure Valid («S» : System i)  where
  hom {«ν» «X» : Type} [Finite «ν»] [Finite «X»] [Nonempty «X»]
      («T»: Trial A «ν» «X») «w» {g}: OVal g → S.coldPrice F T.scale g (g • «w») = g
          * S.coldPrice «T» «w»
  nonneg {«ν» «X» : Type} [Finite «ν»] [Finite «X»] [Nonempty «X»]
      («T» : Trial A «ν» «X») «w» {v t} (ht : OVal t) (s : S.Ω v t) :
    Z S.loss «T» «w» s
  bdd {«ν» «X» : Type} [Finite «ν»] [Finite «X»] [Nonempty «X»]
      («T» : Trial A «ν» «X») «w» v {t} : OVal t → Mean.Bdd (S.loss «T» «w» : S.Ω v t → ℝ)
  bound {«ν» «X» : Type} [Finite «ν»] [Finite «X»] [Nonempty «X»] («T» : Trial A «ν» «X») v :
    E «C» Q «w» Q t OVal t → S.mean v t G S.loss «T» «w» ≤ t * «C»
  pf {«ν» «X» : Type} [Finite «ν»] [Fintype «X»] [Nonempty «X»]
      («T» : Trial A «ν» «X») «w» «V» {t} (ht : OVal t)
      «M» (w₁ w₂ : (K →+* ℂ) → «ν» → ℝ) q (hq : Z q)
      {«J» } [Fintype «J»] [Nonempty «J»] (sign : «J» → «ν» → Bool)
      : T.Arch i
        (μ σ j (w₁ σ j - «w» j + q * (w₂ σ j - «w» j)) / t) «M» sign → ∑ v ∈ «V», v.place.weight
            * S.mean v t G S.loss «T» «w» ≤
      𝔼 σ,B B M t B F «M» σ T.dim (S.coldPrice «T» F w₁ σ - S.coldPrice «T» «w») M q
          (S.coldPrice «T» F w₂ σ - S.coldPrice «T» «w»)
end System

def Existence  :=
  ∀ {K A } [Field K] [NumberField K]
    [Field A] [CharZero A] [IsAlgClosed A] [Algebra.IsAlgebraic ℚ A] (i : K →+* A),
    ∃ «S» : System i, S.Valid
end
section
open Topology

variable {K A} [Field K] [NumberField K] [Field A] {i : K →+* A}
  {«S» : System i}
namespace System.Valid
variable {«ν» «X»} [Finite «ν»] [Finite «X»] [Nonempty «X»]
  (h : S.Valid)
include h

end System.Valid
namespace Zoom
variable («Q» : Zoom «S»)

theorem loss_cold (h : S.Valid) v
    {«ν» «X» : ℕ → Type} [Finite.Each «ν»] [Finite.Each «X»] [Nonempty.Each «X»]
    («T» : Q n Trial A _ <| «X» n) («w» : Q n «ν» n → ℝ) :
    Tendsto (ν j S.loss F «T» _ w «w» Q.b j <| Q.cold v j) Q.U <| 𝓝 0 := by
  refine Q.calm_cold (μ n _ S.loss F «T» n <| «w» n) (k k k P h.bdd _) (k k k P h.nonneg) μ n _ J
  obtain ⟨c,hc⟩ := h.bound F «T» n v
  obtain ⟨ht,hpos⟩ := tendsto_nhdsWithin_iff.mp (tendsto_id : Tendsto id (𝓝[>] T 0 ℝ) _)
  have := ht.mul_const c
  simp at this
  apply tendsto_const_nhds.tendsto_of_tendsto_of_tendsto_of_le_of_le' this
  refine hpos.mono μ d hd J
  exact S.mean .. |>.nonneg (h.bdd _ _ _ hd) <| h.nonneg _ _ hd
  exact hpos.mono ν d P hc
end Zoom
end
/-!
## Scaling trials
-/
section
open OAI.NumberTheory.ExtendedRiemannHypothesis

variable {A «B» «ν» «X»} [Field A] [Field «B»]

/-- Two bodies can use the same generating family before re-placement. -/
def MatchBody {p q : PriceAt «B»} (b : Body p.lab «X») (c : Body q.lab «X»)  :=
  ∃ t : Fam «B» «X», b.Gen t ∧ c.Gen t
namespace MatchBody
variable {p q : PriceAt «B»}

variable [Finite «X»]

variable {g : ℝ} {hg : OVal g}

end MatchBody
variable [Costs] [Finite «X»] [Nonempty «X»]

theorem Trial.price_scale [Finite «ν»] («T» : Trial A «ν» «X») a (p : PriceAt «B») «w»
    {g } (hg : OVal g) :
    T.price F a.scale g F p.scale hg «w» = g⁻¹ * V T.scale g price a p (g • «w») := by
  rw [Trial.price, Trial.price]
  let b := T.body F a.scale g F p.scale hg «w»
  let c := T.body a p <| g • «w»
  have : c.map (g • ·) = (T.scale g).body a p (g • «w»)
  simp [c, body, scale, Leg.map_atSite]; rfl
  rw [← this]
  change b.cost T.env = g⁻¹ * V c.map _ cost T.env
  generalize T.env = «E»
  obtain ⟨«R»,rfl⟩ := E.rows_exists
  apply tendsto_nhds_unique F «R».costsTendsto_cost (T.body_sep ..)
  apply V V V «R».costsTendsto_cost F (T.body_sep ..).map _ comp F tendsto_id.const_mul_atTop hg
      const_mul _
      congr
  intro r
  have h' : MatchBody Res b.backed <| c.backed «R» r :=
    ⟨_, Body.Gen.add (Body.Gen.add Res Body.view_gen <| Body.gen_sum ν s T.gen_leg .. |>.atSite _)
        Res Body.view_gen,
    Body.Gen.add (Body.Gen.add Res Body.view_gen <| Body.gen_sum ν s T.gen_leg .. |>.atSite _) Res
        Body.view_gen⟩
  have : V R.backs r map (g • ·) = R.backs M g r
  ext
  simp [Rows.backs, View.map]
  grind [smul_smul]
  rw [(by
    obtain ⟨t,h',«k»⟩ := h'
    rw [Costs.ord_eq h', Costs.ord_eq <| k.map _]
    exact PriceAt.scale_real .. : X b.backed «R» r ord = g⁻¹ * (c.backed .. |>.map _).ord)]
  simp  [Body.backed, this]
  grind
end

/-!
## A lower bound by reflection

Slide the tap view to its reflection; the midpoint cost is zero.
Used for boundedness in empirical product formula.
-/
open Body OAI.NumberTheory.ExtendedRiemannHypothesis
variable {«X»} [Finite «X»]

variable {A «B» «ν»} [Field A] [Field «B»] [Finite «ν»] [Costs] [Nonempty «X»]
  («T» : Trial A «ν» «X») (a) (p : PriceAt «B») («w»)

