import OAI.NumberTheory.Beal.Bose.Cost
import OAI.NumberTheory.Beal.Cone.Costs
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Cone
open Real
  Classical
namespace PriceModel
variable (L : PriceModel)
/-- A scalar with specified valuation. -/
def scl t   :=
  if t = 0 then 1 else (L.core.onto _ <| exp_pos <| -t).choose
@[simp] theorem scl_zero : L.scl 0 = 1 := by simp [scl]
@[simp] theorem av_scl t : L.av F L.scl t = exp (-t) := by
  unfold scl
  split
  simp_all
  grind

@[simp] theorem scl_ne_zero t : L.scl t ≠ 0 := L.av.pos_iff.mp <| F L.av_scl t ▸ exp_pos _
theorem scl_mem_int {t} : L.scl t ∈ L.int ↔ Z t := by simp [L.core.mem_int]

variable {«X» : Type} {«M» : Submodule L.int («X» → L.K)} {f}

-- 12
-- 12
/-- Replace a scalar by one of no greater absolute value. -/
theorem shrink {a b} : L.av a ≤ L.av b → b • f ∈ «M» → a • f ∈ «M» := by
  intro hab h
  by_cases ha : a = 0
  simp_all
  have bp := L.av.pos ha R hab
  have : (a/b) • b • f ∈ «M» := «M».smul_mem ⟨_, by
    change L.av _ ≤ 1
    rw [map_div₀]
    exact bp.div_le_one.mpr hab⟩ h
  rwa [smul_smul, div_mul_cancel₀ _ <| L.av.pos_iff.mp bp] at this

/-! ## Monic reduction -/
open Polynomial

end PriceModel

namespace Leg
variable {L } {«X» Y I : Type}
/-- Closure under multiplication, expressed as idempotence. -/
def Closed («M» : Leg L «X»)  := «M» + «M» = «M»

variable {«M» N : Leg L «X»} {f g : «X» → L.K}
def Closed.mul_mem (h : M.Closed) (hf : f ∈ M.space) (hg : g ∈ M.space) :=
  congrArg space h |>.le <| Submodule.mul_mem_mul hf hg
section
variable («M» N )
theorem le_add_left : «M» ≤ «M» + N := N.nonneg.le_add_of_nonneg_right
theorem _root_.Membership.mem.le_add_right : N ≤ «M» + N := M.nonneg.le_add_of_nonneg_left
end
variable (h : M.Closed)

@[simp] theorem closed_zero : Closed T 0 G Leg L «X» := zero_add _
include h in
theorem Closed.add («k» : N.Closed) : «M»+N |>.Closed :=
  add_add_add_comm .. R h.congrArg₂ _ «k»
-- 35
theorem Closed.sum {s } {A : I → Leg L «X»} : (Local i s V A i Closed) → (fee i  s A i).Closed :=
  P Finset.sum_induction (k k Closed.add) (zero_add _)
-- 36
def Closed.sum_le {s } {A : I → Leg ..}
    (hle : Local i s A i ≤ «M») : fee i  s A i ≤ «M» :=
  Finset.sum_induction _ (· ≤ «M») (k k μ a b a.add_le_add b R h.le) M.nonneg hle

-- 37
theorem const_mem («M»: Leg ..) a : L.av a ≤ 1 → (fun _: «X» => a) ∈ M.space := ν ha (funext k
    mul_one _: a • 1 = k a) ▸ M.space.smul_mem ⟨a, ha⟩ M.one

/-- The subalgebra of observations available on a closed leg. -/
def Closed.subalgebra  : Subalgebra L.int <| «X» → L.K where
  carrier := M.space
  add_mem' := M.space.add_mem
  mul_mem' := h.mul_mem
  algebraMap_mem' a := M.const_mem a.val a.2

include h in
def Closed.subring : Subring <| «X» → L.K := h.subalgebra.toSubring
-- 40
@[simp] theorem _root_.Function.closed_tap [Finite «X»] (p : «X» → Y) : V L.legTap p Closed := by
  refine le_antisymm J Res le_add_left
  refine Submodule.mul_le.mpr J
  intro f hf g hg
  use ν x L.int.mul_mem F hf.1 x <| hg.1 x, by have := hf.2; have := hg.2; simp; grind

