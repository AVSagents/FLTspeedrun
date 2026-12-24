import OAI.NumberTheory.Transcendence.Tensor.Diagonal.DiskBasic
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.GrammarSpec
-- From OAI/NumberTheory/Transcendence/Tensor/Diagonal/GrammarProject.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Projections of soup languages

A projection is a map forgetting some of the information on a record. It
maps balanced configurations upstairs to balanced configurations downstairs.
Fibers can therefore be studied over one fixed panel. An equivalence criterion
is unique liftability, which simplifies annotation by deterministic certificates.
We apply this in particular to "decks": knits with an extra layer of
numerical states.
-/
-- From OAI/NumberTheory/Transcendence/Tensor/Diagonal/GrammarZipper.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Programming assemblies of windows

We have a collection of connected windows with sockets on their boundaries.
We want to assemble windows (allowing repeated copies) subject to boundary
balance. This can itself be done in a soup language. Turn each window into
many records (one per vertex); we program the sockets so that every window
necessarily appears as a unit.

We prove:

* Pack the records of given window types, with multiplicity; if boundary balance
  holds, choose a wiring on boundaries, glue, and match all sockets.
* Conversely every balanced multiset is of this form.
* If moreover one doesn't repeat a window type, and boundary sockets are
  injective, then so are all sockets.

We also factor a configuration's numerical weight over a glued family.

These are abstract formulations of the "zipper" for diagonal compression.
See `Replace` for application to windows substituting for others in a disk.
-/
noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
section
variable {b D}

/-- Area potential, additively summed over records (temperature is its log). -/
def Knit.mass (L : Knit b D) (base : ℕ) (m : Multiset L.R)  := m.map (base ^ L.heat ·) |>.sum

/-- A projection. -/
structure Knit.Proj (U L : Knit b D) where
  forget : U.R → L.R
  terminal r : L.terminal F forget r = U.terminal r
  bit r : L.bit F forget r = U.bit r
  charge r : L.charge F forget r = U.charge r
  heat r : L.heat F forget r = U.heat r
  compatible {r s i j }
    : U.sock r i = X U.sock s j swap → L.sock F forget r i = X L.sock F forget s j swap
namespace Knit.Proj
variable {U L : Knit b D} {«V»} (p : U.Proj L)

variable {x}

@[simp] theorem cost_map m : L.cost F m.map p.forget = U.cost m := by
  simp [cost, p.charge]

@[simp] theorem mass_map base m :
    L.mass base F m.map p.forget = U.mass base m := by simp [mass, p.heat]

theorem valid_iff {m } : U.Valid x m ↔ Bal U.sock m ∧ L.Valid x F m.map p.forget := by
  constructor
  intro receipt h hr he
  use h
  constructor
  obtain ⟨«W», _, f, rfl⟩ := m.exists_tab
  let mk _ hG := bal_tab.mp h
  rw [Multiset.map_tab, bal_tab]
  exact mk _ (p.compatible <| hG ·)
  all_goals simp_all [roots, Exposes, p.terminal, p.bit]
  rintro h ⟨_, hr, he⟩
  use h <;> simp_all [roots, Exposes, p.terminal, p.bit]
variable (c : U.Cfg x)
def cfg : L.Cfg x := mk _ p.valid_iff.mp c.valid |>.2
@[simp] theorem rows_cfg : V p.cfg c rows = c.rows.map p.forget := rfl

