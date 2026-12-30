-- Adapted from the FLTspeedrun source-token proof for Lean 4.38 and the Lines rules.
import OAI.NumberTheory.Beal.JetBounds.Aligned
-- Revised for ShortFLT9, adapted from OpenAI.
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 45000
noncomputable section
variable {K : Type}
section
open NumberField
variable {ι} {u : Ultrafilter ι} {L : u.Series} {p} [Field K] {I t X Y}
  [AddCommGroup.Each X] [Finite.Each X] [AddCommGroup.Each Y] [Finite.Each Y]
theorem _root_.Ultrafilter.Series.BProbe.exists_descend {P} (hp : P.Ceil t) f
    (hf : ∀ i, Function.Surjective <| f i) (d : ∀ i, X i →+ X i) :
    P.pull d = ⊥ →
      (∀ i, ∀ x, f i x = 0 → ∃ z, d i z = x) →
        ∃ Q : L.BProbe I Y, Q.pull f = P ∧ Q.Ceil t := by
  intros
  have hF := P.floor.tap_le_push hf
  have he :=
    P.floor.pull_push_of_kernel f hf <| by
      intro W x hx hz
      let := fun xc => Function.invFun (d xc)
      exact
        Ultrafilter.Series.BProbe.has_pull.mp
              (by simp_all [hx.tap_map] : W.Has.infer1 fun i w => this ..) |>.2 |>.congr
          (Filter.Eventually.of_forall fun i =>
            funext fun w => Function.invFun_eq <| (by simp_all))
  have := hF.cap_pull_of_surjective f _ hf
  simp at this
  let _ := P.bd
  use ⟨_, hF, (by grind)⟩, he.raw_injective, fun W y hy =>
    (Ultrafilter.Series.World.has_push hf).mpr
      ⟨_, (hy.post_tapSeq fun xc => Function.surjInv (hf xc)).mono hp,
        funext fun _ => funext fun _ => Function.surjInv_eq ..⟩
def _root_.NumberField.RingOfIntegers.mulBy (a : 𝓞 K) {n} : ι → n.ModO K →+ Nat.ModO K n :=
  .mulLeft (n.modO a)
variable [NumberField K] {b} {P : Nat.Primes.Prism p K} {T : L.Frame P b} {Y₁}
  [FiniteFamily Y₁] (g : ∀ i, Y₁ i → X i)
theorem _root_.Ultrafilter.Series.Frame.lit_mulBy (A : L.BProbe I T.X) a :
    (A.pull T.lit).pull a.mulBy = (T.C.star (P.of a) A).pull T.lit :=
  T.lit_star .. |>.symm
theorem _root_.Jets.down_mulBy {n} [NeZero t] [NeZero n] (hd : t ∣ n) (Q : L.BProbe I _)
    (a : 𝓞 K) : (Q.pull hd.jetsDown).pull a.mulBy = (Q.pull a.mulBy).pull hd.jetsDown := by
  simp [Ultrafilter.Series.BProbe.pull_pull]
  apply Ultrafilter.Series.BProbe.pull_congr
  simp [NumberField.RingOfIntegers.mulBy, Dvd.dvd.jetsDown]
theorem _root_.Ultrafilter.Series.BProbe.raise_cool (P : L.BProbe I X) :
    0 ≤ t → ((P.cool t).read g).raise t = (t.coneUp.readTap fun _ => id) ⊔ P.read g := by
  intro ht
  apply Ultrafilter.Series.Read.ext
  intro W y hy
  have := Ultrafilter.Series.World.assigns_atom.mp hy |>.1
  simp only [Ultrafilter.Series.BProbe.read]
  rw [Ultrafilter.Series.World.sees_sup, Ultrafilter.Series.World.sees_tap,
    Beal.etype.worldSees_read, ht.sees_raise, Beal.etype.worldSees_read,
    Ultrafilter.Series.World.assigns_atom, Ultrafilter.Series.World.shift_at, ht.raw_cool,
    Ultrafilter.Series.World.has_sup, Ultrafilter.Series.World.has_shift,
    Ultrafilter.Series.World.has_tap, Ultrafilter.Series.World.shift_at, zero_sub, neg_neg]
  rw [Ultrafilter.Series.World.shift_typed, Ultrafilter.Series.World.shift_typed]
  exact ⟨fun h => ⟨⟨hy, h.1.2⟩, hy, h.2.1⟩,
    fun h => ⟨⟨this, h.1.2⟩, h.2.2, this.map g, h.1.2.map g⟩⟩
