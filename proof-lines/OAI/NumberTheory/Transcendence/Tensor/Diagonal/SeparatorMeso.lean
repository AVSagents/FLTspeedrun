module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Transcendence.Tensor.Diagonal.DSLArithmetic
public import OAI.NumberTheory.Transcendence.Tensor.Diagonal.MesoSpec
public import OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorConstruction
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bound
public import Mathlib.Algebra.BigOperators.Fin

open scoped Classical
/-! # Bit costs of reading and testing separator labels

Carry the length bound along with each encoded value. This lets the ordinary
DSL infer the total cost of a test directly from its constituents.
-/

noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
namespace Graded
structure Source (σ : Type) where
  scale : Scale
  inputs : Signals σ

variable {σ α β I : Type}
abbrev Query (S : Source σ) := Test S.scale.mesoWidth S.inputs
structure Access (S : Source σ) (n : ℕ) (c : Codec α) (x : σ → α) : Prop where
  len : c.len ≤ n
  easy : c.Easy S.scale.mesoWidth S.inputs n x

structure Amount (S : Source σ) (n : ℕ) (x : σ → ℕ) : Prop where
  bound : ∀ s, x s ≤ 2 ^ n
  digits : NDigits S.scale.mesoWidth S.inputs n x

variable {S : Source σ} {n m l : ℕ} {P : σ → Prop}
variable {c : Codec α} {d : Codec β}
namespace Access
variable {x y : σ → α}
theorem mono (h : Access S n c x) (le : n ≤ m) : Access S m c x := ⟨h.len.trans le, h.easy.mono le⟩
theorem prod {z} (h : Access S n c x) (g : Access S m d z) :
    Access S (n+m) (c.prod d) fun s => (x s, z s) := by
  constructor
  simp; exact Nat.add_le_add h.len g.len
  exact (h.easy.mono <| by omega).prod <| g.easy.mono <| by omega

theorem fst {z : σ → α × β} (h : Access S n (c.prod d) z) : Access S n c (fun s => (z s).1) :=
  ⟨(Codec.len_prod ▸ by omega : _ ≤ (c.prod d).len).trans h.len, h.easy.fst⟩
theorem snd {z : σ → α × β} (h : Access S n (c.prod d) z) : Access S n d (fun s => (z s).2) :=
  ⟨(Codec.len_prod ▸ by omega : _ ≤ (c.prod d).len).trans h.len, h.easy.snd⟩
theorem get [Finite I] {z} (h : Access S n (Codec.pi fun _ => c) z) (i : I) :
    Access S n c (z · i) := by
  use le_trans ?_ h.len, h.easy.apply i
  exact Nat.card_le_card_of_injective (.mk i ·) fun _ _ he => congrArg (·.2) he

theorem eq (h : Access S n c x) (g : Access S m c y) : Query S (n*(n+m+2)) (fun s => x s = y s) :=
  (h.easy.eq g.easy).mono (Nat.mul_le_mul_right _ h.len)
theorem eq_const (h : Access S n c x) (a : α) : Query S (n*(n+2)) (fun s => x s = a) :=
  (h.easy.eq_const a).mono (Nat.mul_le_mul_right _ h.len)
theorem ite [DecidablePred P] : Query S n P → Access S m c x → Access S l c y → Access S
    (n+m+l+1) c fun s => if P s then x s else y s :=
  fun h g f => ⟨g.len.trans <| by omega, Codec.Easy.ite h g.easy f.easy⟩

theorem val {k} {x : σ → Fin k} (h : Access S n (Codec.fin k) x) :
    Amount S n (fun s => (x s).val) := by
  have len := h.len
  rw [Codec.len_fin, Nat.clog_le_iff_le_pow (by decide)] at len
  exact ⟨fun s => (x s).isLt.le.trans len, h.easy.fin_val⟩
end Access

namespace Amount
variable {x y : σ → ℕ}
theorem tiny k (hk : k ≤ 2) : Amount S 1 (fun _ => k) := ⟨fun _ => by simpa, .const _⟩
theorem mono (h : Amount S n x) (le : n ≤ m) : Amount S m x :=
  ⟨fun s => (h.bound s).trans (Nat.pow_le_pow_right (by decide) le), h.digits.mono le⟩
