import OAI.NumberTheory.Beal.Asymptotic.Iteration
import OAI.NumberTheory.Beal.Cone
import OAI.NumberTheory.Beal.ProbeCalculus.Partition
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal
/- Use the implementation directly, with the cone laws already established. -/
attribute [scoped instance 1] Cone.costs
namespace ProbeCalculus
open OAI.NumberTheory.Beal.Cone Filter
variable {ι : Type} {«u»}
/-- An ultralimit laboratory for the reading calculus. -/
structure Series («u» : Ultrafilter ι) where
  lab : ι → PriceModel

/-!
# Validity of devices

We allow *approximate* shears in raw probes, and assume the body can
always be made locally from taps.
-/

/-- Device hypotheses on a single laboratory with an explicit shear error. -/
structure Good {K «X» } [Finite «X»] [AddCommGroup «X»]
    (b : Body K «X») ε  where
  sep : b.Sep
  taps : E s b ≤ K.bodyTaps s id
  /-- The involution (x,y) ↦ (x,x−y) specializes to negation at x = 0. -/
  shear :
    (b.comap Prod.fst + b.comap fun p : «X» × «X» => p.1 - p.2).FrameLE
      (b.comap Prod.fst + b.comap Prod.snd) ε

/-- Valid device sequence: arbitrary positive tolerances attained eventually. -/
def _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.probeCalculusValid (L : Series «u») {«X» : ι
    → Type} [Finite.Each «X»] [AddCommGroup.Each «X»]
    (b : Q i Body F L.lab i <| «X» i)  := Q ε OVal ε → tail i «u» Good F b i ε

/-! ### Packing valid devices -/

section
variable {κ} («u» : Ultrafilter ι) {v : Ultrafilter κ}
abbrev _root_.Ultrafilter.seriesPack (L : ι → Series v) : Series F «u».bealTensor v := ⟨ν z L z.1
    |>.lab z.2⟩

end

/-! ### Contexts and raw probes -/

variable {L : Series «u»}
  {«X» Y : ι → Type}
  {A «B»}
  {«C» : ι → Type} [Finite.Each «C»] [Nonempty.Each «C»]
  {D : ι → Type} [Finite.Each D] [Nonempty.Each D]
  {«E» : ι → Type} [Finite.Each «E»] [Nonempty.Each «E»]
/-- A context with assignment sequence `C`. -/
@[ext] structure Ctx (L: Series «u») («C»: ι → Type) [Finite.Each «C»] [Nonempty.Each «C»] where
  A : Q i Env <| «C» i
  b : Q i Body F L.lab i <| «C» i
  sep : tail i «u» V b i Sep

namespace Ctx
def price (Γ : Ctx L «C»)  := «u».asymptoticMk ν i Γ.b i |>.cost <| Γ.A i

@[simps]
def prod (Γ : Ctx L «C») (Δ : Ctx L D) : Ctx L ν i «C» i × D i where
  A i := Γ.A i |>.prod <| Δ.A i
  b i := V Γ.b i comap Prod.fst + V Δ.b i comap Prod.snd
  sep := by filter_upwards [Γ.sep, Δ.sep] with i hg hd using hg.prod hd

@[simps]
def more (Γ : Ctx L «C») (b : Q i Body F L.lab i <| «C» i) : Ctx L «C» where
  A := Γ.A
  b i := Γ.b i + b i
  sep := Γ.sep.mono μ _ h h.add_right _

@[simps]
def shift (Γ : Ctx L «C») (s : ι → Plane) : Ctx L «C» where
  A := Γ.A
  b i := Γ.b i |>.shift <| s i
  sep := Γ.sep.mono μ _ h h.shift _

variable (Γ : Ctx L «C»)
def Typed I  (x : Q i «C» i → «X» i)  := tail i «u» V Γ.A i Typed I <| x i
def «Local» (A : Env.Each «X») (x : Q i «C» i → «X» i)  :=
  tail i «u» V Γ.A i «Local» F A i <| x i
structure Ext (Γ : Ctx L «C») (Δ : Ctx L D) f  where
  local' : Δ.Local Γ.A f
  more : tail i «u» E b' Δ.b i = V Γ.b i comap F f i + b'

structure Iso (Γ : Ctx L «C») (Δ : Ctx L D) (e : Q i D i ≃ «C» i)  where
  env : tail i «u» V Δ.A i IsIso F Γ.A i <| e i
  body : tail i «u» Δ.b i = V Γ.b i comap F e i

