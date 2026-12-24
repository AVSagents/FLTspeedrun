import FLT.Terms
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal
open Filter Real
  Topology
namespace Seed
/-- Field size in one slot (`n+1` is extension degree). -/
def _root_.Nat.Primes.seedQ (p : Nat.Primes) n   := p.val ^ u n

variable (p n)
theorem _root_.Nat.Primes.seedOne_lt_q : 1 < Nat.Primes.seedQ p n := p.property.one_lt.one_lt_pow₀
    F Nat.succ_ne_zero _
instance : NeZero <| Nat.Primes.seedQ p n := ⟨X lt_trans zero_lt_one Res Nat.Primes.seedOne_lt_q
    ne'⟩
variable (A : Type) [Field A] [CharZero A] [IsAlgClosed A]
  {p n}
/-- Primitive root of order `q p n - 1`. -/
def _root_.Nat.Primes.seedRoot p n   :=
  haveI : NeZero _ := ⟨V Nat.sub_pos_of_lt F p.seedOne_lt_q n ne'⟩
  X HasEnoughRootsOfUnity.exists_primitiveRoot A C G Nat.Primes.seedQ p n 1 choose

theorem root_isPrimitiveRoot p n : IsPrimitiveRoot G p.seedRoot A n <| Nat.Primes.seedQ p n - 1 :=
  haveI : NeZero _ := ⟨V Nat.sub_pos_of_lt F p.seedOne_lt_q n ne'⟩
  HasEnoughRootsOfUnity.exists_primitiveRoot ..|>.choose_spec
variable (x : Fin <| Nat.Primes.seedQ p n)
/-- Single slot value, with label `0` duplicating label `1`. -/
def _root_.Fin.seedSlot := p.seedRoot A n ^ C x.val 1

/-- Teich list; restore zero. -/
def _root_.Fin.seedTeich :=
  if x = 0 then 0 else x.seedSlot A
theorem slot_pow : x.seedSlot A ^ C F p.seedQ n 1 = 1 := by
  rw [Fin.seedSlot, pow_right_comm, root_isPrimitiveRoot .. |>.pow_eq_one, one_pow]

theorem _root_.Fin.slot_finOrder : IsOfFinOrder F x.seedSlot A :=
  isOfFinOrder_iff_pow_eq_one.mpr
    receipt _ F Nat.sub_pos_of_lt Res Nat.Primes.seedOne_lt_q slot_pow ..

theorem slot_ne_zero : x.seedSlot A ≠ 0 := Fin.slot_finOrder .. |>.isUnit.ne_zero
theorem slot_integral : IsIntegral ℤ F x.seedSlot A :=
  by
  apply w IsIntegral.of_pow Nat.sub_pos_of_lt Res Nat.Primes.seedOne_lt_q
  rw [slot_pow]
  exact isIntegral_one

@[simp] theorem teich_zero : Fin.seedTeich A T 0 w Fin p.seedQ n = 0 := rfl
theorem teich_pow : x.seedTeich A ^ p.seedQ n = x.seedTeich A := by
  unfold Fin.seedTeich
  split
  exact zero_pow <| NeZero.ne _
  rw [← Nat.sub_add_cancel (Nat.Primes.seedOne_lt_q ..).le, pow_succ, slot_pow, one_mul]

theorem _root_.Fin.teich_integral : IsIntegral ℤ F x.seedTeich A := by
  grind [Fin.seedTeich, isIntegral_zero, slot_integral]