variable [DecidablePred P] in
theorem ite (h : Query S n P) (g : Amount S m x) (f : Amount S l y) :
    Amount S (n+m+l+1) (fun s => if P s then x s else y s) := by
  refine ⟨fun s => ?_, ?_⟩
  · split
    · exact (g.mono (by omega)).bound s
    · exact (f.mono (by omega)).bound s
  · exact (Digits.ite h g.digits.cast f.digits.cast).congr
      (fun s => by cases Decidable.em (P s) <;> simp [*])

theorem scale (h : Amount S n x) {k} (hk : k ≤ 2 ^ m) :
    Amount S ((m+n+2)*(0+n+3*(m+n+2))) (k * x ·) := by
  have bd (s) : k * x s ≤ 2 ^ (m+n) := by simpa only [pow_add] using Nat.mul_le_mul hk (h.bound s)
  exact ⟨fun s => (bd s).trans (Nat.pow_le_pow_right (by decide)
    (le_trans (by omega : m+n ≤ m+n+2) (Nat.le_mul_of_pos_right _ (by omega)))),
    (NDigits.const (k := 0) k).mul h.digits _ bd⟩

theorem add (h : Amount S n x) (g : Amount S m y) :
    Amount S ((n+m+1+2)*(n+m+2)) fun s => x s + y s := by
  have bd (s) : x s + y s ≤ 2 ^ (n+m+1) := by
    simpa [pow_succ, mul_two] using Nat.add_le_add ((h.mono (by omega)).bound s) ((g.mono
        (by omega)).bound s)
  exact ⟨fun s => (bd s).trans (Nat.pow_le_pow_right (by decide)
    (le_trans (by omega : n+m+1 ≤ n+m+1+2) (Nat.le_mul_of_pos_right _ (by omega)))),
    h.digits.add g.digits _ bd⟩

theorem lt (h : Amount S n x) (g : Amount S m y) : Query S ((n+m+3)*(n+m+3)) (fun s => x s < y s) :=
  h.digits.lt g.digits (n+m) (h.mono (by omega)).bound (g.mono (by omega)).bound
theorem le (h : Amount S n x) (g : Amount S m y) :
    Query S ((n+m+3)*(n+m+3)+1) (fun s => x s ≤ y s) :=
  h.digits.le g.digits (n+m) (h.mono (by omega)).bound (g.mono (by omega)).bound

theorem eq (h : Amount S n x) (g : Amount S m y) : Query S ((n+m+2)*(n+m+2)) (fun s => x s = y s) :=
  h.digits.eq g.digits (n+m) (h.mono (by omega)).bound (g.mono (by omega)).bound
end Amount
end Graded

/-!
## The separator tests in the DSL

They involve only bounded scans and arithmetic on unsigned quantities. We
assume (very generous) budgets; see `room` hypotheses in the final results
here.
-/

namespace Separator.Fast
open Graded
variable {M Q t : ℕ} {σ : Type} {S : Source σ}
abbrev port := Codec.fin 4
structure Info S (n : ℕ) {α : Type} c (e : σ → Env α) : Prop where
  self : Access S n c (fun s => (e s).self)
  nbr i : Access S n c (fun s => ((e s).nbr i).1)
  side i : Access S n port (fun s => ((e s).nbr i).2)

set_option exponentiation.threshold 6000
abbrev cost (s : Scale) (n : ℕ) := s.B (10^(24+n))
/-- Codec for sum labels. -/
abbrev label (M : ℕ) := (Codec.fin M).prod port
abbrev sumRow M : Codec (Round.sums M).alphabet := let total := Codec.fin _
  (label M).prod <| total.prod total

abbrev header M : Codec <| Round.Header M :=
  (Codec.fin M).prod <| (Codec.fin _).prod <| (Codec.fin _).prod
    <| Codec.pi fun _ => Codec.fin M

abbrev round (M : ℕ) : Codec (Round.Label M) :=
  (header M).prod (Codec.pi fun _ : Round.Stat => sumRow M)
abbrev roundInput (M : ℕ) := (Codec.fin M).prod ((Codec.fin M).prod (round M))
abbrev alphabet (M t : ℕ) : Codec (Label M t) :=
  (Codec.pi fun _ : Fin (t+1) => Codec.fin M).prod
    (Codec.pi fun _ : Fin t => round M)

