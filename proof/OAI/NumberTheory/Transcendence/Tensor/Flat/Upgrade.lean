module -- Revised for ShortFLT6, adapted from OpenAI.

public import OAI.NumberTheory.Transcendence.Tensor.Flat.Profile
public import OAI.NumberTheory.Transcendence.Tensor.Flat.Mask
public import OAI.NumberTheory.Transcendence.Tensor.Flat.Geometry

/-!
# Mean width from the monotonicity of the price discrepancy

Attach a cap and extract a wire, keeping track of the change in price.
For a tight profile, the overhead minus the width cannot increase along
a chain of caps. Adding points in order of increasing norm gives an
upper bound. For the reverse bound, add distant antipodes and drop all
the original sites. The surviving wire has almost the full width.
-/

@[expose] public section
noncomputable section

namespace OAI.NumberTheory.Transcendence.Tensor.Flat

open Filter
open scoped Classical

namespace Cap

variable {s t : Finset Plane} {a b c : Plane} {I : Type}

/-- The new label and the independent wire. -/
abbrev output (s : Finset Plane) (a b : Plane) (I : Type) :=
  (sh s I).prod (Layout.wire a b I)

/-- Copy the old label locally into the output layout, and multiply
by a zero-one mask. The same construction works for complex prices
and for prices over any subfield of the complex numbers. -/
theorem Step.attach [Finite I] [Nonempty I] (h : Step s t a b c) {p : ℝ} (m : Mask a b c I p)
    {K : Type} [Field K] (σ : K →+* ℂ) :
    let U := (↥(insert c s) → I) × I × I
    let L := output (insert c s) a b I
    ∃ (d : U → (↥s → I) × U) (k : U → K),
      L.Local ((sh s I).prod L) d ∧
      (∀ x, k x = 0 ∨ k x = 1) ∧ ProfileBound L (σ ∘ k) p ∧
      ∀ x, tmul (shared _ _ K) (wire I K) x = tmul (shared _ _ K) k (d x) := by
  let u := insert c s
  let j (x : s) : u := ⟨_, Finset.mem_insert_of_mem x.property⟩
  let ia : s := ⟨a, h.left⟩
  let ib : s := ⟨b, h.right⟩
  let ic : u := ⟨c, Finset.mem_insert_self ..⟩
  have sites (w : u) : w = ic ∨ ∃ x, w = j x :=
    (Finset.mem_insert.mp w.property).imp Subtype.ext (fun h => ⟨⟨_, h⟩, rfl⟩)
  let test (z : (↥u → I) × I × I) := m.test (z.1 (j ia)) z.2.1 (z.1 (j ib)) z.2.2 (z.1 ic)
  refine ⟨fun z => (fun i => z.1 (j i), z), fun z => if test z then 1 else 0,
    fun _ _ _ e => ⟨fun i => e.1 (j i), e⟩, by intro; dsimp only; split <;> simp, ?_, ?_⟩
  · simp only [Function.comp_def, apply_ite σ, map_one, map_zero]
    exact m.bound (fun _ _ e => e.1 (j ia) rfl) (fun _ _ e => e.2.1 rfl)
      (fun _ _ e => e.1 (j ib) rfl) (fun _ _ e => e.2.2 rfl)
      (fun _ _ e => e.1 ic rfl)
  rintro ⟨y, x, z⟩
  symm
  simp only [test, shared, tmul_apply, wire, ite_mul, one_mul, zero_mul, ← ite_and]
  refine if_congr ?_ rfl rfl
  constructor
  · rintro ⟨hy, hm⟩
    rw [hy ib ia, m.diag] at hm
    have e (w) : y w = y (j ia) := by
      rcases sites w with rfl|⟨x, rfl⟩
      · exact hm.1
      · exact hy x ia
    exact ⟨fun x z => (e x).trans (e z).symm, hm.2⟩
  · rintro ⟨hy, h⟩
    refine ⟨fun _ _ => hy _ _, ?_⟩
    rw [hy (j ib) (j ia), m.diag]
    exact ⟨hy _ _, h⟩

/-- A cap pays for the price increase together with an extracted wire. -/
def Pays (I : Type) (q : Finset Plane → ℝ) : Prop :=
  ∀ ⦃s t a b c⦄, Step s t a b c → ∀ ⦃n : ℕ⦄ ⦃r⦄, Mask a b c (Fin n → I) r →
    (q t + dist a b * bits I) * n ≤ q s * n + r

variable [Finite I] [Nonempty I] {q : Finset Plane → ℝ}

