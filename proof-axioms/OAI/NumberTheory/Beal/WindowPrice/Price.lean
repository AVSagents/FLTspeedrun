module -- Revised for ShortFLT6, adapted from OpenAI.

public import OAI.NumberTheory.Beal.WindowPrice.Standard
public import OAI.NumberTheory.Beal.WindowPrice.System

@[expose] public section
noncomputable section

namespace OAI.NumberTheory.Beal
open NumberField OAI.NumberTheory.Transcendence.Arith Cone ProbeCalculus Profile

variable {K : Type} [Field K] [NumberField K] {v : FinPlace K} {κ : ℝ} (L : ScaledModel v κ)
namespace WindowPrice
open Filter

variable {X : Type} [Finite X] [Nonempty X] {A : Env X}

namespace TestPrice.At

variable {b : TestPrice K} (hb : b.At v κ)
include hb

theorem cost_congr {t t' : Test K A}
    (h : ∀ L : ScaledModel v κ, t.read L = t'.read L) :
    b.cost t = b.cost t' := by
  exact hb.eq (.cost t) (.cost t') fun L => L.testPrice_congr (h L)

variable [pr : Profiles]
include pr

theorem cost_le {t t' : Test K A}
    (h : ∀ L : ScaledModel v κ, t.read L ≤ t'.read L) :
    b.cost t ≤ b.cost t' := by
  exact hb.le (.cost t) (.cost t') fun L => L.testPrice_le (h L)

theorem cost_le_of_ub {t t' : Test K A} {c : ℝ}
    (h : ∀ L : ScaledModel v κ, (t.read L).UB (t'.read L) (Asymptotic.const L.U c)) :
    b.cost t ≤ b.cost t' + c := by
  exact hb.le (.cost t) (.add (.cost t') (.const c)) fun L => L.testPrice_le_of_ub (h L)

theorem cost_zero : b.cost (0 : Test K A) = 0 := by
  refine hb.eq (.cost (0 : Test K A)) (.const 0) fun L => ?_
  rw [← Asymptotic.const_inj (u := L.U), L.const_testPrice]
  simp

theorem cost_nonneg (t : Test K A) : 0 ≤ b.cost t :=
  hb.cost_zero (A := A) ▸ hb.cost_le (by simp)

theorem cost_mono {t t' : Test K A} (h : t ≤ t') : b.cost t ≤ b.cost t' := by
  obtain ⟨x, rfl⟩ := exists_add_of_le h
  exact hb.cost_le (by simp)

theorem cost_interp {t₀ t₁ t : Test K A} {s : ℝ} (hs : s ∈ Set.Icc (0 : ℝ) 1)
    (h : ∀ L : ScaledModel v κ, Read.Interp s (t₀.read L) (t₁.read L) (t.read L)) :
    b.cost t ≤ (1-s)*b.cost t₀ + s*b.cost t₁ := by
  refine hb.le (.cost t) (.add (.const_mul (1-s) (.cost t₀)) (.const_mul s (.cost t₁)))
    fun L => ?_
  rw [← Asymptotic.const_le (u := L.U), map_add, Asymptotic.const_mul, Asymptotic.const_mul,
    L.const_testPrice, L.const_testPrice, L.const_testPrice]
  exact (h L).cost hs

theorem cost_pi {ι : Type} [Fintype ι] {X : ι → Type}
    [∀ i, Finite (X i)] [∀ i, Nonempty (X i)] {A : ∀ i, Env (X i)}
    (t : ∀ i, Test K (A i)) :
    b.cost (∑ i, (t i).pull (show (Env.pi A).Local (A i) (fun x => x i) from
        fun _ _ _ h => h i)) = ∑ i, b.cost (t i) := by
  refine hb.eq (.cost _) (.sum Finset.univ (fun i _ => .cost (t i))) fun L => ?_
  rw [← Asymptotic.const_inj (u := L.U)]
  simp only [map_sum, L.const_testPrice, Test.read_sum, Test.read_pull]
  exact Read.cost_pi (fun i => (t i).read L)

variable {Y : Type} [Finite Y] [Nonempty Y] {E : Env Y}

theorem cost_iso {f : Y ≃ X} (hf : E.IsIso A f) (t : Test K A) :
    b.cost (t.pull hf.local) = b.cost t := by
  refine hb.eq (.cost (t.pull hf.local)) (.cost t) fun L => ?_
  rw [← Asymptotic.const_inj (u := L.U), L.const_testPrice, L.const_testPrice, Test.read_pull]
  exact Read.cost_comap (.of_forall fun _ => hf) _

end TestPrice.At

end WindowPrice
end OAI.NumberTheory.Beal
