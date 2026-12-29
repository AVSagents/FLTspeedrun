module -- Revised for ShortFLT9, adapted from OpenAI.
import OAI.NumberTheory.Beal.Gauss.Sign
public import OAI.NumberTheory.Beal.Degree.PowerBody
public import OAI.NumberTheory.Beal.Degree.Span
public import OAI.NumberTheory.Beal.Degree.LegSum
open scoped Classical
@[expose] public noncomputable section
namespace OAI.NumberTheory.Beal.Degree
section
open Cone Body Real
section
/-- Fixed one-copy scene. The context normally includes the rear. -/
structure Scene (L : PriceModel) (X I J : Type) where
  c : Body L X
  h : J → Plane
  z : I → X → L.K
  d : Plane
  int : ∀ i x, L.av (z i x) ≤ 1

variable {L : PriceModel} {X I J : Type} {n : ℕ}
def copies (b : Body L X) n : Body L <| Fin n → X := ∑ r, b.comap (· r)
def copiesLeg (M : Leg L X) n : Leg L <| Fin n → X := ∑ r, M.comap (· r)
abbrev Data (L : PriceModel) (X I : Type) n := (Fin n → X) → I → Fin n → L.K

namespace Scene
variable [Finite X] (C : Scene L X I J)
def base : Body L X := C.c + tap L C.d id
theorem sep_base : C.base.Sep := (sep_tap _).add_left _
def stage n : Stage L (Fin n → X) J := ⟨Fam.tpi fun r => C.base.out.comap (· r), C.h⟩
theorem stage_gen (n : ℕ) : (copies C.base n).Gen (C.stage n).c :=
  gen_sum fun _ => C.base.out_gen.comap _
theorem copies_sep (n : ℕ) : (copies C.base n).Sep := sep_pi fun _ => C.sep_base
def data (n : ℕ) : Data L X I n := fun x i r => C.z i (x r)
def input (s : I → J → ℝ) (j : J) (i : I) := L.scl (s i j) • C.z i

omit [Finite X] in
theorem input_int {s} (hs : 0 ≤ s) j i x : L.av (C.input s j i x) ≤ 1 :=
  L.int.mul_mem (L.scl_mem_int.mpr <| hs ..) <| C.int ..

section
variable [Fintype J]
def body (M : J → Leg L X) := C.base + ∑ j, (M j).atSite (C.h j)
theorem ord_copies [Costs] [Nonempty X] n M :
    (copies C.base n + ∑ j, (copiesLeg (M j) n).atSite (C.h j)).ord =
      n * (C.body M).ord := by
  simp only [copiesLeg, Leg.place_sum]
  rw [Finset.sum_comm]
  simpa [body, copies, Finset.sum_add_distrib] using Costs.ord_pi fun _ : Fin n =>
    (C.sep_base.add_right _ : C.body M |>.Sep)
end

variable [Fintype I]
def raw (s : I → J → ℝ) (j : J) := ∑ i, Leg.power L (C.input s j i)
end Scene

section
variable [Fintype I]
def entry (s : I → J → ℝ) (j : J) (w : Data L X I n) (k : Fin n → I → ℕ) (x : Fin n → X) :=
  ∏ r, ∏ i, (L.scl (s i j) * w x i r) ^ k r i
def parts {d : I → ℕ} (m : Keys n d) (r : Fin n) (i : I) : ℕ := (m i).val r
def block (s : I → J → ℝ) (d : J → I → ℕ) (w : Data L X I n) :
    Lines L (Fin n → X) (fun j => Keys n (d j)) := fun j x m => entry s j w (parts m) x
theorem block_eq s d (w : Data L X I n) (j : J) x :
    block s d w j x = blockMon _ fun i => L.scl (s i j) • w x i := funext fun m => by
      rw [block, entry, blockMon, Finset.prod_comm]
      rfl
end

namespace Scene
variable [Finite X] [Fintype I] (C : Scene L X I J) {s : I → J → ℝ}
private theorem gen_raw {D} n j (e : D → ℕ)
    (h : ∀ i, (Leg.power L <| C.input s j i).Gen (C.input s j i ^ e ·)) :
    copiesLeg (C.raw s j) n |>.Gen
      fun k : Fin n → I → D => entry s j (C.data n) fun r i => e <| k r i := by
  refine congrArg _ ?_ |>.mp <| Leg.gen_sum fun r =>
    Leg.gen_sum h |>.comap _
  funext
  simp [entry, data, input, Finset.prod_apply]