/-- Lift assignments over one graph realization correspond bijectively
to the configurations over the projected one. -/
theorem equiv_fiber [Finite «V»] c {f } (hf : Function.multisetTab f = c.rows)
    {«G» : Map «V»} : G.Match G Function.onPorts L.sock f → ∃ e : {g  // (Q v p.forget F g v = f v)
        ∧ G.Match G Function.onPorts U.sock g} ≃
           {«u» : U.Cfg x // p.cfg «u» = c},
       Q g (e g).1.rows = Function.multisetTab g.1 := by
  intro hm
  have hv g (hg : Q v p.forget F g v = f v) :
      U.Valid x F Function.multisetTab g ↔ G.Match ..
  rw [p.valid_iff, Multiset.map_tab, funext hg, hf, and_iff_left c.valid, bal_tab]
  refine ⟨J, (by tauto)⟩
  intro mk H h
  have : H.Match F L.sock.onPorts (p.forget <| g ·) := (p.compatible <| h ·)
  rw [funext hg] at this
  rwa [hm.unique this <| c.valid.sock_inj hf]
  use Equiv.ofBijective (ν g ⟨mk _ hv _ g.2.1 |>.mpr g.2.2, J⟩) J, k rfl
  apply Cfg.ext
  change (Function.multisetTab _).map _ = _
  rw [Multiset.map_tab, funext g.2.1, hf]
  constructor
  intro g g' h
  apply Subtype.ext
  apply Function.Injective.tab_ext F c.valid.inj hf g.2.1 g'.2.1
  exact congrArg (Subtype.val · |>.rows) h
  intro mk «u» hu
  let receipt g hg hf' := Eq.exists_tab_of_map_eq <| congrArg Cfg.rows hu |>.trans hf.symm
  use receipt g hf' hv _ hf' |>.mp <| hg.symm ▸ u.valid, Subtype.ext <| Cfg.ext hg

end Knit.Proj

/-- A value-preserving refinement of a kit. -/
structure Kit.Refines (U L : Kit b D) extends U.toKnit.Proj L.toKnit where
  wt r : L.wt F forget r = U.wt r
  bijective x : Function.Bijective <| toProj.cfg (x := x)
namespace Kit.Refines
variable {I} [Fintype I] {b : I → ℕ} {U L : Q i Kit F b i D}

end Kit.Refines

/-! ## Economical coding of sockets -/

/-- Equivalence of socket markings. -/
def SameMatches {«X» K K' : Type} (s : «X» → Port → Socket K) (t : «X» → Port → Socket K')  :=
  ∀ {x i y j}, s x i = X s y j swap ↔ t x i = X t y j swap

/-- Recode sockets as number pairs. Sockets appearing on records
satisfying predicate `P` are allocated codes first. -/
theorem _root_.Function.recode {«X» K } [Finite «X»] (s : «X» → Port → Socket K) («P» : «X» → Prop)
    :
    E t SameMatches s t ∧
      (Q x Q i Max.max (t x i).1 (t x i).2 < Nat.card «X» * 16) ∧
      Q x «P» x → Q i Max.max (t x i).1 (t x i).2 < Nat.card {x // «P» x} * 8 := by
  have auxLemma {«X» Y K } [Finite «X»] [Finite Y] (f : «X» → K) (g : Y → K) :
    E enc Set.InjOn enc F Set.range f ∧
      (Q x enc F f x < Nat.card Y + Nat.card «X») ∧
      Q y enc F g y < Nat.card Y
  classical
  let := X Equiv.sumCongr F Finite.equivFin Y F Finite.equivFin «X» trans finSumFinEquiv
  let «P» «k» n := E i i.elim g f = «k» ∧ V this i val = n
  let enc «k» := if h : E n «P» «k» n then Nat.find h else 0
  have first i : «P» G i.elim g f F enc G i.elim g f ∧
      enc G i.elim g f ≤ F this i
  have : «P» .. := receipt i rfl rfl
  unfold enc
  rw [dif_pos (.intro _ this)]
  use Nat.find_spec _, Nat.find_min' _ this
  refine ⟨enc, J, ν x (first <| .inr x).2.trans_lt V this _ isLt,
    ν y (first <| .inl y).2.trans_lt X Finite.equivFin Y y isLt⟩
  rintro _ ⟨x,rfl⟩ _ ⟨y,rfl⟩ he
  let receipt i hi ei := first F .inr x |>.1
  let receipt j hj ej := first F .inr y |>.1
  obtain rfl := w this.injective Fin.ext w ei.trans he.trans ej.symm
  simp_all
  let f (z : «X» × Port × Bool) :=
    if z.2.2 then s z.1 z.2.1 |>.1 else s z.1 z.2.1 |>.2
  let mk enc receipt hi ha he := auxLemma f fun z : Subtype «P» × Port × Bool => f (z.1,z.2)
  simp at ha he
  refine ⟨μ x i (enc (s x i).1, enc (s x i).2), J, J, J⟩
  intro x i y j
  have h x i : (s x i).1 ∈ Set.range f := ⟨(x,i,true),rfl⟩
  have g x i : (s x i).2 ∈ Set.range f := ⟨(x,i,false),rfl⟩
  grind [Set.InjOn]
  intro x i
  have : Nat.card F Subtype «P» ≤ Nat.card «X» :=
    Subtype.val_injective.card_le_card_of_injective _
  apply X max_lt (ha x i).2 (ha x i).1 trans_le
  omega
  exact names x hx i max_lt (he x hx i).2 (he x hx i).1

/-! ## Numerical layers -/

def Socket.pair {K L : Type} : Socket K → Socket L → Socket (K × L) :=
  μ s t ((s.1, t.1), (s.2, t.2))

theorem Socket.pair_swap {K L } {a c : Socket K} {b d : Socket L} :
    a.pair b = V c.pair d swap ↔ a = c.swap ∧ b = d.swap := by
  simp [ Prod.ext_iff]
  tauto

/-- A two-layer kit. Bottom layer is the structure; the remaining
freedom is the choice of local states on that structure. -/
structure Deck b D extends Knit b D where
  rule : «R» → LocalRule
  cheap r s : |V rule r wt s| ≤ 1
namespace Deck
variable (L : Deck b D)

def full : Kit b D where
  «R» := (r : L.R) × V L.rule r state
  terminal «w» := L.terminal «w».1
  bit «w» := L.bit «w».1
  K := L.K × ℕ
  sock «w» i := Socket.pair G L.sock «w».1 i <| L.rule «w».1 |>.msg «w».2 i
  pos := L.pos
  sound := by
    intro «V» _ hne «G» f hm hr
    let g v := f v |>.1
    let mk hi hp := L.sound hne «G» g (ν d Socket.pair_swap.mp F hm d) <| by
     simpa  using
      hr
    use names d e h hi <| congrArg (ν p (p.1.1,p.2.1)) h
    assumption
  charge «w» := L.charge «w».1
  heat «w» := L.heat «w».1
  wt «w» := L.rule «w».1 |>.wt «w».2
  cheap «w» := L.cheap ..

def proj : L.full.toKnit.Proj L.toKnit where
  forget «w» := «w».1
  terminal _ := rfl
  bit _ := rfl
  charge _ := rfl
  heat _ := rfl
  compatible h := Socket.pair_swap.mp h
variable {«V» : Type}

variable {x}

/-- Aggregate weight at a structural configuration. -/
def weight (c : L.Cfg x)  := ∑ᶠ «u» : {«u» // L.proj.cfg «u» = c}, L.full.weight «u».1.rows

open Classical in
theorem weight_eq [Finite «V»] (c : L.Cfg x) {f }
    (hf : f.multisetTab = c.rows) {«G» : Map «V»} (hm : G.Match F L.sock.onPorts f) :
    L.weight c =
      ∑ᶠ s ,
        if G.Match <| Function.messages _ s then
          ∏ᶠ v, V L.rule F f v wt F s v
        else 0 := by
  let mk e he := L.proj.equiv_fiber c hf hm
  let lift (s : {s  //
    G.Match <| Function.messages _ s}): {g // (Q v L.proj.forget F g v = f v)
        ∧ G.Match F L.full.sock.onPorts g}
  use ν v mk F f v s.1 v
  constructor
  tauto
  exact ν d Socket.pair_swap.mpr mk F hm d s.2 d
  let := Fintype.ofFinite «V»
  rw [weight, ← finsum_comp_equiv F X Equiv.ofBijective _ (by
    constructor
    intro s t h
    ext v
    exact eq_of_heq F Sigma.mk.inj W congrArg Subtype.val h v
    intro receipt g hg h
    obtain ⟨s,rfl⟩ : ∃ s : Q v V L.rule F f v state, g = (⟨_, s ·⟩) := funext hg ▸ .intro _ rfl
    exact .intro ⟨s, ν d Socket.pair_swap.mp F h d |>.2⟩ rfl : Function.Bijective lift) trans e]
  simp_rw [← finsum_eq_if, ← finsum_subtype_eq_finsum_cond]
  congr with s
  erw [he, Kit.weight, Multiset.map_tab, finprod_eq_prod_of_fintype]
  rfl
end Deck

/-! ## Disintegration over projected configurations -/

open Classical

variable {I : Type} [Fintype I]
  {«X» Y : I → Type} [Fintype.Each «X»] [Fintype.Each Y]

theorem Grammar.sum_pi_fiber {«R» } [AddCommMonoid «R»]
    (π : Q i Y i → «X» i) (g : _ → «R») :
    S y g y = ∑ x : Q i «X» i, ∑ y : Q i {y // π i y = x i}, g (y · |>.1) := by
  rw [← (Equiv.sigmaFiberEquiv (μ y i π i (y i))).sum_comp, Fintype.sum_sigma]
  congr with x
  exact Fintype.sum_equiv ⟨μ y i mk _ F congrFun y.2 i, ν y mk _ funext (y · |>.2), k rfl, k rfl⟩ _
      _ k rfl

def CostGate.coeff : CostGate D → ℤ → (D → ℤ) → ℝ :=
  names «C» j q if C.Accept j q then 2 ^ C.exponent j q else 0

/-- Regroup the bundle value by structural configurations. -/
theorem Deck.bundle_eq {b : I → ℕ} (L : Q i Deck ..) («C» : CostGate D)
    (x : Q i Fin F b i → Bool) j :
    «C».bundleValue (L · |>.full) x j =
      ∑ c : Q i L i |>.Cfg <| x i,
        C.coeff j (S i V L i cost V c i rows) * ∏ i, V L i weight F c i := by
  rw [CostGate.bundleValue, Grammar.sum_pi_fiber (π := (L · |>.proj.cfg))]
  congr with c
  simp_rw [Deck.weight, finsum_eq_sum_of_fintype]
  rw [Fintype.prod_sum, Int.cast_sum, Finset.mul_sum]
  congr with «u»
  have hc i  := by
    simpa using congrArg (ν c L i |>.cost c.rows) («u» i).2.symm
  simp  [hc, CostGate.coeff, ite_mul]
end
open Function
variable {K «X» «V» «W» I : Type} {b}

open Map in
/-- Transfer soundness across presentations. -/
theorem Map.Match.transfer [Finite «V»] [Finite «W»] {«G» : Map «V»} {H : Map «W»}
    {sock : «X» → Port → Socket K} {f g }
    (hf : G.Match F sock.onPorts f) (hg : H.Match F sock.onPorts g)
    (he : f.multisetTab = g.multisetTab) {terminal : «X» → Option F Fin b} : Injective F
        sock.onPorts f → G.Panel (terminal ∘ f) → Injective F sock.onPorts g ∧ H.Panel (terminal ∘
        g) := by
  intro hi hp
  let mk e he := Multiset.tab_eq_iff.mp he.symm
  replace he := funext he
  subst g
  have : Injective <| sock.onPorts f ∘ Function.onDart e
  apply hi.comp
  intro
  simp
  refine hg.unique (by intro d; simpa [Map.rename, Function.onDart] using hf _ : (G.rename
      e.symm).Match (sock.onPorts f ∘ onDart e))  this ▸ mk this J
  refine ⟨J, ν i receipt w e.symm hp.root i J J, J, J⟩
  unfold Preconn
  simp only [e.symm.surjective.forall]
  intro x y
  apply hp.preconn .. |>.map e.symm
  intro d
  simpa [Map.rename] using G.rename e.symm |>.reach_flip (e.symm d.1, d.2)
  simpa using hp.terminal_root i
  intro «w» hw
  rw [← hp.eq_root hw, e.symm_apply_apply]
  intro «w» hw
  simp [Map.rename,  hp.stub _ hw]
  intro r hr
  have hd := hp.disk_of _ hr
  intro «u» hu
  have : Function.totalArea («u» ∘ Function.onDart e.symm) = «u».totalArea := finsum_comp_equiv
      e.symm (f :=
      «u».vertexArea)
  rw [← this]
  simpa [Function.comp_def, Function.onDart] using hd («u» ∘ Function.onDart e.symm) ⟨ν v hu.sum _,
      μ d
      hd by
    simpa [Map.rename] using hu.neg (e.symm d.1,d.2) (by
      simp at *
      rintro x he hp
      apply hd x
      simp [he,hp])⟩

theorem Bal.count_eq [DecidableEq «X»] {sock : «X» → Port → Socket K}
    {m } (h : Bal sock m) {x y p q } : (Q z Q i sock z i = sock x p → z = x ∧ i = p) →
        (Q z Q i sock z i = sock y q → z = y ∧ i = q) → sock y q = X sock x p swap → m.count x
        = m.count y :=
  by
  intro hx hy he
  classical
  obtain ⟨«V»,_,f,rfl⟩ := Multiset.exists_tab m
  have aux {x p} (hx : Q y Q q sock y q = sock x p → y = x ∧ q = p) :
    (sockets sock f.multisetTab).count G sock x p = f.multisetTab.count x
  simp only [sockets_tab, Multiset.count_tab]
  exact Nat.card_congr {
    toFun d := mk d.1.1 by grind
    invFun i := mk (i.1,p) by grind
    left_inv d := by grind
  }
  rw [← aux hx, ← aux hy, he]
  simpa [show Multiset.map Prod.swap _ = _ from h] using (Function.sockets sock
      f.multisetTab).count_map_eq_count' Prod.swap Prod.swap_injective (sock x p).swap

/-- Matching on an index set. -/
def _root_.Function.diagonalFits (φ : I → I) (s : I → Socket K)  := Q i s F φ i = V s i swap
namespace Window
variable {«k» : I → ℕ}
open Map (embedDart)
variable {n } («w» : Window b n)

def Inside (s : Dart w.V → Socket K)  :=
  ∀ d ∉ Set.range w.stub , s F w.G.flip d = V s d swap

theorem flip_out {d } : d ∉ Set.range w.stub →
    w.G.flip d ∉ Set.range w.stub :=
  fun hd mk s h => hd mk s by
      simpa [w.fixed] using congrArg w.G.flip h

/-- Type of stubs, given family of window arities. -/
abbrev _root_.Function.Stubs («k» : I → ℕ) := (i : I) × Fin F «k» i
variable («w» : Q i Window b F «k» i)

/-- Vertices of a family of windows. -/
abbrev Vert := (i : I) × V «w» i «V»
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Dart.windowInc i : Dart V «w» i «V» →
    Dart F Vert «w» := embedDart («V» := («w» · |>.«V»)) i

theorem embedStub_injective : Injective <| Sigma.windowEmbedStub «w» := by
  rintro ⟨i,s⟩ ⟨j,t⟩ h
  have : i = j := congrArg (·.1.1) h
  subst j
  congr
  apply «w» i |>.inj
  simpa [Sigma.mapEmbedStub, Prod.ext_iff] using h

/-- Identify a recognizable boundary. -/
theorem stub_bijective {p : Dart F Vert «w» → Prop}
    (hp : Q i Q d p G embedDart i d ↔ d ∈ Set.range V «w» i stub) :
    ∃ e : «k».Stubs ≃ Subtype p, Q s ↑ F e s = Sigma.windowEmbedStub «w» s := by
  use Equiv.ofBijective (ν s mk F s.windowEmbedStub «w» hp .. |>.mpr mk _ rfl) J, k rfl
  use names _ _ h embedStub_injective «w» <| congrArg Subtype.val h
  intro mk ⟨⟨i, v⟩, p'⟩ h
  let mk s he := hp i (v,p') h
  use .«mk» i s
  apply Subtype.ext
  simp [Sigma.mapEmbedStub, he]

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.InBal.inBal_boundary [Finite I] {s :
    Dart F Vert «w» → Socket K}
    (p : Socket K → Prop) (hp : Q «k» p k.swap ↔ p «k»)
    (h : Q i Q d p F s G embedDart i d ↔ d ∈ Set.range V «w» i stub) (hb : InBal s.multisetTab) :
    InBal <| Function.multisetTab <| s ∘ Sigma.windowEmbedStub «w» := by
  classical
  have : InBal <| s.multisetTab.filter p
  rw [InBal]
  nth_rw 2 [← hb]
  rw [Multiset.filter_map]
  simp_all [Prod.swap]
  rw [Multiset.filter_tab] at this
  let mk e he := stub_bijective «w» (p := p ∘ s) h
  convert this
  exact Multiset.tab_eq_iff.mpr mk e by simp_all

-- 72
theorem match_glue_iff (φ : «k».Stubs → «k».Stubs) (hinv : φ.Involutive)
    (s : Dart F Vert «w» → Socket K) :
    X hinv.windowGlue «w» φ Match s ↔
      (Q i «w» i |>.Inside <| s ∘ Dart.windowInc «w» i) ∧ φ.diagonalFits (s ∘ Sigma.windowEmbedStub
          «w») := by
  constructor
  intro h
  constructor
  intro i d hd
  simpa  [hinv.flip_other «w» φ i d hd] using! h <| embedDart i d
  intro p
  simpa  [Function.Involutive.windowGlue, Sigma.windowEmbedStub, Map.join_flip_stub] using! h Res
      Sigma.windowEmbedStub
  intro mk hi hf
  refine Map.stub_cases («w» · |>.stub) J J
  intro p
  simpa [Function.Involutive.windowGlue, Sigma.windowEmbedStub, Map.join_flip_stub] using hf p
  intro i d hd
  simpa [P P Involutive.flip_other _ hd] using hi i d hd
end Window
namespace Grammar.Zipper
open Window

variable {«T» : Type} {«k» : «T» → ℕ} («w» : Q t Window b F «k» t)
  (edge : Q t Fin F «k» t → Socket K)

/-- All records of a given window type. A record *is* a type-vertex pair. -/
def rows (t : «T») : Multiset <| Vert «w» := Function.multisetTab <| Sigma.mk t
abbrev Key (K : Type) := Dart F Vert «w» ⊕ K
def external (s : Socket K) : Socket <| Key «w» K := (.inr s.1, .inr s.2)

open Classical in
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Dart.zipperSocket t d   :=
  if h : d ∈ Set.range V «w» t stub then
    external «w» <| edge t h.choose
  else
    (.inl G d.windowInc «w» t, .inl <| Dart.windowInc «w» t <| «w» t |>.G.flip d)
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Window.Vert.zipperSock (r : Vert «w») (p
    : Port)  := Dart.zipperSocket «w» edge r.1 (r.2, p)

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Dart.zipperInside t : «w» t |>.Inside
    <| Dart.zipperSocket «w» edge t := by
  intro d hd
  simp [Dart.zipperSocket, hd, «w» t |>.flip_out hd]

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Dart.socket_unique t d (hd : d ∉
    Set.range V «w» t stub)
    r p : Vert.zipperSock «w» edge r p = d.zipperSocket «w» edge t → r = ⟨t,d.1⟩ ∧ p = d.2 := by
  grind [Dart.zipperSocket, Vert.zipperSock, external]

/-- Leader of a window. -/
def leader (t : «T») : Vert «w» := .«mk» t Classical.ofNonempty

open Classical in
/-- Regroup whole windows. -/
def _root_.Multiset.zipperPack (m : Multiset <| Vert «w»)  :=
  (m.filter ν r leader «w» r.1 = r).map Sigma.fst
open Classical

theorem count_pack m t :
    (Multiset.zipperPack «w» m).count t = m.count G leader «w» t := by
  rw [Multiset.zipperPack, Multiset.count_map, Multiset.filter_filter,
      Multiset.count_eq_card_filter_eq]
  apply congrArg Multiset.card
  apply Multiset.filter_congr
  intro r _
  grind [leader]

theorem count_flat (m : Multiset «T») r :
    (m.bind <| rows «w»).count r = m.count r.1 := by
  induction m using Multiset.induction_on
  simp
  rename_i t _ ih
  rw [Multiset.cons_bind, Multiset.count_add, ih, add_comm,
      Multiset.count_cons, rows, Multiset.count_tab]
  let mk s v := r
  split
  rename_i h
  subst t
  simp
  simp_all [ne_comm]

@[simp] theorem pack_flat m : Multiset.zipperPack «w» w m.bind rows «w» = m := by
  rw [Multiset.ext]
  intro
  rw [count_pack, count_flat]
  rfl

theorem flat_pack {m } : Bal G Vert.zipperSock «w» edge m → V m.zipperPack «w» bind F rows «w» = m
    := by
  have auxLemma {n } («w» : Window ..) {«P» : Dart w.V → Prop}
    (hs : «P».Each w.stub) (ho : ∀ d ∉ Set.range w.stub , «P» d) d : «P» d
  grind
  intro h
  ext ⟨t,v⟩
  rw [count_flat, count_pack]
  apply «w» t |>.conn .. |>.const ν v m.count _
  refine auxLemma F «w» t ν i by rw [«w» t |>.fixed] μ d hd J
  have := «w» t |>.flip_out hd
  refine h.count_eq J J <| d.zipperInside «w» edge t hd
  all_goals grind [Dart.zipperSocket, Vert.zipperSock, external]

/-! ### Presenting a family -/

variable (f : I → «T»)
abbrev windows i  := «w» <| f i
abbrev present (v : Vert <| windows «w» f) : Vert «w» := mk _ v.2

theorem tab_present [Finite I]: Function.multisetTab G present «w» f = f.multisetTab.bind F rows
    «w»:= by
  rw [Multiset.tab_sigma, Multiset.bind, Multiset.map_tab]
  rfl
abbrev _root_.Sigma.zipperStubs (s : Function.Stubs ν i «k» _) := edge F f s.1 s.2

theorem sock_stub s :
    Function.onPorts G Vert.zipperSock «w» edge G present «w» f G Sigma.windowEmbedStub _ s =
      external «w» G s.zipperStubs edge f := by
  let t := f s.1
  have : V «w» t stub s.2 ∈ Set.range _ := .intro _ rfl
  change Dart.zipperSocket «w» edge t (V «w» t stub s.2) = _
  rw [Dart.zipperSocket, dite_eq_left this, «w» t |>.inj this.choose_spec]

theorem _root_.Function.Involutive.matches_glue {φ }
    (hinv : φ.Involutive) : Function.diagonalFits φ G Sigma.zipperStubs edge f → X hinv.windowGlue
        _ φ Match G Function.onPorts G Vert.zipperSock «w» edge G present «w» f := by
  intro hφ
  rw [match_glue_iff]
  use ν i Dart.zipperInside «w» edge _
  intro s
  simp  [ sock_stub, hφ s]
  rfl

end Grammar.Zipper
/-! ### Factorization of numerical values -/
namespace Window
variable {«k» : I → ℕ} («w» : Q i Window b F «k» i)
open Classical

/-- One outgoing symbol per stub suffices. The incoming symbol is read
from the other end of the wire, even when the wire is a loop. -/
abbrev Boundary (_φ : «k».Stubs → «k».Stubs) l := «k».Stubs → Fin eK l

def Boundary.get {φ : «k».Stubs → «k».Stubs} {l } (y : Boundary φ l)
    i (s : Fin <| «k» i) : Socket ℕ := (y mk i s, y <| φ mk i s)

/-- Open partition function on one window. -/
def part {n } («W» : Window b n) (r : W.V → LocalRule) : (n.Fin → Socket ℕ) → ℤ :=
  W.G.partition r W.stub
variable [Fintype I]

theorem _root_.Function.Involutive.windowFactor {φ : «k».Stubs → «k».Stubs} (hinv : φ.Involutive)
    {l } (r : Vert «w» → LocalRule)
    (h : Q v r v |>.Small l) :
    (∑ᶠ s : (v : Vert «w») → r v |>.state,
      if X hinv.windowGlue «w» φ Match G Function.messages r s then
        ∏ᶠ v, V r v wt F s v
      else 0)
    = ∑ y : Boundary φ l, ∏ i, V «w» i part (r ⟨i,·⟩) F y.get i := by
  have auxLemma
    s  (hsmall : Q d (s d).1 < eK l) (r : ℤ) :
    (if Involutive.windowGlue «w» φ hinv |>.Match s then r else 0) =
      ∑ y : Boundary ..,
        if Q i «w» i |>.G.Matched V «w» i stub F y.get i <| s ∘ Dart.windowInc «w» i
        then r else 0
  split
  rename_i hm
  let mk hi hf := Res match_glue_iff hm
  let : Boundary φ l := (⟨_,hsmall <| Sigma.windowEmbedStub «w» ·⟩)
  rw [Fintype.sum_eq_single this]
  exact (ite_eq_left ν i mk F hi i ν j Prod.ext rfl (congrArg Prod.fst <| hf mk i j).symm).symm
  exact μ z hz ite_eq_right ν h hz F funext ν d Fin.ext X congrArg Prod.fst F V h d.1 leg d.2 symm
  rename_i hm
  symm
  refine Finset.sum_eq_zero μ this _ ite_eq_right ν h hm J
  refine match_glue_iff .. |>.mpr ⟨(h · |>.flip), ν d J⟩
  exact (h (φ d).1 |>.leg (φ d).2).trans <| by
    simp [Boundary.get, hinv d]
    exact congrArg Prod.swap (h d.1 |>.leg d.2).symm
  let (i : I) := Fintype.ofFinite V «w» i «V»
  let (v : Vert «w») := Fintype.ofFinite V r v state
  rw [finsum_eq_sum_of_fintype]
  simp_rw [ν s auxLemma F r.messages s ν d h d.1 |>.fst ..]
  rw [Finset.sum_comm]
  congr with this
  simp_rw [part, Map.partition_eq]
  rw [Fintype.prod_sum]
  apply Fintype.sum_equiv <| Equiv.piCurry μ i v r ⟨i,v⟩ |>.state
  intro
  rw [Fintype.prod_ite_zero, finprod_eq_prod_of_fintype, Fintype.prod_sigma]
  congr!

end Window

/-! ### Terminal and cost statistics on assemblies -/

variable {Y D : Type}
namespace Knit
variable (L : Knit b D) {x}

/-- Count terminal occurrences, regardless of their input bits. -/
def terms (m : Multiset L.R) := S i Multiset.count F some i F m.map L.terminal

variable (m : Multiset «X»)

theorem exposes_bind f :
    L.Exposes x F m.bind f ↔ Local i m L.Exposes x <| f i := by grind [Exposes, Multiset.mem_bind]

end Knit
/-! ### Counting soups and tuples of soups -/
namespace Grammar
section
variable [Finite «X»]

theorem finite_card_list {f : Y → List «X»} (hf : Injective f)
    {n } (hn : Q y V f y length ≤ n) : Finite Y ∧ Nat.card Y ≤ u F Nat.card «X»^n := by
  let read y (i : Fin n) := (f y)[i.val]?
  have : Injective read
  intro y z h
  apply hf
  apply List.ext_getElem?
  intro i
  by_cases he : i < n
  exact congrFun h mk i he
  grind
  use Finite.of_injective _ this
  simpa [Nat.card_fun] using Nat.card_le_card_of_injective _ this

end

variable [Fintype I]

/-- Count tuples of soups with bounded total length. -/
theorem card_soups {«Z» : I → Type} [Finite.Each «Z»]
    {m } (hm : Q i Nat.card F «Z» i ≤ m) {f : Y → Multiset.Each «Z»} (hf : f.Injective)
    {n } (hn : Q y S i X f y i card ≤ n) : Nat.card Y ≤ B m 2^ B n F Fintype.card I := by
  let key i  := Finite.equivFin _ |>.toEmbedding.trans w Fin.castLEEmb hm i
  let g := μ y i (f y i).map (key i) |>.toList
  have hg : Injective g := by
    intro y z h
    refine hf <| funext ν i Multiset.map_injective V key i injective J
    simpa [g] using congrArg Multiset.ofList F h.congrFun i
  let enc (is : List I) y := is.flatMap ν i X g y i map some ++ [none]
  have read is y z (h : enc is y = enc is z) : Local i is g y i = g z i
  induction is
  simp
  rename_i ih
  simp [enc] at h
  have aux {a b : List (Fin m)} {c d} : a.map some ++ none :: c = b.map some ++ none :: d → a = b ∧
      c = d
  intro h
  induction a generalizing b <;> cases b <;> grind
  let mk h₁ h₂ := aux h
  simpa using And.intro h₁ <| ih h₂
  rw [show m + 2 = u w Nat.card Option (Fin m) by simp]
  refine (finite_card_list (names y z h hg <| funext ν i by
    apply read _ y z h i
    simp : Injective <| enc Finset.univ.toList) ν y J).2
  simpa [g, enc, Finset.sum_add_distrib] using hn y
