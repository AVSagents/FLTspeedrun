import OAI.NumberTheory.Beal.WindowPrice.Standard
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal.WindowPrice
open Cone OAI.NumberTheory.Transcendence.Arith
/-- Affine simulation by labs at a given place and temperature. -/
abbrev TestPrice.At {K } [Field K] [NumberField K] (b : TestPrice K)
    v κ   := b.Transfer fun L : ScaledModel v κ => L.testPrice

/-- Our pricing system. -/
structure System K [Field K] [NumberField K] where
  /-- Cold prices -/
  «C» : TestPrice K
  /-- Warm prices by place and temperature (meaningful for `κ > 0`) -/
  «W» v κ : TestPrice K
  /-- Base place -/
  v₀
  /-- Cold simulation. Even by labs agreeing *exactly* on tap-only tests. -/
  C_transfer' : C.Transfer
    fun L : {L : ScaledModel v₀ 0 // L.testPrice.SameTaps «C»} => L.val.testPrice
  /-- Warm simulation -/
  W_transfer v {κ} (h : OVal κ) : «W» v κ |>.At v κ
  /-- Positive homogeneity -/
  C_scale {«X» } [Finite «X»] [Nonempty «X»] {A : Env «X»} {g }
      (hg : OVal g) (t : Test K A) :
    C.cost F t.scale g = g * C.cost t
  /-- Domination -/
  dom {«X» } [Finite «X»] [Nonempty «X»] {A : Env «X»} v
      {κ} (h : OVal κ) {t : Test K A} : t.Pure → X «W» v κ cost t ≤ C.cost t
  /-- Product formula -/
  pf {«X» } [Finite «X»] [Nonempty «X»] {A : Env «X»} {κ} (h : OVal κ)
      {s } {t : Test K A} : t.Covered s → ∑ v ∈ s, v.place.weight * (C.cost t - X «W» v κ cost t) ≤
      C.cost F t.discount κ - C.cost t + κ * t.fee

variable {K} [Field K] [NumberField K] {κ}
theorem _root_.OAI.NumberTheory.Beal.ScaledModel.testPrice_at {v : FinPlace K}
    (L : ScaledModel v κ) : L.testPrice.At v κ :=
  rfl.transfer_of_eq L

namespace System
variable («P» : System K) {«X»} [Finite «X»] [Nonempty «X»] {A : Env «X»} {t : Test K A}
theorem C_transfer : P.C.At P.v₀ 0 := P.C_transfer'.trans ν i Eq.transfer_of_eq (Subtype.val i) rfl
-- 9
theorem pf_pure (h : OVal κ) s : t.Pure → fee v  s v.place.weight * (P.C.cost t -
    X P.W v κ cost t) ≤ κ * t.fee :=
  by
  intro ht
  have hcov : t.Covered s
  intro «w» D h hmem
  simp [ht «w» D h hmem]
  simpa [ht.discount] using P.pf h hcov

theorem pf_single v : OVal κ → t.Pure → P.C.cost t - X P.W v κ cost t ≤ κ *
    cap t.fee v.place.weight :=
  by
  intro h ht
  rw [← mul_div_assoc, v.place.weight_pos.le_div_iff₀']
  simpa using P.pf_pure h {v} ht

end System

open Filter Topology
/-- Candidate data for constructing a system. -/
structure Frame K [Field K] [NumberField K] where
  «C» : TestPrice K
  «W» : FinPlace K → ℝ → TestPrice K
  v₀ : FinPlace K
  ι : Type
  lab : ι → ScaledModel v₀ 0
  ice : C.Transfer (lab · |>.testPrice)
  warm v {κ} (hk : OVal κ) : «W» v κ |>.At v κ

namespace Frame
variable («F» : Frame K)
def cold := F.ice.trans ν i Eq.transfer_of_eq (F.lab i) rfl

/-- The system properties at a single test. -/
structure OK {«X» } [Finite «X»] [Nonempty «X»] {A : Env «X»} (t : Test K A)  where
  same i : t.Taps → (F.lab i).testPrice.cost t = F.C.cost t
  hom {g } : OVal g → F.C.cost F t.scale g = g * F.C.cost t
  dom v {κ} : OVal κ → t.Pure → X F.W v κ cost t ≤ F.C.cost t
  pf {κ : ℝ} (hk : OVal κ) {s } : t.Covered s → ∑ v ∈ s, v.place.weight * (F.C.cost t -
      X F.W v κ cost t) ≤
      F.C.cost F t.discount κ - F.C.cost t + κ * t.fee

variable {«X» Y} [Finite «X»] [Nonempty «X»] [Finite Y] [Nonempty Y] {A : Env «X»} {«E» : Env Y}
  (t : Test K A)
def discount_zero : t.discount 0 = t := by
  induction t using Test.induct <;> simp_all

lemma ok_limit (t' : ℕ → Test K «E») (h : Function.Each F.OK t') τ
    (htaps : Q n t.Taps → V t' n Taps) (hpure : Q n t.Pure → V t' n Pure)
    (hcov : Q n Q s t.Covered s → V t' n Covered s) (hfee : Q n V t' n «fee» = t.fee)
    (lim : ∀ {b : TestPrice K} {v κ}, b.At v κ → ∀ d {g }, OVal g →
      Tendsto (ν n b.cost <| t' n |>.discount d |>.scale g) atTop
        F 𝓝 B F b.cost (t.discount d |>.scale g) M g τ) :
    F.OK t := by
  have price {b : TestPrice K} {v κ} (hb : b.At v κ)  := by
    simpa [discount_zero] using lim hb 0 one_pos
  constructor
  intro i ht
  simpa using tendsto_nhds_unique_of_eventuallyEq
    F price V F.lab i testPrice_at F price F.cold
    <| .of_forall ν n h n |>.same i <| htaps n ht
  intro g hg
  have := lim F.cold 0 hg
  simp  [discount_zero] at this
  simpa [mul_add] using tendsto_nhds_unique_of_eventuallyEq this
    (price F.cold |>.const_mul g) <| .of_forall ν n h n |>.hom hg
  intro v κ hk ht
  simpa using le_of_tendsto_of_tendsto' F price G F.warm v hk F price F.cold
    ν n h n |>.dom v hk <| hpure n ht
  intro κ hk s ht
  simpa using le_of_tendsto_of_tendsto'
      (tendsto_finsetSum s μ v _ V V price F.cold sub F price G F.warm v hk const_mul
      v.place.weight)
    F (lim F.cold κ one_pos |>.sub <| price F.cold).add_const _ ν n by
      simpa  [ hfee n] using h n |>.pf hk <| hcov n s ht
end Frame
end OAI.NumberTheory.Beal.WindowPrice

namespace OAI.NumberTheory.Beal
open  OAI.NumberTheory.Transcendence.Arith Cone ProbeCalculus
variable {K } [Field K] [NumberField K] {v : FinPlace K} {κ } (L : ScaledModel v κ)
namespace WindowPrice
variable {«X» } {A : Env «X»}
namespace TestPrice.At
variable [Finite «X»] [Nonempty «X»] {b : TestPrice K} (hb : b.At v κ)
include hb
def cost_congr {t t' : Test K A} (h : ∀ L : ScaledModel v κ, t.read L = t'.read L) := hb.eq F .cost
    t F .cost t' ν L congrArg (ν r Asymptotic.st _) <| h L

variable [pr : Profiles]
variable {t t' : Test K A}
def cost_le (h : ∀ L : ScaledModel v κ, t.read L ≤ t'.read L) := hb.le F .cost t F .cost t' ν L
    L.testPrice_le <| h L
def cost_le_of_ub {c }
    (h : ∀ L : ScaledModel v κ, V t.read L UB F t'.read L F L.U.asymptoticConst c) := hb.le F .cost
        t G .add F .cost t' F .const c ν L
        L.testPrice_le_of_ub <| h L

theorem cost_zero : b.cost T 0 G Test K A = 0 := by
  apply hb.eq F .cost _ <| .const 0
  intro L
  simp [← Asymptotic.const_inj («u» := L.U), L.const_testPrice]

theorem cost_nonneg (t : Test K A) : Z b.cost t := hb.cost_zero (A := A) ▸ hb.cost_le (by simp)

theorem cost_interp {t₀ t₁ t : Test K A} {s } : s ∈ Set.Icc 0 1 → (∀ L :
    ScaledModel v κ, Read.Interp s F t₀.read L F t₁.read L <| t.read L) → b.cost t ≤
    C 1 s*b.cost t₀ + s*b.cost t₁ :=
  by
  intro hs h
  apply hb.le F .cost t <| .add G .const_mul _ F .cost t₀ <| .const_mul s <| .cost t₁
  intro L
  rw [← Asymptotic.const_le , map_add, Asymptotic.const_mul, Asymptotic.const_mul,
    L.const_testPrice, L.const_testPrice, L.const_testPrice]
  exact h L |>.cost hs

variable {Y} [Finite Y] [Nonempty Y] {«E» : Env Y}
end TestPrice.At

namespace Test
/-- Keep commands and combine tops (or lower the tops).

Typically `a` and `b` are weights summing to one, for convexity.
Or both are one, for recession.
-/
inductive Mix a b : Test K A → Test K A → Test K A → Prop
  | zero : Mix a b 0 0 0
  | run {c h h' H } (hle : H ≤ a*h + b*h') :
      Mix a b F c.testRun h F c.testRun h' G Cmd.testRun c H
  | add {x y z x' y' z'} :
      Mix a b x y z → Mix a b x' y' z' → Mix a b B x x' B y y' B z z'

namespace Mix
omit [NumberField K]
variable {a b}

variable (x : Test K A)
theorem _root_.OAI.NumberTheory.Beal.WindowPrice.Test.mixScale {r s t } : t = a*r + b*s → Mix a b F
    x.scale r F x.scale s F x.scale t := by
  intro h
  induction x using Test.induct
  simpa using Mix.zero ..
  simp  [ h]
  exact .run <| le_of_eq <| by ring
  rename_i hx hy
  simpa using hx.add hy

theorem refl s : x.Mix C 1 s s x x := by
  simpa using x.mixScale (r := 1) (s := 1) (t := 1) <| by ring

theorem _root_.OAI.NumberTheory.Beal.WindowPrice.Test.pad_left : Mix 1 1 F x.scale 0 x x := by
  simpa using x.mixScale (s := 1) (t := 1) <| by ring
end Mix
end Test

variable [Finite «X»] [Nonempty «X»] {x y z : Test K A} {a s : ℝ}

namespace TestPrice.At
variable [Profiles] {b : TestPrice K} (hb : b.At v κ)
include hb
def mix hs  (h : x.Mix C 1 s s y z) :=
  hb.cost_interp hs ν L (by
    induction h
    exact P Real.interp_refl
    rename_i c _ _ _ h
    cases c
    simpa using Tap.interp_read L _ h
    simpa using Win.interp_read_top L _ hs k by grind
    rename_i hx hy
    simpa using hx.sup hy : Read.Interp s F x.read L F y.read L <| z.read L)
end TestPrice.At

theorem _root_.OAI.NumberTheory.Beal.ScaledModel.read_scale_zero_of [L.WindowLaws] : (x.All ν «w»
    w.slope v κ = 0) →
    Test.read L F x.scale 0 = ⊥ :=
  by
  induction x using Test.induct2 <;> simp_all

def Test.Pure.read_scale_zero [L.WindowLaws] (hx : x.Pure) :=
  L.read_scale_zero_of k k k ν h Eq.slope_one G P hx _ h

namespace System
variable [Profiles] («P» : System K)
theorem C_scale_nonneg (ha : Z a) (x : Test K A) : P.C.cost F x.scale a = a * P.C.cost x := by
  rcases ha.eq_or_lt with rfl | h
  simp
  apply Eq.trans _ <| P.C_transfer.cost_zero (A := A)
  apply P.C_transfer.cost_congr
  intro L
  rw [L.read_scale_zero_of (x := x) (k by simp), Test.read_zero]
  exact P.C_scale h x

variable (v)

  (hκ : OVal κ)
include hκ
open scoped Topology in
theorem recession {x y z : Test K A} : x.Mix 1 1 y z → X P.W v κ cost z ≤ X P.W v κ cost x
    + P.C.cost y :=
  by
  intro h
  obtain ⟨m, hm⟩ : ∃ m : Test .., Local t G Set.Ioc 0 1 ∃ r : Test .., r.Pure ∧
    (∀ L : ScaledModel v κ, Read.Interp t F x.read L F r.read L <| z.read L) ∧
    ∀ L : ScaledModel P.v₀ 0,
      Read.Interp cap 1 2 F m.read L F (y.scale <| 2 * t⁻¹).read L <| r.read L
  induction h
  use 0, k k ⟨0, by simp, k P Real.interp_refl,
    k P Real.interp_refl⟩
  rename_i c a b _ _
  cases c
  rename_i «u»
  use Real.testTap «u» <| 2*a, μ t ht ⟨Real.testTap «u» <| a+t⁻¹*b, by simp, J, J⟩
  intro
  simp
  apply u.interp_read
  rw [mul_add, ht.1.ne'.mul_inv_cancel_left₀]
  grind
  intro L
  simp
  apply u.interp_read L
  grind
  rename_i «w» D
  let «u» := {«w» with d := 1, ne := one_ne_zero, tau := 0, nonneg := le_rfl}
  let := a + w.slope v κ / D.lo
  use Real.testWin «u» D <| 2*this, μ t ht ⟨Real.testWin «u» D <| this+t⁻¹*b,
      by simp [«u»], J, J⟩
  intro L
  simp  [ rfl.slope_one («w» := «u»)]
  apply w.interp_read_top L mk ht.1.le ht.2
  intro r hr
  rw [zero_div, add_zero, mul_add t, ht.1.ne'.mul_inv_cancel_left₀]
  linarith [mul_le_mul_of_nonneg_left (D.pos.div_le_div_of_nonneg_left V L.val_glob w.ne nonneg
      hr.1 : w.slope .. / r ≤ w.slope .. / D.lo) ht.1.le]
  intro L
  simp
  apply w.interp_read_top L
  norm_num

  grind
  rename_i i j
  let mk m h := i
  let mk n «k» := j
  use m+n
  intro t ht
  let mk r receipt hr fr gr := h t ht
  let mk s receipt hs fs gs := «k» t ht
  use r+s, Test.all_add .. |>.mpr mk hr hs
  constructor <;> intro L
  simpa using fr L |>.sup <| fs L
  simpa using gr L |>.sup <| gs L
  let f t := C 1 t* X P.W v κ cost x + P.C.cost y + t* P.C.cost m/2
  rw [← show f 0 = (P.W ..).cost x + P.C.cost y by grind]
  apply ge_of_tendsto <| (by fun_prop : Continuous f).continuousAt.tendsto.mono_left <|
    nhdsWithin_le_nhds (s := Set.Ioi 0)
  filter_upwards [zero_lt_one.Ioc_mem_nhdsGT] with t ht
  let mk r receipt hr hw hc := hm t ht
  have := ht.1
  have := P.dom v hκ hr R P.C_transfer.cost_interp (by norm_num) hc
  rw [P.C_scale <| by positivity] at this
  apply P.W_transfer v hκ |>.cost_interp ⟨ht.1.le, ht.2⟩ hw |>.trans
  apply X add_le_add_right F this.mul_le_mul_of_nonneg_left ht.1.le _ trans_eq
  grind

