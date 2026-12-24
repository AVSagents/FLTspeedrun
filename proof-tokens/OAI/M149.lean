import OAI.M147
import OAI.NumberTheory.Beal.ProbeCalculus.Tuples
import OAI.NumberTheory.Beal.WindowPrice.LocalLaws
-- From OAI/NumberTheory/Beal/NeutralSubstitution/Gap.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/NeutralSubstitution.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.NeutralSubstitution
open Real NumberField OAI.NumberTheory.Transcendence.Arith Filter Cone ProbeCalculus WindowPrice
    Profile Spectral
section
variable {K } [Field K] [NumberField K]
section
section
variable {v : FinPlace K} {κ} {L : ScaledModel v κ}
  {«W» : World L.series} {c}

def _root_.AlgEquiv.tapped_conj (σ : Gal(K/ℚ)) {y : W.Val k 𝓞 K} {t }
    (hy : W.HasTapMod c t 0 y) := hy.map k ⟨⟨(σ • ·), smul_zero _⟩, smul_add _⟩

/-- The row `χ` applied to `y` realizes the specified profile after clearing denominators. -/
def RealizesRow («W» : World L.series) c  (D : Band) t  (χ : Row K)
    (y : Fin 2 → W.Val k 𝓞 K)  :=
  L.RealizesProfile «W» c W D.lid 0 t (κ * -log F v.abv χ.clearRow.d) μ j ω S i χ.clearRow.num i *
      y i j ω
variable {y D t} {χ : Row K} [L.WindowLaws]

lemma RealizesRow.of_linearCombination {ι : Type} [Fintype ι] (x : ι → W.Val _)
    (a : ι → K) (f : ι → ℝ → ℝ) (hf : Q i Window 0 <| f i)
    (hx : Q i L.RealizesProfile «W» c F f i <| x i)
    (hy : Q j Q ω S «k» χ «k» * y «k» j ω = S i a i * x i j ω)
    (hle : Q i a i ≠ 0 → Local r D t * r + κ * log w v.abv a i ≤ f i r * r) :
    RealizesRow «W» c D t χ y := by
  let := χ.clearRow.d
  refine Finset.univ.linearCombination (this * a ·) (by tauto) J (μ i _ hf i |>.toRadial)
      (D.window_lid ..).toRadial J
  intro j ω
  push_cast
  simp only [Cleared.eqn, mul_assoc, ← Finset.mul_sum, hy, this]
  intro i _ hai r hr h
  let mk hd ha := mul_ne_zero_iff.mp hai
  by_cases hD : r ∈ D
  rw [P D.lid_of_mem _ hD] at h ⊢
  rw [max_eq_right w V lt_max_iff.mp h resolve_left lt_irrefl _,
    map_mul, log_mul F v.abv.pos hd F v.abv.pos ha]
  field_simp
  linarith [hle i ha r hD]
  simp [P D.lid_of_notMem _ hD] at h

lemma _root_.AlgEquiv.of_taps (σ : Gal(K/ℚ)) (hy : Q «k» W.HasTapMod c t 0 <| y «k»)
    (h : κ = 0 ∨ Q i v.abv F χ i ≤ 1) : RealizesRow «W» c D t χ <| σ • y := by
  apply RealizesRow.of_linearCombination _ χ _ (k D.window_up ..) (ν i
      ScaledModel.RealizesProfile.up_of_exact w σ.tapped_conj hy i _) k k rfl
  intro i _ r hr
  rw [P D.up_of_mem hr]
  refine add_le_of_nonpos_right J R mul_le_mul_of_nonneg_right Res le_max_right F D.pos.le.trans
      hr.1
  apply h.elim _ (L.nonneg.mul_nonpos_of_nonneg_of_nonpos <| log_nonpos F v.abv.nonneg _ <| · i)
  simp_all

end

/-! ### The cost of denominator places -/

variable {v : FinPlace K} {κ} {L : ScaledModel v κ} {«W» c s D}
  [IsGalois ℚ K] [JetAPI K]

end
section
variable {v : FinPlace K} {κ} {L : ScaledModel v κ}

