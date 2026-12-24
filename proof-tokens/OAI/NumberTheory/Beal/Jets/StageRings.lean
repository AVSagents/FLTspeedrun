import OAI.M190
import OAI.NumberTheory.Beal.JetBounds.Cover
import OAI.NumberTheory.Beal.Jets.LateGhost
-- Revised for ShortFLT9, adapted from OpenAI.

noncomputable section

namespace OAI.NumberTheory.Beal.Jets
open NumberField
  TensorProduct
variable (K : Type) [Field K] [NumberField K] (A : Type) [CommRing A]
/-- Extension of coefficients by the ring of integers of K. -/
def Over := A ⊗[ℤ] 𝓞 K
deriving CommRing

namespace Over
variable {K A}
def l : A →+* Over K A := algebraMap A <| A ⊗[ℤ] 𝓞 K
def r : 𝓞 K →+* Over K A := Algebra.TensorProduct.includeRight.toRingHom
abbrev Ix (K : Type) [Field K] [NumberField K] := Fin <| Module.finrank ℚ K
def basis K [Field K] [NumberField K] : Module.Basis F Ix K ℤ <| 𝓞 K :=
  Module.finBasis .. |>.reindex w finCongr RingOfIntegers.rank K
def equiv : Over K A ≃+ (Ix K → A) := basis K |>.baseChange A |>.equivFun.toAddEquiv

def _root_.OAI.NumberTheory.Beal.Jets.Over.Ix.overProj (i : Ix K)  :=
  X Pi.evalAddMonoidHom A i comp equiv.toAddMonoidHom

instance [Finite A] : Finite <| Over K A := Finite.of_equiv _ equiv.symm.toEquiv
lemma proj_l_mul i a (x : Over K A) : Ix.overProj i M F l a x = a * Ix.overProj i x := by
  unfold Over at x
  change (basis K |>.baseChange A).repr M W algebraMap A _ a x i = _
  rw [← _root_.Algebra.smul_def, map_smul]
  rfl

lemma sum (x : Over K A) : S i l F i.overProj x * r G basis K i = x := by
  refine Eq.trans (rfl.sum_congr μ i _ J) <| basis K |>.baseChange A |>.sum_repr x
  simp
  exact (_root_.Algebra.smul_def _ <| 1 ⊗ₜ[ℤ] basis K i).symm

lemma proj_mul_left i (x y : Over K A) :
    i.overProj M x y = S j j.overProj y * Ix.overProj i M x F r G basis K j := by
  conv_lhs => rw [← y.sum, Finset.mul_sum, map_sum]
  simp_rw [mul_left_comm x, proj_l_mul]

section
omit [NumberField K]
variable {«B» : Type} [CommRing «B»] (f : A →+* «B») (g : 𝓞 K →+* «B»)
/-- Lift a pair of ring homomorphisms, for either stage or prism coefficients. -/
def _root_.RingHom.overPair : A ⊗[ℤ] 𝓞 K →+* «B» :=
  (Algebra.TensorProduct.lift f.toIntAlgHom g.toIntAlgHom k k Commute.all ..).toRingHom

lemma pair_l x : f.overPair g W algebraMap A _ x = f x := by
  change f x * g 1 = _
  simp

lemma pair_r x : f.overPair g F Algebra.TensorProduct.includeRight x = g x := by
  change f 1 * g x = _
  simp
end

variable {n : ℕ}
variable (hn : T n A = 0)
def _root_.Eq.overLiteral : ModO K n →+* Over K A :=
  by
  apply r.modOLift
  rw [← map_natCast l, hn, map_zero]

end Over
end OAI.NumberTheory.Beal.Jets
end

noncomputable section
namespace OAI.NumberTheory.Beal.Jets
namespace Fontaine
open NumberField Module OAI.NumberTheory.Transcendence Arith
abbrev _root_.Nat.Primes.Branch (p : Nat.Primes) (K : Type) [Field K] := K →+* ℂ_[p]

