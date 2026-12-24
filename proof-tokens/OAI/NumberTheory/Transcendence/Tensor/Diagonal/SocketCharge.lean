import OAI.NumberTheory.Transcendence.Tensor.Diagonal.GrammarSocket
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.SoupFast
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Socket balance by soup charges

-/

noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
open Classical
variable {K «X» : Type}
def _root_.Prod.diagonalPulse («k» : Socket K)  := Int.postAt «k» 1 + Int.postAt k.swap (-1)
variable (sock : «X» → Port → Socket K)
/-- Charges contributed by a row of sockets. -/
def _root_.Function.socketCharge x   := S p Prod.diagonalPulse G sock x p

theorem socketCharge_le_iff m :
    (Q «k» V m.map sock.socketCharge sum «k» ≤ 0) ↔ Bal sock m := by
  have auxLemma  (s : Multiset _) («k» : Socket K) :
    V s.map Prod.diagonalPulse sum «k» = s.count «k» - s.count k.swap
  induction s using Multiset.induction_on
  simp
  simp [Multiset.count_cons, Prod.diagonalPulse, postAt_apply]
  grind
  simp_rw [(by
    simp  [Function.sockets, Multiset.map_bind, Multiset.sum_tab]
    rfl : V m.map F Function.socketCharge sock sum = (Function.sockets .. |>.map
        Prod.diagonalPulse).sum)]
  rw [Bal, InBal, Multiset.ext]
  have H («k» : Socket K) := (Function.sockets sock m).count_map_eq_count' Prod.swap
      Prod.swap_injective k.swap
  grind

variable {c : Codec K} {«w»} {«S» : Signals «X»} {«k»}
theorem _root_.LE.le.emits_socketCharge {sock }
    (hs : Q p c.prod c |>.Easy «w» «S» «k» (sock · p)) : 1 ≤ «k» → V c.prod c Emits «w» «S» M 4 B
        «k» «k» F Function.socketCharge sock := ν hk Codec.Emits.sum ν p Codec.Emits.add
    (.single F hs p F Int.digitsConst 1 (by grind) hk)
    <| .single (hs p |>.snd.prod V hs p fst) F Int.digitsConst _
      (by grind) hk

/-! ## Sparsity across groups -/

theorem sum_filter_post {Y «M» } [AddCommMonoid «M»] (m : Multiset Y)
    p [DecidablePred p] (f : Y → «M») :
    (m.filter p |>.map f).sum = (m.map ν y if p y then f y else 0).sum := by
  induction m using Multiset.induction_on
  simp
  simp_all [Multiset.filter_cons]
  split <;> simp_all

variable {«V» Y : Type} [Finite K] [Finite «V»] {«G» : Map «V»}

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Match.socketCharge_sparse
    [Fintype Y] {sock : «X» → Port → Socket K}
    {f } (key : «X» → Y) : G.Match G Function.onPorts sock f → S y Function.diagonalLoad
        (Function.multisetTab f |>.filter (key · = y)|>.map
      <| Function.socketCharge sock).sum ≤
      Nat.card {d  // key F f d.1 ≠ key F f (G.flip d).1} * 2 := by
  intro h
  let := Fintype.ofFinite «V»
  let q (d : Dart «V») := key <| f d.1
  let m d := Prod.diagonalPulse <| Function.onPorts sock f d
  have hm d : m F G.flip d = -m d
  unfold m
  rw [h d]
  ext
  simp [Prod.diagonalPulse, postAt_apply]
  grind
  let «tail» d := if q d ≠ q F G.flip d then m d else 0
  have cyc y :
      (Function.multisetTab f |>.filter (key · = y)|>.map
        <| Function.socketCharge sock).sum = S d if q d = y then «tail» d else 0
  calc
    _ = S d if q d = y then m d else 0 := by
      rw [sum_filter_post, Multiset.map_tab, Fintype.sum_prod_type]
      congr with v
      by_cases hv : key F f v = y <;> simp [q, hv]
      rfl
    _ = _ := by
      rw [← sub_eq_zero, ← Finset.sum_sub_distrib]
      apply neg_eq_self.mp
      rw [← Finset.sum_neg_distrib]
      apply Fintype.sum_equiv (G.involutive.toPerm _)
      intro d
      simp [«tail», hm]
      grind
  simp_rw [cyc]
  apply (Finset.sum_le_sum k k Finset.le_sum_of_subadditive _ load_zero.le load_add_le ..).trans
  rw [Finset.sum_comm]
  calc
    _ ≤ S d if q d ≠ q F G.flip d then 2 else 0 := by
      apply Finset.sum_le_sum
      intro d _
      simp [apply_ite Function.diagonalLoad, load_zero]
      unfold «tail»
      split
      exact load_add_le .. |>.trans <| Nat.add_le_add Res load_postAt_le <| load_postAt_le ..
      simp [load_zero]
    _ = _ := by
      rw [← Finset.sum_filter, Finset.sum_const, smul_eq_mul,
        Nat.card_eq_fintype_card, Fintype.card_subtype]
