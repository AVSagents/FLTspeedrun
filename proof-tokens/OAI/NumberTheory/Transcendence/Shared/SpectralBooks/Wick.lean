import OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion
-- Revised for ShortFLT9, adapted from OpenAI.

/-! # Abstract Wick expansion, reversal and CAR

Part of the shifted crossing proof.
-/
namespace OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion -- Fermion/WickFields
/-! # Normal-ordered fields and single contractions

The creator and annihilator parts of each field take values in an associative
algebra. Commuting an annihilator through a normal product produces one term
for each removed field, with a sign determined by its position.
-/

variable {α «k» «E» : Type*} [CommRing «k»] [Ring «E»] [Algebra «k» «E»]
/-- Normal ordering puts the creator part of the first field on the left and
its annihilator part on the right, crossing every remaining field. -/
def _root_.Function.fermionNormal «k» [CommRing «k»] [Algebra «k» «E»] («C» A : α → «E») : List α →
    «E»
  | [] => 1
  | f :: r => «C» f * Function.fermionNormal «k» «C» A r + (-1 : «k») ^ r.length •
      (Function.fermionNormal «k» «C» A r * A f)

variable («C» A : α → «E») (κ : α → α → «k»)
def _root_.Function.contractions (x : α) (r : List α)  :=
  ∑ j : r.length.Fin, ((-1) ^ j.val * κ x r[j.val]) • «C».fermionNormal «k» A F r.eraseIdx j.val
theorem contractions_cons x f r :
    «C».contractions A κ x (f :: r) = κ x f • «C».fermionNormal «k» A r -
      «C» f * «C».contractions A κ x r +
      (-1 : «k») ^ r.length • («C».contractions A κ x r * A f) := by
  simp only [Function.contractions, List.length_cons]
  rw [Fin.sum_univ_succ]
  simp [Function.fermionNormal, Finset.mul_sum,
    Finset.sum_mul, Finset.smul_sum, ← Finset.sum_neg_distrib, sub_eq_add_neg, add_assoc,
    ← Finset.sum_add_distrib]
  congr 1
  congr with j
  have : u V r.eraseIdx j.val length = r.length
  grind
  have : (-1) ^ r.length = -(-1 : «k») ^ V r.eraseIdx j.val length
  grind
  simp_all [pow_succ, smul_add, smul_smul, mul_comm, mul_left_comm]

section -- Fermion/WickOrder
/-! # Partial matchings in the product of two normal-ordered fermion words

A matching either retains the first field of the left word, or pairs it with
one remaining field of the right word and erases that field. The matched
scalar is central, and its sign counts the intervening fields.
-/

variable {α : Type*}
/-- Partial bipartite matchings of the positions of two words. -/
def Matching : List α → List α → Type
  | [], _ => Unit
  | _ :: l, r => Matching l r ⊕ Σ j : r.length.Fin, Matching l <| r.eraseIdx j.val

instance matchingFintype : (l r : List α) → Fintype <| Matching l r
  | [], _ => inferInstanceAs F Fintype Unit
  | _ :: l, r => by
    letI := matchingFintype l r
    letI (j : r.length.Fin) := matchingFintype l <| r.eraseIdx j.val
    exact inferInstanceAs (Fintype <| _ ⊕ Σ _ , _)

namespace Matching
/-- All unmatched fields, in their original order across both blocks. -/
def residual : {l r : List α} → Matching l r → List α
  | [], r, _ => r
  | x :: _, _, .inl m => x :: residual m
  | _ :: _, _, .inr mk _ m => residual m

/-- The product of all scalar kernels, with the sign from bringing each matched
pair together in the order first-field then second-field. -/
def weight {«k» } [CommRing «k»] (κ : α → α → «k») :
    {l r : List α} → Matching l r → «k»
  | [], _, _ => 1
  | _ :: _, _, .inl m => weight κ m
  | x :: l, r, .inr mk j m =>
    (-1) ^ l.length * ((-1) ^ j.val * κ x r[j.val]) * weight κ m

end Matching

variable {«k» «E» : Type*} [CommRing «k»] [Ring «E»] [Algebra «k» «E»]
/-- Evaluate each signed matching on an arbitrary function of its residual word. -/
def _root_.Function.wickSum (κ : α → α → «k») (H : List α → «E») (l r : List α)  :=
  ∑ p : Matching l r, p.weight κ • H p.residual
theorem wickSum_cons κ (H : List α → «E») x l r :
    κ.wickSum H (x :: l) r = κ.wickSum (H <| x :: ·) l r +
      ∑ j : r.length.Fin, ((-1) ^ l.length * ((-1 : «k») ^ j.val * κ x r[j.val])) •
        Function.wickSum κ H l F r.eraseIdx j.val := by
  unfold Function.wickSum
  change ∑ p : Matching .. ⊕ Σ j : r.length.Fin, Matching .., _ = _
  rw [Fintype.sum_sum_type, Fintype.sum_sigma]
  simp only [Matching.residual, Matching.weight, Finset.smul_sum, smul_smul]

