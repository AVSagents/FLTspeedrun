import OAI.NumberTheory.Beal.ProbeCalculus.ReadLogic
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.ProbeCalculus
open OAI.NumberTheory.Beal.Cone Filter
variable {ι «u»} {L : Series «u»}
  {«X» Y  : ι → Type}
  {A : Env.Each «X»} {«B» : Env.Each Y}
  {D } [Finite.Each D] [Nonempty.Each D]
  {H } [Finite.Each H] [Nonempty.Each H]
  {Γ : Ctx L D} {Δ : Ctx L H}
abbrev grid (x : Q i D i → «X» i) (y : Q i H i → Y i) i (z : D i × H i) := (x i z.1, y i z.2)
theorem Ctx.Assigns.prod {x y}: Γ.Assigns A x → Δ.Assigns «B» y → V Γ.prod Δ Assigns
    (ν i A i |>.prod <| «B» i) G grid x y :=
  by
  intro hx hy
  refine mk J V hx.2.ext F Γ.prod_ext_left Δ pair w hy.2.ext Γ.prod_ext_right Δ
  filter_upwards [hx.1, hy.1] with i hx hy
  exact k k k ν h mk F hx h.1 hy h.2

variable [Finite.Each «X»] [Nonempty.Each «X»]
  {«R» «S»  : Read L A} {d e x}
  [Finite.Each Y] [Nonempty.Each Y]
  {y}
namespace Read
abbrev left («B» : Env.Each Y) («R» : Read L A) : Read L ν i A i |>.prod <| «B» i :=
  R.comap k Prod.fst
abbrev right (A : Env.Each «X») («S» : Read L «B») : Read L ν i A i |>.prod <| «B» i :=
  S.comap k Prod.snd
end Read

namespace Ctx
open Read
variable (hx : Γ.Assigns A x) (hy : Δ.Assigns «B» y)
include hx hy
theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.Ctx.Assigns.eval_left («S» : Read L A) :
    V Γ.prod Δ eval F S.left «B» G grid x y = Γ.eval «S» x := by
  rw [Assigns.eval_comap <| hx.prod hy]
  exact P inc_prod_left _ μ i z S.rep.f ..

/-- Telescope with a reading only on the right: can evaluate it in
isolation on the right, then the main reading on the product context
with this ticket requested on the right. -/
theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.Ctx.Assigns.eval_sup_right «T» («R» : Read L ν i
    A i |>.prod <| «B» i) :
    V Γ.prod Δ eval (T.right A ⊔ «R») G grid x y =
      Δ.eval «T» y + V Γ.prod G Δ.request T.rep y eval «R» (grid x μ i z y i z.1) := by
  rw [(by
    rw [← comap_mk <| Eventually.of_forall k Env.local_snd, mk_rep] : T.right A =
        ProbeRequest.readMk
      ..), Assigns.eval_mk_sup <| hx.prod hy]
  let r i z := T.rep.f i <| y i z
  exact congrArg₂ _ G P inc_prod_right _ r <| (⟨Eventually.of_forall k k k k and_assoc,
      Eventually.of_forall k by simp; exact add_assoc ..⟩ : Iso _ _ k Equiv.prodAssoc ..).eval «R»
      G grid x μ i z y i
      z.1
end Ctx

namespace Read
open Ctx
theorem cost_on_prod («R» : Read L ν i A i |>.prod <| «B» i) :
    R.cost = V V L.ctxBase A prod F L.ctxBase «B» eval «R» (grid (k id) k id) := by
  rw [cost]
  congr 1
  refine Ctx.ext rfl J
  funext
  simp [← Body.tap_pair]
  rfl

theorem cost_prod («R» : Read ..) («S» : Read L «B») :
    (R.left «B» ⊔ S.right A).cost = R.cost + S.cost := by
  have hx := L.assigns_base A
  have := L.assigns_base «B»
  rw [cost_on_prod, sup_comm, hx.eval_sup_right this,
    hx.eval_left F this.ext Res (Series.ctxBase ..).request_ext, add_comm]
  rfl

theorem cost_left («B» : Env.Each Y) («R» : Read L A) : V R.left «B» cost = R.cost := by
  rw [cost_on_prod, Assigns.eval_left Res Series.assigns_base Res Series.assigns_base]; rfl

