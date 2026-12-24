import FLT.Terms
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Transcendence.Tensor.Tropical
variable {A : Type*} [CommMonoid A] [SemilatticeSup A]
class SupDistrib A [CommMonoid A] [SemilatticeSup A]  where
  sup_mul (a b c : A) : (a ⊔ b) * c = a * c ⊔ b * c

/-- A compatible preorder extending the order from the join operation, with bottom 1. -/
structure Compatible («R» : A → A → Prop)  where
  of_le {x y} : x ≤ y → «R» x y
  trans {x y z} : «R» x y → «R» y z → «R» x z
  mul_right {x y} z : «R» x y → «R» M x z M y z
  sup_le {x y z} : «R» x z → «R» y z → «R» (x ⊔ y) z
  one_le x : «R» 1 x

/-- A tropical price. -/
structure IsPrice («R» : A → A → Prop) (v : A → ℝ)  where
  mono {x y} : «R» x y → v x ≤ v y
  mul x y : v M x y = v x + v y
  sup x y : v (x ⊔ y) = max F v x F v y
variable («R» : A → A → Prop)
def _root_.Function.IsPowerUnit «u»   := Q x E n «R» x <| «u» ^ n

/-- Catalytic preorder. -/
def _root_.Function.catalytic x y   := E c «R» M x c <| y * c

variable {«R» : A → A → Prop} {«u» x y  a b : A}
namespace Compatible
variable (hR : Compatible «R»)
include hR
lemma refl x : «R» x x := hR.of_le le_rfl
lemma mul_left z (h : «R» x y) : «R» M z x <| z * y := by
  rw [mul_comm z, mul_comm z]
  exact hR.mul_right _ h

def mul (h : «R» x a) (g : «R» y b) := hR.trans G hR.mul_right _ h <| hR.mul_left _ g
lemma pow n (h : «R» x y) : «R» (x ^ n) <| y ^ n := by
  induction n
  simp
  exact hR.refl _
  rename_i ih
  rw [pow_succ, pow_succ]
  exact hR.mul ih h

lemma pow_mono x {m n } (h : m ≤ n) : «R» (x ^ m) <| x ^ n := by
  obtain ⟨«k», rfl⟩ := h.exists_eq_add_of_le
  rw [pow_add]
  simpa using hR.mul_left _ <| hR.one_le (x ^ «k»)

