module -- Revised for ShortFLT9, adapted from OpenAI.
public import Mathlib.NumberTheory.NumberField.InfinitePlace.Embeddings
public import OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Basic

/-!
# Dual bounds for words of tensors
-/

@[expose] public noncomputable section
namespace OAI.NumberTheory.Transcendence.Schanuel.TensorPrice
open Tensor
open scoped Classical
open Filter Topology
open scoped Pointwise
variable {K S S' I X : Type} [Field K]
section ShortEntry
variable {x y : K} {a b : ℝ}
lemma ShortEntry.mono (h : ShortEntry a x) (g : a ≤ b) : ShortEntry b x :=
  fun k => ⟨(h k).1, fun σ => ((h k).2 σ).trans
    (Real.rpow_le_rpow_of_exponent_le (by norm_num) g)⟩

lemma ShortEntry.mul (h : ShortEntry a x) (g : ShortEntry b y) : ShortEntry (a+b) (x*y) :=
  fun k => ⟨(h k).1.mul (g k).1, fun σ => by
    rw [map_mul,norm_mul,Real.rpow_add (by norm_num : (0:ℝ)<2)]
    exact mul_le_mul ((h k).2 σ) ((g k).2 σ) (norm_nonneg _) (by positivity)⟩

lemma ShortEntry.one : ShortEntry 0 (1 : K) := fun _ => ⟨isIntegral_one,by simp⟩
lemma ShortEntry.zero a : ShortEntry a (0 : K) := by
  intro
  use isIntegral_zero
  simp; positivity
lemma ShortEntry.int (n : ℤ) (h : |(n:ℝ)| ≤ 2^a) : ShortEntry a (n : K) :=
  fun _ => ⟨isIntegral_intCast _,fun _ => by simpa using h⟩
lemma ShortEntry.sum [Fintype I] (f : I → K) (h : ∀ i, ShortEntry a (f i)) :
    ShortEntry (bits I + a) (∑ i, f i) := fun k => by
      refine ⟨IsIntegral.sum _ (fun i _ => (h i k).1), fun σ => ?_⟩
      rw [map_sum,Real.rpow_add (by norm_num : (0:ℝ)<2)]
      calc
        _ ≤ ∑ _ : I, (2:ℝ)^a := (norm_sum_le ..).trans (Finset.sum_le_sum fun i _ => (h i k).2 σ)
        _ = _ * _ := by rw [Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
        _ ≤ _ := mul_le_mul_of_nonneg_right (card_le_rpow_bits I) (by positivity)
end ShortEntry

section DualBound
variable {A B : Set (Obj K S)} {c b c' b' : ℝ} {x : Obj K S}

lemma Tests.zero (A : Set (Obj K S)) (c b : ℝ) [Fintype X] (L : Layout S X) :
    Tests A c b L (0 : X → K) :=
  ⟨∅,by simpa using Real.rpow_nonneg (by norm_num : (0:ℝ)≤2) b,by simp,by simp⟩

lemma DualBound.zero (A : Set (Obj K S)) (c b : ℝ) : DualBound A c b 0 := by
  intro X _ L t e
  simp_all [Raw.obj_zero, Tests.zero]

lemma Tests.of_family {J} [Fintype X] {L t}
    (u : Finset J) (w : J → X → K) : (u.card : ℝ) ≤ 2^b → (∀ i ∈ u, (Raw.of L <| w i).obj ∈ A) →
        (∀ f : X → K, (∀ x, ShortEntry c <| f x) →
      (∀ i ∈ u, ∑ x, f x * w i x = 0) → ∑ x, f x * t x = 0) → Tests A c b L t :=
          fun hb hw h => ⟨_,Nat.cast_le.mpr Finset.card_image_le |>.trans hb,
    (by grind),fun f ht g => h f ht fun _ hi => g _ <| Finset.mem_image_of_mem _ hi⟩

lemma Tests.ticket [Fintype X] {L} {t : X → K} : Tests A c b L t → DualBound A c b
    (Raw.of L t).obj := by
  intro h Y fy M s he
  by_cases z : (Raw.of M s).obj = 0
  exact DualBound.zero A c b _ M s z
  obtain ⟨e,hl,hv⟩ := Raw.iso_of he z
  change ∀ y, s y = t _ at hv
  obtain ⟨W,hb,hw,h⟩ := h
  apply Tests.of_family W (fun w y => w <| e y) hb
  intro w hwi
  have eq : (Raw.of M fun y => w <| e y).obj = (Raw.of L w).obj :=
    Raw.obj_eq.mpr <| .inl ⟨e,hl,fun _ => rfl⟩
  grind
  intro f ht g
  simp [hv, ← e.symm.sum_comp]
  apply h _ fun _ => ht _
  intro w hwi
  rw [← e.sum_comp]
  simpa using g _ hwi

lemma DualBound.refl (h : x ∈ A) (c : ℝ) : DualBound A c 0 x :=
  fun _ _ _ t e => ⟨{t},by simp,by simpa [e],fun _ _ g => g _ (by simp)⟩
lemma DualBound.mono : DualBound A c b x → A ⊆ B → c' ≤ c → b ≤ b' → DualBound B c' b' x :=
    fun h hab hc hb X _ L t e => by
  obtain ⟨W,hw,hA,g⟩ := h _ _ _ e
  use W, hw.trans <| Real.rpow_le_rpow_of_exponent_le (by norm_num) hb, fun _ hw => hab <| hA _ hw,
    fun f ht => g f fun x => ht x |>.mono hc

lemma Tests.mono [Fintype X] {L : Layout S X} {t : X → K} : Tests A c b L t → A ⊆ B → c' ≤ c → b
    ≤ b' → Tests B c' b' L t :=
  fun h hab hc hb => (h.ticket.mono hab hc hb) _ _ _ rfl

lemma Tests.trans [Fintype X] {L : Layout S X} {t : X → K} : Tests A c b L t → (∀ w,
    (Raw.of L w).obj ∈ A → Tests B c b' L w) → Tests B c (b+b') L t :=
  fun ⟨W,hw,hA,h⟩ g => by
    choose W' hw' hB hg using fun w : W => g w (hA w w.prop)
    refine ⟨Finset.univ.biUnion W',?_, ?_,fun f ht r => h f ht ?_⟩
    · rw [Real.rpow_add (by norm_num : (0:ℝ)<2)]
      refine (Nat.cast_le.mpr Finset.card_biUnion_le).trans ?_
      rw [Nat.cast_sum]
      refine (Finset.sum_le_card_nsmul _ _ _ (fun w _ => hw' w)).trans ?_
      simpa [nsmul_eq_mul] using mul_le_mul_of_nonneg_right hw
        (Real.rpow_nonneg (by norm_num : (0:ℝ) ≤ 2) b')
    · grind
    · intro w hm
      exact hg ⟨w,hm⟩ f ht fun z hz => r z (Finset.mem_biUnion.mpr ⟨_,Finset.mem_univ _,hz⟩)

lemma DualBound.trans (h : DualBound A c b x)
    (g : ∀ y ∈ A, DualBound B c b' y) :
    DualBound B c (b+b') x := fun X _ L t e => h _ _ _ e |>.trans fun _ hw => g _ hw _ _ _ rfl

lemma Tests.of_sum {I} [Fintype X] L t
    u (w : I → X → K) (d : I → K) (hb : (u.card : ℝ) ≤ 2^b)
    (e : ∀ i, t i = ∑ j ∈ u, d j * w j i) (h : ∀ j ∈ u, (Raw.of L <| w j).obj ∈ A) :
    Tests A c b L t := by
  refine Tests.of_family u w hb h fun f _ g => ?_
  simp only [e, Finset.mul_sum]
  rw [Finset.sum_comm]
  exact Finset.sum_eq_zero fun j hj => by simp only [mul_left_comm (f _)
      (d j), ← Finset.mul_sum,g _ hj,mul_zero]
end DualBound

/-! ### Alphabet combinatorics -/

section
variable {A B : Alpha K S} {x y : Obj K S} {m n : ℕ}
lemma word_single (h : (m,x) ∈ A) (hm : 0 < m) : x ∈ Words A m :=
  Submonoid.subset_closure ⟨(m,x), ⟨h,hm⟩, rfl⟩
lemma word_mul (h : x ∈ Words A m) (g : y ∈ Words A n) : x*y ∈ Words A (m+n) :=
  (Submonoid.closure A.generators).mul_mem h g
lemma word_one : (1 : Obj K S) ∈ Words A 0 := Submonoid.one_mem (Submonoid.closure A.generators)
lemma words_mul (A : Alpha K S) (m n : ℕ) : Words A m * Words A n ⊆ Words A (m+n) := by
  rintro _ ⟨_,h,_,g,rfl⟩; exact word_mul h g

lemma words_mono (h : A ⊆ B) : Words A n ⊆ Words B n :=
  fun _ hx => Submonoid.closure_mono
    (Set.image_mono (Set.inter_subset_inter_left _ h)) hx

@[elab_as_elim]
lemma word_induction {p : ℕ → Obj K S → Prop} (h : x ∈ Words A n) (one : p 0 1)
    (atom : ∀ m x, 0 < m → (m,x) ∈ A → p m x)
    (mul : ∀ m x n y, p m x → p n y → p (m+n) (x*y)) : p n x := by
  refine Submonoid.closure_induction (motive := fun i _ => p i.1.toAdd i.2)
    ?_ one (fun _ _ _ _ => mul _ _ _ _) h
  rintro _ ⟨⟨m,y⟩,⟨hy,hm⟩,rfl⟩
  exact atom m y hm hy


lemma word_singleton (h : x ∈ Words {(n,y)} m) : ∃ k ≤ m, m = n*k ∧ x = y^k := by
  refine word_induction h (⟨0,le_rfl,(mul_zero _).symm,(pow_zero _).symm⟩) ?_ ?_
  · intro m x hm hx
    have e := Prod.mk.inj (Set.mem_singleton_iff.mp hx)
    simpa only [e.1,e.2] using ⟨1,e.1 ▸ hm,(mul_one _).symm,(pow_one _).symm⟩
  · rintro _ _ _ _ ⟨i,hi,rfl,rfl⟩ ⟨j,hj,rfl,rfl⟩
    exact ⟨i+j, Nat.add_le_add hi hj,(mul_add ..).symm,(pow_add ..).symm⟩

lemma Packets.mono {U V : Set (Obj K S)} (h : U ⊆ V) : Packets U ⊆ Packets V :=
  fun _ ⟨x,hx,g⟩ => ⟨x, Set.pow_subset_pow_left h hx,g⟩
end

/-! ### Product of tickets -/

section
/-- Our weight bound. For the zero object any weight works. -/
def Raw.Light (r : Raw K S) (c : ℝ) : Prop :=
  ∃ d : K, d ≠ 0 ∧ ∀ i, ShortEntry (c - bits r.X) (d * r.val i)
def Obj.Light (x : Obj K S) (c : ℝ) := ∃ r : Raw .., r.obj = x ∧ r.Light c

variable {x y : Obj K S} {a b c : ℝ}
lemma Obj.light_obj {r : Raw K S} : r.obj.Light c ↔ r.Light c := by
  refine ⟨fun ⟨s,e,d,hd,h⟩ => ?_,fun h => ⟨r,rfl,h⟩⟩
  refine ⟨d,hd,fun i => ?_⟩
  rcases Raw.obj_eq.mp e.symm with ⟨f,_,hv⟩|⟨z,_⟩
  · simpa [bits_congr f,hv] using h _
  · simpa [z,Pi.zero_apply,mul_zero] using ShortEntry.zero _

lemma Obj.Light.mono (h : x.Light a) (hab : a ≤ b) : x.Light b :=
  let ⟨r,e,d,hd,g⟩ := h
  ⟨r,e,d,hd,fun i => (g i).mono (by gcongr)⟩

lemma Obj.Light.one : (1 : Obj K S).Light 0 := by
  use Raw.one .., rfl, 1, one_ne_zero
  simp_all [bits_subsingleton, sub_zero, one_mul, ShortEntry.one]

lemma Obj.Light.mul : x.Light a → y.Light b → (x*y).Light (a+b) := by
  rintro ⟨r,rfl,d,hd,u⟩ ⟨s,rfl,e,he,v⟩
  refine ⟨r.prod s,rfl,d*e,mul_ne_zero hd he,fun ⟨i,j⟩ => ?_⟩
  have : Nonempty r.X := ⟨i⟩
  have : Nonempty s.X := ⟨j⟩
  change ShortEntry (a+b - bits (r.X × s.X)) ((d*e)*(r.val i * s.val j))
  simpa only [bits_prod, add_sub_add_comm, mul_mul_mul_comm] using (u i).mul (v j)

lemma Obj.Light.pow (h : x.Light a) (n : ℕ) : (x^n).Light (a*n) := by
  induction n with
  | zero => simpa using (Obj.Light.one (K:=K) (S:=S))
  | succ n ih => simpa only [pow_succ,Nat.cast_succ,mul_add,mul_one] using ih.mul h

open NumberField in
lemma Obj.exists_light (x : Obj K S) : ∃ a : ℝ, 0 ≤ a ∧ x.Light a := by
  obtain ⟨r,rfl⟩ := x.exists_rep
  by_cases k : NumberField K
  swap
  · exact ⟨0,le_rfl,r,rfl,1,one_ne_zero,fun _ h => (k h).elim⟩
  obtain ⟨d,h⟩ := IsLocalization.exist_integer_multiples_of_finite (nonZeroDivisors (𝓞 K)) r.val
  let D := algebraMap (𝓞 K) K d.val
  have hd : D ≠ 0 :=
    (map_eq_zero_iff _ (IsFractionRing.injective (𝓞 K) K)).not.mpr (nonZeroDivisors.ne_zero d.prop)
  obtain ⟨C,hC⟩ := (Set.finite_range (fun j : r.X × (K →+* ℂ) => ‖j.2 (D * r.val j.1)‖)).bddAbove
  obtain ⟨n,hn⟩ := pow_unbounded_of_one_lt C (by norm_num : (1:ℝ)<2)
  refine ⟨n + bits r.X, add_nonneg (by positivity) (bits_nonneg _), r, rfl, D, hd, fun i => ?_⟩
  refine fun _ => ⟨?_,fun σ => ?_⟩
  · obtain ⟨z,hz⟩ := h i
    rw [Algebra.smul_def] at hz
    exact hz ▸ z.prop
  · simpa [Real.rpow_natCast] using (hC (Set.mem_range_self (i,σ))).trans hn.le

variable [Fintype X] (t : X → K) (W : Finset (X → K)) in
private lemma pierce
    (h : ∀ f : X → K, (∀ x, ShortEntry (c+a) (f x)) →
      (∀ w ∈ W, ∑ x, f x * w x = 0) → ∑ x, f x * t x = 0)
    (r : Raw K S) [Fintype r.X] (hr : r.obj.Light a)
    (f : X → r.X → K) (hf : ∀ i j, ShortEntry c (f i j))
    (hw : ∀ w ∈ W, ∑ i, ∑ j, f i j * (w i * r.val j) = 0) :
    ∑ i, ∑ j, f i j * (t i * r.val j) = 0 := by
  obtain ⟨d,hd,g⟩ := Obj.light_obj.mp hr
  let F i := ∑ j, f i j * (d * r.val j)
  have eq (w : X → K) : ∑ i, F i * w i = d * ∑ i, ∑ j, f i j * (w i * r.val j) := by
    simpa [F,Finset.sum_mul,Finset.mul_sum] using Finset.sum_congr rfl fun i _ => Finset.sum_congr
        rfl fun j _ => by ring
  apply (mul_eq_zero.mp (show d * _ = 0 from ?_)).resolve_left hd
  rw [← eq]
  refine h F (fun i => ?_) (fun w hm => by rw [eq,hw _ hm,mul_zero])
  exact (ShortEntry.sum _ (fun j => (hf i j).mul (g j))).mono (by linarith)

lemma DualBound.mul {A B p q}
    (h : DualBound A (c+a) p x) (g : DualBound B (c+b) q y)
    (ha : y.Light a) (hb : ∀ z ∈ A, z.Light b) : DualBound (A*B) c (p+q) (x*y) := by
  obtain ⟨r,rfl⟩ := x.exists_rep
  obtain ⟨s,rfl⟩ := y.exists_rep
  let := Fintype.ofFinite r.X
  let := Fintype.ofFinite s.X
  obtain ⟨U,hu,hm,H⟩ := ((h _ _ _) rfl)
  obtain ⟨V,hv,hn,G⟩ := ((g _ _ _) rfl)
  refine Tests.ticket <| Tests.of_family (U ×ˢ V) (fun w => tmul w.1 w.2) ?_ ?_ ?_
  rw [Finset.card_product,Nat.cast_mul,Real.rpow_add <| by norm_num]
  apply mul_le_mul hu hv
  positivity
  positivity
  rintro ⟨⟩ e
  obtain ⟨hu,hv⟩ := Finset.mem_product.mp e
  exact Set.mul_mem_mul (hm _ hu) <| hn _ hv
  intro f hf hw
  rw [Fintype.sum_prod_type]
  apply pierce _ _ H s ha _ fun _ _ => hf _
  intro u hu
  rw [Finset.sum_comm]
  simp_rw [mul_comm _ <| s.val _]
  apply pierce _ _ G _ (hb _ <| hm _ hu) _ fun _ _ => hf _
  intro v hv
  have eq := hw (u,v) <| Finset.mem_product.mpr ⟨hu,hv⟩
  rw [Fintype.sum_prod_type] at eq
  rw [Finset.sum_comm]
  simpa [mul_comm ..] using eq

lemma words_light {A : Alpha K S} (h : A.Finite) :
    ∃ R : ℝ, 0 ≤ R ∧ ∀ n, ∀ x ∈ Words A n, x.Light (R*n) := by
  choose a _ ha using Obj.exists_light (K:=K) (S:=S)
  obtain ⟨C,hC⟩ := (h.image (fun p => a p.2)).bddAbove
  let R := max 0 C
  have hR : 0 ≤ R := le_max_left ..
  refine ⟨R,hR,fun n x g => ?_⟩
  refine word_induction g ?_ ?_ ?_
  · simpa using (Obj.Light.one (K:=K) (S:=S))
  · intro m x hm hx
    exact (ha x).mono (((hC ⟨(m,x),hx,rfl⟩).trans (le_max_right _ _)).trans
      (le_mul_of_one_le_right hR (mod_cast hm)))
  · exact fun _ _ _ _ a b => by simpa only [Nat.cast_add,mul_add] using a.mul b
end

/-! ### Exact-cost tickets -/

/-- DualBound at length m from a fixed finite subalphabet, passing at
every precision (for instance via an exact linear span). -/
def Single (A : Alpha K S) (m : ℕ) (x : Obj K S) (p : ℝ) : Prop :=
  ∃ D : Alpha K S, D.Finite ∧ D ⊆ A ∧ ∀ c, DualBound (Words D m) c p x

/-- Exact fallback. -/
def Complete (A : Alpha K S) : Prop := ∀ m, 0 < m → ∀ x, ∃ p, 0 ≤ p ∧ Single A m x p

namespace Single
variable {A B : Alpha K S} {m n : ℕ} {x y : Obj K S} {p q : ℝ}
lemma mono (h : Single A m x p) (g : A ⊆ B) (l : p ≤ q) : Single B m x q :=
  let ⟨D,f,s,t⟩ := h
  ⟨D,f,s.trans g,fun c => (t c).mono (by rfl) le_rfl l⟩

lemma zero (A : Alpha K S) (m : ℕ) (p : ℝ) : Single A m 0 p :=
  ⟨∅,Set.finite_empty,Set.empty_subset _, fun _ => DualBound.zero _ _ _⟩
lemma atom (h : (m,x) ∈ A) (hm : 0 < m) : Single A m x 0 :=
  ⟨{(m,x)},Set.finite_singleton _,Set.singleton_subset_iff.mpr h,
    DualBound.refl (word_single rfl hm)⟩

lemma powers (h : Single A m x p) :
    ∃ D : Alpha K S, D.Finite ∧ D ⊆ A ∧
      ∀ n c, DualBound (Words D (m*n)) c (p*n) (x^n) := by
  obtain ⟨D,f,s,t⟩ := h
  rcases x.exists_light, words_light f with ⟨⟨_,_,ha⟩, ⟨_,_,hb⟩⟩
  refine ⟨D,f,s,fun n => ?_⟩
  induction n with
  | zero => simpa [pow_zero,mul_zero,Nat.cast_zero,mul_zero] using DualBound.refl word_one
  | succ n ih =>
    intro c
    rw [pow_succ,Nat.mul_succ,Nat.cast_succ,mul_add,mul_one]
    exact ((ih _).mul (t _) ha (hb _)).mono (words_mul ..) le_rfl le_rfl

lemma of_finite {U} (hf : U.Finite) (h : ∀ c, DualBound U c p x)
    (g : ∀ z ∈ U, Single A m z q) : Single A m x <| p+q := by
  choose D f s t using fun i : U => g i i.prop
  let : Finite U := hf
  use ⋃ i, D i, Set.finite_iUnion f, Set.iUnion_subset s, fun c =>
    h c |>.trans fun z hz =>
      t ⟨z,hz⟩ c |>.mono (words_mono <| Set.subset_iUnion ..) le_rfl le_rfl

lemma of_sum [Finite X] L t [Fintype I] (w : I → X → K) (d : I → K)
    (e : ∀ i, t i = ∑ j, d j * w j i) (h : ∀ j, Single A m (Raw.of L <| w j).obj q) :
    Single A m (Raw.of L t).obj <| bits I + q := by
  let := Fintype.ofFinite X
  apply of_finite (Set.finite_range _) fun c =>
    Tests.ticket <| Tests.of_sum L t Finset.univ w d (by simpa using card_le_rpow_bits I)
      e fun j _ => Set.mem_range_self j
  simp_all
end Single

lemma complete_of_basis {A : Alpha K S} (h : ∀ m, 0 < m → ∀ {X} [Finite X] (L : Layout S X) i,
      ∃ d : K, d ≠ 0 ∧ (m, (Raw.of L (fun j => if j = i then d else 0)).obj) ∈ A) :
    Complete A := fun m hm x => by
      obtain ⟨r,rfl⟩ := x.exists_rep
      let := Fintype.ofFinite r.X
      choose d hd hmem using h m hm r.lay
      refine ⟨bits r.X + 0,add_nonneg (bits_nonneg _) le_rfl,
        Single.of_sum r.lay r.val _ (fun i => r.val i / d i) ?_
          (fun i => Single.atom (hmem i) hm)⟩
      simp [hd]

lemma Live.complete {V : Set <| Obj K S} : Live V → Complete (Packets V) := by
  rintro ⟨x,hx,z⟩
  refine complete_of_basis fun m _ X _ L i => ?_
  use 1, one_ne_zero, x^m, Set.pow_mem_pow hx, Obj.Res.pure (pow_ne_zero _ z)
      <| Layout.pure_eq L.local_id fun _ _ _ _ => L.refl ..

/-! ### Descending support on positive words -/

lemma Obj.leftInverse_map {f : S → S'} {g : S' → S} (h : Function.LeftInverse g f) :
    Function.LeftInverse (Obj.map (K:=K) g) (Obj.map f) :=
  fun x => by rw [Obj.map_map, h.id, Obj.map_id]

def Alpha.pre (A : Alpha K S') (f : S → S') : Alpha K S := {p | (p.1,Obj.map f p.2) ∈ A}
variable {A : Alpha K S'} {f} in
lemma Alpha.finite_pre {g : S' → S}
    (ha : A.Finite) (h : Function.LeftInverse g f) : (A.pre f).Finite := by
  refine (ha.image (fun p => (p.1,Obj.map g p.2))).subset fun ⟨n,x⟩ hx => ?_
  exact ⟨(n,Obj.map f x),hx, Prod.ext rfl (Obj.leftInverse_map h _)⟩

section
variable {f : S → S'} {g : S' → S} (h : Function.LeftInverse g f) {x : Obj K S}
include h
lemma word_unmap (hx : x ≠ 0) {A : Alpha K S'} {m : ℕ}
    (w : Obj.map f x ∈ Words A m) : x ∈ Words (A.pre f) m := by
  suffices Obj.map g (Obj.map f x) ∈ Words (A.pre f) m by
    rwa [Obj.leftInverse_map h] at this
  have go (n) (y) (hy : y ∈ Words A n) : y ∣ Obj.map f x → Obj.map g y ∈ Words (A.pre f) n := by
    refine word_induction hy ?_ ?_ ?_
    · exact fun _ => by simpa only [map_one] using word_one
    · intro n z hn hz dvd
      have fi : Set.EqOn (f ∘ g) id z.supp := fun a ha => by
        obtain ⟨_,rfl⟩ := Obj.supp_of_dvd_map hx dvd ha
        exact congrArg f (h _)
      refine word_single ?_ hn
      change (n,Obj.map f (Obj.map g z)) ∈ A
      rwa [Obj.map_map,Obj.map_congr fi,Obj.map_id]
    · intro m a n b ha hb dvd
      simpa only [map_mul] using word_mul (ha (dvd_mul_right _ _ |>.trans dvd)) (hb
          (dvd_mul_left _ _ |>.trans dvd))
  exact go m _ w dvd_rfl

/-- A ticket descends along a site embedding. Discard zero witnesses,
then each remaining word and all its factors use only the embedded sites. -/
lemma DualBound.word_unmap
    {A : Alpha K S'} {m : ℕ} {c b : ℝ} (t : DualBound (Words A m) c b (Obj.map f x)) :
    DualBound (Words (A.pre f) m) c b x := fun X _ L u e => by
      obtain ⟨W,hw,hA,H⟩ := t _ (L.map f) u (congrArg (Obj.map f) e)
      refine ⟨W.filter (· ≠ 0), (Nat.cast_le.mpr (Finset.card_filter_le ..)).trans hw,
        ?_, fun v hv r => H v hv ?_⟩
      · exact fun w hwi => (Finset.mem_filter.mp hwi).elim fun hm hz => TensorPrice.word_unmap h
          (Raw.obj_ne.mpr hz) (hA _ hm)
      · intro w hm
        by_cases hz : w = 0
        · simp [hz]
        exact r w (Finset.mem_filter.mpr ⟨hm,hz⟩)
end
end OAI.NumberTheory.Transcendence.Schanuel.TensorPrice
