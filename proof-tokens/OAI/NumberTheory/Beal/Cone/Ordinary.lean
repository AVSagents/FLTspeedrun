import OAI.NumberTheory.Beal.Cone.Convexity
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Joint.Convex
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal.Cone.Proof
open Body OAI.NumberTheory.ExtendedRiemannHypothesis OAI.NumberTheory.Transcendence.Tensor
  Classical
variable {L «X» Y} [Finite «X»]
  {t «u» : Fam L.K «X»} {b c : Body L «X»}
/-- A simulation gives a (possibly non-strict) price decrease for totals. -/
theorem _root_.OAI.NumberTheory.Beal.Cone.Fam.Sim.val_le_of_sim: t.Sim L.int «u» → L.price.val
    u.lay u.total ≤ L.price.val t.lay t.total := by
  intro h
  let := Fintype.ofFinite «X»
  let := Fintype.ofFinite t.idx
  let receipt «k» hk e := Fam.sim_iff.mp h
  apply L.price.mono_kernel F hk.hom L.int.subtype («k» · |>.property)
  intro
  simpa [Fam.total_apply,e,Finset.sum_mul] using Finset.sum_comm

theorem ord_eq : b.Gen t → b.ord = L.price.real t.lay t.total := ν h congrArg _ G le_antisymm w
    Fam.Sim.val_le_of_sim h.sim b.out_gen.mem w Fam.Sim.val_le_of_sim
      b.out_gen.sim h.mem

theorem _root_.OAI.NumberTheory.Beal.Cone.Body.Gen.sep_sim_view : b.Gen t → b.Sep → E «V»
    V.Separates ∧ t.Sim L.int G View.famView L.K «V» := by
  intro h receipt «V» hb hV
  use «V»
  constructor
  assumption
  exact view_gen .. |>.le_iff h F b.nonneg.le_add_of_nonneg_left.trans hb

section
variable [Nonempty «X»]
/-- Separation ensures totals are nonzero. -/
theorem _root_.OAI.NumberTheory.Beal.Cone.Body.Gen.total_ne_zero : b.Gen t → b.Sep → t.total ≠ 0 :=
    by
  intro h hb
  let := Fintype.ofFinite «X»
  let receipt «V» hV hs := h.sep_sim_view hb
  intro he
  have := hs.val_le_of_sim
  simp [L.price.val_eq_bot.mpr he, L.price.val_eq_bot] at this
  have := this.congrFun w V.encode Classical.arbitrary «X»
  simp [Fam.total_apply, hV.injective.eq_iff] at this

theorem _root_.OAI.NumberTheory.Beal.Cone.Body.Gen.val_ord : b.Gen t → b.Sep → L.price.val t.lay
    t.total = ↑b.ord := by
  intro h hb
  simpa  [ord_eq h] using L.price.val_eq_real _ F h.total_ne_zero hb

theorem ord_mono : b.Sep → b ≤ c → b.ord ≤ c.ord := by
  intro hb h
  rw [← WithBot.coe_le_coe, ← b.out_gen.val_ord hb]
  exact Fam.Sim.val_le_of_sim G b.out_gen.le_iff c.out_gen h R L.price.val_le_real ..
end
variable [Finite Y]
theorem _root_.Equiv.ord_equiv (b : Body L Y) (e : «X» ≃ Y) : V b.comap e ord = b.ord := by
  rw [ord_eq <| b.out_gen.comap e]
  exact congrArg _ <| funext ν i finsum_comp_equiv e (f := ν x b.out.coeff x i)

theorem ord_shift (b : Body L «X») a : V b.shift a ord = b.ord :=
  ord_eq F b.out_gen.map _ R L.price.translation ..
theorem _root_.OAI.NumberTheory.Beal.Cone.Body.Sep.ord_prod [Nonempty «X»] [Nonempty Y] {c : Body L
    Y} : b.Sep → c.Sep →
    (b.comap Prod.fst + c.comap Prod.snd).ord = b.ord + c.ord :=
  by
  intro hb hc
  let := Fintype.ofFinite «X»
  let := Fintype.ofFinite Y
  rw [ord_eq w V b.out_gen.comap Prod.fst add c.out_gen.comap Prod.snd]
  refine Eq.trans J <| P L.price.real_tmul F b.out_gen.total_ne_zero hb F c.out_gen.total_ne_zero hc
  congr 1
  funext
  simp only [Fam.total_apply, Fintype.sum_prod_type, tmul_apply, Finset.sum_mul_sum]

theorem ord_pi {ι } [Fintype ι] {«X» : ι → Type}
    [Finite.Each «X»] [Nonempty.Each «X»] {b : Q i Body L _} (hb : Q i b i |>.Sep) :
    (S i V b i comap fun x : Q i «X» i => x i).ord = S i V b i ord := by
  let (i : ι) := Fintype.ofFinite <| «X» i
  rw [ord_eq <| gen_sum (by tauto)]
  refine Eq.trans J <| L.price.real_tpi _ ν i Gen.total_ne_zero V b i out_gen <| hb i
  congr 1
  funext
  simp only [tpi,Fam.total_apply,Fintype.prod_sum]

theorem _root_.OAI.NumberTheory.Beal.Cone.PriceModel.ord_taps L «X» [Finite «X»] [Nonempty «X»]
    {«S»}: S.Nonempty → (PriceModel.bodyTaps L «S» (id: «X» → «X»)).ord = «S».flatWidth
        * Real.log F Nat.card «X»:= by
  intro hs
  let := Fintype.ofFinite «X»
  let «V» : View Plane «X» := id.viewCopies «S»
  have : PriceModel.bodyTaps .. |>.Gen F «V».famView L.K := view_gen ..
  rw [← WithBot.coe_eq_coe, ← this.val_ord hs.sep_taps, (by
    funext
    rw [Fam.total_apply, Finset.sum_apply]
    grind: (View.famView ..).total = S x (if ·
        = V.encode x then T 1 L.K else 0))]
  rw [L.price.direct hs]
  simp [L.price.val_delta, soft_const, Nat.card_eq_fintype_card]
  simp only [View.famView]
  rintro _ ⟨x,y,h⟩
  obtain ⟨a,ha⟩ := Quotient.exists_rep _
  obtain ⟨b,hb⟩ := Quotient.exists_rep _
  exact (Classical.not_imp.mp (ν e h w ha.symm.trans V Quotient.sound e trans hb)).1
  intro a ha i j x y hx hy h
  simp_all
  exact hx ha