abbrev input (M t : ℕ) := (Codec.fin M).prod (alphabet M t)


abbrev addPair (n : ℕ) := (n+n+1+2)*(n+n+2)
theorem add4 {n} {x : Port → σ → ℕ} (h : ∀ i, Amount S n (x i)) :
    Amount S (addPair (addPair n)) (fun s => ∑ i, x i s) := by
  simp only [Fin.sum_univ_four]
  simpa [add_assoc (x 0 _ + x 1 _)] using ((h 0).add (h 1)).add ((h 2).add (h 3))

/-! ## Tree checks  -/

theorem port_const (i : Port) : Access S 2 port (fun _ => i) := ⟨Codec.len_port.le, .const _⟩
theorem parentTest {e : σ → Env (Parent.Label M)} (h : Info S (cost S.scale 14) (label M) e)
    {r : σ → Bool} (hr : Query S (cost S.scale 14) (fun s => r s = true)) :
    Query S (cost S.scale 23) (fun s => Parent.Test (e s) (r s)) := by
  have depth := h.self.fst.val
  have up (i) := (h.nbr i).fst.val.add (.tiny 1 (by decide))
  have p := h.self.snd
  have chosen' : Query S (cost S.scale 18) (fun s =>
      Parent.depth (e s).self = Parent.depth ((e s).nbr (e s).self.2).1 + 1) := by
    refine ((Diagonal.Test.all (fun i => (p.eq_const i).imp (depth.eq (up i)))).mono
        (by simpa only [Nat.card_fin] using diag_bound S.scale rfl)).congr ?_
    exact fun s => ⟨fun hc => hc _ rfl, fun hc i hi => hi ▸ hc⟩
  have tie := Diagonal.Test.all (fun i =>
    (depth.eq (up i)).imp (p.val.le (port_const i).val))
  have notRoot : Query S (cost S.scale 15) (fun s => r s = false) :=
    (hr.not.mono (diag_bound S.scale rfl)).congr (by simp)
  have tie' := (notRoot.imp (chosen'.and tie)).mono (k' := cost S.scale 22) (by
    simpa only [Port, Nat.card_fin] using diag_bound S.scale rfl)
  exact ((Diagonal.Test.all (fun i => depth.le (up i))).and ((hr.imp ((depth.eq (.tiny 0
      (by decide))).and (p.eq_const 0))).and tie')).mono (by
    simpa only [Port, Nat.card_fin] using diag_bound S.scale rfl)

theorem sumTest {e : σ → Env (Round.sums M).alphabet} (h : Info S (cost S.scale 14) (sumRow M) e)
    {r : σ → Bool} (hr : Query S (cost S.scale 14) (fun s => r s = true)) {w}
      (hw : Amount S (cost S.scale 24) w) :
    Query S (cost S.scale 28) (fun s => (Round.sums M).test (e s) (r s) (w s)) := by
  have labelInfo : Info S (cost S.scale 14) (label M) (fun s => (e s).map Prod.fst) :=
    ⟨h.self.fst, fun i => (h.nbr i).fst, h.side⟩
  have read (i) : Amount S (cost S.scale 18) (fun s => Parent.read (e s) i) := by
    have p := (h.nbr i).fst
    exact (Amount.ite ((p.fst.val.eq (.tiny 0 (by decide))).not.and ((h.side i).eq p.snd))
        (h.nbr i).snd.fst.val (.tiny 0 (by decide))).mono
      (diag_bound S.scale rfl)
  rcases h.self.snd.fst, h.self.snd.snd with ⟨subtree, total⟩
  have eq := subtree.val.eq (hw.add ((add4 read).mono (m := cost S.scale 22)
      (diag_bound S.scale rfl)))
  exact (((parentTest labelInfo hr).and eq).and ((hr.imp (total.val.eq subtree.val)).and
      (Diagonal.Test.all (fun i => total.eq (h.nbr i).snd.snd)))).mono (by
    simpa only [Port, Nat.card_fin] using diag_bound S.scale rfl)

variable {α : Type} {c : Codec α} {e : σ → Env (Fin M × α)} in
theorem mask
    (h : Info S (cost S.scale 12) ((Codec.fin M).prod c) e) :
      Info S (cost S.scale 14) c (fun s => Block.mask (e s)) := by
  have next (i : Port) : Access S (cost S.scale 14) .. :=
    (Access.ite ((h.nbr i).fst.eq h.self.fst)
      ((h.nbr i).snd.prod (h.side i))
      (h.self.snd.prod (port_const i))).mono (diag_bound S.scale rfl)
  exact ⟨h.self.snd.mono (diag_bound S.scale rfl), fun i => (next i).fst, fun i => (next i).snd⟩

/-! ## Header stats and checks  -/

theorem load {a} (h : Access S (cost S.scale 12) (header M) a) (room : 1024*Q ≤
    2 ^ cost S.scale 0) :
    Amount S (cost S.scale 14) (fun s => Round.loadOf Q (a s)) :=
  (((h.snd.snd.fst.val.scale (by omega : Q ≤ 2 ^ cost S.scale 0))).add h.snd.fst.val).mono
    (diag_bound S.scale rfl)

theorem counts {i j a b} (hi : Access S (cost S.scale 12) (Codec.fin M) i)
    (ha : Access S (cost S.scale 12) (header M) a) (hj : Access S (cost S.scale 12) (Codec.fin M) j)
    (hb : Access S (cost S.scale 12) (header M) b) (room : 1024*Q ≤ 2 ^ cost S.scale 0)
      (s : Round.DartStat) :
    Query S (cost S.scale 19) (fun u => Round.counts Q (i u) (a u) (j u) (b u) s) := by
  have target := ha.snd.snd.snd
  rcases s with _| (k|(k|k))
  · exact Diagonal.Test.const True
  · exact (hj.val.lt (target.get k).val).mono (diag_bound S.scale rfl)
  · exact (hj.eq (target.get k)).mono (diag_bound S.scale rfl)
  · rcases load ha room, load hb room with ⟨la, lb⟩
    have earlier := (la.lt lb).or ((lb.eq la).and (hj.val.lt hi.val))
    exact ((hj.eq (target.get k)).and (earlier.and (hb.fst.eq hj))).mono (diag_bound S.scale rfl)

theorem weight {e} (h : Info S (cost S.scale 12) ((Codec.fin M).prod (header M)) e)
    (room : 1024*Q ≤ 2 ^ cost S.scale 0) (s : Round.Stat) :
    Amount S (cost S.scale 24) (fun u => Round.weight Q (e u) s) := by
  cases s with
  | none => exact (Amount.tiny 1 (by decide)).mono (diag_bound S.scale rfl)
  | some s =>
    have i := h.self.fst
    have j (t) := (h.nbr t).fst
    have chosen (t) := (i.eq (j t)).not.and (counts i h.self.snd (j t) (h.nbr t).snd room s)
    have edge (t) := (Amount.ite (chosen t) (.tiny 1 (by decide)) (.tiny 0 (by decide))).mono
      (m := cost S.scale 20)
      (diag_bound S.scale rfl)
    exact (add4 edge).mono (diag_bound S.scale rfl)

theorem hit {i x d below mass} (hi : Access S (cost S.scale 12) (Codec.fin M) i)
    (k : Trial) (hd : Amount S (cost S.scale 12) d)
      (hx : Access S (cost S.scale 12) (Codec.fin M) x)
    (hb : Amount S (cost S.scale 12) below) (hm : Amount S (cost S.scale 12) mass) :
    Query S (cost S.scale 18) (fun u => Hit (i u) k (d u) (x u) (below u) (mass u)) := by
  have room : 1024 ≤ 2 ^ cost S.scale 0 := diag_bound S.scale rfl
  have idx := hd.scale (k.isLt.le.trans room)
  have lower := ((hb.scale room).le idx).mono (k' := cost S.scale 16) (diag_bound S.scale rfl)
  have sum := (hb.add hm).mono (m := cost S.scale 13) (diag_bound S.scale rfl)
  have upper := (idx.lt (sum.scale room)).mono (k' := cost S.scale 16) (diag_bound S.scale rfl)
  have dz := hd.eq (.tiny 0 (by decide))
  exact ((dz.imp (hx.eq hi)).and (dz.not.imp (lower.and upper))).mono (diag_bound S.scale rfl)


theorem roundTest {e} (h : Info S (cost S.scale 11) (roundInput M) e) (room : 1024*Q ≤
    2 ^ cost S.scale 0) :
    Query S (cost S.scale 31) (fun u => Round.Test Q (e u)) := by
  have heads : Info S (cost S.scale 12) ((Codec.fin M).prod (header M))
      (fun u => (e u).map fun r => (r.2.1, r.2.2.1)) :=
    ⟨(h.self.snd.fst.prod h.self.snd.snd.fst).mono (diag_bound S.scale rfl),
      fun t => ((h.nbr t).snd.fst.prod (h.nbr t).snd.snd.fst).mono (diag_bound S.scale rfl),
      fun t => (h.side t).mono (diag_bound S.scale rfl)⟩
  have i := heads.self.fst
  have a := heads.self.snd
  have rows (s : Round.Stat) : Info S (cost S.scale 12) ((Codec.fin M).prod (sumRow M))
      (fun u => (e u).map fun r => (r.2.1, r.2.2.2 s)) :=
    ⟨(h.self.snd.fst.prod (h.self.snd.snd.snd.get s)).mono (diag_bound S.scale rfl),
      fun t => ((h.nbr t).snd.fst.prod ((h.nbr t).snd.snd.snd.get s)).mono (diag_bound S.scale rfl),
      fun t => (h.side t).mono (diag_bound S.scale rfl)⟩
  have agree := Diagonal.Test.all (fun t =>
    ((heads.nbr t).fst.eq i).imp (a.eq (heads.nbr t).snd))

  have root : Query S (cost S.scale 14) (fun u => decide ((e u).self.1 = (e u).self.2.1) = true) :=
    ((h.self.fst.eq h.self.snd.fst).mono (diag_bound S.scale rfl)).congr (by simp)
  have sums := Diagonal.Test.all (fun s => sumTest (mask (rows s)) root (weight heads room s))
  have eqs : Query S (cost S.scale 24) (fun u => Round.Check Q ((fun s => (Env.map (fun r =>
      (r.2.1, r.2.2.1)) (e s)).self.1) u) ((fun s => (Env.map (fun r => (r.2.1, r.2.2.1))
      (e s)).self.2) u) ((fun u s => (Round.sums M).total ((e u).self.2.2.2 s)) u)) := by
    have deg := a.snd.snd.fst.val
    have target := a.snd.snd.snd
    have x := a.fst
    have quant := Diagonal.Test.all fun k =>
      hit i k deg (target.get k) ((fun s => (rows s).self.snd.snd.snd.val) (some (Round.less k)))
          ((fun s => (rows s).self.snd.snd.snd.val) (some (Round.mass k)))
    have ok (k) := ((load a room).lt (((fun s => (rows s).self.snd.snd.snd.val) (some
        (Round.eligible k))).scale room)).mono
      (k' := cost S.scale 16) (diag_bound S.scale rfl)
    exact (((a.snd.fst.val).eq ((fun s => (rows s).self.snd.snd.snd.val) none)).and ((deg.eq
        ((fun s => (rows s).self.snd.snd.snd.val) (some none))).and
        (quant.and ((((Diagonal.Test.all (fun k => (ok k).not)).and (x.eq i)).or (Diagonal.Test.ex
            (fun k => (ok k).and ((x.eq (target.get k)).and
          (Diagonal.Test.all (fun l => (ok l).imp (Diagonal.Test.const (k:=0) (k ≤ l)))))))).mono
              (k' :=
            cost S.scale 23) (by
          simpa only [Trial, Nat.card_fin] using diag_bound S.scale rfl))))).mono (by
      simpa only [Trial, Nat.card_fin] using diag_bound S.scale rfl)
  exact (agree.and (sums.and eqs)).mono (by
    simpa only [Port, Round.stat_card, Nat.card_fin] using diag_bound S.scale rfl)

/-! ## Iteration  -/

theorem test {e} (h : Info S (cost S.scale 9) (input M t) e) (room : 1024*Q ≤ 2 ^ cost S.scale 0)
    (time : t ≤ cost S.scale 0) :
    Query S (cost S.scale 34) (fun u => Separator.Test Q (e u)) := by
  have rd (i : Fin t) : Info S (cost S.scale 11) (roundInput M)
      (fun u => (e u).map fun r => (r.1, r.2.1 i.castSucc, r.2.2 i)) :=
    ⟨(h.self.fst.prod ((h.self.snd.fst.get i.castSucc).prod (h.self.snd.snd.get i))).mono
      (diag_bound S.scale rfl),
      fun j => ((h.nbr j).fst.prod
        (((h.nbr j).snd.fst.get i.castSucc).prod ((h.nbr j).snd.snd.get i))).mono (by
          exact diag_bound S.scale rfl),
      fun j => (h.side j).mono (diag_bound S.scale rfl)⟩
  have p := h.self.snd.fst
  have steps := Diagonal.Test.all
    (fun i => (roundTest (rd i) room).and
      ((p.get i.succ).eq (h.self.snd.snd.get i).fst.fst))
  exact (((p.get 0).eq h.self.fst).and steps).mono (by
    simp only [Nat.card_fin]; haveI := diag_hint S.scale time; exact diag_bound S.scale rfl)

/-!
## Mesoscopic separator

Apply the local separator scheme at an intermediate scale, with a cheap
test. Combined with the bounded-scale scheme this supports two-stage
diagonalization.
-/

theorem meso (s : Scale) : Nonempty (MesoScheme s) := by
  let M := s.mesoNames
  let Q := s.B (10^902)
  let d := (10^905) * s.T
  let t := 4096 * d
  have hb : 4 * Q ≤ 2 ^ d := diag_bound s (by decide +kernel)
  have hK : 1025 ^ t * (Q * 4 + 1) ≤ s.mesoSize := diag_bound s (by decide +kernel)
  have room : 4*M+1 ≤ 2 ^ cost s 0 := diag_bound s rfl
  have time : t+1 ≤ cost s 0 := diag_bound s (by decide +kernel)
  have abc : (alphabet M t).Fast s.mesoWidth (cost s 8) := by
    have fin (m : ℕ) (hk : m ≤ 2 ^ cost s 0) : (Codec.fin m).Fast s.mesoWidth (cost s 1) :=
        (Codec.fast_fin m).mono (by
        haveI := diag_hint s ((Nat.clog_le_iff_le_pow (by decide)).mpr hk)
        exact diag_bound s rfl)
    have name := fin M (by omega)
    have tot := fin (M*4+1) (by omega)
    have head := name.prod ((fin (M+1) (by omega)).prod
      ((fin (4*M+1) room).prod (Codec.Fast.pi (fun _ : Trial => name))))
    have one := head.prod (Codec.Fast.pi (fun _ : Round.Stat => ((name.prod Codec.fast_port).prod
        (tot.prod tot))))
    exact ((Codec.Fast.pi (fun _ : Fin (t+1) => name)).prod (Codec.Fast.pi (fun _ :
        Fin t => one))).mono (by
      simp only [Trial, Round.stat_card, Nat.card_fin]
      haveI := diag_hint s (Nat.le_of_lt time); haveI := diag_hint s time; exact diag_bound s rfl)
  refine ⟨⟨scheme M _ _ (diag_bound s rfl) hb hK, alphabet M t, abc.mono
      (diag_bound s rfl), ?_, ?_⟩⟩
  · exact (Codec.Easy.id (alphabet M t)).fst.apply (Fin.last t)
  · let src := (input M t).env.src
    have easy : (input M t).env.Easy s.mesoWidth src (cost s 9) id := .id _
    have len := (((Codec.fast_fin M).prod abc).mono (k' := cost s 9) (by
      haveI := diag_hint s ((Nat.clog_le_iff_le_pow (by decide)).mpr (show M
          ≤ 2 ^ cost s 0 by omega))
      exact diag_bound s rfl)).len_le
    have short : port.len ≤ cost s 9 := Codec.len_port.le.trans (diag_bound s rfl)
    have info : Info ⟨s, src⟩ (cost s 9) (input M t) id :=
      ⟨⟨len, easy.self⟩, fun i => ⟨len, (easy.nbr i).fst⟩, fun i => ⟨short, (easy.nbr i).snd⟩⟩
    exact (test info (diag_bound s (by decide +kernel)) (Nat.le_of_lt time)).mono (diag_bound s rfl)
end Separator.Fast

public theorem HasMeso.assemblyStep : HasMeso := ⟨Separator.Fast.meso⟩
end OAI.NumberTheory.Transcendence.Tensor.Diagonal
