import OAI.NumberTheory.Beal.Asymptotic
-- Revised for ShortFLT9, adapted from OpenAI.

noncomputable section
namespace OAI.NumberTheory.Beal
variable {ι κ : Type*} («u» : Ultrafilter ι) (v : Ultrafilter κ)
/-- Tensor product ultrafilter (first is outer, second inner). -/
def _root_.Ultrafilter.bealTensor : Ultrafilter <| ι × κ := u.bind (v.map <| Prod.mk ·)
variable {«u» v} in
theorem eventually_tensor {p : ι × κ → Prop} :
    (tail ik F «u».bealTensor v p ik) ↔ tail i «u» tail «k» v p (i,«k») := Iff.rfl

namespace Asymptotic
def iterMono {f g : ι × κ → ℝ}
    (h : tail i «u» v.asymptoticMk (ν «k» f (i,«k»)) ≤ v.asymptoticMk ν «k» g _) :=
  mk_le.mpr μ ε hε eventually_tensor .. |>.mpr <| h.mono μ _ hi mk_le.mp hi ε hε

theorem iterEq {f g }
    (h : Q i v.asymptoticMk (ν «k» f (i,«k»)) = v.asymptoticMk ν «k» g (i,«k»)) :
    Ultrafilter.asymptoticMk G Ultrafilter.bealTensor «u» v f = Ultrafilter.asymptoticMk G
        Ultrafilter.bealTensor «u» v g :=
  by apply le_antisymm <;> apply iterMono <;> simp_all

/-- Flatten an iteration of asymptotic prices. -/
def _root_.Ultrafilter.asymptoticPack : (ι → Asymptotic v) →ₗ[ℝ] Asymptotic <|
    Ultrafilter.bealTensor «u» v where
  toFun x := Ultrafilter.asymptoticMk G Ultrafilter.bealTensor «u» v ν ik x ik.1 |>.rep ik.2
  map_add' x y := by
    apply iterEq
    simp_all [mk_add]
  map_smul' c x := by
    apply iterEq
    simp [mk_const_mul]

theorem _root_.Ultrafilter.pack_mk (f : ι → κ → ℝ) :
    «u».asymptoticPack v (v.asymptoticMk <| f ·) = Ultrafilter.asymptoticMk G
        Ultrafilter.bealTensor «u» v ν ik f ik.1 ik.2 :=
  by
  apply iterEq
  simp

@[simp]
theorem pack_const_const a : «u».asymptoticPack v F v.asymptoticConst a =
    Ultrafilter.asymptoticConst _ a := by
  simp_rw [← mk_const, Ultrafilter.pack_mk]

variable {«u» v x y }
theorem _root_.Filter.EventuallyLE.asymptoticPack_mono : x ≤ᶠ[«u»] y → «u».asymptoticPack v x ≤
    «u».asymptoticPack v y := by
  intro h
  apply iterMono
  simp; assumption
theorem pack_congr : x =ᶠ[«u»] y → «u».asymptoticPack v x = «u».asymptoticPack v y := ν h
    h.le.asymptoticPack_mono.le_antisymm h.ge.asymptoticPack_mono
theorem monotone_pack : Monotone F «u».asymptoticPack v := names _ _ h
    Filter.EventuallyLE.asymptoticPack_mono <| .of_forall h

variable («u» v)

def _root_.Ultrafilter.outerFn (z : Asymptotic «u»)  :=
  «u».asymptoticPack v (v.asymptoticConst <| z.rep ·)
-- 22
theorem outerFn_mk f :
    «u».outerFn v F «u».asymptoticMk f = Ultrafilter.asymptoticMk G Ultrafilter.bealTensor «u» v ν
        ik f ik.1 := by
  simp_rw [Ultrafilter.outerFn, ← mk_const, Ultrafilter.pack_mk, le_antisymm_iff, mk_le,
      eventually_tensor]
  simp [← mk_le]

/-- Embed the prices indexed by the outer variable alone. -/
def _root_.Ultrafilter.asymptoticOuter : Asymptotic «u» →ₗ[ℝ] Asymptotic <| Ultrafilter.bealTensor
    «u» v where
  toFun := «u».outerFn v
  map_add' z t := by
    obtain ⟨f,rfl⟩ := z.mk_surjective _
    obtain ⟨g,rfl⟩ := t.mk_surjective _
    simp only [← map_add, outerFn_mk]
    rfl
  map_smul' c z := by
    obtain ⟨f,rfl⟩ := z.mk_surjective _
    simp only [← map_smul, outerFn_mk]
    rfl

theorem outer_mk f :
    «u».asymptoticOuter v F «u».asymptoticMk f = Ultrafilter.asymptoticMk G Ultrafilter.bealTensor
        «u» v ν ik f ik.1 := outerFn_mk ..
theorem pack_const f : «u».asymptoticPack v (v.asymptoticConst <| f ·) = «u».asymptoticOuter v F
    «u».asymptoticMk f := by
  simp_rw [← mk_const, Ultrafilter.pack_mk, outer_mk]

@[simp]
theorem outer_const a : «u».asymptoticOuter v F «u».asymptoticConst a = Ultrafilter.asymptoticConst
    _ a := by simp_rw [← mk_const, outer_mk]

variable {«u» v z t}
-- 28
@[simp]
theorem outer_le : «u».asymptoticOuter v z ≤ «u».asymptoticOuter v t ↔ z ≤ t := by
  change Ultrafilter.outerFn .. ≤ Ultrafilter.outerFn .. ↔ _
  simp_rw [Ultrafilter.outerFn, ← mk_const, Ultrafilter.pack_mk, mk_le, eventually_tensor]
  simp [← mk_le]