lemma Pays.chain_le (h : Pays I q) {k : ℕ} (steps : Chain s t k) :
    q t - width t * bits I ≤ q s - width s * bits I := by
  induction steps with
  | refl => exact le_rfl
  | @cons s t _ a b c _ step _ ih =>
    refine ih.trans (le_of_forall_pos_le_add fun ε he => ?_)
    obtain ⟨n, hn, m⟩ := ((eventually_gt_atTop 0).and (eventually_mask a b c I he)).exists
    have hb := h step m.some
    rw [← add_mul, mul_le_mul_iff_left₀ (Nat.cast_pos.mpr hn)] at hb
    linear_combination hb - bits I * step.exact_gain

/-- Add distant antipodes, then delete the original sites. A surviving
wire already costs nearly the full width. -/
lemma Pays.lower (h : Pays I q)
    (drop : ∀ ⦃u a b⦄, a ∈ u → b ∈ u → dist a b * bits I ≤ q u)
    (hs : s.Nonempty) : width s * bits I ≤ q s := by
  refine le_of_forall_pos_le_add fun δ hd => ?_
  have hb := bits_nonneg I
  let ε := δ / (1 + bits I)
  have he : 0 < ε := by unfold ε; positivity
  have hm : ε * (1 + bits I) = δ := div_mul_cancel₀ _ (by positivity)
  obtain ⟨z, hz, hw⟩ := far hs he
  let t := insert z s
  let u := insert (-z) t
  have c1 : Chain s t s.card := chain hs (fun x hx => (hz x hx).le)
  have c2 : Chain t u t.card := by
    refine chain (Finset.insert_nonempty ..) ?_
    simp [t]
    exact fun x hx => (hz x hx).le
  change width u ≤ _ at hw
  have hl : dist (-z) z * bits I ≤ q u := drop (by simp [u]) (by simp [u,t])
  linarith only [h.chain_le c1, h.chain_le c2, mul_le_mul_of_nonneg_right hw hb, hl, he, hm]

variable {v : Profile}

lemma pays (hv : v.Tight) : Pays Bool v.overhead := by
  intro s t a b c h n r m
  obtain ⟨d,k,hd,_,tp,e⟩ := h.attach m (RingHom.id ℂ)
  have pull := v.pull hd e
  rw [v.mul, v.mul] at pull
  have g := pull.trans (mul_le_mul_of_nonneg_left (tp v hv) (v.nonneg ..))
  rw [v.sh_eq_exp, v.sh_eq_exp, v.wire_eq, hv, bits_fun, Nat.card_fin,
    bits_bool, mul_one, ← Real.rpow_add (by norm_num : (0:ℝ)<2),
    ← Real.rpow_add (by norm_num : (0:ℝ)<2),
    Real.rpow_le_rpow_left_iff (by norm_num : (1:ℝ)<2)] at g
  rw [bits_bool, mul_one, add_mul]
  exact le_trans (add_le_add_left (mul_le_mul_of_nonneg_right
    (v.overhead_mono h.sub) (Nat.cast_nonneg n)) _) g

end Cap

theorem Profile.Tight.overhead {v : Profile} (hv : v.Tight) (s : Finset Plane) :
    v.overhead s = width s := by
  rcases s.eq_empty_or_nonempty with rfl|hs
  · rw [v.overhead_subsingleton (by simp)]
    simp [width]
  have low := (Cap.pays hv).lower (fun u a b ha hb => by
    rw [bits_bool, mul_one, ← hv]
    exact v.overhead_mono (Finset.insert_subset ha (Finset.singleton_subset_iff.mpr hb))) hs
  rw [bits_bool, mul_one] at low
  refine le_antisymm ?_ low
  clear low
  induction s using Finset.strongInductionOn with
  | _ s ih =>
    obtain ⟨z, hz, hm⟩ := Finset.exists_max_image s norm hs
    rw [← Finset.insert_erase hz]
    rcases (s.erase z).eq_empty_or_nonempty with he|hne
    · have eq : width {z} = 0 := by simpa using Cap.width_pair z z
      rw [he, v.overhead_subsingleton (by simp)]
      simp [eq]
    have hu :=
        (Cap.pays hv).chain_le (Cap.chain hne (fun x hx => hm x (Finset.mem_of_mem_erase hx)))
    rw [bits_bool, mul_one, mul_one] at hu
    exact sub_nonpos.mp (hu.trans (sub_nonpos.mpr (ih _ (Finset.erase_ssubset hz) hne)))

end OAI.NumberTheory.Transcendence.Tensor.Flat
