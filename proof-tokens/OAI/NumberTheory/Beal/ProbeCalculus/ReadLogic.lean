import OAI.M93
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.ProbeCalculus
open OAI.NumberTheory.Beal.Cone Filter
variable {ι «u» } {L : Series «u»} {«W» : World L}
  {«X» Y «Z» : ι → Type}
  {A : Env.Each «X»} {«B» : Env.Each Y} {«C» : Env.Each «Z»}
  {I : Sector}
  {D } [Finite.Each D] [Nonempty.Each D]
  {H : ι → Type} [Finite.Each H] [Nonempty.Each H]
  {Γ : Ctx L D} {Δ : Ctx L H}
section
/-- A raw demand. -/
structure ProbeRequest (L : Series «u») («X» : ι → Type) where
  Y : ι → Type
  [fin : Finite.Each Y] [grp : AddCommGroup.Each Y]
  «P» : Raw L Y
  f : Q i «X» i → Y i
attribute [instance] ProbeRequest.fin ProbeRequest.grp
namespace ProbeRequest
def _root_.Function.Each.semantics A (p : ProbeRequest L «X») («W» : World L) x   :=
  W.Assigns A x ∧ W.Supplies p.P μ i «w» p.f i <| x i «w»
abbrev join (p q : ProbeRequest L «X») : ProbeRequest L «X» :=
  receipt _ F p.P.prod q.P μ i x (p.f i x, q.f i x)
abbrev _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.probeRequestEmpty (L : Series «u») «X» :
    ProbeRequest L «X» :=
  receipt _ F Raw.tap 0 k k ()
end ProbeRequest

def Read (L : Series «u») {«X» : ι → Type} (A : Env.Each «X»)
    [Finite.Each «X»] [Nonempty.Each «X»]  :=
  ↥F Set.range (A.semantics (L := L))

variable [Finite.Each «X»] [Nonempty.Each «X»]
  {«R» «S» : Read L A} {p q : ProbeRequest L «X»} {x}
def World.Sees «W»  («R» : Read L A) x   := «R».1 «W» x

namespace Read
def _root_.OAI.NumberTheory.Beal.ProbeCalculus.ProbeRequest.readMk (A : Env.Each «X») (p :
    ProbeRequest L «X») : Read L A := receipt _ p rfl
variable («R» )
def rep := «R».2.choose
@[simp] theorem mk_rep : R.rep.readMk A = «R» := Subtype.ext «R».2.choose_spec
@[elab_as_elim, cases_eliminator] theorem ind {«M» : Read .. → Prop}
    («R» : Read L A) : (Q p «M» <| ProbeRequest.readMk A p) → «M» «R» := by
  rw [← «R».mk_rep]
  tauto
end Read

@[simp] theorem World.sees_mk :
    W.Sees F p.readMk A x ↔ W.Assigns A x ∧ W.Supplies p.P μ i «w» p.f i <| x i «w» := Iff.rfl
theorem World.Sees.assigns : W.Sees «R» x → W.Assigns A x := by
  intro hx
  cases «R»
  simp_all

theorem Read.ext (h : ∀ («W» : World L) x, W.Assigns A x →
    (W.Sees «R» x ↔ W.Sees «S» x)) : «R» = «S» := by
  apply Subtype.ext
  funext «W» x
  change W.Sees .. = W.Sees ..
  exact propext <| by grind [World.Sees.assigns]

theorem World.sees_join_rep :
    W.Sees G ProbeRequest.readMk A F R.rep.join S.rep x ↔ W.Sees «R» x ∧ W.Sees «S» x := by
  conv_rhs => rw [← R.mk_rep, ← S.mk_rep]
  simp only [sees_mk, supplies_prod]
  tauto

theorem World.sees_empty : W.Sees G ProbeRequest.readMk A Res Series.probeRequestEmpty x ↔
    W.Assigns A x := by
  rw [sees_mk, and_iff_left (by
      exact mk (.of_forall k .of_forall k k rfl) .of_forall k Ctx.supplies_const ..)]

namespace Read
instance : SemilatticeSup <| Read L A where
  le «R» «S» := Q «W» Q x W.Sees «S» x → W.Sees «R» x
  le_refl _ _ _ := id
  le_trans _ _ _ h «k» := by tauto
  le_antisymm _ _ h «k» := ext names «W» x _ mk G «k» «W» x h «W» x
  sup «R» «S» := ProbeRequest.readMk ..
  le_sup_left _ _ _ _ hx := World.sees_join_rep.mp hx
  le_sup_right _ _ _ _ hx := (World.sees_join_rep.mp hx).2
  sup_le _ _ _ h «k» _ _ hx := World.sees_join_rep.mpr <| by tauto
