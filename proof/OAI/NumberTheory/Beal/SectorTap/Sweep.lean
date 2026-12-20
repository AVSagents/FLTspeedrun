module -- Revised for ShortFLT6, adapted from OpenAI.
public import OAI.NumberTheory.Beal.SectorTap.SweepDefinitions

import OAI.NumberTheory.Beal.Residue.Norm
import OAI.NumberTheory.Beal.ProbeCalculus.ReadingLaws
import Mathlib.NumberTheory.NumberField.House
import OAI.NumberTheory.Beal.SectorTap.Casting
import OAI.NumberTheory.Beal.Cone.Geometry

public section
noncomputable section

namespace OAI.NumberTheory.Beal.ProbeCalculus.SectorTap

open Cone Filter NumberField Real
open scoped BigOperators Matrix

section
/-
Compare Mathlib.NumberTheory.NumberField.House.
The simp only proof fragment.

Copyright (c) 2024 Michail Karatarakis. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Michail Karatarakis
-/
open Module
variable (K : Type) [Field K] [NumberField K]

/-- For large enough `d`, switching between sup norm on embeddings and
sup norm on integral coordinates costs at most `exp d`. -/
theorem sweep_basis : ∀ᶠ d in atTop, ∃ b : Basis (K →+* ℂ) ℤ (𝓞 K),
    (∀ (x : 𝓞 K) r, (∀ σ : K →+* ℂ, ‖σ x‖ ≤ exp r) →
      ∀ i, |(b.equivFun x i : ℝ)| ≤ exp (r + d)) ∧
    ∀ (x : 𝓞 K) r, (∀ i, |(b.equivFun x i : ℝ)| ≤ exp r) →
      ∀ σ : K →+* ℂ, ‖σ x‖ ≤ exp (r + d) := by
  classical
  let b := (RingOfIntegers.basis K).reindex (equivReindex K).symm
  obtain ⟨c,hc⟩ : ∃ c, ∀ (x : 𝓞 K) i, |(b.equivFun x i : ℝ)| ≤ c * house (x : K) := by
    -- Conversion as in Mathlib.NumberTheory.NumberField.House
    have h := house.basis_repr_norm_le_const_mul_house K
    simp only [Basis.repr_reindex, Finsupp.equivMapDomain_apply, Equiv.symm_symm,
        integralBasis_repr_apply,
      eq_intCast, Rat.cast_intCast, Complex.norm_intCast] at h
    simp only [b, Basis.equivFun_apply, Basis.repr_reindex,
        Finsupp.equivMapDomain_apply, Equiv.symm_symm]
    exact ⟨_,h⟩
  filter_upwards [tendsto_exp_atTop.eventually (eventually_ge_atTop c),
    tendsto_exp_atTop.eventually (eventually_ge_atTop (ModO.repConstant b))] with d hd hd'
  refine ⟨b,fun x r h i => ?_, fun x r h σ => ?_⟩
  · have hx : house (x : K) ≤ exp r := (pi_norm_le_iff_of_nonneg (exp_pos _).le).mpr h
    rw [add_comm, exp_add]
    exact (hc x i).trans (mul_le_mul hd hx (house_nonneg _) (exp_pos _).le)
  · rw [add_comm, exp_add]
    exact (ModO.norm_le b x σ (exp_pos _).le h).trans
      (mul_le_mul_of_nonneg_right hd' (exp_pos _).le)

end

section
open Equiv

private theorem zig_bound (n : ℤ) : (intEquivNat n : ℝ) ≤ 2 * |(n : ℝ)| := by
  have h : (intEquivNat n : ℤ) ≤ 2 * |n| := by
    cases n with
    | ofNat k =>
      change ((2 * k : ℕ) : ℤ) ≤ _
      simp
    | negSucc k =>
      change ((2 * k + 1 : ℕ) : ℤ) ≤ _
      rw [abs_of_neg (Int.negSucc_lt_zero k)]
      omega
  exact_mod_cast h

private def charge (s : ℝ) (n : ℤ) : ℝ :=
  s + (intEquivNat n + 1) * exp (-s)

-- We compare to the probability (1-q) q^k for k the zigzag encoding.
private theorem charge_kraft (s : ℝ) (t : Finset ℤ) :
    ∑ n ∈ t, exp (-charge s n) ≤ 1 := by
  let E := exp (-s)
  let q := exp (-E)
  have hq : 0 ≤ q := (exp_pos _).le
  have hq' : q < 1 := exp_lt_one_iff.mpr (neg_neg_of_pos (exp_pos _))
  have h1q := sub_pos.mpr hq'
  have hs := intEquivNat.hasSum_iff.mpr
    ((hasSum_geometric_of_lt_one hq hq').mul_right (1-q))
  rw [inv_mul_cancel₀ h1q.ne'] at hs
  simp only [Function.comp_def] at hs
  refine le_trans ?_ (sum_le_hasSum t (by intros; positivity) hs)
  have h : q * E ≤ 1-q := by
    rw [le_sub_iff_add_le, ← mul_add_one]
    exact (mul_le_mul_of_nonneg_left (add_one_le_exp E) hq).trans
      (le_of_eq (by simp [q, ← exp_add]))
  refine Finset.sum_le_sum fun n _ => le_trans ?_ (mul_le_mul_of_nonneg_left h (pow_nonneg hq _))
  unfold q
  rw [show -charge s n = intEquivNat n * -E + (-E + -s) by unfold charge E; ring,
    exp_add, exp_nat_mul, exp_add]

private theorem charge_le {s : ℝ} (hs : 0 ≤ s) (z : ℂ) :
    charge s ⌊z.re + z.im⌋ ≤ (s + 5) + ‖z‖^2 * (2 * exp (-s)^2) := by
  have hf : |(⌊z.re + z.im⌋ : ℝ)| ≤ 2 * ‖z‖ + 1 := by
    have hr := abs_le.mp (Complex.abs_re_le_norm z)
    have hi := abs_le.mp (Complex.abs_im_le_norm z)
    rw [abs_le]
    constructor
    · linarith [Int.lt_floor_add_one (z.re + z.im)]
    · linarith [Int.floor_le (z.re + z.im)]
  unfold charge
  calc
    _ ≤ s + (2 * (2 * ‖z‖ + 1) + 1) * exp (-s) := by
      grw [zig_bound, hf]
    _ ≤ _ := by
      have he : exp (-s) ≤ 1 := exp_le_one_iff.mpr (neg_nonpos.mpr hs)
      linear_combination 3 * he + 2 * (sq_nonneg (‖z‖ * exp (-s) - 1))

theorem tap_floor_bound {ι : Type} {u : Ultrafilter ι} (L : Series u)
    {X : Type} [Fintype X] [Nonempty X] {E : Env X} {J : Sector}
    {a b s : ℝ} (hab : a ≤ b) (hs : 0 ≤ s) (z : X → ℂ)
    (ht : E.Typed J z) (hm : (𝔼 x, ‖z x‖^2) ≤ exp s ^ 2) :
    let f : ι → X → ℤ := fun _ x => ⌊(z x).re + (z x).im⌋
    (Read.tap (up b) f : Read L (fun _ => E)).Bound (Read.tap (up a) f)
      (Asymptotic.const u (J.mass * (b - a) * (s + 7))) := by
  refine (Read.tap_bound _ _ (.of_forall fun _ => ht.post (fun v => ⌊v.re + v.im⌋))
    (fun _ => charge s) (.of_forall fun _ t _ => charge_kraft s t)).weaken ?_
  simp only [temp_up, max_eq_left (sub_nonneg.mpr hab), Sector.width_const, tsum_fintype,
    Nat.card_eq_fintype_card, Asymptotic.mk_const, Asymptotic.const_le]
  refine mul_le_mul_of_nonneg_left ?_ (mul_nonneg J.mass_pos.le (sub_nonneg.mpr hab))
  rw [← Finset.card_univ, ← Finset.expect_eq_sum_div_card]
  refine (Finset.expect_le_expect fun x _ => charge_le hs (z x)).trans ?_
  rw [Finset.expect_add_distrib, Finset.expect_const Finset.univ_nonempty, ← Finset.expect_mul]
  grw [hm]
  rw [mul_left_comm, ← mul_pow, ← exp_add, add_neg_cancel, exp_zero]
  linarith

end

namespace Residual

variable {X A : Type}

section Moment
variable [Fintype X]

private theorem flip_pair (f g : X → ℂ) (e : X ≃ X)
    (hf : ∀ x, f (e x) = f x) (hg : ∀ x, g (e x) = -g x) :
    (𝔼 x, ‖g x + f x‖^2) = (𝔼 x, ‖g x‖^2) + 𝔼 x, ‖f x‖^2 := by
  simp_rw [add_comm (g _) (f _)]
  rw [add_comm]
  have h : (𝔼 x, ‖f x - g x‖^2) = (𝔼 x, ‖f x + g x‖^2) :=
    Fintype.expect_equiv e _ _ fun x => by rw [hf, hg, sub_eq_add_neg]
  apply mul_left_cancel₀ (show (2 : ℝ) ≠ 0 by norm_num)
  rw [two_mul]
  nth_rw 2 [← h]
  rw [← Finset.expect_add_distrib, ← Finset.expect_add_distrib, Finset.mul_expect]
  exact Finset.expect_congr rfl fun x _ => parallelogram_law_with_norm ℝ (f x) (g x)

private theorem flip_sum (f : X → A → ℂ)
    (hf : ∀ a, ∃ e : X ≃ X, (∀ x, f (e x) a = -f x a) ∧
      (∀ x b, b ≠ a → f (e x) b = f x b)) (s : Finset A) :
    (𝔼 x, ‖∑ a ∈ s, f x a‖^2) = ∑ a ∈ s, 𝔼 x, ‖f x a‖^2 := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
    obtain ⟨e,he,h⟩ := hf a
    simp only [Finset.sum_insert ha]
    rw [← ih]
    exact flip_pair _ _ e (fun x => Finset.sum_congr rfl fun b hb =>
      h x b (ne_of_mem_of_not_mem hb ha)) he

end Moment

variable {K : Type} [Field K] [NumberField K] [Fintype A]
variable {B : Matrix A A (𝓞 K)} {h w : A → ℝ} {len : (K →+* ℂ) → A → ℝ}
variable (r : Residual B h w len)

/-- Residual value. -/
def value (a : A) (σ : K →+* ℂ) (y : A → 𝓞 K) : ℂ :=
  ∑ b, r.lo σ a b * σ ((B *ᵥ y) b)

theorem value_eq_sum (a : A) (σ : K →+* ℂ) (y : A → 𝓞 K) :
    r.value a σ y = ∑ b, (r.lo σ * B.map (fun x => σ x)) a b * σ (y b) := by
  simp [value, Matrix.mulVec, dotProduct, Matrix.mul_apply, Finset.sum_mul, Finset.mul_sum,
    mul_assoc]
  rw [Finset.sum_comm]

/-- Integer sent at each embedding. -/
@[expose] def code (a : A) (σ : K →+* ℂ) (y : A → 𝓞 K) : ℤ :=
  ⌊(r.value a σ y).re + (r.value a σ y).im⌋

private theorem lattice {x : 𝓞 K} (hx : ∀ σ : K →+* ℂ, |(σ x).re + (σ x).im| < 1) :
    x = 0 := by
  by_contra hn
  obtain ⟨σ,hσ⟩ := exists_conjugate_one_le_norm hn
  have hp := abs_lt.mp (hx σ)
  have hn := abs_lt.mp (hx ((starRingEnd ℂ).comp σ))
  simp only [RingHom.comp_apply, Complex.conj_re, Complex.conj_im] at hn
  refine (hσ.trans (Complex.norm_le_abs_re_add_abs_im _)).not_gt ?_
  rw [abs_eq_max_neg, abs_eq_max_neg, max_add, add_max, add_max, max_lt_iff, max_lt_iff,
    max_lt_iff]
  exact ⟨⟨hp.2,hn.2⟩,⟨by linarith, by linarith⟩⟩

private theorem inject {y z : A → 𝓞 K} {d : ℝ}
    (hc : ∀ a, d ≤ h a → ∀ σ, r.code a σ y = r.code a σ z)
    (a : A) (ha : d ≤ h a) :
    (B *ᵥ y) a = (B *ᵥ z) a := by
  induction a using (measure r.rank).wf.induction with
  | h a ih =>
    refine sub_eq_zero.mp (lattice fun σ => ?_)
    have he : r.value a σ y - r.value a σ z = σ ((B *ᵥ y) a - (B *ᵥ z) a : 𝓞 K) := by
      rw [value, value, ← Finset.sum_sub_distrib, Finset.sum_eq_single a]
      · simp [r.diag]
      · intro b _ hba
        by_cases hn : r.lo σ a b = 0
        · simp [hn]
        obtain ⟨hlt,hle⟩ := (r.tri σ a b hn).resolve_left (Ne.symm hba)
        rw [ih b hlt (ha.trans hle), sub_self]
      · simp
    rw [← he, Complex.sub_re, Complex.sub_im, sub_add_sub_comm]
    exact Int.abs_sub_lt_one_of_floor_eq_floor (hc a ha σ)

/-- Literal taps on codes recover literal taps on rows, at the same depths. -/
theorem recover {ι : Type} {u : Ultrafilter ι} {L : Series u}
    {W : World L} {y : W.Val (fun _ => A → 𝓞 K)}
    (hc : ∀ a σ, W.At (up (h a)) (fun i v => r.code a σ (y i v))) (a : A) :
    W.At (up (h a)) (fun i v => (B *ᵥ y i v) a) := by
  have hat : W.At (up (h a))
      (fun i v (b : {b // h a ≤ h b}) σ => r.code b.val σ (y i v)) :=
    World.at_pi.mpr fun b => World.at_pi.mpr fun σ =>
      (hc b.val σ).cool (fun _ => by simpa using b.property)
  exact hat.of_factors (.of_forall fun _ _ _ he =>
    r.inject (fun b hb σ => congrFun (congrFun he ⟨b,hb⟩) σ) a le_rfl)

variable [Nonempty X]

private theorem moment [Fintype X] (y : X → A → 𝓞 K) (q : ℝ)
    (hy : ∀ a, ∃ e : X ≃ X, (∀ x, y (e x) a = -y x a) ∧
      (∀ x b, b ≠ a → y (e x) b = y x b))
    (hn : ∀ x (σ : K →+* ℂ) a, ‖σ (y x a)‖ ≤ exp (w a + q))
    (a : A) (σ : K →+* ℂ) :
    (𝔼 x, ‖r.value a σ (y x)‖^2) ≤ exp (len σ a + q)^2 := by
  simp_rw [value_eq_sum]
  rw [flip_sum]
  · rw [← exp_nat_mul, Nat.cast_ofNat, mul_add, exp_add]
    grw [← r.norm_sq σ a]
    rw [Finset.sum_mul]
    refine Finset.sum_le_sum fun b _ => ?_
    rw [mul_assoc, ← exp_add, ← mul_add, two_mul, exp_add, ← pow_two]
    exact Finset.expect_le Finset.univ_nonempty (fun x _ => by
      rw [norm_mul, mul_pow]
      gcongr
      exact hn x σ b)
  · intro b
    obtain ⟨e,h₁,h₂⟩ := hy b
    exact ⟨e,fun x => by simp [h₁], fun x c h => by rw [h₂ x c h]⟩

variable {ι : Type} {u : Ultrafilter ι} [Finite X]
include r

/-- Sweep cost bound for literal taps on sign-symmetric input. -/
theorem literal_bound (L : Series u) {E : Env X} {J : Sector}
    {t q : ℝ} (ht : ∀ a, t ≤ h a) (hq : 0 ≤ q) {y : X → A → 𝓞 K}
    (hy : E.Typed J y)
    (hflip : ∀ a, ∃ e : X ≃ X, (∀ x, y (e x) a = -y x a) ∧
      (∀ x b, b ≠ a → y (e x) b = y x b))
    (hn : ∀ x (σ : K →+* ℂ) a, ‖σ (y x a)‖ ≤ exp (w a + q)) :
    (Finset.univ.sup (fun a => Read.tap (up (h a)) (fun _ x => (B *ᵥ y x) a)) :
      Read L (fun _ => E)).Bound (Read.tap (up t) (fun _ => y))
      (Asymptotic.const u (J.mass * ∑ a, (h a - t) *
        ((∑ σ, len σ a) + Module.finrank ℚ K * (q + 7)))) := by
  let := Fintype.ofFinite X
  let p (a : A) (σ : K →+* ℂ) := J.mass * (h a - t) * (len σ a + q + 7)
  let R (d : ℝ) (a : A) (σ : K →+* ℂ) : Read L (fun _ => E) :=
    Read.tap (up d) fun _ x => r.code a σ (y x)
  have hb :
      (Finset.univ.sup fun a => Finset.univ.sup (R (h a) a)).Bound
        (Finset.univ.sup fun a => Finset.univ.sup (R t a))
        (∑ a, ∑ σ, Asymptotic.const u (p a σ)) :=
    Read.bound_finset_sup fun a _ => Read.bound_finset_sup fun σ _ =>
      tap_floor_bound L (ht a) (add_nonneg (r.nonneg σ a) hq) _
        (hy.post (r.value a σ)) (r.moment y q hflip hn a σ)
  have hp : (∑ a, ∑ σ, p a σ) =
      J.mass * ∑ a, (h a - t) * ((∑ σ, len σ a) + Module.finrank ℚ K * (q + 7)) := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun a _ => ?_
    unfold p
    rw [← Finset.mul_sum, mul_assoc]
    simp_rw [add_assoc (len _ _)]
    rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, Embeddings.card]
  rw [← hp]
  simp only [← map_sum] at hb
  refine hb.mono (Read.le_iff.mpr fun W x => ?_) ?_
  · simp only [R, World.sees_finset_sup, Finset.mem_univ, forall_true_left, World.sees_tap]
    rintro ⟨hx,hc⟩
    exact ⟨hx,fun a => ⟨hx, r.recover (fun b σ => ((hc b).2 σ).2) a⟩⟩
  · refine Finset.sup_le fun a _ => Finset.sup_le fun σ _ =>
      Read.le_iff.mpr fun W x => ?_
    simp only [R, World.sees_tap]
    exact fun ⟨hx,hy⟩ => ⟨hx, hy.map _⟩

end Residual

section
variable {K : Type} [Field K] [NumberField K] {A : Type} [Fintype A]
variable {B : Matrix A A (𝓞 K)} {h : A → ℝ}
variable {ι : Type} {u : Ultrafilter ι} [Fact (¬ CountableInterFilter u.toFilter)] {L : Series u}
variable {X Y : Type} [Finite X] [Nonempty X] [Finite Y] [Nonempty Y]
variable {c : Cut} {t H δ : ℝ} {E : Env X} {F : Env Y}

private theorem transfer {f : A → X → 𝓞 K} {proj : Y → X} {y : Y → A → 𝓞 K}
    {e : Read L (fun _ => F)} {p : ℝ}
    (ht : t ≤ H) (hh : ∀ a, h a ≤ H)
    (hf : ∀ a, E.Typed c.I (f a)) (hy : F.Typed c.J y)
    (k : Extension E proj e δ)
    (hs : ∀ (W : World L) z, W.Sees e z → ∀ a, W.HasTapMod c H 0
      (fun i v => f a (proj (z i v)) - y (z i v) a))
    (hb : (Finset.univ.sup (fun a => Read.tap (up (h a)) (fun _ x => (B *ᵥ y x) a)) :
      Read L (fun _ => F)).Bound (Read.tap (up t) (fun _ => y)) (Asymptotic.const u p)) :
    (Finset.univ.sup (fun a => Read.tapMod c (h a) 0 (fun x => ∑ b, B a b * f b x)) :
      Read L (fun _ => E)).Bound (Finset.univ.sup fun a => Read.tapMod c t 0 (f a))
      (Asymptotic.const u (p + δ)) := by
  rw [map_add]
  refine k.bound ((hb.sup_right e).mono (Read.le_iff.mpr fun W z => ?_)
    (Read.le_iff.mpr fun W z => ?_))
  · rw [World.sees_sup, k.sees, World.sees_finset_sup, World.sees_finset_sup]
    rintro ⟨⟨hz,hr⟩,he⟩
    have hp := hz.map k.loc_ev
    refine ⟨hz,hp,fun a ha => ?_⟩
    have ht' : E.Typed c.I (fun x => ∑ b, B a b * f b x) := fun _ _ hx =>
      Finset.sum_congr rfl fun b _ => by rw [hf b hx]
    refine World.sees_tapMod_of ht' hp ?_
    have h1 : W.HasTapMod c (h a) 0 (fun i v => (B *ᵥ y (z i v)) a) :=
      (World.hasTapMod_iff_at
        (hz.typed (.of_forall fun _ => hy.post (fun v => (B *ᵥ v) a)))
        (hz.zero.map _)).mpr (World.sees_tap.mp (hr a ha)).2
    have h2 := World.hasTapMod_pointwise_sum (s := Finset.univ) (fun b _ =>
      ((hs W z he b).mono (hh a)).mul_left (B a b))
    refine (h2.add h1).congr (.of_forall fun _ => funext fun _ => ?_)
    simp [Matrix.mulVec, dotProduct, mul_sub, Finset.sum_sub_distrib]
  · rw [k.sees_sup, World.sees_sup, World.sees_tap, World.sees_finset_sup]
    rintro ⟨⟨-,hr⟩,he⟩
    refine ⟨⟨he.assigns, World.at_pi.mpr fun a => ?_⟩, he⟩
    have h1 := ((World.sees_tapMod (hf a)).mp (hr a (Finset.mem_univ a))).2
    have h2 : W.HasTapMod c t 0 (fun i v => y (z i v) a) :=
      (h1.sub ((hs W z he a).mono ht)).congr (.of_forall fun _ => funext fun _ => by simp)
    exact h2.at_exact (he.assigns.typed (.of_forall fun _ => hy.post (fun v => v a)))

end

private theorem fee_small {d R H n m : ℝ}
    (hd : 50 ≤ d) (hm : 8 * m ≤ d) (hR : d ≤ R) (hH : 0 ≤ H)
    (hn : 0 ≤ n) (hm0 : 0 ≤ m) :
    2 * fee (n * m) H 2 (3 * R) d ≤ n * (d * H * R * exp (-d/4)) := by
  have hR0 : 0 ≤ R := by linarith
  calc
    _ ≤ 2 * (H * (n*m) * (4*R) * exp (-d/4)) := by
      unfold fee
      gcongr
      linarith
    _ = n * ((8*m) * H * R * exp (-d/4)) := by ring
    _ ≤ _ := by gcongr

private theorem overhead {d m : ℝ} (hd : 50 ≤ d) (hm : 8 * m ≤ d) (hm0 : 0 ≤ m) :
    m * (5 * d + 7) ≤ d ^ 2 := by
  have hd0 : 0 ≤ d := by linarith
  calc
    _ ≤ m * (8 * d) := by gcongr; linarith
    _ = (8*m) * d := by ring
    _ ≤ d * d := by gcongr
    _ = _ := by ring

/-- Sweep entropy bound for sufficiently large slack. -/
theorem sweep_entropy (K : Type) [Field K] [NumberField K] :
    ∀ᶠ d in atTop, SweepEntropy K d := by
  filter_upwards [sweep_basis K, eventually_ge_atTop 50,
    eventually_ge_atTop (8 * (Module.finrank ℚ K : ℝ))] with d hb hd hm
  obtain ⟨b,hbin,hbout⟩ := hb
  have hd0 : 0 ≤ d := le_trans (by norm_num) hd
  intro ι u _ L A _ B h w len r c t H R hc ht htH hh hR hw X _ _ E f hf hn
  have hH := ht.trans htH
  have hR0 := hd0.trans hR
  -- Cast shadows: two expansions of log-radius by d.
  let rad (a : A) := w a + d + d
  have hr (a) : 0 ≤ rad a := add_nonneg (add_nonneg (hw a).1 hd0) hd0
  have hr' (a) : rad a ≤ 3 * R := by
    unfold rad
    linarith only [(hw a).2, hR]
  have hfv : E.Typed c.I (fun x a => f a x) := fun _ _ hx => funext fun a => hf a hx
  obtain ⟨Y,_,_,G,e,proj,k,hs⟩ := exists_cast L b hc hH (by positivity) hd0 hfv hr hr'
    (fun x a => hbin _ _ (fun σ => hn σ a x))
  let Z := Box (K →+* ℂ) (fun a => rad a + d + d)
  let y (x : Y × Z) := Box.val b x.2
  have hy : (G.prod (Env.atom c.J Z)).Typed c.J y :=
    (Env.local_atom.mp Env.local_snd).post (Box.val b)
  -- Symmetry and size of shadows.
  have hflip (a) : ∃ g : Y × Z ≃ Y × Z, (∀ x, y (g x) a = -y x a) ∧
      (∀ x b, b ≠ a → y (g x) b = y x b) := by
    obtain ⟨g,hg,hg'⟩ := Box.exists_flip (r := fun a => rad a + d + d) b a
    exact ⟨(Equiv.refl Y).prodCongr g, fun x => hg x.2, fun x => hg' x.2⟩
  have hyn (x) (σ : K →+* ℂ) (a) : ‖σ (y x a)‖ ≤ exp (w a + 5*d) := by
    rw [show w a + 5*d = rad a + d + d + d by unfold rad; ring]
    exact hbout _ _ (Box.val_bound b x.2 a) σ
  -- Literal bound and transfer.
  have hlit := r.literal_bound L (fun a => (hh a).1) (by positivity) hy hflip hyn
  refine (transfer htH (fun a => (hh a).2) hf hy k hs hlit).weaken
    (Asymptotic.const_le.mpr (add_le_add ?_ ?_))
  · exact mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun a _ =>
      mul_le_mul_of_nonneg_left (add_le_add le_rfl (overhead hd hm (by positivity)))
        (sub_nonneg.mpr (hh a).1)) c.J.mass_pos.le
  · rw [Nat.card_eq_fintype_card, Fintype.card_prod, Embeddings.card, Nat.cast_mul]
    exact fee_small hd hm hR hH (by positivity) (by positivity)

end OAI.NumberTheory.Beal.ProbeCalculus.SectorTap
