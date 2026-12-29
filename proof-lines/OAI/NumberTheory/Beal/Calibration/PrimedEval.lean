module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Beal.Calibration.Polar
@[expose] public noncomputable section
namespace OAI.NumberTheory.Beal.Calibration
open WindowPrice Spectral Matrix NumberField OAI.NumberTheory.Transcendence.Arith
open scoped Kronecker Classical BigOperators
variable {K : Type} [Field K] [NumberField K]
section Forms
variable (s : Input K) {M : Type*} [AddCommGroup M]
def cipherVal [Module (𝓞 K) M] (x : Coord s.m → M) (i : XCoord s.m) : M :=
  x (.inl i) - ∑ j, s.L i j • x (.inr j)
def flagVal (v : FinPlace K) (x : Coord s.m → M) (i : Fin 2) : M :=
  ∑ j, (s.flag v).mat i j • x (.inr j)
theorem cipher_mulVec x :
    cipher s *ᵥ x = Sum.elim (cipherVal s x) (x <| .inr ·) := by
  rw [cipher, fromBlocks_mulVec, one_mulVec, one_mulVec, zero_mulVec, zero_add, neg_mulVec,
    ← sub_eq_add_neg]
  rfl

theorem cipherFlag_mulVec v x :
    cipherFlag s v *ᵥ x = Sum.elim (cipherVal s x) (flagVal s v x) := by
  rw [cipherFlag, fromBlocks_mulVec, one_mulVec, zero_mulVec, zero_add, neg_mulVec,
    ← sub_eq_add_neg]
  exact congrArg _ <| funext fun i => by simp [mulVec, dotProduct, flagVal]
end Forms

