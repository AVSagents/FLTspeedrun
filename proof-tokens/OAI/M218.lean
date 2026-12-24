import OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Wick
-- From OAI/NumberTheory/Transcendence/Shared/SpectralBooks/Kernel.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-! # The two tails of the Wick kernel

Part of the shifted crossing proof.
-/
-- From OAI/NumberTheory/Transcendence/Shared/SpectralBooks/Extraction.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-! # Identity and coefficient extraction

Part of the shifted crossing proof.
-/
noncomputable section
namespace OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion
open Finset Filter LaurentPolynomial
open PowerSeries hiding «C»
section

-- Fermion/WickKernel
/-! # Integral expansions of the fermionic contraction kernel

After setting `z = 1` and `w = X`, the creation-deletion contraction
is the expansion of a power of `(1-X)⁻¹`. Forward and reversed products
expand at zero and infinity respectively. Multiplication by `1-X` is the
backward difference of their integer-indexed coefficient sequences.
-/

/-- Numerator from differentiating the two ends of the propagator. -/
def _root_.Nat.kernelNumerator i j   := (-1)^i * (i+j |>.choose i : ℤ)

/-- The forward expansion of `(1-X)^(-k)`, extended by zero at negative degrees. -/
def _root_.Int.forwardKernel («k» : ℕ) : ℤ → ℤ
  | .ofNat n => coeff n X invOneSubPow ℤ «k» val
  | .negSucc _ => 0

/-- The expansion at infinity of the same rational function. -/
def _root_.Int.reverseKernel «k» s   := (-1)^«k» * Int.forwardKernel «k» (-s-«k»)

-- Fermion/WickApproximation
/-! # Stabilization of products of truncated fermionic kernels

The forward expansion is an ordinary polynomial approximation at zero. The
reverse expansion uses the reciprocal polynomial variable with the sign and
degree shift determined by the pole order. Truncated kernels multiply in
these two presentations, and their coefficients stabilize in each degree.
-/
variable (rev : Bool) («k» : ℕ)

def _root_.Bool.poleEmbed («P» : Polynomial ℤ)  :=
  if rev then LaurentPolynomial.C ((-1)^«k») * («T» (-«k») * invert P.toLaurent)
  else P.toLaurent

/-- Coefficientwise approximation of the order-`k` pole with numerator `c`.
The polynomial witnesses use the ordinary variable even in the reverse chart. -/
def PoleApprox c  (p : ℕ → LaurentPolynomial ℤ)  :=
  ∃ «P» : ℕ → Polynomial ℤ, (Q N p N = rev.poleEmbed «k» F «P» N) ∧
    Q n tail N atTop V «P» N coeff n = c * Int.forwardKernel «k» n

theorem _root_.Bool.constant rev c : PoleApprox rev 0 c k LaurentPolynomial.C c := by
  refine ⟨k Polynomial.C c, ν N J, ν n Eventually.of_forall ν N J⟩
  simp [Bool.poleEmbed]
  rw [Polynomial.coeff_C]
  simp [Int.forwardKernel, invOneSubPow_zero]

-- Fermion/WickMatchingApprox
/-! # Laurent approximations for individual Wick matchings

Each matched pair contributes a pole of order `i+j+1`, with the same
numerator in both orientations once the reversed contraction acquires
its sign. We count these poles while constructing the approximations.
Unmatched fields retain their positive doubled energy.
-/

/-- Doubled energy of a word of differentiated fields. -/
def _root_.List.wordWeight (l : List FieldLabel)  := (l.map ν x u M 2 x.2).sum

-- Fermion/WickMultiplier
/-! # Coefficients of the clearing polynomial

The signed binomial multiplier of the fermionic coefficient identity is the
finite-difference stencil for multiplication by a power of `1 - T 1`.
-/

end

-- Fermion/WickNormalMatrix
/-! # Stabilization of normal products on finite Fock spaces -/

