module -- Square frame for ShortFLT, adapted from OpenAI.
import Mathlib.FieldTheory.Galois.GaloisClosure

public import OAI.NumberTheory.Beal.Cyclic.Global
public import OAI.NumberTheory.Beal.Cyclic.LocalBridge
import OAI.NumberTheory.Beal.Cyclic.BridgeBounds

noncomputable section
set_option autoImplicit false

namespace OAI.NumberTheory.Beal.Cyclic

open Bridge Spectral Real OAI.NumberTheory.Transcendence.Arith NumberField

lemma qbar_algClosure [Algebra ℚ Qbar] : IsAlgClosure ℚ Qbar := by
  convert! AlgebraicClosure.instIsAlgClosure ℚ using 1
  exact Subsingleton.elim ..

lemma qbar_alg [Algebra ℚ Qbar] : Algebra.IsAlgebraic ℚ Qbar :=
  qbar_algClosure.isAlgebraic

attribute [local instance] qbar_alg qbar_algClosure

open Shape

private lemma exists_field {S : Set Qbar} (h : S.Finite) :
    ∃ (K : Type) (_ : Field K) (_ : NumberField K) (_ : IsGalois ℚ K)
      (f : K →+* Qbar), S ⊆ Set.range f := by
  have := h.to_subtype
  let K := FiniteGaloisIntermediateField.adjoin ℚ S
  have hK : NumberField K := NumberField.of_module_finite ℚ K
  refine ⟨K, inferInstance, hK, ?_, K.toIntermediateField.val.toRingHom, ?_⟩
  · exact K.isGalois
  exact fun x hx ↦ ⟨⟨x, FiniteGaloisIntermediateField.subset_adjoin ℚ S hx⟩, rfl⟩

private lemma totally_complex {K : Type} [Field K] {s : Shape} {w : K} (h : s.Root w) :
    IsTotallyComplex K := by
  constructor
  intro v
  refine ⟨v.embedding, fun hv ↦ ?_, v.mk_embedding⟩
  exact (h.map v.embedding).conj_ne (RingHom.congr_fun hv w)

public theorem global_of_spectral (hsi : SpectralInequality) (hlb : LocalBridge) :
    Global Shape.Local := by
  intro w ι _ _ a b q A g cap hw hr hrat hq hg hc hA hl hcap
  choose z hz using fun i ↦ IsAlgClosed.exists_pow_nat_eq (a i / b i) square.n_pos
  obtain ⟨K, _, _, _, f, hf⟩ := exists_field
    ((((Set.finite_range a).union (Set.finite_range b)).union (Set.finite_range z)).insert w)
  obtain ⟨w', rfl⟩ := hf (Set.mem_insert _ _)
  choose a' ha using fun i ↦ hf (show a i ∈ _ from .inr (.inl (.inl ⟨i, rfl⟩)))
  choose b' hb using fun i ↦ hf (show b i ∈ _ from .inr (.inl (.inr ⟨i, rfl⟩)))
  choose z' he using fun i ↦ hf (show z i ∈ _ from .inr (.inr ⟨i, rfl⟩))
  have hw' : square.Root w' := f.injective (by simpa [Shape.Root] using hw)
  have := totally_complex hw'
  have hz' (i) : z' i ^ square.n = a' i / b' i :=
    f.injective (by rw [map_pow, he, hz, map_div₀, ha, hb])
  have hr' (i) : a' i / b' i ≠ 0 ∧ a' i / b' i ≠ 1 ∧ a' i / b' i ≠ -1 := by
    have e : f (a' i / b' i) = a i / b i := by rw [map_div₀,ha,hb]
    obtain ⟨h₀, h₁, h₂⟩ := hr i
    rw [← e] at h₀ h₁ h₂
    exact ⟨fun h ↦ h₀ (by rw [h, map_zero]), fun h ↦ h₁ (by rw [h, map_one]),
      fun h ↦ h₂ (by rw [h, map_neg, map_one])⟩
  have hframe (i) : Framed square (square.row w' (z' i)) 4.001 := by
    refine ⟨?_, rfl, rfl, w', z' i, hw', rfl, ?_⟩
    · refine Function.ne_iff.mpr ⟨0,sub_ne_zero.mpr fun e ↦ (hr' i).2.1 ?_⟩
      rw [← hz', ← e, one_pow]
    · obtain ⟨X,Y,hxy⟩ := hrat i
      have e : z' i ^ 4 = (X:K) / Y := by
        apply f.injective
        rw [show 4 = square.n * 2 from rfl, pow_mul, hz', map_pow, map_div₀, ha, hb, hxy]
        simp
      intro τ; rw [← map_pow, e, map_div₀, map_intCast, map_intCast]
  refine field_bound hsi hlb hq a' b' z' hw' hz' hr' hframe hg hc ?_ ?_ hcap
  · intro i σ
    obtain ⟨τ, rfl⟩ := Emb.exists_comp_eq f σ
    simpa only [RingHom.comp_apply, ha, hb] using hA i τ
  · intro p σ
    obtain ⟨τ, rfl⟩ := Emb.exists_comp_eq f σ
    simpa only [RingHom.comp_apply, ha, hb] using hl p τ

end OAI.NumberTheory.Beal.Cyclic
