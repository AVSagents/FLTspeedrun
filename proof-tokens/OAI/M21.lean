import OAI.M20
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bound
-- From OAI/NumberTheory/Transcendence/Tensor/Diagonal/GrammarReplace.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Factorization of configurations through windows

A `CutDeck` is a deck (two-layer grammar) where local labels have already set up
a good partition into small parts. We want to perform surgery on whole parts,
modifying the numerical layer. Here we give the structural setup:

* A **descriptor** of one part is just a multiset of at most `cap` records.
  We require that these records can be laid out in a window: connected;
  `OpenLift` for the later surgery; boundary recognizable from socket keys;
  common part name realized at a leader vertex. Make fixed, arbitrary layout
  choices.
* Every structural configuration expands uniquely as a multiset of
  descriptors (and these are distinct).
* One can study such a configuration using an **exhibit**, where the parts
  are indexed and we have a wiring of their boundaries. The graph assembled
  from the chosen windows is a genuine realization of the configuration.
  In particular we get both quantitative bounds and a factorization of
  its numerical value.

The partitioning certificates are not external global choices. Any putative
assembly of part descriptions, as long as the outer sockets balance and the root
count is right, will already correspond to a genuine configuration, and will
already be its partition. No multiplicity or consistency correction is needed.

We then formalize the replacement step. A `Catalog` gives a finite list
of alternative windows per descriptor. We show how to build a new deck
representing all assemblies of the alternatives. Each new configuration
is uniquely an old configuration with one choice per part.
-/
-- From OAI/NumberTheory/Transcendence/Tensor/Diagonal/GrammarReset.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Resetting a grammar

Introduce the quantitative invariants for a single grammar and the operation at
the start of each round. Most information is **demoted** to numerical state. We
retain only the "metadata" (structural parameters like temperature and additive
statistics like exponent) on the structural layer and add the local certificates
there. This keeps the structural layer extremely small: the *whole-part descriptions*
for surgery are then affordable.

The precise statement uses a `Kit.Refines` map from the new kit to the old one,
so this operation is exact. On the structural level we may have introduced
configurations with no numerical states, and for later surgery it's crucial to
certify *even those* as good panels with small cuts.

We also give initialization from a slab here.
-/
-- From OAI/NumberTheory/Transcendence/Tensor/Diagonal/GrammarExpand.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# The catalog for a compression round

Let the width parameter be `w`, and write `W = 2*w` for the patch width.

* Parts touching a terminal or having any positive temperature are left
  geometrically alone. They cool by one degree, with zero exponent increment.
* All others use the patch expansion. Deposit heat on the alternatives
  near either extreme of the exponent window. The logarithmic state
  count at temperature `h` stays within a bound linear in `(h+1)*w`.
* Introduce four new charges: volume before replacement, negative previous
  exponent coordinate, scaled low count, and new exponent. On accepted inputs
  of bounded volume the new gate then implements exactly the `Clip` filter.
* The volume accounting ensures shrinkage, to be applied when the high and
  low tails are sparse.

Here we set this up and check all the local bounds. Global (bundle) estimates
are handled separately.
-/
-- From OAI/NumberTheory/Transcendence/Tensor/Diagonal/GrammarStep.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# A round on a bundle

All slabs use the same public gate and parameters. We analyze the catalog
outputs jointly; the volume filter in the new gate ensures we come from
old accepted structural configurations within the volume bound. In going
forward we can restrict to those inputs because any nonzero contribution
comes from a lift, on which the old volume bound is assumed. Even at
zero input weight (e.g. empty numerical lift), the clipped evaluation
holds for the whole fiber.

This file is also where we pay for unions over all data and configurations.
Finally we give the schedule for iterating, verify all asymptotic
inequalities, and assemble the compressor.
-/
noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar
open Function Window Classical

/-- Deck decorated with a good partition. -/
structure CutDeck b D rate «cap» extends Deck b D where
  Id : Type
  name : «R» → Id
  part : «R» → Id
  peer : K → Id
  own r p : peer X sock r p fst = part r
  guarantee {«V» } [Finite «V»] {x f }
      (hv : toKnit.Valid x f.multisetTab) {«G» : Map «V»} : w G.Match sock.onPorts f →
          Injective (name ∘ f) ∧ Cut «G» (name ∘ f) (part ∘ f) rate «cap»
namespace CutDeck
variable {b D } {rate «cap» x }
    (L : CutDeck b D rate «cap»)
def outer (s : Socket L.K)  := L.peer s.1 ≠ L.peer s.2

theorem outer_iff {«V» } {«G» : Map «V»} {f } (hm : G.Match F L.sock.onPorts f)
    d : L.outer G L.sock.onPorts f d ↔ L.part F f d.1 ≠ L.part F f (G.flip d).1 := by
  simp only [outer, show (L.sock.onPorts ..).2 = (L.sock.onPorts ..).1 from congrArg Prod.fst V hm
      d symm,L.own]

/-- Layout of a part as a window. -/
structure Layout where
  «k» : ℕ
  «W» : Window b «k»
  row : W.V → L.R
  id : L.Id
  part v : L.part F row v = id
  leader : E v L.name F row v = id
  term v : W.terminal v = L.terminal F row v
  small : Nat.card W.V ≤ «cap»
  cross d : L.outer G L.sock.onPorts row d ↔ d ∈ Set.range W.stub
  inside : W.Inside F L.sock.onPorts row
  lift : W.G.OpenLift <| List.ofFn W.stub
  pos : (Q v W.terminal v = none) → OVal «k»

@[ext] structure Desc where
  rows : Multiset L.R
  spec : ∃ a : L.Layout, a.row.multisetTab = rows
variable {L}
namespace Desc
variable (d : L.Desc)
def layout  := d.spec.choose
abbrev «k» := d.layout.k
abbrev «W» : Window b d.k := d.layout.W
variable (v : d.W.V)
abbrev row := d.layout.row v
theorem tab_row : d.row.multisetTab = d.rows := d.spec.choose_spec

/-- Boundary sockets. -/
def edge s := L.sock.onPorts d.row F d.W.stub s
abbrev rule := L.rule <| d.row v
abbrev size := d.rows.card
abbrev terms := L.terms d.rows
abbrev mass q := L.mass q d.rows
abbrev cost := L.cost d.rows
theorem card : Nat.card d.W.V = d.size := by rw [size, ← d.tab_row, Function.card_tab]
def small := d.card ▸ d.layout.small
def size_pos := d.card ▸ Nat.card_pos

-- 32
theorem terms_zero : d.terms = 0 ↔ Q v d.W.terminal v = none := by
  simp [ Knit.terms, ← d.tab_row,  d.layout.term]
  constructor
  intro h v
  cases he : L.terminal (d.row v) <;> grind
  grind
end Desc

instance : Finite L.Desc := finite_card_list ((LeftInverse.injective (g := (↑·)) k
    by simp : Multiset.toList.Injective).comp (k k Desc.ext))
    (by simpa using @Desc.small _ _ _ _ L) |>.1

/-! ### Existence of decomposition -/

/-- Flatten a multiset of descriptors. -/
def _root_.Multiset.cutDeckFlat (p : Multiset L.Desc) := p.bind Desc.rows
/-! ### Presenting an assembly -/
section
variable {I : Type} (d : I → L.Desc)
abbrev _root_.Function.cutDeckArity i := d i |>.«k»
abbrev _root_.Function.cutDeckWindows i : Window b F d.cutDeckArity i := d i |>.«W»
abbrev _root_.Function.cutDeckPresent (v : Vert d.cutDeckWindows)  := d v.1 |>.row v.2

theorem tab_present [Finite I] : d.cutDeckPresent.multisetTab = d.multisetTab.cutDeckFlat := by
  rw [Multiset.tab_sigma, Multiset.cutDeckFlat, Multiset.bind, Multiset.map_tab,  funext (d
      · |>.tab_row)]
  rfl
abbrev _root_.Function.cutDeckStubs (s : d.cutDeckArity.Stubs) := d s.1 |>.edge s.2
def _root_.Function.cutDeckCross i p := d i |>.layout.cross p

theorem _root_.Function.glue_match {φ } (hinv : φ.Involutive) : Function.diagonalFits φ
    d.cutDeckStubs → X hinv.windowGlue _ φ Match F L.sock.onPorts
        d.cutDeckPresent := ν hφ match_glue_iff .. |>.mpr ⟨(d · |>.layout.inside), hφ⟩
variable [Finite I]

theorem _root_.Function.bal_flat : Bal L.sock d.multisetTab.cutDeckFlat ↔ InBal
    d.cutDeckStubs.multisetTab := by
  rw [← tab_present]
  constructor
  rw [Bal, sockets_tab]
  intro h
  exact h.inBal_boundary _ L.outer (k ne_comm) d.cutDeckCross
  intro h
  let receipt φ hinv hφ := inBal_tab _ h
  exact bal_tab.mpr mk _ d.glue_match hinv hφ

/-! ### Uniqueness of decomposition -/

variable (hv : L.Valid x d.multisetTab.cutDeckFlat)
include hv

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.Valid.id_injective :
    Injective (d · |>.layout.id) := by
  rw [← tab_present] at hv
  let mk «G» hm := hv.exists_match rfl
  have := L.guarantee hv hm |>.1
  intro i j he
  let mk «u» hu := d i |>.layout.leader
  let mk v hv := d j |>.layout.leader
  exact congrArg Sigma.fst (this <| hu.trans he R hv.symm : Sigma.mk i «u» = Sigma.mk j v)

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.Valid.desc_injective :
    d.Injective :=
  names _ _ h hv.id_injective d (by tauto)

end

/-! ### Exhibits -/

/-- A presentation by descriptors, together with wiring. -/
structure Exhibit (L : CutDeck b D rate «cap») (c : L.Cfg x) where
  I : Type
  [finite : Fintype I]
  d : I → L.Desc
  rows : d.multisetTab.cutDeckFlat = c.rows
  φ : _ → _
  inv : φ.Involutive
  fits : φ.diagonalFits d.cutDeckStubs
attribute [instance] Exhibit.finite

theorem exhibit [HasOpenLift] (c : L.Cfg x) : Nonempty <| L.Exhibit c := by
  obtain ⟨p,hp⟩ : E p Multiset.cutDeckFlat p = c.rows
  let mk m hv := c
  obtain ⟨«V»,_,f,rfl⟩ := m.exists_tab
  let pid v := L.part <| f v
  choose d hd using fun i : Set.range pid => (by
    let mk «G» hm := hv.exists_match rfl
    have hp := hv.sound rfl hm |>.2
    have cut := L.guarantee hv hm |>.2
    let p v := L.part F f v = i
    let H := G.induce p
    have  := cut.part i
    let g (v : Subtype p) := f v.1
    let «S» (d : Dart <| Subtype p) := ¬ p (G.flip (d.1,d.2)).1
    have fixed d hd : H.flip d = d := P G.induce_flip_of_neg hd
    let receipt «k» stub receipt inj range lift := HasOpenLift.order H this «S» fixed
    have sep v (ht : L.terminal F g v ≠ none) : p (G.flip (v,0)).1
    simpa  [hp.stub v.1 ht] using v.2
    let mk v hv := i.2
    refine .intro ⟨_, ⟨«k»,
        .«mk» _ inferInstance (by tauto) H this stub inj (ν s fixed _ G range _ mk _ rfl) _ (by
          intro «u» ht
          rw [P G.induce_flip_of_pos <| sep «u» ht]
          simp [hp.stub «u».1 ht]) names «u» ht h G range _ h G sep «u» ht,
        g,
        i,
        Subtype.property,
        J,
        k rfl,
        cut.small i,
        J,
        J,
        lift,
        J⟩, rfl⟩ rfl
    let receipt «w» hw hn := cut.leader v
    use mk «w» hw.trans hv, hn.trans hv
    intro mk ⟨«u», hu⟩ j
    refine L.outer_iff hm («u»,j) R Iff.trans J V range _ symm
    grind
    rintro _ hd
    exact P G.induce_flip_of_pos (not_not.mp ν h hd <| range _ |>.mpr h) ▸ hm _
    intro he
    by_contra hk
    have all «w»  := X hp.preconn v «w» induct hv <| by
      intro «u» j hu
      by_contra hc
      let mk s _ := range (.«mk» «u» hu,j) |>.mpr hc
      exact hk s.pos
    let receipt «w» hw _ := hp.each mk 0 L.pos
    cases hw.symm.trans <| he ⟨«w»,all «w»⟩: ∃ d : L.Desc,d.rows = Function.multisetTab fun v : {v
        // L.part
        F f v = i} => f v.1)
  use d.multisetTab
  change _ = f.multisetTab
  rw [Multiset.cutDeckFlat, Multiset.bind, Multiset.map_tab, funext hd, ← f.tab_reindex F
      (Equiv.sigmaCongrRight ν i Equiv.subtypeEquivRight k Subtype.ext_iff.symm).trans w
      Equiv.sigmaFiberEquiv Set.rangeFactorization pid,
    Multiset.tab_sigma _]
  rfl
  obtain ⟨I,_,d,rfl⟩ := p.exists_tab
  let receipt φ hinv hφ := inBal_tab _ <| d.bal_flat.mp <| hp.symm ▸ c.valid.bal
  exact .intro ⟨I,d,hp,φ,hinv,hφ⟩