end Read

instance : OrderBot <| Read L A where
  bot := ProbeRequest.readMk ..
  bot_le _ _ _ hx := World.sees_empty.mpr hx.assigns

theorem Read.le_iff : «R» ≤ «S» ↔ ∀ («W» : World L) x, W.Sees «S» x → W.Sees «R» x := Iff.rfl

namespace World
theorem Sees.mono : W.Sees «S» x → «R» ≤ «S» → W.Sees «R» x := by tauto
@[simp] theorem sees_bot : W.Sees (⊥ : Read L A) x ↔ W.Assigns A x := sees_empty
@[simp] theorem sees_sup : W.Sees («R» ⊔ «S») x ↔ W.Sees «R» x ∧ W.Sees «S» x := sees_join_rep
theorem sees_finset_sup {κ } {d : Finset κ} {«R» : κ → Read L A} :
    W.Sees F d.sup «R» x ↔ W.Assigns A x ∧ Local j d W.Sees F «R» j x := by
  classical
  induction d using Finset.induction
  simp
  rename_i ih
  simp [Finset.sup_insert, ih, and_left_comm]
end World

theorem Read.mk_empty : ProbeRequest.readMk A F L.probeRequestEmpty «X» = ⊥ := rfl
theorem Read.mk_join : ProbeRequest.readMk A F p.join q = p.readMk A ⊔ q.readMk A :=
  by
    apply ext
    intros
    rw [World.sees_sup]
    simp
    rw [World.supplies_prod .., and_and_and_comm, and_self]
end

/-! ### Evaluation in a context -/

section
variable (Γ ) (p : ProbeRequest ..) (x : Q i D i → «X» i)
/-- Request a ticket. -/
abbrev Ctx.request :=
  Γ.att p.P μ i z p.f i <| x i z
abbrev Ctx.charge :=
  Γ.inc p.P μ i z p.f i <| x i z
abbrev Ctx.Fills :=
  Γ.Supplies p.P μ i z p.f i <| x i z
end

variable {p q : ProbeRequest L «X»}
theorem Ctx.request_ext (Γ : Ctx ..) (p : ProbeRequest L «X») (x : Q i D i → «X» i) :
    Γ.Ext G Γ.request p x k Prod.fst := att_ext ..

variable [Finite.Each «X»] [Nonempty.Each «X»]
  {«R» «S» «T» R' S' : Read L A} {d e : Asymptotic «u»}
  {x : Q i D i → «X» i}
/-- Evaluation. Canonical only on assignments. -/
def Ctx.eval (Γ : Ctx L D) («R» : Read L A) x   := Γ.charge R.rep x
theorem Read.mk_le_iff :
    p.readMk A ≤ q.readMk A ↔
      ∀ D [Finite.Each D] [Nonempty.Each D]
        (Γ : Ctx L D) x, Γ.Assigns A x →
        Γ.Fills q x → Γ.Fills p x := by
  constructor
  intro h D _ _ Γ x hx hq
  have H : Γ.ofCtx.Assigns A _ := World.assigns_iff.mpr
      ⟨le_rfl.lift_local hx.1,le_rfl.lift_at <| by rw [World.ctx_ofCtx]; exact hx.2⟩
  exact World.generic_supplies.mp (P h mk H World.generic_supplies.mpr hq).2
  intro h «W» x mk hx hq
  exact receipt hx F hx.1.map p.f w Filter.Eventually.mono hx.2.and hq.2 μ _ hc P h _ hc.1
      hc.2

def _root_.OAI.NumberTheory.Beal.ProbeCalculus.Ctx.Assigns.charge_le_add : Γ.Assigns A x → (∀ D
    [Finite.Each D] [Nonempty.Each D]
      (Γ : Ctx L D) x, Γ.Assigns A x →
      Γ.Fills q x → Γ.charge p x ≤ d) → Γ.charge p x ≤ Γ.charge q x + d := by
  intro hx h
  apply le_trans _ F le_rfl.add_le_add W P h _ F hx.ext Res Γ.request_ext (Γ.occurs_att ..).supplies
  rw [P Ctx.inc_swap _ _ μ i z p.f ..]
  exact le_add_of_nonneg_right F P Ctx.inc_nonneg _

