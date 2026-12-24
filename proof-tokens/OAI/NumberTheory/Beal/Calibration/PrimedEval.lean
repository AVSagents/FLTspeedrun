import OAI.M151
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal.Calibration
open WindowPrice Spectral Matrix NumberField OAI.NumberTheory.Transcendence.Arith
  Kronecker  BigOperators
variable {K} [Field K] [NumberField K]
variable (s : Input K) {«M»} [AddCommGroup «M»]
def _root_.OAI.NumberTheory.Beal.Spectral.Input.cipherVal [Module F 𝓞 K «M»] (x :
    s.m.calibrationCoord → «M») i   :=
  x F .inl i - S j s.L i j • x F .inr j
def _root_.OAI.NumberTheory.Beal.Spectral.Input.flagVal v  (x : s.m.calibrationCoord → «M») i   :=
  S j V s.flag v mat i j • x F .inr j

theorem cipherFlag_mulVec v x :
    s.cipherFlag v *ᵥ x = Sum.elim F s.cipherVal x G s.flagVal v x := by
  simp only [Input.cipherFlag, fromBlocks_mulVec, one_mulVec, zero_mulVec,zero_add,neg_mulVec, ←
      sub_eq_add_neg]
  congr 1
  ext i
  simp [mulVec,  Input.flagVal]

namespace State
variable {s : Input K} {q A} [Fintype A] («S» : State s q A)
section
variable (j : A × q.Fin) (x )
/-- Vector of primed outputs. -/
def primed (i : s.m.calibrationLetter)  :=
  S x' S.B j.1 x' * S.P.out (x', i) j.2 x
def «X» i   := S.primed j x <| .inl i
def «Z» i   := S.primed j x <| .inr i
end

/-- Primed outputs in move basis. -/
def resp (a : Act K s.m) j x   :=
  a.mat *ᵥ S.primed j x

/-- Ask for one tap on a signal in the angle, focused on the middle. -/
def ask (f : S.P.Assign → 𝓞 K) h  (m  := 0)  :=
  Real.testTap ⟨S.P.angle.cut, f, S.P.typed _, m⟩ h
@[simp] theorem scale_ask f h m b :
    (S.ask f h m).scale b = S.ask f M b h m := rfl

theorem packet_taps_eq a h m :
    S.P.taps (S.B ⊗ₖ a.mat) h m =
      S j S i S.ask (S.resp a j · i) F h (j.1,i) m := by
  have auxLemma j x i :
    S.P.row F (S.B ⊗ₖ a.mat) (j.1,i) j.2 x = S.resp a j x i
  rw [Packet.row, Fintype.sum_prod_type_right]
  simp only [kroneckerMap_apply, resp, mulVec, dotProduct, primed, Finset.mul_sum]
  grind
  rw [Packet.taps, Fintype.sum_prod_type, Fintype.sum_prod_type]
  congr with x
  rw [Finset.sum_comm]
  simp only [← auxLemma]
  rfl

variable (j x)

-- 25
theorem resp_pure U t :
    S.resp G s.actPure U t j x =
      Sum.elim G Sum.elim F s.cipherVal G S.X j x (S.X j x <| .inr ·) G S.Z j x :=
          by
  simp [Input.actPure, resp, Matrix.xOnly, Input.calibrationCipher, fromBlocks_mulVec,neg_mulVec, ←
      sub_eq_add_neg]
  rfl

/-- Convert from system-normalized price. -/
theorem sum_j_denom (f : A → ℝ) : ∑ j : A × q.Fin, S.P.angle.ω * f j.1 = S.denom * 𝔼 x, f x := by
  simp [← S.sum_eq_denom, Fintype.sum_prod_type, mul_assoc, mul_left_comm S.P.angle.ω]

theorem sum_j_const [Nonempty A] c : ∑ _ : A × q.Fin, S.P.angle.ω * c = S.denom * c := by
  simpa only [Finset.univ_nonempty.expect_const] using S.sum_j_denom c

theorem denom_mul_resCost a m H :
    S.denom * S.resCost a m H =
      ∑ j: A × q.Fin,S i S.P.angle.ω * M C H (S.d j.1 + a.h i) (Module.finrank ℚ K
          * Real.log m):= by
  rw [resCost, ← sum_j_denom]
  simp only [Finset.mul_sum]
end State
end OAI.NumberTheory.Beal.Calibration

namespace OAI.NumberTheory.Beal.Calibration.State
open WindowPrice ProbeCalculus Spectral   OAI.NumberTheory.Transcendence.Arith
variable {K} [Field K] [NumberField K]
  {s : Input K} {q A} [Fintype A] {«S» : State s q A}
  {v : FinPlace K} {κ} {L : ScaledModel v κ} {«W» : World L.series}
  {x m a H}
theorem sees_ask {f } :
    W.Sees (S.ask f H m |>.read L) x ↔ W.Assigns S.P.env x ∧
      W.HasTapMod S.P.angle.cut H m μ i «w» f <| x i «w» := by
  rw [ask, Test.read_tap]
  exact Cone.Env.Typed.sees_tapMod <| S.P.typed f

theorem sees_taps :
    W.Sees (S.taps a |>.read L) x ↔ W.Assigns (k S.P.env) x ∧
      Q j Q i W.HasTapMod S.P.angle.cut (S.d j.1 + a.h i) 0
        μ n «w» S.resp a j G x n «w» i := by
  rw [taps, packet_taps_eq, Test.read_sum, World.sees_finset_sup, and_congr_right_iff]
  intro hx
  simp [Test.read_sum, World.sees_finset_sup,sees_ask,hx]

