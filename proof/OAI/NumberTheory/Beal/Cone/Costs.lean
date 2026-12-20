module -- Revised for ShortFLT6, adapted from OpenAI.
public import OAI.NumberTheory.Beal.Cone.Entropy

public section
noncomputable section
namespace OAI.NumberTheory.Beal.Cone
open Body Filter
open scoped Classical Topology

namespace Costs

export Proof (ord_pi ord_shift cost_shift drift drift_mix cost_tap_zero cost_iso
  cost_prod cost_pi cost_atom cost_slide cost_mono)

/-- Rear formula and existence of limit, in any product presentation. -/
theorem tendsto_cost [Costs] {L : PriceModel} {X : Type} [Finite X] [Nonempty X] {b : Body L X}
    (R : Rows X) (hb : b.Sep) :
    Tendsto (fun r => (b.backed R r).ord - r * R.base) atTop (𝓝 (b.cost R.env)) :=
  Proof.tendsto_cost R hb

/-- Cost of copying, cross entropy form. -/
alias cost_taps_le := Proof.cost_taps_le

/-- Copies that don't increase support in sector directions are free. -/
alias cost_taps_eq := Proof.cost_taps_eq

/-- Sufficiently cold taps of the assignment are free, uniformly through
  additions and well-typed substitutions. -/
alias free_low := Proof.free_low

/-- Projection of a power to a subset of assignment words (with backs). -/
alias ord_batch_le := Proof.ord_batch_le

/-- Empirical concentration: some power projection retains all but ε
  per copy, while nonnegative assignment payoffs on every retained word
  total at most n · (1+ε) · mean. -/
alias concentration := Proof.concentration

end Costs

variable [Costs]
variable {L : PriceModel} {X Y : Type} {b c : Body L X}

theorem Body.frameLE_of_le (h : b ≤ c) : b.FrameLE c 0 := by
  intro Y _ _ f s hs
  rw [add_zero]
  exact Costs.ord_mono (hs.add_right _) (add_le_add le_rfl (comap_mono h f))

alias Body.FrameLE.shift := Proof.frame_shift

variable [Finite X] [Nonempty X]

theorem Body.FrameLE.cost {d : ℝ} (h : b.FrameLE c d) (A : Env X)
    (hb : b.Sep) (hc : c.Sep) : b.cost A ≤ c.cost A + d := by
  obtain ⟨R,rfl⟩ := A.rows_exists
  refine le_of_tendsto_of_tendsto' (Costs.tendsto_cost R hb)
    ((Costs.tendsto_cost R hc).add_const d) ?_
  intro r
  rw [sub_add_eq_add_sub]
  exact sub_le_sub_right (h.stage R r) _

theorem Costs.drift_tap (L : PriceModel) (A : Env X) (a : Plane) :
    (tap L a id).cost A = A.drift a := by
  simpa [cost_tap_zero] using cost_shift A (sep_tap (L := L) 0) a

theorem Costs.stage_antitone (R : Rows X) (hb : b.Sep) :
    Antitone (fun r => (b.backed R r).ord - r * R.base) :=
  antitone_of_convex_bdd (b.stage_convex_of_slide R Costs.ord_slide)
    (Costs.tendsto_cost R hb).isBoundedUnder_le

end OAI.NumberTheory.Beal.Cone
