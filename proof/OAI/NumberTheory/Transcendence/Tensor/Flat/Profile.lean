module -- Revised for ShortFLT6, adapted from OpenAI.

public import OAI.NumberTheory.Transcendence.Tensor.Flat.Defs
public import OAI.NumberTheory.Transcendence.Tensor.Price.Sums

/-!
# Tensor-price profiles

We need the full family of ordinary flat prices for transfer in
EP (e and π). As an intermediate object, we use profiles that
needn't pay full price for wires. They transparently allow compactness
arguments.

The price construction supplies exact selector scaling and sharp
summation on a fixed finite set of sites. These give the crude sum
bound and exact shared-label price used by the common direct-sum
argument in `ExtendedRiemannHypothesis/Price/Direct`.
-/

@[expose] public section
noncomputable section

namespace OAI.NumberTheory.Transcendence.Tensor.Flat

open Filter Topology
open scoped Classical

abbrev sh (s : Finset Plane) (I : Type) := Layout.shared (fun x : s => x.val) I

/-- Exponential units (base two). We test only nonempty finite formats. -/
structure Profile where
  ρ {X : Type} (L : Layout Plane X) (T : X → ℂ) : ℝ
  nonneg {X} [Finite X] [Nonempty X] (L : Layout Plane X) (T) : 0 ≤ ρ L T
  zero {X} [Finite X] [Nonempty X] (L : Layout Plane X) : ρ L 0 = 0
  mono {X Y} [Finite X] [Nonempty X] [Finite Y] [Nonempty Y]
    {L : Layout Plane X} {M : Layout Plane Y} {T U} :
    L.Res T M U → ρ M U ≤ ρ L T
  prod {I} [Fintype I] {X : I → Type} [∀ i, Finite (X i)] [∀ i, Nonempty (X i)]
    (L : ∀ i, Layout Plane (X i)) (T) :
    ρ (Layout.pi L) (tpi T) = ∏ i, ρ (L i) (T i)
  mul {X Y} [Finite X] [Nonempty X] [Finite Y] [Nonempty Y]
    (L : Layout Plane X) (M : Layout Plane Y) (T U) :
    ρ (L.prod M) (tmul T U) = ρ L T * ρ M U
  overhead : Finset Plane → ℝ
  overhead_nn (s) : 0 ≤ overhead s
  sh_eq_exp (s) (I : Type) [Finite I] [Nonempty I] :
    ρ (sh s I) (shared _ _ ℂ) = 2 ^ (overhead s * bits I)
  sum {X I} [Finite X] [Nonempty X] [Fintype I] [Nonempty I]
    {L : Layout Plane X} {s : Finset Plane} (h : L.supp ⊆ s) (t : I → X → ℂ) :
    ∃ i, ρ L (∑ i, t i) ≤ ρ L (t i) * 2 ^ (overhead s * bits I)

namespace Profile

variable (v : Profile)

variable {X Y : Type} [Finite X] [Nonempty X] [Finite Y] [Nonempty Y]
  {L : Layout Plane X} {M : Layout Plane Y} {T : X → ℂ} {U : Y → ℂ}

lemma pull {f : Y → X} (hf : M.Local L f) (h : ∀ y, U y = T (f y)) : v.ρ M U ≤ v.ρ L T := by
  rw [funext h]
  exact v.mono (Layout.res_pull _ hf)

lemma equiv (e : Y ≃ X) (hf : M.Local L e) (h : ∀ y, U y = T (e y)) : v.ρ M U = v.ρ L T :=
  le_antisymm (v.pull hf h) (v.pull hf.symm (fun x => by rw [h, e.apply_symm_apply]))

lemma pow (L : Layout Plane X) (T) (n : ℕ) :
    v.ρ (L.pow n) (tpow T n) = v.ρ L T ^ n :=
  (v.prod _ _).trans (by simp)

lemma pure_le (h : M.Pure U) (hne : T ≠ 0) : v.ρ M U ≤ v.ρ L T := by
  obtain ⟨x, hx⟩ : ∃ x, T x ≠ 0 := not_forall.mp (fun h => hne (funext h))
  simpa only [← mul_assoc, mul_inv_cancel₀ hx, one_mul] using
    v.mono (Layout.res_pull_mul T (M.local_const L x) ((M.pure_const (T x)⁻¹).mul h))

lemma one_le (L : Layout Plane X) (h : T ≠ 0) : 1 ≤ v.ρ L T := by
  rw [← pow_zero (v.ρ L T), ← v.pow]
  exact v.pure_le (((L.pow 0).pure_const 1).congr (fun x => by simp)) h

