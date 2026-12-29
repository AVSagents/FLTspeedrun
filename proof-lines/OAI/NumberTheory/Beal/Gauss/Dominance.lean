module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Beal.Gauss.Mirror
open scoped Classical
@[expose] public noncomputable section
/-!
## Tensor presentations of trials and batches

Place tap labels alongside tensor products of trial coefficients; the total
over assignments is the polynomial tensor used at a finite rear stage.
For batches take products first and sum only over prescribed assignment words.
-/

namespace OAI.NumberTheory.Beal.Gauss.Trial
open Cone OAI.NumberTheory.ExtendedRiemannHypothesis
variable {A B ν X : Type} [Field A] [Field B]
    (T : Trial A ν X)

abbrev gears : Fam (MvPolynomial ν A) X := Fam.tpi (fun s => .atom (T.site s) (T.coeff s))
theorem gears_unit : ∃ k, ∀ x, T.gears.coeff x k = 1 := by
  choose k hk using T.unit
  exact ⟨k, fun x => Finset.prod_eq_one (fun s _ => hk s x)⟩

variable [Finite X] (R : Rows X) (r : ℝ)
def listen : View Plane X := T.tap ⊔ R.backs r

omit [Finite X] in
theorem listen_sep : (T.listen R r).Separates := fun _ _ h =>
  T.sep _ _ fun a => (h a).1
def tape : Fam (MvPolynomial ν A) X := (Fam.view _ (T.listen R r)).tmul T.gears

variable {n : ℕ}
def batchTape (s : Finset (Fin n → X)) := (T.tape R r).batch s
theorem tape_ne [Nonempty X] : (T.tape R r).total ≠ 0 := by
  obtain ⟨k,hk⟩ := T.gears_unit
  unfold tape
  refine Function.ne_iff.mpr ⟨(T.listen .. |>.encode Classical.ofNonempty, k), ?_⟩
  rw [Fam.total_view_tmul_encode _ <| T.listen_sep .., hk]
  exact one_ne_zero

theorem batchTape_ne {s : Finset <| Fin n → X} : s.Nonempty → (T.batchTape R r s).total ≠ 0 := by
  rintro ⟨w,hw⟩
  obtain ⟨k,hk⟩ := T.gears_unit
  unfold batchTape tape
  refine Function.ne_iff.mpr ⟨fun i => (T.listen .. |>.encode <| w i, k), ?_⟩
  simp [Fam.total_batch_encode _ (T.listen_sep ..) w hw _, Finset.prod_eq_one fun i _ => hk _,
      one_ne_zero]

theorem tape_coeff_int (x : X) (i) : (T.tape R r).coeff x i ∈ intPoly ν A := by
  refine (intPoly ν A).mul_mem ?_ ((intPoly ν A).prod_mem (fun s _ => T.integral s _ _))
  simp only [Fam.view, Fam.basis]
  split
  · exact (intPoly ν A).one_mem
  · exact (intPoly ν A).zero_mem

theorem tape_int (i) : (T.tape R r).total i ∈ intPoly ν A := by
  let := Fintype.ofFinite X
  simpa only [Fam.total_apply] using (intPoly ν A).sum_mem fun _ _ => T.tape_coeff_int ..

theorem batchTape_int (s : Finset (Fin n → X)) (i) : (T.batchTape R r s).total i ∈ intPoly ν A := by
  rw [Fam.total_apply]
  refine (intPoly ν A).sum_mem fun w _ => ?_
  change ∏ j, (T.tape R r).coeff (w.val j) (i j) ∈ _
  exact (intPoly ν A).prod_mem fun _ _ => T.tape_coeff_int ..

variable [Finite ν] (a : Arena A B) (p : PriceAt B) (w : ν → ℝ)


theorem tape_gen : ((T.body a p w).backed R r).Gen
    ((Fam.view _ (T.listen R r)).tmul (T.gears.mapCoeff (a.eval w))) := by
  rw [Body.backed, body, add_right_comm, ← Body.view_sup]
  exact (Body.view_gen _ _).add (by
    refine (Body.gen_sum fun s => (T.gen_leg ..).atSite _).reindex
      (Equiv.refl _) (fun _ _ _ => Iff.rfl) ?_
    simp)

theorem tape_ord :
    ((T.body a p w).backed R r).ord =
    poly a p (T.tape R r).lay (T.tape R r).total w := by
  rw [Costs.ord_eq (T.tape_gen ..)]
  exact congrArg (p.price.real (T.tape R r).lay)
    (funext fun _ => Fam.total_view_tmul_map T.gears (a.eval w) _)

theorem batchTape_ord (s : Finset (Fin n → X)) :
    (((T.body a p w).backed R r).batch s).ord =
    poly a p (T.batchTape R r s).lay (T.batchTape R r s).total w := by
  rw [Costs.ord_eq ((T.tape_gen ..).batch s)]
  exact congrArg (p.price.real (T.batchTape R r s).lay)
    (funext fun _ => Fam.total_batch_map T.gears (a.eval w) s _)