abbrev _root_.OAI.NumberTheory.Beal.ModO.neutralSubstitutionPlay {n } : ModO K n → 𝓞 K :=
    Module.Basis.modORep <| RingOfIntegers.basis K
variable {ι : Type} [Fintype ι]

variable {I t} {D : ι → Band} {n : ℕ} [NeZero n]

variable {«X»} [Finite «X»] [Nonempty «X»] {A : Env «X»}
  (c) {f} {«T» : Test K A}

end

/-! ### Transmission through the auxiliary rows -/

variable {«X»} [Finite «X»] [Nonempty «X»] {A : Env «X»}
  {«J»} [Fintype «J»] (Y : Signals K A «J»)
  {s : Input K} {«S» d p m}
  (a : Aux s FinPlace.bealFrob «S» d p m) (hd) {κ : ℝ} (hk : OVal κ) {v : FinPlace K}
section
section
variable {κ₀} {L : ScaledModel v κ₀} {«W» : World L.series} {x}
def _root_.OAI.NumberTheory.Beal.NeutralSubstitution.Signals.neutralSubstitutionSignal : W.Val «X»
    → «J» → Fin 2 → W.Val k 𝓞 K := fun x j «k» n ω => Y.y j G x n ω «k»
attribute [local simp] Test.read_sum World.sees_finset_sup Tap.sees_read Win.sees_read
variable (ha : W.Assigns (k A) x)
include ha

end
variable [Profiles] («P» : System K) («T»)

