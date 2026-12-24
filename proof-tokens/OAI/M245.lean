import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Envelope.Close
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.HeightProfile
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Sampling
import OAI.NumberTheory.Transcendence.Arith.Place.RelativeLemmas
import OAI.NumberTheory.Transcendence.Schanuel.Cube.Amplification
import OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Square
-- From OAI/NumberTheory/ExtendedRiemannHypothesis/Price/Descent.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Global price, conditionally on the AH input

This is the ultralimit step of r:input. Choose price data over
successively larger number fields. Index stages by finite sets of
elements of the algebraic extension and adjoin them to ℚ. Each number
field already embeds as soon as its primitive element is included.

At each sufficiently large stage, test a fixed tensor over a fixed
number field, and choose samples for places **above** that field by
the finite descent theorem. Their valuations on the algebraic
closure, pointwise, make sense eventually and even stabilize along
the ultrafilter (only finitely many possible values for each field
element). This lets us get samples in the limit valued on all of the
algebraic closure. We get the inequality by just passing to the
limit, all sums being finite.

`Price.LocalProductFormula.global` is the resulting existence theorem.
-/
-- From OAI/NumberTheory/ExtendedRiemannHypothesis/Price/Global.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
/-!
## Finite descent of the product formula property

If the product formula holds over a number field, then we can also test it on tensors
over any subfield at finite places *downstairs*: we get thermal samples
on the original field extending each base place and satisfying the
estimate with the weights for the subfield.

This is the descent step of r:input. Weight compatibility and
normalizations are from the Place library. The archimedean term is
exactly invariant (also for real places becoming complex). For finite
places we keep, on each fiber, the sample with largest price for the
test tensor.
-/
namespace OAI.NumberTheory.ExtendedRiemannHypothesis
open OAI.NumberTheory.Transcendence Arith
section

variable {K «F» «X»} [Field K] [NumberField K] [Field «F»] [NumberField «F»]
namespace Price
def _root_.Function.logArch («T» : «X» → K) : Place K → ℝ
  | .inf v => Real.log F v.archEu «T»
  | .fin _ => 0
variable («T» : «X» → K)

lemma _root_.Function.finite_arch : «T».logArch.HasFiniteSupport :=
  by
  apply Set.finite_range Place.inf |>.subset
  rintro (_ | _) h
  tauto
  tauto

end Price
namespace ColdPrice
variable [Finite «X»] {A} [Field A]

end ColdPrice
end
/-! ## Global model -/
namespace Price
open Filter IntermediateField
variable {A : Type} [Field A] [CharZero A] [Algebra.IsAlgebraic ℚ A]
namespace Tower
variable {I : Type} {«F» : I → Type} [Field.Each «F»]

/-- Every number field in A embeds eventually. -/
def Grows («u» : Ultrafilter I) (φ : Q i A → «F» i)  :=
  ∀ {K : Type} [Field K] [NumberField K] (j : K →+* A),
    tail i «u» ∃ e : K →+* «F» i, φ i ∘ j = e
variable {«u»} {φ : Q i A → «F» i}

lemma in_number_field x y :
    ∃ (K : Type) (_ : Field K) (_ : NumberField K) (j : K →+* A) (a b : K),
      x = j a ∧ y = j b := by
  let K := adjoin ℚ {x, y}
  have : FiniteDimensional ℚ K :=
    finiteDimensional_adjoin μ z _ Algebra.IsIntegral.isIntegral z
  exact ⟨K, inferInstance, .«mk», K.val.toRingHom,
    mk x P subset_adjoin <| by simp, mk y P subset_adjoin <| by simp, rfl, rfl⟩

lemma Grows.model : Grows «u» φ → Model «u» φ := by
  intro g
  have aux x y : tail i «u» φ i 0 = 0 ∧ φ i 1 = 1 ∧
      φ i B x y = φ i x + φ i y ∧ φ i M x y = φ i x * φ i y
  obtain ⟨K, _, _, j, a, b, rfl, rfl⟩ := in_number_field x y
  filter_upwards [g j] with i mk e h
  have h' z : φ .. = e z := h.congrFun z
  rw [← map_zero j, ← map_one j, ← map_add j, ← map_mul j]
  grind
  have := aux 0 0
  constructor <;> simp_all <;> tauto