end OAI.NumberTheory.Beal.Gauss.Trial
end

public noncomputable section

namespace OAI.NumberTheory.Beal.Gauss.Trial
open Cone
open scoped BigOperators
variable {A K ν X : Type} [Field A] [Field K] {T : Trial A ν X}
variable {i : K →+* A} {n : ℕ} {s : Finset (Fin n → X)} [Fintype X] [Nonempty X]

private theorem dim_card (T : Trial A ν X) [∀ j, Fintype (T.idx j)] [DecidableEq T.S] :
    (Fintype.card (s × (Fin n → ∀ j, T.idx j)) : ℝ) ≤ Real.exp (n * T.dim) := by
  simp only [Fintype.card_prod, Fintype.card_fun, Fintype.card_pi, Fintype.card_fin,
    dim, Real.exp_nat_mul, Real.exp_add, mul_pow, Real.exp_sum, Nat.card_eq_fintype_card]
  have h (j) : 0 < (Fintype.card (T.idx j) : ℝ) := by positivity
  rw [Real.exp_log (by positivity)]
  simp_rw [Real.exp_log (h _)]
  exact_mod_cast Nat.mul_le_mul_right _ (by
    simpa using Fintype.card_subtype_le (fun x => x ∈ s))

@[expose] def Typical (s : Finset (Fin n → X)) (ε : ℝ) :=
  ∀ w ∈ s, ∀ f : X → ℝ, (∀ x, 0 ≤ f x) →
    ∑ j, f (w j) ≤ n * (1+ε) * ((∑ x, f x) / Nat.card X)

section
variable (R : Rows X) (r : ℝ) [Fintype (T.batchTape R r s).idx]
private theorem batch_bound (σ : A →+* ℂ) (z : ν → ℂ) {ε : ℝ} (hs : Typical s ε)
    (b : X → ℝ) (hb : ∀ x k,
      ‖MvPolynomial.eval₂Hom σ z (T.gears.coeff x k)‖ ≤ Real.exp (b x)) :
    anorm σ z (T.batchTape R r s).total ≤
      Real.exp (n * T.dim + n * (1+ε) * 𝔼 x, b x) := by
  let (j : T.S) := Fintype.ofFinite (T.idx j)
  obtain ⟨k,hk⟩ := T.gears_unit
  have hb0 (x) : 0 ≤ b x := by
    have h := hb x k
    rwa [hk, map_one, norm_one, Real.one_le_exp_iff] at h
  let enc (p : s × (Fin n → ∀ j, T.idx j)) : (T.batchTape R r s).idx :=
    fun j => ((T.listen R r).encode (p.1.val j), p.2 j)
  let D := Finset.univ.image enc
  have outside (a) (_ : a ∈ Finset.univ) (ha : a ∉ D) :
      ‖MvPolynomial.eval₂Hom σ z ((T.batchTape R r s).total a)‖ = 0 := by
    suffices (T.batchTape R r s).total a = 0 by rw [this, map_zero, norm_zero]
    by_contra h
    obtain ⟨w,hw,he⟩ := Fam.total_batch_ne (V := T.listen R r) T.gears a h
    exact ha (Finset.mem_image.mpr ⟨(⟨w,hw⟩,fun j => (a j).2),Finset.mem_univ _,
      funext fun j => Prod.ext (he j) rfl⟩)
  rw [anorm, ← Finset.sum_subset (Finset.subset_univ D) outside, Real.exp_add]
  apply le_trans _ (mul_le_mul_of_nonneg_right (show (D.card : ℝ) ≤ Real.exp (n*T.dim) from
    le_trans (mod_cast Finset.card_image_le) (dim_card ..))
    (Real.exp_pos _).le)
  rw [← nsmul_eq_mul]
  refine Finset.sum_le_card_nsmul _ _ _ fun a ha => ?_
  obtain ⟨⟨⟨w,hw⟩,q⟩,_,rfl⟩ := Finset.mem_image.mp ha
  have e : (T.batchTape R r s).total _ = ∏ j, T.gears.coeff (w j) (q j) :=
    Fam.total_batch_encode T.gears (T.listen_sep R r) w hw q
  rw [e, map_prod, norm_prod]
  apply (Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) (fun j _ => hb (w j) (q j))).trans
  simpa only [← Real.exp_sum, Real.exp_le_exp, Finset.expect_eq_sum_div_card,
    Finset.card_univ, ← Nat.card_eq_fintype_card] using hs w hw b hb0

