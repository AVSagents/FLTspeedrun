module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Beal.Calibration.SweepProtocol
import OAI.NumberTheory.Beal.Packet.Full

public noncomputable section
open NumberField Real Module Matrix
open scoped BigOperators
namespace OAI.NumberTheory.Beal.Calibration
open Cone ProbeCalculus
variable {K : Type} [Field K] [NumberField K] {q : ℕ} {A J : Type}
namespace SweepData
variable [Fintype A] [DecidableEq A] [Fintype J] {ι : Type} {u : Ultrafilter ι} {L : Series u}
variable {W : World L} {s : SweepData K q A J} (n : Noise K) (t : s.Tags L)


namespace Tags
private def initial : s.OnBoth n L :=
  s.noisy n L ⊔ (t.markers ⊔ s.basal L).prod (s.noiseTap n L s.base)

/-- Read tags on `C`-rows of noise, for some array of depths. -/
private def encoded (d : A → J → ℝ) : s.OnNoise n L :=
  Finset.univ.sup fun i => Finset.univ.sup fun a => (s.labels a).sup fun j =>
    (t.probe j (d a j)).read fun _ z =>
      modO t.N (((s.reb j).C *ᵥ n.vec i z) a)

/-- On individual noise letters, base taps and full tags. -/
private def winnings (H : ℝ) : s.OnNoise n L := Read.pi fun p => s.atomTap .. ⊔ t.single n H p.2

variable {n t} {g : Rate} {c e H : ℝ}
variable {y : W.Val (fun _ => s.Assign n)} {z : W.Val (fun _ => Fin q × A → n.α)}
open ProbeCalculus.World
private theorem sees_encoded (d : A → J → ℝ) (hz : W.Assigns (fun _ => s.noise n) z) :
    W.Sees (t.encoded n d) z ↔ ∀ i a, ∀ j ∈ s.labels a,
      W.HasResidue (t.probe j (d a j)) (fun k w => ((s.reb j).C *ᵥ n.vec i (z k w)) a) := by
  have ht (f : (Fin q × A → n.α) → ModO K t.N) :
      ∀ᶠ _k : ι in u, (s.noise n).Typed s.P.angle.mid f := .of_forall fun _ => s.noise_typed ..
  simp only [encoded, sees_finset_sup, hz, true_and, Finset.mem_univ,
    forall_true_left, sees_read (ht _), HasResidue]

omit [NumberField K] [DecidableEq A] in
private theorem hasTapMod_mulVec {cut d}
    M (v : W.Val fun _ => A → 𝓞 K) (a : A)
    (hv : ∀ b, M a b ≠ 0 → W.HasTapMod cut d 0 fun k w => v k w b) :
    W.HasTapMod cut d 0 fun k w => (M *ᵥ v k w) a := by
  refine hasTapMod_pointwise_sum (x := fun b k w => M a b * v k w b) fun b _ => ?_
  by_cases h : M a b = 0
  · simp only [h, zero_mul]
    exact hasTapMod_zero
  · exact (hv b h).mul_left _


private theorem level_mem (hs : s.Valid g) (hH : g.r 12000 ≤ H)
    a j (ha : j ∈ s.labels a) : s.level a j ∈ Set.Icc s.base H :=
  ⟨le_max_left .., (hs.level_le a j ha).trans hH⟩

