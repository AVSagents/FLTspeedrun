import OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Local parent trees and aggregation

Certify a directed tree by breadth-first distances with port-number
tie-breaking. Certify sums with subtree totals. Tools for local separator labels.
-/
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
namespace Separator
open Function
variable {I «V»}
/-- Unique solution of a triangular recursion. -/
theorem triangular {I A : Type} [Nonempty A] {r } (h : WellFounded r)
    (Φ : (I → A) → I → A) (tri : ∀ i f g, (Q j r j i → f j = g j) → Φ f i = Φ g i) :
    ∃! f, Q i f i = Φ f i := by
  classical
  let : Q i (Q j r .. → A) → A :=
    μ i g Φ (ν j if hj : r j i then g j hj else Classical.ofNonempty) i
  let f := h.fix  this
  have  := ν i h.fix_eq this i R P tri _ μ j hj dite_eq_left hj
  use f, this, μ g hg funext ν i J
  exact h.induction i μ j ih hg j R tri j g f ih R this j

namespace Parent
variable {«M»}
/-- Distance and uphill port. -/
abbrev _root_.Nat.parentLabel «M» := Fin «M» × Port
def _root_.Nat.parentLabel.parentDepth (c : Nat.parentLabel «M»)  := c.1.val
def _root_.Bool.parentTest (e : Env <| Nat.parentLabel «M») root   :=
  (Q i e.self.parentDepth ≤ Nat.parentLabel.parentDepth (e.nbr i).1 + 1) ∧
  (root = true → e.self.parentDepth = 0 ∧ e.self.2 = 0) ∧
  (root = false → e.self.parentDepth = Nat.parentLabel.parentDepth (e.nbr e.self.2).1 + 1 ∧
    Q i e.self.parentDepth = Nat.parentLabel.parentDepth (e.nbr i).1 + 1 → e.self.2 ≤ i)

def Valid («G»: Map «V») (root : «V» → Bool) (p : «V» → Nat.parentLabel «M») := Q v Bool.parentTest
    G G.env p v <| root v

variable {«G» root } {p : «V» → Nat.parentLabel «M»}
inductive Path («G» : Map «V») (root : «V» → Bool) : «V» → ℕ → Prop
  | nil x : root x = true → Path «G» root x 0
  | step {x y n } : G.Adj x y → Path «G» root y n → Path «G» root x u n

theorem Valid.root_iff (h : Valid «G» root p) v : root v = true ↔ Nat.parentLabel.parentDepth F p v
    = 0 := by
  have := h v |>.2
  cases e : root v <;> simp_all

/-- Uphill along port `i`. -/
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Port.sends (p : «M».parentLabel) i :=
    p.parentDepth ≠ 0 ∧ i = p.2
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.parentChild («G» : Map «V») (p : «V»
    → «M».parentLabel) v i :=
  Port.sends F p (G.flip (v, i)).1 (G.flip (v, i)).2
instance {v i } : Decidable <| Map.parentChild «G» p v i := by
    unfold Map.parentChild; infer_instance

section
variable (h : Valid «G» root p)
include h
theorem Valid.send_eq d : d.2.sends F p d.1 → u w Nat.parentLabel.parentDepth p (G.flip d).1
    = Nat.parentLabel.parentDepth F p d.1 :=
  by
  intro hs
  let mk v i := d
  change i.sends F p v at hs
  obtain ⟨hn, rfl ⟩ := hs
  exact (h v|>.2.2 <| Bool.eq_false_iff.mpr <| mt V h.root_iff v mp hn).1.symm

/-- Induct from root(s) toward leaves. -/
theorem Valid.topDown {«P» : «V» → Prop} (base : Q v root v = true → «P» v)
    (step : Q v Q i «G».parentChild p v i → «P» v → «P» (G.flip (v, i)).1) v : «P» v := by
  induction v using measure (Nat.parentLabel.parentDepth <| p ·) |>.wf.induction
  rename_i v ih
  by_cases hr : root v = true
  exact base v hr
  have : Port.sends .. := mk F hr.mt V h.root_iff v mpr rfl
  simpa using step _ (G.flip (v,(p v).2)).2 (by simpa [Map.parentChild] using this) G ih _ F
      Nat.lt_of_succ_le X h.send_eq (v, p v
      |>.2) this le