lemma le_one (h : L.Pure T) : v.ρ L T ≤ 1 := by
  rw [← pow_zero (v.ρ L T), ← v.pow]
  apply v.pure_le h
  intro hz
  simpa using congrFun hz (Classical.arbitrary _)

lemma smul_le (L : Layout Plane X) (T) (c : ℂ) : v.ρ L (c • T) ≤ v.ρ L T := by
  rw [show c • T = fun x => T x * c from funext (fun x => mul_comm ..)]
  exact v.mono (Layout.res_mul T (L.pure_const c))

def log (L : Layout Plane X) (T : X → ℂ) := Real.logb 2 (v.ρ L T)

lemma shared_ne (J I : Type) [Nonempty I] : shared J I ℂ ≠ 0 := fun h => by
  simpa [shared] using congrFun h (fun _ => Classical.arbitrary I)

/-! ### Sharp sum bounds -/

lemma le_of_slow (I : Type) [Finite I] {x y c : ℝ} (hy : 0 ≤ y) (hc : 0 ≤ c)
    (h : ∀ n : ℕ, x ^ n ≤ y ^ n * 2 ^ (c * bits (I → Fin (n + 1)))) : x ≤ y := by
  have lim : Tendsto (fun ε : ℝ => y * (2:ℝ) ^ (c * ε)) (𝓝[>] 0)
      (𝓝 (y * (2:ℝ) ^ (c * (0:ℝ)))) :=
    tendsto_const_nhds.mul (tendsto_const_nhds.rpow
      (tendsto_const_nhds.mul nhdsWithin_le_nhds) (.inl (by norm_num)))
  rw [mul_zero, Real.rpow_zero, mul_one] at lim
  apply ge_of_tendsto lim
  filter_upwards [self_mem_nhdsWithin] with ε hε
  obtain ⟨n, hn, he⟩ := ((eventually_gt_atTop 0).and
    (eventually_bits_types I (show 0 < ε from hε))).exists
  refine le_of_pow_le_pow_left₀ hn.ne' (by positivity) ((h n).trans ?_)
  rw [mul_pow, ← Real.rpow_mul_natCast (by norm_num : (0:ℝ) ≤ 2), mul_assoc]
  gcongr
  norm_num

variable {I : Type} [Fintype I] {n : ℕ}

abbrev word (t : I → X → ℂ) (f : Fin n → I) := tpi (fun j => t (f j))

omit [Finite X] [Nonempty X] in
lemma pow_words (t : I → X → ℂ) (n : ℕ) :
    tpow (∑ i, t i) n = ∑ f, word t f := by
  funext x
  simp [word, Fintype.prod_sum]

end Profile

/-! ### Dropping labels -/

section

variable {K : Type} [CommSemiring K] {s t : Finset Plane} {I : Type} [Fintype I]
  {a b : Plane}

/-- A special restriction by pushforward, useful also for integral
kernels with controlled error amplification. -/
def Push {X Y : Type} [Fintype X] [Fintype Y]
    (L : Layout Plane X) (T : X → K) (M : Layout Plane Y) (U : Y → K) : Prop :=
  ∃ f, L.Local M f ∧ ∀ g : Y → K, ∑ x, T x * g (f x) = ∑ y, U y * g y

namespace Push

variable {X Y : Type} [Fintype X] [Fintype Y] {L : Layout Plane X} {M : Layout Plane Y}
  {T : X → K} {U : Y → K}

lemma formula (h : Push L T M U) [DecidableEq Y] :
    ∃ f, L.Local M f ∧ ∀ y, U y = ∑ x, T x * (if f x = y then 1 else 0) := by
  obtain ⟨f, hf, e⟩ := h
  exact ⟨f, hf, fun y => by simpa using (e (fun z => if z = y then 1 else 0)).symm⟩

lemma res (h : Push L T M U) : L.Res T M U := by
  obtain ⟨_, hf, e⟩ := h.formula
  rw [Layout.res_iff]
  exact ⟨_, Layout.pure_eq (hf.comp (L.local_fst M)) (L.local_snd M), e⟩

lemma sh_drop (h : t ⊆ s) (ht : t.Nonempty) :
    Push (sh s I) (shared _ _ K) (sh t I) (shared _ _ K) := by
  have := ht.to_subtype
  have := (ht.mono h).to_subtype
  refine ⟨fun x i => x ⟨_, h i.property⟩, fun _ _ _ r i e => r _ e, fun g => ?_⟩
  rw [Layout.sum_shared_mul (fun x : s → I => g (fun i => x ⟨_, h i.property⟩)),
      Layout.sum_shared_mul]

lemma wire_mul (g : I × I → K) : ∑ x, wire I K x * g x = ∑ i, g (i, i) := by
  simp [Fintype.sum_prod_type, wire]

