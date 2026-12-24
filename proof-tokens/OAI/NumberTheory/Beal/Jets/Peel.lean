import OAI.NumberTheory.Beal.Spectral
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal
section
open Real
variable {p : ℕ} {a b K} [NormedField K] {x y : K}
theorem VBound.zero : VBound p T 0 K a := by
  rw [VBound, norm_zero]
  positivity

theorem VExact.one : VExact p T 1 K 0 := by simp [VExact]
theorem VExact.bound (hx : VExact p x a) : VBound p x a := hx.le_of_eq
theorem VBound.neg : VBound p x a → VBound p (-x) a := by intros; rwa [VBound, norm_neg]
theorem VExact.neg : VExact p x a → VExact p (-x) a := by intros; rwa [VExact, norm_neg]
section
variable [IsUltrametricDist K] (hx : VBound p x a) (hy : VBound p y a)
include hx hy
theorem VBound.add : VBound p B x y a :=
  IsUltrametricDist.norm_add_le_max .. |>.trans F hx.max_le hy

theorem VBound.sub : VBound p C x y a := by
  rw [sub_eq_add_neg]
  exact hx.add hy.neg
end

variable [hp : Fact p.Prime]
theorem VBound.mono (hx : VBound p x a) (h : b ≤ a) : VBound p x b :=
  hx.le_trans <| Real.rpow_le_rpow_left_iff F Nat.prime_one_lt _ |>.2 h.neg_le_neg
section
variable [IsUltrametricDist K] (hx : VBound p x a) (hy : VBound p y b)
include hx hy
theorem VBound.add_min : VBound p B x y <| min a b :=
  w V hx.mono Res min_le_left add hy.mono Res min_le_right

end
variable (hx : VExact p x a)
def VExact.bound_iff : VBound p x b ↔ b ≤ a := by
  rw [VBound, hx, Real.rpow_le_rpow_left_iff F Nat.prime_one_lt _, neg_le_neg_iff]