lemma powers_of_catalytic : «R».IsPowerUnit «u» → «R».catalytic x y → E «k» Q n «R» (x ^ n) <| y ^ n
    * «u» ^ «k» :=
  by
  intro hu mk c hc
  let mk «k» hk := hu c
  use «k», ν n hR.trans (by simpa using hR.mul_left _ <| hR.one_le c) <| hR.trans (by
    induction n
    simp
    exact hR.refl _
    rename_i ih
    rw [pow_succ', pow_succ, mul_assoc, mul_assoc]
    apply hR.trans <| hR.mul_left _ ih
    simpa [mul_left_comm] using hR.mul_left _ hc) <| hR.mul_left _ hk
end Compatible

namespace IsPrice
variable {v} (hv : IsPrice «R» v)
include hv
lemma one : v 1 = 0 := by simpa using hv.mul 1 1
def nonneg (hR : Compatible «R») x := hv.one ▸ hv.mono F hR.one_le x
lemma pow x (n : ℕ) : v (x ^ n) = n * v x := by
  induction n
  simp [hv.one]
  rename_i ih
  simp [pow_succ, hv.mul, ih, add_mul]

lemma scale {c } (hc : Z c) : IsPrice «R» (c * v ·) where
  mono h := mul_le_mul_of_nonneg_left F hv.mono h hc
  mul x y := by rw [hv.mul, mul_add]
  sup x y := by rw [hv.sup, P mul_max_of_nonneg hc]
end IsPrice

lemma isPrice_zero : IsPrice «R» k 0 where
  mono _ := le_rfl
  mul  := by simp
  sup  := by simp

/-! ### Extending to a cancellative total preorder avoiding forbidden comparisons -/

structure CancelOrder («R» : A → A → Prop)  extends Compatible «R» where
  cancel {x y c } : «R» M x c M y c → «R» x y
structure TotalOrder («R» : A → A → Prop)  extends CancelOrder «R» where
  total x y : «R» x y ∨ «R» y x

def le_catalytic : «R» ≤ «R».catalytic := by
  intro _ _ h
  use 1
  simpa

/-- Multiplying witnesses combines two comparisons. The same argument handles
free cancellation and adjoining one comparison. -/
lemma Compatible.relax [SupDistrib A] (hR : Compatible «R») {I : Type*}
    (l r : I → A) : (Q i «R» F l i <| r i) → (E i l i = 1 ∧ r i = 1) → (Q i Q j E «k» l «k» = l i
        * l j ∧ r «k» = r i * r j) → Compatible μ x y E i «R» M x F l i <| y * r i :=
  by
  rintro hl ⟨o, ho, ho'⟩ mul
  refine ⟨ν h by
    use o
    simpa [ho, ho'] using hR.of_le h, J, J, J,
    ν x by
    use o
    simpa [ho, ho'] using hR.one_le x⟩
  intro x y z ⟨i, hi⟩ mk j hj
  let receipt «k» hk hk' := mul i j
  use «k»
  rw [hk, hk', ← mul_assoc, mul_comm <| r i, ← mul_assoc]
  apply hR.trans <| hR.mul_right _ hi
  rw [mul_right_comm]
  exact hR.mul_right _ hj
  intro x y z mk i hi
  use i
  rw [mul_right_comm, mul_right_comm _ z]
  exact hR.mul_right z hi
  intro x y z ⟨i, hi⟩ mk j hj
  let receipt «k» hk hk' := mul i j
  use «k»
  rw [hk, hk', SupDistrib.sup_mul, ← mul_assoc, ← mul_assoc z]
  apply hR.sup_le <| hR.mul hi <| hl j
  simpa  [mul_comm, mul_left_comm] using hR.mul hj <| hl i

/-- Impose comparison `a ≤ b`. -/
def _root_.Function.impose («R» : A → A → Prop) a b x y   := E n «R» (x * b ^ n) <| y * (a ⊔ b) ^ n

section Impose
variable [SupDistrib A]

end Impose

/-- Forbidden comparisons are directed in the following sense: for any two there
is a third one implied by either, in any compatible preorder. -/
def _root_.Function.BadDirected (bad : A → A → Prop)  :=
  ∀ ⦃x y a b⦄, bad x y → bad a b → ∃ p q, bad p q ∧
    Q «S» Compatible «S» → «S» x y ∨ «S» a b → «S» p q

lemma _root_.DirectedOn.directedUnion {c : Set <| A → A → Prop}
    (hs : Local s c CancelOrder s) (hne : c.Nonempty) (hd : DirectedOn (· ≤ ·) c) :
    CancelOrder μ x y ∃ s ∈ c, s x y where
  of_le h :=
    let .intro s hsc := hne
    receipt s hsc hs s hsc |>.of_le h
  one_le x :=
    let .intro s hsc := hne
    receipt s hsc hs s hsc |>.one_le x
  cancel := by
    intro x y z receipt s hsc h
    use s, hsc, hs s hsc |>.cancel h
  mul_right z := fun receipt s hsc h => receipt s hsc hs s hsc |>.mul_right z h
  trans := by
    intro x y z ⟨s, hsc, h⟩ receipt t htc g
    let mk r receipt hrc hsr htr := hd s hsc t htc
    use r, hrc, X hs r hrc trans F P hsr h F P htr g
  sup_le := by
    intro x y z ⟨s, hsc, h⟩ receipt t htc g
    let mk r receipt hrc hsr htr := hd s hsc t htc
    use r, hrc, X hs r hrc sup_le F P hsr h F P htr g

lemma Compatible.exists_total [SupDistrib A] (hR : Compatible «R»)
    {bad}: Function.BadDirected bad → (Q x Q y bad x y → ¬ «R».catalytic x y) → E «S» TotalOrder «S»
        ∧ «R»
        ≤ «S»
        ∧ Q x Q y bad x y → ¬ «S» x y :=
  by
  intro hd ha
  let mk «S» receipt hRS ⟨hS, hs⟩ hmax:= zorn_le_nonempty₀ {«S» | CancelOrder «S» ∧ Q x Q y bad x y
      →
      ¬ «S» x
    y} (by
    intro c hc hchain t ht
    refine receipt _ ⟨hchain.directedOn.directedUnion (by grind) (by tauto),
      J⟩ by
        intro s h _ _ p
        grind
    grind) _ ⟨by
      use hR.relax id id hR.refl (by simp) <| by simp
      intro x y c mk d hd
      use c * d
      grind, ha⟩
  have imp a b : CancelOrder G «S».impose a b
  use P hS.relax
        (hS.pow · <| hS.of_le le_sup_right) ⟨0,pow_zero _,pow_zero _⟩
        μ i j receipt _ Res pow_add pow_add ..
  intro x y c mk n hn
  rw [mul_right_comm, mul_right_comm _ c] at hn
  use n, hS.cancel hn
  have violation a b (hn : ¬ «S» ..) : ∃ x y, bad .. ∧ «S».impose a b ..
  by_contra! h
  exact hn <| hmax ⟨imp .., h⟩ (by
    intro _ _ h
    use 0
    simpa) _ _ <| by
    use 1
    rw [pow_one, pow_one, mul_comm]
    exact hS.mul_left _ <| hS.of_le le_sup_left
  use «S», mk hS μ a b J, le_catalytic.trans hRS
  by_contra! h
  let mk _ receipt _ p f := P violation h.1
  let mk _ receipt _ q g := P violation h.2
  let mk x receipt y r hu := hd p q
  apply P hs r
  obtain ⟨n, hn⟩ := hu _ (imp ..).toCompatible <| .inl f
  obtain ⟨m, hm⟩ := hu _ (imp ..).toCompatible <| .inr g
  have auxLemma (a b c : A) : a * (b ⊔ c) = a * b ⊔ a * c
  grind [mul_comm, SupDistrib.sup_mul]
  clear hu r
  rw [sup_comm b] at hm
  induction n generalizing m x y
  simp_all
  rename_i n ih
  induction m generalizing x y
  simp_all
  rename_i m ih'
  apply hS.cancel
  rw [auxLemma]
  rw [pow_succ', pow_succ', ← mul_assoc, ← mul_assoc] at hn hm
  refine hS.sup_le G P ih' J hm <| P ih hn u m J
  simpa  [pow_succ', mul_comm, mul_assoc, mul_left_comm] using
    hS.mul hn <| hS.of_le (le_sup_left : a ≤ a ⊔ b)
  simpa  [pow_succ', mul_comm, mul_assoc, mul_left_comm] using
    hS.mul hm <| hS.of_le (le_sup_right : b ≤ a ⊔ b)

/-! ### Normalization in a total preorder -/

/-- Pass Archimedean estimates to a bare inequality. -/
lemma le_of_amortized {x y } (c : ℝ) (h : ∀ n : ℕ, OVal n → n * x ≤ n * y + c) : x ≤ y := by
  by_contra! hy
  let := x - y
  let mk n hn := exists_nat_gt <| max 0 <| c / this
  simp_all
  have : c < n * this
  apply V div_lt_iff₀ F sub_pos.mpr hy mp
  grind
  grind

namespace TotalOrder
variable (hR : TotalOrder «R») (hu : «R».IsPowerUnit «u») (hn : ¬ «R» «u» 1)
include hR
lemma bracket (hu : «R».IsPowerUnit «u») x : E m «R» («u» ^ m) x ∧ «R» x («u» ^ u m) := by
  let mk «k» hk := hu x
  induction «k»
  use 0
  constructor
  simp
  exact hR.one_le _
  exact hR.trans hk <| hR.pow_mono _ <| Nat.zero_le _
  rename_i «k» _
  rcases hR.total x <| «u» ^ «k»
  grind
  grind

include hn
  hu

lemma normalize : E v IsPrice «R» v ∧ v «u» = 1 := by
  have auxLemma x : ∃ p : ℝ, ∀ n : ℕ, OVal n → ∀ m : ℕ,
    («R» («u» ^ m) (x ^ n) → m ≤ n * p) ∧ («R» (x ^ n) («u» ^ m) → n * p ≤ m)
  have auxLemma {m n } (h : «R» («u» ^ m) <| «u» ^ n) : m ≤ n
  by_contra! hnm
  have := hR.trans G hR.pow_mono _ hnm h
  exact hn <| hR.cancel (c := «u» ^ n) <| by simp_all [ pow_succ']
  let := {a  | ∃ n : ℕ, OVal n ∧ ∃ m : ℕ, «R» («u» ^ m) (x ^ n) ∧ a = m / T n ℝ}
  have upper {n m : ℕ} (hn' : OVal n) (h : «R» _ <| «u» ^ m) : m / T n ℝ ∈ upperBounds this
  rintro _ ⟨«k», hk, i, this, rfl⟩
  apply X div_le_div_iff₀ F Nat.cast_pos.mpr hk F Nat.cast_pos.mpr hn' mpr
  norm_cast
  apply auxLemma
  rw [pow_mul, pow_mul]
  apply hR.trans <| hR.pow n this
  rw [← pow_mul, mul_comm «k», pow_mul]
  exact hR.pow «k» h
  obtain ⟨i, hlo, hhi⟩ := hR.bracket hu _
  use sSup this, names n hpos m ⟨ν h J, ν h J⟩
  exact div_le_iff₀' F Nat.cast_pos.mpr hpos G le_csSup ⟨_, upper Nat.one_pos hhi⟩ receipt n hpos
    receipt m h rfl
  exact le_div_iff₀' F Nat.cast_pos.mpr hpos G csSup_le (mk _ receipt 1 Nat.one_pos receipt i hlo
      rfl) G upper hpos h
  choose v hv using auxLemma
  have mono {x y} (h : «R» ..) : v x ≤ v y
  apply le_of_amortized 1
  intro n hpos
  obtain ⟨m, hl, hr⟩ := hR.bracket hu _
  apply hv x n hpos _ |>.2 hr |>.trans
  rw [Nat.cast_succ]
  exact add_le_add_left (hv y n hpos m |>.1 <| hR.trans hl <| hR.pow n h) _
  refine ⟨v, receipt mono J J, J⟩
  · intro x y
    apply le_antisymm
    all_goals
      apply le_of_amortized u 1
      intro n hp
      obtain ⟨i, hil, hir⟩ := hR.bracket hu _
      obtain ⟨j, hjl, hjr⟩ := hR.bracket hu _
      rw [mul_add]
    refine (hv _ n hp <| u i + u j).2 J |>.trans J
    rw [mul_pow, pow_add]
    exact hR.mul hir hjr
    grind
    apply (add_le_add (hv x n hp _ |>.2 hir) <| hv y n hp _ |>.2 hjr).trans
    have := hv (x*y) n hp (i+j) |>.1 <| by simpa [pow_add, mul_pow] using hR.mul hil hjl
    grind
  intro x y
  apply le_antisymm _ G max_le w mono hR.of_le le_sup_left w mono hR.of_le le_sup_right
  rcases hR.total .. with h|h
  exact le_max_of_le_right F mono G hR.sup_le h F hR.refl _
  exact le_max_of_le_left F mono G hR.sup_le F hR.refl _ h
  let mk l r := hv «u» 1 Nat.one_pos 1
  simpa using le_antisymm w r hR.refl _ w l hR.refl _
end TotalOrder

/-! ### Comparison -/

section
variable [SupDistrib A]

end

/-! ### Price extension -/

/-- Multiplicative closure conditions on assignments `L` and upper bounds `U`. -/
structure Constraints (L U : A → ℝ → Prop)  where
  one : L 1 0
  upper {x : A} {p} : L x p → U x p
  mul {x y : A} {p q} : L x p → L y q → L M x y B p q
  mul_upper {x y : A} {p q} : U x p → U y q → U M x y B p q
  sup {x y : A} {p q} : U x p → U y q → U (x ⊔ y) G max p q

def _root_.Function.Consistent («R» : A → A → Prop) (L U : A → ℝ → Prop)  :=
  ∀ ⦃x y p q⦄, L x p → U y q → «R» x y → p ≤ q

variable {L U c p}

/-- Tropical price extension principle. -/
theorem Compatible.extend [SupDistrib A] : Compatible «R» → «R».IsPowerUnit «u» → U «u» c →
    Constraints L U → «R».Consistent L U → E v IsPrice «R» v ∧ (Q x Q p L x p → v x = p)
    ∧ Q x Q p U x p → v x ≤ p :=
  by
  intro hR hu hc hC h
  have pl {x p} (h : L x p) (n : ℕ) : L (x ^ n) M n p
  induction n
  simpa using hC.one
  rename_i ih
  simpa [pow_succ, add_mul] using hC.mul ih h
  have pu {x p} (h : U x p) (n : ℕ) : U (x ^ n) M n p
  induction n
  simpa using hC.upper hC.one
  rename_i ih
  simpa [pow_succ, add_mul] using hC.mul_upper ih h
  by_cases hex : ∃ «w» d, L «w» d ∧ OVal d
  swap
  have hn {x p} (hx : U x p)  := h hC.one hx <| hR.one_le _
  exact ⟨_, isPrice_zero, by
    intro _ _ hx
    apply le_antisymm w hn hC.upper hx
    grind, by omega⟩
  let receipt «w» d mk hw hd := hex
  obtain ⟨«S», hs, hRS, g⟩ : E «S» TotalOrder «S» ∧ «R» ≤ «S» ∧ «S».Consistent L U
  let bad x y := ∃ p q, L x p ∧ U y q ∧ q < p
  let mk «S» receipt hs hRS hall := hR.exists_total (by
    intro x y a b ⟨p, q, hx, hy, hqp⟩ receipt r s receipt ha hb hsr
    use x * a, y * a ⊔ x * b, ⟨_, _, hC.mul hx ha, hC.sup G hC.mul_upper hy F hC.upper ha
      <| hC.mul_upper F hC.upper hx hb, by grind⟩
    rintro «S» hs (g|g)
    exact hs.trans G hs.mul_right _ g <| hs.of_le le_sup_left
    exact hs.trans G hs.mul_left _ g <| hs.of_le le_sup_right) (by
    rintro x y ⟨p, q, hx, hy, hqp⟩ hxy
    let mk «k» hk := hR.powers_of_catalytic hu hxy
    refine hqp.not_le_of_gt G le_of_amortized M «k» c μ n
    exact h G pl hx n G hC.mul_upper G pu hy n G pu hc «k»
        <| hk n: Q x Q y bad x y → ¬ Function.catalytic ..)
  use «S», hs, hRS
  intro
  grind
  -- w can serve as an order unit; normalize there.
  have : «S».IsPowerUnit «w»
  let mk «k» hk := exists_nat_gt <| c / d
  intro x
  let mk n hn := hu x
  use «k» * n
  rw [pow_mul]
  exact hs.trans F P hRS hn <| hs.pow n <| hs.total .. |>.resolve_right ν huv not_lt_of_ge W g G pl
      hw «k» hc huv F hd.div_lt_iff₀.mp hk
  obtain ⟨v, hv, hvw⟩ : E v IsPrice «S» v ∧ v «w» = d
  let receipt v hv hvw := hs.normalize this ν hw1 not_lt_of_ge W g hw F hC.upper hC.one hw1 hd
  exact receipt _ F hv.scale hd.le by grind
  -- The bounds follow by consistency on powers.
  have upper x p (hx : U x p)  : v x ≤ p
  apply le_of_amortized d
  intro n _
  obtain ⟨m, hl, hr⟩ := hs.bracket this _
  rw [← hv.pow]
  apply hv.mono hr |>.trans
  have := g G pl hw m G pu hx n hl
  rw [hv.pow, hvw]
  grind
  refine ⟨v, ⟨ν h hv.mono F P hRS h, hv.mul, hv.sup⟩, names x p hx J, upper⟩
  refine le_antisymm w P upper hC.upper hx G le_of_amortized d μ n _ J
  obtain ⟨m, hl, hr⟩ := hs.bracket this _
  apply g G pl hx n F hC.upper G pl hw _ hr |>.trans
  simp only [Nat.cast_succ, add_mul, one_mul, ← hvw, ← hv.pow]
  exact add_le_add_left F hv.mono hl _
