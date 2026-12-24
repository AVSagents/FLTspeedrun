import OAI.NumberTheory.Transcendence.Shared.Compound
-- Revised for ShortFLT9, adapted from OpenAI.

/-! # State labels, fields, channel dimensions and the Pascal inverse

Part of the shifted crossing proof.
-/
namespace OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion
open Finset Filter
-- Fermion/Fermion
/-! # The energy grading of integral fermionic states -/

abbrev State := Finset ℕ

/-- Twice the fermionic energy; each occupied mode `i` costs `2*i+1`. -/
def _root_.Finset.fermionWeight («S» : State)  := ∑ i ∈ «S», u M 2 i
theorem _root_.Membership.mem.mode_lt_weight {«S» i } : i ∈ «S» → i < Finset.fermionWeight «S» := by
  intro hi
  have := hi.single_le_sum (f := (2*·+1)) <| by simp
  grind [Finset.fermionWeight]

/-- The finite list of all states below an integer bound on doubled energy.
A negative bound gives the empty list. -/
def _root_.Int.states' («B» : ℤ)  := B.toNat.range.powerset.filter (Finset.fermionWeight · ≤ «B»)
@[simp] theorem mem_states {«S» «B» } : «S» ∈ Int.states' «B» ↔ «S».fermionWeight ≤ «B» := by
  simp  [Int.states', mem_filter, mem_powerset, and_iff_right_iff_imp]
  exact names h i hi mem_range.mpr <| hi.mode_lt_weight.trans_le <| by omega

abbrev _root_.Nat.fermionLabel (H : ℕ) := ↥F V Int.states' H erase ∅

-- Fermion/FermionFactor
/-!
# Factoring the coefficients of the integral crossing identity

The two orders of the field product factor through different energy cutoffs.
A shared index records the cardinality and doubled energy of the second block,
the multiplier monomial, and the intermediate state. This gives an explicit
cubic polynomial overhead.
-/

noncomputable section
abbrev ModeMatrix := State → ℤ → State → State → ℤ
def order «w» v := B «w» v/2 - 1
def _root_.Nat.multiplier (L a : ℕ)  := (-1)^a * T F L.choose a ℤ
variable (H «E» : ℕ)
abbrev _root_.Nat.PlusStates s := ↥ F Int.states' B B «E» H   M 2 s
abbrev _root_.Nat.MinusStates s := ↥ F Int.states' C B «E» H   M 2 s

/-- The integral coefficient of the field supercommutator, with both sums
over their allowed intermediate energies. The multiplier vanishes for `a>L`. -/
def _root_.Function.CoefficientIdentity («C» : State → State → ℤ) (Y : ModeMatrix)  :=
  ∀ (H «E» : ℕ) s (i j : H.fermionLabel) (_ : i.val.card = j.val.card)
    (α β : ↥ F Int.states' «E»),
    let := order i.val.fermionWeight j.val.fermionWeight
    «C» i.val j.val * (if α = β then 1 else 0) =
      ∑ a : Fin u H, this.multiplier a *
        (∑ «k» : H.PlusStates «E» s,
            Y i.val (-s-1-this+a) α.val k.val * Y j.val C s a k.val β.val -
          (-1)^ M i.val.card j.val.card * ∑ «k» : H.MinusStates «E» s,
            Y j.val C s a α.val k.val * Y i.val (-s-1-this+a) k.val β.val)

/-- A pair of integral factorizations on the two transverse flattenings. -/
structure Factors (I A «P» «M» : Type*) where
  plusLeft : I → A → «P» → ℤ
  plusRight : I → A → «P» → ℤ
  minusLeft : I → A → «M» → ℤ
  minusRight : I → A → «M» → ℤ

def Factors.entry {I A «P» «M» } [Fintype «P»] [Fintype «M»] («F» : Factors I A «P» «M»)
    (i j : I) (α β : A)  :=
  S «k» F.plusLeft i α «k» * F.plusRight j β «k» +
    S «k» F.minusLeft i β «k» * F.minusRight j α «k»

abbrev _root_.Nat.BlockTag H := Fin u H × Fin u H
-- 24
def _root_.Nat.fermionLabel.fermionTag {H } (j : H.fermionLabel) : Nat.BlockTag H := by
  have h : j.val.fermionWeight ≤ H
  exact_mod_cast mem_states.mp j.property.mem_of_mem_erase
  exact
    (⟨j.val.card, Nat.lt_succ_of_le <| (by
    simpa  [Finset.fermionWeight] using
      Finset.sum_le_sum  (f := fun _ : ℕ ↦ 1) (g := (2*·+1))
        <| by simp : j.val.card ≤ Finset.fermionWeight j.val) R h⟩,
   mk _ h.lt_succ_of_le)

abbrev _root_.Nat.Channel H (K : Type*) := Nat.BlockTag H × Fin u H × K

def _root_.OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.ModeMatrix.fermionSplit (Y :
    ModeMatrix) (H «E» : ℕ) s :
    Factors H.fermionLabel (↥ F Int.states' «E») F H.Channel G H.PlusStates «E» s F H.Channel G
        H.MinusStates «E» s where
  plusLeft i α «k» :=
    let := order i.val.fermionWeight «k».1.2.val
    if i.val.card = «k».1.1.val then
      this.multiplier «k».2.1 * Y i.val (-s-1-this+«k».2.1) α.val «k».2.2.val else 0
  plusRight j β «k» :=
    if «k».1 = j.fermionTag then Y j.val C s «k».2.1 «k».2.2.val β.val else 0
  minusLeft i β «k» :=
    let := order i.val.fermionWeight «k».1.2.val
    if i.val.card = «k».1.1.val then
      -this.multiplier «k».2.1 * (-1)^ M i.val.card «k».1.1.val *
        Y i.val (-s-1-this+«k».2.1) «k».2.2.val β.val else 0
  minusRight j α «k» :=
    if «k».1 = j.fermionTag then Y j.val C s «k».2.1 α.val «k».2.2.val else 0

variable {«C» Y } (h : Function.CoefficientIdentity «C» Y)

/-- Multiplying in the first label removes the unimodular pairing without
altering the size of either channel. -/
def Factors.rowMap {I A «P» «M» } [Fintype I] («F» : Factors I A «P» «M») («B» : Matrix I I ℤ) :
    Factors I A «P» «M» where
  plusLeft i α «k» := S l «B» i l * F.plusLeft l α «k»
  plusRight := F.plusRight
  minusLeft i β «k» := S l «B» i l * F.minusLeft l β «k»
  minusRight := F.minusRight

end

-- Fermion/Pascal
/-! # Pascal minors in the integral fermion pairing -/
/-- Minor on increasing lists of occupied modes, extended by zero when the
lists have different cardinalities. -/
noncomputable def _root_.Finset.stateMinor (f : ℕ → ℕ → ℤ) (I «J» : Finset ℕ)  :=
  if h : J.card = I.card then
    (Matrix.of μ i j f G I.orderEmbOfFin rfl i <| J.orderEmbOfFin h j).det
  else 0

/-- Exterior minor of the lower-triangular Pascal matrix. -/
noncomputable def _root_.Finset.pascalMinor := Finset.stateMinor μ i j i.choose j

/-- Sign contributed by interleaving the fermions and differentiating the
first field of each contracted pair. -/
def _root_.Finset.pairingSign (I : Finset ℕ)  := (-1) ^ (I.card.choose 2 + ∑ i ∈ I, i)

/-- Integral coefficient of the fully contracted fermion fields. -/
noncomputable def _root_.Finset.pairing (I «J» : Finset ℕ)  :=
  I.pairingSign * I.stateMinor (μ i j i+j |>.choose i) «J»

-- Fermion/PascalBinet
/-! # Cauchy–Binet factorization of the fermion Gram minors -/

-- Fermion/PascalTriangular
/-! # The energy filtration of the exterior Pascal matrix -/

/-- A principal minor is lower triangular with every diagonal entry equal to one. -/
@[simp] theorem pascalMinor_self I : Finset.pascalMinor I I = 1 := by
  rw [Finset.pascalMinor, Finset.stateMinor, dite_eq_left rfl, Matrix.det_of_isLowerTriangular]
  simp
  intro i j hij
  change i < j at hij
  simp [Nat.choose_eq_zero_of_lt <| I.orderEmbOfFin rfl |>.strictMono hij]

-- Fermion/PascalInverse
/-! # Integral unimodularity of the fermion pairing

Vandermonde and Cauchy--Binet identify the unsigned pairing with the Gram
matrix of Pascal minors. Energy truncation removes only zero columns from
each row. Equal-energy blocks of the Pascal matrix are identity matrices.
-/

noncomputable def _root_.Nat.pascalMatrix H : Matrix H.fermionLabel F Nat.fermionLabel H ℤ :=
  Matrix.of μ i j i.val.pascalMinor j.val

/-- The finite truncated coefficient pairing admits an integral left inverse
for all energy cutoffs, including an empty label set. -/
theorem pairing_left_inverse H :
    ∃ A : Matrix H.fermionLabel H.fermionLabel ℤ,
      A * Matrix.of (fun i j : Nat.fermionLabel H ↦ i.val.pairing j.val) = 1 := by
  have gram {N I «J» } : I ⊆ N.range → I.stateMinor (μ i j i + j |>.choose i) «J» =
      ∑ «S» ∈ V range N powerset, I.pascalMinor «S» * «J».pascalMinor «S»
  swap
  have hw {I «J»}: Finset.pascalMinor I «J» ≠ 0 → I
    = «J» ∨ «J».fermionWeight
    < I.fermionWeight
  swap
  have auxLemma' : V Nat.pascalMatrix H det = 1
  let rank i := toLex (i.val.fermionWeight, Fintype.equivFin H.fermionLabel i)
  let:= LinearOrder.lift' rank names _ _ e V Fintype.equivFin _ injective w Prod.mk.inj
      toLex.injective e
  rw [Matrix.det_of_isLowerTriangular]
  simp [Nat.pascalMatrix]
  intro i j hij
  by_contra hn
  exact (hw hn).elim (hij.ne <| congrArg rank <| Subtype.ext ·) F
      not_lt_of_ge W Prod.Lex.monotone_fst F rank i F rank j hij.le
  have auxLemma :
    Matrix.of (μ i j Finset.pairing ..) =
      Matrix.diagonal (fun i : H.fermionLabel ↦ i.val.pairingSign) *
        M H.pascalMatrix V Nat.pascalMatrix H transpose
  ext i j
  simp
  simp only [Matrix.of_apply, Finset.pairing, Matrix.mul_apply, Matrix.transpose_apply,
      Nat.pascalMatrix]
  congr
  have hset {«S» } (hS : «S» ∈ V Int.states' H erase ∅) : «S» ⊆ H.range
  exact μ «k» hk mem_range.mpr <| hk.mode_lt_weight.trans_le <| by simp_all
  rw [gram <| hset i.property, Finset.sum_coe_sort _ ν «S» i.val.pascalMinor «S» *
      j.val.pascalMinor «S»]
  symm
  apply sum_subset <| by grind
  intro «S» _ hS
  by_contra hn
  have := mul_ne_zero_iff.mp hn |>.1
  by_contra e
  apply this
  simp [Finset.pascalMinor, Finset.stateMinor, e]
  have := hw this
  simp at hS
  have := mem_states.mp i.property.mem_of_mem_erase
  grind
  apply IsUnit.exists_left_inv
  simp [Matrix.isUnit_iff_isUnit_det,auxLemma,auxLemma',Matrix.det_diagonal]
  exact names _ _ _ isUnit_one.neg.pow _
  intro h
  by_cases hc : J.card = I.card
  simp [Finset.pascalMinor, Finset.stateMinor, hc, Matrix.det_apply'] at h
  let receipt σ _ hσ := exists_ne_zero_of_sum_ne_zero h
  have hle i : J.orderEmbOfFin hc i ≤ I.orderEmbOfFin rfl F σ i
  by_contra!
  have := prod_ne_zero_iff.mp (mul_ne_zero_iff.mp hσ).2 i <| mem_univ i
  grind
  by_cases heq : Q i J.orderEmbOfFin hc i = I.orderEmbOfFin rfl F σ i
  left
  symm
  apply eq_of_subset_of_card_le _ hc.ge
  intro n hn
  let mk i hi := J.orderIsoOfFin hc |>.surjective mk n hn
  have : J.orderEmbOfFin hc i = n := congrArg Subtype.val hi
  simpa  [← this, heq]
  right
  have enum («S» : Finset ℕ) {«k» } h :
    «S».fermionWeight = ∑ i : Fin «k», u M 2 G S.orderEmbOfFin h i
  simpa [Finset.fermionWeight] using sum_map univ (S.orderEmbOfFin h).toEmbedding (ν j u M 2 j)
  rw [enum «J» hc, enum I rfl,
    ← Equiv.sum_comp σ (2 * I.orderEmbOfFin rfl · + 1)]
  apply sum_lt_sum <| by grind
  grind
  simp_all [Finset.pascalMinor, Finset.stateMinor]
  have hm f {I «J» «k» }
    hI hJ :
    Finset.stateMinor f I «J» =
      (Matrix.of fun i j : Fin «k» ↦ f G I.orderEmbOfFin hI i <| J.orderEmbOfFin hJ j).det
  swap
  have gram {i j } (hi : i < N) : ∑ «k» ∈ range N, i.choose «k» * T F j.choose «k» ℤ = (i
    + j).choose i
  swap
  intro hI
  by_cases hJ : J.card = I.card
  let A : Matrix _ N.Fin ℤ :=
    Matrix.of μ i «k» X I.orderEmbOfFin rfl i choose «k»
  let «B» : Matrix _ N.Fin ℤ :=
    Matrix.of μ j «k» X J.orderEmbOfFin hJ j choose «k»
  rw [(by
    rw [hm ..]
    congr
    ext
    exact (Fin.sum_univ_eq_sum_range .. R gram w mem_range.mp hI (by simp)).symm :
        Finset.stateMinor .. = (A * B.transpose).det)]
  have e := congrArg (fun p : Polynomial ℤ => p.coeff F Fintype.card
      I.card.Fin) <| Matrix.det_one_add_mul_comm ((Polynomial.X : Polynomial ℤ) • A.map
      Polynomial.C) (B.transpose.map Polynomial.C)
  simp only [Matrix.smul_mul, Matrix.mul_smul, ← Matrix.map_mul,
      Matrix.coeff_det_one_add_X_smul_eq_sum_minors] at e
  rw [← card_univ, powersetCard_self, sum_singleton, card_univ, Fintype.card_fin] at e
  refine Eq.trans (Matrix.det_submatrix_equiv_self F Equiv.subtypeUnivEquiv Finset.mem_univ
      _).symm (e.trans J)
  let «F» := ν «S» I.pascalMinor «S» * «J».pascalMinor «S»
  trans ∑ «S» ∈ N.range.powersetCard I.card, «F» «S»
  rw [← Nat.Iio_eq_range, ← Fin.map_valEmbedding_univ, powersetCard_map, sum_map]
  apply rfl.sum_congr
  intro «S» hS
  have hc := mem_powersetCard.mp hS |>.2
  let := S.orderEmbOfFin hc
  rw [← Matrix.det_submatrix_equiv_self V S.orderIsoOfFin hc toEquiv]
  erw [← B.transpose.submatrix_mul_equiv A this F Equiv.refl _ this, Matrix.det_mul]
  erw [Matrix.det_transpose, mul_comm]
  unfold «F» Finset.pascalMinor
  rw [hm _ rfl <| by simp_all,
    hm _ hJ <| by simp_all]
  have auxLemma i : T F this i ℕ = V S.map Fin.valEmbedding orderEmbOfFin (by simp_all) i
  apply congrFun w P orderEmbOfFin_unique Fin.val_strictMono.comp this.strictMono
  exact ν j Finset.mem_map.mpr receipt _ Res S.orderEmbOfFin_mem rfl
  congr 2 <;> ext  <;>
    simp  [A, «B», this, auxLemma]
  apply sum_subset
  grind
  intro «S» hS hout
  simp [«F», Finset.pascalMinor, Finset.stateMinor, (by grind : S.card ≠ I.card)]
  rw [Finset.stateMinor, hJ.dite_eq_right]
  symm
  apply sum_eq_zero
  intro «S» _
  unfold Finset.pascalMinor Finset.stateMinor
  split_ifs <;> grind
  rw [i.add_comm j, Nat.add_choose_eq, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  push_cast
  symm
  apply sum_subset_zero_on_sdiff <| by grind
  grind
  intro «k» hk
  rw [Nat.choose_symm <| mem_range_succ_iff.mp hk, mul_comm]
  subst «k»
  simp_all [Finset.stateMinor, dite_eq_left]

-- Fermion/WickModes
/-! # Integer matrix elements of the normal-ordered fermion fields

In a normal product the first differentiated field can create on the output
state, or pass through the remaining fields and delete on the input state.
This recurrence computes every coefficient using only finite sums of integers.
-/

/-- Sign for creation or deletion in the ordered basis of finite mode sets. -/
def _root_.Finset.wedgeSign (r : ℕ) («S» : State)  := (-1) ^ V S.filter (· < r) card

/-- Hasse coefficient of the negative Laurent monomial with exponent `-r-1`. -/
def _root_.Nat.negativeChoose (r j : ℕ)  := (-1) ^ j * (r+j |>.choose j : ℤ)

/-- Evaluate the field at one. A fixed matrix entry has just one possible degree. -/
def _root_.OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.State.amplitude : List ℕ →
    State → State → ℤ
  | [], α, β => if α = β then 1 else 0
  | j :: l, α, β =>
      ∑ r ∈ α, r.choose j * α.wedgeSign r * State.amplitude l F α.erase r β +
      (-1) ^ l.length * ∑ r ∈ β, r.negativeChoose j * β.wedgeSign r * State.amplitude l α F β.erase
          r

/-- Doubled degrees avoid a division and exclude the wrong parity automatically. -/
def _root_.OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.State.blockMode (I : State)
    (b : ℤ) (α β : State)  :=
  if α.fermionWeight - β.fermionWeight - I.fermionWeight = 2*b then α.amplitude Res I.sort β else 0

-- Fermion/FermionCutoff
/-!
# Finite truncations of the fermionic coefficient identity

For each multiplier monomial the matrix product in one order uses an
intermediate state of doubled energy at most `E+H+2s`. The reversed order
uses at most `E+H-2s`. These estimates apply directly to the integral field
coefficients, including cutoffs below zero.
-/

/-- The finite supercommutator entry, including its binomial multiplier. -/
noncomputable def
    _root_.OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.State.truncatedRhs (i j α β
    : State) (s : ℤ) (N : ℕ)  :=
  let := order i.fermionWeight j.fermionWeight
  ∑ a ∈ range u this, this.multiplier a *
    (∑ «k» ∈ N.range.powerset, i.blockMode (-s-1-this+a) α «k» * j.blockMode C s a «k» β -
      (-1)^ M i.card j.card * ∑ «k» ∈ N.range.powerset,
        j.blockMode C s a α «k» * i.blockMode (-s-1-this+a) «k» β)

/-- The entrywise field identity after a sufficiently large finite cutoff
on occupied modes. The threshold may depend on the specific coefficients. -/
def TruncatedIdentity  :=
  ∀ (i j α β : State) (_ : i.Nonempty) (_ : i.card = j.card) s,
    tail N atTop i.pairing j * (if α = β then 1 else 0) = i.truncatedRhs j α β s N

-- 59
-- 59
/-- Mode cutoff and intermediate-energy cutoff give the same weighted matrix
entry. Only modes occupied by the field inputs and outputs can contribute. -/
theorem coefficientIdentity_of_truncated : TruncatedIdentity →
    Finset.pairing.CoefficientIdentity State.blockMode :=
  by
  intro h H «E» s i j hij α β
  have := mem_states.mp i.property.mem_of_mem_erase
  have := mem_states.mp j.property.mem_of_mem_erase
  have := mem_states.mp β.property
  let := order i.val.fermionWeight j.val.fermionWeight
  let localVal := «E»+H-2*s
  let localVal' := «E»+H+2*s
  let receipt N hN hN' := h i.val j.val α.val β.val (by
      grind) hij s |>.and F eventually_ge_atTop G max localVal'.toNat localVal.toNat |>.exists
  -- Restrict either product to its energy window before padding the multiplier.
  have cut («B» : ℤ) (hB : «B» ≤ N) I «J» b c
      (hc : β.val.fermionWeight + 2 * c + «J».fermionWeight ≤ «B») :
      ∑ «k» ∈ N.range.powerset, I.blockMode b α.val «k» * State.blockMode «J» c «k» β.val =
      ∑ «k» : «B».states', State.blockMode I b .. * State.blockMode ..
  rw [sum_coe_sort _ ν «k» I.blockMode b α.val «k» * «J».blockMode c «k» β.val]
  refine (sum_subset (by
    intro «S» hS
    apply mem_powerset.mpr
    intro i hi
    have := mem_states.mp hS
    exact mem_range.mpr <| hi.mode_lt_weight.trans_le <| by omega) names «k» _ hk
        mul_eq_zero_of_right _ J).symm
  apply by_contra
  intro h
  apply hk
  apply mem_states.mpr
  grind [State.blockMode]
  rw [rfl.if_congr Res Subtype.ext_iff rfl, hN]
  let term a := this.multiplier a *
    (∑ «k» : H.PlusStates «E» s,
       i.val.blockMode (-s-1-this+a) α.val k.val * j.val.blockMode C s a k.val β.val -
      (-1)^ M i.val.card j.val.card * ∑ «k» : H.MinusStates «E» s,
       j.val.blockMode C s a α.val k.val * i.val.blockMode (-s-1-this+a) k.val β.val)
  change _ = ∑ a : Fin _, term a
  rw [Fin.sum_univ_eq_sum_range]
  unfold term
  apply Finset.sum_subset_zero_on_sdiff w range_mono Nat.succ_le_succ (by
    dsimp [this, order]; omega : this ≤ H)
  simp_all [Nat.multiplier, Nat.choose_eq_zero_of_lt]
  intro a ha
  have := mem_range_succ_iff.mp ha
  rw [cut localVal' (by omega) i.val j.val _ _ <| by omega,
    cut localVal (by omega) j.val i.val _ _ <| by omega]

noncomputable section
open LaurentPolynomial
-- Fermion/WickPolynomial
/-! # Laurent polynomial entries of mixed normal products

Evaluate the first formal variable at one and the second at the Laurent indeterminate.
For fixed input and output states, a creation at the left can use only an output mode,
and a deletion at the right can use only an input mode. The resulting Laurent polynomial
does not depend on the truncation once these two states fit inside the cutoff.
-/

/-- A field is labeled by the choice of variable and its divided derivative order. -/
abbrev FieldLabel := Bool × ℕ

/-- The first variable is set to one, and the second is the Laurent indeterminate. -/
def _root_.Bool.fieldExponent (side : Bool) (d : ℤ)  := if side then d else 0
variable (f : FieldLabel) (r : ℕ)
def _root_.Nat.creationCoeff :=
  «C» T F r.choose f.2 ℤ * «T» F f.1.fieldExponent C r f.2
def _root_.Nat.annihilationCoeff :=
  «C» F r.negativeChoose f.2 * «T» F f.1.fieldExponent (-r - 1 - f.2)

/-- The mixed two-block normal product between basis states, as a finite polynomial. -/
def _root_.Finset.mixedNormal : List FieldLabel → State → State → LaurentPolynomial ℤ
  | [], α, β => if α = β then 1 else 0
  | f :: l, α, β =>
    ∑ r ∈ α, r.creationCoeff f * «C» F α.wedgeSign r * Finset.mixedNormal l F α.erase r β +
    (-1) ^ l.length * ∑ r ∈ β,
      r.annihilationCoeff f * «C» F β.wedgeSign r * Finset.mixedNormal l α F β.erase r

def _root_.List.listWeight (l : List ℕ) := l.map (2*·+1) |>.sum
theorem listWeight_sort I : I.sort.listWeight .. = Finset.fermionWeight I := by
  change X Multiset.map _ (I.sort _ : Multiset ℕ) sum = _
  simp
  rfl

-- 71
/-- Read the coefficient directly, keeping only the doubled energy difference.
Both choices of the variable use the same integer amplitude. -/
theorem mixedNormal_coeff side l α β b :
    X α.mixedNormal w l.map Prod.mk side β coeff b =
      if side.fieldExponent (α.fermionWeight - β.fermionWeight - l.listWeight) = 2*b
      then State.amplitude l α β else 0 := by
  induction l generalizing α β b
  by_cases e : α = β
  simp [Finset.mixedNormal, State.amplitude, e, Bool.fieldExponent, List.listWeight,
      -single_eq_C_mul_T,
    AddMonoidAlgebra.one_def,
    AddMonoidAlgebra.coeff_single, Finsupp.single_apply, eq_comm]
  simp_all [Finset.mixedNormal, State.amplitude]
  rename_i j l ih
  rw [List.map_cons, Finset.mixedNormal, State.amplitude, List.length_map,
    show (-1)^l.length = «C» ((-1)^l.length) by simp]
  have cond «P» [Decidable «P»] (x y : ℤ) :
      (if «P» then x+y else 0) = (if «P» then x else 0) + if «P» then y else 0
  grind
  simp only [Nat.creationCoeff, Nat.annihilationCoeff, ← single_eq_C_mul_T]
  simp only [← single_eq_C, mul_assoc,
    AddMonoidAlgebra.coeff_add, Finsupp.add_apply, AddMonoidAlgebra.coeff_single_mul_apply,
    neg_zero, zero_add, AddMonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply, ih,
    cond, ite_sum_zero, ← mul_ite_zero]
  rw [show List.listWeight (j :: l) = u M 2 j  + l.listWeight from rfl]
  congr 1
  all_goals
    first | apply rfl.sum_congr | congr 1; apply rfl.sum_congr
    intro r hr
    have := Finset.sum_erase_add _ (ν i u M 2 i) hr
    grind [Bool.fieldExponent, Finset.fermionWeight]
end

-- Fermion/FermionBalanced
/-! # Energy conservation in the truncated crossing identity -/

/-- The two field weights determine the multiplier degree exactly. -/
theorem _root_.Finset.Nonempty.two_mul_order_add {i j } : i.Nonempty → i.card = j.card → 2 * order
    i.fermionWeight j.fermionWeight
    + 2 = T F Finset.fermionWeight i ℤ + Finset.fermionWeight j :=
  by
  have hw «S» : «S».fermionWeight = 2 * ∑ «k» ∈ «S», «k» + S.card
  simp [Finset.fermionWeight, sum_add_distrib, mul_sum]
  grind [card_pos, order]