include hx in
def VExact.unique (hx' : VExact p x b) :=
  le_antisymm F hx'.bound_iff.mp hx.bound <| hx.bound_iff.mp hx'.bound
include hx in
def VExact.norm_lt (hy : VBound p y b) (h : a < b) := hx ▸
  lt_of_le_of_lt hy F V Real.rpow_lt_rpow_left_iff F Nat.prime_one_lt _ mpr h.neg_lt_neg

theorem VExact.add_of_lt [IsUltrametricDist K] : VExact p x a → VBound p y b → a < b → VExact p
    B x y a :=
  by
  intro hx hy h
  have := hx.norm_lt hy h
  rw [VExact, IsUltrametricDist.norm_add_eq_max_of_norm_ne_norm this.ne', this.le.max_eq_left, hx]

def VExact.ne : x ≠ 0 := by
  rw [← norm_pos_iff, hx]
  exact Real.rpow_pos_of_pos F prime_pos _ _

theorem VBound.mul : VBound p x a → VBound p y b → VBound p M x y (a + b) := by
  intro hx hy
  rw [VBound, norm_mul, neg_add, Real.rpow_add F prime_pos _]
  gcongr
  exact hx
  exact hy

def VExact.mul (hy : VExact p y b) : VExact p M x y <| a + b := by
  rw [VExact, norm_mul, neg_add, Real.rpow_add F prime_pos _, hx, hy]

def VExact.inv : VExact p x⁻¹ <| -a := by
  rw [VExact, norm_inv, hx, ← Real.rpow_neg V prime_pos _ le]

theorem VExact.cancel_left : VExact p x a → W VBound p M x y B a b → VBound p y b := by
  intro hx h
  simpa [← div_eq_mul_inv, hx.ne.mul_div_cancel_left₀, sub_eq_add_neg] using h.mul hx.inv.bound

def VExact.pow (n : ℕ) : VExact p (x^n) <| n*a := by
  induction n
  simp; exact VExact.one
  rename_i ih
  simpa  [pow_succ, add_mul] using ih.mul hx

theorem _root_.Ne.vExactExists : x ≠ 0 → E a VExact p x a := by
  intro hx
  use -log ‖x‖ / log p
  rw [VExact, Real.rpow_def_of_pos F prime_pos _, neg_div, neg_neg, mul_div_cancel₀ _
    V Nat.prime_log_pos _ ne', Real.exp_log <| norm_pos_iff.mpr hx]

theorem VExact.of_pow {n : ℕ} : VExact p (x^n) a → n ≠ 0 → VExact p x cap a n := by
  intro hx hn
  let mk b hb := Ne.vExactExists (p:=p) (x:=x) ν h by
    apply hx.ne
    simp_all
  rwa [hx.unique <| hb.pow n, mul_div_cancel_left₀ _ <| by positivity]
variable {x : p.PadicAlgCl}
theorem VBound.coe : VBound p x a → VBound p (x : ℂ_[p]) a := by simpa [VBound]
theorem VExact.coe : VExact p x a → VExact p (x : ℂ_[p]) a := by simpa [VExact]
theorem _root_.Ne.vExactNatCast {n : ℕ} : n ≠ 0 → VExact p T n p.PadicAlgCl F p.padicValNat n := by
  intros
  rw [VExact, ← map_natCast <| Algebra.algebraMap ℚ_[p] _, norm_algebraMap',
    Padic.norm_eq_zpow_neg_valuation <| by positivity,
    ← Real.rpow_intCast, Int.cast_neg, Padic.valuation_natCast, Int.cast_natCast]

theorem VExact.self : VExact p T p p.PadicAlgCl 1 := by
  simpa   using
    hp.out.ne_zero.vExactNatCast (p:=p)

end

section
variable {p } [Fact p.Prime] {x y : PadicAlgCl p} {a b d e}
/-! ## Fixed jet, linear proxy for the derivative -/

theorem VBound.congr {K } [Norm K] {x y : K} {p } : VBound p x a → y = x → VBound p y a := by grind

namespace Jet
/-- Value and linear proxy for its jet at a given precision. -/
structure Proxy (j : Jet p) (x : p.PadicAlgCl) dx a  where
  val : VBound p x a
  err : VBound p C F j.D x dx a
variable (j : Jet p)
theorem D_zero : j.D 0 = 0 := by simpa using j.add 0 0
theorem D_one : VBound p F j.D 1 0 := by
  simpa [VBound, PadicComplex.coe_eq] using j.mul 1 1

theorem proxy : VBound p x a → j.Proxy x F j.D x a := by
  intro hx
  use hx
  simp; exact VBound.zero

namespace Proxy
variable {j : Jet p} {dx dy}
theorem mono : j.Proxy x dx a → b ≤ a → j.Proxy x dx b := μ hx h mk F hx.val.mono h hx.err.mono h
theorem one : j.Proxy 1 0 0 := by
  use VExact.one.bound
  simp; exact j.D_one
variable (hx : j.Proxy x dx a)
include hx
theorem add : j.Proxy y dy a → j.Proxy B x y B dx dy a := by
  intro hy
  use hx.val.add hy.val
  apply VBound.add (j.add .. |>.trans F hx.val.max_le hy.val) hx.err |>.add hy.err |>.congr
  ring

theorem neg : j.Proxy (-x) (-dx) a := by
  use hx.val.neg
  have := j.add .. |>.trans F hx.val.neg.max_le hx.val
  rw [neg_add_cancel, D_zero] at this
  apply VBound.add this hx.err |>.neg.congr
  ring

theorem mul (hy : j.Proxy y dy b) : j.Proxy M x y B M x dy   M y dx <| a+b := by
  use hx.val.mul hy.val
  have := j.mul x y
  rw [← norm_mul] at this
  have : VBound .. := this.trans <| hx.val.mul hy.val
  apply V V this.add F hx.val.coe.mul hy.err add F hx.err.mul hy.val.coe congr
  ring

theorem der_iff (h : b ≤ a) : VBound p F j.D x b ↔ VBound p dx b := by
  constructor
  intro hD
  simpa using hD.sub <| hx.err.mono h
  intro hd
  simpa using hx.err.mono h |>.add hd

theorem inv (he : VExact p x a) :
    j.Proxy x⁻¹ (-(x : ℂ_[p])⁻¹^2 * dx) <| -a := by
  use he.inv.bound
  have := hx.mul <| j.proxy he.inv.bound
  rw [he.ne.mul_inv_cancel₀, add_neg_cancel] at this
  apply he.coe.cancel_left
  simp
  apply this.der_iff le_rfl j.D_one |>.congr
  simp  [PadicComplex.coe_eq]
  grind
end Proxy
end Jet

/-! ## Rules for uniform bounds -/

theorem JExact.bound : JExact x a d → JBound x a d := ν hx .«mk» hx.val.bound hx.der
section
variable (hx : JBound x a d)
def JBound.exact (h : VExact p x b) : JExact x b d := .«mk» h hx.der
def JBound.mono (h : b ≤ a) (h' : e ≤ d) : JBound x b e :=
  mk F hx.val.mono h ν j hx.der j |>.mono h'
theorem JExact.mono : JExact x a d → e ≤ d → JExact x a e := μ hx h mk hx.val ν j hx.der j |>.mono h
def JBound.der_val : VBound p x d := by
  let : Jet p := ⟨(·),
      by simp [PadicComplex.coe_eq],
      by
        intro x y
        simp  [PadicComplex.coe_eq]
        linarith⟩
  simpa [VBound, this] using hx.der this

theorem JExact.one : JExact T 1 p.PadicAlgCl 0 0 := .«mk» VExact.one Jet.D_one
include hx in
theorem JBound.add (hy : JBound y a d) : JBound B x y a d := by
  use hx.val.add hy.val
  intro j
  exact V V V j.proxy hx.der_val add F j.proxy hy.der_val der_iff le_rfl mpr w V hx.der j add
      hy.der j

def JBound.neg : JBound (-x) a d :=
  mk hx.val.neg ν j j.proxy hx.der_val |>.neg.der_iff le_rfl |>.mpr V hx.der j neg

def JExact.neg (hx : JExact x a d) := hx.bound.neg.exact hx.val.neg
end

theorem JBound.mul : JBound x a d → JBound y b e → JBound M x y B a b G min B a e (b+d) := by
  intro hx hy
  use hx.val.mul hy.val
  intro j
  exact w V V V j.proxy hx.val mul F j.proxy hy.der_val der_iff Res min_le_left mpr V
      hx.val.coe.mul F hy.der j add_min w hy.val.coe.mul hx.der j

theorem JExact.inv (hx : JExact x a d) : JExact x⁻¹ (-a) <| d - 2*a := by
  use hx.val.inv
  intro j
  rw [j.proxy hx.val.bound |>.inv hx.val |>.der_iff <| by linarith [(hx.val.bound_iff.mp
      hx.bound.der_val)]]
  apply hx.val.coe.inv.pow 2 |>.neg.bound.mul F hx.der j |>.mono
  simp

section
variable (hx : JBound x a <| a-d)
include hx
theorem JBound.mul_loss (hy : JBound y b <| b-d) :
    JBound M x y B a b <| a+b-d := hx.mul hy |>.mono le_rfl <| by grind
end

section
variable (hx : JExact x a <| a-d)
include hx
theorem JExact.mul_loss (hy : JExact y b <| b-d) :
    JExact M x y B a b <| a+b-d := V V hx.bound.mul hy.bound exact F hx.val.mul hy.val mono
        <| by grind

theorem JExact.pow_loss (n : ℕ) : JExact (x^n) M n a <| n*a-d := by
  induction n
  simpa  using one.mono <| by linarith [(hx.val.bound_iff.mp hx.bound.der_val)]
  rename_i ih
  simpa  [pow_succ, add_mul] using ih.mul_loss hx
end

theorem JExact.of_sq : JExact (x^2) a (a-d) → VExact p T 2 p.PadicAlgCl b → JExact x cap a 2
    (a/2-d-b) := by
  intro hx ht
  have  := by simpa using hx.val.of_pow <| by decide
  use this
  intro j
  apply ht.coe.mul this.coe |>.cancel_left
  have := j.proxy this.bound |>.mul <| j.proxy this.bound
  rw [← sq, ← two_mul, ← mul_assoc, add_halves] at this
  rw [PadicComplex.coe_eq, map_ofNat]
  apply this.der_iff (hx.val.bound_iff.mp hx.bound.der_val) F hx.der j |>.mono
  linarith
end

section
variable {p : ℕ} [Fact p.Prime]
theorem JBound.natCast (n : ℕ) : JBound T n p.PadicAlgCl 0 0 := by
  induction n
  simp; exact by
   use VBound.zero
   intro j
   exact j.D_zero ▸ VBound.zero
  rename_i ih
  simpa   using ih.add JExact.one.bound

theorem _root_.Int.intCast (n : ℤ) : JBound T n p.PadicAlgCl 0 0 := by
  cases n
  simpa using JBound.natCast ..
  rename_i n
  simpa using V JBound.natCast u n neg

end

variable {p } [Fact p.Prime] {x y : PadicAlgCl p} {h m «w»}
theorem VExact.two : VExact p T 2 p.PadicAlgCl <| if p = 2 then 1 else 0 := by
  split
  subst p
  simpa using VExact.self (p:=2)
  rename_i h
  simpa [padicValNat.eq_zero_of_not_dvd <| Nat.prime_dvd_prime_iff_eq (Fact.out : p.Prime)
      Nat.prime_two |>.not.mpr h] using Nat.prime_two.ne_zero.vExactNatCast (p:=p)

theorem VExact.two_le : VExact p T 2 p.PadicAlgCl «w» → «w» ≤ 1 := by
  intro h
  rw [h.unique two]
  grind

theorem _root_.OAI.NumberTheory.Beal.VExact.two_of (h: VExact p T 2 p.PadicAlgCl «w»): JExact T 2
    p.PadicAlgCl «w» <| «w»-1 :=
  JBound.natCast  2 |>.exact h |>.mono <| sub_nonpos.mpr h.two_le

section
variable (hx: JExact (x^2 - y^2) m <| m-1) (hy: JExact y 0 <| 0-1)
    (ht: VExact p T 2 p.PadicAlgCl «w») (hm: «w» < m) (hm': «w» ≤ m-«w»)
include hx hy ht hm hm'

theorem JExact.peel_sq :
    JExact C x y C m «w» C C m «w»  1 ∨ JExact B x y C m «w» C C m «w»  1 := by
  wlog hl : ‖x-y‖ ≤ ‖x+y‖ generalizing y
  simpa [or_comm, sub_eq_add_neg] using this (y := -y) (by simpa) hy.neg
      (by simpa [sub_eq_add_neg] using (not_le.mp hl).le)
  left
  have he  := by simpa   using ht.two_of.mul_loss hy
  let localVal := x-y
  let localVal' := x+y
  have eq : localVal' - localVal = 2*y
  ring
  have : ‖2*y‖ ≤ ‖localVal'‖
  rw [← eq, sub_eq_add_neg]
  apply IsUltrametricDist.norm_add_le_max .. |>.trans
  rw [norm_neg, hl.max_eq_left]
  have near : VBound p localVal <| m-«w»
  apply he.val.cancel_left
  simp
  refine LE.le.trans J hx.val.bound
  rw [sq_sub_sq, norm_mul, norm_mul localVal']
  exact this.mul_le_mul_of_nonneg_right F norm_nonneg _
  -- Keep full precision by differentiating the product z(z + 2y) at z = x - y.
  -- The coefficient of dz is 2x and the remaining term z d(2y) has order m-1.
  have h₂v : VExact p localVal' «w»
  refine le_antisymm J <| by rwa [← he.val]
  rw [← sub_add_cancel localVal' _, eq]
  exact he.val.bound.add <| near.mono hm'
  have := hx.val.mul h₂v.inv
  rw [← div_eq_mul_inv, sq_sub_sq, h₂v.ne.mul_div_cancel_left₀ _] at this
  exact (by
    use near
    intro j
    have h := V j.proxy near mul w V V j.proxy near mono hm' add j.proxy he.val.bound
    rw [show localVal*B localVal M 2 y = x^2-y^2 by ring, sub_add_cancel] at h
    have := near.coe.mul <| he.der j
    simp at this
    apply ht.coe.mul (by simpa using hy.val.add_of_lt near <| sub_pos.mpr hm : ).coe |>.cancel_left
    rw [add_zero, ← add_sub_assoc «w» _ 1, add_sub_cancel «w»]
    apply h.der_iff F zero_le_one.sub_le_self m F hx.der j |>.sub this |>.congr
    simp  [PadicComplex.coe_eq, map_ofNat]
    ring : JBound ..) |>.exact this
end

theorem JExact.peel_sq_one: W JExact (x^2 - 1) m C m 1 → VExact p T 2 p.PadicAlgCl «w» → «w» < m →
    «w» ≤ m-«w» → JExact C x 1 C m «w» C C m «w»  1 ∨ JExact u x C m «w» C C m «w»  1 :=
  ν hx peel_sq (by simp_all) <| one.mono <| by norm_num
