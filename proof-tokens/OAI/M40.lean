import OAI.NumberTheory.Transcendence.Tensor.Diagonal.DSLGrid
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.Final
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.MesoSpec
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.SocketCharge
-- From OAI/NumberTheory/Transcendence/Tensor/Diagonal/PhaseALoom.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# From map sums to a multiset format

We use an intermediate between the host evaluated by compressed slabs
and the phase-A sparse soup to which we'll reduce it. It keeps the
structure of the maps but is still evaluated entirely on multisets. It
will let us handle all of the mechanics around mesoscopic separators
and certifying them independently of the host.

* A loom specifies a sum over multisets of vertex labels which *can be*
  woven into a map passing radius-one checks. There are some additional
  additive constraints: in particular some of the vertices are marked
  to represent inputs and all inputs must be represented once.
* Regularity condition: each valid multiset can in fact be woven uniquely,
  all vertex labels distinct and a minor sparsity bound holds on the map.
* Then we can add partition certificates (labeling each vertex also with
  peer environment), and re-express in soup format. This file handles
  semantics, using essential uniqueness to preserve the sum exactly.
  We also deduce sparsity; complexity is handled separately.

-/
-- From OAI/NumberTheory/Transcendence/Tensor/Diagonal/PhaseABus.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Cable assemblies

Genus control when gluing panels along the cables of the host architecture
(processors at vertices of the hypercube).
-/
-- From OAI/NumberTheory/Transcendence/Tensor/Diagonal/PhaseA.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Local descriptions through mesoscopic certification

A fast loom with small vertex labels and a cheap local test gives a
locally describable soup. The only changes are the separator certificate,
the peer environment, and socket charges. This is a bit-level check of
the costs.
-/
noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
open Classical
abbrev Scale.loomCap (s : Scale) := s.N * s.B (peak + 10^20)

structure Loom (s : Scale) where
  /-- Vertex label alphabet. -/
  «R» : Type
  [finite : Finite «R»]
  test : Env «R» → Prop
  mark : «R» → Bool
  label : «R» → s.pid × Bool
  /-- Charge dimensions (a small type). -/
  D : Type
  [finiteD : Finite D]
  charge : «R» → D → ℤ
  exp : «R» → ℤ
  weight : «R» → ℤ
  weight_bound : Q r |weight r| ≤ 1
namespace Loom
attribute [instance] finite finiteD
variable {s} (L : Loom s) {«V»}
def Woven («G» : Map «V») f   := Q v L.test <| G.env f v

def Weavable m   :=
  ∃ («V» : Type) (_ : Finite «V») (f : «V» → L.R) («G» : Map «V»),
    f.multisetTab = m ∧ L.Woven «G» f

def Inputs (x : s.Input) (m : Multiset L.R)  :=
  (m.filter ν r L.mark r).map L.label = Function.multisetTab ν p (p, x p)

structure Checks x m  where
  inputs : L.Inputs x m
  charges : Q d V m.map L.charge sum d ≤ 0
  size : m.card ≤ s.loomCap
  lo : -s.D ≤ V m.map L.exp sum
  hi : V m.map L.exp sum ≤ 0

structure Valid x m  extends L.Checks x m where
  weavable : L.Weavable m