variable («C» A : α → «E») (κ : α → α → «k»)
theorem wickSum_normal_cons x l r :
    κ.wickSum («C».fermionNormal «k» A <| x :: ·) l r =
      «C» x * κ.wickSum G «C».fermionNormal «k» A l r + ((-1)^l.length * (-1 : «k»)^r.length) •
        (κ.wickSum G «C».fermionNormal «k» A l r * A x) := by
  have hs (l r : List α) (p : Matching l r) :
    (-1) ^ p.residual.length = (-1) ^ l.length * (-1 : «k») ^ r.length
  induction l generalizing r
  simp [Matching.residual]
  rcases p with p | ⟨j,p⟩
  simp [Matching.residual]
  grind
  rw [Matching.residual]
  have : u V r.eraseIdx j.val length = r.length
  grind
  grind
  simp only [Function.wickSum, Function.fermionNormal, Finset.mul_sum, Finset.sum_mul,
      Finset.smul_sum,
    ← Finset.sum_add_distrib, hs, smul_add, mul_smul_comm, smul_mul_assoc,
      smul_smul, mul_comm]

variable (hac : Q x Q y A x * «C» y + «C» y * A x = algebraMap «k» «E» G κ x y)
include hac
/-- The finite Wick expansion for two normal products. Each partial matching
contracts only pairs between the two blocks, and the remaining fields stay
inside a single normal product in their original order. -/
theorem normal_mul_normal (haa : Q x Q y A x * A y + A y * A x = 0) l r :
    «C».fermionNormal «k» A l * «C».fermionNormal «k» A r =
      ∑ p : Matching l r, p.weight κ • «C».fermionNormal «k» A p.residual := by
  have auxLemma x r :
    A x * «C».fermionNormal «k» A r = (-1 : «k») ^ r.length • («C».fermionNormal «k» A r * A x) +
      ∑ j : r.length.Fin, ((-1) ^ j.val * κ x ..) • Function.fermionNormal «k» «C» A ..
  change _ = _ + Function.contractions ..
  induction r
  simp [Function.fermionNormal, Function.contractions]
  rename_i f _ ih
  rw [contractions_cons, Function.fermionNormal, List.length_cons, pow_succ]
  simp only [mul_neg, mul_one, neg_smul, mul_add, mul_smul_comm, ← mul_assoc <| A x,
    eq_sub_of_add_eq Res hac,
    sub_mul, mul_assoc _, ih, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul,
    add_mul, smul_add, mul_assoc, eq_neg_of_add_eq_zero_left <| haa x f, mul_neg, smul_neg]
  abel
  change _ = Function.wickSum ..
  induction l generalizing r
  change 1 * Function.fermionNormal .. = ∑ _ : Unit, 1 • «C».fermionNormal «k» A r
  simp
  rename_i ih
  rw [Function.fermionNormal, wickSum_cons, wickSum_normal_cons]
  simp_rw [← ih]
  rw [add_mul, smul_mul_assoc, mul_assoc, mul_assoc, auxLemma, mul_add,
    smul_add, Finset.mul_sum, Finset.smul_sum, mul_smul_comm, mul_assoc, add_assoc]
  simp only [mul_smul_comm, smul_smul]