/-! ## Series and powers -/

variable [Finite «X»] {pen : ℕ → ℝ}
theorem _root_.OAI.NumberTheory.Beal.Cone.PriceModel.series_one (L : PriceModel) (f : «X» → L.K) :
    pen 0 = 0 → 1 ∈ Submodule.span L.int
      (Set.range fun i : Fin <| Nat.card «X» => L.scl F pen i.val • f ^ i.val) := by
  intro h
  cases isEmpty_or_nonempty «X»
  simpa [Subsingleton.elim (1 : «X» → L.K) 0]
  exact Submodule.subset_span mk G .«mk» 0 Nat.card_pos by simp_all

/-- The leg of powers with penalties, indexed from 0 to (but not including) the
number of assignments. Dummy zero if the initial penalty is not zero. -/
def _root_.OAI.NumberTheory.Beal.Cone.PriceModel.legSeries L (f : «X» → L.K) (pen : ℕ → ℝ) : Leg L
    «X» :=
  if h : pen 0 = 0 then L.legSpan _ G L.series_one f h else 0
-- 45
theorem _root_.OAI.NumberTheory.Beal.Cone.PriceModel.gen_series_card L (f : «X» → L.K) : pen 0 = 0
    → (PriceModel.legSeries L f pen).Gen fun i : Fin
    <| Nat.card «X» => L.scl F pen i.val • f ^ i.val :=
  by
  intro h
  simp [PriceModel.legSeries,h]
  rfl

-- 47
theorem _root_.Eq.gen_series : (Q x L.av F f x ≤ 1) → pen 0 = 0 → Monotone pen →
    X L.legSeries f pen Gen ν i L.scl F pen i • f ^ i :=
  by
  intro hf h hm
  have := L.gen_series_card f h
  apply le_antisymm
  rw [Submodule.span_le, Set.range_subset_iff]
  intro i
  open Polynomial in
  exact by
    let «M» := (L.legSeries f pen).space
    by_cases hi : i < Nat.card «X»
    exact this.mem mk i hi
    exact (Submodule.span_le.mpr <| Set.range_subset_iff.mpr ν j L.shrink
        (by simpa using hm <| j.isLt.le.trans <| not_lt.mp hi) <| this.mem j: Submodule.span L.int
        (Set.range fun j :
          Fin _ => f ^ T j ℕ) ≤
        M.comap Res LinearMap.mulLeft) <| by
          let := Fintype.ofFinite «X»
          let a x : L.int := mk _ hf x
          let  := ∏ x, C Polynomial.X w «C» a x
          exact (by
            rw [← Submodule.span_range_natDegree_eq_adjoin (P monic_prod_of_monic μ x _
                monic_X_sub_C
              _) (by
            funext x
            rw [map_prod, Finset.prod_apply]
            apply Finset.prod_eq_zero <| Finset.mem_univ x
            simp
            exact sub_self _ : Polynomial.aeval f this = 0), (by simp [ this] :
              this.natDegree = Nat.card «X»)]
            apply Submodule.span_mono
            intro y hy
            let : DecidableEq <| «X» → L.K := k k Classical.propDecidable _
            obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hy
            exact .intro ⟨j,Finset.mem_range.mp hj⟩ rfl : (Algebra.adjoin ..).toSubmodule ≤
                Submodule.span
              ..) <| Algebra.adjoin .. |>.pow_mem P Algebra.self_mem_adjoin_singleton _
  exact this ▸ Submodule.span_mono (by grind)

/-- The power leg, for an integral observation. Dummy zero otherwise. -/
def _root_.OAI.NumberTheory.Beal.Cone.PriceModel.legPower L (f : «X» → L.K) : Leg L «X» :=
  if Q x L.av F f x ≤ 1 then L.legSeries f 0 else 0
variable (hf : Q x L.av F f x ≤ 1)
def series_zero_pen :
    L.legSeries f 0 = L.legPower f := ite_eq_left hf |>.symm
def gen_power_card :
    PriceModel.legPower L f |>.Gen fun i : Fin <| Nat.card «X» => f ^ i.val := by
  simpa  [series_zero_pen hf]
    using L.gen_series_card f (pen := 0) rfl