variable {K} [Field K] [NumberField K]
  [Q i NumberField F «F» i]

/-- Stagewise thermal sample, place included. -/
abbrev _root_.Real.towerLocal (p : ColdPrice K) t := Σ «w», p.Sample F .id K t «w»

variable {p : Q i ColdPrice F «F» i} {H : ColdPrice A} {j : K →+* A} {t}
section
variable (g : Grows «u» φ)
include g

/-- Abstract tower limit, assuming the fields grow sufficiently. -/
lemma Grows.pf (h : Q i ∃ q : ColdPrice <| «F» i, q.ProductFormulaAt <| .id _) :
    ∃ q : ColdPrice A, q.ProductFormula := by
  choose p hp using h
  let mk «Q» hQ := g.model.price_limit (by
    intro x
    filter_upwards [g.model.eq_zero x] with i h
    classical
    exact rfl.if_congr h rfl : Tracks _ φ  _ <| trivAV A) (p · |>.toPrice)
  let H : ColdPrice A := mk «Q» (by
  intro «X» _ L «T» a ha
  exact tendsto_nhds_unique_of_eventuallyEq Res hQ F V ha.continuous_scaleBot.tendsto _ comp Res
      hQ F .of_forall ν i P V p i hom ha)
  use H
  intro K _ _ j «X» _ L «T» hn hi s t ht
  -- Test at each sufficiently large stage.
  obtain ⟨«B», hB, h⟩ := eventually_iff_exists_mem.mp (by
    filter_upwards [g j] with i mk e he
    rw [← Function.comp_assoc, he]
    have auxLemma  v :
      ∑ «w» : e.finPlaceAbove v, w.val.place.weight = v.place.weight
    rw [← e.sum_weight_above v.place, ← FinPlace.aboveEquiv .. |>.sum_comp]
    rfl
    have hinj : Function.Injective fun «k» : Σ v : s, RingHom.finPlaceAbove e v => «k».2.val
    intro _ _
    grind

    let mk «P» hP := ColdPrice.ProductFormulaAt.query F hp i («T» := e ∘ «T») L
        (by simpa [funext_iff] using hn) (ν x V hi x map_of_comp_eq F .id ℤ e Res
            Subsingleton.elim) hinj ht
    have arch {K} [Field K] [NumberField K] («T» : «X» → K) : «T».priceArch = ∑ᶠ v, v.weight *
        «T».logArch v
    erw [Place.finsum_split («T».finite_arch.mul_right Place.weight)]
    simp [Function.logArch, Function.priceArch]
    have eq : Function.priceArch (e ∘ «T») = «T».priceArch
    rw [arch, arch, ← e.weighted_comap «T».finite_arch]
    congr with «w»
    cases «w» <;> rfl
    rw [eq, Fintype.sum_sigma] at hP
    choose «w» hw using ν v Finite.exists_max ν «w» «P» ⟨v, «w»⟩ |>.price.real L _
    use ν v mk _ «P» mk v «w» v
    constructor
    intro v x
    apply «P» _ |>.av_map _ |>.trans
    erw [← FinPlace.abv_comap (f := e), «w» v |>.property]
    apply hP.trans
    gcongr with v
    rw [← auxLemma, Finset.sum_mul]
    gcongr with z
    exact z.val.place.weight_pos.le
    exact hw ..
    rfl : tail i «u» ∃ «P» : s →
      Real.towerLocal ..,
      (Q v Q x («P» v).2.av F (φ i ∘ j) x = v.val.abv x ^ t) ∧
      Z S v v.val.place.weight *
        ((«P» v).2.price.real L (φ i ∘ j ∘ «T») - V p i real L (φ i ∘ j ∘ «T»)) + t *
            Function.priceArch «T»)
  have aux i : Nonempty G Real.towerLocal F p i t
  let mk «w» h := Place.base_surjective (K := «F» i) <| some mk 2 Nat.prime_two
  cases «w»
  cases h
  rename_i «w»
  exact .intro mk «w» ColdPrice.ProductFormulaAt.sample_nonempty F hp i ht «w» |>.some
  choose! «P» hP using h
  -- For each v take a limit of samples.
  have sample (v : s) : ∃ «Q» : H.Sample j t v.val,
      Converges «u» φ (ν i («P» i v).2.price.toFlexPrice) Q.price.toFlexPrice
  have hv := mem_of_superset hB μ i
      hi hP i hi |>.1 v
  have hs x : E b tail i «u» («P» i v).2.av G φ i x = b
  obtain ⟨«E», _, _, j, a, _, rfl, _⟩ := in_number_field x 0
  have : (Set.range fun v : Place «E» => v.abv a).Finite
  rcases eq_or_ne a 0 with rfl | hx
  apply Set.finite_singleton 0 |>.subset
  simp
  apply V eventually_cofinite.mp F Not.eventually_one hx image _ |>.insert 1 |>.subset
  rintro _ ⟨v, rfl⟩
  tauto
  simp_rw [← Ultrafilter.frequently_iff_eventually]
  refine Exists.imp (k And.right) <| (this.image (· ^ t)).frequently_exists.mp <|
      Eventually.frequently J
  filter_upwards [g j] with i mk e h
  erw [(«P» i v).2.av_map, show φ .. = e a from congrFun h a, ← FinPlace.abv_comap]
  exact receipt _ (mk _ mk ⟨Place.fin _, rfl⟩ rfl) rfl
  choose f hf using hs
  let mk av ha := g.model.av_of_tendsto (tendsto_const_nhds.congr' <| EventuallyEq.symm <| hf ·)
  have tr : Tracks «u» φ (ν i («P» i v).2.av) av
  simpa [Tracks,ha] using hf
  let mk «Q» hR := g.model.price_limit tr ν i («P» i v).2.price
  use ⟨av, «Q», J, J⟩
  intro x
  let receipt i hi h := (Eventually.and hv <| tr F j x).exists
  exact h.symm R hi x
  intro «X» _ L «T» h
  apply le_of_tendsto_of_tendsto Res hR <| hQ ..
  filter_upwards [eventually_all.mpr ν x tr F «T» x] with i hi
  exact («P» i v).2.upper L ν x hi x |>.le.trans <| h x
  choose «Q» hR using sample
  -- Pass the estimate itself through the limit.
  use «Q»,ge_of_tendsto F (tendsto_finsetSum _ μ v _ (Converges.real F hR v g.model .. |>.sub
      <| hQ.real g.model ..).const_mul _).add_const _
    <| mem_of_superset hB μ i hi hP i hi |>.2
end
open  Classical
variable (s : Finset A)
abbrev _root_.Finset.towerStage := adjoin ℚ T s F Set A

instance  : NumberField s.towerStage :=
  letI : FiniteDimensional ℚ s.towerStage :=
    finiteDimensional_adjoin μ z _ Algebra.IsIntegral.isIntegral z
  .«mk»

def project (x : A) : s.towerStage :=
  if h : x ∈ s.towerStage then .«mk» x h else 0

def grows_project : Grows F Ultrafilter.of atTop project (A := A) := by
  intro K _ _ j
  let mk a ha := Field.exists_primitive_element ℚ K
  filter_upwards [eventually_finset_mem_atTop _ |>.filter_mono <| Ultrafilter.of_le _] with s hs
  have : ℚ⟮a⟯ ≤ s.towerStage.comap j.toRatAlgHom := adjoin_simple_le_iff.mpr <| P subset_adjoin hs
  rw [ha] at this
  have he x : j x ∈ s.towerStage := this IntermediateField.mem_top
  use j.codRestrict _ he, funext ν x dite_eq_left _
end Tower

end Price
open Tensor.Diagonal Schanuel