end Read

section Pi
variable {κ} [Fintype κ] {«X» : κ → ι → Type}
  [Q j Q i Finite G «X» j i] [Q j Q i Nonempty G «X» j i]
  {A : Q j Q i Env G «X» j i}
abbrev ProbeRequest.pi (p : Q j ProbeRequest L <| «X» j) : ProbeRequest L ν i Q j «X» j i :=
  ⟨_, Raw.pi (p · |>.«P»), names i x j p j |>.f i <| x j⟩

open World
variable («R» : Q j Read L <| A j)
theorem Read.sup_pi :
    (Finset.univ.sup ν j «R» j |>.comap μ _ x x j :
      Read L ν i Function.Each.envPi ν j A ..) =
      ProbeRequest.readMk _ F ProbeRequest.pi («R» · |>.rep) := by
  apply ext
  intro «W» x hx
  simp  [sees_finset_sup,  hx, supplies_pi]
  apply forall_congr'
  intro j
  rw [Eventually.sees_comap, and_iff_right hx]
  conv_lhs => rw [← Read.mk_rep <| «R» j]
  rw [sees_mk, and_iff_right <| assigns_pi.mp hx j]
  exact Eventually.of_forall k by tauto

open Ctx in
theorem Read.cost_pi :
    (Finset.univ.sup ν j «R» j |>.comap μ _ x x j :
      Read L ν i Function.Each.envPi ν j A ..).cost =
        S j V «R» j cost := by
  rw [sup_pi, cost, Ctx.Assigns.eval_mk Res Series.assigns_base]
  have h : L.ctxBase _ = Ctx.pi (L.ctxBase <| A ·)
  refine Ctx.ext rfl J
  funext
  simp
  exact tap_pi ..
  erw [h]
  let Γ j := L.ctxBase <| A j

  simp only [cost,Ctx.eval,Ctx.charge, ProbeRequest.pi]
  unfold inc
  rw [← (⟨Eventually.of_forall k k k k forall_and,
     Eventually.of_forall k by
       simp  [ Finset.sum_add_distrib]
       rfl⟩ : Ctx.pi Γ |>.att F Raw.pi («R» · |>.rep.P) _ |>.Iso
      (Ctx.pi ν j Γ j |>.att ..)
      k Equiv.arrowProdEquivProdArrow ..).price, price_pi, price_pi, Raw.seed_price_pi,
        Finset.sum_sub_distrib,
    Finset.sum_sub_distrib]
  rfl
end Pi

/-! ### Decoupling and fresh variables -/

namespace Ctx
variable {«R» : Read L (ν i V A i prod F «B» i)} {«S» : Read L A} {«T» : Read L «B»}
  (hx : Γ.Assigns A x) (hy : Δ.Assigns «B» y)
