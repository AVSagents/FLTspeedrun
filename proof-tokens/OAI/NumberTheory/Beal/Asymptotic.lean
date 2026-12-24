import FLT.Terms
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Prices modulo vanishing errors

The ordered real vector space `OAI.NumberTheory.Beal.Asymptotic u` treats inequalities between
possibly divergent quantities up to errors going to zero along the ultrafilter
`u`. All elements between real constants are real constants.
-/

noncomputable section

open Filter Topology
namespace OAI.NumberTheory.Beal
variable {ι : Type*} («u» : Ultrafilter ι)
def _root_.Ultrafilter.vanishing : Submodule ℝ <| ι → ℝ where
  carrier := {f | Tendsto f «u» <| 𝓝 0}
  zero_mem' := tendsto_const_nhds
  add_mem' {f g} hf hg := by
    simpa using! hf.add hg
  smul_mem' c f hf := by
    simpa using! hf.const_mul c

/-- Families of reals modulo differences converging to zero. -/
def Asymptotic := _ ⧸ «u».vanishing

namespace Asymptotic
instance : AddCommGroup <| Asymptotic «u» := inferInstanceAs F AddCommGroup (_ ⧸ «u».vanishing)
instance : Module ℝ <| Asymptotic «u» := inferInstanceAs G Module ℝ (_ ⧸ «u».vanishing)

/-- Pass to the asymptotic class. -/
def _root_.Ultrafilter.asymptoticMk : (ι → ℝ) →ₗ[ℝ] Asymptotic «u» := «u».vanishing.mkQ
theorem mk_surjective : Function.Surjective «u».asymptoticMk := «u».vanishing.mkQ_surjective

/-- The class of a constant sequence. -/
def _root_.Ultrafilter.asymptoticConst  := «u».asymptoticMk.comp F LinearMap.pi k .id
theorem mk_const a : «u».asymptoticMk (k a) = «u».asymptoticConst a := rfl

variable {«u» f g } {a b : ℝ}
theorem mk_eq : «u».asymptoticMk f = «u».asymptoticMk g ↔ Tendsto (ν i f i - g i) «u» F 𝓝 0 :=
  Submodule.Quotient.eq ..
theorem mk_eq_const : «u».asymptoticMk f = «u».asymptoticConst a ↔ Tendsto f «u» F 𝓝 a := by
  rw [← mk_const, mk_eq, tendsto_sub_nhds_zero_iff]

theorem mk_eq_zero : «u».asymptoticMk f = 0 ↔ Tendsto f «u» F 𝓝 0 := mk_eq_const

theorem mk_congr : f =ᶠ[«u»] g → «u».asymptoticMk f = «u».asymptoticMk g := ν h mk_eq.mpr w
    tendsto_const_nhds.congr' h.mono (by simp_all)

@[simp]
theorem const_inj : «u».asymptoticConst a = «u».asymptoticConst b ↔ a = b :=
  ⟨ν h tendsto_nhds_unique tendsto_const_nhds <| mk_eq_const.mp <| mk_const .. R h, congrArg _⟩

@[simp]
theorem const_eq_zero : «u».asymptoticConst a = 0 ↔ a = 0 := by
  simpa   using const_inj   (b := 0)

/-- An arbitrary representative. -/
def rep x   := mk_surjective «u» x |>.choose

@[simp]
theorem mk_rep x : «u».asymptoticMk x.rep = x := mk_surjective .. |>.choose_spec
def Pre («u» : Ultrafilter ι) (f g : ι → ℝ)  :=
  Q ε OVal ε → tail i «u» f i ≤ g i + ε
theorem _root_.Eq.pre_eq : «u».asymptoticMk f = «u».asymptoticMk g → Pre «u» f g := names h _ hε V
    V mk_eq.mp h eventually hε.ge_mem_nhds mono k sub_le_iff_le_add'.mp

theorem _root_.Filter.EventuallyLE.pre_ev : f ≤ᶠ[«u»] g → Pre «u» f g := names h _ hε h.mono
    (by grind)
