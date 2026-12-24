import OAI.M275
import OAI.M276
import OAI.NumberTheory.Beal.Calibration.Fee
import OAI.NumberTheory.Beal.Calibration.LatticeApproximation
import OAI.NumberTheory.Beal.WindowPrice.Recession
-- From OAI/NumberTheory/Beal/Calibration/MoveCosts.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/Calibration/TreeSelect.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Calibration
section
open Matrix NumberField Real Module Filter Spectral Topology ComplexOrder ComplexConjugate
variable {K : Type} [Field K] [NumberField K] {m }
namespace GS
/-!
## Orthogonalization with a given order of rows
-/
section
variable {i j : Type*} [Fintype i] [Fintype j]
variable (A : Matrix i j ℂ)

/-- Row Gram matrix. -/
def _root_.Matrix.gSGram := A * Aᴴ

/-- Log covolume (over ℂ). -/
def _root_.Matrix.gSVol [DecidableEq i] (A : Matrix i j ℂ)  := log ‖ A.gSGram.det‖ / 2

lemma gram_mul {«k» } (L : Matrix «k» i ℂ) (A : Matrix i j ℂ) :
    Matrix.gSGram M L A = L * A.gSGram * Lᴴ := by simp [Matrix.gSGram, Matrix.mul_assoc]

lemma _root_.Eq.vol_zero [DecidableEq i] {A : Matrix i ..} : A.det = 1 → A.gSVol = 0 := by
  intro h
  simp [Matrix.gSVol, Matrix.gSGram, h]

/-- Eliminate below the diagonal, using rows in order of increasing rank. -/
structure Orth (r : i ↪ ℕ) (A : Matrix i j ℂ) where
  pos : A.gSGram.PosDef
  L : Matrix i i ℂ
  diag x : L x x = 1
  tri {x y} : r x < r y → L x y = 0
  off {x y} : x ≠ y → Matrix.gSGram M L A x y = 0

lemma orth_exists {r } {A : Matrix i j ℂ} : A.gSGram.PosDef → Nonempty G Orth r A := by
  intro ha
  let := LinearOrder.lift' r r.injective
  let : LocallyFiniteOrderBot i := ⟨({y | y < ·}), ({y | y ≤ ·}), by simp, by simp⟩
  refine ⟨ha, LDL.lowerInv ha, J, (LDL.isLowerTriangular_lowerInv ha ·), J⟩
  intro x
  let «S» := A.gSGramᵀ
  let := S.toNormedAddCommGroup ha.transpose
  let := S.toInnerProductSpace ha.transpose.posSemidef
  have := InnerProductSpace.gramSchmidt_def'' ℂ G Pi.basisFun ℂ i x x
  rw [Pi.add_apply, Finset.sum_apply, Finset.sum_eq_zero] at this
  simpa [LDL.lowerInv] using this.symm
  intro y hy
  exact mul_eq_zero_of_right _
    <| LDL.isLowerTriangular_lowerInv ha <| by simp_all
  intro x y this
  simp [gram_mul, ← LDL.diag_eq_lowerInv_conj, LDL.diag, this]
namespace Orth
variable {r} {A : Matrix i j ℂ} (O : Orth r A)

/-- Log lengths after elimination. -/
def len x   := log ‖Matrix.gSGram M O.L A x x‖ / 2

lemma det [DecidableEq i] : O.L.det = 1 := by
  let := LinearOrder.lift' r r.injective
  rw [det_of_isLowerTriangular _ k k O.tri]
  simp [O.diag]

lemma nz x : OVal ‖Matrix.gSGram M O.L A x x‖ := by
  classical
  rw [gram_mul]
  exact norm_pos_iff.mpr
    (O.pos.mul_mul_conjTranspose_same <| vecMul_injective_of_isUnit <| by
     simp
      [isUnit_iff_isUnit_det, O.det]).diag_pos.ne'

lemma total [DecidableEq i] : S x O.len x = A.gSVol := by
  simp_rw [len]
  rw [← Finset.sum_div, Matrix.gSVol, ← (by simp [gram_mul,
      O.det] : V Matrix.gSGram M O.L A det = A.gSGram.det)]
  let := LinearOrder.lift' r r.injective
  rw [det_of_isLowerTriangular F Matrix.gSGram _ names _ _ h O.off <| ne_of_lt h, norm_prod,
    log_prod μ x _ O.nz x]

/-- Sum of lengths over an initial segment. -/
lemma initial {«k» } [Fintype «k»] [DecidableEq «k»] (f : «k» → i) : f.Injective →
    (Q x Q y y ∉ Set.range f → r F f x < r y) → S x O.len F f x = Matrix.gSVol G A.submatrix f id :=
  by
  intro hf h
  have : O.L.submatrix f f * A.submatrix f id = (O.L * A).submatrix f id
  ext x z
  rw [submatrix_apply, Matrix.mul_apply, Matrix.mul_apply]
  refine P hf.sum_of_injective _ J k rfl
  intro y hy
  rw [O.tri <| h x y hy, zero_mul]
  let «W» : Orth ⟨_, r.injective.comp hf⟩ <| A.submatrix f id
  use O.pos.submatrix hf, O.L.submatrix f f, k O.diag _, O.tri
  exact ν hxy this ▸ O.off F hf.ne hxy
  simp [← W.total, len, «W», this]
  rfl
end Orth
end
/-!
## Lift lengths on the X alphabet to the full alphabet

The matrix has blocks `[A cA; 0 I]` where `c=0` in pure and negative moves
and `c=1` in the mixed move. We can process the X rows first even if
depths are negative (in that case `c=0`); the Z rows simply need projection
off the X row space. So given an orthogonalization for A, we build a
certificate (`exists_lift`) by block formulas. There is a toll, negligible
as the Z column log-scale w goes to −∞ and zero if `c=0`.
-/
section
variable {r } {A : Matrix m.calibrationCoord F Nat.calibrationCoord m ℂ}
variable («w» c)

/-- Log-length increment from replicating a row on Z columns with factor c. -/
def _root_.Real.gSToll  := log (1 + c ^ 2 * exp M 2 «w») / 2
@[simp] lemma toll_zero : Real.gSToll «w» 0 = 0 := by simp [Real.gSToll]
def _root_.Real.gSCorr  := -M c F exp M 2 «w» / (1 + c ^ 2 * exp M 2 «w»)

variable (O : Orth r A)
def _root_.Real.liftedL : Matrix m.calibrationLetter m.calibrationLetter ℂ := .fromBlocks O.L 0
    (Real.gSCorr «w» c • A⁻¹) 1
def _root_.Real.lengths : m.calibrationLetter → ℝ := Sum.elim (O.len · + «w».gSToll c) k «w» -
    «w».gSToll c
section
variable (ha : A.det = 1)
include ha

end
def _root_.Function.Embedding.liftedRank (r : m.calibrationCoord ↪ ℕ) : m.calibrationLetter → ℕ :=
    Sum.elim r k Finset.univ.sup r + 1

lemma _root_.Real.exists_lift (a : Act K m) «w» c h r
    («M» : (K →+* ℂ) → Matrix ..) («P» : _ → ℝ)
    (hmat : Q σ a.mat.map (σ ·) =
      fromBlocks F «M» σ (c • «M» σ) 0 1)
    (hdet : Q σ V «M» σ det = 1) (hh : a.h = Sum.elim h k 0) (hc : c ≠ 0 → Q j Z h j)
    (hr : Q i Q j r j < r i → h i ≤ h j) (hpred : ∀ σ (O : Orth r <| «M» σ),S i h i * O.len i = «P»
        σ)
      :
    ∃ «V» : a.Vol «w», V.pred = S σ «P» σ + Module.finrank ℚ K * (S i h i) * «w».gSToll c := by
  let O σ : Orth r <| «M» σ :=
    (orth_exists <| by
        simpa [Matrix.gSGram] using PosDef.one.mul_mul_conjTranspose_same <|
        vecMul_injective_of_isUnit <| (isUnit_iff_isUnit_det _).mpr <| (hdet σ).symm ▸
        isUnit_one).some
  let : a.Vol «w» := {
    len σ := «w».lengths c F O σ
    lo σ := «w».liftedL c F O σ
    rank := r.liftedRank
    diag σ i := by cases i <;> simp [Real.liftedL, O σ |>.diag]
    tri σ i j hne := by
      rw [hh]
      rcases i with i | i <;> rcases j with j | j <;>
        simp [Real.liftedL, Function.Embedding.liftedRank, Matrix.one_apply] at hne ⊢
      have := (O σ).tri (x := i) (y := j)
      grind
      use Finset.le_sup  <| Finset.mem_univ j, hc J j
      intro hz
      simp [Real.gSCorr, hz] at hne
      assumption
    norm_sq σ i := by
      rw [hmat]
      apply le_of_eq
      have ha := hdet σ
      have htoll : exp M 2 F «w».gSToll c = 1 + c ^ 2 * exp M 2 «w»
      rw [Real.gSToll, mul_div_cancel₀ _ <| by norm_num, exp_log]
      positivity
      simp only [Real.liftedL, fromBlocks_multiply, nonsing_inv_mul _ <| ha.symm ▸ isUnit_one,
        Matrix.smul_mul, Matrix.mul_smul, Matrix.zero_mul, Matrix.mul_zero, Matrix.one_mul,
            add_zero, mul_smul]
      rw [Fintype.sum_sum_type]
      cases i
      simp [Real.logScale, Real.lengths, mul_pow, -Fintype.sum_sum_type]
      rw [← Finset.sum_mul, ← Finset.mul_sum, mul_add, exp_add, Orth.len, mul_div_cancel₀ _
          (by norm_num), exp_log ((O σ).nz _), htoll]
      rename_i i
      generalize (O σ).L * «M» σ = A
      rw [(by simp [Matrix.gSGram, Matrix.mul_apply, Complex.mul_conj,
          Complex.normSq_eq_norm_sq] : Matrix.gSGram .. = Complex.ofReal S y ‖ A i y‖ ^ 2),
          Complex.norm_real, Real.norm_of_nonneg <| by positivity]
      ring
      rw [← mul_smul, show M c F «w».gSCorr c • (1 : Matrix m.calibrationCoord m.calibrationCoord
          ℂ) + 1 = u M c F «w».gSCorr c • 1 by simp [add_smul]]
      simp [Real.logScale, Real.lengths, Matrix.one_apply, -Complex.ofReal_add, apply_ite]
      rw [mul_sub, exp_sub, htoll, Real.gSCorr]
      field_simp
      ring
    total σ := by
      simp [Real.logScale, Real.lengths, Finset.sum_add_distrib, (O σ).total, (hdet σ).vol_zero] }
  use this
  rw [Act.Vol.pred, Fintype.sum_sum_type, hh]
  simp [Finset.mul_sum, -Fintype.sum_sum_type]
  rw [Finset.sum_comm]
  simp only [this, Real.lengths, Sum.elim_inl, mul_add, Finset.sum_add_distrib, hpred, ←
      Finset.sum_mul]
  rw [Finset.sum_const, Finset.card_univ, Embeddings.card, nsmul_eq_mul,  Finset.mul_sum]

