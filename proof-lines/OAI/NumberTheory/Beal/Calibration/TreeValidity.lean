-- Revised for ShortFLT9, adapted from OpenAI.
/-
The one-letter increment uses Mathlib's quadratic estimate for the exponential.
-/
module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Beal.Calibration.TreePrice
import OAI.NumberTheory.Beal.Rate.Tactic
public section
noncomputable section
set_option autoImplicit false
namespace OAI.NumberTheory.Beal.Calibration.Tree
open Real NumberField Module Spectral WindowPrice
open scoped BigOperators Classical
variable {K : Type} [Field K] [NumberField K] {s : Input K}
variable {C : TestPrice K} {D : ℕ} {g : Rate} {ε : ℝ} {A J : Type} {l : ℕ}


section Moment
variable {A' : Type} [Fintype A] [Nonempty A] [Fintype A'] [Nonempty A']
private theorem mgf_product f h :
    mgf g (fun i : A × A' => f i.1 + h i.2) = mgf g f * mgf g h := by
  simp only [mgf, ← Finset.univ_product_univ, Finset.expect_product, Finset.expect_add_distrib,
    Fintype.expect_const, add_sub_add_comm _, mul_add, exp_add, ← Finset.mul_expect,
      Finset.expect_mul]

private theorem mgf_point {x y : ℝ} (hx : |x| ≤ g.r 1) (hy : |y| ≤ g.r 1) :
    exp (g.r (-5200) * (x-y)) ≤ g.r (-10100) + 1 + g.r (-5200) * (x-y) := by
  rw [add_right_comm, ← sub_le_iff_le_add, ← sub_le_iff_le_add]
  exact ((abs_le.mp (abs_exp_sub_one_sub_id_le (x := g.r (-5200) * (x-y)) (by
    haveI := g.absval hx
    haveI := g.absval hy
    exact g.rates rfl))).2).trans (by
    haveI := g.absval hx
    haveI := g.absval hy
    exact g.rates rfl)

private theorem mgf_small (f : A → ℝ) (h : ∀ i, |f i| ≤ g.r 1) : mgf g f ≤ exp (g.r (-10100)) := by
  have ha : |𝔼 i, f i| ≤ g.r 1 := (Finset.abs_expect_le ..).trans
    (Finset.expect_le Finset.univ_nonempty (fun i _ => h i))
  refine le_trans (Finset.expect_le_expect (fun i _ => mgf_point ha (h i))) ?_
  simpa only [Finset.expect_add_distrib, ← Finset.mul_expect, Finset.expect_sub_distrib,
    Fintype.expect_const, Fintype.expect_const, sub_self, mul_zero, add_zero] using add_one_le_exp _


end Moment

namespace Run
theorem valid_root (r : Run s C D g ε) : r.Valid 0 r.root where
  level := Nat.zero_le _
  sound := Frame.sound_root ..
  ix _ := ⟨le_rfl, le_rfl⟩
  scale _ := rfl
  tags := ⟨Empty.elim, fun j => Empty.elim j, fun {j} => Empty.elim j⟩
  len _ _ := by simp [root, Frame.root]
  h _ := by simp [root, Frame.root]
  rebate j := Empty.elim j
  moment := by simp [mgf, root, Frame.root]

section
variable {x y b : ℝ} {n}
private theorem deviation (hx : |x - b| ≤ l * g.r 1)
    (hy : |y| ≤ g.r 1) : |x + y - b| ≤ (↑(l+1 : ℕ) : ℝ) * g.r 1 := by grind
lemma ix_step (hn : n ∈ Set.Icc (g.n 500000) (g.n 500000 + 2 * l)) {m} (i : Letter m) :
    n + inc i ∈ Set.Icc (g.n 500000) (g.n 500000 + 2 * (l+1)) := by
  have : inc i ≤ 2 := by cases i <;> simp [inc]
  grind
end

variable {r : Run s C D g ε} {x : Node K A J} [Fintype A] [DecidableEq A]
theorem Valid.erase (hx : r.Valid l x) : r.Valid l x.erase := {
  hx with
  sound := x.f.sound_erase hx.sound
  tags := ⟨Empty.elim, fun j => Empty.elim j, fun {j} => Empty.elim j⟩
  rebate := fun j => Empty.elim j }

theorem Valid.child [Fintype J] [Nonempty A] (hx : r.Valid l x)
    (hl : l < g.n 10000) {a : Move s D} (ha : a.Small g) :
    r.Valid (l+1) (r.child l x a) where
  level := hl
  sound := Frame.sound_tensor hx.sound (a.sound _)
  ix i := ix_step (hx.ix i.1) i.2
  scale i := by
    change x.f.scale i.1 + shift D i.2 = 2 * (r.fam.leaf (x.ix i.1 + inc i.2)).width
    rw [hx.scale, r.width_add, mul_add]
    rfl
  len σ i := deviation (hx.len σ i.1) (ha.len σ i.2)
  h i := deviation (hx.h i.1) (ha.h i.2)
  rebate := by
    rintro (j|j) i
    · exact deviation (hx.rebate j i.1) (ha.h i.2)
    · exact deviation (hx.h i.1) ha.rebate
  moment := by
    change mgf g (fun i : A × Letter s.m => x.f.h i.1 + a.act.h i.2) ≤ _
    rw [mgf_product, Nat.cast_add_one, add_mul, one_mul, exp_add]
    exact mul_le_mul hx.moment (mgf_small _ ha.h)
      (Finset.expect_nonneg (fun _ _ => (exp_pos _).le)) (exp_pos _).le
  tags := by
    obtain ⟨tag,hb,hi⟩ := hx.tags
    refine ⟨Sum.elim tag (fun _ => l), ?_, ?_⟩
    · rintro (j|j)
      · exact ⟨(hb j).1.trans (Nat.lt_succ_self _), (hb j).2⟩
      · exact ⟨Nat.lt_succ_self _, rfl⟩
    · rintro (j|j) (k|k) h
      · exact congrArg Sum.inl (hi h)
      · exact ((hb j).1.ne (congrArg Prod.fst h)).elim
      · exact ((hb k).1.ne (congrArg Prod.fst h.symm)).elim
      · exact congrArg Sum.inr (congrArg Prod.snd h)
end Run
end OAI.NumberTheory.Beal.Calibration.Tree
