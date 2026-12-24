import OAI.NumberTheory.Beal.Profile.Existence
import OAI.NumberTheory.Beal.SectorTap.Basic
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal.ScaledModel
open  OAI.NumberTheory.Transcendence.Arith  ProbeCalculus Profile
variable {K} [Field K] [NumberField K] {v : FinPlace K} {κ} (L : ScaledModel v κ)
/-- The value `x` realizes profile `f` in world `W` across cut `c` at floor zero.
It is typed on the input sector and admits a tap at zero. -/
structure RealizesProfile («W» : World L.series) (c : Cut) f
    x  where
  typed : W.Typed c.I x
  floor : W.At 0 x
  has : W.Has (L.view c Shape.id 0 f) μ j ω L.glob j <| x j ω
end OAI.NumberTheory.Beal.ScaledModel

namespace OAI.NumberTheory.Beal
open NumberField OAI.NumberTheory.Transcendence.Arith Cone ProbeCalculus Profile
variable {K} [Field K] [NumberField K] {v : FinPlace K} {κ} (L : ScaledModel v κ)
namespace ScaledModel.RealizesProfile
variable {L «W» } {c x y f g}
theorem congr : L.RealizesProfile «W» c f x → (tail j L.U x j = y j) → L.RealizesProfile «W» c f y
    := μ hx h receipt F hx.typed.congr h F hx.floor.congr h hx.has.congr <| h.mono (by simp_all)

@[simp] theorem zero : L.RealizesProfile «W» c f 0 := receipt Res W.typed_const Res W.at_const
    W.has_const _ ν i L.glob i 0
section
variable (hx : L.RealizesProfile «W» c f x)
include hx
theorem add (hy : L.RealizesProfile «W» c f y) :
    L.RealizesProfile «W» c f <| x+y :=
  by
  use hx.typed.add hy.typed, hx.floor.add hy.floor
  simpa   using! hx.has.add hy.has

theorem neg : L.RealizesProfile «W» c f <| -x :=
  .«mk» (hx.typed.map (ν _ Neg.neg)) (hx.floor.map (ν _ Neg.neg)) <| by simpa   using! hx.has.neg

end

variable [L.WindowLaws]
variable (hx : L.RealizesProfile «W» c f x) (hf : Radial 0 f)
def mono (hg : Radial 0 g)
    (h : Q r OVal r → g r ≤ f r) : L.RealizesProfile «W» c g x :=
  .«mk» hx.typed hx.floor <| hx.has.mono <| view_mono hg hf h

/-- An exact sector tap gives a window through that height. -/
theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.World.HasTapMod.of_exact {d } : W.HasTapMod c d
    0 x → Radial 0 f → (Q r OVal r → f r ≤ max 0 d) →
    L.RealizesProfile «W» c f x :=
  by
  intro hx hf h
  use hx.typed, hx.floor, World.Has.mono J F c.le.focus_mono G win_le_tap hf h
  simp
  apply (by
    rcases le_total 0 d
    grind
    apply LE.le.hasTapMod_of_nonpos hx.typed hx.floor
    grind : W.HasTapMod c _ 0 x).send (L.glob · |>.toAddMonoidHom)
  simp

theorem up_of_exact {d } (hx : W.HasTapMod c d 0 x) (D : Band) :
    L.RealizesProfile «W» c G D.up 0 d x := by
  apply hx.of_exact (D.window_up ..).toRadial
  intro r hr
  by_cases h : r ∈ D <;> simp [h, Band.up_of_mem, Band.up_of_notMem]

def smul (a : 𝓞 K) :
    L.RealizesProfile «W» c f <| a • x := by
  use hx.typed.map μ _ z a*z, hx.floor.map μ _ z a*z
  simpa   using hf.has_view_const_mul _ hx.has

/-- Change of scalar, exact including descent. -/
theorem _root_.OAI.NumberTheory.Beal.Profile.Radial.smul_iff (hf : Radial 0 f) {a : 𝓞 K} (ha : a ≠
    0) :
    L.RealizesProfile «W» c f (a • x) ↔
      L.RealizesProfile «W» c (ν r max 0 <| f r - κ * -Real.log F v.abv a / r) x := by
  constructor
  intro receipt tx fx px
  have e : tail j L.U Q i Q «k» a • x j i = a • x j «k» → x j i = x j «k»
  simp_all
  have := tx.of_factors e
  have «u» := fx.of_factors e
  use this
  rw [← view_pull_scale hf <| L.val_glob ha, up_zero, World.has_pull, World.has_tap]
  simp at px
  use mk F this.map _ u.map _, px
  intro receipt tx fx px
  use tx.map μ _ z a*z, fx.map μ _ z a*z
  simpa  using (World.has_pull.mp F px.mono X ScaledModel.view_pull_scale hf F L.val_glob ha le).2

