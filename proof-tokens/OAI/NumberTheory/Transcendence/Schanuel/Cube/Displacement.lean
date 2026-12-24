import OAI.NumberTheory.Transcendence.Schanuel.CAT.Basic
import OAI.NumberTheory.Transcendence.Schanuel.Cube.Grid
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Transcendence.Schanuel.Cube
open Finset CAT
  Classical BigOperators RealInnerProductSpace unitInterval
variable {ι} [Fintype ι]
structure Frame (v : ι → Vec) r b t («X» : Type) [MetricSpace «X»] where
  m : ℕ
  m_le : m ≤ Batch.cubeN r b
  twice : r.cubeN b ≤ 2*m
  g : (ι → ℕ) → «X»
  «F» : ι → «X»
  tol : r.h ≤ t
  axis : Local x F m.cubeGrid ι Q i r.cubeN b * dist F g x F g B x G Nat.cubeStep i 1 ≤ ‖v i‖ + t
  geo : Local x F m.cubeBox ι Q i |dist F g x F «F» i - dist G v.cubePos F r.cubeN b x (T r.n ℝ • v
      i)| ≤ t
  span : Q i Q j r.h * dist F «F» i F «F» j ≤ dist F v i F v j + t

namespace Frame
variable {v : ι → Vec} {r b t «X»} [MetricSpace «X»]
  (D : Frame v r b t «X») {x} (i j)
lemma m_pos : OVal D.m := by grind [D.twice, N_pos]
section
variable (v ) (i : ι) (t : ℝ)
def _root_.Function.frameReach := ‖v i‖ + t * v.extent + t*t
def _root_.Function.frameErr := t * (v.frameReach i t + v.frameReach i t) + t * v.extent^2
end
def pot i x   := r.h * dist F D.g x F D.F i ^ 2

-- Include a constant to absorb the large offset.
def _root_.Function.trend (v : ι → Vec) r b i x   :=
  r.h * ‖ T r.n ℝ • v i‖^2 - 2*⟪v.cubePos G Batch.cubeN r b x, v i⟫

/-- Scaled progress towards `F j` in step `i`. -/
def progress i j x   := r.cubeN b * (D.pot j x - D.pot j B x G Nat.cubeStep i 1)

def _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.time (r b : Batch) : I :=
  by
  use r.h / r.cubeN b
  use r.hpos.le.div_nonneg <| by positivity, div_le_one_of_le₀ (r.h_le.trans <| by
    exact_mod_cast N_pos ..) <| by positivity

lemma n_mul_time r b : r.cubeN b * T G Batch.time r b ℝ = r.h :=
  by
  apply mul_div_cancel₀
  exact_mod_cast N_pos .. |>.ne'

variable [Space «X»]
section
variable (x : ι → ℕ)
/-- Replacement sites: points on reference chords. -/
def y i   := Set.Elem.cATChord F D.g x F D.F i F r.time b

/-- Loss from replacement (scaled displacement). -/
def loss i   := r.cubeN b * dist F D.g B x G Nat.cubeStep i 1 G D.y x i

/-- Pairwise distances, scaled back up. -/
def pair i j   := r.cubeN b * dist G D.y x i G D.y x j
end

def _root_.Function.lossBound (v : ι → Vec) i t   :=
  Real.sqrt <| (‖v i‖ + t)^2 + v.frameReach i t^2 - 2*‖v i‖^2 + 4*v.frameErr i t

def skew i j x   :=
  D.progress i i x + D.progress j j x - D.progress i j x - D.progress j i x

def _root_.Function.pairBound (v : ι → Vec) i j t   :=
  let := dist F v i <| v j
  B this t^2 - this^2 + 2*t*B this t + 2*B this t*(v.lossBound i t + v.lossBound j t) +
    8*(v.frameErr i t + v.frameErr j t)

/-- Geometric error budget for the stencil at x. -/
def bill x   := S i D.loss x i + S i S j (D.pair x i j - dist F v i F v j)^2
lemma loss_le_bill x: S i D.loss x i ≤ D.bill x:= le_add_of_nonneg_right
    <| by positivity

