-- Adapted from the FLTspeedrun source-token proof for Lean 4.38 and the Lines rules.
import FLT.Terms
noncomputable section
  -- Revised for ShortFLT6, adapted from OpenAI.
variable (H : ℕ) (rev : Bool)
section
open Finset
  -- Revised for ShortFLT9, adapted from OpenAI.
abbrev _root_.SpectralBooks.Fermion.State :=
  Finset ℕ
variable {S₁ B} (E : ℕ) (S : SpectralBooks.Fermion.State) (b : ℤ)
def _root_.Finset.fermionWeight :=
  ∑ i ∈ S, (2 * i + 1)
theorem _root_.Membership.mem.mode_lt_weight : B ∈ S₁ → B < Finset.fermionWeight S₁ :=
    fun hi => by grind [hi.single_le_sum (f := (2 * · + 1)) (by simp), Finset.fermionWeight]
def _root_.Int.states' :=
  b.toNat.range.powerset.filter (Finset.fermionWeight · ≤ b)
@[simp]
theorem _root_.SpectralBooks.Fermion.mem_states : S₁ ∈ Int.states' B ↔ S₁.fermionWeight ≤ B := by
  simp [Int.states']
  exact fun h i hi => mem_range.mpr (hi.mode_lt_weight.trans_le (by grind))
abbrev _root_.Nat.fermionLabel :=
  ↥((Int.states' H).erase ∅)
abbrev _root_.SpectralBooks.Fermion.ModeMatrix :=
  SpectralBooks.Fermion.State → ℤ → SpectralBooks.Fermion.State → FnZ SpectralBooks.Fermion.State
def _root_.Nat.fermionOrder v :=
  (H + v) / 2 - 1
def _root_.Nat.multiplier a :=
  (-1) ^ a * (H.choose a : ℤ)
abbrev _root_.Nat.PlusStates s :=
  ↥(Int.states' (E + H + 2 * s))
abbrev _root_.Nat.MinusStates s :=
  ↥(Int.states' (E + H - 2 * s))
variable (C : SpectralBooks.Fermion.State → FnZ SpectralBooks.Fermion.State)
  (Y : SpectralBooks.Fermion.ModeMatrix) {I₁ A₁ P₁ M₁} (f₁ : ℕ → FnZ ℕ) (I₂ J : Finset ℕ)
def _root_.Function.CoefficientIdentity :=
  ∀ (H E : ℕ) s (i j : H.fermionLabel) (_ : i.val.card = j.val.card) (α β : Int.states' E),
    let := i.val.fermionWeight.fermionOrder j.val.fermionWeight
    (C i.val j.val * if α = β then 1 else 0) =
      ∑ a : Fin (H + 1),
        this.multiplier a *
          (∑ k : H.PlusStates E s,
              Y i.val (-s - 1 - this + a) α.val k.val * Y j.val (s - a) k.val β.val -
            (-1) ^ (i.val.card * j.val.card) *
              ∑ k : H.MinusStates E s,
                Y j.val (s - a) α.val k.val * Y i.val (-s - 1 - this + a) k.val β.val)
structure _root_.SpectralBooks.Fermion.Factors (I A P M : Type*) where
  (plusLeft plusRight : I → A → FnZ P)
  (minusLeft minusRight : I → A → FnZ M)
def _root_.SpectralBooks.Fermion.Factors.entry [Fintype P₁] [Fintype M₁]
    (F : SpectralBooks.Fermion.Factors I₁ A₁ P₁ M₁) i j α β :=
  ∑ k, F.plusLeft i α k * F.plusRight j β k +
    ∑ k, F.minusLeft i β k * F.minusRight j α k
abbrev _root_.Nat.BlockTag :=
  Fin (H + 1) × Fin (H + 1)
def _root_.Nat.fermionLabel.fermionTag (j : S₁.fermionLabel) : Nat.BlockTag S₁ := by
  have : _
  exact_mod_cast SpectralBooks.Fermion.mem_states.mp j.property.mem_of_mem_erase
  exact
    ((.mk j.val.card
        <| Nat.lt_succ_of_le <|
          Trans.trans
            (by
              simpa [Finset.fermionWeight] using
                Finset.sum_le_sum (f := fun _ : ℕ => 1) (g := (2 * · + 1)))
            this),
      ⟨_, this.lt_succ_of_le⟩)
abbrev _root_.Nat.Channel K :=
  Nat.BlockTag H × Fin (H + 1) × K
def _root_.Function.fermionSplit (H E : ℕ) s :
    SpectralBooks.Fermion.Factors H.fermionLabel (Int.states' E)
      (H.Channel (H.PlusStates E s)) (H.Channel (H.MinusStates E s))
    where
  plusLeft i α
    k :=
    let := i.val.fermionWeight.fermionOrder k.1.2.val
    if i.val.card = k.1.1.val then
      (this.multiplier k.2.1 * Y i.val (-s - 1 - this + k.2.1) α.val k.2.2.val)
    else 0
  plusRight j β k := if k.1 = j.fermionTag then Y j.val (s - k.2.1) k.2.2.val β.val else 0
  minusLeft i β
    k :=
    let := i.val.fermionWeight.fermionOrder k.1.2.val
    if i.val.card = k.1.1.val then
      (-this.multiplier k.2.1 * (-1) ^ (i.val.card * k.1.1.val) *
        Y i.val (-s - 1 - this + k.2.1) k.2.2.val β.val)
    else 0
  minusRight j α
    k := if k.1 = j.fermionTag then Y j.val (s - k.2.1) α.val k.2.2.val else 0
def _root_.SpectralBooks.Fermion.Factors.rowMap [Fintype I₁] :
    SpectralBooks.Fermion.Factors I₁ A₁ P₁ M₁ →
      Matrix I₁ I₁ ℤ → SpectralBooks.Fermion.Factors I₁ A₁ P₁ M₁ :=
  fun F B =>
  ⟨fun i α k => ∑ l, B i l * F.plusLeft l α k, F.plusRight, fun i β k =>
    ∑ l, B i l * F.minusLeft l β k, F.minusRight⟩
noncomputable def _root_.Finset.stateMinor :=
  if h : J.card = I₂.card then
    (Matrix.of fun i j => f₁ (I₂.orderEmbOfFin rfl i) <| J.orderEmbOfFin h j).det
  else 0
noncomputable def _root_.Finset.pascalMinor :=
  Finset.stateMinor fun B j => B.choose j
def _root_.Finset.pairingSign :=
  (-1) ^ (I₂.card.choose 2 + ∑ i ∈ I₂, i)
noncomputable def _root_.Finset.pairing :=
  I₂.pairingSign * I₂.stateMinor (fun i j => i + j |>.choose i) J
theorem _root_.SpectralBooks.Fermion.pascalMinor_self : Finset.pascalMinor I₂ I₂ = 1 := by
  rw [Finset.pascalMinor, Finset.stateMinor, dite_eq_left rfl, Matrix.det_of_isLowerTriangular]
  simp
  intro i j hij
  change i < j at hij
  simp [Nat.choose_eq_zero_of_lt <| I₂.orderEmbOfFin rfl |>.strictMono hij]
noncomputable def _root_.Nat.pascalMatrix : Matrix H.fermionLabel (Nat.fermionLabel H) ℤ :=
  Matrix.of fun i j => i.val.pascalMinor j.val
theorem _root_.Nat.pairing_left_inverse :
    ∃ A : Matrix H.fermionLabel H.fermionLabel ℤ,
      (A * Matrix.of fun i j : Nat.fermionLabel H ↦ i.val.pairing j.val) = 1 := by
  have hw {a b} : Finset.pascalMinor a b ≠ 0 → a = b ∨ a.fermionWeight > b.fermionWeight
  intro h
  by_cases hc : b.card = a.card
  simp [Finset.pascalMinor, Finset.stateMinor, hc, Matrix.det_apply'] at h
  let ⟨σ, _, hσ⟩ := exists_ne_zero_of_sum_ne_zero h
  simp [prod_eq_zero_iff, Nat.choose_eq_zero_iff] at hσ
  by_cases heq : ∀ i, b.orderEmbOfFin hc i = a.orderEmbOfFin rfl (σ i)
  refine .inl <| .symm ?_
  apply eq_of_subset_of_card_le _ hc.ge
  intro n hn
  let ⟨i, hi⟩ := b.range_orderEmbOfFin hc |>.ge hn
  simp [← hi, heq]
  right
  rw [← a.map_orderEmbOfFin_univ rfl, ← b.map_orderEmbOfFin_univ hc, Finset.fermionWeight,
    sum_map, ← Equiv.sum_comp σ, Finset.fermionWeight, sum_map]
  apply sum_lt_sum <;> simp [hσ]
  grind
  simp_all [Finset.pascalMinor, Finset.stateMinor]
  have hm f {a b n} hI hJ :
    Finset.stateMinor f a b =
      (Matrix.of fun i j : Fin n ↦ f (a.orderEmbOfFin hI i) <| b.orderEmbOfFin hJ j).det
  subst n
  simp_all [Finset.stateMinor]
  have gram {i j} (hi : i < H) : ∑ n ∈ H.range, i.choose n * (j.choose n : ℤ) = (i + j).choose i
  rw [i.add_comm j, Nat.add_choose_eq, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  push_cast
  exact .symm <| sum_subset_zero_on_sdiff (by grind) (by grind) fun n hn => by rw
      [Nat.choose_symm <| mem_range_succ_iff.mp hn, mul_comm]
  have det1 : H.pascalMatrix.det = 1
  rw [Matrix.det_transpose.infer1.symm,
    Matrix.BlockTriangular.det (b := fun i => i.val.fermionWeight), prod_eq_one]
  refine fun n _ => (congrArg _ (funext fun i => funext fun j => ?_)).trans Matrix.det_one
  change Finset.pascalMinor j.1.1 i.1.1 = _
  rw [Matrix.one_apply]
  split_ifs <;> grind [SpectralBooks.Fermion.pascalMinor_self]
  exact fun i j h => by_contra fun hn => by grind [hw hn]
  have :
    (Matrix.of (fun i j => Finset.pairing ..) =
      (Matrix.diagonal fun i : H.fermionLabel => i.val.pairingSign) *
        (H.pascalMatrix * H.pascalMatrix.transpose))
  ext i j
  simp
  simp only [Matrix.of_apply, Finset.pairing, Matrix.mul_apply, Matrix.transpose_apply,
    Nat.pascalMatrix]
  congr
  have := SpectralBooks.Fermion.mem_states.mp i.property.mem_of_mem_erase
  by_cases hJ : j.val.card = i.val.card
  let A : Matrix _ H.Fin ℤ := Matrix.of fun a n => (i.val.orderEmbOfFin rfl a).choose n
  let B : Matrix H.Fin _ ℤ := Matrix.of fun n b => (j.val.orderEmbOfFin hJ b).choose n
  have := Polynomial.coeff_det_X_add_C_card (A * B) 1
  rw [add_comm, Matrix.map_mul, Matrix.smul_mul.infer3.symm,
    Matrix.map_one _ map_zero.infer1 map_one.infer1, Matrix.det_one_add_mul_comm, Matrix.mul_smul,
    Matrix.map_mul.symm, Matrix.coeff_det_one_add_X_smul_eq_sum_minors, Fintype.card_fin] at this
  rw [Finset.sum_coe_sort _ fun s => i.val.pascalMinor s * j.val.pascalMinor s]
  refine
    Eq.trans ?_ <|
      sum_congr_of_eq_on_inter (s₁ := H.range.powersetCard i.val.card) ?_ ?_ fun _ _ _ => rfl
  trans (A * B).det
  rw [hm _ rfl hJ]
  congr
  ext a
  have := (i.val.orderEmbOfFin_mem rfl a).mode_lt_weight
  exact (Trans.trans Fin.sum_univ_eq_sum_range.infer2 (gram (by omega))).symm
  rw [this.symm, Nat.Iio_eq_range.infer1.symm, Fin.map_valEmbedding_univ.symm, powersetCard_map,
    sum_map]
  exact rfl.sum_congr fun s hs => by
    have hc := mem_powersetCard.mp hs |>.2
    have :=
      orderEmbOfFin_unique (s := s.map Fin.valEmbedding) (by simp_all) (by simp [Fin.val_inj]) <|
        Fin.val_strictMono.comp (s.orderEmbOfFin hc).strictMono
    unfold Finset.pascalMinor
    rw [hm _ rfl (by simp_all), hm _ hJ (by simp_all), mul_comm, ← Matrix.det_transpose (.of _),
      Matrix.det_mul.infer2.symm, ← Matrix.det_submatrix_equiv_self (s.orderIsoOfFin hc).toEquiv]
    congr
    ext
    simp [A, B, ← this, Matrix.mul_apply]
  iterate 2
    refine fun s hs ht => by_contra fun hn => ?_
    have := hw <| left_ne_zero_of_mul hn
    simp [Finset.pascalMinor, Finset.stateMinor, ← card_pos] at hn hs ht
    grind [→ Membership.mem.mode_lt_weight]
  rw [Finset.stateMinor, hJ.dite_eq_right, sum_eq_zero]
  intro s _
  unfold Finset.pascalMinor Finset.stateMinor
  split_ifs <;> grind
  apply IsUnit.exists_left_inv
  simp [Matrix.isUnit_iff_isUnit_det, this, det1]
  exact fun _ _ _ => isUnit_one.neg.pow.infer1
def _root_.Finset.wedgeSign :=
  (-1) ^ (S.filter (· < H)).card
def _root_.Nat.negativeChoose :=
  (-1) ^ E * (H + E |>.choose E : ℤ)
def _root_.SpectralBooks.Fermion.State.amplitude :
    List ℕ → SpectralBooks.Fermion.State → FnZ SpectralBooks.Fermion.State
  | [], α, β => if α = β then 1 else 0
  | j :: l, α, β =>
    ∑ r ∈ α, r.choose j * α.wedgeSign r * State.amplitude l (α.erase r) β +
      (-1) ^ l.length *
        ∑ r ∈ β, r.negativeChoose j * β.wedgeSign r * State.amplitude l α (β.erase r)
variable (α β₁ : SpectralBooks.Fermion.State)
def _root_.SpectralBooks.Fermion.State.blockMode :=
  if α.fermionWeight - β₁.fermionWeight - S.fermionWeight = 2 * b then α.amplitude S.sort β₁
  else 0
noncomputable def _root_.SpectralBooks.Fermion.State.truncatedRhs β s (N : ℕ) :=
  let := S.fermionWeight.fermionOrder α.fermionWeight
  ∑ a ∈ range (this + 1),
    this.multiplier a *
      (∑ k ∈ N.range.powerset,
          S.blockMode (-s - 1 - this + a) β₁ k * α.blockMode (s - a) k β -
        (-1) ^ (S.card * α.card) *
          ∑ k ∈ N.range.powerset,
            α.blockMode (s - a) β₁ k * S.blockMode (-s - 1 - this + a) k β)
def _root_.SpectralBooks.Fermion.TruncatedIdentity :=
  ∀ (i j α β : SpectralBooks.Fermion.State) (_ : i.Nonempty) (_ : i.card = j.card) s,
    ∀ᶠ N in Filter.atTop, (i.pairing j * if α = β then 1 else 0) = i.truncatedRhs j α β s N
theorem _root_.SpectralBooks.Fermion.coefficientIdentity_of_truncated :
    SpectralBooks.Fermion.TruncatedIdentity →
      Finset.pairing.CoefficientIdentity SpectralBooks.Fermion.State.blockMode := by
  intro h H E s i j hij α β
  let ⟨N, hN, hN'⟩ :=
    h i.val j.val α.val β.val (by grind) hij s |>.and
        (Filter.eventually_ge_atTop (E + H + 2 * s.natAbs)) |>.exists
      -- Restrict either product to its energy window before padding the multiplier.

  have cut (B : ℤ) (hB : B ≤ N) I J b c
    (hc : β.val.fermionWeight + 2 * c + J.fermionWeight ≤ B) :
    ∑ k ∈ N.range.powerset,
        I.blockMode b α.val k * SpectralBooks.Fermion.State.blockMode J c k β.val =
      ∑ k : B.states',
        SpectralBooks.Fermion.State.blockMode I b .. * SpectralBooks.Fermion.State.blockMode ..
  exact
    (sum_subset (by grind [Int.states'])
          (by
            grind [SpectralBooks.Fermion.mem_states,
              SpectralBooks.Fermion.State.blockMode])).symm.trans
      (sum_coe_sort ..).symm
  simp only [rfl.if_congr (Subtype.ext_iff ..) rfl, hN, sum_fin_eq_sum_range]
  refine
    sum_congr_of_eq_on_inter (by grind [Nat.fermionOrder, SpectralBooks.Fermion.mem_states]) ?_ ?_
  simp +contextual [Nat.multiplier, Nat.choose_eq_zero_of_lt]
  refine fun a ha hb => dite_eq_left (mem_range.mp hb) ▸ ?_
  congr 2
  apply cut <;> grind [SpectralBooks.Fermion.mem_states]
  congr 1
  apply cut <;> grind [SpectralBooks.Fermion.mem_states]
abbrev _root_.SpectralBooks.Fermion.FieldLabel :=
  Bool × ℕ
def _root_.Bool.fieldExponent :=
  if rev then b else 0
variable (f : SpectralBooks.Fermion.FieldLabel) (r : ℕ)
def _root_.Nat.creationCoeff :=
  LaurentPolynomial.C (r.choose f.2 : ℤ) * LaurentPolynomial.T (f.1.fieldExponent (r - f.2))
def _root_.Nat.annihilationCoeff :=
  LaurentPolynomial.C (r.negativeChoose f.2) *
    LaurentPolynomial.T (f.1.fieldExponent (-r - 1 - f.2))
def _root_.Finset.mixedNormal :
    List SpectralBooks.Fermion.FieldLabel →
      SpectralBooks.Fermion.State → SpectralBooks.Fermion.State → LaurentPolynomial ℤ
  | [], α, β => if α = β then 1 else 0
  | f :: l, α, β =>
    ∑ r ∈ α,
        r.creationCoeff f * LaurentPolynomial.C (α.wedgeSign r) *
          Finset.mixedNormal l (α.erase r) β +
      (-1) ^ l.length *
        ∑ r ∈ β,
          r.annihilationCoeff f * LaurentPolynomial.C (β.wedgeSign r) *
            Finset.mixedNormal l α (β.erase r)
def _root_.List.listWeight (l : List ℕ) :=
  l.map (2 * · + 1) |>.sum
theorem _root_.SpectralBooks.Fermion.listWeight_sort :
    S.sort.listWeight = Finset.fermionWeight S := by
  change (Multiset.map _ (Multiset.ofList S.sort)).sum = _
  simp
  rfl
theorem _root_.SpectralBooks.Fermion.mixedNormal_coeff l α β b :
    (α.mixedNormal (l.map (Prod.mk rev)) β).coeff b =
      if rev.fieldExponent (α.fermionWeight - β.fermionWeight - l.listWeight) = 2 * b then
        SpectralBooks.Fermion.State.amplitude l α β
      else 0 := by
  induction l generalizing α β b
  · simp [Finset.mixedNormal, SpectralBooks.Fermion.State.amplitude, apply_ite, ite_apply,
      List.listWeight, -LaurentPolynomial.single_eq_C_mul_T, AddMonoidAlgebra.one_def,
      Finsupp.single_apply]
    grind [Bool.fieldExponent]
  rename_i j l ih
  simp only [List.map_cons, Finset.mixedNormal, SpectralBooks.Fermion.State.amplitude,
    List.length_map, show (-1) ^ l.length = LaurentPolynomial.C ((-1) ^ l.length) by simp,
    Nat.creationCoeff, Nat.annihilationCoeff, LaurentPolynomial.single_eq_C_mul_T.infer2.symm]
  simp only [LaurentPolynomial.single_eq_C.infer1.symm, mul_assoc, AddMonoidAlgebra.coeff_add,
    Finsupp.add_apply, AddMonoidAlgebra.coeff_single_mul_apply, AddMonoidAlgebra.coeff_sum,
    Finsupp.finsetSum_apply, ih, ite_add_zero, ite_sum_zero, ← mul_ite_zero,
    show List.listWeight (j :: l) = 2 * j + 1 + l.listWeight from rfl]
  congr! 4
  all_goals
    rename_i r hr
    have := Finset.sum_erase_add.infer1 (fun i => 2 * i + 1) hr
    grind [Bool.fieldExponent, Finset.fermionWeight]
theorem _root_.Finset.Nonempty.two_mul_order_add :
    B.Nonempty →
      B.card = S₁.card →
        2 * B.fermionWeight.fermionOrder S₁.fermionWeight + 2 =
          (Finset.fermionWeight B : ℤ) + Finset.fermionWeight S₁ := by
  have hw S : S.fermionWeight = 2 * ∑ k ∈ S, k + S.card := by simp
      [Finset.fermionWeight, sum_add_distrib, mul_sum]
  grind [Nat.fermionOrder]
end
section
open Finset
  -- Revised for ShortFLT9, adapted from OpenAI.
variable {α k E : Type*} [CommRing k] [Ring E] [Algebra k E] (C A : α → E)
  (κ : α → α → k) (x : α)
def _root_.Function.fermionNormal k [CommRing k] [Algebra k E] (C A : α → E) :
    List α → E
  | [] => 1
  | f :: r =>
    C f * Function.fermionNormal k C A r +
      (-1 : k) ^ r.length • (Function.fermionNormal k C A r * A f)
def _root_.Function.contractions (r : List α) :=
  ∑ j : r.length.Fin, ((-1) ^ j.val * κ x r[j.val]) • C.fermionNormal k A (r.eraseIdx j.val)
theorem _root_.SpectralBooks.Fermion.contractions_cons f r :
    C.contractions A κ x (f :: r) =
      κ x f • C.fermionNormal k A r - C f * C.contractions A κ x r +
        (-1 : k) ^ r.length • (C.contractions A κ x r * A f) := by
  simp [Function.contractions, Fin.sum_univ_succ, Function.fermionNormal, Finset.mul_sum,
    Finset.sum_mul, Finset.smul_sum, ← Finset.sum_neg_distrib, sub_eq_add_neg, add_assoc,
    ← Finset.sum_add_distrib]
  congr with j
  simp [← List.length_eraseIdx_add_one j.2, pow_succ, smul_smul, mul_comm]
def _root_.List.Matching : List α → List α → Type
  | [], _ => Unit
  | _ :: l, r => List.Matching l r ⊕ Σ j : r.length.Fin, List.Matching l <| r.eraseIdx j.val
instance _root_.SpectralBooks.Fermion.matchingFintype :
    (l r : List α) → Fintype <| List.Matching l r
  | [], _ => inferInstanceAs (Fintype Unit)
  | _ :: l, r => by
    letI := SpectralBooks.Fermion.matchingFintype l r
    letI (j : r.length.Fin) := SpectralBooks.Fermion.matchingFintype l <| r.eraseIdx j.val
    exact inferInstanceAs (Fintype (_ ⊕ _))
def _root_.List.Matching.residual : {l r : List α} → l.Matching r → List α
  | [], r, _ => r
  | x :: _, _, .inl m => x :: List.Matching.residual m
  | _ :: _, _, .inr ⟨_, m⟩ => List.Matching.residual m
def _root_.List.Matching.weight (κ : α → α → k) : {l r : List α} → l.Matching r → k
  | [], _, _ => 1
  | _ :: _, _, .inl m => List.Matching.weight κ m
  | x :: l, r, .inr ⟨j, m⟩ =>
    (-1) ^ l.length * ((-1) ^ j.val * κ x r[j.val]) * List.Matching.weight κ m
variable (H₁ : List α → E) (l r : List α)
def _root_.Function.wickSum :=
  ∑ p : l.Matching r, p.weight κ • H₁ p.residual
theorem _root_.SpectralBooks.Fermion.wickSum_cons x l r :
    κ.wickSum H₁ (x :: l) r =
      κ.wickSum (H₁ <| x :: ·) l r +
        ∑ j : r.length.Fin,
          ((-1) ^ l.length * ((-1) ^ j.val * κ x r[j.val])) •
            Function.wickSum κ H₁ l (r.eraseIdx j.val) := by
  unfold Function.wickSum
  change ∑ p : List.Matching.infer2 ⊕ Σ j : r.length.Fin, List.Matching.infer2, _ = _
  simp [Fintype.sum_sigma, List.Matching.residual, List.Matching.weight,
    Finset.smul_sum, smul_smul]
theorem _root_.SpectralBooks.Fermion.wickSum_normal_cons :
    κ.wickSum (C.fermionNormal k A <| x :: ·) l r =
      C x * κ.wickSum (C.fermionNormal k A) l r +
        ((-1) ^ l.length * (-1 : k) ^ r.length) •
          (κ.wickSum (C.fermionNormal k A) l r * A x) := by
  have hs (p : l.Matching r) :
    (-1) ^ p.residual.length = (-1) ^ l.length * (-1 : k) ^ r.length := by
    induction p using List.Matching.residual.induct
    all_goals simp [List.Matching.residual, *, pow_succ]
    rename_i j m ih
    have := List.length_eraseIdx_add_one j.2
    grind
  simp [Function.wickSum, Function.fermionNormal, Finset.mul_sum, Finset.sum_mul, Finset.smul_sum,
    Finset.sum_add_distrib, hs, smul_smul, mul_comm]
theorem _root_.SpectralBooks.Fermion.mul_normal a (d : α → k)
    (hc : ∀ y, a * C y + C y * a = Algebra.algebraMap k E (κ x y - d y))
    (hd : ∀ y, a * A y + A y * a = Algebra.algebraMap k E (d y)) r :
    a * C.fermionNormal k A r =
      (-1 : k) ^ r.length • ((C.fermionNormal k A) r * a) + C.contractions A κ x r := by
  induction r
  simp [Function.fermionNormal, Function.contractions]
  rename_i r ih
  simp [SpectralBooks.Fermion.contractions_cons, Function.fermionNormal, pow_succ, mul_add,
    ← mul_assoc a, eq_sub_of_add_eq hc.infer1, eq_sub_of_add_eq hd.infer1, sub_mul, mul_sub, ih,
    Algebra.algebraMap_eq_smul_one, add_mul, sub_smul, mul_assoc, smul_smul, ← mul_pow]
  abel
section
variable (hac : ∀ x, ∀ y, A x * C y + C y * A x = Algebra.algebraMap k E (κ x y))
include hac
theorem _root_.SpectralBooks.Fermion.normal_mul_normal (haa : ∀ x y, A x * A y + A y * A x = 0)
    l r :
    C.fermionNormal k A l * C.fermionNormal k A r =
      ∑ p : l.Matching r, p.weight κ • C.fermionNormal k A p.residual := by
  have auxLemma x :=
    SpectralBooks.Fermion.mul_normal C A κ x (A x) 0 (by simp_all) (by simp_all)
  change _ = Function.wickSum ..
  induction l generalizing r
  change 1 * _ = 1 • _ + 0
  simp [List.Matching.residual]
  rename_i ih
  rw [Function.fermionNormal, SpectralBooks.Fermion.wickSum_cons,
    SpectralBooks.Fermion.wickSum_normal_cons]
  simp [← ih, add_mul, mul_assoc, auxLemma, mul_add, Function.contractions, Finset.mul_sum,
    Finset.smul_sum, smul_smul, add_assoc]
theorem _root_.SpectralBooks.Fermion.wickSum_reverse
    (hcc : ∀ x y, C x * C y + C y * C x = 0) l r :
    Function.wickSum (fun x y => -κ y x) (C.fermionNormal k A) l r =
      (-1 : k) ^ (l.length * r.length) •
        (C.fermionNormal k A r * (C.fermionNormal k A) l) := by
  induction l generalizing r
  change ∑ _ : Unit, 1 • C.fermionNormal k A r = _
  simp [Function.fermionNormal]
  rename_i x l ih
  rw [SpectralBooks.Fermion.wickSum_cons, SpectralBooks.Fermion.wickSum_normal_cons]
  simp [ih, Function.fermionNormal, pow_add, pow_mul, ← mul_assoc (C x),
    SpectralBooks.Fermion.mul_normal C A (fun a b => κ b a) x (C x) (κ · x) (by simp_all)
        (by grind) r,
    Function.contractions, Finset.sum_mul, Finset.smul_sum, add_mul, mul_add, smul_smul,
    mul_assoc, mul_left_comm, mul_comm]
  simp [← mul_assoc ((-1 : k) ^ l.length), ← pow_succ', List.length_eraseIdx_add_one]
  abel
end
theorem _root_.SpectralBooks.Fermion.weighted_anticommutator {ι} [CommRing α] [Algebra α E]
    [Fintype ι] (a c : ι → E) (v w : ι → α) :
    (∑ i, v i • a i) * ∑ j, w j • c j + (∑ j, w j • c j) * ∑ i, v i • a i =
      ∑ i, ∑ j, (v i * w j) • (a i * c j + c j * a i) := by
  simpa [sum_mul, mul_sum, Finset.smul_sum, smul_smul, Finset.sum_add_distrib, mul_comm] using
      Finset.sum_comm
variable {s N} (r₁ : Fin N) (k)
theorem _root_.Nat.wedgeSign_insert :
    N ∉ s → Finset.wedgeSign H (Insert.insert N s) = (if N < H then -1 else 1) * s.wedgeSign H :=
  by grind [Finset.wedgeSign, filter_insert, pow_succ]
theorem _root_.Membership.mem.wedgeSign_erase :
    N ∈ s → Finset.wedgeSign H (s.erase N) = (if N < H then -1 else 1) * Finset.wedgeSign H s := by
  intro
  have := H.wedgeSign_insert <| notMem_erase N s
  simp_all
abbrev _root_.Nat.FockState :=
  ↥(range H).powerset
def _root_.Nat.FockState.erase : N.FockState → ℕ → Nat.FockState N :=
    fun S r => ⟨S.val.erase r, by grind⟩
def _root_.Nat.FockState.insert : N.FockState → N.Fin → Nat.FockState N :=
    fun S r => ⟨Insert.insert r.val S.val, by grind⟩
def _root_.Fin.creation : Matrix (Nat.FockState N) (Nat.FockState N) <| k :=
  Matrix.of fun α β =>
    if (r₁.val ∈ α.val) then if α.erase r₁ = β then Finset.wedgeSign r₁ α.val else 0 else 0
def _root_.Fin.annihilation :=
  (r₁.creation k).transpose
theorem _root_.SpectralBooks.Fermion.creation_apply α β :
    Fin.creation k r₁ α β =
      if r₁.val ∈ α.val then if α.erase r₁ = β then (α.val.wedgeSign r₁ : k) else 0 else 0 :=
  rfl
theorem _root_.SpectralBooks.Fermion.creation_mul_apply (B : Matrix ..) (α β : N.FockState) :
    (r₁.creation k * B) α β =
      if r₁.val ∈ α.val then (α.val.wedgeSign r₁ : k) * B (α.erase r₁) β else 0 :=
  by simp [Matrix.mul_apply, SpectralBooks.Fermion.creation_apply]
theorem _root_.SpectralBooks.Fermion.creation_mul_creation (j : N.Fin) :
    r₁.creation k * j.creation k + j.creation k * r₁.creation k = 0 := by
  ext α
  simp [SpectralBooks.Fermion.creation_mul_apply, SpectralBooks.Fermion.creation_apply,
    Nat.FockState.erase, Subtype.ext_iff, erase_right_comm, ← ite_and, ne_comm, and_assoc,
    and_left_comm, and_comm]
  split
  next h =>
    let ⟨hne, _, hi, hj⟩ := h
    rw [hi.wedgeSign_erase, hj.wedgeSign_erase]
    push_cast
    grind
  simp
theorem _root_.Fin.annihilation_mul_creation s :
    r₁.annihilation k * s.creation k + s.creation k * r₁.annihilation k =
      if r₁ = s then 1 else 0 := by
  have ha α β :
    r₁.annihilation k α β =
      if r₁.val ∈ α.val then 0 else if α.insert r₁ = β then (α.val.wedgeSign r₁ : k) else 0
  swap
  ext α β
  simp [SpectralBooks.Fermion.creation_mul_apply]
  simp [Matrix.mul_apply, ha]
  simp [SpectralBooks.Fermion.creation_apply, Subtype.ext_iff, Nat.FockState.insert,
    Nat.FockState.erase]
  by_cases hrs : r₁ = s
  subst s
  rw [ite_eq_left rfl, Matrix.one_apply]
  by_cases h : r₁.val ∈ α.val <;>
      simp [h, Membership.mem.wedgeSign_erase, Nat.wedgeSign_insert] <;>
    simp [Finset.wedgeSign, ← mul_pow]
  have : r₁.val ≠ s.val := by omega
  by_cases hr : r₁.val ∈ α.val <;> by_cases hs : s.val ∈ α.val <;>
    simp [hrs, hr, hs, this, this.symm, erase_insert_of_ne this]
  rw [Nat.wedgeSign_insert.infer1 hr, hs.wedgeSign_erase.infer1]
  push_cast
  grind
  change Fin.creation .. = _
  simp [SpectralBooks.Fermion.creation_apply, Subtype.ext_iff, Nat.FockState.insert,
    Nat.FockState.erase]
  split_ifs
  all_goals grind [Membership.mem.wedgeSign_erase]
noncomputable def _root_.Nat.contractionPolynomial f g :=
  ∑ r : H.Fin, r.val.annihilationCoeff f * r.val.creationCoeff g
def _root_.Nat.creationField f :=
  ∑ r : H.Fin, r.val.creationCoeff f • r.creation (LaurentPolynomial ℤ)
def _root_.Nat.annihilationField f :=
  ∑ r : H.Fin, r.val.annihilationCoeff f • r.annihilation (LaurentPolynomial ℤ)
end
open Finset
  -- From OAI/NumberTheory/Transcendence/Shared/SpectralBooks/Kernel.lean:
  -- Revised for ShortFLT9, adapted from OpenAI.
  -- From OAI/NumberTheory/Transcendence/Shared/SpectralBooks/Extraction.lean:
  -- Revised for ShortFLT9, adapted from OpenAI.
def _root_.Nat.kernelNumerator j :=
  (-1) ^ H * (H + j |>.choose H : ℤ)
def _root_.Int.forwardKernel : FnZ ℤ
  | .ofNat n => PowerSeries.coeff n (PowerSeries.invOneSubPow ℤ H).val
  | .negSucc _ => 0
def _root_.Int.reverseKernel s :=
  (-1) ^ H * Int.forwardKernel H (-s - H)
variable (k : ℕ)
def _root_.Bool.poleEmbed (P : Polynomial ℤ) :=
  if rev then
    LaurentPolynomial.C ((-1) ^ k) *
      (LaurentPolynomial.T (-k) * LaurentPolynomial.invert P.toLaurent)
  else P.toLaurent
def _root_.Bool.PoleApprox c (p : ℕ → LaurentPolynomial ℤ) :=
  ∃ P : ℕ → _,
    (∀ N, p N = rev.poleEmbed k (P N)) ∧
      ∀ n, ∀ᶠ N in Filter.atTop, (P N).coeff n = c * Int.forwardKernel k n
lemma _root_.Int.forwardKernel_zero s : Int.forwardKernel 0 s = if s = 0 then 1 else 0 := by
  cases s <;> simp [Int.forwardKernel, PowerSeries.invOneSubPow_zero]
theorem _root_.Bool.constant c : Bool.PoleApprox rev 0 c fun _ => LaurentPolynomial.C c := by
  refine ⟨Polynomial.C c, by simp [Bool.poleEmbed], fun n => Filter.Eventually.of_forall fun N =>
      ?_⟩
  rw [Polynomial.coeff_C]
  simp [Int.forwardKernel_zero]
def _root_.List.wordWeight (l : List SpectralBooks.Fermion.FieldLabel) :=
  (l.map fun x => 2 * x.2 + 1).sum
theorem _root_.SpectralBooks.Fermion.normal_matrix_apply l α β :
    Function.fermionNormal (LaurentPolynomial ℤ) H.creationField (Nat.annihilationField H) l α β =
      α.val.mixedNormal l β.val := by
  unfold Nat.creationField Nat.annihilationField
  induction l generalizing α β
  simp only [Function.fermionNormal, Finset.mixedNormal, Matrix.one_apply, Subtype.ext_iff]
  rename_i ih
  simp [Function.fermionNormal, Finset.mixedNormal, Finset.sum_mul, Finset.mul_sum]
  simp only [Fin.annihilation] at ih
  simp [Matrix.mul_apply, Fin.annihilation, SpectralBooks.Fermion.creation_apply, ih]
  simp [Nat.FockState.erase, sum_fin_eq_sum_range, ← mem_range,
    inter_eq_right.mpr mem_powerset.mp.infer1]
  grind
def _root_.Bool.fieldWord :
    Bool → SpectralBooks.Fermion.State → List SpectralBooks.Fermion.FieldLabel := fun side I =>
  (I.sort).map (Prod.mk side)
def _root_.Nat.fieldMatrix N side I :=
  Function.fermionNormal (LaurentPolynomial ℤ) N.creationField (Nat.annihilationField N)
    (Bool.fieldWord side I)
def _root_.Function.fullContractions {α k} [CommRing k] (κ : α → α → k) l r :=
  ∑ p : List.Matching l r, if p.residual.isEmpty then p.weight κ else 0
def _root_.SpectralBooks.Fermion.LaurentCrossingIdentity :=
  ∀ i j a b : SpectralBooks.Fermion.State,
    i.Nonempty →
      i.card = j.card →
        a.fermionWeight = b.fermionWeight →
          ∀ s,
            ∀ᶠ N in Filter.atTop,
              ∀ α β : Nat.FockState N,
                α.val = a →
                  β.val = b →
                    ((1 - LaurentPolynomial.T 1) ^ i.fermionWeight.fermionOrder j.fermionWeight *
                            ((N.fieldMatrix Bool.false i * N.fieldMatrix Bool.true j) α β -
                              (-1) ^ (i.card * j.card) *
                                (N.fieldMatrix Bool.true j * N.fieldMatrix Bool.false i) α
                                  β)).coeff
                        s =
                      i.pairing j * if a = b then 1 else 0
theorem _root_.SpectralBooks.Fermion.truncatedIdentity_of_laurent :
    SpectralBooks.Fermion.LaurentCrossingIdentity → SpectralBooks.Fermion.TruncatedIdentity :=
        fun h i j α β hi hij s => by
      have := hi.two_mul_order_add hij
      by_cases hab : α.fermionWeight = β.fermionWeight
      filter_upwards [h i j α β hi hij hab s, Filter.eventually_ge_atTop α.fermionWeight] with N
          hN hM
      rw [← (hN ⟨α, ?_⟩ <| .mk β ?_) rfl rfl, sub_eq_neg_add, add_pow, sum_mul,
        AddMonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply]
      congr with a
      have pair x y :
        (N.fieldMatrix Bool.false i x y =
          AddMonoidAlgebra.single 0 (SpectralBooks.Fermion.State.amplitude (i.sort ..) x.val y.val))
      ext
      simp [Nat.fieldMatrix, SpectralBooks.Fermion.normal_matrix_apply, Bool.fieldWord,
        SpectralBooks.Fermion.mixedNormal_coeff, Bool.fieldExponent,
        -LaurentPolynomial.single_eq_C_mul_T, Finsupp.single_apply]
      simp [LaurentPolynomial.T, AddMonoidAlgebra.one_def, ← AddMonoidAlgebra.single_neg,
        AddMonoidAlgebra.natCast_def, -LaurentPolynomial.single_eq_C_mul_T, Nat.multiplier,
        Matrix.mul_apply, AddMonoidAlgebra.coeff_sum, pair, ← sum_coe_sort N.range.powerset]
      left
      congr with x <;>
          rw [Nat.fieldMatrix, SpectralBooks.Fermion.normal_matrix_apply, Bool.fieldWord,
            SpectralBooks.Fermion.mixedNormal_coeff, SpectralBooks.Fermion.listWeight_sort] <;>
        grind [Bool.fieldExponent, SpectralBooks.Fermion.State.blockMode]
      iterate 2 grind [→ Membership.mem.mode_lt_weight]
      filter_upwards
      intro
      rw [ite_eq_right, MulZeroClass.mul_zero]
      refine .symm <| sum_eq_zero ?_
      intros
      rw [sum_eq_zero, sum_eq_zero] <;> grind [SpectralBooks.Fermion.State.blockMode]
      tauto
open Finset Topology
  -- Revised for ShortFLT9, adapted from OpenAI.
def _root_.Finset.fermionEnergy (s : Finset ℕ) :=
  ∑ i ∈ s, (2 * i + 1 : ℝ)
variable (x : ℝ)
def _root_.Real.fermionStates : Finset <| Finset ℕ :=
  Int.states' ⌊x⌋
@[simp]
theorem _root_.SpectralBooks.mem_fermionStates {s H} :
    s ∈ H.fermionStates ↔ Finset.fermionEnergy s ≤ H := by
  simp [Real.fermionStates, Int.le_floor, Finset.fermionWeight, Finset.fermionEnergy]
theorem _root_.SpectralBooks.Fermion.states_eq_fermionStates B :
    Int.states' B = Real.fermionStates B := by simp [Real.fermionStates]
def _root_.Real.fermionCount :=
  x.fermionStates.card
def _root_.Nat.stride : (Σ _ : Fin H, ℕ) ↪ ℕ
    where
  toFun t := (if rev then t.1.rev else t.1) + H * t.2
  inj' := by
    rintro ⟨j⟩ _ he
    have hm := congrArg (· % H) he
    have := congrArg (· / H) he
    simp [Nat.mod_eq_of_lt] at hm
    simp [Nat.add_mul_div_left _ _ j.pos] at this
    grind
def _root_.Bool.weave {k} b x :=
  (univ.sigma x).map (Nat.stride k b)
def _root_.SpectralBooks.rates :=
  {r | ∃ x, 0 < x ∧ Real.log (Real.fermionCount (x ^ 2)) / x = r}
theorem _root_.SpectralBooks.fermionCount_pos : 0 < (Real.fermionCount (x ^ 2) : ℝ) := by
  simpa [Real.fermionCount] using ⟨∅, by simp [Finset.fermionEnergy, sq_nonneg]⟩
theorem _root_.SpectralBooks.rates_bdd : SpectralBooks.rates.BddAbove := by
  use 2
  rintro _ ⟨x, hx, rfl⟩
  let u := 1 / x
  have : 0 < u := by positivity
  let g (i : ℕ) := Real.exp <| -u * i
  let f i := g (i + 1)
  have step i : u * f i ≤ g i - g ..
  rw [le_sub_iff_add_le, ← add_one_mul]
  apply (u.add_one_le_exp.mul_le_mul_of_nonneg_right Real.exp_pos.infer1.le).trans_eq
  grind [Real.exp_add.infer2.symm]
  have bound n : ∑ i ∈ range n, f i ≤ x
  rw [this.mul_le_mul_iff_of_pos_left.symm, mul_sum]
  apply (sum_le_sum fun i _ => step i).trans
  rw [sum_range_sub']
  simpa [g, u, hx.ne'] using Real.exp_pos.infer1.le
  let := ⌊x ^ 2⌋.toNat
  have hp := SpectralBooks.fermionCount_pos x
  have :=
    Real.log_le_log (hp.mul_pos Real.exp_pos.infer1)
      (calc
          _ = ∑ _ ∈ Real.fermionStates (x ^ 2), Real.exp (-x) := by simp [Real.fermionCount]
          _ ≤ _ := sum_le_sum fun s hs => by
            rw [Real.exp_sum.infer2.symm, mul_sum.infer3.symm]
            refine
              Real.exp_le_exp.mpr <|
                le_trans ?_ <|
                  mul_le_mul_of_nonpos_left
                      (le_trans ?_ (SpectralBooks.mem_fermionStates.mp hs)) <|
                    by linarith
            · apply le_of_eq
              grind
            apply sum_le_sum
            grind
          _ ≤ _ :=
            sum_le_sum_of_subset_of_nonneg filter_subset.infer3 fun _ _ _ =>
              by positivity
          _ = _ := prod_one_add.infer1.symm
          _ ≤ _ := Real.prod_one_add_le_exp_sum _ fun _ => by positivity
          _ ≤ _ := Real.exp_le_exp.mpr <| bound this :
        _ * Real.exp (-x) ≤ Real.exp x)
  rw [hp.ne'.log_mul Real.exp_pos.infer1.ne', Real.log_exp, Real.log_exp] at this
  exact hx.div_le_iff₀.mpr <| by linarith
theorem _root_.LT.lt.tendsto_label_log_of_states {H : FnN ℕ} {t} :
    0 < t →
      Filter.atTop.Tendsto (fun n => Real.logb 2 (Int.states' (H n)).card / n) (𝓝 t) →
        Filter.atTop.Tendsto (fun n => Real.logb 2 (Fintype.card (Nat.fermionLabel (H n))) / n)
          (𝓝 t) := fun ht h => by
            have hl H : Fintype.card (Nat.fermionLabel H) + 1 = _
            rw [Fintype.card_coe, card_erase_add_one]
            simp [Finset.fermionWeight]
            simp only [← hl] at h
            have := h.sub <| tendsto_const_div_atTop_nhds_zero_nat (Real.logb 2 2)
            rw [sub_zero] at this
            exact (this.Icc h).of_smallSets <| (h.eventually_const_lt ht).mono fun n hn => by
              generalize Fintype.card (Nat.fermionLabel (H n)) = c at hn ⊢
              cases c
              simp at hn
              constructor
              rw [sub_div.infer3.symm, ← Real.logb_div (by positivity) two_ne_zero]
              gcongr
              exact one_lt_two
              simp [div_le_iff₀, mul_two]
              gcongr <;> simp
abbrev _root_.SpectralBooks.Fermion.countCoefficient :=
  SupSet.sSup SpectralBooks.rates / Real.log 2
theorem _root_.SpectralBooks.Fermion.countCoefficient_pos :
    0 < SpectralBooks.Fermion.countCoefficient :=
  div_pos
    (by
      apply lt_of_lt_of_le.infer1 <| le_csSup SpectralBooks.rates_bdd ⟨1, zero_lt_one, rfl⟩
      exact
        div_pos
          (Real.log_pos <| mod_cast Finset.one_lt_card.mpr <| by exact
            ⟨∅, by norm_num [Finset.fermionEnergy],
              ⟨{0}, by norm_num [Finset.fermionEnergy]⟩⟩)
          zero_lt_one)
    (Real.log_pos (by simp))
theorem _root_.SpectralBooks.Fermion.tendsto_states_log {B : FnZ ℕ} {w} (hw : 0 < w)
    (hB :
      Filter.atTop.Tendsto (fun n => B n / (n : ℝ) ^ 2)
        (𝓝 (w / SpectralBooks.Fermion.countCoefficient ^ 2))) :
    Filter.Tendsto (fun n => Real.logb 2 (Int.states' (B n)).card / n) Filter.atTop <| 𝓝 √w := by
  have hc := SpectralBooks.Fermion.countCoefficient_pos
  have hX : Filter.Tendsto ..
  exact
    Filter.Tendsto.num ((Filter.tendsto_pow_atTop two_ne_zero).comp tendsto_natCast_atTop_atTop)
      (by positivity) hB
  have :
    Filter.Tendsto (fun x => Real.log (Real.fermionCount (x ^ 2)) / x) Filter.atTop
      (𝓝 (sSup SpectralBooks.rates))
  refine tendsto_order.mpr ⟨fun b hb => ?_, fun b hb => ?_⟩
  let ⟨_, ⟨x, hx, rfl⟩, hbx⟩ :=
    exists_lt_of_lt_csSup (⟨_, 1, zero_lt_one, rfl⟩ : SpectralBooks.rates.Nonempty) hb
  have :=
    ((tendsto_nat_floor_mul_div_atTop (inv_pos.mpr hx).le).mul_const
          (Real.log (Real.fermionCount (x ^ 2)))).sub
      (tendsto_const_nhds (x := Real.log 2).div_atTop Filter.tendsto_id)
  rw [sub_zero, inv_mul_eq_div] at this
  filter_upwards [Filter.eventually_gt_atTop 0, this.eventually_const_lt hbx] with y hy hly
  let k := ⌊x⁻¹ * y⌋₊
  have : ((x ^ 2).fermionCount : ℝ) ^ k ≤ 2 * (y ^ 2).fermionCount
  norm_cast
  have :=
    pow_le_pow_left₀ (by positivity)
      ((le_inv_mul_iff₀ (b := y) hx).mp (Nat.floor_le (by positivity))) 2
  have auxLemma x :
    Finset.fermionEnergy (Bool.false.weave x) + Finset.fermionEnergy (Bool.true.weave x) =
      2 * k * ∑ j, Finset.fermionEnergy (x j)
  simp [Finset.fermionEnergy, Bool.weave, sum_sigma, ← sum_add_distrib, mul_sum]
  congr with j
  congr with a
  simp [Nat.stride]
  linarith
  have fits (x : k.Fin → ↥(x ^ 2).fermionStates) : ∃ b, Bool.weave b _ ∈ (y ^ 2).fermionStates
  have e := auxLemma (x · |>.val)
  simp
  by_contra!
  linarith [mul_le_mul_of_nonneg_left
      (by
        simpa using
          sum_le_sum (s := univ) fun j _ => SpectralBooks.mem_fermionStates.mp (x j).property)
      k.cast_nonneg]
  choose b hb using fits
  let f x : Bool × ↥(y ^ 2).fermionStates := (b x, ⟨_, hb x⟩)
  simpa [Real.fermionCount] using
    Fintype.card_le_of_injective f <| fun x y e => by
      simp [f] at e
      have := e.2
      rw [e.1] at this
      ext i a
      simpa using Finset.ext_iff.mp (Finset.map_injective _ this) <| .mk i a
  have := Real.log_le_log (pow_pos (SpectralBooks.fermionCount_pos x) k) this
  rw [Real.log_pow, two_ne_zero.log_mul (SpectralBooks.fermionCount_pos y)] at this
  apply hly.lt_of_lt_of_le
  rw [id_eq, div_mul_eq_mul_div, sub_div.infer3.symm]
  gcongr
  linarith
  exact (Filter.eventually_gt_atTop 0).mono fun x hx => hb.lt_of_le_of_lt
      (le_csSup SpectralBooks.rates_bdd ⟨x, hx, rfl⟩)
  have :=
    this.comp (Real.tendsto_sqrt_atTop.comp hX) |>.div_const (Real.log 2) |>.mul <| by
      simpa [hc.le.sqrt_sq, sq_nonneg.infer1] using hB.sqrt
  rw [hc.ne'.mul_div_cancel₀.infer1] at this
  apply this.congr'
  filter_upwards [hX.eventually_gt_atTop 0] with
  grind [SpectralBooks.Fermion.states_eq_fermionStates, Real.fermionCount, Real.logb]
def _root_.Nat.fermionCut (n : ℕ) :=
  ⌊x / SpectralBooks.Fermion.countCoefficient ^ 2 * n ^ 2⌋₊
