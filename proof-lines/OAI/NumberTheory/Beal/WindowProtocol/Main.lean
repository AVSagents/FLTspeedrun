module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Beal.WindowProtocol.Fee
public import OAI.NumberTheory.Beal.Gauss.LocalModel
public import OAI.NumberTheory.Beal.Bose.Gauss
public import OAI.NumberTheory.Beal.Sensor.Main
public import OAI.NumberTheory.Beal.Degree.Rear
import OAI.NumberTheory.Beal.WindowProtocol.Transmit
noncomputable section
namespace OAI.NumberTheory.Beal.Gauss.Zoom
open Cone WindowPrice OAI.NumberTheory.Transcendence.Arith Asymptotic Filter Topology
open scoped BigOperators
variable {K : Type} [Field K] [NumberField K] {F : Type} [Field F]
variable [CharZero F] [IsAlgClosed F] {e : K →+* F} {S : System e} (Z : Zoom S)
variable {X : Type} [Finite X] [Nonempty X] {A : Env X} {J D : Type}
variable [Fintype J] [Fintype D] {N : ℕ} (P : Mux K A J D N)
variable {v : FinPlace K} {κ h : ℝ} [Costs] [Bose] [Profiles]


section
variable (e : K →+* F) (L : ScaledModel v κ) (a : Arena F L.B)
private lemma net (he : a.emb.comp e = L.emb) (ha : ∀ k, a.Generic (L.lab k).toPriceAt)
    (b : L.I → ℝ) (hb : ∃ g > 0, ∀ k, L.b k = g * b k) (hh : 0 < h) (δ : D → ℝ) :
    Tracks (fun T => P.bid h δ 0 true e L a b T - P.bid h δ 0 false e L a b T)
      (P.cost L δ) := fun ε hε => by
        filter_upwards [P.near_bid e v κ hh δ 0 (half_pos hε)] with T ht
        simpa only [sub_sub_sub_cancel_right, ↓reduceIte, Bool.false_eq_true, sub_zero]
          using (ht true L b hb a he ha).diff (ht false L b hb a he ha)

public lemma covary (he : a.emb.comp e = L.emb) (ha : ∀ k, a.Generic (L.lab k).toPriceAt)
    (δ : D → ℝ) {g : ℝ} (hg : 0 < g) :
    P.cost (L.scale g hg) δ = g⁻¹ * (P.scale g g⁻¹ (inv_pos.mpr hg)).cost L δ := by
  refine (net P e (L.scale g hg) (a.scale g) he (fun k => (ha k).scale hg)
    L.b ⟨g, hg, fun _ => rfl⟩ one_pos δ).eq
    ((net (P.scale g g⁻¹ (inv_pos.mpr hg)) e L a he ha
      L.b ⟨1, one_pos, fun _ => (one_mul _).symm⟩ (mul_pos hg one_pos) δ).smul
        (inv_pos.mpr hg)) fun T => ?_
  rw [Mux.bid_scale, Mux.bid_scale, smul_sub]
  rfl
end

variable (hs : S.Valid)
include hs
private lemma ice_net v (hh : 0 < h) δ :
    Tracks (fun T => P.frozen h δ 0 true Z T - P.frozen h δ 0 false Z T)
      <| P.cost (Z.coldLab v) δ := by
  rw [P.frozen_eq _ _ _ _ _ hs v, P.frozen_eq _ _ _ _ _ hs v]
  exact net P e (Z.coldLab v) S.arena rfl (fun k => S.generic_lab _)
    _ ⟨1, one_pos, fun _ => one_mul _ |>.symm⟩ hh δ

public lemma homogeneous (v : FinPlace K) {g : ℝ} (hg : 0 < g) :
    (P.scale g 1 one_pos).cost (Z.coldLab v) 0 = g * P.cost (Z.coldLab v) 0 := by
  refine (Z.ice_net _ hs v (mul_pos hg one_pos) 0).eq
      ((ice_net Z P hs v one_pos 0).smul hg) fun T => ?_
  rw [smul_sub, ← P.frozen_scale _ _ _ _ _ hs hg, ← P.frozen_scale _ _ _ _ _ hs hg,
    smul_zero, smul_zero]

/-- Baseline in a particular cold laboratory. -/
private def bench : FinPlace K → ℝ → Asymptotic Z.U :=
  fun v T => P.baseline 1 T (Z.coldLab v) (Z.b ·)
private lemma ice v δ β :
    Tracks (fun T => P.frozen 1 δ β true Z T - bench Z P v T)
      <| P.cost (Z.coldLab v) δ - P.correction v 0 β := fun ε hε => P.frozen_eq _ _ _ _ _ hs v ▸
          (P.near_bid e v 0 one_pos δ β hε).mono fun T ht => ht true (Z.coldLab v) _
        ⟨1, one_pos, fun _ => one_mul _ |>.symm⟩ S.arena rfl fun k => S.generic_lab _

private lemma ice₀ v δ :
    Tracks (fun T => P.frozen 1 δ 0 true Z T - bench Z P v T)
      <| P.cost (Z.coldLab v) δ := by simpa [Mux.correction] using ice Z P hs v δ 0