/-- A rank function with the first block up front. -/
def front : m.calibrationCoord ↪ ℕ :=
  X Equiv.sumCongr F Fintype.equivFin _ F Equiv.refl _ trans finSumFinEquiv |>.toEmbedding.trans
    Fin.valEmbedding
variable (i : m.XCoord)

lemma front_lt j : front F .inl i < front (m := m) F .inr j :=
  lt_of_lt_of_le X Fintype.equivFin _ i isLt Res Nat.le_add_right

/-- With second block up front. -/
def back : m.calibrationCoord ↪ ℕ :=
  Equiv.sumComm .. |>.trans F X Equiv.sumCongr F Equiv.refl _ F Fintype.equivFin _ trans
      finSumFinEquiv |>.toEmbedding.trans Fin.valEmbedding

def _root_.RingHom.gSEmb (σ : K →+* ℂ)  := σ.comp <| algebraMap F 𝓞 K K

end
/-!
## Volumes via graph metric

Cipher rows `C = [I, -L]` and `Y = [0, I]`. The residual `proj` of Y after
eliminating C has Gram matrix inverse to the graph metric Xi. This gives
volume formulas for appending a flag row to C.
-/
section
variable (s : Input K) (σ)
def _root_.OAI.NumberTheory.Beal.Spectral.Input.linear : Matrix s.m.XCoord F Fin 2 ℂ := s.L.map <|
    RingHom.gSEmb σ
def _root_.OAI.NumberTheory.Beal.Spectral.Input.localJ  := log ‖ V s.Xi σ det‖ / 2

lemma sum_localJ : S σ s.localJ σ = Module.finrank ℚ K * s.j := by
  rw [← Fintype.card_mul_expect, Embeddings.card]; rfl

lemma _root_.OAI.NumberTheory.Beal.Spectral.Input.xi_pos : s.Xi σ |>.PosDef :=
  .add_posSemidef .one <| posSemidef_conjTranspose_mul_self _
def _root_.OAI.NumberTheory.Beal.Spectral.Input.xi_ne := s.xi_pos σ |>.det_pos.ne'
def «C» : Matrix s.m.XCoord s.m.calibrationCoord ℂ := fromCols 1 <| -s.linear σ
def _root_.OAI.NumberTheory.Beal.Spectral.Input.gSY : Matrix F Fin 2 s.m.calibrationCoord ℂ :=
    fromCols 0 1
def _root_.OAI.NumberTheory.Beal.Spectral.Input.gSH  := (s.Xi σ)⁻¹ * (Input.linear s σ)ᴴ

/-- Orthogonal residual of Y after eliminating C. -/
def _root_.OAI.NumberTheory.Beal.Spectral.Input.gSProj  := s.gSY + s.gSH σ * «C» s σ

lemma det_gram_C : V Matrix.gSGram G «C» s σ det = V s.Xi σ det := by
  simp [«C», Matrix.gSGram, conjTranspose_fromCols_eq_fromRows_conjTranspose, fromCols_mul_fromRows]
  exact det_one_add_mul_comm ..
lemma vol_C : Matrix.gSVol G «C» s σ = s.localJ σ := by rw [Matrix.gSVol, det_gram_C]; rfl

lemma rows_cipher : s.calibrationCipher.map σ.gSEmb = fromRows G «C» s σ s.gSY := by
  ext (i | i) (j | j) <;> simp [Input.calibrationCipher, «C», Input.gSY, Input.linear,
      Matrix.one_apply]

lemma proj_eq : Input.gSProj s σ = fromCols G Input.gSH s σ (s.Xi σ)⁻¹ := by
  rw [← (by
    rw [Input.gSH, Matrix.mul_assoc, sub_eq_iff_eq_add, ← mul_one_add,
      ]
    erw [nonsing_inv_mul _ <| isUnit_iff_ne_zero.mpr <| Input.xi_ne s σ] : 1 - Input.gSH s σ *
        Input.linear s σ =
        (s.Xi σ)⁻¹)]
  ext i (j | j) <;> simp [Input.gSProj, Input.gSY, «C», sub_eq_add_neg]

lemma gram_proj : Matrix.gSGram G Input.gSProj s σ = (s.Xi σ)⁻¹ := by
  rw [Matrix.gSGram]
  nth_rw 2 [Input.gSProj]
  rw [conjTranspose_add, conjTranspose_mul, Matrix.mul_add, ← Matrix.mul_assoc ..,
    Matrix.mul_assoc]
  simp [proj_eq, «C», Input.gSH, Matrix.mul_assoc, Input.gSY,
      conjTranspose_fromCols_eq_fromRows_conjTranspose, fromCols_mul_fromRows]
lemma vol_proj : Matrix.gSVol F s.gSProj σ = -s.localJ σ := by simp [Matrix.gSVol, gram_proj,
    Input.localJ, neg_div]

end
/-!
## Costs for pure and mixed moves

Use `Orth.initial` on the relevant prefixes of A: cipher rows
(`head_len`) and cipher-plus-flag rows (`seg_len`).
-/
section
variable (s : Input K)

lemma _root_.OAI.NumberTheory.Beal.Spectral.Input.head_len σ {A }
    (O: Orth front A) : A.submatrix Sum.inl id = «C» s σ → S i O.len F .inl i = s.localJ σ := by
  intro h
  rw [O.initial Sum.inl Sum.inl_injective, h, vol_C]
  rintro i (j | j) hj
  tauto
  exact front_lt ..

variable (v σ)
def _root_.OAI.NumberTheory.Beal.Spectral.Input.basisA  := V s.cipherFlag v map F RingHom.gSEmb σ
lemma _root_.OAI.NumberTheory.Beal.Spectral.Input.basisA_det : X s.basisA v σ det = 1 := by erw [←
    RingHom.map_det, cipherFlag_det, map_one]

def seg : m.XCoord ⊕ Unit → Nat.calibrationCoord m := Sum.map id k 0

theorem seg_injective : Function.Injective <| @seg m :=
  Function.injective_id.sumMap <| Function.injective_of_subsingleton _
def _root_.OAI.NumberTheory.Beal.Spectral.Input.gS_α : Fin 2 → ℂ := ν i s.flag v |>.α i
def _root_.OAI.NumberTheory.Beal.Spectral.Input.flg : Matrix Unit F Fin 2 ℂ := .of k s.gS_α v

variable (U t)