lemma sh_wire (ha : a ∈ s) (hb : b ∈ s) :
    Push (sh s I) (shared _ _ K) (Layout.wire a b I) (wire I K) := by
  have : Nonempty (↥s) := ⟨⟨a, ha⟩⟩
  refine ⟨fun x => (x ⟨_, ha⟩, x ⟨_, hb⟩), fun _ _ _ r => ⟨r ⟨_, ha⟩, r ⟨_, hb⟩⟩, fun g => ?_⟩
  rw [Layout.sum_shared_mul (fun x : s → I => g (x ⟨_, ha⟩, x ⟨_, hb⟩)), wire_mul]

lemma wire_sh (a b : Plane) :
    Push (Layout.wire a b I) (wire I K) (sh {a, b} I) (shared _ _ K) := by
  refine ⟨fun x i => if i.val = a then x.1 else x.2, ?_, fun g => ?_⟩
  · intro z x y r i e
    have h : i.val = a ∨ i.val = b := by
      simpa only [Finset.mem_insert, Finset.mem_singleton] using i.property
    dsimp only
    split

    · exact r.1 (e.trans ‹_›)
    · exact r.2 (e.trans (h.resolve_left ‹_›))
  · have : Nonempty (↥({a, b} : Finset Plane)) := ⟨⟨a, by simp⟩⟩
    rw [wire_mul (fun x => g (fun i => if i.val = a then x.1 else x.2)), Layout.sum_shared_mul]
    simp

end Push
end

namespace Profile

variable (v : Profile) {s t : Finset Plane}

lemma overhead_subsingleton (hs : s.card ≤ 1) : v.overhead s = 0 := by
  have : Subsingleton (↥s) := Fintype.card_le_one_iff_subsingleton.mp (by simpa)
  have hp : (sh s Bool).Pure (shared _ _ ℂ) :=
    ((sh s Bool).pure_const 1).congr (fun x => (ite_eq_left
      (show ∀ i j, x i = x j from fun i j => congrArg x (Subsingleton.elim _ _))).symm)
  have h := v.sh_eq_exp s Bool
  rw [bits_bool, mul_one, le_antisymm (v.le_one hp) (v.one_le _ (shared_ne _ _))] at h
  simpa only [Real.logb_rpow (by norm_num : (0:ℝ) < 2) (by norm_num), Real.logb_one]
      using congrArg (Real.logb 2) h.symm

lemma overhead_mono (h : s ⊆ t) : v.overhead s ≤ v.overhead t := by
  rcases s.eq_empty_or_nonempty with rfl|hs
  · rw [v.overhead_subsingleton (by simp)]
    exact v.overhead_nn _
  have le := v.mono (Push.sh_drop (I := Bool) h hs).res
  rw [v.sh_eq_exp, v.sh_eq_exp, bits_bool, mul_one, mul_one] at le
  exact (Real.strictMono_rpow_of_base_gt_one (by norm_num : (1:ℝ) < 2)).le_iff_le.mp le

lemma wire_eq (a b : Plane) (I : Type) [Finite I] [Nonempty I] :
    v.ρ (Layout.wire a b I) (wire I ℂ) = 2 ^ (v.overhead {a, b} * bits I) := by
  let := Fintype.ofFinite I
  rw [← v.sh_eq_exp]
  exact le_antisymm (v.mono (Push.sh_wire (by simp) (by simp)).res) (v.mono (Push.wire_sh _ _).res)

/-! ### Profile bounds -/

/-- Paying the cost of wires. -/
def Tight : Prop := ∀ a b, v.overhead {a, b} = dist a b

lemma bound_sum {X I : Type} [Finite X] [Nonempty X] {L : Layout Plane X}
    (hL : L.supp ⊆ s) [Fintype I] {T : I → X → ℂ} {p : ℝ} (h : ∀ i, v.ρ L (T i) ≤ 2 ^ p) :
    v.ρ L (∑ i, T i) ≤ 2 ^ (p + v.overhead s * bits I) := by
  rcases isEmpty_or_nonempty I with he|hne
  · rw [Fintype.sum_empty, v.zero]
    positivity
  rw [Real.rpow_add (by norm_num : (0:ℝ)<2)]
  obtain ⟨i, hi⟩ := v.sum hL T
  exact hi.trans (mul_le_mul_of_nonneg_right (h i) (by positivity))

end Profile

/-- A price bound in bits that holds for any profile tight on wires. -/
def ProfileBound {X : Type} (L : Layout Plane X) (T : X → ℂ) (p : ℝ) : Prop :=
  ∀ v : Profile, v.Tight → v.ρ L T ≤ 2 ^ p

end OAI.NumberTheory.Transcendence.Tensor.Flat
