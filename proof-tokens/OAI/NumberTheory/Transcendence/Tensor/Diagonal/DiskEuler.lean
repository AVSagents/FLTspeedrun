import OAI.NumberTheory.Transcendence.Tensor.Diagonal.DiskBasic
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Euler certificate of the disk identity

The cut faces are the orbits of the corner permutation, with breaks at
the boundary stubs. We show that for connected maps with nonempty boundary
the disk identity is characterized by:

* a dimension count on the space of cut-face potentials (Euler formula),
* an order condition on the cut faces running along the boundary.

This is a discrete Stokes argument using duality: disk is equivalent to
the possibility of integrating every flow into cut-face potentials
with prescribed boundary traces.
-/

noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler
open Function Module
  Classical
variable {n}
theorem _root_.Fin.cycle_induction [NeZero n] {«P» : Fin n → Prop} (base : «P» 0)
    (step : Q i «P» i → «P» u i) i : «P» i := by
  obtain _|n := n
  exact i.elim0
  exact i.induction base <| by
    intro j
    simpa  using step j.castSucc

/-- A single linear choice of potential works for all balanced inputs. -/
theorem linear_potential [NeZero n] {«X» : Type} [AddCommMonoid «X»] [Module ℚ «X»]
    (z : n.Fin → «X» →ₗ[ℚ] ℚ) :
    ∃ c : Fin n → «X» →ₗ[ℚ] ℚ, Q x S i z i x = 0 → Q i c u i x - c i x = z i x := by
  obtain _|n := n
  simp
  let : Fin _ → «X» →ₗ[ℚ] ℚ := Fin.induction 0 μ i r r + z i.castSucc
  use this
  intro x h
  have aux (i : n.Fin) : this u i.castSucc x - this i.castSucc x = z i.castSucc x
  simp [this]
  refine Fin.lastCases J aux
  have : S i (this u i x - this i x) = S i z i x
  rw [Finset.sum_sub_distrib, h]
  exact sub_eq_zero.mpr <| Equiv.sum_comp F Equiv.addRight 1 (this · x)
  grind [Fin.sum_univ_castSucc]

theorem area_formula [NeZero n] (x y c : Fin n → ℚ) : (Q i c u i - c i = x i) → S i y i = 0 →
    List.mapArea (List.ofFn ν i (x i, y i)) = S i (2*c i + x i) * y i :=
  by
  have aux {n} (x y c : Fin _ → ℚ)
    (hc : ∀ i : Fin n, c i.succ - c i.castSucc = x i.castSucc) :
    List.mapArea (List.ofFn G mapPair x y) +
      (2*c 0 + S i x i) * S i y i =
      S i (2*c i + x i) * y i
  induction n
  simp
  rename_i ih
  have := ih G comp x Fin.succ G comp y Fin.succ G comp c Fin.succ
  have : c _ - c 0 = x 0 := hc 0
  rw [List.ofFn_succ, area_cons, List.sum_ofFn,
    Fin.sum_univ_succ x, Fin.sum_univ_succ y,
    Fin.sum_univ_succ ν i _*y i]
  grind [Plane.wedge, Prod.fst_sum, Prod.snd_sum]
  intro hc hy
  obtain _|n := n
  assumption
  simpa [hy] using aux x y c ν i by simpa  using hc i.castSucc

variable {«V»}
def rot : Equiv.Perm <| Dart «V» := Equiv.refl «V» |>.prodCongr <| Equiv.addRight 1
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.face («G» : Map «V») : Equiv.Perm <|
    Dart «V» := G.involutive.toPerm.trans rot
structure Net «V» b where
  g : Map «V»
  t : Fin b → Dart «V»
  inj : t.Injective
  fixed : Q i g.flip F t i = t i
  conn : g.Preconn

namespace Net
variable {b} (n : Net «V» b)
def boundary  := List.ofFn n.t
theorem nodup : n.boundary.Nodup := List.nodup_ofFn.mpr n.inj
theorem fixed_of_mem d : d ∈ n.boundary → n.g.flip d = d := by
  intro hd
  obtain ⟨i,rfl⟩ := List.mem_ofFn.mp hd
  exact n.fixed i

theorem other {d } : d ∉ n.boundary → n.g.flip d ∉ n.boundary := by
  intro hd he
  apply hd
  rwa [← n.g.flip_flip d, n.fixed_of_mem _ he]
def A : Submodule ℚ <| Dart «V» → ℚ where
  carrier := {x | ∀ d ∉ n.boundary, x F n.g.flip d = -x d}
  add_mem' hx hy := by
    intro d hd
    simp only [Pi.add_apply, hx d hd, hy d hd, neg_add]
  zero_mem' := by
    tauto
  smul_mem' r _ hx := by
    simp_all

def «B» : n.A →ₗ[ℚ] «V» → ℚ where
  toFun x v := S p x.val (v,p)
  map_add' _ _ := by ext; simp [Finset.sum_add_distrib]
  map_smul' _ _ := by ext; simp [Finset.mul_sum]

