-- Adapted from the FLTspeedrun source-token proof for Lean 4.38 and the Lines rules.
import OAI.NumberTheory.Beal.SectorTap.Tile
import OAI.NumberTheory.Beal.ScaledModel.ProfileClosure
noncomputable section
variable {K₂ K₁}
section
open NumberField
  -- From OAI/NumberTheory/Beal/SectorTap/Exact.lean:
  -- Revised for ShortFLT9, adapted from OpenAI.
  -- From OAI/NumberTheory/Beal/SectorTap.lean:
  -- Revised for ShortFLT9, adapted from OpenAI.
  -- Revised for ShortFLT9, adapted from OpenAI.
variable {ι} {u : Ultrafilter ι} {L : u.Series} {W : L.World} [Field K₂] {c : Beal.Cut}
  {d : ℝ} [NumberField K₂] [FiniteNE K₁] {A : Cone.Env K₁} {f : K₁ → 𝓞 K₂} (hf : A.Typed c.I f)
include hf
theorem _root_.Cone.Env.Typed.mask_ub_any d ε (hε : 0 < ε) : ∃ s,
        s.Finite ∧
          ∀ {ι u} {L : Ultrafilter.Series u} {G : TyOn ι} [Function.Each Finite G]
            [Function.Each AddCommGroup G] (φ : ∀ i, _ →+ G i),
            (∀ᶠ i in u, Set.InjOn (φ i) s) →
              ∀ {H} [Function.Each Finite H] [Function.Each AddCommGroup H]
                (ψ : ∀ i, 𝓞 K₂ →+ H i),
                ((Plane.probeMask (I := c.I) c.J <| Real.coneUp d).read fun i x => ψ i <| f x :
                        Ultrafilter.Series.Read L fun _ => A).UB
                    ((Plane.probeMask (I := c.I) c.J <| Real.coneUp d).read fun i x =>
                      φ i <| f x) <|
                  Ultrafilter.asymptoticConst u ε := by
  let := RingOfIntegers.basis K₂
  let ⟨R, hR, hx⟩ := Module.Basis.exists_bound this f
  obtain ⟨ℓ, hℓ, hsmall⟩ :=
    ((Filter.eventually_ge_atTop 0).and
        (((by unfold Real.sectorTapFee
              simpa using
                (Real.tendsto_exp_atBot.comp
                      (Filter.tendsto_neg_atTop_atBot.atBot_div_const (by simp))).const_mul
                  _ :
              Filter.atTop.Tendsto (Real.sectorTapFee _ _ _ _) _)).eventually
          (ge_mem_nhds <| half_pos hε))).exists
  let g (y : Function.Box _ fun _ => R + ℓ + ℓ) := y.val this ()
  use Set.range g, Set.finite_range.infer1
  intro ι u L G _ _ φ hi H _ _ ψ
  let ⟨Y, _, ⟨_, B, ⟨e, ⟨p, k, hs⟩⟩⟩⟩ :=
    Ultrafilter.Series.exists_cast L this le_rfl (le_max_right d 0) hR hℓ
      (hf.post fun x (_ : Unit) => x) (Function.const _ hR) (by simp) (by solve_by_elim)
  refine
    Ultrafilter.Series.Read.UB.weaken ?_
      (Ultrafilter.Asymptotic.const_le.mpr
        (by simpa [mul_comm] using (le_div_iff₀ (by norm_num)).mp hsmall))
  rw [← zero_add Ultrafilter.asymptoticConst]
  refine
    k.ub
      (Ultrafilter.Series.Read.le_iff_ub_zero.mp
        (Ultrafilter.Series.Read.le_iff.mpr fun W z => ?_))
  rw [k.sees_sup, k.loc_ev.sees_comap]
  rintro ⟨h, hz⟩
  use hz.assigns
  revert h
  rw [Filter.Eventually.worldSees_read <| by exact .of_forall fun _ => hf.post.infer1,
    Filter.Eventually.worldSees_read <| by exact .of_forall fun _ => hf.post.infer1]
  intro ⟨ha, hm⟩
  let ⟨ht, hf⟩ :=
    Ultrafilter.Series.World.assigns_atom.mp
      (Ultrafilter.Series.World.assigns_prod.mp hz.assigns).2
  refine .intro ha <| Ultrafilter.Series.World.HasTapMod.send_exact ?_ ψ
  have h : W.HasTapMod c d 0 (_ - fun i t => g _) := (hs W z hz _).mono (by simp)
  have ht : W.Typed c.J _ := ht.map fun _ => g
  have : W.At 0 _ := hf.map fun _ => g
  simpa using
    h.add <|
      this.hasTapMod_of_at (ht.mono c.le)
          ((c.le.at_of_mask ht.map.infer1
                ((hm.sub (h.send_exact φ)).congr (.of_forall fun _ => funext fun _ => by simp
                   ))).of_factors
            (hi.mono fun _ hi w v =>
              hi Set.mem_range_self.infer1 Set.mem_range_self.infer1)) <|
        by simp
