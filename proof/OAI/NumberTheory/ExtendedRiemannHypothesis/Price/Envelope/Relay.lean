module -- Revised for ShortFLT6, adapted from OpenAI.

public import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Envelope.Wire
import OAI.NumberTheory.Transcendence.Tensor.Flat.Upgrade

/-!
# From wire tightness to shared-label tightness

Use the cap construction from
`OAI.NumberTheory.Transcendence.Tensor.Flat.Upgrade`. Its zero-one
mask is defined over our subfield and locally integral, so a price
below cost pays at most its profile bound. The shared cap comparison
then converts wire tightness to a lower bound on every label.
-/

noncomputable section

namespace OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope

open OAI.NumberTheory.Transcendence.Tensor Flat Flat.Cap

variable {K : Subfield ℂ} {H : ColdPrice K} {v : AbsoluteValue K ℝ} {p : FlexPrice Plane v}

private lemma log_two : 0 < Real.log 2 := Real.log_pos (by norm_num)

private lemma push_le (p : FlexPrice Plane v) {X Y : Type} [Fintype X] [Fintype Y]
    {L : Layout Plane X} {M : Layout Plane Y} {T : X → K} {U : Y → K} (h : Push L T M U) :
    p.val M U ≤ p.val L T := by
  classical
  obtain ⟨f,hf,e⟩ := h.formula
  exact p.val_le_of_push hf (fun y => by simpa only [mul_ite, mul_one, mul_zero] using e y)

variable (I : Type) [Fintype I] [Nonempty I] {s t : Finset Plane}

private def price (p : FlexPrice Plane v) (s : Finset Plane) : ℝ :=
  p.real (sh s I) (shared s I K) / Real.log 2

private lemma price_val (p : FlexPrice Plane v) (s : Finset Plane) :
    p.val (sh s I) (shared s I K) = ↑(price I p s * Real.log 2) := by
  rw [price, div_mul_cancel₀ _ log_two.ne']
  apply p.val_eq_real _ (Function.ne_iff.mpr ⟨(fun _ => Classical.arbitrary I), ?_⟩)
  simp [shared]

private lemma label_pow (p : FlexPrice Plane v) (s : Finset Plane) (n : ℕ) :
    p.val (sh s (Fin n → I)) (shared _ _ K) = ↑(price I p s * n * Real.log 2) := by
  classical
  have e : p.val (sh s (Fin n → I)) (shared _ _ K) =
      p.val ((sh s I).pow n) (tpow (shared _ _ K) n) := by
    refine p.val_equiv (Equiv.piComm _)
      (fun _ _ _ h i j t => congrFun (h j t) i) ?_
    intro x
    simp [shared, Finset.prod_boole, funext_iff]
    exact if_congr ⟨fun h i a b c d => h a b c d i, fun h a b c d i => h i a b c d⟩ rfl rfl
  rw [e, p.val_tpow, price_val, ← WithBot.coe_nsmul, nsmul_eq_mul,
    mul_comm (price I p s) (n:ℝ), mul_assoc]

omit [Nonempty I] in
private lemma bits_mul : bits I * Real.log 2 = Real.log (Fintype.card I) := by
  rw [bits_eq, Real.logb, div_mul_cancel₀ _ log_two.ne']

private lemma edge_price (hw : WireTight H p) (a b : Plane) :
    p.val (Layout.wire a b I) (wire I K) = ↑(dist a b * bits I * Real.log 2) := by
  rw [hw, val_wire, mul_assoc, bits_mul, Nat.card_eq_fintype_card]

variable (htp : H.tpUpper) (hp : BelowCost H p) (hw : WireTight H p)
include htp hp hw

private lemma pays : Pays I (price I p) := by
  intro s t a b c h n r m
  obtain ⟨d, k, hd, hi, tp, e⟩ := h.attach m K.subtype
  have bound : p.val _ k ≤ ↑(r * Real.log 2) :=
    (upper hp _ (fun i => by rcases hi i with z|z <;> simp [z])).trans (htp tp)
  have pull := p.val_le_of_pull hd e
  rw [p.val_tmul, p.val_tmul] at pull
  have drop := push_le p (Push.sh_drop (I := Fin n → I) h.sub h.ne)
  have cmp := (add_le_add_left drop _).trans (pull.trans (add_le_add le_rfl bound))
  rw [label_pow, label_pow I p s, edge_price _ hw, bits_fun, Nat.card_fin,
    ← WithBot.coe_add, ← WithBot.coe_add, WithBot.coe_le_coe] at cmp
  apply (mul_le_mul_iff_left₀ log_two).mp
  rw [add_mul, add_mul, add_mul, mul_assoc (dist _ _) (bits I), mul_comm (bits I)]
  exact cmp

/-- Wire tightness and cost domination give the shared-label lower bound. -/
public theorem le_shared (hs : s.Nonempty) :
    ↑(width s * Real.log (Fintype.card I)) ≤
      p.val (Layout.shared (Subtype.val : s → Plane) I) (shared s I K) := by
  change _ ≤ p.val (sh s I) _
  rw [price_val, ← bits_mul, ← mul_assoc, WithBot.coe_le_coe, mul_le_mul_iff_left₀ log_two]
  change width s * bits I ≤ price I p s
  apply (pays I htp hp hw).lower _ hs
  intro u a b ha hb
  have g := push_le p (Push.sh_wire (I := I) ha hb)
  rwa [edge_price _ hw, price_val, WithBot.coe_le_coe, mul_le_mul_iff_left₀ log_two] at g

end OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope
