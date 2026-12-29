module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Transcendence.Schanuel.Cube.Basic
import OAI.NumberTheory.Transcendence.Schanuel.Cube.Scaffold
namespace OAI.NumberTheory.Transcendence.Schanuel.Cube
open Tensor TensorPrice CAT Finset Filter Topology
open scoped Classical BigOperators
namespace Challenge
variable {K ι : Type} [Field K] [Fintype ι]
/-- Requirements on coefficient A and coarse grid r. -/
structure Ready (c : Challenge K ι) (A : ℝ) (r : Batch) : Prop where
  nn : 0 ≤ A
  motion {X : Type} (p : Price K X) (f g : ι → X) {W} :
    W ∈ c.L → p.pull f W ≤ p.pull g W + (∑ i, p.d (f i) (g i)) * A
  pay : c.price c.T ≤ c.η ^ 2 * A
  small : Frame.billBound c.v (tol c.v c.allowance r.h) * A ≤ 1/4
  core :
    c.price c.T - 3/4 ≤ (1 - r.h) ^ Fintype.card ι * (c.price c.T - 1/2)


variable {c : Challenge K ι} {A : ℝ} {r b : Batch}
/-- Microscopic prices on a regularized stencil, with small mean error. -/
lemma Ready.frame (ok : Ready c A r)
    {X : Type} [MetricSpace X] [Space X] {p : Price K X} (e : p.d = dist)
    {a : Boundary ι r → X} (near : c.Near (p.pull a))
    (D : Frame c.v r b (tol c.v c.allowance r.h) X) (hF : D.F = a ∘ far r) :
    ∃ err : (ι → ℕ) → ℝ, (∀ x, 0 ≤ err x) ∧
      (𝔼 x ∈ grid ι D.m, err x) ≤ 1/2 ∧
      ∀ x,
        c.price c.T ≤ N r b * p.pull (stencil D.g x) c.T + err x ∧
        ∀ W ∈ c.L, N r b * p.pull (stencil D.g x) W ≤ c.price W + err x := by
  refine ⟨(1/4 + D.bill · * A), fun x => add_nonneg (by norm_num)
    (mul_nonneg (D.bill_nonneg x) ok.nn), ?_, ?_⟩
  · rw [expect_add_distrib, expect_const (grid_nonempty D.m_pos), ← expect_mul]
    linarith only [((mul_le_mul_of_nonneg_right D.bill_avg ok.nn).trans ok.small)]
  intro x
  let q := p.scale (N r b) (by positivity)
  let f := stencil D.g x
  let g := D.y x
  -- Price upper bounds for the chord positions.
  have up W (hW : W ∈ c.L) : q.pull g W ≤ c.price W + c.η := by
    have t := Geodesic.chord p e (fun _ => D.g x) D.F (Frame.time r b) W
    rw [show p.pull (fun _ => D.g x) W = 0 from Price.colocate .., mul_zero, zero_add] at t
    refine (mul_le_mul_of_nonneg_left t (show (0:ℝ) ≤ N r b by positivity)).trans ?_
    simpa [← mul_assoc, Frame.n_mul_time, hF, Price.pull_comp] using near.remote _ hW
  have d i j : q.d i j = N r b * dist i j := e ▸ rfl
  have bill : (∑ i, q.d (f i) (g i)) * A ≤ D.bill x * A := by
    simp_rw [d]
    exact mul_le_mul_of_nonneg_right (D.loss_le_bill x) ok.nn
  constructor
  · change c.price c.T ≤ q.pull f c.T + _
    rcases le_total (D.bill x) (c.η^2) with small|big
    · -- The scaled-back chord configuration passes the finite test.
      have l : c.price c.T - 1/8 ≤ q.pull g c.T := by
        refine c.cert _ (fun i j => ?_) up
        rw [Price.d_pull, d]
        exact le_of_sq_le_sq (by rw [sq_abs]; exact (D.pair_le_bill x i j).trans small) c.pos.le
      have h := ok.motion q g f c.target
      simp_rw [show ∀ i, q.d (g i) (f i) = q.d (f i) (g i) from fun _ => q.wirelaws.comm ..] at h
      linarith only [bill, l, h]
    · -- Outlier; charge the entire target.
      linarith only [ok.pay.trans (mul_le_mul_of_nonneg_right big ok.nn),
        (q.pull f).nonneg c.T]
  · intro W hW
    change q.pull f W ≤ _
    linarith only [ok.motion q f g hW, up W hW, c.le, bill]

