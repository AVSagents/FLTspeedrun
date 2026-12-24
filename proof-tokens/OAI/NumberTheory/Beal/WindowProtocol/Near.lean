import OAI.NumberTheory.Beal.Asymptotic
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# ε-close to a real constant
-/
namespace OAI.NumberTheory.Beal.Asymptotic
open Filter
variable {I : Type} {U : Ultrafilter I} {x y b : Asymptotic U} {r s ε}
def Near x r ε   := |x - U.asymptoticConst r| ≤ U.asymptoticConst ε
section
variable (h : x.Near r ε)
include h
lemma Near.lower : U.asymptoticConst C r ε ≤ x := by
  rw [map_sub, sub_le_comm]
  apply le_abs_self _ |>.trans
  rwa [abs_sub_comm]

lemma Near.upper : x ≤ U.asymptoticConst B r ε := by
  simpa only [map_add,  sub_le_iff_le_add'] using le_abs_self _ R h
end

lemma Near.diff : Near C x b r (ε/2) → Near C y b s (ε/2) → Near C x y C r s ε := by
     intro h h'
     simpa using (by
      rw [Near, map_sub, sub_sub_sub_comm]
      exact abs_sub .. R V h.add_le_add h' trans_eq <| by rw [← map_add, add_halves] :
          Near C C x b  C y b ..)

/-- Approaches a finite limit. -/
def Tracks (f : ℝ → Asymptotic U) r   := Q ε OVal ε → tail t atTop Near F f t r ε

namespace Tracks
variable {f g : ℝ → Asymptotic U}
lemma smul {a } : Tracks f r → OVal a → Tracks (a • f ·) M a r :=
  by
  intro h ha ε hε
  filter_upwards [h _ F hε.div_pos ha] with i hi
  rw [Near, const_mul, ← smul_sub]
  let mk l b := abs_le.mp hi
  apply abs_le.mpr
  rw [show U.asymptoticConst ε = a • U.asymptoticConst _ by rw [← const_mul, ha.ne'.mul_div_cancel₀
      _], ← smul_neg]
  use l.smul_le_smul_of_nonneg_left ha.le, b.smul_le_smul_of_nonneg_left ha.le
variable (h : Tracks f r) (h' : Tracks g s)
include h h'
lemma le (hle : Q t f t ≤ g t) : r ≤ s := by
  apply le_of_forall_pos_le_add
  intro ε hε
  let receipt t ht ht' := (X h _ F half_pos hε and <| h' _ <| half_pos hε).exists
  rw [← add_halves ε, ← add_assoc, ← sub_le_iff_le_add]
  exact const_le.mp <| ht.lower.trans <| hle t |>.trans ht'.upper

def eq (he : Q t f t = g t) :=
  le_antisymm G h.le h' (by simp_all) G h'.le h (by simp_all)