variable [UnivBose]
private lemma melt v₀ v hk δ {ε} (hε : 0 < ε) :
    ∀ᶠ T in atTop, ∀ z : Z.Z v κ,
      Near (P.warm 1 δ 0 true Z z T - bench Z P v₀ T)
        (P.cost (Z.thermalLab hk z) δ - P.dues κ v) ε := by
  filter_upwards [P.near_bid e v κ one_pos δ 0 hε] with T ht z
  have hb : bench .. = P.baseline 1 T (Z.thermalLab ..) _ :=
    congrArg (Asymptotic.mk Z.U) <| funext fun k =>
      congrArg (fun μ => P.baseCost 1 T _ 0 fun I => μ I <| Z.b k)
        <| UnivBose.μ_eq hs (Z.t_pos k) (div_pos hk (Z.b_pos_real k))
          (Z.cold v₀ k) (Z.pr z k) ((Z.coldLab v₀).lab k) ((Z.thermalLab hk z).lab k) rfl rfl
  have hc : P.correction v κ 0 = P.dues κ v := by simp [Mux.correction, Mux.dues, Win.slope]
  rw [← hc, hb]
  exact ht true (Z.thermalLab hk z) (fun k => Z.b k)
    ⟨1, one_pos, fun _ => (one_mul _).symm⟩ S.arena rfl (fun k => S.generic_lab (Z.pr z k))

public lemma dominance v₀ (hd : ∀ i, (P.win i).d = 1)
    hk (z : Z.Z v κ) δ :
    P.cost (Z.thermalLab hk z) δ ≤ P.cost (Z.coldLab v₀) δ := by
  have ht : Tracks .. :=
    fun _ hε => melt Z P hs v₀ v hk δ hε |>.mono fun _ h => h z
  rw [show P.dues .. = 0 by simp [Mux.dues, hd], sub_zero] at ht
  exact ht.le (ice₀ Z P hs v₀ δ) fun T => sub_le_sub (by
    exact monotone_mk fun j => (hs.dominated _ _ (div_pos hk (Nat.cast_pos.mpr
        (Z.b_pos j))) _)) le_rfl

variable [Degree.PenaltyTheory]
public theorem sheet v₀ {V} (hc : P.Covered V) hk :
    ∑ v ∈ V, v.place.weight *
        (P.cost (Z.coldLab v₀) 0 - Z.mean v κ fun z => P.cost (Z.thermalLab hk z) 0) ≤
      P.cost (Z.coldLab v₀) (P.discount κ) - P.cost (Z.coldLab v₀) 0 + κ * P.fee := by
  refine P.payable hc hk fun α => ?_
  let C := P.cost (Z.coldLab v₀) 0
  let g (v) (z : Z.Z v κ) := C - P.cost (Z.thermalLab hk z) 0 + P.dues κ v
  let H (σ) := P.cost (Z.coldLab v₀) (P.discount κ) - C - P.offset κ α σ
  have hl : Continuous (fun ε : ℝ => ∑ v ∈ V, v.place.weight * (Z.mean v κ (g v) - ε)) := by
    fun_prop
  have hr : Continuous (fun ε : ℝ =>
      (𝔼 σ, H σ) + ε + κ * ∑ i, P.weight i * PowerPrice.rate α) := by fun_prop
  have hl' := (hl.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Set.Ioi 0))
  have hr' := (hr.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Set.Ioi 0))
  simp only [g, C, Mean.add, Mean.sub, Mean.const, sub_zero] at hl'
  simp only [H, C, add_zero] at hr'
  apply le_of_tendsto_of_tendsto hl' hr'
  filter_upwards [self_mem_nhdsWithin] with ε hε
  have hx := half_pos (show 0 < ε from hε)
  obtain ⟨T, hp, h₀, hv, hσ⟩ := ((P.eventually_payable Z v₀ hs).and
    ((ice₀ Z P hs v₀ 0 _ hx).and
      ((V.eventually_all.mpr (fun v _ => melt Z P hs v₀ v hk 0 hx)).and
      (eventually_all.mpr (fun σ => ice Z P hs v₀ (P.discount κ) (P.beta κ α σ) _ hx))))).exists
  let (b : ℝ) : Fintype (P.Assign b) := Fintype.ofFinite _
  have h := PowerPrice.pf Z _ _ hs P.weight_pos hp
    (P.tends_log_card.comp tendsto_natCast_atTop_atTop)
    (fun _ => P.rms_rig e 1 T) V hk α (fun v z => g v z - ε)
    (fun v _ => by
      obtain ⟨M,h⟩ := P.bounded 0 v κ
      exact (((Mean.Bdd.const _).sub ⟨M,fun _ => h _⟩).add (.const _)).sub (.const _))
    (fun v h z => by
      rw [show g v z = C - (P.cost (Z.thermalLab hk z) 0 - P.dues κ v) by ring]
      exact (h₀.diff (hv v h z)).lower)
    (fun σ => H σ + ε) (fun σ => by
      rw [P.shift, show H σ = (P.cost (Z.coldLab v₀) (P.discount κ) -
        P.correction v₀ 0 (P.beta κ α σ)) - C by simp [H,
          Mux.correction, Mux.offset, sub_right_comm]]
      exact ((hσ σ).diff h₀).upper)
  simpa only [g, C, H, Mean.add, Mean.sub, Mean.const, Finset.expect_add_distrib,
    Fintype.expect_const] using h
end OAI.NumberTheory.Beal.Gauss.Zoom
