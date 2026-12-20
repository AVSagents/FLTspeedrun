import Factor
import Mathlib.NumberTheory.FLT.Three
import Mathlib.NumberTheory.FLT.Four
import OAI.NumberTheory.Beal.PrimitiveSum

set_option autoImplicit false

namespace OAI.NumberTheory.Beal

/-- The only five possible positive linear factors below 5^5. -/
private def choices : List ℕ := [1, 32, 243, 625, 1024]

private lemma choices_mem {d : ℕ} (pos : 0 < d) (small : d < 3125)
    (h : (∃ t : ℕ, d = t^5) ∨ (∃ t : ℕ, d = 5^(5-1)*t^5)) :
    d ∈ choices := by
  rcases h with ⟨t,rfl⟩ | ⟨t,rfl⟩
  · have ht : t < 5 := lt_of_pow_lt_pow_left' 5 small
    interval_cases t <;> first | decide | contradiction
  · have ht : t < 2 := lt_of_pow_lt_pow_left' 5 (by omega)
    interval_cases t <;> first | decide | contradiction

/-- If r=z-x, s=z-y, t=x+y then the three expressions are 2x, 2y, 2z.
The kernel checks just 5^3 triples. -/
private lemma no_five :
    ∀ r ∈ choices, ∀ s ∈ choices, ∀ t ∈ choices, r < s+t → s < r+t →
    (s+t-r)^5 + (r+t-s)^5 ≠ (r+s+t)^5 := by decide +kernel

private lemma five {x y z : ℕ} (hx : 0 < x) (hy : 0 < y)
    (hab : x.Coprime y) (hac : x.Coprime z) (hbc : y.Coprime z)
    (eq : x^5+y^5 = z^5) (small : z^5 < 2^51) : False := by
  have xz : x < z := lt_of_pow_lt_pow_left' 5 (by have := pow_pos hy 5; omega)
  have yz : y < z := lt_of_pow_lt_pow_left' 5 (by have := pow_pos hx 5; omega)
  have zlt : z < 1200 := lt_of_pow_lt_pow_left' 5 (small.trans_le (by decide))
  have hp : Nat.Prime 5 := by decide
  have ho : Odd (5:ℕ) := ⟨2,rfl⟩
  have r := choices_mem (by omega) (by omega) (flt_factor hp ho hac xz eq.symm)
  have s := choices_mem (by omega) (by omega)
    (flt_factor hp ho hbc yz (by rw [add_comm]; exact eq.symm : z^5 = y^5+x^5))
  have t := choices_mem (by omega) (by omega) (flt_factor_add hp ho hab eq)
  apply no_five _ r _ s _ t (by omega) (by omega)
  rw [show z-y+(x+y)-(z-x) = 2*x by omega, show z-x+(x+y)-(z-y) = 2*y by omega,
      show z-x+(z-y)+(x+y) = 2*z by omega, mul_pow, mul_pow, mul_pow, ← mul_add, eq]

private lemma large {x y z p : ℕ} (hx : 0 < x) (hy : 0 < y) (hab : x.Coprime y)
    (hp : p.Prime) (ho : Odd p) (h7 : 7 ≤ p)
    (eq : x^p+y^p = z^p) (small : z^p < 2^40) : False := by
  have xz : x < z := lt_of_pow_lt_pow_left' p (by have := pow_pos hy p; omega)
  have yz : y < z := lt_of_pow_lt_pow_left' p (by have := pow_pos hx p; omega)
  have zlt : z < 64 := lt_of_pow_lt_pow_left' p
    (small.trans_le (le_trans (by decide : 2^40 ≤ (64:ℕ)^7)
      (Nat.pow_le_pow_right (by decide) h7)))
  rcases flt_factor_add hp ho hab eq with ⟨t,ht⟩ | ⟨t,ht⟩
  · have h2 : 2 ≤ t := by
      by_contra! h
      have : t^p ≤ 1 := (Nat.pow_le_pow_left (by omega : t ≤ 1) p).trans (by simp)
      omega
    have := (Nat.pow_le_pow_right (by decide : 0 < 2) h7).trans (Nat.pow_le_pow_left h2 p)
    omega
  · have h1 : 1 ≤ t^p := Nat.pos_of_ne_zero (by intro h; rw [h,mul_zero] at ht; omega)
    have := calc
      7^6 ≤ p^6 := Nat.pow_le_pow_left h7 _
      _ ≤ p^(p-1) := Nat.pow_le_pow_right hp.pos (by omega)
      _ ≤ x+y := by rw [ht]; exact Nat.le_mul_of_pos_right _ h1
    omega

theorem flt_of_bounds
    (bound : ∀ {T U V m : ℕ}, PrimitiveSum T U V → T = U + V →
      Full m T → Full m U → Full m V → 5 ≤ m → T < 2^51 ∧ (7 ≤ m → T < 2^40)) :
    FermatLastTheorem := by
  apply FermatLastTheorem.of_odd_primes
  intro p hp ho
  have alt : p = 3 ∨ p = 5 ∨ 7 ≤ p := by
    have := hp.two_le
    obtain ⟨k,hk⟩ := ho
    omega
  rcases alt with rfl | h
  · exact fermatLastTheoremThree
  apply fermatLastTheoremWith_of_fermatLastTheoremWith_coprime
  intro a b c ha hb hc hg eq
  have ab : (a^p).Coprime (b^p) := by
    apply Nat.coprime_of_dvd
    intro q hq qa qb
    have qc : q ∣ c^p := eq ▸ dvd_add qa qb
    have hd : q ∣ Finset.gcd {a,b,c} id := by
      rw [Finset.dvd_gcd_iff]
      simp [hq.dvd_of_dvd_pow qa, hq.dvd_of_dvd_pow qb, hq.dvd_of_dvd_pow qc]
    exact hq.not_dvd_one (hg ▸ hd)
  replace ha := Nat.pos_of_ne_zero ha
  replace hb := Nat.pos_of_ne_zero hb
  replace hc := Nat.pos_of_ne_zero hc
  have prim : PrimitiveSum (a^p) (b^p) (c^p) :=
    ⟨pow_pos ha _, pow_pos hb _, pow_pos hc _, ab,
     by rw [← eq]; exact Nat.coprime_add_self_right.mpr ab.symm,
     by rw [← eq, Nat.add_comm]; exact Nat.coprime_add_self_right.mpr ab,
     Or.inr (Or.inr eq.symm)⟩
  have bounds := bound prim.cab eq.symm (Full.pow hc p) (Full.pow ha p) (Full.pow hb p) (by omega)
  have cop {u v : ℕ} (cp : (u^p).Coprime (v^p)) : u.Coprime v := by
    rwa [Nat.coprime_pow_left_iff hp.pos, Nat.coprime_pow_right_iff hp.pos] at cp
  rcases h with rfl | h7
  · exact five ha hb (cop ab) (cop prim.ac) (cop prim.bc) eq bounds.1
  · exact large ha hb (cop ab) hp ho h7 eq (bounds.2 h7)

end OAI.NumberTheory.Beal