end
open NumberField
section
variable {p κ₁ D B₁ t u H₁} {b : Nat.Primes.Budget p}
def _root_.Real.need κ (B : Band) H :=
  κ⁻¹ * B.hi * H
structure _root_.Nat.Primes.Budget.Chart (b : p.Budget) (κ : ℝ) (B : Band) (H : ℝ) where
  pos : 0 < κ
  short : B.hi ≤ p.val * B.lo
  height : 0 ≤ H
  room : κ.need B H ≤ b.energy
variable (C : b.Chart κ₁ B₁ H₁)
def _root_.Nat.Primes.Budget.Chart.rel (D : Band) :=
  D.scale _ <| inv_pos.mpr C.pos
theorem _root_.Nat.Primes.Budget.Chart.mem {r} : r ∈ C.rel D ↔ κ₁ * r ∈ D := by
  grind [Nat.Primes.Budget.Chart.rel, Band.mem_scale]
theorem _root_.Nat.Primes.Budget.Chart.rel_mono : Monotone C.rel := fun _ _ => fun h _ hr =>
  C.mem.mpr (h (C.mem.mp hr))
@[simp]
theorem _root_.Nat.Primes.Budget.Chart.len : (C.rel D).len = D.len :=
  Band.len_scale ..
def _root_.Nat.Primes.Budget.Chart.rect D t :=
  b.stripRect (C.rel D) t
