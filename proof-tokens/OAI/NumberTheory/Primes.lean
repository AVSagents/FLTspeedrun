import Mathlib
-- Shared facts about primes, collected from modules adapted from OpenAI.
namespace OAI.NumberTheory
attribute [instance] instFactPrimeValNat
variable (p : ℕ) [h : Fact p.Prime]
lemma _root_.Nat.prime_one_lt : 1 < (p : ℝ) := by exact_mod_cast h.out.one_lt
lemma prime_pos : 0 < (p : ℝ) := one_pos.trans p.prime_one_lt
def _root_.Nat.prime_log_pos := Real.log_pos p.prime_one_lt