-- 27
/-- Every finite normal-product matrix element agrees with its unrestricted Laurent polynomial.
This holds for every cutoff containing its input and output, including residual words in
the two expansion orders. -/
theorem normal_matrix_apply N l α β :
    Function.fermionNormal F LaurentPolynomial ℤ N.creationField F Nat.annihilationField N l α β =
        α.val.mixedNormal l β.val := by
  have auxLemma  («S» : FockState N) (g : ℕ → LaurentPolynomial ℤ) :
    (∑ r : N.Fin, if r.val ∈ S.val then g r.val else 0) = fee r  S.val g r
  rw [Fin.sum_univ_eq_sum_range ν r if r ∈ S.val then g r else 0, ← Finset.sum_filter]
  congr
  grind
  unfold Nat.creationField Nat.annihilationField
  induction l generalizing α β
  simp only [Function.fermionNormal, Finset.mixedNormal, Matrix.one_apply, Subtype.ext_iff]
  rename_i ih
  simp  [Function.fermionNormal, Finset.mixedNormal, Finset.sum_mul, Finset.mul_sum,
     Matrix.sum_apply,
    creation_mul_apply, ih, FockState.erase]
  simp only [Fin.annihilation] at ih
  simp [Matrix.mul_apply, Fin.annihilation, creation_apply, mul_ite, ih]
  simp [FockState.erase]
  rw [← auxLemma α, ← auxLemma β]
  simp [mul_left_comm, mul_comm, mul_assoc]

/-- The increasing word of divided derivatives for a single block at one variable. -/
def _root_.Bool.fieldWord : Bool → State → List FieldLabel := μ side I I.sort .. |>.map <| Prod.mk
    side

/-- The matrix of a normal block in the cutoff Fock space. -/
def _root_.Nat.fieldMatrix N side I   :=
  Function.fermionNormal F LaurentPolynomial ℤ N.creationField F Nat.annihilationField N G
      Bool.fieldWord side I

-- Fermion/WickCommutator
/-! # The finite supercommutator as a single sum over matchings

The two Wick expansions use the same matchings.
The unmatched normal matrix entry is common to both terms, leaving the difference
of their scalar kernel products.
-/

-- Fermion/WickDeterminant
/-! # The full contractions in the fermionic crossing identity

In a complete matching the first field must be contracted. Removing this
field and its partner is precisely the minor occurring in Laplace expansion.
The signs from moving past fields of the left block total a triangular number.
-/

variable {α «k» : Type*} [CommRing «k»]

/-- Scalar contribution of the Wick matchings with no unmatched fields. -/
def _root_.Function.fullContractions (κ : α → α → «k») l r   :=
  ∑ p : Matching l r, if p.residual.isEmpty then p.weight κ else 0

-- Fermion/WickSum
/-! # Summation of the cleared matching coefficients -/

/-- The two truncated product expansions at a fixed equal-energy pair of
states. The states are held fixed while the occupied-mode cutoff goes to infinity. -/
def LaurentCrossingIdentity  :=
  ∀ i j a b: State,i.Nonempty → i.card = j.card → a.fermionWeight = b.fermionWeight → Q s tail N
      atTop ∀
      α β: FockState N,α.val = a → β.val = b →
      (C 1 F «T» 1 ^ order i.fermionWeight j.fermionWeight *
        ((N.fieldMatrix false i * N.fieldMatrix true j) α β -
          (-1)^ M i.card j.card *
            (N.fieldMatrix true j * N.fieldMatrix false i) α β)).coeff s =
        i.pairing j * if a = b then 1 else 0

-- Fermion/FermionProduct
/-! # Extracting a pair of homogeneous field modes at a fixed energy -/

-- Fermion/FermionExtract
/-! # Extracting the two shifted integer matrix products -/