variable (hd : D ≤ B₁) (ht : 0 ≤ t) (ht' : t ≤ H₁)
def _root_.Nat.Primes.Budget.Chart.flat : C.rect D t |>.Flat (C.rel D) t :=
  ht.rect_flat <|
    Trans.trans (mul_le_mul (Band.le_iff.mp (C.rel_mono hd)) ht' ht (C.rel B₁).hi_pos.le)
      C.room
theorem _root_.Nat.Primes.Budget.Chart.full : C.rect B₁ H₁ |>.Simple := by
  apply (C.flat le_rfl C.height le_rfl).onBand.simple
  simp [Nat.Primes.Budget.Chart.rel, mul_left_comm]
  exact C.short.mul_le_mul_of_nonneg_left (inv_pos.mpr C.pos)
theorem _root_.Nat.Primes.Budget.Chart.mono {D'} :
    D ≤ D' → 0 ≤ t → t ≤ u → C.rect D t ≤ C.rect D' u := fun h ht hle =>
  let .intro ho hc := ht.le_rect.mp le_refl.infer1
  (LE.le.le_rect (ht.trans hle)).mpr
    ⟨(by
        have := C.rel_mono h
        tauto), fun r hr => Trans.trans (hc r hr) hle⟩
theorem _root_.Nat.Primes.Budget.Chart.wants : 0 ≤ t → (C.rect D t).Wants κ₁ D t := fun ht =>
  let .intro ho hc := ht.le_rect.mp le_refl.infer1
  ⟨hc, fun _ _ hn => ho (hn.mt C.mem.mp)⟩
def _root_.Nat.Primes.Budget.Chart.area_cool {d} :
    0 ≤ d → ((C.rect D t).cool d).area = D.len * Max.max (t - d) 0 := by
  intro hd'
  have := C.flat hd ht ht'
  rw [← C.len]
  apply Nat.Primes.Budget.Strip.Flat.area
  use le_max_right ..
  intro r _
  rw [Nat.Primes.Budget.Strip.cool_apply.infer1 hd']
  by_cases hr : r ∈ C.rel D
  simp [this.of_mem hr, ((C.rel D).up_of_mem _ _) hr, max_comm]
  simp [this.onBand hr, ((C.rel D).up_of_notMem _ _) hr, hd']
end
variable [Field K] [NumberField K] {v : FinPlace K} {κ b}
section
variable {L : v.ScaledModel κ} {P : v.resPrime.Prism K} (T : L.series.Frame P b)
  {B H} (C : b.Chart κ B H) (c : Beal.Cut)
def _root_.Ultrafilter.Series.Frame.sweepJet (i : Slot K) t :=
  T.jet c.J (0, v.jetsEmb i.σ) 2 (C.rect i.band t)
def _root_.Ultrafilter.Series.Frame.sweepProbe i t :=
  T.sweepJet C c i t |>.pull T.lit
def _root_.Jets.Sweep.cooled (s : Finset <| _) d :=
  s.sup fun i => T.sweepJet C c i H |>.cool d
def _root_.Ultrafilter.Series.Frame.sweepPack [Profiles] (h : T.Ready)
    (hu : v.abv (discr K) = 1) : L.SweepPack c B H
    where
  N := v.resPrime.val ^ b.n
  jet i t := Ultrafilter.Series.Frame.sweepProbe .. |>.raw
  floor _ _ _ _ _ := Ultrafilter.Series.BProbe.floor.infer1
  ceil _ _ _ ht _ := (T.ceil_jet _ _ _ (C.wants ht |>.1)).pull ht _
  stable i _ a _ _ _ := (T.stable_jet _ _) _ _ |>.pull T.literal _
  supply {W} _ {t x} hx _ ht
    _ := by
    have : W.Typed c.I x ∧ W.At 0 x
    clear * - hx
    induction hx
    rename_i hx
    exact ⟨hx.typed, hx.floor⟩
    rename_i ih jh
    exact ⟨ih.1.add jh.1, ih.2.add jh.2⟩
    rename_i a ih
    constructor
    exact ih.1.map fun _ z => a * z
    exact ih.2.map fun _ z => a * z
    rename_i a _ _ _ _ _ _ hx hy
    use (hx.untwist.1.mono a.left_le).mul (hy.untwist.1.mono a.right_le)
    exact hx.untwist.2.mul hy.untwist.2
    exact this.1.supply_lit this.2 <| h.feeds Nat.zero_le.infer1 hx <| by simpa using C.wants ht
  defect i _ _ hi hd ht
    ht' := by
    have sc {t} ht ht' : (T.sweepProbe C c i t).cap = _
    rw [Ultrafilter.Series.Frame.sweepProbe, T.cap_lit C.full,
      Ultrafilter.Series.Frame.sweepJet, T.cap_two _ Nat.zero_le.infer1,
      C.flat hi ht ht' |>.area, C.len]
    exact Trans.trans ((T.jet_le _ _) _ _) (T.F_mono _ (C.mono hi ht ht'))
    rw [Ultrafilter.Series.BProbe.scale_defect.infer2.symm, Ultrafilter.Series.BProbe.scale_apply,
      LE.le.bProbeDefect_of_ge, sc (by linarith) ht', sc hd (by linarith)]
    ring
    exact LE.le.bProbePull_mono _ <| (T.jet_mono _ _) _ <| C.mono le_rfl hd ht
  joint {s} {d} y hy inB apart hd
    hd' := by
    dsimp
    erw [←
      map_finset_sup
        (.mk ⟨fun xc => Ultrafilter.Series.BProbe.read xc _, fun _ _ => Beal.etype.read_sup ..⟩
            (Ultrafilter.Series.BProbe.read_bot _) :
          SupBotHom ..)
        (g := fun i => T.sweepProbe C c i H) s,
      ← (Ultrafilter.Series.BProbe.raise_cool _ _) hd, hd.cost_raise _,
      (by
        simp [Ultrafilter.Series.Frame.sweepProbe, Jets.Sweep.cooled,
          Ultrafilter.Series.BProbe.cool_finset_sup, Ultrafilter.Series.BProbe.cool_pull,
          Ultrafilter.Series.BProbe.pull_finset_sup] :
        (s.sup fun i => Ultrafilter.Series.Frame.sweepProbe ..).cool d =
          (Jets.Sweep.cooled T C c s d).pull T.lit),
      T.cost_tile Nat.zero_le.infer1 b.big y hy C.full,
      (by
        rw [Jets.Sweep.cooled,
          T.additive_slots (v.discr_norm.trans hu) Nat.zero_le.infer1 (by decide) le_rfl _ _,
          Finset.sum_mul, Finset.mul_sum]
        apply rfl.sum_congr
        intro i hi
        rw [Ultrafilter.Series.Frame.sweepJet, ((T.jet_cool _ _) _ _) hd,
          T.cap_two _ Nat.zero_le.infer1, C.area_cool (inB i hi) C.height le_rfl hd,
          max_eq_left <| sub_nonneg.mpr hd']
        exact fun _ _ => Ultrafilter.Series.BProbe.cool_le.infer2
        intro i hi j hj h eq
        exact
          C.flat (inB i hi) C.height le_rfl |>.onBand.disjoint
            (C.flat (inB j hj) C.height le_rfl).onBand
            (Set.disjoint_left.mpr fun _ h₁ => fun h₂ =>
              Set.disjoint_left.mp ((apart hi hj h) (v.emb_inj eq)) (C.mem.mp h₁) <|
                C.mem.mp h₂) :
        (Jets.Sweep.cooled ..).cap = 2 * (_ * (H - d))),
      add_comm, Ultrafilter.Series.BProbe.scale_apply]
    grind
    exact
      Finset.sup_le fun i hi =>
        Trans.trans (Ultrafilter.Series.BProbe.cool_le _ _)
          (Trans.trans ((T.jet_le_block _ _) _ _)
            (T.block_mono _ _ _ (C.mono (inB i hi) C.height le_rfl)))
end
variable {L : v.ScaledModel κ} {W} {P : v.resPrime.Prism K} {T : L.series.Frame P b}
  {x y}
structure _root_.Ultrafilter.Series.Frame.Taper (T : L.series.Frame P b) (a : Angle) D H
    N where
  ready : T.Ready
  C : b.Chart κ D H
  low : b.energy ≤ Real.log v.resPrime.val
  dvd : v.resPrime.val ^ b.n ∣ N
  good : v.abv (discr K) = 1
variable {a D H N} (S : T.Taper a D H N) (τ) {t u}
abbrev _root_.Real.taperFits (H : ℝ) t u :=
  0 ≤ u ∧ u ≤ t ∧ t ≤ H
def _root_.Ultrafilter.Series.Frame.Taper.layer j t :=
  T.jet a.mid ((0, v.jetsEmb τ)) j (S.C.rect D t)
def _root_.Ultrafilter.Series.Frame.Taper.mixed t u :=
  S.layer τ 1 t ⊔ S.layer τ 2 u
theorem _root_.Ultrafilter.Series.Frame.Taper.stable t u : S.mixed τ t u |>.Stable :=
  fun c =>
  Trans.trans (Ultrafilter.Series.BProbe.pull_sup ..)
    (sup_le_sup (((T.stable_jet _ _) _ _) c) (((T.stable_jet _ _) _ _) c))
theorem _root_.Ultrafilter.Series.Frame.Taper.mixed_le :
    H.taperFits t u → S.mixed τ t u ≤ S.layer τ 2 H := fun fit =>
  sup_le
    (Trans.trans ((T.one_le_two _) _ _)
      (T.jet_mono _ _ _ (S.C.mono le_rfl (by grind) fit.2.2)))
    (T.jet_mono _ _ _ (S.C.mono le_rfl fit.1 (by grind)))
theorem _root_.Ultrafilter.Series.Frame.Taper.unit c (hc : v.abv (τ⁻¹ c) = 1) t u :
    T.C.star (P.of c) (S.mixed τ t u) = S.mixed τ t u := by
  have : ‖P.ev (0, _) (P.of c)‖ = 1
  simpa [P.ev_of] using Trans.trans (FinPlace.emb_norm ..) hc
  have aux j hj g : T.C.star _ (T.jet a.mid _ j g) = _
  apply LE.le.eq_of_cap_le (((T.stable_jet _) _ _) _ _)
  apply
    le_trans.infer1 <|
      T.le_cap_star_jet.infer1 Nat.zero_le.infer1 hj (norm_ne_zero_iff.mp (by positivity)) g
  simp [T.cap_jet (s := (0, v.jetsEmb τ)) _ Nat.zero_le.infer1 hj, Nat.Primes.Prism.w, this]
  grind [Ultrafilter.Series.Frame.Taper.mixed, Ultrafilter.Series.Frame.Taper.layer,
    Ultrafilter.Coeff.star_sup]
variable [NeZero N]
def _root_.Ultrafilter.Series.Frame.Taper.probe t u :=
  S.mixed τ t u |>.pull T.lit |>.pull <| Dvd.dvd.jetsDown S.dvd
variable [Profiles]
theorem _root_.Ultrafilter.Series.Frame.Taper.supply {l r} c
    (hx : L.RealizesProfile W a.left.cutFull ((a.leaf D).up 0 l) <| τ⁻¹ • x)
    (hy : L.RealizesProfile W a.right.cutFull ((a.leaf D).up 0 r) <| τ⁻¹ • y)
    (fit : H.taperFits t u) (hl : 0 ≤ l) (hr : 0 ≤ r)
    (gate :
      t ≤ (1 - a.η) / 2 * (l + r) ∧ u ≤ (1 - a.η) / 2 * Min.min l r ∨
        (v.resPrime.val : 𝓞 K) ∣ c ∧ u ≤ (1 - a.η) / 2 * (l + r)) :
    W.SuppliesAtCut a.cut (S.probe τ t u) fun i w => N.modO ((c • (x * y)) i w) := by
  have ht :=
    ((hx.untwist.1.mono a.left_le).mul (hy.untwist.1.mono a.right_le)).map fun _ z => c * z
  have := hx.untwist.2.mul hy.untwist.2 |>.map fun _ z => c * z
  refine
    Ultrafilter.Series.World.supplies_pull.mpr
      (⟨Ultrafilter.Series.World.supplies_bot.mpr
          (Ultrafilter.Series.World.has_tap.mpr ⟨ht.map _, this.map.infer1⟩),
        ?_⟩)
  simp
  refine Ultrafilter.Series.World.Known.supply_lit ht this ?_
  have hw s hs : (S.C.rect D s).Wants (v.jetsFreq κ 0) D s
  rw [Jets.freq_zero]
  exact S.C.wants hs
  have one s hs ht : W.SuppliesAtCut a.cut (S.layer τ 1 s) (T.push W (x * y))
  simp
  have := b.shifts.zero_le
  apply T.gate_one this _ (S.ready.leaf this hx) <| S.ready.leaf this hy
  exact (hw s hs).gate ht (hl.lit_leaf _) (hr.lit_leaf _)
  rcases gate with gate | gate
  apply NumberField.RingOfIntegers.supply_smul (c := a.cut) (S.stable τ t u)
  exact
    Ultrafilter.Series.World.supplies_sup.mpr
      ⟨one t (by grind) gate.1,
        S.ready.mul_two Nat.zero_le.infer1 hx hy hl hr (hw u fit.1) gate.2⟩
  have :
    W.SuppliesAtCut a.cut ((T.C.star (P.of c)) (S.mixed τ t u)) (T.push W (x * y))
  apply one u fit.1 gate.2 |>.mono
  exact
    (T.C.star_anti (S.stable τ t u) (by simpa using gate.1.map_dvd P.of)).trans
      (by
        rw [T.C.star_congr <|
            T.C.kill_down (Trans.trans (S.mixed_le τ fit) ((T.jet_le _ _) _ _)) <|
              T.kill_p_sub_xi _ <| by
                rw [Jets.threshold_zero]
                exact fun _ hr => S.C.rect .. |>.low hr |>.trans S.low]
        apply (T.C.star_anti ((S.stable τ) _ _) (P.eta_dvd_xi (0, _))).trans
        rw [Ultrafilter.Series.Frame.Taper.mixed, Ultrafilter.Series.Frame.Taper.layer,
          Ultrafilter.Coeff.star_sup, T.kill_one _ Nat.zero_le.infer1, bot_sup_eq]
        exact le_of_eq (T.cancel ..))
  erw [Ultrafilter.Series.Frame.push_smul]
  exact
    this.image.congr ((T.compatible c).mono fun i hi => funext fun w => congrArg (· * _) hi)
def _root_.Ultrafilter.Series.Frame.Taper.pack : L.TaperPack a D H N
    where
  jet τ t u := S.probe .. |>.raw
  floor _ _ _ _ _ _ := Ultrafilter.Series.BProbe.floor.infer1
  ceil τ _ _ hu h
    _ :=
    (((T.ceil_jet _ _ _ (S.C.wants (by linarith) |>.1) |>.sup
                (T.ceil_jet _ _ _ fun r hr => Trans.trans ((S.C.wants hu).1 r hr) h)).pull
            (hu.trans h))
          _).pull
      (by linarith) _
  stable τ t u c _ _ _ := S.stable τ t u |>.pull T.literal |>.pull _ _
  unit τ t u c hc _ _
    _ := by
    refine congrArg Ultrafilter.Series.BProbe.raw <| show (S.probe ..).pull c.mulBy = _ from ?_
    simp_all [Ultrafilter.Series.Frame.Taper.probe, Jets.down_mulBy,
      Ultrafilter.Series.Frame.lit_mulBy, S.unit]
  supply τ _ _ _ _ c _ _ hx hy hu h ht hl hr gate := S.supply τ c hx hy ⟨hu, h, ht⟩ hl hr gate
  joint hne t u _ fit
    hd := by
    rw [← hne.raw_finset_sup, Cone.Sector.Probe.defect, ← Ultrafilter.Series.BProbe.shift_cool,
      Cone.Sector.Probe.len_shift, add_sub_cancel_right, ← Ultrafilter.Series.BProbe.scale_cap,
      Ultrafilter.Series.BProbe.scale_apply, Angle.mass_mid, mul_assoc]
    congr
    unfold Ultrafilter.Series.Frame.Taper.probe
    rw [Ultrafilter.Series.BProbe.pull_finset_sup.infer3.symm,
      Ultrafilter.Series.BProbe.pull_finset_sup.infer3.symm, Ultrafilter.Series.BProbe.cool_pull,
      Ultrafilter.Series.BProbe.cap_pull,
      Ultrafilter.Series.BProbe.cool_pull,
      Ultrafilter.Series.BProbe.cool_finset_sup,
      T.cap_lit S.C.full,
      T.additive_slots (v.discr_norm.trans S.good) Nat.zero_le.infer1 (by decide) le_rfl _ _,
      Finset.mul_sum]
    exact
      rfl.sum_congr fun τ h => by
        let := fit τ h
        rw [Ultrafilter.Series.Frame.Taper.mixed, Ultrafilter.Series.BProbe.cool_sup,
          Ultrafilter.Series.Frame.Taper.layer, Ultrafilter.Series.Frame.Taper.layer,
          ((T.jet_cool _ _) _ _) hd, ((T.jet_cool _ _) _ _) hd,
          T.cap_mixed _ Nat.zero_le.infer1, S.C.area_cool le_rfl (by linarith) this.2.2 hd,
          S.C.area_cool le_rfl this.1 (by linarith) hd, mul_add]
        intro r
        exact le_rfl.max_le_max ((sub_le_sub_right ((S.C.mono le_rfl this.1 this.2.1) r)) _)
    exact fun τ h =>
      Trans.trans Ultrafilter.Series.BProbe.cool_le.infer2 (S.mixed_le τ (fit τ h))
    exact fun _ _ => fun _ _ => fun h eq => False.elim (h (v.emb_inj eq))
    exact
      Finset.sup_le fun τ h =>
        Trans.trans (Ultrafilter.Series.BProbe.cool_le _ _)
          (Trans.trans (S.mixed_le τ (fit τ h)) ((T.jet_le _ _) _ _))
    exact Filter.Eventually.of_forall fun _ => S.dvd.surj_reduce
    assumption