namespace State
variable {s : Input K} {q : ℕ} {A : Type} [Fintype A] (S : State s q A)
/-- Vector of primed outputs. -/
def primed (j : A × Fin q) (x : S.P.Assign) (i : Letter s.m) : 𝓞 K :=
  ∑ x', S.B j.1 x' * S.P.out (x', i) j.2 x
def X (j : A × Fin q) (x : S.P.Assign) (i : Coord s.m) := S.primed j x <| .inl i
def Z (j : A × Fin q) (x : S.P.Assign) (i : Coord s.m) := S.primed j x <| .inr i

/-- Primed outputs in move basis. -/
def resp (a : Act K s.m) (j : A × Fin q) (x : S.P.Assign) := a.mat *ᵥ S.primed j x

/-- Ask for one tap on a signal in the angle, focused on the middle. -/
def ask (f : S.P.Assign → 𝓞 K) (h : ℝ) (m := 0) := Test.tap ⟨S.P.angle.cut, f, S.P.typed _, m⟩ h
section
variable (f h a m)
@[simp] theorem scale_ask m b :
    (S.ask f h m).scale b = S.ask f (b*h) m := Test.scale_run ..
theorem row_eq_resp (a : Act K s.m) (j : A × Fin q) (x : S.P.Assign) (i : Letter s.m) :
    S.P.row ((S.B ⊗ₖ a.mat) (j.1,i)) j.2 x = S.resp a j x i := by
  simp only [Packet.row, Fintype.sum_prod_type_right, kroneckerMap_apply, resp, mulVec,
      dotProduct, primed, Finset.mul_sum]
  grind

theorem packet_taps_eq a h m :
    S.P.taps (S.B ⊗ₖ a.mat) h m =
      ∑ j, ∑ i, S.ask (S.resp a j · i) (h (j.1,i)) m := by
  rw [Packet.taps, Fintype.sum_prod_type, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.sum_comm]
  simp only [← S.row_eq_resp]
  rfl

theorem taps_eq :
    S.taps a = ∑ j, ∑ i, S.ask (S.resp a j · i) (S.d j.1 + a.h i) := S.packet_taps_eq ..

theorem reserve_eq H :
    S.reserve a m H = ∑ j, ∑ i, S.ask (S.resp a j · i) H m := S.packet_taps_eq ..
end

section
variable (j : A × Fin q) (x : S.P.Assign)
theorem resp_idle : S.resp .idle j x = S.primed j x := one_mulVec _
theorem resp_xOnly (M : Matrix (Coord s.m) (Coord s.m) (𝓞 K)) (h : Coord s.m → ℝ) :
    S.resp (.xOnly M h) j x = Sum.elim (M *ᵥ S.X j x) (S.Z j x) := by
  simp only [resp, Act.xOnly, fromBlocks_mulVec, zero_mulVec, one_mulVec, add_zero, zero_add]
  rfl

theorem resp_pure U t :
    S.resp (.pure s U t) j x =
      Sum.elim
        (Sum.elim (cipherVal s <| S.X j x) (S.X j x <| .inr ·))
        (S.Z j x) := by rw [Act.pure, resp_xOnly, cipher_mulVec]

theorem resp_mix (U t : ℝ) (v : FinPlace K) :
    S.resp (.mix s U t v) j x =
      Sum.elim
        (Sum.elim
          (cipherVal s (S.X j x + S.Z j x))
          (flagVal s v (S.X j x + S.Z j x)))
        (S.Z j x) := by
  simp only [resp, Act.mix, fromBlocks_mulVec, zero_mulVec, one_mulVec, zero_add]
  rw [← mulVec_add, cipherFlag_mulVec]
  rfl
end

/-- Convert from system-normalized price. -/
theorem sum_j_denom (f : A → ℝ) : (∑ j : A × Fin q, S.P.angle.ω * f j.1) = S.denom * 𝔼 x, f x := by
  simp [← S.sum_eq_denom, Fintype.sum_prod_type, mul_assoc, mul_left_comm S.P.angle.ω]

theorem sum_j_const [Nonempty A] (c : ℝ) : (∑ _ : A × Fin q, S.P.angle.ω * c) = S.denom * c := by
  simpa only [Finset.expect_const Finset.univ_nonempty] using S.sum_j_denom (fun _ => c)

theorem denom_mul_resCost (a : Act K s.m) (m : ℕ) (H : ℝ) :
    S.denom * S.resCost a m H =
      ∑ j : A × Fin q, ∑ i,
        S.P.angle.ω * ((H - (S.d j.1 + a.h i)) * (Module.finrank ℚ K * Real.log m)) := by
  simp only [resCost, ← sum_j_denom, Finset.mul_sum]
end State
end OAI.NumberTheory.Beal.Calibration
end

public noncomputable section

namespace OAI.NumberTheory.Beal.Calibration.State
open WindowPrice ProbeCalculus Spectral Matrix NumberField OAI.NumberTheory.Transcendence.Arith
open scoped Classical
variable {K : Type} [Field K] [NumberField K]
variable {s : Input K} {q : ℕ} {A : Type} [Fintype A] {S : State s q A}
variable {v : FinPlace K} {κ : ℝ} {L : ScaledModel v κ} {W : World L.series}
variable {x : W.Val (fun _ => S.P.Assign)} {m : ℕ} {a : Act K s.m} {H : ℝ}
theorem sees_ask {f : S.P.Assign → 𝓞 K} :
    W.Sees ((S.ask f H m).read L) x ↔ W.Assigns (fun _ => S.P.env) x ∧
      W.HasTapMod S.P.angle.cut H m (fun i w => f (x i w)) := by
  rw [ask, Test.read_tap]
  exact World.sees_tapMod (S.P.typed f)

theorem sees_taps :
    W.Sees ((S.taps a).read L) x ↔ W.Assigns (fun _ => S.P.env) x ∧
      ∀ j i, W.HasTapMod S.P.angle.cut (S.d j.1 + a.h i) 0
        (fun n w => S.resp a j (x n w) i) := by
  rw [taps_eq, Test.read_sum, World.sees_finset_sup, and_congr_right_iff]
  exact fun hx => by simp only [Finset.mem_univ, forall_true_left, Test.read_sum,
      World.sees_finset_sup,
    sees_ask, hx, true_and]

theorem sees_reserve :
    W.Sees ((S.reserve a m H).read L) x ↔ W.Assigns (fun _ => S.P.env) x ∧
      ∀ j i, W.HasTapMod S.P.angle.cut H m (fun n w => S.resp a j (x n w) i) := by
  rw [reserve_eq, Test.read_sum, World.sees_finset_sup, and_congr_right_iff]
  exact fun hx => by simp only [Finset.mem_univ, forall_true_left, Test.read_sum,
      World.sees_finset_sup,
    sees_ask, hx, true_and]
end OAI.NumberTheory.Beal.Calibration.State