/-- Archimedean cost of the mixed move for sufficiently large width steps. -/
lemma _root_.OAI.NumberTheory.Beal.Spectral.Input.eventually_mix ε : Z t - V s.flag v «w» / 2 → t +
    V s.flag v «w» / 2 ≤ U → OVal ε → ∀ᶠ D :
    ℕ in atTop, ∃ «V» : s.actMix U t v |>.Vol <| -2 * log D,
      V.pred ≤ C U t * finrank ℚ K * s.j + finrank ℚ K * V s.flag v «w» * s.S v + ε := by
  intro ht hu he
  filter_upwards [(by
    simpa [Real.gSToll] using ((tendsto_exp_atBot.comp <|
        (V tendsto_log_atTop.comp tendsto_natCast_atTop_atTop const_mul_atTop_of_neg <| show
        -2 < 0 by
        norm_num).const_mul_atBot <| by norm_num).const_add 1 |>.log <| by simp).div_const 2 :
            Tendsto (fun D : ℕ => Real.gSToll (-2 * log D) 1) atTop <| 𝓝 0).const_mul
      (finrank ℚ K * (S i s.flagH U t v i)) |>.eventually
        <| ge_mem_nhds  <| by simpa ] with D hD
  let «w» := -2 * log D
  refine Exists.imp (μ _ h Eq.trans_le h <| add_le_add le_rfl hD) J
  let := s.flag v
  rw [mul_assoc _, mul_comm _ this.w, mul_assoc _, ← (by
    rw [← Fintype.card_mul_expect, Embeddings.card]; rfl : S σ this.fee F s.Xi σ = finrank ..
      * s.S v),
    ← sum_localJ, Finset.mul_sum, Finset.mul_sum ,
    ← Finset.sum_add_distrib]
  apply «w».exists_lift _ 1 _ front _ _ _ F s.basisA_det v rfl _ _ _
  intro σ
  ext (i | i) (j | j) <;> simp [Input.actMix, Input.basisA, Matrix.one_apply] <;> rfl
  exact μ _ i s.mix_h_mem v ht hu F .inl i |>.1
  have hn := this.w_nonneg
  rintro (i|i) (j|j) hij
  rfl
  exact front_lt ..|>.not_gt hij |>.elim
  fin_cases i <;> simp [Input.flagH] <;> linarith
  have := Nat.lt_of_add_lt_add_left hij
  fin_cases i <;> fin_cases j <;> simp_all [Input.flagH]
  linarith
  intro σ O
  have head : X s.basisA v σ submatrix Sum.inl id = «C» s σ
  ext i (j | j) <;> simp [Input.basisA, Input.cipherFlag, «C», Input.linear, Matrix.one_apply]
  have det : (Matrix.gSGram <| Input.basisA s v σ |>.submatrix seg id).det =
      V s.Xi σ det * s.gS_α v ᵥ* (s.Xi σ)⁻¹ ⬝ᵥ s.gS_α v
  rw [(by
    ext (i | _) j
    exact G congrFun head i j
    obtain j | j := j <;>
      simp [Input.basisA, Input.cipherFlag, seg, Input.gSY, Input.flg, Input.gS_α] : X s.basisA v σ
          submatrix seg id = fromRows G «C» s σ (s.flg v * s.gSY))]
  let L : Matrix (Nat.XCoord s.m ⊕ Unit) (Nat.XCoord s.m ⊕ Unit) ℂ := fromBlocks 1 0 M F s.flg v G
        Input.gSH s σ 1
  have e := congrArg Matrix.det <| gram_mul L <| fromRows G «C» s σ (s.flg v * s.gSY)
  simp [L, fromBlocks_mul_fromRows, Matrix.mul_assoc, ← Matrix.mul_add] at e
  rw [add_comm, ← Input.gSProj] at e
  rw [← e, Matrix.gSGram,
          conjTranspose_fromRows_eq_fromCols_conjTranspose,
      fromRows_mul_fromCols, show F s.flg v * Input.gSProj s σ * («C» s σ)ᴴ = 0 by
        simp [Matrix.mul_assoc, proj_eq, «C», conjTranspose_fromCols_eq_fromRows_conjTranspose,
            fromCols_mul_fromRows, Input.gSH],
      det_fromBlocks_zero₂₁, ← Matrix.gSGram, det_gram_C, ← Matrix.gSGram, gram_mul, gram_proj,
          det_unique (n := Unit)]
  simp [Input.flg, Input.gS_α, Matrix.mul_apply, vecMul, dotProduct]
  have hlen := O.initial seg seg_injective μ i j by
    intro h
    obtain j | j := j
    tauto
    obtain i | i := i
    exact front_lt ..
    fin_cases j
    exact h ⟨.inr (), rfl⟩ |>.elim
    tauto
  rw [Fintype.sum_sum_type, Fintype.sum_unique fun i : Unit => _, Matrix.gSVol, det] at hlen
  have nz := O.pos.submatrix seg_injective |>.det_pos.ne'
  erw [det, mul_ne_zero_iff] at nz
  rw [norm_mul, log_mul F norm_ne_zero_iff.mpr nz.1 <| norm_ne_zero_iff.mpr nz.2] at hlen
  have hh := s.head_len σ O head
  have h := O.total
  rw [Eq.vol_zero Res Input.basisA_det, Fintype.sum_sum_type, Fin.sum_univ_two] at h
  rw [Fintype.sum_sum_type, Fin.sum_univ_two]
  simp [Input.flagH, ← Finset.mul_sum, -Fintype.sum_sum_type]
  dsimp [seg] at hlen
  unfold Input.gS_α at hlen
  grind [Input.localJ, Flag.fee]
end

/-!
## Negative move

Use the two padded rows to facilitate a unimodular completion. The
initial segment (`sent`) is now the pair `n Y + [B I] C`.
Choose B by archimedean lattice rounding so that this pair approximates
n times the projected rows (`approx_sent`); the identity block is
acceptable because the two padded rows have coefficient zero in the
projection matrix H.
-/
variable (s : Input K)
def _root_.OAI.NumberTheory.Beal.Spectral.Input.shearCol (n : ℕ) : Matrix s.m.XCoord F Fin 2 F 𝓞 K
    := fromRows 0 <| T C n 1 F 𝓞 K • 1
variable (n «B»)

def _root_.OAI.NumberTheory.Beal.Spectral.Input.backward : Matrix s.m.calibrationCoord
    s.m.calibrationCoord F 𝓞 K :=
  fromBlocks 1 F s.shearCol n G fromCols «B» 1 (T n F 𝓞 K • 1) * s.calibrationCipher

lemma backward_det : X s.backward n «B» det = 1 := by
  simp [Input.backward, Input.shearCol, fromCols_mul_fromRows, sub_smul, Input.cipher_det]

def _root_.OAI.NumberTheory.Beal.Spectral.Input.negativeMove (hn : OVal n) : Trans s := ⟨n,
    hn,
    «B».fromCols 1,
    s.backward n «B»,
    by rw [isUnit_iff_isUnit_det, backward_det]; simp,
    ν i by
        funext
        simp [Input.backward, Matrix.mul_apply,  add_comm, Matrix.one_apply]⟩
variable (σ)

/-- Last two rows. -/
def _root_.OAI.NumberTheory.Beal.Spectral.Input.gSSent  := V X s.backward n «B» map F RingHom.gSEmb
    σ submatrix Sum.inr id

lemma sent_pos : V Matrix.gSGram W s.gSSent n «B» σ PosDef := by
  rw [Input.gSSent]
  have h : IsUnit (X s.backward n «B» map σ.gSEmb)
  erw [isUnit_iff_isUnit_det, ← RingHom.map_det, backward_det, map_one]
  simp
  simpa using! (PosDef.one.mul_mul_conjTranspose_same <| vecMul_injective_of_isUnit h).submatrix
      Sum.inr_injective

variable {i j } [Fintype i] [Fintype j] [DecidableEq i] {A : Matrix i j ℂ}

lemma continuousAt_vol : A.gSGram.det ≠ 0 → ContinuousAt Matrix.gSVol A := ν h
    continuous_id.matrix_mul continuous_id.matrix_conjTranspose |>.matrix_det.norm.continuousAt.log
    F norm_ne_zero_iff.mpr h |>.div_const _

end GS
end
open Spectral WindowPrice NumberField Filter BigOperators
section
variable {K} [Field K] [NumberField K]

/-- Marker-attachment inequality. Here the unmarked+reserve test and the marked test
both keep any *old* markers; only today's markers are toggled. -/
def Taper s
    (cost : ∀ {«X» } [Finite «X»] [Nonempty «X»] {e : Cone.Env «X»}, Test K e → ℝ)  :=
  E m m ≠ 0 ∧
  tail g atTop ∀ D : ℕ, D ≠ 0 → m ∣ D →
    ∀ {q A } [Fintype A] [Nonempty A] («S» : State s q A)
      {ε U t }, ε ≤ 1 → S.Regular g ε → (E n T D F 𝓞 K ∣ S.P.stage.δ ^ n) →
      Z t → t ≤ U → U ≤ g.r 12000 →
      let a := s.actPure U t
      let := g.r 500000
      cost (S.oldMarks + S.taps a + S.reserve a (D^2) this) / S.denom
        - S.resCost a (D^2) this
        + 2 * Module.finrank ℚ K * s.band.len * (S.top - 𝔼 x, S.d x - t)
        - g.r (-10000)
      ≤ cost B S.marks F S.taps a / S.denom
end

variable {K} [Field K] [NumberField K] [IsGalois ℚ K] [Profiles] [JetAPI K]
  (O : WindowPrice.System K)
namespace Taper
variable {s : Input K} {q A} [Fintype A] [Nonempty A]
    («S» : State s q A) {v y U t H}

end Taper
open Taper

set_option maxHeartbeats 400000 in
open ProbeCalculus Cone OAI.NumberTheory.Beal.Calibration.Taper Filter
    OAI.NumberTheory.Transcendence.Arith in
