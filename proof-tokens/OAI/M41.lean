import OAI.NumberTheory.Transcendence.Tensor.Diagonal.DiskBasic
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchSpec
-- From OAI/NumberTheory/Transcendence/Tensor/Diagonal/PatchDecoder.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Grafting open networks

For building the tree-shaped pieces we use basic operations on open
networks, with lists for the ordered boundaries.

Here we give the grafting operation on the underlying maps, and
verify the disk and connectivity properties; we also define open
evaluation and show the evaluation formula for grafting.
-/
-- From OAI/NumberTheory/Transcendence/Tensor/Diagonal/PatchPolygon.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Signed generation on a cut

We use a dissociation argument to produce a small set of
representative inputs generating slices with signed coefficients.
This avoids basis arguments or explicit transition formulas for
interval contractions.

Specifically, consider a cut where the integer target is a sum of
separable pieces of bounded bit length. Slice relations can be tested
componentwise by testing *one* coordinate per piece, giving a
bounded-size summary vector. We take a maximal dissociated subset of
these vectors, working modulo a power of two chosen large enough;
its size is bounded in terms of the number of pieces and the bit
bound.
-/
-- From OAI/NumberTheory/Transcendence/Tensor/Diagonal/PatchStraighten.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Uncrossing polygons

Given a polygon that fails fat-noncrossing, we extract the two
fat strands. They are on the diagonals of a square of sites.
Then, for each term of a crossing replacement, we can install
the new strands along sides of the square and update the states
and weight kernel. This gives a new polygon of strictly lower
energy. Load does not increase at any site, though weight and
state bounds might deteriorate.
-/
noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch
section

structure Network «V» where
  graph : Map «V»
  rule : «V» → LocalRule
abbrev Signal := ℕ × ℕ
namespace Network
variable {«V» «W»}
variable (A : Network «V»)
abbrev States := Q v A.rule v |>.state
abbrev msg : A.States → Dart «V» → Signal := A.rule.messages
def weight (s : A.States)  := ∏ᶠ v, V A.rule v wt F s v

@[mk_iff legal] structure Legal (A : Network «V») (l : List _) s
    x  where
  flip d : d ∉ l → A.msg s F A.graph.flip d = X A.msg s d swap
  boundary : l.map F A.msg s = x

open Classical in
def eval l x  :=
  ∑ᶠ s, if A.Legal l s x then A.weight s else 0

structure Good (A : Network «V») (l : List _)  where
  nodup : l.Nodup
  stub d : d ∈ l → A.graph.flip d = d
  disk : A.graph.Disk l
  preconn : A.graph.Preconn

/-! ## Grafting  -/

abbrev left : Dart «V» → Dart («V» ⊕ «W») := Sum.inl.onDart
abbrev right : Dart «W» → Dart («V» ⊕ «W») := Sum.inr.onDart

structure Joint (A : Network «V») («B» : Network «W») l
    p r q t  where
  first : A.Good <| l ++ p::r
  second : B.Good <| q::t
namespace Joint
open Classical
variable {A : Network «V»} {«B» : Network «W»} {l r p q t} («J» : A.Joint «B» l p r q t)
def legs (_ : A.Joint «B» l p r q t)  := l.map left ++ t.map right ++ r.map left

def swap (_ : A.Joint «B» l p r q t) : Dart («V» ⊕ «W») → Dart («V» ⊕ «W»)
  | (.inl v, i) => if (v,i) = p then right q else left <| A.graph.flip (v,i)
  | (.inr «w», i) => if («w»,i) = q then left p else right <| B.graph.flip («w»,i)

theorem darts {«P»: Dart («V» ⊕ «W») → Prop}: (Q d «P» d) ↔ (Q d «P» <| left d) ∧ Q d «P»
    <| right d :=
 by simp

def graft : Network <| «V» ⊕ «W» where
  rule := Sum.elim A.rule B.rule
  graph := mk J.swap by
    rw [Function.Involutive, darts]
    constructor
    intro d
    by_cases h : d = p <;> simp [h, swap,
      A.graph.involutive.eq_iff, J.first.stub ..]
    intro d
    by_cases h : d = q <;> simp [h, swap,
      B.graph.involutive.eq_iff, J.second.stub ..]

theorem left_mem d : left d ∈ J.legs ↔ d ∈ l ++ p::r ∧ d ≠ p := by
  have := List.nodup_cons.mp F List.nodup_middle.mp J.first.nodup
  simp [legs]
  grind

theorem right_mem d : right d ∈ J.legs ↔ d ∈ q::t ∧ d ≠ q := by
  have := List.nodup_cons.mp J.second.nodup
  simp [legs]
  grind

/-- Only the two grafted darts acquire a new matching condition.
The conditions in opposite directions coincide since `op` is involutive. -/
theorem matches_iff {α : Type} (m : Dart _ → α) {op } (hi : Function.Involutive op) :
    (∀ d ∉ J.legs , m F J.graft.graph.flip d = op F m d) ↔
      (∀ d ∉ l ++ p::r , m w left A.graph.flip d = op w m left d) ∧
      (∀ d ∉ q::t , m w right B.graph.flip d = op w m right d) ∧
      m F left p = op w m right q := by
  rw [darts]
  simp only [J.left_mem, J.right_mem, graft, swap]
  have := hi w m right q
  grind

theorem good [Finite «V»] [Finite «W»] : J.graft.Good J.legs where
  stub := by
    rw [darts]
    simp only [J.left_mem, J.right_mem, graft, swap]
    have := J.first.stub
    have := J.second.stub
    grind
  disk := by
    intro «u» hu
    let receipt hL hR h := J.matches_iff «u» neg_neg hu.neg
    have : B.graph.Flow _ <| «u» ∘ right := ⟨ν «w» hu.sum _, hR⟩
    rw [(by
      let := Fintype.ofFinite «V»
      let := Fintype.ofFinite «W»
      simp only [Map.totalArea_eq,Fintype.sum_sum_type]
      rfl: Function.totalArea «u» = Function.totalArea («u» ∘ left) + Function.totalArea
          («u» ∘ right)), J.first.disk _
        ⟨ν v hu.sum _, hL⟩, J.second.disk _ this]
    simp only [List.map_append, List.map_cons, List.map_map, legs]
    have hc := this.boundary_sum J.second.nodup J.second.stub
    rw [Map.area_cons, Map.area_append, Map.area_cons, List.append_assoc,
      Map.area_append, Map.area_append, List.sum_append]
    have ht : (t.map («u» ∘ right)).sum = _ := (eq_neg_of_add_eq_zero_right hc).trans h.symm
    simp [ht, Function.comp_apply, h]
    ac_rfl
  preconn := by
    have h x : J.graft.graph.Reach F .inl p.1 x
    cases x
    apply J.first.preconn .. |>.map
    intro d
    by_cases hd : d = p
    subst d
    rw [J.first.stub p <| by simp]
    simpa [graft, swap, hd] using J.graft.graph.reach_flip <| left d
    have := J.graft.graph.reach_flip <| left p
    simp [graft,swap] at this
    refine this.trans <| J.second.preconn .. |>.map Sum.inr ν d J
    by_cases hd : d = q
    subst d
    rw [J.second.stub q <| by simp]
    simpa [graft, swap, hd] using J.graft.graph.reach_flip <| right d
    exact μ x y h x |>.symm.trans <| h y
  nodup := by
    rw [legs, List.append_assoc, List.perm_append_comm_assoc .. |>.nodup_iff, ← List.map_append]
    apply (List.nodup_cons.mp J.second.nodup).2.map (Sum.inr_injective.prodMap
        Function.injective_id) |>.append <| (List.nodup_cons.mp <|
      List.nodup_middle.mp J.first.nodup).2.map (Sum.inl_injective.prodMap Function.injective_id)
    simp [List.Disjoint, left, right, Function.onDart]

def split : J.graft.States ≃ A.States × B.States := Equiv.sumPiEquivProdPi _

