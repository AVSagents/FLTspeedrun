module -- Simplified for ShortFLT5, adapted from OpenAI.

public import OAI.NumberTheory.Transcendence.Tensor.Diagonal.HostVerify
public import OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBProfile
public import OAI.NumberTheory.Transcendence.Tensor.Diagonal.SoupCalculus
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bound

/-!
# Simulating a soup

It remains to show the score universal. Fix a small, simple soup to simulate.

* Define legal payloads, ordinary (blank or soup row) and exterior (according
  to the site header: identifier, input bit, pin). These have the charges
  of the corresponding soup contribution and also handle three special
  addresses: one checks the configuration size bound, two check that the
  exponent agrees with the pin.
* The local format of the soup lets us test payload legality. By pair lifting
  there is an input which will enforce legality via the packet permissions,
  including unique associated script. We take this input for our simulation.
* There is no circularity: legality is defined for **all** headers, including
  both values of the input bit. It will then work in particular at the bits
  of this very input.
* Thus the score on this input counts ordered arrays of legal ordinary packets,
  with exterior packets forced, subject to address thresholds. Check this
  counts exactly the multisets in the corresponding soup pin count on the
  same input.
-/

@[expose] public section
noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host

set_option exponentiation.threshold 6000

open Codec Recut

variable {s : Scale}

/-- The soup satisfies the simulation budgets. -/
structure Sim (A : Soup s) where
  small : A.SmallB
  data : A.FastData (arityGate s) (arity s)

namespace Sim
variable {A : Soup s} (S : Sim A)

/-! ## Soup charges in notes -/

abbrev publicCodec := S.data.coord.sum Codec.bool.option

theorem public_len : S.publicCodec.len ≤ span s :=
  (S.data.coord_fast.sum fast_bool.option).len_le.trans (by diag_bound s)

def box (c : A.Public) : Box s :=
  (A.publicThreshold c, S.publicCodec.patch (S.publicCodec.intoFin S.public_len) c)

theorem box_injective : Function.Injective S.box :=
  fun _ _ h => patch_injective _ (congrArg Prod.snd h)

section

variable {σ : Type} {D : Signals σ} {q : σ → A.Public → ℤ}
  (r : S.publicCodec.Emissions (arityGate s) D (noteSlots s) q (Fin (noteSlots s)))

def notes (a : σ) : Notes s :=
  fun j => (S.box (r.dst j a), ⟨r.amount j a, (r.small j a).trans
    (Nat.pow_le_pow_right (by decide) (by diag_bound s))⟩)

theorem notes_box (a : σ) (c : A.Public) :
    notesAmt (S.notes r a) (S.box c) = q a c := by
  rw [r.apply]
  refine Finset.sum_congr rfl fun _ _ => ?_
  exact @if_congr _ _ _ (Classical.propDecidable _) (Classical.propDecidable _) _ _ _ _
    S.box_injective.eq_iff rfl rfl

theorem notes_outside (a : σ) {b} (hb : b ∉ Set.range S.box) :
    notesAmt (S.notes r a) b = 0 :=
  Finset.sum_eq_zero fun _ _ => ite_eq_right (fun h => hb ⟨_, h.symm⟩)

theorem easy_notes :
    (notesCodec s).Easy (arityGate s) D (s.B (10^615)) (S.notes r) := by
  refine easy_pi_iff.mpr fun j => easy_prod_iff.mpr ⟨?_, easy_signed_iff.mpr ?_⟩
  · refine easy_prod_iff.mpr ⟨easy_bool_iff.mpr ?_, ?_⟩
    · have ht : Bit (arityGate s) S.publicCodec.src (arity s + 0 + 1) A.publicThreshold :=
        S.data.threshold_easy.sumElim (b := Codec.bool.option) (.const (k := 0) false)
      exact (ht.comp (r.dst_easy j)).mono (by diag_bound s [S.public_len])
    · exact ((r.dst_easy j).patch _).mono (by diag_bound s)
  · exact (r.amount_easy j).mono (by diag_bound s)