-- 26
/-- The reverse product indexed directly by the original matchings. Induct on
the same list as in the forward expansion, commuting creators instead of annihilators. -/
theorem wickSum_reverse (hcc : Q x Q y «C» x * «C» y + «C» y * «C» x = 0) l r :
    Function.wickSum (μ x y -κ y x) G «C».fermionNormal «k» A l r =
      (-1 : «k»)^ M l.length r.length • («C».fermionNormal «k» A r * «C».fermionNormal «k» A l) :=
          by
  have auxLemma x r :
    (-1 : «k») ^ r.length • («C».fermionNormal «k» A r * «C»
        x) = «C» x * «C».fermionNormal «k» A r +
      «C».contractions A (μ «u» v -κ v «u») x r
  induction r
  simp [Function.fermionNormal, Function.contractions]
  rename_i f r _
  have hs («B» : «E») : (-1 : «k»)^r.length • (-1 : «k»)^r.length • «B» = «B»
  rw [smul_smul, ← mul_pow]; simp
  rw [contractions_cons, Function.fermionNormal, List.length_cons, pow_succ, (by
    grind : Function.contractions .. =
      (-1 : «k») ^ r.length • (Function.fermionNormal «k» «C» A r * «C» x) - «C» x *
          Function.fermionNormal «k» «C» A r)]
  simp only [mul_neg, mul_one, neg_smul, add_mul, smul_mul_assoc, smul_add, hs,
    mul_assoc, eq_sub_of_add_eq Res hac, mul_sub, Algebra.algebraMap_eq_smul_one, mul_smul_comm,
    mul_add, sub_mul, smul_sub, mul_neg]
  rw [← mul_assoc _ <| «C» f, eq_neg_of_add_eq_zero_left Res hcc, neg_mul, mul_assoc]
  abel
  induction l generalizing r
  change ∑ _ : Unit, 1 • «C».fermionNormal «k» A r = _
  simp [Function.fermionNormal]
  rename_i x l ih
  rw [wickSum_cons, wickSum_normal_cons]
  simp_rw [ih]
  conv_rhs =>
    rw [Function.fermionNormal, List.length_cons, Nat.succ_mul, pow_add, mul_add, smul_add, ←
        mul_assoc,
      mul_smul, ← smul_mul_assoc, auxLemma, add_mul, smul_add,
      mul_assoc, ← mul_smul_comm]
  rw [add_right_comm]
  congr 1
  congr
  rw [Function.contractions, Finset.sum_mul, Finset.smul_sum]
  congr with j
  rw [smul_mul_assoc, smul_smul, smul_smul,
    congrArg (l.length * ·) (by
    grind : r.length = u V r.eraseIdx j.val length)]
  ring
  grind [mul_smul_comm, mul_assoc, smul_mul_assoc, smul_smul]
end

open Finset -- Fermion/CARWeighted
/-! # Fermionic anticommutation for finite superpositions of modes

A finite linear combination of creation or deletion modes preserves the
anticommutation rules by bilinearity. The mixed contraction is the scalar
dot product of the two coefficient families.
-/

variable {«k» «E» ι : Type*} [CommRing «k»] [Ring «E»] [Algebra «k» «E»] [Fintype ι]
/-- Bilinearity of the anticommutator over a finite set of modes. -/
theorem weighted_anticommutator (a c : ι → «E») (v «w» : ι → «k») :
    (S i v i • a i) * S j «w» j • c j + (S j «w» j • c j) * S i v i • a i =
      S i S j (v i * «w» j) • (a i * c j + c j * a i) := by
  simp only [sum_mul, mul_sum, smul_mul_assoc, mul_smul_comm, Finset.smul_sum, smul_smul, smul_add]
  rw [Finset.sum_comm]
  simp [Finset.sum_add_distrib, mul_comm]

-- Fermion/CARSign
/-! # Signs of the ordered fermion basis

Changing the occupation of mode `j` reverses the wedge sign at `i` exactly
when `j < i`.
-/

theorem _root_.Nat.wedgeSign_insert i {s j } : j ∉ s → Finset.wedgeSign i G insert j s = (if j < i
    then -1 else 1)
    * s.wedgeSign i :=
  by
  intro hj
  by_cases hji : j < i
  simp [Finset.wedgeSign, filter_insert, hji, Finset.notMem_mono _ hj, pow_succ]
  grind [Finset.wedgeSign, filter_insert]

theorem _root_.Membership.mem.wedgeSign_erase i {s j } : j ∈ s → Finset.wedgeSign i F s.erase j =
    (if j < i then -1 else 1)
    * Finset.wedgeSign i s :=
  by
  intro hj
  have := i.wedgeSign_insert (s := s.erase j) (j := j) <| by simp
  simp_all -- Fermion/Fock
/-! # Finite fermion creation and annihilation matrices

The basis vectors are ordered subsets of the modes below a finite cutoff.
Inserting or erasing a mode has the sign of sorting it past the smaller occupied modes.
-/

abbrev FockState N := ↥ V range N powerset
def FockState.erase {N } : FockState N → ℕ → FockState N := by
  intro «S» r
  use S.val.erase r
  grind
def FockState.insert {N } : FockState N → N.Fin → FockState N := by
  intro «S» r
  use Insert.insert r.val S.val
  grind

variable (K) [CommRing K] {N}
section
variable (r : Fin N)
/-- Exterior multiplication by the basis vector at mode `r`. -/
def _root_.Fin.creation: Matrix F FockState N F FockState N K:= Matrix.of μ α β if r.val ∈ α.val
    then if
    α.erase r = β then Finset.wedgeSign r α.val else 0 else 0

/-- Contraction against the basis vector at mode `r`. -/
def _root_.Fin.annihilation := V r.creation K transpose
end
variable (r) (α β : FockState N)
theorem creation_apply :
    Fin.creation K r α β =
      if r.val ∈ α.val then if α.erase r = β then T F α.val.wedgeSign r K else 0 else 0 := rfl

