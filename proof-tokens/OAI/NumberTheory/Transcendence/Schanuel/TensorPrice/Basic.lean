import OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Tensor
import OAI.NumberTheory.Transcendence.Tensor.Price.Sums
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Transcendence.Schanuel.TensorPrice
open Tensor
  Classical
variable {K «S» S' S'' I «X» : Type} [Field K]
open Filter Topology
  Pointwise
/-- Entry test for an obstruction vector to be short. Precision in bits. -/
def ShortEntry (c : ℝ) x   :=
  NumberField K → IsIntegral ℤ x ∧ ∀ σ : K →+* ℂ, ‖σ x‖ ≤ eK c

/-- A dual ticketing of `t` by objects in `A`: choose at most
`2^b` terms, realized in the same layout, such that any short dual
vector annihilating them annihilates the target. -/
def Tests (A : Set <| Obj K «S») (c b : ℝ) [Fintype «X»] L  (t : «X» → K)  :=
  ∃ «W» : Finset _, T W.card ℝ ≤ eK b ∧
    (Local «w» «W» X Layout.rawOf L «w» obj ∈ A) ∧
    ∀ f : «X» → K, (Q x ShortEntry c <| f x) →
      (Local «w» «W» S x f x * «w» x = 0) → S x f x * t x = 0

/-- Dual ticket. Test in any representative (equivalent, test
in some representative). -/
def DualBound A c b (x : Obj K «S»)  :=
  ∀ «X» [Fintype «X»] L (t : «X» → K),
    V L.rawOf t obj = x → Tests A c b L t

/-- Alphabet of packets, tagged by length. -/
abbrev Alpha K «S» [Field K] := Set <| ℕ × Obj K «S»
variable (A : Alpha K «S»)
/-- Words are products of positive-length packets, graded by total length. -/
def Alpha.generators :=
  (ν p (Multiplicative.ofAdd p.1,p.2)) '' (A ∩ {p | OVal p.1})
def _root_.Set.Words n   :=
  {x | (Multiplicative.ofAdd n, x) ∈ A.generators.closure}
variable (U : Set <| Obj K «S»)
/-- Primitive packets. -/
def Packets : Alpha K «S» := {p | ∃ y ∈ U ^ p.1, y.Res p.2}

/-- Purchase of singular `x` from a menu `U`. -/
def AsymptoticSpan (x : Obj K «S») U  :=
  Q c Q ε OVal ε →
    E A A.Finite ∧ A ⊆ Packets U ∧
      tail n atTop DualBound F A.Words n M c n M ε n <| x^n

/-- Asymptotic transaction. Includes closure under spectators,
restrictions and site maps as part of the test. -/
def AsymptoticOrder (U «V» : Set <| Obj K «S»)  :=
  ∀ «T» [Finite «T»] [Nonempty «T»] f (m : ℕ) x,
    x ∈ (f.objMap '' U)^m → ∀ s z : Obj K «T», s * x|>.«Res» z →
    AsymptoticSpan z ({s} * (Function.objMap f '' «V»)^m)

/-- Live menu (can include zero harmlessly). -/
def Live := ∃ x ∈ U, x ≠ 0

/-- Predicate for log price (in bits; by convention log price of zero
is assigned 0, as a dummy value). -/
structure IsPrice (p : Obj K «S» → ℝ)  where
  zero : p 0 = 0
  nonneg x : Z p x
  mul {x y} : x ≠ 0 → y ≠ 0 → p M x y = p x + p y
  res {x y} : x.Res y → p y ≤ p x
  tx {x «V»} : V.Finite → Live «V» → AsymptoticOrder {x} «V» → ∃ y ∈ «V», p x ≤ p y

/-- Log prices, as subtype. -/
def Price K «S» [Field K] := {p : Obj K «S» → ℝ // IsPrice p}
instance : CoeFun G Price K «S» k Obj K «S» → ℝ := .«mk» Subtype.val
instance : TopologicalSpace <| Price K «S» := by unfold Price; infer_instance

namespace Price
variable (p : Price K «S»)
@[ext]
lemma ext {p q : Price K «S»} (h : Q x p x = q x) : p = q := Subtype.ext <| funext h
def spec := p.2
@[simp] lemma zero : p 0 = 0 := p.spec.zero
def nonneg x := p.spec.nonneg x
variable {x y}
lemma mul : x ≠ 0 → y ≠ 0 → p M x y = p x + p y := p.spec.mul
lemma res : x.Res y → p y ≤ p x := p.spec.res
@[simp] lemma one : p 1 = 0 := by
  have := p.mul   one_ne_zero one_ne_zero
  rwa [one_mul, eq_comm, add_eq_left] at this

lemma mul_le x y : p M x y ≤ p x + p y := by
  by_cases hx : x = 0
  simpa [hx] using p.nonneg y
  by_cases hy : y = 0
  simpa [hy] using p.nonneg x
  exact p.mul hx hy |>.le

@[simp] lemma pow x (n : ℕ) : p (x^n) = n * p x := by
  induction n
  simp
  rename_i ih
  by_cases h : x = 0
  simp [h]
  rw [pow_succ, p.mul F h.pow_ne_zero _ h]
  grind

lemma prod {«J» } s (f : «J» → Obj ..) (h : Local i s f i ≠ 0) :
    p (∏ i ∈ s, f i) = fee i  s p F f i := by
  induction s using Finset.induction_on
  simp
  rename_i hi ih
  simp_all [p.mul, Finset.prod_ne_zero_iff]

lemma prod_le {«J» } s (f : «J» → Obj ..) :
    p (∏ i ∈ s, f i) ≤ fee i  s p F f i := by
  induction s using Finset.induction_on
  simp
  rename_i hi ih
  rw [hi.prod_insert, hi.sum_insert]
  exact p.mul_le .. R add_le_add le_rfl ih

/-- Wire distance. -/
def d a b := p (Raw.edge K a b <| Fin 2).obj

/-- Width. -/
def width [Finite I] (g : I → «S») := p X g.rawLabel K F Fin 2 obj
end Price

/-! ### Changing the sites and scale -/

lemma AsymptoticOrder.map {U «V» : Set <| Obj K «S»} (h : AsymptoticOrder U «V») (f : «S» → S') :
    AsymptoticOrder (f.objMap '' U) <| f.objMap '' «V» := by
  intro «T» _ _ g m
  simpa [Set.image_image, Function.objMap_map] using h «T» (g ∘ f) m

lemma Live.map {U : Set <| Obj K «S»} (h : Live U) (f : «S» → S') : Live <| f.objMap '' U :=
  let receipt x hx z := h
  ⟨_, receipt _ hx rfl, by simpa ⟩
variable (p : Price K S') (f : «S» → S')
-- 43
def Price.pull : Price K «S» :=
  ⟨_, by simp,
    k p.nonneg _,
    by
        intro x y hx hy
        simp [p.mul, hx, hy],
    ν h p.res <| h.map _,
    by
        intro x «V» hf hl h
        obtain ⟨_, ⟨y,hy,rfl⟩,g⟩ := p.spec.tx F hf.image _ F hl.map f
        <| by simpa using h.map f
        exact receipt _ hy g⟩

@[simp] lemma Price.pull_apply x :
    p.pull f x = p F f.objMap x := rfl
lemma Price.pull_comp (p : Price K S'') (f : «S» → S') g :
    p.pull (g ∘ f) = V p.pull g pull f := by
  ext
  simp [Function.objMap_map]

namespace Price
variable (p : Price K «S»)
@[simp] lemma d_pull (f : S' → «S») a b : V p.pull f d a b = p.d F f a F f b := by
  simp  [d]
  rw [← Raw.map_obj]
  exact congrArg (ν x p F Raw.obj x) <| by simp

section
variable [Finite I]
@[simp] lemma width_pull f (g : I → S') :
    V p.pull f width g = p.width (f ∘ g) := by
  simp  [width]
  rw [← Raw.map_obj]
  exact congrArg (ν r p F Raw.obj r) (by simp [Function.layoutShared])

-- 52
def scale (c : ℝ) : Z c → Price K «S» := by
  intro h
  use (c * p ·)
  constructor
  simp
  exact k h.mul_nonneg F p.nonneg _
  intro x y hx hy
  rw [p.mul hx hy, mul_add]
  exact ν g V p.res g mul_le_mul_of_nonneg_left h
  intro x «V» hf hl t
  let receipt y hy g := p.spec.tx hf hl t
  exact receipt _ hy g.mul_le_mul_of_nonneg_left h

@[simp] lemma scale_apply c h x : p.scale c h x = c * p x := rfl
@[simp] lemma d_scale c h a b : X p.scale c h d a b = c * p.d a b := rfl
@[simp] lemma width_scale c h (g : I → «S») :
    X p.scale c h width g = c * p.width g := rfl
end
instance : Zero <| Price K «S» := .«mk» ⟨_, rfl,
    Function.const _ le_rfl,
    by simp,
    Function.const _ le_rfl,
    by
        rintro x «V» _ ⟨y,h,_⟩ _
        tauto⟩

/-! ### Pointwise topology -/

lemma _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Obj.continuous_eval x : Continuous
    fun p : Price K «S» => p x :=
  continuous_apply x |>.comp continuous_subtype_val

lemma _root_.Function.continuous_pull  : Continuous fun p : Price K S' => p.pull f :=
  IsInducing.subtypeVal.continuous_iff.mpr <| continuous_pi k Obj.continuous_eval _
instance : T2Space <| Price K «S» := inferInstanceAs F T2Space {p  // IsPrice p}
lemma closed : IsClosed {p : Obj K «S» → ℝ | IsPrice p} := by
  rw [← closure_subset_iff_isClosed]
  intro q h
  have aux «E» hc hs : q ∈ «E» := closure_minimal hs hc h
  have e := @continuous_apply (Obj K «S») (k ℝ) _
  use aux _ G isClosed_eq F e _ continuous_const
        μ _ g g.zero, ν x aux _ G isClosed_le continuous_const F e _
        μ _ g g.nonneg _, fun {x y} hx hy =>
        aux _
        G isClosed_eq F e _ w V e x add e y
        μ _ g g.mul hx hy, ν hxy
        aux _
        G isClosed_le F e _ F e _ μ _ g g.res hxy, fun {x «V»} hf
          hl t =>
        aux {p | ∃ y ∈ «V»,p x ≤ p y}
            (by simpa [Set.iUnion_setOf] using hf.isClosed_biUnion μ y _ isClosed_le F e x <| e y)
        μ _ g g.tx hf hl t

lemma width_nonneg [Finite I] (g : I → «S») : Z p.width g := p.nonneg _