def Valid.reached v :=
  h.topDown («P» := ν v E x root x = true ∧ G.Reach v x)
    (by tauto)
    (fun v i _ receipt x e h => receipt x e G.reach_flip _ |>.symm.trans h) v

theorem Valid.preconn (hr : ∃! x, root x = true) : G.Preconn := by
  intro x y
  let receipt _ e hx := h.reached x
  let receipt _ e' hy := h.reached y
  obtain rfl := hr.unique e e'
  exact hx.trans hy.symm

theorem Valid.le {q } : Valid «G» root q → p ≤ q := by
  intro hq
  have dep {p q : «V» → «M».parentLabel} (h : Valid «G» root p) (hq : Valid «G» root q) v :
    V p v parentDepth ≤ V q v parentDepth
  apply P hq.topDown v
  intro x e
  exact h.root_iff x e ▸ Nat.zero_le _
  intro x i hc ih
  have he := hq.send_eq _ hc
  simp at he
  exact he ▸ (h _ |>.1 _).trans (by simpa  :
    u w Nat.parentLabel.parentDepth p (G.flip <| G.flip _).1 ≤ _)
  have he x := le_antisymm W dep h hq x W dep hq h x
  intro v
  use (he v).le
  cases e : root v
  apply h v|>.2.2 e |>.2
  simp
  rw [he,he]
  exact hq v|>.2.2 e |>.1
  exact (h v|>.2.1 e).2.trans_le bot_le

end
theorem _root_.LE.le.exists_valid [Finite «V»] (hm : Nat.card «V» ≤ «M») (hg : G.Preconn)
    (hr : ∃! x, root x = true) : ∃ p : «V» → «M».parentLabel, Valid «G» root p := by
  classical
  obtain ⟨r, er, _⟩ := hr
  have hex v  := by
    apply hg r v |>.induct («P» := ν v E n Path «G» root v n) (by tauto)
    exact fun x i mk n h => mk _ .step V G.adj_flip _ symm h
  let d v := Nat.find <| hex v
  have path v : Path «G» root v <| d v := Nat.find_spec _
  have zero v e : d v = 0 := Nat.eq_zero_of_le_zero <| Nat.find_min' _ <| .nil _ e
  have lip v i : d v ≤ d _ + 1 :=
    Nat.find_min' _ <| .step F G.adj_flip (v, i) <| path _
  have down v (e : root v = false) : E i d v = d .. + 1
  have h := path v
  generalize hv : d v = n at h
  cases h with
  | nil _ ee => simp [e] at ee
  | step a h =>
    obtain ⟨i, rfl⟩ := a
    use i, le_antisymm (hv ▸ lip ..) <| Nat.succ_le_succ <| Nat.find_min' _ h
  have bound v : d v < «M»
  have surj «k» z (hk : «k» ≤ d z) : E x d x = «k»
  induction z using measure d |>.wf.induction
  rename_i z ih
  rcases hk.eq_or_lt with he | h
  tauto
  let mk i hi := down z <| Bool.eq_false_iff.mpr ν t by have := zero z t; omega
  apply ih _ hi.symm.le.lt_of_succ_le
  omega
  choose f hf using fun «k» : Fin _ => surj «k» v k.isLt.le_of_lt_succ
  have := Nat.card_le_card_of_injective f names i j e Fin.ext <| hf i |>.symm.trans <| by simp_all
  simp at this
  exact this.lt_of_lt_of_le hm
  have slot v : E i (root v = true → i = 0) ∧
      (root v = false → d v = d (G.flip (v, i)).1 + 1 ∧
        Q j d v = d .. + 1 → i ≤ j)
  cases e : root v
  let receipt i hi hmin := wellFounded_lt.has_min _ <| down v e
  use i, (by simp), k mk hi μ j hj not_lt.mp <| hmin j hj
  simp
  choose slot hs using slot
  use ν v (mk _ bound v, slot v), ν v ⟨lip v, ν e mk G zero v e hs v |>.1 e, hs v |>.2⟩

section
variable («G» p )
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.subpay (s : «V» → ℕ) (v : «V») (i :
    Port)  :=
  if Map.parentChild «G» p v i then s (G.flip (v, i)).1 else 0
