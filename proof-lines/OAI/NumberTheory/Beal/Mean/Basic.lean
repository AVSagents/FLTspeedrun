module -- Revised for ShortFLT9, adapted from OpenAI.
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Pi
public import Mathlib.Algebra.Module.LinearMap.Basic
open scoped Classical
@[expose] public noncomputable section
namespace OAI.NumberTheory.Beal
/-- A mean on bounded functions. Only use positivity on bounded functions. -/
structure Mean (X : Type*) where
  toLinearMap : (X → ℝ) →ₗ[ℝ] ℝ
  const' (c : ℝ) : toLinearMap (fun _ => c) = c
  nonneg' {f : X → ℝ} (h : ∀ x, 0 ≤ f x) {c : ℝ} (hc : ∀ x, f x ≤ c) : 0 ≤ toLinearMap f

namespace Mean
variable {X Y : Type*}
/-- Bounded function. -/
def Bdd (f : X → ℝ) : Prop := ∃ c : ℝ, ∀ x, |f x| ≤ c

namespace Bdd
lemma const (c : ℝ) : Bdd (fun _ : X => c) := ⟨|c|, fun _ => le_rfl⟩
lemma of_interval {f : X → ℝ} {a b : ℝ} : (∀ x, a ≤ f x) → (∀ x, f x ≤ b) → Bdd f :=
    fun ha hb => ⟨max b (-a), fun x => (max_le_max (hb x) (neg_le_neg (ha x)))⟩

lemma add {f g : X → ℝ} : Bdd f → Bdd g → Bdd (f + g) := fun ⟨a, ha⟩ ⟨b, hb⟩ => ⟨a+b, fun x =>
    (abs_add_le (f x) (g x)).trans (add_le_add (ha x) (hb x))⟩

lemma neg {f : X → ℝ} (hf : Bdd f) : Bdd (-f) := hf.elim fun a ha => ⟨a, fun x => (abs_neg
    (f x)).le.trans (ha x)⟩

lemma sub {f g : X → ℝ} (hf : Bdd f) (hg : Bdd g) : Bdd (f - g) := by
  simpa only [sub_eq_add_neg] using hf.add hg.neg

lemma smul {f : X → ℝ} (hf : Bdd f) (c : ℝ) : Bdd (c • f) := by
  obtain ⟨a, ha⟩ := hf
  exact ⟨|c| * a, fun x => (abs_mul c (f x)).le.trans
    (mul_le_mul_of_nonneg_left (ha x) (abs_nonneg c))⟩
end Bdd

instance : FunLike (Mean X) (X → ℝ) ℝ where
  coe m := m.toLinearMap
  coe_injective := fun ⟨_,_,_⟩ ⟨_,_,_⟩ h => by
    simp_all

instance : LinearMapClass (Mean X) ℝ (X → ℝ) ℝ where
  map_add m := m.toLinearMap.map_add'
  map_smulₛₗ m := m.toLinearMap.map_smul'

variable (m : Mean X)
@[simp] lemma const (c : ℝ) : m (fun _ => c) = c := m.const' c
lemma nonneg {f} : Bdd f → (∀ x, 0 ≤ f x) → 0 ≤ m f :=
    fun ⟨a, ha⟩ h => m.nonneg' h fun x => le_abs_self _ |>.trans <| ha x

lemma mono {f g} (hf : Bdd f) (hg : Bdd g) (h : ∀ x, f x ≤ g x) : m f ≤ m g := by
  simpa [← sub_nonneg, ← map_sub] using m.nonneg (hg.sub hf) fun x => sub_nonneg.mpr (h x)

lemma le_const {f c} (hf : Bdd f) (h : ∀ x, f x ≤ c) : m f ≤ c :=
  (m.mono hf (.const c) h).trans (m.const c).le
lemma const_le {f c} (hf : Bdd f) (h : ∀ x, c ≤ f x) : c ≤ m f :=
  (m.const c).ge.trans (m.mono (.const c) hf h)
lemma abs_le {f c} (h : ∀ x, |f x| ≤ c) : |m f| ≤ c :=
  _root_.abs_le.mpr ⟨m.const_le ⟨c,h⟩ <| by grind,
    m.le_const ⟨c,h⟩ <| by grind⟩

include m in
lemma nonempty : Nonempty X := by
  by_contra
  exact zero_lt_one.not_ge <| (m.const_le (.const _) <| by simp_all).trans (m.const 0).le

/-- Pushforward. -/
def map (g : X → Y) : Mean Y where
  toLinearMap := {
    toFun := fun f => m (f ∘ g)
    map_add' := fun f h => map_add m (f ∘ g) (h ∘ g)
    map_smul' := fun c f => map_smul m c (f ∘ g)
  }
  const' := m.const'
  nonneg' h _ hc := m.nonneg' (fun x => h (g x)) (fun x => hc (g x))

/-! Helper forms of linearity for rewriting expressions under binders. -/

lemma add f g : m (fun x => f x + g x) = m f + m g := map_add ..
lemma sub f g : m (fun x => f x - g x) = m f - m g := map_sub ..
lemma mul a f : m (a * f ·) = a * m f := map_smul m ..
lemma sum {I : Type*} (s : Finset I) (f : I → X → ℝ) :
    m (fun x => ∑ i ∈ s, f i x) = ∑ i ∈ s, m (f i) := by
  rw [← map_sum]
  congr
  ext x
  simp

lemma Bdd.sum {I} s (f : I → X → ℝ)
    (hf : ∀ i ∈ s, Bdd <| f i) : Bdd fun x => ∑ i ∈ s, f i x := by
  induction s using Finset.induction_on with
  | empty => simpa using Bdd.const ..
  | insert i s his ih =>
    simp [Finset.sum_insert his]
    exact (hf i <| by simp).add <| ih fun j hj => by
      grind
end Mean
end OAI.NumberTheory.Beal
