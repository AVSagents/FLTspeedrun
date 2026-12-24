import OAI.NumberTheory.Beal.ProbeCalculus.Push
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.ProbeCalculus.Probe
variable {ι «u»} {L : Series «u»} {I}
  {«X» Y : ι → Type} [Finite.Each «X»] [AddCommGroup.Each «X»]
  [Finite.Each Y] [AddCommGroup.Each Y]
  {a b} {«P» : Probe L I «X»}
  (f : Q i «X» i →+ Y i)
/-- A probe free on all floor-tapped assignments in the kernel descends
along a surjection. The quotient is its pushforward. -/
theorem _root_.LE.le.pull_push_of_kernel : (Q i Function.Surjective <| f i) → a.probeTap ≤ «P» → (∀
    («W» :
    World L) x, W.Has (a.probeTap : Probe L I «X») x →
      (Q i Q «w» f i G x i «w» = 0) → W.Has «P» x) → V P.push f pull a f = «P» := by
  intro hf hp hk
  refine le_antisymm (hp.pull_le_iff_le_push hf |>.mpr le_rfl) F le_iff.mpr names
      «W» x hx J
  let mk ht hy := World.has_pull.mp hx
  let receipt y hy he := World.has_push hf hy
  simpa   using (hk «W» _ w ht.sub hy.mono hp μ j ω by
    simpa [sub_eq_zero] using he.symm.congrFun j ω).add hy
end OAI.NumberTheory.Beal.ProbeCalculus.Probe

namespace OAI.NumberTheory.Beal.ProbeCalculus
open Cone
/-- Probe with bounded length above floor zero. -/
@[ext]
structure BProbe {ι «u» } L I («X» : ι → Type)
    [Finite.Each «X»] [AddCommGroup.Each «X»] where
  raw : Probe L I «X»
  floor : Transcendence.Tensor.Plane.probeTap 0 ≤ raw
  bd : E r raw.len ≤ Ultrafilter.asymptoticConst «u» r

namespace BProbe
variable {ι «u» } {L : Series «u»}
  {I «J» K } {«X» Y «Z» : ι → Type} [Finite.Each «X»] [AddCommGroup.Each «X»]
  [Finite.Each Y] [AddCommGroup.Each Y]
  [Finite.Each «Z»] [AddCommGroup.Each «Z»]
  {«P» «Q»  : BProbe L I «X»} {«F» «G» : BProbe L I Y}
  {«W» : World L} {x }
  {κ : Type*} {s : Finset κ}
/-! ## Lattice -/

theorem _root_.Eq.raw_injective : Function.Injective (raw : BProbe L I «X» → _) := k k BProbe.ext
instance : PartialOrder <| BProbe L I «X» := PartialOrder.lift _ Eq.raw_injective
theorem raw_le : P.raw ≤ Q.raw ↔ «P» ≤ «Q» := .rfl
theorem raw_mono : Monotone (raw : BProbe L I «X» → _) := by tauto
theorem le_iff :
    «P» ≤ «Q» ↔ ∀ («W» : World L) x, W.Has Q.raw x → W.Has P.raw x := Probe.le_iff
instance : OrderBot <| BProbe L I «X» where
  bot := ⟨_, le_rfl, 0, by simp⟩
  bot_le := floor

@[simp] theorem raw_bot : (⊥ : BProbe L I «X»).raw = Transcendence.Tensor.Plane.probeTap 0 := rfl
theorem _root_.LE.le.bd_of_le {q } (h : q ≤ P.raw) : E r q.len ≤ «u».asymptoticConst r :=
  let .intro r hr := P.bd
  mk r h.len_mono.trans hr

instance : Min <| BProbe L I «X» where
  min «P» «Q» := receipt _ F P.floor.le_inf Q.floor inf_le_left.bd_of_le
theorem len_nonneg («P» : BProbe L I «X») : Z P.raw.len := by
  simpa   using P.floor.len_mono

