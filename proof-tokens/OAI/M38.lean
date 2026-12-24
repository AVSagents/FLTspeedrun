import OAI.NumberTheory.Transcendence.Tensor.Diagonal.DSLGrid
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.Final
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBProfile
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.SocketCharge
-- From OAI/NumberTheory/Transcendence/Tensor/Diagonal/PhaseBRows.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Transcendence/Tensor/Diagonal/PhaseBOutput.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Second cut of the tensor diagonal: assembling the smaller soup

The public coordinates, gate dimensions and volume check are
global. The root count check is local to a key. All remaining checks
are local to a worker, i.e. key and packet count.

This file constructs the output soup `Stage.output`, and proves
its value is exactly the sum of compressed bundle values. The
re-indexing lemma is `Jobs.Faithful.tally`: the heart here is the
iff for validity at each aggregate (`aggregate_valid`) and the
ability to read out a kit execution in each valid worker fiber
(`localize`, using `Rows`).

The second half checks fast local description of this smaller soup;
we finally deduce phase B.
-/
noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut
open Classical
section
set_option exponentiation.threshold 6000
variable {s}
namespace Starter
variable (A : Starter s)

/-! ## Slab inputs  -/

abbrev Field (n : s.Index') := A.Key × (n.recutSlots → A.Packet)
abbrev Guess n := A.Field n × A.Vec
variable (n )

abbrev codec : Codec <| A.Guess n :=
  V A.data.key.prod F Function.Each.codecPi A.packetCodec prod F Function.Each.codecPi
      A.data.row.option
variable (g : A.Guess n)
def job : A.Job := receipt g.1.1 n g.1.2
def lab : n.Terminals → Bool := A.bits <| A.job n g

def wt :=
  if A.Pass G A.job n g g.2 then A.weights <| contents g.2 else 0
theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Index'.slots_card : Nat.card
    n.recutSlots ≤ s.packetLimit := by simp

/-! ## Canonical formatting  -/

/-! ## Summary check

A zero test on one big collection of sparse emissions:
those from all rows minus those from all packets.
-/

/-! ## Grid compilation  -/

theorem wt_bound g : |A.wt n g| ≤ 1 := by
  have small m : |A.weights m| ≤ 1
  induction m using Multiset.induction_on
  simp [Soup.weights]
  rename_i r _ ih
  rw [Soup.weights, Multiset.map_cons, Multiset.prod_cons, abs_mul]
  exact mul_le_of_le_one_left F abs_nonneg _ F A.weight_bound r R ih
  grind [wt]

theorem sum_mask {I «M» : Type} [Fintype I] [AddCommMonoid «M»]
    p [DecidablePred p] (f : I → «M») :
    S i (if p i then f i else 0) = ∑ᶠ i : {i // p i}, f i.val := by
  rw [finsum_eq_sum_of_fintype, ← Finset.sum_filter]
  apply Finset.sum_subtype
  simp

end Starter

/-! ## The compressed stage  -/

structure Stage (A : Starter s) where
  «S» : (n : s.Index') → Slab _
  spec j : V «S» j.index value F A.bits j = A.factor j
  «C» : Grammar.Compression s recutIndex 10000 «S»
namespace Stage
variable {A : Starter s} («E» : Stage A)
abbrev kit n := E.C.kit n
abbrev gate := E.C.costGate
variable (p : A.Profile)

def bundle :=
  E.gate.bundleValue (fun j : p => E.kit j.val.index) (A.bits ·.val) F A.temperature p
def value x   := ∑ᶠ p : {p // A.Allowed x p}, E.bundle p.val

/-! ## Exposing the grammar executions inward of bundle value  -/

abbrev State j := E.kit j.index |>.Cfg <| A.bits j

def cost (v : E.State.jobsChoices p) :=
  ∑ j : p, V E.kit j.val.index cost V v j rows

def Accept v :=
  E.gate.Accept F A.temperature p <| E.cost p v

def exponent v :=
  E.gate.exponent F A.temperature p <| E.cost p v

def term v   :=
  2 ^ E.exponent p v *
    T (∏ j : p, V E.kit j.val.index weight V v j rows : ) ℝ

end Stage

/-!
## Encoding a compressed job execution by a multiset of rows

At a worker (given by the key and capsule length), we have a kit.
Rows are kit records, with one extra packet field. On a successful
kit execution, packets decorate designated terminal records, one
per slot (all other packet fields are blank). Each of these terminals
also acts as an **anchor**, enforcing consistency of *all* exposed
bits in its slot with the encoding of its key and packet.

Here we give additive charges for verifying an individual worker,
and prove faithful encoding and decoding (`Stage.emit`,
`Stage.faithful`, `Stage.decode`).

We keep the row structure flat so that the eventual variable-length
libraries, with a huge number of workers, will still have fast
*per-row* descriptions.
-/

/-- Anchor position in every slot. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.recutFirst s : Fin <|
    Scale.recutTape s := mk 0 s.B_pos _
namespace Starter
variable (A : Starter s)
abbrev Worker := A.Key × s.Index'
def worker (j : A.Job) : A.Worker := (j.key, j.index)
def blank : A.Packet := (A.hot, mk 0 Nat.zero_le _)
end Starter
namespace Stage
variable {A : Starter s} («E» : Stage A)
abbrev Tile := Σ n, V E.kit n «R»
abbrev ColorSpace := Σ n, V E.kit n K
variable (t : E.Tile)
def tileBit := E.kit t.1 |>.bit t.2
def label := E.kit t.1 |>.terminal t.2 |>.map V Fin.recutTerminal _ symm
def slot := E.label t |>.elim 0 Prod.fst
def position t := E.label t |>.map Prod.snd

theorem slot_position t i b :
    E.slot t = i ∧ E.position t = some b ↔
      V E.kit t.1 terminal t.2 = some G Fin.recutTerminal _ (i, b) := by
  obtain ht | ⟨a, ht⟩ := Option.eq_none_or_eq_some <| E.kit t.1 |>.terminal t.2
  simp [ position, label, ht]
  obtain ⟨⟨⟩, rfl⟩ := Fin.recutTerminal _ |>.surjective a
  simp [slot, position, label, ht]
def Anchor t := E.position t = some s.recutFirst

/-- Flattened row codec domain, before checking decoration off anchor. -/
abbrev Raw := (A.Key × E.Tile) × A.Packet
def Allowed (r : E.Raw) := ¬ E.Anchor r.1.2 → r.2 = A.blank
abbrev Row := {r // E.Allowed r}
section
variable (r : E.Row)
def key := r.val.1.1
def tile := r.val.1.2
def packet := r.val.2
def tag : A.Worker := (E.key r, E.tile r |>.1)
end

def decorate (j : A.Job) (r : E.kit j.index |>.«R») : E.Row :=
  let  := .«mk» j.index r
  ⟨((j.key, this), if E.Anchor this then j.packets <| E.slot this else A.blank), (ite_eq_right ·)⟩
def emit j (v : E.State j)  := v.rows.map <| E.decorate j

theorem emit_ne j v : E.emit j v ≠ 0 := by
  intro e
  have := v.valid.roots
  simp [emit] at e
  simp [Knit.roots, e] at this

theorem faithful : Jobs.Faithful A.worker E.tag E.emit := by
  have ht j v : Local r G E.emit j v E.tag r = A.worker j
  intro r hr
  obtain ⟨_, _, rfl⟩ := Multiset.mem_map.mp hr
  rfl
  have hi n : Function.Injective ν r T G .«mk» n r E.Tile
  intro x y h
  simp_all
  refine ⟨ht, E.emit_ne, J, J⟩
  intro i j v «w» e
  let mk r hr := Multiset.exists_mem_of_ne_zero <| E.emit_ne i v
  have := ht i v r hr |>.symm.trans <| ht j «w» r <| e ▸ hr
  let receipt «k» n f := i
  let receipt k' m g := j
  cases this
  have := congrArg F Multiset.map E.tile e
  simp only [emit, Multiset.map_map] at this
  have e := X v.valid.bal.existsUnique_valid v.valid.roots.le (by
    simpa [emit] using E.emit_ne _ v) unique v.valid <| Multiset.map_injective F hi n
        this ▸
      w.valid
  have read i := Eq.patch_injective _ F funext ν b
      by simpa [Starter.bits,Starter.word] using e.congrFun F n.recutTerminal (i,b)
  cases congrArg Prod.fst F read 0
  congr
  exact funext ν i congrArg Prod.snd F read i
  intro j v «w» e
  exact Knit.Cfg.ext <| Multiset.map_injective (f := E.decorate j)
    (names _ _ this hi j.index <| congrArg E.tile this) e

/-! ## Reading fields off terminal records  -/

variable {n}
variable {x : Fin.Terminals n → Bool}

theorem each {«V» : Type} [Finite «V»] f
    (h : E.kit n |>.Valid x <| Function.multisetTab f) (i : n.recutSlots) b :
    ∃! a : «V», E.slot ⟨n, f a⟩ = i ∧ E.position ⟨n, f a⟩ = some b := by
  let mk «G» hm := h.exists_match rfl
  simp_rw [E.slot_position]
  exact (h.sound rfl hm).2.each _

/-- Sum restricted to one position, e.g. to anchors. -/
theorem position_sum {m }
    (h : E.kit n |>.Valid x m) {«M» : Type} [AddCommMonoid «M»]
    b (q : n.recutSlots → Bool → «M») :
    (m.map ν r if E.position ⟨n, r⟩ = some b then
        q (E.slot mk n r) <| E.kit n |>.bit r else 0).sum =
      S i q i w x n.recutTerminal (i, b) := by
  obtain ⟨«V», _, f, rfl⟩ := m.exists_tab
  rw [Multiset.map_tab, Multiset.sum_tab, ← Finset.sum_filter]
  apply Finset.sum_bij _ k k Finset.mem_univ _
  intro a ha c hc e
  exact E.each f h .. |>.unique ⟨e, Finset.mem_filter.mp ha⟩ mk rfl Finset.mem_filter.mp hc |>.2
  intro i _
  obtain ⟨a,⟨ea,eb⟩,-⟩ := E.each f h ..
  use a, Finset.mem_filter.mpr mk F Finset.mem_univ _ eb
  intro a ha
  rw [Knit.exposes_tab.mp h.exposes a _ F Res E.slot_position mk rfl Finset.mem_filter.mp ha |>.2]

/-- Read sums of anchor quantities, e.g., number of slots, hot exponent,
or net charge at any coordinate. -/
theorem anchor_sum j v {«M» : Type} [AddCommMonoid «M»] (g : A.Packet → «M») :
    Function.jobsTotal (ν r if E.Anchor <| E.tile r then g <| E.packet r else 0) G E.emit j v =
      S i g F j.packets i := by
  apply Eq.trans _ W E.position_sum v.valid s.recutFirst μ i _ g _
  change V V v.rows.map _ map _ sum = _
  simp
  congr
  funext
  simp  [ packet, tile, decorate, Anchor]
  grind

/-! ## Token check

A token coordinate asks for a slot, position and bit value.
Charge +1 at the terminal for that position if exposing that bit;
subtract 1 at the slot's anchor if that is the expected bit.
After knitting, this enforces equality of all exposed and expected bits.
-/

abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.stageQuery s := Fin F
    Scale.recutTape s × Bool
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Token s := s.Index' ×
    Scale.stageQuery s
def addressEmb (n : s.Index') : n.recutSlots ↪ s.Index' := Fin.castLEEmb n.isLt
def address t := addressEmb _ <| E.slot t
def _root_.Bool.vote (z a : Bool) : ℤ := if z = a then 1 else 0
variable (r )

def ballot (q : s.stageQuery)  :=
  (if E.position F E.tile r = some q.1 then q.2.vote w E.tileBit E.tile r else 0) -
  if E.Anchor <| E.tile r then q.2.vote W A.word F E.key r F E.packet r q.1 else 0

def token (q : s.Token)  :=
  if q.1 = E.address F E.tile r then E.ballot r q.2 else 0
def TokensPass m := Q q Function.jobsTotal (E.token · q) m ≤ 0

theorem tokens_iff (j : A.Job) {x : j.index.Terminals → Bool} {m }
    (h : E.kit j.index |>.Valid x m) : E.TokensPass w m.map E.decorate j ↔ x = A.bits j := by
  have auxLemma
    {x } {m } (h : E.kit j.index |>.Valid x m)
    «k» b z :
    Function.jobsTotal (E.token · («k», b, z)) w m.map E.decorate j =
    S i if «k» = addressEmb _ i then
      z.vote F x G Fin.recutTerminal _ (i, b) -
      z.vote G A.bits j G Fin.recutTerminal _ (i, b) else 0
  apply Eq.trans _ Res (congrArg₂ (· - ·) (E.position_sum h b μ i z' if «k» = addressEmb _ i then
    z.vote z' else 0) W E.position_sum h s.recutFirst μ i _ if «k» = addressEmb _ i then z.vote G
        A.bits j G Fin.recutTerminal _ (i,b) else 0).trans
  simp  [Jobs.total_apply,
    ← Multiset.sum_map_sub]
  simp only [ token, ballot, decorate, packet, tile, key,
    tileBit, Anchor, Starter.bits, Equiv.symm_apply_apply]
  simp only [address]
  grind
  rw [← Finset.sum_sub_distrib]
  grind
  constructor
  intro hpass
  funext t
  obtain ⟨⟨i, b⟩, rfl⟩ := Fin.recutTerminal _ |>.surjective t
  have := hpass (addressEmb _ i, b, x <| Fin.recutTerminal _ (i, b))
  rw [auxLemma h] at this
  by_contra hn
  simp [Bool.vote, hn] at this
  intro e q
  simp [auxLemma h, e]

/-! ## Checking the knitting, on padded colors  -/

def tint n (o : Socket V E.kit n K) : Socket E.ColorSpace := (mk n o.1, mk n o.2)

/-- Only colors on actual tiles need a code. -/
def paint (d : E.Tile × Port × Bool)  :=
  let := E.tint _ <| E.kit d.1.1 |>.sock d.1.2 d.2.1
  if d.2.2 then this.1 else this.2
abbrev Color := Set.range E.paint

def socket : E.Tile → Port → Socket E.Color :=
  μ t p (Set.rangeFactorization E.paint (t,p,true), Set.rangeFactorization E.paint (t,p,false))

def root  : ℤ :=
  if V E.kit t.1 terminal t.2 = some ⟨0, E.kit t.1 |>.pos⟩ then 1 else 0
abbrev roots := Function.jobsTotal (E.root <| E.tile ·)
abbrev Balanced := Bal <| E.socket ∘ E.tile
variable {«V» : Type} [Fintype «V»]
variable (g) (f : «V» → V E.kit n «R»)

theorem bal_iff (he : Q a E.tile F g a = mk n f a) :
    E.Balanced F Function.multisetTab g ↔ Bal V E.kit n sock f.multisetTab := by
  rw [Balanced, Bal, Bal, sockets_tab, sockets_tab,
      ← inBal_map  F E.tint n k rfl ..,
      ← inBal_map G Prod.map _ Subtype.val
        (k rfl) <| Subtype.val_injective.prodMap Subtype.val_injective]
  simp  [Function.onPorts, he]
  rfl
  rintro ⟨⟩ ⟨⟩ e; cases e; rfl

theorem roots_eq (he : Q a E.tile F g a = mk n f a) :
    E.roots F Function.multisetTab g = V E.kit n roots F Function.multisetTab f := by
  rw [Knit.roots, Multiset.map_tab, Multiset.count_tab,
      Nat.card_eq_fintype_card, Fintype.card_subtype]
  change (Function.multisetTab g |>.map _).sum = _
  rw [Multiset.map_tab, Multiset.sum_tab]
  simp  [he]
  simp_all [root]

theorem structural j v :
    E.Balanced G E.emit j v ∧ E.roots G E.emit j v = 1 := by
  let mk m h := v
  obtain ⟨«V», _, f, rfl⟩ := m.exists_tab
  simp  [emit]
  rw [E.bal_iff _ f k rfl, E.roots_eq _ f k rfl, h.roots]
  use h.bal
  rfl

/-! ## Combining local checks  -/

abbrev «Local» := Socket E.Color ⊕ s.Token
def check  : E.Local → ℤ := Sum.elim G Function.socketCharge (E.socket ∘ E.tile) r <| E.token r
def Good m := Q c Function.jobsTotal (E.check · c) m ≤ 0

theorem good_iff m : E.Good m ↔ E.Balanced m ∧ E.TokensPass m := by
  rw [Balanced, ← socketCharge_le_iff]
  simp [Good,  check, TokensPass, Jobs.total_apply, Pi.multiset_sum_apply]

theorem good_emit j v : E.Good <| E.emit j v :=
  E.good_iff _ |>.mpr ⟨E.structural .. |>.1, E.tokens_iff j v.valid |>.mpr rfl⟩

end Stage
end
set_option exponentiation.threshold 6000

/-! ### Row statistics -/

namespace Stage
variable {s} {A : Starter s} («E» : Stage A)
variable (r )

def post :=
  if E.Anchor <| E.tile r then Int.postAt (E.packet r).1 (E.packet r).2.val else 0

def unitCharge : ℤ :=
  if E.Anchor <| E.tile r then 1 else 0
variable (t : E.Tile)
def «fee» := E.kit t.1 |>.charge t.2
def score := E.kit t.1 |>.wt t.2
def mix r d a := E.fee F E.tile r d + a * E.post r A.hot
abbrev aggregate := Finset.jobsAggregate E.emit
variable (p v)

theorem total_unit : E.unitCharge.jobsTotal G E.aggregate p v = p.capsuleVolume := by
  rw [aggregate, Finset.jobsAggregate, map_sum, Nat.cast_sum]
  apply rfl.sum_congr
  intro
  simpa  using! P E.anchor_sum k T 1 ℤ

/-! ### The soup -/

local instance colorFinite : Finite E.Color := Set.finite_range _
abbrev Small := Option E.C.D
abbrev Coord := A.Public ⊕ E.Small ⊕ A.Key ⊕ A.Worker × E.Local

def tax r  (d : E.Small)  :=
  d.elim F E.unitCharge r ν a E.mix r a <| E.gate.slope a
def offset (d : E.Small)  := - d.elim T s.recutQuota ℤ E.gate.limit
def perKey r := Int.postAt F E.key r w E.root E.tile r

def perWorker r («u» : A.Worker × E.Local) :=
  if «u».1 = E.tag r then E.check r «u».2 else 0

/-- The output rows are the decorated kit records.

Charge components:
* packets posted into the original public coordinates;
* grammar acceptance plus one volume coordinate, with constant offsets supplied
  at the exterior;
* key uniqueness via root count (threshold 1);
* per-worker check charges from `Rows` (threshold zero).

The output exponent adds the packet contribution to the kit fee exponent. -/
abbrev output : Soup s where
  Row := E.Row
  Coord := E.Coord
  Key := A.Key
  key := E.key
  «cap» := s.recutVolume * s.B 1
  charge r := Sum.elim F E.post r
    <| Sum.elim F E.tax r <| Sum.elim F E.perKey r <| E.perWorker r
  extCharge a b := Sum.elim G A.publicExt a b G Sum.elim G s.once E.offset a 0
  threshold := Sum.elim A.publicThreshold G Sum.elim false G Sum.elim true false
  exp r := E.mix r E.gate.τ 1
  weight r := E.score _
  weight_bound r := E.kit _ |>.cheap (E.tile r).2

def ChargesOK (x : s.Input) (m : Multiset E.Row) :=
  Q c E.output.charges m c + S a E.output.extCharge a F x a c ≤
    V E.output.threshold c toNat

/-! ### Validity of an aggregate -/

/-- Reassembly, exactly. -/
theorem value_eq x : E.output.val x = E.value x := by
  have hta {«X» «C»} (q : «X» → «C» → ℤ) m c :
    q.jobsTotal m c = Function.jobsTotal (q · c) m
  simp [Jobs.total_apply,
      Pi.multiset_sum_apply]
  have tw m «w» c :
    Function.jobsTotal (E.perWorker · («w», c)) m =
      Function.jobsTotal (E.check · c) G E.tag.jobsFiber m «w»
  simp  [Jobs.total_apply, Function.jobsFiber, sum_filter_post, perWorker, eq_comm]
  have hpost p v c :
    Function.jobsTotal (E.post · c) G E.aggregate p v = A.net p c
  rw [← hta, aggregate, Finset.jobsAggregate, map_sum]
  refine congrFun (rfl.sum_congr μ j _ J) c
  exact P E.anchor_sum ν a a.2.val.postAt a.1
  have blend p v d a :
    Function.jobsTotal (E.mix · d a) G E.aggregate p v =
      E.cost p v d + a * A.temperature p
  rw [Starter.temperature, ← hpost p v]
  simp [mix, Jobs.total_apply, Multiset.sum_map_mul_left]
  rw [← Jobs.total_apply,← hta,aggregate,Finset.jobsAggregate]
  simp [Jobs.total_apply,emit,← Finset.sum_apply]
  rfl
  have ae p v : E.output.exponent G E.aggregate p v = E.exponent p v
  apply blend .. |>.trans
  rw [one_mul, add_comm]
  rfl
  refine (P E.faithful.tally (A.Allowed x) E.Accept J (fun p h _ _ e => h.distinct <| congrArg
      Prod.fst e)
      names p hd v (by
      have hkeys :
        (Q «k» Function.jobsTotal (E.perKey · «k») G E.aggregate p v ≤ 1) ↔
          Capsule.key.Distinct p
      have hh «k» j t :
        Function.jobsTotal (E.perKey · «k») G E.emit j t =
          if «k» = j.key then 1 else 0
      rw [← E.structural j t |>.2]
      by_cases hk : «k» = j.key <;>
        simp [ Jobs.total_apply, perKey, postAt_apply, emit, Function.comp_def, key, decorate, hk]
      simp [Finset.jobsAggregate, hh, ← Finset.sum_filter, Finset.card_le_one_iff,
          Function.Distinct, Function.Injective]
      use (by tauto)
      grind
      have auxLemma :
        E.ChargesOK x G E.aggregate p v ↔ A.Allowed x p ∧ E.Accept ..
      change (Q c E.output.charge.jobsTotal _ c + _ ≤ _) ↔ _
      rw [Sum.forall]
      conv_lhs => rhs; rw [Sum.forall]; rhs; rw [Sum.forall]
      simp [hta, Scale.once, ite_apply,hkeys,-Sum.forall,-Prod.forall, Option.forall,tax,offset,
          blend, hpost]
      simp only [total_unit,Int.ofNat_le]
      use ν ⟨a, .intro vol h, d, _⟩  .intro ⟨d, vol, a⟩ h, fun mk hp h =>
        ⟨hp.admits, .intro hp.volume h, hp.distinct, by
          rintro ⟨«w»,c⟩
          rw [tw]
          by_cases h : ∃ j : p, A.worker j.val = «w»
          obtain ⟨j, rfl⟩ := h
          simpa [E.faithful.read hd] using E.good_emit ..
          simp [E.faithful.grouped, not_exists.mp h]⟩
      use ν hv auxLemma hv.charges
      intro h
      let receipt hs hl hu := E.C.bounds _ F A.sum_terminals h.1 _ _
          (by
          simpa [Starter.temperature, Starter.hot, Starter.publicExt, Scale.once, ite_apply,
              Starter.offsets, Int.recutExtra, Soup.publicThreshold] using h.1.admits (.inr <| some
              true)) v h.2
      constructor
      simpa [Finset.jobsAggregate, emit]
      exact hl R (ae ..).symm
      exact ae .. R hu
      exact auxLemma.mpr h)).trans J
  intro m h «w» hne
  have H := h.charges
  change Q c E.output.charge.jobsTotal m c + _ ≤ _ at H
  simp [hta,-Prod.forall] at H
  let mk _ receipt _ hk hw := H
  have : E.roots G E.tag.jobsFiber m «w» ≤ Function.jobsTotal (E.perKey · «w».1) m
  simp  [ Jobs.total_apply, Function.jobsFiber, sum_filter_post, perKey, postAt_apply]
  apply Multiset.sum_map_le_sum_map
  intro r _
  grind [tag, root]
  have hr := this.trans (hk «w».1)
  have hg : E.Good G E.tag.jobsFiber m «w» := ν c tw .. ▸ hw _
  have hp : Local r (E.tag.jobsFiber m
      «w») E.tag r = «w» := μ _ hr by simp [Function.jobsFiber] at hr; exact hr.2
  generalize E.tag.jobsFiber m «w» = m at *
  obtain ⟨«k», n⟩ := «w»
  obtain ⟨«V», _, g, rfl⟩ := m.exists_tab
  obtain ⟨hb, ht⟩ := E.good_iff _ hg
  have htag a := hp _ <| Multiset.mem_tab.mpr mk a rfl
  choose f hf using show Q a E r E.tile F g a = .«mk» n r from by
    intro a
    have : (E.tile _).1 = n := congrArg Prod.snd <| htag a
    subst n
    tauto
  rw [E.roots_eq g f hf] at hr
  obtain ⟨x, hx⟩ := (Bal.existsUnique_valid (E.bal_iff g f hf hb) (by omega) <| by simpa [←
      Multiset.card_eq_zero] using hne).exists
  choose pick _ hpick using (E.each f hx · _)
  let j : A.Job := .«mk» «k» n (E.packet <| g <| pick ·)
  have : f.multisetTab.map F E.decorate j = g.multisetTab
  simp
  refine congrArg Function.multisetTab <| funext ν a Subtype.ext
    <| Prod.ext G Prod.ext X congrArg Prod.fst F htag a symm V hf a symm J
  change (if E.Anchor _ then E.packet _ else A.blank) = E.packet _
  split
  rename_i ha
  rw [← hpick _ a mk rfl ha]
  symm
  apply (g a).property
  change ¬ E.Anchor F E.tile _
  grind
  have := E.tokens_iff j hx <| by rwa [this]
  subst x
  use j, rfl, .«mk» _ hx, this
  apply finsum_congr
  intro p
  let : DecidableEq p.val := k k propDecidable _
  unfold bundle CostGate.bundleValue
  rw [Starter.sum_mask]
  apply finsum_congr
  intro v
  change E.output.term Res E.aggregate = E.term ..
  rw [Soup.term, ae, aggregate, Finset.jobsAggregate,
      Soup.weights,←Multiset.coe_mapAddMonoidHom,map_sum,Multiset.prod_sum]
  refine congrArg _ G congrArg Int.cast F rfl.prod_congr μ j _ J
  rw [Multiset.coe_mapAddMonoidHom,emit,Multiset.map_map]
  rfl

/-! ## Output complexity

Index is *very numerous*, but has very-short encoding; the same
for tiles, colors and local token queries. The key and packet, on
the other hand, may use bit strings much longer than the fan-in
budget, but they interact simply with the local fields.
-/

open Codec
section
variable (s )
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.stageW := s.B 30000
end
abbrev rawCodec : Codec E.Raw := V A.data.key.prod F tiny E.Tile prod A.packetCodec
abbrev rowCodec : Codec E.Row := E.rawCodec.subtype E.Allowed
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Starter.workerCodec (A : Starter
    s) := A.data.key.prod F tiny s.Index'

abbrev localCodec : Codec E.Local :=
  V V tiny E.Color prod F tiny E.Color sum w V tiny _ prod tiny _

abbrev coordCodec : Codec E.Coord :=
  A.publicCodec.sum F V tiny E.Small sum w A.data.key.sum A.workerCodec.prod E.localCodec

theorem tile_card : Nat.card E.Tile ≤ 2 ^ s.B 19999 := by
  rw [Nat.card_sigma]
  apply (Finset.sum_le_sum μ n _ E.C.tiny n |>.records).trans
  simp
  diag_bound s

theorem small_card : Nat.card E.Small ≤ s.B 2 := by
  let := Fintype.ofFinite E.C.D
  rw [Nat.card_eq_fintype_card, Fintype.card_option, ← Nat.card_eq_fintype_card]
  diag_bound s [E.C.dim]

theorem widen : s.recutWidth ≤ s.stageW := by diag_bound s

theorem tile_easy : V tiny E.Tile Easy s.stageW E.rowCodec.src 0 E.tile :=
  E.rowCodec.easyId.val.fst.snd

/-! ### Gate fees -/

/-! ### Local checks -/

/-! ### Exterior charges -/

theorem fast : E.output.FastB := by
  let b j := s.B (10^j)
  have hh {«X»} [Finite «X»] : Nat.card «X» ≤ 2 ^ s.B 20000 → V tiny «X» Fast s.stageW F s.B
    21000
  intro h
  apply V V fast_fin _ equiv _ mono
  diag_bound s [(Nat.clog_le_iff_le_pow <| by decide).mpr h]
  have tf := hh («X» := E.Tile) <| by diag_bound s [E.tile_card]
  have tl : V tiny E.Tile len ≤ max 4 s.stageW
  diag_bound s [tf.len_le]
  have up {α j} {c : Codec α} (h : c.Fast s.recutWidth j) : c.Fast s.stageW j := mk h.len_le
      h.test.weaken widen Set.subset_union_left le_rfl Set.subset_union_left
  have once {«X» } [Finite «X»] {c : Codec «X»} f : (Q x V f x natAbs ≤ 2 ^ s.B
    (10^200)) →
    Nat.card «X» ≤ s.B 2 → c.Emits s.stageW s.inputCodec.src F b 220 ν p s.once f p.1
  intro hf hc
  let := Fintype.ofFinite «X»
  apply (Emits.ite (Codec.easyId _ |>.fst.eq_const _) (.dense (k Int.digitsConst _)
      G Function.const _ hf
    <| by
      rw [← Nat.card_eq_fintype_card]
      diag_bound s [hc] : P c.Emits _ k f) <|
      Emits.zero).mono
  all_goals try exact 0
  simp
  diag_bound s
  have amt := E.tile_easy.gate_digits tl
  simp at amt
  have ht {α} {c : Codec α} (f : E.Tile → α) : P c.Easy 1 (f <| E.tile ·) := ν j E.tile_easy.gate
      tl ν a c.val F f a j
  have hq : Fintype.card s.stageQuery ≤ b 240
  simp [Scale.stageQuery]
  diag_bound s
  have :
    V A.workerCodec.prod E.localCodec Emits s.stageW E.rowCodec.src _ E.perWorker
  apply (by
    apply V (le_rfl.emits_socketCharge ν p ht (E.socket · p)).sumElim (by
        apply (by
          refine .dense J J <| by diag_bound s [hq]
          intro q
          let f (p : E.Tile × Bool) :=
            (if E.position p.1 = some q.1 then q.2.vote F E.tileBit p.1 else 0)
              - if E.Anchor p.1 then q.2.vote p.2 else 0
          refine V E.tile_easy.prod F easy_bool_iff.mpr G V E.rowCodec.easyId.val.fst.fst.prod
              E.rowCodec.easyId.val.snd patch _ q.1
              gate_digits J f |>.mono J
          rw [len_prod, len_bool]
          diag_bound s [tf.len_le]
          rw [Nat.mul_zero]
          diag_bound s
          intro r q
          have := Nat.two_pow_pos (b 250)
          unfold ballot Bool.vote
          omega : P (tiny _).Emits F b 250
              E.ballot) |>.embed (μ x a (E.address (E.tile x),a)) k k k congrArg Prod.snd
        exact k ((ht E.address).mono (s.B_pos _)).prod
        simp [token]
        rintro x ⟨i,j⟩
        grind [token]) mono
    diag_bound s : P E.localCodec.Emits F b 260 E.check)
        |>.embed (μ x a (E.tag x,a)) k k k congrArg Prod.snd
  exact k (E.rowCodec.easyId.val.fst.fst.prod F ht Sigma.fst |>.mono F s.B_pos _).prod
  simp [perWorker]
  rintro x ⟨i,j⟩
  simp [perWorker]
  grind
  have post : A.publicCodec.Emits s.stageW E.rowCodec.src F b 250 E.post
  apply (Emits.ite (E.tile_easy.gate_test tl E.Anchor)
        (Emits.single E.rowCodec.easyId.val.snd.fst F easy_signed_iff.mp
            E.rowCodec.easyId.val.snd.snd (ν r (E.packet
            r).2.property) <| s.B_pos _) <| Emits.zero).mono
  all_goals try exact 0
  simp
  diag_bound s
  have mix d {a : ℤ} (ha : |a| ≤ 1) := by
    have hm r : (a * E.post r A.hot).natAbs ≤ 2 ^ b 260
    rw [Int.natAbs_mul]
    diag_bound s [(by linarith : a.natAbs ≤ 1), post.bound_two r A.hot]
    have hf t : X E.fee t d natAbs ≤ 2 ^ s.B 1
    rw [← Int.ofNat_le, Int.natCast_natAbs]
    exact E.C.tiny _ |>.charge ..
    have h r : (E.mix r d a).natAbs ≤ 2 ^ b 270
    apply Int.natAbs_add_le .. |>.trans
    diag_bound s [hf <| E.tile r, hm r]
    refine And.intro ( V amt (E.fee · d) add W (a.digitsConst («k» := 0)).mul F post.eval
        (Easy.const («k» := 0) A.hot) _ hm _ h |>.mono (show _ ≤ b 300 by
            diag_bound s [A.public_fast.len_le])) h
  let mk he hs := mix E.gate.τ (a := 1) <| by decide
  exact ⟨E.rowCodec,
      A.data.key,
      E.coordCodec,
      by
        have := E.rawCodec.easyId («w» := s.stageW) («k» := 0)
        apply V V V V up A.data.key_fast prod tf prod F up A.packet_fast subtype w
            (this.fst.snd.gate_test tl E.Anchor).not.imp this.snd.eq_const A.blank mono
        rw [Nat.mul_zero]
        diag_bound s [A.packet_fast.len_le],
      up A.data.key_fast |>.mono <| by diag_bound s,
      by
        have «C» := hh («X» := E.Color) <| by
          apply Nat.card_le_card_of_surjective _ Set.rangeFactorization_surjective |>.trans
          simp [Nat.card_prod]
          diag_bound s [E.tile_card]
        have := up A.data.key_fast
        refine V V up A.public_fast sum w (hh J).sum this.sum w V this.prod (hh J) prod V C.prod
            «C» sum w (hh J).prod hh J mono J
        diag_bound s [E.small_card]
        all_goals try simp [Nat.card_eq_fintype_card]
        all_goals diag_bound s [hq],
      E.rowCodec.easyId.val.fst.fst,
      by
        apply Bit.mono G Bit.sumElim G Bit.sumElim (A.data.threshold_easy.weaken widen
            Set.subset_union_left le_rfl Set.subset_union_left) (Bool.bitConst _) G Bit.sumElim
            (Bool.bitConst _) G Bit.sumElim (Bool.bitConst _) (Bool.bitConst _)
        all_goals try exact 0
        diag_bound s,
      amt E.score |>.mono <| s.B_pos _,
      ν r by
    apply hs r |>.trans
    diag_bound s,
      he.mono <| by diag_bound s,
      V post.sumElim w (by
        let := Fintype.ofFinite E.Small
        refine .dense J J J
        rintro (_ | d)
        exact amt (if E.Anchor · then 1 else 0)|>.mono <| s.B_pos _
        exact (mix d <| E.C.slope d).1
        rintro r (_ | d)
        grind [tax,unitCharge]
        apply (mix d <| E.C.slope d).2 r |>.trans
        diag_bound s
        rw [← Nat.card_eq_fintype_card]
        diag_bound s [E.small_card] : P (tiny _).Emits F b 300 E.tax).sumElim (Emits.single
            E.rowCodec.easyId.val.fst.fst F amt E.root (by grind [root]) le_rfl).sumElim this mono
            <| by diag_bound s,
      by
        refine Emits.mono G Emits.sumElim G Emits.sumElim (J : P A.data.coord.Emits s.recutFuel _)
            W once A.offsets J J G Emits.sumElim W once E.offset J E.small_card (Emits.zero («k» :=
            0)) J
        let mk I receipt _ hI ⟨r⟩ := A.data.ext_emits
        exact ⟨I,_,hI,⟨{ r with
          dst_easy i j := r.dst_easy i j |>.weaken widen Set.subset_union_left le_rfl
              Set.subset_union_left
          amount_easy i j := r.amount_easy i j |>.weaken widen Set.subset_union_left le_rfl
              Set.subset_union_left
        }⟩⟩
        rintro (_|_|_) <;> simp [Starter.offsets,
            Int.recutExtra] <;> diag_bound s [A.small.cap]
        simp
        diag_bound s
        intro d
        cases d <;> simp [offset]
        diag_bound s
        rename_i d
        diag_bound s [show V E.gate.limit d natAbs ≤ s.D by
            rw [← Int.ofNat_le, Int.natCast_natAbs]; exact E.C.limit d]
        diag_bound s⟩
end Stage

open Starter Soup in
/-- Second cut completed. -/
theorem assemblyStep : CompressionImpliesPhaseB := by
  intro h
  let mk «T» hT := h (10^1400) recutIndex 10000 <| by decide
  use «T»
  rintro s hs A small ⟨f⟩
  have ve (A : Starter s) x :
    A.val x =
      ∑ᶠ p : {p // A.Allowed x p},
        2 ^ A.temperature p.val * T (∏ j : p.val, A.factor j.val : ) ℝ
  have aux {t} (m : Multiset A.Row) (f : A.Row → ℤ) (h : Q r V f r natAbs ≤ t) : (m.map
      f).sum.natAbs ≤ m.card * t
  apply Multiset.le_sum_of_subadditive _ le_rfl Int.natAbs_add_le _ |>.trans
  simpa using Multiset.sum_map_le_sum_map  _
    (f := Int.natAbs ∘ f) μ r _ h r
  have load m : Function.diagonalLoad F A.publicSum m ≤ Function.diagonalLoad F A.charges m + 3
  rw [publicSum_eq, load_sum_elim]
  exact Nat.add_le_add_left (Subtype.val_injective.card_le_card_of_injective _ |>.trans <|
      by simp ) _
  have agg (p : A.Profile) v :
    A.publicSum G p.jobsAggregate A.emit v = A.net p
  rw [Finset.jobsAggregate, map_sum]
  exact rfl.sum_congr μ j _ (v j).property.2.2.2
  have auxLemma (p : A.Profile)
    (hd : Capsule.key.Distinct p) v :
    A.Valid x G p.jobsAggregate A.emit v ↔ A.Allowed x p
  let m := p.jobsAggregate A.emit v
  have hm : A.Valid x m ↔ A.Admits x F A.publicSum m
  simp [Admits, Option.forall, publicExt, Scale.once, ite_apply, offsets, Int.recutExtra,
      publicThreshold, publicSum_eq, neg_le]
  use ν h ⟨h.charges,h.size,h.lo,h.hi⟩, by tauto

  rw [agg] at hm
  use ν h receipt hd J hm.mp h, ν h hm.mpr h.admits
  let := Fintype.ofFinite A.Key
  have : S «k» Function.diagonalLoad F A.publicSum G A.group m «k» ≤ s.recutQuota
  suffices S «k» Function.diagonalLoad _ ≤ 3 * A.sparsity m from
    this.trans <| Nat.mul_le_mul_left _ <| A.small.sparse x m h
  rw [Soup.sparsity, finsum_eq_sum_of_fintype, Finset.mul_sum]
  apply Finset.sum_le_sum
  intro «k» _
  split
  rename_i e
  simp [e, load_zero]
  apply load _ |>.trans
  grind [Function.diagonalLoad]
  let e : p ↪ A.Key := .«mk» _ hd
  have := Finset.sum_le_sum_of_subset w Finset.subset_univ Finset.univ.map e R this
  rw [Finset.sum_map] at this
  have hread j : A.group m F e j = A.emit .. := A.faithful.read hd ..
  simpa only [hread, emit, ν j (v j).property.2.2.2, ν j A.sorted_load (v j).property.1] using this
  unfold Soup.val
  rw [A.faithful.tally A.term _ F A.Allowed x (k True) (fun m h «k» hk => by
      let g := A.key.jobsFiber m «k»
      have hm : g.card ≤ s.recutBlock := A.small.group x m h «k»
      have h1 : OVal Function.diagonalLoad F A.publicSum g
      rw [Function.diagonalLoad, Nat.card_pos_iff]
      exact mk (.intro mk F .inr none (by simp [publicSum_eq, Int.recutExtra, g,hk])) inferInstance
      have h2 : Function.diagonalLoad F A.publicSum g ≤ s.packetLimit
      apply (load g).trans
      have h : Function.diagonalLoad F A.charges g ≤ g.card * s.recutFuel
      apply (Multiset.le_sum_of_subadditive _ load_zero.le load_add_le <| g.map A.charge).trans
      simpa using Multiset.sum_map_le_sum_map (g := s.recutFuel) (f := Function.diagonalLoad ∘
          A.charge) μ r _
          by
          let mk I receipt _ hI ⟨r⟩ := A.data.charge_emits
          choose f hf using fun a : {a // A.charge .. ≠ 0} => r.hit a.property
          apply Nat.card_le_card_of_injective f .. |>.trans
          simpa
          intro a b he
          grind
      diag_bound s [h,hm]
      have h3 : Q a X A.publicSum g a natAbs ≤ 2 ^ s.amountFuel
      rw [publicSum_eq]
      have : V A.exponent g natAbs ≤ 2 ^ s.amountFuel
      apply (aux g A.exp A.data.exp_small).trans
      diag_bound s [hm]
      rintro (a | _ | _| _) <;> simp only [Sum.elim_inl, Sum.elim_inr, Int.recutExtra]
      rw [Soup.charges, Pi.multiset_sum_apply, Multiset.map_map]
      apply (aux g _ ν r A.data.charge_emits.bound ..).trans
      diag_bound s [hm]
      simp
      diag_bound s [hm]
      simpa
      assumption
      let n : s.Index'
      use Function.diagonalLoad F A.publicSum g - 1
      omega
      let := A.publicCodec.order
      let q := A.publicSum g
      let := Fintype.ofFinite A.Public
      let  :=
        Fintype.orderIsoFinOfCardEq _ <| Nat.card_eq_fintype_card.symm.trans h1.sub_add_cancel.symm
      let f i := (this i |>.val, T ⟨q <| this i, h3 _⟩ s.amountFuel.Signed)
      have hf : Sparse.Sorted f := ⟨(this · |>.property), this.strictMono⟩
      have e : f.sparseSummary = q
      funext a
      by_cases ha : q a ≠ 0
      let mk i hi := this.surjective mk a ha
      simpa [f,hi] using hf.read i
      simp  [Function.sparseSummary, postAt_apply]
      rw [not_ne_iff.mp ha]
      apply Finset.sum_eq_zero
      intro i _
      have := hf.1 i
      grind

      let := A.data.row.option.order
      obtain ⟨v, hv, ev⟩ := g.exists_contents_eq (I := Fin _) <| by simpa
      use .«mk» «k» n f, rfl, ⟨v, hf, hv, μ r hr Multiset.mem_filter.mp <| ev ▸ hr, ev ▸
        e.symm⟩, ev) (μ _ this this.distinct) <| by simpa using auxLemma]
  apply finsum_congr
  intro p
  let (j : A.Job) := Fintype.ofFinite <| A.State j
  simp only [factor, finsum_eq_sum_of_fintype, Fintype.prod_sum, Int.cast_sum, Finset.mul_sum]
  apply Fintype.sum_equiv <| Equiv.subtypeUnivEquiv k trivial
  intro v
  rw [Soup.term, temperature, ← agg .., publicSum_eq,
    Finset.jobsAggregate, Soup.weights,←Multiset.coe_mapAddMonoidHom,map_sum,Multiset.prod_sum]
  rfl
  let B' : Starter s := .«mk» A small f
  have ht := (B'.data.row.option.easyId («w» := s.recutWidth) («k» := 0)).isSome.test
  have hw : Digits s.recutWidth B'.data.row.option.src u s.recutFuel ν x x.elim 1 B'.weight
  intro j
  apply ht.bitBy_cases (l:=s.recutFuel) (m:=0) J J |>.mono
  simp
  apply ((B'.data.weight_easy.comp get_present j) |>.mono <| by simp).congr
  simp [Option.forall]
  apply (Int.digitsConst 1 j).congr
  simp
  have hm : B'.data.key.option.Easy s.recutWidth B'.data.row.option.src u s.recutFuel F Option.map
      B'.key
  intro j
  apply ht.bitBy_cases (l:=s.recutFuel) (m:=0) J J |>.mono
  simp
  apply ((B'.data.key_easy.some.comp get_present j) |>.mono <| by simp).congr
  simp [Option.forall]
  apply (Codec.Easy.const none j).congr
  simp
  have he n : (B'.codec n).Easy s.recutWidth (B'.codec n).src 0 ν g g := Codec.easyId _
  have hp n i := (he n).fst.snd.apply i
  have hl n : V Codec.word _ Easy s.recutWidth V B'.codec n src 0 F B'.lab n :=
    ν t V V he n fst.fst.prod G hp n (n.recutTerminal.symm
        t).1 patch _ (n.recutTerminal.symm t).2
  have hr n i := (he n).snd.apply i
  choose «S» sm value using ν n (by
    apply ((B'.data.key_fast.prod <| .pi k B'.packet_fast).prod
      <| .pi k B'.data.row_fast.option).mono
    rw [Nat.card_fin <| Scale.recutBlock s]
    diag_bound s [Scale.Index'.slots_card n] : B'.codec n |>.Fast s.recutWidth <| s.B <|
        10^1100).slab
    w V hl n mono Nat.zero_le _ (by
      unfold Starter.wt
      simp  [Soup.weights, prod_contents]
      let localVal' := B'.codec n
      refine (Test.digitsIte (by
        let := s.B <| 10^980
        have hLocal : Test s.recutWidth localVal'.src this
          ν g B'.Sorted <| B'.job n g
        refine ((Test.all ν i V (hp n i).snd.eq_const (mk 0 Nat.zero_le _) not).and
            <| Test.all ν i Test.all ν j (Test.const («k» := 0) <| i < j).imp
            <| hp n i |>.fst.order_lt
                X hp n j fst).mono J |>.congr ν g J
        rw [Codec.len_signed]
        diag_bound s [Scale.Index'.slots_card n, B'.public_fast.len_le]
        simp [Subtype.ext_iff]
        rfl
        have hLocal' : Test s.recutWidth localVal'.src this ν g B'.Pure g.1.1 g.2
        refine (Test.all ν i (hr n i).isSome.test.imp
            <| V hm.comp G hr n i eq
              V he n fst.fst.some).mono J |>.congr ν g J
        simp
        diag_bound s [B'.data.row_fast.len_le, B'.data.key_fast.len_le]
        simp [Starter.Pure, contents]
        rw [forall_comm (α := B'.Row)]
        apply forall_congr'
        intro i
        cases g.2 i <;> simp
        have hLocal'' : B'.publicCodec.Emits s.recutWidth localVal'.src this
          ν g B'.publicSum <| contents g.2
        simp_rw [total_contents]
        have hb : B'.publicCodec.Emits s.recutWidth B'.data.row.option.src u F s.B (10^260) ν x
            x.elim 0 B'.publicRow
        apply ht.emitsBy_cases (l:=s.B (10^260)) (m:=0) .. |>.mono
        simp
        apply (((B'.data.charge_emits.sumElim <| LE.le.emits_extra 1 Nat.one_le_two_pow
          B'.data.exp_easy B'.data.exp_small).comp get_present).mono <| by simp; diag_bound s).congr
        rintro ⟨_|x,h⟩ _
        simp at h
        rfl
        apply Codec.Emits.zero.congr
        simp
        apply (Codec.Emits.sum ν i hb.comp <| hr n i).mono
        simp
        diag_bound s
        have hLocal''' : Test s.recutWidth localVal'.src this ν g B'.Ordered g.2
        apply (Test.all ν i Test.all ν j (Test.const («k» := 0) _).imp
            <| X hr n i order_le <| hr n j).mono
        simp
        diag_bound s [B'.data.row_fast.len_le]
        have hn : B'.publicCodec.Emits s.recutWidth localVal'.src this ν g -B'.summary (B'.job n g)
        refine (Codec.Emits.sum ν i Codec.Emits.single ((hp n i).fst.mono <| Nat.zero_le _)
          ((Codec.easy_signed_iff.mp (hp n i).snd).neg s.amountFuel (by grind)) J
              J).mono J |>.congr μ g a J
        intro g
        simp
        exact (g.1.2 _).2.property.trans <| Nat.pow_le_pow_right (by decide) (by grind)
        grind
        rw [← Nat.card_eq_fintype_card]
        diag_bound s [Scale.Index'.slots_card n]
        simp [Starter.summary, Function.sparseSummary, Finset.sum_apply, postAt_apply, Starter.job,
            ← Finset.sum_neg_distrib]
        congr with i
        grind
        apply V hLocal.and w hLocal'''.and hLocal'.and (((hLocal''.add hn).mono
          (k' := s.B <| 10^990) <| by diag_bound s).test_zero.congr k sub_eq_zero) mono
        diag_bound s [B'.public_fast.len_le] : Test s.recutWidth localVal'.src (s.B <| 10^1000)
          ν g B'.Pass ..)
        W Finset.prod_sign _ (μ i _ hw.comp
            <| hr n i) J
        <| Int.digitsConst («k» := 0) 0).mono J
      intro i _ g
      cases g.2 i with
      | none
      | some r => simpa [← Int.ofNat_le] using B'.weight_bound r
      simp
      diag_bound s) <| B'.wt_bound n
  obtain ⟨«C»⟩ := hT s hs «S» terminals_pos (ν n V sm n mono (by diag_bound s [n.isLt]) <|
      by diag_bound s)
  have spec j : V «S» j.index value F B'.bits j = B'.factor j
  apply (value ..).trans
  let := Fintype.ofFinite <| B'.Field j.index
  let := Fintype.ofFinite B'.Vec
  rw [finsum_eq_sum_of_fintype, Fintype.sum_prod_type,
    Finset.sum_eq_single_of_mem (j.key, j.packets) <| Finset.mem_univ _]
  simp  [Starter.lab, Starter.job, Starter.wt]
  exact Starter.sum_mask ..
  rintro _ _ h
  refine Finset.sum_eq_zero μ v _ ite_eq_right ν e J
  change B'.bits ⟨_, j.index, _⟩ = _ at e
  have read i := Eq.patch_injective _ F funext ν b by
      simpa [Starter.bits,Starter.word] using e.congrFun F j.index.recutTerminal (i,b)
  have := read 0
  exact h <| Prod.ext (by grind) (by grind)
  let «E» : Stage B' := .«mk» «S» spec «C»
  refine ⟨E.output, J, E.fast, ν x J⟩
  change s.recutVolume * s.B 1 ≤ _
  diag_bound s
  rw [E.value_eq]
  let := Fintype.ofFinite B'.Job
  rw [show 1/4 = Nat.diagonalErr 2 by norm_num [Nat.diagonalErr], ve B', Stage.value,
    finsum_eq_sum_of_fintype, finsum_eq_sum_of_fintype]
  refine Near.sum_budget («k» := s.recutVolume) (n := s.recutVolume * s.B 1) J (by
      rw [Finset.card_univ, ← Nat.card_eq_fintype_card]
      have auxLemma {«C» } {c : Codec «C»} {«w» «k» } (h : c.Fast «w» «k») :
        Nat.card «C» ≤ eK «k»
      have := c.encNat.injective.card_le_card_of_injective _
      simp at this
      exact this.trans <| h.len_le.pow_le_pow_right <| by decide
      let «R» := B'.Key × s.packetLimit.Fin × s.packetLimit.Fin × B'.Packet
      let code (p : B'.Profile) : Multiset «R» :=
        ∑ j : p, S i {(j.val.key, j.val.index, i.castLE j.val.index.isLt, j.val.packets i)}
      have sub (p q : {p // B'.Allowed x p}) (he : code p = code q) : p.val ⊆ q.val
      rintro ⟨«k», n, v⟩ hp
      have mem i : («k», n, i.castLE n.isLt, v i) ∈ code q
      rw [← he]
      simp [code,Multiset.mem_sum,-Subtype.exists,-Prod.mk.injEq]
      exact receipt G .«mk» _ hp i rfl
      simp [code,Multiset.mem_sum,-Subtype.exists] at mem
      let receipt ⟨⟨l,m,«w»⟩,hq⟩ d e := mem 0
      cases d
      cases e.1
      have eq i : v i = «w» i
      let receipt j a e := mem i
      have  := q.property.distinct a.symm
      subst j
      simpa using e.2
      rwa [funext eq]
      let tgt := {m : Multiset «R» // m.card ≤ s.recutQuota}
      let : Finite tgt := s.recutQuota.finite_of_cardBound μ _ h h
      let enc (p : {p // B'.Allowed x p}) : tgt
      use code p.val
      simpa [code, Finset.capsuleVolume] using p.property.volume
      apply (Nat.card_le_card_of_injective enc names p q e Subtype.ext
        <| Finset.Subset.antisymm (sub p q G congrArg Subtype.val e)
          <| sub q p G congrArg Subtype.val e.symm).trans
      apply Nat.card_le_card_of_injective _ X Multiset.encoderOfCardBound s.recutQuota (μ _ h
          h) injective
          |>.trans
      let := Fintype.ofFinite B'.Key
      let := Fintype.ofFinite B'.Packet
      simp [«R»]
      simp only [← Nat.card_eq_fintype_card]
      diag_bound s [auxLemma B'.data.key_fast, auxLemma B'.packet_fast]) <| by diag_bound s
  intro p _
  simp_rw [← E.spec]
  exact E.C.near _ F B'.sum_terminals p.property _ _ <| (by
      simpa [Starter.temperature, Starter.hot, Starter.publicExt, Scale.once, ite_apply,
          Starter.offsets, Int.recutExtra, Soup.publicThreshold] using p.property.admits (.inr <|
          some true))
