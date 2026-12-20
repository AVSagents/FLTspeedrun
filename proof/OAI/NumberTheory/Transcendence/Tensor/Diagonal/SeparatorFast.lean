module -- Revised for ShortFLT4, adapted from OpenAI.
public import OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorConstruction
public import OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorGraded
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bound
public import Mathlib.Algebra.BigOperators.Fin

/-!
# The separator tests in the DSL

They involve only bounded scans and arithmetic on unsigned quantities. We
assume (very generous) budgets; see `room` hypotheses in the final results
here.
-/

@[expose] public section
noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal

namespace Separator.Fast
open Graded

variable {M Q t : ℕ} {σ : Type} {S : Source σ}

abbrev port := Codec.fin 4

structure Info (S : Source σ) (n : ℕ) {α : Type} (c : Codec α) (e : σ → Env α) : Prop where
  self : Access S n c (fun s => (e s).self)
  nbr i : Access S n c (fun s => ((e s).nbr i).1)
  side i : Access S n port (fun s => ((e s).nbr i).2)

set_option exponentiation.threshold 6000

abbrev cost (s : Scale) (n : ℕ) := s.B (10^(24+n))
local notation "C" => cost S.scale

/-- Codec for sum labels. -/
abbrev label (M : ℕ) := (Codec.fin M).prod port

abbrev sumRow (M : ℕ) : Codec (Round.sums M).alphabet :=
  let total := Codec.fin (M*4+1)
  (label M).prod (total.prod total)

abbrev header (M : ℕ) : Codec (Round.Header M) :=
  (Codec.fin M).prod ((Codec.fin (M+1)).prod ((Codec.fin (4*M+1)).prod
    (Codec.pi fun _ : Trial => Codec.fin M)))

abbrev round (M : ℕ) : Codec (Round.Label M) :=
  (header M).prod (Codec.pi fun _ : Round.Stat => sumRow M)

abbrev roundInput (M : ℕ) :=
  (Codec.fin M).prod ((Codec.fin M).prod (round M))

abbrev alphabet (M t : ℕ) : Codec (Label M t) :=
  (Codec.pi fun _ : Fin (t+1) => Codec.fin M).prod
    (Codec.pi fun _ : Fin t => round M)

abbrev input (M t : ℕ) := (Codec.fin M).prod (alphabet M t)

theorem recognize {s : Scale} (room : 4*M+1 ≤ 2 ^ cost s 0)
    (time : t+1 ≤ cost s 0) :
    (alphabet M t).Fast s.mesoWidth (cost s 8) := by
  have fin (m : ℕ) (hk : m ≤ 2 ^ cost s 0) :
      (Codec.fin m).Fast s.mesoWidth (cost s 1) := by
    have h := (Nat.clog_le_iff_le_pow (by decide)).mpr hk
    exact (Codec.fast_fin m).mono (by diag_bound s [h])
  have name := fin M (by omega)
  have tot := fin (M*4+1) (by omega)
  have rows := (name.prod Codec.fast_port).prod (tot.prod tot)
  have head := name.prod ((fin (M+1) (by omega)).prod
    ((fin (4*M+1) room).prod (Codec.Fast.pi (fun _ : Trial => name))))
  have one := head.prod (Codec.Fast.pi (fun _ : Round.Stat => rows))
  have a := Codec.Fast.pi (fun _ : Fin (t+1) => name)
  have b := Codec.Fast.pi (fun _ : Fin t => one)
  exact (a.prod b).mono (by
    simp only [Trial, Round.stat_card, Nat.card_fin]
    diag_bound s [time, Nat.le_of_lt time])

abbrev addPair (n : ℕ) := (n+n+1+2)*(n+n+2)

theorem add4 {n} {x : Port → σ → ℕ} (h : ∀ i, Amount S n (x i)) :
    Amount S (addPair (addPair n)) (fun s => ∑ i, x i s) := by
  simp only [Fin.sum_univ_four]
  simp_rw [add_assoc (x 0 _ + x 1 _)]
  exact ((h 0).add (h 1)).add ((h 2).add (h 3))