namespace Ctx
variable (hx : Γ.Assigns A x)
def _root_.OAI.NumberTheory.Beal.ProbeCalculus.Ctx.Assigns.charge_mono (h : p.readMk A ≤
    q.readMk A) :
    Γ.charge p x ≤ Γ.charge q x := by
  rw [← add_zero <| Γ.charge q x]
  exact Assigns.charge_le_add hx fun _ _ _ _ _ hy «k» =>
    Read.mk_le_iff.mp h _ _ _ hy «k» |>.inc.le

def _root_.OAI.NumberTheory.Beal.ProbeCalculus.Ctx.Assigns.eval_mk p :
    Γ.eval F p.readMk A x = Γ.charge p x :=
  le_antisymm F hx.charge_mono V Read.mk_rep _ le F hx.charge_mono V Read.mk_rep _ ge

def _root_.LE.le.eval_mono (h : «R» ≤ «S») : Γ.eval «R» x ≤ Γ.eval «S» x :=
  by
  apply hx.charge_mono
  simpa
def _root_.OAI.NumberTheory.Beal.ProbeCalculus.Ctx.Assigns.eval_bot : Γ.eval (⊥ : Read L A) x =
    0 := by
  rw [← Read.mk_empty, hx.eval_mk]
  exact supplies_const .. |>.inc

/-- Evaluate the sup by requesting the first ticket. -/
def _root_.OAI.NumberTheory.Beal.ProbeCalculus.Ctx.Assigns.eval_mk_sup p «S» :
    Γ.eval (p.readMk A ⊔ «S») x =
      Γ.charge p x + X Γ.request p x eval «S» μ i z x i z.1 := by
  cases «S»
  rw [← Read.mk_join, hx.eval_mk, w Assigns.eval_mk hx.ext Res Γ.request_ext]
  exact inc_prod ..
end Ctx

theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.Ctx.Assigns.ctxEval_sup (hx : Γ.Assigns A x)
    («R» «S» : Read L A) :
    Γ.eval («R» ⊔ «S») x =
      Γ.eval «R» x + X Γ.request R.rep x eval «S» μ i z x i z.1 := by
  simpa [Ctx.eval] using hx.eval_mk_sup R.rep «S»

open OAI.NumberTheory.Beal.ProbeCalculus.Ctx in
theorem Read.le_of_eval (h : ∀ D
    [Finite.Each D] [Nonempty.Each D] (Γ : Ctx L D) x, Γ.Assigns A x →
    Γ.eval «S» x = 0 → Γ.eval «R» x ≤ 0) :
    «R» ≤ «S» := by
  rw [← «R».mk_rep, ← «S».mk_rep, mk_le_iff]
  intro D _ _ Γ x hx «k» D' _ _ Δ f e
  exact le_antisymm W P h _ F hx.ext e V k.ext e inc F P inc_nonneg _

theorem Ctx.Iso.eval {f } (h : Γ.Iso Δ f) («R» : Read L A) x :
    Δ.eval «R» (μ i z x i <| f i z) = Γ.eval «R» x := h.inc R.rep.P μ i z R.rep.f ..

/-! ### Cost and upper bounds -/

namespace Ctx
/-- The base context: the letter tapped at zero. -/
@[simps] def _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.ctxBase (L : Series «u») (A :
    Env.Each «X») : Ctx L «X» where
  A
  b i := PriceModel.bodyTap _ 0 id
  sep := Eventually.of_forall k Transcendence.Tensor.Plane.sep_tap _

variable (L : Series «u») (A : Env.Each «X»)
theorem price_base : V L.ctxBase A price = 0 := by
  simp [price, Costs.cost_tap_zero, Asymptotic.mk_const]

theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.assigns_base : V L.ctxBase A Assigns A k
    id :=
  ⟨Eventually.of_forall k Env.local_id,
    at_body <| Eventually.of_forall k by simp⟩
end Ctx

namespace Read
def cost («R» : Read L A)  := V L.ctxBase A eval «R» k id
section
variable («R» «S» d )
def UB :=
  ∀ ⦃D ⦄ [Finite.Each D] [Nonempty.Each D]
    ⦃Γ : Ctx L D⦄ ⦃x ⦄,
    Γ.Assigns A x → Γ.eval «R» x ≤ Γ.eval «S» x + d

