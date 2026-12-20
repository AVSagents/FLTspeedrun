module -- Revised for ShortFLT4, adapted from OpenAI.
public import OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Mask
public import OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchCrossing
public import OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Extension
public import OAI.NumberTheory.Transcendence.Schanuel.Cube.Geodesic

/-!
# A bounded integer test obstruction for arithmetic tensor prices

Assume every price is a tree metric. Then short probes cannot separate
the crossing from a small set of words made of the two side pairings.
The mask normal form makes each word a square contraction with entries
in {0,1}, contradicting NoCrossing.
-/

noncomputable section

namespace OAI.NumberTheory.Transcendence.Schanuel.TensorPrice

open Tensor Tensor.WireGeometry Tensor.Diagonal Tensor.Diagonal.Crossing
open scoped Classical Pointwise
open Filter Topology
namespace Square

abbrev S := Fin 4
abbrev bridge (a b : S) := (Raw.edge ℚ a b (Fin 2)).obj
abbrev Side₁ := bridge 0 1 * bridge 2 3
abbrev Side₂ := bridge 0 3 * bridge 2 1
abbrev diagonal := (Raw.edge ℚ (0 : S) 2 (Fin 2)).prod (Raw.edge ℚ (1 : S) 3 (Fin 2))
abbrev cross := diagonal.obj
def stock : Set (Obj ℚ S) := {Side₁, Side₂}

lemma live : Live stock :=
  ⟨Side₁, .inl rfl, mul_ne_zero (Raw.edge_ne ℚ _ _ (Fin 2)) (Raw.edge_ne ℚ _ _ (Fin 2))⟩

/-- A product of masked packets is itself a masked packet. -/
private lemma mask_mul {a b r s : Raw ℚ S} (h : Mask a r) (g : Mask b s) :
    Mask (a.prod b) (r.prod s) := by
  let := Fintype.ofFinite a.X
  let := Fintype.ofFinite b.X
  obtain ⟨i, hi, zi, ei⟩ := h
  obtain ⟨j, hj, zj, ej⟩ := g
  refine ⟨fun x => i (x.1.1, x.2.1) * j (x.1.2, x.2.2),
    (hi.tmul hj).pull (M := (a.prod b).lay.prod (r.prod s).lay)
      (f := fun x => ((x.1.1,x.2.1),(x.1.2,x.2.2))) (fun _ _ _ h => ⟨⟨h.1.1,h.2.1⟩,⟨h.1.2,h.2.2⟩⟩),
          ?_, ?_⟩
  · rintro ⟨⟨u,v⟩,x,y⟩
    rcases zi (u,x) with h|h <;> rcases zj (v,y) with k|k <;> simp [h,k]
  · rintro ⟨x,y⟩
    change r.val x * s.val y = ∑ᶠ u : a.X × b.X, a.val u.1 * b.val u.2 *
      ((i (u.1,x) * j (u.2,y) : ℤ):ℚ)
    rw [ei, ej, finsum_eq_sum_of_fintype, finsum_eq_sum_of_fintype,
      finsum_eq_sum_of_fintype, Fintype.sum_prod_type, Finset.sum_mul]
    exact Finset.sum_congr rfl fun u _ => by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun v _ => by rw [Int.cast_mul]; ring

private lemma mask_iso {a b r s : Raw ℚ S} (h : Mask a b)
    (hs : s.obj = b.obj) (hr : r.obj = a.obj) (hn : r.obj ≠ 0) : Mask r s := by
  by_cases hz : s.obj = 0
  · refine ⟨fun _ => 0, Layout.pure_const _ _, fun _ => .inl rfl, fun i => ?_⟩
    simp [Raw.obj_zero.mp hz]
  let := Fintype.ofFinite a.X
  let := Fintype.ofFinite r.X
  obtain ⟨e, he, ve⟩ := Raw.iso_of hr hn
  obtain ⟨f, hf, vf⟩ := Raw.iso_of hs hz
  obtain ⟨k, hk, h01, val⟩ := h
  refine ⟨fun x => k (e x.1, f x.2), hk.pull (fun i _ _ h => ⟨he i h.1, hf i h.2⟩),
    fun x => h01 _, fun x => ?_⟩
  rw [vf,val, finsum_eq_sum_of_fintype,finsum_eq_sum_of_fintype]
  simpa only [ve] using (e.sum_comp (fun i => a.val i * (k (i, f x) : ℚ))).symm

def masked (n : ℕ) (x : Obj ℚ S) :=
  ∃ a b : Raw ℚ S, a.obj ∈ stock^n ∧ b.obj = x ∧ Mask a b

def alphabet : Alpha ℚ S := {p | masked p.1 p.2}

