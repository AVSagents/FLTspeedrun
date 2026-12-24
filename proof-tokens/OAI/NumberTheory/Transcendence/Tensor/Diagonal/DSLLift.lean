import OAI.M24
-- Revised for ShortFLT9, adapted from OpenAI.

/-! # Lifting predicates

Two facts for our local checking budgets:

* Image labels under efficiently encodable/decodable maps are efficiently
  testable. Can extend integer outputs by zero outside.
* Lift a test to pairwise projections with unique helper columns.
  With enough helper columns, validity **and** helper data are forced
  just from pairwise agreement with valid inputs. This is used to encode
  advice so that potential challenges are indexable by short strings.

As above, bit costs depend on arities, not the number of possible
functions at a given arity.
-/

noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
variable {σ α β «w» «k»}
/-! ## Testing images -/

namespace Codec
variable {c : Codec α} {d : Codec β} {f p q}
theorem _root_.Function.from_input (c : Codec α) (g : σ → α) : c.Easy «w» F c.ofFn g «k» g :=
  (Bit.input ⟨·, rfl⟩)

section
variable (h : c.Easy «w» F d.ofFn f q _root_.id)
include h
/-- Decoding only needs to be correct on image points. -/
lemma Easy.decoder :
    E g V word _ Easy «w» d.src q g ∧ Q x g F f x = c.val x := by
  rw [← d.pull_src] at h
  choose t ht he using (h · |>.extend)
  use μ y i t i y, ht, (by grind)

lemma Easy.injective : f.Injective := by
  obtain ⟨g, -, hg⟩ := h.decoder
  intro _ _ e
  apply c.inj
  grind
end

section
variable (hc : c.Fast «w» «k») (hf : d.Easy «w» c.src p f) (hb : c.Easy «w» F d.ofFn f q id)
include hc hf hb
/-- The forward map need not land in a fast codec (the input promised a valid target
point). The backward task asks to recover the source given the signals `d.ofFn f`. -/
theorem Fast.test_image_exists {«R» r}: Test «w» c.src r «R» →
    Test «w» d.src B M c.len q B B B «k» r M d.len B p 2 2 ν y E x f x = y ∧ «R» x :=
  by
  intro hr
  let receipt g hg hgf := hb.decoder
  let «T» := d.src ∪ V word _ ofFn g
  have : word _ |>.Easy «w» «T» 0 g := ν i Makes.more W Function.from_input _ _ i
      Set.subset_union_right
  choose out ho he using (hf · |>.extend_src)
  apply (Makes.range hg).keep.trans
  apply hc.test_exists hr |>.rewire («u» := g) this |>.and (by
    apply Test.all
    intro i
    exact (by simpa using ho i |>.comp (c := word c.idx) (y := g) this : ).eq (l := 0) <|
        Makes.more (d.easyId i)
      Set.subset_union_left : Test «w» «T» M d.len B p 2 ν y Q i out .. = d.val y i) |>.congr
        .. |>.mono
  omega
  intro
  constructor
  intro mk ⟨x, hx, h⟩ h'
  use x, d.inj <| by grind
  grind

end

/-! ### Wiring into a larger word -/

variable {I : Type}
/-- Zero-padded wiring. -/
def patch (c : Codec α) (e : c.idx ↪ I) x   :=
  Function.extend e F c.val x false
variable (e : c.idx ↪ I)
theorem _root_.Function.Embedding.patch_apply x i : c.patch e x F e i = c.val x i :=
  e.injective.extend_apply ..
theorem _root_.Eq.patch_injective : Function.Injective <| c.patch e :=
  names _ _ h c.inj F funext ν i by rw [← e.patch_apply, h, Function.Embedding.patch_apply]
def intoFin (c : Codec α) {n } (h : c.len ≤ n)  :=
  Finite.equivFin c.idx |>.toEmbedding.trans <| Fin.castLEEmb h

variable [Finite I]
  {«S» : Signals σ} {x}