variable [Fintype J] [Nonempty X]


/-- A high-priced block in an `n`-copy scene. -/
def Good (s : I → J → ℝ) (ε : ℝ) (n : ℕ) (d : J → I → ℕ) : Prop :=
  ↑(n * ((C.body (C.raw s)).ord - ε)) ≤ (C.stage n).val (block s d (C.data n))

open Filter OAI.NumberTheory.Transcendence.Tensor OAI.NumberTheory.ExtendedRiemannHypothesis
private theorem choose_n (w : ℝ) (m : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ n : ℕ, 0 < n ∧ w * log (Nat.card (J → I → Fin (n*m+1))) ≤ n * ε := by
  have h := (Gauss.tendsto_log_linear m (by positivity)).const_mul
    (w * Fintype.card J * Fintype.card I)
  rw [mul_zero] at h
  obtain ⟨n, hn, h⟩ := ((eventually_gt_atTop 0).and (h.eventually (ge_mem_nhds hε))).exists
  refine ⟨n, hn, ?_⟩
  rw [← div_le_iff₀' (by positivity)]
  simp [Nat.card_eq_fintype_card, log_pow, ← mul_assoc]
  simpa only [← mul_div_assoc] using h

theorem good [Costs] (hs : 0 ≤ s) {ε} (hε : 0 < ε) : ∃ n, 0 < n ∧ ∃ d, C.Good s ε n d := by
  let T := insert 0 <| C.base.out.lay.finite_supp.toFinset ∪ Finset.univ.image C.h
  obtain ⟨n, hn, ht⟩ := choose_n (I := I) (J := J) _ _ hε
  let S := C.stage n
  have hh j := by change C.h j ∈ T; simp [T]
  let D := Fin n → I → Fin (Nat.card X)
  let f : Lines L _ fun _ => D := fun j x k =>
    entry s j (C.data n) (fun r i => (k r i).val) x
  let label (_ : J) (k : D) i : Fin _ :=
    ⟨_, Nat.lt_succ_of_le <| by
      simpa using Finset.sum_le_sum (s := Finset.univ) fun r _ => (k r i).isLt.le⟩
  obtain ⟨a,ha⟩ := S.proj (Finset.insert_nonempty ..) ((Layout.supp_pi ..).trans
    <| Set.iUnion_subset fun _ => fun a ha => by simp [T,ha]) hh label f
  let d j i := (a j i).val
  use n, hn, d
  rw [Good, ← WithBot.add_le_add_iff_right <| WithBot.coe_ne_bot,
    ← WithBot.coe_add, mul_sub, sub_add_cancel, ← (by
    rw [← C.ord_copies]
    apply S.val_eq_ord _ (C.stage_gen n) <| C.copies_sep n
    exact fun j => C.gen_raw n j Fin.val fun i => Leg.gen_power_card <| C.input_int hs j i : S.val f
      = ↑(n * (C.body _).ord))]
  refine ha.trans <| add_le_add (S.val_mono ?_) <| WithBot.coe_le_coe.mpr ht
  intro j k
  by_cases hk : label j k = a j <;> simp [hk, reduceIte]
  exact Submodule.subset_span
    ⟨fun i => ⟨_, congrArg Fin.val <| congrFun hk i⟩, rfl⟩
  exact Submodule.zero_mem _

variable {C}
/-- The block degrees per copy give approximate negative subgradients in score. -/
theorem Good.perturb [Costs] [NeZero n] {d ε t}
    (h : C.Good s ε n d) (ht : 0 ≤ t) :
    (C.body (C.raw s)).ord - ε +
      ∑ j, ∑ i, ((d j i:ℝ)/n) * (s i j - t i j) ≤ (C.body (C.raw t)).ord := by
  let c j i := L.scl (t i j) / L.scl (s i j)
  let a j := ∏ i, c j i ^ d j i
  have na j : a j ≠ 0 := by simp [a, c, Finset.prod_ne_zero_iff]
  have be j x m : block t d (C.data n) j x m = a j * block s d (C.data n) j x m := by
    have scaled (i) : L.scl (t i j) = c j i * L.scl (s i j) := by simp [c]
    simp only [block_eq, blockMon, scaled, mul_assoc, Pi.smul_apply, smul_eq_mul, mul_pow,
      Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum, fun i => (m i).property, a]
  have pn : 0 < (n:ℝ) := Nat.cast_pos.mpr (NeZero.pos _)
  have logeq j :
      (n:ℝ) * ∑ i, ((d j i:ℝ)/n) * (s i j - t i j) = log (L.av (a j)) := by
    rw [map_prod, log_prod, Finset.mul_sum]
    · refine Finset.sum_congr rfl (fun i _ => ?_)
      simp only [c, map_pow, map_div₀, L.av_scl, L.av_scl, ← exp_sub, log_pow,
        log_exp, ← mul_assoc, mul_div_cancel₀ _ pn.ne', neg_sub_neg]
    · simp [c]
  rw [← mul_le_mul_iff_right₀ pn, mul_add, Finset.mul_sum]
  simp_rw [logeq]
  rw [← WithBot.coe_le_coe, WithBot.coe_add]
  apply le_trans _ (show (C.stage n).val (block _ d <| C.data n) ≤ ↑(n * (C.body
      <| C.raw _).ord) from by
    rw [← C.ord_copies]
    apply (C.stage n).val_le_ord _ (C.stage_gen n) <| C.copies_sep n
    exact fun j m => (C.gen_raw n j id fun i => Leg.gen_power <| C.input_int ht j i).mem _)
  simpa only [(C.stage n).val_scale _ _ a na be] using add_le_add h le_rfl
end Scene
end

variable {L : PriceModel} {X I J : Type} {n : ℕ}
/-- Available scaled monomials. `pen` is the total penalty. -/
def Load [Fintype I] (M : Leg L X) (z : I → X → L.K) (pen : (I → ℕ) → ℝ) :=
  ∀ k, L.scl (pen k) • ∏ i, z i ^ k i ∈ M.space

namespace Load
variable [Fintype I] {M : Leg L X} {z : I → X → L.K} {pen : (I → ℕ) → ℝ}
section
variable (h : Load M z pen) {Y : Type} (p : Y → X)
include h
theorem comap :
    Load (M.comap p) (fun i => z i ∘ p) pen := fun k => by
      refine Leg.mem_comap.mpr ⟨_,h k,?_⟩
      ext
      simp [Finset.prod_apply]

theorem translate (hm : Monotone pen) {E}
    (hc : E.Closed) {y} (hy : ∀ i, y i - z i ∈ E.space) : Load (M+E) y pen := by
  intro k
  have e i := by
    simpa only [add_sub_cancel, mul_assoc, ← Fin.sum_univ_eq_sum_range] using
      add_pow (z i) (y i - z i) <| k i
  simp only [e, Fintype.prod_sum, Finset.smul_sum]
  apply Submodule.sum_mem
  intro m _
  rw [Finset.prod_mul_distrib, ← smul_mul_assoc]
  apply Submodule.mul_mem_mul <| L.shrink_scl (hm <| fun i => Nat.lt_succ_iff.mp (m i).isLt) <| h _
  exact hc.subring.prod_mem fun i _ => hc.mul_mem (hc.pow_mem (hy i) _) <| natCast_mem hc.subring _
end
end Load

def net [Fintype I] : (I → J → ℝ) → (J → (I → ℕ) → ℝ) → J → (I → ℕ) → ℝ :=
  fun s g j k => (∑ i, (k i:ℝ) * s i j) - g j k
theorem load_net [Fintype I] M (z : I → X → L.K)
    s g (j : J) :
    Load M z (net s g j) ↔
    ∀ k, L.scl (-g j k) • ∏ i, (L.scl (s i j) • z i) ^ k i ∈ M.space := forall_congr' fun k => by
        simp only [smul_pow, Finset.prod_smul, smul_smul]
        have h : L.av (L.scl (net s g j k)) = L.av (L.scl (-g j k) * ∏ i, L.scl (s i j) ^ k i) := by
          simp [net, sub_eq_add_neg, neg_add_rev, ← Finset.sum_neg_distrib, exp_add, exp_sum,
            ← exp_nat_mul]
        exact ⟨L.shrink h.ge, L.shrink h.le⟩

theorem tap_pi L {Y : I → Type} [Fintype I] [∀ i, Finite <| Y i] d :
    ∑ i, tap L d (fun x : ∀ i, Y i => x i) = tap L d id := by
  simp only [tap, ← view_join]
  exact congrArg _ <| OAI.NumberTheory.ExtendedRiemannHypothesis.View.ext fun _ _ _ =>
    ⟨fun h ha => funext (h · ha), fun h i ha => congrFun (h ha) i⟩

namespace Scene
variable (C : Scene L X I J)
/-- All the lifts: error coordinatewise at most `exp (-q)`. -/
def Near (q : ℝ) (w : Data L X I n) : Prop := ∀ x i r, L.av (w x i r - C.z i (x r)) ≤ exp (-q)
def err (w : Data L X I n) (r : Fin n) (i : I) := fun x => w x i r - C.z i (x r)

variable [Finite X]
theorem copies_base (n : ℕ) : copies C.base n = copies C.c n + tap L C.d id := by
  simp [copies, base, Finset.sum_add_distrib, tap_pi]

variable [Fintype I]
def plus (M : Leg L X) (w : Data L X I n) : Leg L (Fin n → X) :=
  copiesLeg M n + ∑ r, ∑ i, Leg.power L (C.err w r i)

variable {C} {s : I → J → ℝ}
variable {g : J → (I → ℕ) → ℝ} {q : ℝ} {w : Data L X I n}
def factor (L : PriceModel) (g : J → (I → ℕ) → ℝ) (j : J) (k : Fin n → I → ℕ) :=
  ∏ r, Units.mk0 (L.scl <| -g j (k r)) (L.scl_ne_zero _)
theorem Near.mem_plus (hw : C.Near q w) (hq : 0 < q) j M
    (h : Load M C.z <| net s g j) (hm : Monotone <| net s g j) k :
    (factor L g j k * entry s j w k ·) ∈ (C.plus M w).space := by
  let obs r i := fun x => w x i r
  rw [(by
    ext
    simp [factor, entry, obs, Finset.prod_apply, Finset.prod_mul_distrib] : (fun x => factor L .. *
      entry s j w ..) =
      ∏ r, L.scl (-g j <| k r) • ∏ i, (L.scl (s i j) • obs r i) ^ k r i), plus, copiesLeg, ←
        Finset.sum_add_distrib]
  refine Leg.prod_mem_sum _ fun r _ => (load_net ..).mp ?_ _
  apply (h.comap _).translate hm <| Leg.Closed.sum fun _ _ => Leg.closed_power ..
  intro i
  exact Finset.single_le_sum (fun i _ => Leg.nonneg _) (Finset.mem_univ i) <| Leg.mem_power fun x =>
    (hw ..).trans <| by simpa using hq.le

open Matrix
variable [Fintype J]
/-- Lift error budget per copy. -/
def budget (I : Type) [Fintype I] (d : Plane) (h : J → Plane) (q : ℝ) : ℝ :=
  ∑ j, ∑ _ : I, boseCost (dist d (h j)) q

variable [Costs] [Nonempty X]
theorem Near.plus_bound (hw : C.Near q w) (hq : 0 < q) (M : J → Leg L X) :
    (copies C.base n + ∑ j, (C.plus (M j) w).atSite (C.h j)).ord ≤
      n * ((C.body M).ord + budget I C.d C.h q) := by
  let T := tap L C.d (id : (Fin n → X) → _)
  have he : (T + ∑ j, ∑ r, ∑ i, (Leg.power L (C.err w r i)).atSite (C.h j)).FrameLE
      T (∑ j, ∑ _ : Fin n, ∑ _ : I, boseCost (dist C.d (C.h j)) q) := by
    refine frameLE_pay_sum _ _ fun j _ => frameLE_pay_sum _ _ fun r _ =>
      frameLE_pay_sum _ _ fun i _ =>
      wire_power (fun _ _ e => congrArg _ e) hq (fun x => hw x i r) _ _
  let B := copies C.base n + ∑ j, (copiesLeg (M j) n).atSite (C.h j)
  have hT : B + T = B := by
    simp only [B, T, C.copies_base, add_right_comm, add_assoc (copies C.c n), tap_add_self]
  have h := he id B ((C.copies_sep n).add_right _)
  rw [comap_id, comap_id, ← add_assoc, hT] at h
  simpa [plus, Leg.atSite_add, Leg.place_sum, Finset.sum_add_distrib, ← add_assoc, mul_add, ←
      C.ord_copies, B, budget, Finset.mul_sum] using h

variable [DecidableEq I]
def mat (L : PriceModel) (g : J → (I → ℕ) → ℝ) n (d : J → I → ℕ) j :
    GL (Keys n <| d j) L.K := dia (factor L g j <| parts ·)

end Scene
end

open Cone Real Matrix
open scoped BigOperators
variable {L : PriceModel} {X I J : Type} {n : ℕ}
/-- Isometries are nonexpanding. -/
theorem close_mul {K : Type} [Field K] {v : AbsoluteValue K ℝ} (hv : IsNonarchimedean v)
    {M : GL (Fin n) K} (hm : Iso v M) {x y : Fin n → K} {t : ℝ}
    (ht : 0 ≤ t) (h : ∀ r, v (x r - y r) ≤ t) (r : Fin n) :
    v ((M.val *ᵥ x) r - (M.val *ᵥ y) r) ≤ t := by
  rw [← Pi.sub_apply, ← mulVec_sub]
  unfold mulVec dotProduct
  refine av_sum_le hv ht (fun i _ => ?_)
  simpa [map_mul] using (mul_le_of_le_one_left (v.nonneg _) (hm.1 _ _)).trans (h i)

namespace Scene
variable [Finite X] (C : Scene L X I J)
/-- Any mixer induces an approximate symmetry on assignments. -/
def Symmetry (q : ℝ) (S : Subring L.K) : Prop :=
  ∀ (n : ℕ) (G : Mixers L.av S I n),
    ∃ e : Equiv.Perm (Fin n → X), copies C.base n ≤ (copies C.base n).comap e ∧
      ∀ x i r, L.av (((G.val i).val *ᵥ C.data n x i) r - C.data n (e x) i r) ≤ exp (-q)

variable {C} {q : ℝ} {S : Subring L.K} {w : Data L X I n} [Fintype I] [DecidableEq I]
theorem Symmetry.act (h : C.Symmetry q S) (hw : C.Near q w)
    s (d : J → I → ℕ) (G : Mixers L.av S ..) :
    ∃ w' : {w // C.Near q w}, ∃ e : Equiv.Perm _,
      (C.stage n |>.c.comap e).Sim L.int (C.stage n).c ∧
      ∀ j x, (block s d w).act (fun j => rep _ G.val) j x =
        block s d w'.val j (e x) := by
  obtain ⟨e,he,hg⟩ := h n G
  let m i := (G.val i).val
  let w' : Data L X I n := fun x i => m i *ᵥ w (e.symm x) i
  have ne : C.Near q w' := fun y i r => by
    obtain ⟨x,rfl⟩ := e.surjective y
    unfold w'
    rw [e.symm_apply_apply, ← sub_add_sub_cancel _ ((m i *ᵥ C.data n x i) r)]
    exact (L.ultra _ _).trans (max_le
      (close_mul L.ultra (G.2 i).1 (exp_pos _).le (hw x i) _) (hg x i r))
  have g := C.stage_gen n
  refine ⟨⟨w',ne⟩,e,(g.le_iff (g.comap e)).mp he,fun j x => ?_⟩
  simp [Lines.act, block_eq, rep_action, w', m, mulVec_smul]
end Scene

variable [Fintype I] [DecidableEq I] [NeZero n]
/-- Uniform-composition expected gain. -/
def mean (d : I → ℕ) (n : ℕ) [NeZero n] (g : (I → ℕ) → ℝ) : ℝ := 𝔼 m : Keys n d, g (parts m 0)
theorem expect_gain d (g : (I → ℕ) → ℝ) r :
    𝔼 m : Keys n d, g (parts m r) = mean d n g := by
  let σ := Equiv.swap 0 r
  let f (m : Keys ..) : Keys n d := fun i =>
    ⟨_, (Equiv.sum_comp σ _).trans (m i).property⟩
  apply Fintype.expect_equiv <| Function.Involutive.toPerm f fun m => funext fun i =>
    Subtype.ext <| funext fun r => by simp [f,σ]
  intro m
  rfl

namespace Scene
theorem lcd_mat (d : J → I → ℕ) (g : J → (I → ℕ) → ℝ) (j : J) :
    lcd L.av (mat L g n d j) / Fintype.card (Keys n (d j)) = n * mean (d j) n (g j) := by
  simp only [mat, lcd_dia, ← Fintype.expect_eq_sum_div_card, factor, sp_prod]
  simp [Finset.expect_sum_comm, sp, expect_gain]

variable [Finite X] [Nonempty X] [Fintype J] [Costs] [CharZero L.K]
variable {C : Scene L X I J} {s : I → J → ℝ} {d : J → I → ℕ}
def loss (n : ℕ) (d : I → ℕ) (a t w : ℝ) : ℝ := (∑ i, (3*a*d i - (n*t + d i / t) * w)) / n
theorem Good.gain {q ε a t : ℝ} (h : C.Good s ε n d) (hq : 0 < q) {S : Subring L.K} (hs : S ≤ L.int)
    (sym : C.Symmetry q S) (ha : 0 < a) (hu : ∃ x ∈ S, L.av x = exp (-a))
    {p : ℕ} (hp : p.Prime) (hl : L.av p < 1) (ht : 0 < t) (M : J → Leg L X) (g : J → (I → ℕ) → ℝ)
    (load : ∀ j, Load (M j) C.z (net s g j)) (hm : ∀ j, Monotone (net s g j)) :
    (C.body (C.raw s)).ord - ε +
      ∑ j, (mean (d j) n (g j) - loss n (d j) a t (log (L.av p))) ≤
    (C.body M).ord + budget I C.d C.h q := by
  have nw : C.Near q (C.data n) := by
    intro x i r
    simpa [data] using (exp_pos (-q)).le
  have b := (C.stage n).det
    (fun w : {w : Data L X I n // C.Near q w} => block s d w.val)
    (fun G : Mixers L.av S I n => fun j => rep (d j) G.val)
    (fun G j => rep_iso L.int (fun _ => Iff.rfl) _ _ (fun i => (G.2 i).1))
    (fun w G => sym.act w.2 s d G)
    _ (fun j => rep_span L.ultra (fun _ hx => hs hx) ha hu (d j) hp hl ht)
    (mat L g n d) ⟨_,nw⟩ h
    (fun w => by
      apply le_trans _ (WithBot.coe_le_coe.mpr (w.2.plus_bound hq M))
      refine (C.stage n).val_le_ord _ (C.stage_gen n) (C.copies_sep n) fun j m => ?_
      unfold mat
      simp only [Lines.act_dia]
      exact w.2.mem_plus hq j _ (load j) (hm j) (parts m))
  simp_rw [lcd_mat] at b
  have pn : 0 < (n:ℝ) := Nat.cast_pos.mpr (NeZero.pos _)
  rw [← mul_le_mul_iff_right₀ pn, mul_add, Finset.mul_sum]
  simpa only [mul_sub (n:ℝ) (mean _ n _), loss, mul_div_cancel₀ _ pn.ne'] using b
end Scene
end OAI.NumberTheory.Beal.Degree
end

public noncomputable section

namespace OAI.NumberTheory.Beal.Degree.Penalty
open Cone Body Real
open Prod (fst snd)
variable {L : PriceModel} {X Y : Type} [Finite X] [Finite Y]
theorem sep {r : Body L <| X × Y} (hr : r.Encodes fst) {c : Body ..} (hc : c.Sep) :
    r + c.comap snd |>.Sep := hr.add_right _ |>.pair <| hc.encodes_comap snd |>.add_left _

variable [Costs] [Nonempty X] [Nonempty Y] (A : Env X) (B : Env Y) in
/--
Decoupling. If a mixed body `r(x,y)` becomes `b(x)` upon tapping
`y` at some height, the joint price with `c(y)` dominates the
sum of prices of `b` and `c`.
-/
theorem decouple
    {b : Body L X} (hb : b.Sep) {c : Body L Y} (hc : c.Sep)
    {r : Body L (X × Y)} (hr : r.Encodes fst) (h : ℝ)
    (eq : r + tap L (up h) snd = b.comap fst + tap L (up h) snd) :
    b.cost A + c.cost B ≤ (r + c.comap snd).cost (A.prod B) :=
        ((A.prod B).typed_exists).elim fun I hI => (Costs.free_low hc I).elim fun d hd => by
      have sep' (u) : (r.shift u + c.comap snd).Sep := sep (hr.map _) hc
      have affine t (ht : t ≤ d-h) :
          (r.shift (up t) + c.comap snd).cost (A.prod B) = b.cost A + A.drift (up t) + c.cost B :=
              by
        have free w hs := hd (show (A.prod B).Typed I snd from hI.post _) w hs {up (h+t)}
          (by simpa [temp_up] using (show ∀ _s ∈ I, h+t ≤ d from fun _ _ => by linarith))
        rw [← Costs.cost_shift _ hb, ← Costs.cost_prod _ _ (hb.shift _) hc,
          ← free _ (sep' _), ← free _ ((hb.shift _).prod hc), taps_singleton,
          up_add, ← shift_tap, comap_shift, add_right_comm, ← add_shift, eq, add_shift,
          add_right_comm]
      let t := min (d-h) 0
      have slide := Costs.cost_slide (A.prod B)
        (((Slide.refl r).shift 0 (up (t+t))).add (.refl (c.comap snd)))
        (show (1/2:ℝ) ∈ Set.Icc 0 1 by constructor <;> norm_num)
        (sep' _) (sep' _) (sep' _)
      have drift : A.drift (up (t+t)) = A.drift (up t) + A.drift (up t) := by
        simpa only [one_smul, one_mul, up_add] using Costs.drift_mix A 1 1 (up t) (up t)
      rw [smul_zero, zero_add, ← up_mul, show 1/2*(t+t) = t by ring, shift_zero,
        affine t (min_le_left ..), affine (t+t) (add_le_of_nonpos_of_le (min_le_right ..)
          (min_le_left ..)), drift] at slide
      linarith only [slide]

private abbrev Integral (z : X → L.K) := ∀ x, L.av (z x) ≤ 1

variable {pen : ℕ → ℝ}
section
variable {z y : X → L.K}
/-- Translating the penalized series to `y` when raw powers of `y-z` are present. -/
private theorem translate (hz : Integral z) (hy : Integral y)
    (h0 : pen 0 = 0) (hm : Monotone pen) :
    Leg.power L (y-z) + Leg.series L y pen ≤ Leg.series L z pen + Leg.power L (y-z) := by
  let p := fun k : Unit → ℕ => pen (k ())
  have ld : Load (Leg.series L z pen) (fun _ => z) p := by
    intro k
    simpa [p] using (Leg.gen_series hz h0 hm).mem (k ())
  have tr := ld.translate (fun _ _ h => hm (h ())) (Leg.closed_power L (y-z))
    (fun _ => Leg.mem_power (fun x => L.int.sub_mem (hy x) (hz x)))
  rw [add_comm]
  have le : Leg.series L y pen ≤ Leg.series L z pen + Leg.power L (y-z) :=
    (Leg.gen_series hy h0 hm).le fun k => by simpa [p] using tr (fun _ => k)
  exact (add_le_add le le_rfl).trans
    (by simpa only [add_assoc] using add_le_add le_rfl (Leg.closed_power ..).le)

/-- With y latched, powers of z are equivalent to powers of y-z. -/
private theorem latch (hz : Integral z) (hy : Integral y)
    {E : Leg L X} (hc : E.Closed) (he : y ∈ E.space) :
    Leg.power L (y-z) + E = Leg.power L z + E := by
  have le {w} (hw : Integral w) : Leg.power L (y-w) + E ≤ Leg.power L w + E := by
    have h := (Leg.closed_power L w).add hc
    exact h.add_le (h.power_le (Submodule.sub_mem _ (Leg.le_add_right _ _ he)
      (Leg.le_add_left _ _ (Leg.mem_power hw)))) (Leg.le_add_right ..)
  have hi : Integral (y-z) := fun x => L.int.sub_mem (hy x) (hz x)
  exact le_antisymm (le hz) (by simpa using le hi)
end

/-- Transfer from model `y` to target `z`. The translate `y-z` must be
realized up to high precision by a permutation of `y` (depending on `z`).
The model penalty-price drop covers the target price drop, up to an error wire. -/
theorem transfer [Costs] [Nonempty X] [Nonempty Y]
    A S {c} (hc : c.Sep)
    {z : X → L.K} (hz : ∀ x, L.av (z x) ≤ 1) (ht : A.Typed S z)
    {y} (hy : ∀ x, L.av (y x) ≤ 1) (h0 : pen 0 = 0) (hm : Monotone pen)
    {b} (hb : 0 < b) (σ : L.K → Equiv.Perm Y)
    (hp : ∀ x v, L.av (y v - z x - y (σ (z x) v)) ≤ exp (-b)) d h :
    (c + (Leg.series L z 0).atSite (up h)).cost A +
      (tap L d id + (Leg.series L y pen).atSite (up h)).cost (.atom S Y) ≤
    (c + (Leg.series L z pen).atSite (up h) + tap L d z).cost A +
      (tap L d id + (Leg.power L y).atSite (up h)).cost (.atom S Y) +
      boseCost (dist d <| up h) b := by
  rw [Leg.series_zero_pen hz]
  let mix := y ∘ snd - z ∘ fst
  let r := c.comap fst + (Leg.power L mix).atSite (up h)
  have hr : r.Encodes fst := (hc.encodes_comap fst).add_right _
  have iz : Integral (z ∘ (fst : X × Y → _)) := fun _ => hz _
  have iy : Integral (y ∘ (snd : X × Y → _)) := fun _ => hy _
  refine (decouple _ _ (hc.add_right _) ((sep_tap _).add_right _) hr h ?_).trans ?_
  · simp only [r, mix, comap_add, Leg.comap_atSite, Leg.comap_power hz,
      add_assoc, add_assoc, ← Leg.tap_atSite, ← Leg.atSite_add, ← Leg.atSite_add,
      latch iz iy (Leg.closed_tap _) ⟨iy,fun _ _ => congrArg y⟩]
  let e := Equiv.prodCongrRight (fun x => σ (z x))
  let A' := A.prod (.atom S Y)
  have iso : A'.IsIso A' e := fun I ⟨x,v⟩ ⟨x',v'⟩ => by
    simp only [A', Env.prod_rel, Env.atom_rel, e, Equiv.prodCongrRight_apply]
    exact and_congr_right fun h =>
      imp_congr_right fun hl => by rw [ht.mono hl h, EmbeddingLike.apply_eq_iff_eq]
  rw [← Costs.cost_prod _ _ ((hc.add_right _).add_right _) ((sep_tap _).add_right _),
    ← Costs.cost_iso iso (((hc.add_right _).add_right _).prod ((sep_tap _).add_right _))]
  refine FrameLE.cost ?_ _ (sep hr ((sep_tap _).add_right _))
    ((((hc.add_right _).add_right _).prod ((sep_tap _).add_right _)).comap e.injective)
  rw [comap_add, comap_add, comap_comap, comap_comap, show fst ∘ e = fst from rfl]
  simp only [r, comap_add, comap_tap, Function.id_comp, Leg.comap_atSite,
    Leg.comap_power hy, Leg.comap_series hy h0 hm, Leg.comap_series hz h0 hm]
  rw [add_assoc, add_assoc, add_assoc]
  refine FrameLE.add_left ?_ _
  let key u := (z (fst u), snd (e u))
  let y' := y ∘ (snd ∘ e)
  let err := mix - y'
  have recovers u v (h : key u = key v) : snd u = snd v := by
    obtain ⟨hx,hv⟩ := Prod.mk.inj h
    change σ _ _ = σ _ _ at hv
    rwa [hx, EmbeddingLike.apply_eq_iff_eq] at hv
  have err_small : ∀ u, L.av (err u) ≤ exp (-b) := fun _ => hp _ _
  have err_key u v (h : key u = key v) : err u = err v := by
    simp only [err,mix,y',Pi.sub_apply,Function.comp_apply,recovers u v h,
      (Prod.mk.inj h).1,(Prod.mk.inj h).2]
  rw [add_left_comm, ← add_assoc (tap L d (z ∘ fst)), ← tap_pair,
    add_left_comm ((Leg.series L (z ∘ fst) pen).atSite _)]
  refine ((wire_power err_key hb err_small d (up h)).add_right _).sandwich ?_ le_rfl
  rw [add_assoc]
  refine add_le_add (tap_mono _ _ recovers) ?_
  rw [add_left_comm ((Leg.power L err).atSite _)]
  simp only [← Leg.atSite_add]
  apply Leg.atSite_mono
  refine (translate iz iy h0 hm).trans (add_le_add le_rfl ?_)
  rw [show y ∘ snd - z ∘ fst = err + y' from (sub_add_cancel ..).symm]
  exact Leg.power_add_le (fun u => (err_small u).trans (by simpa using hb.le)) (fun _ => hy _)
end OAI.NumberTheory.Beal.Degree.Penalty