/-- The Laurent coefficient identity at equal weights implies the literal
two-mode coefficient identity at all weights. Different weights give zero
by homogeneity in each multiplication order. -/
theorem truncatedIdentity_of_laurent : LaurentCrossingIdentity → TruncatedIdentity := by
  have auxLemma' a  : tail N atTop a ∈ V range N powerset
  filter_upwards [eventually_ge_atTop _] with N hN
  exact mem_powerset.mpr μ i hi mem_range.mpr F hi.mode_lt_weight.trans_le hN
  have auxLemma {N } i j hi
    (hij : i.card = j.card) α β (hαβ : α.val.fermionWeight = β.val.fermionWeight) s :
    (C 1 F «T» 1 ^ order i.fermionWeight j.fermionWeight *
        ((N.fieldMatrix false i * N.fieldMatrix true j) α β -
          (-1)^ M i.card j.card *
            (N.fieldMatrix true j * N.fieldMatrix false i) α β)).coeff s =
      State.truncatedRhs i j α.val β.val s N
  have auxLemma n p «w» :
    ((-1 : LaurentPolynomial ℤ)^n * p).coeff «w» = (-1)^n * p.coeff «w»
  rw [show _^n = LaurentPolynomial.C ((-1)^n) by simp,
    ← single_eq_C, AddMonoidAlgebra.coeff_single_mul_apply]
  simp
  let L := order i.fermionWeight j.fermionWeight

  rw [sub_eq_add_neg, add_comm, add_pow, sum_mul, AddMonoidAlgebra.coeff_sum,
    Finsupp.finsetSum_apply]
  congr with a
  rw [(by
    rw [← neg_one_mul _, mul_pow]
    simp  [Nat.multiplier, T_pow]
    ring : _^a * 1^ C L a * _ =
      «C» Res Nat.multiplier * «T» a), mul_assoc]
  change (AddMonoidAlgebra.single .. * M Res AddMonoidAlgebra.single _ : LaurentPolynomial ℤ).coeff
      s = _
  simp only [AddMonoidAlgebra.coeff_single_mul_apply, one_mul, neg_zero, zero_add, ← sub_eq_neg_add]
  congr 1
  simp  [ auxLemma, Matrix.mul_apply,
    AddMonoidAlgebra.coeff_sum]
  have hL := Nonempty.two_mul_order_add hi hij
  let localVal := -s-1-L+a
  let localVal' := s-a
  have pair (x y z t : FockState N) (hw : T x.val.fermionWeight ℤ - y.val.fermionWeight +
      (z.val.fermionWeight - t.val.fermionWeight) = 0) :
    (N.fieldMatrix false i x y * Nat.fieldMatrix N true j z t).coeff localVal' = i.blockMode
        localVal x.val y.val * j.blockMode localVal' z.val t.val
  rw [(by
    ext
    rw [Nat.fieldMatrix,normal_matrix_apply,Bool.fieldWord,mixedNormal_coeff,← single_eq_C]
    simp [Bool.fieldExponent,-single_eq_C_mul_T,
       Finsupp.single_apply, eq_comm] : Nat.fieldMatrix .. =
      «C» W State.amplitude Res i.sort x.val y.val), ← single_eq_C,
        AddMonoidAlgebra.coeff_single_mul_apply,
    Nat.fieldMatrix, normal_matrix_apply, Bool.fieldWord, mixedNormal_coeff, listWeight_sort]
  simp  [Bool.fieldExponent,  State.blockMode]
  omega
  congr 1
  conv_rhs => rw [← sum_coe_sort]
  congr with x
  exact pair α x x β (by omega)
  congr 1
  conv_rhs => rw [← sum_coe_sort]
  congr with x
  rw [mul_comm _, pair x β α x (by omega), mul_comm]
  intro h i j a b hi hij s
  by_cases hab : a.fermionWeight = b.fermionWeight
  filter_upwards [h i j a b hi hij hab s, auxLemma' a, auxLemma' b] with N hN ha this
  exact hN ⟨a,ha⟩ ⟨b,this⟩ rfl rfl |>.symm.trans <| by tauto
  apply Eventually.of_forall
  intro N
  rw [ite_eq_right (by tauto), mul_zero]
  symm
  have := hi.two_mul_order_add hij
  refine sum_eq_zero μ a _ mul_eq_zero_of_right _ <| sub_eq_zero.mpr J
  trans 0
  grind [sum_eq_zero, State.blockMode]
  exact (mul_eq_zero_of_right _ <| sum_eq_zero μ «k» _ by grind [State.blockMode]).symm
