import Mathlib.FieldTheory.Finite.Basic

/-! An elementary sieve for the remaining small solutions of Fermat's equation. -/

/-- Divide by y^p modulo q. Every nonzero pth power then has nth power 1. -/
private theorem auxiliary {x y z p : ℕ} (eq : x^p + y^p = z^p)
    (n : ℕ) (hq : (p*n+1).Prime)
    (test : ∀ a : Fin (p*n+1), (a.val^p+1)^n % (p*n+1) = 1 → a.val = 0) :
    p*n+1 ∣ x ∨ p*n+1 ∣ y ∨ p*n+1 ∣ z := by
  let : Fact (p*n+1).Prime := ⟨hq⟩
  let : Fact (1 < p*n+1) := ⟨hq.one_lt⟩
  by_contra! h
  simp only [← ZMod.natCast_eq_zero_iff] at h
  obtain ⟨hx,hy,hz⟩ := h
  apply div_ne_zero hx hy
  apply (ZMod.val_eq_zero _).mp
  refine test ⟨_, ZMod.val_lt ((x:ZMod (p*n+1)) / (y:ZMod (p*n+1)))⟩ ?_
  dsimp only
  rw [← ZMod.val_natCast, Nat.cast_pow, Nat.cast_add, Nat.cast_pow,
    Nat.cast_one, ZMod.natCast_zmod_val]
  refine (congrArg ZMod.val ?_).trans (ZMod.val_one (p*n+1))
  rw [div_pow, div_add_one (pow_ne_zero p hy), ← Nat.cast_pow, ← Nat.cast_pow,
    ← Nat.cast_add, eq, Nat.cast_pow, Nat.cast_pow, ← div_pow, ← pow_mul]
  exact ZMod.pow_card_sub_one_eq_one (div_ne_zero hz hy)

/-- Auxiliary prime q = pn+1 for each prime exponent from 7 to 53. -/
private def index : ℕ → ℕ
  | 7 => 70
  | 11 | 17 => 8
  | 13 | 37 | 43 => 4
  | 19 | 31 => 10
  | 47 => 14
  | _ => 2

private theorem table : ∀ i : Fin 55, 7 ≤ i.val → i.val.Prime →
    let p := i.val
    let n := index p
    (p*n+1).Prime ∧ (∀ a : Fin (p*n+1), (a.val^p+1)^n % (p*n+1) = 1 → a.val = 0) ∧
      2^55 ≤ (p*n+1)^p := by decide +kernel

/-- The remaining two coordinates are small multiples of 71 and 101.
Their fifth powers cannot be equal or opposite modulo 41^5. -/
private theorem pair_test {a b : ℕ} (ha : 0 < a) (hb : 0 < b)
    (ha' : a < 2048) (hb' : b < 2048) (ha₁ : 71 ∣ a) (hb₁ : 101 ∣ b) :
    a^5 % 41^5 ≠ b^5 % 41^5 ∧ ¬41^5 ∣ a^5 + b^5 := by
  obtain ⟨u,rfl⟩ := ha₁
  obtain ⟨v,rfl⟩ := hb₁
  have h : ∀ i : Fin 29, ∀ j : Fin 21, 0 < i.val → 0 < j.val →
      let x := (71*i.val)^5
      let y := (101*j.val)^5
      x % 41^5 ≠ y % 41^5 ∧ ¬41^5 ∣ x+y := by decide +kernel
  exact h ⟨u,by omega⟩ ⟨v,by omega⟩ (by dsimp; omega) (by dsimp; omega)

private theorem fifth {x y z : ℕ} (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (hxx : x < 2048) (hyy : y < 2048) (hzz : z < 2048) (h41 : 41 ∣ x)
    (h71 : 71 ∣ x ∨ 71 ∣ y ∨ 71 ∣ z) (h101 : 101 ∣ x ∨ 101 ∣ y ∨ 101 ∣ z) :
    x^5 + y^5 ≠ z^5 ∧ x^5 + z^5 ≠ y^5 ∧ y^5 + z^5 ≠ x^5 := by
  have h : (71 ∣ y ∧ 101 ∣ z) ∨ (71 ∣ z ∧ 101 ∣ y) := by omega
  have hx' := pow_dvd_pow_of_dvd h41 5
  rcases h with ⟨a,b⟩|⟨a,b⟩
  · have := pair_test hy hz hyy hzz a b
    omega
  · have := pair_test hz hy hzz hyy a b
    omega

theorem no_small_fermat {x y z p : ℕ} (hx : 0 < x) (hy : 0 < y) (hp : p.Prime)
    (h5 : 5 ≤ p) (eq : x^p + y^p = z^p) (small : z^p < 2^55) : False := by
  have xz : x < z := lt_of_pow_lt_pow_left' p (by have := pow_pos hy p; omega)
  have yz : y < z := lt_of_pow_lt_pow_left' p (by have := pow_pos hx p; omega)
  by_cases h : p = 5
  · subst p
    have hz : z < 2048 := lt_of_pow_lt_pow_left' 5 (small.trans_le (by decide))
    have h₁ := auxiliary eq 14 (by decide) (by decide +kernel)
    have h₂ := auxiliary eq 20 (by decide) (by decide +kernel)
    have h₃ := hx.trans xz
    rcases auxiliary eq 8 (by decide) (by decide +kernel) with h|h|h
    · exact (fifth hx hy h₃ (xz.trans hz) (yz.trans hz) hz h h₁ h₂).1 eq
    · exact (fifth hy hx h₃ (yz.trans hz) (xz.trans hz) hz h (by tauto) (by tauto)).1
        ((add_comm ..).trans eq)
    · exact (fifth h₃ hx hy hz (xz.trans hz) (yz.trans hz) h (by tauto) (by tauto)).2.2 eq
  · have p55 : p < 55 := by
      by_contra! h'
      exact small.not_ge ((Nat.pow_le_pow_right (by decide) h').trans
        (Nat.pow_le_pow_left (by omega) p))
    obtain ⟨hq,test,hb⟩ := table ⟨p,p55⟩ (by have := hp.eq_two_or_odd; dsimp; omega) hp
    have hz : z < p * index p + 1 := lt_of_pow_lt_pow_left' p (small.trans_le hb)
    rcases auxiliary eq (index p) hq test with h|h|h <;>
      have := Nat.le_of_dvd (by omega) h <;> omega