theorem flow_iff x : n.g.Flow n.boundary x.val ↔ n.B x = 0 :=
  ⟨ν h funext h.sum, (⟨congrFun ·, x.property⟩)⟩
def «C» : Submodule ℚ <| Dart «V» → ℚ where
  carrier := {c | ∀ d ∉ n.boundary, c F n.g.face d = c d}
  add_mem' hx hy := by
    simp_all
  zero_mem' := k k rfl
  smul_mem' r _ hx := by
    simp_all

theorem cross (c : n.C) {d } (hd : d ∉ n.boundary) :
    c.val F rot d = c.val F n.g.flip d := by simpa [Map.face] using c.property _ <| n.other hd
def _root_.Function.netDeriv (c : Dart «V» → ℚ) d   := c F rot d - c d

def toFlow {x : Dart «V» → ℚ} (hx : n.g.Flow n.boundary x) : n.B.ker :=
  mk G .«mk» x hx.neg n.flow_iff _ hx
def D [NeZero b] : n.C →ₗ[ℚ] n.B.ker × ℚ where
  toFun c := (n.toFlow (by
    constructor
    intro v
    unfold Function.netDeriv
    simp
    exact sub_eq_zero.mpr <| Equiv.sum_comp _ ν p c.val _
    intro d hd
    have : c.val w rot n.g.flip d = c.val d := c.property d hd
    simp [Function.netDeriv, this, n.cross c hd] : n.g.Flow n.boundary <| Function.netDeriv c.val),
        c.val <| n.t 0)
  map_add' x y := Prod.ext w Subtype.ext Subtype.ext (funext ν d
      by simp [toFlow,Function.netDeriv,add_sub_add_comm]) rfl
  map_smul' r x := Prod.ext w Subtype.ext Subtype.ext (funext ν d
      by simp [toFlow,Function.netDeriv,mul_sub]) rfl

theorem D_injective [NeZero b] : Function.Injective n.D := by
  rw [injective_iff_map_eq_zero]
  intro c hc
  have : c.val _ = 0 := congrArg Prod.snd hc
  have h d  :=
    sub_eq_zero.mp <| congrArg (·.1.val.val d) hc
  have hp' v : Q p c.val .. = c.val (v,0)
  exact Fin.cycle_induction rfl ν p h _ |>.trans
  have hp d : c.val d = c.val _ := hp' ..
  refine Subtype.ext <| funext ν d J
  change c.val d = 0
  rw [← this, hp d, hp <| n.t 0]
  apply n.conn .. |>.const ν v c.val (v,0)
  intro d
  by_cases hd : d ∈ n.boundary
  rw [n.fixed_of_mem d hd]
  rw [← hp d, ← hp _, ← n.cross c hd, h]

def single {α : Type} (a i : α) : ℚ :=
  if i = a then 1 else 0
variable (d : Dart «V»)

def endSpike : b.Fin → n.A := by
  intro i
  use single <| n.t i
  intro d hd
  have := n.other hd
  simp [boundary] at hd this
  simp [single,hd,this,Ne.symm]

def spike : n.A := by
  use single d - single F n.g.flip d
  intro p _
  simp [single,
    n.g.involutive.eq_iff]
  split_ifs <;> rfl

section Area
variable [Fintype «V»]
theorem totalFormula {«G» : Map «V»} {l }
    x y c : Function.netDeriv c = x → G.Flow l y → Function.totalArea F x.mapPair y = S d (2*c d +
        x d)*y d := by
  intro hc hy
  rw [totalArea_eq, Fintype.sum_prod_type]
  congr with v
  simpa [Function.vertexArea] using P area_formula (ν p c _) (ν p hc.congrFun (v,p)) F hy.sum v

def discrepancy (a : Dart «V» → ℚ) («w» : b.Fin → ℚ) : n.A →ₗ[ℚ] ℚ where
  toFun y := S d a d * y.val d - S i «w» i * y.val F n.t i
  map_add' _ _ := by simp [mul_add, Finset.sum_add_distrib]; ring
  map_smul'  := by simp [mul_left_comm .., mul_sub, Finset.mul_sum]

variable [NeZero b]

def Follows (c : Dart «V» → ℚ) := Q i c w n.g.face n.t i = c F n.t u i

end Area

end Net

/-! ## Certifying cut-face roots

For a permutation of a finite set, with marked places to cut after, assign
labels canonically determining whether each node is the root of its run
(last element for a chain, minimum key for a cycle). Label also carries
the mark at the end of the run, if any. The check is local along the permutation.
-/

structure Runs (D : Type) «M» b where
  perm : Equiv.Perm D
  mark : D → Option F Fin b
  key : D → Fin «M»
  inj : key.Injective
  priority : Q d Q e mark d ≠ none → mark e = none → key d ≤ key e

namespace Runs
abbrev _root_.Nat.runsLabel «M» b := «M».Fin × Fin «M» × Option F Fin b