/-! ## Tree checks -/

theorem port_const (i : Port) : Access S 2 port (fun _ => i) :=
  ⟨Codec.len_port.le, .const _⟩

theorem parentTest {e : σ → Env (Parent.Label M)} (h : Info S (C 14) (label M) e)
    {r : σ → Bool} (hr : Query S (C 14) (fun s => r s = true)) :
    Query S (C 23) (fun s => Parent.Test (e s) (r s)) := by
  have depth := h.self.fst.val
  have up (i) := (h.nbr i).fst.val.add (.tiny 1)
  have p := h.self.snd
  have all := Diagonal.Test.all (fun i => depth.le (up i))
  have atRoot := hr.imp ((depth.eq (.tiny 0)).and (p.eq_const 0))
  have chosen := Diagonal.Test.all (fun i => (p.eq_const i).imp (depth.eq (up i)))
  have chosen' : Query S (C 18) (fun s =>
      Parent.depth (e s).self = Parent.depth ((e s).nbr (e s).self.2).1 + 1) := by
    refine (chosen.mono (by simp only [Nat.card_fin]; diag_bound S.scale)).congr ?_
    intro s
    exact ⟨fun hc => hc _ rfl, fun hc i hi => hi ▸ hc⟩
  have tie := Diagonal.Test.all (fun i =>
    (depth.eq (up i)).imp (p.val.le (port_const i).val))
  have notRoot : Query S (C 15) (fun s => r s = false) :=
      (hr.not.mono (by diag_bound S.scale)).congr (by simp)
  exact (all.and (atRoot.and (notRoot.imp (chosen'.and tie)))).mono (by
    simp only [Port, Nat.card_fin]; diag_bound S.scale)

theorem sumTest {e : σ → Env (Round.sums M).alphabet} (h : Info S (C 14) (sumRow M) e)
    {r : σ → Bool} (hr : Query S (C 14) (fun s => r s = true))
    {w} (hw : Amount S (C 24) w) :
    Query S (C 28) (fun s => (Round.sums M).test (e s) (r s) (w s)) := by
  have labelInfo : Info S (C 14) (label M) (fun s => (e s).map Prod.fst) :=
    ⟨h.self.fst, fun i => (h.nbr i).fst, h.side⟩
  have read (i) : Amount S (C 18) (fun s => Parent.read (e s) i) := by
    have p := (h.nbr i).fst
    have sends := (p.fst.val.eq (.tiny 0)).not.and ((h.side i).eq p.snd)
    exact (Amount.ite sends (h.nbr i).snd.fst.val (.tiny 0)).mono (by diag_bound S.scale)
  have subtree := h.self.snd.fst
  have total := h.self.snd.snd
  have eq := subtree.val.eq (hw.add (add4 read))
  have base := hr.imp (total.val.eq subtree.val)
  have agree := Diagonal.Test.all (fun i => total.eq (h.nbr i).snd.snd)
  exact (((parentTest labelInfo hr).and eq).and (base.and agree)).mono (by
    simp only [Port, Nat.card_fin]; diag_bound S.scale)

theorem mask {α : Type} {c : Codec α} {e : σ → Env (Fin M × α)}
    (h : Info S (C 12) ((Codec.fin M).prod c) e) :
    Info S (C 14) c (fun s => Block.mask (e s)) := by
  have next (i : Port) : Access S (C 14) (c.prod port)
      (fun s => (Block.mask (e s)).nbr i) :=
    (Access.ite ((h.nbr i).fst.eq h.self.fst)
      ((h.nbr i).snd.prod (h.side i))
      (h.self.snd.prod (port_const i))).mono (by diag_bound S.scale)
  exact ⟨h.self.snd.mono (by diag_bound S.scale), fun i => (next i).fst, fun i => (next i).snd⟩

/-! ## Header stats and checks -/

theorem load {a} (h : Access S (C 12) (header M) a) (room : 1024*Q ≤ 2 ^ C 0) :
    Amount S (C 14) (fun s => Round.loadOf Q (a s)) :=
  (((h.snd.snd.fst.val.scale (by omega : Q ≤ 2 ^ C 0))).add h.snd.fst.val).mono
      (by diag_bound S.scale)

theorem counts {i j a b} (hi : Access S (C 12) (Codec.fin M) i)
    (ha : Access S (C 12) (header M) a) (hj : Access S (C 12) (Codec.fin M) j)
    (hb : Access S (C 12) (header M) b)
    (room : 1024*Q ≤ 2 ^ C 0) (s : Round.DartStat) :
    Query S (C 19) (fun u => Round.counts Q (i u) (a u) (j u) (b u) s) := by
  have target := ha.snd.snd.snd
  rcases s with _| (k|(k|k))
  · exact Diagonal.Test.const True
  · exact (hj.val.lt (target.get k).val).mono (by diag_bound S.scale)
  · exact (hj.eq (target.get k)).mono (by diag_bound S.scale)
  · have la := load ha room
    have lb := load hb room
    have earlier := (la.lt lb).or ((lb.eq la).and (hj.val.lt hi.val))
    exact ((hj.eq (target.get k)).and (earlier.and (hb.fst.eq hj))).mono (by diag_bound S.scale)

theorem weight {e} (h : Info S (C 12) ((Codec.fin M).prod (header M)) e)
    (room : 1024*Q ≤ 2 ^ C 0) (s : Round.Stat) :
    Amount S (C 24) (fun u => Round.weight Q (e u) s) := by
  classical
  cases s with
  | none => exact (Amount.tiny 1).mono (by diag_bound S.scale)
  | some s =>
    have i := h.self.fst
    have j (t) := (h.nbr t).fst
    have chosen (t) := (i.eq (j t)).not.and
      (counts i h.self.snd (j t) (h.nbr t).snd room s)
    exact (add4 (fun t => Amount.ite (chosen t) (.tiny 1) (.tiny 0))).mono (by diag_bound S.scale)

theorem hit {i x d below mass} (hi : Access S (C 12) (Codec.fin M) i)
    (k : Trial) (hd : Amount S (C 12) d) (hx : Access S (C 12) (Codec.fin M) x)
    (hb : Amount S (C 12) below) (hm : Amount S (C 12) mass) :
    Query S (C 18) (fun u => Hit (i u) k (d u) (x u) (below u) (mass u)) := by
  have room : 1024 ≤ 2 ^ C 0 :=
    by diag_bound S.scale
  have idx := hd.scale (k.isLt.le.trans room)
  have interval := ((hb.scale room).le idx).and (idx.lt ((hb.add hm).scale room))
  have dz := hd.eq (.tiny 0)
  exact ((dz.imp (hx.eq hi)).and (dz.not.imp interval)).mono (by diag_bound S.scale)

theorem check {i a} (hi : Access S (C 12) (Codec.fin M) i)
    (ha : Access S (C 12) (header M) a)
    {z : σ → Round.Stat → ℕ} (hz : ∀ s, Amount S (C 12) (fun u => z u s))
    (room : 1024*Q ≤ 2 ^ C 0) :
    Query S (C 24) (fun u => Round.Check Q (i u) (a u) (z u)) := by
  have vol := ha.snd.fst.val
  have deg := ha.snd.snd.fst.val
  have target := ha.snd.snd.snd
  have x := ha.fst
  have quant := Diagonal.Test.all fun k =>
    hit hi k deg (target.get k) (hz (some (Round.less k))) (hz (some (Round.mass k)))
  have ok (k) := (load ha room).lt ((hz (some (Round.eligible k))).scale room)
  have center := (Diagonal.Test.all (fun k => (ok k).not)).and (x.eq hi)
  have first := Diagonal.Test.ex (fun k => (ok k).and ((x.eq (target.get k)).and
    (Diagonal.Test.all (fun l => (ok l).imp (Diagonal.Test.const (k:=0) (k ≤ l))))))
  exact ((vol.eq (hz none)).and
      ((deg.eq (hz (some none))).and (quant.and (center.or first)))).mono (by
    simp only [Trial, Nat.card_fin]; diag_bound S.scale)

theorem roundTest {e} (h : Info S (C 11) (roundInput M) e)
    (room : 1024*Q ≤ 2 ^ C 0) :
    Query S (C 31) (fun u => Round.Test Q (e u)) := by
  have heads : Info S (C 12) ((Codec.fin M).prod (header M))
      (fun u => (e u).map fun r => (r.2.1, r.2.2.1)) :=
    ⟨(h.self.snd.fst.prod h.self.snd.snd.fst).mono (by diag_bound S.scale),
      fun t => ((h.nbr t).snd.fst.prod (h.nbr t).snd.snd.fst).mono (by diag_bound S.scale),
      fun t => (h.side t).mono (by diag_bound S.scale)⟩
  have i := heads.self.fst
  have a := heads.self.snd
  have rows (s : Round.Stat) : Info S (C 12) ((Codec.fin M).prod (sumRow M))
      (fun u => (e u).map fun r => (r.2.1, r.2.2.2 s)) :=
    ⟨(h.self.snd.fst.prod (h.self.snd.snd.snd.get s)).mono (by diag_bound S.scale),
      fun t => ((h.nbr t).snd.fst.prod ((h.nbr t).snd.snd.snd.get s)).mono (by diag_bound S.scale),
      fun t => (h.side t).mono (by diag_bound S.scale)⟩
  have agree := Diagonal.Test.all (fun t =>
    ((heads.nbr t).fst.eq i).imp (a.eq (heads.nbr t).snd))

  have root : Query S (C 14) (fun u => decide ((e u).self.1 = (e u).self.2.1) = true) :=
    ((h.self.fst.eq h.self.snd.fst).mono (by diag_bound S.scale)).congr (by simp)
  have sums := Diagonal.Test.all (fun s => sumTest (mask (rows s)) root (weight heads room s))
  have eqs := check i a
    (z := fun u s => (Round.sums M).total ((e u).self.2.2.2 s))
    (fun s => (rows s).self.snd.snd.snd.val) room
  exact (agree.and (sums.and eqs)).mono (by
    simp only [Port, Round.stat_card, Nat.card_fin]; diag_bound S.scale)

/-! ## Iteration -/

theorem test {e} (h : Info S (C 9) (input M t) e)
    (room : 1024*Q ≤ 2 ^ C 0) (time : t ≤ C 0) :
    Query S (C 34) (fun u => Separator.Test Q (e u)) := by
  have rd (i : Fin t) : Info S (C 11) (roundInput M)
      (fun u => (e u).map fun r => (r.1, r.2.1 i.castSucc, r.2.2 i)) :=
    ⟨(h.self.fst.prod ((h.self.snd.fst.get i.castSucc).prod (h.self.snd.snd.get i))).mono
        (by diag_bound S.scale),
      fun j => ((h.nbr j).fst.prod
        (((h.nbr j).snd.fst.get i.castSucc).prod ((h.nbr j).snd.snd.get i))).mono
            (by diag_bound S.scale),
      fun j => (h.side j).mono (by diag_bound S.scale)⟩
  have p := h.self.snd.fst
  have steps := Diagonal.Test.all
    (fun i => (roundTest (rd i) room).and
      ((p.get i.succ).eq (h.self.snd.snd.get i).fst.fst))
  exact (((p.get 0).eq h.self.fst).and steps).mono (by
    simp only [Nat.card_fin]; diag_bound S.scale [time])

end Separator.Fast
end OAI.NumberTheory.Transcendence.Tensor.Diagonal
