import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Arch
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Soft maximum API

Elementary arithmetic and finite-sum rules, for use with tensor prices.
`soft w c` is the log-sum-exp at width `w`, on the extended half-line
`WithBot ℝ`. For strictly positive width, the transform
`expBot (scaleBot w⁻¹ x)` takes soft maximum to plain sum
(`expBot_soft`).

We use natural logarithms. At width zero the soft maximum agrees with
the ordinary maximum. Most bounds include this endpoint. The width
    should be nonnegative; some identities are
stated generally where they do hold without this assumption.

Highlights:
* `soft_const`, `soft_le_add_log_card`, `le_soft`: basic bounds.
* `soft_fiberwise`: associativity.
* `sum_soft`, `nsmul_soft`: sums/cartesian products, like
  `Fintype.prod_sum` for ordinary products and sums.
* `continuous_soft`: continuity in the entries at fixed width.
-/
namespace OAI.NumberTheory.ExtendedRiemannHypothesis
open Function
/-! ## Exponential -/

@[simp] lemma expBot_bot : WithBot.expBot ⊥ = 0 := rfl
@[simp] lemma expBot_coe (x : ℝ) : WithBot.expBot x = x.exp := rfl
@[simp] lemma expBot_zero : WithBot.expBot 0 = 1 := Real.exp_zero
lemma expBot_add x y : WithBot.expBot B x y = x.expBot * y.expBot := by
  induction x <;> induction y <;> simp [← WithBot.coe_add, Real.exp_add]

lemma expBot_strictMono : StrictMono WithBot.expBot := by
  intro x y
  induction x <;> induction y <;> simp [Real.exp_pos]

def expBot_injective := expBot_strictMono.injective

variable {x y }
@[simp] lemma expBot_le_expBot : x.expBot ≤ WithBot.expBot y ↔ x ≤ y := expBot_strictMono.le_iff_le
@[simp] lemma expBot_eq_expBot : x.expBot = WithBot.expBot y ↔ x = y := expBot_injective.eq_iff
@[simp] lemma _root_.WithBot.expBot_nonneg x : Z WithBot.expBot x := expBot_le_expBot.mpr bot_le
@[simp] lemma expBot_eq_zero : WithBot.expBot x = 0 ↔ x = ⊥ := by
    rw [← expBot_bot, expBot_eq_expBot]

/-! ## Logarithm -/

