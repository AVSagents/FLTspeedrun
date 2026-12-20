module -- Revised for ShortFLT7, adapted from OpenAI.

public import OAI.NumberTheory.Beal.Rate.Ladder

/-! Internal ladder rounding lemmas for the rates tactic: signed upper bounds. -/

namespace OAI.NumberTheory.Beal.Rate.Ladder

open Real

@[expose] public section

/-- A signed ladder rung, zero or positive infinity. -/
inductive U where
  | pos (i : ℤ)
  | zero
  | neg (i : ℤ)
  | any
  deriving BEq, Repr, Inhabited

namespace U

/-- Upper bound denoted. -/
def B (s : Rate) (x : ℝ) : U → Prop
  | pos i => x ≤ L s i
  | zero => x ≤ 0
  | neg i => x ≤ -L s i
  | any => True

variable {s : Rate} {x y : ℝ}

theorem B.mono {u : U} (hy : u.B s y) (h : x ≤ y) : u.B s x := by
  cases u
  · exact h.trans hy
  · exact h.trans hy
  · exact h.trans hy
  · trivial

def le : U → U → Bool
  | any, any => true
  | any, _ => false
  | pos i, pos j => decide (i ≤ j)
  | pos _, any => true
  | pos _, _ => false
  | zero, neg _ => false
  | zero, _ => true
  | neg i, neg j => decide (j ≤ i)
  | neg _, _ => true

def max (u v : U) := if u.le v then v else u
def min (u v : U) := if u.le v then u else v

theorem B.weaken {u v : U} (h : u.B s x) (hl : u.le v = true) : v.B s x := by
  cases u <;> cases v <;> simp [le, B] at *
  · exact h.trans ((L_strictMono s).monotone hl)
  · exact h.trans (L_pos ..).le
  · exact h
  · exact h.trans ((neg_nonpos.mpr (L_pos ..).le).trans (L_pos ..).le)
  · exact h.trans (neg_nonpos.mpr (L_pos ..).le)
  · exact h.trans (neg_le_neg ((L_strictMono s).monotone hl))

variable {u v : U}

theorem B.min_same (hu : u.B s x) (hv : v.B s x) : (u.min v).B s x := by
  unfold min; split <;> assumption

theorem B.max_left (hu : u.B s x) : (u.max v).B s x := by
  unfold max
  split
  · exact hu.weaken ‹_›
  · exact hu

theorem B.max_right (hv : v.B s x) : (u.max v).B s x := by
  unfold max
  split
  · exact hv
  next h =>
    apply hv.weaken
    cases u <;> cases v <;> simp [le] at h ⊢ <;> exact h.le

def addMixed (i j : ℤ) : U :=
  if i < j then neg (j - 1) else if j < i then pos i else zero

theorem addMixed_B (s : Rate) (i j : ℤ) : B s (L s i + -L s j) (addMixed i j) := by
  unfold addMixed
  split
  · next h =>
      have h₁ := (L_strictMono s).monotone (show i ≤ j-1 by omega)
      have h₂ := L_gap s (show j-1 < j by omega)
      grind [B]
  split
  · exact add_le_of_nonpos_right (neg_nonpos.mpr (L_pos ..).le)
  · rw [show i = j by omega, add_neg_cancel]
    exact le_refl _

def add : U → U → U
  | any, _ => any
  | zero, y => y
  | pos _, any => any
  | pos i, zero => pos i
  | pos i, pos j => pos (Max.max i j + 1)
  | pos i, neg j => addMixed i j
  | neg _, any => any
  | neg i, zero => neg i
  | neg i, pos j => addMixed j i
  | neg i, neg j => neg (Max.max i j)

theorem B.add (hx : u.B s x) (hy : v.B s y) : (u.add v).B s (x+y) := by
  cases u
  case any => simp [U.add, B]
  case zero =>
    simpa only [U.add] using (hy.mono (show x+y ≤ y from add_le_of_nonpos_left hx))
  case pos i =>
    cases v
    case any => trivial
    case zero => exact (add_le_of_nonpos_right hy).trans hx
    case pos j =>
      simp only [U.add, B] at *
      have h := L_gap s (show Max.max i j < Max.max i j + 1 by omega)
      rw [two_mul] at h
      exact (add_le_add (hx.trans ((L_strictMono s).monotone (le_max_left ..)))
        (hy.trans ((L_strictMono s).monotone (le_max_right ..)))).trans h
    case neg j => exact (addMixed_B s i j).mono (add_le_add hx hy)
  case neg i =>
    cases v
    case any => trivial
    case zero => exact (add_le_of_nonpos_right hy).trans hx
    case pos j =>
      rw [add_comm]
      exact (addMixed_B s j i).mono (add_le_add hy hx)
    case neg j =>
      simp only [U.add, B] at *
      rcases le_total i j with h|h
      · rw [max_eq_right h]
        exact (add_le_of_nonpos_left (hx.trans (neg_nonpos.mpr (L_pos ..).le))).trans hy
      · rw [max_eq_left h]
        exact (add_le_of_nonpos_right (hy.trans (neg_nonpos.mpr (L_pos ..).le))).trans hx