/-- Free: adding a body in any extension doesn't change price. -/
def Free (b : Q i Body F L.lab i <| «C» i)  :=
  ∀ ⦃D ⦄ [Finite.Each D] [Nonempty.Each D]
    ⦃Δ : Ctx L D⦄ ⦃f ⦄, Γ.Ext Δ f →
    (Δ.more ν i b i |>.comap <| f i).price = Δ.price

def At (s : ι → Plane) (x : Q i «C» i → «X» i)  :=
  Γ.Free ν i PriceModel.bodyTap _ F s i <| x i
def Assigns A (x : Q i «C» i → «X» i)  := Γ.Local A x ∧ Γ.At 0 x
end Ctx

structure AdditiveEnv {«X» } [AddCommGroup «X»] (A : Env «X»)  where
  add : ∀ ⦃I x x' y y'⦄, A.rel I x x' → A.rel I y y' → A.rel I B x y B x' y'
  neg : ∀ ⦃I x x'⦄, A.rel I x x' → A.rel I (-x) (-x')

/-- Raw probe, sector-independent. The port space `X` and auxiliary
seed space `Y` are both sequences of finite abelian groups. One body on
(port × seed), satisfying the validity axioms; no parsing into
generator probes needed. -/
structure Raw (L: Series «u») («X»: ι → Type) [Finite.Each «X»] [AddCommGroup.Each «X»] where
  Y : ι → Type
  [fin : Finite.Each Y] [grp : AddCommGroup.Each Y]
  «B» : Q i Env <| Y i
  addB : Q i AdditiveEnv <| «B» i
  b : Q i Body _ <| «X» i × Y i
  valid : L.probeCalculusValid b
attribute [instance] Raw.fin Raw.grp
section
variable [Finite.Each «X»] [AddCommGroup.Each «X»]
def _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.probeCalculusValid.valid_sep {b : Q i
    Body _ <| «X» i} (h : L.probeCalculusValid b) :=
  h _ one_pos |>.mono μ _ g g.sep
def Raw.sep («P» : Raw L «X») := P.valid.valid_sep

/-- Seed context: attach on port zero. -/
@[simps]
def Raw.seed («P» : Raw L «X») : Ctx L P.Y where
  A := P.B
  b i := P.b i |>.comap ν y (0, y)
  sep := P.sep.mono μ _ h h.comap k k congrArg Prod.snd

namespace Ctx
/-- Attach a probe on a value (with no sector typing requirement). -/
@[simps]
def att (Γ : Ctx L «C») («P» : Raw L «X») (x : Q i «C» i → «X» i) : Ctx L ν i «C» i × P.Y i where
  A i := Γ.A i |>.prod <| P.B i
  b i := V Γ.b i comap Prod.fst + V P.b i comap _
  sep := by
    filter_upwards [Γ.sep, P.sep] with i hg hp
    exact V V hg.encodes_comap _ add_right _ pair <| (V hp.encodes_comap _ mono names _ _ e
        e.inj.2: (P.b i |>.comap ν p
        (x i p.1,p.2)).Encodes Prod.snd) |>.add_left _

variable (Γ : Ctx L «C») («P» : Raw L «X») (x : Q i «C» i → «X» i)
/-- Increment on attaching. -/
def inc :=
  X Γ.att «P» x price - Γ.price - P.seed.price

/-- Supply: universal vanishing of the increment. -/
def Supplies :=
  ∀ ⦃D ⦄ [Finite.Each D] [Nonempty.Each D]
    ⦃Δ : Ctx L D⦄ ⦃f ⦄, Γ.Ext Δ f →
    Δ.inc «P» (μ i d x i <| f i d) = 0

/-- Occurrence: a strengthening of supply with an actual seed witness in
the context. -/
def Occurs :=
  E y Γ.Local P.B y ∧
    Γ.Free ν i P.b i |>.comap ν c (x i c, y i c)
end Ctx

namespace Raw
variable {κ v}
/-- Pack. -/
abbrev pack «u» {L : ι → Series v} {«X» : ι → κ → Type}
    [Q i Q j Finite <| «X» i j] [Q i Q j AddCommGroup <| «X» i j] («P» : Q i Raw F L i <| «X» i) :
    Raw G Ultrafilter.seriesPack «u» L ν z «X» z.1 z.2 where
  Y z := «P» z.1 |>.Y z.2
  «B» z := «P» z.1 |>.«B» z.2
  addB z := «P» z.1 |>.addB z.2
  b z := «P» z.1 |>.b z.2
  valid ε hε := (Eventually.of_forall ν i «P» i |>.valid ε hε :
    )
end Raw
end

variable {Γ : Ctx L «C»} {Δ : Ctx L D} {Θ : Ctx L «E»}
  {I s t f e}
  {x : Q i «C» i → «X» i} {y : Q i «C» i → Y i}
namespace Ctx
/-! ### Extension and isomorphism -/

theorem ext_refl (Γ : Ctx L «C») : Γ.Ext Γ k id :=
  ⟨Eventually.of_forall k Env.local_id,
    Eventually.of_forall k by
  use 0
  simp⟩

theorem Ext.trans (h : Γ.Ext Δ f) {g } : Δ.Ext Θ g → Γ.Ext Θ μ i c f i <| g i c := by
  intro «k»
  constructor
  exact h.local'.and k.local' |>.mono μ _ a a.1.comp a.2
  filter_upwards [h.more, k.more] with i ⟨b,hb⟩ ⟨c,hc⟩
  use b.comap F g i + c
  rw [hc, hb, Body.comap_add, Body.comap_comap, add_assoc]; rfl

section
variable (h : Γ.Iso Δ e)
include h
theorem Iso.symm : Δ.Iso Γ (e · |>.symm) := by
  use h.env.mono μ _ hi hi.symm
  filter_upwards [h.body] with i hi
  simp_all

theorem Iso.ext : Γ.Ext Δ (e ·) :=
  ⟨h.env.mono μ _ hi hi.local,
    h.body.mono μ _ hi by
  use 0
  simp_all⟩
end

section
variable (Γ Δ )
theorem prod_ext_left : Γ.Ext F Γ.prod Δ k Prod.fst :=
  ⟨Eventually.of_forall k Env.local_fst, (by simp)⟩
theorem prod_ext_right : Δ.Ext F Γ.prod Δ k Prod.snd :=
  ⟨Eventually.of_forall k Env.local_snd,
    Eventually.of_forall k .intro _ Res add_comm⟩

theorem iso_swap :
    Γ.prod Δ |>.Iso F Δ.prod Γ k Equiv.prodComm .. := ⟨Eventually.of_forall k k k k
      and_comm,
    Eventually.of_forall k by
        simp
        exact add_comm ..⟩
end

theorem more_ext (Γ : Ctx ..) (b : Q i Body F L.lab i <| «C» i) : Γ.Ext F Γ.more b k id :=
  mk F Eventually.of_forall k Env.local_id by simp

/-! ### Shifting -/

@[simp] theorem shift_zero (Γ : Ctx L «C») : Γ.shift 0 = Γ := Ctx.ext rfl <| funext k by simp
theorem shift_shift (Γ : Ctx L «C») s t : V Γ.shift s shift t = Γ.shift B s t :=
  Ctx.ext rfl <| funext k by simp
theorem Ext.shift (h : Γ.Ext Δ f) s : Γ.shift s |>.Ext F Δ.shift s f := by
  use h.local'
  filter_upwards [h.more] with i hi
  let mk b hb := hi
  simp_all

/-! ### Typing -/

theorem Typed.ext : Γ.Typed I x → Γ.Ext Δ f → Δ.Typed I μ i d x i <| f i d := by
  exact μ h e h.and e.local' |>.mono μ _ a a.1.comp a.2

theorem Local.ext : Γ.Local A x → Γ.Ext Δ f → Δ.Local A μ i d x i <| f i d := by
  exact μ h e h.and e.local' |>.mono μ _ a a.1.comp a.2

theorem local_const (Γ : Ctx L «C») A (x : Q i «X» i) :
    Γ.Local A μ i _ x i := Eventually.of_forall k k k k k Env.rel_refl

/-! ### Price -/

/-- Invariance under an eventual isomorphism. -/
theorem Iso.price : Γ.Iso Δ e → Δ.price = Γ.price := by
  intro h
  apply Asymptotic.mk_congr
  filter_upwards [h.env, h.body, Γ.sep] with i hi hb hs
  exact hb ▸ Costs.cost_iso hi hs

theorem price_prod (Γ : Ctx L «C») (Δ : Ctx L D) :
    V Γ.prod Δ price = Γ.price + Δ.price := by
  exact Asymptotic.mk_congr <| Γ.sep.and Δ.sep |>.mono μ _ a P Costs.cost_prod a.1 a.2

theorem price_shift (Γ : Ctx L «C») s :
    V Γ.shift s price = Γ.price + «u».asymptoticMk ν i Γ.A i |>.drift <| s i :=
      Asymptotic.mk_congr <| Γ.sep.mono μ _ h Costs.cost_shift _ h _
end Ctx

/-! ### Drift -/

section
variable (K : PriceModel)
  {«X» Y : Type} [Finite «X»] [Nonempty «X»] [Finite Y] [Nonempty Y]

include K

theorem drift_atom I a :
    X Env.atom I «X» drift a = I.dot a * Real.log F Nat.card «X» := by
  rw [← Rows.env_atom, Costs.drift K]
  simp [Rows.drift, Rows.atom]
  convert one_mul _
  exact_mod_cast Fintype.card_unique
end

/-! ### Free bodies and temperature tests -/

theorem tap_pi {κ } [Fintype κ] K
    {«X» } [Finite «X»] {Y : κ → Type} a (f : «X» → Q j Y j) :
    K.bodyTap a f = S j PriceModel.bodyTap K a (f · j) := by
  unfold PriceModel.bodyTap
  rw [← Body.view_join]
  congr 1
  ext
  exact mk (by tauto) μ h e funext (by tauto)

def env_i_exists (A : Env.Each «X») :=
  Classical.axiomOfChoice (A · |>.typed_exists)

namespace Ctx
variable {b c}
theorem _root_.Eq.price_congr {Δ : Ctx ..} : Γ.A = Δ.A → (tail i «u» Γ.b i = Δ.b i) → Γ.price =
    Δ.price := μ e h Asymptotic.mk_congr <| h.mono μ _ hi by simp  [e,hi]
theorem more_more (Γ : Ctx ..) (b c : Q i Body F L.lab i <| «C» i) :
    V Γ.more b more c = Γ.more ν i b i + c i := Ctx.ext rfl <| funext k add_assoc ..

theorem Free.ext : Γ.Free b → Γ.Ext Δ f → Δ.Free ν i b i |>.comap <| f i := by
  intro h «k» «E» _ _ Θ g k'
  simpa  [Function.comp_def] using h <| k.trans k'

theorem Free.price : Γ.Free b → V Γ.more b price = Γ.price := by
  intro h
  simpa   using h Γ.ext_refl

theorem free_zero (Γ : Ctx L «C») : Γ.Free k 0 := fun D _ _ Δ f e => Eq.price_congr rfl <|
  Eventually.of_forall k by simp

theorem At.ext : Γ.At s x → Γ.Ext Δ f → Δ.At s μ i d x i <| f i d := by
  intro h «k»
  unfold At at *
  simpa  [Function.comp_def] using h.ext «k»

theorem Assigns.ext : Γ.Assigns A x → Γ.Ext Δ f → Δ.Assigns A μ i d x i <| f i d :=
  μ h «k» mk F h.1.ext «k» h.2.ext «k»

theorem _root_.Eq.price_mono {Δ : Ctx ..} : Γ.A = Δ.A → (tail i «u» Γ.b i ≤ Δ.b i) → Γ.price ≤
    Δ.price := by
  intro e h
  exact Asymptotic.mk_mono <| (h.and Γ.sep).and Δ.sep |>.mono μ _ a e ▸ Costs.cost_mono _ a.1.2 a.2
      a.1.1

theorem price_le_more (Γ : Ctx ..) (b : Q i Body F L.lab i <| «C» i) : Γ.price ≤ V Γ.more b price :=
  Eq.price_mono rfl <| Eventually.of_forall k Body.le_add ..
theorem Free.mono : Γ.Free b → (tail i «u» c i ≤ b i) → Γ.Free c := by
  intro h «k» D _ _ Δ f e
  refine le_antisymm G le_trans J V h e le P price_le_more
  exact Eq.price_mono rfl F k.mono μ _ hi le_rfl.add_le_add F hi.bodyComap_mono _

theorem Free.congr : Γ.Free b → (tail i «u» b i = c i) → Γ.Free c := μ h «k» h.mono <| k.mono μ _
    hi hi.ge
theorem free_add : Γ.Free (ν i b i + c i) ↔ Γ.Free b ∧ Γ.Free c := by
  use ν h ⟨h.mono <| .of_forall k Body.le_add ..,
    h.mono <| .of_forall k le_add_of_nonneg_left <| Body.nonneg _⟩
  rintro ⟨h, «k»⟩ D _ _ Δ f e
  simpa  [more_more] using «k» w e.trans Δ.more_ext _ R h e

theorem free_sum {κ p } {b : κ → Q i Body ..} :
    Γ.Free (fee j  p b j ·) ↔ Local j p Γ.Free <| b j := by
  classical
  induction p using Finset.induction <;> simp_all [free_zero, free_add]

theorem free_shift_imp (h : Γ.shift s |>.Free ν i b i |>.shift <| s i) : Γ.Free b := by
  intro D _ _ Δ f e
  refine add_right_cancel <| Eq.trans J F Δ.price_shift s
  erw [← price_shift]
  refine Eq.trans J w h e.shift s
  congr 1
  ext <;> simp [shift,more,Body.add_shift]

theorem free_shift : V Γ.shift s Free (ν i b i |>.shift <| s i) ↔ Γ.Free b := by
  use free_shift_imp, ν h free_shift_imp (s := -s) J
  simpa [shift_shift]

theorem at_shift : V Γ.shift t At s x ↔ Γ.At C s t x := by simp [At, ← free_shift (Γ := Γ) (s := t)]
section
variable (hx : Γ.At s x)
include hx
theorem At.map (f : Q i «X» i → Y i) : Γ.At s μ i c f i <| x i c :=
  hx.mono <| .of_forall k P Body.tap_mono <| by grind
theorem At.pair : Γ.At s y → Γ.At s μ i c (x i c, y i c) := by
  intro hy
  simpa  [At, Body.tap_pair, free_add] using And.intro hx hy
end

section
variable (hx : Γ.At s x) {I : ι → Sector} (hi : tail i «u» V Γ.A i Typed F I i <| x i)
include hx hi
theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.Ctx.At.free_taps_of_at {«T» : ι → Finset Plane}
    (h : tail i «u» Local r F I i Local a F «T» i r.temp a ≤ r.temp F s i) :
    Γ.Free ν i PriceModel.bodyTaps _ F «T» i <| x i := by
  intro D _ _ Δ f e
  let b i := PriceModel.bodyTap F L.lab i F s i <| x i ∘ f i
  simp
  refine le_antisymm G le_trans J V Free.price F hx.ext e le P price_le_more
  let c i := PriceModel.bodyTaps F L.lab i F «T» i <| x i ∘ f i
  apply (rfl.price_mono (Γ := Δ.more c) (Δ := Δ.more b |>.more c) F .of_forall k add_le_add Res
      Body.le_add le_rfl).trans_eq
  apply Asymptotic.mk_congr
  filter_upwards [Δ.more b |>.sep, hi, h, e.local'] with i hd hi h he
  apply Costs.cost_taps_eq hd F hi.comp he w Finset.singleton_nonempty s i
  simp [b,add_assoc]
  simpa

theorem At.cool_typed (h : tail i «u» Local r F I i r.temp F t i ≤ r.temp F s i) : Γ.At t x := by
  simpa  [At] using hx.free_taps_of_at hi («T» := ({t ·})) <| by
    simpa
end

theorem At.cool : Γ.At s x → (tail i «u» Q r r.temp F t i ≤ Real.temp r F s i) → Γ.At t x := by
  intro hx h
  let mk I hi := env_i_exists Γ.A
  exact hx.cool_typed (Eventually.of_forall (by tauto))
    <| h.mono k by tauto

theorem at_body (h : tail i «u» Γ.b i + PriceModel.bodyTap _ F s i F x i ≤ Γ.b i) : Γ.At s x := by
  intro D _ _ Δ f e
  refine le_antisymm G Eq.price_mono rfl J P price_le_more
  filter_upwards [h, e.more] with i hi ⟨b,hb⟩
  rw [more_b,hb,add_right_comm,← Body.comap_add]
  exact add_le_add F hi.bodyComap_mono _ le_rfl

theorem exists_at (Γ : Ctx L «C») : ∃ t : ι → ℝ, Γ.At (Real.coneUp <| t ·) k id := by
  classical
  let mk I hI := env_i_exists Γ.A
  use ν i if hs : V Γ.b i Sep then X Costs.free_low hs F I i choose else 0
  intro D _ _ Δ f e
  apply Asymptotic.mk_congr
  filter_upwards [Γ.sep, Δ.sep, e.more, e.local'] with i hg hd ⟨c,hc⟩ he
  rw [add_comm] at hc
  rw [hc] at hd
  rw [more_b,hc,Body.comap_tap,← Body.taps_singleton]
  apply X Costs.free_low hg _ choose_spec (by tauto) _ hd
  simp [hg]
theorem _root_.OAI.NumberTheory.Beal.etype {ι } {U : Filter ι} {I} {«X» Y : ι → Type}
    {f : Q i «X» i → Y i} : tail i U X Env.atom I _ Typed I F f i :=
 by simp