variable {p K } [Field K] [NumberField K]
/-! ## Arithmetic embeddings -/
variable (σ : Nat.Primes.Branch p K)
lemma _root_.Nat.Primes.Branch.branch_norm (x : 𝓞 K) : ‖σ x‖ ≤ 1 := by
  rw [← Nat.abv_ofHom p]
  exact RingHom.ofHom .. |>.val.abv_le_one x

omit [NumberField K] in
def _root_.Nat.Primes.Branch.restriction : 𝓞 K →+* ℂ_[p] := σ.comp Res algebraMap

variable (p K) in
def _root_.Nat.Primes.arithBasis : Basis F p.Branch K ℤ F 𝓞 K :=
  Module.finBasis .. |>.reindex (Fintype.equivFinOfCardEq
    <| by simp [RingOfIntegers.rank, NumberField.Embeddings.card]).symm

variable (p K) in
def _root_.Nat.Primes.evaluation := Matrix.of <| fun σ τ : p.Branch K => σ G p.arithBasis K τ
section
variable [DecidableEq F p.Branch K]
lemma branch_det : V p.evaluation K det ^ 2 = discr K := by
  have := Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two ℚ _
    (Nat.Primes.arithBasis .. |>.localizationLocalization ℚ F nonZeroDivisors ℤ K)
    <| RingHom.equivRatAlgHom K ℂ_[p]
  rw [Algebra.discr_localizationLocalization, discr_eq_discr,
    eq_intCast _, map_intCast] at this
  rw [← Matrix.det_transpose, this]
  congr
  simp
  rfl

lemma branch_det_ne : V p.evaluation K det ≠ 0 := by
  intro h
  have : V p.evaluation K det ^ 2 = 0
  simp_all
  rw [branch_det] at this
  apply discr_ne_zero K
  simp_all
end

open IsLocalRing in
lemma _root_.Eq.unram_ext (hd : ‖(discr K : ℂ_[p])‖ = 1)
    {σ τ : p.Branch K} (h : ∀ x : 𝓞 K, ‖σ x - τ x‖ < 1) : σ = τ := by
  classical
  let : P Matrix p.OC :=
    Matrix.of μ i j mk _ Nat.Primes.Branch.branch_norm i G p.arithBasis K j
  by_contra hn
  apply V (by
    rw [Local.isUnit_iff_norm, ← sq_eq_sq₀ F norm_nonneg _ zero_le_one, one_pow]
    change ‖algebraMap _ ℂ_[p] this.det‖ ^ 2 = 1
    rw [RingHom.map_det, ← norm_pow]
    exact congrArg norm (branch_det (p := p)) R hd : IsUnit this.det).map F residue _ ne_zero
  rw [RingHom.map_det]
  refine Matrix.det_zero_of_row_eq hn <| funext ν j J
  change P residue = P residue
  rw [← sub_eq_zero, ← map_sub, residue_eq_zero_iff, Local.mem_maximalIdeal_iff_norm]
  tauto

/-! ## Tensor extension -/

open  TensorProduct
variable («F» : Fontaine p)
section
omit [NumberField K]
variable (K) in
abbrev «R» := F.A ⊗[ℤ] 𝓞 K

variable (K) in
def incl := algebraMap F.A <| F.R K

variable (K) in
def const : 𝓞 K →+* F.R K := Algebra.TensorProduct.includeRight.toRingHom

variable {«S» : Type} [CommRing «S»]

def ev (s : ℕ) (σ : p.Branch K) : F.R K →+* ℂ_[p] := RingHom.overPair F F.atShift s σ.restriction
@[simp] lemma ev_incl s σ x :
    F.ev s σ G F.incl K x = F.atShift s x := Over.pair_l ..
@[simp] lemma ev_const s σ x : F.ev s σ G F.const K x = σ x := Over.pair_r ..
end

section
variable (s) (σ : p.Branch K)
lemma norm_ev_le x : ‖F.ev s σ x‖ ≤ 1 := by
  induction x using TensorProduct.inductionOn
  rename_i a b
  change ‖F.atShift s a * σ b‖ ≤ 1
  simp
  exact mul_le_one₀ Res F.norm_atShift_le F norm_nonneg _ Res Nat.Primes.Branch.branch_norm
  rename_i hx hy
  simpa   using IsUltrametricDist.norm_add_le_max .. R hx.max_le hy

