import FLT.Terms
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Transcendence.Schanuel.Cube
open Finset
  Classical BigOperators
abbrev Vec := EuclideanSpace ℝ <| Fin 2

/-- Half-open grid. -/
def _root_.Nat.cubeGrid (ι : Type) [Fintype ι] (n : ℕ) : Finset <| ι → ℕ := Fintype.piFinset n.range

/-- Closed grid. -/
def _root_.Nat.cubeBox ι [Fintype ι] n   := Nat.cubeGrid ι u n

/-- Unit direction, with arbitrary step length. -/
def _root_.Nat.cubeStep {ι : Type} : ι → ℕ → ι → ℕ := names i «k» j if j = i then «k» else 0

variable {ι : Type}
variable (i : ι)
@[simp] lemma step_self «k» : Nat.cubeStep i «k» i = «k» := ite_eq_left rfl

variable [Fintype ι] {m n : ℕ} {x y }
lemma mem_grid : x ∈ n.cubeGrid ι ↔ Q i x i < n := by simp [Nat.cubeGrid]
lemma mem_box : x ∈ n.cubeBox ι ↔ Q i x i ≤ n := by simp [Nat.cubeBox, mem_grid]
section
variable (hn : OVal n)
include hn
lemma _root_.LT.lt.grid_nonempty : V n.cubeGrid ι Nonempty := mk 0 mem_grid.mpr hn
end
lemma zero_box n : 0 ∈ Nat.cubeBox ι n := mem_grid.mpr n.succ_pos
section
variable (hx : x ∈ n.cubeGrid ι)
include hx
lemma _root_.Membership.mem.grid_unit_step i : x + Nat.cubeStep i 1 ∈ n.cubeBox ι :=
  mem_box.mpr ν j Nat.add_le_add_left (by
    grind [Nat.cubeStep] : Nat.cubeStep .. ≤ 1) _ R mem_grid.mp hx j
end
open Function

variable (v : ι → Vec)
/-- Position for a grid with `n` steps per axis. -/
def _root_.Function.cubePos (n : ℕ) (x : ι → ℕ)  := S i cap T F x i ℝ n • v i
def _root_.Function.extent  := S i ‖v i‖
lemma pos_add n x y : v.cubePos n B x y = v.cubePos n x + v.cubePos n y := by
  simp [Function.cubePos, add_div, add_smul, sum_add_distrib]

-- 36
lemma pos_step n i «k» : v.cubePos n G Nat.cubeStep i «k» = cap T «k» ℝ  n • v i := by
  rw [Function.cubePos, sum_eq_single i]
  simp
  simp_all [Nat.cubeStep]
  simp

lemma _root_.Membership.mem.norm_pos (hx : x ∈ m.cubeBox ι) n : ‖v.cubePos n x‖ ≤ m/n * v.extent :=
    by
  apply norm_sum_le .. |>.trans
  rw [Function.extent, mul_sum]
  refine sum_le_sum μ i _ J
  simp [norm_smul]
  gcongr
  exact mem_box.mp hx i

section Cells
variable {b }
/-- Cell index with bin length `b`. -/
def _root_.Nat.cubeCell (b : ℕ) (x : ι → ℕ) : ι → ℕ := (x · / b)
variable (hb : OVal b)
include hb
lemma _root_.LT.lt.cell_box : x ∈ Nat.cubeBox ι M n b → b.cubeCell x ∈ n.cubeBox ι := ν hx
    mem_box.mpr ν i by
  apply V Nat.div_le_div_right G mem_box.mp hx i trans
  simp_all

end Cells

/-! ### Parameters for the two meshes -/

/-- A dyadic length. -/
structure Batch where
  n : ℕ
  pow : E «k» n = eK «k»
  two_le : 2 ≤ n

variable (r b : Batch)
/-- Reciprocal length. -/
def Batch.h  := (r.n:ℝ)⁻¹

/-- Side in cells for the anchor grid (we allow an extra cell). -/
def Batch.side  := r.n*r.n

/-- Side in steps for the tile grid. A cell has `b.n` steps per side. -/
def _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.cubeN  := r.side * b.n

/-- Smoothing length (for the lower bound). -/
def _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.cubeL  := r.n * b.n

/-- Trimmed side, after removing a strip to allow smoothing. -/
def _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.cubeCore  := r.cubeN b - r.cubeL b
lemma Batch.pos : OVal r.n := by have := r.two_le; omega
lemma Batch.pos_real : OVal T r.n ℝ := Nat.cast_pos.mpr r.pos

lemma Batch.hpos : OVal r.h := inv_pos.mpr r.pos_real
lemma Batch.h_le : r.h ≤ 1 :=
  inv_le_one_of_one_le₀ <| by exact_mod_cast r.pos
