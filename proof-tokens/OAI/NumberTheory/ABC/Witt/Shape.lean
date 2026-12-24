import OAI.NumberTheory.ABC.Witt.Basic
import OAI.NumberTheory.Beal.Profile.Shape
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
open OAI.NumberTheory.Beal.Profile
namespace OAI.NumberTheory.ABC.Witt.W
variable {«R» «T» : Type} [CommRing «R»] [CommRing «T»]
  {p : ℕ} [Fact p.Prime] {m n : ℕ}
/-! ## Truncated operations -/
variable (h : m ≤ n)
lemma trunc_surjective : Function.Surjective <| h.wTrunc (p := p) («R» := «R») :=
  ofFull_surjective.of_comp (g := ofFull)

@[simp] lemma trunc_teich (x : «R») : h.wTrunc (p := p) F teich x = teich x := rfl

open WittVector in
/-- In a vector of length n+1 only the constant coefficient survives n shifts. -/
lemma final_shift (x : p.WittVector «R») :
    ofFull (s := u n) (verschiebung^[n] x) =
    «mk» ν j if j.val = n then x.coeff 0 else 0 := by
  ext j
  by_cases h : j.val = n
  simpa [h] using x.iterate_verschiebung_coeff n 0
  simpa [h] using x.iterate_verschiebung_coeff_eq_zero <| by omega

open WittVector in
/-- Embedding into the final coordinate of W of length n+1. -/
def final : «R» →+ «W» p u n «R» where
  toFun x := «mk» ν j if j.val = n then x else 0
  map_zero' := by ext; simp
  map_add' x y := by
    have := final_shift (n := n) <| p.teichmuller x + p.teichmuller y
    rw [iterate_map_add, map_add, final_shift, final_shift, add_coeff_zero] at this
    simp_all

@[simp] lemma slot_final (x : «R») (j : Fin u n) :
    (final (p := p) x).slot j = if j.val = n then x else 0 := rfl
@[simp] lemma map_final (f : «R» →+* «T») x :
    map (p := p) (s := u n) f F final x = final F f x := by
  ext
  simp_all [apply_ite]

lemma exact_final : Function.Exact final <| n.le_succ.wTrunc (p := p) («R» := «R») := by
  intro x
  constructor
  intro hx
  use x.slot n.last
  ext j
  change (if j.val = n then x.slot n.last else 0) = _
  split
  grind
  have := congrArg (·.slot ⟨j, by omega⟩) hx
  rw [slot_zero] at this
  exact this.symm
  rintro ⟨x,rfl⟩
  ext j
  rw [slot_zero]
  exact ite_eq_right (by omega : j.val ≠ n)

def ghostFun (x : «W» p ..) :=
  ∑ j : Fin u n, T p «R» ^ j.val * x.slot j ^ p ^ C n j.val
variable (x : p.WittVector «R»)
lemma ghostFun_ofFull :
    ghostFun (n := n) F ofFull x = WittVector.ghostComponent n x := by
  rw [WittVector.ghostComponent_apply, aeval_wittPolynomial, ← Fin.sum_univ_eq_sum_range]
  rfl

/-- The final ghost map. -/
def ghost : «W» p u n «R» →+* «R» :=
  RingHom.ofDesc ghostFun _ ghostFun_ofFull

@[simp] lemma ghost_teich (x : «R») : ghost (n := n) (p := p) F teich x = x ^ p ^ n := by
  change ghostFun  F ofFull _ = _
  rw [ghostFun_ofFull, WittVector.ghostComponent_teichmuller]

instance [Finite «R»] : Finite <| «W» p n «R» := Finite.of_equiv _ slotEquiv.symm

/-! ## Weighted shape -/

variable (p n)
/-- W with the usual positive grading. -/
abbrev _root_.Nat.wShape : Shape where
  «X» := «W» p n
  group := by
    intros
    infer_instance
  D := n.Fin
  «w» i := p ^ i.val
  pos i := pow_pos (Fact.out : p.Prime).pos _
  coord := slotEquiv
  map f := map f |>.toAddMonoidHom
  scale r := AddMonoidHom.mulLeft <| teich r
  coord_map _ _ _ := rfl
  coord_scale := slot_teich_mul

abbrev _root_.Nat.final_op : Shape.Unary (p^n) 1 .id F p.wShape u n where
  f := final
  map_f := map_final
  f_scale c x := by
    ext j
    simp_all [slot_teich_mul]

lemma _root_.Nat.reflects_final : V p.final_op n Reflects := by
  intro
  use n.last
  constructor
  simp
  exact ν x ite_eq_left rfl

-- 27
abbrev _root_.Nat.ghost_op : Shape.Unary 1 (p^n) F p.wShape u n .id where
  f := ghost.toAddMonoidHom
  map_f f x := (by
    simp [ghost, RingHom.ofDesc, ghostFun] : ghost G map f x = f F ghost x)
  f_scale  := by simp

abbrev mul_op : Shape.Bilin F p.wShape n F p.wShape n F p.wShape n where
  f := AddMonoidHom.mul
  map_f f := by simp
  scale_l c := mul_assoc _
  scale_r c x := mul_left_comm x _

variable {n}
abbrev trunc_op  : Shape.Unary 1 1 F p.wShape n F p.wShape m where
  f := h.wTrunc.toAddMonoidHom
  map_f _ _ := rfl
  f_scale c x := map_mul h.wTrunc ..