section
omit hf
variable [Fact (¬CountableInterFilter u.toFilter)] {m : ℕ} (hf₁ : A.Typed c.I f)
include hf₁
theorem _root_.Cone.Env.Typed.sees_tapMod {x} :
    W.Sees (c.tapMod (A := A) d m f) x ↔
      W.Assigns A x ∧ W.HasTapMod c d m fun i w => f <| x i w := by
  rcases eq_or_ne m 0 with rfl | hm
  use fun hx => ⟨hx.assigns, hx.assigns.typed hf₁, hx.assigns.zero.map.infer1, fun φ _ => ?_⟩,
    fun ⟨ha, h⟩ => ha.sees_tapMod_of hf₁ h
  refine (Filter.Eventually.worldSees_read (.of_forall fun _ => hf₁.post.infer1) (hx.mono ?_)).2
  rw [Ultrafilter.Series.Read.le_iff_ub_zero]
  refine Ultrafilter.Series.Read.ub_of_approx fun ε hε => ?_
  let ⟨s, hs, h⟩ := hf₁.mask_ub_any d ε hε
  rw [zero_add]
  refine h (fun i => Nat.modO.infer1.toAddMonoidHom) ?_ φ
  apply Filter.Tendsto.eventually.infer1 hs.eventually_injOn_modO
  apply
    Filter.tendsto_atTop_mono.infer1
      (u.not_countableInterFilter_iff_exists_tendsto_atTop Fact.out).choose_spec
  simp [Ultrafilter.sectorTapSeq, Fact.out]
  have : NeZero m := by tauto
  exact hf₁.sees_tapMod_ne_zero
omit [Fact.infer1] in
theorem _root_.Cone.Env.Typed.tapMod_le_tap :
    (c.tapMod d m f : L.Read fun _ => A) ≤ d.coneUp.readTap fun _ => f := by
  intro W x hx
  let ⟨ha, h⟩ := Ultrafilter.Series.World.sees_tap.mp hx
  exact
    ha.sees_tapMod_of hf₁
      (Ultrafilter.Series.World.At.hasTapMod_of_at (ha.typed hf₁) ha.zero.map.infer1 h (by simp))