lemma norm_ev_le_of_dvd {x y} : x ∣ y → ‖F.ev s σ y‖ ≤ ‖F.ev s σ x‖ := by
  rintro ⟨_, rfl⟩
  rw [map_mul, norm_mul]
  exact mul_le_of_le_one_right F norm_nonneg _ Res F.norm_ev_le
end

variable (K) in
def basis : Basis F p.Branch K F.A F F.R K := Nat.Primes.arithBasis .. |>.baseChange F.A
lemma basis_apply τ : F.basis K τ = F.const K G p.arithBasis K τ :=
  Basis.baseChange_apply ..

open  Matrix
lemma ev_repr s x :
    p.evaluation K *ᵥ ν j F.atShift s <| F.basis K |>.repr x j =
      (F.ev s · x) := by
  funext
  conv_rhs => rw [← F.basis K |>.sum_repr x, map_sum]
  apply rfl.sum_congr
  intro j _
  rw [_root_.Algebra.smul_def _ <| F.basis K j]
  change _ = P F.ev M G F.incl K _ _
  rw [map_mul, ev_incl, basis_apply, ev_const, mul_comm]
  rfl
variable (s) (x : F.R K)
lemma shift_norm : F.atShift s G Algebra.norm F.A x = ∏ σ, F.ev s σ x := by
  classical
  let := Algebra.leftMulMatrix F F.basis K x
  rw [Algebra.norm_eq_matrix_det <| F.basis K, RingHom.map_det]
  apply mul_left_cancel₀ <| branch_det_ne (p := p) (K := K)
  rw [← Matrix.det_mul, (by
    ext σ τ
    simp
    simpa  [Matrix.mul_apply, this, Matrix.map_apply,
      Algebra.leftMulMatrix_eq_repr_mul, Matrix.mulVec, dotProduct,
      basis_apply,  Nat.Primes.evaluation] using
      F.ev_repr s M x G F.basis K τ σ : Nat.Primes.evaluation p K * V F.atShift s mapMatrix this =
      Matrix.diagonal _ * Nat.Primes.evaluation p K), Matrix.det_mul, Matrix.det_diagonal, mul_comm]

variable (K) in
def xi s := F.incl K <| F.ξ s

def norm_ev_xi_succ s σ : ‖F.ev u s σ <| F.xi K s‖ = ‖(p.val : ℂ_[p])‖ := by
  rw [xi, ev_incl, F.norm_succ_ξ]

lemma xi_dvd s x (h : Q σ F.ev s σ x = 0) : F.xi K s ∣ x := by
  classical
  rw [← F.basis K |>.sum_repr x]
  apply Finset.dvd_sum
  intro τ _
  rw [_root_.Algebra.smul_def _ <| F.basis K τ]
  apply dvd_mul_of_dvd_left
  apply map_dvd _
  exact F.dvd_of_atShift F (Matrix.mulVec_injective_of_det_ne_zero (branch_det_ne (p := p)
    )
      <| by rw [F.ev_repr, Matrix.mulVec_zero]; exact funext h : (ν j F.atShift s _) = 0) τ

lemma kernel_prod_bound {s} {σ : p.Branch K} {x} : F.ev s σ x = 0 → ∏ τ, ‖F.ev u s τ x‖
    ≤ ‖(p.val : ℂ_[p])‖ :=
  by
  intro h
  obtain ⟨z,hz⟩ : F.ξ s ∣ Algebra.norm F.A x
  apply F.dvd_of_atShift
  rw [F.shift_norm]
  exact h.prod_eq_zero Res Finset.mem_univ
  rw [← norm_prod, ← F.shift_norm, hz, map_mul, norm_mul, norm_succ_ξ]
  exact mul_le_of_le_one_right F norm_nonneg _ Res F.norm_atShift_le
end Fontaine

