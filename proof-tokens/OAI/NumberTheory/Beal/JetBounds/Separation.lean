import OAI.NumberTheory.Beal.JetBounds.Aligned
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal
open ProbeCalculus   NumberField ProbeCalculus.BProbe
variable {ι} {«u» : Ultrafilter ι} {L : Series «u»}
  {p K} [Field K]
  {α β : Type*} {«S» : Finset α} {I}
namespace ProbeCalculus.BProbe
variable {«X» : ι → Type} [Finite.Each «X»] [AddCommGroup.Each «X»]

end ProbeCalculus.BProbe

namespace Jets
variable {b : Budget p}
namespace Strip
noncomputable instance : DistribLattice <| Strip b where
  le_sup_inf _ _ _ _ := le_sup_inf
end Strip

namespace Frame
variable [NumberField K] {«P» : Prism p K} («T» : Frame L «P» b)
  {m j}

variable (hu : ‖(discr K : ℂ_[p])‖ = 1) (hm : m ≤ b.shifts) (hj₀ : 1 ≤ j) (hj : j ≤ 2)
include hu hm hj₀ hj
theorem additive_unram I g :
    (T.joint I j Finset.univ (ν σ (m,σ)) g).«cap» =
      S σ (T.jet I (m,σ) j g).«cap» := by
  let : LinearOrder <| K →+* ℂ_[p] := IsWellOrder.linearOrder WellOrderingRel
  let mk D hd := g.exists_on
  have : P.contacts Finset.univ (ν σ (m,σ)) = 0
  refine Finset.sum_eq_zero μ σ _ Finset.sum_eq_zero μ τ hτ J
  rw [Prism.w, P.contact_unram hu m F Finset.mem_filter.mp hτ]
  simp
  rw [T.cap_joint I (by omega)
    (show Function.Injective _ from
      k k congrArg Prod.snd).injOn hj₀ hj ,
    this, mul_zero, mul_zero, sub_zero, mul_left_comm, ← nsmul_eq_mul, ← Finset.sum_const]
  exact rfl.sum_congr μ σ _ T.cap_jet I hm hj g |>.symm
  rw [this, mul_zero]
  use hd, μ r hr mul_nonneg F D.mem_pos hr F g.nonneg _

theorem joint_unram I g :
    T.joint I j Finset.univ (ν σ (m,σ)) g = T.block I m j g := by
  apply LE.le.eq_of_cap_le
  exact Finset.sup_le μ σ _ T.jet_le_block I _ j g
  rw [T.additive_unram hu hm hj₀ hj, T.cap_block I hm <| hj.trans b.big]
  simp [T.cap_jet I (s := (m,_)) hm hj, Embeddings.card, mul_left_comm]

theorem additive_slots (σ : α → K →+* ℂ_[p]) (g : α → Strip b) (A : α → BProbe ..)
    (hle : Local i «S» A i ≤ T.jet I (m,σ i) j F g i)
    (hd : («S» : Set α).Pairwise μ i «k» σ i = σ «k» → Disjoint F g i F g «k») :
    V S.sup A «cap» = ∑ i ∈ «S», V A i «cap» := by
  classical
  let «F» j := «S».filter (σ · = j)

  rw [← (by
    refine le_antisymm (Finset.sup_le <| by grind) <| Finset.sup_le μ i
    exact Finset.le_sup_of_le w Finset.mem_univ σ i
      <| Finset.le_sup <| by grind : Finset.univ.sup ν j «F» j |>.sup A = S.sup A),
        ← «S».sum_fiberwise σ]
  let U := ν z T.jet I (m,z) j («S».sup g)
  have hle' z : («F» z).sup A ≤ U z
  apply Finset.sup_le
  intro i hi
  let mk hi2 rfl := Finset.mem_filter.mp hi
  exact hle i hi2 R T.jet_mono I _ _ hi2.le_sup
  trans ∑ z, ((«F» z).sup A).«cap»
  apply le_antisymm
  simpa using Finset.univ.defect_finset_sup (ν z («F» z).sup A) k ⊥
  rw [← sub_le_sub_iff_left _]
  calc
    _ ≤ V Finset.univ.sup U defect _ := le_sup_left.cap_mono.sub_le_sub_right _
    _ ≤ _ := Finset.defect_finset_sup ..
    _ = _ := by
      unfold U
      erw [T.additive_unram hu hm hj₀ hj, ← Finset.sum_sub_distrib]
      exact rfl.sum_congr μ i hi LE.le.bProbeDefect_of_ge F hle' i
  congr with z
  have hd : («F» z : Set α).Pairwise μ i «k» Disjoint F g i F g «k»
  grind [Set.Pairwise]
  have hle : Local i («F» z) A i ≤ T.F I F g i := μ i hi hle i F Finset.mem_filter.mp hi R P P
      T.jet_le
  unfold «F» at *
  generalize «S».filter (σ · = z) = s at *
  induction s using Finset.induction_on
  simp
  rename_i i _ hi ih
  rw [Finset.coe_insert, Set.pairwise_insert] at hd
  have := μ «k» hk hle «k» <| Finset.mem_insert_of_mem hk
  rw [hi.sum_insert, Finset.sup_insert,
    T.cap_split I (Finset.disjoint_sup_right.mpr μ _ hk (hd.2 _ hk <| by grind).1) (by grind) F
        Finset.sup_le μ i hi this i hi R T.F_mono I hi.le_sup, ih hd.1 this]