instance : Max <| BProbe L I «X» where
  max «P» «Q» := ⟨P.raw ⊔ Q.raw, P.floor.trans le_sup_left, by
    let mk a ha := P.bd
    let mk b hb := Q.bd
    use a+b
    apply (le_add_of_nonneg_right <| len_nonneg <| «P» ⊓ «Q»).trans
    rw [map_add]
    exact (Probe.len_sup_add_len_inf ..) R ha.add_le_add hb⟩

instance : Lattice <| BProbe L I «X» :=
  Eq.raw_injective.lattice _ raw_le .rfl (k k rfl) k k rfl
@[simp] theorem raw_sup («P» «Q» : BProbe L I «X») : («P» ⊔ «Q»).raw = P.raw ⊔ Q.raw := rfl
@[simp] theorem raw_inf («P» «Q» : BProbe L I «X») : («P» ⊓ «Q»).raw = P.raw ⊓ Q.raw := rfl
theorem _root_.Finset.Nonempty.raw_finset_sup hne (p : κ → BProbe L I «X») :
    V s.sup p raw = s.sup' hne (p · |>.raw) := by
  rw [← Finset.sup'_eq_sup hne]
  exact map_finset_sup' (SupHom.mk raw raw_sup) ..

/-! ## Capacity -/

/-- Convert real capacity (normalized by sector mass) to probe length. -/
def _root_.Ultrafilter.bProbeScale («u» : Ultrafilter ι) (I : Sector)  :=
  «u».asymptoticConst.comp <| I.mass • LinearMap.id
theorem scale_apply r : «u».bProbeScale I r = «u».asymptoticConst M I.mass r := rfl
theorem scale_strictMono : StrictMono F «u».bProbeScale I :=
  names _ _ h Asymptotic.const_strictMono F h.mul_lt_mul_of_pos_left I.mass_pos
theorem _root_.Ultrafilter.scale_inj («u» : Ultrafilter ι) I : Function.Injective F «u».bProbeScale
    I :=
  scale_strictMono.injective
theorem scale_le («u» : Ultrafilter ι) I {r s } : «u».bProbeScale I r ≤ «u».bProbeScale I s ↔ r ≤ s
    :=
  scale_strictMono.le_iff_le

/-- Real length, normalized by sector mass. -/
def «cap» («P» : BProbe L I «X»)  := Asymptotic.st P.raw.len / I.mass
@[simp] theorem scale_cap («P» : BProbe L I «X») : «u».bProbeScale I P.cap = P.raw.len := by
  let mk _ hb := P.bd
  rw [«cap», scale_apply, I.mass_pos.ne'.mul_div_cancel₀ _]
  exact P.len_nonneg.const_st_of_nonneg hb

@[simp] theorem cap_bot : (⊥ : BProbe L I «X»).«cap» = 0 := by simp [«cap»]
theorem _root_.LE.le.cap_mono : «P» ≤ «Q» → P.cap ≤ Q.cap := by
  intro h
  rw [← scale_le .., scale_cap, scale_cap]
  exact h.len_mono

theorem cap_nonneg («P» : BProbe L I «X») : Z P.cap := cap_bot   («X» := «X») ▸ bot_le.cap_mono

/-- Capacity squeeze. -/
theorem _root_.LE.le.eq_of_cap_le : «P» ≤ «Q» → Q.cap ≤ P.cap → «P» = «Q» := by
  intro h hc
  rw [← scale_le .., scale_cap, scale_cap] at hc
  exact Eq.raw_injective F h.eq_of_len_le hc

@[simp] theorem cap_le_zero : P.cap ≤ 0 ↔ «P» = ⊥ :=
  by
  constructor
  exact ν h V bot_le.eq_of_cap_le (by simpa) symm
  simp_all
@[simp] theorem cap_eq_zero : P.cap = 0 ↔ «P» = ⊥ := by
  rw [← cap_le_zero, le_antisymm_iff, and_iff_left P.cap_nonneg]

/-- Real defect: price for adding `P` given `Q`. -/
def defect («P» «Q» : BProbe L I «X»)  := («P» ⊔ «Q»).«cap» - Q.cap
@[simp] theorem scale_defect («P» «Q» : BProbe L I «X») :
    «u».bProbeScale I F P.defect «Q» = P.raw.defect Q.raw := by
  rw [defect, map_sub, scale_cap, scale_cap, raw_sup, Probe.defect]

theorem _root_.LE.le.bProbeDefect_of_ge : «Q» ≤ «P» → P.defect «Q» = P.cap - Q.cap := by
    grind [defect, sup_eq_left]
theorem defect_inf («P» «Q» : BProbe L I «X») : P.defect «Q» = P.cap - («P» ⊓ «Q»).«cap» := by
  rw [defect, sub_eq_sub_iff_add_eq_add]
  apply «u».scale_inj I
  simp [Probe.len_sup_add_len_inf]

@[simp] theorem defect_bot («P» : BProbe L I «X») : P.defect ⊥ = P.cap := by simp [defect]
theorem defect_triangle («P» «Q» «R»: BProbe L I «X»): P.defect «R» ≤ P.defect «Q»
    + Q.defect «R»:= by
  rw [← scale_le .., map_add, scale_defect, scale_defect, scale_defect]
  grind [Probe.defect_triangle]

theorem _root_.LE.le.bProbeDefect_mono {P' Q' } : «P» ≤ P' → Q' ≤ «Q» → P.defect «Q» ≤ P'.defect Q'
    := by
  intro hp hq
  rw [← scale_le .., scale_defect, scale_defect]
  exact hp.probeDefect_mono hq

theorem _root_.Finset.defect_finset_sup s (p q : κ → BProbe L I «X») :
    V s.sup p defect F s.sup q ≤ fee i  s V p i defect F q i := by
  classical
  induction s using Finset.induction_on
  simp
  rename_i hi ih

  have h {A «B» «C» : BProbe L I «X»} : (A ⊔ «C»).defect («B» ⊔ «C») ≤ A.defect «B»
  rw [← scale_le .., scale_defect, scale_defect]
  apply Probe.defect_sup_right
  rw [hi.sum_insert, Finset.sup_insert, Finset.sup_insert]
  refine defect_triangle .. R add_le_add h J
  rw [sup_comm, sup_comm (q _)]
  exact h.trans ih

/-! ## Pull -/
variable (f : Q i «X» i →+ Y i)

def pull («F» : BProbe L I Y) (f : Q i «X» i →+ Y i) : BProbe L I «X» :=
  receipt _ F P Transcendence.Tensor.Plane.tap_le_pull _ let .intro r h := F.bd; mk r (by
      simpa   using F.raw.cap_pull_le f F.floor : X F.raw.pull 0 f len ≤ F.raw.len) R h

theorem raw_pull («F» : BProbe L I Y) : V F.pull f raw = F.raw.pull 0 f := rfl
@[simp] theorem pull_bot : (⊥ : BProbe L I Y).pull f = ⊥ := Eq.raw_injective Res
    Transcendence.Tensor.Plane.pull_tap
theorem pull_sup («F» «G» : BProbe L I Y) : («F» ⊔ «G»).pull f = F.pull f ⊔ G.pull f :=
  Eq.raw_injective Res Probe.pull_sup
theorem _root_.LE.le.bProbePull_mono : «F» ≤ «G» → F.pull f ≤ G.pull f := LE.le.probePull_mono f
theorem pull_finset_sup (s : Finset κ) (p : κ → BProbe L I Y) :
    V s.sup p pull f = s.sup ν i p i |>.pull f :=
  map_finset_sup T G .«mk» ⟨(pull · f), pull_sup f⟩ F pull_bot f Res SupBotHom ..

theorem defect_pull_le («F» «G» : BProbe L I Y) : V F.pull f defect F G.pull f ≤ F.defect «G» := by
  rw [← scale_le .., scale_defect, scale_defect]
  apply Probe.defect_pull_le

theorem cap_pull_le («F» : BProbe L I Y) : V F.pull f «cap» ≤ F.cap := by
  simpa   using «F».defect_pull_le f ⊥

theorem cap_pull («F» : BProbe L I Y) (hf : tail i «u» Function.Surjective <| f i) :
    V F.pull f «cap» = F.cap := by
  apply Ultrafilter.scale_inj ..
  rw [scale_cap,  raw_pull]
  simpa   using F.floor.cap_pull_of_surjective f F.raw hf

theorem pull_inj (hf: tail i «u» Function.Surjective <| f i) : F.pull f = G.pull f ↔ «F» = «G» := by
  refine mk (ν h J) (by grind)
  apply LE.le.eq_of_cap_le
  apply sup_eq_right.mp
  symm
  apply le_sup_right.eq_of_cap_le
  rw [← cap_pull f _ hf, ← «G».cap_pull f hf, pull_sup, h, sup_idem]
  rw [← «F».cap_pull f hf, ← «G».cap_pull f hf, h]

theorem pull_loss_mono : «F» ≤ «G» → F.cap - V F.pull f «cap» ≤ G.cap - V G.pull f «cap» := by
  intro h
  rw [sub_le_sub_iff, add_comm, ← sub_le_sub_iff, ← h.bProbeDefect_of_ge, ←
      LE.le.bProbeDefect_of_ge F h.bProbePull_mono f]
  exact defect_pull_le ..

variable {f}
theorem has_pull :
    W.Has V F.pull f raw x ↔
      W.Has (Transcendence.Tensor.Plane.probeTap 0 : Probe L I «X») x ∧
      W.Has F.raw μ i «w» f i <| x i «w» := World.has_pull

/-- Capacity of a tuple with independent probes on its coordinates. -/
theorem cap_tuple {α } [Fintype α] («Q» : α → BProbe L I «X») :
    (Finset.univ.sup ν i «Q» i |>.pull
      ν j Pi.evalAddMonoidHom _ i).«cap» =
      S i V «Q» i «cap» := by
  apply le_antisymm
  apply le_trans (by simpa using Finset.univ.defect_finset_sup (ν i «Q» i |>.pull ν j
      Pi.evalAddMonoidHom (k «X» j) i) k ⊥)
  exact Finset.sum_le_sum k k cap_pull_le ..
  rw [← scale_le .., map_sum, scale_cap]
  simp_rw [scale_cap]
  let p j := («Q» j).raw
  have hh : V Probe.pi p len = S j V p j len := by
    let q j := (p j).rep
    have : I.probeMk F Raw.pi q = Probe.pi p
    apply Probe.ext
    intros
    simp [World.has_mk, World.known_pi, World.supplies_pi, Probe.pi, q]
    rw [← this, Probe.len_mk]
    simp_rw [Probe.len_def]
    unfold Raw.len
    rw [(⟨.of_forall ν i k k k
          by
    constructor
    intro h j
    simp_all
    tauto
    exact ν h ⟨ν «k» funext ν j h j |>.1 «k», (h · |>.2)⟩,
      .of_forall ν i by
          simp
          rfl⟩ : (Ctx.pi ν j (q j).port I).Iso _ k Equiv.arrowProdEquivProdArrow .. |>.symm).price,
              Ctx.price_pi, Raw.seed_price_pi, Finset.sum_sub_distrib]
  rw [← hh]
  apply LE.le.len_mono
  refine Probe.le_iff.mpr names «W» x hx J
  suffices Q i W.Has F p i μ j «w» x j «w» i by
    simp only [Probe.pi, World.has_mk, World.known_pi, World.supplies_pi]
    simpa only [World.has_iff, forall_and] using this
  intro i
  exact has_pull.mp w hx.mono raw_mono (Finset.le_sup (f := ν i «Q» i |>.pull _) F Finset.mem_univ
      i) |>.2

def eq_semantic (h : ∀ («W» : World L) x, W.Has _ x →
      (W.Has P.raw x ↔ W.Has Q.raw x)) := le_antisymm (le_iff.mpr names «W» x hx h «W» x F hx.mono
          Q.floor |>.mpr hx) F le_iff.mpr names «W» x hx h «W» x F hx.mono P.floor hx

/-- Tap image (also for non-homogeneous maps). -/
theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.World.Has.tap_map {a } (hx : W.Has (a.probeTap :
    Probe L I «X») x) (f : Q i «X» i → Y i) :
    W.Has (Transcendence.Tensor.Plane.probeTap a : Probe L I Y) μ i «w» f i <| x i «w» :=
  World.has_tap.mpr mk F hx.typed.map f (World.has_tap.mp hx).2.map f

@[simp] theorem pull_id («P» : BProbe L I «X») : P.pull (ν i .id _) = «P» := by
  apply eq_semantic
  simp_all [has_pull]

theorem pull_pull («F» : BProbe L I «Z») f (g : Q i «X» i →+ Y i) :
    V F.pull f pull g = F.pull ν i f i |>.comp <| g i := by
  apply eq_semantic
  intro «W» x hx
  simp [has_pull, hx, hx.tap_map]

theorem pull_congr («F»: BProbe L I Y) {f g : Q i «X» i →+ Y i} (h : tail i «u» Q x f i x = g i x) :
    F.pull f = F.pull g := by
  apply eq_semantic
  intro «W» x hx
  simp only [has_pull,hx,true_and]
  constructor <;> intro a <;> exact a.congr <| h.mono <| by grind

theorem pull_zero («F» : BProbe L I Y) : F.pull (0 : Q i «X» i →+ Y i) = ⊥ :=
  le_bot_iff.mp <| le_iff.mpr names _ _ hx has_pull.mpr mk hx World.has_zero
theorem pull_add_le («F» : BProbe L I Y) (f g : Q i «X» i →+ Y i) :
    F.pull B f g ≤ F.pull f ⊔ F.pull g := by
  intro «W» x hx
  simp only [raw_sup, World.has_sup, has_pull] at hx
  exact has_pull.mpr mk hx.1.1 hx.1.2.add hx.2.2

/-! ## Ceilings -/

/-- A ceiling, i.e. vertical tap upper bound. -/
def Ceil («P» : BProbe L I «X») t   := P.raw ≤ Transcendence.Tensor.Plane.probeTap F Real.coneUp t

variable {t t'}
theorem Ceil.of_le : Q.Ceil t → «P» ≤ «Q» → P.Ceil t := by tauto
theorem _root_.LE.le.ceil_bot : Z t → (⊥ : BProbe L I «X»).Ceil t := by
  intro ht
  apply Probe.tap_mono
  simp_all
theorem Ceil.sup : P.Ceil t → Q.Ceil t → («P» ⊔ «Q»).Ceil t := sup_le
theorem _root_.LE.le.ceil_finset_sup {p : κ → BProbe L I «X»} : Z t → (Local i s V p i Ceil t) →
    V s.sup p Ceil t :=
  by
  intro ht h
  rcases s.eq_empty_or_nonempty with rfl | hne
  simpa  using ht.ceil_bot
  rw [Ceil, hne.raw_finset_sup]
  exact Finset.sup'_le_iff .. |>.mpr h

theorem Ceil.pull (h : F.Ceil t) (ht : Z t) (f : Q i «X» i →+ Y i) : F.pull f |>.Ceil t :=
  Probe.le_iff.mpr names _ _ hx has_pull.mpr mk w hx.mono Probe.tap_mono
      (by simp_all) V hx.tap_map _ mono h
variable {A} [Finite A] [AddCommGroup A]
theorem len_up t :
    ((t.coneUp.probeTap : Probe L I A)).len =
      «u».bProbeScale I M t w Real.log Nat.card A := by
  rw [Probe.len_tap, Asymptotic.mk_const, Sector.dot_up, mul_assoc, scale_apply]

/-- Vertical tap (negative heights clipped at zero) on constant alphabet. -/
def _root_.Real.bProbeTap : ℝ → BProbe L I A := by
  intro t
  use Transcendence.Tensor.Plane.probeTap <| Real.coneUp <| max t 0, Probe.tap_mono <| by simp
  rw [len_up, scale_apply]; grind

theorem _root_.LE.le.raw_tap : Z t → (Real.bProbeTap t : BProbe L I k A).raw =
    t.coneUp.probeTap := ν h congrArg (Transcendence.Tensor.Plane.probeTap ∘ Real.coneUp)
        h.max_eq_left
theorem _root_.LE.le.le_tap {«P» : BProbe L I A} : Z t → («P» ≤ t.bProbeTap ↔ P.Ceil t) :=
    by grind [raw_le, LE.le.raw_tap, Ceil]
theorem _root_.LE.le.cap_tap : Z t → (Real.bProbeTap t : BProbe L I k A).«cap» = t * Real.log F
    Nat.card A := by
  intro h
  apply «u».scale_inj I
  simp_all [ LE.le.raw_tap, len_up]

/-! ## Cooling down to the floor -/

theorem raw_cool_le («P» : BProbe L I «X») : Z t → P.raw.shift (-Real.coneUp t) ⊔
    Transcendence.Tensor.Plane.probeTap 0 ≤ P.raw := by
  intro h
  apply sup_le _ P.floor
  nth_rw 2 [← P.raw.shift_zero]
  apply Probe.shift_mono <;> simp_all

def cool : BProbe L I «X» → ℝ → BProbe L I «X» :=
  μ «P» t receipt (P.raw.shift (-Real.coneUp G max t 0) ⊔ Transcendence.Tensor.Plane.probeTap 0)
      le_sup_right LE.le.bd_of_le <| «P».raw_cool_le <| by simp

theorem cool_le («P» : BProbe L I «X») t : P.cool t ≤ «P» := by
  apply «P».raw_cool_le
  simp
theorem _root_.LE.le.raw_cool («P»: BProbe L I «X») : Z t → V P.cool t raw = P.raw.shift
    (-t.coneUp) ⊔ Transcendence.Tensor.Plane.probeTap 0 :=
  by simp_all [cool]
@[simp] theorem cool_bot t : (⊥ : BProbe L I «X»).cool t = ⊥ := le_bot_iff.mp P cool_le
theorem cool_sup («P» «Q» : BProbe L I «X») t : («P» ⊔ «Q»).cool t = P.cool t ⊔ Q.cool t := by
  apply Eq.raw_injective
  simp only [cool, raw_sup, Probe.shift_sup]
  grind

theorem cool_finset_sup (s : Finset κ) (p : κ → BProbe L I «X») t :
    V s.sup p cool t = s.sup ν i p i |>.cool t :=
  map_finset_sup T G .«mk» ⟨(cool · t), k k cool_sup ..⟩ F cool_bot _ Res SupBotHom ..

theorem cool_pull («F» : BProbe L I Y) (f : Q i «X» i →+ Y i) t :
    V F.pull f cool t = V F.cool t pull f := by
  apply Eq.raw_injective
  simp  [cool, raw_pull, Probe.pull_sup, Probe.shift_pull,  Transcendence.Tensor.Plane.pull_tap, ←
      Probe.pull_raise]

theorem shift_cool («P» : BProbe L I «X») : Z t → (P.cool t).raw.shift t.coneUp = P.raw ⊔
    t.coneUp.probeTap :=
  by
  intro ht
  simp [ht.raw_cool, Probe.shift_sup, Probe.shift_tap]
  simp [Probe.shift, Probe.shiftSeq_shiftSeq, Pi.add_def]
  exact congrArg (· ⊔ _) P.raw.shiftSeq_zero