theorem Arch.batch {J : Type} [Fintype J] {sign : J → ν → Bool} {ρ M}
    (h : T.Arch i ρ M sign) {ε : ℝ} (hε : 0 < ε) (hs : Typical s ε) :
    SignArch i (T.batchTape R r s).total ρ
      (fun σ => n * ((1+ε) * M σ + T.dim)) sign := fun σ z hz => by
        obtain ⟨b,hb,hm⟩ := h σ z hz
        have hk (j : J) (x) (k) :
            ‖MvPolynomial.eval₂Hom σ (signed (sign j) z) (T.gears.coeff x k)‖ ≤ Real.exp (b j x) :=
                by
          rw [map_prod, norm_prod]
          exact hb j x k
        apply (Finset.prod_le_prod₀ (fun _ _ => anorm_nonneg ..)
          (fun j _ => batch_bound R r _ _ hs (b j) (hk j))).trans
        rw [← Real.exp_sum, Real.exp_le_exp, Finset.sum_add_distrib, Finset.sum_const,
          nsmul_eq_mul, ← Finset.mul_sum, ← Finset.card_mul_expect, Finset.card_univ]
        grw [hm]
        exact le_of_eq (by ring)
end
end OAI.NumberTheory.Beal.Gauss.Trial
end

@[expose] public noncomputable section
/-!
## Stages of the trials

Dominance, homogeneity and convergence in mean.
-/

namespace OAI.NumberTheory.Beal.Gauss
open Cone Filter Topology
variable {A B K ν X : Type} [Field A] [Field B] [Field K]
variable [NumberField K] {i : K →+* A} [Finite ν] [Finite X] (T : Trial A ν X)

def Trial.stage a R r (p : PriceAt B) w := (T.body a p w |>.backed R r).ord - r * R.base

variable [Costs] [Nonempty X]
theorem Trial.tendsto_stage a {R} (hR : T.env = R.env)
    (p : PriceAt B) w :
    Tendsto (T.stage a R · p w) atTop <| 𝓝 <| T.price a p w := by
  rw [price, hR]
  exact Costs.tendsto_cost R <| T.body_sep ..

theorem Dominates.price_le {a b : Arena A B} {p q : PriceAt B} (h : Dominates a p b q)
    (hp : Good a p) (hq : Good b q) (w : ν → ℝ) : T.price b q w ≤ T.price a p w := by
  obtain ⟨R,hR⟩ := T.env.rows_exists
  refine le_of_tendsto_of_tendsto' (T.tendsto_stage _ hR.symm ..)
    (T.tendsto_stage _ hR.symm ..) fun r => ?_
  rw [Trial.stage, Trial.stage, T.tape_ord, T.tape_ord]
  exact sub_le_sub_right (h.poly_le hp hq _ (T.tape_ne R r) (T.tape_int R r) _) _

namespace Core
variable {S : System i} (hs : Core S)
include hs
section
variable (w : ν → ℝ) {g : ℝ}
theorem cold_hom (hg : 0 < g) :
    S.coldPrice (T.scale g) (g • w) = g * S.coldPrice T w := by
  have hd : Dominates S.arena S.cold (S.arena.scale g) (S.cold.scale hg) := by
    intro _ _ L T hi
    exact (hs.hom L hi hg).le
  have hd' : Dominates (S.arena.scale g) (S.cold.scale hg) S.arena S.cold := by
    intro _ _ L T hi
    exact (hs.hom L hi hg).ge
  unfold System.coldPrice
  rw [le_antisymm (hd'.price_le T (hs.cold_good.scale hg) hs.cold_good w)
    (hd.price_le T hs.cold_good (hs.cold_good.scale hg) w), Trial.price_scale,
        mul_inv_cancel_left₀ hg.ne']

theorem price_le {v t} (s : S.Ω v t) : T.price S.arena (S.lab s) w ≤ S.coldPrice T w :=
  Dominates.price_le T (hs.dom s) hs.cold_good (hs.good s) w
end
theorem bounded_price : Bounded S (T.price S.arena) := fun _ _ w =>
  Mean.Bdd.of_interval (fun s =>
    (neg_le_neg (hs.price_le (T.scale (-1)) w s)).trans (T.mirror ..)) (hs.price_le T w)

omit [Costs] [Nonempty X] in
theorem bounded_stage (R : Rows X) (r : ℝ) : Bounded S (T.stage S.arena R r) := by
  intro v t w
  simp only [Trial.stage, T.tape_ord]
  exact (hs.bdd_real _ _ _ _).sub (.const _)

theorem tendsto_stage {R} (hR : T.env = R.env) w v t :
    Tendsto (fun r => S.mean v t fun s => T.stage S.arena R r (S.lab s) w)
      atTop <| 𝓝 <| S.mean v t fun s => T.price S.arena (S.lab s) w := by
  obtain ⟨_,_,hr,hc⟩ := hs.regular ..
  apply hr _ _ _ _ (hs.bounded_price ..) fun _ => T.tendsto_stage _ hR ..
  intro
  simp [Trial.stage, T.tape_ord]
  exact hc .. |>.sub continuous_const
  exact fun _ _ h _ => Costs.stage_antitone R (T.body_sep ..) h
end Core
end OAI.NumberTheory.Beal.Gauss