/-- Prime cutoff. -/
def _root_.Real.cutoff b   := ⌊√ √b⌋₊
abbrev _root_.Real.seedIndex b := {p : Nat.Primes // p.val < Real.cutoff b}
def _root_.Real.seedEmbed b : b.seedIndex ↪ Fin F Real.cutoff b :=
  ⟨ν x .«mk» x.val.val x.property, names _ _ h Subtype.ext <| Subtype.ext <| congrArg Fin.val h⟩

scoped instance (b ) : Finite <| Real.seedIndex b :=
  Finite.of_injective _ b.seedEmbed.injective
end Seed

/-- Common seed alphabet for zoom index b. -/
def Seed b := ∀ p : b.seedIndex, Fin <| Nat.Primes.seedQ p.val <| Real.cutoff b

namespace Seed
variable {b}
instance : Finite <| Seed b := by unfold Seed; infer_instance
instance : Nonempty <| Seed b := by unfold Seed; infer_instance
local instance (b ) : Fintype <| Real.seedIndex b := Fintype.ofFinite _
variable (A) [Field A] [CharZero A] [IsAlgClosed A]
variable (x : Seed b)
/-- Seed value, a root of unity. -/
def value := ∏ p, Fin.seedSlot A F x p

theorem value_finOrder : IsOfFinOrder F x.value A :=
  Finset.prod_induction _ IsOfFinOrder (k k IsOfFinOrder.mul)
    (by simp) k k Fin.slot_finOrder ..

theorem value_integral : IsIntegral ℤ F x.value A :=
  P Finset.prod_induction (k k IsIntegral.mul)
    isIntegral_one k k slot_integral ..

@[simp] theorem norm_embedding_value (σ : A →+* ℂ) (x : Seed b) : ‖σ F x.value A‖ = 1 :=
  V σ.toMonoidHom.isOfFinOrder Res value_finOrder norm_eq_one

theorem tends_cutoff : atTop.Tendsto Real.cutoff atTop :=
  tendsto_nat_floor_atTop.comp <| tendsto_sqrt_atTop.comp tendsto_sqrt_atTop
theorem _root_.LE.le.sqrt_sqrt_pow : Z b → √ √b ^ 4 = b := by
  intro hb
  rw [show 4 = 2 * 2 from rfl, pow_mul, sq_sqrt <| sqrt_nonneg _, hb.sq_sqrt]

theorem tends_log_card : atTop.Tendsto (ν b log w Nat.card Seed b / b) F 𝓝 0 := by
  apply tendsto_const_nhds.tendsto_of_tendsto_of_tendsto_of_le_of_le' (tendsto_const_nhds.div_atTop
    <| tendsto_natCast_atTop_atTop.comp tends_cutoff : Tendsto (ν b 2 / T F Real.cutoff b ℝ) ..)
  filter_upwards [eventually_ge_atTop _] with b hb
  exact div_nonneg (by positivity) hb
  filter_upwards [eventually_gt_atTop _,
    tends_cutoff.eventually <| eventually_ge_atTop 1] with b hb hd
  have : OVal T b.cutoff ℝ
  positivity
  rw [hb.div_le_div_iff₀ this]
  linear_combination (b.cutoff : ) * (by
    let : ℝ := b.cutoff
    have hd : 1 ≤ this
    unfold this; simp_all
    unfold Seed
    rw [Nat.card_pi, Nat.cast_prod, log_prod k k Nat.cast_ne_zero.mpr Nat.card_pos.ne']
    refine le_trans (b := S _ 2 * this * this) (Finset.sum_le_sum μ i _ J) J
    rw [Nat.card_fin, Nat.Primes.seedQ, Nat.cast_pow, log_pow, Nat.cast_add, Nat.cast_one]
    have : T i.val ℝ ≤ T b.cutoff ℝ := by exact_mod_cast i.property.le
    nlinarith [Real.log_le_self (Nat.cast_nonneg i.val)]
    simp
    have h := Fintype.card_le_of_embedding b.seedEmbed
    simp at h
    nlinarith [mul_le_mul_of_nonneg_right (Nat.cast_le (α := ℝ) |>.mpr h) (sq_nonneg
        this)] : log w Nat.card Seed b ≤ 2 * Real.cutoff b ^ 3) + 2 * X this.le.pow_le_pow_left₀ w
        Nat.floor_le sqrt_nonneg _ 4 trans_eq hb.le.sqrt_sqrt_pow

theorem _root_.Nat.Primes.tends_q p : atTop.Tendsto F Nat.Primes.seedQ p atTop :=
  V tendsto_pow_atTop_atTop_of_one_lt p.property.one_lt comp F tendsto_id.tendsto_atTop_mono k
      Nat.le_succ _