lemma receives : Receives alphabet stock := by
  intro m _ x hx
  obtain ⟨r,rfl⟩ := x.exists_rep
  refine ⟨r,rfl,fun n _ s h => ⟨r.power n,s,?_,rfl,h⟩⟩
  rw [Raw.power_obj, pow_mul]
  exact Set.pow_mem_pow hx

lemma masked_word {n : ℕ} {x : Obj ℚ S} (h : x ∈ Words alphabet n) : masked n x := by
  refine word_induction h ?_ (fun _ _ _ e => e) ?_
  · refine ⟨.one ℚ S,.one ℚ S,by simp,rfl,fun _ => 1,Layout.pure_const _ _,
      fun _ => .inr rfl, ?_⟩
    simp [Raw.one,Raw.of,finsum_eq_sum_of_fintype]
  · rintro m _ n _ ⟨a,b,ha,rfl,hb⟩ ⟨c,d,hc,rfl,hd⟩
    refine ⟨a.prod c,b.prod d, ?_,rfl,mask_mul hb hd⟩
    rw [pow_add]
    exact Set.mul_mem_mul ha hc

abbrev pair (a b c d : S) (n : ℕ) :=
  (Raw.edge ℚ a b (Label n)).prod (Raw.edge ℚ c d (Label n))
abbrev target (n) := pair 0 2 1 3 n
abbrev bdry (u v) := (pair 0 1 2 3 u).prod (pair 0 3 2 1 v)

lemma pair_power {a b c d : S} (n : ℕ) :
    (bridge a b * bridge c d) ^ n = (pair a b c d n).obj := by
  let e : (Fin n → Fin 2) ≃ Label n := Fintype.equivOfCardEq (by simp [Label])
  simp only [pair, bridge, Raw.prod_obj, mul_pow, Raw.edge_pow, Raw.edge_equiv ℚ _ _ e]

private lemma stock_split {x : Obj ℚ S} {n : ℕ} (h : x ∈ stock^n) :
    ∃ u v, u + v = n ∧ x = Side₁^u * Side₂^v := by
  induction n generalizing x with
  | zero => exact ⟨0,0,rfl, by simpa using h⟩
  | succ n ih =>
    rw [pow_succ] at h
    obtain ⟨a,ha,b,hb,rfl⟩ := h
    obtain ⟨u,v,rfl,rfl⟩ := ih ha
    rcases hb with rfl | hb
    · exact ⟨u+1,v,by omega,by rw [pow_succ, mul_right_comm]⟩
    · obtain rfl : b = Side₂ := hb
      exact ⟨u,v+1,by omega,by simp [pow_succ,mul_assoc]⟩

abbrev X (n : ℕ) := (Label n × Label n) × Label n × Label n

lemma direct {n : ℕ} {f : X n → ℚ} (h : masked n (Raw.of (target n).lay f).obj) :
    ∃ u v, u+v = n ∧ Mask (bdry u v) (Raw.of (target n).lay f) := by
  obtain ⟨a,b,ha,hb,m⟩ := h
  obtain ⟨u,v,e,r⟩ := stock_split ha
  refine ⟨u,v,e,mask_iso m hb.symm ?_ ?_⟩
  · rw [r, Side₁,Side₂,pair_power,pair_power]
    rfl
  · simp [bdry,pair]

variable {u v n : ℕ}

abbrev diag (i j : Label u) (a b : Label v) : (bdry u v).X :=
  (((i,i),(j,j)),((b,b),(a,a)))

abbrev same (t : Label n) : X n := ((t,t),(t,t))

private lemma diag_sum (f : (bdry u v).X → ℚ) :
    ∑ y : (bdry u v).X, (bdry u v).val y * f y =
      ∑ i, ∑ j, ∑ a, ∑ b, f (diag i j b a) := by
  change ∑ y, (wire _ ℚ y.1.1 * wire _ ℚ y.1.2 *
    (wire _ ℚ y.2.1 * wire _ ℚ y.2.2)) * f y = _
  simp only [Fintype.sum_prod_type, mul_assoc, ← Finset.mul_sum]
  simp [wire, diag]

