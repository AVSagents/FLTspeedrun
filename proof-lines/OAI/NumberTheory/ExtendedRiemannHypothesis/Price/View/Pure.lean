module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.View.Basic
public import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.View.Expansion

/-!
# Pure factors on views

A product of local factors is called pure. Adapts parts of
`OAI.NumberTheory.Transcendence.Tensor.Layout.Restrictions` to views.

Warning: a pure factor with integral values need not be pure over
the subring; the view may not have all combinations. Use purity over
the intended scalar type.
-/

@[expose] public section
open OAI.NumberTheory.Transcendence.Tensor
namespace OAI.NumberTheory.ExtendedRiemannHypothesis.View
variable {S S' X Y K : Type} {V : View S X} {W : View S Y}
/-! ## Extending a local function -/

/-- If a signal is held in a comap, extend it to a signal on the original view. -/
theorem Has.exists_extend {A} [Nonempty A] {s}
    {f} {g : X → A} (h : (W.comap f).Has s g) :
    ∃ g', W.Has s g' ∧ ∀ x, g' (f x) = g x := by
  let e y := W.encode y s
  have hg : Function.FactorsThrough g _ :=
    fun _ _ h' => h <| (W.rel_layout_encode ..).mp h'
  let k := Function.extend (e ∘ f) g fun _ => Classical.ofNonempty
  use k ∘ e, fun _ _ h => congrArg k <| (W.rel_layout_encode ..).mpr h, hg.extend_apply fun _ =>
    Classical.ofNonempty

/-! ## Closure operations -/

section Monoid
variable [CommMonoid K] {T U : X → K}
theorem pure_const (V : View S X) (c : K) : V.Pure (fun _ => c) :=
  ⟨∅, c, fun _ _ => 1, fun _ => has_const .., by simp⟩
theorem Pure.exists_extend {f} : (W.comap f).Pure T → ∃ T', W.Pure T' ∧ ∀ x, T' (f x) = T x := by
  rintro ⟨s, c, g, hg, e⟩
  obtain ⟨g', hg'⟩ := Classical.axiomOfChoice (hg · |>.exists_extend)
  use (c * ∏ i ∈ s, g' i ·), ⟨s, c, g', (hg' · |>.1), fun _ => rfl⟩
  grind
end Monoid

/-- Equality between quantities computable locally in each component. -/
theorem pure_eq [CommMonoidWithZero K] [DecidableEq Y] (hs : W.Separates)
    {f g : X → Y} : W.comap f ≤ V → W.comap g ≤ V → V.Pure (fun x => if f x = g x then (1 :
        K) else 0) :=
  fun hf hg => by classical
    let s := W.finite_supp.toFinset
    refine ⟨s, 1, fun i x => if W.rel i (f x) (g x) then 1 else 0, ?_, ?_⟩
    · intro i x y e
      have he : W.rel i (f x) (g x) ↔ W.rel i (f y) (g y) :=
        ⟨fun h => W.trans (W.symm (hf e)) (W.trans h (hg e)),
         fun h => W.trans (hf e) (W.trans h (W.symm (hg e)))⟩
      simp only [he]
    · intro x
      have he : (∀ i ∈ s, W.rel i (f x) (g x)) ↔ f x = g x := by
        refine ⟨fun h => hs fun i => ?_, fun e => by simp [e]⟩
        exact Classical.byCases (fun hi => h i hi)
          (fun hi => W.rel_of_notMem (by simpa [s] using hi) _ _)
      simp only [one_mul, Finset.prod_boole, he]
end OAI.NumberTheory.ExtendedRiemannHypothesis.View
