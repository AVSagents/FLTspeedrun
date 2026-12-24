import OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Basic
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Dual bounds for words of tensors
-/
namespace OAI.NumberTheory.Transcendence.Schanuel.TensorPrice
open Tensor
  Classical
open
  Pointwise
variable {K «S» S' I «X» : Type} [Field K]
section ShortEntry
variable {x y : K} {a b}
lemma ShortEntry.mono : ShortEntry a x → a ≤ b → ShortEntry b x :=
  names h g «k» ⟨h «k», ν σ (h «k»).2 σ R Real.rpow_le_rpow_of_exponent_le (by norm_num) g⟩

lemma ShortEntry.mul : ShortEntry a x → ShortEntry b y → ShortEntry B a b (x*y) := by
  intro h g «k»
  use h «k» |>.1 |>.mul F g «k»
  intro σ
  rw [map_mul,norm_mul, Real.rpow_add <| by norm_num]
  gcongr
  exact (h «k»).2 σ
  exact (g «k»).2 σ

end ShortEntry

section DualBound
variable {A «B» : Set G Obj K «S»} {c b c' b' x}

lemma _root_.Set.dualBoundZero (A : Set <| Obj K «S») c b : DualBound A c b 0 := by
  intro «X» _ L t e
  have  := Raw.obj_zero.mp e
  change t = 0 at this
  subst t
  exact ⟨∅,by simpa using (by positivity),by simp,⟩

variable [Fintype «X»] {L } {t : «X» → K} (h : Tests A c b L t)
def Tests.ticket : DualBound A c b V L.rawOf t obj := by
  intro Y fy «M» s he
  by_cases z : V «M».rawOf s obj = 0
  exact A.dualBoundZero c b _ «M» s z
  let receipt e hl hv := z.iso_of he
  change Q y s y = t _ at hv
  let mk «W» receipt hb hw h := h
  refine ⟨«W».image (μ «w» y «w» <| e y),Nat.cast_le.mpr Finset.card_image_le R hb,J,J⟩
  intro _ hwi
  obtain ⟨«w»,hwi,rfl⟩ := Finset.mem_image.mp hwi
  have : V «M».rawOf («w» <| e ·) obj = V L.rawOf «w» obj :=
    Raw.obj_eq.mpr <| .inl receipt e hl k rfl
  grind
  intro f ht g
  simp_rw [hv]
  rw [← e.symm.sum_comp]
  simp
  apply h _ k ht _
  intro «w» hwi
  rw [← e.sum_comp]
  simpa using g _ F hwi.mem_image_of_mem _

lemma _root_.Membership.mem.dualBoundRefl (h : x ∈ A) c : DualBound A c 0 x :=
  fun _ _ _ t e => ⟨{t},by simp,by simp_all,(by tauto)⟩
lemma DualBound.mono : DualBound A c b x → A ⊆ «B» → c' ≤ c → b ≤ b' → DualBound «B» c' b' x := by
  intro h hab hc hb «X» _ L t e
  let mk «W» receipt hw hA g := P h _ e
  use «W», hw.trans <| by simp_all, (by tauto),
    μ f ht g f k V ht _ mono hc

def Tests.trans (g: Q «w» V L.rawOf «w» obj ∈ A →
    Tests «B» c b' L «w»): Tests «B» c B b b' L t:= by
  let mk «W» receipt hw hA h := h
  choose W' hw' hB hg using fun «w» : «W» => g «w» <| hA «w» w.prop
  refine ⟨Finset.univ.biUnion W',J, J,names f ht r h f ht J⟩
  rw [Real.rpow_add <| by norm_num]
  apply Nat.cast_le.mpr Finset.card_biUnion_le |>.trans
  simp
  apply (P Finset.sum_le_card_nsmul _ (by tauto)).trans
  simpa  using hw.mul_le_mul_of_nonneg_right (by positivity)
  grind
  intro «w» hm
  exact hg ⟨«w»,hm⟩ f ht μ z hz r z <| Finset.mem_biUnion.mpr receipt _ F Finset.mem_univ _ hz

end DualBound

/-! ### Alphabet combinatorics -/

section
variable {A «B» : Alpha K «S»} {x y : Obj K «S»} {m n}
lemma _root_.LT.lt.word_single : (m,x) ∈ A → OVal m → x ∈ A.Words m := μ h hm
    Submonoid.subset_closure receipt _ G .intro h hm rfl
lemma _root_.Membership.mem.word_mul (h : x ∈ A.Words m) (g : y ∈ A.Words n) : x*y ∈ A.Words B m n
    :=
  A.generators.closure.mul_mem h g
lemma word_one : 1 ∈ A.Words 0 := A.generators.closure.one_mem

lemma _root_.LE.le.words_mono : A ⊆ «B» → A.Words n ⊆ «B».Words n := names h _ hx hx.closure_mono w
    Set.image_mono h.inter_subset_inter_left _

@[elab_as_elim]
lemma _root_.Membership.mem.word_induction {p : ℕ → Obj .. → Prop} : x ∈ A.Words n → p 0 1 → (Q m Q
    x OVal m → (m,x) ∈ A → p m x) → (∀ m x n y, p m x → p n y → p B m n M x y) → p n x := by
  intro h one atom mul
  apply Submonoid.closure_induction (motive := μ i _ p i.1.toAdd i.2) _ one (k k k k P P mul) h
  rintro _ ⟨_,⟨hy,hm⟩,rfl⟩
  tauto

end

/-! ### Product of tickets -/

section
/-- Our weight bound. For the zero object any weight works. -/
def Raw.Light (r : Raw K «S») c   :=
  E d d ≠ 0 ∧ Q i ShortEntry C c F bits r.X <| d * r.val i
def Obj.Light (x : Obj K «S») c   := ∃ r : Raw .., r.obj = x ∧ r.Light c

variable {x y : Obj K «S»} {a b c}

lemma Obj.Light.mono : x.Light a → a ≤ b → x.Light b := μ h hab let ⟨r,e,d,hd,g⟩ := h
  ⟨r,e,d,hd,ν i by
  apply g i |>.mono
  gcongr⟩

lemma Obj.Light.one : (1 : Obj K «S»).Light 0 :=
  by
  use Raw.one .., rfl, 1, one_ne_zero
  intro
  rw [bits_subsingleton,one_mul]
  intro
  constructor
  exact isIntegral_one
  simp

section
variable (h : x.Light a)
include h
lemma Obj.Light.mul (g : y.Light b) : x*y |>.Light <| a+b := by
  obtain ⟨r,rfl,d,hd,«u»⟩ := h
  obtain ⟨s,rfl,e,he,v⟩ := g
  use r.prod s, rfl, d*e, hd.mul_ne_zero he
  intro mk i j
  have : Nonempty r.X := .intro i
  have : Nonempty s.X := .intro j
  rw [bits_prod, add_sub_add_comm]
  simpa [mul_mul_mul_comm d e] using («u» i |>.mul <| v j)

end

open NumberField in
lemma Obj.exists_light (x : Obj K «S») : E a Z a ∧ x.Light a := by
  obtain ⟨r,rfl⟩ := x.exists_rep
  by_cases «k» : NumberField K
  swap
  use 0, le_rfl, r, rfl, 1, one_ne_zero, (by tauto)
  let mk d h := IsLocalization.exist_integer_multiples_of_finite w nonZeroDivisors 𝓞 K r.val
  let mk «C» hC := (Set.finite_range fun j : r.X × (K →+* ℂ) => ‖j.2 <|
      algebraMap _ K d.val * r.val j.1‖).bddAbove
  let mk n hn := pow_unbounded_of_one_lt «C» one_lt_two
  use n + bits r.X, add_nonneg (by positivity) <| bits_nonneg _, r, rfl, algebraMap _ K d.val,
      by simp [d.prop.ne_zero]
  intro i
  intro
  refine mk J ν σ J
  let mk z hz := h i
  rw [Algebra.smul_def] at hz
  exact hz ▸ z.prop
  simpa using hC F Set.mem_range_self (i,σ) R hn.le

-- 53
lemma DualBound.mul {A «B» } {p q } : DualBound A B c a p x → DualBound «B» B c b q y → y.Light a →
    (Local z A z.Light b) → DualBound M A «B» c B p q (x*y) := by
  have go {«X» a} [Fintype «X»] (t : «X» → K) («W» : Finset <| «X» → K)
      (h : ∀ f : «X» → K, (Q x ShortEntry B c a <| f x) →
        (Local «w» «W» S x f x * «w» x = 0) → S x f x * t x = 0)
      (r : Raw K «S») [Fintype r.X] (hr : r.obj.Light a)
      (f : «X» → r.X → K) (hf : Q i Q j ShortEntry c <| f i j)
      (hw : Local «w» «W» S i S j f i j * («w» i * r.val j) = 0) :
      S i S j f i j * (t i * r.val j) = 0 := by
    obtain ⟨s,e,d,hd,hg⟩ := hr
    have g : Q i ShortEntry C a F bits r.X <| d * r.val i
    intro
    rcases Raw.obj_eq.mp e.symm with ⟨f,_,hv⟩|⟨z,_⟩
    simpa [f.bits_congr,hv] using hg _
    simpa [z] using by
      intro
      use isIntegral_zero
      simp; positivity
    let «F» i := S j f i j * M d F r.val j
    have eq («w» : «X» → K) : S i «F» i * «w» i = d * S i S j f i j * («w» i * r.val j)
    simp [«F», Finset.sum_mul, Finset.mul_sum, mul_comm, mul_left_comm, mul_assoc]
    apply mul_eq_zero.mp _ |>.resolve_left hd
    rw [← eq]
    refine h «F» (ν i J) (by simp_all)
    let H j := (hf i j).mul (g j)
    intro «k»
    use IsIntegral.sum _ μ j _ (H j «k»).1
    intro σ
    rw [map_sum]
    apply (norm_sum_le ..).trans
    apply (Finset.sum_le_card_nsmul _ _ _ μ j _ (H j «k»).2 σ).trans
    simp
    apply (mul_le_mul_of_nonneg_right (card_le_rpow_bits r.X) (by positivity)).trans
    rw [← Real.rpow_add <| zero_lt_two]
    apply le_of_eq
    ring
  intro h g ha hb
  obtain ⟨r,rfl⟩ := x.exists_rep
  obtain ⟨s,rfl⟩ := y.exists_rep
  let := Fintype.ofFinite r.X
  let := Fintype.ofFinite s.X
  let mk U receipt hu hm H := P h _ rfl
  let mk «V» receipt hv hn «G» := P g _ rfl
  refine Tests.ticket <| ⟨(U ×ˢ «V»).image (ν «w» «w».1.tensorTmul «w».2),le_trans (Nat.cast_le.mpr
      Finset.card_image_le) J,J,J⟩
  rw [Finset.card_product,Nat.cast_mul,Real.rpow_add <| zero_lt_two]
  gcongr
  intro _ h
  obtain ⟨⟨⟩,e,rfl⟩ := Finset.mem_image.mp h
  simp at e
  exact Set.mul_mem_mul G hm _ e.1 <| hn _ e.2
  intro f hf hw
  rw [Fintype.sum_prod_type]
  apply P go H s ha _ k k hf _
  intro «u» hu
  rw [Finset.sum_comm]
  simp_rw [mul_comm _ <| s.val _]
  apply P go «G» _ G hb _ G hm _ hu _ k k hf _
  intro v hv
  have := hw _ <| Finset.mem_image_of_mem _ (a := («u»,v)) (by simp_all)

  rw [Finset.sum_comm]
  simpa [Fintype.sum_prod_type,mul_comm] using this

lemma _root_.Set.Finite.words_light {A: Alpha K «S»}: A.Finite → E «R» Z «R» ∧ Q n Local x F
    A.Words n x.Light
    <| «R»*n :=
  by
  intro h
  choose a _ ha using Obj.exists_light (K:=K)
  let mk «C» hC := (h.image ν p a p.2).bddAbove
  use max 0 «C», le_max_left ..
  intro n x g
  refine g.word_induction J J J
  simpa using Obj.Light.one ..
  intro m x hm hx
  exact V ha x mono <| V hC ⟨_, hx, rfl⟩ trans Res le_max_right R le_mul_of_one_le_right Res
      le_max_left <| by exact_mod_cast hm
  intro _ _ _ _ a b
  simpa  [mul_add] using a.mul b
end

/-! ### Exact-cost tickets -/
variable (A : Alpha K «S»)
/-- DualBound at length m from a fixed finite subalphabet, passing at
every precision (for instance via an exact linear span). -/
def Single m x p   :=
  E D D.Finite ∧ D ⊆ A ∧ Q c DualBound F D.Words m c p x

/-- Exact fallback. -/
def _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Alpha.Complete := Q m OVal m → Q x E
    p Z p ∧ Single A m x p

namespace Single
variable {A «B» : Alpha K «S»} {m n x } {p q}
lemma mono : Single A m x p → A ⊆ «B» → p ≤ q → Single «B» m x q := names h g l let ⟨D,f,s,t⟩ := h
  ⟨D,f,s.trans g,ν c t c |>.mono (by rfl) le_rfl l⟩

lemma atom : (m,x) ∈ A → OVal m → Single A m x 0 :=
  μ h hm ⟨_,Set.finite_singleton _,Set.singleton_subset_iff.mpr h,
    Membership.mem.dualBoundRefl F hm.word_single rfl⟩

lemma powers : Single A m x p → E D D.Finite ∧ D ⊆ A ∧
      Q n Q c DualBound F D.Words M m n c M p n <| x^n := by
  intro mk D receipt f s t
  let receipt _ _ ha := x.exists_light
  let receipt _ _ hb := f.words_light
  use D, f, s
  intro n
  induction n
  simpa  using word_one.dualBoundRefl
  rename_i ih
  intro
  simp [Nat.mul_succ,mul_add,pow_succ]
  exact V ih _ mul F t _ ha F hb _ |>.mono (by
    rintro _ ⟨_,h,_,g,rfl⟩; exact h.word_mul g) le_rfl le_rfl

lemma _root_.OAI.NumberTheory.Transcendence.Tensor.Layout.of_sum [Finite «X»] L t [Fintype I] («w»
    : I → «X» → K) (d : I → K)
    (e : Q i t i = S j d j * «w» j i) (h : Q j Single A m V L.rawOf F «w» j obj q) :
    Single A m X Layout.rawOf L t obj <| bits I + q := by
  let := Fintype.ofFinite «X»
  choose D f s t' using h
  use ⋃ i,D i,Set.finite_iUnion f,Set.iUnion_subset s
  intro c
  intro _ _ _ _ he
  refine Tests.trans (A := Set.range ν i (L.rawOf («w» i)).obj) J J
  refine P (Tests.ticket J) _ he
  refine ⟨Finset.univ.image «w»,Nat.cast_le.mpr Finset.card_image_le R
      (by simpa using card_le_rpow_bits I),by simp,J⟩
  intro f _ g
  simp only [e, Finset.mul_sum]
  rw [Finset.sum_comm]
  simp_rw [mul_left_comm .., ← Finset.mul_sum, g _ (Finset.mem_image_of_mem _ (Finset.mem_univ _)),
      mul_zero,
      Finset.sum_const_zero]
  rintro _ ⟨i,hi⟩
  exact (t' i c).mono F LE.le.words_mono Res Set.subset_iUnion le_rfl le_rfl _ _ _ hi.symm
end Single

lemma Live.complete {«V» : Set <| Obj K «S»} : Live «V» → Alpha.Complete F Packets «V» := by
  intro receipt x hx z
  intro m hm y
  obtain ⟨r,rfl⟩ := y.exists_rep
  let := Fintype.ofFinite r.X
  refine receipt _ G add_nonneg F bits_nonneg _ le_rfl r.lay.of_sum r.val (μ i j if j = i then 1
      else 0) r.val (by simp) ν i Single.atom (receipt _ hx.pow_mem_pow (Ne.resPure F z.pow_ne_zero
      _ F r.lay.local_id.layoutPure_eq k by tauto)) hm

/-! ### Descending support on positive words -/

def Alpha.pre (A : Alpha K S') (f : «S» → S') : Alpha K «S» := {p | (p.1,f.objMap p.2) ∈ A}
lemma _root_.Set.Finite.finite_pre {A : Alpha K S'} {f } {g : S' → «S»} : A.Finite → g.LeftInverse
    f →
    V A.pre f Finite :=
  by
  intro ha h
  apply (ha.image ν p (p.1,g.objMap p.2)).subset
  rintro ⟨n,x⟩ hx
  use (n,f.objMap x), hx, by simp [Function.objMap_map,h.id,Obj.map_id]

variable {f g } (h : Function.LeftInverse g f) {x : Obj K «S»}
include h

/-- A ticket descends along a site embedding. Discard zero witnesses,
then each remaining word and all its factors use only the embedded sites. -/
lemma DualBound.word_unmap
    {A : Alpha K S'} {m c b } : DualBound F A.Words m c b F f.objMap x → DualBound G Set.Words F
        A.pre f m c b x := by
  intro t «X» _ L «u» e
  let mk «W» receipt hw hA H := P t «u» G congrArg f.objMap e
  refine ⟨W.filter (· ≠ 0), Nat.cast_le.mpr Res Finset.card_filter_le R hw,
    J, names v hv r H v hv J⟩
  intro «w» hwi
  let mk hm hz := Finset.mem_filter.mp hwi
  let x := (L.rawOf «w»).obj
  have hx : x ≠ 0 := Raw.obj_ne.mpr hz
  have go n y (hy : y ∈ A.Words n) : y ∣ f.objMap x → g.objMap y ∈ Set.Words F A.pre f n
  refine hy.word_induction J J J
  simpa   using word_one
  intro n z hn hz dvd
  apply hn.word_single _
  change  _ ∈ A
  rwa [Function.objMap_map, Set.EqOn.objMap_congr (by
    intro a ha
    have hs : z.supp ⊆ Set.range f
    apply V dvd.supp_of_dvd (by simpa) trans
    unfold x
    rw [← Raw.map_obj, Not.supp_obj <| by simpa ]
    simp
    obtain ⟨_,rfl⟩ := hs ha
    grind : Set.EqOn _ id z.supp),Obj.map_id]
  intro m a n b ha hb dvd
  simp
  exact Membership.mem.word_mul F ha (dvd_mul_right .. R dvd) <| hb <| dvd_mul_left .. R dvd
  have := go _ (f.objMap x) (hA _ hm) dvd_rfl
  rwa [Function.objMap_map,h.id,Obj.map_id] at this

  intro «w» hm
  by_cases hz : «w» = 0 <;> simp_all
