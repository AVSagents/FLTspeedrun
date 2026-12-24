import OAI.NumberTheory.Transcendence.Tensor.Diagonal.DiskEuler
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Panel checker

Use canonical names (rooted at terminal zero), the Euler certificate, and
two sums for the Euler relation. All the checks are radius-one.
-/

noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
open  Map.Euler Function
namespace PanelChecker
open  Classical
variable {«M» b «V» }
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Port.panelCheckerMark (t : Option <| Fin
    b) («p» : Port) := if «p» = 0 then t else none
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Port.panelCheckerKey : «M».Fin → w Option
    Fin b → Port → Fin M 8 «M» := by
  intro n t «p»
  use 4*n.val + p.val + if «p».panelCheckerMark t = none then 4*«M» else 0
  split <;> omega

def runs («G» : Map «V») (t : «V» → Option b.Fin) (name : «V» → «M».Fin) (hi : name.Injective) :
    Runs F Dart «V» M 8 «M» b where
  perm := «G».face
  mark d := d.2.panelCheckerMark F t d.1
  key d := d.2.panelCheckerKey F name d.1 F t d.1
  inj := by
    rintro ⟨⟩ ⟨⟩ e
    grind [Port.panelCheckerKey]
  priority := by
    intro d e hd he
    simp [Port.panelCheckerKey,hd,he]
    omega