def Totals (wt s : «V» → ℕ)  :=
  Q v s v = wt v + S i Map.subpay «G» p s v i
end

variable {s wt : «V» → ℕ}
theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.Valid.parentTotals
    (h : Valid «G» root p) wt : ∃! s, Totals «G» p wt s := by
  apply triangular V measure («M» - Nat.parentLabel.parentDepth <| p ·) wf _
  intro v a b hab
  congr 1
  apply rfl.sum_congr
  intro i _
  unfold Map.subpay
  split
  next hc =>
    have := h.send_eq _ hc
    simp at this
    have : Nat.parentLabel.parentDepth F p (G.flip (v, i)).1 < «M» := (p _).1.isLt
    apply hab
    change «M» - Nat.parentLabel.parentDepth _ < «M» - Nat.parentLabel.parentDepth _
    omega
  rfl

section
variable [Fintype «V»] (ht : Totals «G» p wt s) (hp : Valid «G» root p) (hr : ∃! x, root x = true)
include ht hp hr
theorem Totals.root_val r : root r = true → s r = S v wt v := by
  intro er
  classical
  have : S v s v = _ := rfl.sum_congr μ v _ ht v
  rw [Finset.sum_add_distrib, (calc
    _ = S d Map.subpay .. := Fintype.sum_prod_type .. |>.symm
    _ = S d if d.2.sends F p d.1 then s d.1 else 0 :=
      P G.involutive.toPerm.sum_equiv k rfl
    _ = _ := by
      rw [Fintype.sum_prod_type]
      congr with v
      by_cases hv : v = r
      subst v
      simp [ hp.root_iff r er]
      have : Nat.parentLabel.parentDepth _ ≠ 0 := ν h hv G hr.unique F V hp.root_iff v mpr h er
      simp [Port.sends, this, hv] : S v S i Map.subpay .. = S v if v = r then 0 else s v)] at this
  apply Nat.add_right_cancel
  rw [←this]
  conv_lhs => lhs; rw [show s r = S v if v = r then s v else 0 by simp]
  rw [←Finset.sum_add_distrib]
  grind

theorem Totals.bound v : s v ≤ S «u» wt «u» := by
  apply hp.topDown  μ v e ht.root_val hp hr v e |>.le ..
  intro v i hc ih
  rw [ht v] at ih
  have : Map.subpay .. ≤ S j «G».subpay p s v j :=
    Finset.single_le_sum (by omega) <| Finset.mem_univ i
  grind [Map.subpay]
end

/-! ## Names by intervals -/

section
variable («G» )
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.parentStart (p : «V» →
    «M».parentLabel) s v i   :=
  1 + S j if j < i then Map.subpay «G» p s v j else 0
def Prefix (root : «V» → Bool) (p : «V» → «M».parentLabel) (s n : «V» → ℕ)  :=
  Q v (root v = true → n v = 0) ∧
    Q i «G».parentChild p v i → n (G.flip (v, i)).1 = n v + Map.parentStart «G» p s v i
end

variable {n}
variable (hn : Prefix «G» root p s n)

/-- Select a point of a weighted finite sequence by its cumulative mass. -/
theorem window («w» : «M».Fin → ℕ) x : x < S i «w» i → E i (S j if j < i then «w» j else 0) ≤ x ∧
         x < (S j if j < i then «w» j else 0) + «w» i := by
  intro h
  induction «M» generalizing x
  simp at h
  rename_i ih
  rw [Fin.sum_univ_succ] at h
  by_cases hx : x < «w» 0
  use 0
  simp [hx]
  let receipt i lo hi := ih («w» ·.succ) C x F «w» 0 <| by omega
  use i.succ
  rw [Fin.sum_univ_succ]
  simp
  omega

