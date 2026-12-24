import OAI.NumberTheory.Transcendence.Tensor.Diagonal.DSLLift
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.DiskBasic
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.GrammarSpec
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
A grid can use the very same helper columns as the short-address challenge.
Both directions carry copies of one transcript. The diagonal cells equate
the two copies, and each other cell tests a two-column projection.
-/

noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
open  Classical
structure RealizationLoom {α : Type} {b } (lab : α → Fin b → Bool) (wt : α → ℤ) n m where
  le : b ≤ u m
  Word : Type
  [finite : Finite Word]
  ok : Fin _ → Fin _ → Word → Word → Prop
  bit : Word → Bool
  score : Word → ℤ
  small : Q v V score v natAbs ≤ 1
  row : α → Fin u n → Word
  col : α → Fin _ → Word
  inj : row.Injective
  valid : ∀ a i j, ok i j G row a i <| col a j
  onto : Q «u» Q v (Q i Q j ok i j F «u» i <| v j) → E a row a = «u» ∧ col a = v
  score_col : Q a Q j score G col a j = wt a
  bit_col : Q a Q j bit G col a F le.castLE j = lab a j
attribute [instance] RealizationLoom.finite

/-! ## Realizing the pairwise checks on a rectangular grid  -/

namespace LoomGrid
variable {n m b}
abbrev _root_.Nat.loomGridV n m := Fin u n × Fin u m

/-- Horizontal and vertical edges. -/
def turn : Dart F n.loomGridV m → Dart G Nat.loomGridV n m
  | ((i,j),0) => i.cases ((0,j),0) ν i ((i.castSucc,j),2)
  | ((i,j),1) => j.lastCases ((i,m.last),1) ν j ((i,j.succ),3)
  | ((i,j),2) => i.lastCases ((n.last,j),2) ν i ((i.succ,j),0)
  | ((i,j),3) => j.cases ((i,0),3) ν j ((i,j.castSucc),1)
attribute [local simp] turn
def _root_.Nat.loomGridGrid n m : Map <| Nat.loomGridV n m := by
  use turn
  intro mk ⟨i, j⟩ p
  fin_cases p
  cases i using Fin.cases <;> simp
  cases j using Fin.lastCases <;> simp
  cases i using Fin.lastCases <;> simp
  cases j using Fin.cases <;> simp

@[simp] theorem flip : X Nat.loomGridGrid n m flip = turn := rfl

/-! ### Disk calculation by sweeping rows  -/
open Map

def _root_.LE.le.loomGridStart : b ≤ u m → b.Fin → Nat.loomGridV n m := μ hb «k» (0, hb.castLE «k»)

def _root_.Nat.loomGridV.loomGridTerminal b (v : Nat.loomGridV n m) : Option <| Fin b :=
  if h : v.1 = 0 ∧ v.2.val < b then some ⟨v.2,h.2⟩ else none
theorem _root_.LE.le.terminal_iff hb (v : Nat.loomGridV n m) «k» :
    v.loomGridTerminal b = some «k» ↔ v = LE.le.loomGridStart hb «k» :=
        by grind [Nat.loomGridV.loomGridTerminal, LE.le.loomGridStart, Prod.ext]