theorem taper s : Taper s O.C.cost := by
  obtain ⟨v, y, hv⟩ := (by
    let mk y hy := Function.ne_iff.mp s.x_ne_zero
    let mk b hb:= (V eventually_cofinite.mp w V Place.eventually_iff_fin.mp w Not.eventually_one
        Int.cast_ne_zero.mpr F discr_ne_zero K and Place.eventually_iff_fin.mp (Not.eventually_one
        (x:= T F s.x y K) <| by simp_all) image ν v T v.resPrime.val ℝ).bddAbove
    obtain ⟨N,hN⟩ := exists_nat_gt <| max b _
    let receipt p hp hp' := N.exists_infinite_primes
    let := Fact.mk hp'
    let mk v hv := T Classical.ofNonempty G PPlace K p
    have h := hN.trans_le <| show T N ℝ ≤ v.resPrime.val by simp_all
    rw [max_lt_iff, max_lt_iff] at h
    have  :=
      of_not_not (h.1.not_ge <| hb ⟨v,·,rfl⟩)
    use v,y,this.1,s.band.pos.div_le_iff₀.mp h.2.1.le,V Real.le_log_iff_exp_le G lt_trans F
        Real.exp_pos _ h.2.2 mpr h.2.2.le,this.2 : ∃ v y, Aux ..)
  use v.resPrime.val, v.resPrime.property.ne_zero
  filter_upwards [s.eventually_old_fee, Rate.small v.place.weight_pos,
    Rate.big_n <| Module.finrank ℚ K, Rate.big_r s.band.len]
    with g hold hw he hlen D hD hp q A _ _ «S» ε U t hε hr hδ ht htU hU
  intro a H
  let N := D^2
  let := NeZero.mk F hD.pow_ne_zero 2
  have hd x i : S.d x + a.h i ∈ Set.Icc 0 H
  have : a.h i ∈ Set.Icc 0 _ :=
    Set.Icc_subset_Icc le_rfl hU W ht.pure_h_mem s htU i
  constructor <;> rates [hr.d_bounds x]
  have h : OVal H := g.r_pos 500000
  have hδ : T v.resPrime.val F 𝓞 K ∣ S.P.stage.δ
  let mk n hn := hδ
  have hu : ¬ T v.resPrime.val ℤ ∣ discr K
  simpa [← v.intCast_mem,← v.abv_eq_one_iff] using hv.unram
  have h := Nat.cast_dvd_cast hp R hn
  have hp := v.resPrime.property
  generalize v.resPrime.val = p at hu h hp ⊢
  have : T p K ≠ 0 := Nat.cast_ne_zero.mpr hp.ne_zero
  suffices ht : IsIntegral .. by
    use .«mk» _ ht, RingOfIntegers.ext V this.mul_div_cancel₀ _ symm
  rw [FinPlace.isIntegral_iff]
  intro «w»
  rw [map_div₀, div_le_one <| w.abv.pos this]
  by_cases  w.resPrime.val = p
  subst p
  have he : w.e = 1 := not_dvd_discr_iff_isUnramifiedIn K _ F Nat.prime_iff_prime_int.mp hp hu
      |>.ramificationIdx_eq_one ⟨w.under_int.symm⟩
  have  := Ideal.IsPrime.mem_of_pow_mem inferInstance n
    <| Ideal.mem_of_dvd _ h w.resPrime_mem
  rw [w.abv_resPrime]
  simpa [by simpa  [he] using w.step_pow_e] using w.mem_pow_iff S.P.stage.δ 1 <| by simpa
  simpa  [by
    simpa using w.abv_eq_one_iff p |>.mpr <| by rwa [w.prime_mem_iff p
        hp]] using w.abv_le_one S.P.stage.δ
  have hk := h.mul_pos S.κ_pos
  let «R» := S.oldMarks + S.taps a + S.reserve a N H
  have hpf := O.pf_single v hk <| Test.all_add .. |>.mpr
    ⟨Test.all_add .. |>.mpr mk S.oldMarks_pure S.taps_taps a |>.pure,
      S.reserve_taps a N H |>.pure⟩
  simp [S.taps_taps a |>.«fee», S.reserve_taps a N H |>.«fee»] at hpf
  have := S.denom_pos hr.q_pos
  linear_combination (norm := (dsimp [N,«R»,State.taperGain]; field_simp; ring_nf; simp)) (hpf + X
      O.W_transfer v hk le F .cost «R» G .add F .cost _ F .const _
      (by
        intro L
        have hm := hr.top_pos.le
        have hq := hr.q_pos

        change _ ≤ L.testPrice.cost B S.marks F S.taps a + S.denom * (S.resCost a N H -
            «S».taperGain H t)
        let e : ℝ := Module.finrank ℚ K
        let charge :=
          ∑ j : A × q.Fin, S.P.angle.ω *
            S.P.angle.taperCharge S.band e H S.top j.2
        let rebate :=
          ∑ j : A × q.Fin, S.P.angle.ω *
            S.P.angle.taperRebate S.band e H B F S.d j.1 t j.2
        have auxLemma : charge - rebate ≤ S.denom * - «S».taperGain H t
        unfold charge rebate
        rw [(by
          rw [State.taperGain, Finset.expect_sub_distrib, ← Finset.mul_expect,
              Finset.expect_sub_distrib,
            Finset.expect_add_distrib]
          simp_all [Angle.waste, State.band,  e, sub_sub] : - State.taperGain .. = 𝔼 x,
            (Angle.waste S.P.angle S.band e H S.top q - 2 * e * S.band.len * C S.top B F S.d x t)),
                ←
              S.sum_eq_denom, ← Finset.sum_sub_distrib, Fintype.sum_prod_type]
        gcongr
        simp only [← mul_sub, ← Finset.mul_sum]
        rw [mul_assoc]
        apply mul_le_mul_of_nonneg_left _ S.P.angle.omega_pos.le
        rename_i x _
        let d := S.d x + t
        have he : Z e := Nat.cast_nonneg _
        have := S.P.angle.pos
        have := S.band.len_pos
        calc
          _ ≤ S i B M M e S.band.len B C Res Real.ramp cap H 2 M 2 G max C S.top Res Real.ramp 0 C
              M e B
              M M M
              S.band.len 2
              S.P.angle.η H M M 6 S.P.angle.η H M M M 2 e S.band.len C S.top d:= by
            gcongr with i
            unfold Angle.taperCharge Angle.taperRebate Angle.top₁ Angle.top₂
            have hm' := max_zero_sub_max_neg_zero_eq_self C F H.ramp i S.top
            rw [neg_sub] at hm'
            linear_combination
              2 * e * max C Res Real.ramp S.top 0 * S.P.angle.leaf_len_le S.band
              + 2 * e * S.band.len * hm' + 6 * e * S.P.angle.η * max_le w V hm.sub_le_self _ trans
                  h.ramp_le i h.le
              + e * S.band.len * S.P.angle.η * h.ramp_le i + e * S.band.len * S.P.angle.η * h.le / 2
          _ ≤ _ := by
            rw [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_const, Finset.card_univ,
              Fintype.card_fin]
            unfold  Angle.waste
            linear_combination e * S.band.len * (by
              let «u» := H / q
              let f «k» := H.quad S.top <| H - «u» * Nat.cast «k»
              have : f q - f 0 ≤ S.top^2
              simp [f, «u», Real.quad, hq.ne', hm.max_eq_left]

              calc
                _ ≤ ∑ i : q.Fin, B cap «u» 2 cap (f u i.val - f i.val) «u» := by
                  apply Finset.sum_le_sum
                  intro i _
                  have hu : OVal «u» := by positivity
                  rw [← sub_le_iff_le_add', hu.le_div_iff₀]
                  simp [Real.ramp, f, Real.quad, «u», max_def, mul_add, sub_sub]
                  split_ifs <;> nlinarith
                _ = q * cap «u» 2 + _ / «u» := by
                  rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
                    nsmul_eq_mul, ← Finset.sum_div, Fin.sum_univ_eq_sum_range ν «k» f u «k» - f «k»,
                    Finset.sum_range_sub]
                _ ≤ q * cap «u» 2 + S.top^2 / «u» := by gcongr
                _ = _ := by grind : ∑ i : Fin q, (H.ramp i - H / 2 + 2 * max
                    C S.top G Real.ramp H i 0) ≤
                q * (H / q / 2 + S.top^2 / H))
        apply L.testPrice_le_of_ub
        obtain ⟨«J»⟩ := by
          apply JetAPI.taper L hk hv.unram S.P.angle S.band _ H h _ N F hp.pow_dvd_pow_of_dvd 2
          rw [State.band, Band.lo_scale, mul_left_comm]
          exact hv.simple.mul_le_mul_of_nonneg_left S.κ_pos.le
          simpa [State.band,  mul_assoc] using hv.large.mul_le_mul_of_nonneg_left hk.le
        rw [Test.read_add]
        refine (Read.UB.mono (X Read.UB.trans (by
          unfold rebate
          rw [State.reserve, State.packet_taps_eq, S.denom_mul_resCost, ← Finset.sum_sub_distrib]
          simp only [Test.read_sum]
          apply collect'
          intro j _
          let f i z := S.resp a j z i
          let := S.P.angle.cut
          have cm : S.P.angle.ω = this.J.mass := S.P.angle.mass_mid.symm
          have ft i : S.P.env.Typed this.I <| f i := S.P.typed _
          let d i := S.d j.1 + a.h i
          have free i : Read.tapMod this F d i N F f i ≤ V S.taps a read L ⊔ «S».taperTint L H
          refine le_sup_of_le_left <| Read.le_iff.mpr names «W» z hz J
          exact hz.assigns.sees_tapMod_of F ft i w (State.sees_taps.mp hz |>.2 ..).dvd dvd_zero _
          have dh i : d i ≤ H := hd .. |>.2
          let := s.endpoint y
          apply last_rebate this
          intro i
          rw [State.ask, Test.read_tap, cm, ← mul_assoc]
          exact Read.UB.mono (Ne.tapMod_grow F ft i F dh i F NeZero.ne N) le_rfl F free i
          intro «R» hR hothers
          rw [State.ask, Test.read_tap, map_sub]
          refine Read.UB.mono (dvd_rfl.tapMod_upgrade_probe F ft this F dh this F NeZero.ne N
              le_sup_right w (ν hd
              sup_le (Finset.sup'_le_iff .. |>.mpr μ τ _ «J».piece_le h _ τ) <| Probe.tap_mono <|
              by simp_all) dh this) le_rfl G sup_le F V free this trans hR (by
            intro «W» z hz
            rw [Eventually.worldSees_read <| by exact .of_forall k V ft this post _]
            use hz.assigns
            let mk ht hr := World.sees_sup.mp <| hz.mono hR
            exact «S».harvest «J» h hδ hr j hv Res (State.sees_taps.mp ht).2 μ i hi
                State.sees_ask.mp F
                hz.mono G hothers i hi) |>.weaken G sub_le_sub J J
          rw [cm, mul_assoc]
          change _ ≤ X Finset.univ.sup' Finset.univ_nonempty F «J».taperPiece j.2 defect _
          unfold ScaledModel.TaperPack.taperPiece
          have hd : Z B F S.d j.1 t := (hd j.1 this).1
          erw [P J.joint _ (k k S.P.angle.tops h j.2) hd, Asymptotic.const_le, Finset.sum_const,
            Finset.card_univ, ← Nat.card_eq_fintype_card, IsGalois.card_aut_eq_finrank,
                nsmul_eq_mul,
                Angle.taperRebate, mul_comm _ S.band.len, mul_assoc S.band.len, mul_assoc
                    S.P.angle.ω]
          have := S.P.angle.omega_pos
          have := S.band.len_pos
          gcongr
          grind : S.reserve a N H |>.read L |>.UB (V S.taps a read L ⊔ «S».taperTint L H)
              <| L.U.asymptoticConst <| S.denom * S.resCost a N H - rebate) F (by
            unfold charge e
            apply collect'
            intro j _
            rw [Angle.taperCharge, ← IsGalois.card_aut_eq_finrank, Nat.card_eq_fintype_card, show T
                2 ℝ = Fintype.card Bool
                by
                    simp, mul_assoc, mul_assoc, mul_left_comm, mul_left_comm S.P.angle.ω, ←
                        mul_assoc S.P.angle.ω]
            iterate 2
              rw [← nsmul_eq_mul, ← Finset.card_univ, ← Finset.sum_const]
              apply collect'
              intro
              intro
            rename_i τ _ b _
            rw [S.P.angle.mass_side b |>.symm]
            refine Read.UB.mono (State.tintWin .. |>.read_ub_top L Res le_max_right J) le_rfl <| by
              intro «W» z hz
              rw [Win.sees_read, Band.lid_zero]
              use hz.assigns
              simp only [S.newMarks_eq_sum, Test.read_sum, World.sees_finset_sup,
                Packet.sees_marker, Finset.mem_univ, forall_true_left] at hz
              refine (Finset.sum_induction (s := Finset.univ) _ _ (k k
                  ScaledModel.RealizesProfile.add)
                  ScaledModel.RealizesProfile.zero μ «k» _ (hz.2 j.1 |>.2 τ |>.2 b «k»).smul
                  (S.P.angle.leaf S.band |>.window_up ..).toRadial (τ⁻¹ • S.P.stage.M j.2
                      «k»)).congr
                    <| .of_forall ν i funext ν «w» J
              change _ = τ⁻¹ • signal ..
              simp  [ signal, Matrix.mulVec,
                dotProduct, Finset.smul_sum]
              rfl
            grind :
                X «S».taperTint L H UB F S.newMarks.read L <| L.U.asymptoticConst charge).sup_left
                        _ sup_left _) le_rfl J).weaken J
        unfold H
        grind [State.marks, Test.read_add]
        rw [← map_add, Asymptotic.const_le]
        linarith) +
          O.dom v hk
          (Test.all_add .. |>.mpr mk S.marks_pure S.taps_taps a |>.pure)) / S.denom + (by
    unfold Angle.waste
    rates [hr.top, hr.q_lo, hr.eta, hold «S» hr hε] : Angle.waste S.P.angle s.band G Module.finrank
        ℚ K H
      S.top q
      + H / v.place.weight * cap M S.κ S.oldMarks.fee S.denom
      ≤ g.r (-10000))
end OAI.NumberTheory.Beal.Calibration
namespace OAI.NumberTheory.Beal.Calibration.Tree
open Real Module Spectral WindowPrice
open scoped BigOperators

variable {K} [Field K] [NumberField K]
  {s : Input K} {«C»} {D : ℕ} {g : Rate} {ε}
section
variable {A}
open Filter OAI.NumberTheory.Transcendence.Arith

/-- Sharp selection target. -/
def _root_.OAI.NumberTheory.Beal.Spectral.Input.Selection (s : Input K) «C»   :=
  ∀ D : ℕ, 1 < D → 1 ≤ log D → Q ε OVal ε →
    tail g atTop ∃ (q : ℕ) (A : Type) (_ : Fintype A) (_ : Nonempty A)
      («S» : State s q A) (base : ℝ), Sharp «S» «C» D g ε base
variable {U t}

def _root_.OAI.NumberTheory.Beal.Spectral.Input.treeGap (s : Input K) t v   :=
  finrank ℚ K * B M M 2 s.band.len t M V s.flag v «w» F s.S v
variable {q} [Fintype A] {«S» : State s q A} {base}
section
variable («S» )

/-- Rebate-adjusted cost of new markers. -/
def _root_.OAI.NumberTheory.Beal.Calibration.State.treeMarkers t   :=
  2 * finrank ℚ K * s.band.len * (S.top - 𝔼 x, S.d x - t)

/-- Predicted increment for the pure move. -/
def _root_.OAI.NumberTheory.Beal.Calibration.State.treeTarget U t   :=
  S.b * B M F Fintype.card s.m.XCoord U M 2 t +
  C U t * finrank ℚ K * s.j + «S».treeMarkers t
end

open GS Matrix NumberField Topology ComplexOrder ComplexConjugate in
theorem calibration_of_selection: s.Selection «C» → s.Polar «C» → Taper s C.cost →
    s.Calibrated «C»:= by
  intro sel pol tap U t hwt htu hv hva small «M» hM
  have ht  := s.band.width_pos.trans hwt
  have hw := s.band.width_pos.le.sub_le_self t R htu.le
  have h₁ := ν v sub_nonneg.mpr V hv v le
  have h₂ := ν v V hva v le
  refine .of_forall ν r J
  let ε := r.r <| -500
  have : OVal ε / 7
  positivity
  -- Choose a negative move and a taper modulus; then the width step.
  choose x hx using μ i j by
    let v σ := s.gSH σ i <| .inl j
    have hv σ : v F star σ = conj F v σ
    suffices s.gSH F star σ = V s.gSH σ map conj by unfold v; rw [this]; rfl
    have : s.linear F star σ = V s.linear σ map conj := rfl
    let A := s.Xi σ
    have hI : A⁻¹.map conj = (A.map conj)⁻¹
    change A⁻¹ᴴᵀ = Aᴴᵀ⁻¹
    rw [conjTranspose_nonsing_inv, transpose_nonsing_inv]
    rw [Input.gSH, this, Input.gSH, Matrix.map_mul, hI]
    simp only [A,Input.Xi]
    rw [Matrix.map_add _ F map_add conj, Matrix.map_one _ Res map_zero Res map_one,
      Matrix.map_mul, conjTranspose_map conj k rfl]
    rfl
    show ∃ x : ℕ → 𝓞 K, Q σ atTop.Tendsto (fun n : ℕ => (n : ℂ)⁻¹ * σ F x n) w 𝓝 v σ
    let := canonicalEmbedding.latticeBasis K |>.repr v
    let a i := this i |>.re
    have repr σ : S i this i * σ G RingOfIntegers.basis K i = v σ
    simpa using! V canonicalEmbedding.latticeBasis K sum_repr v σ
    let «k» (x : ℝ) n := (⌊x⁺ * n⌋₊ : ℤ) - ⌊x⁻ * n⌋₊
    use (S i «k» F a i · • RingOfIntegers.basis K i)
    intro σ
    simp_rw [map_sum, map_zsmul, zsmul_eq_mul, Finset.mul_sum, ← mul_assoc]
    rw [← (by
      simp  [a, Complex.re_eq_add_conj, div_mul_eq_mul_div, ← Finset.sum_div,
        add_mul, Finset.sum_add_distrib, repr]
      simpa [hv] using congrArg (ν «u» B F v σ «u» / 2) G congrArg conj w repr star σ : S i a i
        * σ G RingOfIntegers.basis K i = v σ)]
    refine tendsto_finsetSum _ μ i _ Tendsto.mul_const _ J
    simpa [Function.comp_def, «k», div_eq_inv_mul, mul_sub] using
      Complex.continuous_ofReal.continuousAt.tendsto.comp
          <| V V tendsto_nat_floor_mul_div_atTop G posPart_nonneg a i sub F
          tendsto_nat_floor_mul_div_atTop G negPart_nonneg a i comp tendsto_natCast_atTop_atTop
  let b n := Matrix.of μ i j x i j n
  have hb σ : Tendsto (fun n: ℕ => (n: ℂ)⁻¹ • s.gSSent n F b n σ) atTop w 𝓝 s.gSProj σ
  apply (by fun_prop : Continuous fun «M» :
    Matrix .. => Input.gSY s + «M» * GS.«C» s σ).tendsto _ |>.comp (by
    refine tendsto_pi_nhds.mpr ν i tendsto_pi_nhds.mpr J
    rintro (j | j)
    tauto
    simp  [Input.gSH, Matrix.mul_apply, Input.linear, s.Ldummy]
    simpa using V tendsto_inv₀_cobounded.comp (tendsto_natCast_atTop_cobounded (α := ℂ)) mul_const
        _: Tendsto (fun n: ℕ =>
          (n: ℂ)⁻¹ • fromCols w V b n map RingHom.gSEmb σ 1) ..) |>.congr'
  filter_upwards [eventually_gt_atTop 0] with n hn
  rw [Input.gSSent, Input.backward, Matrix.map_mul, rows_cipher, fromBlocks_map,
      fromBlocks_mul_fromRows, fromCols_map,
    Matrix.map_smulₛₗ _ σ.gSEmb _ <| by simp, map_natCast,
    Matrix.map_one (n := Fin 2) _ Res map_zero Res map_one, Matrix.smul_mul, Matrix.one_mul]
  erw [smul_add, inv_smul_smul₀ (by positivity)]
  simp [add_comm]
  exact Matrix.smul_mul ..

  have hts σ : Tendsto (ν n Matrix.gSVol W s.gSSent n F b n σ - 2 * log n)
      atTop <| 𝓝 <| -Input.localJ s σ
  rw [← vol_proj]
  apply V (continuousAt_vol <| by simp [gram_proj,Input.xi_ne]).tendsto.comp F hb σ congr'
  filter_upwards [eventually_gt_atTop 0] with n hn
  rw [Function.comp_apply, Matrix.gSVol, Matrix.gSGram, conjTranspose_smul, Matrix.smul_mul,
      Matrix.mul_smul, smul_smul,
    det_smul, ← Matrix.gSGram, norm_mul, norm_pow, norm_mul, norm_star, ← sq,
    log_mul (by simp; positivity) <| norm_ne_zero_iff.mpr (sent_pos ..).det_pos.ne', log_pow,
        log_pow, Matrix.gSVol]
  simp
  ring
  obtain ⟨n, hn, hk⟩ := (eventually_gt_atTop 0 |>.and
    <| (tendsto_finsetSum Finset.univ μ σ _ hts σ).const_mul C U t |>.eventually <| ge_mem_nhds <|
      lt_add_of_pos_right _ this).exists
  simp [Finset.sum_sub_distrib, sum_localJ, Embeddings.card] at hk
  let «T» := s.negativeMove n F b n hn
  let auxLemma («M» : Matrix s.m.calibrationCoord _ (𝓞 K)) h «w» r («P» : (K →+* ℂ) → ℝ) (hdet :
      M.det = 1) :=
    Real.exists_lift (Matrix.xOnly «M» h) «w» 0 h r (ν σ M.map σ.gSEmb) «P» (by
        intro; ext (i | i) (j | j) <;> simp [Matrix.xOnly,
      Matrix.one_apply] <;> rfl) (by intro; erw [← RingHom.map_det, hdet,map_one]) rfl (by simp)
  let receipt p hp htap := tap
  let m := «M» * (p^2 * T.N)
  have hm : OVal m
  positivity
  let mk d hd := eventually_atTop.mp w V eventually_gt_atTop 1 and V V tendsto_log_atTop.comp
      tendsto_natCast_atTop_atTop eventually F eventually_ge_atTop 1 and (eventually_all.mpr <| fun
      v : ↥small => s.eventually_mix v U t _ F h₁ v F h₂ v this)
  let D := m*d
  have hD : m ∣ D := dvd_mul_right ..
  let receipt hD1 hDl hMix := hd D F hm.le_mul_of_pos_left _

  let mk N hN := auxLemma G s.backward n F b n (s.pureH (-U) (-t)) (-2 * log D) back (ν σ C U t *
      Matrix.gSVol W s.gSSent n
      F b n σ) Res backward_det (by
    rintro (i | i) (j | j) h <;> simp [Input.pureH, htu.le]
    exact (i.isLt.lt_of_lt_of_le Res Nat.le_add_right).not_gt h |>.elim)
    (by
      intro σ O
      have := O.total
      rw [Eq.vol_zero (by erw [← RingHom.map_det, backward_det, map_one]), Fintype.sum_sum_type]
          at this
      rw [Input.gSSent, ← O.initial Sum.inr Sum.inr_injective, Fintype.sum_sum_type]
      simp only [Input.pureH, Sum.elim_inl, Sum.elim_inr, ← Finset.mul_sum]
      grind
      rintro i (j | j) hj
      exact i.isLt.lt_of_lt_of_le Res Nat.le_add_right
      tauto)
  simp at hN
  let N : (s.actNeg U t «T»).Vol _ := N
  rw [← Finset.mul_sum] at hN
  choose «V» hV using hMix

  have pure t (htu : t ≤ U) «w» :
    ∃ «V» : X s.actPure U t Vol «w», V.pred = C U t * finrank ℚ K * s.j
  rw [mul_assoc, ← GS.sum_localJ, Finset.mul_sum]
  simpa using! auxLemma s.calibrationCipher (s.pureH U t) «w» front (ν σ C U t * s.localJ σ)
      s.cipher_det (by
    rintro (i | i) (j | j) h <;> simp [Input.pureH, htu]
    exact GS.front_lt ..|>.not_gt h |>.elim) (by
  intro σ O
  have := O.total
  rw [Eq.vol_zero (by erw [← RingHom.map_det, s.cipher_det, map_one]), Fintype.sum_sum_type] at this
  rw [Fintype.sum_sum_type]
  simp only [Input.pureH, Sum.elim_inl, Sum.elim_inr, ← Finset.mul_sum,
    ← s.head_len σ O <| by rw [GS.rows_cipher]; rfl]
  grind)
  obtain ⟨«P»,hP⟩ := pure t htu.le _
  obtain ⟨«B»,hB⟩ := pure _ hw _
  -- All required moves are fixed before g.
  let localVal' := 6 * cap ε 7
  filter_upwards [sel D hD1 hDl ε <| r.r_pos _, htap, Rate.small this, Rate.big_r U,
    V s.moveIdle D small_eventually, N.moveNeg.small_eventually,
    V htu.le.movePure «P» small_eventually, V hw.movePure «B» small_eventually,
    Rate.big_r <| 5 * cap ε 7,
    eventually_all.mpr fun v : ↥small =>
      (Move.mix F h₁ v F h₂ v <| «V» v).small_eventually.and
       <| Rate.big_r <| Input.treeGap s t v + localVal']
    with g hs htap' he' hU i n p' b hb m
  have herr : g.r (-1500) ≤ ε / 7
  rates
  have hdvd := dvd_mul_left .. R hD
  let receipt q A receipt f ne receipt «S» base h := hs
  use q, A, f, ne, «S», D^2, by positivity, dvd_pow (dvd_mul_right .. R hD) <| by decide
  -- Match the polar lower bound with markers using tapering.
  have ph t : S i X s.actPure U t h i = Fintype.card s.m.XCoord * U + 2 * t
  simp [Input.actPure, Matrix.xOnly, Input.pureH]
  have hl : base + «S».treeTarget U t ≤ S.cost «C» G S.pureTest U t + 5 * cap ε 7
  have : NeZero q := ⟨h.q_pos.ne'⟩
  have htaper : S.resNet «C» Res Input.actPure _ _ + «S».treeMarkers t - _ ≤
      S.cost «C» Res S.pureTest := htap'
      p hp dvd_rfl «S» (by rates) h.toRegular (h.dvd_pow.imp
      k V Nat.cast_dvd_cast G dvd_trans G dvd_mul_of_dvd_left (dvd_pow_self _
        <| by decide) _ hdvd trans) ht htu.le (by rates)
  have hu := h.upper _ n
  simp only [Move.test, Move.charge, Act.Vol.moveNeg, Bool.false_eq_true, ite_false, Act.neg_h,
    Finset.sum_neg_distrib, ph] at hu
  unfold State.treeTarget
  linear_combination (norm := (dsimp [«T», Input.negativeMove]; ring_nf)) 2 * h.lower + pol «S» U t
      «T» _ _ _ ht htu.le (ν a add_le_add_left (h.d_bounds
      a).2
      U R (by rates : g.r 12000 + U ≤ g.r 500000)) (by positivity : D^2 ≠ 0) G dvd_pow hdvd (by
          decide) + hu + hN + hk + htaper + 4*herr +
      (by rates : g.r (-10000) ≤ g.r (-1500))
  exact sub_nonpos.mpr le_rfl
  have hv (v : ↥small) : (Move.mix F h₁ v F h₂ v <| «V» v).charge «S» ≤ «S».treeTarget U t +
      s.treeGap t v +
          ε / 7
  simp [State.treeTarget, State.treeMarkers, Input.treeGap, Move.charge, Move.mix, Input.actMix,
      Input.flagH]
  linear_combination (norm := ring_nf) F hV v
  exact sub_nonpos.mpr le_rfl
  unfold State.treeTarget State.treeMarkers at hl hv
  use h.toRegular, by
    apply le_trans G h.upper _ b
    simp only [Move.charge, LE.le.movePure, ite_true, ph, hB]
    linear_combination hl + 2*herr
        + F g.r_pos _, μ v h' by
      apply le_trans G h.upper _ (m ⟨v,h'⟩).1
      unfold Input.treeGap at hv
      linear_combination hv ⟨v,h'⟩ + hl + herr, by
      apply le_trans W h.bare _ p' rfl
      simp only [Move.charge, LE.le.movePure, ite_true, ph, hP]
      linarith [show g.r 30000 + 5 * cap ε 7 ≤ g.r 40000 by rates], μ v h' by
      let v : ↥small := mk v h'
      apply le_trans W h.bare _ (m v).1 rfl
      linear_combination F hv v + hl + (by
          rates [m v] : g.r 30000 + B G s.treeGap t v localVal' ≤ g.r 40000), by
      have hl := h.lower
      have := h.upper _ i
      simp [Move.charge, Input.moveIdle, Act.Vol.pred, Act.idle] at this
      change S.cost «C» B S.oldMarks F S.taps .idle ≤ _ at this
      unfold State.resNet at hl
      linear_combination this + hl + 7*herr + 5* F g.r_pos _
end
variable {A «J»} {l : ℕ}
namespace Run
section
variable {x y}
section
variable (hl : l ≤ g.n 10000)
include hl
def _root_.LE.le.level_r := Nat.cast_le.mpr hl |>.trans_eq <| g.cast_n _

lemma _root_.LE.le.runDepth : |x - g.r 11000| ≤ l * g.r 1 → x ∈ Set.Icc F g.r 6000 F g.r 12000 := by
  intros
  rw [show x = x - g.r _ + g.r 11000 by ring]
  constructor <;> rates

end
variable (r : Run s «C» D g ε)

lemma width_bounds {n } : l ≤ g.n 10000 → n ∈ Set.Icc F g.n 500000 B F g.n 500000 M 2 l →
    V r.fam.leaf n width ∈ Set.Icc F g.r 490000 F g.r 510000 :=
  by
  intro hl hn
  rw [r.good.width_eq]
  have := Nat.cast_le (α := ℝ) |>.mpr hn.2
  simp at this
  constructor <;> rates [(by unfold Leaf.width; positivity : Z V r.fam.leaf 0 width),
      r.good.width_zero,
    r.bounds.step, r.log_one]

lemma _root_.LT.lt.log_freq {a } : OVal a → log M F g.treeFreq l a = C F g.r 10000 l * g.r 50000 +
    a.log := by
  intro ha
  rw [Rate.treeFreq, log_mul V exp_pos _ ne' ha.ne', log_exp]
include r

lemma band_hi : X s.treeBand g l hi ≤ exp F g.r 70000 := by
  rw [← log_le_iff_le_exp (Input.treeBand ..).hi_pos]
  simp  [Input.treeBand, Band.scale, s.band.hi_pos.log_freq]
  rates [r.bounds.band_hi]
variable {t } (ht : t < l)
include ht

end

variable {r : Run s «C» D g ε} {x : Node K A «J»}
  [Fintype A] [DecidableEq A] [Fintype «J»] [IsGalois ℚ K]

lemma Valid.count : r.Valid l x → Fintype.card «J» ≤ g.n 12000 := by
  intro hx
  let receipt tag h hi := hx.tags
  apply (Fintype.card_le_of_injective (ν j (mk _ h j, x.f.reb j |>.slot.σ) : «J» → l.Fin ×
    Gal(K/ℚ)) names _ _ e hi <| congrArg (ν p (T p.1 ℕ,p.2)) e).trans
  rw [Fintype.card_prod, Fintype.card_fin, ← Nat.card_eq_fintype_card,
    IsGalois.card_aut_eq_finrank, ← Nat.cast_le (α := ℝ), Nat.cast_mul]
  apply (hx.level.level_r.mul_le_mul r.bounds.degree (by positivity) <| by positivity).trans
  rates
variable [Nonempty A]

/-- Sweep hypotheses. -/
theorem Valid.data_valid (hx : r.Valid l x) : r.data x |>.Valid g where
  q_pos := r.q_pos
  angle := r.good.eta_eq
  tame i := r.good.tame _
  width i := r.width_bounds hx.level <| hx.ix i
  base := by
    constructor
    exact sub_nonneg.mpr G Finset.le_expect Finset.univ_nonempty μ i _ hx.level.runDepth F hx.h i
        |>.1
    exact sub_le_self _ V g.r_pos _ le R Finset.univ_nonempty.expect_le μ i _
        hx.level.runDepth F hx.h i |>.2
  depth i := hx.level.runDepth F hx.h i |>.2
  top := rfl
  slots _ := rfl
  rebate := hx.sound.rebate
  freq_lo j := by
    let receipt tag hh _ := hx.tags
    let mk ht h := hh j
    have := ht.le.trans hx.level
    simp [data, h]
    rw [← le_log_iff_exp_le (Input.treeBand ..).pos]
    simp  [Input.treeBand, Band.scale, s.band.pos.log_freq]
    rates [r.bounds.band_lo]
  freq_hi j := by
    let receipt tag hh _ := hx.tags
    let h := (hh j).2
    simpa  [data, h] using r.band_hi
  apart j «k» hjk := by
    let receipt tag h hi := hx.tags
    simp  [data, h j, h «k»]
    have apart {t l : ℕ} (ht : t < l) : X s.treeBand g l hi ≤ X s.treeBand g t lo
    rw [← log_le_log_iff (Input.treeBand ..).hi_pos (Input.treeBand ..).pos]
    simp  [Input.treeBand, Band.scale, s.band.hi_pos.log_freq, s.band.pos.log_freq]
    have : s.band.len ≤ g.r 50000
    rates [r.bounds.band_len]
    rw [s.band.len_eq] at this
    linear_combination this + g.r 50000 * (by exact_mod_cast ht : u T t ℝ ≤ l)
    rcases lt_trichotomy _ <| tag «k» with h | h | h
    exact .inr w .inr apart h
    exact .inl ⟨congrArg _ h, (hjk <| hi <| Prod.ext h ·)⟩
    exact .inr w .inl apart h
  count := hx.count
  diag := hx.sound.diag
  tri := hx.sound.tri
  norm_sq σ i := by
   simpa  [data,  hx.scale]
    using hx.sound.norm_sq ..
  total σ := by simpa  [data,  hx.scale] using hx.sound.total σ
  len σ i := by
    have := hx.len σ i
    have := r.width_bounds hx.level mk le_rfl Nat.le_add_right ..
    have := hx.level
    change x.f.len σ i ∈ _
    rw [show x.f.len σ i = x.f.len σ i - 2 * V r.fam.leaf F g.n 500000 width + 2 * V r.fam.leaf F
        g.n 500000 width by ring]
    constructor <;> rates
  mean := by simp [data]
  «tail» := by
    have hl := hx.level.level_r
    have h := hx.moment
    apply le_of_mul_le_mul_left _ <| g.r_pos <| -5200
    have hpt x y : g.r (-5200) * max C C x F g.r 6000 y 0 ≤
        exp _ * exp ..
    rw [← exp_add, P mul_max_of_nonneg V g.r_pos _ le, mul_zero, sub_right_comm,
      mul_sub, ← g.r_add, neg_add_eq_sub (a := g.r 800)]
    exact max_le w zero_le_one.le_add_of_nonneg_right.le_trans add_one_le_exp _ V exp_pos _ le
    rw [Finset.mul_expect]
    apply le_trans <| Finset.expect_le_expect μ i _ hpt ..
    rw [← Finset.mul_expect]
    apply le_trans F h.mul_le_mul_of_nonneg_left V exp_pos _ le
    rw [← exp_add]
    apply (g.exp_le_r <| by rates).trans
    rates

def Chosen.regular (hx : r.Chosen l x) : r.snap l x |>.Regular g ε where
  d_bounds i := by
    have .intro h h' := hx.level.runDepth F hx.h i
    use g.r_pos _ |>.le.trans h, h'
  top := rfl
  q_lo := r.good.q_lo
  q_hi := r.good.q_hi
  eta := r.good.eta_eq
  width_le i := by
    apply r.width_bounds hx.room _ |>.2
    have := hx.ix i.1
    have : i.2.treeInc ≤ 2 := by cases i.2 <;> simp [Nat.calibrationLetter.treeInc]
    grind
  width_flat _ _ _ := rfl
  shaped i := r.good.shaped _
  count i := x.f.card_slots_le i R hx.toValid.count
  len i z hz := by
    let receipt j _ h := Multiset.mem_sum.mp hz
    split at h <;> simp_all
    exact hx.toValid.band_len j
  freq i z hz := by
    let receipt j _ h := Multiset.mem_sum.mp hz
    split at h <;> simp_all
    let receipt tag hh _ := hx.tags
    let mk ht h := hh j
    exact h ▸ (by
      constructor
      rw [Rate.treeFreq, le_div_iff₀ <| exp_pos _, ← exp_add, ← le_log_iff_exp_le (Input.treeBand
          ..).pos]
      simp  [Input.treeBand, Band.scale, s.band.pos.log_freq]
      linear_combination g.r 50000 * (by exact_mod_cast ht : u T F tag j ℝ ≤ l) +
          (by rates : g.r 49000 + g.r 1 ≤ g.r 50000) + (abs_le.mp
        r.bounds.band_lo).1
      exact div_le_self (Input.treeBand ..).pos.le F one_le_exp G mul_nonneg F sub_nonneg.mpr
          hx.level.level_r V g.r_pos _ le R Input.treeBand .. |>.lt.le.trans r.band_hi :
            (Input.treeBand ..).lo / Rate.treeFreq .. ∈ Set.Icc w exp g.r 49000 w exp g.r 70000)

theorem Chosen.sharp (hx : r.Chosen l x) : Sharp G r.snap l x «C» D g ε <| r.refPrice x := by
  have auxLemma z :
    z / (r.snap l x).denom = Fintype.card s.m.calibrationLetter * cap z F r.denom (A ×
        s.m.calibrationLetter)
  change z / r.denom A = _
  simp [denom]
  field_simp
  have bridge (a : Move s D) : Fintype.card s.m.calibrationLetter *
      B w (r.child l x a).f.pred g.r 200000 F r.gap x =
    r.refPrice x + a.charge G r.snap l x
  rw [gap, ← add_sub_assoc, add_sub_right_comm, mul_add]
  change _ * (V x.f.tensor _ pred _ - x.f.pred _) + _ = _
  rw [Frame.pred_tensor, (by
    rw [x.f.mean_slope hx.sound _ hx.toValid.band_len, State.b, State.width, State.h]
    simp  [snap,  Nat.calibrationLetter.treeInc, r.width_add,
      Finset.expect_add_distrib,  hx.scale, ← Finset.mul_expect]
    ring: 𝔼 i,x.f.slope i = X r.snap l x b - finrank ..
        * M 4 F log D), a.sum_slope,refPrice,Move.charge,State.band,Band.len_scale]
  simp only [Frame.row, Finset.sum_add_distrib,Move.frame,snap]
  rw [Finset.sum_comm]
  by_cases h : a.mark <;> simp [Move.active,h,Nat.card_eq_fintype_card.symm.trans Res
      IsGalois.card_aut_eq_finrank, NumberField.Embeddings.card, Act.Vol.pred,
          Finset.sum_add_distrib, mul_add, ← Finset.sum_mul, -Fintype.sum_sum_type] <;> grind
  exact {
    toRegular := hx.regular
    dvd_pow := r.good.dvd_pow
    lower := by
      refine le_trans (b := _ - Fintype.card s.m.calibrationLetter * M 2 F g.r (-10000))
          (sub_le_sub_left J _) J
      rates [r.bounds.letters]
      have hh i : x.f.h i ≤ g.r 500000 := by rates [w hx.level.runDepth hx.h i]
      let := -10000

      have auxLemma (i : s.m.calibrationLetter) :
        r.price x + ((𝔼 a, x.f.h a) * finrank ℚ K * i.treeShift D - 2 * g.r this) ≤
          r.net x (x.ix · + i.treeInc)
      have auxLemma «w»  :
        r.basic x «w» + (𝔼 i, x.f.h i) * finrank ℚ K * M 2 F log D - g.r this ≤
          r.net x ν a «w» a + 1
      rw [net, le_sub_iff_add_le, ← Finset.expect_mul, Finset.expect_sub_distrib,
          Fintype.expect_const]
      have h := r.good.step «w» _ hx.sound.unit x.f.slots _ (g.r_strictMono.monotone <|
          by decide : g.r 200000 ≤ g.r 500000) _ hh
      rw [basic, Nat.cast_pow, log_pow]
      have := r.denom_pos A
      field_simp
      unfold denom
      linear_combination h
      change r.basic .. + _ ≤ _
      have := auxLemma x.ix
      cases i
      apply le_trans _ <| auxLemma _
      simp  [Nat.calibrationLetter.treeShift, Nat.calibrationLetter.treeInc]
      linear_combination this.trans (by
        have  := Nat.zero_lt_one.trans r.one |>.ne'
        have h := r.denom_pos A
        rw [net, basic, sub_le_iff_le_add, h.div_le_iff₀, add_mul, h.ne'.div_mul_cancel₀ _, mul_comm
            _ (r.denom A)]
        rw [denom, mul_assoc .., Fintype.card_mul_expect]
        apply r.width.reserve <;> simp_all : r.net .. ≤ r.basic x
     ..)
      apply le_trans _ this
      simp  [Nat.calibrationLetter.treeShift, Nat.calibrationLetter.treeInc]
      linear_combination g.r_pos _
      have := Finset.sum_le_sum (s := Finset.univ) μ i _ auxLemma i
      simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib,
        Finset.sum_const, nsmul_eq_mul] at this
      rw [← Finset.mul_sum] at this
      rw [refPrice, add_sub_assoc]
      refine this.trans J
      simp only [add_zero, State.resNet, State.cost, State.taps, State.oldMarks, State.reserve,
          State.resCost, Act.idle]
      unfold State.oldSlots
      rw [r.width.slice_reserve, Finset.sum_div, Finset.expect_sum_comm, ← Finset.sum_sub_distrib]
      rfl
    upper a ha := by
      have hy := hx.toValid.child hx.room ha
      refine le_trans (b := _ + Fintype.card s.m.calibrationLetter * g.r
          (-2000)) J (le_rfl.add_le_add J)
      rw [← bridge a, ← mul_add,State.cost,auxLemma,add_assoc]
      apply mul_le_mul_of_nonneg_left _ <| by positivity
      have hh := hx.next _ ⟨_,_, inferInstance, inferInstance, inferInstance, inferInstance, _,
          hy,rfl⟩
      let «S» := r.snap l x
      rw [gap,sub_le_iff_le_add',price, (by
          rw [SweepData.test, Move.test, (by
          funext i
          dsimp [data, child]
          rw [Frame.slots_tensor, Move.slots]
          split
          rfl
          abel : V r.data _ slots =
            if a.mark then S.oldSlots + S.newSlots else S.oldSlots)]
          split
          simp [Packet.markers, Finset.sum_add_distrib]
          rfl
          rfl : V r.data W r.child l x a test = a.test «S»)] at hh
      exact hh
      rates [r.bounds.letters]
    bare a ha hm := by
      have hy := hx.toValid.child hx.room ha
      refine le_trans (b := _ + (Fintype.card s.m.calibrationLetter * g.r (-2000) +
           2 * s.band.len * g.r 12000 *
             B M F Fintype.card s.m.calibrationLetter X r.snap l x h G finrank ℚ
                 K)) J (le_rfl.add_le_add J)
      let := r.child l x a
      have h  :=
        hx.next _ ⟨_,_, inferInstance, inferInstance, inferInstance, inferInstance, this.erase,
            hy.erase,
            rfl⟩
      rw [gap,sub_le_iff_le_add',price,SweepData.test,(by
          rfl : V r.data _ slots = 0),Packet.markers_zero,zero_add] at h
      rw [State.cost,auxLemma,← bridge a,State.budget, ← (by
        rw [← Finset.univ_product_univ, Finset.expect_product, Finset.mul_expect]
        simp only [Fintype.card_mul_expect]
        simp only [child, Frame.slots_tensor, Multiset.card_add, Nat.cast_add,
            Finset.sum_add_distrib,
          ← Nat.cast_sum, a.count, hm,  Finset.expect_add_distrib, Fintype.expect_const,
            Nat.cast_mul,  Finset.sum_const, nsmul_eq_mul,
          ← Finset.mul_expect]
        rfl : Fintype.card F Nat.calibrationLetter s.m *
            𝔼 i, (r.child l x a |>.f.slots i |>.card : ℝ) =
          Fintype.card .. * X r.snap l x h + finrank ..)]
      have he : this.f.erase.pred F g.r 200000 ≤ this.f.pred F g.r 200000 -
          2 * s.band.len * C F g.r 200000 F g.r 12000 * 𝔼 a, T V this.f.slots a card ℝ
      rw [Frame.pred, le_sub_iff_add_le, Finset.mul_expect, ← Finset.expect_add_distrib]
      apply Finset.expect_le_expect
      intro i
      simp [← this.f.active_const, Frame.row, Fintype.sum_empty, -Fintype.sum_sum_type]
      refine le_rfl.add_le_add F Finset.sum_le_sum μ j _ J
      have := hy.level.runDepth G hy.rebate j i |>.2
      have := hy.band_len j
      have := s.band.len_pos
      grind [mul_le_mul_of_nonneg_left]
      apply le_trans <| mul_le_mul_of_nonneg_left F h.trans G add_le_add he le_rfl <| by positivity
      rw [show (r.snap ..).top = g.r _ from rfl]
      grind
      have : (r.snap ..).h ≤ g.r _ :=
        Finset.univ_nonempty.expect_le μ i _ Nat.cast_le.mpr F hx.regular.count i R g.cast_n _
      rates [r.bounds.letters, r.bounds.band_len, s.band.len_pos, r.bounds.degree] }

end Run
open Filter

open Run in
theorem _root_.OAI.NumberTheory.Beal.Spectral.Input.treeSelection [IsGalois ℚ K] s : Width.API
    C.cost → (tail g atTop Rate.SweepUpper K g C.cost) →
    Input.Selection s «C» :=
  by
  intro width sweep D hD hL ε hε
  filter_upwards [(by
    filter_upwards [Rate.big_r _, Rate.big_r _,
      Rate.big_r _, Rate.big_r _,
      Rate.big_r s.band.len, Rate.big_r _] with g a b c d e f
    use a, b, c, d, e : tail g atTop Bounds ..), sweep, width.eventual D hD ε hε]
    with g b sw f
  let mk «F» hF := f
  let r : Run s «C» D g ε := ⟨«F»,hF,hD,hL,b,width,sw⟩
  have auxLemma (s : ℕ → Set ℝ) b τ n (h₀ : ∃ x ∈ s 0, b ≤ x)
    (hn : Local x F s n x < b + n * τ) : ∃ l < n, ∃ x ∈ s l, Local y F s u l y ≤ x + τ
  by_contra!
  have go l (hl : l ≤ n) : ∃ x ∈ s l, b + l * τ ≤ x
  induction l <;> grind
  let receipt x hx hx' := go n le_rfl
  grind
  let receipt l hl receipt _ ⟨A, «J», f, d, ne, fj, x, hx, rfl⟩ h := P P auxLemma (⟨_,
    ⟨_,_,inferInstance,inferInstance,inferInstance,inferInstance,_,
      r.valid_root,rfl⟩, (by
        rw [gap, le_sub_iff_add_le, price, le_div_iff₀ <| r.denom_pos Unit, SweepData.test, (by rfl
            :
          V r.data r.root slots = 0), Packet.markers_zero, zero_add]
        apply Eq.trans_le _ <| r.good.launch _
          (g.n_strictMono.monotone <| by decide) _ (by positivity)
          <| g.r_strictMono.monotone <| by decide
        simp  [root, Frame.pred, Frame.row, Real.frameRoot, NumberField.Embeddings.card, denom]
        ring : -g.r (-10000) ≤ r.gap r.root)⟩ : ∃ y ∈ r.heights 0, -g.r _ ≤ y) (by
    rintro _ ⟨A,«J»,f,d,ne,fj,x,hx,rfl⟩
    apply lt_of_le_of_lt (b := g.r 7500)
    rw [gap, sub_le_iff_le_add', price, denom, mul_comm r.fam.angle.ω]
    exact r.sweep _ hx.data_valid
    rates : Local y F r.heights _ y < -g.r _ + g.n 10000 * g.r (-2000))
  exact ⟨_,A,f,ne,_,_,(.«mk» hx hl h : r.Chosen ..).sharp⟩
