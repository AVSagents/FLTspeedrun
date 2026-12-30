-- Adapted from the FLTspeedrun source-token proof for Lean 4.38 and the Lines rules.
import OAI.NumberTheory.Beal.Profile.RasterDensity
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 45000
noncomputable section
  -- Revised for ShortFLT9, adapted from OpenAI.
def _root_.Angle.sin u :=
  u / Real.sqrt (1 + u ^ 2)
theorem _root_.Angle.exists_angle {η} : 0 < η → η ≤ 1 / 10 → ∃ g : Angle, g.η = η := by
  intro he he'
  let ⟨R, hReq⟩ := @exists_eq ℝ ((1 + η) * (η ^ 2 / 100))
  have hR0 : 0 < R
  nlinarith
  have : R ≤ η ^ 2 / 50
  nlinarith
  have : R ≤ η / 24
  nlinarith
  have aux c : |c| ≤ η / 8 → ∃ I : Cone.Sector, _ < I.lo ∧ I.hi < c + R ∧ I.mass = η ^ 2 / 100
  intro hc
  let f r := (Angle.sin (c + r) - Angle.sin (c - r)) / 2
  let ⟨r, ⟨hr, hr'⟩, hm⟩ :=
    intermediate_value_Ioo hR0.le
      ((by
          unfold f Angle.sin
          fun_prop (disch := intro; positivity) : Continuous f)).continuousOn
      ⟨(by grind),
        (by
          let : Cone.Sector := ⟨c - R, c + R, (by linarith)⟩
          let ⟨u, ⟨hl, hu⟩, hm⟩ := this.mass_mvt
          rw [show f R = this.mass from this.lt.le.slopeVol_Icc.symm, hm,
            lt_div_iff₀ (by positivity)]
          have : u ^ 2 ≤ η ^ 2 / 36
          nlinarith [abs_le.mp hc]
          have : _ < 1 + η :=
            (pow_le_pow_left₀ (by positivity)
                  (Real.sqrt_le_iff.mpr ⟨(by positivity), by nlinarith⟩ :
                    Real.sqrt (1 + u ^ 2) ≤ 1 + η / 36)
                  3).trans_lt
              (by nlinarith)
          nlinarith : η ^ 2 / 100 < _)⟩
  use ⟨c - r, c + r, (by linarith)⟩, sub_lt_sub_left hr' c
  constructor
  grind
  exact Trans.trans (show _ ≤ _ by linarith).slopeVol_Icc hm
  let ⟨l, l₁, l₂, lm⟩ := aux (-η / 8) (by grind)
  let ⟨r, r₁, r₂, rm⟩ := aux (η / 8) (by grind)
  let ⟨m, m₁, m₂, mm⟩ := aux 0 (by grind)
  refine
    ⟨.mk η he he' _ rfl ⟨_, 1, by norm_num⟩ l r m ⟨(-R), R, by linarith⟩ ?_ ?_ ?_ ?_ le_rfl
          le_rfl ?_ ?_ lm rm mm
          (by
            erw [Cone.Sector.mass, hR0.neg_lt_self.le.slopeVol_Icc]
            simp [neg_div]
            have : R / Real.sqrt (1 + R ^ 2) ≤ R :=
              hR0.le.div_le_self (Real.one_le_sqrt.mpr (by nlinarith))
            linarith)
          ?_ ?_ <|
        by
        intro x y z a b t ⟨hx, hx'⟩ ⟨hy, hy'⟩ ⟨hz, hz'⟩ hr heq hv
        have : |a - b| ≤ t * η
        let := y - x
        have ht : 0 < this
        linarith
        apply ht.le_of_mul_le_mul_right
        rw [← ht.abs_of_pos, abs_mul.infer2.symm, ht.abs_of_pos,
          ((by grind) : _ * this = t * (x + y - 2 * z)), abs_mul, hr.abs_of_nonneg, mul_assoc]
        apply mul_le_mul_of_nonneg_left _ hr
        have := mul_le_mul_of_nonneg_left ((by grind) : η / 6 ≤ this) he.le
        grind
        grind,
      rfl⟩
  all_goals grind [Cone.Sector.le_iff]