section Criterion
variable («G» : Map «V»)  (name )
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.CountEq (r : Runs _ M 8 «M» b) :=
  Nat.card {d // r.root d = d} + Nat.card «V» =
    Nat.card {d // r.mark d ≠ none ∨ r.key d < r.key F G.flip d} + 1

end Criterion

def _root_.Function.panelCheckerCount («P» : Port → Prop) := Nat.card <| Subtype «P»

abbrev _root_.Nat.Tags «M» b := Port → Nat.runsLabel M 8 «M» b
abbrev _root_.Nat.panelCheckerData «M» b := Option b.Fin × «M».Fin × Nat.Tags «M» b
def code (d : Dart <| Nat.panelCheckerData «M» b) := d.2.panelCheckerKey d.1.2.1 d.1.1
variable (e : Env <| Nat.panelCheckerData «M» b)
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Env.nextLabel «p» := (e.nbr «p»).1.2.2 <|
    u (e.nbr «p»).2
def Generate :=
  Q «p» Runs.Check F code (e.self,«p») F «p».panelCheckerMark e.self.1 F e.self.2.2 «p» F
      e.nextLabel «p»
def left := Function.panelCheckerCount (ν «p» (e.self.2.2 «p»).1 = code (e.self,«p»)) + 1
def right :=
  Function.panelCheckerCount ν «p» «p».panelCheckerMark e.self.1 ≠ none ∨ code (e.self,«p») < code
      F e.nbr «p»
def Verify [NeZero b] (e : Env F «M».panelCheckerData b) :=
  (e.self.1 ≠ none → code F e.nbr 0 = code (e.self,0)) ∧
  Q «p» Q i «p».panelCheckerMark e.self.1 = some i → (Env.nextLabel e «p»).2.2 = some u i

section Data
variable («G» : Map «V») (t : «V» → Option b.Fin) (name : «V» → «M».Fin)
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.panelCheckerView : («V» → «M».Tags b)
    → «V» → Env F «M».panelCheckerData b := ν c G.env ν x (t x,name x,c x)

variable (hi : name.Injective)
local notation "K" => runs «G» t name hi
local notation "p" => Map.panelCheckerView «G» t name
include hi
theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.generate_iff c :
    (Q v Generate <| p c v) ↔ c = μ v «p» K |>.label (v,«p») := by
  constructor
  intro h
  let r := K
  let l := uncurry c
  have h : Q d Runs.Check F r.key d F r.mark d F l d w l r.perm d := by tauto
  apply uncurry_injective
  change l = r.label

  have key_le d : (l d).1 ≤ r.key ..
  simpa [← r.invariant (l · |>.1) (μ x e V h x carry e) d] using h _ |>.le
  funext d
  induction d using (measure ν d (l d).2.1.val).wf.induction with
  | h d ih =>
    by_cases e : (l d).1 = r.key d
    have  := le_antisymm F key_le d <| r.valid d |>.le.trans_eq e.symm
    let mk «k» f := h d |>.here e
    let mk k' f' := r.valid d |>.here <| this.symm.trans e
    exact Prod.ext this <| Prod.ext (Fin.ext <| «k».trans k'.symm) (f.trans f'.symm)
    let mk m «k» := h d |>.there e
    have eq := ih (r.perm d) <| by change _ < (l d).2.1.val; dsimp; omega
    have a := h d |>.carry m
    have b := r.valid d |>.carry m
    rw [eq] at a
    have := a.1.symm.trans b.1
    exact Prod.ext this <| Prod.ext (Fin.ext <| by rw [«k»,(r.valid d |>.there <|
        by omega).2,eq]) (a.2.symm.trans b.2)
  rintro rfl v «p»; exact K |>.valid (v,«p»)

end Data

variable (N : NameScheme «M») («S» : SumScheme «M» 5)
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.NameScheme.panelCheckerAlphabet b :=
    N.alphabet × «M».Tags b × S.alphabet × S.alphabet

variable [NeZero b]
def _root_.Option.panelCheckerRoot (t : Option b.Fin) := decide <| t = some 0

local notation "ΣK" "Local" => Env (Option F Fin b × NameScheme.panelCheckerAlphabet N «S» b)
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.NameScheme.panelCheckerProject (e : ΣK
    Local) : Env F «M».panelCheckerData b := e.map ν x (x.1,N.name x.2.1,x.2.2.1)
structure Fill (e : ΣK Local)  where
  «names» : N.test (e.map ν x x.2.1) e.self.1.panelCheckerRoot
  tags : Generate G N.panelCheckerProject «S» e
  lhs : S.test (e.map ν x x.2.2.2.1) e.self.1.panelCheckerRoot F left G N.panelCheckerProject «S» e
  rhs : S.test (e.map ν x x.2.2.2.2) e.self.1.panelCheckerRoot F right G N.panelCheckerProject «S» e

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.NameScheme.panelCheckerAccept (e : ΣK
    Local) :=
  Verify G N.panelCheckerProject «S» e ∧
  S.total e.self.2.2.2.1 = S.total e.self.2.2.2.2 + 1
variable [Fintype «V»] («G» : Map «V») (t : «V» → Option b.Fin) (hr : ∃! v, t v = some 0)
def loc (c : «V» → N.panelCheckerAlphabet «S» b) v   := G.env (ν x (t x,c x)) v

include hr
local notation "L" => loc N «S» «G» t

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.NameScheme.fill_sound c (hc : Q v
    Fill N «S» <| L c v) :
    (G.Panel t ↔ Q v N.panelCheckerAccept «S» G L c v) ∧
    Injective (ν v N.name (c v).1) ∧ Nat.card «V» ≤ «M» := by
  have hu : ∃! v, (Option.panelCheckerRoot ∘ t) v = true
  simpa [Option.panelCheckerRoot]
  let receipt conn hi hm := N.sound «G» _ hu _ (hc · |>.«names»)
  refine receipt J hi hm
  let name := ν v N.name (c v).1
  let r := runs «G» t name hi
  let q := Map.panelCheckerView «G» t name
  have check c (hc : Q v Generate <| q c v) :
    G.Panel t ↔ (Q v Verify <| q c v) ∧ S v left G q c v = S v right G q c v + 1
  have auxLemma  («P» : Dart «V» → Prop) :
    S v Function.panelCheckerCount (ν «p» «P» (v,«p»)) = Nat.card F Subtype «P»
  simp only [Function.panelCheckerCount, Nat.card_eq_fintype_card, Fintype.card_subtype,
      Finset.card_filter,
  Fintype.sum_prod_type]
  obtain rfl := «G».generate_iff t name hi _ hc
  let := «G».CountEq r ∧ r.Ordered
  rw [(by
    have aux (each : Q i ∃! v, t v = some i)
        (stub : Q v t v ≠ none → G.flip (v,0) = (v,0)) (f : b.Fin → «V») (hf : Q i t F f i
            = some i) :
        G.Disk Res List.ofFn ↔ this
    let n := ({
      g := «G», conn
      t i := (f i,0)
      inj := by intro i j e; grind
      fixed i := stub _ <| by simp [hf]
    } : Net ..)
    have mark : Q d Q i r.mark d = some i ↔ d = n.t i
    rintro ⟨v,«p»⟩ i
    simp [r,runs,n,Port.panelCheckerMark]
    have := each i |>.unique (y₂ := v) (hf i)
    grind
    change n.g.Disk n.boundary ↔ n.g.CountEq r ∧ r.Ordered
    unfold Map.CountEq
    have restrict («S» : Submodule ℚ <| Dart «V» → ℚ) «P»
      (h : Bijective fun c : «S» => fun d : Subtype «P» => c.val d.val) :
      Module.finrank ℚ «S» = Nat.card F Subtype «P»
    rw [LinearEquiv.ofBijective (⟨⟨μ c d c.val d.val,k k rfl⟩,k k rfl⟩ : «S» →ₗ[ℚ] Subtype «P» → ℚ)
        h |>.finrank_eq, Module.finrank_pi, Nat.card_eq_fintype_card]
    have inB d : d ∈ n.boundary ↔ r.mark d ≠ none
    simp only [Net.boundary, List.mem_ofFn, Option.ne_none_iff_exists', mark, eq_comm]
    have mem c : c ∈ n.C ↔ Q d c F r.root d = c d
    constructor
    intro hc
    apply r.invariant
    intro d hd
    exact hc d <| by simp [inB,hd]
    intro hc d hd
    erw [← hc _, r.root_next d <| by simpa [inB] using hd, hc]
    have auxLemma «P»
      (hp : Q d «P» d ↔ d ∈ n.boundary ∨ r.key d < r.key F n.g.flip d) :
      Module.finrank ℚ n.A = Nat.card F Subtype «P»
    rw [restrict ..]
    constructor
    intro x y e
    have h d hd  := e.congrFun mk d hd
    ext d
    by_cases hd : d ∈ n.boundary
    grind
    rcases lt_trichotomy _ <| r.key _ with hlt|he|hgt
    exact h d w V hp d mpr .inr hlt
    have zero (z : n.A)  := neg_eq_self.mp <| by rw [← z.property _ hd, ← r.inj he]
    grind
    rw [← neg_inj, ← x.property d hd, ← y.property d hd]
    simp_all
    intro f
    let x d := if h : «P» d then f ⟨d,h⟩ else
      if h : «P» <| n.g.flip d then -f ⟨_,h⟩ else 0
    refine mk (mk x J) J
    intro d hd
    simp  [x]
    have : «P» d → ¬ «P» F n.g.flip d
    simp [hp, hd, n.other hd]
    grind
    grind
    grind
    have sums (d : Dart «V») v : S p Net.single d (v,p) = Net.single d.1 v
    by_cases h : v = d.1 <;> simp [Net.single,h,Prod.ext_iff]
    have bend i : n.B F n.endSpike i = Net.single (n.t i).1 := funext <| sums _
    have rng v : E z n.B z = Net.single v
    apply n.conn (n.t 0).1 v |>.induct  mk _ bend _
    intro «w» p mk z hz
    use z - n.spike («w»,p)
    rw [map_sub,hz]
    ext
    simp [Net.«B», Net.spike, sums]
    choose «u» hu using rng
    have bs {y : _ → ℚ} : n.g.Flow n.boundary y → S i y F n.t i = 0
    intro hy
    simpa [Net.boundary, List.sum_ofFn] using hy.boundary_sum n.nodup n.fixed_of_mem
    have disk : n.g.Disk n.boundary ↔ Surjective n.D ∧ ∀ c : n.C, n.Follows c.val
    constructor
    intro h
    have g p : E c n.D c = p ∧ n.Follows c.val
    let x := p.1.val.val
    have hx := V n.flow_iff _ mpr p.1.property
    obtain ⟨c, hc⟩ : E c Function.netDeriv c = x
    let mk p hp := linear_potential (LinearMap.proj : Port → _)
    use ν d p d.2 (x ∘ Prod.mk d.1), funext ν d hp _ F hx.sum _ _
    let mk q hq := linear_potential (LinearMap.proj : b.Fin → _)
    let z i := q i (x ∘ n.t)
    have hz i : z u i - z i = x F n.t i := hq _ F bs hx i
    let a d := 2*c d + x d
    let «w» i := 2*z i + x F n.t i
    let s v := n.discrepancy a «w» F «u» v
    have «k» y z (e : n.B y = n.B z) : n.discrepancy a «w» y = n.discrepancy a «w» z
    rw [← sub_eq_zero, ← map_sub]
    have := V n.flow_iff (y-z) mpr <| by simp [e]
    exact sub_eq_zero.mpr <| P Net.totalFormula _ hc this |>.symm.trans <| h _ F hx.pair this R (by
      simpa only [Net.boundary,List.map_ofFn,comp_def,mapPair] using P area_formula _ hz <| bs this)
    let c' d := c d - s d.1/2 + p.2-z 0
    have : c' ∈ n.C
    intro d hnot
    have := «k» F n.spike d («u» d.1 - «u» (n.g.flip d).1) <| by
      rw [map_sub,hu,hu]
      ext
      simp [Net.«B»,Net.spike,sums]
    have eq j : n.t j = n.g.flip d ↔ n.t j = d
    rw [← n.g.involutive.eq_iff, n.fixed]
    simp at this
    conv_lhs at this => simp [Net.discrepancy, Net.spike, Net.single, eq, mul_sub]
    simp [Map.face,c',rot]
    have hh := hc.congrFun F n.g.flip d
    unfold netDeriv at hh
    linear_combination (norm := ring!) hh - this / 2 + hx.neg d hnot / 2
    have traceVal i : c' F n.t i = z i + p.2-z 0
    have := «k» _ F «u» (n.t i).1 <| by rw [bend, hu]
    conv_lhs at this => simp [Net.discrepancy, Net.endSpike, Net.single, n.inj.eq_iff]
    linear_combination this / 2
    have gradient d : c' F rot d - c' d = x d
    simpa [c', rot, netDeriv] using hc.congrFun d
    refine mk ⟨c',this⟩ mk (Prod.ext w Subtype.ext Subtype.ext (funext gradient) J) J
    simpa using! traceVal 0
    intro i
    simp [Map.face,n.fixed]
    linear_combination gradient _ + traceVal i - traceVal _ - hz i
    refine mk (ν p J) ν c J
    exact mk _ (g p).choose_spec.1
    let receipt c' hc' hf := g <| n.D c
    rwa [← n.D_injective hc']
    rintro ⟨hs,hf⟩ «u» hu
    let mk c hc := hs (n.toFlow (⟨by
      intro v
      rw [← Prod.fst_sum,hu.sum]
      rfl, μ d hd congrArg
      Prod.fst <| hu.neg d hd⟩ : n.g.Flow n.boundary («u» · |>.1)),0)
    have : c.val.netDeriv = («u» · |>.1) := congrArg (·.1.val.val) hc
    let y := («u» · |>.2)
    have hy : n.g.Flow n.boundary y := ⟨by
      intro v
      rw [← Prod.snd_sum,hu.sum]
      rfl, μ d hd congrArg Prod.snd <| hu.neg d hd⟩
    rw [show «u» = c.val.netDeriv.mapPair y by rw [this]]
    let z i := c.val <| n.t i
    have hz i : z u i - z i = c.val.netDeriv F n.t i
    simp [z, ← hf c i, Map.face, n.fixed, Function.netDeriv]
    rw [P Net.totalFormula _ rfl hy, Net.boundary, List.map_ofFn]
    erw [P area_formula _ hz <| bs hy]
    let f d := (2*c.val d + c.val.netDeriv d)*y d
    have hn d hd  : f F n.g.flip d = - f d
    have h : c.val w rot n.g.flip d = c.val d := c.property d hd
    simp only [f, hy.neg d hd, Function.netDeriv, h, n.cross c hd]
    ring
    have hs := n.nodup.sum_boundary_eq n.fixed_of_mem hn
    simp [← Fintype.sum_prod_type, Net.boundary, List.sum_ofFn] at hs
    tauto
    rw [disk]
    have eq : Module.finrank ℚ n.C + Nat.card «V» = Module.finrank ℚ n.A + 1 ↔ Surjective n.D
    symm
    letI : AddCommGroup n.B.ker := inferInstance
    have : Surjective n.D ↔ Module.finrank ℚ n.C = Module.finrank ℚ (n.B.ker × ℚ)
    use (LinearEquiv.ofBijective n.D ⟨n.D_injective,·⟩ |>.finrank_eq), ν h
        LinearMap.injective_iff_surjective_of_finrank_eq_finrank h n.D_injective
    rw [this, Module.finrank_prod, Module.finrank_self, ← n.B.finrank_range_add_finrank_ker,
      LinearMap.range_eq_top.mpr <| by
        intro f
        use S v f v • «u» v
        ext
        simp [hu,Net.single], finrank_top, Module.finrank_pi,
      Nat.card_eq_fintype_card]
    omega
    rw [← eq, (by
      apply restrict
      constructor
      intro c c' e
      ext d
      rw [← mem _ c.property d, ← mem _ c'.property d]
      exact e.congrFun mk _ r.root_root _
      intro f
      let c d := f mk _ r.root_root d
      use ⟨c,by simp [mem,c,r.root_root]⟩, funext
        ν d congrArg f <| Subtype.ext d.property : Module.finrank .. = Nat.card {d // r.root d
            = d}), (by
      constructor
      intro h d i hi
      obtain rfl := Res mark hi
      erw [mark]
      let c d : ℚ := if r.root d = n.t u i then 1 else 0
      simpa [c, r.root_stop _ <| inB (n.t u i) (by simp [Net.boundary])] using!
          h ⟨c,by
        simp [mem,c,r.root_root]⟩ i
      intro h c i
      erw [← Res mark <| h _ i <| mark .. |>.mpr rfl,
          mem _ c.property]
      rfl : (∀ c : n.C, n.Follows c.val) ↔ r.Ordered),
      auxLemma _]
    simp [inB]
    constructor
    exact ν h mk h.stub aux h.each h.stub _ h.terminal_root h.disk
    rintro ⟨stub,num,ord⟩
    have allMarks i : ∃! d, r.mark d = some i
    let «w» i d  := if r.mark d = some i then 1 else 0
    have hs j : (∃! d, r.mark d = some j) ↔ S d «w» j d = 1
    simp [«w», Finset.card_eq_one_iff_existsUnique]
    apply i.cycle_induction
    simpa [ExistsUnique,r,runs,Port.panelCheckerMark]
    intro j hj
    let g d := «w» u j <| r.root d
    have he d : «w» u j d + g F r.perm d = «w» j d + g d
    cases e : r.mark d
    simp [g,«w»,e,r.root_next ..]

    have : r.mark _ = some _ := ord d _ e
    simp [g,«w»,e,r.root_stop ..,this,add_comm]
    rw [hs] at hj ⊢
    simpa [Finset.sum_add_distrib, r.perm.sum_comp, hj] using rfl.sum_congr (s₁ :=
      Finset.univ) μ d _ he d
    have := by simpa [ExistsUnique,r,runs,Port.panelCheckerMark] using allMarks
    use conn, this, stub, μ f hf aux this stub f hf |>.mpr (by tauto) : G.Panel t ↔
      (Q v t v ≠ none → G.flip .. = (v,0)) ∧
      this), (by
    constructor
    exact ν h ⟨μ v hv r.inj <| h v |>.1 hv, ν d h d.1 |>.2 d.2⟩
    exact fun ⟨hs,ho⟩ v => ⟨(congrArg r.key <| hs v ·), (by tauto)⟩ :
      (Q v Verify _) ↔
        (Q v t v ≠ none → G.flip _ = (v,0)) ∧ r.Ordered), (by
    rw [Map.CountEq, ← auxLemma, ← auxLemma]
    simp_rw [← (show Q d (r.label d).1 = r.key d ↔ r.root d = d from k r.inj.eq_iff)]
    simp [r,left, Finset.sum_add_distrib, Nat.card_eq_fintype_card]
    rfl : S v left _ = S v right _ + 1 ↔ Map.CountEq «G» r)]
  tauto
  rw [check _ (hc · |>.tags)]
  change _ ↔ Q v Verify _ ∧ S.total (c v).2.2.1 = S.total (c v).2.2.2 + 1
  have : Nonempty «V» := .intro hr.exists.choose
  simp  [S.sound «G» _ hu _ (ν v (c v).2.2.1) (hc · |>.lhs),S.sound «G» _ hu _ (ν v (c
    v).2.2.2) (hc · |>.rhs),forall_and]
  rfl

def cert : PanelCert «M» b where
  alphabet := NameScheme.panelCheckerAlphabet ..
  finite := inferInstance
  card := by
    simp only [ Nat.card_prod, Nat.card_fun, Nat.card_fin,
      show Nat.card F Option b.Fin = u b by simp ]
    let «u» := «M»+b+2
    have : 8*«u» ≤ «u»^4
    grind
    have hM : 8*«M» ≤ «u»^4
    omega
    have := S.card.trans <| Nat.pow_le_pow_left (show «M»+5+2 ≤ «u»^4 by omega) _
    apply X Nat.mul_le_mul F N.card.trans G Nat.pow_le_pow_left (show «M»+2
        ≤ «u» by omega) _ G Nat.mul_le_mul G Nat.pow_le_pow_left G Nat.mul_le_mul hM G
        Nat.mul_le_mul hM (by simp; omega: u b ≤ «u»^1) 4 G Nat.mul_le_mul this this trans
    simpa only [← pow_add, ← pow_mul] using Nat.pow_le_pow_right (by omega) <| by decide
  name x := N.name x.1
  test e := Fill N «S» e ∧ N.panelCheckerAccept «S» e
  valid := by
    intro «V» _ «G» t hm h
    let := Fintype.ofFinite «V»
    let receipt c hc «u» := (by
      have auxLemma «P» : Function.panelCheckerCount «P» ≤ 4
      simpa [Function.panelCheckerCount] using Nat.card_le_card_of_injective _ <|
          Subtype.val_injective
          («p» := «P»)
      have := h.each 0
      have hu : ∃! v, (Option.panelCheckerRoot ∘ t) v = true
      simpa [Option.panelCheckerRoot]
      let receipt n hn un := N.valid «G» _ hm hu h.preconn
      let := N.name ∘ n
      obtain ⟨«p», hp, up⟩ : ∃! c, Q v Generate <| «G».panelCheckerView t this c v
      simp [Map.generate_iff «G» t this (N.sound «G» _ hu n hn).2.1]
      let := «G».panelCheckerView t this «p»
      let receipt a ha ua := S.valid «G» _ hm hu h.preconn (left ∘ this) k Nat.succ_le_succ <|
          auxLemma _
      let receipt b' hb ub := S.valid «G» _ hm hu h.preconn (right ∘ this)
        k by
        tauto
      use ν v (n v,«p» v,a v,b' v), ν v ⟨hn v,hp v,ha v,hb v⟩
      intro c hc
      obtain rfl := un _ (hc · |>.«names»)
      obtain rfl := up _ (hc · |>.tags)
      obtain rfl := ua _ (hc · |>.lhs)
      obtain rfl := ub _ (hc · |>.rhs)
      rfl : ∃! c, Q v Fill N «S» <| loc N «S» «G» t c v)
    use c, ν v mk F hc v (N.fill_sound «S» «G» t F h.each 0 c hc).1 h v, μ q hq «u» q
        (hq · |>.1)
  sound := by
    intro «V» _ «G» t hr c hc
    let := Fintype.ofFinite «V»
    let mk h «k» := N.fill_sound «S» «G» t hr c (hc · |>.1)
    exact mk F h.mpr (hc · |>.2) «k»
  rooted := by
    intro «V» _ «G» t c hc v
    simpa [Option.panelCheckerRoot] using N.rooted «G» (Option.panelCheckerRoot ∘ t) _ (ν «w» (hc
        «w»).1.«names») v
end PanelChecker

