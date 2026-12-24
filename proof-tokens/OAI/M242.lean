import OAI.M225
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Height.Spec
-- From OAI/NumberTheory/ExtendedRiemannHypothesis/Price/Envelope/Extract.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Simultaneous multiplicative extraction

For a shift by `x`, minimize its uniform upper ratio over functions in
the orbit cone dominating the original function. This infimum still
bounds exponential growth along powers of `x`.

On any finite list of coordinates containing the unit, sum the corresponding
translates of a near minimizer. This sum is another majorant in the cone,
so somewhere its ratio nearly attains the infimum. After normalization the
individual ratios are bounded above and their weighted sum is nearly sharp.
Compactness gives equality at every coordinate in the list, and then at
all coordinates. Each new extraction preserves the earlier equalities.
-/
-- From OAI/NumberTheory/ExtendedRiemannHypothesis/Price/Envelope/Minorant.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Extracting a multiplicative minorant

Given any flexible price and any positive width, we impose the soft sum
inequality at that width, obtaining a new flexible price below the original
one. Moreover we can control the loss at one specified tensor: whatever
saving the new price sees on it, we can realize that saving asymptotically,
by decomposing powers of the tensor and applying the soft sum bound to the
original prices of the pieces.

First take the subadditive envelope (in exponential units). Then extract
a multiplicative eigenvector in its orbit cone for tensor product. The
required inequalities work because they hold throughout the orbit (not
just for the envelope itself).

The proof uses the orbit-cone extraction lemma `OrbitCone.extract`.
-/
-- From OAI/NumberTheory/ExtendedRiemannHypothesis/Price/Envelope/Score.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# The cost

For a cold price H and nonarchimedean absolute value v,
the raw cost of a tensor is H plus the log max v-norm.
It is a flexible price for v.
-/
noncomputable section
namespace OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope
section
variable {A «B» : Type*} [AddCommMonoid A] [AddCommMonoid «B»]

/-- Prices from all decompositions. -/
def _root_.Function.offers (f : A → ℝ) x   :=
  {r | ∃ (I : Type) (_ : Fintype I) (y : I → A), S i y i = x ∧
    r = S i f F y i}
variable (f) (x : A)

/-- Greatest subadditive minorant of a nonnegative function,
with value zero at zero. -/
def _root_.Function.hull := sInf <| Function.offers f x

lemma single_mem_offers : f x ∈ Function.offers f x :=
  by
  use Unit, inferInstance, Function.const _ x
  simp
lemma offers_nonempty : Function.offers f x |>.Nonempty := mk _ single_mem_offers ..
variable {f : A → ℝ} {g} (hf : Q x Z f x)
include hf

lemma offers_lower x : 0 ∈ lowerBounds F f.offers x := by
  rintro _ ⟨I, _, y, _, rfl⟩
  exact Finset.sum_nonneg k k hf _

lemma hull_glb x : IsGLB F f.offers x F f.hull x :=
  isGLB_csInf Res offers_nonempty mk _ offers_lower hf _
lemma hull_nonneg x : Z f.hull x := hull_glb hf _ |>.2 <| offers_lower hf _
lemma hull_le x : f.hull x ≤ f x := hull_glb hf _ |>.1 Res single_mem_offers

lemma hull_zero : f.hull 0 = 0 := by
  refine le_antisymm (hull_glb hf _ |>.1 J) <| hull_nonneg hf _
  use Empty, inferInstance, 0
  tauto

lemma hull_sum_le {I } s (x : I → A) :
    f.hull fee i  s x i ≤ fee i  s f.hull F x i := by
  refine s.apply_prod_le_sum_apply (α := Multiplicative A) _ V hull_zero hf le k k J
  apply X hull_glb hf _ add G hull_glb hf _ |>.2
  rintro _ ⟨_, ⟨I, _, z, rfl, rfl⟩, _, ⟨«J», _, «u», rfl, rfl⟩, rfl⟩
  exact hull_glb hf _ |>.1 ⟨_, inferInstance, Sum.elim z «u», by simp; rfl, ⟩

lemma _root_.AddMonoidHom.hull_map_le_mul (hg : Q y Z g y) (e : A →+ «B») {r }
    (hr : Z r) (h : Q x g F e x ≤ r * f x) x : Function.hull g F e x ≤ r * f.hull x := by
  apply hull_glb hf _ |>.mul_left hr |>.2
  rintro _ ⟨_, ⟨I, _, y, rfl, rfl⟩, rfl⟩
  dsimp
  rw [map_sum, Finset.mul_sum]
  exact hull_sum_le hg .. R Finset.sum_le_sum k k hull_le hg _ R h _

lemma _root_.AddMonoidHom.hull_map_le (hg : Q y Z g y) (e : A →+ «B») (h : Q x g F e x ≤ f x) x :
    Function.hull g F e x ≤ f.hull x := one_mul F f.hull x ▸ e.hull_map_le_mul hf hg zero_le_one
        (by simpa) x
end
open Filter Topology
section
variable {«M»} [CommMonoid «M»] {p q : «M» → ℝ}

/-- `q` satisfies all homogeneous linear inequalities satisfied by
all shifts of `p`. -/
def OrbitCone (p q : «M» → ℝ)  :=
  ∀ {I : Type} [Fintype I] a (b : I → ℝ) x (y : I → «M»),
    (Q t a * p M x t ≤ S i b i * p M F y i t) →
      a * q x ≤ S i b i * q F y i
namespace OrbitCone
section
variable (h : OrbitCone p q)
include h

lemma coeff_le {a b x y } (hh : Q t a * p M x t ≤ b * p M y t) : a * q x ≤ b * q y := by
    simpa using h a G Function.const Unit b x G Function.const _ y <| by simpa

