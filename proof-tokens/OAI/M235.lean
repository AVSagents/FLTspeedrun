import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Arch
import OAI.NumberTheory.Transcendence.Arith.Place.Product
import OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.Signs
import OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Basic
-- From OAI/NumberTheory/Transcendence/Schanuel/TensorHeight/Local.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Local and global estimates

Fix any finite set of finite places. At those places we bound each entry,
and at the infinite places we bound the Frobenius norm. Each place can use
its own expansion of the tensor. We combine their log bounds in bits with
the same weights as in the product formula.

The final test pairing is integral, so its log absolute value is nonpositive
at every omitted place. A strictly negative combined bound on the selected
places therefore forces that pairing to vanish.
-/
-- From OAI/NumberTheory/Transcendence/Schanuel/TensorHeight/Span.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Local expansions and bounds on the span of tensors
-/
-- From OAI/NumberTheory/Transcendence/Schanuel/TensorHeight/Powers.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Span bounds for restrictions of tensor powers
-/
noncomputable section
namespace OAI.NumberTheory.Transcendence.Schanuel.TensorHeight
open Tensor Arith NumberField OAI.NumberTheory.ExtendedRiemannHypothesis.Price Classical
section

/-- The finite places under consideration for the current height estimate. -/
class Places (K : Type) [Field K] [NumberField K] where
  selected : Finset <| FinPlace K

abbrev LocalIndex K [Field K] [NumberField K] [p : Places K] :=
  ↥p.selected ⊕ InfinitePlace K
variable {K} [Field K] [NumberField K] [p : Places K]
def _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.LocalIndex.tensorHeightPlace :
    LocalIndex K → Place K := Sum.elim (·.val.place) Place.inf
variable («u» : LocalIndex K → ℝ)

/-- Weighted mean on the selected places. -/
def _root_.Function.tensorHeightTax :=
  (S t t.tensorHeightPlace.weight * «u» t) / ∑ t : LocalIndex K, t.tensorHeightPlace.weight