def Bound := Q «T» («R» ⊔ «T»).cost ≤ («S» ⊔ «T»).cost + d
end
@[simp] theorem cost_bot : (⊥ : Read L A).cost = 0 := Ctx.Assigns.eval_bot Res Series.assigns_base
theorem cost_mono : «R» ≤ «S» → R.cost ≤ S.cost := LE.le.eval_mono Res Series.assigns_base
open OAI.NumberTheory.Beal.ProbeCalculus.Ctx in
theorem cost_nonneg («R» : Read L A) : Z R.cost := P inc_nonneg _
theorem le_iff_ub_zero : «R» ≤ «S» ↔ R.UB «S» 0 :=
  by
  constructor
  intro h _ _ _ _ _ hx
  simpa using h.eval_mono hx
  exact ν h le_of_eval fun _ _ _ _ _ hx «k» => by simpa  [«k»] using h hx

theorem UB.cost (h : R.UB «S» d) : R.cost ≤ S.cost + d := h Res Series.assigns_base
theorem ub_refl («R» : Read L A) : R.UB «R» 0 := le_iff_ub_zero.mp le_rfl
section
variable (h : R.UB «S» d)
include h
theorem UB.trans : S.UB «T» e → R.UB «T» (d+e) := by
  intro «k» D _ _ Γ x hx
  rw [add_comm d, ← add_assoc]
  exact h hx R add_le_add F «k» hx le_rfl

theorem UB.mono : R' ≤ «R» → «S» ≤ S' → R'.UB S' d := by
  intro hr hs
  simpa using V le_iff_ub_zero.mp hr trans w h.trans le_iff_ub_zero.mp hs

theorem UB.weaken : d ≤ e → R.UB «S» e := ν hd fun _ _ _ _ _ hx => h hx R le_rfl.add_le_add hd
theorem UB.sup_left «T» : «T» ⊔ «R» |>.UB («T» ⊔ «S») d := by
  intro D _ _ Γ x hx
  rw [hx.ctxEval_sup, hx.ctxEval_sup, add_assoc]
  exact le_rfl.add_le_add w h hx.ext Res Γ.request_ext

theorem UB.sup_right «T» : «R» ⊔ «T» |>.UB («S» ⊔ «T») d := by
  rw [sup_comm «R», sup_comm «S»]
  exact h.sup_left «T»

theorem UB.sup («k» : R'.UB S' e) : «R» ⊔ R' |>.UB («S» ⊔ S') <| d+e :=
  h.sup_right _ |>.trans <| k.sup_left _
end
theorem ub_of_approx (h : Q ε OVal ε → R.UB «S» B d F «u».asymptoticConst ε) : R.UB «S» d := by
  intro D _ _ Γ x hx
  apply Asymptotic.le_of_forall_le_add_const
  intro ε hε
  rw [add_assoc]
  tauto

theorem ub_finset_sup {κ } {d : Finset κ} {«R» «S» : κ → Read L A} {e }
    (h : Local j d V «R» j UB F «S» j <| e j) : d.sup «R» |>.UB F d.sup «S» <| d.sum e := by
  classical
  induction d using Finset.induction
  simpa using ub_refl _
  rename_i j _ hj ih
  rw [Finset.sup_insert, Finset.sup_insert, hj.sum_insert]
  exact (h j Res Finset.mem_insert_self).sup <| ih μ «k» hk h _ <| Finset.mem_insert_of_mem hk

theorem UB.bound (h : R.UB «S» d) : R.Bound «S» d := (h.sup_right · |>.cost)

section
variable (h : R.Bound «S» d)
include h
theorem Bound.trans : S.Bound «T» e → R.Bound «T» (d+e) := by
  intro «k» U
  rw [add_comm d, ← add_assoc]
  exact h U R add_le_add F «k» U le_rfl

theorem Bound.mono : R' ≤ «R» → «S» ≤ S' → R'.Bound S' d := by
  intro hr hs
  simpa using (le_iff_ub_zero.mp hr).bound.trans F h.trans (le_iff_ub_zero.mp hs).bound

theorem Bound.weaken (hd : d ≤ e) : R.Bound «S» e :=
  ν «T» h «T» R le_rfl.add_le_add hd
theorem Bound.sup_right «T» : «R» ⊔ «T» |>.Bound («S» ⊔ «T») d := by
  intro
  rw [sup_assoc, sup_assoc]
  tauto

theorem Bound.sup_left «T» : «T» ⊔ «R» |>.Bound («T» ⊔ «S») d := by
  rw [sup_comm .., sup_comm «T» «S»]
  exact h.sup_right «T»