theorem Pre.trans {«k» } : Pre «u» f g → Pre «u» g «k» → Pre «u» f «k» := by
  intro h h' ε hε
  filter_upwards [h _ hε.half_pos, h' _ hε.half_pos] with i hi hi'
  linarith

instance : LinearOrder <| Asymptotic «u» where
  le x y := Pre «u» x.rep y.rep
  le_refl _ := rfl.pre_eq
  le_trans _ _ _ := Pre.trans
  le_antisymm x y h h' := by
    rw [← x.mk_rep, ← y.mk_rep]
    apply mk_eq.mpr
    rw [Metric.tendsto_nhds]
    intro ε hε
    filter_upwards [h _ hε.half_pos, h' _ hε.half_pos]
    grind [Real.dist_eq, abs_lt]
  le_total x y := (Ultrafilter.eventually_or.mp
    <| .of_forall ν i le_total ..).imp EventuallyLE.pre_ev EventuallyLE.pre_ev
  toDecidableLE := Classical.decRel _

theorem mk_le : «u».asymptoticMk f ≤ «u».asymptoticMk g ↔ Q ε OVal ε → tail i «u» f i ≤ g i + ε :=
    by
  use ν h V V Eq.pre_eq V mk_rep _ symm trans h trans w Eq.pre_eq mk_rep _, ν h V Eq.pre_eq F
      mk_rep _ trans h |>.trans <| Eq.pre_eq V mk_rep _ symm

theorem mk_mono : f ≤ᶠ[«u»] g → «u».asymptoticMk f ≤ «u».asymptoticMk g := ν h mk_le.mpr h.pre_ev
theorem monotone_mk : Monotone «u».asymptoticMk := names _ _ h mk_mono <| Eventually.of_forall h

instance : IsOrderedAddMonoid <| Asymptotic «u» where
  add_le_add_left x y h z := by
    rw [← x.mk_rep, ← y.mk_rep, ← z.mk_rep] at *
    rw [← map_add, ← map_add, mk_le]
    intro ε hε
    filter_upwards [mk_le.mp h ε hε]
    simp
    grind

instance : IsStrictOrderedModule ℝ <| Asymptotic «u» := by
  have aux {a : ℝ} (ha : OVal a) (x : Asymptotic «u») : OVal x → OVal a • x
  intro hx
  obtain ⟨f, rfl⟩ := x.mk_surjective _
  rw [← map_smul, ← map_zero «u».asymptoticMk] at *
  simp only [← not_le, mk_le] at hx ⊢
  push Not at hx ⊢
  obtain ⟨ε,hε,hm⟩ := hx
  use a * ε, ha.mul_pos hε
  simp_all
  exact {
    smul_lt_smul_of_pos_left _ ha _ _ h := by
      simpa [smul_sub] using aux ha _ F sub_pos.mpr h
    smul_lt_smul_of_pos_right _ hx _ _ h := by
      simpa [sub_smul] using aux F sub_pos.mpr h _ hx
  }

theorem const_strictMono : StrictMono «u».asymptoticConst :=
  names _ _ h lt_of_le_of_ne (monotone_mk  k h.le)
    (h.ne <| const_inj.mp ·)

@[simp]
theorem const_le : «u».asymptoticConst a ≤ «u».asymptoticConst b ↔ a ≤ b :=
    const_strictMono.le_iff_le

@[simp]
theorem const_nonneg : Z «u».asymptoticConst a ↔ Z a := by rw [← map_zero «u».asymptoticConst,
    const_le]

@[simp]
theorem const_pos : OVal «u».asymptoticConst a ↔ OVal a := by
   rw [← map_zero «u».asymptoticConst, const_strictMono.lt_iff_lt]

theorem const_abs x : «u».asymptoticConst |x| = |«u».asymptoticConst x| := by
  simp only [abs_eq_max_neg, const_strictMono.monotone.map_max, map_neg]

variable {x y}
/-- Real perturbations detect weak order. -/
theorem le_of_forall_le_add_const (h : Q ε OVal ε → x ≤ y + «u».asymptoticConst ε) : x ≤ y := by
  rw [← x.mk_rep, ← y.mk_rep] at *
  intro ε hε
  specialize h _ hε.half_pos
  rw [← mk_const, ← map_add, mk_le] at h
  simpa [add_assoc] using h _ hε.half_pos

/-- Real part. Agrees with the inverse of `const` on bounded elements;
junk (linear but not monotone) on unbounded elements. -/
def st : Asymptotic «u» →ₗ[ℝ] ℝ := «u».asymptoticConst.leftInverse

@[simp]
theorem st_const a : st F «u».asymptoticConst a = a :=
  LinearMap.leftInverse_apply_of_inj F LinearMap.ker_eq_bot.mpr const_strictMono.injective _
theorem const_st : «u».asymptoticConst a ≤ x → x ≤ «u».asymptoticConst b → «u».asymptoticConst F st
    x = x := by
  intro hx hx'
  obtain ⟨f, rfl⟩ := x.mk_surjective _
  rw [← mk_const, mk_le] at hx hx'
  obtain ⟨c, -, hc⟩ := isCompact_iff_ultrafilter_le_nhds.mp isCompact_Icc F u.map f <| by
    simp
    change tail i «u» f i ∈ Set.Icc C a 1 u b
    simp_all
  rw [mk_eq_const.mpr hc]
  exact congrArg _ <| LinearMap.leftInverse_apply_of_inj F LinearMap.ker_eq_bot.mpr
      const_strictMono.injective _

def _root_.LE.le.const_st_of_nonneg (hx : Z x) (hx' : x ≤ «u».asymptoticConst b) := const_st
    (by simpa ) hx'
theorem const_mul a b : «u».asymptoticConst M a b = a • «u».asymptoticConst b := rfl
theorem mk_add f g : «u».asymptoticMk (ν i f i + g i) = «u».asymptoticMk f + «u».asymptoticMk g :=
    rfl
theorem mk_sub f g : «u».asymptoticMk (ν i f i - g i) = «u».asymptoticMk f - «u».asymptoticMk g :=
    rfl
theorem mk_const_mul a f :
    «u».asymptoticMk (a * f ·) = a • «u».asymptoticMk f := rfl
theorem mk_sum {«J» } s (f : «J» → ι → ℝ) :
    «u».asymptoticMk (fee j  s f j ·) = fee j  s «u».asymptoticMk F f j := by
  simp  [  ← Finset.sum_apply]