variable [Nonempty ι]
lemma tiles_real (r b : Batch) : (#(grid ι (N r b)):ℝ) = N r b * (J ι r b:ℝ) := by
  rw [← Fintype.card_coe]
  exact_mod_cast tiles (ι := ι) r b

lemma core_real r b :
    #(grid ι <| Cube.core r b) =
      N r b * J ι r b * (1-r.h)^Fintype.card ι := by
  rw [← tiles_real, card_grid, card_grid, Nat.cast_pow, Nat.cast_pow,
    ← mul_pow, ← core_div_N .., mul_div_cancel₀ _ <| by exact_mod_cast (N_pos ..).ne']


/-- Tile lower bound given moderate scaffold excess. -/
lemma Ready.tile_bound (ok : Ready c A r) (q : Price K <| Sites ..) (h : c.Near <| q.pull Sum.inl)
    (cheap : q (scaffold ..).obj ≤
      J ι r b * (baseline (q.pull Sum.inl) + c.price c.T)) :
    J ι r b * (c.price c.T - 3/4) ≤
      ∑ x : Tile .., q ((device K ι r b).place x c.T) := by
  obtain ⟨X, _, _, p, a, f, e, rfl⟩ : ∃ (X : Type) (_ : MetricSpace X) (_ : Space X) (p : Price K X)
    (a : Boundary ι r → X) (f : Mesh ι X),
    p.d = dist ∧ p.pull (fill b a f) = q
  obtain ⟨X, _, _, p, t, e, h⟩ := Geodesic.realize q
  let a := t ∘ Sum.inl
  let f x := t (.inr (clip _ x))
  refine ⟨X, inferInstance, inferInstance, p, a, f, e, ?_⟩
  have eq : fill b a f = t := by
    ext i
    cases i with
    | inl => rfl
    | inr x =>
      change t (.inr (clip _ x.val)) = _
      rw [clip_val]
  rwa [eq]
  have near : c.Near (p.pull a) := by rwa [boundary_fill] at h
  obtain ⟨D, hm, hF, smooth⟩ := (near.net e).lower c.allowance_nonneg (by
    intro x hx
    have t := h.close cheap (⟨x, hx⟩ : Hidden ι r b)
    rw [Price.d_pull, e] at t
    exact t)
  obtain ⟨err, _, avg, good⟩ := ok.frame e near D hF
  let price x := p.pull (stencil D.g x) c.T
  have lo : c.price c.T - 1/2 ≤ N r b * 𝔼 x ∈ grid ι D.m, price x := by
    have hl := expect_le_expect (s := grid ι D.m) (fun x _ => (good x).1)
    rw [expect_const (grid_nonempty D.m_pos), expect_add_distrib, ← mul_expect] at hl
    exact sub_le_iff_le_add.mpr (hl.trans (add_le_add le_rfl avg))
  calc
    _ ≤ J ι r b * ((1-r.h)^Fintype.card ι * (N r b * 𝔼 x ∈ grid ι D.m, price x)) :=
      mul_le_mul_of_nonneg_left (ok.core.trans
        (mul_le_mul_of_nonneg_left lo (pow_nonneg (sub_nonneg.mpr r.h_le) _))) (by positivity)
    _ = ∑ x ∈ grid ι D.m, price x := by
      rw [← card_mul_expect, hm, core_real]
      ring
    _ ≤ ∑ x ∈ grid .., p.pull (stencil f x) c.T := smooth.sum e (by rw [hm, core_L]) c.T
    _ = _ := by
      rw [← sum_attach]
      exact sum_congr rfl fun x _ => (tile_fill p a f x c.T).symm

lemma Ready.lower (ok : Ready c A r) (q : Price K <| Sites ..) (h : c.Near <| q.pull Sum.inl) :
    J ι r b * (baseline (c.ref r) + c.price c.T - 1) ≤
      q (scaffold ..).obj + ∑ x : Tile .., q ((device K ι r b).place x c.T) := by
  have est := (abs_le.mp h.estimate).1
  rcases le_total _
      <| J ι .. * (baseline (q.pull Sum.inl) + c.price c.T) with cheap|expensive
  apply le_trans _ <| add_le_add (expense_ge q) <| ok.tile_bound q h cheap
  simpa [← mul_add] using mul_le_mul_of_nonneg_left (by linarith ) <| by positivity
  refine le_add_of_le_of_nonneg (le_trans ?_ expensive) <| sum_nonneg fun _ _ => q.nonneg _
  apply mul_le_mul_of_nonneg_left
  linarith
  positivity

lemma Ready.good (ok : Ready c A r) (b) : Good (c.outline r) c.v c.T c.L (device K ι r b) where
  sparse := sparse ..
  rough f p := rough f p
  lower := ok.lower
  upper := by
    intro B' _ f q h
    change Boundary ι r → B' at f
    have : Nonempty B' := ⟨f (anchor r 0)⟩
    obtain ⟨X, _, _, p, k, e, rfl⟩ := Geodesic.realize q
    rw [← Price.pull_comp] at h
    obtain ⟨D, hm, hF, smooth⟩ := (h.net e).upper b c.allowance_nonneg
    obtain ⟨err, nn, avg, good⟩ := ok.frame e h D hF
    let F : B' ⊕ Hidden ι r b → X := Sum.elim k (fun x => D.g x.val)
    refine ⟨p.pull F, (Price.pull_comp ..).symm, ?_⟩
    have eq : (p.pull F).pull (Sum.map f id) = p.pull (fill b (k ∘ f) D.g) := by
      rw [← Price.pull_comp]
      congr 1
      exact funext fun i => by cases i <;> rfl
    rw [eq]
    refine ⟨?_, fun x : Tile ι r b => err x.val, fun x => nn _, ?_, ?_⟩
    · refine (smooth.expense e).trans (mul_le_mul_of_nonneg_left ?_ (by positivity))
      linarith only [(abs_le.mp h.estimate).2]
    · refine le_trans (sum_attach (grid ι (N r b)) err).le ?_
      rw [← tiles_real, ← hm, ← card_mul_expect]
      exact mul_le_of_le_one_right (by positivity) (avg.trans (by norm_num))
    · intro x W hW
      rw [tile_fill]
      exact (good x.val).2 W hW

lemma wins (c : Challenge K ι) : c.Won := by
  obtain ⟨_, r, ok⟩ : ∃ A r, Ready c A r
  choose m nn move using fun W : Obj K ι => obj_motion W
  let A := max (∑ W ∈ c.L, m W) <| c.price c.T / c.η^2
  let fee h := Frame.billBound c.v (tol c.v c.allowance h) * A
  let floor h := (1-h) ^ Fintype.card ι * (c.price c.T - 1/2)
  have lim (f : ℝ → ℝ) (hf : Continuous f) :=
    (hf.tendsto _).comp Batch.tendsto_h
  obtain ⟨k, hs, hc⟩ := (((lim fee <| by unfold fee tol; fun_prop).eventually
    <| ge_mem_nhds <| show fee 0 < 1/4 by norm_num [(by simp [fee, tol,
      Frame.billBound_zero] : fee 0 = 0)]).and
    <| (lim floor <| by fun_prop).eventually <| le_mem_nhds (by simp [floor]; norm_num : c.price c.T
      - 3/4 < floor 0)).exists
  refine ⟨A, _, ?_, ?_, ?_, hs, hc⟩
  exact (sum_nonneg fun W _ => nn W).trans <| le_max_left ..
  intro X p f g W hW
  exact (move ..).trans <| add_le_add le_rfl <| mul_le_mul_of_nonneg_left
    ((single_le_sum (fun x _ => nn x) hW).trans <| le_max_left ..)
    <| sum_nonneg fun _ _ => p.d_nonneg ..
  simpa only [← div_le_iff₀' <| pow_pos c.pos _] using le_max_right ..
  refine ⟨c.outline r, fun t => ?_⟩
  obtain ⟨b, hb⟩ := Batch.exists_ge t
  exact ⟨device K ι r b, hb.trans (Nat.le_mul_of_pos_left _ r.side_pos), ok.good b⟩
end Challenge

/-- Assembly step: cube amplifier. -/
public theorem of_estimates (ex : ∀ K [Field K] [NumberField K], ∃ p : Price K Plane, p.d = dist) :
    Amplification := fun K _ _ => (base
        <| ex K).elim fun H h => by use H, h.dist, h.homog, reduction Challenge.wins h
end OAI.NumberTheory.Transcendence.Schanuel.Cube
