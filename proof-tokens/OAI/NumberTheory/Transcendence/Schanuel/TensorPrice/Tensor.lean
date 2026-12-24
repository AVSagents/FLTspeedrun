import OAI.NumberTheory.Transcendence.Tensor.Layout.Restrictions
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Transcendence.Schanuel.TensorPrice
open Tensor
  Classical
variable {K «S» S' S'' I «X» Y} [Field K]
/-- A raw tensor. -/
structure Raw (K «S» : Type) [Field K] where
  «X» : Type
  [finite : Finite «X»]
  lay : Layout «S» «X»
  val : «X» → K
attribute [instance] Raw.finite
variable {r s  : Raw K «S»}
namespace Raw
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Layout.rawOf [Finite «X»] (L : Layout «S» «X»)
    («T» : «X» → K) : Raw K «S» := .«mk» «X» L «T»
def Iso (r s : Raw K «S»)  := ∃ e : r.X ≃ s.X, r.lay.Local s.lay e ∧ Q x r.val x = s.val F e x

lemma Iso.symm : r.Iso s → s.Iso r := ν h let receipt e he hv := h
  receipt e.symm he.symm by
    simp_all

lemma Iso.zero : r.Iso s → s.val = 0 → r.val = 0 := μ h z let receipt _ _ hv := h
  funext (by simp_all)

def Rel (r s : Raw K «S») := r.Iso s ∨ r.val = 0 ∧ s.val = 0

lemma Rel.symm (h : r.Rel s) : s.Rel r := h.imp Iso.symm And.symm

def isoSetoid K «S» [Field K] : Setoid <| Raw K «S» := ⟨Rel, ν r .inl receipt F Equiv.refl _
    r.lay.local_id k rfl, Rel.symm, μ h g by
  rcases g with g|z
  exact h.imp (ν i let receipt e he hv := i
    let receipt f hf hw := g
    receipt F e.trans f F hf.comp he by simp_all) ν zz mk zz.1 g.symm.zero zz.2
  exact .inr mk (h.elim (·.zero z.1) And.left) z.2⟩
end Raw

/-- Object (modulo local permutations, or both zero). -/
def Obj K «S» [Field K] := Quotient <| Raw.isoSetoid K «S»
def Raw.obj (r : Raw K «S») : Obj K «S» := Quotient.mk _ r
lemma Raw.obj_eq : r.obj = s.obj ↔ r.Rel s :=
  mk Quotient.exact @Quotient.sound _ Res Raw.isoSetoid r s

@[elab_as_elim]
lemma Obj.induct {motive : Obj .. → Prop} (o : Obj K «S») («mk» : Q r motive <| Raw.obj r) :
    motive o := o.inductionOn «mk»
lemma Obj.exists_rep o : ∃ r : Raw K «S», r.obj = o := o.mk_surjective

/-! ### Commutative monoid -/

abbrev Raw.one K «S» [Field K] : Raw K «S» := Layout.rawOf G .subsingle «S» Unit k 1
abbrev Raw.prod (r s : Raw K «S») : Raw K «S» := Layout.rawOf F r.lay.prod s.lay F r.val.tensorTmul
    s.val

instance : One <| Obj K «S» := ⟨Raw.one .. |>.obj⟩
instance : Mul <| Obj K «S» where
  mul := Quotient.lift₂ (μ r s r.prod s |>.obj) <| by
    intro r s r' s' h g
    rw [Raw.obj_eq]
    rcases h with ⟨e,he,hv⟩ | ⟨a,b⟩
    rcases g with ⟨f,hf,hw⟩ | ⟨a,b⟩
    exact .inl receipt F e.prodCongr f (names i _ _ ν h mk G he i h.1 hf i h.2)
      by simp_all
    all_goals right; constructor <;> funext x <;> simp_all

@[simp] lemma Raw.one_obj : X Raw.one K «S» obj = 1 := rfl
@[simp] lemma Raw.prod_obj (r s : Raw K «S») : V r.prod s obj = r.obj * s.obj := rfl
instance : CommMonoid <| Obj K «S» where
  one_mul x := by
    induction x using Obj.induct
    apply Quotient.sound
    exact .inl receipt Res Equiv.uniqueProd (k by simp) k one_mul _
  mul_one x := by
    induction x using Obj.induct
    apply Quotient.sound
    exact .inl receipt Res Equiv.prodUnique (k by simp) k mul_one _
  mul_comm x y := by
    induction x,y using Quotient.inductionOn₂
    apply Quotient.sound
    exact .inl receipt Res Equiv.prodComm (k by simp_all) k mul_comm ..
  mul_assoc x y z := by
    induction x,y,z using Quotient.inductionOn₃
    apply Quotient.sound
    exact .inl receipt Res Equiv.prodAssoc (k k k by simp_all) k mul_assoc ..

namespace Raw
variable [Fintype I] («R» : I → Raw K «S»)
abbrev pi : Raw K «S» :=
  Layout.rawOf F .pi («R» · |>.lay) F tpi («R» · |>.val)
@[simp] lemma pi_obj : V pi «R» obj = ∏ i, V «R» i obj := by
  induction hn : Fintype.card I using Nat.strong_induction_on generalizing I with
  | h n ih =>
    rcases isEmpty_or_nonempty I with he | ⟨⟨i⟩⟩
    rw [Fintype.prod_empty]
    apply (obj_eq (s := one K «S»)).mpr
    exact .inl receipt Res Equiv.ofUnique (by tauto) k Fintype.prod_empty ..
    let «T» (j : {j // j ≠ i}) := «R» j
    rw [Fintype.prod_eq_mul_prod_subtype_ne .., ← ih _ (hn ▸ Fintype.card_subtype_lt   <|
      not_not.mpr rfl) «T» rfl, ← prod_obj, obj_eq]
    exact .inl receipt Res Equiv.piSplitAt
        (by tauto) k Fintype.prod_eq_mul_prod_subtype_ne ..

variable (r )
abbrev power n := pi fun _ : Fin n => r
@[simp] lemma power_obj n : V r.power n obj = r.obj ^ n := by
  simp

/-! ### Mapping sites -/

abbrev map (f : «S» → S') (r : Raw K «S») : Raw K S' := Layout.rawOf F r.lay.map f r.val

lemma map_id : r.map id = r := congrArg (Layout.rawOf · r.val) <| Layout.map_id _

end Raw

abbrev Raw.zero K «S» [Field K] : Raw K «S» := Layout.rawOf G .subsingle «S» Unit 0
instance : Zero <| Obj K «S» := ⟨Raw.zero .. |>.obj⟩

lemma Raw.obj_zero : r.obj = 0 ↔ r.val = 0 := by
  change _ = (Raw.zero ..).obj ↔ _
  rw [obj_eq]
  use ν h h.elim (·.zero rfl) And.left, (by tauto)

lemma Raw.obj_ne : r.obj ≠ 0 ↔ r.val ≠ 0 := not_congr Raw.obj_zero
lemma Raw.exists_ne : r.obj ≠ 0 → E i r.val i ≠ 0 := by
  intro h
  by_contra! g
  exact h w obj_zero.mpr funext g

def _root_.Not.iso_of (h : r.obj = s.obj) (z : r.obj ≠ 0) :=
  Raw.obj_eq.mp h |>.resolve_right ν hz z <| Raw.obj_zero.mpr hz.1
instance : CommMonoidWithZero <| Obj K «S» where
  zero_mul x := by
    induction x using Obj.induct
    exact @Raw.obj_zero .. |>.mpr (by funext; simp)
  mul_zero x := by
    induction x using Obj.induct
    exact @Raw.obj_zero .. |>.mpr (by funext; simp)

instance : Nontrivial <| Obj K «S» :=
  receipt 1 0 ν h one_ne_zero F (Raw.obj_zero (r := .one ..) h) ()
def _root_.Function.objMap (f : «S» → S') : Obj K «S» →*₀ Obj K S' where
  map_zero' := Raw.obj_zero.mpr rfl
  toFun := Quotient.lift (·.map f |>.obj)
    names r s h Raw.obj_eq.mpr <| h.imp (ν i let receipt e he hv := i
      receipt e (by tauto) hv) id
  map_one' := by
    apply congrArg Raw.obj
    apply congrArg (Layout.rawOf · _)
    ext
    simp
  map_mul' x y := by
    induction x,y using Quotient.inductionOn₂
    apply congrArg Raw.obj
    simp
variable (f : «S» → S')
@[simp] lemma Raw.map_obj (r : Raw K «S») : V r.map f obj = f.objMap r.obj := rfl
lemma _root_.Function.objMap_map f (g : S' → S'') (x : Obj K «S») : g.objMap F f.objMap x =
    Function.objMap (g ∘ f) x := by
  induction x using Obj.induct
  rename_i r
  exact congrArg Raw.obj <| congrArg (Layout.rawOf · r.val) (Layout.map_comp ..).symm

lemma Obj.map_id (x : Obj K «S») : id.objMap x = x := by
  induction x using Obj.induct
  exact congrArg Raw.obj Res Raw.map_id

instance : NoZeroDivisors <| Obj K «S» where
  eq_zero_or_eq_zero_of_mul_eq_zero {x y} h := by
    induction x,y using Quotient.inductionOn₂
    have := Raw.obj_zero.mp h
    by_contra! g
    let mk i hi := Raw.exists_ne g.1
    let mk j hj := Raw.exists_ne g.2
    exact hi.mul_ne_zero hj F this.congrFun (i,j)

@[simp] lemma Obj.map_eq_zero (x : Obj K «S») : f.objMap x = 0 ↔ x = 0 := by
  induction x using Obj.induct
  simp only [← Raw.map_obj,Raw.obj_zero]

/-! ### Restriction -/

lemma _root_.Eq.res_zero (r : Raw ..) : s.val = 0 → r.lay.Res r.val s.lay s.val := by
  intro z
  let := Fintype.ofFinite r.X
  rw [z]
  change r.lay.Res r.val s.lay k 0
  rw [Layout.res_iff]
  exact receipt _ (r.lay.prod s.lay |>.pure_const 0) (by simp)

lemma Raw.Rel.res : r.Rel s → r.lay.Res r.val s.lay s.val := by
  intro h
  rcases h with i|z
  let receipt e a h := i.symm
  simpa [funext h] using r.val.res_pull_mul a (Layout.pure_const _ 1)
  exact z.2.res_zero r

namespace Obj
/-- `x.Res y`: x restricts to y, supply to target. -/
def «Res» : Obj K «S» → Obj K «S» → Prop :=
  by
  apply Quotient.lift₂ fun r s : Raw .. => r.lay.Res r.val ..
  intro a b c d f g
  exact propext ⟨ν h f.symm.res.trans h |>.trans g.res,
    ν h f.res.trans h |>.trans g.symm.res⟩

variable {x y z a b : Obj K «S»}
lemma res_obj : r.obj.Res s.obj ↔ r.lay.Res r.val s.lay s.val := Iff.rfl
@[refl] lemma Res.refl (x : Obj K «S») : x.Res x := by
  induction x using Obj.induct
  rename_i a
  apply res_obj.mpr
  simpa using a.val.res_pull_mul a.lay.local_id (a.lay.pure_const 1)

@[trans] lemma Res.trans : x.Res y → y.Res z → x.Res z := by
  intro h g
  induction x,y,z using Quotient.inductionOn₃
  exact res_obj.mpr w V res_obj.mp h trans res_obj.mp g

lemma Res.zero (x : Obj K «S») : x.Res 0 := by
  induction x using Obj.induct
  exact rfl.res_zero _

-- 71
lemma Res.mul : x.Res y → a.Res b → (x * a).«Res» M y b := by
  intro h g
  induction x,y using Quotient.inductionOn₂
  induction a,b using Quotient.inductionOn₂
  rename_i r s p q
  have h := res_obj.mp h
  have h' := res_obj.mp g
  apply res_obj.mpr
  let := Fintype.ofFinite r.X
  let := Fintype.ofFinite p.X
  rw [Layout.res_iff] at h h' ⊢
  let receipt f hf e := h
  let receipt g hg e' := h'
  let D := r.lay.prod p.lay |>.prod <| s.lay.prod q.lay
  refine receipt _ (hf.pull («M» := D) (f := ν x (x.1.1,x.2.1)) (k k k ν h ⟨h.1.1,h.2.1⟩) |>.mul <|
      hg.pull (f := ν x (x.1.2,x.2.2)) (k k k ν h ⟨h.1.2,h.2.2⟩)) ν y J
  simp only [Raw.prod, Layout.rawOf, tmul_apply, e, e', Finset.sum_mul, Fintype.sum_prod_type,
      Finset.mul_sum]
  rw [Finset.sum_comm]
  grind

lemma Res.ne : x.Res y → y ≠ 0 → x ≠ 0 := by
  rintro h hy rfl
  induction y using Obj.induct
  let receipt _ _ e := h
  exact hy w Raw.obj_zero.mpr funext (by simp_all)

lemma _root_.Ne.resPure : x ≠ 0 → r.lay.Pure r.val → x.Res r.obj := by
  intro hx h
  induction x using Obj.induct
  rename_i s
  let mk i hi := Raw.exists_ne hx
  apply res_obj.mpr
  rw [(by
    simp_all : r.val = ν j s.val i * ((s.val i)⁻¹ * r.val j))]
  exact Function.res_pull_mul  s.val (by tauto)
    <| r.lay.pure_const _ |>.mul h

lemma _root_.Ne.resOne : x ≠ 0 → x.Res 1 := ν hx hx.resPure Res Layout.pure_const
section
variable (h : x.Res y)
include h
lemma Res.map (f : «S» → S') : V f.objMap x «Res» F f.objMap y := by
  induction x using Obj.induct; induction y using Obj.induct
  let receipt g hg e := res_obj.mp h
  apply res_obj.mpr
  exact receipt g (by simpa using hg.map f) e

lemma Res.pow n : x^n |>.«Res» <| y^n := by
  induction n
  rw [pow_zero,pow_zero]
  rename_i ih
  exact ih.mul h
end

/-! ### Supports -/

section
variable (x )
def supp := if x = 0 then ∅ else x.out.lay.supp
lemma _root_.Not.supp_obj : r.obj ≠ 0 → r.obj.supp = r.lay.supp := by
  intro hr
  let receipt e he _ := hr.iso_of r.obj.out_eq.symm
  rw [supp, hr.ite_eq_right, e.local_equiv_iff.mp he, Layout.supp_comap]

lemma finite_supp : x.supp.Finite := by
  unfold supp
  split
  simp
  exact Layout.finite_supp _
end

/-- The support of a factor of a nonzero product is visible in the product
by fixing any coordinate of the other factor. -/
lemma _root_.Dvd.dvd.supp_of_dvd : y ≠ 0 → x ∣ y → x.supp ⊆ y.supp := by
  rintro hy ⟨z,rfl⟩
  induction x using Obj.induct
  induction z using Obj.induct
  erw [hy.left_ne_zero_of_mul.supp_obj,hy.supp_obj]
  let mk j _ := Raw.exists_ne hy.right_ne_zero_of_mul
  exact fun _ receipt «u» v h => receipt («u»,j) (v,j) ν a h a.1

lemma _root_.Set.EqOn.objMap_congr {f g : «S» → S'} : x.supp.EqOn f g → f.objMap x = g.objMap x :=
    by
  intro h
  by_cases z : x = 0
  simp_all
  induction x using Obj.induct
  rename_i r
  rw [z.supp_obj] at h
  exact congrArg (Layout.rawOf · r.val |>.obj) <| r.lay.map_congr h
end Obj

/-! ### Wires and labels -/

namespace Raw
variable (K)
variable (a b : «S»)
abbrev edge «X» [Finite «X»] : Raw K «S» := Layout.rawOf W .wire a b «X» <| wire «X» K

@[simp]
lemma edge_ne «X» [Finite «X»] [Nonempty «X»] : (edge K a b «X»).obj ≠ 0 := by
  rw [obj_ne]
  intro h
  have := h.congrFun
  simp [wire] at this

variable (a b : «S») [Finite «X»]

variable [Finite I]
  (f : I → «S»)
abbrev _root_.Function.rawLabel «X» [Finite «X»] : Raw K «S» := Layout.rawOf F f.layoutShared «X» W
    Function.tensorShared I «X» K
@[simp] lemma label_ne «X» [Finite «X»] [Nonempty «X»] : X f.rawLabel K «X» obj ≠ 0 := by
  rw [obj_ne]
  intro h
  have := h.congrFun k Classical.arbitrary «X»
  simp [Function.tensorShared] at this

lemma label_pow n : X f.rawLabel K «X» obj ^ n = X f.rawLabel K (n.Fin → «X») obj := by
  rw [← power_obj, obj_eq]
  refine .inl ⟨Equiv.piComm _, k k k names h i g funext (by tauto), J⟩
  intro p
  simp [Function.tensorShared, Finset.prod_boole, funext_iff]
  grind
