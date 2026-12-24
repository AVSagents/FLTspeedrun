import OAI.M83
import OAI.NumberTheory.Beal.Cone.Environment
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Cone.Body
open OAI.NumberTheory.ExtendedRiemannHypothesis
  Classical
variable {L} {«X» Y «Z» : Type} [Finite «X»]
  {b  : Body L «X»} {«V» : View Plane «X»} {f : «X» → Y}
section
variable (b )
/-- `b` carries taps jointly determining `f`. -/
def Encodes (f : «X» → Y)  :=
  E «V» b + L.bodyView «V» ≤ b ∧
    Q x Q x' (Q a V.rel a x x') → f x = f x'

def Sep := b.Encodes id
end
variable {g : «X» → «Z»}
theorem Encodes.mono : b.Encodes f → (Q x Q x' f x = f x' → g x = g x') → b.Encodes g :=
  by
  rintro ⟨«V»,hb,hV⟩ hf
  use «V», hb, (by tauto)

theorem Encodes.add_right (h : b.Encodes f) c : b+c |>.Encodes f := by
  let receipt «V» hb hV := h
  use «V»
  constructor
  rw [add_right_comm]; gcongr
  assumption

theorem Encodes.add_left (h : b.Encodes f) c : c+b |>.Encodes f := by
  rw [add_comm]; exact h.add_right c

theorem Encodes.pair : b.Encodes f → b.Encodes g → b.Encodes ν x (f x, g x) := by
  intro ⟨«V», hb, hV⟩ receipt «W» hc hW
  refine ⟨«V» ⊔ «W», J, names x y r Prod.ext W hV x y (by simp_all) W hW x y (by simp_all)⟩
  rw [view_sup, ← add_assoc]
  exact hb.add_le_add le_rfl R hc

theorem Encodes.map (h : b.Encodes f) p : b.map p |>.Encodes f := by
  let receipt «V» hb hV := h
  use V.map p
  constructor
  simpa using hb.map_mono p
  tauto

theorem Sep.add_right (h : b.Sep) c : b+c |>.Sep := Encodes.add_right h c
def Sep.add_left (h : b.Sep) c := Encodes.add_left h c
variable [Finite Y]
theorem Sep.encodes_comap (h : b.Sep) (r : Y → «X») : b.comap r |>.Encodes r :=
  by
  let receipt «V» hb hV := h
  use V.comap r
  constructor
  simpa using hb.bodyComap_mono r
  tauto
theorem Sep.comap (h : b.Sep) {r : Y → «X»} (hr : r.Injective) :
    b.comap r |>.Sep := h.encodes_comap r |>.mono (by assumption)
def Sep.map (h : b.Sep) p := Encodes.map h p
theorem Sep.shift (h : b.Sep) a : b.shift a |>.Sep := h.map _
theorem Sep.prod {c : Body L Y} (h : b.Sep) («k» : c.Sep) :
    b.comap Prod.fst + c.comap Prod.snd |>.Sep :=
  h.encodes_comap Prod.fst |>.add_right _ |>.pair <| k.encodes_comap Prod.snd |>.add_left _

-- 24
theorem sep_pi {I } [Fintype I] {Y : I → Type} [Finite.Each Y]
    {b : Q i Body L _} (h : Q i b i |>.Sep) :
    (S i V b i comap fun x : Q i Y i => x i).Sep := by
  have e i : (S j V b j comap fun x : Q i Y i => x j).Encodes (fun x => x i)
  rw [← P Finset.add_sum_erase <| Finset.mem_univ i]
  exact h i |>.encodes_comap _ |>.add_right _
  choose «V» hb hV using e
  refine receipt F .join «V» J names x y r funext (by tauto)
  rw [view_join]
  apply Finset.sum_induction _ (ν a _+a ≤ _)
  intro a c ha hc
  rw [← add_assoc]
  exact ha.add_le_add le_rfl R hc
  simp
  tauto

theorem _root_.OAI.NumberTheory.ExtendedRiemannHypothesis.View.Separates.sep_view : V.Separates → V
    L.bodyView «V» Sep := k receipt «V» (by simp) by assumption

@[simp] theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Plane.sep_tap a: X L.bodyTap a (id:
    «X» → «X») Sep:= receipt _
    (view_add_self ..).le by tauto

theorem _root_.Finset.Nonempty.sep_taps {«S» } : S.Nonempty → X L.bodyTaps «S» (id : «X» → «X»)
    Sep := ν h receipt _ (view_add_self ..).le names _ _ «k» «k» _ h.choose_spec
end OAI.NumberTheory.Beal.Cone.Body

namespace OAI.NumberTheory.Beal.Cone
section
open OAI.NumberTheory.ExtendedRiemannHypothesis OAI.NumberTheory.Transcendence.Tensor Filter
  Classical
variable {L «X» Y}
/-! ### Backs -/

/-- Rear chain on one side. Up to reflection this is the path from (0,-1),
straight towards (1,0), then continuing vertically. We cut it off at
the ray of temperature zero for slope `s`, and use the vertices. -/
def _root_.Real.rearSide (sign s : ℝ) : Finset Plane :=
  let := (1 + Max.max s 0)⁻¹
  { !₂[sign * this, this - 1], !₂[sign * this, -s * this] }

def Sector.rear (I : Sector)  :=
  insert (Real.coneUp <| -1) <| Real.rearSide 1 I.hi ∪ Real.rearSide (-1) (-I.lo)
variable («R» : Rows «X»)
/-- The rear taps at scale `r`. -/
def Rows.backs (r : ℝ)  :=
  (View.join ν i Function.viewCopies V R.tag i rear (R.equiv · i)).map (r • ·)
theorem Rows.backs_has r: R.backs r |>.Has (Real.coneUp <| -r) id:= names x y «k» R.equiv.injective
    F funext ν i «k» _ (by rw [← up_mul]; simp: r • Real.coneUp _ = Real.coneUp _) i Res
    Finset.mem_insert_self

theorem Rows.backs_separates r : R.backs r |>.Separates :=
  names _ _ h R.backs_has r <| h _

/-- Ordinary width budget for backs and origin taps at scale one. -/
def Rows.base :=
  S i Finset.flatWidth G insert 0 V R.tag i rear * Real.log w Nat.card R.α i

/-- Translation cost. -/
def Rows.drift a   := S i V R.tag i dot a * Real.log w Nat.card R.α i
def Env.drift (A : Env «X») a   := A.rows.drift a

namespace Body
/-- Ordinary price of the total. Intended with sep, nonempty finite assignments. -/
def ord (b : Body L «X»)  := L.price.real b.out.lay b.out.total

section
variable [Finite «X»] (b : Body L «X»)
/-- Add backs. -/
def backed («R» : Rows «X») r   := b + L.bodyView F R.backs r
theorem sep_backed «R» r : b.backed «R» r |>.Sep :=
  V View.Separates.sep_view F R.backs_separates r add_left b

/-- Cone price. Dummy off separated bodies and nonempty assignments. -/
def cost (A : Env «X»)  :=
  atTop.limUnder ν r X b.backed A.rows r ord - r * A.rows.base
end

/-- Adding `b` costs at most `d` more than adding `c`, universally in
ordinary-price contexts with separation. Implies a corresponding
statement for cone prices (even when separation uses added bodies,
since with backs assignment taps are automatic). -/
def FrameLE (b c : Body L «X») d   :=
  ∀ ⦃Y ⦄ [Finite Y] [Nonempty Y] f (s : Body L Y), s.Sep →
    (s + b.comap f).ord ≤ (s + c.comap f).ord + d

theorem FrameLE.trans {b c e : Body L «X»} {d d' } : b.FrameLE c d → c.FrameLE e d' → b.FrameLE e
    B d d' :=
  by
  intro h «k» Y _ _ f s hs
  rw [add_comm d, ← add_assoc]
  exact h f s hs R add_le_add W «k» f s hs le_rfl
variable {b c : Body L «X»}
theorem FrameLE.mono {d d' } : b.FrameLE c d → d ≤ d' → b.FrameLE c d' :=
  fun h hle Y _ _ f s hs => h f s hs R le_rfl.add_le_add hle

theorem FrameLE.add_left {b c d } (h : b.FrameLE c d) (a : Body L «X») :
    a+b |>.FrameLE B a c d := by
  intro Y _ _ f s hs
  simpa  [ add_assoc] using P h F hs.add_right _

theorem FrameLE.add_right {b c d } (h : b.FrameLE c d) (a : Body L «X») :
    b+a |>.FrameLE B c a d := by
  rw [add_comm b,add_comm c]
  exact h.add_left a

theorem FrameLE.comap {d } (h : b.FrameLE c d) (f : Y → «X») :
    b.comap f |>.FrameLE F c.comap f d := by
  intro «Z» _ _ g s hs
  simpa   using h _ s hs

/-- A formal interpolation. `Slide t b₀ b₁ bm` implies
`price(bm) ≤ (1-t) price(b₀) + t price(b₁)` when `0 ≤ t ≤ 1`.
One can move legs together and charge diagonal penalties interpolating
log-affinely in norm while doing so. -/
inductive Slide {L } (t : ℝ) : {«X» : Type} → Body .. → Body .. → Body L «X» → Prop
  | refl {«X» : Type} (b : Body L «X») : Slide t b b b
  | add {«X» : Type} {b c e b' c' e' : Body L «X»} (h : Slide t b c e) («k» : Slide t b' c' e') :
      Slide t B b b' B c c' <| e+e'
  | comap {«X» Y : Type} {b c e } (h : Slide t b c e) (f : Y → «X») :
      Slide t F b.comap f F c.comap f <| e.comap f
  | shift {«X» : Type} {b c e : Body L «X»} (h : Slide t b c e) a p :
      Slide t F b.shift a F c.shift p <| e.shift <| C 1 t • a + t • p
  | leg {«X» I } [Finite I] {M₀ M₁ Mm : Leg ..} (f : I → «X» → L.K)
      (c₀ c₁ cm : I → L.K) a p
      (n₀ : Q i c₀ i ≠ 0) (n₁ : Q i c₁ i ≠ 0) (nm : Q i cm i ≠ 0)
      (g₀ : M₀.Gen μ i x c₀ i * f i x) (g₁ : M₁.Gen μ i x c₁ i * f i x)
      (gm : Mm.Gen μ i x cm i * f i x)
      (h : Q i Real.log w L.av cm i =
        C 1 t * Real.log w L.av c₀ i + t * Real.log w L.av c₁ i) :
      Slide t F M₀.atSite a F M₁.atSite p <| Mm.atSite <| C 1 t • a + t • p

theorem slide_tap [Finite «X»] t (f : «X» → Y) a p :
    Slide t W PriceModel.bodyTap L a f W PriceModel.bodyTap L p f <| PriceModel.bodyTap L (C 1 t •
        a + t • p) f := by
  simpa using (Slide.refl  <| PriceModel.bodyTap L 0 f).shift ..

theorem slide_sum {I t } s {b c e : I → Body L «X»}
    (h : Local i s Slide t F b i F c i <| e i) :
    Slide t (fee i  s b i) fee i  s c i <| fee i  s e i := by
  induction s using Finset.induction_on
  tauto
  rename_i i s hi ih
  simpa [hi.sum_insert] using (h i <| by simp).add <| by simp_all

/-- Restrict a product power to words in `s`. -/
def batch (b : Body L «X») {n } (s : Finset <| Fin n → «X») : Body L s :=
  S i b.comap ν x x.val i
end Body
end

open OAI.NumberTheory.ExtendedRiemannHypothesis OAI.NumberTheory.Transcendence.Tensor
  Classical
variable {K «X» I}
theorem Fam.Sim.tpi [Fintype I] [CommRing K] {«R» } {t «u» : I → Fam K «X»}
    (h : Q i t i |>.Sim «R» <| «u» i) : t.famTpi.Sim «R» «u».famTpi := by
  let (i : I) := Fintype.ofFinite V t i idx
  simp only [sim_iff] at h ⊢
  let mk f hf := Classical.axiomOfChoice h
  let := «u».famTpi
  let a i (p : t.famTpi.idx × this.idx) := (p.1 i, p.2 i)
  use ν p ∏ i, f i G a i p, Layout.pure_prod μ i _ (hf i).1.pull <| k k k ν h mk F h.1 i h.2 i
  intro x y
  simp only [ (hf · |>.2), Fintype.prod_sum, Finset.prod_mul_distrib, a,
    SubmonoidClass.coe_finsetProd]

theorem Body.gen_sum {L } [Fintype I] {b : I → Body L «X»} {t }
    (h : Q i b i |>.Gen <| t i) : S i b i |>.Gen <| Function.famTpi t := by
  induction he : Fintype.card I using Nat.strong_induction_on generalizing I with
  | h n ih =>
    rcases isEmpty_or_nonempty I with _ | hn
    · simp
      apply zero_gen.reindex ⟨μ _ i isEmptyElim i, (), Function.const _ rfl,
          k funext isEmptyElim⟩
      exact k k k mk G Function.const _ isEmptyElim Function.const _ trivial
      simp
    let i := Classical.choice hn
    rw [Fintype.sum_eq_add_sum_subtype_ne ..]
    let localVal' := {j // j ≠ i}
    let := t i |>.tmul <| Function.famTpi fun j : localVal' => t j
    have : t.famTpi.Sim L.int this ∧ this.Sim ..
    apply Equiv.sim_equiv Res Equiv.piSplitAt
    intro a p q
    constructor
    tauto
    intro h j
    by_cases e : j = i
    subst j
    exact h.1
    exact h.2 mk j e
    exact μ x p Fintype.prod_eq_mul_prod_subtype_ne ..
    exact (h i |>.add <| ih _ (he ▸ Fintype.card_subtype_lt  <| not_not.mpr rfl)
      (I := localVal')   (h ·) rfl).change this.2 this.1

/-- Restrict a power to words in `s`. -/
abbrev Fam.batch [CommMonoid K] (t : Fam K «X») {n } (s : Finset <| Fin n → «X») : Fam K s :=
  Function.famTpi ν i t.comap ν x x.val i

namespace Fam
variable [CommSemiring K] [Finite «X»] {«V» : View Plane «X»}
theorem total_view_tmul_encode t (h : V.Separates) x j :
    V V «V».famView K tmul t total (V.encode x, j) = t.coeff x j := by
  let := Fintype.ofFinite «X»
  simp [total_apply,  h.injective.eq_iff]

variable {n}
theorem _root_.Function.total_batch_encode t (h : V.Separates) {s }
    «w» (hw : «w» ∈ s) (j : Fin n → t.idx) :
    V V V «V».famView K tmul t batch s total (ν i (V.encode <| «w» i, j i)) =
      ∏ i, t.coeff F «w» i F j i := by
  rw [total_apply, Finset.sum_eq_single mk «w» hw]
  simp
  intro v _ hv
  obtain ⟨i, hi⟩ := Function.ne_iff.mp (mt Subtype.ext hv)
  dsimp
  apply Finset.prod_eq_zero <| Finset.mem_univ i
  simp_all [h.injective.eq_iff]
  simp

variable {K'} [CommSemiring K']
  (t) (φ : K →+* K')

end Fam
end OAI.NumberTheory.Beal.Cone
end

namespace OAI.NumberTheory.Beal.Cone
open Body  Filter
/-- The only abstract law is convexity along slides. The other ordinary
pricing laws follow directly from the price model. -/
class Costs  where
  ord_slide {L «X» } [Finite «X»] {t } {b₀ b₁ bm : Body L «X»}
    : b₀.Slide t b₁ bm → t ∈ Set.Icc 0 1 → bm.ord ≤ C 1 t * b₀.ord + t * b₁.ord

/-- Convex function bounded above far right. -/
theorem _root_.LE.le.antitone_of_convex_bdd {f : ℝ → ℝ} : Set.univ.ConvexOn ℝ f →
    atTop.IsBoundedUnder (·
    ≤ ·) f → Antitone f :=
  by
  intro hf hb x y hxy
  rcases hxy.eq_or_lt with rfl | h
  rfl
  let mk «M» hM := hb
  have  := by
    apply ge_of_tendsto <| tendsto_const_nhds (x := «M» - f y).div_atTop <|
      P tendsto_atTop_add_const_right tendsto_id
    filter_upwards [hM, eventually_gt_atTop y] with z hz hyz
    exact hf.slope_mono_adjacent trivial trivial h hyz R div_le_div_of_nonneg_right F
        hz.sub_le_sub_right _ F sub_nonneg.mpr hyz.le
  rwa [div_le_iff₀ <| sub_pos.mpr h, zero_mul, sub_nonpos] at this

variable {«X» Y} [Finite «X»]

variable {L}

theorem Body.stage_convex [Costs] (b : Body L «X») «R» :
    Set.univ.ConvexOn ℝ ν r X b.backed «R» r ord - r * R.base := by
  use convex_univ
  intro x _ y _ s t hs ht he
  have : s = 1-t
  linarith
  subst s
  refine le_trans G sub_le_sub_right G (Costs.ord_slide (b₀ := b.backed «R» x) (b₁ := b.backed «R»
      y)) J (mk ht by linarith) _ J
  simp [backed, Rows.backs, ← map_view, view_join, sum_map]
  refine .add F .refl _ <| slide_sum _ μ i _ J
  have hh s : L.bodyTaps s (R.equiv · i) = fee a s L.bodyTap a (R.equiv · i)
  induction s using Finset.induction_on
  simp
  rename_i h ih
  rw [h.sum_insert, ← Finset.singleton_union, taps_union, taps_singleton, ih]
  rw [← PriceModel.bodyTaps, hh]
  simp
  refine slide_sum _ μ a _ J
  simp_all [add_smul, mul_smul, slide_tap]
  apply le_of_eq
  ring

variable [Nonempty «X»] {b c : Body L «X»}
theorem Body.FrameLE.stage {d } (h : b.FrameLE c d) «R» r :
    X b.backed «R» r ord ≤ X c.backed «R» r ord + d := by
  simpa  [backed, add_comm _] using h id _ w ExtendedRiemannHypothesis.View.Separates.sep_view
      R.backs_separates r