theorem eval_graft [Finite «V»] [Finite «W»] {I : Type} [Fintype I]
    (label : I → Signal) (inj : label.Injective) (hb : Q s B.msg s q ∈ Set.range label)
    {x y } (hx : x.length = l.length) (hy : y.length = t.length) z :
    J.graft.eval J.legs (x ++ y ++ z) =
      S i A.eval (l ++ p::r) (x ++ V label i swap :: z) *
        B.eval (q::t) (label i :: y) := by
  let := Fintype.ofFinite «V»
  let := Fintype.ofFinite «W»
  let := Fintype.ofFinite A.States
  let := Fintype.ofFinite B.States
  let := Fintype.ofFinite J.graft.States
  simp only [eval, finsum_eq_sum_of_fintype, Fintype.sum_mul_sum, ← Fintype.sum_prod_type']
  rw [Fintype.sum_prod_type, Finset.sum_comm]
  apply J.split.sum_equiv
  intro s
  obtain ⟨i,hi⟩ := hb _
  rw [Finset.sum_eq_single_of_mem i <| Finset.mem_univ i]
  let := J.split s
  simp only [hi, (by
    simp only [legal, J.matches_iff _ Prod.swap_swap]
    simp only [legs, List.map_append, List.map_cons, List.map_map]
    rw [List.append_eq_append_iff_of_size_eq_left <| by grind,
      List.append_eq_append_iff_of_size_eq_left <| by grind,
      List.append_eq_append_iff_of_size_eq_left <| by grind]
    simp only [List.cons.injEq]
    tauto : J.graft.Legal J.legs s (x ++ y ++ z) ↔
      A.Legal (l ++ p::r) this.1
        (x ++ X B.msg this.2 q swap :: z) ∧
      B.Legal (q::t) this.2 (B.msg
 .. :: y)), weight, finprod_eq_prod_of_fintype, Fintype.prod_sum_type]
  rw [ite_mul, zero_mul, mul_ite, mul_zero,  ite_and]
  rfl
  intro j _ hj
  rw [ite_eq_right <| show ¬ B.Legal .. from J, mul_zero]
  exact ν h hj <| inj <| (List.cons.inj h.boundary).1.symm.trans hi.symm
end Joint

/-! ## Becoming a piece  -/

variable (A : Network «V»)

end Network

/-!
## Decoder trees

We work on boundary signals of bounded size. A decoder is realized
by a disk, using some list of the boundary inputs and computing a
table indexed by a summary label. Here we provide the leaf and fork
operations on decoders, and compress along cuts with sparse signed
span.
-/

open Crossing

/-- Bounded signal. -/
abbrev _root_.Nat.Msg «w» := «w».crossingLabel × Nat.crossingLabel «w»

/-- Inputs on a list of boundary legs. -/
abbrev _root_.Nat.Bdy «w» s := Fin s → Nat.Msg «w»
variable {«w» s}
def _root_.Nat.Msg.patchSend (a : Nat.Msg «w») : Signal := (a.1, a.2)
def _root_.Nat.Bdy.patchEncode (x : Nat.Bdy «w» s)  := Nat.Msg.patchSend ∘ x
variable (i : Nat.crossingLabel «w»)
def _root_.Nat.crossingLabel.patchDiag : Signal := (i,i)

theorem send_inj : Function.Injective <| @Nat.Msg.patchSend «w» := by
  rintro ⟨⟩ ⟨⟩
  simp [Nat.Msg.patchSend, Fin.ext_iff]
theorem diag_inj : Function.Injective <| @Nat.crossingLabel.patchDiag «w» := names _ _ e Fin.ext <|
    congrArg Prod.fst e
def Fits «w»  (x : Signal)  := x.1 < eK «w» ∧ x.2 < eK «w»

theorem Fits.mono {d x } : Fits d x → d ≤ «w» → Fits «w» x :=
  μ h hd let := hd.pow_le_pow_right <| by decide
  mk F h.1.trans_le this h.2.trans_le this
theorem fits_diag : Fits «w» i.patchDiag := .intro i.isLt i.isLt
theorem fits_send (a : «w».Msg) : Fits «w» a.patchSend := mk a.1.isLt a.2.isLt
namespace Node
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Port.nodePort (p : Port) : Dart Unit :=
    ((), p)
def _root_.Nat.nodeLegs («k» : ℕ)  := List.ofFn Port.nodePort |>.take «k»

@[simp] theorem mem_legs {«k» } p : Port.nodePort p ∈ «k».nodeLegs ↔ p.val < «k» := by
  simp only [Nat.nodeLegs, List.mem_take_iff_getElem, List.getElem_ofFn, Port.nodePort,
      Prod.mk.injEq,
     Fin.ext_iff]
  simp
variable {α} [Finite α] (f : α → List Signal) (g)

/-- A one-vertex network. Assign each state the signal list `f`. -/
def _root_.Function.nodeBox : Network Unit where
  graph := mk id k rfl
  rule _ := .«mk» α (μ a p (f a)[p.val]?.getD (0,0)) g

theorem good «k» : Function.nodeBox f g |>.Good <| Nat.nodeLegs «k» where
  preconn := by tauto
  stub _ _ := rfl
  nodup := (List.nodup_ofFn.mpr k k congrArg Prod.snd).sublist <| List.take_sublist ..
  disk := by
    intro «u» hu
    rw [Function.totalArea, finsum_unique]
    change List.mapArea (List.ofFn Port.nodePort |>.map «u») = _
    rw [← List.take_append_drop «k» <| List.ofFn Port.nodePort, List.map_append, (by
      refine List.eq_replicate_iff.mpr ⟨by simp, μ _ hx J⟩
      obtain ⟨_,h,rfl⟩ := List.mem_map.mp hx
      obtain ⟨j,hj,rfl⟩ := List.mem_drop_iff_getElem.mp h
      rw [List.getElem_ofFn]
      apply P hu.zero rfl
      simp : (List.ofFn Port.nodePort |>.drop «k»).map «u» = List.replicate C 4 «k» 0),
          Map.area_append]
    simp [Nat.nodeLegs]

theorem small {b } (hc : Nat.card α ≤ eK b) (hf : Q a Local x F f a Fits b x)
    (hg : Q a |g a| ≤ 1) v : V V f.nodeBox g rule v Small b := by
  have fit a (p : Port) : Fits b <| (f a)[p.val]?.getD (0,0)
  by_cases h : p.val < V f a length
  grind
  rw [List.getElem?_eq_none <| by omega]
  use b.two_pow_pos, b.two_pow_pos
  use hc, μ a p fit .. |>.1, μ a p fit .. |>.2, hg

theorem eval {«k» } (hk : «k» ≤ 4) (hl : Q a V f a length = «k») (hf : f.Injective) a :
    V f.nodeBox g eval «k».nodeLegs F f a = g a := by
  let := f.nodeBox g
  have eq s : «k».nodeLegs.map F this.msg s = f F s ()
  apply List.ext_getElem
  simp [Nat.nodeLegs,hk.min_eq_left]
  exact (hl _).symm
  intro i h h'
  simp only [List.getElem_map, Nat.nodeLegs, List.getElem_take, List.getElem_ofFn]
  change (f _)[i]?.getD _ = _
  grind
  let : this.States := k a
  rw [Network.eval, finsum_eq_single .., ite_eq_left <| by
  refine mk J eq this
  rintro ⟨⟨⟩,p⟩ hp
  change (f a)[p.val]?.getD _ = V (f a)[p.val]?.getD _ swap
  simp [List.getElem?_eq_none (by
      simpa [hl] using show p.nodePort ∉ «k».nodeLegs from hp : V f a length ≤
    p.val)], Network.weight, finprod_unique]
  rfl
  intro t ht
  exact ite_eq_right ν h ht <| funext fun | () => hf <| eq t |>.symm.trans h.boundary
end Node
variable {d}

/-- A table with output index of bit width `d`, realized on a list of inputs. -/
def Decoder (l : List s.Fin) («M» : «w».Bdy s → Nat.crossingLabel d → ℤ)  :=
  ∃ («V» : Type) (_ : Finite «V») (A : Network «V») (p : Dart «V») (t : List _),
    A.Good (p::t) ∧
    (Q v A.rule v |>.Small <| 3*d + 2*«w») ∧
    (Q a A.msg a p ∈ w Set.range @Nat.crossingLabel.patchDiag d) ∧
    (Q a Local d t Fits «w» <| A.msg a d) ∧
    t.length = l.length ∧
    Nat.card «V» + 1 ≤ 2*l.length ∧
    Q x Q i A.eval (p::t) (i.patchDiag :: l.map x.patchEncode) = «M» x i
namespace Decoder
open Node
open Network ( left right )

variable {l r} {L «R» : «w».Bdy s → Nat.crossingLabel d → ℤ}

end Decoder
variable (t : Piece s)

/-- All boundary values of a decoder are bounded, even when its internal width is larger. -/
def Piece.supported «w»   := Q x (¬ Q i Fits «w» <| x i) → t.eval x = 0
def Piece.small «w» b   := Q v t.rule v |>.Small b ∧ t.supported «w»

namespace Decoder
open Node
variable {L : «w».Bdy s → Nat.crossingLabel d → ℤ}

end Decoder

/-! ## Cut compression  -/

def _root_.List.patchSplice (l : List s.Fin) (x y : «w».Bdy s) : «w».Bdy s := ν i if i ∈ l then x i
    else y i
section
variable (τ : «w».Bdy s → ℤ) (d : ℕ)

/-- At the given cut, a list of representative inputs generates every
slice with coefficients in {-1,0,1}. -/
def _root_.Function.Spanned l  :=
  ∃ rep : d.crossingLabel → Nat.Bdy .., Q x ∃ c : d.crossingLabel → ℤ,
    (Q i |c i| ≤ 1) ∧ Q z τ G l.patchSplice x z = S i τ W List.patchSplice l F rep i z * c i

def Thin l  :=
  ∃ (rep : d.crossingLabel → Nat.Bdy ..) («M» : Nat.Bdy .. → d.crossingLabel → ℤ),
    Decoder l «M» ∧ Q x Q z τ G l.patchSplice x z = S i τ G l.patchSplice F rep i z * «M» x i
end
variable {τ : «w».Bdy s → ℤ}

def Piece.term  (x : «w».Bdy s)  := eK t.e * T F t.eval x.patchEncode ℝ

theorem Thin.expand (h : Thin τ d <| List.ofFn id) e n (hb : Q x |τ x| ≤ eK n) :
    ∃ t : Fin u n → Piece s, (Q «k» t «k» |>.small «w» <| 3*d + 2*«w») ∧
      (Q «k» V t «k» e = e + k.val) ∧
      Q x eK e * τ x = S «k» V t «k» term x := open Node in by
  let mk a receipt «M» hM eq := h
  have dig x : |x| ≤ eK n → ∃ g : Fin u n → ℤ, (Q i |g i| ≤ 1) ∧ x = S i eK
    i.val
    * g i
  clear hb
  intro hx
  induction n generalizing x
  use k x
  simpa
  rename_i ih
  let receipt g hg eq := ih cap x 2 <| by rw [abs_le] at *; omega
  use Fin.cons (x % 2) g
  constructor
  simp [Fin.forall_fin_succ, hg]
  rw [abs_le]
  omega
  rw [Fin.sum_univ_succ]
  simp  [ pow_succ', mul_assoc, ← Finset.mul_sum]
  omega
  choose g hg eg using ν i dig w τ a i F hb _
  have fin («k» : Fin u n) :
    ∃ t : Piece s, t.e = e + k.val ∧ t.small «w» B M 3 d M 2 «w» ∧
      Q x t.eval x.patchEncode = S i g i «k» * «M» x i
  let g := (g · «k»)
  let z := e + k.val
  let receipt «V» _ receipt A p receipt t ha receipt sa ma mk ba receipt ht hn hL := hM
  simp at  hn hL
  let f (i : d.crossingLabel) := [i.patchDiag]
  let «J» : V f.nodeBox g Joint A [] .. := mk F P good 1 ha
  have toP {s «w» l} (h : J.graft.Good l) (hl : l.length = s) (hw : Q v J.graft.rule v |>.Small
      «w») (hn : Nat.card _ ≤ 3*s) : ∃ t : Piece s, t.e = z ∧ Q v t.rule v |>.Small «w» ∧
      Q x t.eval x = J.graft.eval l F List.ofFn x
  cases hl
  rw [← l.ofFn_get] at h
  use .«mk» _ hn J.graft.graph J.graft.rule _ F List.nodup_ofFn.mp h.nodup (ν i h.stub _ <|
      List.mem_ofFn.mpr mk i rfl) h.preconn h.disk z, rfl, hw
  intro
  classical
  apply finsum_congr
  intro «u»
  apply rfl.if_congr _ rfl
  simp only [Network.legal,← List.ofFn_getElem_eq_map,List.ofFn_inj, funext_iff, List.mem_iff_get]
  exact ⟨ν h mk h.flip h.leg, ν h mk h.1 h.2⟩
  let mk «u» receipt hu su he := toP J.good (by simp [Network.Joint.legs, ht]) G
      Sum.rec (by
    apply P P small (hg · «k»)
    simpa   using Nat.pow_le_pow_right (by decide) <| by omega
    intro i b hb
    obtain rfl := List.mem_singleton.mp hb
    apply fits_diag _ |>.mono
    omega) sa (by simp ; omega : Nat.card _ ≤ 3*s)
  refine ⟨«u»,hu,mk su J,ν x J⟩
  intro x hx
  rw [he]
  refine finsum_eq_zero_of_forall_eq_zero ν a ite_eq_right ν h hx ν i J
  have : x i ∈ List.ofFn x := List.mem_ofFn.mpr mk i rfl
  rw [← h.boundary] at this
  simp [Network.Joint.legs] at this
  let mk p receipt q hp e := this
  exact e ▸ ba (J.split a).2 _ hp
  rw [he, ← List.nil_append <| List.ofFn _, ← List.append_nil <| [] ++ _,
    J.eval_graft Nat.crossingLabel.patchDiag diag_inj ma rfl <| by simp [ht]]
  congr with i
  rw [hL]
  congr
  exact P eval (by decide : 1 ≤ 4) (k rfl) (names _ _ e diag_inj F List.cons.inj e) i
  choose t ht st et using fin
  use t, st, ht
  intro x
  have := eq x x
  unfold List.patchSplice at this
  simp [eg, Finset.sum_mul] at this
  rw [this, Finset.sum_comm]
  simp [Finset.mul_sum,Piece.term,ht,zpow_add₀ _,et,mul_assoc]

theorem _root_.LE.le.spanned_of_small_family {l} {I : Type} [Fintype I] (a : I → Nat.Bdy ..) :
    Fintype.card I
    ≤ eK d → (Q x ∃ c : I → ℤ,
      (Q i |c i| ≤ 1) ∧ Q z τ G l.patchSplice x z = S i τ G l.patchSplice F a i z * c i) →
          τ.Spanned d l :=
  by
  intro hI h
  obtain ⟨f⟩ : Nonempty <| I ↪ d.crossingLabel := Function.Embedding.nonempty_of_card_le <| by
    simpa
  use Function.extend f a default
  intro x
  let receipt c hc ec := h x
  refine ⟨Function.extend f c 0, ν j J, ν z J⟩
  simp [Function.extend]
  split <;> grind
  rw [ec]
  refine f.injective.sum_of_injective f _ _ (by simp_all) ν i J
  simp_all
  rw [f.injective.extend_apply, f.injective.extend_apply]

theorem card_bdy : Fintype.card F «w».Bdy s = eK  M M 2 «w»  s := by
  simp only [ Fintype.card_fun, Fintype.card_prod, Fintype.card_fin,
    two_mul, pow_mul, pow_add]
end
section

variable {«w» s }

/-! ## Interval trees of cheap cuts

This is the elementary polygon triangulation idea (see also the
November release's `PlanarPatchTriangulation`); no explicit
triangulation is needed.
-/
variable (chord : ℕ → ℕ → Prop)

def _root_.Function.Noncrossing :=
  ∀ a i b j, a < i → i < b → b < j → chord a b → chord i j → False

/-- The chord (a,b) can coexist with all selected chords. -/
def _root_.Nat.patchAllowed a b   :=
  Q i Q j chord i j → ¬ (a < i ∧ i < b ∧ b < j) ∧ ¬ (i < a ∧ a < j ∧ j < b)
variable {chord a b }

/-- Boundary list over [a,b). -/
def _root_.Nat.patchInterval (s a b : ℕ) : List s.Fin := List.ofFn id |>.take b |>.drop a

theorem mem_interval i : i ∈ Nat.patchInterval s a b ↔ a ≤ i.val ∧ i.val < b := by
  simp only [Nat.patchInterval, List.mem_drop_iff_getElem, List.getElem_take, List.getElem_ofFn,
    id_eq, Fin.ext_iff, List.length_take, List.length_ofFn]
  constructor
  intro receipt j h e; omega
  intro
  use i.val-a
  simp_all

theorem _root_.LT.lt.thin_noncrossing {τ : Nat.Bdy «w» s → ℤ} {d N } : chord.Noncrossing → OVal s →
    s ≤ N →
    (Q i Q j chord i j → j < N) → (Q a Q b a.patchAllowed chord b → τ.Spanned d G s.patchInterval a
        b) →
    Thin τ d F List.ofFn id :=
  open Node Network in by
  have fork {l r} : Thin τ d l → Thin τ d r → l.Disjoint r → τ.Spanned d (l ++ r) →
    Thin τ d (l ++ r)
  intro ⟨a,L,receipt «V» _ receipt A p receipt t ha receipt sa ma mk ba receipt ht hn hL,eL⟩
    ⟨b,«R»,receipt «W» _ receipt «B» q receipt «u» hb receipt sb mb mk bb receipt hu hn' hR,eR⟩ hd
        mk rep h
  choose g hg eg using μ i j h G l.patchSplice F a i F b j
  refine ⟨rep, μ x «k» S i (S j g i j «k» * «R» x j) * L x i, J, μ x z J⟩
  let f (a : d.crossingLabel × d.crossingLabel × d.crossingLabel) := [a.1.patchDiag,
      a.2.1.patchDiag, a.2.2.patchDiag]
  let «J» : (f.nodeBox ν a g a.2.1 a.2.2 a.1).Joint «B» [Port.nodePort 0, Port.nodePort 1] .. := mk
      F P good 3 hb
  let r' := u.map (right («V» := Unit)) ++ []
  let I : J.graft.Joint A [left _] _ r' .. := .«mk» J.good ha
  refine ⟨_, inferInstance, I.graft, left w left Port.nodePort 0, t.map right ++ r'.map left,
    by exact I.good, Sum.rec G Sum.rec (by
    apply P P small k hg ..
    simp [← pow_add]
    apply Nat.pow_le_pow_right
    decide
    omega
    intro a b hb
    simp [f] at hb
    rcases hb with rfl|rfl|rfl <;> exact fits_diag _ |>.mono <| by omega) sb sa, J, J, by
     simp
      [r',ht,hu], J, J⟩
  intro a
  use a w .inl .inl () |>.1
  rfl
  intro a d hd
  simp [r'] at hd
  rcases hd with ⟨_,_,hi,rfl⟩|⟨_,_,hi,rfl⟩
  exact ba (I.split a).2 _ hi
  exact bb (J.split (I.split a).1).2 _ hi
  simp
  omega
  intro x «k»
  simp
  change I.graft.eval I.legs ([«k».patchDiag] ++ l.map _ ++ r.map _) = _
  rw [I.eval_graft Nat.crossingLabel.patchDiag diag_inj ma rfl <| by simp [ht]]
  congr with i
  rw [hL]
  congr
  change J.graft.eval J.legs ([«k».patchDiag, i.patchDiag] ++ r.map _) = _
  rw [← List.append_nil <| [_,_] ++ _, J.eval_graft Nat.crossingLabel.patchDiag diag_inj mb rfl <|
      by simp [hu]]
  congr with j
  rw [hR]
  congr
  apply P Node.eval (by decide : 3 ≤ 4) (k rfl) _ («k»,i,j)
  simp [Function.Injective, f, diag_inj.eq_iff]
  simp  [Finset.mul_sum]
  rw [show List.patchSplice _ x z = l.patchSplice x G r.patchSplice x z
      by grind [List.patchSplice], eL]
  conv_rhs => rw [Finset.sum_comm]
  congr with i
  rw [show l.patchSplice _ _ = r.patchSplice x G l.patchSplice F a i z
      by grind [List.patchSplice,List.Disjoint], eR]
  simp  [Finset.sum_mul, Finset.mul_sum]
  conv_rhs => rw [Finset.sum_comm]
  congr with j
  rw [show r.patchSplice _ _ = List.patchSplice (l ++ r) G l.patchSplice F a i F b j z
      by grind [List.patchSplice,List.Disjoint], eg]
  simp  [Finset.sum_mul, mul_assoc]
  intro hplan hs hsN hc hspan
  suffices ∀ n a b, a < s → a < b → b-a ≤ n → a.patchAllowed chord b →
      Thin τ d G s.patchInterval a b by
    simpa [Nat.patchInterval, List.take_of_length_le (by simpa : (List.ofFn (@id
        s.Fin)).length ≤ N)] using this N 0 N hs (hs.trans_le hsN) le_rfl names i j hij by grind
  intro n
  induction n
  omega
  rename_i n ih
  intro a b ha hab hlen h
  have span := hspan a b h
  by_cases hspl : u a < b
  classical
  let «P» m := m = u a ∨ chord a m
  let m := Nat.findGreatest «P» <| b-1
  have ham : a < m := Nat.le_findGreatest (by omega) <| .inl rfl
  have hl : a.patchAllowed chord m
  intro i j hij
  rcases (Nat.findGreatest_spec (by omega) <| .inl rfl : «P» m) with e|e
  omega
  exact mk (ν h P P hplan h.1 h.2.1 h.2.2 e hij) ν h P P hplan h.1 h.2.1 h.2.2 hij e
  have hmb : m < b
  have : m ≤ b-1 := Nat.findGreatest_le _
  omega
  have hR : m.patchAllowed chord b
  intro i j hij
  have : i = a → j < b → j ≤ m := by
    rintro rfl hj
    exact Nat.le_findGreatest (by omega) <| .inr hij
  grind [Nat.patchAllowed]
  have h₁ := ih a m ha ham (by omega) hl
  have := List.drop_take_append_drop F V List.ofFn F @id s.Fin take b a <| m-a
  rw [List.take_drop, Nat.add_sub_of_le ham.le, List.take_take, hmb.le.min_eq_left] at this
  rw [show Nat.patchInterval .. = Nat.patchInterval .. ++ Nat.patchInterval .. from
      this.symm] at span ⊢
  by_cases hm : m < s
  apply fork h₁ (by grind) _ span
  intro
  grind [mem_interval]
  rwa [show s.patchInterval m b = [] by simp [Nat.patchInterval]; omega, List.append_nil]
  let mk «k» hk := List.length_eq_one_iff.mp (by
    simp [Nat.patchInterval]; omega : (Nat.patchInterval s a
      b).length = 1)
  rw [hk] at span ⊢
  let mk rep h := span
  choose g hg he using ν a h k a
  refine ⟨rep, μ x i g F x «k» i, J, μ x z J⟩
  let f (p : «w».Msg × d.crossingLabel) := [p.2.patchDiag, p.1.patchSend]
  refine ⟨Unit, inferInstance, f.nodeBox g.uncurry, _, _,
    P good 2, P small J J k hg ..,
    ν a by
    use a () |>.2
    rfl, J, rfl, by simp, μ x i J⟩
  simp [← pow_add]
  apply Nat.pow_le_pow_right
  decide
  omega
  intro a b hb
  simp [f] at hb
  rcases hb with rfl|rfl
  apply fits_diag _ |>.mono
  omega
  apply fits_send _ |>.mono
  omega
  intro a d hd; exact List.mem_singleton.mp hd ▸ fits_send _
  apply P Node.eval (by decide : 2 ≤ 4) (k rfl) _ (x «k»,i)
  simp [Function.Injective, f, diag_inj.eq_iff, send_inj.eq_iff]
  refine Eq.trans J G he F x «k» z
  congr 1
  funext
  simp +contextual [List.patchSplice]

/-!
## Polygon webs

A polygon is a partition function model with local state and strands
between sites (chords carry labels). This is where we will uncross
chords to straighten a patch.

We don't explicitly index local state at every site. Instead our
finite state spaces have a mix operation along every cut, analogous
to how at a cut we splice boundary inputs. Locality of endpoint
readouts, and multiplicativity of the kernel weight, are expressed
entirely via mixing.
-/

open Crossing
abbrev Slice := ℕ → Bool

structure Space where
  el : Type
  [finite : Fintype el]
  mix : Slice → el → el → el
  mix_mix «S» x y : mix «S» W mix «S» x y W mix «S» y x = x
attribute [instance] Space.finite

def Space.prod («X» Y : Space) : Space where
  el := X.el × Y.el
  mix «S» x y := (X.mix «S» x.1 y.1, Y.mix «S» x.2 y.2)
  mix_mix _  := by simp [Space.mix_mix]

def Space.atom α [Fintype α] (i : ℕ) : Space where
  el := α
  mix «S» x y := if «S» i then x else y
  mix_mix _ _ _ := by simp_all

def _root_.Function.spaceFamily {«V» : Type} (pos : «V» → ℕ) (α : «V» → Type) [Fintype Q v α v] :
    Space where
  el := Q v α v
  mix «S» x y v := if «S» <| pos v then x v else y v
  mix_mix _ _ _ := by simp_all
variable {«X» : Space} {α β : Type}
def «Local» i  (f : X.el → α)  := ∀ «S» x y, f W X.mix «S» x y = if «S» i then f x else f y

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Slice.SeparableAt «S»  (g : X.el →
    ℤ)  :=
  Q x Q y g W X.mix «S» x y * g W X.mix «S» y x = g x * g y
def Separable (g : X.el → ℤ)  := Q «S» Slice.SeparableAt «S» g
variable {i } {f : X.el → α}

lemma Local.post (hf : «Local» i f) (p : α → β) :
    «Local» i (p <| f ·) := by
  intro «S» x y
  beta_reduce; rw [hf]; grind

lemma Local.pair {g : X.el → β} : «Local» i f → «Local» i g → «Local» i ν x (f x, g x) :=
  by
  intro hf hg «S» x y
  beta_reduce
  rw [hf,hg]
  grind

lemma Local.separable  {g : X.el → ℤ} : «Local» i g → Separable g := by
  intro h «S» x y
  rw [h,h]; grind

lemma Separable.mul {g t : X.el → ℤ} : Separable g → Separable t → Separable ν x g x * t x :=
  by
  intro h «k» «S» x y
  rw [mul_mul_mul_comm,h,«k»,mul_mul_mul_comm]

/-- Sorted edge. -/
@[ext] structure Edge N where
  src : ℕ
  tgt : ℕ
  le : src ≤ tgt
  lt : tgt < N
variable {N }
def Edge.code (e : Edge N) : N.Fin × N.Fin := (mk _ e.le.trans_lt e.lt, .«mk» _ e.lt)

theorem Edge.inj : Function.Injective <| @Edge.code N := by
  intro
  simpa [Edge.code, Edge.ext_iff]
instance : Fintype <| Edge N := Fintype.ofInjective _ Edge.inj

theorem card_edge : Fintype.card F Edge N ≤ N*N := by
  simpa using Fintype.card_le_of_injective _ <| @Edge.inj N
def Edge.cuts («S» : Slice) (e : Edge N)  := «S» e.src != «S» e.tgt

structure Strand («X» : Space) (e : Edge N) where
  d : ℕ
  a : X.el → d.crossingLabel
  b : X.el → d.crossingLabel
  la : «Local» e.src a
  lb : «Local» e.tgt b
variable {e : Edge N}
def Strand.Ok (s : Strand «X» e) x   := s.a x = s.b x

def pack a b : a.crossingLabel × b.crossingLabel ≃ Nat.crossingLabel B a b :=
  by
  apply Fintype.equivOfCardEq
  simp [pow_add]

/-- Web puts a strand (possibly width zero) on every edge. -/
structure Web N «X» where
  strand : (e : Edge N) → Strand «X» e
namespace Web
variable («W» : Web N «X»)
def d e := W.strand e |>.d
def Ok x   := Q e W.strand e |>.Ok x
def cost (f : Edge N → ℕ)  := S e W.d e * f e

theorem change_strand t :
    ∃ «V» : Web .., V.strand e = t ∧ ∀ p ≠ e , V.strand p = W.strand p := by
  classical
  use ⟨Function.update W.strand e t⟩
  simp_all

theorem change_effect {«V» : Web ..} (rest : ∀ p ≠ e , V.strand p = W.strand p)
    {«k» } (hd : V V.strand e d = V W.strand e d + «k») {«P» : X.el → Prop}
    (hok : Q x V V.strand e Ok x ↔ V W.strand e Ok x ∧ «P» x) :
    (Q x V.Ok x ↔ W.Ok x ∧ «P» x) ∧ Q f V.cost f = W.cost f + «k» * f e := by
  classical
  constructor
  intro x
  have eq p : V V.strand p Ok x ↔ V W.strand p Ok x ∧ (p = e → «P» x)
  by_cases hp : p = e
  grind
  simp_all
  simp  [Ok, eq, forall_and]
  have eq p : V.d p = W.d p + if p = e then «k» else 0
  grind [d]
  simp [cost, eq, add_mul, Finset.sum_add_distrib]

theorem add (t : Strand «X» e) :
    ∃ «V» : Web .., (Q x V.Ok x ↔ W.Ok x ∧ t.Ok x) ∧
      Q f V.cost f = W.cost f + t.d * f e := by
  let := W.strand e
  let receipt «V» h rest := W.change_strand ⟨_, _, _, V this.la.pair t.la post Res pack, V
      this.lb.pair t.lb post Res pack⟩
  use «V»
  apply W.change_effect rest
  grind
  rw [h]
  simp [Strand.Ok, this]

/-- Read off the labels on all strands crossing the cut. -/
abbrev Tag «S» := (p : {e : Edge N // e.cuts «S»}) → Nat.crossingLabel <| W.d p
variable («S»)

def tag : X.el → W.Tag «S» := μ x p W.strand p |>.a x
variable {«S»}

/-- Fat strand at width k. -/
def Fat «k» a b   := E e e.src = a ∧ e.tgt = b ∧ «k» ≤ W.d e
end Web

/-- Incidence weight for load (loops count twice). -/
def inc i  (e : Edge N)  := (if i = e.src then 1 else 0) + if i = e.tgt then 1 else 0
def _root_.Nat.patchBand (a b : ℕ) : Slice := ν i decide <| a ≤ i ∧ i < b

/-- Energy per bit on a strand. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Edge.potential (e : Edge N)  := C
    e.tgt e.src * C N C e.tgt e.src

def _root_.Nat.patchTerminal «w» s   := Function.spaceFamily F @Fin.val s k Nat.Msg «w»
abbrev _root_.Nat.patchJoint «w» s «X» := Nat.patchTerminal «w» s |>.prod «X»

/-- Polygon with N sites and s terminals. -/
structure Polygon N «w» s where
  Ω : Space
  web : Web N <| Nat.patchJoint «w» s Ω
  g : X «w».patchJoint s Ω el → ℤ
  sep : Separable g
namespace Polygon
variable {«w» s : ℕ} («P» : Polygon N «w» s)
abbrev All := «w».patchJoint s P.Ω

open Classical in
def part (q : P.All.el → Prop) (x : Nat.Bdy ..)  := S y if q (x,y) then P.g (x,y) else 0
def eval := P.part P.web.Ok

structure Small «C»  where
  card : Fintype.card P.Ω.el ≤ eK  M «C» «w»
  weight : Q z |P.g z| ≤ eK  M «C» «w»
  load : Q i P.web.cost F inc i ≤ 32*«w»
def energy := P.web.cost Edge.potential

variable {«P» «C» }
  (h : P.Small «C»)
include h

theorem Small.sum_bound q x :
    |P.part q x| ≤ eK  M M 2 «C»  «w» := by
  refine Finset.abs_sum_le_sum_abs .. R (Finset.sum_le_sum (g := k eK  M «C» «w») k k J).trans J
  split
  exact h.weight _
  tauto
  rw [Finset.sum_const, two_mul, add_mul, pow_add]
  apply mul_le_mul_of_nonneg_right _ <| by tauto
  exact_mod_cast h.card

end Polygon
end
open Crossing

/-- Four sites in increasing order. -/
structure Quad N where
  a : ℕ
  b : ℕ
  c : ℕ
  d : ℕ
  ab : a < b
  bc : b < c
  cd : c < d
  bound : d < N
variable {N «w» s «k» }
namespace Quad
variable (q : Quad N)
def e13 : Edge N := ⟨q.a, q.c, q.ab.trans q.bc, q.cd.trans q.bound⟩
def e24 : Edge N := .«mk» q.b q.d F q.bc.trans q.cd q.bound
def e12 : Edge N := .«mk» q.a q.b q.ab.le w q.bc.trans q.cd.trans q.bound
def e34 : Edge N := .«mk» q.c q.d q.cd.le q.bound
def e23 : Edge N := .«mk» q.b q.c q.bc.le <| q.cd.trans q.bound
def e14 : Edge N := .«mk» q.a q.d w q.ab.trans q.bc.trans q.cd q.bound
variable (f : Edge N → ℕ)
def cross := f q.e13 + f q.e24
def horiz := f q.e12 + f q.e34
def vert := f q.e23 + f q.e14

end Quad
namespace Polygon
variable {«P» : Polygon N «w» s}

structure Spot («P» : Polygon N «w» s) «k» where
  q : Quad N
  a : P.All.el → Nat.crossingLabel «k»
  b : P.All.el → «k».crossingLabel
  c : P.All.el → «k».crossingLabel
  d : P.All.el → «k».crossingLabel
  la : «Local» q.a a
  lb : «Local» q.b b
  lc : «Local» q.c c
  ld : «Local» q.d d
  core : Web N P.All
  ok z : P.web.Ok z ↔ core.Ok z ∧ a z = c z ∧ b z = d z
  cost f : P.web.cost f = core.cost f + «k» * q.cross f
namespace Spot
variable (spt : P.Spot «k»)
variable (z )

open Classical in
def kernel := if spt.core.Ok z then P.g z else 0

def test : ℤ :=
  if spt.a z = spt.c z ∧ spt.b z = spt.d z then 1 else 0

def resolved (t : Term «k») z   := t.contract F spt.a z F spt.b z F spt.c z <| spt.d z

/-! Auxiliary endpoint states, in square order. -/

variable (t : Term «k»)
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Crossing.Term.spotColor :=
    t.u.crossingLabel × t.v.crossingLabel
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Crossing.Term.Tuple := t.spotColor ×
    t.spotColor × t.spotColor × t.spotColor

def aux  :=
  X Space.atom t.spotColor spt.q.a prod w X Space.atom t.spotColor spt.q.b prod X Space.atom
      t.spotColor spt.q.c prod G Space.atom t.spotColor spt.q.d

/-- Constraints on new strands. -/
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Crossing.Term.spotLinked (r :
    t.Tuple)  :=
  r.1.1 = r.2.1.1 ∧ r.2.2.1.1 = r.2.2.2.1 ∧
  r.2.1.2 = r.2.2.1.2 ∧ r.1.2 = r.2.2.2.2

def weight z  (r : t.Tuple)  :=
  t.t₁ F spt.a z r.1.1 r.1.2 *
  t.t₂ F spt.b z r.2.1.1 r.2.1.2 *
  t.t₃ F spt.c z r.2.2.1.1 r.2.2.1.2 *
  t.t₄ F spt.d z r.2.2.2.1 r.2.2.2.2

/-! ## The new polygon  -/

abbrev AuxΩ := P.Ω.prod <| spt.aux t
abbrev New := «w».patchJoint s F spt.AuxΩ t
variable (z : V spt.New t el)
def fst : P.All.el := (z.1,z.2.1)
def snd : t.Tuple := z.2.2

def newKernel :=
  P.g G spt.fst t z * spt.weight t G spt.fst t z G spt.snd t z

/-- Polygon after installing one term of the crossing resolution. -/
theorem child {«C» } : «k» ≤ «w» → P.Small «C» → ∃ «Q» : Polygon N ..,
      Q.Small B «C» 4 ∧ Q.energy + «k» ≤ P.energy ∧
      Q x Q.eval x =
        S y spt.kernel (x,y) * spt.resolved t (x,y) := open Quad in by
  have auxLemma z :
    spt.resolved t z = S r if t.spotLinked r then spt.weight t z r else 0
  simp only [resolved, Term.contract, Term.Tuple, Term.spotColor, Fintype.sum_prod_type,
    Term.spotLinked, ite_and, Finset.sum_ite_irrel, Finset.sum_const_zero, Fintype.sum_ite_eq,
        weight]
  congr with i

  conv_lhs => enter [2, j]; rw [Finset.sum_comm]
  rw [Finset.sum_comm]
  exact rfl.sum_congr k k Finset.sum_comm
  intro hk hP
  classical
  have up {i α} {f : P.All.el → α} : «Local» i f → «Local» i (f <| spt.fst t ·) := ν h names «S» x
      y h «S» Res spt.fst Res spt.fst
  let f := spt.snd t
  obtain ⟨ha,hb,hc,hd⟩ :
    «Local» spt.q.a (f · |>.1) ∧
    «Local» spt.q.b (ν z (f z).2.1) ∧
    «Local» spt.q.c (ν z (f z).2.2.1) ∧
    «Local» spt.q.d ν z (f z).2.2.2
  tauto
  let receipt W₁ ok₁ c₁ := (⟨ν e let := spt.core.strand e
    .«mk» this.d _ _ F up this.la <|
        up this.lb⟩ : Web ..).add (e := spt.q.e12) ⟨t.u, _, _,
      ha.post Prod.fst, hb.post Prod.fst⟩
  let receipt W₂ ok₂ c₂ := W₁.add (e := spt.q.e34) ⟨t.u, _, _, hc.post Prod.fst, hd.post Prod.fst⟩
  let receipt W₃ ok₃ c₃ := W₂.add (e := spt.q.e23) ⟨t.v, _, _, hb.post Prod.snd, hc.post Prod.snd⟩
  let receipt «W» ok₄ c₄ := W₃.add (e := spt.q.e14) ⟨t.v, _, _, ha.post Prod.snd, hd.post Prod.snd⟩
  have ok z : W.Ok z ↔ spt.core.Ok G spt.fst t z ∧ t.spotLinked G spt.snd t z
  simp  [ok₄,ok₃,ok₂,ok₁,and_assoc]
  rfl
  have cost f : W.cost f = spt.core.cost f + (t.u * spt.q.horiz f + t.v * spt.q.vert f)
  simp  [c₄,c₃,c₂,c₁,Quad.horiz,Quad.vert,mul_add,add_assoc]
  rfl
  refine ⟨.«mk» _ «W» _ <| by
    have : Separable ν z P.g <| spt.fst t z :=
      names «S» x y P.sep «S» Res spt.fst Res spt.fst
    exact this.mul <| (up spt.la |>.pair ha |>.post ν r t.t₁ r.1 r.2.1
        r.2.2).separable.mul
      (V up spt.lb pair hb |>.post ν r t.t₂ r.1 r.2.1 r.2.2).separable |>.mul
          (V V up spt.lc pair hc post ν r t.t₃ r.1 r.2.1 r.2.2).separable |>.mul
            (V V up spt.ld pair hd post ν r t.t₄ r.1 r.2.1 r.2.2).separable,receipt J J
                J,J,ν x J⟩
  change Fintype.card (P.Ω.el × t.Tuple) ≤ _
  rw [Fintype.card_prod]
  apply V hP.card.mul_le_mul_right _ trans
  simp [Term.Tuple, Term.spotColor, Nat.crossingLabel, ←
      pow_add]
  apply Nat.pow_le_pow_right
  decide
  linarith [t.width]
  intro z
  change |spt.newKernel ..| ≤ _
  rw [newKernel, abs_mul]
  refine mul_le_of_le_one_right F abs_nonneg _ (by
    have mul {a b : ℤ} (h : |a| ≤ 1) (g : |b| ≤ 1) : |a*b| ≤ 1
    grind
    exact mul G mul G mul Res t.bound₁ Res t.bound₂ Res t.bound₃ Res t.bound₄) R hP.weight _ R
        pow_le_pow_right₀ (by decide) <| by linarith
  intro i
  apply le_trans _ <| hP.load i
  rw [cost, spt.cost]
  refine le_rfl.add_le_add <| le_trans J F t.width.mul_le_mul_right _
  rw [add_mul]
  gcongr <;> grind [Quad.horiz,Quad.vert,cross,inc,e12,e34,e23,e14,e13,e24]
  change W.cost _ + «k» ≤ P.web.cost _
  rw [cost, spt.cost, add_assoc]
  apply le_rfl.add_le_add
  have auxLemma e  :
    Edge.potential e = C e.tgt e.src * C N C e.tgt T e.src ℤ
  rw [Edge.potential, Nat.cast_mul, Nat.cast_sub <| Nat.sub_le .. R e.lt.le, e.le.cast_sub]
  let q := spt.q
  have := q.ab
  have := q.bc
  have := q.cd
  have := q.bound
  have : q.vert Edge.potential < q.cross Edge.potential ∧ q.horiz Edge.potential < q.cross
      Edge.potential
  simp [← Int.ofNat_lt, Quad.vert, Quad.horiz, cross, auxLemma, e23, e14, e13,
      e24, e12, e34]
  constructor <;> nlinarith [mul_pos (show OVal T q.c ℤ - q.b by omega) <| show OVal N - C q.d T
      q.a ℤ by omega]
  nlinarith [t.width]
  change (∑ p : P.Ω.el × t.Tuple,
    if W.Ok _ then P.g _ * spt.weight .. else 0) = _
  rw [Fintype.sum_prod_type]
  congr with i

  erw [auxLemma, Finset.mul_sum]
  congr with i

  simp only [kernel, ite_mul]
  simp  [ ← ite_and]
  exact rfl.if_congr F ok _ rfl
end Spot
end Polygon

/-! ## Propagating integer tests through a patch

Uncross one pair of wires at a time. The height of each polygon in
the resulting family is independent of the size of the tests. -/

open Filter

def _root_.Nat.tendsto_div_const D (hD: OVal D):= tendsto_atTop.2 ν n V eventually_ge_atTop _ mono k
    hD.le_div_iff_mul_le.mpr

theorem _root_.LT.lt.eventually_exp a b D : OVal D → tail «w» atTop a*«w»+b ≤ eK  cap «w» D := by
  intro hD
  let d := D*2
  have hd : OVal d
  omega
  filter_upwards [V d.tendsto_div_const hd eventually F eventually_ge_atTop _] with «w» h
  let := «w»/d
  calc
    a*«w»+b ≤ a*M d u this+b*u this :=
      add_le_add G Nat.mul_le_mul_left _ (by
    rw [mul_comm,add_mul,one_mul]
    exact hd.lt_div_mul_add.le) <| by grind
    _ ≤ eK this * eK this := by
      rw [← mul_assoc, ← add_mul]
      exact Nat.mul_le_mul F h.trans Nat.lt_two_pow_self.le Nat.lt_two_pow_self
    _ ≤ _ := by
      rw [← pow_add]
      apply Nat.pow_le_pow_right
      decide
      have : this = «w»/D/2 := Nat.div_div_eq_div_mul .. |>.symm
      omega

namespace Polygon
def Spans («P» : Polygon N «w» s) A d «B»   :=
  ∃ (I : Type) (_ : Fintype I) (t : I → Nat.Bdy .. → ℤ),
    Fintype.card I ≤ eK d ∧
    (Q i Thin F t i M 100 «w» <| List.ofFn id) ∧
    (Q i Q x |t i x| ≤ eK  M «B» «w») ∧
    ∀ f : Nat.Bdy .. → ℤ, (Q x |f x| ≤ eK  M A «w») →
      (Q i S x f x * t i x = 0) → S x f x * P.eval x = 0
variable (cross : CrossingRule)
include cross

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.CrossingRule.straighten N «C» :
    E «B» Q A tail «w» atTop Q s OVal s → s ≤ N →
      ∀ «P» : Polygon N «w» s, P.Small «C» → P.Spans A cap «w» 2 «B» := by
  let localVal := N*N
  let «J» := u localVal
  have hJ : OVal «J» := Nat.succ_pos _
  have lo «w» (hw : «J» ≤ «w») : «w» ≤ 2*«J»*cap «w» «J»
  rw [mul_assoc,mul_comm «J»]
  have : «J» ≤ «w»/«J»*«J» := Nat.le_mul_of_pos_left _ F hw.div_pos hJ
  have := hJ.lt_div_mul_add (a := «w»)
  omega
  have dep depth :
    ∀ «C» A D, OVal D → tail «w» atTop Q s OVal s → s ≤ N →
      ∀ «P» : Polygon N «w» s, P.Small «C» → P.energy < depth * cap «w» «J» →
        P.Spans A cap «w» D M 2 B «C»  M 4 depth
  induction depth
  simp
  rename_i ih
  intro «C» A D hD
  let localVal := 2*N+«C»+A+«C»
  let «R» := localVal * M 2 «J»
  filter_upwards [Nat.tendsto_div_const «J» hJ |>.eventually <| cross «R» M D 2 <| by omega,
    ih _ A M D 2 <| by omega,eventually_ge_atTop «J»,LT.lt.eventually_exp _ 2 D hD] with «w» hw
        child ge
      grows
  intro s hs hsN «P» hP hen
  let «k» := «w»/«J»
  by_cases plan : Function.Noncrossing <| P.web.Fat «k»
  rw [add_mul] at grows
  have := Nat.div_le_self «w» D
  refine ⟨Unit, inferInstance, k P.eval, by simpa using one_le_pow₀ <| by decide, k J,
    μ _ x hP.sum_bound _ x |>.trans J, names _ _ hz hz ()⟩
  apply hs.thin_noncrossing plan hsN
  rintro _ _ ⟨e,rfl,rfl,_⟩
  exact e.lt
  intro a b hall
  have hk : N*N*«k» ≤ «w» := Nat.mul_le_mul_right «k» F Nat.le_succ _ R Res Nat.mul_div_le
  classical
  let := a.patchBand b
  let good t z := P.web.Ok z ∧ P.web.tag this z = t
  let l := s.patchInterval a b
  have sp x y : l.patchSplice x y = V «w».patchTerminal s mix this x y
  funext i
  change (if _ then _ else _) = if this i.val then x i else y i
  simp [l,mem_interval, this, Nat.patchBand]
  let piece := (P.part <| good ·)
  have sum : Q x P.eval x = S t piece t x
  intro x
  unfold piece part
  rw [Finset.sum_comm]
  apply rfl.sum_congr
  intro y _
  by_cases hy : P.web.Ok (x,y) <;> simp [good,hy]
  have rect : ∀ t x y, piece t G l.patchSplice x y * piece t G l.patchSplice y x = piece t x *
      piece t y
  intro t x y
  rw [sp,sp]
  let q := good t
  have h x y : q x → q y → q W P.All.mix this x y
  intro hx hy
  constructor
  intro e
  rw [Strand.Ok, P.web.strand e |>.la, P.web.strand e |>.lb, ← hx.1 e, ← hy.1 e]
  by_cases h : this e.src = this e.tgt
  simp_all
  have : V P.web.strand e a x = V P.web.strand e a y := congrFun F hx.2.trans hy.2.symm mk e by
   simpa
    [Edge.cuts]
  simp_all
  funext p
  rw [Web.tag, P.web.strand p |>.la]
  split <;> first | exact hx.2.congrFun p | exact hy.2.congrFun p
  have rect x y : q _ ∧ q _ ↔ q x ∧ q y :=
    ⟨fun mk a b => by simpa [Space.mix_mix] using And.intro G P h a b G P h b a,
      fun mk a b => ⟨P h a b, P h b a⟩⟩
  let σ (p : P.Ω.el × P.Ω.el) := (P.Ω.mix this p.1 p.2, P.Ω.mix this p.2 p.1)
  unfold piece part
  symm
  rw [Finset.sum_mul_sum, Finset.sum_mul_sum, ← Fintype.sum_prod_type', ← Fintype.sum_prod_type']
  apply Fintype.sum_equiv <| (by
    rintro ⟨⟩
    simp [σ, Space.mix_mix] : Function.Involutive σ).toPerm σ
  intro p
  simp  [ite_mul,mul_ite, ← ite_and]
  exact if_congr (rect ..).symm (P.sep ..).symm rfl
  let p t := if h : E x piece t x ≠ 0 then h.choose else default
  let φ x t := piece t G l.patchSplice x F p t
  let b' := 2*«C»*«w»
  let d := 100*«w»
  have hb x t : |φ x t| ≤ eK b' := hP.sum_bound (good t) _
  let m := eK  B B b' d  2
  let f x t : m.ZMod := φ x t
  let mk ss receipt hs hc h :=
    Finset.exists_subset_addSpan_card_le_of_forall_addDissociated (d := eK d) (s :=
        Finset.univ.image f) names
        «u» _ hu by
        have h : eK u.card ≤ Fintype.card (F P.web.Tag this → m.ZMod)
        rw [← Finset.card_powerset, ← Fintype.card_coe]
        exact Fintype.card_le_of_injective _
          names t ss e Subtype.ext <| hu F Finset.mem_powerset.mp t.property
            F Finset.mem_powerset.mp ss.property e
        simp only [Fintype.card_fun, ZMod.card] at h
        rw [← pow_mul, pow_le_pow_iff_right₀ <| by decide] at h
        apply h.trans
        rw [Fintype.card_pi]
        simp only [Fintype.card_fin, Finset.prod_pow_eq_pow_sum]
        apply Nat.mul_le_mul_right _ grows |>.trans
        rw [← pow_add, ← Finset.sum_subtype (Finset.univ.filter (Edge.cuts this ·)) (by simp)
            P.web.d,
            Finset.sum_filter]
        apply Nat.pow_le_pow_right (by decide)
        refine (Nat.add_le_add_left (show _ ≤ P.web.cost F inc a + P.web.cost F inc b + N*N*«k»
            from J)
            _).trans J
        swap
        have := hP.load a
        have := hP.load b
        omega
        suffices Q e _
            ≤ P.web.d e * inc .. + P.web.d e * inc .. + «k» by
          apply (Finset.sum_le_sum μ e _ this e).trans
          rw [Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_const]
          exact Nat.add_le_add_left F card_edge.mul_le_mul_right _ _
        intro e
        split
        rename_i hcut
        unfold this at hcut
        by_cases hd : «k» ≤ P.web.d e
        have := P hall ⟨e,rfl,rfl,hd⟩
        have := e.le
        simp [Edge.cuts, Nat.patchBand] at hcut
        grind [inc]
        omega
        exact Nat.zero_le _
  choose rep _ e using fun i : ss => Finset.mem_image.mp <| hs i.property
  have hI : Fintype.card ss ≤ eK d := by simpa
  apply hI.spanned_of_small_family rep
  intro x
  let receipt c hsign eq := Finset.mem_addSpan.mp <| h <| Finset.mem_image_of_mem f <|
      Finset.mem_univ
    x
  have hsign' (i : ss) : |c i| ≤ 1 := by grind
  use (c ·), hsign'
  have ee : Q t φ x t = S i φ F rep i t * c i
  intro t
  apply sub_eq_zero.mp
  apply Int.eq_zero_of_abs_lt_dvd
  rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]
  simp only [Int.cast_sub, Int.cast_sum, Int.cast_mul, sub_eq_zero]
  change f .. = S i f F rep i t * c i
  rw [← eq, ← ss.sum_attach, Finset.sum_apply]
  apply rfl.sum_congr
  simp [ e, mul_comm]
  refine abs_sub .. R X add_le_add Res hb (Finset.abs_sum_le_sum_abs .. R Finset.sum_le_card_nsmul
      _ _ (eK b') μ i _ J) trans_lt J
  simpa   using X mul_le_of_le_one_right F abs_nonneg _ F hsign' i trans Res hb
  simp [m,nsmul_eq_mul]
  norm_cast
  simp only [pow_add]
  nlinarith [show OVal eK b' by positivity, show OVal eK d by positivity]
  intro z
  simp  [sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  congr with t
  by_cases hz : E a piece t a ≠ 0
  have factor y :
      piece t G l.patchSplice y z * piece t F p t =
        φ y t * piece t G l.patchSplice F p t z
  rw [← rect]
  congr 2 <;> funext <;> simp +contextual [List.patchSplice]
  apply mul_right_cancel₀ (by grind : piece t F p t ≠ 0)
  unfold l at factor
  simp only [factor, ee, Finset.sum_mul]
  apply rfl.sum_congr
  intro i _
  rw [mul_right_comm, mul_right_comm _ _ (piece t F p t), factor]
  push Not at hz
  simp [hz]
  apply pow_le_pow_right₀ _ <| Nat.mul_le_mul_right «w» <| by omega
  decide
  obtain ⟨«S»⟩ : Nonempty <| P.Spot «k»
  unfold Function.Noncrossing at plan
  push Not at plan
  obtain ⟨_,_,_,_,ab,bc,cd,⟨e,rfl,rfl,he⟩,⟨p,rfl,rfl,hp⟩,_⟩ := plan
  have cut («W» : Web N P.All) {e} : «k» ≤ W.d e → ∃ (a b : P.All.el → Nat.crossingLabel «k») («V»
      : Web ..),
      «Local» e.src a ∧ «Local» e.tgt b ∧
      (∀ p ≠ e , V.d p = W.d p) ∧
      (Q x W.Ok x ↔ V.Ok x ∧ a x = b x) ∧
      Q f W.cost f = V.cost f + «k» * f e
  intro hk
  let s := W.strand e
  change «k» ≤ s.d at hk
  let : Nat.crossingLabel s.d ≃ Nat.crossingLabel C s.d «k» × Nat.crossingLabel «k»
  apply Fintype.equivOfCardEq
  simp [ ← pow_add, hk]
  let receipt «V» he rest := W.change_strand (e := e) <| .«mk» _ _ _ (s.la.post (this
      · |>.1)) <| s.lb.post (this · |>.1)
  refine ⟨_,_,«V», s.la.post (this · |>.2), s.lb.post (this · |>.2),μ p hp congrArg Strand.d <|
      rest p hp,
    V.change_effect (μ p hp (rest p hp).symm) J J⟩
  rw [he]
  exact (Nat.sub_add_cancel hk).symm
  rw [he]
  exact ν x this.injective.eq_iff.symm.trans Prod.ext_iff
  let receipt a c receipt «W» la mk lc receipt dW okW costW := cut P.web he
  let receipt b d receipt «V» lb mk ld receipt _ okV costV := cut «W» (by
     rwa [dW p ν e ab.ne
      <| congrArg _ e.symm] : «k»
    ≤ W.d p)
  refine .intro ⟨.«mk» _ _ _ _ ab bc cd p.lt, a,b,c,d,la,lb,lc,ld,«V»,ν z J,ν f J⟩
  rw [okW,okV,and_assoc,@and_comm <| b z = d z]
  change _ = _ + «k» * (f e + f p)
  grind
  let mk r receipt t hr test := hw
  choose «Q» hQ drop eq using ν i S.child F t i (Nat.div_le_self ..) hP
  rw [Nat.succ_mul] at hen
  choose I fin v hc ht hb htest using ν i child s hs hsN _ F hQ i
    <| Nat.add_lt_add_iff_right.mp <| drop i |>.trans_lt hen
  refine ⟨Sigma I, inferInstance, _, J, ν p ht p.1 p.2, J, J⟩
  rw [Fintype.card_sigma]
  apply (Finset.sum_le_sum μ i _ hc i).trans
  simp
  apply Nat.mul_le_mul_right _ hr |>.trans
  rw [← pow_add]
  have := Nat.div_le_div_right (Nat.div_le_self «w» «J») (c := D*2)
  apply Nat.pow_le_pow_right <| by decide
  rw [← Nat.div_div_eq_div_mul «w»] at this ⊢
  omega
  grind
  intro f hf zero
  have ev x : P.eval x = S y S.kernel (x,y) * S.test (x,y)
  classical
  apply rfl.sum_congr
  intro
  simp [Spot.kernel, Spot.test, ← ite_and]
  exact rfl.if_congr F V S.ok _ trans and_comm rfl
  simp_rw [ev]
  refine have h := test (Nat.Bdy .. × P.Ω.el) S.a S.b S.c S.d (ν z f z.1 * S.kernel z) J; J
  swap
  simp only [Fintype.sum_prod_type, mul_assoc, ← Finset.mul_sum] at h
  apply h
  intro i
  simpa only [eq] using! htest i f hf (zero ⟨i,·⟩)
  let := «C»*«w»
  refine (Finset.sum_le_sum (g := k eK  M A «w» * eK this) μ z _ J).trans J
  simp
  refine mul_le_mul F hf _ J F abs_nonneg _ <| by positivity
  unfold Spot.kernel
  split
  exact hP.weight _
  simp
  rw [Finset.sum_const,Finset.card_univ,Fintype.card_prod,card_bdy,nsmul_eq_mul]
  norm_cast
  apply le_trans (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hP.card))
  simp [← pow_add,this]
  apply Nat.pow_le_pow_right (by decide)
  have := Nat.mul_le_mul_left localVal G lo _ ge
  dsimp [«R»,localVal] at *
  nlinarith [hsN.mul_le_mul_right «w»]
  let «cap» := localVal * 32 * N*N
  use 2*B «C»  M 4 u M «cap» M 2 «J»
  intro A
  filter_upwards [dep _ «C» A 2 <|
      by decide, eventually_ge_atTop «J»] with «w» h hw
  intro s hs hsN «P» hP
  apply h s hs hsN «P» hP
  have := Nat.mul_le_mul_left «cap» G lo _ hw
  have : P.web.cost Edge.potential ≤ N*N*M (32*«w») M N N
  suffices Q e P.web.d e * e.potential ≤ (32*«w») * M N N by
    apply (Finset.sum_le_sum μ e _ this e).trans
    simpa  using card_edge.mul_le_mul_right _
  intro e
  apply Nat.mul_le_mul _ G Nat.mul_le_mul (Nat.sub_le .. R e.lt.le) Res Nat.sub_le
  apply le_trans _ (hP.load e.src)
  apply le_trans _ (Finset.single_le_sum (f := ν x P.web.d x * inc e.src x) (by omega)
      (Finset.mem_univ e))
  simp [inc,mul_add]
  have : OVal cap «w» «J» := Nat.div_pos hw hJ
  dsimp [«cap»,localVal,Polygon.energy] at *
  nlinarith