/-- Initial reading supplies tags on noise through the levels,
by subtraction of the pure versions. -/
private theorem overlap (hs : s.Valid g) (ht : t.Valid n H)
    (hb : s.NoiseBound n L c e) (hH : g.r 12000 ≤ H) :
    (t.encoded n s.level).right (fun _ => s.P.env) ≤ t.initial n := by
  refine Read.le_iff.mpr fun W y hy => ?_
  refine sees_right.mpr ⟨hy.assigns, ?_⟩
  rw [initial, sees_sup, sees_prod, sees_sup] at hy
  have hz := hy.2.2.assigns
  refine (sees_encoded s.level hz).mpr fun i a j ha => ?_
  have hd := level_mem hs hH a j ha
  have hp := (show W.HasTapMod s.P.angle.cut (s.level a j) 0
    (fun k w => ((s.reb j).C *ᵥ s.mix n i (y k w)) a) from by
    simp [← (hs.rebate j).factor, ← mulVec_mulVec]
    refine hasTapMod_mulVec _ (fun k w => s.B *ᵥ s.mix n i (y k w)) a fun b h => ?_
    exact (hb.taps hy.1 i b).mono (hs.level_le_depth a b j ha h)).hasResidue_exact (ht.ceil j hd)
  simp [mix, mulVec_add, Pi.add_apply] at hp
  have hw :=
    hz.typed (.of_forall fun _ => s.noise_typed n (fun z => ((s.reb j).C *ᵥ n.vec i z) a))
  refine (hasResidue_focus s.P.angle.mid_le hw).mp ?_
  rw [← add_sub_cancel_left _
    (fun k w => ((s.reb j).C *ᵥ n.vec i (y k w).2) a)]
  exact hp.sub (by
    apply hasResidue_mulVec ((ht.stable j hd).focus s.P.angle.mid_le) ..
    intro b h
    exact ht.supply hy.2.1.1 (s.mem_labels.mpr <| (hs.rebate j).active_C a
        (s.mem_labels.mp ha) b h) hd i)

/-- Full-level encoding lets us decode all the individual tags. -/
private theorem decode (hs : s.Valid g) (ht : t.Valid n H) (hH : g.r 12000 ≤ H) :
    t.winnings n H ≤ s.noiseTap n L s.base ⊔ t.encoded n (fun _ _ => H) := by
  refine Read.le_iff.mpr fun W z hz => ?_
  have ha := hz.assigns
  rw [sees_sup, noiseTap, sees_tap, sees_encoded _ ha] at hz
  rw [winnings, sees_pi]
  rintro ⟨i, a⟩
  have hia := assigns_pi.mp ha (i, a)
  refine sees_sup.mpr ⟨sees_tap.mpr ⟨hia, hz.1.2.map (fun _ z => z _)⟩,
    sees_finset_sup.mpr ⟨hia, fun j hj => ?_⟩⟩
  refine (sees_read (.of_forall fun _ => Env.typed_atom)).mpr ⟨hia, ?_⟩
  have h := hasResidue_mulVec (ht.stable j (⟨hs.base.2.trans hH, le_rfl⟩)) (s.reb j).D
    _ a fun b hb =>
      hz.2 i b j (s.mem_labels.mpr ((hs.rebate j).active_D a (s.mem_labels.mp hj) b hb))
  simp only [mulVec_mulVec, (hs.rebate j).inv, one_mulVec] at h
  exact h