end

def fromHeader (h : s.Header) : A.Public → ℤ :=
  let i : ℤ := h.2.2.1.val
  Sum.elim (A.extCharge h.1 h.2.1) (once s (extra (-A.cap) i (-i)) h.1)

def rowEm : S.publicCodec.Emissions (arityGate s) S.data.row.src (noteSlots s)
    A.publicRow (Fin (noteSlots s)) := by
  have e := emits_extra 1 Nat.one_le_two_pow S.data.exp_easy S.data.exp_small
  exact Classical.choice ((S.data.charge_emits.sumElim e).mono (by diag_bound s)).pad

def extEm : S.publicCodec.Emissions (arityGate s) s.headerCodec.src (noteSlots s)
    (fromHeader (A := A)) (Fin (noteSlots s)) := by
  have h := Easy.id s.headerCodec (w := arityGate s) (k := 0)
  have u : (-(A.cap : ℤ)).natAbs ≤ 2^arity s := by
    rw [Int.natAbs_neg, Int.natAbs_natCast]
    exact S.small.trans (by diag_bound s)
  have e := emits_extra _ u (h.snd.snd.fst.fin_val.cast.mono (Nat.zero_le _)) (by
    intro a; rw [Int.natAbs_natCast]; exact a.2.2.1.isLt.le.trans (by diag_bound s))
  have ext := Emits.comp (d := Soup.inputCodec s) S.data.ext_emits (h.fst.prod h.snd.fst)
  have bonus := Emits.ite (h.fst.eq_const (fun _ => false)) e (.zero (k := 0))
  exact Classical.choice
      ((ext.sumElim bonus).mono (by rw [Nat.mul_zero]; diag_bound s [s.pid_len.le])).pad

/-! ## Legal payloads -/

def unit : Weight := ⟨1, le_rfl⟩

def blank (s : Scale) : Payload s where
  label _ := false
  wt := unit
  notes _ := ((false, fun _ => false), zeroAmt)

theorem blank_notes (b : Box s) : notesAmt (blank s).notes b = 0 := by
  simp [notesAmt, blank, zeroAmt]

def row (r : A.Row) : Payload s where
  label := S.data.row.patch (S.data.row.intoFin
    (S.data.row_fast.len_le.trans (by diag_bound s))) r
  wt := ⟨A.weight r, by have := abs_le.mp (A.weight_bound r); omega⟩
  notes := S.notes S.rowEm r

def padded (a : Option A.Row) : Payload s :=
  a.elim (blank s) S.row

theorem row_ne (r) : S.row r ≠ blank s := by
  intro h
  have e := congrArg (fun a => notesAmt a.notes (S.box (.inr none))) h
  change notesAmt (S.notes S.rowEm r) _ = _ at e
  rw [notes_box, blank_notes] at e
  exact one_ne_zero e

