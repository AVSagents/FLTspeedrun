import OAI.M225
import OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.Signs
import OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Duality
import OAI.NumberTheory.Transcendence.Tensor.Tropical.Separation
import OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Crossing
-- From OAI/NumberTheory/Transcendence/Schanuel/TensorPrice/Composition.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Transcendence/Schanuel/TensorPrice/Menu.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# TensorPrice: the menu semiring.

`Menu` is a bundled finite live set
of objects (zeros harmless; live = at least one nonzero).
We connect to the earlier tropical duality.
-/
-- From OAI/NumberTheory/Transcendence/Schanuel/TensorPrice/Mask.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# TensorPrice: amortized splicing and transactions

This file proves the general purchase rule `splice`,
and develops properties of transactions preparing for separation.
-/
namespace OAI.NumberTheory.Transcendence.Schanuel.TensorPrice
open Tensor Classical Filter Pointwise
section

variable {K «S» I} [Field K]
  {A «B» «C» : Alpha K «S»} {r m} {x : Obj K «S»}

def Rate (A : Alpha K «S») m x r   :=
  Q c OVal c → Q ε OVal ε →
    E D D.Finite ∧ D ⊆ A ∧
      tail n atTop DualBound F D.Words M m n M c (m*n : ) M B r ε (m*n : ) <| x^n

/-- Replace all words in B: charge r per copy, plus slack, with
precision budget permitted to increase on short words. -/
def Elastic (A «B» : Alpha K «S») r   :=
  Q c OVal c → Q ε OVal ε →
    E D D.Finite ∧ D ⊆ A ∧
      tail N atTop ∀ n ≤ N, Local x F «B».Words n DualBound F D.Words n M c N B M r n M ε N x

lemma _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Alpha.Complete.elastic_of :
    A.Complete → Z r → B.Finite → (Q m Q x (m,x) ∈ «B» → OVal m → Rate A m x r) →
    Elastic A «B» r :=
  by
  intro hc hr hf h
  induction «B»,hf using Set.Finite.induction_on with
  | empty =>
             intro c _ ε he
             use ∅, Set.finite_empty, Set.empty_subset _, Eventually.of_forall fun N n _ x h => J
             have  := by
               change (Multiplicative.ofAdd n,x) ∈ Submonoid.closure _ at h
               simpa [Alpha.generators] using h
             rw [this.1,this.2]
             apply V word_one.dualBoundRefl _ mono Set.Subset.rfl le_rfl
             positivity
  | @insert p «B» _ hf ih =>
    let mk m x := p
    specialize ih names m y hy h m y <| Set.mem_insert_of_mem _ hy
    rcases m.eq_zero_or_pos with z|hm
    subst m
    simpa only [Elastic, Set.Words, Alpha.generators, Set.insert_inter_of_notMem
      <| show (0,x) ∉ {p  | OVal p.1} by simp]
    have small c (hpos : OVal c) ε (he : OVal ε) : E D D.Finite ∧ D ⊆ A ∧
      tail N atTop Q i m*i ≤ N → DualBound F D.Words M m i M c N B M r (m*i : ) M ε N (x^i)
    let receipt p hp «u» := hc m hm x
    let mk «E» receipt fe se e := u.powers
    let mk «M» hM := exists_nat_gt <| p/ε
    rw [he.div_lt_iff₀, mul_comm ..] at hM
    have : OVal «M»
    apply Nat.pos_of_ne_zero
    rintro rfl; grind
    let mk D receipt fd sd d := G P h Res Set.mem_insert hm M c «M» (by positivity) ε he
    let mk N₀ d' := eventually_atTop.1 d
    use D ∪ «E», fd.union fe, sd.union_subset se
    filter_upwards [eventually_ge_atTop <| «M»*N₀] with N hN
    intro «k» hi
    rcases le_total («M»*«k») N with z|z
    apply X e «k» _ mono Set.subset_union_right.words_mono le_rfl
    apply le_add_of_nonneg_of_le (by positivity)
    have := Nat.cast_le (α := ℝ) |>.mpr z
    push_cast at this
    nlinarith
    apply X d' «k» G Nat.le_of_mul_le_mul_left F hN.trans z this mono
        Set.subset_union_left.words_mono
    rw [mul_assoc, ← Nat.cast_mul]
    gcongr
    exact z.trans <| Nat.mul_le_mul_left _ <| Nat.le_mul_of_pos_left _ hm
    rw [add_mul]
    gcongr
    obtain ⟨a,ha,light⟩ := hf.words_light
    intro c hc ε he
    let := ε/2
    obtain ⟨D,fd,sd,t⟩ := small B c a (by positivity) this he.half_pos
    obtain ⟨b,hb,l⟩ := fd.words_light
    obtain ⟨«E»,fe,se,«u»⟩ := ih B c b (by positivity) this he.half_pos
    use D ∪ «E», fd.union fe, sd.union_subset se
    filter_upwards [t,«u»] with N t «u»
    intro n hn xx hx
    obtain ⟨i,j,z,hz,rfl,rfl⟩ : ∃ i j z, z ∈ B.Words j ∧ n=m*i+j ∧ xx=x^i*z
    refine hx.word_induction (by use 0,0,1,word_one; simp) J J
    rintro n y hn (g|g)
    cases g
    use 1,0,1,word_one
    simp
    use 0,n,y,hn.word_single g
    simp
    rintro _ _ _ _ ⟨i,j,a,ha,rfl,rfl⟩ ⟨s,t,b,hb,rfl,rfl⟩
    refine ⟨i+s,_,_,ha.word_mul hb,J⟩
    grind [pow_add]
    specialize t i (by omega)
    specialize «u» j (by omega) z hz
    rw [add_mul] at t «u»
    refine (t.mul «u» (P light hz |>.mono <| by gcongr <;> omega)
      μ _ h by
      apply P l h |>.mono
      gcongr <;> omega).mono J le_rfl J
    rintro _ ⟨_,p,_,q,rfl⟩
    exact Membership.mem.word_mul F Set.subset_union_left.words_mono p F
        Set.subset_union_right.words_mono q
    grind
section
variable (hc : A.Complete) (hm : OVal m)

def _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Alpha.Complete.rate_multiples (h :
    Q c OVal c → Q ε OVal ε →
      E «J» OVal «J» ∧ E D D.Finite ∧ D ⊆ A ∧
        tail n atTop DualBound F D.Words M m M «J» n M c (m*M «J» n:) M ε (m*M «J» n:) <| x^ M «J»
            n) :
    Rate A m x 0 := by
  let receipt p hp «u» := hc m hm x
  let mk «E» receipt fe se v := u.powers
  let receipt a ha la := x.exists_light
  intro c hc ε he
  let receipt «J» hJ mk D receipt fd sd t := h B M 2 c  a (by positivity) cap ε 2 <| by positivity
  let receipt b _ lb := fd.words_light
  let mk n₀ t' := eventually_atTop.1 t
  use D ∪ «E», fd.union fe, sd.union_subset se
  filter_upwards [eventually_ge_atTop _, eventually_ge_atTop
    «J»,(tendsto_natCast_atTop_atTop.const_mul_atTop
    <| show OVal ε/2 by positivity).eventually_ge_atTop _] with N hn hn' hM
  let receipt n i mk hni receipt hi hmin hpos : ∃ n i, N = «J»*n + i ∧ i < «J» ∧ n₀ ≤ n ∧ OVal n :=
    ⟨_,_,Nat.div_add_mod .. |>.symm,hJ.mod_lt _,
      hJ.le_div_iff_mul_le.mpr hn, hn'.div_pos hJ⟩
  subst N
  let L := m * B M «J» n  i
  have  := hi.le.le_trans F hpos.le_mul_of_pos_right _
  rw [pow_add]
  refine X t' n hmin mono Set.Subset.rfl (by
    rw [add_mul, mul_comm 2 c, mul_assoc]
    exact add_le_add G mul_le_mul_of_nonneg_left (by
     exact_mod_cast (by
      rw [two_mul, ← Nat.mul_add]
      exact Nat.mul_le_mul_left _ <| Nat.add_le_add_left this _)) hc.le G mul_le_mul_of_nonneg_left
          F Nat.cast_le.mpr w this.trans hm.le_mul_of_pos_left _
          ha) le_rfl |>.mul G v i _ J F lb _ |>.mono J le_rfl J
  clear this hi hn hn' hM L
  induction i
  simpa using Obj.Light.one ..
  rename_i ih
  simpa [pow_succ,mul_add] using ih.mul la
  rw [Nat.mul_add]
  rintro _ ⟨_,g,_,«k»,rfl⟩
  exact Membership.mem.word_mul F Set.subset_union_left.words_mono g F
      Set.subset_union_right.words_mono «k»
  have := Nat.mul_le_mul_left m <| Nat.le_add_right M «J» n i
  linarith  [(by gcongr : ε/2 * (m * M «J» n : ) ≤ ε/2 * L), mul_le_mul_of_nonneg_left F
      Nat.cast_le.mpr hi.le hp R hM.trans <| mul_le_mul_of_nonneg_left w Nat.cast_le.mpr
      hm.le_mul_of_pos_left _ <| by positivity]