def Batch.side_pos := Nat.mul_pos r.pos r.pos
lemma Batch.inv_side : (r.side:ℝ)⁻¹ = r.h^2 := by simp [Batch.side, Batch.h, sq]
lemma Batch.n_mul_h : r.n * r.h = 1 := r.pos_real.ne'.mul_inv_cancel₀
lemma N_pos : OVal r.cubeN b := Nat.mul_pos r.side_pos b.pos
lemma L_pow : E «k» r.cubeL b = eK «k» := by
  let mk i hi := r.pow
  let mk j hj := b.pow
  use i+j
  simp_all [Batch.cubeL, pow_add]

lemma n_le_N : b.n ≤ r.cubeN b := r.side_pos.le_mul_of_pos_left _
lemma twice_L_le : 2 * r.cubeL b ≤ r.cubeN b := by
  rw [Batch.cubeN, Batch.side, mul_assoc]
  exact r.two_le.mul_le_mul_right _

lemma core_le : r.cubeCore b ≤ r.cubeN b := Nat.sub_le ..
lemma core_twice : r.cubeN b ≤ 2*r.cubeCore b := by grind [twice_L_le, Batch.cubeCore]
lemma core_L : r.cubeCore b + r.cubeL b = r.cubeN b := by grind [twice_L_le, Batch.cubeCore]
lemma L_div_N : r.cubeL b/ r.cubeN b = r.h := by
  have : Batch.cubeN .. = r.n * r.cubeL b := mul_assoc ..
  rw [this, Nat.cast_mul, div_mul_eq_div_div_swap,
    div_self <| by exact_mod_cast Nat.mul_pos r.pos b.pos |>.ne', one_div]
  rfl

lemma cell_div_N : b.n/ r.cubeN b = r.h^2 := by
  rw [Batch.cubeN, Nat.cast_mul, div_mul_eq_div_div_swap, b.pos_real.ne'.div_self, one_div,
      r.inv_side]

def _root_.Nat.batchOf («k» : ℕ) : Batch := receipt eK  u «k» (by simp) by grind

open Filter Topology

/-! ### Sites

The boundary (anchors plus remote test points) depends only on `r` and
will be fixed before `b` gets large. -/

abbrev _root_.Nat.BP ι [Fintype ι] n := ↥ G Nat.cubeBox ι n
def boxZero : n.BP ι := mk 0 zero_box _
instance boxPointNonempty : Nonempty ↥ G Nat.cubeBox ι n := .intro boxZero
def _root_.Function.cubeClip n x   :=
  if h : x ∈ Nat.cubeBox ι n then .«mk» x h else boxZero
@[simp] lemma clip_val (x : n.BP ι) : x.val.cubeClip n = x := by simp [Function.cubeClip]

variable (ι)
abbrev _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.Cell  := r.side.BP ι
abbrev Corner := Nat.BP ι 1
abbrev _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.cubeBoundary  := Nat.BP ι u r.side
    ⊕ Option ι
abbrev _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.Hidden  := Nat.BP ι F r.cubeN b
abbrev _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.cubeTile  := ↥ G Nat.cubeGrid ι F
    r.cubeN b
abbrev _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.Sites  := r.cubeBoundary ι ⊕
    r.Hidden ι b
variable {ι}
def _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.cubeAnchor (x : ι → ℕ) :
    r.cubeBoundary ι := .inl F x.cubeClip _
def _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.cubeFar (i : ι) : r.cubeBoundary ι :=
    .inr <| some i

/-- Reference placement. -/
def _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.refPos (v : ι → Vec) : r.cubeBoundary
    ι → Vec
  | .inl x => v.cubePos r.side x.val
  | .inr <| some i => T r.n ℝ • v i
  | .inr none => EuclideanSpace.single 0 1

variable {r b}
lemma ref_anchor v : x ∈ Nat.cubeBox ι u r.side → r.refPos v F r.cubeAnchor x = v.cubePos r.side x
    := by simp_all [Batch.cubeAnchor,
        Batch.refPos, Function.cubeClip]
variable (c : r.Cell ι) (z : Corner ι)
/-- Legs of the corner label. -/
def _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.Cell.pins := r.cubeAnchor <| c.val +
    z.val

-- 103
lemma pins_mem :
    c.val + z.val ∈ Nat.cubeBox ι u r.side := mem_box.mpr ν i Nat.add_le_add G mem_box.mp
        c.property i <| mem_box.mp z.property i

abbrev _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.Cell.cubePosts b (c : r.Cell ι) :=
    Corner ι ⊕ {x : r.Hidden ι b // b.n.cubeCell x.val = c.val}

/-- Legs of a full scaffold label. -/
def _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.Cell.cubeSpan b (c : r.Cell ι) :
    c.cubePosts b → r.Sites ι b
  | .inl z => .inl F c.pins z
  | .inr x => .inr x.val

/-- The grid stencil. -/
def place : r.cubeTile ι b → ι → r.Hidden ι b := μ x i mk _ x.property.grid_unit_step i