def bill_nonneg x :=
  sum_nonneg (k k by unfold loss; positivity) R D.loss_le_bill x

def _root_.Function.billBound (v : ι → Vec) t   := S i v.lossBound i t + S i S j v.pairBound i j t
lemma bill_avg : 𝔼 x ∈ D.m.cubeGrid ι, D.bill x ≤ v.billBound t := by
  have hr := r.hpos
  have ht := hr.trans_le D.tol
  have reach i {x} : x ∈ D.m.cubeBox ι → r.h * dist F D.g x F D.F i ≤ v.frameReach i t ∧
    |D.pot i x - v.trend r b i x| ≤ v.frameErr i t
  intro hx
  let «u» := v.cubePos F r.cubeN b x
  let a := dist «u» <| T r.n ℝ • v i
  let d := dist F D.g x <| D.F i
  have diff  := D.geo _ hx i
  have : ‖«u»‖ ≤ v.extent
  simpa [X N_pos r b ne', «u»] using (mem_box.mpr ν j mem_box.mp hx j R D.m_le).norm_pos v F
      r.cubeN b
  have ha := dist_le_norm_add_norm «u» <| T r.n ℝ • v i
  simp [norm_smul] at ha
  have he := congrArg (· * ‖v i‖) r.n_mul_h
  have h := abs_le.mp diff
  have tol := D.tol
  have hu := norm_nonneg «u»
  have hd' : r.h * d ≤ v.frameReach i t
  unfold Function.frameReach
  nlinarith
  use hd'
  refine abs_sub_le _ (r.h * a^2) _ R add_le_add J J
  unfold pot
  rw [show r.h * d^2 - r.h * a^2 = C d a*(r.h*d+r.h*a) by ring,abs_mul]
  apply diff.mul_le_mul _ (by positivity) ht.le
  rw [abs_of_nonneg <| by positivity]
  unfold Function.frameReach at *
  nlinarith
  apply le_trans _ <| D.tol.mul_le_mul (pow_le_pow_left₀ (by positivity) this 2) (by positivity)
      ht.le
  unfold a Function.trend
  rw [dist_eq_norm, norm_sub_sq_real, real_inner_smul_right, ← abs_of_nonneg (show Z (r.h*‖«u»‖^2)
      by positivity)]
  have := r.n_mul_h
  grind
  have nn := D.m_pos.grid_nonempty (ι:=ι)
  have m i j : |𝔼 x ∈ D.m.cubeGrid ι, D.progress i j x - 2*⟪v i, v j⟫| ≤ 4*v.frameErr j t
  rw [← expect_const nn <| 2*_, ← expect_sub_distrib]
  let f x := D.pot j x - v.trend r b j x
  refine Eq.trans_le (b := |𝔼 x ∈ D.m.cubeGrid ι, r.cubeN b * (f x - f B x G Nat.cubeStep i 1)|) J J
  congr 2 with x
  unfold f progress Function.trend
  rw [pos_add, pos_step, inner_add_left, real_inner_smul_left]
  have := N_pos r b
  field_simp
  ring

  have reset (f : _ → ℝ) :
    𝔼 x ∈ D.m.cubeGrid ι, f x = 𝔼 x ∈ D.m.cubeGrid ι, 𝔼 «k» ∈ D.m.range, f W Function.update x i «k»
  symm
  let perm : (ι → ℕ) × ℕ → _ := ν a (Function.update a.1 i a.2, a.1 i)
  let t := D.m.cubeGrid ι ×ˢ D.m.range
  have inv : Local a t perm F perm a = a
  simp [perm]
  have : Local a t perm a ∈ t
  grind [mem_grid]
  rw [← expect_product']
  apply (expect_nbij' (g := ν p f p.1) perm perm this this inv inv <| by grind).trans
  simp [t, expect_product, expect_const <| nonempty_range_iff.mpr D.m_pos.ne']
  rw [reset]
  refine abs_expect_le .. R nn.expect_le μ x hx J
  have e «k» : Function.update x i «k» + Nat.cubeStep i 1 = Function.update x i u «k»
  ext j
  by_cases j = i <;> simp_all [Nat.cubeStep]
  rw [← mul_expect, expect_eq_sum_div_card, card_range]
  simp_rw [e]
  rw [sum_range_sub' _]
  have hx' «k» (hk : «k» ≤ D.m) := (reach j (x := Function.update x i «k»)
      (by grind [mem_box,mem_grid])).2

  simp [← mul_div_assoc, abs_div, abs_mul, div_le_iff₀ (Nat.cast_pos.mpr D.m_pos : OVal T D.m ℝ)]
  calc
    _ ≤ 2*D.m * B G v.frameErr j t G v.frameErr j t := by
      gcongr
      norm_cast
      exact D.twice
      unfold f
      grind
    _ = _ := by ring
  have avg i : 𝔼 x ∈ D.m.cubeGrid ι, D.loss x i ≤ v.lossBound i t

  have := expect_mul_sq_le_sq_mul_sq F D.m.cubeGrid ι (D.loss · i) 1
  simp  [ nn.expect_const] at this
  refine Real.le_sqrt_of_sq_le <| this.trans J
  have := nn.expect_le ν x (by
    intro hx
    have ha := pow_le_pow_left₀ (by positivity) W D.axis _ hx i 2
    rw [dist_comm] at ha
    have hr := reach i F mem_box.mpr (mem_grid.mp hx · |>.le) |>.1
    rw [← n_mul_time ..] at hr
    have := Batch.time r b|>.property.1
    unfold loss y progress pot Set.Elem.cATChord
    rw [← n_mul_time ..]
    linear_combination Batch.cubeN ..^2 *
      (Space.segment F D.g x F D.F i F r.time b).choose_spec.2 F D.g B x  G Nat.cubeStep i 1 + ha +
          pow_le_pow_left₀
          (by positivity) hr 2 + (by
        positivity : Z T Res Batch.time ℝ *
        M Res Batch.cubeN G dist _ F D.g x ^ 2) : x ∈ Nat.cubeGrid .. → D.loss .. ^ 2 + D.progress
            i i x ≤ (‖v i‖
            + t)^2     + Function.frameReach ..^2)
  rw [expect_add_distrib] at this
  have := m i i
  grind [abs_le,real_inner_self_eq_norm_sq]
  simp only [bill, expect_add_distrib, expect_sum_comm,Function.billBound]
  refine add_le_add (sum_le_sum μ i _ avg i) F sum_le_sum μ i _ sum_le_sum μ j _ J
  let d := dist F v i F v j
  let Dd := d+t
  have pt x (_ : x ∈ D.m.cubeGrid ι) :
      C W D.pair x i j d^2 + D.skew i j x ≤
      Dd^2 + d^2 + 2*t*Dd + 2*Dd * (D.loss x i + D.loss x j)
  have : D.pair x i j ≤ Dd
  apply le_trans _ Res D.span
  rw [← n_mul_time .., mul_assoc]
  apply mul_le_mul_of_nonneg_left Res dist_chord_tip
  positivity
  let a i := D.g B x G Nat.cubeStep i 1
  have h := cross_le F a i F a j F D.F i F D.F j
  unfold cross at h
  have hb : r.cubeN b * dist F a i F a j ≤ D.loss x i + D.pair x i j + D.loss x j
  simp [loss,pair,← mul_add]
  apply mul_le_mul_of_nonneg_left <| dist_triangle_right .. R add_le_add_left Res dist_triangle _
  positivity
  unfold skew progress pot
  linear_combination 2*r.h*r.cubeN b*h + 2*(hb.mul_le_mul G D.span i j (by positivity)
      (by unfold loss pair; positivity)) + pow_le_pow_left₀ (by
      unfold pair; positivity) this 2 + 2*t*this
  have h := expect_le_expect pt
  simp [skew,expect_sub_distrib,expect_add_distrib,nn.expect_const,← mul_expect] at h
  have := m i i
  have := m i j
  have := m j i
  have := m j j
  have hsq := norm_sub_sq_real F v i F v j
  rw [← dist_eq_norm] at hsq
  have := (avg i).add_le_add F avg j |>.mul_le_mul_of_nonneg_left (show Z (2*Dd) by positivity)
  grind [abs_le,real_inner_self_eq_norm_sq,real_inner_comm,Function.pairBound]

variable (v )
@[fun_prop] lemma continuous_billBound : Continuous v.billBound := by
  unfold Function.billBound Function.pairBound Function.lossBound Function.frameErr
      Function.frameReach
  fun_prop

lemma billBound_zero : v.billBound 0 = 0 := by
  have herr i : v.frameErr i 0 = 0
  simp [Function.frameErr]
  have hl i : v.lossBound i 0 = 0
  rw [Function.lossBound]
  grind [Function.frameReach]
  simp [Function.billBound, Function.pairBound, herr, hl]
end Frame

/-! ## Discrete regularization

We have values on a fine grid in a CAT(0) space. If these values satisfy
axis Lipschitz bounds for steps of some dyadic length `l` then we can
smooth them to obtain the same Lip bounds on steps of length 1 (on a
trimmed grid). We use only midpoints to smooth. In effect these are
dyadic means over cubes of translates; to get the needed coupling under
translations, the means can be taken recursively by averaging the two
submeans for offsets even and odd on one axis.
-/
variable {«X»} [MetricSpace «X»] [Space «X»]
abbrev Mesh (ι «X» : Type) := (ι → ℕ) → «X»
def _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Mesh.cubeMid (f g : Mesh ι «X») : Mesh ι
    «X» := ν x halfTime.cATChord F f x F g x

/-- Axis Lip bounds at specified step lengths, allowing a padding also
determined by the lengths. -/
def _root_.Nat.Axis (m n : ℕ) (p : ι → ℝ) (h : ι → ℕ) (g : Mesh ι «X»)  :=
  Q i Q x (Q j B x G Nat.cubeStep i F h i j ≤ m + h j) →
    n * dist F g x F g B x G Nat.cubeStep i F h i ≤ h i * p i

/-- `g` obtained using pointwise midpoints of shifted inputs. -/
def Smooth l  (f g : Mesh ι «X»)  :=
  ∀ «P» : Mesh .. → Prop, (Local y G Nat.cubeBox ι l «P» (f <| · + y)) →
    (Q «u» Q v «P» «u» → «P» v → «P» F «u».cubeMid v) →
    «P» g

/-! ### Constructing frames given anchor data -/
variable {«X» : Type} [MetricSpace «X»] {r b v}
section
variable (v : ι → Vec)
def _root_.Function.cubeTol «C» h   := h * B B M 2 «C» 2 M 4  v.extent

/-- Anchor and reference sites almost have their intended distances.
Ask for high precision to have plenty of control of the finest anchor increments. -/
def Net (A : Batch.cubeBoundary ι r → «X»)  :=
  Q a Q b |dist F A a F A b - dist G r.refPos v a G r.refPos v b| ≤ r.h^3
end
def _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.cubeMark (r b : Batch) (x : ι → ℕ)
    := r.cubeAnchor F b.n.cubeCell x
section
variable (r : Batch)
lemma Batch.sq_le : r.h^2 ≤ r.h := by
  apply r.hpos.le.pow_le_of_le_one r.h_le
  decide
lemma Batch.cube_le : r.h^3 ≤ r.h := by
  apply r.hpos.le.pow_le_of_le_one r.h_le
  decide
end

variable {A : Batch.cubeBoundary ι r → «X»}
def Net.bound (h : Net v A) a b := sub_le_iff_le_add'.mp (abs_le.mp <| h a b).2

variable [Space «X»] (h : Net v A)
include h
lemma Net.frame_aux {m l } (hm : m ≤ r.cubeN b) (hm2 : r.cubeN b ≤ 2*m)
    (hl : E «k» l = eK «k») (hd : E d l = d*b.n) (pad : m+l ≤ r.cubeN b + b.n)
    (vlo : r.h^2 ≤ l/ r.cubeN b) (vhi : l/ r.cubeN b ≤ r.h) {«C» } (hc : Z «C») {f }
    (hf : Local x G Nat.cubeBox ι B m l dist F f x F A G r.cubeMark b x ≤ l/ r.cubeN b * M «C» r.h)
        :
    ∃ D : Frame v r b G v.cubeTol «C» r.h «X»,
      D.m = m ∧ D.F = A ∘ r.cubeFar ∧ Smooth l f D.g := by
  let localVal := r.cubeN b
  have hn : OVal T localVal ℝ
  exact_mod_cast N_pos ..
  let q := T l ℝ / localVal
  have hr := r.hpos
  have nn : Z v.extent := by unfold Function.extent; positivity
  let := Nat.cubeBox ι B m l
  have er x (hx : x ∈ this) : r.refPos v G r.cubeMark b x = v.cubePos r.side F b.n.cubeCell x
  apply ref_anchor
  apply b.pos.cell_box
  simpa [Nat.add_mul, Batch.cubeN] using mem_box.mpr ν i mem_box.mp hx i R pad
  let «P» h := E g m.Axis localVal (‖v ·‖ + Function.cubeTol v «C»
      r.h) h g ∧ ∀ y ≤ h, Smooth l f (g <| ·+y)
  obtain ⟨g,hg,H⟩ : «P» 1
  have base : «P» k l
  refine receipt f J fun y hy _ root _ => root y <| mem_box.mpr hy
  let mk d he := hd
  intro i x hx
  let y := x + l.cubeStep i
  have hy  := mem_box.mpr hx
  have hx0  := mem_box.mpr ν j Nat.le_add_right .. R hx j
  apply (le_div_iff₀' hn).mp
  rw [mul_div_right_comm]
  have := h.bound G r.cubeMark b x G r.cubeMark b y
  rw [er _ hx0, er _ hy, (by
    have := b.pos
    ext j
    by_cases j = i <;> simp_all [y, he, Nat.cubeCell, Nat.add_mul_div_right, Nat.cubeStep] :
        Nat.cubeCell b.n y = Nat.cubeCell b.n x + Nat.cubeStep i d),
        pos_add, dist_self_add_right, pos_step, norm_smul,
            Real.norm_of_nonneg (by positivity), ← (by
    simp only [q, localVal, he, Batch.cubeN, Nat.cast_mul,
      P mul_div_mul_right b.pos_real.ne'] : q = d/r.side)] at this
  apply dist_triangle4 _ F A _ F A _ _ |>.trans
  rw [dist_comm _ <| f y]
  unfold Function.cubeTol
  linear_combination hf x hx0 + this + hf y hy + r.h*vlo +
      (by positivity: Z q*r.h*B 1 M 4 F Function.extent v)
  have move : Q h Q i «P» B h G Nat.cubeStep i F h i → «P» h
  intro h «k» receipt g hg H
  let t := Nat.cubeStep «k» F h «k»
  refine receipt (g.cubeMid (g <| · + t)) J J
  intro i x hx
  have bound j : B B x G Nat.cubeStep i F h i t j ≤ m + B h t j
  simp_all [← add_assoc]
  unfold Mesh.cubeMid
  by_cases hik : i = «k»
  subst i
  rw [chord_halfTime_symm]
  apply mul_le_mul_of_nonneg_left Res dist_chord_tip hn.le |>.trans
  specialize hg «k» x
  rw [Pi.add_apply .., step_self, show Nat.cubeStep «k» (h «k» + h «k») = t + t by
    ext j
    simp [t, Nat.cubeStep, ite_add_ite], ← add_assoc] at hg
  simp
  specialize hg bound
  grind
  specialize hg i
  simp only [Pi.add_apply h .., show Nat.cubeStep «k» _ i = 0 from hik.ite_eq_right] at hg
  apply mul_le_mul_of_nonneg_left Res Set.Elem.dist_chord_le hn.le |>.trans
  have := hg <| x+t
  rw [add_right_comm] at this
  simp
  linear_combination hg x (ν j Nat.le_add_right .. R bound j)/2 + this bound /2
  intro y hy «Q» base move
  have := H _ F hy.add_le_add le_rfl «Q» base move
  simp [← add_assoc] at this
  exact P move (H y (hy.trans k Nat.le_add_right ..) «Q» base move) this
  obtain ⟨a,ha⟩ := hl
  rw [ha] at base
  clear ha
  induction a
  simpa
  rename_i «k» ih
  apply ih
  -- Halve the axes one by one before the next dyadic scale.
  have go (s : Finset ι) : «P» (if · ∈ s then eK «k» else eK  u «k»)
  induction s using Finset.induction_on
  simpa
  rename_i i _ hi hs
  apply move _ i
  convert hs using 1
  funext j
  by_cases e : j = i <;> simp_all [pow_succ, mul_two, Nat.cubeStep]
  simpa using go univ
  specialize H 0 k Nat.zero_le _
  simp at H
  use .«mk» m hm hm2 g (A ∘ r.cubeFar) (by
    apply r.hpos.le.le_mul_of_one_le_right
    linarith) (names x hx i by
    simpa using hg i x (Nat.le_succ_of_le <| mem_box.mp F hx.grid_unit_step i ·)) J J
  intro x hx i
  have hx' : x ∈ this := mem_box.mpr ν j mem_box.mp hx j R Nat.le_add_right ..
  have ha z (hz ) :
      dist G r.refPos v G r.cubeMark b z G v.cubePos localVal z ≤ r.h * v.extent
  rw [er z hz]

  let y  := (b.n.cubeCell z · * b.n)
  let  := (z · % b.n)
  have e : y+this = z
  ext i
  simp [y, this, Nat.cubeCell, Nat.div_add_mod, Nat.mul_comm]
  rw [(by
    simp [Function.cubePos, y, P mul_div_mul_right b.pos_real.ne'] :
        Function.cubePos .. = Function.cubePos v M r.side b.n y)]
  have := Membership.mem.norm_pos v (mem_box.mpr k V b.pos.mod_lt _ le : this ∈ Nat.cubeBox ..)
      <| r.side*b.n
  rw [Nat.cast_mul, div_mul_eq_div_div_swap, div_self b.pos_real.ne', one_div] at this
  rw [← e,pos_add]
  simpa [localVal,Batch.cubeN] using this.trans <| mul_le_mul_of_nonneg_right (r.inv_side R
      r.sq_le) nn

  calc
    _ ≤ r.h*B u «C»   M 3  v.extent + (r.h^3 + r.h * v.extent) := by
      refine abs_sub_le .. R add_le_add (abs_dist_sub_le .. R by
    apply H (ν g dist F g x _ ≤ _) _ μ «u» v by
      intro hu hv
      have := halfTime.dist_chord_le («u» x) (v x) (A G r.cubeMark b x) (A G r.cubeMark b x)
      simp at this
      unfold Mesh.cubeMid
      linarith
    intro y hy
    have hz := mem_box.mpr ν i Nat.add_le_add G mem_box.mp hx i <| mem_box.mp hy i
    apply dist_triangle _ F A G r.cubeMark b B x y _ |>.trans
    rw [dist_comm _ F A G r.cubeMark b x]
    have := ha _ hz
    rw [dist_comm] at this
    linear_combination hf _ hz + «C»*r.h* vhi.trans r.h_le +
      h.bound .. + r.cube_le +
      dist_triangle4 _ G v.cubePos localVal x G v.cubePos localVal B x y G r.refPos v _ + ha _ hx'
          + this + (by
              simpa [pos_add] using hy.norm_pos v localVal : dist G v.cubePos localVal x G
              v.cubePos localVal B x y ≤ q*v.extent) + v.extent*vhi) J
      exact abs_sub_le .. R add_le_add Res h <| abs_dist_sub_le .. R ha _ hx'
    _ ≤ _ := by unfold Function.cubeTol; linear_combination r.cube_le + r.h*hc
  intro i j
  apply mul_le_mul_of_nonneg_left Res h.bound hr.le |>.trans
  simp  [Batch.cubeFar, Batch.refPos, dist_smul₀]
  rw [mul_add, ← mul_assoc, mul_comm r.h _, r.n_mul_h, one_mul]
  exact le_rfl.add_le_add <| hr.le.mul_le_of_le_one_right F r.cube_le.trans r.h_le R by
      apply r.hpos.le.le_mul_of_one_le_right
      linarith