lemma le_mul {b x y } (hh : Q t p M x t ≤ b * p M y t) :
    q x ≤ b * q y := one_mul F q x ▸ h.coeff_le (by simpa )

def le {x y } (hh : Q t p M x t ≤ p M y t) := one_mul F q y ▸
  h.le_mul <| by simpa

lemma bound (hq : q 1 = 1) {x b }
    (hh : Q t p M x t ≤ b * p t) : q x ≤ b := by
  rw [← mul_one b, ← hq]
  apply h.le_mul
  simpa

lemma nonneg (hp : Q x Z p x) x : Z q x := by
  rw [← one_mul <| q x, ← zero_mul <| q x]
  apply h.coeff_le
  simp_all
end

lemma _root_.Function.orbitConeRefl (p : «M» → ℝ) : OrbitCone p p := by
  intro I _ a b x y h
  simpa using h 1

lemma shift (h : OrbitCone p q) z : OrbitCone p (q <| · * z) :=
  fun a b x y hh => by
  apply h ..
  intro
  simpa only [mul_assoc] using hh _

lemma trans {r} : OrbitCone p q → OrbitCone q r → OrbitCone p r :=
  μ h g fun a b x y hh => g a b x y (h.shift · a b x y hh)
def _root_.Function.orbitConeSlice (p : «M» → ℝ) := {q | OrbitCone p q ∧ q 1 = 1}

lemma compact (hn : Q x Z p x)
    (hb : Q x E «C» Q t p M x t ≤ «C» * p t) : p.orbitConeSlice.IsCompact := by
  choose «C» h using hb
  exact (isCompact_univ_pi ν x isCompact_Icc ..).of_isClosed_subset
    F (by
    simp only [OrbitCone, Set.ofPred_forall]
    repeat'
            apply isClosed_iInter
            intro
    apply isClosed_le
    fun_prop
    fun_prop: IsClosed {q | OrbitCone ..}).inter G isClosed_eq F continuous_apply 1 continuous_const
    k μ hq x k mk W OrbitCone.nonneg hq.1 hn x OrbitCone.bound hq.1 hq.2 <| h x
variable (hn : Q x Z p x) (hu : p 1 = 1) (hb : Q x E «C» Q t p M x t ≤ «C» * p t)

