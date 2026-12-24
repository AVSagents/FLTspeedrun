import OAI.NumberTheory.Beal.Cone.Geometry
import OAI.NumberTheory.Beal.Cone.PriceModel
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.View.Pure
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.View.Push
-- From OAI/NumberTheory/Beal/Cone/Family.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/Cone/AtSite.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Cone
open OAI.NumberTheory.Transcendence.Tensor OAI.NumberTheory.ExtendedRiemannHypothesis Classical

/-- A family of placed tensors, indexed by assignments `X`,
sharing a single layout. -/
structure Fam (K «X» : Type) where
  idx : Type
  [finite : Finite idx]
  lay : Layout Plane idx
  coeff : «X» → idx → K
attribute [instance] Fam.finite
namespace Fam
variable {K K' «X» Y I}
variable (t : Fam K «X»)

/-- Pull back in assignments. -/
abbrev comap (f : Y → «X») : Fam K Y := .«mk» t.idx t.lay (t.coeff <| f ·)

/-- Change sites. -/
abbrev map (f : Plane → Plane) : Fam K «X» := .«mk» t.idx F t.lay.map f t.coeff

/-- Change coefficients. -/
abbrev mapCoeff (f : K → K') : Fam K' «X» := .«mk» t.idx t.lay μ x i f <| t.coeff x i
abbrev unit K «X» [One K] : Fam K «X» := receipt Unit Res .subsingle k k 1

/-- Place a list of observations, indexed by `I`, at a single site. -/
abbrev atom [Finite I] (a: Plane) (f : I → «X» → K) : Fam K «X» := receipt I G .atom a I μ x i f i x

abbrev _root_.Function.famBasis [Zero K] [One K] [Finite I] (D : Layout Plane I) (e : «X» → I) :
    Fam K «X» :=
  .«mk» I D μ x i if e x = i then 1 else 0

/-- Place taps as specified by a view. -/
abbrev _root_.OAI.NumberTheory.ExtendedRiemannHypothesis.View.famView K [Zero K] [One K] [Finite
    «X»] («V» : View Plane «X») : Fam K «X» :=
  V.encode.famBasis V.layout

/-- Juxtapose two families, sharing assignments. -/
abbrev tmul [Mul K] (t «u» : Fam K «X») : Fam K «X» :=
  receipt _ F t.lay.prod u.lay μ x p t.coeff x p.1 * u.coeff x p.2

abbrev _root_.Function.famTpi [Fintype I] [CommMonoid K] (t : I → Fam K «X») : Fam K «X» :=
  ⟨_, Layout.pi (t · |>.lay), μ x p ∏ i, V t i coeff x F p i⟩
section
variable [AddCommMonoid K]

/-- The total, intended for finite `X`. -/
def total (t : Fam K «X») : t.idx → K := (∑ᶠ x, t.coeff x ·)

theorem total_apply [Fintype «X»] (t : Fam K «X») i :
    t.total i = S x t.coeff x i := finsum_eq_sum_of_fintype _
end
variable [CommRing K] {«R»} {t «u» v : Fam K «X»}

/-- Simultaneous local simulation over `R`. -/
def Sim («R» : Subring K) (t «u» : Fam K «X»)  :=
  ∃ f : t.idx × u.idx → «R», V t.lay.prod u.lay Pure f ∧
    Q x Q j u.coeff x j = ∑ᶠ i, t.coeff x i * f (i,j)

theorem sim_iff [Fintype t.idx] :
    t.Sim «R» «u» ↔ ∃ f : t.idx × u.idx → «R», V t.lay.prod u.lay Pure f ∧
      Q x Q j u.coeff x j = S i t.coeff x i * f (i,j) := by
  simp only [Sim, finsum_eq_sum_of_fintype]

theorem Sim.trans : t.Sim «R» «u» → u.Sim «R» v → t.Sim «R» v := by
  intro h «k»
  let := Fintype.ofFinite t.idx
  let := Fintype.ofFinite u.idx
  rw [sim_iff] at h «k» ⊢
  let receipt f hf e := h
  let receipt g hg e' := «k»
  let D := (t.lay.prod v.lay).prod u.lay
  refine receipt _ V V hf.pull (k k k ν h mk h.1.1 h.2 : D.Local F t.lay.prod u.lay ν x
      (x.1.1,x.2)) mul F hg.pull (k k k ν h mk h.2 h.1.2 : D.Local F u.lay.prod v.lay ν x
      (x.2,x.1.2)) contract μ x j J
  simp [e', e, Finset.sum_mul, Finset.mul_sum, mul_assoc]
  exact Finset.sum_comm

theorem _root_.Function.sim_pull e: u.lay.Local t.lay e → (Q x Q j u.coeff x j = t.coeff x F e j) →
    t.Sim «R» «u»:= by
  intro hl hc
  let := Fintype.ofFinite t.idx
  refine sim_iff.mpr receipt _ G Layout.Local.layoutPure_eq F t.lay.local_fst u.lay w hl.comp
      t.lay.local_snd
      u.lay μ x j J
  simp [hc, apply_ite _]

@[refl] theorem sim_refl (t : Fam K «X») : t.Sim «R» t :=
  id.sim_pull (by tauto) k k rfl
section
variable (h : t.Sim «R» «u»)
include h

theorem Sim.comap (f : Y → «X») : t.comap f |>.Sim «R» <| u.comap f := by
  let receipt «k» hk e := h
  use «k», hk, ν y e _

theorem Sim.map f : t.map f |>.Sim «R» <| u.map f := by
  let receipt «k» hk e := h
  have := hk.map f
  simp at this
  tauto
end

theorem Sim.tmul {v «w» } : t.Sim «R» «u» → v.Sim «R» «w» → V t.tmul v Sim «R» F u.tmul «w» := by
  intro h «k»
  let := Fintype.ofFinite t.idx
  let := Fintype.ofFinite v.idx
  rw [sim_iff] at h «k» ⊢
  let receipt f hf e := h
  let receipt g hg d := «k»
  let := t.tmul v |>.lay.prod V u.tmul «w» lay
  refine receipt _ w V hf.pull (k k k ν h mk h.1.1 h.2.1: this.Local F t.lay.prod u.lay ν x
      (x.1.1,x.2.1)) mul hg.pull (k k k ν h mk h.1.2 h.2.2: this.Local
        F v.lay.prod w.lay ν x (x.1.2,x.2.2)) μ x j J
  simp [ Fintype.sum_prod_type, e, d, Finset.sum_mul_sum]
  grind

/-- The body is allowed to be dropped: can simulate the constant 1. -/
def Init «R»  (t : Fam K «X»)  := t.Sim «R» Res unit

theorem init_coord i (h : Q x t.coeff x i = 1) : t.Init «R» :=
  Function.sim_pull _ (by tauto) μ x _ h x |>.symm
section
variable (h : t.Init «R»)
include h

def Init.tmul («k» : u.Init «R») :=
  Sim.tmul h «k» |>.trans <| init_coord ((), ()) k mul_one _
theorem Init.comap (f : Y → «X») : t.comap f |>.Init «R» := Sim.comap h f

theorem Init.map f : t.map f |>.Init «R» :=
  Sim.map h f |>.trans <| init_coord () k rfl
end

/-- Local reindexing gives simulation both ways. -/
theorem _root_.Equiv.sim_equiv (e : t.idx ≃ u.idx) (hl : ∀ a i j, t.lay.rel a i j ↔ u.lay.rel a F e
    i F e j)
    (hc : Q x Q i t.coeff x i = u.coeff x F e i) : t.Sim «R» «u» ∧ u.Sim «R» t := by
  use Function.sim_pull e.symm J J
  exact Function.sim_pull e (k k k hl ..) hc
  intro
  grind
  grind
end Fam

/-- A leg. The requirement that `1` (constant one observation) be available allows
dropping a leg by a local map. Contains no bound on the magnitudes of observations.
Addition corresponds to juxtaposition, i.e., multiplication of modules. -/
@[ext] structure Leg (L : PriceModel) («X» : Type) where
  space : Submodule L.int <| «X» → L.K
  fg : space.FG
  one : 1 ∈ space
namespace Leg
variable {L } {«X» Y I «J» : Type}
instance : PartialOrder <| Leg L «X» := PartialOrder.lift space k k Leg.ext
theorem le_iff {«M» N : Leg L «X»} : «M» ≤ N ↔ M.space ≤ N.space := Iff.rfl

instance : Zero <| Leg L «X» :=
  .«mk» receipt 1 (by rw [Submodule.one_eq_span]; exact Submodule.fg_span_singleton _)
      Submodule.one_le.mp le_rfl

instance : Add <| Leg L «X» :=
  ⟨μ «M» N by
  use M.space * N.space, M.fg.mul N.fg
  simpa using Submodule.mul_mem_mul M.one N.one⟩
@[simp] theorem space_zero : (0 : Leg L «X»).space = 1 := rfl
@[simp] theorem space_add («M» N : Leg L «X») : («M» + N).space = M.space * N.space := rfl

instance : AddCommMonoid <| Leg L «X» where
  add_assoc «M» N «P» := Leg.ext Res mul_assoc
  zero_add «M» := Leg.ext <| one_mul M.space
  add_zero «M» := Leg.ext <| mul_one M.space
  add_comm «M» N := Leg.ext <| mul_comm M.space N.space
  nsmul := nsmulRec

instance : IsOrderedAddMonoid <| Leg L «X» where
  add_le_add_left _ _ h _ := Submodule.mul_le.mpr
    names _ hm _ Submodule.mul_mem_mul <| h hm
variable («M» : Leg L «X»)
@[simp] theorem nonneg : Z «M» := Submodule.one_le.mpr M.one

def precompHom (L : PriceModel) (g : Y → «X») : («X» → L.K) →ₐ[L.int] Y → L.K :=
  .pi (P Pi.evalAlgHom <| g ·)

/-- Pull a leg back along a function on assignments. -/
def comap (g : Y → «X») : Leg L Y := ⟨M.space.map X precompHom L g toLinearMap,
    M.fg.map _,
    1, M.one, rfl⟩

@[simp] theorem _root_.Function.legComap_zero (g: Y → «X»): (0: Leg L «X»).comap g = 0:= Leg.ext <|
    Submodule.map_one _

@[simp] theorem comap_add («M» N: Leg L «X») (g: Y → «X»): («M» + N).comap g = M.comap g
    + N.comap g :=
  Leg.ext Res Submodule.map_mul

/-- `M` is generated by the observations `f`. -/
def Gen (f : I → «X» → L.K)  := Submodule.span L.int F Set.range f = M.space

def _root_.OAI.NumberTheory.Beal.Cone.PriceModel.legSpan L [Finite I] (f : I → «X» → L.K) : 1 ∈
    Submodule.span L.int F Set.range f → Leg L «X» :=
  .«mk» _ w Submodule.fg_span Set.finite_range f
variable {«M» N : Leg L «X»} {f : I → «X» → L.K} {g}
section
variable (h : M.Gen f)
include h
theorem Gen.mem i : f i ∈ M.space := h ▸ Submodule.subset_span mk _ rfl

theorem Gen.le («k» : Q i f i ∈ N.space) : «M» ≤ N := by
  rwa [le_iff, ← h, Submodule.span_le, Set.range_subset_iff]
def Gen.unique («k» : N.Gen f) := Leg.ext F h.symm.trans «k»
end

theorem exists_gen («M» : Leg ..) : ∃ (n : ℕ) (f : n.Fin → «X» → L.K), M.Gen f :=
  Submodule.fg_iff_exists_fin_generating_family.mp M.fg

theorem Gen.add : M.Gen f → N.Gen g → («M» + N).Gen fun i : I × «J» => f i.1 * g i.2 := by
  intro h «k»
  rw [Gen]
  change _ = M.space * N.space
  rw [ ← h, ← «k», Submodule.span_mul_span, ← Set.image2_range]
  rfl

theorem Gen.comap (h : M.Gen f) (g : Y → «X») : M.comap g |>.Gen (f · ∘ g) := by
  unfold Gen Leg.comap
  dsimp
  rw [← h, Submodule.map_span, ← Set.range_comp]
  rfl

/-! ### A tap leg -/

def _root_.OAI.NumberTheory.Beal.Cone.PriceModel.tapSpace (L : PriceModel) (v : «X» → Y) :
    Submodule L.int <| «X» → L.K where
  carrier := {f | (Q x f x ∈ L.int) ∧ Q x Q x' v x = v x' → f x = f x'}
  zero_mem' := by simp
  add_mem' hf hg := mk (ν x L.int.add_mem F hf.1 x <| hg.1 x)
    names x x' h congrArg₂ (· + ·) W hf.2 x x' h <| hg.2 x x' h
  smul_mem' a _ hf := mk (L.int.mul_mem a.2 <| hf.1 ·)
    names x x' h congrArg (a • ·) <| hf.2 x x' h

variable [Finite «X»] {v : «X» → Y}

theorem tapSpace_span :
    Submodule.span L.int
      (Set.range fun i : Set.range v => (if v · = i then 1 else 0))
      = L.tapSpace v := by
  apply le_antisymm
  rw [Submodule.span_le, Set.range_subset_iff]
  intro i
  constructor
  intro; dsimp; split <;> simp
  simp_all
  intro «u» hu
  let := Fintype.ofFinite <| Set.range v
  choose r hr using fun i : Set.range v => i.2
  let c i : L.int := mk w «u» r i hu.1 _
  refine Submodule.mem_span_range_iff_exists_fun _ |>.mpr mk c J
  funext x
  have eq (i : Set.range v) : v x = i ↔ Set.rangeFactorization .. = i :=
    Subtype.val_inj (a := Set.rangeFactorization v x)
  simp [ eq]
  exact mul_one _ R hu.2 _ x F hr _

/-- The leg tapping `v`. -/
def _root_.OAI.NumberTheory.Beal.Cone.PriceModel.legTap L (v : «X» → Y) : Leg L «X» := ⟨L.tapSpace
    v,
    by rw [← tapSpace_span]; exact Submodule.fg_span <| Set.finite_range _,
    Function.const _ L.int.one_mem, k k k rfl⟩

end Leg

/-- Bodies (finite families of placed tensors modulo mutual simulation).
We consider families that can be dropped by local integral maps, i.e.,
can produce constant one. -/
structure Body (L : PriceModel) «X» where
  lower : Set _
  principal : ∃ t : Fam L.K «X», lower = {s | t.Sim L.int s}
  init : Fam.unit .. ∈ lower
namespace Body
variable {L «X» Y «Z»}
  {b c  : Body L «X»} {t «u» : Fam L.K «X»}

/-- `b` is represented by `t`. -/
def Gen (b : Body ..) (t : Fam L.K «X») := b.lower = {s | t.Sim L.int s}
def out (b : Body L «X»)  := b.principal.choose
theorem out_gen (b : Body L «X») : b.Gen b.out := b.principal.choose_spec

theorem lower_injective : Function.Injective <| lower (L := L) («X» := «X») := by
  rintro ⟨⟩ ⟨⟩ h; simp_all
instance : PartialOrder <| Body L «X» := PartialOrder.lift lower lower_injective
section
variable (h : b.Gen t)
include h
theorem Gen.mem : t ∈ b.lower := h ▸ Fam.sim_refl _

theorem Gen.sim : «u» ∈ b.lower → t.Sim L.int «u» := by
  intro hu
  rwa [h] at hu
theorem Gen.init : t.Init L.int := h.sim b.init

theorem Gen.le_iff («k» : c.Gen «u») : b ≤ c ↔ u.Sim L.int t := by
  change b.lower ⊆ c.lower ↔ _
  use (k.sim <| · h.mem)
  intro hs
  rw [h,«k»]
  exact k hs.trans

theorem Gen.eq_iff («k» : c.Gen «u») : b = c ↔ t.Sim L.int «u» ∧ u.Sim L.int t := by
  rw [le_antisymm_iff, h.le_iff «k», k.le_iff h, and_comm]
def Gen.unique («k» : c.Gen t) := lower_injective F h.trans «k».symm

theorem Gen.change : t.Sim L.int «u» → u.Sim L.int t → b.Gen «u» := by
  intro hs hr
  rw [Gen,h]
  exact Set.ext k .intro hr.trans hs.trans

def Gen.reindex (e : t.idx ≃ u.idx)
    (hl : ∀ a i j, t.lay.rel a i j ↔ u.lay.rel a F e i F e j)
    (hc : Q x Q i t.coeff x i = u.coeff x F e i) :=
  h.change (e.sim_equiv hl hc).1 (e.sim_equiv hl hc).2
end
def _root_.OAI.NumberTheory.Beal.Cone.PriceModel.ofFam L (t : Fam L.K «X») (h : t.Init L.int) :
    Body L «X» := .«mk» _ (by tauto) h

open OAI.NumberTheory.Beal.Cone.Fam in
instance : Zero <| Body L «X» := ⟨L.ofFam _ F sim_refl _⟩
theorem zero_gen : (0 : Body L «X»).Gen <| Fam.unit .. := rfl
@[simp] theorem nonneg (b : Body L «X») : Z b := zero_gen.le_iff b.out_gen |>.mpr b.out_gen.init
instance : Add <| Body L «X» := ⟨μ b c L.ofFam _ F b.out_gen.init.tmul c.out_gen.init⟩

theorem Gen.add (h : b.Gen t) («k» : c.Gen «u») : b + c |>.Gen <| t.tmul «u» :=
  (show b + c |>.Gen _ from rfl).change w V b.out_gen.sim h.mem tmul c.out_gen.sim k.mem w V h.sim
      b.out_gen.mem tmul k.sim c.out_gen.mem

instance : AddCommMonoid <| Body L «X» where
  zero_add b := by
    apply V zero_gen.add b.out_gen eq_iff b.out_gen |>.mpr
    apply Equiv.sim_equiv Res Equiv.uniqueProd
    simp
    simp
  add_zero b := by
    apply V b.out_gen.add zero_gen eq_iff b.out_gen |>.mpr
    apply Equiv.sim_equiv Res Equiv.prodUnique
    simp
    simp
  add_assoc b c d :=
    V V V b.out_gen.add c.out_gen add d.out_gen eq_iff w b.out_gen.add c.out_gen.add d.out_gen mpr
        W Equiv.sim_equiv Res Equiv.prodAssoc (k k k and_assoc) k k mul_assoc ..
  add_comm b c :=
    V V b.out_gen.add c.out_gen eq_iff F c.out_gen.add b.out_gen mpr <|
      Equiv.sim_equiv Res Equiv.prodComm (k k k and_comm) k k mul_comm ..
  nsmul := nsmulRec

instance : IsOrderedAddMonoid <| Body L «X» where
  add_le_add_left b c h d :=
    V V b.out_gen.add d.out_gen le_iff F c.out_gen.add d.out_gen mpr <| b.out_gen.le_iff c.out_gen
        h |>.tmul d.out.sim_refl
theorem le_add (b c : Body L «X») : b ≤ b + c := c.nonneg.le_add_of_nonneg_right

/-- Pull back along an assignment map. -/
def comap (b : Body ..) (f : Y → «X»)  := L.ofFam _ F b.out_gen.init.comap f

theorem Gen.comap (h : b.Gen t) (f : Y → «X») : b.comap f |>.Gen <| t.comap f :=
  Gen.change rfl F V b.out_gen.sim h.mem comap f F V h.sim b.out_gen.mem comap f

def _root_.LE.le.bodyComap_mono (h : b ≤ c) (f : Y → «X») :=
  V V b.out_gen.comap f le_iff F c.out_gen.comap f mpr <| b.out_gen.le_iff c.out_gen h |>.comap f

@[simp] theorem _root_.Function.bodyComap_zero (f : Y → «X») : (0 : Body L «X»).comap f = 0 :=
  zero_gen.comap f |>.unique zero_gen

@[simp] theorem comap_add (b c: Body L «X») (f : Y → «X») : (b+c).comap f = b.comap f + c.comap f :=
  V V b.out_gen.add c.out_gen comap f unique w V b.out_gen.comap f add c.out_gen.comap f
@[simp] theorem comap_id (b : Body L «X») : b.comap id = b := b.out_gen.comap id |>.unique b.out_gen

@[simp] theorem comap_comap (b : Body L «X») f (g : «Z» → Y) :
    V b.comap f comap g = b.comap (f ∘ g) :=
  b.out_gen.comap f |>.comap g |>.unique <| b.out_gen.comap _

/-- Change sites. -/
def map (b : Body L «X») f   := L.ofFam _ F b.out_gen.init.map f

theorem Gen.map (h : b.Gen t) f : b.map f |>.Gen <| t.map f :=
  Gen.change rfl F V b.out_gen.sim h.mem map f F V h.sim b.out_gen.mem map f

def _root_.LE.le.map_mono (h : b ≤ c) f :=
  V V b.out_gen.map f le_iff F c.out_gen.map f mpr <| b.out_gen.le_iff c.out_gen h |>.map f
section
variable (b c )

@[simp] theorem add_map f : (b+c).map f = b.map f + c.map f := by
  apply b.out_gen.add c.out_gen |>.map f |>.unique
  simpa  [Fam.map] using b.out_gen.map f |>.add <| c.out_gen.map f

@[simp] theorem map_map  f g : V b.map f map g = b.map (g ∘ f) := by
  apply b.out_gen.map f |>.map g |>.unique
  simpa  [Fam.map,  Layout.map_comp] using b.out_gen.map <| g ∘ f

/-- Translate sites. -/
def shift  a   := b.map (· + a)

@[simp] theorem shift_zero  : b.shift 0 = b := by
  rw [shift, show (· + T 0 Plane) = id from funext k add_zero _]
  apply b.out_gen.map id |>.unique
  simpa [Fam.map] using b.out_gen

@[simp] theorem add_shift a : (b+c).shift a = b.shift a + c.shift a :=
  add_map ..
end
variable (b a)

@[simp] theorem comap_shift (f : Y → «X») :
    V b.shift a comap f = V b.comap f shift a := b.out_gen.map _ |>.comap f |>.unique <|
        b.out_gen.comap f |>.map _

@[simp] theorem shift_shift a' :
    V b.shift a shift a' = b.shift B a a' := by
  unfold shift
  apply b.out_gen.map _ |>.map _ |>.unique
  simpa [Fam.map, ← Layout.map_comp,Function.comp_def,add_assoc] using b.out_gen.map (· + B a a')

variable {I}
  (s) (b : I → Body L «X»)

@[simp] theorem comap_sum (f : Y → «X») :
    (fee i  s b i).comap f = fee i  s V b i comap f :=
  map_sum (⟨⟨(·.comap f), f.bodyComap_zero⟩, k k comap_add ..⟩ : Body .. →+ Body ..) ..

@[simp] theorem sum_map f :
    (fee i  s b i).map f = fee i  s V b i map f :=
  map_sum (⟨⟨(·.map f), by
    apply zero_gen.map f |>.eq_iff zero_gen |>.mpr
    exact Equiv.sim_equiv F Equiv.refl _
        (by tauto)
      k k rfl⟩, k k add_map ..⟩ : Body .. →+ Body ..) ..
end Body
variable {«X» Y I «J» : Type}
namespace Fam
variable {K} [CommRing K] {«R» : Subring K}
  [Finite I] {D} {e : «X» → I}

theorem sim_basis_kernel {t : Fam K «X»} {«k» : «X» × t.idx → «R»} :
    V V D.view.comap e prod t.lay.view Pure «k» → (Q x Q j t.coeff x j = «k» (x,j)) →
    V e.famBasis D Sim «R» t := by
  intro receipt s c receipt g hg he
  intro h
  let «W» := (D.prod t.lay).view
  let f := Prod.map e (@id t.idx)
  let r i y := W.encode y i
  let b i := Function.extend (r i ∘ f) (g i) k 1
  let g' i := b i ∘ r i
  have hg' i : Q x g' i F f x = g i x
  have h : (g i).FactorsThrough (r i ∘ f) := names _ _ a hg i F Res W.rel_layout_encode a
  exact h.extend_apply k 1
  let := Fintype.ofFinite I
  refine sim_iff.mpr receipt (c * ∏ i ∈ s, g' i ·) ⟨s,c,g',ν i names _ _ a congrArg F b i <|
      W.rel_layout_encode .. |>.mpr a,k rfl⟩ μ x j J
  simp_all [f]

theorem sim_basis [Finite «J»] {D' } {g : «X» → «J»} : D'.view.comap g ≤ D.view.comap e → X
    Function.famBasis D e Sim «R» G Function.famBasis D' g := by
  intro h
  apply sim_basis_kernel («k» := ν x if g x.1 = x.2 then 1 else 0)
  let «W» := D'.view
  let := W.finite_supp.toFinset
  use this, 1, μ i x if W.rel i F g x.1 x.2 then 1 else 0
  constructor
  intro i x y e
  have a := h e.1
  simp [(⟨(W.trans F W.symm a <| W.trans · e.2),
     (W.trans a <| W.trans · <| W.symm e.2)⟩ : W.rel .. ↔ W.rel ..)]
  intro x
  simp [Finset.prod_boole, (by
    use ν h D'.separate ν i J
    simp_all
    apply Classical.byCases <| h i
    intro hi
    apply W.rel_of_notMem
    simpa [this] using hi : (Local i this W.rel i F g x.1 x.2) ↔ g x.1 = x.2)]
  intro x j
  dsimp
  split <;> rfl
end Fam
namespace Body
variable (L) [Finite «X»]

open OAI.NumberTheory.Beal.Cone.Fam in
/-- Taps according to an arbitrary view. -/
def _root_.OAI.NumberTheory.Beal.Cone.PriceModel.bodyView («V» : View Plane «X»)  :=
    PriceModel.ofFam L F «V».famView _ <| sim_basis_kernel («k» := k 1) (by use ∅, 1, k k 1; simp)
        k k rfl
def _root_.OAI.NumberTheory.Beal.Cone.PriceModel.bodyTap (a : Plane) (f : «X» → Y)  :=
    PriceModel.bodyView L <| .copy a f
def _root_.OAI.NumberTheory.Beal.Cone.PriceModel.bodyTaps «S»  (f : «X» → Y)  :=
    PriceModel.bodyView L F f.viewCopies «S»
variable («V» «W» : View Plane «X»)
theorem view_gen : X PriceModel.bodyView L «V» Gen F «V».famView _ := rfl

theorem _root_.OAI.NumberTheory.Beal.Cone.PriceModel.bodyView_mono {«V» «W» : View Plane «X»} : «V»
    ≤ «W» → L.bodyView «V» ≤ PriceModel.bodyView L «W» := k view_gen .. |>.le_iff Res view_gen
    |>.mpr <| Fam.sim_basis <| by simp_all

/-- In any realization, `view` gives basis vectors. -/
theorem _root_.OAI.NumberTheory.Beal.Cone.PriceModel.view_gen_basis [Finite I] D (e : «X» → I) :
    D.view.comap e = «V» → X PriceModel.bodyView L «V» Gen F e.famBasis D := k view_gen ..
    |>.change (Fam.sim_basis <| by simp_all)
    <| Fam.sim_basis <| by simp_all

@[simp] theorem view_bot : PriceModel.bodyView L (⊥ : View Plane «X») = 0 := by
  apply V (L.view_gen_basis _ Res Layout.subsingle (k ()) (by rfl)).eq_iff zero_gen
      mpr
  refine Equiv.sim_equiv F Equiv.refl _ (by tauto) J
  simp

theorem view_sup : L.bodyView («V» ⊔ «W») = L.bodyView «V» + PriceModel.bodyView L «W» := by
  let D := V.layout.prod W.layout
  let  := ν x (V.encode x, W.encode x)
  apply V (L.view_gen_basis _ D this <| by ext; simp [D,this]).eq_iff F (view_gen ..).add Res
      view_gen mpr
  refine Equiv.sim_equiv F Equiv.refl _ (by tauto) ν x J
  grind
@[simp] theorem view_add_self : L.bodyView «V» + L.bodyView «V» = PriceModel.bodyView L «V» :=
    by rw [← view_sup,sup_idem]

theorem view_join {I } [Fintype I] (v : I → View Plane «X») :
    L.bodyView F .join v = S i PriceModel.bodyView L F v i := by
  rw [show View.join v = Finset.univ.sup v by ext; simp]
  generalize T Finset.univ F Finset I = s
  induction s using Finset.induction_on
  simp
  rename_i h ih
  rw [Finset.sup_insert, view_sup, ih, h.sum_insert]

@[simp] theorem comap_view [Finite Y] (f : Y → «X») : V L.bodyView «V» comap f =
    PriceModel.bodyView L F V.comap f :=
  view_gen .. |>.comap f |>.unique <| L.view_gen_basis _ V.layout _ <| by ext; simp

@[simp] theorem map_view p : V L.bodyView «V» map p = PriceModel.bodyView L F V.map p :=
  view_gen .. |>.map p |>.unique <| P L.view_gen_basis V.encode <| by ext; simp
variable {«Z»} (a «S» «T») (f : «X» → Y)
@[simp] theorem tap_add_self : L.bodyTap a f + L.bodyTap a f = PriceModel.bodyTap L a f :=
    view_add_self ..

theorem tap_mono {f : «X» → Y} {g : «X» → «Z»} (h : Q x Q x' g x = g x' → f x = f x') :
    L.bodyTap a f ≤ PriceModel.bodyTap L a g := L.bodyView_mono k by tauto

theorem tap_pair (g : «X» → «Z») : L.bodyTap a (ν x (f x, g x)) = L.bodyTap a f +
    PriceModel.bodyTap L a g := by
  simpa  [PriceModel.bodyTap, ← view_sup] using congrArg _ F View.ext k by simp [imp_and]

@[simp] theorem tap_const (y : Y) : PriceModel.bodyTap L a (fun _ : «X» => y) = 0 := by
  rw [← view_bot]
  unfold PriceModel.bodyTap
  congr 1
  ext
  tauto
@[simp] theorem taps_empty : PriceModel.bodyTaps L ∅ f = 0 := by
  rw [PriceModel.bodyTaps, ← view_bot]
  exact congrArg _ F View.ext k by tauto
@[simp] theorem taps_singleton : PriceModel.bodyTaps L {a} f = L.bodyTap a f :=
    by
  exact congrArg _ F View.ext names _ _ _ imp_congr Finset.mem_singleton Iff.rfl

theorem taps_union : L.bodyTaps («S» ∪ «T») f = L.bodyTaps «S» f + PriceModel.bodyTaps L «T» f := by
  unfold PriceModel.bodyTaps
  rw [← view_sup]
  congr 1
  ext
  simp
  tauto
variable [Finite «Z»] (g : «Z» → «X»)

@[simp] theorem comap_tap :
    X L.bodyTap a f comap g = PriceModel.bodyTap L a (f ∘ g) := comap_view ..

@[simp] theorem comap_taps :
    X L.bodyTaps «S» f comap g = PriceModel.bodyTaps L «S» (f ∘ g) := comap_view ..

@[simp] theorem map_tap p :
    X L.bodyTap a f map p = PriceModel.bodyTap L F p a f :=
        by simp  [PriceModel.bodyTap,View.map_copy]

@[simp] theorem map_taps p :
    X L.bodyTaps «S» f map p = PriceModel.bodyTaps L F S.image p f :=
        by
  unfold PriceModel.bodyTaps
  rw [map_view]
  congr 1
  ext
  simp
  grind
@[simp] theorem shift_tap p : X L.bodyTap a f shift p = PriceModel.bodyTap L B a p f := map_tap ..

@[simp] theorem shift_taps p :
    X L.bodyTaps «S» f shift p = PriceModel.bodyTaps L F S.image (· + p) f := map_taps ..
end Body
end OAI.NumberTheory.Beal.Cone
namespace OAI.NumberTheory.Beal.Cone.Leg

open  OAI.NumberTheory.Transcendence.Tensor
  Classical

variable {L «X» Y I «J»}
  {«M» N : Leg L «X»} {f : I → «X» → L.K} {g : «J» → «X» → L.K}
variable [Finite I]

theorem Gen.sim [Finite «J»] (hf : M.Gen f) a
    (hg : Q j g j ∈ M.space) : Fam.atom a f |>.Sim L.int <| Fam.atom a g := by
  let := Fintype.ofFinite I
  rw [← hf] at hg
  choose «k» hk using ν j Submodule.mem_span_range_iff_exists_fun _ F hg j
  refine Fam.sim_iff.mpr ⟨ν p «k» p.2 p.1, Layout.At.pure (s := a) J, J⟩
  intro p q h
  simp_all
  intro x j
  dsimp
  rw [← hk, Finset.sum_apply]
  simp [Subring.smul_def, mul_comm]

theorem exists_body («M» : Leg ..) a :
    ∃ b : Body .., ∀ I [Finite I] (f : I → «X» → L.K),
      M.Gen f → b.Gen G Fam.atom a f := by
  let receipt _ _ hg := M.exists_gen
  use L.ofFam _ F (hg.sim a k M.one).trans G Fam.init_coord () k rfl, fun _ _ _ hf =>
    Body.Gen.change rfl G hg.sim a hf.mem <| hf.sim a hg.mem

/-- Place a leg at `a`. -/
def atSite («M» : Leg L «X») a   := V «M».exists_body a choose

theorem Gen.atSite (hf : M.Gen f) a : M.atSite a |>.Gen <| Fam.atom a f :=
  exists_body .. |>.choose_spec _ _ hf

theorem atSite_mono (h : «M» ≤ N) a : M.atSite a ≤ N.atSite a := by
  let receipt _ _ hf := M.exists_gen
  let receipt _ _ hg := N.exists_gen
  exact V V hf.atSite a le_iff F hg.atSite a mpr <| hg.sim a (h <| hf.mem ·)

@[simp] theorem atSite_zero a : (0 : Leg L «X»).atSite a = 0 :=
  (by
    rw [Gen, Set.range_const]
    exact Submodule.one_eq_span.symm : (0 : Leg ..).Gen fun _ : Unit
        => 1).atSite a |>.eq_iff Body.zero_gen |>.mpr <|
    Equiv.sim_equiv F Equiv.refl _ (by tauto)
      k k rfl

@[simp] theorem atSite_add («M» N : Leg L «X») a :
    («M»+N).atSite a = M.atSite a + N.atSite a := by
  let receipt _ _ hf := M.exists_gen
  let receipt _ _ hg := N.exists_gen
  refine V V V hf.add hg atSite a eq_iff w V hf.atSite a add hg.atSite a mpr W Equiv.sim_equiv F
      Equiv.refl _ J k k rfl
  simp [imp_and]
variable («M» )

@[simp] theorem comap_atSite a (v : Y → «X») :
    V M.atSite a comap v = V M.comap v atSite a := by
  let receipt _ _ hf := M.exists_gen
  exact hf.atSite a |>.comap v |>.unique <| hf.comap v |>.atSite a

@[simp] theorem map_atSite a p :
    V M.atSite a map p = M.atSite F p a := by
  let receipt _ _ hf := M.exists_gen
  apply hf.atSite a |>.map p |>.unique
  simpa  [Fam.map] using hf.atSite _

@[simp] theorem shift_atSite a p :
    V M.atSite a shift p = M.atSite B a p := map_atSite ..

@[simp] theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Plane.tap_atSite [Finite «X»] a (v :
    «X» → Y) :
    V L.legTap v atSite a = L.bodyTap a v := by
  let D := Layout.atom a <| Set.range v
  let := Set.rangeFactorization v
  have h : V L.legTap v Gen _ := tapSpace_span
  refine V V h.atSite a eq_iff (P P PriceModel.view_gen_basis <| by ext; simp [D,this] :
    PriceModel.bodyTap .. |>.Gen F this.famBasis D) mpr W Equiv.sim_equiv F Equiv.refl _ (k k k
        Iff.rfl) J
  simp [this,Subtype.ext_iff]
