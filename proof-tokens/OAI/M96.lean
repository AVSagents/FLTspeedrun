import OAI.NumberTheory.Beal.ProbeCalculus.ReadLogic
-- From OAI/NumberTheory/Beal/ProbeCalculus/ProbeBasic.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/ProbeCalculus/ProbeValuation.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/ProbeCalculus/ReadInterpolation.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/ProbeCalculus/ProbeShift.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/ProbeCalculus/ProbeAngular.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/ProbeCalculus/ReadBridge.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.ProbeCalculus
open OAI.NumberTheory.Beal.Cone Classical
section

variable {ι «u»} {L : Series «u»} {«W» : World L}
  {«X» Y : ι → Type}
  {I «J» a b s}
  {x x' : W.Val «X»} {y : W.Val Y} [Finite.Each «X»] [AddCommGroup.Each «X»]
  [Finite.Each Y] [AddCommGroup.Each Y]

structure Probe (L : Series «u») I («X» : ι → Type)
    [Finite.Each «X»] [AddCommGroup.Each «X»] where
  ofPred ::
  pred : ∀ «W» : World L, W.Val «X» → Prop
  repr : E p pred = μ «W» x W.Typed I x ∧ W.Supplies p x
def World.Has «W»  («P» : Probe L I «X») x   := P.pred «W» x
variable {«P» «Q» : Probe L I «X»}
namespace Probe
/-- Project raw probe to probe on sector I. -/
def _root_.OAI.NumberTheory.Beal.Cone.Sector.probeMk I («P» : Raw L «X») : Probe L I «X» := receipt
    _ «P» rfl

theorem ext (h : ∀ («W» : World L) x, W.Has «P» x ↔ W.Has «Q» x) : «P» = «Q» := by
  have : P.pred = Q.pred
  funext
  exact propext Res h
  cases «Q»
  cases this
  rfl

instance : PartialOrder <| Probe L I «X» where
  le «P» «Q» := ∀ («W» : World L) x, W.Has «Q» x → W.Has «P» x
  le_refl _ _ _ h := h
  le_trans _ _ _ h «k» «W» x := by tauto
  le_antisymm _ _ h «k» := ext (by tauto)
variable («P» )
def rep := P.repr.choose

@[simp] theorem mk_rep: I.probeMk P.rep
    = «P»:= ext μ «W» x iff_of_eq (P.repr.choose_spec.congrFun «W» x).symm
theorem mk_surjective : Function.Surjective (I.probeMk : Raw L «X» → _) := (⟨_,mk_rep ·⟩)
end Probe
theorem Probe.le_iff : «P» ≤ «Q» ↔ ∀ («W» : World L) x, W.Has «Q» x → W.Has «P» x := Iff.rfl
namespace World
theorem Has.mono : W.Has «Q» x → «P» ≤ «Q» → W.Has «P» x := by tauto
theorem has_mk {«P» } : W.Has F I.probeMk «P» x ↔ W.Typed I x ∧ W.Supplies «P» x := Iff.rfl
theorem has_iff : W.Has «P» x ↔ W.Typed I x ∧ W.Supplies P.rep x := by rw [← has_mk, Probe.mk_rep]
section
variable (hx : W.Has «P» x)
include hx
theorem Has.typed : W.Typed I x := has_iff.mp hx

theorem Has.congr (h : tail i «u» x i = x' i) : W.Has «P» x' := by
  rw [has_iff] at hx ⊢
  use hx.1.congr h
  exact hx.2.congr h
end

theorem has_const («W» : World L) («P» : Probe L I «X») (f : Q i «X» i) : W.Has «P» μ i _ f i :=
  has_iff.mpr mk Res typed_const mk (.of_forall k .of_forall k k rfl) .of_forall k
      Ctx.supplies_const ..
@[simp] theorem has_zero : W.Has «P» 0 := W.has_const ..
section
variable (hx : W.Has «P» x)
include hx

theorem Has.add (hx' : W.Has «P» x') : W.Has «P» <| x + x' := by
  rw [has_iff] at hx hx' ⊢
  use hx.1.add hx'.1
  exact hx.2.add hx'.2

theorem Has.neg : W.Has «P» <| -x := by
  rw [has_iff] at hx ⊢
  use hx.1.map _
  exact hx.2.neg

theorem Has.sub (hx' : W.Has «P» x') :
    W.Has «P» <| x - x' := by rw [sub_eq_add_neg]; exact hx.add hx'.neg
end

theorem has_sum {κ} {x: κ → W.Val «X»} {d}: (Local j d W.Has «P» <| x j) → W.Has «P»
    fee j d x j :=
  Finset.sum_induction x _ (k k Has.add) has_zero
end World

open Filter Saturation OAI.NumberTheory.Beal.ProbeCalculus.World in
theorem Probe.mk_le_mk {«P» «Q» } :
    I.probeMk «P» ≤ I.probeMk «Q» ↔
      ∀ «C» [Finite.Each «C»] [Nonempty.Each «C»]
        (Γ : Ctx L «C») (x : Q i «C» i → «X» i),
        Γ.Typed I x → Γ.Supplies «Q» x → Γ.Supplies «P» x := by
  constructor
  intro h «C» _ _ Γ x hx hq
  exact World.generic_supplies.mp (P h mk F (ν h local_atom.mp w le_rfl.lift_local h.mono k
        Env.local_atom.mpr) hx World.generic_supplies.mpr hq).2
  exact fun h «W» x mk hx hq => receipt hx hx.1 V hx.2.and hq.2 mono μ _ hc P h _ hc.1 hc.2
/-! ### Taps, restrictions, products and shifts -/
namespace Probe
def tapSeq (s : ι → Plane) : Probe L I «X» := I.probeMk F Raw.tap s
def _root_.OAI.NumberTheory.Transcendence.Tensor.Plane.probeTap (a : Plane) : Probe L I «X» :=
    tapSeq a
variable («P» )
def res «J»  := Sector.probeMk «J» P.rep

def pi {κ } [Finite κ] {Y : κ → ι → Type}
    [Q j Q i Finite <| Y j i] [Q j Q i AddCommGroup <| Y j i]
    («Q» : Q j Probe L I <| Y j) : Probe L I ν i Q j Y j i :=
  letI := Fintype.ofFinite κ
  I.probeMk F Raw.pi («Q» · |>.rep)

def _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.probeOfBody (L : Series «u») I {«X» }
    [Finite.Each «X»] [AddCommGroup.Each «X»]
    (b : Q i Body F L.lab i <| «X» i) : Probe L I «X» :=
  if h : L.probeCalculusValid b then I.probeMk h.rawOfBody else Transcendence.Tensor.Plane.probeTap
      0
def shiftSeq s   := I.probeMk F P.rep.shift s
def shift a   := P.shiftSeq k a

theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.probeCalculusValid.mk_ofBody {b : Q i
    Body _ <| «X» i} (h : L.probeCalculusValid b) :
    I.probeMk h.rawOfBody = L.probeOfBody I b := by rw [Series.probeOfBody, dite_eq_left h]
end Probe

theorem _root_.LE.le.has_res (h : «J» ≤ I) : W.Has F P.res «J» x ↔ W.Typed «J» x ∧ W.Has «P» x := by
  rw [ World.has_iff («P» := «P»)]
  use ν hx receipt hx.1 F hx.1.mono h hx.2, (by tauto)

theorem _root_.LE.le.mk_res («P» : Raw L «X») : «J» ≤ I → «J».probeMk «P» = V I.probeMk «P» res «J»
    := by
  intro h
  apply Probe.ext
  intro «W» x
  rw [h.has_res]
  use ν hx receipt hx.1 F hx.1.mono h hx.2, ν hx mk hx.1 hx.2.2

theorem _root_.Function.shiftSeq_surjective s :
    Function.Surjective fun «W» : World L => W.shiftSeq s :=
  by
  intro «W»
  use W.shiftSeq <| -s
  simp [World.shiftSeq_shiftSeq]
namespace World
theorem has_tapSeq : W.Has (Probe.tapSeq s : Probe L I «X») x ↔ W.Typed I x ∧ W.AtSeq s x := by
  rw [Probe.tapSeq, has_mk, supplies_tap]
theorem has_tap : W.Has (a.probeTap : Probe L I «X») x ↔ W.Typed I x ∧ W.At a x := has_tapSeq

theorem has_shiftSeq : V W.shiftSeq s Has F P.shiftSeq s x ↔ W.Has «P» x := by
  rw [Probe.shiftSeq, has_mk, shiftSeq_typed, supplies_shift]
  exact has_iff.symm
theorem has_shift : V W.shift a Has F P.shift a x ↔ W.Has «P» x := has_shiftSeq
variable {κ }

end World
namespace Probe
open World

theorem mk_shift («P» : Raw L «X») s : I.probeMk F P.shift s = V I.probeMk «P» shiftSeq s := by
  apply ext
  intro «W» x
  obtain ⟨«W»,rfl⟩ := s.shiftSeq_surjective «W»
  simp only [has_shiftSeq, has_mk, shiftSeq_typed, supplies_shift]

end Probe

/-! ### Linear maps -/

/-- Ask for P on x and Q on fx. -/
abbrev Raw.ask: Raw L «X» → Raw L Y → (Q i «X» i →+ Y i) → Raw L «X»:= names «P» «Q» f
    { P.prod «Q» with
    b := ν i P.prod «Q» |>.b i |>.comap ν a ((a.1,f i a.1),a.2)
    valid := Series.probeCalculusValid.valid_comap V P.prod «Q» valid (by simp) k k by simp }

/-- On y, ask that for some I-typed x, there is supply of P on x and Q on y+fx.
After negating the witness, the last test becomes y-fx instead. -/
abbrev Raw.tr («P» : Raw L «X») (I : Sector) («Q» : Raw L Y) (f : Q i «X» i →+ Y i) : Raw L Y where
  Y i := «X» i × V P.prod «Q» Y i
  «B» i := Env.atom .. |>.prod _
  addB i := I.additiveEnv_atom.prod F V P.prod «Q» addB i
  b i := P.prod «Q» |>.b i |>.comap ν a ((a.2.1,a.1 + f i a.2.1),a.2.2)
  valid := by
    apply Series.probeCalculusValid.valid_comap V P.prod «Q» valid
    simp_all [add_add_add_comm]
    rintro i   e
    grind
namespace Probe
variable («P» ) («Q» : Probe L «J» Y) (f )

def ask :=
  I.probeMk G P.rep.ask Q.rep f

def tr :=
  «J».probeMk W P.rep.tr I Q.rep f
def pull : Probe L I Y → Plane → (Q i «X» i →+ Y i) → Probe L I «X» := μ «P» a a.probeTap.ask «P»
def transfer («Q» : Probe L I Y) f  («P» : Probe L I «X»)  := P.tr «Q» f
end Probe

def World.send («W» : World L) (f : Q i «X» i →+ Y i) : W.Val «X» →+ W.Val Y where
  toFun x i «w» := f i <| x i «w»
  map_zero' := by ext; simp
  map_add' _ _ := by ext; simp

namespace World
section
variable {«P» : Raw L «X»} {«Q» : Raw L Y} {f}
  (h : I ≤ «J»)
include h

-- 86
theorem _root_.LE.le.has_mk_ask :
    W.Has F I.probeMk G P.ask «Q» f x ↔
      W.Has F I.probeMk «P» x ∧ W.Has F «J».probeMk «Q» G W.send f x := by
  constructor
  intro mk hx hs
  let receipt z hz hf := supplies_iff.mp hs
  let mk hp hq := supplies_prod.mp <| supplies_iff.mpr receipt z hz free_comap.mp hf |>.2
  use .intro hx hp
  constructor
  exact hx.mono h |>.map (ν i f i)
  assumption
  intro receipt ⟨hx, hp⟩ _ hq
  let receipt z hz hf := supplies_iff.mp <| supplies_prod.mpr mk hp hq
  use hx
  exact supplies_iff.mpr receipt z hz free_comap.mpr mk F hx.1.pair hz.1 hf

end
variable  {«Q» : Probe L «J» Y}
section
variable {f } (h : I ≤ «J»)
include h

theorem _root_.LE.le.has_ask :
    W.Has G P.ask «Q» f x ↔ W.Has «P» x ∧ W.Has «Q» G W.send f x := by
  rw [Probe.ask, h.has_mk_ask, Probe.mk_rep, Probe.mk_rep]

-- 94
theorem _root_.LE.le.has_tr :
    W.Has G P.tr «Q» f y ↔ E x W.Has «P» x ∧ W.Has «Q» C y G W.send f x := by
  rw [Probe.tr]
  conv_rhs => rw [← Probe.mk_rep «P», ← Probe.mk_rep «Q»]
  constructor
  intro mk hy hs
  let receipt xz hxz hf := supplies_iff.mp hs
  let mk hx hz := local_prod.mp hxz
  have := local_atom.mp hx
  let mk hp hq := supplies_prod.mp <| supplies_iff.mpr receipt _ hz free_comap.mp hf |>.2
  refine receipt _ (Has.neg (.intro this hp)) J
  rw [map_neg, sub_neg_eq_add]
  exact ⟨hy.add <| this.mono h |>.map _, hq⟩
  intro mk x mk hx hq
  have mk hx hp := hx.neg
  have mk hy hq := hq
  have := hy.sub <| hx.mono h |>.map (ν i f i)
  simp [World.send, Pi.sub_def] at this
  rw [sub_eq_add_neg, ← map_neg] at hq
  let receipt z hz hf := supplies_iff.mp <| supplies_prod.mpr mk hp hq
  use this
  exact supplies_iff.mpr receipt _ (local_prod.mpr mk F local_atom.mpr hx hz) free_comap.mpr mk w
      this.1.pair hx.1.pair hz.1 hf
end

theorem has_pull {«P» : Probe L I Y} {f } :
    W.Has G P.pull a f x ↔ W.Has (a.probeTap : Probe L I «X») x ∧
      W.Has «P» μ i «w» f i <| x i «w» := le_rfl.has_ask

theorem has_transfer {«Q» f } :
    W.Has G Q.transfer f «P» y ↔
      E x W.Has «P» x ∧ W.Has «Q» μ i «w» y i «w» - f i G x i «w» := le_rfl.has_tr
end World
namespace Probe
open World

end Probe

/-! ### Lattice operations -/

def Probe.patch («P» : Probe L I «X») («Q» : Probe L «J» «X»)  := P.tr «Q» k .id _
namespace World
variable {«Q» : Probe L «J» «X»} (h : I ≤ «J»)
include h

theorem _root_.LE.le.has_ask_id :
    W.Has (P.ask «Q» k .id _) x ↔ W.Has «P» x ∧ W.Has «Q» x := h.has_ask

theorem _root_.LE.le.has_patch :
    W.Has F P.patch «Q» x ↔ E y W.Has «P» y ∧ W.Has «Q» C x y := h.has_tr
end World
namespace Probe
open World

instance : Lattice <| Probe L I «X» where
  sup «P» «Q» := P.ask ..
  inf «P» «Q» := P.patch «Q»
  le_sup_left _ _ _ _ h := le_rfl.has_ask_id.mp h
  le_sup_right _ _ _ _ h := le_rfl.has_ask_id.mp h
  sup_le _ _ _ h «k» _ _ hx := le_rfl.has_ask_id.mpr mk F hx.mono h hx.mono «k»
  inf_le_left _ _ _ x h := le_rfl.has_patch.mpr receipt x h by simp
  inf_le_right _ _ _ _ h := le_rfl.has_patch.mpr receipt 0 has_zero by simpa
  le_inf _ _ _ h «k» _ _ hx := by
    let receipt y hy hz := le_rfl.has_patch.mp hx
    simpa using hz.mono «k» |>.add <| hy.mono h
end Probe
@[simp] theorem World.has_sup : W.Has («P» ⊔ «Q») x ↔ W.Has «P» x ∧ W.Has «Q» x := le_rfl.has_ask_id
theorem World.has_inf : W.Has («P» ⊓ «Q») x ↔ E y W.Has «P» y ∧ W.Has «Q» C x y := le_rfl.has_patch

theorem World.has_sup' {κ } {d : Finset κ} {hd } {«P» : κ → Probe L I «X»} :
    W.Has G d.sup' hd «P» x ↔ Local j d W.Has F «P» j x := by
  induction hd using Finset.Nonempty.cons_induction
  simp
  rename_i hd ih
  rw [hd.sup'_cons, has_sup, ih]
  simp
namespace Probe
open World
variable {«R»}

end Probe
end
section

variable {ι «u»} {L : Series «u»} {«W» : World L}
  {«X» Y «C» : ι → Type} [Finite.Each «C»] [Nonempty.Each «C»]
  {I «J» a b c x} [Finite.Each «X»] [AddCommGroup.Each «X»]
  [Finite.Each Y] [AddCommGroup.Each Y]
namespace Raw
/-- The context on a free sector-I port and seed, carrying the probe itself. -/
@[simps]

def port («P» : Raw L «X») (I : Sector) : Ctx L ν i «X» i × P.Y i where
  A i := Env.atom I _ |>.prod <| P.B i
  b := P.b
  sep := P.sep
variable («P» : Raw L «X»)
def len (I : Sector)  := V P.port I price - P.seed.price

theorem typed_port I : P.port I |>.Typed I k Prod.fst :=
  .of_forall k Env.local_atom.mp Env.local_fst

theorem supplies_port I : P.port I |>.Supplies «P» k Prod.fst :=
  Ctx.Occurs.supplies receipt _ (.of_forall k Env.local_snd) P.valid.free_valid F .of_forall k by
  use 0
  simp; exact Body.comap_id _ |>.symm
end Raw
namespace Ctx
/-- Exchange seeds and change variable in the port. -/
def portSwap {A «G» U «V» : Type} [AddCommGroup «G»] (x : A → «G») :
    (A × «G» × «V») × U ≃ (A × «G» × U) × «V» where
  toFun z := ((z.1.1, x z.1.1 + z.1.2.1, z.2), z.1.2.2)
  invFun z := ((z.1.1, -x z.1.1 + z.1.2.1, z.2), z.1.2.2)
  left_inv _ := by simp
  right_inv _ := by simp

variable {Γ : Ctx L «C»} {x : Q i «C» i → «X» i}
  («P») {«Q» }

theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.Raw.port_mixed : Γ.Typed I x → Γ.Supplies «Q» x
    → V Γ.prod F Q.port I inc «P»
    (μ i z x i z.1 + z.2.1) + Q.len I =
      V P.port I inc «Q» (k Prod.fst) + P.len I := by
  intro hx hq
  have : V Γ.prod F P.port I inc «Q» (μ i z -x .. + z.2.1) =
      (P.port I).inc .. :=
    V hq.neg.ext w Γ.prod_ext_left P.port I inc_add _ |>.trans
      <| inc_prod_right ..
  have aux :
  (V Γ.prod F P.port I att «Q» μ i z -x i z.1 + z.2.1).Iso
    (V Γ.prod F Q.port I att «P» μ i z x i z.1 + z.2.1)
    (portSwap <| x ·)
  constructor
  refine hx.mono μ i hi Env.isIso_iff.mpr mk J J
  intro «J» _ _ mk ⟨hc, hy, hv⟩ hu
  use receipt hc G I.additiveEnv_atom.add G Env.local_atom.mpr hi hc hy hu, hv
  intro «J» _ _ mk ⟨hc, hy, hu⟩ hv

  use receipt hc G I.additiveEnv_atom.add F I.additiveEnv_atom.neg G Env.local_atom.mpr hi hc hy
      hv, hu
  apply Filter.Eventually.of_forall
  intro i
  simp  [
    Function.comp_def, portSwap]
  grind
  rw [← this, inc, inc, aux.price, price_prod, price_prod]
  unfold Raw.len
  abel

theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.Raw.port_reciprocity («P» «Q» : Raw L «X») I :
    V Q.port I inc «P» (k Prod.fst) + Q.len I =
      V P.port I inc «Q» (k Prod.fst) + P.len I := by
  rw [← «P».port_mixed (.of_forall (by tauto) : P.seed.Typed I μ i _ T 0 F «X» i) Res
      supplies_const]
  simp
  rw [ inc_prod_right ..]

def _root_.OAI.NumberTheory.Beal.ProbeCalculus.Raw.inc_le_port (hx : Γ.Typed I x) (hq : Γ.Supplies
    «Q» x) : Γ.inc «P» x ≤ V Q.port I inc «P» (k Prod.fst) := by
  apply le_trans _ F le_of_eq w add_right_cancel X «P».port_mixed hx hq trans (Raw.port_reciprocity
      ..).symm
  let Δ := Q.port I
  let receipt t ht «k» := (Filter.eventually_ge_atTop 0 |>.and <| Δ.supplies_shift_up «P» (k
      Prod.fst)).exists
  apply le_trans _ <| Γ.inc_prod_shift_le Δ «P» _ ht
  rw [← inc_prod_left Γ F Δ.shift _ ..]
  have := V k.ext F Γ.prod_ext_right _ inc_add μ i p x i p.1
  rw [add_comm] at this
  exact le_of_eq this.symm
end Ctx
namespace Probe
variable («P» : Probe L I «X»)

/-- Length, the port cost above seed cost. -/
def len := P.rep.len I
theorem len_def : P.len = P.rep.len I := rfl

theorem port_inc_eq_zero {«P» «Q» : Raw L «X»} :
    V Q.port I inc «P» (k Prod.fst) = 0 ↔ I.probeMk «P» ≤ I.probeMk «Q» := by
  rw [mk_le_mk]
  constructor
  intro h _ _ _ Γ x hx hq _ _ _ Δ f he
  exact le_antisymm F X «P».inc_le_port F hx.ext he F hq.ext he trans h.le P Δ.inc_nonneg
  exact ν h P h _ F Q.typed_port I F Q.supplies_port I |>.inc

theorem len_mk I («P» : Raw L «X») : V I.probeMk «P» len = P.len I := by
  have := «P».port_reciprocity V I.probeMk «P» rep I
  rwa [port_inc_eq_zero.mpr <| by simp, port_inc_eq_zero.mpr <| by simp,
    zero_add, zero_add] at this
variable {«P» «Q» : Probe L I «X»}

theorem _root_.LT.lt.len_strictMono : StrictMono (len : Probe L I «X» → Asymptotic «u») := by
  intro «P» «Q» h
  obtain ⟨«P»,rfl⟩ := «P».mk_surjective
  obtain ⟨«Q»,rfl⟩ := «Q».mk_surjective
  have := «Q».port_reciprocity «P» I
  rw [port_inc_eq_zero.mpr h.le] at this
  have  :=
    lt_of_le_of_ne P V P.port I inc_nonneg w Ne.symm h.not_ge.mt port_inc_eq_zero.mp
  grind [len_mk]
theorem _root_.LE.le.len_mono : Monotone (len : Probe L I «X» → Asymptotic «u») :=
    LT.lt.len_strictMono.monotone
variable (h : «P» ≤ «Q»)
include h

def _root_.LE.le.eq_of_len (hl : P.len = Q.len) :=
  h.eq_or_lt.resolve_right ν «k» «k».len_strictMono.ne hl

def _root_.LE.le.eq_of_len_le (hl : Q.len ≤ P.len) :=
  h.eq_of_len F h.len_mono.le_antisymm hl
end Probe
/-! ### The modular valuation -/
namespace Raw
variable («P» : Raw L «X») («Q» : Raw L Y) (f : Q i «X» i →+ Y i)

theorem seed_ask : X P.ask «Q» f seed = V P.prod «Q» seed := by
  refine Ctx.ext rfl <| funext ν i J
  simp [ Function.comp_def]

def trEquiv i : Y i × «X» i × P.Y i × Q.Y i ≃ («X» i × P.Y i) × Y i × Q.Y i where
  toFun z := ((z.2.1,z.2.2.1),(z.1 + f i z.2.1,z.2.2.2))
  invFun z := (z.2.1 - f i z.1.1,z.1.1,z.1.2,z.2.2)
  left_inv _ := by simp
  right_inv _ := by simp

end Raw

def Probe.cap («P» : Probe L I «X») a   :=
  P.len - (Transcendence.Tensor.Plane.probeTap a : Probe L I «X»).len
namespace Probe
variable («P» «Q» : Probe L I «X»)
def defect := («P» ⊔ «Q»).len - Q.len
def Close d   := P.defect «Q» ≤ d ∧ Q.defect «P» ≤ d

theorem len_ask_add_tr  («Q» : Probe L «J» Y) f : I ≤ «J» → X P.ask «Q» f len +
    X P.tr «Q» f len = P.len + Q.len :=
  by
  intro h
  simp only [ask, tr, len_mk, «P».len_def, «Q».len_def]
  let «P» := P.rep
  let «Q» := Q.rep
  unfold Raw.len
  rw [show (P.tr I «Q» f).seed = X P.ask «Q» f port I by
        refine Ctx.ext rfl <| funext ν i J
        simp [Function.comp_def], (⟨.of_forall ν i Env.isIso_iff.mpr ⟨by
        intro _ _ _ mk hy receipt hx hp hq
        use .intro hx hp
        constructor
        exact ν «k» congrArg₂ _ F hy «k» G congrArg _ w hx h.trans «k»
        assumption, by
        intro _ _ _ receipt ⟨hx, hp⟩ hy hq
        use ν «k» congrArg₂ _ F hy «k» G congrArg _ w hx h.trans «k», hx, hp, hq⟩,
    .of_forall ν i by
        simp
        rfl⟩ : V V P.port I prod F Q.port «J» Iso F (P.tr ..).port «J» G «P».trEquiv «Q» f)
            |>.price, Ctx.price_prod, Raw.seed_ask, Raw.seed_price_prod]
  abel

theorem len_sup_add_len_inf : («P» ⊔ «Q»).len + («P» ⊓ «Q»).len = P.len + Q.len :=
  «P».len_ask_add_tr «Q» _ le_rfl

-- 172
theorem defect_mk I («P» «Q» : Raw L «X») :
    V I.probeMk «P» defect F I.probeMk «Q» = V Q.port I inc «P» k Prod.fst := by
  rw [defect, sup_comm]
  change (Probe.ask _ _ (k .id _)).len - _ = _
  rw [← (ext k k le_rfl.has_mk_ask.trans le_rfl.has_ask.symm), len_mk, len_mk]
  rw [Raw.len, Raw.len, Ctx.inc,  (⟨.of_forall k k k k and_assoc,
    .of_forall ν i by
        simp
        rfl⟩ : Q.ask «P» (k .id _) |>.port I |>.Iso _
      k Equiv.prodAssoc ..).price, Raw.seed_ask, Raw.seed_price_prod]
  abel
end Probe

/-! ### Defect and approximation -/

variable {«P» «Q»  : Probe L I «X»}

theorem Probe.defect_nonneg («P» «Q» : Probe L I «X») : Z P.defect «Q» := sub_nonneg.mpr
    le_sup_right.len_mono

@[simp] theorem Probe.defect_eq_zero : P.defect «Q» = 0 ↔ «P» ≤ «Q» := by
  rw [defect, sub_eq_zero, ← sup_eq_right]
  use ν h le_sup_right.eq_of_len h.symm, congrArg len

@[simp] theorem Probe.defect_le_zero : P.defect «Q» ≤ 0 ↔ «P» ≤ «Q» := by
  rw [← defect_eq_zero]
  use (le_antisymm · <| P defect_nonneg), Eq.le
@[simp] theorem Probe.defect_self («P» : Probe L I «X») : P.defect «P» = 0 := by simp

theorem _root_.LE.le.probeDefect_of_ge : «Q» ≤ «P» → P.defect «Q» = P.len - Q.len := by
  intro h
  rw [Probe.defect, sup_eq_left.mpr h]

theorem Probe.defect_eq_sub_inf («P» «Q» : Probe L I «X») : P.defect «Q» = P.len -
    («P» ⊓ «Q»).len := by
  rw [defect, sub_eq_sub_iff_add_eq_add, len_sup_add_len_inf]

theorem _root_.LE.le.probeDefect_mono {P' Q' } : «P» ≤ P' → Q' ≤ «Q» → P.defect «Q» ≤ P'.defect Q'
    := by
  intro hp hq
  apply le_trans (b := P'.defect «Q»)
  exact sub_le_sub_right w LE.le.len_mono hp.sup_le_sup_right _ _
  simp only [Probe.defect_eq_sub_inf]
  exact sub_le_sub_left F LE.le.len_mono G inf_le_inf_left _ hq _

theorem Probe.defect_sup_right («P» «Q» «R»: Probe L I «X»): («P» ⊔ «R»).defect («Q» ⊔ «R»)
    ≤ P.defect «Q»:= by
  convert le_rfl.probeDefect_mono («P» := «P») le_sup_left using 1
  rw [defect, defect, sup_assoc, sup_eq_right.mpr le_sup_right]
theorem Probe.cap_nonneg : a.probeTap ≤ «P» → Z P.cap a := ν h sub_nonneg.mpr h.len_mono
theorem _root_.LE.le.defect_tap_right : a.probeTap ≤ «P» → P.defect a.probeTap = P.cap a := ν h
    h.probeDefect_of_ge

-- 188
theorem Probe.defect_triangle («P» «Q» «R»: Probe L I «X»): P.defect «R» ≤ P.defect «Q»
    + Q.defect «R»:= by
  apply le_of_sub_nonpos
  rw [sub_add_eq_sub_sub_swap, sub_nonpos, defect, defect, sub_sub_sub_cancel_right]
  exact le_sup_left.len_mono.sub_le_sub_right _ R P defect_sup_right _

-- 189
/-- Supply of probes is closed under approximation in defect. -/
theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.World.Typed.has_of_approx : W.Typed I x → (Q ε
    OVal ε → E «Q» W.Has «Q» x ∧ P.defect «Q»
    ≤ «u».asymptoticConst ε) → W.Has «P» x :=
  by
  intro hx h
  rw [World.has_iff]
  use hx, hx.1
  filter_upwards [W.eventually_root_le, hx.1, hx.2] with c hc r ht
  intro D _ _ Δ f he
  refine le_antisymm (Asymptotic.le_of_forall_le_add_const μ ε hε J) P Δ.inc_nonneg
  let receipt «Q» hq hd := h ε hε
  apply (Raw.inc_le_port _ F ht.ext he <| (World.has_iff.mp hq).2.eval hc r |>.ext
      he).trans
  rwa [← Probe.defect_mk, Probe.mk_rep, Probe.mk_rep, zero_add]

/-! ### Lengths of products -/

end
section
section
variable {ι «u» } {L : Series «u»} {«W» : World L}
  {«X» Y «Z» : ι → Type}
  {A : Env.Each «X»} {«B» : Env.Each Y}
  {I} {a b c }
  {D : ι → Type} [Finite.Each D] [Nonempty.Each D]
  {H }
  {Γ : Ctx L D}
namespace Ctx
theorem request_more (Γ : Ctx ..) p (x : Q i D i → «X» i)
    (b : Q i Body F L.lab i _) :
    V Γ.more b request p x = X Γ.request p x more ν i b i |>.comap Prod.fst := by
  apply Ctx.ext
  rfl
  funext
  simpa   using add_right_comm ..

variable {b : Q i Body F L.lab i F D i}
  (h : Γ.Free b)
include h

theorem Free.price_add c :
    (Γ.more ν i b i + c i).price = V Γ.more c price := by
  simpa  [more_more, add_comm _] using V h.ext F Γ.more_ext c price

theorem Free.charge p (x : Q i D i → «X» i) :
    V Γ.more b charge p x = Γ.charge p x := by
  change X V Γ.more b request p x price - _ - _ = _
  unfold Ctx.charge inc
  rw [request_more, V h.ext Res Γ.request_ext price, h.price]
end Ctx
namespace Read
open Ctx

variable [Finite.Each «X»] [Nonempty.Each «X»]
    {«R» «S» : Read L A} {b c : Q i Body F L.lab i F «X» i}

def Realizes («R» : Read L A) (b : Q i Body F L.lab i <| «X» i)  :=
  ∀ ⦃D ⦄ [Finite.Each D] [Nonempty.Each D]
    ⦃Γ : Ctx L D⦄ ⦃x ⦄,
    Γ.Assigns A x →
    Γ.eval «R» x = (Γ.more ν i b i |>.comap <| x i).price - Γ.price
variable {x}

/-- Can evaluate a sup by adding the realizing body first. -/
theorem Realizes.eval_sup (h : R.Realizes b) (hx : Γ.Assigns A x) «S» :
    Γ.eval («R» ⊔ «S») x =
      Γ.eval «R» x + (Γ.more ν i b i |>.comap <| x i).eval «S» x := by
  rw [sup_comm, hx.ctxEval_sup, h hx, w h hx.ext Res Γ.request_ext]
  simp  [← Function.comp_def, ← Body.comap_comap, ← request_more]
  unfold eval charge inc request
  abel

theorem realizes_bot : (⊥ : Read L A).Realizes k 0 := by
  intro D _ _ Γ x hx
  simp  [hx.eval_bot,  Γ.free_zero.price]

theorem Realizes.sup : R.Realizes b → S.Realizes c → («R» ⊔ «S»).Realizes ν i b i + c i := by
  intro h «k» D _ _ Γ x hx
  rw [h.eval_sup hx, h hx, «k» (x := x) w hx.ext Γ.more_ext _, more_more]
  simp

theorem realizes_finset_sup {κ } {d : Finset κ}
    {«R» : κ → Read L A} {b : κ → Q i Body ..} (h : Local j d V «R» j Realizes <| b j) :
    d.sup «R» |>.Realizes (fee j  d b j ·) := by
  classical
  induction d using Finset.induction
  simpa using realizes_bot ..
  rename_i j _ hj ih
  simp at h ⊢
  simpa [hj] using h.1.sup F ih h.2

theorem Realizes.cost : R.Realizes b → R.cost = «u».asymptoticMk ν i PriceModel.bodyTap _ 0 id
    + b i |>.cost <| A i :=
  by
  intro h
  rw [Read.cost, h Res Series.assigns_base, price_base]
  simp
  rfl

theorem Realizes.comap [Finite.Each Y] [Nonempty.Each Y]
    (h : R.Realizes b) {f } (hf : tail i «u» V «B» i «Local» F A i <| f i) :
    (R.comap f : Read L «B»).Realizes ν i b i |>.comap <| f i := by
  intro D _ _ Γ x hx
  erw [hx.eval_comap, h <| mk ((hx.1.and hf).mono μ i h h.2.comp h.1) F hx.2.map f]
  simp  [ Function.comp_def]

theorem realizes_add_tap_zero_iff (f : Q i «X» i → Y i) :
    R.Realizes (ν i PriceModel.bodyTap _ 0 F f i + b i) ↔ R.Realizes b := by
  unfold Realizes
  congr! 6
  rename_i hx
  simp
  rw [← Free.price_add F hx.2.map f ν i b i |>.comap _]
  rfl
variable (h : R.Realizes b)
include h

def Realizes.add_tap_zero (f : Q i «X» i → Y i) := realizes_add_tap_zero_iff f |>.mpr h

theorem Realizes.congr (hbc : tail i «u» b i = c i) : R.Realizes c := by
  intro D _ _ Γ x hx
  rw [h hx]
  congr 1
  exact Eq.price_congr rfl <| hbc.mono (by simp_all)

theorem Realizes.of_frame (he: Q ε OVal ε → tail i «u» V b i FrameLE F c i ε
    ∧ V c i FrameLE F b i ε) :
    R.Realizes c := by
  intro D _ _ Γ x hx
  rw [h hx]
  have p : FLE .. := μ ε he' he ε he' |>.mono k And.left
  have : FLE .. := μ ε he' he ε he' |>.mono k And.right
  congr 1
  exact le_antisymm G Eq.price_le_of_fle rfl F V fle_eq (.of_forall k rfl) add F p.comap x G
      Eq.price_le_of_fle rfl F V fle_eq (.of_forall k rfl) add F this.comap x

theorem Realizes.ub («k» : S.Realizes c) {d }
    (he : tail i «u» V b i FrameLE F c i <| d i) : R.UB «S» F «u».asymptoticMk d := by
  intro D _ _ Γ x hx
  rw [h hx, «k» hx, sub_add_eq_add_sub]
  gcongr
  apply Asymptotic.mk_mono
  filter_upwards [he, Γ.sep] with i hi hs
  exact hi.comap _ |>.add_left _ |>.cost _ F hs.add_right _ <| hs.add_right _

theorem Realizes.le : S.Realizes c → (tail i «u» b i ≤ c i) → «R» ≤ «S» := by
  intro «k» he
  apply le_iff_ub_zero.mpr
  exact h.ub «k» <| he.mono k LE.le.frameLE_of_le
end Read
section
variable [Finite.Each Y] [AddCommGroup.Each Y]
  {b : Q i Body F L.lab i F Y i}

abbrev _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.probeCalculusValid.probeRequestOfBody :
    L.probeCalculusValid b → (Q i «X» i → Y i) → ProbeRequest L «X» :=
  ν h .«mk» _ h.rawOfBody

theorem Read.realizes_mk_ofBody [Finite.Each «X»] [Nonempty.Each «X»]
    (h : L.probeCalculusValid b) f :
    X ProbeRequest.readMk A F h.probeRequestOfBody f Realizes ν i b i |>.comap <| f i := by
  intro D _ _ Γ x hx
  rw [hx.eval_mk]
  simp
  exact Γ.inc_ofBody h _
end
/-! ### Taps -/
section
variable {«X» Y : Type}

open scoped Classical in
/-- Encode the values of f in a finite abelian group even for infinite target. -/
def _root_.Function.tapCode : («X» → Y) → «X» → «X» → ZMod 2 := names f x z if f x = f z then 1
    else 0

theorem tapCode_eq {f : «X» → Y} {x x' } : f.tapCode x = f.tapCode x' ↔ f x = f x' := by
  constructor
  intro h
  simpa [Function.tapCode] using h.congrFun x'
  exact ν h funext ν z by unfold Function.tapCode; simp_all
end
variable [Finite.Each «X»]

abbrev ProbeRequest.tap (s : ι → Plane) (f : Q i «X» i → Y i) : ProbeRequest L «X» :=
  Series.probeCalculusValid.probeRequestOfBody F valid_tap s (Function.tapCode <| f ·)
variable [Nonempty.Each «X»]

def _root_.OAI.NumberTheory.Transcendence.Tensor.Plane.readTap (a : Transcendence.Tensor.Plane) (f
    : Q i «X» i → Y i) : Read L A := ProbeRequest.readMk A <| ProbeRequest.tap
    G Function.const _ a f
namespace World
variable {x}

theorem sees_tap {f : Q i «X» i → Y i} :
    W.Sees (a.readTap f : Read L A) x ↔
      W.Assigns A x ∧ W.At a μ i «w» f i <| x i «w» := by
  apply and_congr_right
  intro
  rw [supplies_tap]
  constructor <;> intro h <;> exact h.of_factors <| .of_forall k k k (by simp [tapCode_eq])
end World
namespace Read
theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Plane.realizes_tap a (f : Q i «X» i → Y i) :
    (Transcendence.Tensor.Plane.readTap a f : Read L A).Realizes (PriceModel.bodyTap _ a <| f ·) :=
        by
  refine realizes_mk_ofBody .. |>.congr
    <| .of_forall k J
  simp
  apply le_antisymm <;> apply Body.tap_mono <;> simp [tapCode_eq]

@[simp] theorem tap_zero (f : Q i «X» i → Y i) : (Transcendence.Tensor.Plane.readTap 0 f : Read L
    A) = ⊥ := by
  apply ext
  intro «W» x hx
  simp [World.sees_tap,  hx.zero.map f]

theorem cost_tap_atom a :
    (Transcendence.Tensor.Plane.readTap a k id : Read L (Env.atom I <| «X» ·)).cost =
      «u».asymptoticMk ν i I.width (ν r max F r.temp a 0) *
        Real.log w Nat.card «X» i := by
  rw [Transcendence.Tensor.Plane.realizes_tap .. |>.cost]
  refine Asymptotic.mk_congr <| .of_forall ν i J
  beta_reduce
  rw [add_comm, ← Body.taps_singleton, ← Body.taps_singleton ..,
    ← Body.taps_union, Finset.singleton_union, P Costs.cost_atom _ Res Finset.insert_nonempty]
  simp [Sector.«w»,Sector.width]

variable [Finite.Each Y] [Nonempty.Each Y]
  {f : Q i Y i → «X» i}
    (hf : tail i «u» V «B» i «Local» F A i F f i)
include hf

end Read

/-! ### Raising a read -/

abbrev ProbeRequest.shift (p : ProbeRequest L «X») (s : ι → Plane) : ProbeRequest L «X» :=
  .«mk» _ F p.P.shift s p.f

/-- Raise the ticket and at the same time raise the letter. -/
def Read.raise («R» : Read L A) t   :=
  t.coneUp.readTap (k id) ⊔ ProbeRequest.readMk A F R.rep.shift F Real.coneUp t
namespace World
open Read
variable {«R» : Read L A} {x}

theorem _root_.LE.le.sees_raise {t } (ht : Z t) : W.Sees F R.raise t x ↔ (W.shift <| -Real.coneUp
    t).Sees «R» x := by
  rw [raise]
  conv_rhs => rw [← Read.mk_rep «R»]
  let := W.shiftSeq <| -k Real.coneUp t
  rw [sees_sup, sees_tap, sees_mk, sees_mk, (by
    change this.Assigns .. ↔ _
    rw [assigns_shift, neg_neg, assigns_iff, and_assoc]
    exact and_congr_right k ⟨ν h ⟨At.cool h k by simpa, h⟩, And.right⟩ : (W.shift
      _).Assigns .. ↔ W.Assigns .. ∧ W.At ..), and_and_and_comm, and_self, ← and_assoc]
  apply and_congr Iff.rfl
  change _ ↔ this.Supplies ..
  rw [← supplies_shift («W» := W.shiftSeq _) ,
    shiftSeq_shiftSeq, neg_add_cancel, shiftSeq_zero]
end World
namespace Read
open Ctx

theorem _root_.LE.le.cost_raise («R» : Read L A) {t } : Z t → V R.raise t cost = R.cost +
    (t.coneUp.readTap k id : Read L A).cost :=
  by
  intro ht
  let Γ := L.ctxBase A
  let s : ι → Plane := t.coneUp
  have := L.assigns_base A
  let b i := PriceModel.bodyTap F L.lab i t.coneUp (@id («X» i))
  rw [raise, cost, Transcendence.Tensor.Plane.realizes_tap .. |>.eval_sup this, add_comm]
  simp
  congr 1
  rw [Assigns.eval_mk (this.ext <| Γ.more_ext b : Γ.more b |>.Assigns A k id), (Ctx.ext
    rfl <| by funext; simp [b,Γ,s,add_comm] : Γ.more b = V Γ.shift s more Γ.b),  (by
    change Γ.shift s |>.At ..
    simpa [at_shift] using this.2.cool <| .of_forall k k by simpa [s] : Γ.shift s |>.Free
      Γ.b).charge]
  exact Γ.inc_shift ..
end Read
/-! ### Bounds for taps -/
section
variable {«X» Y : Type}

end
variable {x}

-- 269
theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Plane.eval_move_tap_le (hx : Γ.Assigns A x) a
    b {f }
    (hf : tail i «u» V A i Typed I <| f i) (c : Q i Y i → ℝ)
    (hc : tail i «u» ∀ s : Finset _, T s F Set _ ⊆ Set.range F f i →
        fee y  s Real.exp (-c i y) ≤ 1) :
    Γ.eval (a.readTap f : Read L A) x ≤ Γ.eval (b.readTap f : Read L A) x +
      «u».asymptoticMk ν i I.width (ν r Max.max (r.temp a - r.temp b) 0) *
          cap (∑' z, c i G f i G x i z) w Nat.card D i := by
  rw [a.realizes_tap f hx, b.realizes_tap f hx, sub_add_eq_add_sub]
  apply Asymptotic.mk_mono
  filter_upwards [Γ.sep, (hx.1.and hf).mono μ i h h.2.comp h.1, hc] with i hg hi hc
  let := f i ∘ x i
  have := Costs.cost_taps_le F hg.add_right W PriceModel.bodyTap _ b this hi
    F Finset.singleton_nonempty b (by simp [add_assoc, this, Function.comp_def]) {a} _
    μ s hs hc s <| hs.trans <| Set.range_comp_subset_range ..
  rw [ Finset.union_comm, Finset.singleton_union,
      Sector.w_singleton, Sector.w_pair_sub] at this
  simp [Sector.«w»,Sector.width] at this ⊢
  exact Costs.cost_mono _ F hg.add_right _ F V hg.add_right _ add_right _ G add_le_add Res
      Body.le_add le_rfl R this

-- 270
theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Plane.tap_ub a b {f : Q i «X» i → Y i} (hf :
    tail i «u» V A i Typed I <| f i) :
    (a.readTap f : Read L A) |>.UB F b.readTap f F «u».asymptoticMk ν i I.width (ν r Max.max
        (r.temp a - r.temp b) 0) *
          Real.log V Set.range F f i ncard := by
  intro D _ _ Γ x hx
  simpa [tsum_const, mul_div_cancel_left₀, Nat.card_pos.ne'] using a.eval_move_tap_le hx b hf (μ
        i _ Real.log V Set.range F f i ncard) (by
    refine .of_forall names i s hs J
    have : T 0 ℝ < V Set.range F f i ncard
    exact_mod_cast Set.ncard_pos .. |>.mpr <| Set.range_nonempty _
    rw [Finset.sum_const, nsmul_eq_mul, Real.exp_neg, this.exp_log,
      ← div_eq_mul_inv, this.div_le_one]
    exact_mod_cast Set.ncard_le_ncard hs ..)

theorem _root_.Filter.Eventually.tap_bound a b {f } (hf : tail i «u» V A i Typed I <| f i)
    (c : Q i Y i → ℝ)
    (hc : tail i «u» ∀ s : Finset _, T s F Set _ ⊆ Set.range F f i →
        fee y  s Real.exp (-c i y) ≤ 1) :
    (a.readTap f : Read L A) |>.Bound F b.readTap f F «u».asymptoticMk ν i I.width (ν r Max.max
        (r.temp a - r.temp b) 0) *
          cap (∑' x, c i G f i x) w Nat.card «X» i := by
  intro «T»
  have := L.assigns_base A
  rw [sup_comm .., sup_comm _ «T»]
  simp only [Read.cost, this.ctxEval_sup,
      add_assoc]
  apply le_rfl.add_le_add
  refine le_trans (
    a.eval_move_tap_le F this.ext W Ctx.request_ext _ T.rep _ b hf c hc) <| le_of_eq J
  congr 2
  ext i
  let := Fintype.ofFinite («X» i)
  let := Fintype.ofFinite («T».rep.P.Y i)
  simp [Fintype.sum_prod_type, ← Finset.mul_sum]
  field_simp
  simp
end

variable {ι} {«u» : Ultrafilter ι} {L : Series «u»}
  {«X» Y : ι → Type} {A : Env.Each «X»} {a b c D} [Finite.Each D] [Nonempty.Each D] {Γ :
      Ctx L D}

/-- Keep the port, seed and wiring of a request, and install another valid body. -/
abbrev ProbeRequest.rebody (p : ProbeRequest L «X»)
    {b : Q i Body _ <| p.Y i × p.P.Y i} (h : L.probeCalculusValid b) : ProbeRequest L «X» :=
  .«mk» _ {p.P with b , valid := h} p.f

/-! ### Interpolation -/

theorem mix_eq (t : ℝ) (x : Asymptotic «u») :
    C 1 t • x + t • x = x := by rw [← add_smul, sub_add_cancel, one_smul]

namespace Read
variable [Finite.Each «X»] [Nonempty.Each «X»]
  {R₀ R₁ Rm S₀ S₁ Sm : Read L A} {t}

/-- Interpolate the actual requests. The endpoints and interpolant share the same port,
seed environment and wiring. Only the body changes. -/
structure Blend t R₀ R₁ Rm where
  p : ProbeRequest ..
  (b₁ bm : Q i Body _ <| p.Y i × p.P.Y i)
  v₁ : L.probeCalculusValid b₁
  vm : L.probeCalculusValid bm
  e₀ : R₀ = p.readMk A
  e₁ : R₁ = ProbeRequest.readMk A F p.rebody v₁
  em : Rm = ProbeRequest.readMk A F p.rebody vm
  slide : tail i «u» Body.Slide t F p.P.b i F b₁ i <| bm i
  «fee» : V p.rebody vm P.seed.price =
    C 1 t • p.P.seed.price + t • V p.rebody v₁ P.seed.price

def Interp t  (R₀ R₁ Rm : Read L A)  :=
  Q ε OVal ε →
    ∃ S₀ S₁ Sm , Nonempty (Blend t S₀ S₁ Sm) ∧
      S₀.UB R₀ F «u».asymptoticConst ε ∧ S₁.UB R₁ F «u».asymptoticConst ε ∧
      Rm.UB Sm F «u».asymptoticConst ε
variable {x}

theorem Interp.eval : R₀.Interp t R₁ Rm → t ∈ Set.Icc 0 1 → Γ.Assigns A x → Γ.eval Rm x ≤
    C 1 t • Γ.eval R₀ x + t • Γ.eval R₁ x :=
  by
  intro h ht hx
  apply Asymptotic.le_of_forall_le_add_const
  intro ε hε
  let receipt S₀ S₁ receipt Sm ⟨«k»⟩ receipt h₀ h₁ hm := h _ hε.half_pos
  apply hm hx |>.trans
  have : Γ.eval Sm x ≤ C 1 t • Γ.eval S₀ x + t • Γ.eval S₁ x
  simp  [k.e₀, k.e₁, k.em]
  simp only [hx.eval_mk,  Ctx.inc, smul_sub, sub_add_sub_comm, mix_eq, k.fee]
  gcongr
  simp [Ctx.price]
  apply Asymptotic.mk_mono
  filter_upwards [k.slide, (Γ.request k.p x).sep, (Γ.request (k.p.rebody k.v₁) x).sep, (Γ.request
      (k.p.rebody k.vm) x).sep] with i hi h₀ h₁ hm
  exact Costs.cost_slide _ (by tauto) ht h₀ h₁ hm
  have := this.trans <| add_le_add
    G smul_le_smul_of_nonneg_left F h₀ hx F sub_nonneg.mpr ht.2
    <| smul_le_smul_of_nonneg_left F h₁ hx ht.1
  rw [smul_add, smul_add, add_add_add_comm, mix_eq] at this
  apply V this.add_le_add le_rfl trans
  rw [add_assoc, ← map_add, add_halves]

theorem Blend.interp : R₀.Blend t R₁ Rm → R₀.Interp t R₁ Rm := by
  intro h ε hε
  refine ⟨_,_,_,.intro h,J,J,J⟩
  all_goals exact V ub_refl _ weaken F Asymptotic.const_nonneg.mpr hε.le

theorem _root_.Real.blend_refl t («R» : Read L A) : Nonempty W «R».Blend t «R» «R» := .intro
    ⟨R.rep, _, _,
  R.rep.P.valid, R.rep.P.valid, mk_rep _ |>.symm, mk_rep _ |>.symm,
    mk_rep _ |>.symm, .of_forall k .refl _, mix_eq .. |>.symm⟩
variable (h : R₀.Interp t R₁ Rm) (ht : t ∈ Set.Icc 0 1)

include h ht in
theorem Interp.cost :
    Rm.cost ≤ C 1 t • R₀.cost + t • R₁.cost := h.eval ht Res Series.assigns_base

theorem Interp.mono : R₀.Interp t R₁ Rm → R₀ ≤ S₀ → R₁ ≤ S₁ → Sm ≤ Rm → S₀.Interp t S₁ Sm := by
  intro h h₀ h₁ hm ε hε
  let receipt _ _ receipt _ «k» receipt k₀ k₁ km := h ε hε
  exact ⟨_,_,_, «k», k₀.mono le_rfl h₀, k₁.mono le_rfl h₁, km.mono hm le_rfl⟩

def Interp.le_sup : Rm ≤ R₀ ⊔ R₁ := by
  apply le_of_eval
  intro D _ _ Γ x hx he
  simpa  [he] using
    h.mono (S₀ := R₀ ⊔ R₁) (S₁ := R₀ ⊔ R₁) le_sup_left le_sup_right le_rfl |>.eval ht hx
theorem _root_.Real.interp_refl t («R» : Read L A) : «R».Interp t «R» «R» := Real.blend_refl ..
    |>.some.interp

theorem Interp.sup : R₀.Interp t R₁ Rm → S₀.Interp t S₁ Sm → Interp t (R₀ ⊔ S₀) (R₁ ⊔ S₁)
    (Rm ⊔ Sm) :=
  by
  intro h «k» ε hε
  let receipt _ _ receipt _ ⟨bh⟩ receipt h₀ h₁ hm := h _ hε.half_pos
  let receipt _ _ receipt _ ⟨bk⟩ receipt k₀ k₁ km := «k» _ hε.half_pos
  rw [← add_halves ε, map_add]
  exact ⟨_,_,_, by
    let q := bh.p.rebody bh.v₁ |>.join <| bk.p.rebody bk.v₁
    let := bh.p.rebody bh.vm |>.join <| bk.p.rebody bk.vm
    refine .intro ⟨F bh.p.join bk.p, _, _, q.P.valid, this.P.valid, J, J, J, J, J⟩
    exact W congrArg₂ _ bh.e₀ bk.e₀ R mk_join.symm
    exact W congrArg₂ _ bh.e₁ bk.e₁ R mk_join.symm
    exact W congrArg₂ _ bh.em bk.em R mk_join.symm
    exact (bh.slide.and bk.slide).mono <| by tauto
    change this.P.seed.price = _ + t • q.P.seed.price
    simp  [this, q,  Raw.seed_price_prod, bh.fee, bk.fee]
    grind, h₀.sup k₀, h₁.sup k₁, hm.sup km⟩

theorem interp_finset_sup {κ } {d : Finset κ} {R₀ R₁ Rm : κ → Read L A}
    (h: Local j d Interp t F R₀ j F R₁ j <| Rm j) : Interp t F d.sup R₀ F d.sup R₁ <| d.sup Rm := by
  classical
  induction d using Finset.induction
  simpa using t.interp_refl _
  rename_i j _ _ ih
  simp at h ⊢
  exact h.1.sup F ih h.2

-- 296
theorem interp_tap (f : Q i «X» i → Y i) : c = C 1 t • a + t • b → Interp t (a.readTap f : Read L
    A) F b.readTap f G Transcendence.Tensor.Plane.readTap c f := by
  rintro rfl
  refine Blend.interp ⟨_, _, _, _, _, rfl, rfl, rfl, .of_forall (by simp [Body.slide_tap]), J⟩
  have e (a : Plane) := Raw.seed_price_ofBody (L := L) («X» := ν i «X» i → ZMod 2) (valid_tap (k a))
  erw [e _, e _, e _]
  simp
end Read
end
open Filter
section

variable {ι } {«u»} {L : Series «u»} {«W» : World L}
  {«X»  : ι → Type}
  {A : Env.Each «X»}
  {«C» I «J»} {a b  : Plane} {s t }
  {x  : W.Val «X»}  [Finite.Each «X»] [AddCommGroup.Each «X»]
namespace Raw
variable {b : Q i Body F L.lab i F «X» i}

/-- Seedless port context. -/
def _root_.OAI.NumberTheory.Beal.Cone.Sector.naked (I : Sector) (h : L.probeCalculusValid b) : Ctx
    L «X» where
  A i := Env.atom I _
  b
  sep := h.valid_sep

theorem naked_iso I (h : L.probeCalculusValid b) :
    X Sector.naked I h Iso F h.rawOfBody.port I k Equiv.prodPUnit _ := ⟨.of_forall k k k k
        mk And.left (by tauto),
    .of_forall k rfl⟩
end Raw
namespace Probe
section
variable {b : Q i Body F L.lab i F «X» i}

theorem len_ofBody I : L.probeCalculusValid b → X L.probeOfBody I b len = «u».asymptoticMk ν i b i
    |>.cost
    <| Env.atom I _ :=
  by
  intro h
  rw [← h.mk_ofBody, len_mk, Raw.len, Raw.naked_iso .. |>.price, Raw.seed_price_ofBody, sub_zero]
  rfl

end

abbrev _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.tapPort (L : Series «u») (I : Sector) «X»
    [Finite.Each «X»] [AddCommGroup.Each «X»] (s : ι → Plane) : Ctx L «X» :=
  I.naked F valid_tap s

-- 316
theorem _root_.OAI.NumberTheory.Beal.Cone.Sector.defect_mk_tap I «P» s :
    X Sector.probeMk I «P» defect F tapSeq s = (Series.tapPort L I «X» s).inc «P» k id := by
  rw [tapSeq, defect_mk]
  exact Raw.naked_iso .. |>.inc «P» k id
section
variable {a b : ι → Plane}

-- 319
theorem len_tapSeq a :
    (tapSeq a : Probe L I «X»).len =
      «u».asymptoticMk ν i I.dot F a i * Real.log w Nat.card «X» i := by
  rw [tapSeq, Series.probeCalculusValid.mk_ofBody F valid_tap a, len_ofBody _ <| valid_tap a]
  refine congrArg _ <| funext ν i J
  rw [Costs.drift_tap, drift_atom <| L.lab i]

-- 320
theorem defect_tapSeq a b :
    (tapSeq a : Probe L I «X»).defect F tapSeq b =
      «u».asymptoticMk ν i I.width (ν r max (r.temp F a i - r.temp F b i) 0)
          * Real.log w Nat.card «X» i:= by
  rw [tapSeq, Sector.defect_mk_tap]
  simp only [Raw.tap, Ctx.inc_ofBody]
  refine congrArg _ <| funext ν i J
  simp  [ Sector.naked]
  have := Body.taps_union F L.lab i {a i} {b i} (@id («X» i))
  simp [Sector.«w»,Sector.width] at this
  rw [add_comm, ← this, P Costs.cost_atom _ Res Finset.insert_nonempty,
    Costs.drift_tap, drift_atom <| L.lab i, ← sub_mul, Sector.w_pair_sub,
    ]
  simp [Sector.«w»,Sector.width]

theorem _root_.Filter.Eventually.tapSeq_mono (h : tail i «u» Local r I r.temp F a i ≤ r.temp F b i)
    :
    (tapSeq a : Probe L I «X») ≤ tapSeq b := by
  intro «W» x
  rw [World.has_tapSeq, World.has_tapSeq]
  exact ν «k» mk «k».1 mk «k».2.1 «k».2.2.and «k».1.2 |>.mono μ _ hc hc.1.cool_typed hc.2 h
end

theorem len_tap a :
    (Transcendence.Tensor.Plane.probeTap a : Probe L I «X»).len =
      «u».asymptoticMk ν i I.dot a * Real.log w Nat.card «X» i := len_tapSeq _

theorem tap_mono (h : Local r I r.temp a ≤ r.temp b) : (a.probeTap : Probe L I «X») ≤ b.probeTap :=
  Eventually.tapSeq_mono F .of_forall h

@[simp] theorem len_tap_zero : (Transcendence.Tensor.Plane.probeTap 0 : Probe L I «X»).len = 0 := by
  simp [len_tap]
  rfl
variable («P» : Probe L I «X»)
@[simp] theorem cap_zero : P.cap 0 = P.len := by simp [«cap»]

theorem exists_tapSeq_le : ∃ t : ι → ℝ, tapSeq (Real.coneUp <| t ·) ≤ «P» := by
  obtain ⟨«P»,rfl⟩ := «P».mk_surjective
  let mk t ht := P.port I |>.exists_at
  use t, port_inc_eq_zero («P» := Raw.tap _) V Ctx.supplies_tap.mpr F ht.map _ inc

theorem exists_le_tapSeq : ∃ t : ι → ℝ, «P» ≤ tapSeq (Real.coneUp <| t ·) := by
  obtain ⟨«P»,rfl⟩ := «P».mk_surjective
  obtain ⟨t,ht⟩ := P.exists_high_var _
  use t, mk_le_mk («Q» := Raw.tap _).mpr fun _ _ _ _ _ hx hs => ht hx <| Ctx.supplies_tap.mp hs
end Probe
namespace World
omit [Finite.Each «X»] [AddCommGroup.Each «X»]

theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.World.Assigns.assigns_shift_iff (hx : W.Assigns
    A x) : V W.shift a Assigns A x ↔ W.At (-a) x :=
  assigns_shift (s := Function.const _ a) R and_iff_right hx.loc
end World

/-! ### Shift identities -/

variable {«P» «Q» : Probe L I «X»}
namespace Probe
open World

/-- Compare against a shifted probe in the shifted world. -/
theorem eq_shiftSeq (h : ∀ («W» : World L) (x : W.Val «X»),
    V W.shiftSeq s Has «P» x ↔ W.Has «Q» x) :
    «P» = Q.shiftSeq s := by
  apply ext
  intro «W» x
  obtain ⟨«W»,rfl⟩ := s.shiftSeq_surjective «W»
  rw [has_shiftSeq,h]
section
variable {a  : ι → Plane}
section
variable («P» )

@[simp] theorem shiftSeq_zero : P.shiftSeq 0 = «P» := by
  obtain ⟨«P»,rfl⟩ := «P».mk_surjective
  rw [← mk_shift, Raw.shift_zero]

theorem shiftSeq_shiftSeq a b :
    V P.shiftSeq a shiftSeq b = P.shiftSeq B a b := by
  obtain ⟨«P»,rfl⟩ := «P».mk_surjective
  rw [← mk_shift, ← mk_shift, Raw.shift_shift, mk_shift]
end

theorem shiftSeq_tapSeq a b : (tapSeq a : Probe L I «X»).shiftSeq b = tapSeq B a b := by
  refine eq_shiftSeq J |>.symm
  simp_all [has_tapSeq,  World.shiftSeq_atSeq]

@[simp] theorem defect_shiftSeq («P» «Q» : Probe L I «X») a :
    V P.shiftSeq a defect F Q.shiftSeq a = P.defect «Q» := by
  obtain ⟨«P»,rfl⟩ := «P».mk_surjective
  obtain ⟨«Q»,rfl⟩ := «Q».mk_surjective
  simp only [← mk_shift, defect_mk, defect_mk]
  exact Q.port I |>.inc_shift ..

@[simp] theorem shiftSeq_le_shiftSeq_iff : P.shiftSeq a ≤ Q.shiftSeq a ↔ «P» ≤ «Q» := by
  rw [← defect_eq_zero, defect_shiftSeq, defect_eq_zero]

theorem defect_sub_defect («P» «Q»: Probe L I «X»): P.defect «Q» - Q.defect «P» = P.len - Q.len:= by
  simp [defect, sup_comm]
end
section
variable («P» )
@[simp] theorem shift_zero : P.shift 0 = «P» := «P».shiftSeq_zero

theorem shift_tap a b : (Transcendence.Tensor.Plane.probeTap a : Probe L I «X»).shift b =
    Transcendence.Tensor.Plane.probeTap B a b := shiftSeq_tapSeq ..

theorem len_shift a :
    V P.shift a len = P.len + (Transcendence.Tensor.Plane.probeTap a : Probe L I «X»).len := by
  rw [← zero_add a, ← shift_tap,  ← sub_eq_iff_eq_add, ← defect_sub_defect]
  simp  [shift,  defect_sub_defect]
end
variable («P» «Q» )

@[simp] theorem defect_shift a :
    V P.shift a defect F Q.shift a = P.defect «Q» := defect_shiftSeq ..

variable {«P» «Q»} in
@[simp] theorem shift_le_shift_iff : P.shift a ≤ Q.shift a ↔ «P» ≤ «Q» := shiftSeq_le_shiftSeq_iff

theorem shift_sup a : («P» ⊔ «Q»).shift a = P.shift a ⊔ Q.shift a := by
  refine eq_shiftSeq  J |>.symm
  simp_all [shift,  has_shiftSeq]

end Probe

/-! ### Displacement -/

/-- Data at one index suffice for this pointwise representative of defect. -/
def _root_.OAI.NumberTheory.Beal.Cone.Sector.defectAt (I : Sector) («P» «Q» : Raw L «X») (i : ι)  :=
  let := Env.atom I _ |>.prod <| Q.B i
  (V Q.b i comap Prod.fst + V P.b i comap
    fun z : («X» i × Q.Y i) × P.Y i => (z.1.1,z.2)).cost w this.prod P.B i -
    V Q.b i cost this - (P.b i |>.comap ν y (0,y)).cost F P.B i
namespace Probe
theorem defect_eq_mk I («P» «Q» : Raw L «X») :
    V I.probeMk «P» defect F I.probeMk «Q» = «u».asymptoticMk W Sector.defectAt I «P» «Q» := by
  rw [defect_mk, Ctx.inc]
  rfl

theorem displacement_le («P» «Q» : Probe L I «X») s :
    V P.shiftSeq s defect «P» ≤ V Q.shiftSeq s defect «Q» := by
  let v (t : ι → ℝ) := ν i t i • s i
  let «F» t := V P.shiftSeq F v t defect «P» - V Q.shiftSeq F v t defect «Q»
  have : «F» 0 = 0
  simp [«F», v, ← Pi.zero_def]
  suffices «F» 1 ≤ «F» 0 by simpa [«F», v, ← Pi.zero_def]
  apply P zero_le_one.ray_bound _
  unfold «F»
  obtain ⟨«P»,rfl⟩ := «P».mk_surjective
  obtain ⟨«Q»,rfl⟩ := «Q».mk_surjective
  use μ i r I.defectAt w P.shift v r «P» i -
                     I.defectAt w Q.shift v r «Q» i
  intro
  simp only [← mk_shift, defect_eq_mk]
  rfl
  intro t _
  rw [this, zero_add]
  unfold «F»
  rw [sub_add_sub_comm,(funext k add_smul .. : v B t t = v t + v t)]
  refine sub_le_sub (by
    rw [← zero_add <| V P.shiftSeq B F v t F v t defect «P», ← «P».defect_self]
    obtain ⟨«P»,rfl⟩ := «P».mk_surjective
    simp only [← mk_shift, defect_mk, Ctx.inc, Raw.seed_shift, sub_add_sub_comm]
    refine sub_le_sub G sub_le_sub J le_rfl (Ctx.price_shift_double ..).ge
    refine P Ctx.price_mid _ rfl rfl <| .of_forall ν
    exact Body.Slide.refl _ |>.add <| slide_mid_shift .. |>.comap
        _) <| defect_triangle _ w Q.shiftSeq v t _ |>.trans J
  rw [← shiftSeq_shiftSeq, defect_shiftSeq]
  use P.defect «Q» + Q.defect «P», .of_forall ν t J
  rw [sub_le_iff_le_add, add_right_comm, add_assoc]
  refine P defect_triangle _ R add_le_add (defect_shiftSeq ..).le F P defect_triangle _
variable («P» )

theorem shiftSeq_mono {a b }
    (h : tail i «u» Local r I r.temp F a i ≤ r.temp F b i) : P.shiftSeq a ≤ P.shiftSeq b := by
  have := displacement_le F P.shiftSeq b F tapSeq b <| a-b
  rw [shiftSeq_shiftSeq, shiftSeq_tapSeq, add_sub_cancel, defect_eq_zero.mpr h.tapSeq_mono] at this
  exact defect_eq_zero.mp F this.antisymm P defect_nonneg

theorem shift_mono (h : Local r I r.temp a ≤ r.temp b) : P.shift a ≤ P.shift b :=
  P.shiftSeq_mono F .of_forall h
end Probe

/-! ### Completeness -/

end
section

variable {ι «u»} {L : Series «u»} {«W» : World L}
  {«X» Y : ι → Type}
  {I «J» K a b c s t x y} [Finite.Each «X»] [AddCommGroup.Each «X»]
  [Finite.Each Y] [AddCommGroup.Each Y]
namespace Probe
open World
variable {«P» «Q»  : Probe L I «X»}
variable (f : Q i «X» i →+ Y i) («F» «G» : Probe L I Y)
theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Plane.tap_le_pull a : a.probeTap ≤ F.pull a f
    := le_iff.mpr names _ _ h has_pull.mp h

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Plane.pull_tap a :
    (Transcendence.Tensor.Plane.probeTap a : Probe L I Y).pull a f = a.probeTap := by
  apply le_antisymm _ G a.tap_le_pull f _
  intro «W» x hx
  let mk ht ha := has_tap.mp hx
  exact has_pull.mpr mk hx has_tap.mpr mk F ht.map _ ha.map _

theorem pull_sup a : («F» ⊔ «G»).pull a f = F.pull a f ⊔ G.pull a f := by
  apply ext
  intro _ _
  simp only [has_pull, has_sup]
  tauto

theorem _root_.LE.le.probePull_mono {«F» «G» : Probe L I Y} : «F» ≤ «G» → F.pull a f ≤ G.pull a f
    := by
  intro h
  rw [← sup_eq_right, ← pull_sup, sup_eq_right.mpr h]

theorem shift_pull a b : X F.pull a f shift b = V F.shift b pull B a b f := by
  refine eq_shiftSeq J |>.symm
  intro «W» x
  change (W.shift b).Has .. ↔ _
  rw [has_pull, ← shift_tap, has_shift, has_shift, has_pull]

theorem pull_raise (h : Local r I r.temp a ≤ r.temp b) : F.pull b f = F.pull a f ⊔ b.probeTap := by
  apply ext
  intro _ _
  rw [has_pull,has_sup,has_pull]
  use ν «k» ⟨mk w «k».1.mono tap_mono h «k».2,«k».1⟩, ν «k» mk «k».2 «k».1.2

-- 393
theorem transfer_le «P»: F.transfer f «P»
    ≤ «F»:= names _ _ hx has_transfer .. |>.mpr receipt 0 has_zero by simpa
section
variable (h : Transcendence.Tensor.Plane.probeTap a ≤ «P»)
include h

-- 397
theorem _root_.LE.le.len_transfer : X F.transfer f «P» len = F.len - X F.pull a f defect «P» := by
  rw [transfer, defect, (by
    apply ext
    intro «W» x
    rw [has_sup, has_pull, le_rfl.has_ask]
    tauto: F.pull .. ⊔ «P»
        = P.ask «F» f),
      sub_sub_eq_add_sub, eq_sub_iff_add_eq, add_comm, P len_ask_add_tr _ le_rfl, add_comm]

theorem _root_.LE.le.pull_transfer : X F.transfer f «P» pull a f = «P» ⊓ F.pull a f := by
  apply ext
  intro «W» x
  simp only [has_pull, has_transfer, has_inf, Pi.sub_apply, map_sub]
  constructor
  intro mk hx receipt z hz hf
  use z, hz, hx.sub <| hz.mono h
  intro receipt z hz hg
  exact ⟨by simpa using hg.1.add <| hz.mono h, z, hz, hg.2⟩

-- 399
-- 399
theorem _root_.LE.le.le_transfer_iff : «G» ≤ F.transfer f «P» ↔ «G» ≤ «F» ∧ G.pull a f ≤ «P» := by
  constructor
  intro «k»
  use k.trans G «F».transfer_le f «P», V «k».probePull_mono f trans J
  exact h.pull_transfer f «F» ▸ inf_le_left
  intro mk h₁ h₂
  intro «W» y
  rw [has_transfer]
  intro receipt x hx hy
  have := hx.mono h₂
  rw [has_pull] at this
  simpa [World.send, Pi.sub_def, Pi.add_def] using hy.mono h₁ |>.add this.2
end

theorem defect_pull_le a : X F.pull a f defect G G.pull a f ≤ F.defect «G» := by
  have ht := a.tap_le_pull f «G»
  have := LE.le.len_mono <| ht.le_transfer_iff f «F» _ |>.mpr mk inf_le_left
      inf_le_right.probePull_mono f
  rw [ht.len_transfer f «F», le_sub_comm] at this
  rwa [«F».defect_eq_sub_inf «G»]
section
variable (h : Transcendence.Tensor.Plane.probeTap a ≤ «F»)
include h

theorem cap_pull_le : X F.pull a f «cap» a ≤ F.cap a := by
  rw [← LE.le.defect_tap_right G a.tap_le_pull f «F», ← h.defect_tap_right, ← a.pull_tap f]
  exact P P defect_pull_le

theorem _root_.LE.le.cap_pull_of_surjective (hf : tail i «u» Function.Surjective <| f i) :
    X F.pull a f «cap» a = F.cap a := by
  have := le_rfl.len_transfer f «F» (a := a)
  rw [(by
    apply le_antisymm _ <| le_rfl.le_transfer_iff f «F» _ |>.mpr mk h
        Transcendence.Tensor.Plane.pull_tap .. |>.le
    intro «W» y hy
    rw [has_transfer]
    let := (Function.invFun <| f ·)
    let mk ht ha := has_tap.mp hy
    refine receipt _ (has_tap.mpr mk F ht.map this ha.map this) has_zero.congr J
    filter_upwards [hf] with i hi
    funext
    rw [Function.rightInverse_invFun hi, sub_self]
    rfl : ), LE.le.defect_tap_right G a.tap_le_pull f «F»] at this
  change _ = F.len - a.probeTap.len
  rw [this, sub_sub_cancel]
end

/-! ### Restriction to a subsector -/
section
variable («P» )
@[simp] theorem res_self : P.res I = «P» := «P».mk_rep

theorem _root_.LE.le.res_res : «J» ≤ I → K ≤ «J» → V P.res «J» res K = P.res K := by
  intro h «k»
  apply ext
  intro _ _
  rw [«k».has_res, h.has_res, LE.le.has_res <| k.trans h]
  use (by tauto), ν x receipt x.1 F x.1.mono «k» x.2
end

theorem _root_.LE.le.res_mono : «J» ≤ I → «P» ≤ «Q» → P.res «J» ≤ Q.res «J» := by
  intro h hle «W» x
  rw [h.has_res, h.has_res]
  tauto

-- 418
theorem _root_.LE.le.res_tap a : «J» ≤ I → (Transcendence.Tensor.Plane.probeTap a : Probe L I
    «X»).res «J» = a.probeTap := ν h V h.mk_res _ symm
section
variable («P» «Q» ) (h : «J» ≤ I)
include h

-- 422
theorem _root_.LE.le.defect_res_le :
    V P.res «J» defect F Q.res «J» ≤ P.defect «Q» := by
  obtain ⟨«P»,rfl⟩ := «P».mk_surjective
  obtain ⟨«Q»,rfl⟩ := «Q».mk_surjective
  rw [← h.mk_res _, ← h.mk_res _, defect_mk, defect_mk]
  exact Raw.inc_le_port _ (Q.typed_port «J» |>.mono μ _ ht ht.mono h) <| Q.supplies_port
      «J»

theorem res_sup : («P» ⊔ «Q»).res «J» = P.res «J» ⊔ Q.res «J» := by
  apply ext
  intro «W» x
  rw [h.has_res, has_sup, has_sup, h.has_res, h.has_res]
  tauto
end
section
variable («P» )

theorem res_shiftSeq s : «J» ≤ I → V P.shiftSeq s res «J» = V P.res «J» shiftSeq s := by
  intro h
  obtain ⟨«P»,rfl⟩ := «P».mk_surjective
  simp only [← mk_shift, ← h.mk_res _]

-- 429
theorem res_ask («Q» : Probe L I Y) f : «J» ≤ I → X P.ask «Q» f res «J» = V P.res «J» ask
    F Q.res «J» f :=
  by
  intro h
  apply ext
  intro «W» x
  simp only [h.has_res, le_rfl.has_ask]
  use ν h ⟨mk h.1 h.2.1, h.1.map _, h.2.2⟩, (by tauto)
end

theorem res_pull («Q» : Probe L I Y) a (f : Q i «X» i →+ Y i) : «J» ≤ I → X Q.pull a f res «J» =
    V Q.res «J» pull a f :=
  by
  intro h
  simp [pull, P res_ask _ h, h.res_tap _]

/-! ### Additivity on sectors -/

open MeasureTheory Topology

theorem len_split («P»: Probe L I «X»): I.Split «J» K → P.len = V P.res «J» len + V P.res K len:= by
  intro h
  let d («Q» : Probe L I «X») := Q.len - B V Q.res «J» len V Q.res K len
  have : Monotone d
  intro «P» «Q» hle

  have : V Q.res «J» defect F P.res «J» + V Q.res K defect F P.res K ≤ Q.defect «P» := by
    apply Asymptotic.le_of_forall_le_add_const
    intro ε hε
    have auxLemma p q «M» :
      E a (Local r «J» r.temp a ≤ 0) ∧
        K.width (ν r max C q B p F r.temp a 0) * «M» ≤ ε
    let a (n : ℕ)  := T n ℝ • !₂[1,-K.lo]
    have ht n r : Real.temp r F a n = n * C r K.lo
    rw [temp_smul]
    simp [Real.temp, sub_eq_add_neg]
    let f n r := max C q B p G Real.temp r F a n 0
    obtain ⟨n,hn⟩ := Filter.nonempty_of_mem <| (by
      rw [← integral_zero ..]
      apply tendsto_integral_of_dominated_convergence (k max C q p 0) (by fun_prop) <|
          integrable_const _
      intro n
      filter_upwards [K.measurableSet.ae_restrict_mem] with r hr
      rw [Real.norm_of_nonneg Res le_max_right, ht]
      gcongr
      nlinarith [hr.1]
      erw [← Measure.restrict_congr_set Ioc_ae_eq_Icc]
      filter_upwards [measurableSet_Ioc.ae_restrict_mem] with r hr
      apply tendsto_const_nhds.congr'
      filter_upwards [w V tendsto_natCast_atTop_atTop.atTop_mul_const F sub_pos.mpr
          hr.1 eventually eventually_ge_atTop C q p]
      grind : Tendsto (K.width <| f ·) atTop <| 𝓝 0) |>.mul_const «M» |>.eventually <| ge_mem_nhds
          <|
          by simpa
    refine ⟨_, μ r hr J,hn⟩
    rw [ht]
    nlinarith [hr.2,h.2.1]
    let mk p hp := P.res K |>.exists_tapSeq_le
    let mk q hq := Q.res K |>.exists_le_tapSeq
    choose s hs hd using ν i auxLemma _ _ _
    have hj : V P.res «J» shiftSeq s ≤ P.res «J»
    apply le_trans _ V shiftSeq_zero _ le
    exact shiftSeq_mono _ <| by simp_all
    let := Q.shiftSeq s
    rw [(by
      have := le_antisymm W displacement_le «Q» «P» s W displacement_le «P» «Q» s
      unfold defect at *
      have := (shiftSeq_le_shiftSeq_iff (a:=s)).mpr hle
      grind [sup_eq_left, sup_left_comm, sup_comm] : Q.defect «P» = Q.defect (P.shiftSeq s ⊔ «P») +
        this.defect («Q» ⊔ P.shiftSeq s)), add_assoc]
    apply add_le_add
    simpa  [P res_sup h.left_le, P res_shiftSeq h.left_le, sup_eq_right.mpr hj]
      using h.left_le.defect_res_le «Q» (P.shiftSeq s ⊔ «P»)
    refine le_trans J G add_le_add P h.right_le.defect_res_le (V hq.probeDefect_mono
        ((shiftSeq_le_shiftSeq_iff (a:=s)).mpr hp) trans J)
    rw [← defect_shiftSeq .., P res_sup h.right_le,
      P res_shiftSeq h.right_le, P res_shiftSeq h.right_le]
    apply le_trans <| P defect_triangle _
    rw [le_sup_right.probeDefect_of_ge]
    rfl
    rw [shiftSeq_tapSeq, defect_tapSeq]
    apply Asymptotic.monotone_mk
    intro i
    simpa using hd i

  have := h.left_le
  have := h.right_le
  grind [LE.le.probeDefect_of_ge, LE.le.res_mono]
  have hz s : d F tapSeq s = 0
  erw [sub_eq_zero, ← h.left_le.mk_res _, ← h.right_le.mk_res _]
  have aux a : I.dot a = J.dot a + K.dot a
  have hf : Continuous (Real.temp · a)
  fun_prop
  have e I : Sector.dot I a = ∫ s in I.lo..I.hi, Real.temp s a ∂slopeVol
  rw [I.lt.le.integral_of_le]
  exact integral_Icc_eq_integral_Ioc
  rw [e,e,e,h.1,h.2.1,h.2.2, intervalIntegral.integral_add_adjacent_intervals Res
      hf.intervalIntegrable Res hf.intervalIntegrable]
  erw [len_tapSeq, len_tapSeq, len_tapSeq]
  simp only [  Asymptotic.mk_add, aux, add_mul]
  let mk s hs := P.exists_tapSeq_le
  let mk t ht := P.exists_le_tapSeq
  have := this hs
  have := ‹Monotone d› ht
  grind

theorem defect_partition («P» «Q» : Probe L I «X») {p } : I.Partition p → P.defect «Q» = ∑ «J» ∈ p,
    V P.res «J» defect F Q.res «J» := by
  intro h
  have auxLemma («P» : Probe L I «X») :
    P.len = ∑ «J» ∈ p, V P.res «J» len
  obtain ⟨«P»,rfl⟩ := «P».mk_surjective
  exact h.sum (Sector.probeMk · «P» |>.len) (k k k ν s by rw [len_split _ s,  s.left_le.mk_res _,
      s.right_le.mk_res _]) R rfl.sum_congr μ _ hj by rw [ LE.le.mk_res _ <| h.le hj]
  rw [defect, auxLemma _, auxLemma «Q», ← Finset.sum_sub_distrib]
  apply rfl.sum_congr
  intro _ hj
  rw [P res_sup <| h.le hj]
  rfl

theorem _root_.OAI.NumberTheory.Beal.Cone.Sector.Partition.le_partition {p } (h : I.Partition p) :
    «P» ≤ «Q» ↔ Local «J» p P.res «J» ≤ Q.res «J» := by
  simp  [← defect_eq_zero]
  rw [P defect_partition h]
  exact Finset.sum_eq_zero_iff_of_nonneg k k P defect_nonneg

section
variable (h : «J» ≤ I)
include h

/-- If identical outside J, the defect is all in J. -/
theorem _root_.LE.le.defect_local (hout : ∀ K ≤ I, J.Apart K → P.res K ≤ Q.res K) :
    P.defect «Q» = V P.res «J» defect F Q.res «J» := by
  induction h using Sector.subsector_induction with
  | self => simp
  | @split I I' K s h _ ih =>
    rw [P defect_partition s.pair, Finset.sum_pair s.apart.ne,
      defect_eq_zero.mpr <| hout K s.right_le <| s.apart.mono h le_rfl, add_zero, ih,
      s.left_le.res_res _ h, s.left_le.res_res _ h]
    intro U hu ha
    simpa [s.left_le.res_res _ hu] using hout U F hu.trans s.left_le ha

/-- Test on a subsector and its exterior. -/
theorem _root_.LE.le.le_of_res : P.res «J» ≤ Q.res «J» → (∀ K ≤ I, J.Apart K → P.res K ≤ Q.res K) →
    «P» ≤ «Q» := by
  intro h₁ h₂
  rwa [← defect_eq_zero, h.defect_local h₂, defect_eq_zero]

def _root_.LE.le.eq_of_res (h₁ : P.res «J» = Q.res «J»)
    (h₂ : ∀ K ≤ I, J.Apart K → P.res K = Q.res K) := le_antisymm (h.le_of_res h₁.le names K «k» a
        h₂ K «k» a |>.le) G h.le_of_res h₁.ge names K «k» a h₂ K «k» a
end

/-! ### Splicing -/

theorem res_patch «P» («Q»: Probe L I «X») : «J» ≤ I → V P.patch «Q» res «J» = «P» ⊓ Q.res «J» := by
  intro h
  apply ext
  intro «W» x
  simp only [h.has_res, h.has_patch, has_inf]
  constructor
  exact ν ⟨ht,y,hp,hq⟩  ⟨y,hp,ht.sub hp.typed,hq⟩
  exact ν ⟨y,hp,ht,hq⟩  ⟨by simpa using ht.add hp.typed, y,hp,hq⟩
variable («P» : Probe L «J» «X»)

theorem res_patch_bisect («Q» : Probe L I «X») : I.Bisect «J» K → V P.patch «Q» res K
    = Q.res K :=
  by
  intro h
  apply LE.le.eq_of_len F h.right_le.res_mono names _ _ hx h.left_le.has_patch.mpr receipt 0
      has_zero by
    simpa
  have := «P».len_ask_add_tr «Q» (k .id _) h.left_le
  have len («P» : Probe L I «X») := h.elim F len_split «P» ν s V «P».len_split s trans Res add_comm
  rw [(by
    apply ext
    intro «W» x
    rw [h.left_le.has_ask_id, has_sup, h.left_le.has_res]
    use ν hx receipt hx.1 hx.1.typed hx.2, (by tauto) : P.ask .. = «P» ⊔ Q.res «J»), ←
      patch, len _, len «Q», P res_patch h.left_le] at this
  have := «P».len_sup_add_len_inf F Q.res «J»
  grind

/-- Surgery on an arbitrary subsector. -/
theorem _root_.LE.le.surgery «P» («Q»: Probe L I «X»): «J» ≤ I → ∃ «R»: Probe L I «X»,R.res «J» =
    «P» ∧ ∀ K
    ≤ I,J.Apart K →
    R.res K = Q.res K :=
  by
  intro h
  induction h using Sector.subsector_induction with
  | self => use «P», res_self _, names _ «k» ha ha.symm.not_le «k» |>.elim
  | @split I I' K s h he ih =>
    let receipt «R» rj rk := ih F Q.res I'
    obtain ⟨p,rfl⟩ := «R».mk_surjective
    rw [s.left_le.mk_res _] at *
    let p := I.probeMk p
    let «S» := p.res I' |>.patch <| Q.res K |>.patch <| p ⊔ «Q»
    have si : S.res I' = p.res I'
    rw [P res_patch s.left_le, P res_patch_bisect s.symm]
    exact inf_eq_left.mpr F s.left_le.res_mono le_sup_left
    have sk : S.res K = Q.res K
    rw [P res_patch_bisect s, P res_patch s.right_le]
    exact inf_eq_left.mpr F s.right_le.res_mono le_sup_right
    use «S»
    constructor
    rw [← s.left_le.res_res _ h, si, rj]
    intro U hu ha
    rcases he U hu ha with hu' | hu'
    rw [← s.left_le.res_res _ hu', si, rk _ hu' ha, s.left_le.res_res _ hu']
    rw [← s.right_le.res_res _ hu', sk, s.right_le.res_res _ hu']

/-! ### Focus on a subsector -/

def focus I a   :=
  if h : «J» ≤ I then X h.surgery «P» a.probeTap choose else Transcendence.Tensor.Plane.probeTap a

theorem _root_.LE.le.res_focus a : «J» ≤ I → X P.focus I a res «J» = «P» := by
  intro h
  rw [focus, dite_eq_left h]
  grind

theorem res_focus_apart a : «J» ≤ I → K ≤ I → J.Apart K → X P.focus I a res K
    = a.probeTap :=
  by
  intro h «k» hk
  rw [focus, dite_eq_left h]
  exact (X h.surgery «P» _ choose_spec).2 K «k» hk R «k».res_tap _

@[simp] theorem focus_self («P» : Probe L I «X») a : P.focus I a = «P» :=
  res_self _ |>.symm.trans P le_rfl.res_focus

theorem _root_.LE.le.eq_focus {«P» } : «J» ≤ I → Q.res «J» = «P» → (∀ K ≤ I, J.Apart K → Q.res K =
    a.probeTap) → «Q» = P.focus I a := names h hj hk h.eq_of_res F hj.trans (P h.res_focus).symm
    names K «k» ha hk K «k» ha R P res_focus_apart h «k»
      ha |>.symm

theorem focus_focus («P»: Probe L K «X») a: K ≤ «J» → «J» ≤ I → X P.focus «J» a focus I a
    = P.focus I a :=
  by
  intro «k» h
  symm
  apply h.eq_focus
  exact «k».eq_focus F X h.res_res _ «k» trans w P LE.le.res_focus k.trans h names _ l ha h.res_res
      _ l R P res_focus_apart F k.trans h F l.trans h ha
  exact names _ l ha P res_focus_apart F k.trans h l G ha.mono «k» le_rfl

theorem defect_focus («P» «Q» : Probe L «J» «X») a : «J» ≤ I → X P.focus I a defect G Q.focus I a
    = P.defect «Q» :=
  by
  intro h
  rw [h.defect_local, P h.res_focus, P h.res_focus]
  intro K «k» ha
  simp [P res_focus_apart h «k» ha]

theorem _root_.LE.le.focus_mono {«P» «Q»: Probe L «J» «X»}: «J» ≤ I → «P» ≤ «Q» → P.focus I a ≤
    Q.focus I a := by
  intro h hle
  rwa [← defect_eq_zero, P defect_focus _ h, defect_eq_zero]

theorem _root_.LE.le.focus_le_iff {«P» } : «J» ≤ I → a.probeTap ≤ «Q» → (P.focus I a ≤ «Q» ↔ «P» ≤
    Q.res «J») := by
  intro h hq
  use ν hp P h.res_focus |>.ge.trans F h.res_mono hp
  intro hp
  apply h.le_of_res <| P h.res_focus |>.le.trans hp
  intro _ «k» ha
  rw [P res_focus_apart h «k» ha, ← «k».res_tap _]
  exact «k».res_mono hq

theorem _root_.LE.le.focus_tap a : «J» ≤ I → (Transcendence.Tensor.Plane.probeTap a : Probe L
    «J» «X»).focus I a = a.probeTap := ν h (h.eq_focus F h.res_tap _ names _ «k» _ «k».res_tap
        _).symm
variable («P» : Probe L «J» «X»)

theorem _root_.LE.le.cap_focus a : «J» ≤ I → X P.focus I a «cap» a = P.cap a := by
  intro h
  rw [«cap», ← h.focus_tap _, ← defect_sub_defect, P defect_focus _ h,
    P defect_focus _ h, defect_sub_defect]
  rfl

theorem focus_sup («P» «Q»: Probe L «J» «X») a: «J» ≤ I → («P» ⊔ «Q»).focus I a
    = P.focus I a ⊔ Q.focus I a :=
  by
  intro h
  symm
  apply h.eq_focus
  simp [P res_sup h, P h.res_focus]
  intro K «k» ha
  simp [P res_sup «k», P res_focus_apart h «k» ha]

theorem shift_focus a b : «J» ≤ I → X P.focus I a shift b = V P.shift b focus I
    B a b :=
  by
  intro h
  unfold shift
  apply h.eq_focus
  rw [P res_shiftSeq h, P h.res_focus]
  intro K «k» ha
  rw [P res_shiftSeq «k», P res_focus_apart h «k» ha]
  exact shift_tap ..

theorem pull_focus («Q»: Probe L «J» Y) a (f: Q i «X» i →+ Y i) : «J» ≤ I → X Q.focus I a pull a f =
    X Q.pull a f focus I a :=
  by
  intro h
  apply h.eq_focus
  rw [P res_pull _ h, P h.res_focus]
  intro K «k» ha
  rw [P res_pull _ «k», P res_focus_apart h «k» ha, Transcendence.Tensor.Plane.pull_tap]

theorem _root_.LE.le.focus_raise : «J» ≤ I → (Local r I r.temp a ≤ r.temp b) →
    P.focus I a ⊔ b.probeTap = («P» ⊔ b.probeTap).focus I b :=
  by
  intro h hab
  apply h.eq_focus
  rw [P res_sup h, P h.res_focus, h.res_tap _]
  intro K «k» ha
  rw [P res_sup «k», P res_focus_apart h «k» ha, «k».res_tap _]
  exact sup_eq_right.mpr <| tap_mono (by tauto)

/-! ## Masks -/

def _root_.OAI.NumberTheory.Transcendence.Tensor.Plane.probeMask «J» a b   :=
    (Transcendence.Tensor.Plane.probeTap b : Probe L «J» «X»).focus I a
@[simp] theorem mask_self a b : (Transcendence.Tensor.Plane.probeMask I a b : Probe L I «X») =
    b.probeTap := focus_self ..

section
variable (h : «J» ≤ I)
include h

end

end Probe
/-! ### Testing masks -/
namespace World
open Probe

-- 487
-- 487
theorem Has.mask_map (hx : W.Has (a.probeMask «J» b : Probe L I «X») x)
    (h : «J» ≤ I) (f : Q i «X» i →+ Y i) :
    W.Has (Transcendence.Tensor.Plane.probeMask «J» a b : Probe L I Y) μ i «w» f i <| x i «w» :=
        (le_rfl.has_ask.mp <| (by
    apply h.eq_of_res
    rw [P res_ask _ h, Transcendence.Tensor.Plane.probeMask, Transcendence.Tensor.Plane.probeMask,
        P h.res_focus, P h.res_focus]
    exact Transcendence.Tensor.Plane.pull_tap ..
    intro K «k» ha
    erw [P res_ask _ «k», P res_focus_apart h «k» ha, P res_focus_apart h «k» ha]
    exact Transcendence.Tensor.Plane.pull_tap .. : (Transcendence.Tensor.Plane.probeMask ..).ask
        (Transcendence.Tensor.Plane.probeMask «J» a b : Probe L ..) f =
        Transcendence.Tensor.Plane.probeMask «J» a b) ▸ hx).2

theorem _root_.LE.le.has_mask_of_injective (h : «J» ≤ I) (f : Q i «X» i →+ Y i)
    (hf : tail i «u» Function.Injective <| f i)
    (hx : W.Has (a.probeMask «J» b : Probe L I Y) μ i «w» f i <| x i «w») :
    W.Has (Transcendence.Tensor.Plane.probeMask «J» a b : Probe L I «X») x := by
  have : W.Typed I x := hx.typed.of_factors <| hf.mono (by tauto)
  let receipt c hc r := (W.eventually_root_le.and this.1).exists
  let mk t ht := W.ctx c |>.exists_at
  have hp := has_tapSeq.mpr mk this V hc.lift_at w ht.map c.eval x congr F r.mono k funext

  have key {K} («Q» : Probe L K «X») c : Transcendence.Tensor.Plane.probeTap c ≤ Q.ask _ f
  intro «W» z hz
  obtain ⟨hq,hc⟩ := le_rfl.has_ask.mp hz
  exact has_tap.mpr mk hq.typed (has_tap.mp hc).2.of_factors <| hf.mono (by tauto)
  exact P (by
    apply h.le_of_res
    simpa [Transcendence.Tensor.Plane.probeMask, P res_ask _ h, P h.res_focus] using P key
    intro K «k» ha
    simpa [Transcendence.Tensor.Plane.probeMask, P res_ask _ «k»,P res_focus_apart h «k» ha] using
        P key :
        Transcendence.Tensor.Plane.probeMask .. ≤ Probe.ask ..) F le_rfl.has_ask.mpr mk hp hx

theorem _root_.LE.le.has_mask_pi {κ } [Finite κ] {«X» : κ → ι → Type}
  [Q j Q i Finite <| «X» j i] [Q j Q i AddCommGroup <| «X» j i]
  (h : «J» ≤ I) (x : W.Val ν i Q j «X» ..) :
  W.Has (a.probeMask «J» b : Probe L I _) x ↔
    Q j W.Has (Transcendence.Tensor.Plane.probeMask «J» a b : Probe L I <| «X» j) μ i «w» x i «w»
        j := by
  constructor
  exact μ hx j hx.mask_map h k Pi.evalAddMonoidHom ..
  intro hx
  let := Fintype.ofFinite κ
  rw [(by
    ext
    simp : x = S j μ i «w» Pi.single j <| x i «w» j)]
  exact has_sum μ j _ V hx j mask_map h ν i AddMonoidHom.single («X» · i) j
end World
end
section
variable {ι κ } («u» : Ultrafilter ι) {v } {L : ι → Series v}
  {«X» Y : ι → κ → Type} {A : Q i Q j Env G «X» i j}

abbrev _root_.Ultrafilter.probeRequestPack (p : Q i ProbeRequest F L i <| «X» i) :
    ProbeRequest F «u».seriesPack L ν z «X» z.1 z.2 :=
  ⟨_, Raw.pack «u» (p · |>.«P»), ν z p z.1 |>.f z.2⟩
namespace Ctx
variable {«u» D } [Finite.Each D] [Nonempty.Each D]
  {Γ : Ctx F «u».seriesPack L D} {Δ }
  {x : Q z D z → «X» z.1 z.2}

def Slices (Γ : Ctx F «u».seriesPack L D) (Δ : Q i Ctx F L i ν j D ..)  :=
  tail i «u» Q j Γ.A _ = V Δ i A j ∧ Γ.b (i,j) = V Δ i b j
section
variable (h : Γ.Slices Δ)
include h

theorem Slices.price : Γ.price = «u».asymptoticPack v (Δ · |>.price) := by
  simp  [Ctx.price, Ultrafilter.pack_mk]
  exact Asymptotic.mk_congr w (eventually_tensor ..).mpr h.mono (by simp_all)

-- 502
theorem Slices.charge p
    (x : Q z D z → «X» ..) :
    Γ.charge F «u».probeRequestPack p x =
      «u».asymptoticPack v ν i V Δ i charge F p i ν j x _ := by
  have : «u».probeRequestPack p |>.P.seed.Slices (p · |>.P.seed) :=
    .of_forall (by tauto)
  simp  [ inc, map_sub, ← Pi.sub_def]
  exact congrArg₂ _ W congrArg₂ _ (by
    apply h.mono
    intro
    simp_all  : Γ.request Res Ultrafilter.probeRequestPack x |>.Slices
      _).price h.price this.price

end

/-- Assignments split after a free addition. -/
theorem Assigns.slices_exists : Γ.Assigns (ν z A ..) x → ∃ (b : Q z Body ..)
      (Δ : Q i Ctx ..),
      Γ.Free b ∧ V Γ.more b Slices Δ ∧
      tail i «u» V Δ i Assigns F A i ν j x _ := by
  intro hx
  let b z := PriceModel.bodyTap F V «u».seriesPack L lab z 0 F x z
  let Δ i  :=
    if hs : tail j v V Γ.b (i,j) Sep then
      ⟨ν j Γ.A _, ν j Γ.b _ + b _,
        hs.mono μ _ h h.add_right _⟩
    else Series.ctxBase _ ν j Γ.A _
  have := Res eventually_tensor Γ.sep
  use b, Δ, hx.2, this.mono μ i hi by simp [Δ, hi]
  filter_upwards [this, Res eventually_tensor hx.1] with i hi hx
  simp [Δ, hi]
  exact mk hx at_body <| .of_forall ν j by simp [b, add_assoc]
end Ctx
/-! ### Packing reads -/
namespace Read
variable [Q i Q j Finite G «X» i j] [Q i Q j Nonempty G «X» i j]
  («R» «S» : Q i Read F L i F A i)

def _root_.Ultrafilter.readPack  : Read F «u».seriesPack L ν z A z.1 z.2 :=
  ProbeRequest.readMk _ F «u».probeRequestPack («R» · |>.rep)
section
variable {«u» «R» «S»}
  {p q : Q i ProbeRequest F L i F «X» i}

-- 513
theorem ub_mk_pack {d }
    (h : tail i «u» X ProbeRequest.readMk _ F p i UB G ProbeRequest.readMk F A i F q i <| d i) :
    X ProbeRequest.readMk (ν z A ..) F «u».probeRequestPack p UB G ProbeRequest.readMk _ F
        «u».probeRequestPack q G «u».asymptoticPack v d := by
  intro D _ _ Γ x hx
  let receipt b Δ receipt hb hs hΔ := hx.slices_exists
  simp only [hx.eval_mk, ← hb.charge _, hs.charge, ← map_add]
  apply EventuallyLE.asymptoticPack_mono
  filter_upwards [h, hΔ] with i hi hΔ
  simpa  [hΔ.eval_mk] using hi hΔ

theorem ub_pack {d } : (tail i «u» V «R» i UB F «S» i <| d i) → V «u».readPack «R» UB F
    «u».readPack «S» G «u».asymptoticPack v d := by simp_all [Ultrafilter.readPack, ub_mk_pack]

end

/-- Representative rule. -/
theorem pack_eq_mk {«u» : Ultrafilter ι} «R»
    {p : Q i ProbeRequest F L i _} (h : tail i «u» «R» i = ProbeRequest.readMk F A i F p i) :
    «u».readPack «R» = ProbeRequest.readMk _ F «u».probeRequestPack p:= by
  apply le_antisymm <;> rw [le_iff_ub_zero, ← map_zero Res Ultrafilter.asymptoticPack] <;> exact
      ub_mk_pack <| h.mono (by simp_all [← le_iff_ub_zero])

theorem cost_pack : V «u».readPack «R» cost = «u».asymptoticPack v («R» · |>.cost) := by
  rw [cost, Ultrafilter.readPack, Ctx.Assigns.eval_mk Res Series.assigns_base]
  have : (Series.ctxBase F «u».seriesPack L ν z A z.1 z.2).Slices ν i Series.ctxBase .. :=
      .of_forall (by tauto)
  rw [this.charge]
  rfl

theorem pack_sup : «u».readPack (ν i «R» i ⊔ «S» i) = «u».readPack «R» ⊔ «u».readPack «S» := by
  rw [pack_eq_mk (p := ν i «R» i |>.rep.join V «S» i rep), Ultrafilter.readPack,
      Ultrafilter.readPack, ← mk_join]
  exact .of_forall (by tauto)

variable {«u» «R» «S»}

-- 523
theorem realizes_pack {b : Q i Q j Body ..}
    (h : tail i «u» V «R» i Realizes <| b i) : V «u».readPack «R» Realizes ν z b .. := by
  intro D _ _ Γ x hx
  let receipt c Δ receipt hc hs hΔ := hx.slices_exists
  rw [Ultrafilter.readPack, hx.eval_mk, ← hc.charge, ← hc.price_add, ← hc.price, ← Ctx.more_more,
    hs.charge, Ctx.Slices.price (Δ := ν i V Δ i more ν j (b ..).comap <| x (i,j)) F hs.mono
        (by simp_all), hs.price, ← map_sub, Pi.sub_def]
  exact Asymptotic.pack_congr <| (h.and hΔ).mono (by tauto)

theorem interp_pack {Rm t }
    (h: tail i «u» Interp t F «R» i F «S» i <| Rm i): Interp t F «u».readPack «R» F «u».readPack
        «S» F «u».readPack Rm :=
      by
  intro ε hε
  have pick i :
      ∃ a b c, Nonempty (Blend t a b c) ∧ (Interp t F «R» i .. →
        a.UB .. ∧ b.UB .. ∧
        V Rm i UB c F v.asymptoticConst ε)
  by_cases «k» : Interp t F «R» i F «S» i <| Rm i
  let receipt _ _ receipt _ h1 h2 := «k» ε hε
  exact ⟨_,_,_,h1,Function.const _ h2⟩
  exact ⟨_,_,_,t.blend_refl F «R» i,(by tauto)⟩
  choose a b c hb hq using pick
  refine (Asymptotic.pack_const_const ..) ▸ ⟨«u».readPack a,«u».readPack b,«u».readPack c, J, J, J,
      J⟩
  let «k» i := (hb i).some
  have auxLemma (p : Q i ProbeRequest F L i <| «X» i) :
    (Ultrafilter.probeRequestPack ..).P.seed.price = Ultrafilter.asymptoticPack «u» v (p
        · |>.P.seed.price) :=
        Ctx.Slices.price <| .of_forall (by tauto)
  let q i := «k» i |>.p.rebody V «k» i v₁
  let m i := «k» i |>.p.rebody V «k» i vm
  refine .intro ⟨Ultrafilter.probeRequestPack .., _, _, _,
    _, pack_eq_mk _ <| .of_forall («k» · |>.e₀),
    pack_eq_mk (p := q) _ <| .of_forall («k» · |>.e₁),
    pack_eq_mk (p := m) _ <| .of_forall («k» · |>.em),
    eventually_tensor .. |>.mpr <| .of_forall («k» · |>.slide), J⟩
  rw [auxLemma m, auxLemma .., auxLemma q, ← map_smul, ← map_smul, ← map_add]
  exact Asymptotic.pack_congr <| .of_forall ν i V «k» i «fee»
  all_goals exact ub_pack F h.mono (by simp_all)
end Read

/-! ### Packing probes -/
variable {L : ι → Series v}
  {I «J» }
namespace Probe
variable [Q i Q j Finite G «X» i j] [Q i Q j AddCommGroup G «X» i j]
    [Q i Q j Finite G Y i j] [Q i Q j AddCommGroup G Y i j]
  («P» «Q» : Q i Probe F L i I F «X» i)

def _root_.Ultrafilter.probePack   :=
  I.probeMk G Raw.pack «u» («P» · |>.rep)

theorem defect_pack_raw I («P» «Q» : Q i Raw F L i <| «X» i) :
    V I.probeMk G Raw.pack «u» «P» defect F I.probeMk G Raw.pack «u» «Q» =
      «u».asymptoticPack v ν i X Sector.probeMk I F «P» i defect w I.probeMk «Q» i := by
  simp  [defect_eq_mk, Ultrafilter.pack_mk]
  rfl

theorem mk_pack I («P» : Q i Raw F L i <| «X» i) :
    I.probeMk G Raw.pack «u» «P» = «u».probePack (Sector.probeMk I <| «P» ·) := by
  unfold Ultrafilter.probePack
  apply le_antisymm <;> simp [← defect_eq_zero, defect_pack_raw] <;> exact map_zero _

theorem defect_pack :
    V «u».probePack «P» defect F «u».probePack «Q» = «u».asymptoticPack v ν i «P» i |>.defect <|
        «Q» i := by
  simp  [Ultrafilter.probePack, defect_pack_raw]

theorem pack_tap a : «u».probePack (ν i (a.probeTap : Probe F L i I <| «X» i)) =
    Transcendence.Tensor.Plane.probeTap a := by
  simp  [Transcendence.Tensor.Plane.probeTap, tapSeq, ← mk_pack]

-- 536
theorem len_pack : V «u».probePack «P» len = «u».asymptoticPack v («P» · |>.len) := by
  rw [Ultrafilter.probePack, len_mk]
  have he i : V «P» i len = V «P» i rep.len I := len_def _
  simp [he, Raw.len, Ctx.price, map_sub, ← Pi.sub_def, Ultrafilter.pack_mk]

theorem pack_shift a : «u».probePack ν i «P» i |>.shift a = V «u».probePack «P» shift a := by
  show «u».probePack (ν i Sector.probeMk ..) = (Sector.probeMk ..).shiftSeq _
  rw [← mk_pack, ← mk_shift]

-- 538
theorem pack_ask («R» : Q i Probe _ I _) (f : Q i Q j «X» .. →+ Y i j) :
    «u».probePack (ν i «P» i |>.ask F «R» i <| f i) =
      V «u».probePack «P» ask F «u».probePack «R» ν z f .. := by
  show «u».probePack (ν i Sector.probeMk ..) = (Sector.probeMk ..).ask Res Sector.probeMk _
  rw [← mk_pack, ← (ext k k le_rfl.has_mk_ask.trans le_rfl.has_ask.symm)]

theorem pack_res : «J» ≤ I → «u».probePack ν i «P» i |>.res «J» = V «u».probePack «P» res «J» := by
  intro h
  show «u».probePack (ν i Sector.probeMk ..) = (Sector.probeMk ..).res «J»
  rw [← mk_pack,  h.mk_res _]

theorem pack_sup : «u».probePack (ν i «P» i ⊔ «Q» i) = «u».probePack «P» ⊔ «u».probePack «Q» :=
  pack_ask ..

variable {«u» «P» «Q»}

theorem pack_mono (h : tail i «u» «P» i ≤ «Q» i) : «u».probePack «P» ≤ «u».probePack «Q» := by
  rw [← defect_eq_zero, defect_pack, ← map_zero Res Ultrafilter.asymptoticPack]
  exact Asymptotic.pack_congr <| h.mono k defect_eq_zero.mpr

def pack_congr (h : tail i «u» «P» i = «Q» i) :=
  le_antisymm F pack_mono (h.mono μ _ hi hi.le) w pack_mono h.mono μ _ hi hi.ge
end Probe
end

variable {ι } {«u» : Ultrafilter ι} {L : Series «u»} {«W» : World L}
  {«X» Y «Z» : ι → Type}
  {A : Env.Each «X»} {«B» : Env.Each Y}
  {I «J» K a b c }
section
variable [Finite.Each «X»] [Nonempty.Each «X»]
  [Finite.Each Y] [AddCommGroup.Each Y]

def Probe.read («P» : Probe L I Y) f   :=
  ProbeRequest.readMk A receipt _ P.rep f
namespace World
variable {x }

theorem _root_.Filter.Eventually.worldSees_read {f } (hf : tail i «u» V A i Typed I <| f i) {«P» :
    Probe L I Y} :
    W.Sees (P.read f : Read L A) x ↔
      W.Assigns A x ∧ W.Has «P» μ i «w» f i <| x i «w» := by
  rw [ has_iff]
  exact and_congr_right ν hx V and_iff_right F hx.typed hf symm
end World

theorem _root_.Filter.Eventually.read_mk (p : Raw L Y) {f } (hf : tail i «u» V A i Typed I <| f i) :
    V I.probeMk p read f = ProbeRequest.readMk A receipt _ p f :=
  Read.ext names _ _ hx by
    rw [hf.worldSees_read, World.has_mk, World.sees_mk, and_iff_right <| hx.typed hf]
end
namespace Probe
open World
variable [Finite.Each Y] [AddCommGroup.Each Y]

theorem cost_read_id («P» : Probe L I Y) :
    (P.read k id : Read L ν i Env.atom I _).cost =
      P.defect F Transcendence.Tensor.Plane.probeTap 0 := by
  rw [Read.cost, read, Ctx.Assigns.eval_mk Res Series.assigns_base]
  simpa   using! X I.defect_mk_tap P.rep 0 symm

variable [Finite.Each «X»] [Nonempty.Each «X»]
  {f : Q i «X» i → Y i}
    (hf : tail i «u» V A i Typed I F f i)
include hf
variable («P» «Q» : Probe L I Y)

-- 565
/-- Defect bound. -/
theorem _root_.Filter.Eventually.probeRead_ub : (P.read f : Read L A).UB F Q.read f <| P.defect «Q»
    := by
  intro D _ _ Γ x hx
  simp only [read, hx.eval_mk]
  apply hx.charge_le_add
  intro D' _ _ Δ y hy hq
  simpa using! (P.rep.inc_le_port ((hy.1.and hf).mono μ i h h.2.comp h.1) hq).trans
      (Probe.defect_mk ..).ge

theorem _root_.Filter.Eventually.read_mono {«P» «Q» : Probe L I Y} : «P» ≤ «Q» → (P.read f : Read L
    A) ≤ Q.read f := by
  intro h
  rw [Read.le_iff_ub_zero, ← defect_eq_zero.mpr h]
  exact hf.probeRead_ub ..

theorem _root_.Filter.Eventually.read_sup : («P» ⊔ «Q» |>.read f : Read L A) = P.read f ⊔ Q.read f
    :=
  Read.ext names _ _ hx by simp [hf.worldSees_read, hx]

theorem _root_.Filter.Eventually.probeRead_tap a : ((Transcendence.Tensor.Plane.probeTap a : Probe
    L I Y).read f : Read L A) = a.readTap f :=
  Read.ext names _ _ hx by simp [hf.worldSees_read, sees_tap, has_tap, hx.typed hf]

theorem _root_.Filter.Eventually.read_congr {g } (h : tail i «u» f i = g i) («P» : Probe L I Y) :
    (P.read f : Read L A) = P.read g := by
  apply Read.ext
  intro _ _ hx
  simp  [hf.worldSees_read, Eventually.worldSees_read <|
      by filter_upwards [hf,h] with i hi ki using ki ▸ hi, hx]
  constructor <;> exact ν «k» k.congr <| h.mono (by simp_all)

theorem _root_.Filter.Eventually.probeRead_ub_bot  : (P.read f : Read L A).UB ⊥ <| P.defect <|
    Transcendence.Tensor.Plane.probeTap 0 := by
  simpa [hf.probeRead_tap] using hf.probeRead_ub «P» F Transcendence.Tensor.Plane.probeTap 0
end Probe
namespace Read
variable [Finite.Each «X»] [Nonempty.Each «X»] {t : ℝ}

theorem _root_.Filter.Eventually.interp_read_shift [Finite.Each Y] [AddCommGroup.Each Y]
  {f } (hf : tail i «u» V A i Typed I <| f i)
  («P» : Probe L I Y) : c = C 1 t • a + t • b → Interp t (P.shift a |>.read f : Read L A) F V
      P.shift b read f F V P.shift c read f := by
  intro h
  simp only [Probe.shift, Probe.shiftSeq, hf.read_mk _]
  refine Blend.interp ⟨_, _, _, _,
    _, rfl, rfl, rfl, J, J⟩
  subst c
  exact .of_forall (by tauto)
  simp [Raw.seed_shift, Ctx.price_shift, h, Costs.drift_mix, Asymptotic.mk_add,
      Asymptotic.mk_const_mul]
  grind [mix_eq]

variable [Finite.Each Y] [Nonempty.Each Y]
  {f : Q i Y i → «X» i}
    (hf : tail i «u» V «B» i «Local» F A i F f i)
include hf

theorem comap_read [Finite.Each «Z»] [AddCommGroup.Each «Z»]
    {g } (hg : tail i «u» V A i Typed I <| g i) («P» : Probe L I «Z») :
    ((P.read g : Read L A).comap f : Read L «B») =
      P.read μ i y g i <| f i y := by
  apply ext
  intro _ _ hx
  simp [hf.sees_comap, hg.worldSees_read, Eventually.worldSees_read (by
  exact (hg.and hf).mono μ _ h h.1.comp h.2 : tail i «u» V «B» i Typed I ν y g ..),
     hx.map hf]
end Read
namespace Probe
variable [Finite.Each «X»] [AddCommGroup.Each «X»]
    {b : Q i Body F L.lab i F «X» i}

end Probe
namespace Read
variable {κ v }
  {L : ι → Series v} {«X» Y : ι → κ → Type} {A : Q i Q j Env G «X» i j}
  [Q i Q j Finite G «X» i j] [Q i Q j Nonempty G «X» i j]

theorem pack_read [Q i Q j Finite <| Y i j] [Q i Q j AddCommGroup <| Y i j]
    («P» : Q i Probe _ I _) {f : Q i Q j «X» .. → Y i j}
    (hf : tail i «u» tail j v A .. |>.Typed I G f i j) :
    «u».readPack (ν i T w V «P» i read f i G Read F L i F A i) =
      V «u».probePack «P» read ν z f z.1 z.2 := by
  rw [Ultrafilter.probePack, Eventually.read_mk _ F Res eventually_tensor hf]
  exact pack_eq_mk (p := ν i .«mk» ..) _ <| .of_forall k rfl
