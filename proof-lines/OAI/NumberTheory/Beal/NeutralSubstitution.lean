module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Beal.NeutralSubstitution.Balance
import OAI.NumberTheory.Beal.NeutralSubstitution.Gap

public noncomputable section
namespace OAI.NumberTheory.Beal.NeutralSubstitution
open Real NumberField OAI.NumberTheory.Transcendence.Arith Filter
open Cone ProbeCalculus WindowPrice Profile Spectral
open scoped Classical
variable {K : Type} [Field K] [NumberField K]
open scoped Topology


private lemma remove_error (c : ℝ) {x y : ℝ} : 0 < c → (∀ ε : ℝ, 0 < ε → x ≤ y + ε * c) → x ≤ y :=
  fun hc h => le_of_forall_pos_le_add fun _ ha => by
    simpa [div_mul_cancel₀ _ hc.ne'] using h _ (div_pos ha hc)

theorem rule [IsGalois ℚ K] [Profiles] [JetAPI K]
    (hpnt : PrimeEstimate.Result) (P : System K) (s : Input K) : Rule P s := by
  intro X J _ _ _ A Y T hY hT κ hk δ hδ hs S H hS hSH
  have ht (j) := (s.band.width_pos.trans_le (hY.1 j)).le
  -- It suffices to take the discount slightly smaller.
  have hc : Continuous (fun d => P.C.cost (T + Y.taps d)) :=
    P.C_transfer.continuous_cost fun x y t _ =>
      (Test.Mix.refl T t).add (Test.Mix.sum fun _ _ => Test.Mix.sum fun _ _ =>
        .run (le_of_eq (by ring)))
  apply ge_of_tendsto (((hc.continuousWithinAt (x := s.band.width) (s :=
      Set.Iio s.band.width)).tendsto.sub_const _).add_const _)
  filter_upwards [(show ∀ᶠ d in 𝓝[<] s.band.width,
    ∃ hd : 0 ≤ d, ∃ C > (0 : ℝ), ∀ ε : ℝ, 0 < ε → ∀ R : ℝ,
      ∃ p : Nat.Primes, R ≤ log p.val ∧
        ∃ (m : ℕ) (a : Aux s frob S d p m),
          κ * (Y.star a hd hk).fee ≤ ε ∧
            Nonempty (Plan s.band δ (fun v => (v.abv ↑(discr K) = 1 ∧ Supply s Y T hk δ v)
                ∧ v ∉ H) a.D (C * log p.val)) from by
    obtain ⟨c, hc, B, hB⟩ := cooling_plan hpnt s.band hδ ((discr_unit.and hs).and
        (show ∀ᶠ v in cofinite, v ∉ H by simp
          [eventually_cofinite]))
    filter_upwards [auxiliary s frob S hpnt (fun v hv => of_not_not fun h => hv (hS v h)),
      mem_nhdsWithin_of_mem_nhds (lt_mem_nhds s.band.width_pos)] with d h hd'
    have hd := (show 0 < d from hd').le
    obtain ⟨z, C, hC, h⟩ := h
    refine ⟨hd, c * C, mul_pos hc hC, fun ε hε R => ?_⟩
    obtain ⟨p, hp, m, hm, ha⟩ := h R
    obtain ⟨B', hB'⟩ := Y.star_fee s frob S p m hd hk z hε
    obtain ⟨a, hlo, hz⟩ := ha (max B B')
    obtain ⟨P⟩ := hB m a.D (fun i => (le_max_left ..).trans (hlo i))
    refine ⟨p, hp, m, a, hB' a (fun i => (le_max_right ..).trans (hlo i)) hz,
      ⟨{ P with cost := fun V => (P.cost V).trans ?_ }⟩⟩
    simpa only [mul_comm _ c, mul_assoc] using mul_le_mul_of_nonneg_left hm hc.le)] with d sel
  obtain ⟨hd, C, hC, choose⟩ := sel
  let n (v : FinPlace K) := v.place.weight
  have hn : ∀ v, 0 ≤ n v := fun v => v.place.weight_pos.le
  refine remove_error _ (charge_pos n hn S H hC.le) fun ε hε => ?_
  -- Choose a covering family with period large enough for the gap estimate.
  obtain ⟨R, hR⟩ := gap Y s S hd hk P T ht hε
  obtain ⟨p, hp, m, a, fee, ⟨r⟩⟩ := choose ε hε (max R 1)
  obtain ⟨hpr, hp1⟩ := max_le_iff.mp hp
  obtain ⟨V, hV, hSV, hHV⟩ := ((show ∀ᶠ V in atTop, (T + Y.star a hd hk).Covered V from by
    induction (T + Y.star a hd hk) using Test.induct2 with
    | zero
    | tap => simp [Test.Covered]
    | win w =>
      have h : ∀ᶠ v : FinPlace K in cofinite, v.abv w.d = 1 :=
        Place.eventually_iff_fin.mp <| Place.eventually_one <| by exact_mod_cast w.ne
      filter_upwards [eventually_ge_atTop _] with V hV
      simp only [Test.Covered, Test.all_win]
      exact fun v hv => of_not_not fun hn =>
        hv <| hV <| (eventually_cofinite.mp h).mem_toFinset.mpr hn
    | add x y hx hy =>
      filter_upwards [hx, hy] with V h k
      exact (Test.all_add ..).mpr ⟨h, k⟩).and
    ((eventually_ge_atTop S).and (eventually_ge_atTop H))).exists
  -- Product formula and local comparisons.
  refine balance n hn hSH hSV hHV (w := fun v => (P.W v κ).cost (T + Y.star a hd hk))
    (wf := fun v => (P.W v κ).cost (T + Y.flagTaps (s.flag v)))
    (w0 := fun v => (P.W v κ).cost (T + Y.taps 0))
    hε hp1 (hR p hpr a) ?_ ?_ ?_ (fun v => (r.range v).1) r.cost ?_
  · apply (P.pf hk hV).trans
    rw [map_add Test.fee, mul_add, ← add_assoc]
    exact add_le_add (add_le_add (sub_le_sub (discount Y a hd hk P T hT) le_rfl) le_rfl) fee
  · exact fun v hv => flagged Y a hd hk P T hv
  · exact fun v hv => plain Y a hd hk P T (fun h => Finset.disjoint_left.mp hSH h hv)
      (fun i hi => (r.hits v i hi).1.2 hv)
  · exact fun v hv _ => cooled Y a hd hk P T hv ht hT hδ (r.range v)
      (fun i hi => ⟨(r.hits v i hi).1.1, (r.hits v i hi).2⟩)
end OAI.NumberTheory.Beal.NeutralSubstitution