variable (r : N.Fin) («B» : Matrix ..) (α β : FockState N)
theorem creation_mul_apply :
    M F r.creation K «B» α β =
      if r.val ∈ α.val then T F α.val.wedgeSign r K * «B» F α.erase r β else 0 := by
  simp [Matrix.mul_apply, creation_apply, ite_mul]

/-- Two creations anticommute, including the repeated-mode case. -/
theorem creation_mul_creation (i j : N.Fin) :
    i.creation K * j.creation K + j.creation K * i.creation K = 0 := by
  ext α β
  simp  [creation_mul_apply, creation_apply]
  have herase r s : V α.erase r erase s = V α.erase s erase r := Subtype.ext erase_right_comm
  have hval r : F α.erase r = α.val.erase r := rfl
  by_cases hij : i.val = j.val
  grind
  by_cases hi : i.val ∈ α.val <;> by_cases hj : j.val ∈ α.val <;>
    simp [hi, hj, hval, hij, Ne.symm hij, herase ..]
  split
  rw [hi.wedgeSign_erase _, hj.wedgeSign_erase _]
  rcases hij.lt_or_gt_of_ne with h | h <;> simp [h, h.not_lt_of_gt, mul_comm]
  simp

/-- Creating a mode and contracting a mode have anticommutator equal to the
identity for coincident modes and zero for distinct modes. -/
theorem _root_.Fin.annihilation_mul_creation (r s : N.Fin) :
    r.annihilation K * s.creation K + s.creation K * r.annihilation K =
      if r = s then 1 else 0 := by
  have auxLemma i s : s.wedgeSign i * Finset.wedgeSign i s = 1
  simp [Finset.wedgeSign, ← mul_pow]
  have ha α β :
    r.annihilation K α β =
      if r.val ∈ α.val then 0 else if α.insert r = β then T F α.val.wedgeSign r K else 0
  swap
  ext α β
  rw [Matrix.add_apply, creation_mul_apply]
  simp [Matrix.mul_apply, ha, ite_mul]
  by_cases hrs : r = s
  subst s
  rw [ite_eq_left rfl, Matrix.one_apply]
  have : Finset.wedgeSign .. * T F α.val.wedgeSign r K = 1
  rw [← Int.cast_mul, auxLemma, Int.cast_one]
  by_cases h : r.val ∈ α.val
  simp [h, ha, show α.erase r.val = α.val.erase r.val from rfl,
    (Subtype.ext h.insert_erase : V α.erase r insert r = α), Membership.mem.wedgeSign_erase ..,
        mul_ite, this]
  simp [h, creation_apply, show V α.insert r val = insert .. from rfl,
    (Subtype.ext h.erase_insert : V α.insert r erase r = α), Nat.wedgeSign_insert .., mul_ite, this]
  have hn : r.val ≠ s.val
  omega
  have hins : V α.insert r val = insert .. := rfl
  have : α.erase s.val = α.val.erase s.val := rfl
  rw [hrs.ite_eq_right]
  by_cases hr : r.val ∈ α.val <;> by_cases hs : s.val ∈ α.val <;>
    simp [hr, hs, creation_apply, ha, hins, this, hn, hn.symm, (Subtype.ext <|
      erase_insert_of_ne hn : V α.insert r erase s = V α.erase s insert r)]
  by_cases hb : V α.erase s insert r = β
  rw [ite_eq_left hb, ite_eq_left hb, Nat.wedgeSign_insert _ hr, hs.wedgeSign_erase _]
  rcases hn.lt_or_gt_of_ne with h | h <;> simp [h, h.not_lt_of_gt, mul_comm]
  grind
  change Fin.creation .. = _
  rw [creation_apply]
  simp  [Subtype.ext_iff,FockState.insert,FockState.erase]
  split_ifs
  all_goals grind [Membership.mem.wedgeSign_erase]

-- Fermion/WickContraction
/-! # Scalar contractions between finite fermionic fields -/

/-- The scalar obtained when the annihilation part of one field crosses the
creation part of the other, with the modes truncated at `N`. -/
noncomputable def _root_.Nat.contractionPolynomial (N : ℕ) (f g : FieldLabel)  :=
  ∑ r : N.Fin, r.val.annihilationCoeff f * r.val.creationCoeff g

noncomputable section
-- Fermion/WickFinite
/-! # Finite exterior-algebra matrices for the Laurent fields -/
variable (N f )
/-- Creation part of a differentiated field with modes below `N`. -/
def _root_.Nat.creationField :=
  ∑ r : N.Fin, r.val.creationCoeff f • r.creation F LaurentPolynomial ℤ

/-- Annihilation part of a differentiated field with modes below `N`. -/
def _root_.Nat.annihilationField :=
  ∑ r : N.Fin, r.val.annihilationCoeff f • r.annihilation F LaurentPolynomial ℤ

-- Fermion/WickFiniteExpansion
/-! # Wick expansion of the truncated differentiated fields -/