namespace Fontaine
open NumberField OAI.NumberTheory.Transcendence.Arith
variable {p K} [Field K] [NumberField K]
def Match (σ τ : Nat.Primes.Branch p K) := ∀ x : 𝓞 K, ‖τ x - σ x ^ p.val‖ < 1

omit [NumberField K] in
def Match.overlap {σ τ υ : Nat.Primes.Branch p K} (ht : Match σ τ) (hu : Match σ υ)
    (x : 𝓞 K) := (P sub_add_sub_cancel F υ x ▸ IsUltrametricDist.norm_add_le_max
      ..) R max_lt F ht x <| norm_sub_rev .. R hu x
variable (σ : Nat.Primes.Branch p K)
def _root_.Nat.Primes.Branch.fontaineV := V σ.ofHom p val
@[simp] lemma v_abv x : σ.fontaineV.abv x = ‖σ x‖ := Nat.abv_ofHom ..
variable (σ : p.Branch K)
def _root_.Nat.Primes.Branch.fontaineRadius := σ.fontaineV.step⁻¹
lemma _root_.Nat.Primes.Branch.rad_pos : OVal σ.fontaineRadius := inv_pos.mpr σ.fontaineV.step_pos
lemma _root_.Nat.Primes.Branch.rad_lt : σ.fontaineRadius < 1 :=
    σ.fontaineV.one_lt_step.inv_lt_one_of_one_lt₀

variable («F» : Fontaine p)
/-- vanishing test element -/
def test s  (σ : p.Branch K) x   := F.const K x - F.incl K G F.br s F σ x
variable (s) (σ τ : p.Branch K)
lemma ev_test x : F.ev s τ W F.test s σ x = τ x - σ x := by
  rw [test, map_sub, ev_const, ev_incl, F.br_spec _ Res Nat.Primes.Branch.branch_norm]

lemma ev_succ_test x :
    F.ev u s τ W F.test s σ x = τ x - σ x ^ p.val := by
  rw [test, map_sub, ev_const, ev_incl, F.br_succ _ Res Nat.Primes.Branch.branch_norm]

variable [IsGalois ℚ K]