namespace Exhibit
variable {c : L.Cfg x} («P» : L.Exhibit c)
def valid := P.rows.symm ▸ c.valid
def inj := P.valid.desc_injective P.d
def tab := tab_present _ |>.trans P.rows

theorem tab_unique {p } : p.cutDeckFlat = c.rows → p = P.d.multisetTab := by
  have auxLemma {p } (hv : L.Valid x p.cutDeckFlat) r :
    r ∈ p ↔ V Multiset.cutDeckFlat p filter (L.part · = r.layout.id) = r.rows
  obtain ⟨I,_,d,rfl⟩ := p.exists_tab
  have eq i :
    d.multisetTab.cutDeckFlat.filter (L.part · = (d i).layout.id) = V d i rows
  rw [← tab_present, Multiset.filter_tab, ← d i |>.tab_row]
  symm
  refine Multiset.tab_eq_iff.mpr mk G Equiv.ofBijective
      (ν v mk Res .«mk» d i |>.layout.part v) J k rfl
  constructor
  exact names v «w» h by simp_all
  intro mk ⟨j, v⟩ he
  have  := hv.id_injective d <| d j |>.layout.part v |>.symm.trans he
  subst j
  tauto
  simp
  constructor
  rintro ⟨i,rfl⟩
  exact eq i
  intro he
  let mk a ha := Multiset.card_pos_iff_exists_mem.mp r.size_pos
  rw [← he, Multiset.mem_filter, ← tab_present, Multiset.mem_tab] at ha
  obtain ⟨⟨⟨i,v⟩,rfl⟩,ha⟩ := ha
  use i, Desc.ext J
  rw [← eq i, d i |>.layout.part v |>.symm.trans ha, he]
  intro hp
  have  := hp.symm ▸ c.valid
  obtain ⟨I,_,d,rfl⟩ := p.exists_tab
  rw [Multiset.Nodup.ext w Multiset.nodup_tab.mpr this.desc_injective d F Multiset.nodup_tab.mpr
      P.inj]
  intro
  rw [auxLemma this, auxLemma P.valid, hp, P.rows]
abbrev disk : Map F Vert P.d.cutDeckWindows := P.inv.windowGlue _ P.φ
def realized := P.d.glue_match P.inv P.fits

def panel := ((funext ν v Desc.layout _ |>.term v.2 : Sigma.windowTerminals
  _ = L.terminal ∘ P.d.cutDeckPresent) ▸ c.valid.sound P.tab P.realized).2

theorem size : S i V P.d i size = c.rows.card := by
  simp [← P.rows, Multiset.cutDeckFlat, Multiset.card_bind, Multiset.map_tab, Multiset.sum_tab]

theorem parts : Fintype.card P.I ≤ c.rows.card := by
  rw [← P.size]
  simpa  using
    Finset.sum_le_sum (s := Finset.univ) μ i _ show 1 ≤ V P.d i size from V P.d i size_pos

-- 73
theorem terms : S i V P.d i terms = b := by
  trans L.terms c.rows
  rw [← P.rows, Multiset.cutDeckFlat]
  simp [Knit.terms, Multiset.map_bind, Multiset.count_bind, Multiset.sum_tab, Desc.terms]
  rw [Finset.sum_comm]
  have h := c.valid
  generalize c.rows = m at *
  obtain ⟨«V»,_,f,rfl⟩ := m.exists_tab
  obtain ⟨«G»,hm⟩ := h.exists_match rfl
  unfold Knit.terms
  suffices _ = ∑ _i : b.Fin, 1 by simpa
  congr with i
  rw [Multiset.count_tab, Nat.card_eq_one_iff_unique]
  obtain ⟨v,hv,hu⟩ := (h.sound rfl hm).2.each i
  use ⟨(by simp_all)⟩
  tauto

end Exhibit
def Desc.value (d : L.Desc)  := d.W.part d.rule

/-! ## The catalog and its expansion in a new deck

A catalog lists alternative windows per descriptor, suitably decorated
(new local rules, new temperature, pay a charge once per window). All
alternatives are allowed independently.

The key result is `Catalog.equiv`: the configurations of our new deck
project onto a subset of old configurations; the fiber over *every*
old configuration, given an exhibit, is just the product of the alternative
lists. The weight of each new configuration factors over the same wiring.
-/

/-- A single alternative. -/
structure Alt (d : L.Desc) where
  «W» : _
  subs : d.W.Subs «W»
  bit : W.V → Bool
  roots : V Function.multisetTab W.terminal count (some mk 0 L.pos) = L.roots d.rows
  exposes x :
    (Q v Q i W.terminal v = some i → bit v = x i) ↔ L.Exposes x d.rows
  heat : W.V → ℕ
  rule : W.V → LocalRule
  cheap v s : |V rule v wt s| ≤ 1
  e : ℤ
namespace Alt
variable {d : L.Desc} (a : Alt d)
def size := Nat.card a.W.V
def mass (q : ℕ) := Function.multisetTab (q ^ a.heat ·) |>.sum
def value  := a.W.part a.rule
end Alt

structure Catalog (L : CutDeck b D rate «cap») («E» : Type) where
  count : L.Desc → ℕ
  alt : Q d Fin F count d → Alt d
  charge : Q d Fin F count d → «E» → ℤ
namespace Catalog
variable {«E»} («C» : L.Catalog «E»)
abbrev «J» d := Fin <| C.count d
abbrev Tag := (d : L.Desc) × C.J d
variable (t : C.Tag)
abbrev win := C.alt t.1 t.2 |>.«W»
abbrev edge := t.1.edge
abbrev «R» := Vert C.win
variable (r : C.R)
def bit := C.alt .. |>.bit r.2
def terminal := C.win r.1 |>.terminal r.2
abbrev sock := Vert.zipperSock C.win C.edge
variable (p : Multiset C.Tag)

/-- Input expansion of a multiset of tags. -/
def before := Multiset.cutDeckFlat <| p.map Sigma.fst

/-- Output expansion. -/
def after := p.bind <| Zipper.rows C.win

/-- Repackaging map (inverse of `after` on balanced records). -/
abbrev pack := Multiset.zipperPack C.win

-- 106
theorem bal_after p : Bal C.sock F C.after p ↔ Bal L.sock F C.before p := by
  obtain ⟨I,_,f,rfl⟩ := p.exists_tab
  rw [after, before, Multiset.map_tab, Function.bal_flat, ← Zipper.tab_present]
  constructor
  rw [Bal, sockets_tab]
  intro h
  let p (s : Socket <| Zipper.Key C.win L.K) := s.1.isRight ∧ s.2.isRight
  have hstub i d : p W d.zipperSocket C.win C.edge _ ↔ d ∈ Set.range V C.win F f i stub
  simp [Dart.zipperSocket,p,Zipper.external]
  split <;> simp_all
  rw [← inBal_map F Zipper.external C.win (k rfl) <| by simp [Injective,Zipper.external],
      Multiset.map_tab, ← funext <| Zipper.sock_stub C.win C.edge f]
  exact h.inBal_boundary _ (s := Function.onPorts G Vert.zipperSock C.win C.edge _) p (k and_comm)
      hstub
  intro h
  obtain ⟨φ,hinv,hφ⟩ := inBal_tab _ h
  exact bal_tab.mpr mk _ hinv.matches_glue C.win C.edge f hφ

theorem roots_after p :
    (C.after p |>.map C.terminal).count (some mk 0 L.pos) = L.roots F C.before p := by
  simp only
      [after, Knit.roots, before, Multiset.cutDeckFlat, Multiset.bind_map, Multiset.map_bind,
          Multiset.count_bind]
  congr
  funext
  rw [Zipper.rows, Multiset.map_tab]
  exact C.alt .. |>.roots
-- 108
theorem pack_after p : C.pack F C.after p = p := by
  rw [@Multiset.ext _ (Classical.typeDecidableEq _)]
  intro t
  exact Zipper.count_pack C.win _ t R Zipper.count_flat C.win p _

