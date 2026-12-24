import OAI.NumberTheory.Beal.Gauss.System
import OAI.NumberTheory.Beal.ScaledModel.Construction
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
## ZLabs for Gauss zooms

Links empirical product formula prices to zoom laboratories.
-/

noncomputable section
namespace OAI.NumberTheory.Beal
open OAI.NumberTheory.Transcendence.Arith Filter
variable {K} [Field K] [NumberField K]
namespace Gauss
variable {A} [Field A] {i : K →+* A}
namespace Zoom
variable {«S» : System i} («Q» : Zoom «S»)
theorem tendsto_b_real : Tendsto (ν j T F Q.b j ℝ) Q.U atTop :=
  tendsto_natCast_atTop_atTop.comp Q.tendsto_b
theorem b_pos_real j : T 0 ℝ < Q.b j := Nat.cast_pos.mpr <| Q.b_pos j
theorem thermal_bt (κ : ℝ) j : Q.b j * cap κ F Q.b j = κ :=
  mul_div_cancel₀ _ F Q.b_pos_real j
end Zoom

variable [CharZero A] [IsAlgClosed A]
theorem System.hasQbar («S» : System i) : Nonempty <| AlgebraicClosure ℚ →+* S.B :=
  ⟨S.arena.emb.comp (IsAlgClosed.lift («R» := ℚ)).toRingHom⟩

namespace Zoom
variable {«S» : System i} («Q» : Zoom «S»)
/-- Cold zoom laboratory, built on the cold-simulating samples
(so at positive temperatures). -/
def coldLab v   :=
  FinPlace.ofPrices v 0 F S.arena.emb.comp i S.hasQbar Q.U _ _ Q.t Q.b_pos_real Q.t_pos
      Q.tendsto_b_real Q.tendsto_t (by simp) ν j S.av_base F Q.t_pos j Res Q.cold

/-- Thermal zoom laboratory attached to a thermal zoom sample. -/
def thermalLab {v κ } (hκ : OVal κ) (z : Q.Z v κ)  :=
  v.ofPrices κ F S.arena.emb.comp i S.hasQbar Q.U (ν j S.lab _) _ (κ / Q.b ·) Q.b_pos_real
      (hκ.div_pos <| Q.b_pos_real ·) Q.tendsto_b_real
      (by simp only [Q.thermal_bt]; simp) F Q.thermal_bt κ ν j S.av_base w
      hκ.div_pos Q.b_pos_real j G Q.pr z j

end Zoom
end Gauss

namespace ScaledModel
variable {v : FinPlace K} {κ}
/-- Change units. Preserves the arena field, outer index, and prices up to
rescaling. Rebuilds inner laboratory data. -/
def scale (L : ScaledModel v κ) g hg   :=
  by
  apply v.ofPrices κ L.emb F L.u.toFilter.nonempty_of_neBot.elim (L.lab · |>.hasQbar) L.u (ν i
      L.lab i |>.toPriceAt.scale hg) (g * L.b ·) (L.t · / g) (hg.mul_pos <| L.b_pos ·) (ν i div_pos
      F L.t_pos i hg) F L.tendsto_b.const_mul_atTop hg F L.tendsto_bt.congr (by
      intro; field_simp) μ hκ i Eq.trans (by field_simp) <| L.bt_eq
          hκ i
  intro i x
  change (L.lab i).av _ ^ g⁻¹ = _
  rw [L.av_emb,
    ← Real.rpow_mul <| v.abv.nonneg _, div_eq_mul_inv]