theorem Prefix.numbering [Fintype «V»] (hn : Prefix «G» root p s n)
    (hp : Valid «G» root p) (ht : Totals «G» p (k 1) s) (hr : ∃! x, root x = true) :
    n.Injective ∧ Q v n v < Nat.card «V» := by
  have aux x v : n v ≤ x → x < n v + s v → E y n y = x
  intro lo hi
  induction v using measure (x - n ·) |>.wf.induction with
  | h v ih =>
    rcases lo.eq_or_lt with e | h
    tauto
    rw [ht v] at hi
    let receipt i hlo hhi := P Parent.window <| show x - n v - 1 < S i «G».subpay p s v i
        by grind
    have : «G».parentChild p v i
    grind [Map.subpay]
    rw [Map.subpay, ite_eq_left this] at hhi
    apply ih _
    change x - n _ < x - n v
    all_goals rw [hn v |>.2 i this, Map.parentStart]; simp only [Port] at *; omega
  let receipt r er _ := id hr
  have := hn r |>.1 er
  choose f hf using fun i : Fin <| Nat.card «V» =>
    by
    apply aux i.val r
    omega
    simpa [this, by simpa  using ht.root_val hp hr r er] using i.isLt
  have := V Fintype.bijective_iff_injective_and_card f mpr ⟨names i j e by grind, by simp⟩
  constructor
  intro a b h
  let mk i hi := this.surjective a
  let mk j hj := this.surjective b
  grind
  intro v
  let mk i hi := this.surjective v
  grind

/-! ## Packaging the local certificates -/

abbrev _root_.Nat.parentRow «M» t «u» := Nat.parentLabel «M» × Fin u t × Fin «u»
theorem row_card «M» t «u» «X» : 2 ≤ «X» → «M» ≤ «X» → u t ≤ «X»^2 → «u» ≤ «X»^2 → Nat.card G
    «M».parentRow t «u» ≤ «X»^10 := by
  intro hX h ht hu
  simp only [ Nat.card_prod, Nat.card_fin]
  refine le_trans (b := «X» ^ 7) J <| Nat.pow_le_pow_right (by omega) <| by decide
  exact Nat.mul_le_mul G Nat.mul_le_mul h G Nat.pow_le_pow_left hX 2 G Nat.mul_le_mul ht hu R
      le_of_eq (by ring)

variable {t «u»}
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Env.parentRead (e : Env G «M».parentRow t
    «u») i   :=
  if Port.sends (e.nbr i).1.1 (e.nbr i).2 then (e.nbr i).1.2.1.val else 0
variable (e : Env G «M».parentRow t «u») (r )
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Env.parentCheck «w»   :=
  Bool.parentTest F e.map Prod.fst r ∧ e.self.2.1.val = «w» + S i e.parentRead i
def CountCheck «w»   :=
  e.parentCheck r «w» ∧
  (r = true → e.self.2.2.val = e.self.2.1.val) ∧
  Q i e.self.2.2 = (e.nbr i).1.2.2

def NameCheck :=
  e.parentCheck r 1 ∧
  (r = true → e.self.2.2.val = 0) ∧
  Q i Port.sends (e.nbr i).1.1 (e.nbr i).2 →
    (e.nbr i).1.2.2.val = e.self.2.2.val + (1 + S j if j < i then e.parentRead j else 0)
variable (c : «V» → «M».parentRow t «u»)
theorem checked (h : Q v Env.parentCheck G G.env c v F root v <| wt v) :
    Valid «G» root (c · |>.1) ∧
    Totals «G» (c · |>.1) wt ν v (c v).2.1.val := ⟨(h · |>.1), (h · |>.2)⟩

/-- Local certificate for sums. -/
def _root_.Nat.sumScheme «M» «B» : SumScheme «M» «B» where
  alphabet := «M».parentRow ..
  finite := inferInstance
  card := by
    have ht : u M «M» «B» ≤ B B «M» «B»  2^2
    grind
    apply P P P row_card ht ht
    omega
    omega
  test := CountCheck
  total r := r.2.2.val
  valid {«V»} _ «G» root hm hr hg wt hw := by
    let := Fintype.ofFinite «V»
    have := (Finset.sum_le_sum (s:=Finset.univ) μ «u» _ hw «u»).trans
        (by simpa using hm.mul_le_mul_right «B»)
    let mk p hp := hm.exists_valid hg hr
    let receipt s ht uniq := hp.parentTotals wt
    let c v : Nat.parentRow .. :=
      (p v, mk _ Nat.lt_succ_of_le <| ht.bound hp hr v R this, mk _ this.lt_succ_of_le)
    use c, ν v ⟨(by tauto), (ht.root_val hp hr v · |>.symm), k rfl⟩
    intro b hb'
    let mk hp' ht' := checked  b (hb' · |>.1)
    obtain ⟨r,er⟩ := hr.exists
    have eq v := (congrArg Fin.val <| hp'.preconn hr v r |>.const (ν x (b x).2.2) ν d (hb' d.1).2.2
        d.2).trans <| hb' r|>.2.1 er |>.trans <| ht'.root_val hp' hr r er
    have := le_antisymm F hp'.le hp F hp.le hp'
    rw [this] at ht'
    exact funext ν v Prod.ext F this.congrFun v G Prod.ext F Fin.ext W uniq _ ht' v F Fin.ext F eq v
  sound _ _ hr _ b hb' v := by
    obtain ⟨hp,ht⟩ := checked b (hb' · |>.1)
    obtain ⟨r,er⟩ := hr.exists
    exact (congrArg Fin.val <| hp.preconn hr v r |>.const (ν x (b x).2.2) ν d (hb' d.1).2.2
        d.2).trans <| hb' r|>.2.1 er |>.trans <| ht.root_val hp hr r er

/-- Number-and-connect certificate. -/
def nameScheme «M» : NameScheme «M» where
  alphabet := «M».parentRow ..
  finite := inferInstance
  card := by
    have : u «M» ≤ B «M» 2^2
    grind
    apply P P P row_card this
    all_goals omega
  test := NameCheck
  name r := r.2.2
  valid {«V»} _ «G» root hm hr hg := by
    let := Fintype.ofFinite «V»
    let mk p hp := hm.exists_valid hg hr
    let receipt s this uniq := hp.parentTotals k 1
    obtain ⟨n, hn⟩ : E n Prefix «G» root p s n
    let up v := G.flip (v, p v |>.2)
    let Φ (n : «V» → ℕ) v := if root v then 0 else n (up v).1 + «G».parentStart p s (up v).1 (up
        v).2
    let receipt n hn _ := triangular (measure ν v Nat.parentLabel.parentDepth _).wf Φ <| by
      intro v a b hab
      dsimp  [Φ]
      split
      rfl
      next hr =>
        rw [hab _ F Nat.lt_of_succ_le (hp.send_eq _ mk F hr.mt F hp.root_iff v rfl).le]
    use n, ν v ⟨ν e hn v R ite_eq_left e, μ i hc J⟩
    apply hn _ |>.trans
    simp [Φ, hc.1.mt F hp.root_iff _, (by simp [up, ← hc.2] : up (G.flip (v, i)).1 = (v, i))]
    have rangeS v  := Nat.lt_succ_of_le <| le_trans
      (by simpa  using this.bound hp hr v) hm
    let c v : Nat.parentRow .. := (p v, mk _ rangeS v,
      mk _ lt_of_lt_of_le (hn.numbering hp this hr |>.2 v) hm)
    use c, ν v mk (by tauto) hn v
    intro b hb
    let mk hp' ht' := checked  b (hb · |>.1)
    have p_eq := le_antisymm F hp'.le hp F hp.le hp'
    rw [p_eq] at ht'
    have s_eq := uniq _ ht'
    have h : Prefix «G» root p s (ν v (b v).2.2.val)
    rw [← p_eq, ← s_eq]
    exact (hb · |>.2)
    refine funext ν v Prod.ext F p_eq.congrFun v G Prod.ext w Fin.ext s_eq.congrFun v F Fin.ext J
    apply P hp.topDown v
    intro v e
    exact (h v |>.1 e) R (hn v |>.1 e).symm
    intro v i hc ih
    exact (h v |>.2 i hc) R congrArg (· + _) ih R (hn v |>.2 i hc).symm
  sound {«V»} _ «G» root hr c hc := by
    let := Fintype.ofFinite «V»
    let mk hp this := checked  c (hc · |>.1)
    have : Injective _ :=
      names _ _ e Prefix.numbering (hc · |>.2) hp this hr |>.1 <| congrArg Fin.val e
    use hp.preconn hr, this
    simpa using this.card_le_card_of_injective _
  rooted «G» root c hc v := by
    let receipt r er _ := (checked  c (hc · |>.1)).1.reached v
    tauto
end Parent
end Separator