def _root_.LT.lt.rate_splice (h : Q c OVal c → Q ε OVal ε →
      E «J» OVal «J» ∧ E «B» B.Finite ∧
        (Q n Q y (n,y) ∈ «B» → OVal n → Rate A n y ε) ∧
        tail n atTop DualBound G Set.Words «B» M m M «J» n M c (m*M «J» n:) M ε (m*M «J» n:)
            <| x^ M «J» n) :
    Rate A m x 0 := by
  apply hc.rate_multiples hm
  intro c hpos ε he
  let := ε/3
  let receipt «J» hJ mk «B» receipt fb g t := h c hpos this <| by positivity
  let mk D receipt fd sd «u» := hc.elastic_of (by positivity) fb g c hpos this <| by positivity
  use «J», hJ, D, fd, sd
  filter_upwards [t,(tendsto_id.tendsto_atTop_mono ν n hJ.le_mul_of_pos_left n R
      hm.le_mul_of_pos_left _).eventually «u»] with n tn un
  intro _ _ _ _ e
  convert (P tn _ e).trans (μ _ hw P (un _ le_rfl _ hw) _ rfl) using 1
  ring

lemma Rate.mono {s } : Rate A m x r → A ⊆ «B» → r ≤ s → Rate «B» m x s := by
  intro h f _ c hc ε he
  let mk D receipt fd sd t := h c hc ε he
  use D, fd, sd.trans f, t.mono μ _ tn by
    apply tn.mono Set.Subset.rfl le_rfl
    gcongr

lemma Single.rate : Single A m x (r*m) → Rate A m x r := by
  intro h c _ ε he
  let mk D receipt fd sd t := h.powers
  use D, fd, sd, Eventually.of_forall ν n P t |>.mono Set.Subset.rfl le_rfl J
  push_cast
  rw [mul_assoc]
  gcongr
  linarith

def _root_.LT.lt.rate_of_exact (h : Q ε OVal ε → E «J» OVal «J» ∧
      Single A M m «J» (x^«J») M ε (m*«J» : )) :
    Rate A m x 0 := by
  apply hc.rate_multiples hm
  intro c _ ε he
  let receipt «J» hJ g := h ε he
  let mk D receipt fd sd t := g.powers
  use «J», hJ, D, fd, sd, Eventually.of_forall ν n J
  rw [← Nat.mul_assoc, pow_mul]
  apply P t |>.mono Set.Subset.rfl le_rfl
  grind
end

lemma Rate.substitute : Rate «B» m x 0 → A.Complete → OVal m → (Q n Q y (n,y) ∈ «B» → OVal n →
    Rate A n y 0) → Rate A m x 0 :=
  by
  intro h hc hm g
  apply hm.rate_splice hc
  intro c hc ε he
  let mk D receipt fd sd t := h c hc ε he
  use 1, one_pos, D, fd, fun n y hy hn => g n y F sd hy hn |>.mono Set.Subset.rfl he.le
  simp_all
variable {U «V» «W» : Set G Obj K «S»}

lemma buy_iff : AsymptoticSpan x «V» ↔ Rate F Packets «V» 1 x 0 := by
  constructor
  intro h c _ ε he
  simpa  using h c ε he
  intro h c ε he
  obtain ⟨D,fd,sd,t⟩ := h _ F one_pos.lt_of_lt_of_le Res le_max_left ε he
  simp only [one_mul,zero_add] at t
  use D, fd, sd, t.mono μ _ tn tn.mono Set.Subset.rfl
    (mul_le_mul_of_nonneg_right Res le_max_right <| by positivity) le_rfl

lemma AsymptoticSpan.zero («V» : Set <| Obj K «S») : AsymptoticSpan 0 «V» := buy_iff.mpr <|
    Single.rate ⟨∅,Set.finite_empty,Set.empty_subset _, k P Set.dualBoundZero _⟩

lemma AsymptoticSpan.res (h : ∃ y ∈ «V», y.Res x) : AsymptoticSpan x «V» := by
  rw [buy_iff]
  apply Single.rate
  simp
  apply Single.atom _ one_pos
  simpa [Packets]

/-- Scale lengths in an alphabet. -/
def _root_.Nat.tensorPricePad : ℕ → Alpha K «S» → Alpha K «S» := μ «k» A (ν p («k»*p.1,p.2)) '' A

lemma _root_.LT.lt.words_pad {«k» } : OVal «k» → A.Words m ⊆ Set.Words F «k».tensorPricePad A M «k»
    m := by
  intro hk x hx
  refine hx.word_induction word_one J J
  exact fun m y hm hy => LT.lt.word_single ⟨_,hy,rfl⟩ <| Nat.mul_pos hk hm
  intro m x n y hx hy
  simpa  [mul_add] using hx.word_mul hy

lemma AsymptoticSpan.padded: AsymptoticSpan x («V» ^ m) → OVal m → Rate F Packets «V» m x 0 := by
  intro h hm c _ ε he
  obtain ⟨D,f,g,t⟩ := h _ M ε m <| by positivity
  refine ⟨_, f.image _, J, t.mono μ _ tn tn.mono hm.words_pad J J⟩
  rintro _ ⟨_,hy,rfl⟩
  let receipt z hz r := g hy
  use z
  constructor
  rwa [pow_mul]
  assumption
  rw [Nat.cast_mul,mul_assoc]
  grind

/-! ### Transactions -/

lemma Live.mono : Live U → U ⊆ «V» → Live «V» := μ h g let receipt _ a b := h; receipt _ F g a b
lemma _root_.Ne.liveSingleton : x ≠ 0 → Live {x} := by tauto

lemma Live.mul : Live U → Live «V» → Live M U «V» :=
  μ h g let receipt _ a b:= h; let receipt _ c d:= g; receipt _ F a.mul_mem_mul c b.mul_ne_zero d

lemma Live.pow (h : Live U) (n : ℕ) : Live <| U^n :=
  let receipt _ a b := h; receipt _ a.pow_mem_pow b.pow_ne_zero n
def Dominated (U «V» : Set <| Obj K «S»)  := ∀ ⦃x⦄, x ∈ U → ∃ y ∈ «V», y.Res x
lemma _root_.LE.le.of_sub : U ⊆ «V» → Dominated U «V» := by tauto

lemma Dominated.tx : Dominated U «V» → AsymptoticOrder U «V» := by
  intro h _ _ _ f m x hx s z g
  have a : Dominated ((f.objMap '' U)^m) ((f.objMap '' «V»)^m)
  clear g hx
  induction m
  exact Set.Subset.rfl.of_sub
  rename_i ih
  rintro _ ⟨_,a,_,⟨x,hx,rfl⟩,rfl⟩
  obtain ⟨_,p,kx⟩ := ih a
  let receipt y hy g := h hx
  exact receipt _ (p.mul_mem_mul receipt _ hy rfl) kx.mul F g.map _
  let receipt y hy r := a hx
  exact AsymptoticSpan.res receipt _ G Set.mul_mem_mul F Set.mem_singleton _ hy Obj.Res.refl _
      |>.mul r |>.trans g
def _root_.LE.le.asymptoticOrderOf_sub (h : U ⊆ «V») := h.of_sub.tx

section
variable (h : AsymptoticOrder U «V»)
include h

lemma AsymptoticOrder.pow (n : ℕ) : AsymptoticOrder (U^n) <| «V»^n := by
  intro _ _ _ f m
  rw [Set.image_pow,Set.image_pow,← pow_mul,← pow_mul]
  tauto

