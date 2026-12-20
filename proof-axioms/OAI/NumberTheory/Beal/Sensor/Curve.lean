module -- Revised for ShortFLT6, adapted from OpenAI.
public import OAI.NumberTheory.Beal.Sensor.Slots
public import OAI.NumberTheory.Beal.Profile.Radial

/-!
# Noise envelope

Per sensor and sector piece, the power leg sends up to some frequency
profile `full`. There is noise at certain levels with certain slopes; the
sensor will pick out the lower envelope.

-/

@[expose] public section
noncomputable section

set_option autoImplicit false

namespace OAI.NumberTheory.Beal.Sensor

/-- Noise parameters per piece. -/
structure Curve (N : ℕ) where
  H : ℝ
  Q : ℝ
  level : Fin (N+1) → ℝ
  slope : Fin (N+1) → ℝ

namespace Curve

variable {N : ℕ} (c : Curve N)

/-- Full sensor profile. -/
def full (r : ℝ) : ℝ := max 0 (c.H - c.Q / r)

/-- One noise line. -/
def line (j : Fin (N+1)) (r : ℝ) : ℝ := c.level j + c.slope j / r

/-- Lower envelope. -/
def lid (r : ℝ) : ℝ :=
  Finset.univ.inf' Finset.univ_nonempty (fun j => c.line j r)

/-- Capped profile. -/
def cap (r : ℝ) : ℝ := min (c.full r) (c.lid r)

/-- Residual profile (part above the cap). -/
def resid (r : ℝ) : ℝ := c.full r - c.cap r

structure Valid : Prop where
  Q : 0 < c.Q
  level (j : Fin (N+1)) : 0 ≤ c.level j
  slope (j : Fin (N+1)) : 0 ≤ c.slope j

end Curve

open Profile MeasureTheory

/-!
# Profiles for peeling the sensor noise

 Besides the full profile and the capped
profile we will want a partition by active noise index (with ties
broken), to calculate the cost of the part above the cap.
-/

/-- How far above floor `a` we need the input, to hear the profile `f`
on an output after scaling of valuation `d`. -/
def listen (a d : ℝ) (f : ℝ → ℝ) (r : ℝ) : ℝ :=
  max 0 (f r - (a + d / r))

section

variable {a d : ℝ} {f g : ℝ → ℝ} {r : ℝ}

theorem listen_nonneg : 0 ≤ listen a d f r := le_max_left ..

theorem listen_eq_zero : listen a d f r = 0 ↔ f r ≤ a + d / r := by
  simp [listen]