end

theorem bound_finset_sup {κ } {d : Finset κ} {«R» «S» : κ → Read L A} {e }
    (h : Local j d V «R» j Bound F «S» j <| e j) : d.sup «R» |>.Bound F d.sup «S» <| d.sum e := by
  classical
  induction d using Finset.induction
  simpa using (le_iff_ub_zero.mp le_rfl).bound
  rename_i j _ hj ih
  rw [Finset.sup_insert, Finset.sup_insert, hj.sum_insert]
  exact (h j Res Finset.mem_insert_self).sup_right _ |>.trans <| (ih μ «k» hk h _ <|
      Finset.mem_insert_of_mem hk
).sup_left _
end Read

/-! ### Pullback of a read -/

abbrev ProbeRequest.comap (p : ProbeRequest L «X») (f : Q i Y i → «X» i) : ProbeRequest L Y :=
  .«mk» _ p.P μ i y p.f i <| f i y

variable [Finite.Each Y] [Nonempty.Each Y]
def Read.comap («R» : Read L A) f   := ProbeRequest.readMk «B» <| R.rep.comap f

namespace World
variable {x : W.Val «X»}
theorem _root_.Filter.Eventually.sees_comap {f } (hf : tail i «u» V A i «Local» F «B» i <| f i)
    {«T» : Read L «B»} :
    W.Sees (T.comap f : Read L A) x ↔
      W.Assigns A x ∧ W.Sees «T» μ i «w» f i <| x i «w» := by
  apply and_congr_right
  intro hx
  conv_rhs => rw [← «T».mk_rep]
  rw [sees_mk, and_iff_right <| hx.map hf]
end World

theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.Ctx.Assigns.eval_comap (hx : Γ.Assigns A x) («S»
    : Read L «B») f :
    Γ.eval (S.comap f : Read L A) x = Γ.eval «S» μ i z f i <| x i z :=
  hx.eval_mk _

namespace Read
open World
section
variable {f : Q i Y i → «X» i}
    (hf : tail i «u» V «B» i «Local» F A i F f i)
include hf
theorem comap_mk p : (ProbeRequest.readMk A p |>.comap f : Read L «B») = ProbeRequest.readMk «B» F
    p.comap f := by
  apply ext
  intro «W» x hx
  simp  [hf.sees_comap,  hx.map hf]

theorem _root_.Filter.Eventually.comap_bot : ((⊥ : Read L A).comap f : Read L «B») = ⊥ := by
  apply ext
  intro «W» x hx
  simp [hf.sees_comap,  hx.map hf]

theorem _root_.Filter.Eventually.comap_sup («R» «S»: Read L A): («R» ⊔ «S» |>.comap f: Read L «B»)
    = R.comap f ⊔ S.comap f:= by
  apply ext
  intro «W» x hx
  simp [hf.sees_comap, hx]

theorem _root_.Filter.Eventually.readComap_comap [Finite.Each «Z»] [Nonempty.Each «Z»]
    {g } (hg : tail i «u» V «C» i «Local» F «B» i <| g i) («R» : Read L A) :
    ((R.comap f : Read L «B»).comap g : Read L «C») = R.comap μ i z f i <| g i z := by
  exact comap_mk hg _

theorem _root_.LE.le.readComap_mono : «R» ≤ «S» → (R.comap f : Read L «B») ≤ S.comap f := by
  intro h
  apply sup_eq_right.mp
  rw [← hf.comap_sup, sup_eq_right.mpr h]
theorem UB.comap : R.UB «S» d → (R.comap f : Read L «B»).UB F S.comap f d := by
  intro h D _ _ Γ x hx
  simpa only [hx.eval_comap] using! h <| mk ((hx.1.and hf).mono μ i h h.2.comp h.1) F hx.2.map f
end

theorem _root_.Filter.Eventually.cost_comap {f: Q i Y i ≃ «X» i} (hf: tail i «u» V «B» i IsIso F A
    i <| f i)
    («R»: Read L A) :
    (R.comap (f ·) : Read L «B»).cost = R.cost := by
  rw [cost, Ctx.Assigns.eval_comap Res Series.assigns_base]
  exact (by
    use hf, Eventually.of_forall ν i J
    simp
    apply le_antisymm <;> apply Body.tap_mono
    simp
    tauto : Series.ctxBase .. |>.Iso ..).inc R.rep.P R.rep.f