/-- A pure zero-one mask factors into local zero-one masks by taking supports. -/
private lemma factor_mask {J : Type} {L : Layout S J} {k : J → ℤ}
    (h : L.Pure k) (h01 : ∀ x, k x = 0 ∨ k x = 1) :
    ∃ g : S → J → ℤ, (∀ i, L.At i (g i)) ∧ (∀ i x, |g i x| ≤ 1) ∧
      ∀ x, k x = ∏ i, g i x := by
  obtain ⟨f,hf,eq⟩ := h.factor_all
  refine ⟨fun i x => if f i x = 0 then 0 else 1,
    fun i x y h => by simp [hf i x y h], fun i x => by simp; split <;> simp, ?_⟩
  intro x
  rcases h01 x with z|z
  · have hz := (eq x).symm.trans z
    obtain ⟨i,hi,hu⟩ := Finset.prod_eq_zero_iff.mp hz
    rw [z]
    exact (Finset.prod_eq_zero (f := fun j => if f j x = 0 then (0:ℤ) else 1) hi
        (ite_eq_left hu)).symm
  · refine z.trans (Finset.prod_eq_one (fun i hi => ite_eq_right fun hn => ?_)).symm
    exact one_ne_zero
        (z.symm.trans ((eq x).trans (Finset.prod_eq_zero (f := fun j => f j x) hi hn)))

def rel (t : Term n) (x : X n) := t.contract x.1.1 x.2.1 x.1.2 x.2.2

/-- Contracting the mask with a stock word leaves four tables and two
pairs of summed labels. Each vertex can see only its incident labels. -/
lemma represent {f : X n → ℚ} (h : masked n (Raw.of (target n).lay f).obj) :
    ∃ t : Term n, ∀ x, f x = (rel t x:ℚ) := by
  obtain ⟨u,v,e,k,hk,h01,hval⟩ := direct h
  obtain ⟨g, hg, small, hprod⟩ := factor_mask hk h01
  let G (s : S) : Table n u v := fun x i a => g s (diag i i a a,same x)
  refine ⟨⟨u,v,e.le,G 0,G 1,G 2,G 3,fun _ _ _ => small 0 _,fun _ _ _ => small 1 _,
    fun _ _ _ => small 2 _,fun _ _ _ => small 3 _⟩, fun x => ?_⟩
  have r : f x = ∑ᶠ y, (bdry u v).val y * (k (y,x) : ℚ) := hval x
  rw [r, finsum_eq_sum_of_fintype, diag_sum (fun y => (k (y,x) : ℚ))]
  simp only [rel,Term.contract,Int.cast_sum]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  rw [hprod, Fin.prod_univ_four]
  congr 1
  simp only [G]
  refine congrArg₂ (· * ·) (congrArg₂ (· * ·) (congrArg₂ (· * ·) ?_ ?_) ?_) ?_
  all_goals apply hg; simp +decide [diag,same,bdry,target,pair,Raw.prod,Raw.of,Raw.edge,Layout.wire]

lemma bridge_ne {a b : S} : bridge a b ≠ 0 := Raw.edge_ne _ _ _ _
lemma buy (h : ∀ p : Price ℚ S, ¬ NonTree p.d) : AsymptoticSpan cross stock := by
  refine AsymptoticOrder.buy (AsymptoticOrder.of_prices {cross} stock (Set.finite_singleton _) ?_
    ((Set.finite_singleton _).insert _) live ?_) rfl
  · exact ⟨cross, rfl, mul_ne_zero bridge_ne bridge_ne⟩
  rintro p _ (rfl : _ = cross)
  have pair (a b c d : S) : p (bridge a b * bridge c d) = p.d a b + p.d c d :=
    p.mul bridge_ne bridge_ne
  have g : p cross ≤ max (p Side₁) (p Side₂) := by
    unfold cross diagonal Side₁ Side₂
    rw [Raw.prod_obj, pair, pair, pair]
    exact le_of_not_gt fun e => h p ⟨0,2,1,3,e⟩
  rcases le_max_iff.mp g with g|g
  · exact ⟨Side₁, .inl rfl, g⟩
  · exact ⟨Side₂, .inr rfl, g⟩

private def Y {n : ℕ} (x : X n) : ℤ := if x.1.1 = x.1.2 ∧ x.2.1 = x.2.2 then 1 else 0

private lemma target_val {n : ℕ} (x : X n) : (target n).val x = (Y x:ℚ) := by
  change wire _ ℚ x.1 * wire _ ℚ x.2 = _
  by_cases h : x.1.1 = x.1.2 <;> by_cases g : x.2.1 = x.2.2 <;> simp [Y,wire,h,g]

private lemma small_card {n D N : ℕ} (hD : 0 < D) (hn : 2*D ≤ n)
    (h : (N:ℝ) ≤ 2^((1/(2*(D:ℝ)))*n)) : N ≤ 2^(n/D) := by
  suffices he : 1 / (2*(D:ℝ)) * n ≤ ↑(n/D) by
    have := h.trans (Real.rpow_le_rpow_of_exponent_le (by norm_num) he)
    rw [Real.rpow_natCast] at this
    exact_mod_cast this
  rw [one_div, inv_mul_eq_div, div_le_iff₀ (by positivity)]
  have x := Nat.mod_lt n hD
  have y := Nat.mod_add_div n D
  rw [← mul_assoc, mul_comm _ (2:ℝ), mul_assoc, mul_comm _ (D:ℝ)]
  exact_mod_cast (show n ≤ 2 * (D * (n / D)) by omega)