abbrev Config x := {m // L.Valid x m}
def term (m : Multiset L.R)  := T 2 ℝ ^ V m.map L.exp sum * V m.map L.weight prod
def val x   := ∑ᶠ m : L.Config x, L.term m.val

structure Neat «G» (f : «V» → L.R)  where
  woven : L.Woven «G» f
  inj : f.Injective
  unique : Q H L.Woven H f → H = «G»
  preconn : G.Preconn
  sparse : G.Sparse <| s.N * s.L

def Regular  :=
  Q x Q m L.Valid x m →
    ∃ («V» : Type) (_ : Finite «V») (f : «V» → L.R) («G» : Map «V»),
      f.multisetTab = m ∧ L.Neat «G» f

/-! ## The corresponding soup

This soup is parameterized by the specific separator scheme and
the encoding of vertex labels as bounded names. -/

structure CutParams where
  sep : MesoScheme s
  name : L.R ↪ s.mesoNames.Fin
namespace CutParams
variable {L} («P» : L.CutParams)
abbrev Alphabet := P.sep.alphabet
abbrev Color := L.R × P.Alphabet

def good (e : Env P.Color)  :=
  L.test F e.map Prod.fst ∧
    P.sep.test (e.map ν a (P.name a.1, a.2))
abbrev Row := {e  // P.good e}
variable (r : P.Row)
def base := r.val.self.1
def key := P.sep.key r.val.self.2
def sock := r.val.sock
end CutParams
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Receipt (s : Scale) := Bool ×
    s.pid × Bool

/-- One charge in each direction to enforce equality. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Receipt.ticket : ℤ → s.pid × Bool →
    s.Receipt → ℤ :=
  μ j a j.postAt (true,a) + Int.postAt (false,a) (-j)
def money r   := Scale.Receipt.ticket (if L.mark r then 1 else 0) <| L.label r
namespace CutParams
variable {L} («P» : L.CutParams)

abbrev soup : Soup s := ⟨P.Row,
    _,
    _,
    ν r Sum.elim w L.money P.base r G Sum.elim w L.charge P.base r F P.sock.socketCharge r,
    μ p b Sum.elim G Scale.Receipt.ticket (-1) (p,b) 0,
    false,
    L.exp ∘ P.base,
    L.weight ∘ P.base,
    k L.weight_bound _,
    s.loomCap,
    P.key⟩
end CutParams

/-! ## Charges -/

namespace CutParams
variable {L} («P» : L.CutParams)

theorem soup_charges (m : Multiset P.Row) :
    P.soup.charges m =
      Sum.elim X Multiset.map L.money F m.map P.base sum G Sum.elim X Multiset.map L.charge F m.map
          P.base sum V m.map P.sock.socketCharge sum := by
  rw [Soup.charges]
  funext c
  rcases c with _ | _ | _ <;>
    simp  [ Pi.multiset_sum_apply] <;> rfl

theorem soup_valid_iff x (m : Multiset P.Row) :
    P.soup.Valid x m ↔ L.Checks x F m.map P.base ∧ Bal P.sock m := by
  have c :
      (Q a P.soup.charges m a + S p P.soup.extCharge p F x p a ≤
        V P.soup.threshold a toNat) ↔
      L.Inputs x F m.map P.base ∧
        (Q d V V m.map P.base map L.charge sum d ≤ 0) ∧ Bal P.sock m
  have eqm m :
    (Q r V m.map L.money sum r + S p r.ticket (-1) (p,x p) ≤ 0) ↔ L.Inputs x m
  have auxLemma (m : Multiset _) j b (a : s.pid × Bool) :
    V m.map F Scale.Receipt.ticket j sum (b,a) = m.count a * if b then j else -j
  induction m using Multiset.induction_on
  simp
  rename_i t _ ih
  rw [Multiset.map_cons, Multiset.sum_cons, Pi.add_apply, ih, Multiset.count_cons,
    Nat.cast_add, add_mul]
  cases b <;> by_cases e : a = t <;> simp [Scale.Receipt.ticket, Int.postAt, e, add_comm]
  have ext r :
      S p r.ticket (-1) (p,x p) =
        ((Function.multisetTab ν p (p,x p)).map <| Scale.Receipt.ticket <| -1).sum r
  rw [Multiset.map_tab, Multiset.sum_tab, Finset.sum_apply]
  have mon :
    V m.map L.money sum = (m.filter (L.mark ·) |>.map L.label |>.map <| Scale.Receipt.ticket 1).sum
  rw [Multiset.map_map, sum_filter_post]
  congr
  funext r
  by_cases h : L.mark r <;> simp [money, Scale.Receipt.ticket, h]
  simp only [mon, ext, Prod.forall, auxLemma, Inputs]
  constructor
  intro h
  apply Multiset.ext.mpr
  intro a
  have := h true a.1 a.2
  specialize h false a.1 a.2
  simp at this h
  omega
  grind
  rw [P.soup_charges]
  simp only [ Sum.forall, Sum.elim_inl, Sum.elim_inr, Bool.toNat_false,
    Nat.cast_zero, Pi.zero_apply, Finset.sum_const_zero, add_zero, eqm,
    socketCharge_le_iff]
  have : P.soup.exponent m = V V m.map P.base map L.exp sum
  simp
  rfl
  constructor
  rintro ⟨size, lo, hi, charge⟩
  have receipt i «u» b := c.mp charge
  use ⟨i, «u», by simpa, lo.trans_eq this, this.symm.trans_le hi⟩
  intro mk ⟨i, «u», size, lo, hi⟩ b
  constructor
  simpa using size
  linarith
  linarith
  tauto

/-! ## Correspondence of configurations -/

def label (r : P.Row)  := r.val.self.2

def Certified («G» : Map «V») (f : «V» → L.R) (c : «V» → P.Alphabet)  :=
  Q v P.sep.test <| G.env (ν «u» (P.name <| f «u», c «u»)) v
variable {«P» r} {«G» : Map «V»} {f}

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Match.of_match : G.Match F
    P.sock.onPorts r → (Q v P.base F r v = f v) → (Q v V r v val = G.env (ν «u» (f «u», P.label <|
        r «u»)) v) ∧
      L.Woven «G» f ∧ P.Certified «G» f (P.label ∘ r) := by
  intro hg hf
  have he v : F r v = G.env (ν «u» (f «u», P.label <| r «u»)) v
  simpa  [← hf] using! Map.match_env (e := (r · |>.val)) hg v
  have hb v : P.good <| G.env (ν «u» (f «u», P.label <| r «u»)) v
  grind
  use he, (hb · |>.1), (hb · |>.2)
variable {x}

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Soup.Valid.flatten_valid {m :
    Multiset P.Row} : P.soup.Valid x m → L.Valid x F m.map P.base := by
  intro h
  obtain ⟨«W»,_,g,rfl⟩ := m.exists_tab
  let mk checks bal := Res P.soup_valid_iff h
  let mk H hH := bal_tab.mp bal
  exact ⟨checks, «W», _, _, H, Multiset.map_tab .. |>.symm, (Map.Match.of_match hH <| by simp).2.1⟩
section
variable («P» : L.CutParams)

def flatten (m : P.soup.Config x) : L.Config x :=
  mk _ m.property.flatten_valid

theorem lift_neat [Finite «V»]: L.Neat «G» f → G L.Checks x f.multisetTab →
    E r V Function.multisetTab r map P.base = f.multisetTab ∧
      P.soup.Valid x F Function.multisetTab r ∧ G.Match F P.sock.onPorts r ∧
      Cut «G» (P.name ∘ f) (P.key ∘ r) s.mesoShrink s.mesoSize ∧
      Q m P.soup.Valid x m → m.map P.base = f.multisetTab → m = r.multisetTab := by
  intro h hchecks
  have hn  := P.name.injective.comp h.inj
  let receipt c hc huniq := P.sep.valid «G» _ hn
  let r v : P.Row := receipt G G.env (ν «u» (f «u», c «u»)) v F h.woven v hc v
  have hr : G.Match F P.sock.onPorts r := Map.match_env.mpr k rfl
  have hb : r.multisetTab.map P.base = f.multisetTab := Multiset.map_tab ..
  refine ⟨r, hb, J, hr, P.sep.cut «G» _ hn c hc, J⟩
  rw [P.soup_valid_iff]
  grind [bal_tab]
  intro m hm hm'
  obtain ⟨g,rfl,hg⟩ := hm'.exists_tab_of_map_eq
  let mk H hH := bal_tab.mp (Res P.soup_valid_iff hm).2
  let receipt he hw hc' := hH.of_match hg
  cases h.unique H hw
  have hgc v  := huniq _ hc' v
  congr
  funext
  grind
end

end CutParams

/-! ## Sparsity -/

namespace CutParams
variable {L} («P» : L.CutParams) [Finite «V»] {x}

set_option exponentiation.threshold 6000

theorem smallA (hL : L.Regular) (hd : Nat.card L.D ≤ s.B 1) : P.soup.SmallA := by
  have aux {x} {m : Multiset P.Row} : P.soup.Valid x m → P.soup.sparsity m ≤ s.N * s.B C peak gap ∧
    Q «k» X P.soup.group m «k» card ≤ s.mesoSize
  intro hv
  have := hv.flatten_valid
  let receipt «W» _ mk f receipt «G» he h := P hL this
  rw [← he] at this
  let receipt r _ mk _ receipt hg cut hu := P.lift_neat h this.toChecks
  cases hu m hv he.symm
  constructor
  refine le_trans J (b := u F G.cross (P.key ∘ r) * B 1 F Nat.card L.D + B M s.N 2 M F G.cross
      (P.key ∘ r) 2) J
  let m := r.multisetTab
  let g := P.soup.group m
  let q := P.key ∘ r
  have cr : Nat.card F Set.range q ≤ G.cross q + 1
  cases isEmpty_or_nonempty «W»
  simp
  let f (d : Option {d  // q d.1 ≠ q (G.flip d).1})  :=
    Set.rangeFactorization q <| d.elim F Classical.arbitrary «W» ν d d.val.1

  simpa [Map.cross] using Nat.card_le_card_of_surjective f <| by
    intro receipt _ y rfl
    apply h.preconn .. |>.induct («P» := ν z E d f d = Set.rangeFactorization q z) mk none rfl
    intro v i mk d hd
    by_cases hc : q v = q (G.flip (v, i)).1
    use d
    rw [hd]
    exact Subtype.ext hc
    use some mk F G.flip _ by simpa using Ne.symm hc
    rfl
  let money «k» := Function.diagonalLoad (g «k» |>.map <| L.money ∘ P.base).sum
  let socket «k» := Function.diagonalLoad V V g «k» map P.sock.socketCharge sum
  let active «k» := if «k» ∈ Set.range q then 1 + Nat.card L.D else 0
  have : S «k» socket «k» ≤ _ := hg.socketCharge_sparse P.key
  have act : S «k» active «k» ≤ u F G.cross q * B 1 F Nat.card L.D
  simpa [active, ← Finset.sum_filter] using cr
  have mon : S «k» money «k» ≤ s.N * 2
  have : ((m.map P.base).map <| Function.diagonalLoad ∘ L.money).sum ≤ s.N * 2
  calc
      _ ≤ V (m.map P.base).map (if L.mark · then 2 else 0) sum := by
        apply Multiset.sum_map_le_sum_map
        intro r _
        rw [Function.comp_apply, Loom.money]
        split
        exact load_add_le .. R Nat.add_le_add Res load_postAt_le Res load_postAt_le
        simp [Scale.Receipt.ticket, load_zero]
      _ = _ := by
        have := congrArg Multiset.card hv.flatten_valid.inputs
        rw [← sum_filter_post]
        unfold m
        clear * - this
        simp_all [Scale.N]
  rw [Multiset.map_map] at this
  refine le_trans J this
  apply (Finset.sum_le_sum μ «k» _
      by simpa [money] using Multiset.le_sum_of_subadditive _ load_zero.le load_add_le <| (g
      «k»).map (L.money ∘ P.base)).trans
  simp [g,Soup.group, sum_filter_post, ← Multiset.sum_map_sum]
  apply le_trans _ G Nat.add_le_add act G Nat.add_le_add mon this
  rw [Soup.sparsity, finsum_eq_sum_of_fintype, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_le_sum μ «k» _ J
  change @ite _ (g «k» = 0) .. + Function.diagonalLoad w P.soup.charges g «k» ≤ _
  split
  next this => simp [this, Soup.charges, load_zero]
  next this =>
    let mk z hz := Multiset.exists_mem_of_ne_zero this
    simp [g, Soup.group] at hz
    let mk hz hk := hz
    obtain ⟨v,rfl⟩ := Multiset.mem_tab.mp hz
    have : active «k» = 1 + Nat.card L.D := ite_eq_left mk v hk
    rw [this, P.soup_charges, load_sum_elim, load_sum_elim, Multiset.map_map, add_add_add_comm 1,
        add_assoc]
    gcongr
    exact Subtype.val_injective.card_le_card_of_injective _
  diag_bound s [(by
    apply V Nat.mul_le_mul_left_iff F s.B_pos _ mp
    apply cut.bound _ h.sparse |>.trans
    diag_bound s [f.card_tab ▸ this.size] : G.cross _ ≤ s.N * s.B C peak cap M 3 gap 2),
        hd]
  intro «k»
  simpa [Soup.group, Multiset.filter_tab] using cut.small «k»
  exact ⟨le_rfl,names _ _ h aux h,names _ _ h aux h⟩
end CutParams
end Loom
namespace Scale
open Map
variable (s : Scale)

theorem neighbor_induct {«P» : s.pid → Prop} p (base : «P» p)
    (step : Q q Q i «P» q → «P» G s.neighbor q i) q : «P» q := by
  suffices h : ∀ t : Finset _, «P» ν i if i ∈ t then q i else p i by
    simpa using h Finset.univ
  intro t
  induction t using Finset.induction_on
  simpa
  rename_i i _ hi ih
  by_cases h : q i = p i
  grind
  convert step _ i ih using 1
  funext j
  have := Bool.eq_not_of_ne h
  grind [neighbor]

def cableTerm a (i : s.L.Fin) (j : s.n.Fin)  :=
  Fin.natAdd a <| finProdFinEquiv (i,j)

def cableFlip (x : Σ _p : s.pid, s.L.Fin × s.n.Fin) : Σ _p : s.pid, s.L.Fin × s.n.Fin :=
  receipt G s.neighbor x.1 x.2.1 x.2.1 x.2.2.rev

variable {a} {«V» : s.pid → Type}
    {«G» : (p : s.pid) → Map F «V» p} {terminal : (p : s.pid) → «V» p → Option F Fin B a M s.L s.n}
    (hp : Q p V «G» p Panel F terminal p)

def cableStub p (ij : s.L.Fin × s.n.Fin) : Dart <| «V» p :=
  (hp p |>.root <| s.cableTerm a ij.1 ij.2,0)

theorem cableStub_injective p : Function.Injective <| s.cableStub hp p :=
  names _ _ e (Fin.natAdd_injective .. |>.comp finProdFinEquiv.injective) <| hp p |>.root_injective
      <| congrArg Prod.fst e

def joinCables  :=
  by
  apply Map.join «G» _ F s.cableStub_injective hp (μ p _ hp p |>.flip_root _) s.cableFlip
  intro ; simp [cableFlip, neighbor_neighbor]

theorem joinCables_flip_stub p i j :
    V s.joinCables hp flip G embedDart p W s.cableStub hp p (i,j) =
      embedDart _ W s.cableStub hp G s.neighbor p i (i,j.rev) :=
  P P G join_flip_stub «G» F s.cableStub hp receipt p i j

-- 83
theorem joinCables_flip_other p d : d ∉ Set.range G s.cableStub hp p → V s.joinCables hp flip
    G embedDart p d = embedDart p F V «G» p flip d :=
  ν hd hd.dite_eq_right

/-! A block of vectors summed over the entire width of a cable contributes
one linear test (on the horizontal component of the flow). With those
tests zero, the area decouples into contributions from the individual
cables, which cancel between the two ends. -/

/-!
## Kit on a hypercube as a loom

Take a single compiled slab (a kit) for the local tensors of a host.
Unpack configurations of this kit placed at each processor. The goal
is one single loom for this large assembly.

* Vertex records are kit records stamped with a header (processor, input
  bit at that processor, pin).
* Besides carrying kit charges/exponents (with affine corrections), they
  mark inputs. We input the pid and bit via the root (terminal 0).
* The map weaves each kit, also matching across cables at terminals.
  In particular **cable data never needs to be named all at once**
  anywhere in this loom description.
* A configuration should describe a full "deal": a joint call (pin and
  wiring) and a kit configuration at each processor, satisfying the
  global cost gate.

This file implements the loom and bookkeeping on deals; correctness of
weaving is established separately.
-/

abbrev headerLen := s.headerCodec.len

/-- Number of terminals each processor. -/
abbrev arity := s.headerLen + s.L*s.n

def headerBit h  (i : s.headerLen.Fin)  :=
  s.headerCodec.val h <| Finite.equivFin _ |>.symm i
def early : s.headerLen.Fin → s.arity.Fin := Fin.castAdd _
abbrev cable : s.L.Fin → s.n.Fin → s.arity.Fin := s.cableTerm s.headerLen

def ask («u» : s.Invoc) : s.arity.Fin → Bool :=
  Fin.addCases F s.headerBit «u».1
    ν t «u».2 (finProdFinEquiv.symm t).1 (finProdFinEquiv.symm t).2

@[simp] theorem ask_early «u» i :
    s.ask «u» F s.early i = s.headerBit «u».1 i := by simp [ask, early]

@[simp] theorem ask_cable «u» i j :
    s.ask «u» G s.cable i j = «u».2 i j := by
  rw [ask, cable, cableTerm, Fin.addCases_right, Equiv.symm_apply_apply]

theorem terminal_cases t : (E a t = s.early a) ∨ ∃ i j, t = s.cable i j := by
  refine t.addCases (by tauto) ν b .inr J
  obtain ⟨⟨i,j⟩,rfl⟩ := finProdFinEquiv.surjective b
  exact receipt i j rfl

theorem ask_inj : s.ask.Injective := by
  intro x y h
  apply Prod.ext
  apply s.headerCodec.inj
  funext i
  obtain ⟨a,rfl⟩ := Finite.equivFin _ |>.symm.surjective i
  exact s.ask_early .. |>.symm.trans <| h.congrFun _ R s.ask_early ..
  funext
  simpa using h.congrFun Res s.cable

/-- Joint pin, wiring. -/
abbrev Call := s.Pin × s.Wiring
variable (x : s.Input) (c : s.Call) (p )
def header : s.Header := (p, x p, c.1)

/-- Invocation at one processor. -/
def invoke : s.Invoc := (s.header x c p, c.2.val p)
def query := s.ask <| s.invoke x c p
def origin : s.pid := Function.const _ false

theorem query_inj x : Function.Injective <| s.query x := by
  intro c d h
  have h' p  := s.ask_inj F h.congrFun p
  apply Prod.ext
  exact congrArg (·.1.2.2) <| h' s.origin
  exact Subtype.ext <| funext (congrArg Prod.snd <| h' ·)

/-- Exponent from the pin. -/
def shift (i : s.Pin)  := - T i.1.val ℤ
theorem shift_nonpos i : s.shift i ≤ 0 := by simp [shift]
end Scale

structure Bus (s : Scale) where
  D : Type
  [finite : Finite D]
  kit : Kit s.arity D
  gate : CostGate D
namespace Bus
attribute [instance] finite
variable {s } («B» : Bus s)

/-! ## Loom definition  -/

abbrev Record := s.Header × B.kit.R
def root : s.arity.Fin := .«mk» 0 B.kit.pos
def marked t   := decide <| B.kit.terminal t = some B.root

def bonus {α : Type} [Zero α] (f : s.Pin → α) (r : B.Record)  :=
  if B.marked r.2 ∧ r.1.1 = s.origin then f r.1.2.2 else 0
def offset i d := B.gate.slope d * s.shift i - B.gate.limit d

def Preamble (r : B.Record)  :=
  Q a B.kit.terminal r.2 = some F s.early a → B.kit.bit r.2 = s.headerBit r.1 a

def Slot (d : Dart B.kit.R) i j   :=
  B.kit.terminal d.1 = some G s.cable i j ∧ d.2 = 0
variable (d d' : Dart B.kit.R)
def Fits := B.kit.sock d'.1 d'.2 = X B.kit.sock d.1 d.2 swap
def Internal := (¬∃ i j, B.Slot d i j) ∧ B.Fits d d'

def Bridge i   :=
  (E j B.Slot d i j ∧ B.Slot d' i j.rev) ∧
    B.kit.bit d.1 = B.kit.bit d'.1 ∧ B.Fits d d
abbrev forget (d : Dart B.Record) : Dart B.kit.R := (d.1.2, d.2)

def Linked d d'   :=
  B.Internal F B.forget d F B.forget d' ∧ d'.1.1 = d.1.1 ∨
    E i B.Bridge F B.forget d F B.forget d' i ∧
      d'.1.1.1 = s.neighbor d.1.1.1 i ∧
      d'.1.1.2.2 = d.1.1.2.2

abbrev loom : Loom s where
  «R» := B.Record
  test e := B.Preamble e.self ∧ Q «u» B.Linked (e.self,«u») <| e.nbr «u»
  mark r := B.marked r.2
  label r := (r.1.1, r.1.2.1)
  D := B.D
  charge r := B.kit.charge r.2 + B.bonus B.offset r
  exp r := B.bonus s.shift r + B.kit.charge r.2 B.gate.τ
  weight r := B.kit.wt r.2
  weight_bound _ := B.kit.cheap _

/-! ## Deals  -/

abbrev Deal x := Σ c , Q p B.kit.Cfg <| s.query x c p
variable {x }
variable (t : B.Deal x)
def records : Multiset B.Record := S p (t.2 p).rows.map F Prod.mk W s.header x t.1 p
def cost := S p B.kit.cost V t.2 p rows
def Accepted := B.gate.Accept F s.shift t.1.1 <| B.cost t
def exponent := B.gate.exponent F s.shift t.1.1 <| B.cost t

theorem filter_sum {I A : Type} «S» (m : I → Multiset A)
    p [DecidablePred p] : (∑ i ∈ «S», m i).filter p = ∑ i ∈ «S», (m i).filter p := by
  induction «S» using Finset.induction_on <;> simp_all

theorem marks {A : Type} (f : s.Header → A) :
    (B.records t |>.filter ν r B.marked r.2).map (f ·.1) =
      Function.multisetTab (f <| s.header x t.1 ·) := by
  rw [records, filter_sum, ← Multiset.coe_mapAddMonoidHom, map_sum, Multiset.coe_mapAddMonoidHom,
      Multiset.tab_eq_sum]
  congr 1
  funext p
  rw [Multiset.filter_map]
  have := t.2 p |>.valid.roots
  rw [Knit.roots, Multiset.count_map] at this
  simpa [show Q t B.marked t = true ↔ B.kit.terminal t = some B.root from k decide_eq_true_iff,
      Bus.root, eq_comm] using congrArg
    (Multiset.replicate · _) this

theorem sum_bonus {A } [AddCommMonoid A] (f : s.Pin → A) :
    V V B.records t map F B.bonus f sum = f t.1.1 := by
  let g (h : s.Header) := if h.1 = s.origin then f h.2.2 else 0
  rw [(by
    funext
    simp [bonus, g, ite_and] : B.bonus f = ν r if B.marked r.2 then g r.1 else 0), ←
      sum_filter_post, B.marks, Multiset.sum_tab]
  simp [g, Scale.header]

theorem sum_cost :
    (B.records t |>.map ν r B.kit.charge r.2).sum = B.cost t := by
  rw [records, ← Multiset.coe_mapAddMonoidHom, map_sum]
  simp [Multiset.sum_sum]
  rfl

/-! ## Correctness condition

If deals always weave uniquely and conversely can be extracted from any
configuration, we get both regularity and correctness of evaluation. -/

structure Correct  where
  neat x (t : B.Deal x) :
    ∃ («V» : Type) (_ : Finite «V») (f : «V» → B.Record) («G» : Map «V»),
      f.multisetTab = B.records t ∧ B.loom.Neat «G» f
  extract x (m : Multiset B.Record) :
    B.loom.Valid x m → ∃ t : B.Deal x, B.records t = m

theorem regular : B.Correct → B.loom.Regular := by
  intro h x m hm
  obtain ⟨t,rfl⟩ := P h.extract hm
  exact h.neat ..

/-!
## Correctness of weaving

From the local environment checks and the aggregate marking constraint
we recover a bundle of configurations, one per processor, consistent
with the input and with reverse matching across cables. Conversely,
every such bundle can be woven in this way; thanks to socket injectivity,
the weaving is unique and regular, with genus bound given by the cables.
-/

variable {«B»}

/-! ## Extraction  -/

structure Snapshot («B» : Bus s) x where
  «V» : Type
  [finite : Finite «V»]
  «G» : Map «V»
  f : «V» → B.Record
  woven : B.loom.Woven «G» f
  inputs : B.loom.Inputs x <| Function.multisetTab f
namespace Snapshot
attribute [instance] finite
variable  («S» : «B».Snapshot x) (p )
abbrev «Local» := {v  // (S.f v).1.1 = p}
variable (v : S.Local p)
abbrev head := S.f v |>.1
abbrev tile := S.f v |>.2
def inner : Map <| S.Local p := S.G.induce _
abbrev terminal v := B.kit.terminal <| S.tile p v

theorem inner_flip d :
    let d' := S.inner p |>.flip d
    S.head p d'.1 = S.head p d.1 ∧ B.Fits G Function.onDart F S.tile p d G Function.onDart F S.tile
        p d' := by
  unfold inner
  have := S.woven d.1 |>.2 d.2
  dsimp [Map.env] at this
  rcases this with ⟨hfit,hh⟩ | ⟨i,hbridge,hpid,_⟩
  exact S.G.induce_flip_of_pos _ d (by grind) ▸ mk hh hfit.2
  rw [S.G.induce_flip_of_neg _ d <| by
    rw [hpid, d.1.property]
    intro this
    simpa [Scale.neighbor] using this.congrFun i]
  use rfl, hbridge.2.2

theorem inner_match : V S.inner p Match w B.kit.sock.onPorts S.tile p :=
  ν d S.inner_flip .. |>.2
abbrev Rooted v := S.terminal p v = some B.root

theorem rooted :
    E v S.Rooted p v ∧ (S.head p v).2.1 = x p ∧
      Q «w» S.Rooted p «w» → «w» = v := by
  have he :
      Function.multisetTab (fun v : {v  // B.marked (S.f v).2} => ((S.f v).1.1, (S.f v).1.2.1)) =
        Function.multisetTab ν q (q, x q)
  grind [Loom.Inputs, Multiset.filter_tab, Multiset.map_tab, S.inputs]
  let mk e he := Multiset.tab_eq_iff.mp he
  let «u» := e.symm p
  have hu  := e.apply_symm_apply p
  have := he «u»
  rw [hu] at this
  use mk «u» congrArg Prod.fst this, of_decide_eq_true u.property, congrArg Prod.snd this
  intro «w» hw
  exact Subtype.ext G congrArg (·.val) w e.injective V (congrArg Prod.fst F he mk «w»
      decide_eq_true hw).symm.trans w.property trans hu.symm

theorem roots : B.kit.roots w Function.multisetTab S.tile p = 1 := by
  rw [Knit.roots, Multiset.map_tab, Multiset.count_tab, Nat.card_eq_one_iff_unique]
  let mk v receipt hv _ h := S.rooted p
  use ⟨μ a b Subtype.ext <| h _ a.2 R h _ b.2⟩
  tauto

theorem panel : S.inner p |>.Panel <| S.terminal p := by
  let mk v _ := S.rooted p
  exact B.kit.toKnit.sound ⟨v⟩ _ _ F S.inner_match p V S.roots p le |>.2
def pin := (S.head p <| S.panel p |>.root B.root).2.2

theorem head_eq v : S.head p v = (p, x p, S.pin p) := by
  have hc «w»  :=
    S.panel p |>.preconn v «w» |>.const _ ν d (S.inner_flip ..).1.symm
  let mk «w» receipt _ hb _ := S.rooted p
  exact Prod.ext v.property <| Prod.ext
    (by grind)
    <| congrArg (·.2.2) <| hc _
def line : s.Cables := μ i j B.kit.bit <| S.tile p <| S.panel p |>.root <| s.cable i j

theorem pair i j :
    S.line p i j = S.line G s.neighbor p i i j.rev ∧ S.pin G s.neighbor p i = S.pin p := by
  have auxLemma {d d' }
    (h : B.Linked d d')  (hd : B.Slot ..) :
    d'.1.1.1 = s.neighbor d.1.1.1 i ∧
    B.Slot F B.forget d' i j.rev ∧
    d'.1.1.2.2 = d.1.1.2.2 ∧ B.kit.bit d.1.2 = B.kit.bit d'.1.2
  rcases h with h | ⟨i', ⟨⟨j', h₁,h₂⟩,hbit,_⟩,hpid,hpin⟩
  exact h.1.1 ⟨i,j,hd⟩ |>.elim
  have : (i,j) = (i',j') :=
    F (Fin.natAdd_injective ..).comp finProdFinEquiv.injective w Option.some.inj hd.1.symm.trans
        h₁.1
  grind
  let := S.panel p |>.root <| s.cable i j
  let mk hq receipt hs hpin hbit := auxLemma (S.woven this |>.2 0) ⟨S.panel p
      |>.terminal_root _,
      rfl⟩
  dsimp [Map.env] at *
  rw [this.property] at hq
  have : .«mk» _ hq = V S.panel _ root _ := S.panel _ |>.eq_root hs.1
  constructor
  unfold line
  grind
  grind [head_eq]
def call : s.Call := receipt F S.pin s.origin S.line names p i j S.pair .. |>.1

theorem head_call v : S.head p v = s.header x S.call p := by
  rw [S.head_eq, s.neighbor_induct («P» := (S.pin p = S.pin ·)) p rfl (names q i h h.trans W S.pair
      q i mk 0 s.n_pos) s.origin]
  rfl

def deal : B.Deal x := mk S.call ν p mk _ by
  use bal_tab.mpr mk _ S.inner_match p, S.roots p, Knit.exposes_tab.mpr J
  intro v t hv
  unfold Scale.query
  rcases s.terminal_cases t with ⟨a,rfl⟩ | ⟨i,j,rfl⟩
  simpa [Scale.invoke,  S.head_call ..] using S.woven v |>.1 a hv
  rw [s.ask_cable, S.panel p |>.eq_root hv]
  rfl
end Snapshot

/-! ## Building  -/
structure Run (t : B.Deal x) where
  «V» : s.pid → Type
  [finite (p ) : Finite <| «V» p]
  tile p : «V» p → B.kit.R
  «G» p : Map _
  fits p : V «G» p Match w B.kit.sock.onPorts tile p
  tab p : Function.multisetTab F tile p = V t.2 p rows
namespace Run
attribute [instance] finite
open Map
variable {t : B.Deal x} (r : Run t) (p)
def f (v : Sigma r.V) : B.Record := (s.header x t.1 v.1, r.tile v.1 v.2)
def panel := t.2 p |>.valid.sound F r.tab p F r.fits p |>.2
abbrev map  := s.joinCables r.panel

theorem bit {v a} : B.kit.terminal G r.tile p v = some a → B.kit.bit G r.tile p v = s.ask
    W s.invoke x t.1 p a :=
  by
  intro hv
  apply t.2 p |>.valid.exposes _ _ a hv
  rw [← r.tab]
  simp
abbrev plug d := r.f.onDart G embedDart p d
abbrev stub := s.cableStub r.panel p

theorem slot i j : B.Slot F B.forget G r.plug p G r.stub p (i,j) i j :=
  by
  use r.panel p |>.terminal_root _
  rfl

def bit_stub i j := X r.bit _ (r.slot p i j).1 trans Res s.ask_cable

theorem neat [SparseGenus] : B.loom.Neat r.map r.f where
  woven
    | .«mk» p v => ⟨μ a hv r.bit p hv R s.ask_early .., ν «u» by
        change B.Linked G r.plug p (v,«u») w r.f.onDart r.map.flip G embedDart p (v,«u»)
        generalize (v,«u») = d
        by_cases hd : d ∈ Set.range F r.stub p
        obtain ⟨⟨i,j⟩,rfl⟩ := hd
        rw [s.joinCables_flip_stub]
        refine .inr ⟨i, ⟨receipt j Res r.slot r.slot .., J, J⟩, rfl,rfl⟩
        exact r.bit_stub .. R t.1.2.property .. R r.bit_stub .. |>.symm
        simpa [stub,Scale.cableStub, V r.panel p flip_root] using! r.fits p G r.stub p (i,j)
        exact s.joinCables_flip_other r.panel p d hd ▸ .inl mk ⟨fun receipt i j this =>
            hd mk (i,j) Prod.ext (V r.panel p eq_root this.1).symm this.2.symm,
          r.fits ..⟩ rfl⟩
  inj := by
    intro mk p v
    intro mk q «w»
    intro h
    cases show p = q from congrArg (·.1.1) h
    exact congrArg _ <| t.2 p |>.valid.inj F r.tab p <| congrArg Prod.snd h
  unique H h := by
    apply Map.ext
    funext d
    have hh := h d.1 |>.2 d.2
    dsimp [Map.env] at hh
    generalize H.flip d = e at *
    let mk ⟨p, v⟩ i := d
    let mk ⟨q, «w»⟩ j := e
    have aux d q d' : B.Linked G r.plug p d G r.plug q d' → embedDart q d' = r.map.flip
      G embedDart p d
    rintro (⟨⟨hn,hf⟩,hh⟩ | ⟨i,⟨⟨j,hs,hs'⟩,_⟩,hq,_⟩)
    cases show q = p from congrArg Prod.fst hh
    rw [s.joinCables_flip_other r.panel p d <| by
      rintro ⟨x,rfl⟩
      exact hn receipt _ _ r.slot ..]
    apply congrArg
    exact t.2 p |>.2.sock_inj F r.tab p F hf.trans (r.fits ..).symm
    cases show q = s.neighbor p i from hq
    rw [show d = r.stub p (i,j) from Prod.ext F V r.panel p eq_root hs.1 hs.2, show d' = r.stub _
        (i,j.rev) from Prod.ext F V r.panel _ eq_root hs'.1 hs'.2, s.joinCables_flip_stub]
    exact aux (v,i) q («w»,j) hh
  preconn := by
    let : Q p Nonempty _ := ν p ⟨V r.panel p root mk 0 (by simp [Scale.arity])⟩
    apply P P P join_preconn_iff (F panel r · |>.preconn) |>.mpr
    exact ν p s.neighbor_induct p .refl names _ i ih .«tail» ih mk (i,.«mk» 0 s.n_pos) rfl
  sparse := open Scale in by
    apply SparseGenus.sparse
    let d (pi : s.pid × s.L.Fin) j :=
      embedDart  pi.1 <| s.cableStub r.panel pi.1 (pi.2,j)
    let e : s.pid × s.L.Fin ≃ Fin M s.N s.L
    apply Fintype.equivFinOfCardEq
    simp [Scale.N]
    use {
      toFun := μ x «k» S j x G d F e.symm «k» j
      map_add' := μ _ _ funext k Finset.sum_add_distrib
      map_smul' := μ _ _ funext k by simp [Finset.mul_sum]
    }
    intro «u» hu hk
    let row p := «u» ∘ embedDart p
    let atTerm p t := row p (r.panel p |>.root t, 0)
    let cableArea p i := List.mapArea <| List.ofFn («u» <| d (p,i) ·)
    have panelArea p : Function.totalArea F row p = S i cableArea p i
    rw [r.panel p |>.disk, List.map_ofFn]
    change List.mapArea F List.ofFn F atTerm p = _
    have auxLemma (l : List _) (h : Local m l m.sum.1 = 0) :
      l.flatten.sum.1 = 0 ∧ l.flatten.mapArea = V l.map List.mapArea sum
    induction l
    exact mk rfl rfl
    rename_i ih
    simp at h
    specialize ih h.2
    simp [-List.sum_flatten, area_append, Plane.wedge, h.1, ih.1, ih.2]
    rw [List.ofFn_add, List.ofFn_mul]
    have pre (h : s.headerLen ≤ s.headerLen + s.L*s.n) : (atTerm p <| Fin.castLE h ·) = k 0
    funext i
    let t := Fin.castLE h i
    have ht : t.val < s.headerLen := i.isLt
    let port := (r.panel p |>.root t, T 0 Port)
    apply hu.zero _ <| by simp
    have : port ∉ Set.range F r.stub p
    intro mk _ he
    rw [← r.panel p |>.root_injective <| congrArg Prod.fst he] at ht
    simp [cableTerm] at ht
    simp [s.joinCables_flip_other r.panel p port this, port,t]
    simp only [pre, List.ofFn_const]
    · rw [area_append, area_replicate_zero, List.sum_replicate,
        smul_zero, zero_wedge, zero_add, add_zero, auxLemma .. |>.2, List.map_ofFn, List.sum_ofFn]
      swap
      intro m hm
      obtain ⟨i,rfl⟩ := List.mem_ofFn.mp hm
      rw [List.sum_ofFn, Prod.fst_sum]
      have := hk.congrFun F e (p,i)
      simp at this
      refine Eq.trans J this
      all_goals simp only [cableArea, d, cableStub, cableTerm, finProdFinEquiv, Nat.mul_comm,
          Nat.add_comm, Function.comp_def, atTerm, row, Equiv.coe_fn_mk]
    constructor
    exact k hu.sum _
    intro port hm

    simpa [row, ← s.joinCables_flip_other r.panel p port <| by
      rintro ⟨ij,rfl⟩
      exact hm <| List.mem_ofFn.mpr mk _ rfl] using hu.neg _ <| by simp
    let : Fintype.Each r.V := k Fintype.ofFinite _
    simp only [totalArea_eq, Fintype.sum_sigma] at panelArea ⊢
    change S p S v Function.vertexArea F row p v = 0
    simp_rw [panelArea]
    rw [Finset.sum_comm]
    refine Finset.sum_eq_zero μ i _ J
    apply neg_eq_self.mp
    rw [← Finset.sum_neg_distrib]
    refine Fintype.sum_equiv G Function.Involutive.toPerm (s.neighbor · i) (s.neighbor_neighbor
        · i) _ _ ν p Eq.symm J
    unfold cableArea
    rw [← neg_neg <| List.mapArea _, ← area_reverse, ← area_map_neg]
    congr 2
    apply List.ext_getElem
    simp
    intro a _ ha
    simpa [neg_eq_iff_eq_neg,d,s.joinCables_flip_stub,Fin.rev,Nat.sub_sub,Nat.add_comm] using!
        hu.neg (d (p,i) ⟨a,_⟩) (by simp)
end Run

theorem correct [SparseGenus] («B» : Bus s) : B.Correct where
  neat x t := by
    choose «V» _ f hf using ν p Multiset.exists_tab _
    choose «G» hG using ν p t.2 p |>.valid.exists_match <| hf p
    let : Run t := .«mk» «V» f «G» hG hf
    refine ⟨_, inferInstance, this.f, this.map, J, this.neat⟩
    rw [Multiset.tab_sigma, Multiset.sum_tab, records]
    simp_rw [← this.tab, Multiset.map_tab]
    rfl
  extract x m hm := by
    obtain ⟨«V»,_,f,«G»,rfl,h⟩ := hm.weavable
    let «S» : Snapshot .. := .«mk» «V» «G» f h hm.inputs
    use S.deal, by
      rw [← Function.tab_reindex (Equiv.sigmaFiberEquiv _ : Sigma S.Local ≃ S.V),
        Multiset.tab_sigma, Multiset.sum_tab]
      apply rfl.sum_congr
      intro p _
      change V Function.multisetTab _ map F Prod.mk W s.header x S.call p =
        Function.multisetTab fun v : S.Local p => S.f v
      simp
      apply congrArg
      funext v
      rw [← S.head_call ..]
end Bus
open Codec
set_option exponentiation.threshold 6000
abbrev Scale.loomBudget (s : Scale) := s.B <| 10^20
namespace Loom
variable {s}
local notation "p" => s.mesoWidth
local notation "L" => s.loomBudget
local notation "ΣK" "cap" => s.B (10^200)

structure Fast («L» : Loom s) (row : Codec L.R)  where
  dim : Nat.card L.D ≤ s.B 1
  row_fast : row.Fast p L
  test : Test p row.env.src L L.test
  mark : Bit p row.src L L.mark
  label : s.inputCodec.Easy p row.src L L.label
  weight : Digits p row.src L L.weight
  exp : Digits p row.src L L.exp
  exp_small r : V L.exp r natAbs ≤ eK L
  charge d : Digits p row.src L (L.charge · d)
  charge_small r d : X L.charge r d natAbs ≤ eK L
variable {«L» : Loom s} {row}
local notation "ΣK" "receipt" => bool.prod F Scale.inputCodec s
local notation "ΣK" "names" => Nat.codecFin s.mesoNames

theorem ticket_easy {σ «S» b } {a : σ → s.pid × Bool}
    (hb : Bit p «S» L b) (ha : s.inputCodec.Easy p «S» L a)
    (v : Bool → ℤ) (hv : Q i V v i natAbs ≤ 1) :
    ΣK receipt |>.Emits p «S» B u L  u L ν x Scale.Receipt.ticket w v b x <| a x := by
  have key «p» : ΣK receipt |>.Easy p «S» _ ν x («p»,a x) :=
    Easy.prod F .const _ w ha.mono Nat.le_succ _
  have bound i : V v i natAbs ≤ eK  u L := by grind
  exact Emits.add
    (.single F key true (ν i hb.map ν j v j |>.testBit i)
      (by tauto) <| Nat.zero_lt_succ _)
    <| .single F key false (ν i hb.map ν j -v j |>.testBit i)
      (by
        grind) <| Nat.zero_lt_succ _

end Loom
/-!
## Local descriptions after wiring the kits

Small kits give fast looms (no knowledge of the internal construction
of the kits needed). We check local operations on bits:

* Any function of O(1) tile records can be done by table lookup.
* Headers are longer; the preamble test is a conjunction over positions.
* For linkage across a cable we also check the correct neighboring pid.
  It's fine to try all *axes*, not all *slots*. The raw slot index doesn't
  actually have to be extracted.
* Arithmetic on clipping parameters only needs modest bit budgets.
-/
namespace Bus
variable {s}

/-- The required Kit size bounds. -/
structure Small («B» : Bus s)  where
  dim : Nat.card B.D ≤ s.B 1
  rows : Nat.card B.kit.R ≤ 2^ s.B 200
  charge r d : |B.kit.charge r d| ≤ 2^ s.B 1
  slope d : |B.gate.slope d| ≤ 1
  limit d : |B.gate.limit d| ≤ s.D
variable {«B» : Bus s}
abbrev recordCodec («B» : Bus s) : Codec B.Record := s.headerCodec.prod <| tiny _
namespace Small
local notation "ΣK" "W" => s.mesoWidth
local notation "K" => s.loomBudget
local notation "ΣK" "Q" => s.B (10^9)
local notation "ΣK" "R" => s.B (10^10)
local notation "ΣK" "Z" => s.B (10^12)

variable {σ} {«S» : Signals σ}

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Pin.pin_bound (i : s.Pin) :=
    i.1.isLt.le_of_lt_succ
section
variable (h : B.Small)
include h

end

theorem fast : B.Small → B.loom.Fast B.recordCodec := by
  intro h
  have tn : V tiny B.kit.R len ≤ s.B 200
  rw [len_tiny, Nat.clog_le_iff_le_pow <| by decide]
  exact h.rows
  have st i d :
    (B.gate.slope d * s.shift i).natAbs ≤ s.D
  rw [Int.natAbs_mul, Scale.shift, Int.natAbs_neg]
  exact Nat.mul_le_mul (by
    apply Int.ofNat_le.mp
    simpa using h.slope d) i.pin_bound R Nat.one_mul _
  have off i d : X B.offset i d natAbs ≤ s.D + s.D := Int.natAbs_sub_le .. R
    Nat.add_le_add Res st <| by
    apply Int.ofNat_le.mp
    simpa using h.limit d
  have ch t d :
    X B.kit.charge t d natAbs ≤ 2^ s.B 1
  apply Int.ofNat_le.mp
  simpa using h.charge ..
  have nar : V tiny B.kit.R len ≤ max 4 ΣK W := le_trans (by diag_bound s [tn]) Res
      le_max_right
  let := B.recordCodec.src
  have r : B.recordCodec.Easy ΣK W this 0 id := Codec.easyId _
  have mark  :=
    r.snd.gate nar B.marked |>.mono <| by rw [Nat.mul_zero]
  have anchor := mark.test.and F r.fst.fst.eq_const s.origin
  have shift := (Codec.easy_fin_iff.mp r.fst.snd.snd.fst).cast.neg ΣK Q k by
    apply Scale.Pin.pin_bound _ |>.trans
    diag_bound s
  have c z : Digits ΣK W this 0 k z := Int.digitsConst _
  have offset d : Digits ΣK W this ΣK Z ν t B.offset t.1.2.2 d
  apply (((c _).mul shift ΣK Q k by
    apply st .. |>.trans
    diag_bound s).sub F c _ ΣK Q k by
    apply off .. |>.trans
    diag_bound s).mono
  diag_bound s
  have tile d  :=
    r.snd.gate_digits nar ν v B.kit.charge v d
  have : eK ΣK Q ≤ eK K
  diag_bound s
  have he r : V B.loom.exp r natAbs ≤ eK ΣK Q := Int.natAbs_add_le .. R X
    Nat.add_le_add (by
    grind [bonus,Scale.shift] : X B.bonus s.shift r natAbs ≤ s.D) Res ch trans <| by
      diag_bound s
  have hc r d : X B.loom.charge r d natAbs ≤ eK ΣK Q :=
  Int.natAbs_add_le .. R X Nat.add_le_add Res ch (by
    rw [bonus]
    split
    exact off ..
    simp : (B.bonus B.offset ..).natAbs ≤ s.D+s.D) trans <| by diag_bound s
  refine ⟨h.dim,
      V s.fast_headerCodec.prod nar.fast_short mono <| by diag_bound s [tn],
      by
        have := B.recordCodec.env.easyId («w» := ΣK W) («k» := 0)
        have ll i : Test ΣK W B.recordCodec.env.src ΣK R ν x B.Linked (x.self,i) F x.nbr i
        let hd := this.self.prod (d := port) <| .const i
        let hd' := this.nbr i
        have gate «p»  :
            Test ΣK W B.recordCodec.env.src 1 _ :=
          X V V hd.fst.snd.prod hd.snd prod F hd'.fst.snd.prod hd'.snd gate_test (by
            apply le_trans _ Res le_max_right
            simp only [len_prod,len_port,len_tiny] at tn ⊢
            diag_bound s [tn]) «p» mono <| by simp
        have outer i :=
          (gate ν a B.Bridge a.1 a.2
              i).and w V hd'.fst.fst.fst.eq (by
                intro j
                change s.L.Fin at j
                exact hd.fst.fst.fst j |>.map ν b if j = i then !b else b : s.pidCodec.Easy ΣK W
                    B.recordCodec.env.src 1 ν
                    x s.neighbor x.self.1.1 i) and hd'.fst.fst.snd.snd.eq hd.fst.fst.snd.snd
        apply V V (gate ν a B.Internal a.1
            a.2).and F hd'.fst.fst.eq hd.fst.fst or F Test.ex outer mono
        rw [Nat.card_fin]
        diag_bound s [s.header_len, s.pin_len, s.pid_len.le]
        let check a := X this.self.snd.gate_test nar (B.kit.terminal · = some F s.early
            a) imp w X this.self.snd.gate nar B.kit.bit eq this.self.fst F (Finite.equivFin
                _).symm a
        apply ((Test.all check).and <| Test.all ll).mono
        simp only [Nat.card_fin, Nat.mul_zero]
        diag_bound s [s.header_len],
      mark.mono <| s.B_pos _,
      r.fst.fst.prod r.fst.snd.fst |>.mono <| Nat.zero_le _,
      r.snd.gate_digits nar B.kit.wt |>.mono <| by
        simp
        diag_bound s,
      Test.digitsIte anchor shift F c 0 |>.add F tile B.gate.τ ΣK Q he |>.mono
          <| by simp; diag_bound s,
      ν t he t R this,
      ν d J,
      μ t d hc .. R this⟩
  apply (V tile d add (Test.digitsIte anchor F offset d F c 0 |>.congr <| by
   intro
   simp [Bus.bonus]
   split
    <;> rfl) ΣK Q ν t hc t d).mono
  simp
  diag_bound s
end Small
end Bus
/-!
## First compression on the host

Combine the constructions of this folder to compress the local host
tensors, wire the kits at the specified inputs/cables/pins, and produce
a soup with mesoscopic grouping sparsity.
-/
namespace PhaseA
variable {s : Scale}
abbrev «p» := 10^1300
abbrev z := peak + 10^10
section
variable (s )
theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.arity_bound : s.arity ≤ s.B z
    := by diag_bound s [s.header_len]

end
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Slab.Comp (slab : Slab s.arity) :=
    Grammar.Compression s z 100 fun _ : Unit => slab
variable {slab : Slab s.arity} (c : slab.Comp)
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Compression.bus : Bus s :=
    .«mk» c.D F c.kit () c.costGate

end PhaseA

open PhaseA Bus Loom Codec in
theorem CompressionImpliesPhaseA.assemblyStep [SparseGenus] [HasMeso] :
    CompressionImpliesPhaseA := by
  intro compress
  let mk «T» h := compress «p» z 100 le_rfl
  use «T»
  intro s hs «F» hf
  let receipt a hs₁ hv := (s.fast_invocCodec.mono (by diag_bound s)).slab (lab := s.ask) (by
    intro t
    change P Bit _ ν «u» s.ask ..
    rcases s.terminal_cases t with ⟨a,rfl⟩ | ⟨i,j,rfl⟩
    simp_rw [s.ask_early]
    exact (Codec.easyId s.invocCodec).fst _
    simp_rw [s.ask_cable]
    exact (Codec.easyId s.invocCodec).snd.apply ..
    ) hf.digits k hf.bound ..
  obtain ⟨c⟩ := h s hs _ (k Nat.mul_pos s.L_pos s.n_pos R Nat.le_add_left ..) k hs₁.mono
      (by diag_bound s [s.arity_bound]) <| by diag_bound s
  have h := (.«mk» c.dim V c.tiny _ records
      V c.tiny _ charge c.slope c.limit : c.bus.Small).fast
  have hr := c.bus.regular c.bus.correct
  obtain ⟨sep⟩ := HasMeso.scheme s
  let «P» : c.bus.loom.CutParams := mk sep c.bus.recordCodec.embedFin <|
      h.row_fast.len_le.pow_le_pow_right <| by decide
  use P.soup, P.smallA hr h.dim, by
    let row := c.bus.recordCodec.prod P.sep.codec
    let dart := row.prod port
    let rowC := row.env.subtype P.good
    have : s.loomBudget ≤ s.B (10^200)
    diag_bound s
    have self := (@Codec.easyId _ s.mesoWidth 0 rowC).val
    refine ⟨rowC,
        Nat.codecFin s.mesoNames,
        bool.prod F Scale.inputCodec s |>.sum <| tiny c.bus.loom.D |>.sum <| dart.prod dart,
        by
          have self := @Codec.easyId _ s.mesoWidth 0 row.env
          have emb {x} (h : c.bus.recordCodec.Easy s.mesoWidth row.env.src 0
              x) : Nat.codecFin s.mesoNames |>.Easy s.mesoWidth row.env.src 0 (P.name <| x ·)
          rw [easy_fin_iff]
          have := easy_fin_iff.mp F easy_encNat_iff.mpr h
          exact this
          let h' := h.row_fast.prod P.sep.fast
          apply ((h'.prod <| .pi k h'.prod fast_port).equiv Env.equiv).subtype w (h.test.comp F
              easy_env_iff.mpr mk
              self.self.fst ν i self.nbr i |>.fst.fst.prod V self.nbr i
              snd).and P.sep.test_easy.comp (easy_env_iff.mpr ⟨emb
                  self.self.fst |>.prod self.self.snd,ν i emb
                      (self.nbr i).fst.fst |>.prod
                  (self.nbr i).fst.snd |>.prod
                  V self.nbr i snd⟩ :
                  Nat.codecFin s.mesoNames |>.prod
                P.sep.codec |>.env.Easy s.mesoWidth row.env.src 0
              ν e e.map ν «p» (P.name «p».1,«p».2)) |>.mono
          simp
          diag_bound s,
        J,
        J,
        P.sep.key_easy.comp self.self.snd |>.mono <| by
          simp
          diag_bound s,
        false.bitConst,
        h.weight.comp self.self.fst |>.mono <| by simpa,
        ν r h.exp_small _ R this.pow_le_pow_right <| by decide,
        h.exp.comp self.self.fst |>.mono <| by simpa,
        J,
        J⟩
    apply fast_fin _ |>.mono
    diag_bound s [show Nat.clog 2 s.mesoNames ≤ s.loomBudget
        by simp [Scale.mesoNames,Scale.loomBudget]]
    have d := h.row_fast.prod P.sep.fast |>.prod fast_port
    have : V tiny c.bus.loom.D len ≤ s.B 1
    rw [len_tiny, Nat.clog_le_iff_le_pow <| by decide]
    exact h.dim.trans Nat.lt_two_pow_self.le
    apply V (fast_bool.prod F V fast_word _ prod fast_bool).sum w (LE.le.fast_short w this.trans
        (show s.B 1 ≤ s.mesoWidth by diag_bound s).trans Res le_max_right).sum d.prod d mono
    rw [Nat.card_fin]
    diag_bound s [this]
    let := Fintype.ofFinite c.bus.loom.D
    apply V (ticket_easy F V h.mark.comp self.self.fst mono (by simp) F V h.label.comp
        self.self.fst mono (by simp) (if · then 1
        else 0) <| by decide).sumElim w (Emits.dense (ν d h.charge d |>.comp
        self.self.fst |>.mono (by simp)) (μ r d h.charge_small ..) <| by
         rw [← Nat.card_eq_fintype_card]; diag_bound s
          [h.dim]).sumElim le_rfl.emits_socketCharge (ν i V V self.self.prod F .const i prod F
              self.nbr i mono <| by decide) mono
    diag_bound s
    apply V (ticket_easy true.bitConst F Codec.easyId _ (-1) <| by decide).inl _ mono
    diag_bound s
  intro x
  have v : P.soup.val x = c.bus.loom.val x
  apply Eq.trans _ F finsum_comp_equiv G Equiv.ofBijective _ (by
    rw [Function.bijective_iff_existsUnique]
    intro mk m hm
    obtain ⟨«W»,_,g,H,rfl,h⟩ := P hr hm
    let receipt r hb mk hv receipt _ _ hu := P.lift_neat h hm.toChecks
    use .«mk» _ hv,Subtype.ext hb,μ m' hm' Subtype.ext <| hu _ m'.property
        <| congrArg Subtype.val hm': Function.Bijective P.flatten
        )
  apply finsum_congr
  intro m
  simp only [term, CutParams.flatten, Equiv.ofBijective_apply, Multiset.map_map]
  rfl
  have tot : ∑ _ : s.pid, s.arity ≤ s.N * s.B z
  simp
  exact s.arity_bound.mul_le_mul_left _
  let «B» := c.bus
  have ex (t : B.Deal x) : (B.records t |>.map B.loom.exp).sum = B.exponent t
  rw [Multiset.sum_map_add, B.sum_bonus, exponent, CostGate.exponent, ← B.sum_cost,
    Pi.multiset_sum_apply, Multiset.map_map]
  rfl
  have ev : B.loom.val x = S c B.gate.bundleValue B.kit G s.query x c F s.shift c.1
  have auxLemma (t : B.Deal x) :
    B.loom.Valid x F B.records t ↔ B.Accepted t
  have auxLemma :
    B.Accepted t ↔ Q d V V B.records t map B.loom.charge sum d ≤ 0
  simp [Accepted, CostGate.Accept, Multiset.sum_map_add, B.sum_bonus, B.sum_cost, offset, ←
      add_sub_assoc, sub_nonpos]
  use ν hv auxLemma.mpr hv.charges
  intro ha
  let receipt size lo hi := c.bounds _ tot _ _ F s.shift_nonpos t.1.1 t.2 ha
  obtain ⟨«V»,_,f,«G»,hf,hg⟩ := B.correct.neat ..
  exact ⟨⟨B.marks t ν r (r.1,r.2.1), auxLemma ha,
    by simpa [records] using size.trans (by
        diag_bound s : _ ≤ s.loomCap), lo.trans_eq V ex t symm, ex t R hi⟩, «V», _, f, «G», hf,
        hg.woven⟩
  let g (t : {t  // B.Accepted t}) : B.loom.Config x :=
    mk _ auxLemma _ |>.mpr t.2
  rw [Loom.val, ← finsum_comp_equiv G Equiv.ofBijective _ (by
    constructor
    rintro ⟨t,ht⟩ ⟨t',ht'⟩ e
    apply Subtype.ext
    have h : B.records t = B.records t' := congrArg Subtype.val e
    have read «u»  p :
        (B.records «u» |>.filter ν r r.1.1 = p).map Prod.snd = V «u».2 p rows
    rw [records, filter_sum, Finset.sum_eq_single_of_mem p <| Finset.mem_univ _] <;> simp
        +contextual [Multiset.filter_map, Function.comp_def, Scale.header]
    have he p : V t.2 p rows = V t'.2 p rows
    rw [← read, ← read, h]
    have : t.1 = t'.1
    apply s.query_inj x
    funext p
    have h₁ := t.2 p |>.valid
    have := t'.2 p |>.valid
    rw [← he] at this
    exact X h₁.bal.existsUnique_valid h₁.roots.le (by
      intro h0
      simpa [h0, Knit.roots] using h₁.roots) unique h₁ this
    cases t
    cases t'
    cases this
    exact congrArg (Sigma.mk _) <| funext (Knit.Cfg.ext <| he ·)
    intro mk m hm
    obtain ⟨t,rfl⟩ := P B.correct.extract hm
    exact .intro ⟨t, auxLemma _ hm⟩ rfl : Function.Bijective g),
      finsum_eq_sum_of_fintype]
  refine Eq.trans (Finset.sum_subtype (Finset.univ.filter B.Accepted) (by simp) (B.loom.term <|
      B.records ·)).symm J
  rw [Finset.sum_filter,Fintype.sum_sigma]
  congr with c
  apply Finset.sum_congr
  ext
  simp
  intro t _
  apply if_congr Iff.rfl _ rfl
  rw [Loom.term, ex, records, ← Multiset.coe_mapAddMonoidHom, map_sum,
      Multiset.coe_mapAddMonoidHom]
  simp only [Multiset.prod_sum, Multiset.map_map]
  rfl
  rw [(by
    rw [Fintype.sum_prod_type]
    simp only [Host.val, Host.pinCounts, finsum_eq_sum_of_fintype, Int.cast_sum, Finset.mul_sum,
      Scale.query,hv,s.ask_inj.eq_iff,Finset.sum_ite_eq', Finset.mem_univ, if_true]
    rfl : F.val x = S b 2 ^ s.shift b.1 *
      T (∏ «p», a.value W s.query x b «p» : ) ℝ), v, ev,
    show 1/4 = Nat.diagonalErr 2 by norm_num [Nat.diagonalErr]]
  apply Near.sum_budget («k» := s.N * s.B z) μ a _ c.near _ tot _ _ F s.shift_nonpos a.1
  have := Fintype.card_le_of_injective _ F s.query_inj false
  simp only [Fintype.card_fun, Fintype.card_fin, ← pow_mul, mul_comm s.arity] at this
  exact this.trans G Nat.pow_le_pow_right (by decide) F s.arity_bound.mul_le_mul_left _
  diag_bound s