open OAI.NumberTheory.Beal.NeutralSubstitution.Signals in
lemma _root_.OAI.NumberTheory.Beal.NeutralSubstitution.Signals.neutralSubstitutionCooled [IsGalois
    ℚ K] [JetAPI K] (hv : v ∉ «S») (ht : Q j Z Y.t j) (hT : T.Pure)
    {δ r } : OVal δ → r ∈ Set.Icc 0 1 → (Q i v.resPrime ∈ s.band.denominators F a.D i →
      (v.abv F discr K = 1 ∧ s.Supply Y «T» hk δ v) ∧ r = s.band.cooling δ v.resPrime) →
          X P.W v κ cost B «T» W Y.star a hd hk ≤ r * P.C.cost B «T» F Y.taps 0 +
      C 1 r * P.C.cost B «T» W Y.star a hd hk := by
  intro hδ hr hs
  set t := «T» + Y.star a hd hk
  rw [← P.C_scale_nonneg <| sub_nonneg.mpr hr.2, ← P.C_scale_nonneg hr.1]
  refine (P.recession v hk (x := t.scale r) J).trans (add_le_add_left J _)
  simpa using t.mixScale (t := 1) <| by ring
  unfold t
  apply le_trans _ <| P.dom v hk <| by
    simp
    use hT, (by simp [ taps] : Y.taps 0 |>.Taps) |>.pure
  refine P.W_transfer v hk |>.cost_le ν L names «W» x hx J
  have := hx
  simp at this
  let mk h₁ h₂ := this
  rw [map_add, Test.read_add]
  refine World.sees_sup.mpr mk h₁ J
  simp only [Signals.star, Signals.taps, sub_zero, map_sum, Test.scale_run, Test.read_sum,
      World.sees_finset_sup, Test.read_win, Win.sees_read, Test.read_tap, Tap.sees_read,
      hx.assigns, true_and, Finset.mem_univ, forall_const] at h₂ ⊢
  intro i «k» j σ
  let y := Y.neutralSubstitutionSignal x j
  change RealizesRow «W» Y.cut _ _ G a.χ i «k» <| σ • y
  have hy := h₂ j
  have := X a.admits i «k» fin v
  by_cases hi : v.resPrime ∈ s.band.denominators F a.D i
  let mk haux he := hs i hi
  let D := a.D i
  have ha0 := he ▸ hδ.cooling_pos
  let xx  := μ j ω S i s.L F s.slot v.bealFrob i * σ • y i j ω
  let g := D.scale κ hk |>.lid 0 M r F Y.t j <| κ * M 2 F log v.resPrime.val
  let receipt b e receipt hb heq0 heq := this.loose hv
  apply RealizesRow.of_linearCombination (ι := Option _) (·.elim xx <| σ • y)
      (·.elim ..) ν i i.elim g k D.scale κ hk |>.up 0 _
  rintro (_ | i)
  exact Band.window_lid ..
  exact Band.window_up ..
  rintro (_ | i)
  let τ := σ⁻¹ * v.bealFrob
  have el i : σ • s.L F s.slot τ i = s.L F s.slot v.bealFrob i
  apply RingOfIntegers.ext
  change σ Res s.L = _
  simp [s.slot_eq, τ]
  have ht0 := ha0.le.mul_nonneg F ht j
  have := hk.mul_pos w zero_lt_two.mul_pos Nat.prime_log_pos v.resPrime
  refine ScaledModel.RealizesProfile.congr (JetAPI.feeds_frob hk haux.1 Res Band.window_lid
      ht0 F hδ.le.le_add_of_nonneg_right.mul_le_mul_of_nonneg_left ha0.le J J (haux.2
          r ha0 hr.2 L «W» x hx j τ) F World.hasTapMod_pointwise_sum μ i _ hy i |>.mul_left _) J
  intro q hq
  by_cases h : q ∈ D.scale κ hk
  rw [P P Band.lid_of_mem h, max_eq_right w ht0.add_nonneg this.le.div_nonneg hq.le,
    add_sub_cancel_left, hq.ne'.mul_div_cancel₀ _]
  exact P P Band.lid_of_notMem h ▸ V hq.le.mul_nonpos_of_nonneg_of_nonpos F sub_nonpos.mpr ht0
      trans this.le
  intro q hq
  by_cases h : v.resPrime.val * q ∈ D.scale κ hk
  have := Res Band.mem_scale h
  have hlow := (mem_denominators.mp hi).1.trans this.1
  have hupp := this.2.trans (mem_denominators.mp hi).2
  have := prime_pos v.resPrime
  rw [P P Band.lid_of_mem h, P Band.up_of_mem _ <| by
    rw [Band.mem_scale, Band.mem_iff]
    field_simp at hlow hupp ⊢
    constructor <;> linarith, mul_add]
  gcongr
  have := s.band.pos
  rw [he, Band.cooling]
  field_simp at hlow ⊢
  nlinarith [Nat.prime_log_pos v.resPrime]
  simpa [P P Band.lid_of_notMem h] using ht0.trans <| s.band.scale .. |>.window_up .. |>.le hq
  apply Eventually.of_forall
  intro j
  ext ω
  simp [← SemigroupAction.mul_smul, τ, xx, el, y, neutralSubstitutionSignal]
  exact ScaledModel.RealizesProfile.up_of_exact w σ.tapped_conj hy i _
  intro j ω
  simp [xx, heq]
  ring!
  intro i hi q hq
  have := D.scale .. |>.pos.trans_le hq.1
  cases i <;> dsimp [g]
  rw [P P Band.lid_of_mem hq]
  apply le_trans _ <| mul_le_mul_of_nonneg_right Res le_max_right this.le
  rw [add_mul, this.ne'.div_mul_cancel₀ _]
  gcongr
  exact V log_le_iff_le_exp F v.abv.pos hi mpr hb
  apply V add_le_of_nonpos_right F hk.le.mul_nonpos_of_nonneg_of_nonpos G log_nonpos F v.abv.nonneg
      _ F heq0 _ trans
  rw [P Band.up_of_mem _ hq]
  gcongr
  exact le_max_right ..
  exact σ.of_taps hy F .inr G this.integral hv hi
end

/-! ### Cost of the neutral taps -/

variable [Profiles] [IsGalois ℚ K] [JetAPI K]
   («P» : System K)

variable (s «S») in
lemma _root_.OAI.NumberTheory.Beal.NeutralSubstitution.Signals.neutralSubstitutionGap «T» (ht : Q j
    Z Y.t j) {ε } : OVal ε → E «R» Q p «R» ≤ log p.val → ∀ {m} (a :
    Aux s FinPlace.bealFrob «S» d p m),
      (P.C.cost B «T» F Y.taps 0 - P.C.cost B «T» W Y.star a hd hk) * log p.val ≤ ε := by
  let good := ν t Q ε OVal ε → E «R» Q p «R» ≤ log p.val →
      ∀ {m} (a : Aux s FinPlace.bealFrob «S» d p m) «T»,
      P.C.cost («T» + Y.star a hd hk + t) ≤
        P.C.cost («T» + Y.star a hd hk) + ε / log p.val
  have auxLemma : good F Y.taps 0
  have add : Q x Q y good x → good y → good B x y
  intro x y hx hy ε hε
  let mk «R» hx := hx _ hε.half_pos
  let mk R' hy := hy _ hε.half_pos
  use max «R» R'
  intro p hp m a «T»
  have := hy p G le_trans Res le_max_right hp a <| «T»+x
  grind
  have z : good 0
  intro ε hε
  use 0
  intro p _ _ a «T»
  simp
  positivity
  simp only [Signals.taps, sub_zero]
  refine P Finset.sum_induction add z μ j _ P Finset.sum_induction add z J
  intro «k» _ ε hε
  let t := Y.t j
  let f := (Y.arg j «k»).x
  let c := Y.cut
  have hf : A.Typed c.I f := (Y.arg j «k»).typed

  let mk N hN := eventually_atTop.mp <| (ht j).tile_ub F RingOfIntegers.basis K hf ε hε
  let mk b hb := ((eventually_cofinite.mp <| Place.eventually_iff_fin.mp <| Not.eventually_one (x
      := T F discr K K) w Int.cast_ne_zero.mpr discr_ne_zero K).image
    ν v log v.resPrime.val).bddAbove
  use max N u b
  intro p hp m a «T»
  let mk hv hp' := max_le_iff.mp hp
  obtain ⟨_ | v, he⟩ := Place.base_surjective (K := K) <| some p
  contradiction
  obtain rfl  := Option.some.inj he
  have hu : v.abv F discr K = 1 := of_not_not ν hv V lt_add_one b not_ge w hp'.trans hb receipt v
      hv rfl
  let D := ν i a.D i |>.scale κ hk
  have hc : Covers v.resPrime D
  intro «u» hu
  obtain ⟨i,n,hn⟩ := a.cover _ F hu.div_pos hk
  use i, n
  simpa [D, Band.mem_scale, mul_div_assoc]
  let «T» := «T» + Y.star a hd hk
  · let tile := ∑ σ : Gal(K/ℚ), S i t.testWin W .marker c.J (σ • @ModO.neutralSubstitutionPlay K _
      _ v.resPrime.val ·) Env.typed_atom F D i
    let «cap» := c.J.mass * t * log F Nat.card G ModO K v.resPrime.val
    have : «cap» ≤ P.C.cost tile
    let mk κ h := eventually_atTop.mp <| (eventually_gt_atTop 0).and <| eventually_all.mpr ν i
        eventually_ge_atTop <| t * V D i hi / log v.resPrime.val
    let mk hk low := h _ le_rfl
    simp only [div_le_iff₀ F Nat.prime_log_pos _] at low
    apply le_trans _ <| P.dom v hk <| by simp [tile,  Win.marker]
    apply P.W_transfer v hk |>.le F .const _ <| .cost _
    intro L
    rw [← Asymptotic.const_le, L.const_testPrice, ← (ht j).cost_tap_id_atom_up]
    refine Read.cost_mono <| Read.le_iff.mpr names «W» x hx J
    rw [World.sees_tap]
    have ha := hx.assigns
    use ha
    simp [tile, World.sees_finset_sup, ha, Win.sees_read, rfl.slope_one
        («w» := Win.marker ..), Band.lid_zero] at hx
    simpa using JetAPI.covers hk hu F ht j hc low hx
    suffices P.C.cost B «T» Res Real.testTap + P.C.cost tile
        ≤ P.C.cost «T» + B «cap» cap ε F log v.resPrime.val by linarith
    apply P.C_transfer.le G .add F .cost _ F .cost _ <| .add F .cost «T» <| .const _
    intro L
    simp only [← Asymptotic.const_le («u» := L.U), map_add, L.const_testPrice]
    refine le_trans J (by
      simpa [«cap», ModO.card, log_pow, mul_assoc, Read.cost_left] using (hN _
          (by exact_mod_cast hv.trans <| log_le_self V prime_pos _ le : ) L.series |>.sup_left <|
          T.read L |>.left _).cost)
    refine LE.le.cost_decouple J (Read.tapMod c t 0 ModO.neutralSubstitutionPlay) J
    all_goals
      intro «W» x
      let «B» := Env.atom c.J G ModO K v.resPrime.val
      have h : V A.prod «B» Typed c.I ν x f x.1 + x.2.neutralSubstitutionPlay
      intro x y h
      simp [hf h.1,h.2 c.le]
      simp [World.sees_left, World.sees_right, Env.Typed.sees_tapMod h,
          Env.Typed.sees_tapMod (A := «B») (c := c) <| names _ _ h
              congrArg _ F h c.le, Tap.sees_read]
    intro ha ht _ hs
    have := World.assigns_prod.mp ha |>.2
    use ha
    simp [tile, World.sees_finset_sup, this, Win.sees_read, rfl.slope_one
        («w» := Win.marker ..), Band.lid_zero]
    intro σ i
    simp [«T»] at ht
    have h := ht.2
    simp [Signals.star, World.sees_finset_sup, Win.sees_read, ht.2.assigns, -Fin.sum_univ_two,
        -Fin.forall_fin_two, -Win.slope_zero] at h
    let y := σ • Y.neutralSubstitutionSignal (μ j ω (x j ω).1) j
    let b := a.χ i
    have hw : L.RealizesProfile «W» c G V D i up 0 t <| y «k»
    have hy : Q l RealizesRow «W» c F D i t F b l y := ν l h i l j σ
    simp only [RealizesRow, zero_mul, Band.lid_zero] at hy
    let a i := b.repr G Pi.single «k» 1 i
    refine Finset.univ.linearCombination (ν i a i / V Row.clearRow F b i d) (μ i _ hy i) J (k k
        (D i).window_up .. |>.toRadial) ((D i).window_up ..).toRadial <| by simp
    intro j ω
    trans S i a i * S l b i l * y l j ω
    simp_rw [Finset.mul_sum, ← mul_assoc]
    rw [Finset.sum_comm]
    have e l : S i a i * b i l = (Pi.single «k» 1 : Row K) l
    simpa using b.sum_repr _ l
    simp [← Finset.sum_mul, e, Pi.single_apply]
    congr with i
    push_cast
    simp only [Cleared.eqn, mul_assoc, ← Finset.mul_sum]
    field_simp [V Row.clearRow F b i ne]
    have ht1 := (World.assigns_atom.mp
        this).1.map μ _ y σ • ModO.neutralSubstitutionPlay y
    have hx : L.RealizesProfile «W» c _ (μ j ω σ • (x j
        ω).2.neutralSubstitutionPlay) := V X ScaledModel.RealizesProfile.up_of_exact F
            σ.tapped_conj hs _ add hw.neg
        congr F .of_forall ν j funext ν ω by
            simp [f,y,Signals.neutralSubstitutionSignal, ← sub_eq_add_neg]
    use ht1, hx.floor
    erw [ScaledModel.view_full, ← L.view_res]
    exact c.le.has_res.mpr mk F ht1.map _ hx.has
    intro ha ht _ hs _ _ this
    exact ⟨ha, ht, World.assigns_prod.mp ha,
      hs.sub this |>.congr <| .of_forall ν j funext ν ω by simp [f]⟩
  intro hε
  let mk «R» hR := auxLemma ε hε
  use «R», names p hp m ν a le_div_iff₀ F Nat.prime_log_pos p J
  rw [sub_le_iff_le_add']
  apply le_trans _ <| hR p hp ..
  apply P.C_transfer.cost_le
  intro
  simp
  exact le_sup_left.trans le_sup_left
end
variable {K} [Field K] [NumberField K]

theorem _root_.OAI.NumberTheory.Beal.PrimeEstimate.Result.neutralSubstitutionRule [IsGalois ℚ K]
    [Profiles] [JetAPI K]
    (hpnt : PrimeEstimate.Result) «P» (s : Input K) : System.neutralSubstitutionRule «P» s := by
  intro «X» «J» _ _ _ A Y «T» hY hT κ hk δ hδ hs «S» H hS hSH
  have ht j := V s.band.width_pos.trans_le F hY.1 j le
  -- It suffices to take the discount slightly smaller.
  have : Continuous ν d P.C.cost <| «T» + Y.taps d
  suffices h : ConvexOn .. from continuousOn_univ.mp <| h.continuousOn isOpen_univ
  use convex_univ
  intro x _ y _ a t ha ht h
  have sum {ι s} {x y z : ι → Test K A} (h : Local i s Test.Mix a t F x i F y i <| z
      i) : Test.Mix a t (fee i s x i) fee i s y i <| fee i s z i
  classical
  induction s using Finset.induction_on
  tauto
  rename_i i s hi ih
  simpa [hi.sum_insert] using (h i <| by simp).add <| by simp_all
  obtain rfl : a = 1-t
  linarith
  simp only [smul_eq_mul]
  exact P.C_transfer.mix (by grind) <| Test.Mix.refl .. |>.add <| sum k k sum k k .run <| by grind
  apply ge_of_tendsto <| this.continuousWithinAt  (s := Set.Iio
      s.band.width).tendsto.sub_const _ |>.add_const _
  let mk c receipt hc «B» hB := hpnt.cooling_plan s.band hδ <| (Place.eventually_iff_fin.mp <|
      Not.eventually_one w Int.cast_ne_zero.mpr discr_ne_zero
      K).and hs |>.and <| show tail v cofinite v ∉ H by simp
  filter_upwards [s.neutralSubstitutionAuxiliary FinPlace.bealFrob «S» hpnt (μ v hv of_not_not
      (by tauto)),
    mem_nhdsWithin_of_mem_nhds s.band.width_pos.lt_mem_nhds] with d h hd'
  let mk z receipt «C» hC h := h
  let «C» := c * «C»
  have hC := hc.mul_pos hC
  let n (v : FinPlace K) := v.place.weight
  have weight : Q v Z n v := ν v v.place.weight_pos.le
  have hpos : OVal Function.neutralSubstitutionCharge n «S» H «C»
  unfold Function.neutralSubstitutionCharge
  linarith [«S».sum_nonneg (by tauto), H.sum_nonneg (by tauto)]
  apply le_of_forall_pos_le_add
  intro e he
  let ε := e / n.neutralSubstitutionCharge «S» H «C»
  have hε := he.div_pos hpos
  rw [← hpos.ne'.div_mul_cancel₀ e]
  -- Choose a covering family with period large enough for the gap estimate.
  let mk «R» hR := Signals.neutralSubstitutionGap Y s «S» hd'.le hk «P» «T» ht hε
  let receipt p hp receipt m hm ha := h G max «R» 1
  let f (p : «J» × «X» × Gal(K/ℚ) × (K →+* ℂ))  :=
    S i ‖p.2.2.2 <| p.2.2.1 • Y.y p.1 p.2.1 i‖
  let mk C₁ hC₁ := Set.finite_range f |>.bddAbove
  let C₂ := (3 + C₁^2) / 2
  let «M» := Y.cut.I.mass * |z.windowPricePsi + C₂|
  let receipt B₁ hB₁ hB₁' := (eventually_gt_atTop 0 |>.and <| (by
    simp  [nsmul_eq_mul, ← mul_div_assoc]
    exact tendsto_const_nhds.div_atTop tendsto_id : Tendsto (∑ _i : Fin m, ∑ _k : Fin 2, ∑ _j :
        «J», ∑ _σ : Gal(K/ℚ), «M» / ·) ..).eventually_le_const
        hε).exists
  let receipt a hlo hz := ha G max «B» B₁
  obtain ⟨r⟩ := hB m a.D ν i le_max_left .. R hlo i
  have ha i := le_max_right .. R hlo i
  have «fee» : κ * (Y.star a hd'.le hk).«fee» ≤ ε
  apply le_trans _ hB₁'
  simp only [Signals.star, map_sum, Test.fee_run, Cmd.fee, Finset.mul_sum]
  gcongr with i _ «k» _ j _ σ _
  rw [Band.width_scale, Band.lo_scale, Band.hi_scale, P mul_div_mul_left hk.ne', hz]
  have hmass := Y.cut.I.mass_pos.le
  have : (Y.auxWin a hd'.le i «k» j σ).rms ≤ C₂
  let χ := a.χ i «k»
  let τ := (a.D i).hi * d
  let := Fintype.ofFinite «X»
  apply div_le_div_of_nonneg_right _ zero_le_two
  refine le_trans F log_le_self J J
  positivity
  apply add_le_add <| by grind
  change exp M 2 τ * _ ≤ C₁^2
  iterate
    rw [Finset.mul_expect]
    apply Finset.univ_nonempty.expect_le
    intro _ _
  rename_i v _ b _
  rw [two_mul, exp_add, ← sq, ← mul_pow]
  apply pow_le_pow_left₀ <| by positivity
  have : (Y.auxWin a hd'.le i «k» j σ).x b / χ.clearRow.d =
      S i χ i * (σ • Y.y j b i : )
  rw [div_eq_iff, mul_comm, Finset.mul_sum]
  simp [χ,Signals.auxWin,Signals.rowWin,Cleared.eqn,mul_assoc]
  exact_mod_cast χ.clearRow.ne
  erw [← τ.exp_pos.le_inv_mul_iff₀, ← exp_neg, this, map_sum]
  refine norm_sum_le .. R le_trans J <| mul_le_mul_of_nonneg_left w hC₁ Set.mem_range_self (j, b,
      σ,
      v) <| by positivity
  rw [Finset.mul_sum]
  gcongr with l _
  simp
  gcongr
  simpa [neg_mul] using a.admits i «k» |>.small F .«mk» v l
  rfl
  have := (a.D i).width_pos
  unfold «M»
  rw [show (Y.auxWin ..).cut = Y.cut from rfl, ← mul_assoc, mul_left_comm κ, mul_div_cancel₀ _
      hk.ne', div_eq_mul_inv, mul_right_comm]
  gcongr
  grind
  apply le_trans G sub_le_self _ F one_div_nonneg.mpr (a.D i).hi_pos.le
  simp
  gcongr
  exact ha i
  let mk hpr hp1 := max_le_iff.mp hp
  have aux («T» : Test K A) : tail «V» atTop T.Covered «V»
  induction «T» using Test.induct2 with
  | zero | tap => simp
  | win «w» =>
    have : ∀ᶠ v : FinPlace K in cofinite, v.abv w.d = 1 :=
      Place.eventually_iff_fin.mp <| Not.eventually_one <| by exact_mod_cast w.ne
    filter_upwards [eventually_ge_atTop _] with «V» hV
    simp
    exact μ v hv of_not_not ν hn hv <| hV <| eventually_cofinite.mp this |>.mem_toFinset.mpr hn
  | add x y hx hy => simpa using hx.and hy
  let mk «V» receipt hV hSV hHV := (aux («T» + Y.star a hd'.le hk) |>.and <| eventually_ge_atTop
      «S» |>.and <|
      eventually_ge_atTop H).exists
  -- Product formula and local comparisons.
  classical
  have balance {c c0 cdisc «fee»}
        {«w» wf w0 : FinPlace K → ℝ} :
        C c0 c * F log p.val ≤ ε → ∑ v ∈ «V», n v * C c F «w» v ≤ cdisc - c + «fee» + ε →
        (Local v «S» «w» v ≤ wf v) → (Local v H «w» v ≤ w0 v) → (∀ v ∉ «S», v ∉ H → «w» v ≤ r.scale
            v * c0 + C 1 F r.scale v * c) → ∑ v ∈ «S», n v *
        C c0 F wf v + fee v  H n v * C c0 F w0 v ≤
      cdisc - c0 + «fee» + ε * n.neutralSubstitutionCharge «S» H «C»
  intro hgap hpf hS hH hout
  have hδ := V le_div_iff₀ F zero_lt_one.trans_le hp1 mpr hgap
  have := hδ.trans F hε.le.div_le_self hp1
  let g v := n v * C c F «w» v
  have inside A (f : FinPlace K → ℝ) (hf : Local v A «w» v ≤ f v) :
      fee v  A n v * C c0 F f v ≤ fee v  A g v + (fee v  A n v) * ε
  rw [Finset.sum_mul, ← Finset.sum_add_distrib]
  gcongr with v hv
  simpa  [g, ← mul_add] using mul_le_mul_of_nonneg_left (by grind) <| weight _
  let := «V» \ («S» ∪ H)
  have : -∑ v ∈ this, g v ≤ «C» * ε
  refine le_trans J <| (mul_le_mul_of_nonneg_right (r.cost this R hm.mul_le_mul_of_nonneg_right
      hc.le) (show Z cap ε F log p.val
      by positivity)).trans <| le_of_eq <| by unfold «C»; field_simp
  rw [← Finset.sum_neg_distrib, Finset.sum_mul]
  gcongr with v hv
  have := hout v (by grind) <| by grind
  rw [← mul_neg, mul_assoc]
  apply mul_le_mul_of_nonneg_left _ <| weight _
  linarith [hδ.mul_le_mul_of_nonneg_left (r.range v).1]
  rw [← Finset.sum_sdiff <| Finset.union_subset hSV hHV, Finset.sum_union hSH] at hpf
  unfold Function.neutralSubstitutionCharge
  linarith [inside «S» wf hS, inside H w0 hH]
  refine balance («w» := ν v P.W v κ |>.cost <| «T»
      + Y.star a hd'.le hk)
    W hR p hpr a J J J <| names v hv _ Signals.neutralSubstitutionCooled Y a hd'.le hk «P» «T» hv
        ht hT hδ F r.range v
    μ i hi mk (r.hits v i hi).1.1 r.hits v i hi |>.2
  all_goals
    first
    | intro v hv
      apply P.W_transfer v hk |>.cost_le
    | apply P.pf hk hV |>.trans
      rw [map_add Test.fee, mul_add, ← add_assoc]
      gcongr
      rw [map_add, hT.discount]
      simp only [Signals.star, map_sum, Test.discount_run, Cmd.discount]
      apply P.C_transfer.cost_le
    intro
    rw [Test.read_add, Test.read_add]
    refine le_rfl.sup_le_sup F Read.le_iff.mpr names «W» x hx J
    simp only [Signals.taps, Signals.flagTaps, sub_zero, Test.read_sum, World.sees_finset_sup,
        Test.read_tap, Tap.sees_read, hx.assigns, true_and, Finset.mem_univ, forall_const,
            Signals.star,
            Test.read_win, Win.sees_read, Signals.auxWin, Signals.rowWin] at hx ⊢
    intro i «k» j σ
  simp only [Band.hi_scale,← mul_div_assoc, mul_div_mul_left _ _
      hk.ne',
      mul_div_cancel_left₀ _ (Band.hi_pos _).ne']
  exact
    σ.of_taps F hx j F .inl rfl
  let D := a.D i
  let receipt a ha h := a.admits i «k» |>.fin v |>.flag hv
  rw [h]
  apply RealizesRow.of_linearCombination _ a _ (ν i D.scale .. |>.window_up
      ..) ν i ScaledModel.RealizesProfile.up_of_exact w σ.tapped_conj F hx j i _
  intro j ω
  have e (z : ℤ) : σ • T z F 𝓞 K = z
  apply RingOfIntegers.ext
  change σ z = _
  simp
  simp [e,Signals.neutralSubstitutionSignal]
  ring!
  intro i hai r hr
  rw [D.scale .. |>.up_of_mem _ _ hr]
  apply le_trans _ <| mul_le_mul_of_nonneg_right Res le_max_right
      <| D.scale .. |>.pos.le.trans hr.1
  have hlog := mul_le_mul_of_nonneg_left w V log_le_iff_le_exp F v.abv.pos hai mpr ha i hk.le
  simp  [Band.flagBox, Flag.flagRate] at hlog
  have := (s.flag v).w_nonneg.div_nonneg zero_le_two
  have mk h₁ h₂ := hr
  simp [Band.lo_scale,Band.hi_scale] at h₁ h₂
  split_ifs at hlog ⊢ <;> nlinarith

  exact
    σ.of_taps F hx j <| .inr <| a.admits .. |>.fin v |>.integral (Finset.disjoint_left.mp hSH
        · hv) ν hi (r.hits v i hi).1.2 hv