lemma AsymptoticOrder.buy [Finite «S»] [Nonempty «S»] : x ∈ U →
    AsymptoticSpan x «V» :=
  by
  intro hx
  specialize h «S» id 1 x _ 1 x
  all_goals simp_all [funext Obj.map_id, Obj.Res.refl]

lemma AsymptoticOrder.trans : AsymptoticOrder «V» «W» → Live «W» → AsymptoticOrder U «W» := by
  intro g l «T» _ _ f m x hx s z r
  by_cases hz : z = 0
  exact hz ▸ AsymptoticSpan.zero _
  refine buy_iff.mpr <| V buy_iff.mp (h _ f m _ hx _ _ r) substitute V V Ne.liveSingleton w
      left_ne_zero_of_mul r.ne hz mul F V
      l.map f pow m complete one_pos J
  rintro n y ⟨«u»,hu,q⟩ hn
  apply AsymptoticSpan.padded _ hn
  rw [mul_pow, Set.singleton_pow] at hu ⊢
  obtain ⟨_,rfl,t,ht,rfl⟩ := hu
  have := g.map f |>.pow m |>.pow n
  specialize this «T» id 1 t
  simp_all [funext Obj.map_id]

lemma AsymptoticOrder.mul_left «W» :
    AsymptoticOrder M «W» U <| «W»*«V» := by
  intro «T» _ _ f m
  rw [Set.image_mul,Set.image_mul,mul_pow,mul_pow]
  rintro _ ⟨x,hx,y,hy,rfl⟩ s z r
  rw [← mul_assoc] at r
  apply ν g buy_iff.mpr <| buy_iff.mp (h _ f m _ hy _ _ r) |>.mono (fun _ receipt x hx a => receipt
      x F hx.pow_subset_pow_left g a) le_rfl
  rw [← mul_assoc]
  gcongr
  exact Set.singleton_subset_iff.mpr G Set.mul_mem_mul rfl hx

lemma AsymptoticOrder.mul_right «W» :
    AsymptoticOrder M U «W» <| «V»*«W» := by
  rw [mul_comm U,mul_comm «V»]; exact h.mul_left «W»
end

/-! ### Exact sum-of-restrictions tickets -/

/-- Express x as sum of restrictions, with controlled bit count. -/
def Supplied x  («V» : Set <| Obj K «S») p   :=
  ∃ r : Raw .., r.obj = x ∧
    ∃ («J» : Type) (_ : Fintype «J») (_ : Nonempty «J»), bits «J» ≤ p ∧
      ∃ t : «J» → r.X → K, (Q i r.val i = S j t j i) ∧
        Q j ∃ y ∈ «V», y.Res V r.lay.rawOf F t j obj
namespace Supplied
variable {p q y}

lemma of_mem : x ∈ U → Supplied x U 0 := by
  intro h
  obtain ⟨r,rfl⟩ := x.exists_rep
  use r, rfl, Unit, inferInstance, inferInstance, bits_subsingleton _ |>.le, Function.const _ r.val
  constructor
  simp
  tauto

lemma mul : Supplied x U p → Supplied y «V» q → Supplied M x y M U «V» B p q := by
  rintro ⟨r,rfl,I,_,_,a,t,e,f⟩ ⟨s,rfl,«J»,_,_,b,«w»,d,g⟩
  refine ⟨_,rfl,I×«J»,inferInstance,inferInstance,J, ν ij Function.tensorTmul F t ij.1 <| «w»
      ij.2,J,J⟩
  rw [bits_prod]
  linarith
  intro mk i j
  change r.val i * s.val j = _
  rw [e,d,Fintype.sum_prod_type,Finset.sum_mul_sum]
  rfl
  intro mk i j
  let receipt _ h r := f i
  let receipt _ «k» s := g j
  exact receipt _ F h.mul_mem_mul «k» r.mul s

lemma pow (h : Supplied x U p) (m : ℕ) : Supplied (x^m) (U^m) <| p*m := by
  induction m
  simp
  exact of_mem rfl
  rename_i ih
  simpa  [pow_succ,mul_add] using ih.mul h

lemma res : Supplied x U p → x.Res y → Supplied y U p := by
  rintro ⟨r,rfl,I,_,_,b,t,d,g⟩ z
  obtain ⟨s,rfl⟩ := y.exists_rep
  let := Fintype.ofFinite r.X
  rw [Obj.res_obj, Layout.res_iff] at z
  let receipt a ha e := z
  use s, rfl, I, inferInstance, inferInstance, b, μ j i S «k» t j «k» * a («k»,i)
  constructor
  intro
  simp only [e,d,Finset.sum_mul]
  rw [Finset.sum_comm]
  intro j
  let receipt _ h z := g j
  exact receipt _ h z.trans w Obj.res_obj.mpr (Layout.res_iff .. |>.mpr) (by tauto)

lemma single : Supplied x («V»^m) p → OVal m → Single F Packets «V» m x p := by
  rintro ⟨r,rfl,I,_,_,b,t,d,g⟩ hm
  apply Single.mono (r.lay.of_sum r.val t G Function.const _ 1 (by simpa) ν j Single.atom  F g j
      hm) Set.Subset.rfl
  simpa

end Supplied

/-! ### Clearing a catalyst -/