theorem padded_injective : Function.Injective S.padded := by
  rintro (_|r) (_|r') h
  · rfl
  · exact (S.row_ne _ h.symm).elim
  · exact (S.row_ne _ h).elim
  · have e : (S.row r).label = (S.row r').label := congrArg Payload.label h
    exact congrArg some (patch_injective _ e)

def exterior (h : s.Header) : Payload s where
  label _ := false
  wt := unit
  notes := S.notes S.extEm h

def Legal : Data s → Prop
  | (none, b) => b ∈ Set.range S.padded
  | (some h, b) => S.exterior h = b

/-! ## Complexity -/

theorem easy_row : (payloadCodec s).Easy (arityGate s) S.data.row.src (s.B (10^620)) S.row :=
  easy_payload_iff.mpr ⟨(Easy.id S.data.row).patch _,
    easy_signed_iff.mpr (S.data.weight_easy.mono (by diag_bound s)),
    (S.easy_notes S.rowEm).mono (by diag_bound s)⟩

theorem easy_exterior :
    (payloadCodec s).Easy (arityGate s) s.headerCodec.src (s.B (10^630)) S.exterior := by
  exact easy_payload_iff.mpr ⟨.const _, .const _, (S.easy_notes S.extEm).mono (by diag_bound s)⟩

theorem test_legal : Test (arityGate s) (dataCodec s).src (testBudget s) S.Legal := by
  let f (r : A.Row) : Data s := (none, S.row r)
  let g (h : s.Header) : Data s := (some h, S.exterior h)
  have he (a : Data s) :
      (a = (none, blank s) ∨ a ∈ Set.range f ∨ a ∈ Set.range g) ↔ S.Legal a := by
    rcases a with ⟨_|h, b⟩ <;> simp [Legal, Set.mem_range, f, g, Option.exists, padded, eq_comm]
  have hb := (Easy.id (dataCodec s) (w := arityGate s) (k := 0)).eq_const (none, blank s)
  have hf : S.data.row.Easy (arityGate s) ((dataCodec s).ofFn f) 0 id :=
    Easy.of_patch (easy_payload_iff.mp (Easy.from_input (dataCodec s) f).snd).1
  have hg : s.headerCodec.Easy (arityGate s) ((dataCodec s).ofFn g) 0 id :=
    Easy.of_some (Easy.from_input (dataCodec s) g).fst
  have hu := S.data.row_fast.test_image (f := f) (d := dataCodec s)
    (easy_prod_iff.mpr ⟨.const _, S.easy_row⟩) hf
  have hv := s.fast_headerCodec.test_image (f := g) (d := dataCodec s)
    (easy_prod_iff.mpr ⟨(Easy.id _).some, S.easy_exterior⟩) hg
  exact ((hb.or (hu.or hv)).congr he).mono (by
    simp only [Nat.mul_zero]
    diag_bound s [(fast_data s 0).len_le])

/-! ## Input and packet correspondence -/

structure Session where
  input : s.Input
  scripts : Data s → Script s
  ok (t : Option s.Header) (u : Packet s) :
    Allowed input t u ↔ S.Legal (t, u.body) ∧ scripts (t, u.body) = u.script

theorem exists_session : Nonempty S.Session := by
  have h : 4 ≤ arityGate s := by diag_bound s
  obtain ⟨x, y, hy⟩ := JointPairs.realize (width_le s) (max_le h le_rfl)
    (s.B_pos _) S.test_legal
  exact ⟨⟨x, y, fun t u => hy (t, u.body) u.script⟩⟩

namespace Session

variable {S} (J : S.Session)

def ord (a : Option A.Row) : Packet s :=
  ⟨S.padded a, J.scripts (none, S.padded a)⟩

def ext (h : s.Header) : Packet s :=
  ⟨S.exterior h, J.scripts (some h, S.exterior h)⟩

theorem allowed_none (u) :
    Allowed J.input none u ↔ ∃ a, J.ord a = u := by
  rcases u with ⟨b, y⟩
  simp only [J.ok, Legal, Set.mem_range, ord, Packet.mk.injEq, ← exists_and_right]
  exact exists_congr fun a => and_congr_right fun e => by rw [e]

theorem allowed_some (h u) :
    Allowed J.input (some h) u ↔ J.ext h = u := by
  rcases u with ⟨b, y⟩
  simp only [J.ok, Legal, ext, Packet.mk.injEq]
  exact and_congr_right fun e => by rw [e]

theorem ord_injective : Function.Injective J.ord :=
  fun _ _ e => S.padded_injective (congrArg Packet.body e)

abbrev Tape (A : Soup s) := Block (s.L + qh s) (Option A.Row)

def plans (i : s.Pin) (a : Tape A) : Plans s :=
  fun p => fun
    | none => J.ext (header J.input i p)
    | some j => J.ord (a (slot s _ (p, j)))

variable (i : s.Pin)

theorem permitted_plans (a) : Permitted J.input i (J.plans i a) := by
  rintro p (_|j)
  · exact (J.allowed_some ..).mpr rfl
  · exact (J.allowed_none ..).mpr ⟨_, rfl⟩

theorem plans_surj {v} (h : Permitted J.input i v) :
    ∃ a, J.plans i a = v := by
  choose u hu using fun p j => (J.allowed_none ..).mp (h p (some j))
  refine ⟨flatten s _ u, funext fun p => funext ?_⟩
  rintro (_|j)
  · exact (J.allowed_some ..).mp (h p none)
  · rw [plans, flatten_slot]
    exact hu p j

open Recut

theorem queue_plans (a) : queue (J.plans i a) = J.ord ∘ a := by
  funext k
  obtain ⟨⟨p, j⟩, rfl⟩ := (slot s _).surjective k
  rw [queue, flatten_slot]
  rfl

theorem plans_injective : Function.Injective (J.plans i) := by
  intro a b e
  have he := congrArg queue e
  rw [queue_plans, queue_plans] at he
  exact funext fun k => J.ord_injective (congrFun he k)

/-! ## Checking the count -/

variable (a : Tape A)

theorem prod_plans {M : Type} [CommMonoid M] (f : Payload s → M) (h : f (blank s) = 1) :
    (∏ p, ∏ k, f (J.plans i a p k).body) =
      ((contents a).map (f ∘ S.row)).prod *
        ∏ p, f (S.exterior (header J.input i p)) := by
  simp only [Fintype.prod_option, Finset.prod_mul_distrib]
  rw [mul_comm, prod_contents,
      ← (slot s (qh s)).prod_comp (fun k => Option.elim (a k) 1 (f ∘ S.row)),
    Fintype.prod_prod_type]
  refine congrArg₂ _ ?_ rfl
  refine Finset.prod_congr rfl fun p _ => Finset.prod_congr rfl fun j _ => ?_
  change f (S.padded (a (slot s _ (p, j)))) = _
  cases a _
  · exact h
  · rfl

theorem sum_plans (f : Payload s → ℤ) (h : f (blank s) = 0) :
    (∑ p, ∑ k, f (J.plans i a p k).body) =
      ((contents a).map (f ∘ S.row)).sum +
        ∑ p, f (S.exterior (header J.input i p)) :=
  J.prod_plans (M := Multiplicative ℤ) i a f h

theorem weights_plans :
    weights (J.plans i a) = A.weights (contents a) := by
  have he := J.prod_plans i a (fun y => y.wt.val) rfl
  change weights _ = A.weights _ * ∏ _ : s.pid, (1 : ℤ) at he
  rwa [Finset.prod_const_one, mul_one] at he

theorem box_plans (c : A.Public) :
    (∑ p, ∑ k, notesAmt (J.plans i a p k).body.notes (S.box c)) =
      A.publicSum (contents a) c + ∑ p, fromHeader (A := A) (header J.input i p) c := by
  refine (J.sum_plans i a (fun y => notesAmt y.notes (S.box c)) (blank_notes _)).trans ?_
  congr 1
  · let ev := Pi.evalAddMonoidHom (fun _ : A.Public => ℤ) c
    refine Eq.trans ?_ (map_multiset_sum ev ((contents a).map A.publicRow)).symm
    rw [Multiset.map_map]
    exact congrArg (fun f => ((contents a).map f).sum) (funext fun r => S.notes_box S.rowEm r c)
  · exact Finset.sum_congr rfl fun p _ => S.notes_box S.extEm _ c

theorem box_outside {b} (hb : b ∉ Set.range S.box) :
    (∑ p, ∑ k, notesAmt (J.plans i a p k).body.notes b) = 0 := by
  refine Finset.sum_eq_zero fun p _ => Finset.sum_eq_zero fun k _ => ?_
  cases k with
  | none => exact S.notes_outside S.extEm _ hb
  | some j =>
    change notesAmt (S.padded (a (slot s _ (p, j)))).notes b = 0
    cases a _
    · exact blank_notes b
    · exact S.notes_outside S.rowEm _ hb

def Pinned (m : Multiset A.Row) : Prop :=
  A.Valid J.input m ∧ A.exponent m = -(i.1.val : ℤ)

theorem admissible_plans :
    Admissible J.input i (J.plans i a) ↔
      Monotone (J.ord ∘ a) ∧ J.Pinned i (contents a) := by
  rw [← J.queue_plans i]
  have ok : (∀ c, (∑ p, ∑ k, notesAmt (J.plans i a p k).body.notes (S.box c)) ≤
      (S.box c).1.toNat) ↔ J.Pinned i (contents a) := by
    simp only [box_plans]
    simp only [Soup.publicSum_eq, box, Soup.publicThreshold, Sum.forall,
      Sum.elim_inl, Sum.elim_inr, fromHeader, header, sum_once, Option.forall,
      Bool.forall_bool, extra, Bool.toNat_false, Nat.cast_zero]
    constructor
    · rintro ⟨hc, hs, hl, hu⟩
      exact ⟨⟨by omega, by omega, by omega, hc⟩, by omega⟩
    · rintro ⟨⟨hs, _, _, hc⟩, he⟩
      exact ⟨hc, by omega, by omega, by omega⟩
  rw [← ok]
  refine ⟨fun h => ⟨h.sorted, fun _ => h.box _⟩, fun ⟨hs, h⟩ =>
    ⟨J.permitted_plans i a, hs, fun b => ?_⟩⟩
  by_cases hb : b ∈ Set.range S.box
  · obtain ⟨c, rfl⟩ := hb; exact h c
  · rw [box_outside _ _ _ hb]
    exact Int.natCast_nonneg _

/-! ## Matching counts -/

abbrev Good := {a : Tape A // Monotone (J.ord ∘ a) ∧ J.Pinned i (contents a)}

theorem score_eq :
    score J.input i = ∑ᶠ a : J.Good i, A.weights (contents a.val) := by
  unfold score
  refine transport (fun a => ⟨J.plans i a.val, (J.admissible_plans ..).mpr a.property⟩)
    (fun _ _ e => Subtype.ext (J.plans_injective i (congrArg Subtype.val e)))
    (fun a => J.weights_plans i a.val) ?_
  rintro ⟨v, hv⟩ -
  obtain ⟨a, rfl⟩ := J.plans_surj i hv.permitted
  exact ⟨⟨a, (J.admissible_plans ..).mp hv⟩, rfl⟩

theorem score_pinCounts : score J.input i = A.pinCounts J.input i.1.val := by
  let : LinearOrder (Option A.Row) := LinearOrder.lift' J.ord J.ord_injective
  rw [score_eq, Soup.pinCounts]
  symm
  refine transport (fun a => ⟨contents a.val, a.property.2.1⟩) ?_ ?_ ?_
  · intro a b e
    apply Subtype.ext
    exact contents_inj (v := a.val) (w := b.val) a.property.1 b.property.1
      (congrArg Subtype.val e)
  · intro a
    exact ite_eq_left a.property.2.2
  · rintro ⟨m, hm⟩ hn
    have he : A.exponent m = -(i.1.val : ℤ) := of_not_not (fun h => hn (ite_eq_right h))
    have h : m.card ≤ Fintype.card (Pos (s.L + qh s)) := by
      rw [Fintype.card_fin, pow_add, pow_qh]
      exact hm.size.trans S.small
    obtain ⟨a, ha, rfl⟩ := exists_contents_eq m h
    exact ⟨⟨a, ha, hm, he⟩, rfl⟩

theorem diagonal :
    (verifier s).val J.input = 1 + A.val J.input := by
  apply val_eq_one_add
  intro j
  rw [verifier_count, J.score_pinCounts]

end Session
end Sim

theorem assemblyStep : HostDiagonal := by
  intro s
  refine ⟨verifier s, verifier_fast s, ?_⟩
  rintro A h ⟨d⟩
  obtain ⟨J⟩ := Sim.exists_session (A := A) ⟨h, d⟩
  exact ⟨J.input, J.diagonal⟩

end OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host
