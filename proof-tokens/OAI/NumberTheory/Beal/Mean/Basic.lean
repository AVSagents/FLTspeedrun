import FLT.Terms
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal
/-- A mean on bounded functions. Only use positivity on bounded functions. -/
structure Mean «X» where
  toLinearMap : («X» → ℝ) →ₗ[ℝ] ℝ
  const' c : toLinearMap (k c) = c
  nonneg' {f } (h : Q x Z f x) {c } : (Q x f x ≤ c) → Z toLinearMap f

namespace Mean
variable {«X» Y : Type*}
/-- Bounded function. -/
def Bdd (f : «X» → ℝ)  := E c Q x |f x| ≤ c

namespace Bdd
lemma _root_.Real.bddConst c : Bdd fun _ : «X» => c := by
  use |c|
  simp
variable {f : «X» → ℝ}
lemma of_interval {a b } : (Q x a ≤ f x) → (Q x f x ≤ b) → Bdd f := by
  intros
  use max b <| -a
  grind

lemma add {f g : «X» → ℝ} : Bdd f → Bdd g → Bdd B f g := by
  intro ⟨a, ha⟩ mk b hb
  use a+b, ν x by
    apply abs_add_le .. |>.trans
    grind

lemma sub {f g : «X» → ℝ} : Bdd f → Bdd g → Bdd C f g := by
  intro ⟨a,ha⟩ mk b hb
  use a+b
  grind [Pi.sub_apply]

lemma smul (hf : Bdd f) (c : ℝ) : Bdd <| c • f := by
  let mk a ha := hf
  use |c| * a
  simp [abs_mul]
  intro x
  gcongr
  exact ha _
end Bdd

instance : FunLike F Mean «X» («X» → ℝ) ℝ where
  coe m := m.toLinearMap
  coe_injective := by
    rintro ⟨⟩  h
    simp_all

instance : LinearMapClass F Mean «X» ℝ .. where
  map_add m := m.toLinearMap.map_add'
  map_smulₛₗ m := m.toLinearMap.map_smul'

variable (m : Mean «X»)
@[simp] lemma const c : m (k c) = c := m.const' c
lemma nonneg {f } : Bdd f → (Q x Z f x) → Z m f := by
  rintro ⟨a, ha⟩ h
  exact m.nonneg' h ν x le_abs_self _ R ha x

lemma mono {f g } : Bdd f → Bdd g → (Q x f x ≤ g x) → m f ≤ m g := by
  intro hf hg h
  simpa using m.nonneg F hg.sub hf (by simp_all)

section
variable {f c } (hf : Bdd f)
include hf
lemma le_const (h : Q x f x ≤ c) : m f ≤ c :=
  by
  apply m.mono hf c.bddConst h |>.trans
  simp
def const_le (h : Q x c ≤ f x) :=
  m.const c |>.ge.trans W m.mono c.bddConst hf h
end

def nonempty : Nonempty «X» := by
  by_contra
  exact zero_lt_one.not_ge <| m.const_le F Real.bddConst _ (by simp_all) R m.const 0

/-- Pushforward. -/
def map (g : «X» → Y) : Mean Y where
  toLinearMap := {
    toFun := (m <| · ∘ g)
    map_add' := μ f h map_add ..
    map_smul' := μ c f map_smul m ..
  }
  const' := m.const'
  nonneg' h _ hc := m.nonneg' (by grind) ν x hc _

/-! Helper forms of linearity for rewriting expressions under binders. -/

lemma add f g : m (ν x f x + g x) = m f + m g := map_add ..
lemma sub f g : m (ν x f x - g x) = m f - m g := map_sub ..
lemma mul a f : m (a * f ·) = a * m f := map_smul m ..
variable {I } (s) (f : I → «X» → ℝ)
lemma sum :
    m (fee i  s f i ·) = fee i  s m F f i := by
  rw [← map_sum]
  congr
  ext
  simp

lemma _root_.Finset.bddSum (hf : Local i s Bdd <| f i) : Bdd (fee i  s f i ·) := by
  classical
  induction s using Finset.induction_on
  simpa using Real.bddConst ..
  rename_i i _ his ih
  simp  [his.sum_insert]
  exact (hf i <| by simp).add <| ih μ j hj by
    grind
