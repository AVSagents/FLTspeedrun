import OAI.NumberTheory.ABC.Witt.Shape
-- Revised for ShortFLT9, adapted from OpenAI.

noncomputable section
namespace OAI.NumberTheory.Beal.Jets
/-- R / k. -/
def Red («k» : ℕ) («R» : Type) [CommRing «R»] := «R» ⧸ Ideal.span {T «k» «R»}
deriving CommRing

namespace Red
variable {«R»} [CommRing «R»]
  («k»)
def _root_.Nat.redMk : «R» →+* Red «k» «R» := Ideal.Quotient.mk _
lemma _root_.Nat.redSurj : Function.Surjective <| Nat.redMk «k» («R» := «R») :=
    Ideal.Quotient.mk_surjective

instance [Finite «R»] : Finite <| Red «k» «R» := Finite.of_surjective _ «k».redSurj
variable {«k»} in
@[simp] lemma mk_eq_zero {x } : Nat.redMk «k» x = 0 ↔ T «k» «R» ∣ x :=
    Ideal.Quotient.eq_zero_iff_dvd ..
variable {«k»} in
@[simp] lemma cast_self : T «k» G Red «k» «R» = 0 := by rw [← map_natCast «k».redMk, mk_eq_zero]
end Red
end OAI.NumberTheory.Beal.Jets

namespace OAI.NumberTheory.ABC.Witt.W
open OAI.NumberTheory.Beal.Jets
variable {«R» «T» : Type} [CommRing «R»] [CommRing «T»]
  {p : ℕ} [Fact p.Prime] {n m}
lemma map_surj (f : «R» →+* «T») : Function.Surjective f → Function.Surjective (map (p := p) (s :=
    n) f) :=
  by
  intro hf x
  use ⟨(Function.surjInv hf <| x.slot ·)⟩, ext k Function.surjInv_eq ..

section
variable (hp : T p «R» = 0)
include hp
lemma _root_.Eq.slot_p_pow i j :
    (T p W «W» p n «R» ^i).slot j = if j.val = i then 1 else 0 := by
  cases subsingleton_or_nontrivial «R»
  exact Subsingleton.elim ..
  have  := CharP.charP_iff_prime_eq_zero Fact.out |>.mpr hp
  rw [← map_natCast ofFull, ← map_pow]
  split
  subst i; exact WittVector.coeff_p_pow ..
  rename_i h; exact P WittVector.coeff_p_pow_eq_zero h

end
variable (h : n ≤ u m)
-- 23
lemma _root_.LE.le.ker_late :
    RingHom.ker F V map p.redMk comp h.wTrunc ≤
      RingHom.ker ((Nat.redMk <| p^n).comp <| ghost (p := p) («R» := «R»)) := by
  intro x hx
  rw [RingHom.mem_ker, RingHom.comp_apply] at hx ⊢
  rw [Red.mk_eq_zero, Nat.cast_pow]
  change _ ∣ ghostFun x
  apply Finset.dvd_sum
  intro i _
  by_cases hi : i.val < n
  have hh := congrArg (·.slot mk _ hi) hx
  rw [slot_map,  slot_zero, Red.mk_eq_zero] at hh
  let localVal := m - i.val
  have : localVal < p ^ localVal := Nat.lt_pow_self (Fact.out (p := p.Prime)).one_lt
  apply (pow_dvd_pow _ <| show n ≤ i.val + p ^ localVal by omega).trans
  simpa [pow_add] using mul_dvd_mul_left _ F hh.pow_dvd_pow_of_dvd _
  exact dvd_mul_of_dvd_left G pow_dvd_pow _ F le_of_not_gt hi _

/-- m-th ghost, from length n over R/p into R/p^n. -/
def _root_.LE.le.wLate : «W» p n G Red p «R» →+* Red (p^n) «R» :=
  RingHom.liftOfSurjective F V map _ comp _ w X map_surj _ F Nat.redSurj _ comp trunc_surjective h
      mk _ h.ker_late

lemma _root_.LE.le.late_trunc h (x : «W» p u m «R») :
    LE.le.wLate h G map p.redMk F h.wTrunc x = Nat.redMk (p^n) F ghost x :=
  RingHom.liftOfSurjective_comp_apply ..

lemma late_teich (x : «R») :
    h.wLate w teich p.redMk x = Nat.redMk _ (x ^ p^m) := by
  simpa using h.late_trunc (p := p) F teich x