end
omit hf in
theorem _root_.Ultrafilter.Series.World.HasTapMod.at_exact {c d} {W : L.World}
    {x : W.Val (𝓞 K₂)} : W.HasTapMod c d 0 x → W.Typed c.J x → W.At (Real.coneUp d) x :=
        fun hx ht => by
      have hex i : ∃ m, 0 < m ∧
          ((Set.range (x i)).Finite → (Set.range (x i)).InjOn (Nat.modO m))
      by_cases h : (Set.range (x i)).Finite
      let ⟨m, hm, hi⟩ :=
        ((Filter.eventually_gt_atTop 0).and (Set.Finite.eventually_injOn_modO h)).exists
      use m, hm, fun _ => hi
      use 1, one_pos, fun h' => (h h').elim
      choose m hm hi using hex
      have (i : ι) : NeZero.infer1 := ⟨hm i |>.ne'⟩
      let ⟨c', hc⟩ := ht.1.exists
      refine
        (c.le.at_of_mask ht.map.infer1 (hx.send_exact fun i => Nat.modO.infer1
            |>.toAddMonoidHom)).of_factors
          (hc.mono fun i hf w v =>
            hi i ((Set.finite_range (c'.eval x i)).subset (by grind)) (by simp)
              Set.mem_range_self.infer1)
end
section
open NumberField BigOperators Matrix RealInnerProductSpace
  -- Revised for ShortFLT9, adapted from OpenAI.
structure _root_.Matrix.Residual {K : Type} [Field K] [NumberField K] {A : Type} [Fintype A]
    (B : Matrix A A <| 𝓞 K) (h w : FnR A) (len : (K →+* ℂ) → FnR A) where
  rank : A → ℕ
  lo : (K →+* ℂ) → Matrix A A ℂ
  diag : ∀ σ a, lo σ a a = 1
  tri : ∀ σ a b, lo σ a b ≠ 0 → a = b ∨ rank b < rank a ∧ h a ≤ h b
  nonneg : ∀ σ a, 0 ≤ len σ a
  norm_sq :
    ∀ σ a, ∑ b, ‖(lo σ * B.map (σ ·)) a b‖ ^ 2 * Real.exp (2 * w b) ≤ Real.exp (2 * len σ a)
def _root_.Real.SweepEntropy K [Field K] [NumberField K] d :=
  ∀ {ι} {u : Ultrafilter ι} [Fact ¬CountableInterFilter u.toFilter] L {A} [Fintype A]
    {B h w len},
    Matrix.Residual B h w len →
      ∀ {c t H R},
        c.I.hi - c.I.lo ≤ 2 →
          0 ≤ t →
            t ≤ H →
              (∀ a, h a ∈ Set.Icc t H) →
                d ≤ R →
                  (∀ a, w a ∈ Set.Icc 0 R) →
                    ∀ {X} [FiniteNE X] {E} (f : A → X → 𝓞 K),
                      (∀ a, E.Typed c.I <| f a) →
                        (∀ (σ : K →+* ℂ) a x, ‖σ <| f a x‖ ≤ Real.exp (w a + d)) →
                          (Finset.univ.sup fun a =>
                                  Beal.Cut.tapMod c (h a) 0 fun ξ₁ => ∑ b, B a b * f b ξ₁ :
                                Ultrafilter.Series.Read L fun _ => E).Bound
                            (Finset.univ.sup (Beal.Cut.tapMod c t 0 <| f ·))
                            (u.asymptoticConst
                              (c.J.mass * ∑ a, (h a - t) * ((∑ σ, len σ a) + d ^ 2) +
                                Fintype.card A * (d * H * R * Real.exp (-d / 4))))
/-
Compare Mathlib.NumberTheory.NumberField.House.
The simp only proof fragment.

Copyright (c) 2024 Michail Karatarakis. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Michail Karatarakis
-/
def _root_.Int.bin : ℤ → ℕ :=
  Int.rec id id
def _root_.Real.sectorTapCharge s n :=
  s + Real.log 2 + (Int.bin n + 1) * Real.exp (-s)
theorem _root_.Ultrafilter.Series.tap_floor_bound {u} L {X} [Fintype X] [Nonempty X]
    {E J a b s} (hab : a ≤ b) (hs : 0 ≤ s) (z : X → ℂ) :
    E.Typed J z →
      𝔼 x, ‖z x‖ ^ 2 ≤ s.exp ^ 2 →
        let : K₂ → X → ℤ := fun _ x => ⌊(z x).re + (z x).im⌋
        (b.coneUp.readTap this : Ultrafilter.Series.Read L fun _ => E) |>.Bound
            (a.coneUp.readTap this) <|
          Ultrafilter.asymptoticConst u <| J.mass * (b - a) * (s + 7) := by
  have auxLemma (z : ℂ) :
    Real.sectorTapCharge s ⌊z.re + z.im⌋ ≤ s + 5 + ‖z‖ ^ 2 * (2 * Real.exp _ ^ 2)
  have hb n : Int.bin n ≤ |(n : ℝ)|
  cases n <;> simp [Int.bin]
  grind
  have := Real.exp_le_one_iff.mpr (neg_nonpos.mpr hs)
  unfold Real.sectorTapCharge
  grw [hb,
    (by
      have := abs_le.mp z.abs_re_le_norm
      have := abs_le.mp z.abs_im_le_norm
      have := Int.lt_floor_add_one (z.re + z.im)
      grind [Int.floor_le] : |_| ≤ 2 * ‖z‖ + 1),
    (by linarith [Real.log_le_sub_one_of_pos two_pos] : Real.log 2 ≤ 1)]
  nlinarith [sq_nonneg (‖z‖ * (Real.exp <| -s))]
  intro ht hm
  apply
    (Filter.Eventually.tap_bound _ _ (.of_forall fun _ => ht.post fun v => ⌊v.re + v.im⌋) _
        (.of_forall fun _ t _ =>
          (by
            let E := Real.exp (-s)
            let q := Real.exp (-E)
            have hq : 0 ≤ q := by positivity
            have : q < 1 := Real.exp_lt_one_iff.mpr (neg_neg_of_pos Real.exp_pos.infer1)
            have hs := (hasSum_geometric_of_lt_one hq this).mul_right (q * E / 2)
            apply
              (sum_le_hasSum t (fun _ _ => Real.exp_pos.infer1.le) <|
                  by
                  convert hs.int_rec hs using 1
                  funext n
                  rw [show -_ = n.bin * -E + (-E + -s - Real.log 2)
                      by
                      unfold Real.sectorTapCharge
                      ring,
                    Real.exp_add, Real.exp_nat_mul, Real.exp_sub, two_pos.exp_log, Real.exp_add]
                  cases n <;> rfl).trans
            rw [mul_add.infer3.symm, add_halves, inv_mul_le_iff₀ <| by positivity, mul_one,
              le_sub_iff_add_le, mul_add_one.infer2.symm]
            apply (E.add_one_le_exp.mul_le_mul_of_nonneg_left hq).trans_eq
            simp [q, ← Real.exp_add] : ∑ n ∈ t, Real.exp (-Real.sectorTapCharge s n) ≤ 1))).weaken
  simp [max_eq_left <| sub_nonneg.mpr hab, Ultrafilter.Asymptotic.mk_const]
  apply mul_le_mul_of_nonneg_left _ (J.mass_pos.le.mul_nonneg (sub_nonneg.mpr hab))
  rw [Finset.card_univ.symm, Finset.expect_eq_sum_div_card.infer2.symm]
  apply (Finset.expect_le_expect fun x _ => auxLemma.infer1).trans
  simp [Finset.expect_add_distrib, Finset.expect_mul.infer3.symm]
  grw [hm]
  simp [mul_left_comm, mul_pow.infer3.symm, Real.exp_add.infer2.symm]
  linarith
variable {A : Type} [Field K₂] [NumberField K₂] [Fintype A] {B : Matrix A A (𝓞 K₂)} {h w len}
  (r : B.Residual h w len) (a σ y)
def _root_.Matrix.Residual.value :=
  ∑ b, r.lo σ a b * σ (B *ᵥ y <| b)
theorem _root_.Matrix.Residual.value_eq_sum :
    r.value a σ y = ∑ b, (r.lo σ * B.map (σ ·)) a b * σ (y b) := by
  simp [Matrix.Residual.value, Matrix.mulVec, dotProduct, Matrix.mul_apply, Finset.sum_mul,
    Finset.mul_sum, mul_assoc]
  rw [Finset.sum_comm]
def _root_.Matrix.Residual.code :=
  ⌊(r.value a σ y).re + (r.value a σ y).im⌋
end
  -- Revised for ShortFLT9, adapted from OpenAI.
structure _root_.WindowPrice.TestPrice K [Field K] where
  cost {X} [FiniteNE X] {A : Cone.Env X} : A.Test K → ℝ
variable [Field K₁] {D} {f₁ g₁ : WindowPrice.TestPrice K₁ → ℝ} {ι₁}
  {c₁ : ι₁ → WindowPrice.TestPrice K₁}
inductive _root_.Function.Aff : (WindowPrice.TestPrice K₁ → ℝ) → Prop
  | const c : Aff fun _ => c
  | cost {X} [FiniteNE X] {A : Cone.Env X} (t : A.Test K₁) : Aff fun b => b.cost t
  | add {f g} : Aff f → Aff g → Aff fun b => f b + g b
  | const_mul c {f} : Aff f → Aff (c * f ·)
structure _root_.WindowPrice.TestPrice.Transfer b {ι} (c : ι → WindowPrice.TestPrice K₁) where
  le {f g} : Function.Aff f → Function.Aff g → (∀ i, f (c i) ≤ g (c i)) → f b ≤ g b
theorem _root_.Function.Aff.sub : f₁.Aff → g₁.Aff → Function.Aff fun b => f₁ b - g₁ b :=
    fun hf hg => by simpa [sub_eq_add_neg] using hf.add (hg.const_mul (-1))
theorem _root_.Function.Aff.div_const (hf : f₁.Aff) c : Function.Aff (f₁ · / c) := by
  simpa [div_eq_inv_mul] using by solve_by_elim
theorem _root_.Function.Aff.sum s {f : WindowPrice.TestPrice K₁ → FnR D}
    (hf : ∀ i ∈ s, Function.Aff (f · i)) : Function.Aff fun ξ₁ => ∑ i ∈ s, f ξ₁ i := by
  classical
  induction s using Finset.induction_on
  tauto
  simp_all [Function.Aff.add]
theorem _root_.WindowPrice.TestPrice.Transfer.eq :
    D.Transfer c₁ → f₁.Aff → g₁.Aff → (∀ i, f₁ (c₁ i) = g₁ (c₁ i)) → f₁ D = g₁ D :=
        fun h hf hg he => le_antisymm (h.le hf hg (by simp_all)) <| h.le hg hf (by simp_all)
theorem _root_.Eq.transfer_of_eq i : D = c₁ i → D.Transfer c₁ := fun _ => ⟨by simp_all⟩
theorem _root_.WindowPrice.TestPrice.Transfer.trans {ι'} {d : ι' → _} :
    D.Transfer c₁ →
      (∀ i, WindowPrice.TestPrice.Transfer (c₁ i) d) → WindowPrice.TestPrice.Transfer D d :=
  fun h h' => ⟨fun hf hg e => h.le hf hg fun i => h' i |>.le hf hg e⟩
def _root_.WindowPrice.TestPrice.SameTaps (b b' : WindowPrice.TestPrice K₁) :=
  ∀ {X} [Finite X] [Nonempty X] {A : Cone.Env X} {t : A.Test K₁},
    t.Taps → b.cost t = b'.cost t
variable [NumberField K₁] {v : FinPlace K₁} {κ} (L : v.ScaledModel κ) {X} {A : Cone.Env X}
  (w : A.Win K₁)
def _root_.Cone.Env.Win.slope (v : FinPlace K₁) κ :=
  κ * -Real.log (v.abv w.d)
@[simp]
theorem _root_.Cone.Env.Win.slope_zero : w.slope v 0 = 0 := by simp [Cone.Env.Win.slope]
theorem _root_.Eq.slope_one {w : A.Win K₁} : w.d = 1 → w.slope v κ = 0 := by
  simp_all [Cone.Env.Win.slope]
variable [FiniteNE X] (t : A.Test K₁)
def _root_.Cone.Env.Tap.read : A.Tap K₁ → ℝ → L.series.Read fun _ => A := fun t h =>
  t.cut.tapMod h t.m t.x
def _root_.Cone.Env.Win.read (w : A.Win K₁) (D : Band) h s :=
  L.view w.cut Profile.Shape.id 0 (D.lid 0 h s) |>.read (A := A) fun j x =>
    L.glob j <| w.x x
@[simp]
def _root_.Cone.Env.Cmd.read : A.Cmd K₁ → ℝ → L.series.Read fun _ => A
  | .tap t, h => t.read L h
  | .win w D, h => w.read L D h <| w.slope v κ
def _root_.Cone.Env.Test.read :=
  (t.map fun ch => ch.1.read L ch.2).sup
theorem _root_.Cone.Env.Test.read_zero : Cone.Env.Test.read L (0 : A.Test K₁) = ⊥ := by
  simp [Cone.Env.Test.read]
theorem _root_.Cone.Env.Test.read_add t' :
    Cone.Env.Test.read L (t + t') = t.read L ⊔ t'.read L := by simp [Cone.Env.Test.read]
theorem _root_.Cone.Env.Test.read_run (c : A.Cmd K₁) h :
    Cone.Env.Test.read L (c.testRun h) = c.read L h := by
  simp [Cone.Env.Test.read, Cone.Env.Cmd.testRun]
attribute [simp] Cone.Env.Test.read_zero Cone.Env.Test.read_add Cone.Env.Test.read_run
theorem _root_.Cone.Env.Test.read_tap (t : A.Tap K₁) h :
    Cone.Env.Test.read L (h.testTap t) = t.read L h :=
  by simp
theorem _root_.Cone.Env.Test.read_win D h :
    (Real.testWin w D h).read L = w.read L D h (w.slope v κ) :=
  (by simp)
theorem _root_.Cone.Env.Test.read_sum {ι} s (t : ι → A.Test K₁) :
    Cone.Env.Test.read L (∑ i ∈ s, t i) = s.sup fun i => t i |>.read L := by
  classical induction s using Finset.induction_on <;> simp_all
def _root_.FinPlace.ScaledModel.testPrice : WindowPrice.TestPrice K₁ :=
    ⟨fun t => Ultrafilter.Asymptotic.st (t.read L).cost⟩
variable {W : L.series.World} {a L}
theorem _root_.Cone.Env.Tap.sees_read {t : A.Tap K₁} :
    W.Sees (t.read L D) a ↔
      W.Assigns A a ∧ W.HasTapMod t.cut D t.m fun j ω => t.x <| a j ω :=
  t.typed.sees_tapMod
def _root_.Cone.Env.Win.glob_typed : ∀ᶠ j in L.U, A.Typed w.cut.I (L.glob j <| w.x ·) :=
  Filter.Eventually.of_forall fun _ => w.typed.post.infer1
variable {w}
theorem _root_.Cone.Env.Win.sees_read {h s} :
    W.Sees (w.read L D h s) a ↔
      W.Assigns A a ∧ L.RealizesProfile W w.cut (D.lid 0 h s) fun j ω => w.x <| a j ω := by
  simpa [Cone.Env.Win.read, w.glob_typed.worldSees_read] using and_congr_right fun hx => ⟨fun hh
      => .mk (hx.typed w.typed) hx.zero.map.infer1 hh, (·.has)⟩
section
variable [L.WindowLaws] {D₁ : Band} {h s h' s' : ℝ} (L w)
theorem _root_.Cone.Env.Win.read_mono_top (ht : ∀ r ∈ D₁, h + s / r ≤ h' + s' / r) :
    w.read L D₁ h s ≤ w.read L D₁ h' s' := by
  refine
    w.glob_typed.read_mono
      (L.view_mono D₁.window_lid.infer3.toRadial D₁.window_lid.infer3.toRadial fun r hr => ?_)
  by_cases r ∈ D₁
  grind [D₁.lid_of_mem]
  grind [D₁.lid_of_notMem]
theorem _root_.Cone.Env.Win.read_le_tap_top (ht : ∀ r ∈ D₁, h + s / r ≤ a) :
    w.read L D₁ h s ≤ a.coneUp.readTap fun _ => w.x :=
  Trans.trans
    (by
      intro W x h
      obtain ⟨ha, he⟩ := w.typed.sees_tapMod.mp h
      refine
        Cone.Env.Win.sees_read.mpr ⟨ha, he.of_exact (D₁.window_lid ..).toRadial fun r _ => ?_⟩
      by_cases hd : r ∈ D₁
      exact D₁.lid_of_mem.infer1 _ _ hd ▸ by grind
      grind [D₁.lid_of_notMem] : w.read .. ≤ Beal.Cut.tapMod ..)
    w.typed.tapMod_le_tap
theorem _root_.Cone.Env.Win.read_zero : (w.read L D₁) 0 0 = ⊥ := by
  simpa using w.read_le_tap_top L (s := 0) (h := 0) (a := 0)
theorem _root_.Cone.Env.Win.read_ub_excess {b} (h₀ : ∀ r ∈ D₁, 0 ≤ a + b / r)
    (ht : ∀ r ∈ D₁, h + s / r ≤ h' + s' / r + (a + b / r)) :
    w.read L D₁ h s |>.UB (w.read L D₁ h' s')
      (L.U.asymptoticConst (w.cut.J.mass * (D₁.len * a + b * D₁.width))) := by
  apply w.glob_typed.probeRead_ub.infer2 |>.weaken
  let f := D₁.lid 0 h s
  let g := D₁.lid 0 h' s'
  have hf : f.Window 0 := D₁.window_lid.infer3
  have hg : g.Window 0 := D₁.window_lid.infer3
  have : Profile.logHaar.Integrable fun r => Max.max (f r - _) 0
  simpa using! (hf.logIntegrable.sub hg.logIntegrable).sup (by simp)
  rw [L.view_defect hf.toRadial hg.toRadial this, Nat.card_unique, Nat.cast_one, one_mul,
    Ultrafilter.Asymptotic.const_le]
  apply mul_le_mul_of_nonneg_left.infer1 MeasureTheory.measureReal_nonneg
  rcases D₁.logHaar_lt_top.ne.integrableOn_const (C := a)
      (by simp), D₁.integrable_inv.const_mul b with ⟨ha, hb⟩
  refine
    (this.integral_mono (D₁.measurableSet.integrable_indicator_iff.mpr (ha.add hb)) ?_).trans_eq
      ?_
  intro r
  by_cases hr : r ∈ D₁
  simp [f, g, D₁.lid_of_mem _ _ _ hr, hr.indicator_of_mem]
  grind
  simp [f, g, D₁.lid_of_notMem, hr]
  simp_all [D₁.measurableSet.integral_indicator, ha.integral_add, D₁.logHaar_real,
    MeasureTheory.integral_const_mul, D₁.integral_inv]
theorem _root_.Cone.Env.Win.read_ub_top :
    0 ≤ a →
      (∀ r ∈ D₁, h + s / r ≤ h' + s' / r + a) →
        (w.read L D₁ h s).UB ((w.read L D₁ h') s')
          (L.U.asymptoticConst (w.cut.J.mass * D₁.len * a)) := by
  intros
  rw [mul_assoc, ← add_zero (D₁.len * a), ← MulZeroClass.zero_mul]
  apply w.read_ub_excess
  simp_all
  simpa
theorem _root_.Cone.Env.Win.read_ub_bot (hh : 0 ≤ h) (hs : 0 ≤ s) : (w.read L D₁ h s).UB ⊥
          (L.U.asymptoticConst (w.cut.J.mass * (D₁.len * h + s * D₁.width))) := w.read_zero.infer1 ▸
  w.read_ub_excess L (fun _ hr => hh.add_nonneg (hs.div_nonneg (D₁.mem_pos hr))) (by simp)
theorem _root_.Cone.Env.Win.interp_read_top {t H S} (ht : t ∈ Set.Icc 0 1)
    (hle : ∀ r ∈ D₁, H + S / r ≤ (1 - t) * (h + s / r) + t * (h' + s' / r)) :
    Ultrafilter.Series.Read.Interp t (w.read L D₁ h s) (w.read L D₁ h' s') <|
      w.read L D₁ H S := by
  refine
    L.interp_view (D₁.window_lid ..).toRadial (D₁.window_lid ..).toRadial
      (D₁.window_lid ..).toRadial ht ?_ w.glob_typed
  intro r _
  by_cases hr : r ∈ D₁
  simp only [D₁.lid_of_mem _ _ _ hr]
  have := ht.2
  apply max_le.infer1 <| hle r hr |>.trans ..
  have := ht.1
  positivity
  have := ht.1
  gcongr <;> exact le_max_right ..
  grind [D₁.lid_of_notMem]
end
variable (t₁ : A.Tap K₁) {Y} [FiniteNE Y] {E : Cone.Env Y} {f} (hf : E.Local A f) (L)
theorem _root_.Cone.Env.Tap.read_bot {h} : h ≤ 0 → t₁.read L h = ⊥ := fun hd => by
  refine
  le_bot_iff.mp fun W x hx =>
    hx.assigns.sees_tapMod_of t₁.typed
      (hd.hasTapMod_of_nonpos (hx.assigns.typed t₁.typed) hx.assigns.zero.map.infer1)
def _root_.Cone.Env.Tap.read_zero := t₁.read_bot L le_rfl
theorem _root_.Cone.Env.Test.read_pull (t : Cone.Env.Test ..) :
    (t.pull hf).read L = (t.read L).comap f := by
  induction t using Cone.Env.Test.induct
  simp_all [Filter.Eventually.comap_bot]
  simp
  rename_i c h
  cases c
  rename_i t
  exact .symm <| Ultrafilter.Series.Read.ext fun W x hx => by
    erw [Filter.Eventually.sees_comap hf, t.typed.sees_tapMod,
      Cone.Env.Tap.pull hf t |>.typed.sees_tapMod]
    exact ⟨fun ⟨a, _, h⟩ => .intro a h, fun ⟨_, h⟩ => ⟨hx, hx.map (.of_forall hf), h⟩⟩
  rename_i w D
  exact Ultrafilter.Series.Read.comap_read hf w.glob_typed _ |>.symm
  simp_all [Filter.Eventually.comap_sup]
theorem _root_.Cone.Env.Tap.interp_read (a : A.Tap K₁) {t₁ h h' H} :
    H ≤ (1 - t₁) * h + t₁ * h' →
      Ultrafilter.Series.Read.Interp t₁ (a.read L h) (a.read L h') (a.read L H) := fun hle => by
        unfold Cone.Env.Tap.read
        exact (a.typed.interp_tapMod rfl).mono le_rfl le_rfl fun W y => by
          simpa only [a.typed.sees_tapMod, a.typed.sees_tapMod] using fun ⟨ha, h⟩ => .intro ha
              <| h.mono hle
theorem _root_.Cone.Env.Test.exists_ub v κ :
    ∃ c,
      ∀ (L : FinPlace.ScaledModel v κ) [L.WindowLaws],
        (t.read L).UB ⊥ (L.U.asymptoticConst c) := by
  induction t using Cone.Env.Test.induct2
  exact ⟨0, by simp [Ultrafilter.Series.Read.ub_refl]⟩
  rename_i x h
  refine ⟨x.cut.I.width (fun _ => Max.max h 0) * Real.log (Set.range x.x).ncard, fun L _ => ?_⟩
  simp
  apply Ultrafilter.Series.Read.UB.mono.infer1 x.typed.tapMod_le_tap le_rfl
  simpa [Ultrafilter.Asymptotic.mk_const] using h.coneUp.tap_ub (.of_forall fun _ => x.typed)
  rename_i w D h
  refine ⟨w.cut.J.mass * (D.len * Max.max h 0 + Max.max (w.slope v κ) 0 * D.width), fun L _ => ?_⟩
  rw [Cone.Env.Test.read_win]
  apply
    Ultrafilter.Series.Read.UB.mono (w.read_ub_bot L (by positivity) le_max_right.infer2) _
      le_rfl
  exact w.read_mono_top _ fun r hr => by
    have := D.mem_pos hr
    gcongr <;> exact le_max_left.infer2
  rename_i ha hb
  let ⟨c, hc⟩ := ha
  let ⟨d, hd⟩ := hb
  use c + d
  intro L _
  simpa using (hc L).sup (by grind)
variable [L.WindowLaws]
theorem _root_.FinPlace.ScaledModel.const_testPrice :
    L.U.asymptoticConst (L.testPrice.cost t) = (t.read L).cost :=
        (t.exists_ub ..).elim fun c hc => LE.le.const_st_of_nonneg (t.read L).cost_nonneg
        <| by simpa using hc L |>.cost
variable {t' t}
theorem _root_.FinPlace.ScaledModel.testPrice_le (h : t.read L ≤ t'.read L) : L.testPrice.cost t
    ≤ L.testPrice.cost t' := by grind
  [Ultrafilter.Asymptotic.const_le.symm, FinPlace.ScaledModel.const_testPrice, h.cost_mono]
theorem _root_.FinPlace.ScaledModel.testPrice_le_of_ub (h : (t.read L).UB (t'.read L)
    (L.U.asymptoticConst a)) : L.testPrice.cost t ≤ L.testPrice.cost t' + a := by
  rw [Ultrafilter.Asymptotic.const_le.symm, map_add, FinPlace.ScaledModel.const_testPrice,
    FinPlace.ScaledModel.const_testPrice]
  exact h.cost
attribute [simp] Cone.Env.Test.read_sum Cone.Env.Win.read_zero Cone.Env.Tap.read_zero