theorem radial_listen (ha : 0 ≤ a) (hd : 0 ≤ d) (hf : Radial 0 f) :
    Radial 0 (listen a d f) :=
  hf.of_le
    (measurable_const.max
      (hf.measurable.sub (measurable_const.add (measurable_const.div measurable_id'))))
    (fun _ _ => listen_nonneg)
    (fun _ hr => max_le (hf.le hr)
      (sub_le_self _ (add_nonneg ha (div_nonneg hd hr.le))))

theorem listen_mono (h : f r ≤ g r) : listen a d f r ≤ listen a d g r :=
  max_le_max_left _ (sub_le_sub_right h _)

end

namespace Curve

variable {N : ℕ} (c : Curve N)

section

variable (r : ℝ) (j : Fin (N+1))

theorem full_nonneg : 0 ≤ c.full r := le_max_left ..

theorem lid_le_line : c.lid r ≤ c.line j r :=
  Finset.inf'_le (fun k => c.line k r) (Finset.mem_univ j)

theorem cap_le_full : c.cap r ≤ c.full r := min_le_left ..
theorem cap_le_lid : c.cap r ≤ c.lid r := min_le_right ..

theorem cap_le_line : c.cap r ≤ c.line j r :=
  (c.cap_le_lid r).trans (c.lid_le_line r j)

theorem listen_cap : listen (c.level j) (c.slope j) c.cap r = 0 :=
  listen_eq_zero.mpr (c.cap_le_line r j)

theorem resid_eq : c.resid r = max 0 (c.full r - c.lid r) := by
  rw [resid, cap, ← max_sub_sub_left, sub_self]

theorem resid_nonneg : 0 ≤ c.resid r := sub_nonneg.mpr (c.cap_le_full r)

theorem measurable_full : Measurable c.full :=
  measurable_const.max (measurable_const.sub (measurable_const.div measurable_id'))

theorem measurable_line : Measurable (c.line j) :=
  measurable_const.add (measurable_const.div measurable_id')

theorem measurable_lid : Measurable c.lid := by
  unfold lid
  simp_rw [Finset.inf'_univ_eq_ciInf]
  exact Measurable.iInf c.measurable_line

theorem measurable_cap : Measurable c.cap :=
  c.measurable_full.min c.measurable_lid

theorem measurable_resid : Measurable c.resid :=
  c.measurable_full.sub c.measurable_cap

end

theorem le_lid {r y : ℝ} (h : ∀ j, y ≤ c.line j r) : y ≤ c.lid r :=
  Finset.le_inf' _ _ (fun j _ => h j)

private theorem pivot_aux (r : ℝ) : ∃ n : ℕ, c.lid r = c.line (Fin.ofNat (N+1) n) r := by
  obtain ⟨j, _, hj⟩ := Finset.exists_mem_eq_inf' Finset.univ_nonempty (fun j => c.line j r)
  have e : Fin.ofNat (N+1) j.val = j := Fin.ext (Nat.mod_eq_of_lt j.isLt)
  exact ⟨j.val, by rw [e]; exact hj⟩

/-- A measurable pivot. -/
@[no_expose] def pivot (r : ℝ) : Fin (N+1) := Fin.ofNat (N+1) (Nat.find (c.pivot_aux r))

theorem lid_eq (r : ℝ) : c.lid r = c.line (c.pivot r) r :=
  Nat.find_spec (c.pivot_aux r)

theorem measurable_pivot : Measurable c.pivot :=
  (measurable_of_countable (Fin.ofNat (N+1))).comp
    (measurable_find c.pivot_aux
        (fun _ => measurableSet_eq_fun c.measurable_lid (c.measurable_line _)))

/-- Profile where the indicated slot pays. -/
def pay (j : Fin (N+1)) (r : ℝ) : ℝ :=
  if c.pivot r = j then c.full r else 0

/-- Complementary profile. -/
def comp (j : Fin (N+1)) (r : ℝ) : ℝ :=
  if c.pivot r = j then 0 else c.full r

theorem pay_le_full (j : Fin (N+1)) (r : ℝ) : c.pay j r ≤ c.full r := by
  unfold pay; split; exact le_rfl; exact c.full_nonneg r

theorem pay_le_comp {j k : Fin (N+1)} (h : j ≠ k) (r : ℝ) : c.pay j r ≤ c.comp k r := by
  by_cases e : c.pivot r = j
  · simp [pay, comp, e, h]
  · rw [pay, ite_eq_right e]
    unfold comp; split; exact le_rfl; exact c.full_nonneg r

theorem max_pay_comp (j : Fin (N+1)) (r : ℝ) :
    max (c.pay j r) (c.comp j r) = c.full r := by
  unfold pay comp; split
  · exact max_eq_left (c.full_nonneg r)
  · exact max_eq_right (c.full_nonneg r)

namespace Valid
variable {c} (h : c.Valid) {r : ℝ}
include h

theorem line_nonneg (hr : 0 < r) (j : Fin (N+1)) : 0 ≤ c.line j r :=
  add_nonneg (h.level j) (div_nonneg (h.slope j) hr.le)

theorem lid_nonneg (hr : 0 < r) : 0 ≤ c.lid r :=
  c.le_lid (h.line_nonneg hr)

theorem radial_full : Radial 0 c.full := Radial.hinge _ _ h.Q

theorem radial_cap : Radial 0 c.cap :=
  h.radial_full.of_le c.measurable_cap
    (fun r hr => le_min (c.full_nonneg r) (h.lid_nonneg hr))
    (fun r _ => c.cap_le_full r)

theorem radial_resid : Radial 0 c.resid :=
  h.radial_full.of_le c.measurable_resid (fun r _ => c.resid_nonneg r)
    (fun _ hr => sub_le_self _ (h.radial_cap.le hr))

/-- Listening to the full profile gives another hinge. -/
theorem listen_full (hr : 0 < r) (j : Fin (N+1)) :
    listen (c.level j) (c.slope j) c.full r =
      max 0 (c.H - c.level j - (c.Q + c.slope j) / r) := by
  have hl : 0 ≤ c.level j + c.slope j / r := h.line_nonneg hr j
  rw [listen, full, ← max_sub_sub_right, ← max_assoc, max_eq_left (sub_nonpos.mpr hl)]
  rw [add_div]
  congr 1
  ring

theorem radial_pay (j : Fin (N+1)) : Radial 0 (c.pay j) := by
  refine h.radial_full.of_le ?_ ?_ (fun r _ => c.pay_le_full j r)
  · exact Measurable.ite (measurableSet_eq_fun c.measurable_pivot measurable_const)
      c.measurable_full measurable_const
  · intro r _; unfold pay; split; exact c.full_nonneg r; exact le_rfl

theorem radial_comp (j : Fin (N+1)) : Radial 0 (c.comp j) := by
  refine h.radial_full.of_le ?_ ?_ ?_
  · exact Measurable.ite (measurableSet_eq_fun c.measurable_pivot measurable_const)
      measurable_const c.measurable_full
  · intro r _; unfold comp; split; exact le_rfl; exact c.full_nonneg r
  · intro r _; unfold comp; split; exact c.full_nonneg r; exact le_rfl

/-- Total savings when we withhold, for each noise, the part where that
noise pays. -/
theorem sum_savings (hr : 0 < r) :
    ∑ j, (listen (c.level j) (c.slope j) c.full r -
      listen (c.level j) (c.slope j) (c.comp j) r) = c.resid r := by
  rw [Finset.sum_eq_single_of_mem (c.pivot r) (Finset.mem_univ _)]
  · rw [(listen_eq_zero (f := c.comp _)).mpr ?_, sub_zero, listen, resid_eq, lid_eq]
    · rfl
    · rw [comp, ite_eq_left rfl]
      exact h.line_nonneg hr _
  · intro j _ hj
    rw [listen, listen, comp, ite_eq_right (Ne.symm hj), sub_self]

end Valid

end Curve

/-!
# Signal profiles

-/

/-- Input levels and slope costs for the signal slots. -/
structure Port (N : ℕ) where
  level : Fin N → ℝ
  slope : Fin N → ℝ

namespace Port

variable {N : ℕ} (p : Port N) (c : Curve N)

def line (j : Fin N) (r : ℝ) : ℝ := p.level j + p.slope j / r

open Classical in
/-- Part of the cap profile dedicated to this slot. Either the whole
cap (for upper bounds), or restricted to frequencies where we have to
listen to no other slot (for lower bounds). -/
def channel (lower : Bool) (j : Fin N) (r : ℝ) : ℝ :=
  if lower → ∀ k ≠ j, c.cap r ≤ p.line k r then c.cap r else 0

/-- Depth at the input. -/
def depth (lower : Bool) (j : Fin N) : ℝ → ℝ :=
  listen (p.level j) (p.slope j) (p.channel c lower j)

structure Valid : Prop where
  level (j : Fin N) : 0 ≤ p.level j
  slope (j : Fin N) : 0 ≤ p.slope j

variable (lower : Bool) (j : Fin N) {r : ℝ}

theorem channel_eq_cap (h : ∀ k ≠ j, c.cap r ≤ p.line k r) :
    p.channel c lower j r = c.cap r :=
  ite_eq_left (fun _ => h)

theorem channel_upper : p.channel c false j = c.cap := by
  ext r; simp [channel]

theorem measurable_line : Measurable (p.line j) :=
  measurable_const.add (measurable_const.div measurable_id')

theorem measurable_channel : Measurable (p.channel c lower j) := by
  refine Measurable.ite ?_ c.measurable_cap measurable_const
  simp_rw [Set.ofPred_forall]
  exact .iInter fun _ => .iInter fun k => .iInter fun _ =>
    measurableSet_le c.measurable_cap (p.measurable_line k)

variable {c}

theorem channel_le (hc : c.Valid) (hr : 0 < r) :
    p.channel c lower j r ≤ c.cap r := by
  unfold channel; split; exact le_rfl; exact hc.radial_cap.le hr

theorem radial_channel (hc : c.Valid) : Radial 0 (p.channel c lower j) :=
  hc.radial_cap.of_le (p.measurable_channel c lower j)
    (by intro r hr; unfold channel; split; exact hc.radial_cap.le hr; exact le_rfl)
    (fun _ => p.channel_le lower j hc)

theorem depth_le (hc : c.Valid) (hr : 0 < r) :
    p.depth c lower j r ≤ max 0 (c.cap r - p.line j r) :=
  listen_mono (p.channel_le lower j hc hr)

theorem depth_zero (hc : c.Valid) (hr : 0 < r) (h : c.cap r ≤ p.line j r) :
    p.depth c lower j r = 0 :=
  listen_eq_zero.mpr ((p.channel_le lower j hc hr).trans h)

variable {p}

theorem Valid.radial_depth (hp : p.Valid) (hc : c.Valid) :
    Radial 0 (p.depth c lower j) :=
  radial_listen (hp.level j) (hp.slope j) (p.radial_channel lower j hc)

theorem Valid.line_nonneg (hp : p.Valid) (hr : 0 < r) :
    0 ≤ p.line j r :=
  add_nonneg (hp.level j) (div_nonneg (hp.slope j) hr.le)

theorem Valid.listen_other (hp : p.Valid) {k : Fin N} (hne : k ≠ j) (hr : 0 < r) :
    listen (p.level k) (p.slope k) (p.channel c true j) r = 0 := by
  apply listen_eq_zero.mpr
  unfold channel
  split
  · rename_i h; exact h rfl k hne
  · exact hp.line_nonneg k hr

end Port

end OAI.NumberTheory.Beal.Sensor