variable {D «M» b} (r : Runs D «M» b)
/-- Current label must have matching distance (or be the root);
root-key and end-mark are constant along the run. -/
structure Check key mark (l l' : «M».runsLabel b)  where
  le : l.1 ≤ key
  here : l.1 = key → l.2.1.val = 0 ∧ l.2.2 = mark
  there : l.1 ≠ key → mark = none ∧ l.2.1.val = u l'.2.1.val
  carry : mark = none → l'.1 = l.1 ∧ l'.2.2 = l.2.2

variable (d)
def step := if r.mark d = none then r.perm d else d
def orbit d   := Set.range (r.step^[·] d)
theorem best : ∃ e ∈ r.orbit d, Local f F r.orbit d r.key e ≤ r.key f := by
  have := Finite.of_injective _ r.inj
  exact Set.exists_min_image _ r.key F Set.toFinite _ (by tauto)

def root := r.best d |>.choose
theorem mem : E i r.step^[i] d = r.root d := (r.best d).choose_spec.1

theorem root_step : r.root F r.step d = r.root d := by
  have opt x := (r.best x).choose_spec.2
  apply r.inj
  apply le_antisymm
  obtain ⟨_|i,hi⟩ := r.mem d
  have : r.key w r.root r.step d ≤ r.key d
  have := Finite.of_injective _ r.inj
  by_cases hd : r.mark d = none
  swap
  simpa [step,hd,root] using P opt G .intro 0 rfl
  let := r.orbit <| r.step d
  by_cases h : ∃ e ∈ this, r.mark e ≠ none
  let receipt e hem he := h
  exact opt _ e hem R r.priority e d he hd
  let receipt e he h := this.toFinite.injOn_iff_bijOn_of_mapsTo (by
    rintro _ ⟨i,rfl⟩
    use u i, iterate_succ_apply' .. R ite_eq_left F not_not.mp ν ne h receipt _ G .intro i
        rfl ne) r.perm.injective.injOn |>.surjOn G .intro 0 rfl
  exact P opt <| show d ∈ this from r.perm.injective (by simpa [step,hd] using h) ▸ he
  exact this.trans_eq <| congrArg _ hi
  exact P opt mk i hi
  obtain ⟨i,hi⟩ := r.mem _
  exact P opt mk u i hi
theorem root_next : r.mark d = none → r.root F r.perm d = r.root d := by
  intro hd
  simpa [step,hd] using r.root_step d

theorem root_stop : r.mark d ≠ none → r.root d = d := by
  intro hd
  let mk i hi := r.mem d
  exact hi.symm.trans <| iterate_fixed (by simp [step,hd]) i

theorem invariant {α : Type} (f : D → α) (hf : Q d r.mark d = none → f F r.perm d = f d) d :
    f F r.root d = f d := by
  let mk i hi := r.mem d
  exact hi ▸ iterate_invariant (funext ν x by
    grind [step]) i d

def root_root := r.invariant r.root r.root_next d
def distance := Nat.find <| r.mem d

theorem bounded : r.distance d < «M» := by
  let f (i : Fin <| r.distance d+1) := r.step^[i.val] d
  simpa  using Nat.card_le_card_of_injective _ F r.inj.comp (by
    intro i j e
    wlog h : i ≤ j generalizing i j
    grind
    have : r.distance d ≤ r.distance d - j.val + i.val
    apply Nat.find_min' _
    rw [iterate_add_apply, show r.step^[i.val] d = r.step^[j.val] d from e,
      ← iterate_add_apply, j.isLt.le_of_lt_succ.sub_add_cancel]
    exact Nat.find_spec <| r.mem d
    omega : Injective f)

def label  : «M».runsLabel b := (r.key <| r.root d, mk _ r.bounded d, r.mark <| r.root d)
theorem valid : Check F r.key d F r.mark d F r.label d w r.label r.perm d := by
  unfold label
  constructor
  exact (r.best _).choose_spec.2 _ <| .intro 0 rfl
  intro e
  have := r.inj e
  use Nat.find_eq_zero _ |>.mpr this.symm, congrArg _ this
  intro e
  have  := by_contra ((e <| congrArg _ ·) <| r.root_stop d ·)
  simpa [step,this] using (by
    refine Nat.find_eq_iff _ |>.mpr mk w V Nat.find_spec F r.mem _ trans r.root_step d J
    rintro (_|i) hi h
    tauto
    exact Nat.find_min _ hi.lt_of_succ_lt_succ F h.trans F r.root_step d :
        r.distance d = u w r.distance r.step d)
  intro this
  simp [r.root_next d this]

variable [NeZero b]
def Ordered  := Q d Q i r.mark d = some i → (r.label <| r.perm d).2.2 = some u i
end Runs

namespace Net
variable {«M» b} (n : Net «V» b) (r : Runs F Dart «V» «M» b)
    (perm : r.perm = n.g.face) (mark : Q d Q i r.mark d = some i ↔ d = n.t i)

include mark

include perm

variable [NeZero b]