private lemma to_rule (h : AsymptoticSpan cross stock) :
    CrossingRule := by
  intro A D hD
  obtain ⟨B,_,sub,bought⟩ := h.mask live receives ((A:ℝ)+1) (by positivity)
    (1/(2*(D:ℝ))) (by positivity)
  filter_upwards [bought, eventually_ge_atTop (2*D)] with n tk hn
  rw [one_mul, zero_add] at tk
  have he : (target n).obj = cross^n := (pair_power (a:=0) (b:=2) (c:=1) (d:=3) n).symm
  obtain ⟨W,card,mem,test⟩ := tk (X n) (target n).lay (target n).val he
  choose t eq using fun i : W => represent (n:=n) (f:=i.val)
    (masked_word (words_mono sub (mem _ i.property)))
  let e := (Fintype.equivFin (↥W)).symm
  refine ⟨_, fun j => t (e j), ?_, ?_⟩
  · rw [Fintype.card_coe]
    exact small_card hD hn card
  intro U inst a b c d f hf hz
  let φ (u : U) : X n := ((a u,c u),(b u,d u))
  let g (x : X n) := ∑ u, if φ u = x then f u else 0
  have pairSum (v : X n → ℤ) : ∑ x, g x * v x = ∑ u, f u * v (φ u) := by
    simp only [g, Finset.sum_mul, ite_mul, zero_mul]
    rw [Finset.sum_comm]
    simp
  have hsize (x) : ShortEntry (((A:ℝ)+1)*n) (g x:ℚ) := by
    have hbound : |g x| ≤ 2^(A*n) :=
      (Finset.abs_sum_le_sum_abs ..).trans ((Finset.sum_le_sum (fun i _ => by
        split <;> simp)).trans hf)
    refine ShortEntry.int _ (le_trans (show |(g x:ℝ)| ≤ 2^(A*n) by exact_mod_cast hbound) ?_)
    rw [← Real.rpow_natCast]
    apply Real.rpow_le_rpow_of_exponent_le (by norm_num)
    push_cast
    nlinarith
  have annih (i : W) : ∑ x, g x * rel (t i) x = 0 := by
    obtain ⟨j,rfl⟩ := e.surjective i
    rw [pairSum]
    exact hz j
  have htarget := test (fun x => g x) hsize (fun w hw => by
    rw [show w = (fun x => (rel (t ⟨w,hw⟩) x:ℚ)) from funext (eq ⟨w,hw⟩)]
    simpa only [Int.cast_sum,Int.cast_mul,Int.cast_zero] using
      congrArg (Int.cast : ℤ → ℚ) (annih ⟨w,hw⟩))
  change ∑ x, (g x:ℚ) * (target n).val x = 0 at htarget
  change ∑ u, f u * Y (φ u) = 0
  rw [← pairSum]
  apply Int.cast_injective (α := ℚ)
  push_cast
  refine Eq.trans (Finset.sum_congr rfl fun x _ => ?_) htarget
  exact congrArg ((g x:ℚ) * ·) (target_val x).symm

lemma nonTree [NoCrossing] :
    ∃ p : Price ℚ S, NonTree p.d := by
  by_contra! h
  exact NoCrossing.impossible (to_rule (buy h))

end Square

lemma plane [NoCrossing] [PriceGeometry] (K : Type) [Field K] [CharZero K] :
    ∃ q : Price K Plane, q.d = dist := by
  obtain ⟨p,h⟩ := Square.nonTree
  have : Cube.Geodesic.Geometry ℚ := ⟨wirelaws (Rat.castHom ℂ), Price.compact, stretch⟩
  obtain ⟨u,e⟩ := Cube.Geodesic.plane p h
  obtain ⟨q,g⟩ := extend_field (Rat.castHom K) u
  exact ⟨q, (extended_d _ u q g).trans e⟩

public theorem of_estimates [NoCrossing] [PriceGeometry] :
    Laws where
  splice := splice
  compare := AsymptoticOrder.of_prices
  wirelaws := wirelaws
  stretch := stretch
  plane K := plane K
  compact := Price.compact
  lift := extend_field
  profile := profile
  summation p := p.summation
  wire p a b _ := p.edge a b
  label p := fun g _ => p.label g
  width_mono p := fun _ _ => p.width_mono
  d_width p := p.d_width
  width_star p := p.width_star
  cost p r := p.cost r
  colocate := Price.colocate
  move := Price.move

end OAI.NumberTheory.Transcendence.Schanuel.TensorPrice
