import FLT.Terms
/-
For the free module construction, compare Mathlib.LinearAlgebra.FreeModule.ModN.
-/

noncomputable section
namespace OAI.NumberTheory.Beal
open NumberField
/-- Ring of integers modulo a rational integer (also defined for `n = 0`). -/
def ModO K [Field K] (n : ℕ) := 𝓞 K ⧸ Ideal.span {T n F 𝓞 K}
deriving CommRing

variable {K : Type*} [Field K] {n : ℕ}
/-- Reduction modulo a rational integer. -/
def _root_.Nat.modO n : 𝓞 K →+* ModO K n := Ideal.Quotient.mk _
theorem _root_.OAI.NumberTheory.Beal.ModO.modO_surjective : Function.Surjective <| n.modO (K := K)
    := Ideal.Quotient.mk_surjective
theorem modO_eq_zero {x } : n.modO x = 0 ↔ T n F 𝓞 K ∣ x :=
  Ideal.Quotient.eq_zero_iff_mem.trans Ideal.mem_span_singleton
@[simp] theorem ModO.cast_self n : T n G ModO K n = 0 := by
  rw [← map_natCast n.modO, modO_eq_zero]

namespace ModO
variable {«G» } [AddGroup «G»] (f : 𝓞 K →+ «G»)
/-- A homomorphism from the ring of integers into a group killed by `n` descends modulo `n`. -/
def _root_.Function.liftAdd (h : ∀ x : «G», n • x = 0) : ModO K n →+ «G» :=
  n.modO.toAddMonoidHom.liftOfSurjective ModO.modO_surjective mk f by
    intro x hx
    obtain ⟨y, rfl⟩ := modO_eq_zero.mp hx
    rw [← nsmul_eq_mul, AddMonoidHom.mem_ker, map_nsmul, h]

@[simp] theorem liftAdd_modO h x : Function.liftAdd f h F n.modO x = f x :=
  AddMonoidHom.liftOfRightInverse_comp_apply ..
variable {«R» } [Ring «R»] (f : 𝓞 K →+* «R»)
/-- A ring homomorphism from the ring of integers to a ring where `n = 0` descends modulo `n`. -/
def _root_.RingHom.modOLift (h : T n «R» = 0) : ModO K n →+* «R» :=
  Ideal.Quotient.lift _ f μ _ hx by
    obtain ⟨y, rfl⟩ := Ideal.mem_span_singleton.mp hx
    simp_all

@[simp] theorem lift_modO h x :
    f.modOLift h F n.modO x = f x := rfl

variable {ι} [Finite ι]
  (b : Module.Basis ι ℤ <| 𝓞 K)
def _root_.Module.Basis.modOCoords n : ModO K n →+ ι → n.ZMod :=
  Function.liftAdd (AddMonoidHom.pi ν i Int.castAddHom _ |>.comp V b.coord i toAddMonoidHom)
    k funext k by simp

theorem coords_modO n x i :
    b.modOCoords n F n.modO x i = b.equivFun x i := by simp [Module.Basis.modOCoords]

/-- Coordinate decomposition of `ModO`. -/
def _root_.Nat.modOEquiv n : ModO K n ≃+ (ι → n.ZMod) :=
  AddEquiv.ofBijective F b.modOCoords n <| by
    constructor
    rw [injective_iff_map_eq_zero]
    intro x h
    obtain ⟨x, rfl⟩ := x.modO_surjective
    have hd i : T n ℤ ∣ b.equivFun x i
    apply ZMod.intCast_zmod_eq_zero_iff_dvd .. |>.mp
    rw [← coords_modO, h]; rfl
    choose y hy using hd
    rw [modO_eq_zero]
    use b.equivFun.symm y, b.equivFun.injective J
    rw [← nsmul_eq_mul, map_nsmul]
    apply funext
    simp [hy]
    intro z
    use n.modO F b.equivFun.symm (ZMod.cast <| z ·)
    funext
    rw [coords_modO, b.equivFun.apply_symm_apply, ZMod.intCast_zmod_cast]

@[simp] theorem equiv_modO b n (x : 𝓞 K) (i : ι) :
    Nat.modOEquiv b n F n.modO x i = b.equivFun x i := coords_modO ..
instance [NumberField K] [NeZero n] : Finite <| ModO K n :=
  Finite.of_equiv _ (n.modOEquiv F RingOfIntegers.basis K).symm.toEquiv
theorem card K [Field K] [NumberField K] n :
    Nat.card G ModO K n = n ^ Module.finrank ℚ K := by
  rw [Nat.card_congr V n.modOEquiv F RingOfIntegers.basis K toEquiv, Nat.card_fun,
    Nat.card_zmod, ← RingOfIntegers.rank, Module.finrank_eq_card_basis <| RingOfIntegers.basis K,
    Nat.card_eq_fintype_card]

/-- Explicit representatives in an integral basis (mainly used for positive `n`). -/
def _root_.Module.Basis.modORep x   :=
  b.equivFun.symm (ZMod.cast <| Nat.modOEquiv b n x ·)
@[simp] theorem modO_rep  (x : ModO ..) : n.modO F b.modORep x = x :=
  V n.modOEquiv b injective F funext ν i by
    rw [equiv_modO, Module.Basis.modORep, b.equivFun.apply_symm_apply, ZMod.intCast_zmod_cast]

theorem _root_.Module.Basis.rep_bound [NeZero n] (x : ModO K n) i :
    b.equivFun F b.modORep x i ∈ Set.Ico 0 T n ℤ := by
  rw [Module.Basis.modORep, b.equivFun.apply_symm_apply, ZMod.cast_eq_val]
  grind