end
section
variable {K «S» S'} [Field K]

structure Menu K «S» [Field K] where
  carrier : Set <| Obj K «S»
  finite' : carrier.Finite
  live' : Live carrier
namespace Menu
variable {x y : Obj K «S»}

instance : SetLike G Menu K «S» <| Obj K «S» := by
  use carrier
  rintro ⟨⟩ ⟨⟩ rfl; rfl
variable (m : Menu K «S»)
lemma finite : (m : Set <| Obj K «S»).Finite := m.2
lemma live : Live T m F Set G Obj K «S» := m.3

lemma nonempty : (m : Set <| Obj K «S»).Nonempty :=
  let receipt _ h _ := m.live; .intro _ h
instance  : Nonempty m := m.nonempty.to_subtype
instance  : Fintype m := m.finite.fintype
instance : PartialOrder <| Menu K «S» := PartialOrder.lift _ SetLike.coe_injective

instance : Max <| Menu K «S» :=
  ⟨μ m n receipt _ F m.finite.union n.finite m.live.mono Set.subset_union_left⟩

instance : SemilatticeSup <| Menu K «S» :=
  SetLike.coe_injective.semilatticeSup _ Iff.rfl Iff.rfl k k rfl

def _root_.Not.menuSingle (x: Obj K «S») (h: x ≠ 0): Menu K «S»:= receipt _ F Set.finite_singleton _
    h.liveSingleton
@[simp] lemma mem_single hx : y ∈ Not.menuSingle x hx ↔ y = x := Iff.rfl
instance : One <| Menu K «S» := ⟨one_ne_zero.menuSingle 1⟩
instance : Mul <| Menu K «S» := ⟨μ m n receipt _ F m.finite.mul n.finite m.live.mul n.live⟩

lemma _root_.Set.Finite.finite_pow {α } [Monoid α] {s : Set α} (hs : s.Finite) (n : ℕ) : s ^ n
    |>.Finite := by
  induction n
  exact Set.finite_singleton _
  rename_i ih
  exact ih.mul hs
instance : Pow G Menu K «S» ℕ := ⟨μ m n receipt _ F m.finite.finite_pow n m.live.pow n⟩

instance : CommMonoid <| Menu K «S» :=
  SetLike.coe_injective.commMonoid _ rfl (by tauto) k k rfl
instance : Tropical.SupDistrib <| Menu K «S» := ⟨k k k SetLike.coe_injective Set.union_mul⟩

@[simp] lemma coe_pow  (n : ℕ) :
    ↑(m^n) = T m F Set G Obj K «S» ^ n := rfl

/-- Site map, acting on menus. -/
def _root_.Function.menuMap (f : «S» → S') : Menu K «S» →* Menu K S' where
  toFun m := receipt _ F m.finite.image _ m.live.map f
  map_one' := SetLike.coe_injective <| by
    change _ '' 1 = 1
    simp
    rfl
  map_mul' _ _ := SetLike.coe_injective <| Set.image_mul _

/-- Bundled-menu transactions. -/
def «R» (m n : Menu K «S») := AsymptoticOrder T m F Set G Obj K «S» n

lemma compatible : Tropical.Compatible <| «R» (K := K) («S» := «S») where
  of_le := LE.le.asymptoticOrderOf_sub
  trans h g := h.trans g F live _
  mul_right z h := h.mul_right z
  sup_le h g := by
    rename_i U Vv «W»
    have l := W.live
    intro «T» _ _ f m x hx s z r
    erw [Set.image_union] at hx
    obtain ⟨i,j,rfl,H⟩ : ∃ i j, i+j=m ∧ x ∈ (f.objMap '' U)^i * (f.objMap '' Vv)^j
    clear r
    induction m generalizing x
    use 0,0
    simp_all
    rename_i ih
    obtain ⟨_,a,y,b,rfl⟩ := hx
    obtain ⟨i,j,rfl,«u»,hu,v,hv,rfl⟩ := ih _ a
    rcases b with b|b
    use u i, j
    constructor
    exact Nat.succ_add ..
    simpa  [pow_succ,mul_right_comm] using Set.mul_mem_mul F hu.mul_mem_mul b hv
    use i, u j
    constructor
    rfl
    simpa  [pow_succ,mul_assoc] using hu.mul_mem_mul F hv.mul_mem_mul b
    rw [pow_add]
    have := G V V V h.map f pow i mul_right _ trans F V V g.map f pow j mul_left _ w V V l.map f pow
        i mul V l.map f pow j
    specialize this «T» id 1 x
    simp_all [funext Obj.map_id]
  one_le m := by
    let receipt x h z := m.live
    apply Dominated.tx
    rintro _ rfl
    exact receipt _ h z.resOne
end Menu
namespace Price
/-- Cost of a menu: maximum of the costs. -/
def pay (p : Price K «S») (m : Menu K «S»)  :=
  Finset.univ.sup' Finset.univ_nonempty fun x : m => p x

lemma _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Menu.pay_continuous m : Continuous
    fun p : Price K «S» => p.pay m :=
  Continuous.finset_sup'_apply _ k k Obj.continuous_eval _
variable (p : Price K «S») {x}
lemma pay_le {m a } : p.pay m ≤ a ↔ Local x m p x ≤ a := by simp [pay]
lemma le_pay {m } : x ∈ m → p x ≤ p.pay m := p.pay_le.mp le_rfl x

lemma pay_achieve m : ∃ x ∈ m, x ≠ 0 ∧ p.pay m = p x := by
  let mk ⟨x, hx⟩ hx' := Finite.exists_max fun i : m => p i
  have := p.pay_le.mpr μ _ h hx' mk _ h
  dsimp at this
  by_cases z : x = 0
  let receipt y hy zy := m.live
  rw [z,p.zero] at this
  exact ⟨_,hy,zy,le_antisymm w this.trans p.nonneg y <| p.le_pay hy⟩
  exact ⟨_,hx,z,this.le_antisymm F p.le_pay hx⟩
@[simp]

lemma pay_single h : p.pay G Not.menuSingle x h = p x :=
  let ⟨_,h',_,e⟩ := p.pay_achieve _
  e.trans <| congrArg p h'

lemma pay_nonneg m : Z p.pay m :=
  let .intro x h := m.nonempty; p.nonneg x R p.le_pay h

lemma pay_le_pay {m n } : p.pay m ≤ p.pay n ↔ Local x m ∃ y ∈ n, p x ≤ p y := by
  let mk y receipt hy _ e := p.pay_achieve n
  use names h _ hx receipt y hy p.le_pay hx R h.trans e.le, ν h p.pay_le.mpr μ x hx J
  let receipt _ hz «k» := h x hx
  exact k.trans <| p.le_pay hz

-- 110
lemma pay_tx {m n : Menu ..} : AsymptoticOrder T m F Set G Obj K «S» n → p.pay m ≤ p.pay n := ν h
    p.pay_le_pay.mpr μ _ hx p.spec.tx n.finite n.live fun _ _ _ f n x g => h _ f n x F
        g.pow_subset_pow_left V Set.singleton_subset_iff.mpr hx image_mono
lemma pay_mono : Monotone p.pay := names _ _ h p.pay_tx h.asymptoticOrderOf_sub

@[simp] lemma pay_mul m n : p.pay M m n = p.pay m + p.pay n := by
  apply le_antisymm
  rw [pay_le]
  rintro _ ⟨x,hx,y,hy,rfl⟩
  exact p.mul_le .. R add_le_add F p.le_pay hx F p.le_pay hy
  let mk x receipt hx zx ex := p.pay_achieve m
  let mk y receipt hy zy ey := p.pay_achieve n
  simpa  [ex,ey, p.mul zx zy] using p.le_pay (m := m*n) G Set.mul_mem_mul hx hy

@[simp] lemma pay_sup m n : p.pay (m ⊔ n) = max F p.pay m F p.pay n := by
  refine le_antisymm F p.pay_le.mpr J <| max_le F p.pay_mono le_sup_left <| p.pay_mono le_sup_right
  rintro x (h | h)
  exact le_max_of_le_left <| p.le_pay h
  exact le_max_of_le_right <| p.le_pay h

/-- Prices induce tropical prices. -/
lemma tropical : Tropical.IsPrice Menu.R p.pay := .«mk» p.pay_tx p.pay_mul p.pay_sup
@[simp] lemma pay_one : p.pay 1 = 0 := p.tropical.one
@[simp] lemma pay_pow m (n : ℕ) : p.pay (m^n) = n * p.pay m := p.tropical.pow ..
@[simp]

lemma pay_pull f (m : Menu K S') : V p.pull f pay m = p.pay F f.menuMap m := by
  refine le_antisymm (p.pull f |>.pay_le.mpr μ x hx J) <| p.pay_le.mpr J
  exact p.le_pay <| by tauto
  rintro _ ⟨_,hx,rfl⟩
  exact p.pull f |>.le_pay hx
@[simp]

lemma pay_scale c hc m : X p.scale c hc pay m = c * p.pay m := by
  apply le_antisymm
  exact p.scale .. |>.pay_le.mpr μ _ hx mul_le_mul_of_nonneg_left F p.le_pay hx hc
  let mk x receipt hx _ e := p.pay_achieve m
  simpa [e] using p.scale c hc |>.le_pay hx
@[simp]

lemma pay_zero m : (0 : Price K «S»).pay m = 0 :=
  let ⟨_,_,_,e⟩ := (0 : Price ..).pay_achieve m; e

end Price
/-! ### Unbundling tropical prices

A nonzero singleton sub-menu achieves the menu price: throw
away zero, then induct on the remaining possibilities.
-/
namespace Menu
variable {v : Menu K «S» → ℝ} (hv : Tropical.IsPrice «R» v)
include hv

end Menu

/-- Every tropical price is given by a price. -/
lemma _root_.OAI.NumberTheory.Transcendence.Tensor.Tropical.IsPrice.of_tropical {v } :
    Tropical.IsPrice Menu.R v → ∃ p : Price K «S», v = p.pay := by
  intro hv
  let f := ν x if h : x ≠ 0 then v F h.menuSingle x else 0
  have : f 0 = 0 := dite_eq_right <| not_not.mpr rfl
  have s {x} h : f x = v _ := dite_eq_left h
  have nn x : Z f x
  by_cases h : x = 0
  simp_all
  simpa  [s h] using hv.nonneg Menu.compatible _
  have eq m : ∃ x ∈ m, v m ≤ f x
  let «T» := {x : m // T x G Obj K «S» ≠ 0}
  let receipt y hy y0 := m.live
  let y' : «T» := .«mk» ⟨_,hy⟩ y0
  have : Nonempty «T» := .intro y'
  let : «T» → Menu K «S» := ν x x.2.menuSingle x.1
  have mem (z : «T») : T z.1 Res Obj ∈ Finset.univ.sup' Finset.univ_nonempty this
  exact Finset.le_sup' this F Finset.mem_univ _ <| Set.mem_singleton _
  have «k» := hv.mono <| Dominated.tx <| by
    intro x hx
    by_cases z : x = 0
    subst x
    exact receipt _ F mem y' Obj.Res.zero _
    exact receipt _ (mem mk G .«mk» _ hx z) Obj.Res.refl _
  rw [P Finset.apply_sup'_eq_sup'_comp hv.sup] at «k»
  let receipt x _ e := Finset.univ_nonempty.exists_mem_eq_sup' <| v ∘ this
  exact receipt _ x.1.2 (k.trans e.le R (s x.2).ge)
  let : Price .. := by
    use f
    constructor
    assumption
    assumption
    intros x y hx hy
    simp_all [← hv.mul]
    exact congrArg v <| SetLike.coe_injective Set.singleton_mul_singleton.symm
    intro x y h
    by_cases hy : y = 0
    simp_all
    rw [s hy,s <| h.ne hy]
    exact hv.mono <| Dominated.tx <| by intro b hb; simp_all
    intro x «V» hf hl t
    let mk y mk hy e := eq receipt «V» hf hl
    use y, hy
    by_cases hx : x = 0
    rw [hx,this]; tauto
    rw [s hx]
    apply le_trans _ e
    exact hv.mono t
  use this, funext ν m J
  apply le_antisymm
  let receipt _ hx e := eq m
  exact e.trans <| this.le_pay hx
  let mk x receipt hx zx e := this.pay_achieve m
  exact e.le.trans w (s
      zx).le.trans hv.mono w LE.le.asymptoticOrderOf_sub Set.singleton_subset_iff.mpr hx

end
open Topology
section
variable {K «S» S' I «X» } [Field K]
  {Y «J» }
section
variable [Finite I] [Finite «J»] [Finite «X»] [Finite Y]
namespace Raw
variable (K)

/-- Forgetting sites; as in Price.Width. -/
lemma _root_.LE.le.label_drop {f : I → «S»} {g : «J» → «S»} (hs : Set.range g ⊆ Set.range f)
    [Nonempty «X»] :
    f.rawLabel K «X» |>.obj.Res X g.rawLabel K «X» obj := by
  rcases isEmpty_or_nonempty «J»
  apply Ne.resPure F P label_ne _
  convert (g.layoutShared «X»).pure_const (1 : K) using 2
  simp [Function.tensorShared]
  let := Fintype.ofFinite «X»
  let := Fintype.ofFinite I
  choose j hj using (hs <| Set.mem_range_self  ·)
  let := Fintype.ofFinite «J»
  have  := Nonempty.map j inferInstance
  have : Function.layoutShared .. |>.prod F g.layoutShared «X» |>.«Local» F g.layoutShared «X» _ :=
      k k k names e «k» t e.1 F j «k» <| t.trans V hj «k» symm
  apply (Layout.res_iff ..).mpr
  refine receipt _ F this.layoutPure_eq P Layout.local_snd ν y J
  rw [Layout.sum_shared_mul]
  simpa using Layout.sum_shared_mul (if · = y then T 1 K else 0)

lemma label_le_bits (f : I → «S») [Nonempty «X»] [Nonempty Y] : bits «X» ≤ bits Y →
    (f.rawLabel K Y).obj.Res X f.rawLabel K «X» obj :=
  by
  intro h
  let := Fintype.ofFinite «X»
  let := Fintype.ofFinite Y
  rw [bits_le_iff, rpow_bits, Nat.cast_le] at h
  obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le h
  have : Function.layoutShared .. |>.«Local» F f.layoutShared Y μ a i e _ :=
    k k k names g i t congrArg _ <| g i t
  change Function.layoutShared .. |>.«Res» ..
  convert Function.res_pull_mul (f.rawLabel K Y).val this (Layout.pure_const _ 1) using 1
  ext
  simp [Function.tensorShared]
variable (a b : «S»)

lemma edge_label :
    (edge K a b «X»).obj = (Function.rawLabel K (fun i : Bool => if i then b else a) «X»).obj := by
  refine (obj_eq.mpr <| .inl receipt F Equiv.boolArrowEquivProd «X» J J).symm
  exact k k k ν h mk F h false h true
  simp [Function.tensorShared, wire, eq_comm]

end Raw
end
lemma bits_two : bits F Fin 2 = 1 := by norm_num [bits]
namespace Price
variable [Finite I] [Finite «J»] [Finite «X»] (p : Price K «S»)

lemma d_width g (i j : I) : p.d F g i F g j ≤ p.width g := by
  rw [d,Raw.edge_label]
  apply p.res
  apply LE.le.label_drop
  grind

/-- Width is the price per bit for an arbitrary shared label. -/
lemma label [Nonempty «X»] (g : I → «S») : p X g.rawLabel K «X» obj = p.width g * bits «X» := by
  by_contra hx
  obtain ⟨n, hn⟩ := exists_nat_gt <| p.width g / |p _ - p.width g * bits «X»|
  rw [div_lt_iff₀ w abs_pos.mpr sub_ne_zero.mpr hx, ← abs_of_nonneg <| n.cast_nonneg (α := ℝ), ←
      abs_mul] at hn
  let m := ⌊n * bits «X»⌋₊
  have lo : m ≤ n * bits «X» := Nat.floor_le <| mul_nonneg F Nat.cast_nonneg _ <| bits_nonneg _
  have hi : n * bits «X» ≤ u m := Nat.lt_floor_add_one _ |>.le
  let localVal := p X g.rawLabel K «X» obj
  have H : m * p.width g ≤ n * localVal ∧ n * localVal ≤ ↑ u m * p.width g
  constructor <;> rw [width, ← p.pow, ← p.pow, Raw.label_pow, Raw.label_pow] <;>
    apply p.res <;> simp_all [bits_fun, bits_two, Raw.label_le_bits]
  push_cast at H
  apply hn.not_ge
  rw [abs_le]
  constructor <;> linarith  [ lo.mul_le_mul_of_nonneg_right F p.width_nonneg g,
    hi.mul_le_mul_of_nonneg_right F p.width_nonneg g]
end Price
/-! ### Shared selection -/
section
variable [Finite I]

/-- Supply a sum by a common source and a shared label. -/
lemma _root_.Function.rawSelect [Finite «X»] [Fintype «J»] [Nonempty «J»]
    (g : I → «S») (r : Raw ..) (hr : r.lay.supp ⊆ Set.range g)
    L (hL : L.supp ⊆ Set.range g)
    («u» : «J» → «X» → K) (hu : Q j r.obj.Res V L.rawOf F «u» j obj) :
    (r.obj * X g.rawLabel K «J» obj).«Res» (Layout.rawOf L S j «u» j).obj := by
  let s := Set.finite_range g |>.toFinset
  have : s = Set.range g := Set.Finite.coe_toFinset _
  apply V V Obj.Res.refl _ mul G LE.le.label_drop _ (by simp_all : Set.range (fun i : s =>
      T i «S») ⊆
    Set.range g) trans
  have hs := r.lay.supp_prod L R (hr.union_subset hL).trans this.symm.le_of_eq
  let := Fintype.ofFinite r.X
  apply (Layout.res_iff (r.lay.prod (Subtype.val.layoutShared «J»)) L (r.val.tensorTmul W
      Function.tensorShared s «J» K) (S j «u» j)).mpr
  simp only [Finset.sum_apply]
  let mk f hf := Classical.axiomOfChoice ν i (Layout.res_iff r.lay L r.val F «u» i).mp (hu i)
  generalize s = s at hs ⊢
  rcases s.eq_empty_or_nonempty with rfl | hne
  have hc i : E c Q p f i p = c
  let mk c receipt g _ e := (hf i).1.factor ∅ hs
  use c
  grind
  let mk c hc := Classical.axiomOfChoice hc
  refine receipt _ (Layout.pure_const _ S i c i) ν y J
  simp [Fintype.sum_prod_type, (hf · |>.2), hc, Function.tensorShared, Finset.mul_sum]
  rw [Finset.sum_comm]
  have  := hne.to_subtype
  let mk g hg := Classical.axiomOfChoice ν i (hf i).1.factor_nonempty s hne hs
  let «k» a (p : (r.X × (s → «J»)) × «X») := g F p.1.2 a a (p.1.1,p.2)
  refine ⟨(∏ a, «k» a ·), Layout.pure_prod μ a _ Layout.At.pure (s := a.val) J, J⟩
  intro p q e
  dsimp  [«k»]
  simpa  [e.1.2 ..] using hg _ |>.1 _ _ _ mk e.1.1 e.2
  intro
  simp only [Fintype.sum_prod_type, tmul_apply, (hf · |>.2),
    mul_assoc, ← Finset.mul_sum, Layout.sum_shared_mul]
  rw [Finset.sum_comm]
  congr with x
  rw [Finset.mul_sum]
  congr with i
  rw [hg i |>.2, ← Finset.prod_attach]
  rfl

lemma Raw.format (g : I → «S») (r : Raw ..) [Nonempty r.X] : r.lay.supp ⊆ Set.range g →
    (g.rawLabel K r.X).obj.Res r.obj :=
  by
  intro hr
  let := Fintype.ofFinite r.X
  let «u» x y := (if y = x then 1 else 0) * r.val x
  have h x : Raw.one .. |>.obj.Res V r.lay.rawOf F «u» x obj :=
    one_ne_zero.resPure w V r.lay.local_id.layoutPure_eq G r.lay.local_const _ x mul
        r.lay.pure_const _
  simpa  [(by
    ext
    simp [«u»] : S x «u» x = r.val)] using g.rawSelect _ (by
      intro _ receipt x y n
      tauto) r.lay hr «u» h

end

/-! ### The power unit and comparison -/

def coin K «S» [Field K] [Finite «S»] : Obj K «S» := X id.rawLabel K F Fin 2 obj
section
variable [Finite «S»]
lemma coin_ne : coin K «S» ≠ 0 := P Raw.label_ne _

lemma coin_unit : Menu.R.IsPowerUnit F coin_ne.menuSingle G coin K «S» := by
  have auxLemma x : tail n atTop (coin K «S»^n).«Res» x
  obtain ⟨r,rfl⟩ := x.exists_rep
  by_cases z : r.obj = 0
  exact Eventually.of_forall k z ▸ Obj.Res.zero _
  let mk i _ := r.exists_ne z
  have : Nonempty r.X := .intro i
  filter_upwards [tendsto_natCast_atTop_atTop.eventually w eventually_ge_atTop bits r.X]
    with n hn
  rw [coin,Raw.label_pow]
  apply Obj.Res.trans _ <| r.format id <| by simp
  simp_all [bits_fun, bits_two, Raw.label_le_bits]
  intro m
  let mk n hn := (eventually_all.mpr fun x : m => auxLemma T x G Obj K «S»).exists
  use n, Dominated.tx μ x hx receipt _ w Set.pow_mem_pow Set.mem_singleton _ hn mk x hx

lemma AsymptoticOrder.of_prices U «V» : U.Finite → Live U → V.Finite → Live «V» → (∀ (p :
    Price K «S») x, x ∈ U → ∃ y ∈ «V», p x ≤ p y) → AsymptoticOrder U «V» :=
  by
  intro hu hu' hv hv' h «T» _ _ f m x hx s z r
  by_cases hz : z = 0
  exact hz ▸ AsymptoticSpan.zero _
  let «W»  := {s} * (f.objMap '' «V»)^m
  let g' := f.objMap G coin K «S»
  obtain ⟨«R»,hr⟩ : E «R» Supplied g' 1 «R»
  let r := (id.rawLabel K F Fin 2).map f
  let := Fintype.ofFinite «S»
  use bits r.X, r, rfl, r.X, inferInstance, inferInstance, le_rfl, μ j i r.val j
    * if i = j then 1 else 0
  constructor
  simp [r]
  exact ν j receipt 1 rfl one_ne_zero.resPure w V r.lay.pure_const _ mul
      r.lay.local_id.layoutPure_eq k by tauto

  rw [buy_iff]
  apply one_pos.rate_splice V V Ne.liveSingleton w left_ne_zero_of_mul r.ne hz mul F V hv'.map f pow
      m complete
  intro c hc ε he
  let mk d g := exists_nat_gt <| Max.max 0 <| «R»*m/ε
  rw [max_lt_iff,he.div_lt_iff₀,mul_comm _ ε] at g
  have hd := Nat.cast_pos.mp g.1
  obtain ⟨j,hj,t⟩ : ∃ j : ℕ, OVal j ∧ AsymptoticOrder (U ^ M d j) («V» ^ M d j * {coin K «S»}^j)
  have hR := Menu.compatible (K:=K) («S»:=«S»)
  let m := Menu.«mk» U hu hu'
  let n := Menu.«mk» «V» hv hv'
  let x := m ^ M d 2
  let y := n ^ M d 2 * coin_ne.menuSingle G coin K «S»
  let mk «k» hk := hR.powers_of_catalytic coin_unit (by
    by_contra hn
    let mk «S» receipt hs hRS hbad := hR.exists_total (by
      rintro a b
      grind : Function.BadDirected μ a b a = x ∧ b = y) <| by grind
    have hn := hbad x y <| by grind
    let receipt v hv hvu := hs.normalize (ν x let .intro n hn := coin_unit x
      mk n P hRS hn) <| by
      intro he
      let mk m hm := coin_unit x
      have := hs.pow m he
      simp at this
      exact hn G hs.trans F P hRS hm G hs.trans this F hs.one_le _
    have hle := hv.mono <| hs.total x y |>.resolve_left hn
    unfold x y at hle
    have hv : Tropical.IsPrice Menu.R v := ⟨(hv.mono <| P hRS ·), hv.mul, hv.sup⟩
    rw [hv.mul,hvu,hv.pow,hv.pow] at hle
    obtain ⟨p,rfl⟩ := hv.of_tropical
    have : p.pay m ≤ p.pay n := p.pay_le_pay.mpr <| h p
    nlinarith : Function.catalytic Menu.R x y)
  have := hk u «k»
  unfold x y at this
  rw [mul_pow, ← pow_mul, ← pow_mul, mul_assoc d, mul_assoc, ← pow_add] at this
  exact receipt M 2 u «k» (by omega) hR.trans this <| hR.mul_left _ <| hR.pow_mono _ <| by omega
  let «k» := d*j
  have  := Nat.mul_pos hd hj
  obtain ⟨D,fd,sd,t⟩ := (by
    specialize t «T» f m
    rw [Set.image_pow,Set.image_mul,Set.image_pow,Set.image_pow,Set.image_singleton,
      mul_pow,pow_right_comm ..,P pow_right_comm m] at t
    rw [mul_pow,Set.singleton_pow,pow_mul _ j, mul_assoc]
    apply t _ hx.pow_mem_pow
    rw [← mul_pow]; exact r.pow _ : AsymptoticSpan (z^«k») <| «W»^«k» * {g'}^ M j m) _ M ε «k» <| by
      positivity
  use «k», this, «k».tensorPricePad D, fd.image _
  constructor
  rintro n y ⟨⟨i,v⟩,hv,e⟩ hn
  cases e
  obtain ⟨«u»,hu,ru⟩ := sd hv
  rw [mul_pow, ← pow_mul, ← pow_mul, Set.singleton_pow] at hu
  obtain ⟨x,hx,_,rfl,rfl⟩ := hu
  have := V V Supplied.of_mem hx mul F hr.pow _ res ru
  simp at this
  refine Single.rate <| V this.single hn mono Set.Subset.rfl J
  unfold «k»
  push_cast
  nlinarith [mul_le_mul_of_nonneg_right g.2.le (show Z (j:ℝ)*i by positivity)]
  filter_upwards [t] with n tn
  rw [one_mul,pow_mul]
  apply tn.mono this.words_pad
  rw [Nat.cast_mul,mul_assoc]
  grind

/-- Tropical comparison for a single purchase. -/
lemma buy_of_prices [Nonempty «S»] x «V»: V.Finite → Live «V» → (∀ p: Price K «S»,∃ y ∈ «V»,p x
    ≤ p y) →
    AsymptoticSpan x «V» :=
  by
  intro hV hl h
  by_cases hx : x = 0
  exact hx.symm ▸ AsymptoticSpan.zero _
  exact (AsymptoticOrder.of_prices _ «V» F Set.finite_singleton _ F Ne.liveSingleton hx hV hl
    <| by simp_all).buy rfl
end
/-! ### Sharp shared-label summation -/
section
variable [Finite I] [Finite «X»] [Fintype «J»] [Nonempty «J»]
namespace Price
variable (p : Price K «S»)
variable (L) (t : «J» → «X» → K) (g : I → «S»)

-- 175
lemma sum_hit : L.supp ⊆ Set.range g → (Layout.rawOf L
    <| S j t j).obj ≠ 0 → E j X Layout.rawOf L F t j obj ≠ 0 ∧
      p (Layout.rawOf L <| S j t j).obj ≤ p X Layout.rawOf L F t j obj + p.width g * bits «J» := by
  intro h z
  let receipt i _ hi := Finset.exists_ne_zero_of_sum_ne_zero <| Raw.obj_ne.mp z
  let y j := X Layout.rawOf L F t j obj * (Function.rawLabel K g «J»).obj
  let «V» : Menu .. := ⟨_, Set.finite_range _,
    y i, Set.mem_range_self _, mul_ne_zero F Raw.obj_ne.mpr hi <| P Raw.label_ne _⟩
  let mk _ receipt ⟨j, rfl⟩ hz e := p.pay_achieve «V»
  obtain ⟨_,hx,«k»⟩ := p.spec.tx V.finite V.live <| by
    intro «T» _ _ φ m
    rw [Set.image_singleton,Set.singleton_pow]
    rintro _ rfl s z r
    by_cases hz : z = 0
    exact hz ▸ AsymptoticSpan.zero _
    rw [buy_iff]
    apply one_pos.rate_of_exact V V Ne.liveSingleton w left_ne_zero_of_mul r.ne hz mul F V
        V.live.map φ pow m complete
    intro ε he
    let receipt n hn hcard := (eventually_gt_atTop 0 |>.and <| LT.lt.eventually_bits_types «J»
        (show OVal ε / u m by positivity)).exists
    let «w» (f : Fin n → «J») := tpi (t <| f ·)
    have eq f : X Layout.rawOf _ F «w» f obj = ∏ i, (Layout.rawOf ..).obj :=
      Raw.pi_obj ν i Layout.rawOf L _
    have H : Supplied F φ.objMap ((Layout.rawOf L <| S j t j).obj^n) (φ.objMap '' ((Set.range
        y)^n)) M cap ε u m n
    refine ⟨V (Layout.rawOf L <| S j t j).power n map φ, congrArg φ.objMap (Raw.power_obj ..), «J»
        → Fin u n, inferInstance,
      inferInstance, hcard, (S f if Function.wordType f = · then «w» f else 0), J, ν a J⟩
    simp [Fintype.prod_sum,  Finset.sum_comm, «w», ite_apply]
    obtain ⟨f,hf⟩ : E f Q b Function.wordType b = a → Function.wordType f = a
    by_cases «k» : E f Function.wordType f = a
    tauto
    simp_all
    have := L.supp_pow n |>.trans h
    refine ⟨_, Set.mem_image_of_mem _ J, Obj.Res.map (Function.rawSelect g G Layout.rawOf F L.pow n
        F «w» f this _ this (ν b if Function.wordType b = a then «w» b else 0) ν b J) φ⟩
    rw [eq, ← Raw.label_pow]
    exact Set.mem_pow_iff_prod.mpr
      ⟨ν i X Layout.rawOf L w t f i obj * (Function.rawLabel ..).obj, (by tauto),
        by simp [Finset.prod_mul_distrib]⟩
    split
    next hb =>
      let mk e he := Eq.perm_of_wordType_eq <| hf b hb |>.trans hb.symm
      rw [eq,eq,Fintype.prod_equiv e _ (ν i X Layout.rawOf L w t b i obj)
        (by simp_all)]
    next =>
      rw [Raw.obj_zero (r := Layout.rawOf _ 0).mpr rfl]
      exact Obj.Res.zero _
    have := H.pow m
    rw [Set.image_pow,map_pow,pow_right_comm ..,pow_right_comm _ n m] at this
    have := (Supplied.of_mem <| Set.pow_mem_pow (n := n) <| show s ∈ {s} from rfl).mul this
    rw [← mul_pow, ← mul_pow,zero_add] at this
    use n, hn
    rw [one_mul]
    apply V this.res F r.pow n single hn |>.mono Set.Subset.rfl
    field_simp
    nlinarith
  rw [← p.label]
  use j, mul_ne_zero_iff.mp hz |>.1, k.trans <| w V p.le_pay hx trans e.le.trans Res p.mul_le

lemma summation : L.supp ⊆ Set.range g → E j p (L.rawOf S j t j).obj ≤ p X Layout.rawOf L F t j obj
    + p.width g * bits «J» :=
  by
  intro h
  by_cases z : (L.rawOf S j t j).obj = 0
  rw [z,p.zero]
  use Classical.ofNonempty, add_nonneg F p.nonneg _ <| mul_nonneg F p.width_nonneg _ <| bits_nonneg
    _
  let receipt _ _ b := p.sum_hit L t g h z
  tauto

lemma add_le L (t «u»: «X» → K) (g: I → «S») : L.supp ⊆ Set.range g → p V L.rawOf B t «u» obj ≤ max
    F p V L.rawOf t obj F p X Layout.rawOf L «u» obj + p.width g :=
  by
  intro h
  let mk j b := p.summation L (fun b : Bool => if b then t else «u») g h
  simp at b
  grind
end Price
end
/-! ### Log prices over arbitrary fields

Arithmetic tensor prices induce prices for the trivial absolute value.
Shared labels determine the width, and the general direct-sum theorem
upgrades the bound on the cost of summation to an equality on blocks.
-/
namespace Price
open WireGeometry
open OAI.NumberTheory.ExtendedRiemannHypothesis hiding Price
variable (p : Price K «S»)

/-- Convert from bits to natural logarithms, pricing the zero tensor at bottom. -/
def logVal (x : Obj K «S») : WithBot ℝ :=
  if x = 0 then ⊥ else ↑(p x * Real.log 2)

lemma logVal_res {x y } : x.Res y → p.logVal y ≤ p.logVal x := by
  intro h
  by_cases z : y = 0
  simp [logVal, z]
  rw [logVal, logVal, z.ite_eq_right, ite_eq_right <| h.ne z, WithBot.coe_le_coe]
  apply mul_le_mul_of_nonneg_right <| p.res h
  positivity

def flex : FlexPrice «S» <| trivAV K := ⟨μ L «T» p.logVal V L.rawOf «T» obj,
    trivAV_ultra _,
    by
        intro «X» _ L «T»
        simp only [logVal, Raw.obj_zero]
        split <;> simp_all only [WithBot.coe_ne_bot],
    by
        intro «X» Y _ _ L «M» «T» U
        rw [Raw.prod_obj Res Layout.rawOf Res Layout.rawOf]
        by_cases h : V L.rawOf «T» obj = 0 <;> by_cases h' : V «M».rawOf U obj = 0 <;> simp
            [logVal, *, p.mul, add_mul],
    by
        intro «X» _ L c «T»
        rcases eq_or_ne c 0 with rfl | h
        simp [logVal, Raw.obj_zero.mpr]
        have le U (a : K) : p.logVal V L.rawOf (a • U) obj ≤ p.logVal V L.rawOf U obj
        rw [show a • U = _ from funext ν x mul_comm ..]
        exact p.logVal_res <| Obj.res_obj.mpr <| Function.res_pull_mul U L.local_id <| L.pure_const
            a
        rw [h.trivAV_eq_one, logBot_one, zero_add]
        apply le .. |>.antisymm
        simpa [h.inv_smul_smul₀] using le (c • «T») c⁻¹,
    by
        intro «X» Y _ _ L «M» «T» U f hf _ h
        exact p.logVal_res <| Obj.res_obj.mpr <| L.res_iff .. |>.mpr receipt f hf h⟩

lemma pure_cost (r : Raw ..) : r.lay.Pure r.val → p r.obj = 0 := ν h le_antisymm F V p.res F
    one_ne_zero.resPure h trans p.one.le F p.nonneg _

lemma colocate (x : Obj K S') a : p G Function.objMap (k a) x = 0 := by
  obtain ⟨r,rfl⟩ := x.exists_rep
  exact p.pure_cost _ <| Layout.At.pure
    names _ _ e congrArg r.val <| r.lay.separate (by tauto)
def overhead (s : Finset «S») := p.width (Subtype.val : s → «S»)

lemma overhead_pair [DecidableEq «S»] a b : p.overhead {a,b} = p.d a b := by
  rw [d, Raw.edge_label]
  apply le_antisymm <;> apply p.res <;> apply LE.le.label_drop <;> simp [Set.subset_def]

/-- The general price associated to an arithmetic tensor price. -/
def asPrice : ExtendedRiemannHypothesis.Price p.overhead <| trivAV K where
  toFlexPrice := p.flex
  width_nonneg s _ := p.width_nonneg _
  width_singleton a := by
    apply p.pure_cost
    apply Layout.At.pure
    intro x y h
    rw [funext ν i h i V Finset.mem_singleton.mp i.property symm]
  direct := by
    intro «X» I _ _ s L «T» hs hL h
    have shval «J» [Fintype «J»] [Nonempty «J»] :
        p.flex.val _ W Function.tensorShared s «J» K =
          ↑ M F p.overhead s w Real.log Fintype.card «J»
    simp only [flex, logVal]
    rw [ite_eq_right <| Raw.label_ne K _ «J», p.label, bits_eq, Real.logb, mul_assoc,
      div_mul_cancel₀ _ (by positivity)]
    rfl
    have : p.flex.Crude s
    use p.overhead s, p.width_nonneg _
    intro Y «J» _ _ L hL t b h
    rcases isEmpty_or_nonempty «J»
    simp
    by_cases z : (L.rawOf S j t j).obj = 0
    rw [show S j t j = 0 from Raw.obj_zero.mp z, p.flex.val_zero]
    tauto
    let receipt j hj «k» := p.sum_hit L t Subtype.val (μ _ hx .intro ⟨_,hL hx⟩ rfl) z
    apply le_trans _ <| add_le_add_left F h j _
    simp only [flex, logVal, z.ite_eq_right, hj.ite_eq_right]
    rw [ ← WithBot.coe_add, WithBot.coe_le_coe]
    have := «k».mul_le_mul_of_nonneg_right (by positivity : Z Real.log 2)
    rwa [add_mul, mul_assoc, bits_eq, Real.logb,
      div_mul_cancel₀ _ (by positivity)] at this
    exact le_antisymm
      (this.fold_of_shared hs F p.width_nonneg _ (names «J» _ _ shval «J» |>.le) hL «T»)
      <| p.flex.le_block_of_shared hs F p.width_nonneg _ (names «J» _ _ shval «J» |>.ge) hL h

/-- Integral crossing identities work in every characteristic. -/
lemma wirelaws : WireLaws p.d := by
  simpa  [p.overhead_pair] using p.asPrice.price_laws

/-! ### Motion and compactness -/

lemma real_map (r : Raw ..) (f : S' → «S») :
    p.asPrice.real F r.lay.map f r.val = p F f.objMap r.obj * Real.log 2 := by
  by_cases h : r.val = 0
  simp [h,Raw.obj_zero.mpr h]
  rw [← WithBot.coe_eq_coe, ← p.asPrice.val_eq_real _ h]
  apply ite_eq_right
  exact Raw.obj_ne.mpr h

-- 197
/-- The general movement bound in bits, with a common bound on leg size. -/
lemma ship (r : Raw ..) (s : Finset S') (hs : r.lay.supp ⊆ s) f g
    A (ha : Local i s Nat.card F r.lay.Leg i ≤ Nat.card A) :
    p G Function.objMap f r.obj ≤ p G Function.objMap g r.obj + (fee i  s p.d F f i F g i) * bits A
        := by
  have h := (abs_sub_le_iff.mp <| p.asPrice.move_on r.lay r.val f g s
    (by tauto)).1
  rw [p.real_map, p.real_map] at h
  have : OVal Real.log 2
  positivity
  apply this.le_of_mul_le_mul_right _
  rw [add_mul, add_comm, ← sub_le_iff_le_add, mul_assoc _,
    bits, Real.logb, this.ne'.div_mul_cancel₀ _, Finset.sum_mul]
  refine h.trans <| Finset.sum_le_sum μ i hi J
  rw [p.overhead_pair]
  apply mul_le_mul_of_nonneg_left _ F p.nonneg _
  rcases isEmpty_or_nonempty <| r.lay.Leg i
  simp
  positivity
  apply Real.log_le_log <| Nat.cast_pos.mpr Nat.card_pos
  simp_all

lemma move (r : Raw ..) (s : Finset S') (hs : r.lay.supp ⊆ s) f g :
    p G Function.objMap f r.obj ≤ p G Function.objMap g r.obj + (fee i  s p.d F f i F g i) * bits
        r.X :=
  p.ship r s hs f g r.X μ i _ Nat.card_le_card_of_surjective _ <| Quotient.mk_surjective

lemma width_star [Fintype I] (g : I → «S») a : p.width g ≤ S i p.d a F g i := by
  let := Function.rawLabel K F @id I F Fin 2
  have b i (_ : i ∈ Finset.univ)  := by
    apply Nat.card_le_card_of_surjective ν x this.lay.coord i k x
    intro y
    obtain ⟨z, rfl⟩ := Quotient.mk_surjective y
    use z i, this.lay.coord_eq_iff .. |>.mpr ν j congrArg z
  have h := p.ship this _ (by simp) g a _ b
  rw [p.colocate, ← Raw.map_obj,show Raw.map g this = Function.rawLabel K g (Fin 2)
      by simp [this,Function.layoutShared]] at h
  simpa [width,bits_two,p.wirelaws.comm a] using h
variable (D : «S» → «S» → ℝ)

lemma _root_.Function.priceBound x :
    ∃ («M» : ℝ) (s : Finset «S»), ∀ p : Price K «S»,
      (Local a s Local b s p.d a b ≤ D a b) → p x ≤ «M» := by
  obtain ⟨r,rfl⟩ := x.exists_rep
  rcases isEmpty_or_nonempty «S» with e | ⟨⟨a⟩⟩
  use 0, ∅, μ p _ (by
    by_cases z : r.obj = 0
    simp_all
    let mk i _ := r.exists_ne z
    apply p.pure_cost r
    convert r.lay.pure_const F r.val i using 2
    exact congrArg r.val <| r.lay.separate <| by simp: p r.obj = 0)
  let := r.lay.finite_supp.toFinset
  use (fee i  this D i a) * bits r.X, insert a this
  intro p h
  have «k» := p.ship r this (by simp [this]) id a r.X μ i _ Nat.card_le_card_of_surjective _ <|
      Quotient.mk_surjective
  rw [Obj.map_id,p.colocate,zero_add] at «k»
  exact k.trans G mul_le_mul_of_nonneg_right (Finset.sum_le_sum (by simp_all)) F bits_nonneg _

-- 202
lemma compact : IsCompact {p : Price K «S» | Q a Q b p.d a b ≤ D a b} := by
  choose «M» _ h using D.priceBound (K := K)
  have : IsClosedEmbedding fun p : Price .. => (p : Obj K «S» → ℝ) :=
    closed.isClosedEmbedding_subtypeVal
  rw [this.isEmbedding.isCompact_iff]
  apply (isCompact_univ_pi ν x isCompact_Icc ..).of_isClosed_subset <| this.isClosedMap _ J
  rintro _ ⟨p,hp,rfl⟩ x _
  use p.nonneg _, h x _ (by tauto)
  simp only [Set.ofPred_forall]
  exact isClosed_iInter ν a isClosed_iInter ν b isClosed_le F Obj.continuous_eval _ continuous_const

end Price

end

/-!
# Tensor restrictions by masks

In packet ticketing, the primitive restriction kernels may be required
to be zero-one masks. This makes each square packet an integer contraction.
-/

variable {K «S» «X»} [Field K]

/-- Mask restriction, given by a pure integer 0/1 kernel. -/
def _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.tensorPriceMask (r s : Raw K
    «S»)  :=
  ∃ «k» : r.X × s.X → ℤ, V r.lay.prod s.lay Pure «k» ∧
    (Q p «k» p = 0 ∨ «k» p = 1) ∧
    Q j s.val j = ∑ᶠ i, r.val i * «k» (i,j)

/-- All contractions of words in `V` by zero-one masks. -/
def _root_.Set.MaskedPackets («V» : Set <| Obj K «S») : Alpha K «S» :=
  {p | ∃ a b , a.obj ∈ «V» ^ p.1 ∧ b.obj = p.2 ∧ Raw.tensorPriceMask a b}
variable {«V» : Set G Obj K «S»}

variable [Finite «S»]