theorem _root_.LE.le.loomGridPanel (hb : b ≤ u m) : Nat.loomGridGrid n m |>.Panel <|
    Nat.loomGridV.loomGridTerminal b where
  preconn := by
    have h i j : V n.loomGridGrid m Reach 00 (i,j)
    induction i using Fin.induction
    induction j using Fin.induction
    rfl
    rename_i j ih
    apply ih.trans
    simpa using Nat.loomGridGrid .. |>.reach_flip ((0,j.castSucc),1)
    rename_i i ih
    apply ih.trans
    simpa using Nat.loomGridGrid .. |>.reach_flip ((i.castSucc,j),2)
    exact μ ij iq' h .. |>.symm.trans Res h
  each «k» := by simp [hb.terminal_iff]
  stub := by
    rintro ⟨⟩ h
    simp_all [Nat.loomGridV.loomGridTerminal]
  disk_of r hr := by
    rw [funext ν «k» Res hb.terminal_iff F hr «k»]
    have sweep {m} («u» r d l : Fin _ → Map.Plane) : (Q j «u» j + r j + d j + l j = 0) → (∀ j :
      m.Fin, l j.succ = - r j.castSucc) → r F Fin.last m = 0 → (List.ofFn «u» ++
      V List.ofFn d reverse).sum + l 0 = 0 ∧
      S j List.mapArea [«u» j,r j,d j,l j] = List.mapArea (List.ofFn «u» ++ V List.ofFn d reverse)
    have aux «u» r d l closed  «X» (h : X.sum = r) :
      («u» :: «X» ++ [d]).sum + l = 0 ∧
      List.mapArea [«u»,r,d,l] + «X».mapArea = List.mapArea («u» :: «X» ++ [d])
    constructor
    simpa [h, ← add_assoc]
    simp [area_cons, area_append, h, eq_neg_of_add_eq_zero_right closed, Plane.wedge]
    ring
    intro closed adjacent right
    induction m
    simpa  using P aux _ _ F closed 0 [] right.symm
    rename_i ih
    let mk hs ha := P P ih
      (closed ·.succ) (adjacent ·.succ) right
    rw [adjacent, add_neg_eq_zero] at hs
    rw [Fin.sum_univ_succ, ha]
    simpa using P P aux F closed 0 _ hs
    intro «u» hu
    let A i p := List.mapArea <| List.ofFn ν j «u» ((i,j),p)
    have hrow i : S j «u».vertexArea (i,j) = A .. - A ..
    obtain ⟨hs,ha⟩ := P P sweep
      ν j by simpa [Fin.sum_univ_four] using hu.sum (i,j)
      (ν j by
        simpa using hu.neg ((i,j.castSucc),1) <| by simp) <| hu.zero
        ((i,Fin.last m),1) (by simp) <| by simp
    rw [hu.zero _ (by simp) <| by simp, add_zero, List.sum_append] at hs
    simp [-List.ofFn_succ,area_append,hs.eq_neg_of_add_eq_zero_left] at ha
    rwa [sub_eq_add_neg]
    have hstep (i : n.Fin) : A i.succ 0 = A i.castSucc 2
    unfold A
    symm
    rw [← area_map_neg _, List.map_ofFn]
    congr 2
    funext j
    symm
    simpa using hu.neg ((i.castSucc,j),2) <| by simp
    have pref {b t} f (hb : b ≤ t) (h : Q j b ≤ j.val → f j = 0) :
      List.mapArea F List.ofFn f = List.mapArea F List.ofFn (f <| Fin.castLE hb ·)
    obtain ⟨«k»,rfl⟩ := hb.exists_eq_add_of_le
    simp [List.ofFn_add, h,area_append]
    rw [totalArea_eq, Fintype.sum_prod_type]
    simp_rw [hrow]
    rw [Finset.sum_sub_distrib, Fin.sum_univ_succ,
      Fin.sum_univ_castSucc _, (by
      unfold A
      rw [pref _ F Nat.zero_le _ μ j _ hu.zero _ (by simp) (by simp)]
      simp : A _ 2 = 0)]
    simp [hstep]
    apply pref ..
    intro j hj
    apply P hu.zero <| by simp
    simp [LE.le.loomGridStart]
    grind

/-! ### Installing a loom  -/

variable {α} {lab : α → Fin b → Bool} {wt}
  (L : RealizationLoom lab wt n m)

abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.RealizationLoom.loomGridState (v :
    Nat.loomGridV ..) := {q : L.Word × L.Word // L.ok v.1 v.2 q.1 q.2}
def name {«X» : Type} [Finite «X»]  :=
  Finite.equivFin «X» |>.toEmbedding.trans Fin.valEmbedding

/-- Carry column word on vertical edges, row word on horizontal edges. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.RealizationLoom.loomGridLabel {v } (s :
    L.loomGridState v) (p : Port)  :=
  if p = 0 ∨ p = 2 then name s.val.2 else name s.val.1
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.RealizationLoom.loomGridRule (v :
    n.loomGridV m) : LocalRule := ⟨L.loomGridState v,
    μ s p (L.loomGridLabel s p, L.loomGridLabel s p),
    ν s if v = (0,0) then L.score s.val.2 else 1⟩

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.RealizationLoom.loomGridSlab : Slab b :=
    ⟨_,
    _,
    _,
    L.le.loomGridPanel,
    L.loomGridRule,
    μ _ s L.bit s.val.2⟩

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.RealizationLoom.loomGridRun : α → Q v
    L.loomGridState v := μ a v mk (L.row .., L.col ..) L.valid a ..
def valid («u» : Q v RealizationLoom.loomGridState ..)  := Nat.loomGridGrid .. |>.Match F
    L.loomGridRule.messages «u»

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.RealizationLoom.loomGridSmall {«w» }
    (h : Nat.card L.Word ≤ eK «w») : L.loomGridSlab.Small M u n u m <| «w»+«w» where
  size := by
    change Nat.card Res Nat.loomGridV ≤ _
    simp
  small (v : Nat.loomGridV ..) := by
    have hl (s : RealizationLoom.loomGridState ..) p : RealizationLoom.loomGridLabel .. < eK  B «w»
        «w»
    unfold RealizationLoom.loomGridLabel
    have lt x := Finite.equivFin _ x |>.isLt.trans_le F h.trans G Nat.pow_le_pow_right (by decide)
        F «w».le_add_right «w»
    split <;> exact lt _
    refine ⟨J, hl, hl, J⟩
    apply V Subtype.val_injective.card_le_card_of_injective _ trans
    rw [Nat.card_prod, pow_add]
    nlinarith
    intro s
    change |if v = 00 then L.score s.val.2 else 1| ≤ 1
    have := L.small s.val.2
    grind
end LoomGrid

open LoomGrid in
/-- The slab for a fast weighted enumeration. Width tracks bit locality,
not total derivation size. -/
theorem Codec.Fast.slab {α } {c : Codec α} {«w» «k» b } (h : c.Fast «w» «k»)
    {lab } (hl : Codec.word _ |>.Easy «w» c.src «k» lab)
    {wt}: Digits «w» c.src «k» wt → (Q a |wt a| ≤ 1) → ∃ s: Slab b,s.Small
        (B B b «k» 6^4) B M 2 «w» 16 ∧
      Q x s.value x = ∑ᶠ a, if lab a = x then wt a else 0 := by
  intro hw hs
  let m := u B 2 b*u «k»
  have hb : b ≤ u m
  unfold m
  nlinarith
  have hm : «k» + B 2 b*«k» ≤ u m
  unfold m
  nlinarith
  have auxLemma : ∃ L : RealizationLoom lab wt m m, Nat.card L.Word ≤ eK B G max 4 «w» 4
  let e := c.intoFin <| show c.len ≤ u m by have := h.len_le; omega
  let f := hb.castLEEmb
  let z a : Nat.Signed 0 := mk (wt a) by grind
  let out a  := Sum.elim w V Nat.codecSigned 0 val z a <| lab a
  have bits i : Bit «w» c.src «k» (out · i)
  rcases i with i|i
  exact hw i.val
  exact hl i
  let receipt D hD sub := V Makes.range bits extend c.coords_pull_val.symm.subset
  obtain ⟨H,force⟩ := le_rfl.helpers F V h.test.bit.union hD mono (by simpa   : «k» +
    Nat.card (Fin 2 ⊕ Fin b)*«k» ≤ u m) _
  let r a i  := (H F c.val a i, c.patch e a i, word _ |>.patch f F lab a i, z a)
  have input a i : (r ..).2.1 = c.val a i := Function.Embedding.patch_apply ..
  use ⟨hb,
      _,
      fun i j «u» v => E a r a i = «u» ∧ r a j = v,
      ν v v.2.2.1,
      _,
      ν v v.2.2.2.property,
      r,
      r,
      names a b he c.inj <| funext ν i by rw [← input, he, input],
      (by tauto),
      J,
      k k rfl,
      k k Function.Embedding.patch_apply ..⟩, by
        have h : Nat.card F Nat.Signed 0 ≤ 4
        apply Nat.card_le_card_of_injective _ V Nat.codecSigned 0 inj |>.trans
        change Nat.card (Fin 2 → Bool) ≤ 4
        simp
        simp [Nat.card_prod,Nat.card_fun,pow_add]
        omega
  intro «u» v huv
  have := funext ν i by
    let receipt a x y := huv i i
    exact x.symm.trans y
  subst v
  let «E» i := {x | E a c.val a = x ∧ r a i = «u» i}
  have inter i j : «E» i ∩ «E» j |>.Nonempty
  obtain ⟨a,h₁,h₂⟩ := huv ..
  exact ⟨_, receipt a rfl h₁, a,rfl,h₂⟩
  let := ν i («u» <| e i).2.1
  obtain ⟨trace, determined⟩ := force «E» inter this (by
    rintro _ (⟨i,rfl⟩|⟨b,rfl⟩)
    use e i
    rintro _ ⟨a,rfl,ha⟩
    exact input .. |>.symm.trans <| by tauto
    tauto) _ <| by
    intro i
    use i
    rintro _ ⟨a,rfl,ha⟩
    exact congrArg Prod.fst ha
  let mk a ha := (by
    let mk i hi := determined _ <| .inl rfl
    obtain ⟨_,ht,⟨a,rfl,_⟩⟩ := inter i i
    exact decide_eq_decide.mp G hi _ ht (by tauto) : this ∈ Set.range c.val)
  have agrees j i : E t r t j = «u» j ∧ out t i = out a i
  let receipt d hd he := sub <| Set.mem_range_self i
  let mk l hl := determined _ <| .inr hd
  obtain ⟨_,ht,⟨t,rfl,ht'⟩⟩ := inter ..
  use t, ht', he.congrFun t |>.symm.trans <| hl _ ht R congrArg d ha.symm R he.congrFun a
  suffices r a = «u» from receipt a this this
  funext j
  apply Prod.ext _ G Prod.ext J Res Prod.ext
  change H _ j = _
  exact ha ▸ trace.congrFun j
  by_cases hj : j ∈ Set.range e
  obtain ⟨i,rfl⟩ := hj
  rw [input,ha]
  let receipt t ht _ := huv j j
  rw [← ht]
  simp [r, patch, Function.extend_apply' _ _ _ hj]
  by_cases hj : j ∈ Set.range f
  obtain ⟨i,rfl⟩ := hj
  obtain ⟨t,ht,hout⟩ := agrees _ <| .inr i
  exact ht ▸ (Function.Embedding.patch_apply .. R hout.symm.trans (Function.Embedding.patch_apply
      (c := word _) ..).symm)
  let receipt t ht _ := huv j j
  rw [← ht]
  simp [r,patch]
  erw [P Function.extend_apply' _ hj, P Function.extend_apply' _ hj]
  apply Nat.codecSigned 0 |>.inj
  funext i
  let receipt t ht hout := agrees j <| .inl i
  exact ht ▸ hout.symm
  let mk L hL := auxLemma
  refine receipt _ G V L.loomGridSmall hL mono J (by omega) J
  rw [← sq, show 4 = 2*2 from rfl, pow_mul]
  apply Nat.pow_le_pow_left
  unfold m
  nlinarith
  intro x
  have aux (f : _ → ℤ) (hz : ∀ x ∉ Set.range L.loomGridRun, f x =
      0) : ∑ᶠ x, f x = ∑ᶠ y, f F L.loomGridRun y
  rw [← finsum_mem_range (g := L.loomGridRun) (names a b h L.inj F funext ν i congrArg (·.val.1) F
      h.congrFun (i,0))]
  congr with x
  by_cases h : x ∈ Set.range L.loomGridRun <;> simp [h,hz]
  unfold Slab.value
  refine (aux _ μ «u» hu ite_eq_right ν h hu J).trans <| finsum_congr J
  have h : valid L «u» := h.1
  let x i := («u» (i,0)).val.1
  let y j := («u» (0,j)).val.2
  have hx i j : («u» (i,j)).val.1 = x i
  induction j using Fin.induction
  rfl
  rename_i t ih
  have := h ((i,t.castSucc),1)
  simp [turn] at this
  exact Eq.trans (name.injective G congrArg Prod.fst this) ih
  have hy i j : («u» (i,j)).val.2 = y j
  induction i using Fin.induction
  rfl
  rename_i t ih
  have := h ((t.castSucc,j),2)
  simp [turn] at this
  exact Eq.trans (name.injective G congrArg Prod.fst this) ih
  obtain ⟨a,hx',hy'⟩ := L.onto x y <| by
    intro i j
    rw [← hx .., ← hy ..]
    exact «u» (i,j) |>.property
  use a, funext <| fun (i,j) => Subtype.ext <| Prod.ext (hx'.congrFun i R hx .. |>.symm) <|
      hy'.congrFun j R hy .. |>.symm

  intro a
  simp  [show L.loomGridSlab.G.Match F L.loomGridSlab.rule.messages _ from (by
      intro mk ⟨i, j⟩ p
      fin_cases p
      cases i using Fin.cases <;> rfl
      cases j using Fin.lastCases <;> simp [turn] <;> rfl
      cases i using Fin.lastCases <;> simp [turn] <;> rfl
      cases j using Fin.cases <;> rfl : valid L <| RealizationLoom.loomGridRun L a), true_and]
  change @ite ℤ (Q v Q «k» Nat.loomGridV.loomGridTerminal b v = some «k» → L.bit _ = x «k»)
    F Classical.propDecidable _
    (∏ᶠ v , if v = (0,0) then L.score _ else 1) 0 = _
  rw [P finprod_eq_single μ _ hv hv.ite_eq_right]
  simp_rw [L.le.terminal_iff]
  apply if_congr _ Res L.score_col rfl
  use ν h funext ν «k» L.bit_col .. |>.symm.trans <| h _ «k» rfl
  rintro rfl v «k» rfl
  exact L.bit_col ..