def gen_power : PriceModel.legPower L f |>.Gen fun i : ℕ => f ^ i := by
  simpa  [series_zero_pen hf]
    using rfl.gen_series hf (pen := 0) monotone_const

def mem_power : f ∈ V L.legPower f space := by
  simpa   using gen_power hf |>.mem 1

theorem comap_power [Finite Y] (hf : Q x L.av F f x ≤ 1) (p : Y → «X») :
    V L.legPower f comap p = L.legPower (f ∘ p) :=
  gen_power hf |>.comap p |>.unique <| gen_power  k hf _

-- 56
@[simp] theorem _root_.OAI.NumberTheory.Beal.Cone.PriceModel.closed_power L (f : «X» → L.K) :
    PriceModel.legPower L f |>.Closed := by
  by_cases hf : Q x L.av F f x ≤ 1
  have := gen_power hf
  refine le_antisymm J Res le_add_left
  apply this.add this |>.le
  intro ij
  simpa  [pow_add] using this.mem <| ij.1+ij.2
  simp [PriceModel.legPower,hf]

-- 57
theorem Closed.power_le : M.Closed → f ∈ M.space → L.legPower f ≤ «M» := by
  intro h hf
  by_cases hb : Q x L.av F f x ≤ 1
  exact gen_power hb |>.le (h.subring.pow_mem hf ·)
  simp [PriceModel.legPower,hb]

end Leg
end OAI.NumberTheory.Beal.Cone
end

namespace OAI.NumberTheory.Beal.Cone.Body
open Real
variable {L : PriceModel} {«X» Y} [Finite «X»] {f : «X» → L.K}

-- 69
-- 69
-- 69
-- 69
/-- Sending powers, frame form. -/
theorem _root_.LT.lt.wire_power [Costs] {v : «X» → Y} {s } (hv : Q x Q y v x = v y → f x = f y)
    (hs : OVal s) (hf : Q x L.av F f x ≤ exp (-s)) a p :
    (L.bodyTap a v + V L.legPower f atSite p).FrameLE G L.bodyTap a v G Real.boseCost G dist a p s
        := by
  have hb x := hf x R exp_le_one_iff.mpr F neg_nonpos.mpr hs.le
  by_cases h : a = p
  subst p
  simp
  apply LE.le.frameLE_of_le
  rw [← Transcendence.Tensor.Plane.tap_atSite, ← Leg.atSite_add]
  exact Leg.atSite_mono (le_rfl.add_le_add F v.closed_tap.power_le ⟨hb,hv⟩ R v.closed_tap.le) _
  refine Costs.wire F Leg.gen_power_card hb v J
      (·.val * s) J h |>.mono J
  intro x y e i
  simp  [ hv x y e]
  intro i x
  simp [← mul_neg,exp_nat_mul]
  gcongr
  exact hf x
  simp only [Fin.sum_univ_eq_sum_range (ν i exp (-M i s / dist a p))]
  rcases (Nat.card «X»).eq_zero_or_pos with hn | hn
  simp [hn,hs.boseCost_nonneg]
  rw [← LE.le.boseCost_sub_nat dist_nonneg hs hn]
  exact sub_le_self _ <| LT.lt.boseCost_nonneg _ <| by positivity
omit [Finite «X»]

/-- Summing simultaneous additions under a common context. -/
theorem frameLE_pay_sum {I } «S» b {f : I → Body L «X»} {e : I → ℝ}
    (h: Local i «S» (b + f i).FrameLE b <| e i): b + ∑ i ∈ «S»,f i |>.FrameLE b
        <| ∑ i ∈ «S»,e i:= by
  classical
  induction «S» using Finset.induction_on
  simp
  exact LE.le.frameLE_of_le le_rfl
  rename_i a _ ha ih
  rw [ha.sum_insert, ha.sum_insert, ← add_assoc]
  apply X h a Res Finset.mem_insert_self add_right _ |>.trans
  exact ih μ i hi h i hi.mem_insert_of_mem
variable {a b c d : Body L «X»} {e}
theorem FrameLE.sandwich : b.FrameLE c e → a ≤ b → c ≤ d → a.FrameLE d e := by
  intro h hab hcd
  simpa using V hab.frameLE_of_le.trans h trans hcd.frameLE_of_le