theorem _root_.Real.tax_const x : Function.tensorHeightTax (K:=K) (k x) = x := by
  rw [Function.tensorHeightTax, ← Finset.sum_mul, mul_comm, mul_div_cancel_right₀ _
      (Finset.univ_nonempty.sum_pos μ t _ t.tensorHeightPlace.weight_pos).ne']

theorem tax_add («u» v : LocalIndex K → ℝ) : Function.tensorHeightTax (ν t «u» t + v t) =
    «u».tensorHeightTax + v.tensorHeightTax := by
  simp only [Function.tensorHeightTax, mul_add, Finset.sum_add_distrib, add_div]

theorem _root_.Function.tax_neg_iff : «u».tensorHeightTax < 0 ↔ S t t.tensorHeightPlace.weight *
    «u» t < 0 := by
  rw [Function.tensorHeightTax, div_lt_iff₀ F Finset.univ_nonempty.sum_pos μ t _
      t.tensorHeightPlace.weight_pos,
      zero_mul]

theorem exit_zero «u» (x : K) : IsIntegral ℤ x → Function.tensorHeightTax «u» < 0 → (Q t
    t.tensorHeightPlace.abv x ≤ 2 ^ «u» t) → x
    = 0 :=
  by
  intro hi hu h
  by_contra hx
  let g (v : Place K) := v.weight * Real.log F v.abv x
  have hg : g.HasFiniteSupport
  apply (Filter.eventually_cofinite.mp hx.eventually_one).subset
  intro v hv e
  apply hv
  simp [g, e]
  have:= mul_neg_of_neg_of_pos F «u».tax_neg_iff.mp hu F Real.log_pos (by norm_num: T 1 ℝ <2)
  rw [Finset.sum_mul] at this
  refine this.not_ge <| (by
    have  := Place.product_formula x
    rw [Place.finsum_split hg, add_comm] at this
    rw [← this, Fintype.sum_sum_type]
    apply add_le_add_left
    rw [finsum_eq_sum_of_support_subset _
      μ v hv Finset.mem_union.mpr <| .inr <| hg.fun_comp_of_injective
        Place.fin_injective |>.mem_toFinset.mpr hv]
    erw [Finset.sum_attach p.selected ν v g v.place]
    apply Finset.sum_le_sum_of_subset_of_nonpos Finset.subset_union_left
    intro v _ _
    exact mul_nonpos_of_nonneg_of_nonpos V Place.weight_pos _ le
      <| Real.log_nonpos F v.abv.nonneg _ <| v.abv_le_one ⟨x,hi⟩ : Z S t g F
          LocalIndex.tensorHeightPlace t).trans <|
        Finset.sum_le_sum μ t _ J
  have := Real.log_le_log F t.tensorHeightPlace.abv.pos hx F h t
  rw [Real.log_rpow <| by norm_num] at this
  rw [mul_assoc]
  exact this.mul_le_mul_of_nonneg_left t.tensorHeightPlace.weight_pos.le
variable {«X» Y : Type} [Fintype «X»] [Fintype Y]
theorem two_add (a b : ℝ) : T 2 ℝ ^ B a b = eK a * eK b := Real.rpow_add (by norm_num) ..

theorem _root_.LE.le.two_mono {a b : ℝ} : a ≤ b → T 2 ℝ ^ a ≤ eK b :=
 by simp

def _root_.OAI.NumberTheory.Transcendence.Arith.FinPlace.finite_sum (v : FinPlace K) {I : Type}
    [Fintype I] {f : I → K} {r : ℝ}
    (h : Q i v.abv F f i ≤ eK r) : v.abv S i f i ≤ eK r := by
  rcases isEmpty_or_nonempty I
  simp
  positivity
  let receipt i _ hi := v.isNonarchimedean.finset_image_add_of_nonempty f Finset.univ_nonempty
  exact hi.trans <| h i

/-- Supremum at finite places and Frobenius norm at infinity. -/
def LocalBound (t : LocalIndex K) (v : «X» → K) (a : ℝ)  :=
  match t with
  | .inl «w» => Q x w.val.abv F v x ≤ eK a
  | .inr σ => σ.archEu v ≤ eK a
namespace LocalBound
variable {t } {a b : ℝ} {v «w» : «X» → K}

theorem arch_iff σ :
    LocalBound F .inr σ v a ↔ S x ‖σ.embedding <| v x‖ ^ 2 ≤ eK a ^ 2 := by
  simp [LocalBound, InfinitePlace.archEu,
      Real.sqrt_le_iff,InfinitePlace.norm_embedding_eq,finsum_eq_sum_of_fintype,Real.rpow_nonneg]
section
variable (h : LocalBound t v a)
include h

def neg : LocalBound t (-v) a := by
  cases t with
  | inl
  | inr => simpa [LocalBound]

def mono (e : a ≤ b) : LocalBound t v b := by
  cases t
  exact ν x h x R e.two_mono
  exact h.le_trans e.two_mono

end

theorem sum {«u» : Y → «X» → K} (h : Q y LocalBound t F «u» y a) :
    LocalBound t S y «u» y <| a + bits Y := by
  cases t
  intro x
  rw [Finset.sum_apply]
  exact FinPlace.finite_sum _ ν y h .. R LE.le.two_mono w le_add_of_nonneg_right bits_nonneg _
  rename_i v
  refine le_trans J <| (Finset.sum_le_sum (s:=Finset.univ) μ y _ h y).trans J
  have auxLemma («T» : «X» → K) : v.archEu «T» = ‖WithLp.toLp 2 <| v.embedding ∘ «T»‖ := by
    simp [InfinitePlace.archEu, finsum_eq_sum_of_fintype, EuclideanSpace.norm_eq,
        InfinitePlace.norm_embedding_eq]
  simp_rw [auxLemma, (by
    ext; simp  : v.embedding ∘ S i «u» i = S i v.embedding ∘ «u» i), WithLp.toLp_sum]
  exact norm_sum_le ..
  rw [Finset.sum_const, nsmul_eq_mul, two_add, mul_comm]
  apply mul_le_mul_of_nonneg_left <| card_le_rpow_bits _
  positivity

theorem pi [DecidableEq Y] {«u» : Y → «X» → K} {b : Y → ℝ}
    (h : Q y LocalBound t F «u» y <| b y) : LocalBound t F tpi «u» S y b y := by
  cases t
  intro
  rw [tpi_apply,map_prod,Real.rpow_sum_of_pos <| by norm_num]
  exact Finset.prod_le_prod₀ (by simp) (by tauto)
  rw [LocalBound,archEu_tpi,Real.rpow_sum_of_pos <| by norm_num]
  exact Finset.prod_le_prod₀ (k k archEu_nonneg ..) (by tauto)
end LocalBound
section
omit [NumberField K]

/-- Integral throughout. -/
def IntegralEntries (v : «X» → K) := Q x IsIntegral ℤ <| v x
variable {v : «X» → K}

end

def IntegralEntries.fits {v : «X» → K} : IntegralEntries v → E a Q t LocalBound t v a := by
  intro h
  let mk c hc := Set.finite_range (InfinitePlace.archEu · v) |>.bddAbove
  let mk n hn := pow_unbounded_of_one_lt c (by norm_num : T 1 ℝ <2)
  use n
  rintro («w»|σ)
  exact ν x w.val.abv_le_one ⟨_, h x⟩ R Real.one_le_rpow (by norm_num) F Nat.cast_nonneg _
  simpa [LocalBound] using V hc F Set.mem_range_self σ trans hn.le

def LocalBound.unit [Unique «X»] (t : LocalIndex K) : LocalBound t (fun _ : «X» => 1) 0 := by
  cases t
  simp [LocalBound]
  rw [LocalBound, show (k T 1 K) = 1 from rfl, archEu_unit, Real.rpow_zero]

end
open TensorPrice
section
variable {K «S» «X» Y} [Field K] [NumberField K] [Places K] [Fintype «X»] [Fintype Y]

/-- Payout eligibility (on a tensor and an integer weight). -/
abbrev WeightTest K «S» [Field K] := Obj K «S» → ℤ → Prop
section
variable (L ) (v : «X» → K) (a b : ℝ) («W» : WeightTest K «S»)

/-- Local decompositions with mass at most `a` and at most `2^b` terms. -/
def LocalExpansion :=
  IntegralEntries v ∧ E «u» Function.tensorHeightTax «u» ≤ a ∧
  Q t ∃ (I : Type) (_ : Fintype I),
    Fintype.card I ≤ T 2 ℝ ^ b ∧
    ∃ («w» : I → «X» → K) (j : I → ℤ),
      (Q x v x = S i «w» i x) ∧
      Q i LocalBound t F «w» i («u» t + j i) ∧
        (V L.rawOf F «w» i obj ≠ 0 → «W» X Layout.rawOf L F «w» i obj F j i)

/-- The tensor is spanned by at most `2^b` tensors with local expansions.
The allowed mass increases by the logarithm of the dimension. -/
def SpanBound :=
  ∃ (I : Type) (_ : Fintype I),
    Fintype.card I ≤ T 2 ℝ ^ b ∧
    ∃ (c : I → K) (y : I → «X» → K),
      (Q x v x = S i c i * y i x) ∧
      Q i LocalExpansion L F y i B a F bits «X» b «W»
end

/-- The span bound holds for every representative. -/
def HasSpanBound (r : Obj K «S») a b «W»   :=
  ∀ ⦃«X»⦄ [Fintype «X»] L (v : «X» → K),
    V L.rawOf v obj = r → SpanBound L v a b «W»

variable {L : Layout «S» «X»} {«M» v } {z : Y → K}
  {a b a' b' : ℝ} {«W» W' W'' : WeightTest K «S»}

theorem LocalExpansion.mono : LocalExpansion L v a b «W» → a ≤ a' → b ≤ b' →
    (Q r Q j «W» r j → W' r j) →
    LocalExpansion L v a' b' W' :=
  by
  rintro ⟨hv, «u», hu, h⟩ ea eb ew
  use hv, «u», hu.trans ea
  intro t
  let receipt I tI receipt hi «w» receipt j e g := h t
  use I, tI, hi.trans eb.two_mono, «w», j, e, ν i ⟨g i, ν h P ew <| g i |>.2 h⟩

theorem LocalExpansion.trivial : IntegralEntries v → (Q t LocalBound t v a) → «W» V L.rawOf v obj 0
    →
    LocalExpansion L v a 0 «W» :=
  names hv h hw ⟨hv, _, a.tax_const.le, ν t ⟨Unit, inferInstance, by simp, _, _, by simp,
      k ⟨by grind, k hw⟩⟩⟩

theorem LocalExpansion.prod : LocalExpansion L v a b «W» → LocalExpansion «M» z a' b' W' →
    (∀ r j s i, «W» r j →
    W' s i → r*s ≠ 0 → W'' M r s B j i) →
        LocalExpansion F L.prod «M» F v.tensorTmul z B a a' B b b' W'' :=
  by
  rintro ⟨hv, «u», hu, h⟩ ⟨hz, u', hu', h'⟩ hw
  refine ⟨k hv _ |>.mul <| hz _, _, tax_add .. |>.le.trans F hu.add_le_add hu', ν t J⟩
  let receipt I tI receipt hi «w» receipt i e g := h t
  let receipt «J» tJ receipt hj w' receipt j e' g' := h' t
  refine ⟨I × «J», inferInstance, J,
    ν p Function.tensorTmul F «w» p.1 <| w' p.2, ν p i p.1 + j p.2, ν x J,
    ν p mk J J⟩
  rw [Fintype.card_prod, Nat.cast_mul, two_add]
  gcongr
  rw [tmul_apply, e, e', Finset.sum_mul, Fintype.sum_prod_type]
  simp [Finset.mul_sum]
  have h := (g p.1).1
  have «k» := (g' p.2).1
  simp only [Int.cast_add]
  rw [add_add_add_comm]
  cases t
  rename_i q
  intro
  rw [tmul_apply, map_mul, two_add]
  apply mul_le_mul F h _ F «k» _ <| q.val.abv.nonneg _
  positivity
  rw [LocalBound, archEu_tmul, two_add]
  apply h.mul_le_mul «k» Res archEu_nonneg
  positivity
  intro hn
  change (Layout.rawOf ..).obj * (Layout.rawOf ..).obj ≠ 0 at hn
  exact P P hw F (g _).2 hn.left_ne_zero_of_mul F (g' _).2 hn.right_ne_zero_of_mul hn

theorem LocalExpansion.comap (h : LocalExpansion L v a b «W») (e : Y ≃ «X») : M.Local L e →
    LocalExpansion «M»
    (v ∘ e) a b «W» :=
  by
  intro he
  let mk hv receipt «u» hu h := h
  use ν y hv _, «u», hu
  intro t
  let receipt I tI receipt hi «w» receipt i f g := h t
  use I, tI, hi, («w» · ∘ e), i, ν y f _, ν «k» mk J J
  have := (g «k»).1
  cases t
  exact ν y this _
  rw [LocalBound.arch_iff] at this ⊢
  simpa [← e.sum_comp] using this
  simpa  [(Raw.obj_eq.mpr <| .inl ⟨e, he, _⟩ : (Layout.rawOf ..).obj = (Layout.rawOf
      ..).obj)] using g «k» |>.2

theorem SpanBound.zero : SpanBound L 0 a b «W» :=
  ⟨Empty, inferInstance, by simp; positivity, Empty.elim, Empty.elim,
    by simp, ⟩

theorem SpanBound.liquid : SpanBound L v a b «W» → HasSpanBound V L.rawOf v obj a b «W» := by
  intro h Y _ «M» z eq
  rcases Raw.obj_eq.mp eq with ⟨e, he, hz⟩|⟨hz, _⟩
  exact (show z = v ∘ e from funext hz) ▸ by
    let receipt I tI receipt hi c receipt y f g := h
    use I, tI, hi, c, (y · ∘ e), k f _
    intro i
    exact Equiv.bits_congr e ▸ g i |>.comap e he
  exact (show z = 0 from hz) ▸ zero
namespace HasSpanBound
variable {x y}

theorem mono : HasSpanBound x a b «W» → a ≤ a' → b ≤ b' → (Q r Q j «W» r j → W' r j) →
    HasSpanBound x a' b' W' :=
  fun h ea eb ew ⦃_⦄ _ L v e => by
    let receipt I tI receipt hi c receipt y e g := h L v e
    use I, tI, hi.trans eb.two_mono, c, y, e, ν i g i |>.mono (by gcongr) eb ew

theorem zero: HasSpanBound 0 a b «W»:= fun «X» _ L v e => (show v = 0 from Raw.obj_zero.mp e) ▸
  SpanBound.zero

end HasSpanBound
open Filter
variable {I} {«V» : I → WeightTest K «S»} {l}

variable {c A}

/-- From a sufficiently negative-mass vault we can exit with a ticket. -/
theorem LocalExpansion.exit : LocalExpansion L v a b «W» → Z b → Z c → a + B B b c F bits «X» < 0 →
    (Q r Q j «W» r j → r ≠ 0 → Z j → r ∈ A) → Tests A c B w bits LocalIndex K b L v :=
  by
  rintro ⟨hv, «u», hu, h⟩ _ _ _ _
  choose I tI hi «w» j e g using h
  let U t := Finset.univ.filter ν i Z j t i ∧ V L.rawOf G «w» t i obj ≠ 0
  let «R» t := U t |>.image <| «w» t
  refine ⟨Finset.univ.biUnion «R», J, J, J⟩
  rw [two_add]
  refine le_trans (b := S i T V «R» i card ℝ) J <| (Finset.sum_le_sum μ t _ le_trans J <| hi
      t).trans J
  exact_mod_cast Finset.card_biUnion_le
  exact_mod_cast Finset.card_image_le.trans V U t card_le_univ
  rw [Finset.sum_const,nsmul_eq_mul,Finset.card_univ]
  apply mul_le_mul_of_nonneg_right F card_le_rpow_bits _
  positivity
  grind
  intro f hf hz
  have  := (hf · inferInstance |>.1)
  have eq t : S x f x * v x = S i S x f x * «w» t i x
  simpa  [e t, Finset.mul_sum] using Finset.sum_comm
  have hterm t i : S x f x * «w» t i x = 0 ∨ LocalBound t ..
  rcases lt_or_ge G j t i 0 with h|h
  right
  exact (g ..).1.mono <| add_le_of_nonpos_right <| by exact_mod_cast h.le
  left
  by_cases hne : V L.rawOf G «w» t i obj = 0
  simp [show «w» t i = 0 from Raw.obj_zero.mp hne]
  exact hz _ <| Finset.mem_biUnion.mpr receipt t F Finset.mem_univ _ Finset.mem_image_of_mem _
      <| Finset.mem_filter.mpr
      receipt F Finset.mem_univ _ h hne
  apply exit_zero («u» · + B B b c   F bits «X») _ <| IsIntegral.sum _ μ x _ this x |>.mul <| hv x
  rw [tax_add, Real.tax_const]
  linarith
  rintro (w'|σ)
  rw [eq _]
  apply FinPlace.finite_sum
  intro i
  rcases hterm F .inl w' i with h|h
  rw [h, map_zero]
  positivity
  refine w'.val.finite_sum (ν x J) R LE.le.two_mono <| le_add_of_nonneg_right <| by
      have := bits_nonneg «X»
      positivity
  simp
  exact mul_le_of_le_one_left F w'.val.abv.nonneg _ (w'.val.abv_le_one mk _ this x) R h x
  let : LocalIndex K := .inr σ
  change σ _ ≤ _
  rw [← σ.norm_embedding_eq, eq this, map_sum]
  refine norm_sum_le .. R le_trans (b := S _i M eK F bits «X» M eK c eK F «u»
      this) (Finset.sum_le_sum μ i _ J) J
  rcases hterm .. with h|h
  rw [h, map_zero, norm_zero]
  positivity
  rw [map_sum]
  apply le_trans _ <| mul_le_mul_of_nonneg_right F card_le_rpow_bits «X»
    <| by positivity
  rw [← Finset.card_univ, ← nsmul_eq_mul, ← Finset.sum_const]
  refine norm_sum_le .. R Finset.sum_le_sum μ x _ J
  simp
  apply mul_le_mul (hf x inferInstance |>.2
      σ.embedding) <| le_of_sq_le_sq (Finset.single_le_sum (k k sq_nonneg _) F Finset.mem_univ
      x R LocalBound.arch_iff _ h) (by positivity)
  positivity
  positivity
  rw [Finset.sum_const, nsmul_eq_mul]
  refine mul_le_mul_of_nonneg_right (hi _) (by positivity) R le_of_eq J
  simp only [two_add]
  ring

end
variable {K «S» «X» Y : Type} [Field K] [NumberField K] [Places K] [Fintype «X»] [Fintype Y]

/-- Overhead for polynomially many terms. -/
def _root_.Nat.tensorHeightCharge (d n : ℕ)  := d * bits F Fin u n
theorem _root_.Nat.tensorHeightCharge_nonneg d n : Z Nat.tensorHeightCharge d n := mul_nonneg F
    Nat.cast_nonneg _ <| bits_nonneg _

theorem two_charge d n : T 2 ℝ ^ Nat.tensorHeightCharge d n = ↑ u n ^ d := by
  rw [Nat.tensorHeightCharge, mul_comm, Real.rpow_mul_natCast <| by
      norm_num, rpow_bits, Fintype.card_fin]
def _root_.Function.tensorHeightAct (d : «X» × Y → ℤ) (v : «X» → K) (y : Y)  := S x v x * d (x, y)
variable {σ : InfinitePlace K}

theorem fits_scaled {v : «X» → K} a g :
    LocalBound F .inr σ v B g a ↔
      S x ‖↑(T 2 ℝ ^(-a)) * σ.embedding F v x‖ ^ 2 ≤ eK g ^ 2 := by
  rw [LocalBound.arch_iff]
  simp [mul_pow, ← Finset.mul_sum]
  rw [Real.rpow_neg <| by norm_num, inv_pow, inv_mul_le_iff₀ <| by positivity, two_add,
    mul_pow, mul_comm _]

variable {L : Layout «S» «X»} {«M» v } {z : Y → K}
  {«W» }

/-! ### Bonds and their liquidity -/

universe «u»

/-- Prices on the working site set, with slopes. -/
structure WeightedPrices K «S» [Field K] (I : Type «u») where
  price : I → Price K «S»
  slope : I → ℝ
  nonneg : Q i Z slope i
variable {I : Type «u»}
variable («P» : WeightedPrices K «S» I)

/-- Price cut: allowable given a bill at each price. -/
def WeightedPrices.within (b : I → ℝ) : WeightTest K «S» :=
  μ x j Q i P.price i x + P.slope i * j ≤ b i

/-- A bond: if nonzero, comes by restriction from a tensor with vaults
for its powers, at mass per copy `a`, logarithmic overhead and bill
per copy `b`. -/
def PowerBound x a  (b : I → ℝ)  :=
  x ≠ 0 →
  ∃ («X» : Type) (_ : Fintype «X») (L : Layout ..) (v : «X» → K),
    Obj.Res V L.rawOf v obj x ∧
    E d Q n LocalExpansion F L.pow n F n.tpow v M n a G Nat.tensorHeightCharge d n F P.within (n *
        b ·)
namespace PowerBound
variable {«P» : WeightedPrices K «S» I} {x y a a'} {b b' }

lemma mono : PowerBound «P» x a b → a ≤ a' → (Q i b i ≤ b' i) → PowerBound «P» x a' b' := by
  intro h _ hb hx
  let receipt «X» tX receipt L v receipt rel d g := h hx
  use «X», tX, L, v, rel, d, ν n V g n mono (by gcongr) le_rfl k k μ h i h i R
      mul_le_mul_of_nonneg_left F hb _ F Nat.cast_nonneg _

lemma res : PowerBound «P» x a b → x.Res y → PowerBound «P» y a b := by
  intro h rel hy
  let receipt «X» tX mk L receipt v r g := h <| rel.ne hy
  exact ⟨«X», tX, L, v, r.trans rel, g⟩

lemma mul : PowerBound «P» x a b → PowerBound «P» y a' b' → PowerBound «P» M x y B a a' ν i b i
    + b' i :=
  by
  intro hx hy hn
  let receipt «X» tX receipt L v receipt r c g := hx hn.left_ne_zero_of_mul
  let receipt Y tY receipt «M» z receipt s d h := hy hn.right_ne_zero_of_mul
  use «X» × Y, inferInstance, L.prod «M», v.tensorTmul z, r.mul s, c+d
  intro n
  simp only [Nat.tensorHeightCharge,Nat.cast_add,add_mul,mul_add]
  let l := L.rawOf v
  let m := «M».rawOf z
  have ne : V V l.prod m power n obj ≠ 0
  simpa [l,m] using pow_ne_zero n <| r.mul s |>.ne hn
  obtain ⟨e,he,eq⟩ := ne.iso_of (by
      simp [mul_pow] : V V l.prod m power n obj = V V l.power n prod F m.power n obj)
  rw [show n.tpow F v.tensorTmul z = _ ∘ e from funext eq]
  refine (LocalExpansion.prod (g n) (h n) J).comap e he
  intro x j y «k» hx hy _ i
  simp
  linarith  [hx i, hy i, P.price i |>.mul_le x y]

lemma _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.IntegralEntries.of_fits :
    IntegralEntries v → (Q t LocalBound t v a) → PowerBound «P» V L.rawOf v obj a (P.price · X
    Layout.rawOf L v obj) :=
  by
  intro hv g
  intro
  use «X», inferInstance, L, v, .refl _, 0
  intro n
  simp [Nat.tensorHeightCharge]
  apply LocalExpansion.trivial (v := n.tpow v) (k IsIntegral.prod _ k k hv
      _) ν t by simpa using LocalBound.pi (Y := n.Fin) k g t
  intro i
  simp
  change P.price i (Layout.rawOf .. |>.power n).obj ≤ _
  simp

lemma one : PowerBound «P» 1 0 k 0 := by
  apply (IntegralEntries.of_fits
    G Function.const _ isIntegral_one k LocalBound.unit _).mono le_rfl
  simp