/-- Product upper bound, assuming the left factor nonnegative and right bounded above.
Left lower bound supplied as a bound for its negative. -/
def mulNN (lx ux uy : U) : U :=
  if ux.le zero then zero  -- left zero
  else match uy with
    | any => any
    | pos j => match ux with
      | pos i => pos (i+j)
      | _ => any
    | zero => zero
    | neg j => match lx with
      | neg i => neg (i+j)
      | _ => zero

theorem mulNN_B {lx ux uy : U} (hx : 0 ≤ x)
    (l : lx.B s (-x)) (u : ux.B s x) (v : uy.B s y) :
    (mulNN lx ux uy).B s (x*y) := by
  unfold mulNN
  split
  · next h =>
      rw [le_antisymm (u.weaken h) hx, zero_mul]
      exact le_refl _
  cases uy
  case any => trivial
  case pos j =>
    cases ux
    case pos i =>
      exact ((mul_le_mul_of_nonneg_left v hx).trans
        (mul_le_mul_of_nonneg_right u (L_pos ..).le)).trans (L_add s _ _).ge
    all_goals trivial
  case zero => exact mul_nonpos_of_nonneg_of_nonpos hx v
  case neg j =>
    have h : x*y ≤ x * -L s j := mul_le_mul_of_nonneg_left v hx
    have hj := L_pos s j
    cases lx
    case neg i =>
      have hi : L s i ≤ x := neg_le_neg_iff.mp l
      rw [mul_neg] at h
      exact h.trans (neg_le_neg ((L_add s i j).le.trans
        (mul_le_mul_of_nonneg_right hi hj.le)))
    all_goals exact h.trans (mul_nonpos_of_nonneg_of_nonpos hx (neg_nonpos.mpr hj.le))

def mul (lx ux ly uy : U) : U :=
  if lx.le zero then mulNN lx ux uy
  else if ux.le zero then mulNN ux lx ly
  else (mulNN lx ux uy).max (mulNN ux lx ly)

theorem mul_B {lx ux ly uy : U}
    (h1 : lx.B s (-x)) (h2 : ux.B s x) (h3 : ly.B s (-y)) (h4 : uy.B s y) :
    (mul lx ux ly uy).B s (x*y) := by
  have hm (hx : x ≤ 0) : (mulNN ux lx ly).B s (x*y) := by
    rw [← neg_mul_neg]
    exact mulNN_B (neg_nonneg.mpr hx) (by rwa [neg_neg]) h1 h3
  unfold mul
  split
  · next h => exact mulNN_B (neg_nonpos.mp (h1.weaken h)) h1 h2 h4
  split
  · next h => exact hm (h2.weaken h)
  rcases le_total 0 x with hx|hx
  · exact (mulNN_B hx h1 h2 h4).max_left
  · exact (hm hx).max_right

/-- Reciprocal upper bound. -/
def inv (l u : U) : U :=
  match l with
  | neg i => pos (-i)
  | pos i =>
    match u with
    | neg _ => neg (-i)
    | zero => zero
    | _ => any
  | _ => if u.le zero then zero else any

theorem inv_B {l u : U} (h : l.B s (-x)) (h' : u.B s x) :
    (inv l u).B s x⁻¹ := by
  cases l
  case neg i =>
    have hi : L s i ≤ x := neg_le_neg_iff.mp h
    simp only [inv, B, L_neg]
    exact inv_anti₀ (L_pos ..) hi
  case pos i =>
    cases u
    case neg j =>
      have hp : 0 < -x := neg_pos.mpr (
        (show x ≤ -L s j from h').trans_lt (neg_neg_of_pos (L_pos ..)))
      simp only [inv, B, L_neg]
      have ht : (L s i)⁻¹ ≤ (-x)⁻¹ := inv_anti₀ hp h
      simpa only [inv_neg, neg_neg] using neg_le_neg ht
    case zero => exact inv_nonpos.mpr h'
    all_goals trivial
  all_goals
    simp only [inv]
    split
    · next h => exact inv_nonpos.mpr (h'.weaken h)
    · trivial

/-- Nonpositive difference test. For bounds `u` on x and `v` on −y.
Must avoid addition rounding loss; add nonpositive iff sum. -/
def nonpos (u v : U) : Bool := (u.add v).le zero

theorem B.nonpos (hx : u.B s x) (hy : v.B s (-y)) (h : nonpos u v) : x ≤ y :=
  sub_nonpos.mp ((hx.add hy).weaken h)

def negative (u : U) : Bool :=
  match u with
  | neg _ => true
  | _ => false

theorem B.negative (hx : u.B s x) (h : u.negative) : x < 0 := by
  cases u <;> simp [U.negative] at h
  exact lt_of_le_of_lt hx (neg_neg_of_pos (L_pos ..))

end U
end

end OAI.NumberTheory.Beal.Rate.Ladder