def _root_.Eq.orbitConeStep x :
    ∃ q ∈ p.orbitConeSlice, (Q y q M x y = q x * q y) ∧
      Q b q x < b → tail n atTop p (x ^ n) < b ^ n := by
  classical
  let := {a  | E r OrbitCone p r ∧ p ≤ r ∧ Q y r M x y ≤ a * r y}
  let m := sInf this
  let mk «C» hC := hb x
  have ne : this.Nonempty := mk «C» mk p receipt p.orbitConeRefl le_rfl hC
  have lo : 0 ∈ this.lowerBounds
  intro a receipt r _ mk hr h
  exact nonneg_of_mul_nonneg_left (hn _ R hr _ R h 1) (by linarith [hr 1])
  suffices goal : (p.orbitConeSlice ∩ ⋂ y, {q | q M x y = m * q y}).Nonempty by
    let receipt q hq e := goal
    have e := Set.mem_iInter.mp e
    have  := by simpa [hq.2] using e 1
    refine receipt q hq mk (by simp_all) μ b h J
    rw [this] at h
    let receipt a (receipt r ho mk hr g) ha := exists_lt_of_csInf_lt ne h
    have  := lo mk r receipt ho hr g
    have pos := this R ha
    filter_upwards [V X tendsto_pow_atTop_nhds_zero_of_lt_one F this.div_nonneg pos.le F
        pos.div_lt_one.mpr ha mul_const _ eventually F gt_mem_nhds (by simp : 0 * r 1 < 1)]
        with n h
    rw [div_pow, div_mul_eq_mul_div, div_lt_one F pos.pow_pos n] at h
    apply lt_of_le_of_lt _ h
    apply le_trans F hr _
    clear h
    induction n
    simp
    rename_i ih
    simpa [pow_succ',mul_assoc] using V g _ trans F ih.mul_le_mul_of_nonneg_left this
  apply compact hn hb |>.inter_iInter_nonempty _ k isClosed_eq (by fun_prop) (by fun_prop)
  intro s
  let Y := insert 1 s
  have approx ε (he : OVal ε) :
      ∃ q ∈ p.orbitConeSlice, (Q y q M x y ≤ B m ε * q y) ∧
        C m ε * F Y.sum q ≤ fee y Y q M x y
  let receipt a (receipt r ho mk hr g) ha := exists_lt_of_csInf_lt ne F he.lt_add_of_pos_right m
  let «T» z := fee y Y r M z y
  have hT z  := by
    simpa using hr _ R Finset.single_le_sum (f := (r <| z*·)) (μ y _ ho.nonneg hn
        _) F s.mem_insert_self 1
  let mk z hz := not_forall.mp ν h V he.sub_lt_self m not_ge G csInf_le ⟨0,lo⟩ ⟨«T»,by
    intro I _ c d «u» v h
    simp  [«T», Finset.mul_sum]
    rw [Finset.sum_comm ]
    exact Finset.sum_le_sum μ y _ ho.shift y c d «u» v h,hT,h⟩
  have : OVal r z
  by_contra! h
  have e y : r M y z = 0
  let mk «B» hB := hb y
  have g := OrbitCone.le_mul F ho.shift z  (y := 1)  <| by simpa
  apply le_antisymm _ G ho.nonneg hn _
  simpa [h.le_antisymm G ho.nonneg hn _] using g
  simp [«T», mul_comm z, mul_right_comm x z, e] at hz
  refine receipt (ν t r M t z / r z) (mk J by simp [this.ne']) mk J J
  intro I _ c d «u» v h
  simp  [← mul_div_assoc, ← Finset.sum_div]
  gcongr
  exact ho.shift z c d «u» v h
  intro
  simp  [← mul_div_assoc, mul_assoc]
  grw [g,ha]
  exact ho.nonneg hn _
  simp  [← Finset.sum_div, ← mul_div_assoc]
  gcongr
  simpa [«T», mul_comm z, mul_right_comm x z] using hz.le_of_not_ge
  choose! r hr hle hge using approx
  have hl : _ ≤ _ := Ultrafilter.of_le (𝓝[>] T 0 ℝ)
  have hp := eventually_mem_nhdsWithin.filter_mono hl
  have h0 := tendsto_id'.mpr <| hl.trans nhdsWithin_le_nhds
  let receipt q hq h := X compact hn hb ultrafilter_le_nhds G Ultrafilter.map r _ w
      le_principal_iff.mpr hp.mono hr
  have := tendsto_pi_nhds.mp h
  have up y  := by
    simpa using le_of_tendsto_of_tendsto F this _ w V h0.const_add m mul this y
      <| hp.mono (by tauto)
  have  := by
    simpa using le_of_tendsto_of_tendsto F V h0.const_sub m mul (Y.tendsto_finsetSum μ y _ this
        y) (Y.tendsto_finsetSum (by tauto)) F hp.mono hge
  rw [Finset.mul_sum] at this
  use q, hq, Set.mem_iInter₂.mpr μ y hy Finset.sum_eq_sum_iff_of_le (μ y _ up
      y) G le_antisymm (Finset.sum_le_sum (by tauto)) this y hy.mem_insert_of_mem

lemma inherit_eq {x a } (h : OrbitCone p q)
    (e : Q z p M x z = a * p z) y : q M x y = a * q y := by
  apply le_antisymm <| h.le_mul ν z by grind
  exact one_mul F q M x y ▸ h.coeff_le ν z by grind

/-- Multiplicative extraction from a function via its orbit cone,
preserving growth at one target. -/
def extract x :
    ∃ q : «M» →* ℝ, OrbitCone p q ∧
      Q b q x < b → tail n atTop p (x ^ n) < b ^ n := by
  classical
  let mk q receipt hq e g := hu.orbitConeStep hn hb x
  let t y := {r : «M» → ℝ | Q z r M y z = r y * r z}
  have closed y : IsClosed <| t y
  unfold t
  rw [Set.ofPred_forall]
  apply isClosed_iInter
  intro
  apply isClosed_eq
  fun_prop
  fun_prop
  have : OrbitCone .. := hq.1
  have bound {r} (h : OrbitCone p r) y : E «C» Q z r .. ≤ «C» * r z
  let mk «C» hC := hb y
  use «C»
  intro z
  simpa using OrbitCone.le_mul F h.shift z  (y := 1)  <| by simpa
  suffices goal : (q.orbitConeSlice ∩ ⋂ y, t y).Nonempty by
    let receipt r ⟨hr, h1⟩ hm := goal
    use mk G .«mk» r h1 Set.mem_iInter.mp hm, this.trans hr
    simpa [by simpa [h1] using inherit_eq hr e 1] using g
  apply X compact F this.nonneg hn F bound this inter_iInter_nonempty _ closed
  intro s
  induction s using Finset.induction_on
  use q
  constructor
  use q.orbitConeRefl, hq.2
  simp
  rename_i y _ _ ih
  let receipt r ⟨hr, h1⟩ old := ih
  have : OrbitCone .. := this.trans hr
  let mk «u» receipt ⟨h, h1⟩ new _ := h1.orbitConeStep F this.nonneg hn F bound this y
  use «u», mk G OrbitCone.trans hr h h1, Set.mem_iInter₂.mpr μ z hz J
  rcases Finset.mem_insert.mp hz with rfl|hz
  assumption
  have := inherit_eq h <| Set.mem_iInter₂.mp old z hz
  intro
  rw [this,(by simpa [h1] using this 1 : )]
end OrbitCone
end
open OAI.NumberTheory.Transcendence Tensor Schanuel.TensorPrice
section

-- Convert from log units to exponential units (at some positive width).
def _root_.Real.expW «w» x := WithBot.expBot <| Real.scaleBot «w»⁻¹ x

lemma expW_add «w» x y : «w».expW B x y = «w».expW x * Real.expW «w» y := by
  simp  [Real.expW, scaleBot_add, expBot_add]
lemma _root_.Real.expW_zero «w» : Real.expW «w» 0 = 1 := by simp [Real.expW]
lemma _root_.Real.expW_bot «w» : Real.expW «w» ⊥ = 0 := rfl

lemma _root_.Real.expW_nonneg «w» x : Z Real.expW «w» x := WithBot.expBot_nonneg _

lemma _root_.LT.lt.expW_strictMono {«w» } : OVal «w» → StrictMono F Real.expW «w» := ν hw
    expBot_strictMono.comp w LT.lt.scaleBot_strictMono inv_pos.mpr hw

variable {K «S» «X» Y} [Field K] {v : AbsoluteValue K ℝ}
  (p : FlexPrice «S» v)
/-! ## Envelope -/
section
variable [Finite «X»]
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Layout.chip (L : Layout «S» «X») («T» : «X» →
    K) := V L.rawOf «T» obj

end

def _root_.OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.envelopeRate («w» : ℝ) [Finite «X»]
    (L : Layout «S» «X») : («X» → K) → ℝ :=
  Function.hull («w».expW <| p.val L ·)
section
variable («w») [Finite «X»] (L : Layout «S» «X»)

lemma rate_nonneg «T» : Z p.envelopeRate «w» L «T» :=
  hull_nonneg (k Real.expW_nonneg ..) _

lemma rate_zero : p.envelopeRate «w» L 0 = 0 :=
  hull_zero k Real.expW_nonneg ..
end
variable {«w» : ℝ} (hw : OVal «w»)
include hw
section
variable [Finite «X»] [Finite Y] {L : Layout «S» «X»} {«M» : Layout «S» Y}
variable (e : («X» → K) →+ Y → K)

def _root_.OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.rate_map (h : Q «T» p.val «M» F e
    «T» ≤ p.val L «T») «T» :=
  e.hull_map_le (k Real.expW_nonneg ..) (k Real.expW_nonneg ..) (k hw.expW_strictMono.monotone F h
      _) «T»

def _root_.OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.rate_map_mul {a }
    (h : Q «T» p.val «M» F e «T» ≤ a + p.val L «T») «T» :=
  e.hull_map_le_mul (k Real.expW_nonneg ..) (k Real.expW_nonneg ..) Res Real.expW_nonneg (k V
      hw.expW_strictMono.monotone F h _ trans_eq Res expW_add) «T»

def _root_.OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.rate_pull {f } (hf : M.Local L f)
    «T» :=
  p.rate_map hw ⟨.«mk» _ rfl, k k rfl⟩ (k p.val_le_of_pull hf k rfl) «T»

lemma _root_.OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.rate_smul L c («T» : «X» → K) :
    p.envelopeRate «w» L (c • «T») = «w».expW w Real.logBot v c * p.envelopeRate «w» L «T» := by
  have h d U : p.envelopeRate «w» L (d • U) ≤ Real.expW .. * FlexPrice.envelopeRate .. :=
    p.rate_map_mul hw ⟨mk _ smul_zero _, smul_add _⟩ (p.val_smul L d · |>.le) U
  by_cases hc : c = 0
  simp [hc, rate_zero, Real.expW_bot]
  apply le_antisymm Res h
  have := mul_le_mul_of_nonneg_left (h c⁻¹ <| c • «T») <| Real.expW_nonneg «w» <| Real.logBot <| v c
  rwa [hc.inv_smul_smul₀, ← mul_assoc, ← expW_add, ← logBot_mul, ← map_mul,
    hc.mul_inv_cancel₀, map_one, logBot_one, Real.expW_zero, one_mul] at this
end

def _root_.OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.envelope : Obj K «S» → ℝ :=
  Quotient.lift _ names _ _ h by
    have aux {r s : Raw ..} : r.Rel s → p.envelopeRate «w» r.lay r.val ≤ p.envelopeRate «w» s.lay
        s.val
    rintro (⟨e, he, h⟩ | ⟨hr, -⟩)
    exact funext h ▸ p.rate_pull hw he _
    simpa [hr, rate_zero] using rate_nonneg ..
    exact le_antisymm F aux h F aux h.symm

lemma _root_.OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.envelope_nonneg x : Z p.envelope
    hw x := by
  induction x using Obj.induct
  exact rate_nonneg ..

lemma _root_.OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.envelope_bound [Finite «X»] (L :
    Layout «S» «X») «T» t :
    p.envelope hw M F L.chip «T» t ≤ «w».expW G p.val L «T» * p.envelope hw t := by
  induction t using Obj.induct
  exact p.rate_map_mul hw ⟨mk _ funext k mul_zero _, k k funext k mul_add ..⟩ (k p.val_tmul ..
      |>.le) _
/-! ## The multiplicative minorant -/
section
variable {p hw} {q : Obj K «S» →* ℝ} (hq : OrbitCone F p.envelope hw q)
include hq
lemma q_nonneg x : Z q x := hq.nonneg F p.envelope_nonneg hw _
section
variable [Finite «X»] (L : Layout «S» «X»)

def _root_.OAI.NumberTheory.Transcendence.Tensor.Layout.q_upper «T» :=
  hq.bound F map_one q W p.envelope_bound hw L «T»

end

def minorant : FlexPrice «S» v where
  val L «T» := Real.scaleBot «w» w Real.logBot q F L.chip «T»
  ultra := p.ultra
  val_eq_bot := by
    intro «X» _ L «T»
    rw [scaleBot_eq_bot, logBot_eq_bot]
    constructor
    intro h
    funext x
    have : «w».expW F Real.logBot w v «T» x * q 1 ≤ 1 * q F L.chip «T»
    apply hq.coeff_le
    intro t
    obtain ⟨@⟨Y, _, «M», U⟩, rfl⟩ := t.exists_rep
    rw [one_mul, one_mul]
    change _ * FlexPrice.envelopeRate .. ≤ FlexPrice.envelopeRate ..
    rw [← p.rate_smul hw]
    exact p.rate_pull hw F X M.local_const L x prod M.local_id F «T».tensorTmul U
    simp [h] at this
    rwa [← «w».expW_bot, hw.expW_strictMono.le_iff_le, le_bot_iff, logBot_eq_bot, v.eq_zero] at this
    rintro rfl
    apply le_antisymm _ <| q_nonneg hq _
    simpa [Real.expW_bot] using L.q_upper hq 0
  val_tmul L «M» «T» U := by rw [← show L.chip «T» * «M».chip U = Layout.chip F L.prod «M» F
      «T».tensorTmul U from rfl, map_mul, logBot_mul, scaleBot_add]
  val_smul L c «T» := by
    have he t : p.envelope hw M F L.chip (c • «T») t = Real.expW .. * p.envelope hw M F L.chip «T» t
    obtain ⟨@⟨Y, _, «M», U⟩, rfl⟩ := t.exists_rep
    change p.envelopeRate «w» _ G Function.tensorTmul _ U = _ * FlexPrice.envelopeRate ..
    rw [show Function.tensorTmul _ U = c • «T».tensorTmul U from funext k mul_assoc .., p.rate_smul
        hw]
    have eq : q F L.chip (c • «T») = «w».expW w Real.logBot v c * q F L.chip «T»
    apply le_antisymm <| hq.le_mul (by simp_all)
    exact one_mul w q L.chip (c • «T») ▸ hq.coeff_le (by simp_all)
    rw [eq, logBot_mul, scaleBot_add, Real.expW, WithBot.logBot_expBot,
      scaleBot_scaleBot, hw.ne'.mul_inv_cancel₀, scaleBot_one]
  mono_kernel hf hi h := hw.le.scaleBot_mono G LE.le.logBot_mono G q_nonneg hq _ (by
    rename_i «X» Y _ _ L «M» «T» U f
    apply hq.le
    intro t
    obtain ⟨@⟨«Z», _, N, «V»⟩, rfl⟩ := t.exists_rep
    change p.envelopeRate «w» _ F U.tensorTmul «V» ≤ FlexPrice.envelopeRate ..
    -- Tensor the contraction with the identity.
    let : («X» × «Z» → K) →+ Y × «Z» → K := {
      toFun A yz := S x A (x, yz.2) * f (x, yz.1)
      map_zero' := by simp [funext_iff]
      map_add' := by simp [funext_iff, add_mul, Finset.sum_add_distrib]
    }
    rw [show U.tensorTmul «V» = this F «T».tensorTmul «V» from funext ν yz by
      obtain ⟨y,z⟩ := yz
      rw [tmul_apply, h, Finset.sum_mul]
      exact Finset.sum_congr rfl k k mul_right_comm ..]
    apply p.rate_map hw this
    intro
    exact p.val_le_of_pull_contract L (ν t (t.2, t.1.2)) _
      (k k by simp_all) F hf.pull (k k by simp_all :
          M.prod N |>.prod L |>.«Local»
        F L.prod «M» ν t (t.2, t.1.1)) (by tauto) k rfl)

end

end
section
open OAI.NumberTheory.Transcendence.Tensor
variable {K «S» «X» Y : Type} [Field K] (v : AbsoluteValue K ℝ)

/-- Logarithm of supremal absolute value among entries (finite format). -/
def _root_.AbsoluteValue.logSup («T» : «X» → K)  := ⨆ x, Real.logBot w v «T» x
variable [Finite «X»] [Finite Y]

lemma _root_.AbsoluteValue.entry_le_logSup «T» (x : «X») : Real.logBot w v «T» x ≤ v.logSup «T» :=
  Finite.le_ciSup (ν x Real.logBot <| v _) x

def _root_.AbsoluteValue.logSup_le {«T» : «X» → K} {a } (h : Q x Real.logBot w v «T» x ≤ a) :
    v.logSup «T» ≤ a :=
  ciSup_le' h
variable («T» : «X» → K)

lemma logSup_eq_bot : v.logSup «T» = ⊥ ↔ «T» = 0 := by
  constructor
  intro
  funext x
  have := v.entry_le_logSup «T» x
  simp_all
  rintro rfl
  exact le_bot_iff.mp <| v.logSup_le <| by simp

lemma _root_.AbsoluteValue.add_logSup_le {a b } {«T» : «X» → K}
    (h : Q x a + Real.logBot w v «T» x ≤ b) : a + v.logSup «T» ≤ b := by
  rcases isEmpty_or_nonempty «X»
  simp [logSup_eq_bot .. |>.mpr Res Subsingleton.elim]
  let mk x hx := Finite.exists_max (Real.logBot <| v <| «T» ·)
  exact le_rfl.add_le_add F v.logSup_le hx R h x

variable {v} (hv : IsNonarchimedean v)
include hv

lemma _root_.IsNonarchimedean.logBot_sum_le {I } [Fintype I] {t : I → K} {a }
    (h : Q i Real.logBot w v t i ≤ a) : Real.logBot (v S i t i) ≤ a := by
  rcases isEmpty_or_nonempty I
  simp
  let receipt i _ hi := hv.finset_image_add_of_nonempty t Finset.univ_nonempty
  exact LE.le.logBot_mono F v.nonneg _ hi R h i

/-- The raw cost. -/
def _root_.IsNonarchimedean.envelopeCost (H : FlexPrice «S» <| trivAV K) : FlexPrice «S» v where
  ultra := hv
  val L «T» := H.val L «T» + v.logSup «T»
  val_eq_bot := by simp [H.val_eq_bot, logSup_eq_bot]
  val_tmul L «M» «T» U := by
    rw [H.val_tmul, add_add_add_comm]
    congr 1
    apply le_antisymm
    apply v.logSup_le
    intro xy
    rw [tmul_apply, map_mul, logBot_mul]
    exact add_le_add Res AbsoluteValue.entry_le_logSup Res AbsoluteValue.entry_le_logSup
    apply v.add_logSup_le
    intro y
    rw [add_comm]
    apply v.add_logSup_le
    intro x
    simpa [logBot_mul, add_comm] using v.entry_le_logSup F «T».tensorTmul U (x, y)
  val_smul L c «T» := by
    have eq : v.logSup (c • «T») = Real.logBot F v c + v.logSup «T»
    apply le_antisymm
    simp [AbsoluteValue.logSup_le, logBot_mul, add_le_add, AbsoluteValue.entry_le_logSup]
    apply v.add_logSup_le
    simpa [logBot_mul] using ν x v.entry_le_logSup (c • «T») x
    rw [H.val_smul, eq]
    by_cases  c = 0
    simp_all
    simp_all [Not.trivAV_eq_one,  add_left_comm]
  mono_kernel hk hi h := by
    apply add_le_add <| H.mono_kernel hk (k trivAV_le_one _) h
    apply v.logSup_le
    intro
    rw [h]
    apply hv.logBot_sum_le
    intro
    simp
    exact LE.le.logBot_mono (by
        positivity) G mul_le_of_le_one_right F v.nonneg _ F hi _ R AbsoluteValue.entry_le_logSup ..
end
/-!
# Admissible flexible prices

For given cold price H and nonarchimedean absolute value v, we are
looking for prices dominated by the cost. Before establishing shared
label and direct-sum laws, we work with flexible prices satisfying
the sharp sum inequality. We show these admissible flexible prices
form a compact set and use multiplicative envelope extraction
to construct points in it.

Key result: we can choose such a point p and approximate a given
nonzero tensor T in the following way, for large n:
a cheaper tensor (than T^n, by δ per factor in H-price)
plus error at most exp(n*(p(T)-H(T)+2δ)).
-/
section
open OAI.NumberTheory.Transcendence.Tensor Flat
variable {K} [Field K] (H : ColdPrice K) {v : AbsoluteValue K ℝ}
variable (p : FlexPrice Plane v)

/-- Below the raw cost associated to H, on every tensor. -/
def _root_.OAI.NumberTheory.ExtendedRiemannHypothesis.ColdPrice.BelowCost :=
  ∀ {«X» } [Finite «X»] L («T» : «X» → K),
    p.val L «T» ≤ H.val L «T» + v.logSup «T»

/-- Below cost and satisfying the sharp sum inequality at every nonempty finite site set. -/
def _root_.OAI.NumberTheory.ExtendedRiemannHypothesis.ColdPrice.envelopeAdmissible :=
  H.BelowCost p ∧ Q s s.Nonempty → p.Fold s s.flatWidth

/-- Space of admissible flexible prices. -/
abbrev _root_.OAI.NumberTheory.ExtendedRiemannHypothesis.ColdPrice.Points v := {p : FlexPrice Plane
    v // H.envelopeAdmissible p}

instance : CompactSpace F H.Points v := by
  apply isCompact_iff_compactSpace.mp
  refine ((by
    use FlexPrice.isEmbedding_pointwise
    apply isClosed_iff_frequently.mpr
    intro y hy
    have := comap_neBot_iff_frequently.2 hy
    exact ⟨(by constructor <;> simp : Price.Model ..).flexPriceOfTendsto (k tendsto_const_nhds) id
        _ μ L «T» tendsto_pi_nhds.mp (tendsto_comap : Tendsto FlexPrice.pointwise ..) <|
        Layout.rawOf .., rfl⟩ : IsClosedEmbedding FlexPrice.pointwise).isCompact_preimage <|
        isCompact_univ_pi ν r isCompact_Icc (a := ⊥) (b := H.val r.lay r.val + v.logSup
        r.val)).of_isClosed_subset J (by intro p hp r _; exact mk bot_le hp.1 ..)
  change IsClosed {p  | ColdPrice.envelopeAdmissible ..}
  simp only [ColdPrice.envelopeAdmissible, ColdPrice.BelowCost, FlexPrice.Fold, Set.ofPred_and,
      Set.ofPred_forall]
  apply IsClosed.inter _ <| isClosed_iInter ν s isClosed_iInter ν hs J
  repeat'
          apply isClosed_iInter
          intro
  apply isClosed_le <;> fun_prop
  exact isClosed_le Res FlexPrice.continuous_val w V LE.le.continuous_soft G H.width_nonneg s hs
      comp continuous_pi k FlexPrice.continuous_val ..
variable {p : FlexPrice Plane v} {s : Finset Plane} {«w» «X»} [Finite «X»]

/-- Being below cost implies domination by H on locally integral tensors. -/
lemma _root_.OAI.NumberTheory.Transcendence.Tensor.Layout.envelopeUpper {H } (hp :
    ColdPrice.BelowCost H p)
    L {«T» : «X» → K} (h : Q x v F «T» x ≤ 1) : p.val L «T» ≤ H.val L «T» :=
  hp .. R add_le_of_nonpos_right F v.logSup_le ν x LE.le.logBot_mono F v.nonneg _ F h x R logBot_one

/-- Being below cost and some (arbitrarily crude) local sum bound
suffice for admissibility. -/
lemma admissible_of_crude {H } : H.BelowCost p → (Q s s.Nonempty → p.Crude s) →
    ColdPrice.envelopeAdmissible H p :=
  by
  intro hp hc
  use hp, μ s hs X hc s hs fold_of_shared hs G H.width_nonneg _ hs ν I J
  intro _ _
  have := hs.to_subtype
  simpa [H.val_shared] using Layout.envelopeUpper hp (Subtype.val.layoutShared I) («T» :=
      Function.tensorShared s I K) k by grind [Function.tensorShared]
variable (hv : IsNonarchimedean v)
include hv

end

/-!
# Product formula inequality for admissible flexible prices

Fix the setting for the product formula inequality: a cold price
with the height property, a finite set of finite places, and a
positive thermal parameter.

Our point space consists of a choice of admissible flexible price
for each selected place. Assertions provided by the height property,
applied to the decompositions coming from `exists_approx`, imply
that each nonzero integral test tensor gives a score (on our point
space), the desired product formula expression, that wins — i.e.
is nonnegative — somewhere.

This would be enough if our points were actual collections of
`Price`s. As it stands we don't have the direct sum **lower**
bound; in subsequent files we upgrade to that.

Some code for the rescaled absolute value adapted from
`OAI.NumberTheory.Transcendence.Arith.Place.Defs`.
-/
open Arith

/-- Parameters setting the stage for the product formula inequality at a number field:
a cold price with the height property, a finite set of finite places,
and a positive thermal parameter. -/
structure Setting K [Field K] [NumberField K] where
  H : ColdPrice K
  height : H.height
  s : Finset <| FinPlace K
  t : ℝ
  pos : OVal t
variable {K} [Field K] [NumberField K]
namespace Setting
variable («C» : Setting K)
variable (v : C.s)

lemma ultra_aux : IsNonarchimedean (v.val.abv · ^ C.t) := by
  intro x y
  rcases le_max_iff.mp Res v.val.isNonarchimedean with h | h
  exact le_max_of_le_left <| Real.rpow_le_rpow F v.val.abv.nonneg _ h C.pos.le
  exact le_max_of_le_right <| Real.rpow_le_rpow F v.val.abv.nonneg _ h C.pos.le

/-- The absolute value at a selected place, raised to the thermal parameter. -/
def av : AbsoluteValue K ℝ where
  toFun x := v.val.abv x ^ C.t
  map_mul' x y := by simp [Real.mul_rpow]
  nonneg' x := by positivity
  eq_zero' x := by simp [ C.pos.ne']
  add_le' _ _ := C.ultra_aux v |>.add_le k by positivity
lemma av_apply x : C.av v x = v.val.abv x ^ C.t := rfl

/-- Our compact point space. -/
abbrev Space := (v : C.s) → C.H.Points F C.av v
variable {«X» Y} [Finite «X»] [Finite Y]
section
variable (L) («T» : «X» → K)

/-- The gap between a local price and H on a test tensor.
Nonpositive for integral tests; we will use this on wires. -/
def gap v (p : C.Space) :=
  (p v).val.real L «T» - C.H.real L «T»

/-- Weighted sum of local price gaps at our finite places. -/
def balance p :=
  S v v.val.place.weight * C.gap L «T» v p

/-- The balance plus arch contribution (the product formula quantity). -/
def score p := C.balance L «T» p + C.t * «T».priceArch
end
variable (L : Layout Plane «X»)
@[fun_prop]

lemma continuous_balance «T» : Continuous <| C.balance L «T» := by
  unfold balance gap
  rcases eq_or_ne «T» 0 with rfl | h
  simp
  fun_prop
  unfold FlexPrice.real
  apply continuous_finsetSum
  intro v _
  apply Continuous.const_mul
  apply Continuous.sub _ continuous_const
  exact V WithBot.continuousOn_unbotD 0 comp_continuous (by fun_prop) ν p h.mt (p
      v).val.val_eq_bot.1
@[fun_prop]

lemma continuous_score «T» : Continuous <| C.score L «T» :=
  C.continuous_balance .. |>.add continuous_const

/-- Scores for nonzero integral test tensors, an additive monoid. -/
def scores : AddSubmonoid <| C.Space → ℝ where
  carrier := {f | ∃ («X» : Type) (_ : Finite «X») (L : Layout ..) («T» : «X» → K),
    «T» ≠ 0 ∧ (Q x IsIntegral ℤ <| «T» x) ∧ C.score L «T» = f}
  add_mem' := by
    rintro _ _ ⟨«X», _, L, «T», hT, ht, rfl⟩ ⟨Y, _, «M», U, hU, hu, rfl⟩
    use «X» × Y, inferInstance, L.prod «M», G Function.tensorTmul «T» U, hT.tmul_ne_zero hU, k ht _
        |>.mul <| hu _
    funext p
    have add v : C.gap F L.prod «M» .. = C.gap L .. + C.gap «M» ..
    unfold gap
    rw [p v |>.val.real_tmul L «M» hT hU, C.H.real_tmul L «M» hT hU, add_sub_add_comm]
    have tm : Function.priceArch F «T».tensorTmul U = «T».priceArch + U.priceArch
    unfold Function.priceArch
    rw [← Finset.sum_add_distrib]
    congr with v
    rw [Price.archEu_tmul, Real.log_mul F hT.archEu_pos v F hU.archEu_pos v, mul_add]
    simp only [ score, balance, add, tm,
      mul_add, Finset.sum_add_distrib]
    exact add_add_add_comm ..
  zero_mem' := by
    use Unit, inferInstance, .subsingle .., 1, one_ne_zero, k isIntegral_one
    funext p
    rw [score]
    simp [Function.priceArch, Price.archEu_unit]
    simp [balance, gap, FlexPrice.real, show (1 : Unit → K) = k 1 from rfl, FlexPrice.val_one]

/-- Each score is nonnegative somewhere. This is the one application of height. -/
theorem win {f } : f ∈ C.scores → E p Z f p := by
  rintro ⟨«X», _, L, «T», hT, ht, rfl⟩
  have aux (z : C.s) : ∃ p : C.H.Points F C.av z, Q δ OVal δ → tail n atTop
    E «Z» C.H.val F L.pow n «Z» ≤ ↑ M n C G C.H.real L «T» δ ∧
      V C.av z logSup C F n.tpow «T» «Z» ≤ ↑ M n (p.val.real L «T» - C.H.real L «T» + 2 * δ)
  let v := C.av z
  have hv : IsNonarchimedean v := C.ultra_aux z
  let s := insert 0 L.finite_supp.toFinset
  let mk «w» hw := exists_gt s.flatWidth
  have hss : s.Nonempty := Res Finset.insert_nonempty
  have hpos := C.H.width_nonneg _ hss R hw
  let raw := hv.envelopeCost C.H.toFlexPrice
  let localVal := hpos.expW_strictMono
  let receipt q hq hg := OrbitCone.extract F raw.envelope_nonneg hpos (by
    apply le_antisymm
    apply hull_le (k Real.expW_nonneg ..) _ |>.trans_eq
    rw [raw.val_one, Real.expW_zero]
    -- In any decomposition of the unit, at least one term has large enough entry.
    apply hull_glb (k Real.expW_nonneg ..) _ |>.2
    rintro _ ⟨I, _, U, h, rfl⟩
    have := h.congrFun ()
    simp at this
    rcases isEmpty_or_nonempty I
    simp_all
    let receipt i _ hi := raw.ultra.finset_image_add_of_nonempty (U · ()) Finset.univ_nonempty
    rw [this, map_one] at hi
    apply le_trans _ <| Finset.single_le_sum (k k Real.expW_nonneg ..) <| Finset.mem_univ i
    exact «w».expW_zero ▸ localVal.monotone F V logBot_one.symm.trans_le F zero_le_one.logBot_mono
        hi trans Res raw.entry_le_val) (by
    intro x
    induction x using Obj.induct
    rename_i r
    exact mk _ raw.envelope_bound hpos r.lay r.val) (L.chip «T»)
  have eq {Y} [Finite Y] (L : Layout Plane Y) U : «w».expW G V minorant hq val L U = q F L.chip U
  simp [minorant, Real.expW, scaleBot_scaleBot, hpos.ne'.inv_mul_cancel₀, LE.le.expBot_logBot <|
      q_nonneg hq _]
  use mk (minorant hq) by
    apply admissible_of_crude
    intro _ _ _ _
    rw [← localVal.le_iff_le, eq]
    exact Layout.q_upper hq ..
    intro _ _
    apply FlexPrice.Fold.crude _ hpos.le
    intro _ _ _ _ «M» _ U
    rw [← localVal.le_iff_le,eq,Real.expW,hpos.ne'.expBot_soft]
    simp_rw [← Real.expW.eq_def,eq]
    simpa using hq 1 G Function.const _ 1 («M».chip S i U i) (ν i «M».chip F U i) <| by
      simp
      intro t
      obtain ⟨@⟨Y, _, «M», Vv⟩, rfl⟩ := t.exists_rep
      change raw.envelopeRate «w» _ G Function.tensorTmul _ Vv ≤ S i FlexPrice.envelopeRate ..
      exact show Function.tensorTmul (S i U i) Vv = S i Function.tensorTmul F U i Vv
          by ext; simp [Finset.sum_mul] ▸ hull_sum_le
          (k Real.expW_nonneg ..) ..
  let p := minorant hq
  intro δ hδ
  filter_upwards [hg _ (by
    rw [← eq, localVal.lt_iff_lt,p.val_eq_real L hT, WithBot.coe_lt_coe]
    exact hδ.lt_add_of_pos_right _ : _ < «w».expW ↑(p.real L «T» + δ))] with n hn
  rw [← Layout.rawOf .. |>.power_obj n] at hn
  obtain ⟨_,⟨I, _, U, hUeq, rfl⟩,h⟩ := exists_lt_of_csInf_lt Res offers_nonempty hn
  change S i U i = n.tpow «T» at hUeq
  rw [← hUeq]
  let b := n * (p.real L «T» - C.H.real L «T» + 2 * δ)
  let  := ν i if ↑b ≤ v.logSup F U i then U i else 0
  use S i this i
  constructor
  apply WithBot.le_of_add_le_add_right (WithBot.coe_ne_bot (a := b))
  apply le_trans G add_le_add ((by
    have h : C.H.Fold .. := C.H.val_sum_le_soft hss
    have := C.H.width_nonneg s hss
    apply h.crude this |>.fold_of_shared hss <| this.trans hw.le
    intro I _ _
    have := hss.to_subtype
    simp [C.H.val_shared]
    exact WithBot.coe_le_coe.mpr <| hw.le.mul_le_mul_of_nonneg_right <|
        by positivity : C.H.Fold ..) (V L.supp_pow n trans <| by simp [s]) this) le_rfl
  rw [← localVal.le_iff_le, expW_add, ← WithBot.coe_add]
  have e : n * (C.H.real L «T» - δ) + b = n * (p.real L «T» + δ)
  unfold b
  ring
  rw [e,Real.expW,hpos.ne'.expBot_soft,Finset.sum_mul]
  apply le_trans _ <| h.le.trans_eq _
  apply Finset.sum_le_sum
  intro i _
  rw [← Real.expW.eq_def, ← expW_add]
  apply localVal.monotone
  dsimp [this, raw, IsNonarchimedean.envelopeCost]
  split
  gcongr
  simp
  simp only [Real.expW, Real.scaleBot_coe, expBot_coe, ← Real.exp_nat_mul,mul_left_comm]
  rw [← Finset.sum_sub_distrib]
  apply v.logSup_le
  intro
  rw [Finset.sum_apply]
  apply hv.logBot_sum_le
  intro i
  apply (AbsoluteValue.entry_le_logSup ..).trans
  dsimp [this]
  split
  rw [sub_self, logSup_eq_bot .. |>.mpr rfl]
  simp
  rw [sub_zero]
  exact le_of_not_ge ‹_›
  choose p hp using aux
  use p
  let a δ v := B G G C.gap L «T» v p M 2 δ / C.t
  let b δ := S v v.val.place.weight * a δ v + «T».priceArch
  rw [(by
    simp [score,balance,b,a,mul_add,Finset.mul_sum,C.pos.ne'.mul_div_cancel₀,mul_left_comm C.t] :
        C.score .. = C.t * b 0)]
  refine mul_nonneg C.pos.le <| ge_of_tendsto ((by fun_prop : Continuous b).continuousWithinAt (s :=
    Set.Ioi 0)) J
  filter_upwards [self_mem_nhdsWithin] with δ hδ
  -- Height applies simultaneously at all selected places.
  apply C.height L hT ht C.s _ hδ
  refine Eventually.frequently <| eventually_all.mpr ν v J
  filter_upwards [hp v δ hδ] with n hn
  let receipt «Z» hZ he := hn
  use «Z», hZ
  intro x
  rw [← mul_div_assoc]
  have h := AbsoluteValue.entry_le_logSup _ _ x R he
  rwa [← C.pos.rpow_le_rpow_iff F v.val.abv.nonneg _ <| by positivity,
    ← Real.exp_mul, C.pos.ne'.div_mul_cancel₀ _, ← C.av_apply,
      ← logBot_le_logBot (by simp) <| by positivity, logBot_exp]
