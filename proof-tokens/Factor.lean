import FLT.Terms
/-! An elementary sieve for the remaining small solutions of Fermat's equation. -/

/-- For prime exponents at least 11, a single auxiliary prime suffices. -/
def _root_.Nat.index' : ℕ → ℕ
  | 11 => 86
  | 13 | 19 | 31 => 10
  | 17 | 71 => 8
  | 37 | 43 | 67 | 73 => 4
  | 47 | 59 => 14
  | 61 => 16
  | _ => 2

/- Any two of the four auxiliary primes have product greater than 1680. -/

/- The five linear factors have distinct projective roots modulo 101.
Expressing their slopes as small rational numbers makes all factors
smaller than 101^5 in absolute value for |a|, |b| below 32768. -/