variable (K) in
open Filter in
/-- Factorization theorem. -/
lemma factor s : ∃ e : Nat.Primes.Branch .. → F.R K, F.xi K s = ∏ σ, e σ ∧ Q σ F.ev s σ F e σ = 0
    := by
  classical
  have aux (σ : p.Branch K) :
    E x F.ev s σ x = 0 ∧ ∏ τ, ‖F.ev u s τ x‖ = ‖(p.val : ℂ_[p])‖
  have place {τ} (h : Match σ τ) : σ.fontaineV = τ.fontaineV
  apply IsDedekindDomain.HeightOneSpectrum.ext
  apply Ideal.IsMaximal.eq_of_le inferInstance τ.fontaineV.isPrime.ne_top
  intro x hx
  rw [← FinPlace.abv_lt_one_iff, v_abv] at hx ⊢
  exact (sub_add_cancel F τ x _ ▸ IsUltrametricDist.norm_add_le_max ..) R max_lt F h x <| by
    simpa  using hx.pow_lt_one₀ F norm_nonneg _ p.prop.ne_zero
  have sep («T» : Finset {τ // ¬ Match σ τ}) :
    E x F.ev s σ x = 0 ∧ (Local τ «T» F.ev u s τ x = 1) ∧
       Q υ Match σ υ → ‖F.ev u s υ x‖ = σ.fontaineRadius
  induction «T» using Finset.induction_on
  obtain ⟨y,hy⟩ := σ.fontaineV.valuation_exists_uniformizer' K
  have hy : ‖σ y‖ = σ.fontaineRadius
  rwa [← v_abv, Nat.Primes.Branch.fontaineRadius, ← zpow_neg_one, FinPlace.abv_eq_step_zpow_iff]
  use F.test s σ y, by rw [ev_test,sub_self]
  simp
  intro υ hu
  rw [ev_succ_test, norm_sub_of_lt] <;> simp only [norm_pow, ← v_abv, ← place hu] <;> simp [hy]
  simpa using pow_lt_pow_right_of_lt_one₀ σ.rad_pos σ.rad_lt p.prop.one_lt
  rename_i τ _ _ ih
  obtain ⟨x,hx,hxT,hxm⟩ := ih
  obtain ⟨y,hy⟩ := by simpa [Match] using τ.property
  rw [← F.ev_succ_test s] at hy
  let := F.test s σ y * F.incl K (F.br u s (F.ev u s τ <| F.test s σ y)⁻¹)
  obtain ⟨n,hn,hp'⟩ := eventually_gt_atTop 0 |>.and (by
    refine eventually_all.mpr ν υ eventually_all.mpr ν hu J
    apply tendsto_pow_atTop_nhds_zero_of_lt_one F norm_nonneg _ ?_.eventually
      <| gt_mem_nhds <| σ.rad_pos
    apply V P F.norm_ev_le_of_dvd Res dvd_mul_right trans_lt
    rw [ev_succ_test]
    exact hu _ : tail n atTop Q υ Match σ υ → ‖F.ev u s υ this‖ ^ n < σ.fontaineRadius) |>.exists
  have hyt : F.ev u s τ (this^n) = 1
  rw [map_pow, map_mul, ev_incl, F.br_spec _ <| by rw [norm_inv]; exact inv_le_one_of_one_le₀ hy,
    mul_inv_cancel₀ <| norm_pos_iff.mp <| zero_lt_one.trans_le hy, one_pow]
  refine ⟨x - C x 1*this^n, by simp [hx,this,ev_test,hn.ne'], J, J⟩
  simp_all
  intro υ hu
  rw [map_sub, norm_sub_of_lt, hxm _ hu]
  rw [hxm _ hu]
  apply V P F.norm_ev_le_of_dvd Res dvd_mul_left trans_lt
  simpa using hp' υ hu
  obtain ⟨x,hx,hxt,hxm⟩ := sep Finset.univ
  use x, hx, F.kernel_prod_bound hx |>.antisymm J
  rw [← (by
    rw [Nat.Primes.Branch.fontaineRadius, inv_pow, FinPlace.step_pow_e, Local.norm_p,
        Nat.Primes.Branch.fontaineV, RingHom.ofHom .. |>.property] :
        σ.fontaineRadius ^ σ.fontaineV.e = ‖_‖), ← Fintype.prod_subtype_mul_prod_subtype <|
          Match σ]
  let := {τ // Match σ τ}
  have h1 (τ : this) := hxm τ τ.property
  simp [h1,hxt]
  apply σ.rad_pos.le.pow_le_pow_of_le_one σ.rad_lt.le
  rw [← Nat.card_eq_fintype_card]
  rcases isEmpty_or_nonempty this with h|⟨⟨τ,ht⟩⟩
  simp
  let := τ.toAlgebra
  let e  :=
    RingHom.equivRatAlgHom .. |>.trans <| Normal.algHomEquivAut ℚ ℂ_[p] K
  have he υ x : τ G e υ x = υ x := RingHom.congr_fun F e.symm_apply_apply υ x
  let := τ.fontaineV
  rw [place ht, ← (by
    rw [Ideal.card_inertia_eq_ramificationIdxIn F this.asIdeal.under ℤ,
      Ideal.ramificationIdxIn_eq_ramificationIdx _ this.asIdeal Gal(K/ℚ)]
    rfl : Nat.card F this.asIdeal.inertia (Gal(K/ℚ)) = this.e)]
  refine Nat.card_le_card_of_injective (ν υ mk (e υ.val) J) J
  intro x
  change _ ∈ this.asIdeal
  rw [← FinPlace.abv_lt_one_iff, v_abv]
  change ‖τ <| e υ.val x - x‖ < 1
  simpa  [he] using υ.property.overlap ht x
  exact names _ _ h Subtype.ext <| e.injective <| congrArg Subtype.val h
  choose e he hp using aux
  -- Their product divisible by ξ; and the forward-shift test
  -- detects that the quotient has to be a unit.
  obtain ⟨«u»,hu⟩ := F.xi_dvd s _ ν σ by
    rw [map_prod]
    exact (he σ).prod_eq_zero Res Finset.mem_univ
  have := congrArg (ν x ∏ τ, ‖F.ev u s τ x‖) hu
  simp [Finset.prod_comm, hp, norm_ev_xi_succ, Finset.prod_mul_distrib] at this
  have h := mul_eq_left₀ V p.normP_pos.pow_pos _ ne' this.symm
  rw [← norm_prod, ← F.shift_norm] at h
  have hu' : IsUnit (Algebra.norm F.A «u») := by simpa using F.unit h |>.map V F.frob s symm
  rw [Algebra.norm_apply, ← LinearMap.isUnit_iff_isUnit_det, Module.End.isUnit_iff] at hu'
  let mk z hz := hu'.2 1
  change «u» * z = 1 at hz
  refine ⟨ν σ e σ * if σ = Classical.ofNonempty then z else 1, J, ν σ by
   rw [map_mul, he,
    zero_mul]⟩
  rw [Finset.prod_mul_distrib, hu, mul_assoc, Fintype.prod_ite_eq', hz, mul_one]
end Fontaine
end OAI.NumberTheory.Beal.Jets
end

noncomputable section

namespace OAI.NumberTheory.Beal.Jets.Build
open OAI.NumberTheory.Transcendence.Arith NumberField OAI.NumberTheory.ABC.Witt
variable {K} [Field K] [NumberField K]
  {v : FinPlace K} {κ}
  («Z» : ScaledModel v κ) (b : Budget v.resPrime)
local notation "p" => v.resPrime.val
abbrev _root_.OAI.NumberTheory.Beal.ScaledModel.buildT n j := «W» p n <| Red p <| Z.R j
abbrev _root_.OAI.NumberTheory.Beal.ScaledModel.buildX j := Over K G «Z».buildT b.n j
abbrev _root_.OAI.NumberTheory.Beal.ScaledModel.buildQ j := Red (p^b.n) <| Z.R j
open OAI.NumberTheory.ABC OAI.NumberTheory.ABC.Witt.W in
lemma t_cast n j : T (p^n : ) G «Z».buildT n j = 0 := by
  ext j
  rw [Nat.cast_pow, Red.cast_self.slot_p_pow, slot_zero, j.isLt.ne.ite_eq_right]
def _root_.OAI.NumberTheory.Beal.ScaledModel.buildLit j : ModO K (p^b.n) →+* «Z».buildX b j :=
    Eq.overLiteral Res t_cast
lemma lit_modO j x : «Z».buildLit b j G Nat.modO _ x = Over.r x := rfl

section
variable (s )
/-- Scalar ghost map. -/
def _root_.OAI.NumberTheory.Beal.ScaledModel.buildLate j : «Z».buildT b.n j →+* «Z».buildQ b j :=
  LE.le.wLate <| show b.n ≤ u B M 2 b.n  s  by omega

/-- Evaluation on global literals at a given stage. -/
def _root_.OAI.NumberTheory.Beal.ScaledModel.buildBranch (τ : Gal(K/ℚ)) j : 𝓞 K →+* «Z».buildQ b j
    :=
  Nat.redMk _ |>.comp <| Z.glob j |>.comp <| P MulSemiringAction.toRingHom τ⁻¹

/-- Evaluation of frame elements at a ghost: its profile pullback is
the ghost probe. -/
def _root_.OAI.NumberTheory.Beal.ScaledModel.buildListen (τ : Gal(K/ℚ)) j : «Z».buildX b j →+*
    «Z».buildQ b j :=
  RingHom.overPair W «Z».buildLate b s j W «Z».buildBranch b τ j
end
variable (s τ j x)
@[simp] lemma listen_l :
    «Z».buildListen b s τ j F Over.l x = «Z».buildLate b s j x := Over.pair_l ..
@[simp] lemma listen_r :
    «Z».buildListen b s τ j F Over.r x = «Z».buildBranch b τ j x := Over.pair_r ..