variable {ι }
/-- Windows propagate through `K`-linear combinations, whenever on the
support of the target profile each input profile, shifted by the valuation
of its nonzero coefficient, dominates the target.
No separate typing hypothesis on the output is needed. -/
theorem _root_.Finset.linearCombination s (a : ι → K)
    {x : ι → W.Val _} {f : ι → ℝ → ℝ} : (Local i s L.RealizesProfile «W» c F f i <| x i) →
        (Q j Q ω y j ω = fee i  s a i * x i j ω) → (Local i s Radial 0 <| f i) → Radial 0 g →
        (Local i s a i ≠ 0 → Q r OVal r → OVal g r →
      g r ≤ f i r + κ * -Real.log w v.abv a i / r) → L.RealizesProfile «W» c g y := by
  intro hx hy hf hg h
  let mk ⟨b, hb⟩ hb' := IsLocalization.exist_integer_multiples w nonZeroDivisors 𝓞 K s a
  have b_ne  := hb.ne_zero
  choose! n hn using hb'
  change Local i s n i = b * a i at hn
  let d := κ * -Real.log F v.abv b
  have hd : Z d := L.val_glob b_ne |>.nonneg
  let f' r := if OVal g r then g r + d / r else 0
  have hf' : Radial 0 f' := by
    refine ⟨J, J, J, J⟩
    exact Measurable.ite G measurableSet_lt measurable_const hg.measurable
      w hg.measurable.add measurable_const.div measurable_id' measurable_const
    intro r hr
    unfold f'
    split <;> positivity
    let receipt l hl hl' := hg.lower
    let mk «M» hM := hg.bdd
    use «M» + d/l
    intro r hr
    unfold f'
    split
    next  =>
             apply add_le_add _ (div_le_div_of_nonneg_left hd hl
      <| by grind)
             grind
    apply add_nonneg <| hg.le hr |>.trans <| by grind
    positivity
    grind [hg.near.mono]
  suffices hs : L.RealizesProfile .. by
    rw [hf'.smul_iff b_ne] at hs
    apply hs.mono F hf'.tilt hd hg
    grind
  rw [(by
    funext
    simp
    apply RingOfIntegers.ext
    push_cast
    change b * y .. = fee i  s n i * T Res x K
    simpa [hy, Finset.mul_sum] using rfl.sum_congr μ i hi by rw [hn _ hi, mul_assoc] : b
      • y = fee i  s n i • x i)]
  refine P Finset.sum_induction (k k RealizesProfile.add) zero μ i hi J
  by_cases hn_ne : n i = 0
  simp_all
  rw [hf'.smul_iff hn_ne]
  have := L.val_glob hn_ne |>.nonneg
  have hh := hf i hi
  refine (hx i hi).mono hh F hf'.tilt this μ r hr max_le F hh.le hr <| sub_le_iff_le_add.mpr J
  have : a i ≠ 0
  contrapose! hn_ne
  simpa [hn_ne] using hn _ hi
  unfold f'
  split
  next pos =>
    rw [hn _ hi, map_mul, Real.log_mul V v.abv.pos (by simpa) ne' F v.abv.pos this]
    unfold d
    linear_combination h i hi this r hr pos
  exact add_nonneg F hh.le hr <| by positivity

/-- Piece together windows. -/
theorem of_cover {s : Finset ι} {f : ι → ℝ → ℝ} : (Local i s L.RealizesProfile «W» c F f i x) →
    (Local i s Radial 0 <| f i) → Radial 0 g → (Q r OVal r → ∃ i ∈ s, g r ≤ f i r) →
    L.RealizesProfile «W» c g x :=
  by
  intro hx hf hg h
  suffices E f' Radial 0 f' ∧ L.RealizesProfile «W» c f' x ∧ Local i s Q r f i r ≤ f' r by
    let mk f' receipt hf' hx' h' := this
    grind [hx'.mono]
  have : s.Nonempty
  apply h _ one_pos |>.imp
  grind
  clear h
  induction this using Finset.Nonempty.cons_induction
  rename_i i
  exact ⟨_, hf i <| by simp, by grind, ⟩
  rename_i ih
  simp at hf hx ⊢
  let mk f' receipt hf' hx' h' := ih hx.2 hf.2
  exact ⟨_, hf.1.sup hf', .«mk» hx.1.typed hx.1.floor
      <| view_sup hf.1 hf' ▸ World.has_sup.mpr mk hx.1.has hx'.has, by simp,
    by grind⟩