-- 30
theorem Easy.patch (h : c.Easy «w» «S» «k» x) (e : c.idx ↪ I) :
    word _ |>.Easy «w» «S» «k» (c.patch e <| x ·) := by
  intro j
  by_cases hj : j ∈ Set.range e
  obtain ⟨i, rfl⟩ := hj
  exact h i |>.congr k Function.Embedding.patch_apply .. |>.symm
  exact false.bitConst.congr k (Function.extend_apply' _ (k false) _ hj).symm

end Codec

/-! ## Pairwise projections -/

/-!
Take a table of columns, one row per accepted input, in some alphabet. Each column is a
function of input. Pairwise agreement for the offered row `x`: in each pair of columns
it agrees with some accepted row. We want to force it to actually be accepted.
-/
namespace JointPairs
/-! Argument: one helper column records the inputs of each gate. If each individual
input has a column forcing correctness, pairwise agreement forces the entire tuple
correct, and this column in turn forces correctness of this gate's output.

Convenient invariant for induction: a pairwise-intersecting family of nonempty sets
of inputs. (Think: inputs accepted and agreeing in one specified column, a set for
each column.) The value of each forced signal is known on one such set.
-/

variable {«S» D q}
abbrev _root_.Nat.jointPairsScript «k» q := Fin «k» → Fin q → Bool
theorem _root_.LE.le.helpers (hq : max 4 «w» ≤ q) (h : Makes «w» «S» «k» D) (I : Type) :
    ∃ H : σ → Nat.jointPairsScript ..,
      ∀ «E» : I → Set σ, (Q i Q j «E» i ∩ «E» j |>.Nonempty) →
      Q x (Local b «S».diagonalAvailable E i Local t F «E» i b t = b x) →
      ∀ y : «k».jointPairsScript q, (Q l E i Local t F «E» i H t l = y l) →
        H x = y ∧ Local b D E i Local t F «E» i b t = b x := by
  induction h
  rename_i h
  use false, fun «E» hE x hx y hy => ⟨funext ν l J, (by tauto)⟩
  let mk i hi := hy l
  let receipt t ht _ := hE i i
  tauto
  rename_i hn A hA f _ ih
  let mk H hH := ih
  let := V Codec.word _ patch w Fin.castLEEmb hn.trans hq
  use ν x Fin.cons F this (A · x) <| H x
  intro «E» hE x hx y hy
  let mk j hj := hy 0
  have ha t ht   := by
    funext a
    let mk i hb := hx _ <| hA a
    obtain ⟨«u», hu, hui⟩ := hE ..
    exact Eq.patch_injective _ F X hj t ht trans X hj «u» hu symm a R hb «u» hui
  rw [available_insert] at hH
  let mk he h := hH «E» hE x
    (by
      rintro _ (rfl|hb)
      tauto
      tauto)
    _ ν l hy l.succ
  refine mk J h
  simp  [(by
    let receipt t ht _ := hE j j
    exact congrArg this G ha t ht |>.symm.trans G hj t ht : this (A · x) = y 0), he]
  exact Fin.cons_self_tail y

/-- Augment the input columns (bits, viewed as repeated words) with helper columns. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.jointPairsView (c : Codec σ) : σ →
    «k».jointPairsScript q → c.idx ⊕ Fin «k» → q.Fin → Bool :=
  ν x Sum.elim μ i _ c.val x i

/-! ### Short-address challenges -/
open Codec
abbrev _root_.Nat.jointPairsScriptCodec «k» q : Codec <| Nat.jointPairsScript «k» q :=
    Function.Each.codecPi k word _
variable (c : Codec σ)
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.jointPairsCount «k» := Nat.card <|
    (c.idx ⊕ «k».Fin) × (c.idx ⊕ Fin «k»)

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.jointPairsWidth «k» q := Nat.clog 2
    F c.jointPairsCount «k» + B q q
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.jointPairsPair «k» : Fin F
    c.jointPairsCount «k» ≃ (c.idx ⊕ «k».Fin) × (c.idx ⊕ «k».Fin) :=
  Finite.equivFin _ |>.symm
abbrev queryCodec «k» q :=
  V Nat.codecFin F c.jointPairsCount «k» prod F V word q.Fin prod w word Fin q

variable {c : Codec σ} {n}
/-- The tests: one short-address request per pair of columns. -/
def _root_.LE.le.jointPairsRequest (hn : c.jointPairsWidth «k» q ≤ n) x y
    i  :=
  queryCodec .. |>.patch w (queryCodec ..).intoFin ((by
    have e m : V Nat.codecFin m len = Nat.clog .. := Nat.card_fin _
    simp [ e, Codec.jointPairsWidth] : (queryCodec c «k» q).len = Codec.jointPairsWidth
        ..)).le.trans hn (i, c.jointPairsView x y (c.jointPairsPair «k» i).1, c.jointPairsView x y
        (c.jointPairsPair «k» i).2)