theorem sound {«V»} [Finite «V»] (hne: Nonempty «V») («G»: Map «V») (g: «V» →
    C.R): F G.Match G Function.onPorts C.sock g → (Function.multisetTab g |>.map C.terminal).count
    (some mk 0 L.pos) ≤ 1 →
    Injective G Function.onPorts C.sock g ∧ G.Panel (C.terminal ∘ g) :=
  by
  intro hm hr
  have := bal_tab.mpr mk _ hm
  let mk p hp : E p C.after p = Function.multisetTab g := mk _ P Zipper.flat_pack this
  simp only [← hp,C.bal_after,C.roots_after] at this hr
  obtain ⟨I,_,f,rfl⟩ := p.exists_tab
  let d i := f i |>.1
  rw [after, ← Zipper.tab_present] at hp
  rw [before, Multiset.map_tab] at this hr
  let receipt x hv _ := Bal.existsUnique_valid this hr <| by
    let mk e _ := Multiset.tab_eq_iff.mp hp
    rw [← tab_present, ← Multiset.card_pos, Function.card_tab, Nat.card_pos_iff]
    exact mk ⟨⟨(e.symm hne.some).1, Classical.arbitrary _⟩⟩ inferInstance
  let receipt φ hinv hφ := inBal_tab _ <| d.bal_flat this
  let «P» : L.Exhibit mk _ hv := .«mk» I d rfl φ hinv hφ
  apply Map.Match.transfer (Involutive.matches_glue C.win C.edge f hinv hφ) hm hp
  have hf : Injective f := P.inj.of_comp (f := Sigma.fst)
  have hs : Injective G Sigma.zipperStubs C.edge f := hv.sock_inj P.tab |>.comp <|
      embedStub_injective _
  let := Function.onPorts G Vert.zipperSock C.win C.edge <| Zipper.present C.win f
  have internal i d
      hd e
      (he : this e = this W Dart.windowInc _ i d) : e = Dart.windowInc ..
  let mk h₁ h₂ := d.socket_unique C.win C.edge _ hd _ _ he
  exact Prod.ext (by grind) h₂
  refine Map.stub_cases _ J <| fun i d h e he => internal i d h e he.symm
  intro
  refine Map.stub_cases _ J (by tauto)
  intro y he
  simp [Zipper.sock_stub,Zipper.external] at he
  rw [hs G Prod.ext he.1 he.2]
  let «W» := cutDeckWindows d
  let W' i := C.win F f i
  have h i := (C.alt _ V f i snd).subs
  have hp := P.panel
  have each t : ∃! v, Sigma.windowTerminals W' v = some t
  obtain ⟨⟨i,v⟩,hv,hu⟩ := hp.each t
  obtain ⟨«w»,hw⟩ := h i |>.exists_iff t |>.mpr mk v hv
  use .«mk» i «w», hw
  rintro ⟨j,y⟩ hy
  let mk x hx := V h j exists_iff t mk y hy
  cases congrArg Sigma.fst <| hu ⟨j,x⟩ hx
  congr
  apply h i |>.unique _ y «w» hy hw
  intro a b ha hb
  simpa using hu ⟨i,a⟩ ha R X hu ⟨i,b⟩ hb symm
  use V P P P Map.join_preconn_iff (W' · |>.conn) mpr G P P P Map.join_preconn_iff («W»
      · |>.conn) hp.preconn, each, fun ⟨i,v⟩ hv => by
    apply hinv.flip_other W' φ i _ G V W' i sep v hv |>.trans
    rw [W' i |>.term_fixed v hv]
  intro r hr «u» hu
  let x t := «u» (r t,0)
  let mk hlocal hwire := hinv.windowFlow_iff W' φ r each hr _ _ mk hu rfl
  choose v hadm hstub harea using ν i (h i).pull <| hlocal i
  let u' (d : Dart <| Σ i, V «W» i «V») := v d.1.1 (d.1.2,d.2)
  have same s : u' Res Sigma.windowEmbedStub = «u» G Sigma.windowEmbedStub W' s := hstub ..
  let mk hu' hx := hinv.windowFlow_iff «W» φ hp.root hp.each hp.terminal_root u' x |>.mpr mk
      hadm by simpa only [same]
  trans u'.totalArea
  let : Fintype.Each («W» · |>.«V») := k Fintype.ofFinite _
  let : Fintype.Each (W' · |>.«V») := k Fintype.ofFinite _
  simp only [Map.totalArea_eq, Fintype.sum_sigma] at harea ⊢
  exact rfl.sum_congr μ i _ harea i |>.symm
  simp only [hp.disk u' hu',List.map_ofFn, Function.comp_def,hx]
  rfl

open Classical in
/-- The expanded deck. A record is a vertex of a tagged window. -/
def output : Deck b «E» where
  «R» := C.R
  terminal := C.terminal
  bit := C.bit
  K := Zipper.Key ..
  sock := C.sock
  pos := L.pos
  sound := C.sound
  charge r := if r.2 = Classical.ofNonempty then C.charge r.1.1 r.1.2 else 0
  heat r := C.alt .. |>.heat r.2
  rule r := C.alt .. |>.rule r.2
  cheap r := C.alt .. |>.cheap r.2

theorem valid_after p :
    C.output.Valid x F C.after p ↔ L.Valid x F C.before p := by
  have : C.output.Exposes x F C.after p ↔ L.Exposes x F C.before p
  erw [before, Multiset.cutDeckFlat, Multiset.bind_map, Knit.exposes_bind, Knit.exposes_bind]
  refine forall_congr' ν t forall_congr' k J
  erw [Knit.exposes_tab]
  exact C.alt .. |>.exposes _
  use ν h ⟨C.bal_after p h.1, C.roots_after p |>.symm.trans h.2, this.mp h.3⟩, ν h ⟨C.bal_after p
      |>.mpr h.1, C.roots_after p R h.2, this.mpr h.3⟩

/-- Send a new configuration to the old. -/
def back («u» : C.output.Cfg x) : L.Cfg x :=
  mk _ C.valid_after _ <| P Zipper.flat_pack u.valid.bal ▸ u.valid
variable {c : L.Cfg x} («P» : L.Exhibit c)
abbrev Choices := (i : P.I) → C.J <| P.d i
abbrev tag : C.Choices «P» → P.I → C.Tag := μ j i mk _ j i
abbrev tags j := Function.multisetTab <| C.tag «P» j

/-- Expand an exhibit with a tuple of choices. -/
def expand : C.Choices «P» → C.output.Cfg x := by
  intro j
  use C.after <| C.tags «P» j
  rw [C.valid_after]
  simp [before, P.rows]
  exact c.valid

theorem surj «u» : C.back «u» = c → E j C.expand «P» j = «u» := by
  intro h
  let receipt g hj hg := Eq.exists_tab_of_map_eq <| P.tab_unique <| congrArg Knit.Cfg.rows h
  obtain ⟨j,rfl⟩ : ∃ j : Q i C.J F P.d i, g = (⟨_, j ·⟩) := funext hg ▸ .intro _ rfl
  use j, Knit.Cfg.ext w X congrArg C.after hj trans P Zipper.flat_pack u.valid.bal

/-- No overcount, no undercount. -/
def equiv : C.Choices «P» ≃ {«u» // C.back «u» = c} := by
  refine Equiv.ofBijective (ν j mk _ by
    apply Knit.Cfg.ext
    change C.before w C.pack C.after _ = _
    rw [C.pack_after]
    simp [before, P.rows]) mk J ν «u» C.surj «P» «u».1 «u».2 |>.imp k Subtype.ext
  intro j «k» h
  exact funext ν i eq_of_heq (Sigma.mk.inj <| P.inj.tab_ext (p := Sigma.fst) (k rfl) (k
      rfl) (by
    rw [← C.pack_after Res C.tags, ← C.pack_after <| C.tags «P» «k»]
    exact congrArg (C.pack ·.val.rows) h : C.tags .. = C.tags ..) i).2

/-! ### Accounting identities -/

variable {c : L.Cfg x} («P» : L.Exhibit c)

end Catalog
end CutDeck
section
variable {b D rate K «w» «Z» n}

/-- Per-kit invariant.

In particular, a record with temperature `h` is allowed width `(h+1)*w` in bits. -/
structure Well (U : Kit ..) (K «w» «Z» n : ℕ)  where
  size {x : Fin b → Bool} (c : U.Cfg x) : c.rows.card ≤ n
  heat r : U.heat r ≤ K
  charge r (d : D) : |U.charge r d| ≤ «Z»
  records h : Nat.card {r // U.heat r ≤ h} ≤ eK  M u h «w»

/-- Conditions needed for a round of surgery.

The basic width for clean records, `2*w`, will be the width used in the patch rule.
For liminal alternatives (high or low exponent), new temperatures will be large
upon replacement and we will spend several rounds cooling these back to zero
before applying any more replacements there. -/
structure Ready (L : CutDeck b D rate K) («w» «Z» n : ℕ)  where
  size {x } (c : L.Cfg x) : c.rows.card ≤ n
  heat r : L.heat r ≤ K
  charge r d : |L.charge r d| ≤ «Z»
  vocabulary : B F Nat.card L.R 2^K ≤ eK «w»
  small r : L.rule r |>.Small <| u K*M 2 «w»
  clean r (h : L.heat r = 0) : L.rule r |>.Small <| 2*«w»
  states r : Nat.card V L.rule r state ≤ eK  M u F L.heat r «w»

/-- Label cost ceiling for planning the reset. Here `n` controls both panel size
and number of terminals; `e` is a separator label exponent and `d` is the
number of charge dimensions. -/
def _root_.Nat.grammarOverhead K e n «Z» d  :=
  let := u n * M 2 (u K * u M 2 «Z»^d) * (B B n n  2^1000 * B n 2^e)
  (this * M this 4^4 + 2)^K
section
variable [NeZero b] {U : Kit b D}

structure Reset (U : Kit b D) rate K «w» «Z» n where
  well : Well U K «w» «Z» n
  cert : PanelCert n b
  sep : SepScheme n rate K
  send : U.R → Port → Socket ℕ
  same : SameMatches U.sock send
  max_send r p :
    max X send r p fst X send r p snd < eK  M u K M 2 «w»
  max_clean r (h : U.heat r = 0) p :
    max X send r p fst X send r p snd < eK  M 2 «w»
namespace Reset
variable (p : Reset U rate K «w» «Z» n)

/-- Structural data retained from the record. -/
abbrev _root_.Nat.resetProfile b (D : Type) (K «Z» : ℕ) :=
  Option F Fin b × Bool × Fin u K × (D → Finset.Icc (- T «Z» ℤ) «Z»)

def profile (r : U.R) : b.resetProfile D K «Z» :=
  (U.terminal r, U.bit r, mk _ Nat.lt_succ_of_le <| p.well.heat r, ν d mk _ Finset.mem_Icc.mpr
      <| abs_le.mp <| p.well.charge r d)
abbrev Label := b.resetProfile D K «Z» × p.cert.alphabet × p.sep.alphabet

def test (e : Env p.Label)  :=
  p.cert.test (e.map ν l (l.1.1,l.2.1)) ∧
  p.sep.test (e.map ν l (p.cert.name l.2.1,l.2.2))
abbrev Tile := {e // p.test e}
variable (r : p.Tile)
abbrev data := r.1.self.1
def terminal r := p.data r |>.1
def name := p.cert.name r.1.self.2.1
def part := p.sep.key r.1.self.2.2
abbrev sock := r.1.sock

def rule  : LocalRule where
  state := {s  // p.profile s = p.data r}
  msg s := p.send s.1
  wt s := U.wt s.1
variable {«V»}
variable {«G» : Map «V»} {f } (hm : G.Match F p.sock.onPorts f)

def realize v :=
  Map.match_env (e := (f · |>.1)) hm v
def pass v := p.realize hm v ▸ (f v).2
variable [Finite «V»]

theorem sound (hne : Nonempty «V») {«G» } {f : «V» → p.Tile} : G.Match G Function.onPorts p.sock f
    → (Function.multisetTab f |>.map
        p.terminal).count F some 0
        ≤ 1 → (Injective G Function.onPorts p.sock f ∧ G.Panel (p.terminal ∘ f)) ∧
    Injective (p.name ∘ f) ∧ Cut «G» (p.name ∘ f) (p.part ∘ f) rate K ∧
    Nat.card «V» ≤ n := by
  intro hm hr
  let := p.terminal ∘ f
  let c v := (f v).1.self.2.1
  have hc v  := p.pass hm v |>.1
  let mk v hv := p.cert.rooted «G» this c hc <| Classical.choice hne
  rw [Multiset.map_tab, Multiset.count_tab, Finite.card_le_one_iff_subsingleton] at hr
  let receipt hp hi hs := p.cert.sound «G» this
    ⟨v,hv,μ «u» hu congrArg Subtype.val <| hr.1 ⟨«u»,hu⟩ mk v hv⟩ c hc
  use mk J hp, hi, p.sep.cut «G» _ hi _ (p.pass hm · |>.2)
  intro d e h
  have := congrArg Prod.fst h
  exact Prod.ext (hi <| congrArg (p.cert.name ·.1.2.1) this) <| Prod.mk.inj this |>.2

variable [Finite D]

def deck : CutDeck b D rate K where
  «R» := p.Tile
  terminal := p.terminal
  bit r := p.data r|>.2.1
  K := Dart p.Label
  sock := p.sock
  pos := U.pos
  sound hne _ _ hm hr := p.sound hne hm hr
  charge r d := (p.data r).2.2.2 d
  heat r := (p.data r).2.2.1
  rule := p.rule
  cheap _ s := U.cheap s.1
  Id := n.Fin
  name := p.name
  part := p.part
  peer «k» := p.sep.key «k».1.2.2
  own _ _ := rfl
  guarantee := by
    intro _ _ _ _ hv _ hm
    obtain ⟨-,hi,hc,-⟩ := p.sound F hv.nonempty rfl hm hv.roots.le
    tauto

def proj : p.deck.full.toKnit.Proj U.toKnit where
  forget r := r.2.1
  terminal r := congrArg Prod.fst r.2.2
  bit r := congrArg (·.2.1) r.2.2
  charge r := congrArg (μ a d a.2.2.2 d |>.1) r.2.2
  heat r := congrArg (·.2.2.1.val) r.2.2
  compatible h := p.same.mpr (Socket.pair_swap.mp h).2

-- 164
def refines : p.deck.full.Refines U where
  toProj := p.proj
  wt _ := rfl
  bijective x := by
    rw [Function.bijective_iff_existsUnique]
    intro «u»
    let mk «V» receipt _ f hf := u.rows.exists_tab
    let mk «G» hm := u.valid.exists_match hf
    let mk e _ := p.proj.equiv_fiber «u» hf hm
    have hv := hf.symm ▸ u.valid
    have := p.well.size mk _ hv
    simp [← Nat.card_eq_fintype_card] at this
    let receipt t ⟨ha, ht⟩ hu := (by
      have hp := (hv.sound rfl hm).2
      let a := p.profile ∘ f
      let t v := a v |>.1
      obtain ⟨c,hc,uc⟩ := p.cert.valid «G» t this hp
      obtain ⟨s,hcert,us⟩ := p.sep.valid «G» _ (p.cert.sound «G» t F hp.each 0 c hc).2.1
      let l v  := (a v,c v,s v)
      use ν v receipt G G.env l v F hc v hcert v, ⟨k rfl, Map.match_env.mpr k rfl⟩
      rintro f ⟨ha,hm⟩
      have  := uc _ ν v by
        unfold t a
        rw [funext ha]
        exact p.pass hm v |>.1
      exact funext ν v Subtype.ext <| p.realize hm v R by
       rw [(funext ν v Prod.ext V ha v symm G Prod.ext F this.congrFun v W us _ (ν v by
        rw [← this]
        exact p.pass hm v |>.2) v : _ = l)] : ∃! g, (Q v (p.profile ∘ f) v = p.data F g v) ∧
            G.Match F p.sock.onPorts g)
    let g := (⟨_, _, ha ·⟩ : (v : «V») → p.deck.full.R)
    have hg : G.Match F p.deck.full.sock.onPorts g :=

      ν d Socket.pair_swap.mpr mk F ht d (p.same <| hm d)
    use e ⟨g,k rfl,hg⟩, e _ |>.2
    intro y hy
    let mk g' hg' := e.surjective mk y hy
    refine congrArg Subtype.val <| hg'.symm.trans <| congrArg e <| Subtype.ext J
    obtain ⟨g,hf,hg⟩ := g'
    have  := hu (g · |>.1) ⟨
      by
        intro v
        rw [comp_apply, ← hf]; exact g v|>.2.2,
      ν d Socket.pair_swap.mp F hg d |>.1⟩
    subst t
    funext v
    exact congrArg F Sigma.mk _ w Subtype.ext hf v
theorem deck_heat r : p.deck.heat r ≤ K := Nat.le_of_lt_succ (p.data r).2.2.1.isLt

theorem states r : Nat.card V p.deck.rule r state ≤ eK  M u F p.deck.heat r «w» := by
  apply le_trans _ <| p.well.records _
  apply Nat.card_le_card_of_injective ν s mk s.1 p.proj.heat ⟨r,s⟩ |>.le
  exact names _ _ h Subtype.ext (Subtype.mk.inj h)

-- 167
theorem ready {e } (hb : b ≤ n) (hsep : Nat.card p.sep.alphabet ≤ B n 2^e)
    (hc : K.grammarOverhead e n «Z» F Nat.card D ≤ eK «w») : Ready p.deck «w» «Z» n where
  size := by
    intro x mk m hv
    obtain ⟨«V»,_,f,rfl⟩ := m.exists_tab
    let mk «G» hm := hv.exists_match rfl
    simpa  using (p.sound F hv.nonempty rfl hm hv.roots.le).2.2.2
  heat := p.deck_heat
  charge r d := abs_le.mpr <| Finset.mem_Icc.mp ((p.data r).2.2.2 d).2
  vocabulary := (by
    let :=
      u n * M 2 (u K * u M 2 «Z»^Nat.card D) *
        (B B n n  2^1000 * B n 2^e)
    have : Nat.card p.Label ≤ this
    unfold Label  this
    simp only [Nat.card_prod, show Nat.card F Option b.Fin = u b by simp,
      Nat.card_fin, Nat.card_fun, (by
    grind [Nat.card_eq_fintype_card,Fintype.card_coe,Int.card_Icc]: Nat.card G Finset.Icc
        (- T «Z» ℤ) «Z» = u M 2 «Z»),
      show Nat.card Bool = 2 by simp]
    gcongr
    apply p.cert.card.trans
    gcongr
    change _ ≤ _^K
    have : Nat.card p.deck.R ≤ Nat.card _ :=
      Subtype.val_injective.card_le_card_of_injective _
    rw [Nat.card_congr Env.equiv, Nat.card_prod, Nat.card_fun, Nat.card_prod p.Label Port,
        Nat.card_fin] at this
    gcongr
    apply this.trans
    gcongr : B F Nat.card p.deck.R 2^K ≤ Nat.grammarOverhead ..) R hc
  states := p.states
  small this := ⟨p.states this R by
        have := p.deck_heat this
        apply Nat.pow_le_pow_right _ <| Nat.mul_le_mul (by omega) <| by omega
        decide,
    μ s i le_max_left .. R p.max_send ..,
    μ s i le_max_right .. R p.max_send ..,
    p.deck.cheap this⟩
  clean this h := ⟨p.states this |>.trans <| h ▸ Nat.pow_le_pow_right (by decide) (by omega),
    μ s i le_max_left .. R p.max_clean s.1 F V p.proj.heat ⟨this,s⟩ trans h i,
    μ s i le_max_right .. R p.max_clean s.1 F V p.proj.heat ⟨this,s⟩ trans h i,
    p.deck.cheap this⟩
end Reset
end

/-! ## Initialization -/

/-- A sigma counting helper (e.g., full record count). -/
theorem _root_.LE.le.card_semidirect {«X» : Type} [Finite «X»] {Y : «X» → Type} [Finite.Each Y]
    {m n } : Nat.card «X» ≤ m → (Q i Nat.card F Y i ≤ n) → Nat.card F Sigma Y ≤ m * n := by
  intro hm hn
  let := Fintype.ofFinite «X»
  rw [Nat.card_sigma]
  apply le_trans <| Finset.sum_le_sum μ i _ hn i
  simpa using hm.mul_le_mul_right n
namespace Init
variable («S» : Slab b)
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Slab.initSocket : S.V → Port → Socket F
    Dart S.V := μ v i ((v, i), S.G.flip (v, i))

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Slab.socket_match : S.G.Match F
    «S».initSocket.onPorts id := by
  intro
  simp [Slab.initSocket]

theorem canonical r {m } : m ≠ 0 → Bal F Slab.initSocket «S» m → (m.map S.terminal).count F some r
    ≤ 1 → m
    = Function.multisetTab id :=
  by
  intro hne hm hr
  classical
  have uniform := μ «u» v by
    have inj {x i } y j (e : Slab.initSocket .. = Slab.initSocket «S» ..) : y = x ∧ j = i :=
      Prod.mk.inj <| congrArg Prod.fst e
    exact S.panel.preconn «u» v |>.const (m.count ·) ν d hm.count_eq inj inj <| Slab.socket_match ..
  let mk «w» hw := Multiset.exists_mem_of_ne_zero hne
  let receipt v hv _ := S.panel.each r
  ext
  simp [le_antisymm
    (le_trans (uniform ..).le <| by
    rw [Multiset.count_map] at hr
    simpa [hv] using le_trans G Multiset.count_le_card v _ hr)
    <| le_trans F Multiset.count_pos.mpr hw (uniform ..).le, Multiset.count_tab]
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Slab.initR := (v : S.V) × V S.rule v
    state
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Slab.initSock (r : «S».initR) i :=
    Socket.pair G «S».initSocket r.1 i G V S.rule r.1 msg r.2 i
variable {«V»}

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Slab.canonical_of [Finite «V»] (hne :
    Nonempty «V») r {«G» : Map «V»} {f } : G.Match F «S».initSock.onPorts f → (f.multisetTab.map ν
        r S.terminal r.1).count F some r ≤ 1 → V Function.multisetTab f map Sigma.fst =
        id.multisetTab := by
  intro hm hr
  simp
  apply canonical
  simpa [← Multiset.card_eq_zero] using Nat.card_pos.ne'
  exact bal_tab.mpr mk «G» ν d Socket.pair_swap.mp F hm d
  simpa using hr
variable (hb ) {n «u» : ℕ} (hs : S.Small n «u»)

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Slab.initKit : Kit b Unit where
  «R» := «S».initR
  terminal r := S.terminal r.1
  bit r := S.bit r.1 r.2
  K := Dart S.V × ℕ
  sock := «S».initSock
  pos := hb
  sound hne _ f hm hr := by
    have := «S».canonical_of hne _ hm hr
    simp at this
    let mk hi hp := «S».socket_match.transfer (ν d Socket.pair_swap.mp F hm d |>.1) this.symm
        (k k congrArg Prod.fst) S.panel
    constructor
    exact names _ _ e hi <| congrArg (ν p (p.1.1,p.2.1)) e
    assumption
  charge _ := 0
  heat _ := 0
  wt r := S.rule r.1 |>.wt r.2
  cheap r := hs.small r.1 |>.wt r.2
variable {x } (c : X «S».initKit hb hs Cfg x)

theorem rows_map :
    c.rows.map Sigma.fst = id.multisetTab := by
  let mk m hv := c
  obtain ⟨«V»,_,f,rfl⟩ := m.exists_tab
  let mk «G» hm := hv.exists_match rfl
  exact «S».canonical_of F hv.nonempty rfl _ hm hv.roots.le
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Slab.Assignment := (v : S.V) → S.rule
    v |>.state
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Slab.initTile : «S».Assignment → S.V →
    «S».initR := μ a v mk v a v

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Slab.initGood (x : b.Fin → Bool) (a :
    «S».Assignment)  :=
  S.G.Match F S.rule.messages a ∧
    Q v Q i S.terminal v = some i → S.bit v F a v = x i

theorem value x :
    S.value x = ∑ c : (Slab.initKit ..).Cfg x, X «S».initKit hb hs weight c.rows := by
  have auxLemma x a :
    Slab.initGood .. ↔ (Slab.initKit ..).Valid x w Function.multisetTab «S».initTile a
  constructor
  rintro ⟨hm,hx⟩
  refine ⟨bal_tab.mpr ⟨S.G,(Socket.pair_swap.mpr ⟨Slab.socket_match ..,hm ·⟩)⟩,
    J, Knit.exposes_tab.mpr hx⟩
  exact S.panel.roots_eq_of_panel
  intro hv
  obtain ⟨«G»,hm⟩ := hv.exists_match rfl
  have : G.Match <| Function.onPorts _ id := ν d Socket.pair_swap.mp F hm d |>.1
  obtain rfl := this.unique «S».socket_match (k k congrArg Prod.fst)
  use ν d Socket.pair_swap.mp F hm d |>.2, Knit.exposes_tab.mp hv.exposes
  classical
  let := Fintype.ofFinite S.V
  let := Fintype.ofFinite «S».Assignment
  rw [Slab.value, finsum_eq_sum_of_fintype]
  trans S a if «S».initGood x a then ∏ᶠ v, V S.rule v wt F a v else 0
  congr!
  rw [← Finset.sum_filter, Finset.sum_subtype (p := «S».initGood x) _ <| by simp]
  let f (a : {a // «S».initGood x a}) : Slab.initKit .. |>.Cfg x := mk _ Res auxLemma a.2
  apply Fintype.sum_equiv <| Equiv.ofBijective f <| by
    constructor
    intro a c h
    exact Subtype.ext F funext ν v eq_of_heq <| Sigma.mk.inj <| injective_id.tab_ext (p :=
        Sigma.fst) (k rfl) (k rfl) G congrArg Knit.Cfg.rows h v
    intro c
    obtain ⟨g,hg,h⟩ := Eq.exists_tab_of_map_eq Res rows_map
    obtain ⟨a,rfl⟩ : ∃ a : Q i V S.rule F id i state, g = (⟨_, a ·⟩) := funext h ▸ .intro _ rfl
    use mk a auxLemma .. |>.mpr <| hg.symm ▸ c.valid, Knit.Cfg.ext hg
  intro
  erw [Kit.weight, Multiset.map_tab, finprod_eq_prod_of_fintype]
  rfl

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Slab.initSize : c.rows.card ≤ n := by
  erw [← Multiset.card_map Sigma.fst, rows_map .., Function.card_tab]
  exact hs.size

theorem _root_.LE.le.initWell (h : n * eK «u» ≤ eK «w») : Well G «S».initKit hb hs K «w» «Z» n where
  size := «S».initSize hb hs
  heat _ := Nat.zero_le _
  charge _ _ := by tauto
  records t := by
    exact Subtype.val_injective.card_le_card_of_injective _ R hs.size.card_semidirect (hs.small
        · |>.card) R h R Nat.pow_le_pow_right (by decide) (by grind)
def gate : CostGate Unit := receipt G Function.const _ 1 G Function.const _ 0 ()
end Init

/-! ## Accounting across bundles -/

variable {I : Type} [Fintype I] {b : I → ℕ} {x : Q i Fin F b i → Bool}
variable {L : Q i Knit _ D}

def _root_.Nat.grammarVolume q  (c : Q i L i |>.Cfg <| x i)  :=
  S i V L i mass q V c i rows
def bill (c : Q i L i |>.Cfg <| x i)  := S i V L i cost V c i rows

-- 200
theorem _root_.LT.lt.size_le_volume {q } (hq : OVal q) (c : Q i L i |>.Cfg <| x i) :
    S i (c i).rows.card ≤ q.grammarVolume c := by
  apply Finset.sum_le_sum
  intro i _
  unfold Knit.mass
  generalize (c i).rows = m
  induction m using Multiset.induction_on
  simp
  grind [Multiset.card_cons, Multiset.map_cons, Multiset.sum_cons]
variable {U L : Q i Knit F b i D} (p : Q i V U i Proj F L i)

-- 202
theorem volume_proj q («u» : Q i U i |>.Cfg <| x i) :
    q.grammarVolume (ν i p i |>.cfg <| «u» i) = Nat.grammarVolume q «u» :=
        by simp [Nat.grammarVolume,Knit.mass,ν i (p i).heat]

theorem bill_proj («u» : Q i U i |>.Cfg <| x i) :
    bill (ν i p i |>.cfg <| «u» i) = bill «u» := by simp [bill]

/-- Resource accounting invariant on a bundle. The condition `P`
can impose a lower bound on the exponent. -/
def Budgeted (U : Q i Kit F b i D) («G» : CostGate D) (x : Q i _) j q N
    («P» : _ → Prop)  :=
  ∀ c : Q i U i |>.Cfg <| x i, G.Accept j F bill c →
    Nat.grammarVolume q c ≤ N ∧ «P» G G.exponent j F bill c
variable {«G» : CostGate D} {j q N «P»}

namespace Init
variable {«u»} («S» : Slab.Each b) (hb : Q i OVal b i)
    (hs : Q i V «S» i Small n «u»)

end Init

theorem Well.tiny {b } {U : Kit b D} (h : Well U K «w» «Z» n)
    {width height } (hr : u K*«w» ≤ width) (hz : «Z» ≤ eK height) :
    Tiny U width height where
  records := (le_trans (Nat.card_le_card_of_injective (ν r mk r h.heat r) k k congrArg Subtype.val)
      <| h.records K) |>.trans <| hr.pow_le_pow_right <| by decide
  charge r d := h.charge .. |>.trans <| by linarith
end
open CutDeck
section

/-- Fixed parameters across all rounds. `K` is both part cap
and maximal temperature. `a` is the targeted volume shrink factor.
`M` comes from the patch rule. -/
structure Params where
  a : ℕ
  K : ℕ
  «M» : ℕ
  apos : OVal a
  kpos : OVal K

/-- Patch width. -/
def _root_.Nat.patchBits «w» := 2*«w»
namespace Params
variable (p : Params)

/-- Cut parameter. -/
def rate := 12*p.a

/-- Volume contribution of a record will be `q` to the power of its temperature. -/
def q := 4*p.a*p.K

/-- Damage allowance for a high or low alternative. -/
def damage := 48*p.a*p.K * p.q^p.K

/-- Density denominator for each exceptional tail. -/
def «B» := 2*p.damage

/-- Wide state-count and message budget multiplier. -/
def «F» := 1000*u p.K

/-- Factor cost multiplier including slack for unions over configurations
and boundary data. -/
def «C» := p.F*M 12 p.K + p.F + 4

/-- Low patch window. -/
def L := max M M 8 p.B  B p.C 2 u M 2 p.M

/-- High patch window. -/
def H := 2*p.B*p.L

/-- Common wide bit bound. -/
def bits «w» := p.F * Nat.patchBits «w»
theorem qpos : OVal p.q := Nat.mul_pos G Nat.mul_pos (by decide) p.apos p.kpos

theorem bpos : OVal p.B :=
  Nat.mul_pos (by decide) <| Nat.mul_pos
    G Nat.mul_pos G Nat.mul_pos (by decide) p.apos p.kpos
    <| Nat.pow_pos p.qpos
theorem rate_pos : OVal p.rate := Nat.mul_pos (by decide) p.apos
theorem ML : 2*p.M < p.L := Nat.lt_of_succ_le Res le_max_right
def lpos := Nat.zero_le _ R p.ML
theorem LH : p.L ≤ p.H := Nat.le_mul_of_pos_left _ <| Nat.mul_pos (by decide) p.bpos
variable («w» ) (e : ℤ)

def low :=
  if 2*e ≤ -p.L * Nat.patchBits «w» then 1 else 0

def high :=
  if 2*p.B*p.L*Nat.patchBits «w» ≤ e then 1 else 0
end Params

/-! ## Gate extension -/

variable {D}

/-- Limits and slopes bounded; exponent coordinate always clips positive exponents. -/
structure GateOK («G» : CostGate D) («S» : ℕ)  where
  slope d : |G.slope d| ≤ 1
  limit d : |G.limit d| ≤ «S»
  top : G.slope G.τ = 1
  zero : G.limit G.τ = 0

/-- New coordinates in order are volume, negated old exponent,
low-tail charge and current exponent. -/
abbrev Extended (D : Type) := D ⊕ Fin 4

def _root_.Function.four (old : D → ℤ) (v n l e : ℤ) : Extended D → ℤ := Sum.elim old ![v,n,l,e]

namespace Params
variable (p : Params)

def gate («w» N : ℕ) («G» : CostGate D) : CostGate <| Extended D := ⟨G.slope.four 0 (-1) 0 1,
    G.limit.four N M M p.L «w».patchBits N N 0,
    .inr 3⟩

def tariff «w» («G» : CostGate D) old (m : ℕ) e :=
  Function.four old m (-old G.τ) M p.B G p.low «w» e <| old G.τ + e

/-- Budget paid for exponent depth in this round. -/
def depth «w» N := 2*p.L * Nat.patchBits «w» * N

theorem gate_ok {«w» N «S»} {«G»: CostGate D}: GateOK «G» «S» → OVal «w» → p.depth «w» N ≤ «S» →
    GateOK
    W p.gate «w» N «G» «S» :=
  by
  intro h hw hd
  have  :=
    le_trans (Nat.mul_le_mul_right _ <| Nat.mul_le_mul_right _
      <| Nat.le_mul_of_pos_left _ <| by decide) hd
  have  :=
    Nat.le_mul_of_pos_left _ G Nat.mul_pos p.lpos G Nat.mul_pos (by decide) hw R this
  refine ⟨J,J,rfl,rfl⟩
  simp [gate,Function.four,Fin.forall_fin_succ,h.slope]
  simp [gate,Function.four,Fin.forall_fin_succ,h.limit]
  grind
section
variable {I : Type} [Fintype I] («w» N «G» j)
  (old : I → D → ℤ) (m : I → ℕ) (e : I → ℤ)

theorem exponent_sum :
    (p.gate «w» N «G»).exponent j S i p.tariff «w» «G» F old i F m i F e i =
      G.exponent j S i old i + S i e i := by
  simp [CostGate.exponent, gate, tariff, Function.four, Finset.sum_add_distrib, add_assoc]

theorem accept_sum :
    (p.gate «w» N «G»).Accept j S i p.tariff «w» «G» F old i F m i F e i ↔
    G.Accept j S i old i ∧ S i m i ≤ N ∧
      Clip p.B p.L F Nat.patchBits «w» N (G.exponent j <| S i old i) e := by
  rw [CostGate.Accept, Sum.forall]
  simp only [Fin.forall_fin_succ, Fin.forall_fin_zero,  Finset.sum_apply, gate, tariff,
    Function.four, Sum.elim_inl, Sum.elim_inr,
    Matrix.cons_val_zero, Matrix.cons_val_succ, zero_mul, add_zero,
    Finset.sum_neg_distrib, Finset.sum_add_distrib,  Finset.mul_sum,
    CostGate.Accept, Clip, CostGate.exponent]
  simp only [neg_mul,  ← Nat.cast_sum, ← Nat.cast_mul, Int.ofNat_le]
  simp [low, ← neg_mul, ← Finset.sum_filter, mul_comm]
  grind
end

/-! ## Single-window bounds -/

variable {b} {U : CutDeck b D p.rate p.K} {«w» «Z» n}
variable (d : U.Desc)

/-- Estimate on the volume coming from one part. -/
def allowance «w» e   :=
  d.mass p.q + 4*p.a*p.K*d.terms + p.rate*d.k +
    p.damage * (p.low «w» e + p.high «w» e)

structure AltBounds «w» {d : U.Desc} (a : Alt d)  where
  lower : -p.L * Nat.patchBits «w» ≤ a.e
  upper : a.e ≤ B p.H p.M * «w».patchBits
  size : a.size ≤ 12 * d.size
  heat v : a.heat v ≤ p.K
  small v : a.rule v |>.Small <| p.bits «w»
  states v :
    Nat.card V a.rule v state ≤ eK  M M 1000 u F a.heat v «w».patchBits
  shrink : 4*p.a * a.mass p.q ≤ p.allowance d «w» a.e

theorem wide (h : Ready U «w» «Z» n) r : U.rule r |>.Small <| p.bits «w» :=
  h.small r |>.mono <| Nat.mul_le_mul_right _
    <| Nat.le_mul_of_pos_left _ <| by decide

def cooled  : Alt d where
  «W» := d.W
  subs := .refl
  bit v := U.bit _
  roots := by rw [Knit.roots, ← d.tab_row, Multiset.map_tab, funext d.layout.term]
  exposes x := by rw [← d.tab_row, Knit.exposes_tab, funext d.layout.term]
  heat v := U.heat F d.row v - 1
  rule := d.rule
  cheap v := U.cheap _
  e := 0

theorem mass_le (g : d.W.V → ℕ) {«k» } (h : Q v g v ≤ «k») :
    V Function.multisetTab (p.q ^ g ·) sum ≤ p.K * p.q^«k» := by
  let := Fintype.ofFinite d.W.V
  apply (Finset.sum_le_sum μ v _ Nat.pow_le_pow_right p.qpos <| h v).trans
  simpa [← d.card] using d.small.mul_le_mul_right (p.q^«k»)

theorem cooled_bounds (h : Ready U «w» «Z» n) d
    (hf : OVal d.terms ∨ E v OVal U.heat F d.row v) :
    p.AltBounds «w» F p.cooled d where
  lower := by
    simp
    exact neg_nonpos.mpr <| by positivity
  upper := by positivity
  size := d.card.trans_le <| Nat.le_mul_of_pos_left _ <| by decide
  heat v := Nat.sub_le .. R h.heat _
  small v := p.wide h _
  states v := by
    refine h.states _ R Nat.pow_le_pow_right (by
        decide) <| Nat.mul_le_mul J <| Nat.le_mul_of_pos_left _ <| by decide
    change U.heat _ + 1 ≤ 1000 * u C F U.heat _ 1
    omega
  shrink := (by
    let := Fintype.ofFinite d.W.V
    let g v := U.heat <| d.row v
    let receipt v hv hmax := Finset.univ.exists_max_image g Finset.univ_nonempty
    apply (Nat.mul_le_mul_left _ W p.mass_le d _ ν «u» Nat.sub_le_sub_right G hmax «u» F
        Finset.mem_univ _ 1).trans
    rw [← mul_assoc]
    by_cases h : g v = 0
    rw [h, pow_zero, mul_one]
    exact Nat.le_mul_of_pos_right _ F hf.resolve_right (by
      intro mk «u» hu
      grind) R Nat.le_add_left ..
    change p.q * _ ≤ _
    rw [← pow_succ', h.pos_of_ne_zero.sub_add_cancel]
    apply le_trans _ Res Nat.le_add_right
    rw [Desc.mass, Knit.mass, ← d.tab_row, Multiset.map_tab]
    exact hv.single_le_sum (f := (p.q ^ g ·)) k k Nat.zero_le _ : 4*p.a *
        X cooled p d mass p.q ≤ d.mass p.q +
            4*p.a*p.K*d.terms) |>.trans <| by unfold allowance; omega

variable (d : U.Desc) (hd)
  (t : Patch.Piece d.k) (ht : t.Bounds p.K p.M p.L p.H F Nat.patchBits «w»)

def fresh : Alt d where
  «W»:= .«mk» t.V inferInstance ⟨t.leg ⟨0,d.layout.pos F d.terms_zero.mp hd⟩ |>.1⟩ t.G t.preconn
      t.leg t.inj t.fixed
      (k none) (by simp) <| by simp
  subs := .replace _ F d.terms_zero.mp hd (k rfl) d.layout.lift t.disk
  bit _ := false
  roots := by simp [Knit.roots, ← d.tab_row, ← d.layout.term, d.terms_zero.mp hd]
  exposes x := by simp [← d.tab_row,  ← d.layout.term, d.terms_zero.mp hd]
  heat _ := if p.low «w» t.e + p.high «w» t.e = 0 then 0 else p.K
  rule := t.rule
  cheap v := ht.wide v |>.wt
  e := t.e

theorem fresh_size : Nat.card t.V ≤ 12 * d.size := by
  have := t.size
  have := by simpa [d.card, mul_comm] using d.W.inj.card_le_card_of_injective _
  omega

theorem fresh_bounds : p.AltBounds «w» <| p.fresh d hd t ht where
  lower := ht.lower
  upper := ht.upper
  size := fresh_size ..
  heat v := by
    dsimp [fresh]
    grind
  small v := ht.wide v
  states v := by
    change Nat.card _ ≤ eK  M M 1000 u (if _ then _ else _) «w».patchBits
    split
    rename_i h
    simp [low, high] at h
    have := p.ML.le.mul_le_mul_right «w».patchBits
    refine (ht.narrow J J v).card
    linarith [h.1]
    exact h.2
    exact ht.wide v |>.card
  shrink := by
    unfold allowance Alt.mass
    dsimp  [fresh]
    let := Fintype.ofFinite t.V
    rw [Multiset.sum_tab, Finset.sum_const, Finset.card_univ, Fintype.card_eq_nat_card, smul_eq_mul]
    split
    rw [pow_zero, mul_one]
    apply le_trans F t.size.mul_le_mul_left _
    unfold rate
    grind
    rename_i he
    apply le_trans _ Res Nat.le_add_left
    apply le_trans _ F he.pos_of_ne_zero.le_mul_of_pos_right p.damage
    apply X Nat.mul_le_mul_left _ G Nat.mul_le_mul_right _ (fresh_size .. R d.small.mul_le_mul_left
        _) trans
    apply le_of_eq
    unfold damage
    ring

/-! ## Catalog assembly -/

def CanPatch «w» := p.K.CanExpand p.M p.L p.H F Nat.patchBits «w»

/-- Conditions relating an old deck, its catalog, and the gate. -/
structure Correct «w» «Z» n «G» (A : U.Catalog _)  where
  ready : Ready U «w» «Z» n
  count d : A.count d ≤ eK  M 2 «w».patchBits
  alt d (i : A.J d) : p.AltBounds «w» <| A.alt d i
  exact_expansion d y :
    d.value y = ∑ i : A.J d, T 2 ℝ ^ X A.alt d i e * X A.alt d i value y
  charge d (i : A.J d) :
    A.charge d i = p.tariff «w» «G» d.cost F d.mass p.q X A.alt d i e

theorem catalog (h : Ready U «w» «Z» n) (patch : p.CanPatch «w») «G» :
    ∃ A : U.Catalog _, p.Correct «w» «Z» n «G» A := by
  have auxLemma d  :
    ∃ (c : ℕ) (a : c.Fin → Alt d), c ≤ eK  M 2 «w».patchBits ∧
      (Q i p.AltBounds «w» <| a i) ∧
      Q y d.value y = S i T 2 ℝ ^ V a i e * V a i value y
  by_cases hf : OVal d.terms ∨ E v OVal U.heat F d.row v
  use 1, k cooled .., (by grind), k p.cooled_bounds h d hf
  intro y
  change _ = S _i T 2 ℝ ^ 0 * d.value y
  simp
  push Not at hf
  have : d.terms = 0
  omega
  have hc v :=
    h.clean F d.row v <| by simp_all
  let receipt c t receipt hc ht he := patch F d.card.trans_le d.small
    d.W.G d.rule hc F d.layout.pos F d.terms_zero.mp this d.W.stub d.W.inj d.W.fixed
  use c, (p.fresh d this _ <| ht ·), hc, ν i fresh_bounds .., he
  choose c a hc ha he using auxLemma
  use .«mk» c a μ d i p.tariff «w» «G» d.cost F d.mass p.q X a d i e, h, hc, ha, he, k k rfl

/-! ## Updating local invariants -/

/-- Enough charge headroom on the old side to cleanly state the update. -/
def buffer «w» := p.K*p.q^p.K + p.B + B p.H p.M*Nat.patchBits «w»
namespace Correct
variable {p «G»} {A : U.Catalog F Extended D}
    (h : p.Correct «w» «Z» n «G» A)
include h

def _root_.Function.full_records {«E» } {L : Deck b «E»} {t m «k» } : Nat.card L.R ≤ m → (Q r
    L.heat r ≤ t →
    Nat.card V L.rule r state ≤ «k») → Nat.card {r // L.full.heat r ≤ t} ≤ m*«k» :=
  by
  intro hc hs
  let := (r : {r // L.heat r ≤ t}) × V L.rule r.1 state
  let f (r : {r // L.full.heat r ≤ t}) :
      this := ⟨mk r.1.1 r.2,r.1.2⟩
  let g (s : this) : L.full.R := mk s.1.1 s.2
  apply (Nat.card_le_card_of_injective f names _ _ h Subtype.ext <| congrArg g h).trans
  exact LE.le.card_semidirect F V Subtype.val_injective.card_le_card_of_injective _ trans hc (by
      grind)

theorem well [HasOpenLift] (hw : 12*p.K ≤ «w») (hz : p.buffer «w» ≤ «Z») :
    Well A.output.full p.K M 4096 «w» M B p.K 2 «Z» <| 12*n where
  size c := by
   simpa using (by
    obtain ⟨«P»⟩ := exhibit _
    let mk j hj := A.surj «P» F A.output.proj.cfg c rfl
    rw [← hj]
    change V A.after _ card ≤ _
    rw [Catalog.after, Multiset.card_bind, Multiset.map_tab, Multiset.sum_tab]
    simp only [comp_apply, Zipper.rows, Function.card_tab]
    apply le_trans <| Finset.sum_le_sum μ i _ (h.alt ..).size
    rw [← Finset.mul_sum, P.size]
    exact Nat.mul_le_mul_left _ <| h.ready.size _ : (A.output.proj.cfg c).rows.card ≤ 12 * n)
  heat r := h.alt .. |>.heat r.1.2
  charge r f := by
    change |A.output.charge ..| ≤ _
    simp only [Catalog.output]
    split
    · obtain ⟨⟨⟨d,i⟩,v⟩,s⟩ := r
      have auxLemma  f : |d.cost f| ≤ p.K*«Z»
      let := Fintype.ofFinite d.W.V
      rw [Desc.cost, Knit.cost, ← d.tab_row, Multiset.map_tab, Multiset.sum_tab, Finset.sum_apply]
      apply Finset.abs_sum_le_sum_abs .. |>.trans
      apply le_trans <| Finset.sum_le_sum k k h.ready.charge ..
      rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, Fintype.card_eq_nat_card, d.card]
      exact_mod_cast d.small.mul_le_mul_right «Z»
      unfold buffer at hz
      rw [h.charge, add_mul]
      have : Z p.K * «Z»
      positivity
      cases f
      exact (auxLemma _).trans (by omega)
      rename_i j
      fin_cases j <;> simp [tariff, Function.four]

      have : d.mass p.q ≤ p.K * p.q^p.K
      rw [Desc.mass, Knit.mass, ← d.tab_row, Multiset.map_tab]
      exact p.mass_le d _ k h.ready.heat _
      omega
      grind

      unfold low
      split <;> simp <;> omega
      exact abs_add_le .. R add_le_add F auxLemma «G».τ <| (by
      have : B p.H p.M* «w».patchBits ≤ «Z»
      omega
      refine abs_le.mpr mk G le_trans J (h.alt ..).lower h.alt .. |>.upper.trans J
      simp
      exact_mod_cast X Nat.mul_le_mul_right _ F p.LH.trans Res Nat.le_add_right trans this
      linarith : |(A.alt d i).e| ≤ «Z») |>.trans <| by omega
    simp
    positivity
  records := ν t by
    have hs r hr :
        Nat.card V A.output.rule r state ≤ eK  M M 1000 u t   «w».patchBits :=
      (h.alt ..).states r.2 R Nat.pow_le_pow_right (by decide) G Nat.mul_le_mul_right _ G
          Nat.mul_le_mul_left _ F Nat.succ_le_succ hr
    apply V hs.full_records (by
      have hv t : Nat.card V A.win t «V» ≤ eK «w» :=
        h.alt .. |>.size.trans <| t.1.small.mul_le_mul_left _ R hw.trans Nat.lt_two_pow_self.le
      apply X LE.le.card_semidirect (LE.le.card_semidirect ((finite_card_list
          ((LeftInverse.injective (g := (↑·)) k by simp : Multiset.toList.Injective).comp (k k
          Desc.ext)) (by simpa using @Desc.small _ _ _ _ _)).2.trans <|
          Nat.pow_le_pow_left (by omega) _ R h.ready.vocabulary) ν d Nat.card_fin _ R h.count d) hv
          trans
      rw [← pow_add, ← pow_add]
      apply Nat.pow_le_pow_right
      decide
      unfold Nat.patchBits
      omega : Nat.card A.output.R ≤ eK  M 6 «w») trans
    rw [← pow_add]
    apply Nat.pow_le_pow_right
    decide
    unfold Nat.patchBits
    grind

/-! ## Factor bounds for clipping -/

-- 289
omit h in
theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Window.factor_bound {s } («W» :
    Window b s) r
    (hs : Q v r v |>.Small <| p.bits «w») (hc : Nat.card W.V ≤ 12*p.K) y :
    |W.part r y| ≤ eK  M p.C «w».patchBits := by
  trans eK M F p.bits «w» F Nat.card W.V
  let := Fintype.ofFinite W.V
  let := Fintype.ofFinite Q v r v |>.state
  unfold Window.part
  rw [Map.partition_eq]
  trans ∑ _s : Q v r v |>.state, T 1 ℤ
  refine Finset.abs_sum_le_sum_abs .. R Finset.sum_le_sum μ s _ J
  split
  exact LocalRule.abs_prod_wt hs s
  simp
  simp
  simp only [Fintype.card_eq_nat_card]
  exact_mod_cast LocalRule.card_states hs
  apply pow_le_pow_right₀ <| by decide
  rw [bits, mul_right_comm]
  exact Nat.mul_le_mul_right _ <| V hc.mul_le_mul_left p.F trans <| by unfold «C»; omega

theorem factor_count d : Fintype.card F A.J d ≤ eK  M p.C «w».patchBits := by
  simp
  exact h.count d R Nat.pow_le_pow_right (by decide) <| Nat.mul_le_mul_right _ <|
      by unfold «C»; omega
end Correct
end Params
end
namespace Step
variable {p : Params} {D I : Type} {b : I → ℕ}
    {L : Q i CutDeck F b i D p.rate p.K} (A : Q i V L i Catalog F Extended D)
    {x : Q i Fin F b i → Bool}

/-- The fiber of new configurations over an old tuple. -/
abbrev Fiber (c : Q i L i |>.Cfg <| x i) := (i : I) → {«u» // V A i back «u» = c i}

variable {c : Q i V L i Cfg F x i}
  («P» : Q i V L i Exhibit F c i)

/-- Parts across all slabs. -/
abbrev Parts := (i : I) × V «P» i I
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Step.Parts.desc (s : Parts
    «P») := «P» s.1 |>.d s.2
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Step.Parts.stepJ s := A s.1
    |>.«J» <| Parts.desc «P» s
abbrev Choices := Q s Parts.stepJ A «P» s
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Step.Parts.stepAlt s (t :
    Parts.stepJ A «P» s) := A s.1 |>.alt _ t

def equiv : Choices A «P» ≃ Fiber A c :=
  (Equiv.piCurry μ i s Parts.stepJ A «P» mk i s).trans
    <| Equiv.piCongrRight ν i A i |>.equiv _

/-- The new tuple from choices. -/
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Step.Choices.nextTuple (z :
    Choices ..) i := A i |>.expand F «P» i (z ⟨i, ·⟩)
variable {«w» «Z» n N «S» «G» j} [Fintype I]

theorem parts_le : Fintype.card F Parts «P» ≤ p.q.grammarVolume c := by
  rw [Fintype.card_sigma]
  exact Finset.sum_le_sum (μ i _ «P» i |>.parts) R p.qpos.size_le_volume c

-- 310
theorem sum_mass : S s X Parts.desc «P» s mass p.q = p.q.grammarVolume c := by
  rw [Fintype.sum_sigma]
  apply rfl.sum_congr
  intro i _
  rw [← («P» i).rows, Multiset.cutDeckFlat, Knit.mass,Multiset.map_bind,Multiset.sum_bind,
      Multiset.map_tab, Multiset.sum_tab]
  rfl

-- 311
theorem sum_cost : S s X Parts.desc «P» s cost = bill c := by
  rw [Fintype.sum_sigma]
  apply rfl.sum_congr
  intro i _
  rw [← («P» i).rows, Multiset.cutDeckFlat, Knit.cost,Multiset.map_bind,Multiset.sum_bind,
      Multiset.map_tab, Multiset.sum_tab]
  rfl

theorem arity [SparseGenus] : p.rate * S s X Parts.desc «P» s «k» ≤ p.q.grammarVolume c := by
  rw [Fintype.sum_sigma, Finset.mul_sum]
  refine Finset.sum_le_sum J R p.qpos.size_le_volume c
  intro i _
  let «P» := «P» i
  let L := L i
  let c := c i
  let pid := L.part ∘ P.d.cutDeckPresent
  have := (L.guarantee (P.tab.symm ▸ c.valid) P.realized).2.bound 0 (SparseGenus.sparse mk 0 names
      «u» hu _ by
        rw [P.panel.disk «u» mk hu.sum by
          intro d _
          apply hu.neg d
          simp, (by
          rw [List.eq_replicate_iff]
          use List.length_map ..
          intro x hx
          obtain ⟨d, hd, rfl⟩ := List.mem_map.mp hx
          apply P hu.zero <| by simp at hd; obtain ⟨j,rfl⟩ := hd; simp
          simp : List.map «u» _ = List.replicate ..), Map.area_replicate_zero])
  rw [← P.tab, Function.card_tab]
  apply le_trans _ this
  apply Nat.mul_le_mul_left
  obtain ⟨e,_⟩ := stub_bijective _ (p := ν d pid d.1 ≠ pid (P.disk.flip d).1) μ i d L.outer_iff
      P.realized _ |>.symm.trans Res Function.cutDeckCross
  rw [Map.cross, ← Nat.card_congr e, Nat.card_sigma]
  simp
  rfl
variable {A} (h : Q i p.Correct «w» «Z» n «G» F A i)
include h

-- 315
theorem bill_next z :
    bill W Choices.nextTuple A «P» z =
      S s p.tariff «w» «G» V s.desc «P» cost F V s.desc «P» mass p.q (Parts.stepAlt A «P» s F z
          s).e := by
  rw [Fintype.sum_sigma]
  apply rfl.sum_congr
  intro i _
  erw [Knit.cost,Multiset.map_bind,Multiset.sum_bind, Multiset.map_tab, Multiset.sum_tab]
  congr with j
  let := Fintype.ofFinite
  erw [Multiset.map_tab, Multiset.sum_tab]
  dsimp [Catalog.output]
  rw [Fintype.sum_eq_single Classical.ofNonempty]
  simp [(h i).charge]
  simp_all

variable [HasOpenLift] [SparseGenus]
section
variable (hw : OVal «w») (ht : 4*p.a*p.K * S i b i ≤ N)
include hw ht

-- 322
theorem _root_.LT.lt.stepBounds («u» : Fiber A c) (ha : p.gate «w» N «G» |>.Accept j <| bill («u»
    · |>.1)) :
    p.a * p.q.grammarVolume («u» · |>.1) ≤ N ∧
      -p.depth «w» N ≤ (p.gate «w» N «G»).exponent j F bill («u» · |>.1) := by
  let «P» i := Classical.choice w exhibit c i
  obtain ⟨z,rfl⟩ := equiv A «P» |>.surjective «u»
  change p.a * p.q.grammarVolume .. ≤ N ∧
    _ ≤ (p.gate ..).exponent j F bill G z.nextTuple A «P»
  erw [bill_next «P» h z, p.accept_sum, sum_mass, sum_cost] at ha
  obtain ⟨-,hv,hclip⟩ := ha
  rw [(by
    rw [Fintype.sum_sigma]
    apply rfl.sum_congr
    intro i _
    erw [Knit.mass,Multiset.map_bind,Multiset.sum_bind, Multiset.map_tab, Multiset.sum_tab]
    congr with i
    erw [Multiset.map_tab]
    rfl : Nat.grammarVolume .. = S s (Parts.stepAlt A «P» s
        (z s)).mass p.q),
      bill_next «P» h, p.exponent_sum, sum_cost]
  let mk lower hi := hclip.high_bound (ν s h s.1 |>.alt .. |>.lower) F V parts_le «P» trans hv
      p.lpos G Nat.mul_pos (by decide) hw
  constructor
  have := hclip.2.1
  rw [Params.B] at this hi
  have := arity «P» R hv
  have := Finset.sum_le_sum (s := Finset.univ) μ s _ X V h s.1 alt _ F z s shrink
  simp [Params.B, ← neg_mul, Params.allowance, Params.low, Params.high, Finset.sum_add_distrib,
    ← Finset.mul_sum, (by
    rw [Fintype.sum_sigma]
    exact rfl.sum_congr μ i _ «P» i |>.terms : S s X Parts.desc «P» s terms = S i b i), sum_mass
      «P»] at this
  grind
  unfold Params.depth
  grind

end

theorem _root_.LT.lt.stepNear {«P»}: OVal «w» → S i b i ≤ N → GateOK «G» «S» → Budgeted
    (L · |>.full) «G» x j p.q N «P» →
    Near F Nat.diagonalErr M 2 N W «G».bundleValue (L · |>.full) x j (CostGate.bundleValue (A
        · |>.output.full) W p.gate «w» N «G» x j) :=
  by
  intro hw ht hg hb
  rw [Deck.bundle_eq, Deck.bundle_eq, sum_pi_fiber (A · |>.back)]
  let «B» := Finset.univ.filter fun c : Q i L i |>.Cfg <| x i =>
    G.Accept j F bill c ∧ Nat.grammarVolume p.q c ≤ N
  rw [← B.subset_univ.sum_subset .., ← B.subset_univ.sum_subset ..]
  refine Near.sum_budget (n := 4 * «w».patchBits * N) J («k» := 2*«w»*N) J J
  intro c hc
  let mk ha hv := (Finset.mem_filter.mp hc).2
  · let «P» i := Classical.choice w exhibit c i
    rw [← equiv A «P» |>.sum_comp]
    change P Near S z (p.gate ..).coeff j F bill W Choices.nextTuple A «P» z *
        ∏ i, (A i).output.weight Res Choices.nextTuple
    simp_rw [bill_next «P» h, μ i j (A i).output.weight_eq G V A i expand F «P» i j
        Res Zipper.tab_present ((«P» i).inv.matches_glue _ _ G V A i tag F «P» i j
        V «P» i fits) ▸ («P» i).inv.windowFactor _ _ ν v (h i).alt .. |>.small _, ν i (L
            i).toDeck.weight_eq _
        V «P» i tab
          V «P» i realized ▸ («P» i).inv.windowFactor _ _ ν v p.wide V h i ready _,
    Fintype.prod_sum, Int.cast_sum, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Near.sum_budget («k» := p.bits «w» * N) (n := p.C * «w».patchBits * N) J (by
        simp [Window.Boundary, pow_mul, Finset.prod_pow_eq_pow_sum, Fintype.card_pi]
        apply Nat.pow_le_pow_right (by positivity)
        simpa [Fintype.sum_sigma] using p.rate_pos.le_mul_of_pos_left _ R arity «P» R hv) J
    intro y _
    have := p.B.clip_prod p.C p.L «w».patchBits N _ _ _ _ p.bpos (by unfold Nat.patchBits; omega)
        Res
        le_max_left (by simpa [CostGate.exponent, hg.top, hg.zero, add_comm] using ha «G».τ) F V
            parts_le «P» trans hv (ν s h s.1 |>.factor_count _) (ν s
        by let d := Parts.desc «P» s; exact_mod_cast d.W.factor_bound d.rule (k p.wide V h s.1
            ready _) F V d.card.trans_le d.small trans (by omega) (y s.1 |>.get s.2)) (μ s t P
            Window.factor_bound
            ((h s.1).alt ..).small w ((h s.1).alt ..).size.trans (Parts.desc «P»
            s).small.mul_le_mul_left _
            (y s.1 |>.get s.2)) ν
        s h s.1 |>.exact_expansion ..
    unfold bill at ha
    simpa only [Finset.sum_filter, CostGate.coeff, Params.accept_sum, Params.exponent_sum,
      sum_cost «P», sum_mass «P», ha, hv, true_and, reduceIte, ite_mul, zero_mul, bill,
          Fintype.prod_sigma, Int.cast_prod] using! this
    unfold Params.C Params.bits
    grind
  have hc i  := Nat.le_sub_of_add_le <| Nat.le_self_pow p.kpos.ne' _ R (h i).ready.vocabulary
  have count := card_soups hc (names _ _ e Subtype.ext <| funext (Knit.Cfg.ext <| congrFun e ·)) fun
      c : «B» => p.qpos.size_le_volume c.1 R (Finset.mem_filter.mp c.2).2.2
  have := Finset.sum_le_sum (s := Finset.univ) μ i _ Nat.succ_le_of_lt V L i pos
  simp at this
  rw [Nat.card_eq_fintype_card, Fintype.card_coe,
    Nat.sub_add_cancel <| Nat.le_self_pow hw.ne' _, ← pow_mul] at count
  refine count.trans <| Nat.pow_le_pow_right (by decide) J
  nlinarith
  unfold Nat.patchBits
  nlinarith
  intro c _ hc
  let «P» i := Classical.choice w exhibit c i
  rw [← equiv A «P» |>.sum_comp]
  apply Finset.sum_eq_zero
  intro z _
  change (p.gate ..).coeff j F bill G z.nextTuple A «P» * _ = 0
  simp [CostGate.coeff,bill_next «P» h,p.accept_sum,sum_mass,sum_cost]
  grind
  intro c _ hc
  erw [CostGate.coeff]
  split
  rename_i ha
  change G.Accept j F bill c at ha
  simp [«B», ha] at hc
  by_contra hz
  simp [Finset.prod_eq_zero_iff] at hz
  have H i : E «u» (L i).proj.cfg «u» = c i
  rw [← nonempty_subtype]
  by_contra! hi
  exact hz.2 i <| finsum_of_isEmpty _
  choose «u» hu using H
  obtain rfl := funext hu
  rw [bill_proj] at ha
  rw [volume_proj] at hc
  exact hc.not_ge G hb «u» ha
  simp
end Step
/-! ## The round schedule -/
namespace Params
variable (p : Params)

/-- Area allowance per slab, after `r` rounds. -/
def _root_.Nat.paramsArea m (s : Scale) r := 12^r * s.B m
section
variable (t) (s : Scale)
def _root_.Nat.paramsWidth r := 4096^r * s.B u t
def «cap» r := B p.K 2^r * s.B B t 50
end
def _root_.Nat.paramsDim r := 1 + 4*r
def _root_.Nat.paramsTerminals z (s : Scale) := s.N * s.B z
def quota z s r := p.a^ C s.T r * (Nat.paramsTerminals z s * s.B 1)

/-- All fixed-scale conditions we will need, on top of the graphical inputs
and patch and separator rules. The shrink factor will be `2^(m+1)`.
Bounds are checked directly at each round. -/
structure Plan m z t (s : Scale) e  where
  shrink : p.a = eK  u m
  reserve : 4*p.a*p.K ≤ s.B 1
  initial : s.B m * 2^ s.B t ≤ 2^ s.B u t
  basic_width r : 12*p.K ≤ t.paramsWidth s r
  buffer_le_cap {r} : r ≤ s.T → p.buffer G t.paramsWidth s r ≤ p.cap t s r
  depth_ok {r} : r ≤ s.T → p.depth G t.paramsWidth s r W p.quota z s r ≤ s.D
  labels_ok {r d} : r ≤ s.T → d ≤ r.paramsDim →
    p.K.grammarOverhead e G m.paramsArea s r W p.cap t s r d ≤ 2^ t.paramsWidth s r
  patch r : p.CanPatch G t.paramsWidth s r
  dimensions : s.T.paramsDim ≤ s.B 1
  final_width : u p.K * t.paramsWidth s s.T ≤ s.B B t 100
  final_cap : p.cap t s s.T ≤ 2^ s.B 1
variable (m z t) (s : Scale)

/-! ## Iteration

All schedules depend only on parameters and round. We iterate simultaneously
over a library of slabs, but require the inequalities for *any* bundle from
that library.
-/

variable {«X» : Type} {b : «X» → ℕ}
  («S» : Slab.Each b)

structure Stage r where
  D : Type
  [finite : Finite D]
  dim_le : Nat.card D ≤ Nat.paramsDim r
  «G» : CostGate D
  ok : GateOK «G» s.D
  U : Q x Kit ..
  well x : Well F U x p.K G t.paramsWidth s r W p.cap t s r W Nat.paramsArea m s r
  invariant {I } [Fintype I] (a : I → «X»)
      (ha : S i b F a i ≤ z.paramsTerminals s) x j : j ≤ 0 → Near F Nat.diagonalErr W p.quota z s r
          (eK j * ∏ i,
          V «S» _ value F x i) W «G».bundleValue (ν i U <| a i) x j ∧
    Budgeted (ν i U _) «G» x j p.q W p.quota z s r (if r = 0 then True else ν v -s.D ≤ v)
attribute [instance] Stage.finite
namespace Plan
variable {p m z t s «S» e } (π : p.Plan m z t s e)
include π

end Plan

/-! ## Comparing costs at large scales -/

open Filter

end Params
end OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar

open OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar
    OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params Classical in
theorem OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchImpliesCompression.assemblyStep
    [HasPanelCert] [HasOpenLift] [SparseGenus] [HasSeparator] : PatchImpliesCompression := by
  intro patch m z t _
  let mk K receipt e hK sep := HasSeparator.scheme <| 12 * eK  u m
  let receipt «M» _ exp := patch K
  let p : Grammar.Params := .«mk» eK  u m K «M» (by simp) hK
  let mk «w» hw := Filter.eventually_atTop.mp <| exp p.L p.H p.ML <| p.ML.trans_le p.LH
  use m + t+50 + z + e + p.K + p.a + p.L + «w» + 4*p.a*p.K + 12*p.K +
    p.K*p.q^p.K + p.B + B p.H p.M*2 + p.K+1
  intro s hs
  have π : p.Plan m z t s e
  have hm : m ≤ s.T
  omega
  have ht : t+50 ≤ s.T
  omega
  have hK : p.K ≤ s.T
  omega
  have : s.T ≤ s.B 1
  diag_bound s
  have hlo r : s.B 1 ≤ t.paramsWidth s r :=
    s.B_mono (by omega) R Nat.le_mul_of_pos_left _ <| Nat.pow_pos <| by decide
  have slack «C» «Z» (h : «Z»+«C» ≤ s.B 1) {r} (hr : r ≤
      s.T) : «Z» + «C» * t.paramsWidth s r ≤ s.B B t 14
  rw [show t+14 = 1+(12+u t) by omega, s.B_add 1]
  apply le_trans _ F h.mul_le_mul_right _
  rw [add_mul]
  gcongr
  exact Nat.le_mul_of_pos_right _ <| s.B_pos _
  rw [s.B_add 12, s.B_eq 12, pow_mul]
  exact Nat.mul_le_mul_right _ <| hr.pow_le_pow_right <| by decide
  refine ⟨rfl, by omega, J, (by grind), J, J, J, J,
    by diag_bound s, J, J⟩
  rw [s.B_eq m, ← pow_add, s.B_add]
  apply Nat.pow_le_pow_right <| by decide
  apply le_trans _ <| Nat.mul_le_mul_left _ (by diag_bound s [hm] : u M m s.T  ≤ s.B 1)
  exact Nat.add_le_add_right G Nat.le_mul_of_pos_left _ F s.B_pos _ _
  intro r hr
  rw [Grammar.Params.buffer, Nat.patchBits, ← mul_assoc]
  exact P slack (by omega) hr R s.B_mono (by
      omega) R Nat.le_mul_of_pos_left _ <| Nat.pow_pos <| by
      omega
  intro r hr
  rw [Grammar.Params.depth, Nat.paramsWidth, Grammar.Params.quota, Nat.paramsTerminals,
    mul_assoc s.N, mul_left_comm _ s.N, mul_left_comm _ s.N, s.B_eq _, s.B_eq z]
  diag_bound s [hr, show p.L ≤ s.T by omega, show u t ≤ s.T by omega,
    show p.a ≤ s.T by omega, show z ≤ s.T by omega]
  intro r d hr hd
  apply le_trans _ <| Nat.pow_le_pow_right (by decide) <| hlo r
  rw [Grammar.Params.cap, Nat.paramsArea, s.B_eq m, s.B_eq _]
  diag_bound s [hm,ht,show e ≤ s.T by omega,hK,hr,hd]
  intro r
  exact hw _ <| X le_trans (by omega) F hlo r trans <| by unfold Nat.patchBits; omega
  simpa using slack _ 0 (by omega) le_rfl R s.B_mono <| by omega
  rw [Grammar.Params.cap, s.B_eq _]
  diag_bound s [hK,ht]
  intro _ b «S» hb hs
  suffices h : ∀ r ≤ s.T, Nonempty (p.Stage m z t s «S» r)
  let ⟨«u»⟩ := h s.T le_rfl
  refine ⟨.«mk» u.D F u.dim_le.trans π.dimensions u.G u.ok.slope u.ok.limit u.U (ν x u.well
    x |>.tiny π.final_width π.final_cap) J J⟩
  intro I _ a ha x j hj
  simpa [quota,Nat.paramsTerminals] using u.invariant a ha x j hj |>.1
  intro I _ a ha x j hj c
  change _ → _
  intro h
  have := u.invariant a ha x j hj |>.2
  simp [s.T_pos.ne',quota,Nat.paramsTerminals] at this
  let mk hv hd := this c h
  use p.qpos.size_le_volume c R hv, hd, (by
      simpa [CostGate.exponent,u.ok.top,u.ok.zero,add_comm] using h u.G.τ)
  intro r hr
  induction r
  refine ⟨Unit,
      by simp [Nat.paramsDim],
      Init.gate,
      ⟨k by simp [Init.gate], k by simp [Init.gate], rfl, rfl⟩,
      ν x Slab.initKit _ F hb x <| hs x,
      ν x J,
      J⟩
  simpa [Nat.paramsWidth, Nat.paramsArea] using LE.le.initWell   _ _ _ π.initial
  intro I _ a ha x j hj
  constructor
  simp [CostGate.bundleValue, Knit.cost, Slab.initKit, CostGate.Accept, Init.gate,hj]
  simp_rw [ν i Init.value _ F hb (a i) <| hs (a i)]
  simpa [Fintype.prod_sum, Finset.mul_sum, CostGate.exponent] using! Near.refl _ |>.mono <|
      err_nonneg _
  intro c _
  use le_trans J <| Nat.mul_le_mul_right (s.B m) ha |>.trans J
  simp
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro i _
  have := P Slab.initSize _ <| c i
  simp [Knit.mass, Slab.initKit]
  exact this R Nat.le_mul_of_pos_left _ <| hb _
  rw [quota, Nat.sub_zero, π.shrink, ← pow_mul, ← s.B_eq, mul_left_comm]
  apply Nat.mul_le_mul_left
  rw [← s.B_add]
  apply s.B_mono
  omega
  rename_i r ih
  change r < s.T at hr
  let ⟨«u»⟩ := ih hr.le
  let mk sep hsep := sep (m.paramsArea s r)
  have hb : Q x b x ≤ Nat.paramsArea m s r
  intro x
  apply le_trans _ <| Nat.le_mul_of_pos_left _ <| Nat.pow_pos <| by decide
  apply le_trans _ V hs x size
  simpa using Nat.card_le_card_of_injective _ («S» x).panel.root_injective
  have hw := π.basic_width r
  have := p.kpos
  have hpos : OVal Nat.paramsWidth t s r
  omega
  have reset x : E L Nonempty F L.full.Refines (u.U x) ∧ Ready L ..
  have h := u.well x
  have : NeZero <| b x := .«mk» (u.U x).pos.ne'
  let ⟨cert⟩ := HasPanelCert.scheme (m.paramsArea s r) (b x)
  obtain ⟨send,hs,h₁,h₂⟩ := (u.U x).sock.recode _
  let : Reset .. := .«mk» h cert sep send hs (by
        intro r i
        refine h₁ .. R V (le_trans (Nat.card_le_card_of_injective (ν r mk r h.heat r) k k congrArg
            Subtype.val) <| h.records p.K).mul_le_mul_right _ trans J
        rw [show 16 = eK 4 by decide, ← pow_add]
        apply Nat.pow_le_pow_right <| by decide
        grind) <| by
        intro r hr i
        refine h₂ r hr.le i R X Nat.mul_le_mul_right _ F h.records 0 trans J
        rw [show 8 = eK 3 by decide, ← pow_add]
        apply Nat.pow_le_pow_right
        decide
        omega
  exact receipt this.deck ⟨this.refines⟩ this.ready F hb x hsep <| π.labels_ok hr.le u.dim_le
  choose L ref ready using reset
  choose A h using ν x p.catalog F ready x F π.patch r u.G
  let refines x := choice <| ref x
  refine ⟨_,
      J,
      _,
      p.gate_ok u.ok hpos <| π.depth_ok hr.le,
      (A · |>.output.full),
      J,
      J⟩
  simp
  apply Nat.add_le_add_right u.dim_le 4 |>.trans
  unfold Nat.paramsDim
  omega
  intro x
  simp only [Nat.paramsWidth, «cap», Nat.paramsArea, pow_succ', mul_assoc]
  exact h x |>.well hw <| π.buffer_le_cap hr.le
  intro I _ a ha x j hj
  let mk hn hb := u.invariant a ha x j hj
  have eq : p.quota z s r = p.a * p.quota z s u r
  rw [quota, quota, show s.T-r = u C s.T u r by omega, pow_succ', mul_assoc]
  have ht : 4*p.a*p.K * S i b (a i) ≤ p.quota z s r
  rw [mul_comm]
  exact Nat.mul_le_mul ha π.reserve R Nat.le_mul_of_pos_left _ <| Nat.pow_pos p.apos
  constructor
  rw [← show u.G.bundleValue (ν i (L (a i)).full) x j = u.G.bundleValue (ν i u.U (a i)) x j by
    apply Fintype.sum_equiv <| Equiv.piCongrRight ν i Equiv.ofBijective _ <| (refines (a
        i)).bijective _
    simp [Kit.weight, Kit.Refines.wt]] at hn
  let := p.quota z s u r
  have hlt : this < p.quota ..
  rw [eq]
  exact lt_mul_of_one_lt_left (Nat.mul_pos F Nat.pow_pos p.apos <| Nat.mul_pos G Nat.mul_pos
      s.N_pos F s.B_pos _ <| s.B_pos _) (by simp [π.shrink])
  have hnew := LT.lt.stepNear (ν i h _) hpos F X Nat.le_mul_of_pos_left _
      (by have := p.apos; positivity) trans ht u.ok <| by
        intro
        let proj i := (refines (a i)).toProj
        rw [← volume_proj proj, ← bill_proj proj]
        exact hb _
  apply V V hn.mono F err_anti hlt trans w hnew.mono err_anti (by omega : this < _)
      mono
  simpa [two_mul, Nat.add_comm] using two_pow_mul_err_add 1 this |>.le
  have := π.depth_ok hr.le
  intro «u»
  let pr i := A (a i) |>.output.proj
  rw [← volume_proj pr, ← bill_proj pr]
  intro ha
  let mk hv he := hpos.stepBounds (ν i h _) ht (ν i .«mk» _ rfl) ha
  use Nat.le_of_mul_le_mul_left F hv.trans eq.le p.apos, le_trans (by omega) he