include hx hy
theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.Ctx.Assigns.eval_unlock
    (U: Read ..): S.left «B» ≤ «R» ⊔ U.right A → Γ.eval «S» x ≤ V Γ.prod Δ eval «R» G grid x y := by
  intro hs
  obtain ⟨t,ht,h⟩ := (eventually_ge_atTop 0 |>.and
    <| Δ.supplies_shift_up U.rep.P μ i z U.rep.f ..).exists
  let Δ' := Δ.shift (Real.coneUp <| t ·)
  have hy' : Δ'.Assigns .. :=
    mk hy.1 at_shift.mpr w hy.2.cool Eventually.of_forall μ i _ by simpa using ht i
  -- Supplied advice contributes zero, even after requesting R.
  have := Γ.prod Δ' |>.request_ext R.rep <| grid x y
  rw [← hx.eval_left hy' «S»]
  apply V hs.eval_mono F hx.prod hy' trans
  rw [Assigns.ctxEval_sup <| hx.prod hy', Assigns.eval_comap <| hx.prod hy' |>.ext this]
  exact add_eq_left.mpr V V h.ext F Γ.prod_ext_right Δ' ext this inc R P P inc_prod_shift_le ht

theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.Ctx.Assigns.eval_decouple
    (ht: T.right A ≤ «R») (U: Read ..): S.left «B» ≤ «R» ⊔ U.right A → Γ.eval «S» x + Δ.eval «T» y ≤
        V Γ.prod Δ eval «R» G grid x y :=
  by
  intro hs
  rw [← sup_eq_right.mpr ht, hx.eval_sup_right hy, add_comm]
  exact le_rfl.add_le_add W hx.eval_unlock F hy.ext Res Δ.request_ext U hs

theorem _root_.LE.le.eval_decouple'
    (hs: S.left «B» ≤ «R») (U: Read ..): T.right A ≤ «R» ⊔ U.left «B» → Γ.eval «S» x
        + Δ.eval «T» y ≤
        V Γ.prod Δ eval «R» G grid x y :=
  by
  intro ht
  let f i := Prod.swap (α := Y i) (β := «X» i)
  have hf : tail i «u» («B» i |>.prod _).«Local» (A i |>.prod _) <| f i :=
    Eventually.of_forall k k k k ν h mk h.2 h.1
  rw [add_comm, ← (by
    rw [Assigns.eval_comap <| hy.prod hx]
    exact Γ.iso_swap Δ |>.eval «R» <| grid x y : V Δ.prod Γ eval F R.comap f _ =
      (Γ.prod Δ).eval ..)]
  refine Assigns.eval_decouple hy hx J U J
  have := hs.readComap_mono hf
  rwa [Eventually.readComap_comap (by simp) hf] at this
  have := ht.readComap_mono hf
  rwa [hf.comap_sup, Eventually.readComap_comap (by simp) hf,
    Eventually.readComap_comap (by simp) hf] at this
end Ctx

namespace Read
open Ctx
theorem _root_.LE.le.cost_decouple {«S» «T» : Read ..} {«R» }
    (ht: T.right A ≤ «R») (D: Read L «B»): S.left «B» ≤ «R» ⊔ D.right A → S.cost + T.cost
        ≤ R.cost:= by
  intro hs
  rw [«R».cost_on_prod]
  exact Assigns.eval_decouple Res Series.assigns_base Res Series.assigns_base ht D hs

theorem _root_.LE.le.cost_decouple' {«S» «T» : Read ..} {«R» }
    (hs: S.left «B» ≤ «R») (D: Read L A): T.right A ≤ «R» ⊔ D.left «B» → S.cost + T.cost
        ≤ R.cost:= by
  intro ht
  rw [«R».cost_on_prod]
  exact hs.eval_decouple' Res Series.assigns_base Res Series.assigns_base D ht

theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.Read.UB.ub_fresh {D «T»: Read ..} {«E» } : E.UB
    ⊥ e → T.right A ≤ «E» ⊔ D.left «B» → V R.left «B» UB
    (S.left «B» ⊔ «E») d → R.UB «S» B d C e T.cost :=
  by
  intro he ht h «X» _ _ Γ x hx
  rw [← add_sub_assoc, ← add_sub_assoc, le_sub_iff_add_le]
  have hy := L.assigns_base «B»
  have «k» := h.sup_right «E»
  simp at «k»
  have := k.trans F he.sup_left _ <| hx.prod hy
  rw [sup_bot_eq,hx.eval_left hy] at this
  exact le_sup_left.eval_decouple' hx hy D w ht.trans le_sup_right.sup_le_sup le_rfl R this

theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.Read.Bound.bound_fresh {D «T» : Read ..} {«E» }
    : E.Bound ⊥ e → T.right A ≤ «E» ⊔ D.left «B» →
    V R.left «B» Bound (S.left «B» ⊔ «E») d → R.Bound «S» B d C e T.cost :=
  by
  intro he ht h U
  rw [← add_sub_assoc, ← add_sub_assoc, le_sub_iff_add_le]
  have «k» := h.sup_right «E»
  simp at «k»
  have := k.trans F he.sup_left _ <| U.left «B»
  rw [sup_bot_eq,sup_right_comm, ← Eventually.comap_sup (by simp), ← Eventually.comap_sup
      (by simp), cost_left] at this
  exact le_trans G le_sup_left.cost_decouple' D w ht.trans le_sup_right.sup_le_sup le_rfl this