variable {a b : ℝ}
@[simp] lemma logBot_zero : Real.logBot 0 = ⊥ := by simp [Real.logBot]
lemma _root_.Ne.logBot_of_ne_zero : a ≠ 0 → a.logBot = a.log := ν ha ha.ite_eq_right
@[simp] lemma logBot_eq_bot : a.logBot = ⊥ ↔ a = 0 := by simp [Real.logBot]
@[simp] lemma logBot_one : Real.logBot 1 = 0 := by simp [Real.logBot]
@[simp] lemma logBot_exp a : Real.logBot F Real.exp a = a := by simp [Real.logBot]
@[simp] lemma _root_.WithBot.logBot_expBot x : Real.logBot x.expBot = x := by induction x <;> simp
section
variable (ha : Z a)
include ha
lemma _root_.LE.le.expBot_logBot : a.logBot.expBot = a := by
  rcases ha.eq_or_lt with h | h
  simp [← h]
  rw [h.ne'.logBot_of_ne_zero, expBot_coe, h.exp_log]

lemma logBot_le_logBot (hb : Z b) : a.logBot ≤ b.logBot ↔ a ≤ b := by
  rw [← expBot_le_expBot, ha.expBot_logBot, hb.expBot_logBot]

def _root_.LE.le.logBot_mono (hab : a ≤ b) :=
  X logBot_le_logBot ha F ha.trans hab mpr hab
end
lemma logBot_mul a b : Real.logBot M a b = a.logBot + b.logBot := by
  simp [Real.logBot,mul_eq_zero]
  split_ifs <;> simp_all [Real.log_mul]

/-! ## Scaling -/

@[simp] lemma scaleBot_bot a : Real.scaleBot a ⊥ = ⊥ := rfl

/-- Not simp, to avoid introducing multiplication on `WithBot ℝ` via `WithBot.coe_mul`. -/
lemma _root_.Real.scaleBot_coe (a b : ℝ) : a.scaleBot b = ↑ M a b := rfl
attribute [local simp] Real.scaleBot_coe
@[simp] lemma scaleBot_eq_bot : a.scaleBot x = ⊥ ↔ x = ⊥ := by
  induction x <;> simp [-WithBot.coe_mul]

@[simp] lemma scaleBot_one x : Real.scaleBot 1 x = x := by induction x <;> simp
@[simp] lemma scaleBot_zero a : Real.scaleBot a 0 = 0 := by simpa using a.scaleBot_coe 0
lemma scaleBot_add a x y : a.scaleBot B x y = a.scaleBot x + Real.scaleBot a y := by
  induction x <;> induction y <;> simp [← WithBot.coe_add, -WithBot.coe_mul, mul_add]

lemma scaleBot_scaleBot a b x : a.scaleBot F b.scaleBot x = Real.scaleBot M a b x := by
  induction x <;> simp [-WithBot.coe_mul, mul_assoc]

lemma _root_.Ne.scaleBot_injective (ha : a ≠ 0) : a.scaleBot.Injective :=
  WithBot.map_injective ha.mul_right_injective₀
lemma _root_.LE.le.scaleBot_mono : Z a → Monotone a.scaleBot := by
  intro ha x y
  induction x <;> induction y <;> simp [-WithBot.coe_mul]
  exact (mul_le_mul_of_nonneg_left · ha)

section
variable (ha : OVal a)
include ha
def _root_.LT.lt.scaleBot_strictMono :=
  ha.le.scaleBot_mono.strictMono_of_injective ha.ne'.scaleBot_injective
end

/-! ## Basic soft maximum identities -/

variable {I «J» : Type*} [Fintype I] [Fintype «J»] {«w» : ℝ}
lemma soft_zero (c : I → WithBot ℝ) : Real.soft 0 c = Finset.univ.sup c := ite_eq_left rfl

/-- Exponential transform of a soft maximum at nonzero width. -/
lemma _root_.Not.expBot_soft (hw : «w» ≠ 0) (c : I → WithBot ℝ) :
    WithBot.expBot (Real.scaleBot «w»⁻¹ <| Real.soft «w» c) = S i WithBot.expBot (Real.scaleBot
        «w»⁻¹ <| c i) := by
  simp_all [Real.soft, scaleBot_scaleBot,  LE.le.expBot_logBot, Finset.sum_nonneg]

@[simp] lemma soft_eq_bot {c : I → WithBot ℝ} : «w».soft c = ⊥ ↔ Q i c i = ⊥ := by
  by_cases h : «w» = 0
  simp [h,soft_zero]
  simp [Real.soft,h,Finset.sum_eq_zero_iff_of_nonneg k k WithBot.expBot_nonneg _]

@[simp] lemma soft_empty [IsEmpty I] «w» (c : I → WithBot ℝ) : Real.soft «w» c = ⊥ := by simp

/-- Cost of soft maximum on identical entries. -/
lemma soft_const [Nonempty I] «w» x :
    Real.soft «w» (fun _ : I => x) = x + ↑ M «w» w Real.log Fintype.card I := by
  by_cases h : «w» = 0
  simp [h,soft_zero, Finset.sup_const Finset.univ_nonempty]
  refine h.inv_ne_zero.scaleBot_injective F expBot_injective J
  rw [h.expBot_soft, Finset.sum_const, Finset.card_univ, scaleBot_add, expBot_add,
      Real.scaleBot_coe, h.inv_mul_cancel_left₀, expBot_coe, Real.exp_log <| by positivity,
      nsmul_eq_mul, mul_comm]

section
variable (hw : Z «w»)
include hw
lemma _root_.LE.le.soft_mono {c d : I → WithBot ℝ} (h : Q i c i ≤ d i) : «w».soft c ≤ «w».soft d :=
    by
  rcases hw.eq_or_lt with hz | hp
  rw [← hz, soft_zero, soft_zero]
  grind
  rw [← (inv_pos.mpr hp).scaleBot_strictMono.le_iff_le, ← expBot_le_expBot, hp.ne'.expBot_soft,
      hp.ne'.expBot_soft]
  apply Finset.sum_le_sum
  simp [LE.le.scaleBot_mono F inv_nonneg.mpr hw F h _]

lemma _root_.LE.le.le_soft c (i : I) : c i ≤ «w».soft c := by
  rcases hw.eq_or_lt with hz | hp
  simpa [← hz, soft_zero] using Finset.le_sup <| Finset.mem_univ i
  rw [← (inv_pos.mpr hp).scaleBot_strictMono.le_iff_le, ← expBot_le_expBot, hp.ne'.expBot_soft]
  apply Finset.single_le_sum _ F Finset.mem_univ i
  exact k k WithBot.expBot_nonneg _

lemma _root_.LE.le.soft_le_add_log_card {c : I → WithBot ℝ} (h : Q i c i ≤ x) :
    «w».soft c ≤ x + ↑ M «w» w Real.log Fintype.card I := by
  cases isEmpty_or_nonempty I
  simp
  simpa [soft_const] using hw.soft_mono h
end

/-! ## Iterated soft maximum -/

variable {K : I → Type*} [Fintype.Each K]

/-! ## Continuity -/

noncomputable def expIso : WithBot ℝ ≃o NNReal where
  toFun x := mk _ x.expBot_nonneg
  invFun a := Real.logBot a
  left_inv x := x.logBot_expBot
  right_inv a := NNReal.eq a.2.expBot_logBot
  map_rel_iff' := expBot_le_expBot

@[fun_prop] lemma continuous_expBot : Continuous WithBot.expBot :=
  NNReal.continuous_coe.comp expIso.continuous
@[fun_prop] lemma continuous_logBot : Continuous Real.logBot := by
  apply expIso.symm.continuous.comp (continuous_id.abs.subtype_mk _ : Continuous ν x ⟨|x|,
    abs_nonneg _⟩) |>.congr
  intro x
  change Real.logBot |x| = x.logBot
  simp [Real.logBot]

lemma _root_.LT.lt.continuous_scaleBot : OVal a → Continuous a.scaleBot := by
  intro ha
  let : WithBot ℝ ≃o WithBot ℝ :=
    {
      toFun := a.scaleBot
      invFun := Real.scaleBot a⁻¹
      left_inv := by grind [scaleBot_scaleBot, scaleBot_one]
      right_inv := by grind [scaleBot_scaleBot, scaleBot_one]
      map_rel_iff' := ha.scaleBot_strictMono.le_iff_le }
  exact this.continuous

scoped instance : ContinuousAdd <| WithBot ℝ where
  continuous_add := by
    simpa [← expBot_add] using (by
      fun_prop : Continuous fun p : WithBot ℝ × WithBot ℝ => Real.logBot <| WithBot.expBot p.1 *
          WithBot.expBot p.2)

/-- Continuity of the soft maximum in all entries, at fixed nonnegative width. -/
lemma _root_.LE.le.continuous_soft (hw : Z «w») : Continuous <| «w».soft (I := I) := by
  rcases hw.eq_or_lt with hz | hp
  subst «w»
  unfold Real.soft
  simp
  fun_prop
  unfold Real.soft
  simp  [hp.ne'.ite_eq_right]
  have := hp.continuous_scaleBot
  have := LT.lt.continuous_scaleBot F inv_pos.mpr hp
  fun_prop
