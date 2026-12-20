module -- Revised for ShortFLT6, adapted from OpenAI.

public import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Limit

/-!
## Compactness of price sets

For prices with bounded absolute values, take the pointwise limit of those
absolute values first, then apply the general convergence result in Price.Limit.
-/

set_option autoImplicit false

noncomputable section
namespace OAI.NumberTheory.Beal.Gauss
open OAI.NumberTheory.ExtendedRiemannHypothesis OAI.NumberTheory.ExtendedRiemannHypothesis.Price
    OAI.NumberTheory.Transcendence.Tensor Filter Topology

variable {A : Type} [Field A] {I : Type*} {F : I → Type} [∀ i, Field (F i)]
variable {φ : ∀ i, A → F i} {S : Type} {W : Finset S → ℝ}
variable {w : ∀ i, AbsoluteValue (F i) ℝ}

public theorem price_limit [Nonempty S] {u : Ultrafilter I} (m : Model u φ)
    (hbdd : ∀ x, ∃ b, ∀ᶠ i in u, w i (φ i x) ≤ b) (P : ∀ i, Price W (w i)) :
    ∃ v, ∃ Q : Price W v, (∀ x, Tendsto (fun i => w i (φ i x)) u (𝓝 (v x))) ∧
      Converges u φ (fun i => (P i).toFlexPrice) Q.toFlexPrice := by
  classical
  have ha (x) : ∃ a, Tendsto (fun i => w i (φ i x)) u (𝓝 a) := by
    obtain ⟨b,hb⟩ := hbdd x
    have he : ∀ᶠ i in u, w i (φ i x) ∈ Set.Icc 0 b :=
      hb.mono fun i hi => ⟨(w i).nonneg _,hi⟩
    obtain ⟨a,_,ha⟩ := isCompact_Icc.ultrafilter_le_nhds
      (u.map (fun i => w i (φ i x))) (le_principal_iff.mpr he)
    exact ⟨a,ha⟩
  choose f hf using ha
  obtain ⟨v, hv⟩ := m.av_of_tendsto hf
  have tr (x : A) : Tendsto (fun i => w i (φ i x)) u (𝓝 (v x)) := by
    rw [hv]
    exact hf x
  obtain ⟨Q, hQ⟩ := m.price_limit_of_tendsto tr P
  exact ⟨v, Q, tr, hQ⟩

end OAI.NumberTheory.Beal.Gauss