/-- Given the noise through all relevant depths, we needn't distinguish
pure and noisy taps. -/
private theorem recover (hs : s.Valid g) (hb : s.NoiseBound n L c e) (hH : g.r 12000 ≤ H) :
    (t.markers ⊔ s.raw L).left _ ≤
      t.initial n ⊔ (s.noiseTap n L H).right _ := by
  refine Read.le_iff.mpr fun W y hy => sees_left.mpr ⟨hy.assigns, ?_⟩
  rw [initial, sees_sup, sees_sup, sees_prod, sees_sup, sees_right] at hy
  have hx := hy.1.2.1.1.assigns
  refine sees_sup.mpr ⟨hy.1.2.1.1, sees_finset_sup.mpr ⟨hx, fun a _ =>
    sees_finset_sup.mpr ⟨hx, fun i _ => sees_tapMod_of (s.P.typed _) hx ?_⟩⟩⟩
  have hp := (hb.taps hy.1.1 i a).mono <| le_max_right ..
  simp [mix, mulVec_add, Pi.add_apply] at hp
  let f z := (s.B *ᵥ n.vec i z) a
  obtain ⟨hz, hz'⟩ := sees_tap.mp hy.2.2
  exact add_sub_cancel_right _ (fun k w => f _) ▸ hp.sub <| hasTapMod_of_at
    (hz.typed <| .of_forall fun _ => (s.noise_typed ..).mono s.P.angle.mid_le)
    (hz.zero.map _) (hz'.map _) fun _ _ => by simpa using (hs.depth a).trans hH

private def padded (n : Noise K) (t : s.Tags L) (H : ℝ) : s.OnBoth n L :=
  t.initial n ⊔ (t.encoded n (fun _ _ => H)).right (fun _ => s.P.env)


private theorem padding_ub (hs : s.Valid g) (ht : t.Valid n H) (hH : g.r 12000 ≤ H) :
    (t.encoded n (fun _ _ => H)).UB (t.encoded n s.level) (Asymptotic.const u (s.padding H)) := by
  rw [(by
    simp [← Finset.mul_sum, padding, mul_assoc] : s.padding H =
      ∑ _i : Fin q, ∑ a, ∑ j ∈ s.labels a,
        s.P.angle.ω * (2 * (s.band j).len * (H - s.level a j))), map_sum]
  refine Read.ub_finset_sup fun i _ => ?_
  rw [map_sum]
  refine Read.ub_finset_sup fun a _ => ?_
  rw [map_sum]
  refine Read.ub_finset_sup fun j ha => ?_
  exact (Probe.read_ub (.of_forall fun _ => s.noise_typed ..) _ _).weaken
    (ht.defect j (level_mem hs hH a j ha))


private theorem initial_upper (hs : s.Valid g) (ht : t.Valid n H) (hb : s.NoiseBound n L c e) :
    (t.initial n).cost ≤
      (Asymptotic.const u (s.leafCost + s.markerCost) + (s.noiseTap n L s.base).cost)
      + Asymptotic.const u (s.entropy c e) := by
  have hbase : s.jointBasal n L ≤ (t.markers ⊔ s.basal L).prod (s.noiseTap n L s.base) := by
    rw [jointBasal, ← Read.prod_tap_id]
    exact sup_le_sup (Read.comap_mono (.of_forall fun _ => Env.local_fst) le_sup_right) le_rfl
  refine (hb.bound _).trans (add_le_add ?_ le_rfl)
  rw [sup_eq_right.mpr hbase, Read.prod_cost]
  exact add_le_add ((ht.markers _).trans (by rw
      [sup_idem, map_add, basal, Packet.cost_tap_id _ _ hs.base_nonneg, leafCost])) le_rfl

/-- Dither inequality: the price of markers plus **pure** taps is bounded
using the noisy estimate, less rebates (winnings net of padding). -/
theorem dither (hs : s.Valid g) (ht : t.Valid n H)
    (hb : s.NoiseBound n L c e) (hH : g.r 12000 ≤ H) :
    (t.markers ⊔ s.raw L).cost + Asymptotic.const u (s.reward H) ≤
      Asymptotic.const u (s.leafCost + s.markerCost + s.entropy c e + s.padding H) := by
  have h := (show (t.markers ⊔ s.raw L).cost + (t.winnings n H).cost ≤ (t.padded n H).cost from by
    refine Read.cost_decouple ?_ (s.noiseTap n L H)
      ((recover hs hb hH).trans (sup_le_sup le_sup_left le_rfl))
    refine Read.le_iff.mpr fun W y hy => sees_right.mpr ⟨hy.assigns, ?_⟩
    rw [padded, initial, sees_sup, sees_sup, sees_prod, sees_right] at hy
    exact (sees_sup.mpr ⟨hy.1.2.2, hy.2.2⟩).mono (decode hs ht hH)).trans <|
    (show (t.padded n H).cost ≤ (t.initial n).cost + Asymptotic.const u (s.padding H) from by
      refine (((padding_ub hs ht hH).comap (.of_forall fun _ => Env.local_snd)).sup_left
        (t.initial n)).cost.trans ?_
      exact add_le_add (Read.cost_mono (sup_le le_rfl (overlap hs ht hb hH))) le_rfl).trans
          (add_le_add (initial_upper hs ht hb) le_rfl)
  rw [(show (t.winnings n H).cost =
    (s.noiseTap n L s.base).cost + Asymptotic.const u (s.reward H) from by
    rw [winnings, Read.pi_cost, noiseTap, noise, Read.cost_tap_id_pi]
    simp only [ht.joint]
    rw [Finset.sum_add_distrib, atomTap, add_right_inj, ← map_sum, Fintype.sum_prod_type]
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
      ← Finset.mul_sum, ← mul_assoc, reward])] at h
  grind
end Tags
end SweepData
end OAI.NumberTheory.Beal.Calibration
