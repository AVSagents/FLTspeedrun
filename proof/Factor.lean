import Mathlib.NumberTheory.Multiplicity
import Mathlib.Algebra.GCDMonoid.Nat
import Mathlib.Data.Nat.Prime.Int

private theorem flt_factor_int {x y : ℤ} {z p : ℕ} (hp : p.Prime) (ho : Odd p)
    (h : x.natAbs.Coprime y.natAbs) (he : y^p - x^p = (z : ℤ)^p) :
    (∃ t : ℕ, (y-x).natAbs = t^p) ∨ (∃ t : ℕ, (y-x).natAbs = p^(p-1)*t^p) := by
  let R := ∑ i ∈ Finset.range p, y^i * x^(p-1-i)
  have prod : (y-x).natAbs * R.natAbs = z^p := by
    rw [mul_comm, ← Int.natAbs_mul, geom_sum₂_mul, he, Int.natAbs_pow, Int.natAbs_natCast]
  have unit : ∀ {q : ℕ}, q.Prime → q ∣ (y-x).natAbs → ¬ (q : ℤ) ∣ y := by
    intro q hq hd hy
    have hx := (dvd_iff_dvd_of_dvd_sub (Int.natCast_dvd.mpr hd)).mp hy
    exact hq.not_dvd_one
        (h.gcd_eq_one ▸ Nat.dvd_gcd (Int.natCast_dvd.mp hx) (Int.natCast_dvd.mp hy))
  have common : ∀ {q : ℕ}, q.Prime → q ∣ (y-x).natAbs → q ∣ R.natAbs → q = p := by
    intro q hq hd hr
    apply (Nat.prime_dvd_prime_iff_eq hq hp).mp
    by_contra hn
    exact not_dvd_geom_sum₂ (Nat.prime_iff_prime_int.mp hq) (Int.natCast_dvd.mpr hd)
      (unit hq hd) (mt Int.natCast_dvd_natCast.mp hn) (Int.natCast_dvd.mpr hr)
  by_cases hd : p ∣ (y-x).natAbs
  · right
    have hv : emultiplicity (p : ℤ) R = ↑(1 : ℕ) :=
      emultiplicity_geom_sum₂_eq_one (Nat.prime_iff_prime_int.mp hp) ho
        (Int.natCast_dvd.mpr hd) (unit hp hd)
    obtain ⟨h₁,h₂⟩ := emultiplicity_eq_coe.mp hv
    rw [pow_one] at h₁
    obtain ⟨k,hk⟩ := Int.natCast_dvd.mp h₁
    have hk' : ¬ p ∣ k := by
      intro hm
      apply h₂
      rw [pow_succ, pow_one, ← Nat.cast_mul, Int.natCast_dvd, hk]
      exact mul_dvd_mul_left _ hm
    have hc : ((y-x).natAbs * p).Coprime k := by
      refine Nat.coprime_mul_iff_left.mpr ⟨Nat.coprime_of_dvd ?_, hp.coprime_iff_not_dvd.mpr hk'⟩
      intro q hq ha hb
      have eq := common hq ha (hk ▸ dvd_mul_of_dvd_right hb p)
      exact hk' (eq ▸ hb)
    rw [hk, ← mul_assoc] at prod
    obtain ⟨u,hu⟩ := exists_eq_pow_of_mul_eq_pow (Nat.isUnit_iff.mpr hc.gcd_eq_one) prod
    obtain ⟨t,ht⟩ := hp.dvd_of_dvd_pow (show p ∣ u^p from hu ▸ dvd_mul_left _ _)
    refine ⟨t, Nat.mul_right_cancel hp.pos ?_⟩
    rw [hu, ht, mul_pow, mul_right_comm, ← pow_succ, Nat.sub_add_cancel hp.pos]
  · left
    have hc : (y-x).natAbs.Coprime R.natAbs := Nat.coprime_of_dvd fun q hq ha hb =>
      hd ((common hq ha hb) ▸ ha)
    exact exists_eq_pow_of_mul_eq_pow (Nat.isUnit_iff.mpr hc.gcd_eq_one) prod

theorem flt_factor {x y z p : ℕ} (hp : p.Prime) (ho : Odd p) (h : x.Coprime y)
    (hxy : x < y) (he : y^p = x^p + z^p) :
    (∃ t : ℕ, y-x = t^p) ∨ (∃ t : ℕ, y-x = p^(p-1)*t^p) := by
  have hh : (y:ℤ)^p - (x:ℤ)^p = (z:ℤ)^p := by
    rw [sub_eq_iff_eq_add, add_comm]
    exact_mod_cast he
  simpa only [← Int.ofNat_sub hxy.le, Int.natAbs_natCast] using
    flt_factor_int hp ho (by simpa using h) hh

theorem flt_factor_add {x y z p : ℕ} (hp : p.Prime) (ho : Odd p) (h : x.Coprime y)
    (he : x^p + y^p = z^p) :
    (∃ t : ℕ, x+y = t^p) ∨ (∃ t : ℕ, x+y = p^(p-1)*t^p) := by
  have hh : (x:ℤ)^p - (-(y:ℤ))^p = (z:ℤ)^p := by
    rw [ho.neg_pow, sub_neg_eq_add]
    exact_mod_cast he
  simpa only [sub_neg_eq_add, ← Int.natCast_add, Int.natAbs_natCast] using
    flt_factor_int hp ho (by simpa using h.symm) hh
