import OAI.NumberTheory.Transcendence.Tensor.Flat.Profile
-- From OAI/NumberTheory/Transcendence/Tensor/Price/Width.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Transcendence/Tensor/Flat/Upgrade.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# The diagonal mask

To add one point `c` to a shared label, at the same time we want to
extract an independent wire between `a` and `b` (two existing points).
Think of the mask as having five ports: at `a` an old label value
and a wire endpoint, similarly at `b`, at `c` the new label value.

When the two old labels agree, it tests that the new one also agrees,
and that wire endpoints agree. We allow arbitrary Boolean values of
the mask otherwise.

Use the same linear and quadratic constraints as the triangle bound
in `Tensor.Price.Width`, now as a single zero-sum test on three
codewords.
Over any field of characteristic zero a cyclic zero-sum test on `n`
values costs at most `3*n` pure terms by interpolation. Apply this
separately in each coordinate. The extra constant per digit is absorbed
by taking wide digits, so the asymptotic cost remains the triangle bound.
-/
/-!
# Mean width from the monotonicity of the price discrepancy

Attach a cap and extract a wire, keeping track of the change in price.
For a tight price, the overhead minus the width cannot increase along
a chain of caps. Adding points in order of increasing norm gives an
upper bound. For the reverse bound, add distant antipodes and drop all
the original sites. The surviving wire has almost the full width.
-/
noncomputable section
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# One code for triangles and cap masks

Encode labels by integer vectors, using a linear and a quadratic
constraint. The quadratic constraint forces a squared norm to vanish.
The cost per label of the two constraints together is asymptotically
one label.

The same code does two jobs. At three sites, each holding a pair of
labels, compare one codeword along each side of the triangle. The three
edge equalities force agreement on both labels, yielding the bound by
half the perimeter. In `Tensor.Flat.Mask` we instead test a single sum
of three codewords to add a new site and extract an independent wire.
-/
namespace OAI.NumberTheory.Transcendence.Tensor.Flat
open OAI.NumberTheory.ExtendedRiemannHypothesis
section
namespace Cap.Code
abbrev _root_.Nat.codeVec «k» m := Fin «k» → Fin m
abbrev _root_.Nat.Group' «k» m := («k».Fin → ZMod M 4 m) × ZMod u («k» * m ^ 2)

/-- Each cyclic zero-sum test on `n` values uses at most `3*n` interpolation terms. -/
abbrev _root_.Nat.Terms «k» m := («k».Fin → Fin M 3 M 4 m) × Fin M 3 u («k» * m ^ 2)
variable {«k» m}
def _root_.Nat.codeVec.codeEntry : «k».codeVec m → Fin «k» → ℤ := μ x i x i

def left (h «u» : «k».codeVec m) : Nat.Group' «k» m :=
  (ν i ↑(-h.codeEntry i - «u».codeEntry i),
    ↑(S i (-h.codeEntry i ^ 2 - 2 * h.codeEntry i * «u».codeEntry i) : ))
def right (h v : «k».codeVec m) : Nat.Group' «k» m := (ν i ↑ F v.codeEntry i, ↑S i 2 * h.codeEntry
    i * v.codeEntry i)
def _root_.Nat.codeVec.codeTop (g : «k».codeVec m) : Nat.Group' «k» m := (ν i ↑ F g.codeEntry i, ↑S
    i g.codeEntry i ^ 2)

lemma _root_.Nat.codeVec.codeDiag (h «u» v g : Nat.codeVec «k» m) : left h «u» + right h v +
    g.codeTop = 0 ↔ g = h ∧ «u» = v := by
  rw [left, right, Nat.codeVec.codeTop, Prod.ext_iff]
  simp only [Prod.fst_add, Prod.snd_add, Prod.fst_zero, Prod.snd_zero,
    funext_iff, Pi.add_apply, Pi.zero_apply, ← Int.cast_add,
    ZMod.intCast_zmod_eq_zero_iff_dvd, ← Finset.sum_add_distrib]
  constructor
  · intro mk lin quad
    have e i : -Nat.codeVec.codeEntry .. - Nat.codeVec.codeEntry .. + Nat.codeVec.codeEntry .. +
        Nat.codeVec.codeEntry .. = 0
    apply abs_eq_zero.mp
    apply Int.eq_zero_of_dvd_of_nonneg_of_lt F abs_nonneg _ _ <| dvd_abs .. |>.mpr <| lin i
    grind [ Nat.codeVec.codeEntry]
    have eq i : -h.codeEntry i ^ 2 - 2 * h.codeEntry i * «u».codeEntry i +
        2 * h.codeEntry i * v.codeEntry i + g.codeEntry i ^ 2 = (g.codeEntry i - h.codeEntry i) ^ 2
    grind
    simp  [eq] at quad
    have  := by
      apply P Int.eq_zero_of_dvd_of_nonneg_of_lt quad
      positivity
      have b i : (g.codeEntry i - h.codeEntry i) ^ 2 ≤ m ^ 2
      rw [← sq_abs]
      apply pow_le_pow_left₀ <| abs_nonneg _
      grind [ Nat.codeVec.codeEntry]
      apply (Finset.sum_le_sum μ i _ b i).trans_lt
      simp
    rw [Finset.sum_eq_zero_iff_of_nonneg k k sq_nonneg _] at this
    constructor <;> intro i
    all_goals
      have := sq_eq_zero_iff.mp <| this _ <| Finset.mem_univ i
      grind [Nat.codeVec.codeEntry]
  intro mk h1 h2
  rw [funext h1, funext h2]
  simp

/-- Split the block length as `k * d`. First choose enough digits `k`
to amortize the quadratic constraint. Then enlarge each digit by taking
`d` copies of the original alphabet, absorbing the fixed overhead. -/
lemma _root_.LT.lt.efficient I [Finite I] [Nonempty I] {«w» ε
    } : Z «w» → OVal ε → ∃ n «k» m , OVal n ∧ OVal m
    ∧ Nonempty ((Fin n → I) ≃ «k».codeVec m) ∧
      «w» * bits G Nat.Terms «k» m ≤ B M «w» F bits I ε * n := by
  intro hw he
  let := Fintype.ofFinite I
  have := bits_nonneg I
  let mk «k» hk := exists_nat_gt <| 2 * «w» * bits I / ε
  have  := Nat.cast_pos.mp <| hk.lt_of_le_of_lt <| by positivity
  have hr  := sub_pos.mpr F he.div_lt_iff₀.mp hk
  obtain ⟨d,hd⟩:= exists_nat_gt <| «w» * _ / C M «k» ε M M 2 «w» F bits I
  let := Fintype.card I ^ u d
  refine ⟨u d*«k»,«k»,this,by positivity,Fintype.card_pos.pow_pos _,⟨Fintype.equivOfCardEq J⟩,J⟩
  simp [ this, pow_mul]
  apply X mul_le_mul_of_nonneg_left (by
    have : 1 ≤ T this ℝ
    exact_mod_cast Nat.one_le_iff_ne_zero.mpr <| NeZero.ne this
    simp [bits_eq]
    rw [← show ↑ B «k» 2 = T «k» ℝ + 2 by simp, ← Real.logb_pow]
    push_cast
    rw [← Real.logb_mul (by positivity) <| by positivity]
    apply Real.logb_le_logb_of_le
    norm_num
    positivity
    rw [mul_pow]
    apply le_trans <| mul_le_mul_of_nonneg_left G mul_le_mul_of_nonneg_left G add_le_add_right
        (this.one_le_pow₀ (n := 2)) _ (by positivity) <| by positivity
    exact show T 12 ℝ ^ «k» = 3 ^ «k» * 4 ^ «k» by rw [← mul_pow]; norm_num ▸ le_of_eq
        (by ring): bits
 .. ≤
      Real.logb 2 (12 ^ «k» * 3 * u «k») + B «k» 2 * Real.logb 2 this) hw trans
  rw [(by grind [Real.logb_pow, bits_eq] : Real.logb 2 this = u d * bits I)]
  push_cast
  linarith  [hr.div_lt_iff₀.mp hd]

end Cap.Code
open Cap.Code

variable {s : Finset Plane} (a b c : s)
  {K} [Field K] {«W»} («P» : Price «W» F trivAV K) (hw : Tight «W»)
include «P» hw

end
open Classical
namespace Cap
open Code
section
variable {K : Type} [Field K] [CharZero K]

/-- A Boolean mask priced at `p` when applied in any ambient format. -/
structure Mask a b c I p where
  test : I → I → I → I → I → Prop
  diag h «u» v g : test h «u» h v g ↔ g = h ∧ «u» = v
  bound {K : Type} [Field K] [CharZero K] {«X» } [Finite «X»] [Nonempty «X»]
    {L } {h₁ «u» h₂ v g : «X» → I}
      : L.At a h₁ → L.At a «u» → L.At b h₂ → L.At b v → L.At c g → Layout.ProfileBound (K := K) L
          (ν x if test F h₁ x F «u» x F h₂ x F v x <| g x then 1 else 0) p
end
variable {s t : Finset Plane} {a b c I }

/-- The new label and the independent wire. -/
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Plane.capOutput s a b I := Finset.sh s I
    |>.prod <| Layout.wire a b I

/-- A cap pays for the price increase together with an extracted wire. -/
def Pays I  (q : Finset Plane → ℝ)  :=
  ∀ ⦃s t a b c⦄, Step s t a b c → ∀ ⦃n ⦄ ⦃r⦄, Mask a b c (Fin n → I) r →
    (q t + dist a b * bits I) * n ≤ q s * n + r
variable [Finite I] [Nonempty I] {q}

set_option maxHeartbeats 400000 in
open MeasureTheory Filter Topology in
open scoped RealInnerProductSpace in
open Code in
lemma Pays.insert_le (h : Pays I q) {z } : s.Nonempty → (Local v s ‖v‖ ≤ ‖z‖) → q
    G insert z s - Finset.flatWidth G insert z s * bits I ≤ q s - s.flatWidth * bits I :=
  by
  intro hs hm
  let cost s := q s - s.flatWidth * bits I
  have dec : ∀ ⦃s t a b c⦄, Step s t a b c → cost t ≤ cost s
  intro _ _ a b c step
  have pos : Z perim3 a b c
  unfold perim3
  positivity
  refine le_of_forall_pos_le_add μ ε he J
  obtain ⟨n,«k»,m,hn,hm,⟨e⟩,hp⟩ := he.efficient I pos
  let : NeZero m := .«mk» hm.ne'
  let msk : Mask a b c (Fin n → I) <| (perim3 a b c * bits I + ε) * n
  refine ⟨fun h «u» h' v g => left F e h F e «u» + right F e
      h'
      F e v + Nat.codeVec.codeTop F e g = 0,
      by
        simp [Nat.codeVec.codeDiag],
      J⟩
  intro K _ _ «X» _ _ L h «u» h' v g hh hu hh' hv hg «W» «P» hw
  refine le_trans J <| WithBot.coe_le_coe.mpr F hp.mul_le_mul_of_nonneg_right log_two.le
  let f x := left w e h x w e «u» x
  let g' x := right w e h' x w e v x
  let h' x := Nat.codeVec.codeTop w e g x
  obtain ⟨ha,hb,hc⟩ : L.At a f ∧ L.At b g' ∧ L.At c h'
  grind [Layout.At]
  let := «k».Group' m
  let «M» := Layout.triple a b c this
  obtain ⟨U,«V»,«R»,e⟩ : ∃ U «V» «W» : «k».Terms m → «k».Group' m → K, ∀ a b c,
    (if a + b + c = 0 then 1 else 0) = S i U i a * «V» i b * «W» i c
  have cyc n [NeZero n] :
    ∃ «u» v «w» : Fin M 3 n → n.ZMod → K, ∀ a b c,
      (if a + b + c = 0 then 1 else 0) = S i «u» i a * v i b * «w» i c
  let : Fin M 3 n → K := ν i i.val
  let mk q hq:= Matrix.vecMul_surjective_iff_isUnit.mpr T w V Matrix.isUnit_iff_isUnit_det _ mpr
      isUnit_iff_ne_zero.mpr w Matrix.det_vandermonde_ne_zero_iff.mpr Nat.cast_injective.comp
      Fin.val_injective w IsUnit Matrix.vandermonde this ν j if T j.val n.ZMod = 0 then 1 else 0
  use μ i a q i * this i ^ a.val, μ i b this i ^ b.val, μ i c this i ^ c.val
  intro a b c
  let j : Fin <| 3*n
  use a.val + b.val + c.val
  grind
  simpa [Matrix.vecMul, dotProduct, Matrix.vandermonde_apply, j, pow_add, mul_assoc] using
      (hq.congrFun j).symm
  let mk «u» receipt v «w» e := cyc <| 4*m
  let mk x receipt y z r := cyc <| «k»*m^2+1
  let comb (f : _ → _ → K) (g : _ → _ → K) (i : «k».Terms m) (a : this) := (∏ j, f F i.1 j F a.1
      j) * g i.2 a.2
  use comb «u» x, comb v y, comb «w» z
  unfold comb
  intro a b c
  trans (∏ j, if a.1 j + b.1 j + c.1 j = 0 then T 1 K else 0) * if a.2 + b.2 + c.2 = 0 then 1 else 0
  simp [Prod.ext_iff, funext_iff, Finset.prod_boole, ite_mul, ite_and] <;> grind
  simp_rw [e, r]
  rw [Fintype.prod_sum, Finset.sum_mul, Fintype.sum_prod_type]
  apply rfl.sum_congr
  intro
  rw [Finset.mul_sum]
  simp  [Finset.prod_mul_distrib]
  ring
  let t i (x : this × this × this) := U i x.1 * «V» i x.2.1 * «R» i x.2.2
  have ht i : P.val «M» F t i ≤ 0
  have h₁ : M.At a ν x U i x.1 := names _ _ r congrArg _ <| r.1 rfl
  have h₂ : M.At b ν x «V» i x.2.1 := names _ _ r congrArg _ <| r.2.1 rfl
  have : M.At c ν x «R» i x.2.2 := names _ _ r congrArg _ <| r.2.2 rfl
  exact P.val_one «M» ▸ P.val_le_of_pull_mul M.local_id F V h₁.pure.mul h₂.pure mul this.pure (k
      trivAV_le_one _) k one_mul _ |>.symm
  have := P.val_sum_le (by simp) (by
     intro x hx
     simp [«M», Layout.triple] at *
     grind [Layout.supp_prod, Layout.supp_atom] : M.supp ⊆ ({a,b,c} : Finset Plane)) ht
  rw [zero_add] at this
  refine P.val_le_of_pull w ha.local_atom.prod hb.local_atom.prod hc.local_atom («T» := S i t i)
    J |>.trans J
  intro x
  simp
  convert! e (f x) (g' x) (h' x) using 1
  congr
  rw [mul_assoc, bits_log, Nat.card_eq_fintype_card]
  refine this.trans <| WithBot.coe_le_coe.mpr
    <| mul_le_mul_of_nonneg_right J <| Real.log_natCast_nonneg _
  let sites : Finset Plane := {a,b,c}
  refine le_of_forall_pos_le_add μ ε he J
  obtain ⟨n,«k»,m,hn,hm,⟨e⟩,hp⟩ := he.efficient Bool pos
  let : NeZero m := .«mk» hm.ne'
  have H : «W» sites * bits F «k».codeVec m ≤ perim3 a b c * bits G Nat.Group' «k» m
  let a : sites := mk a by grind
  let b : sites := mk b by grind
  let c : sites := mk c by grind
  have cover «u» : «u» = a ∨ «u» = b ∨ «u» = c
  grind
  let «X» := «k».codeVec m × «k».codeVec m
  let := «k».Group' m
  let A (x : «X») := left x.1 x.2
  let «B» (x : «X») := right x.1 x.2
  let «C» (x : «X») := x.1.codeTop
  have := P.val_le_of_pull («T» := Function.tensorTmul G wire this K <| Function.tensorTmul G wire
      this K <| wire this K)
      (U := Function.tensorShared sites «X» K) (by
        intro
        simp_all : Finset.sh .. |>.«Local» (Layout.wire a.val b.val
        this |>.prod
      <| Layout.wire b.val c.val this |>.prod <| Layout.wire c.val a.val this)
      ν x ((A <| x a, A <| x b), («B» <| x b, «B» <| x c), «C» <| x c, «C» <| x a)) <| by
    intro x
    simp only [Function.tensorShared, tmul_apply, wire, ite_mul, one_mul, zero_mul, ← ite_and]
    congr
    apply propext
    constructor
    grind
    intro receipt ab bc ca
    have d i j l := (x i).1.codeDiag (x i).2 (x j).2 (x l).1
    have e := d c c a
    have f := d a c b
    have g := d a b a
    have h i := (d i i i).mpr ⟨rfl,rfl⟩
    clear * - ab bc ca e f g h cover
    unfold A «B» «C» at *
    grind
  rw [«P».val_sh mk _ a.property] at this
  simp only [P.val_tmul, P.val_wire, ← WithBot.coe_add, WithBot.coe_le_coe, ← bits_log, ←
      mul_assoc] at this
  rw [hw, hw, hw, ← add_mul, ← add_mul, log_two.mul_le_mul_iff_left₀, bits_prod] at this
  unfold perim3
  grind
  have := H R mul_le_mul_of_nonneg_left (by
      rw [bits_eq, bits_eq]
      apply Real.logb_le_logb_of_le (by norm_num) <| by positivity
      simp only [ Fintype.card_prod, Fintype.card_fun, Fintype.card_fin, ZMod.card]
      exact Nat.cast_le.mpr <| Nat.mul_le_mul G Nat.pow_le_pow_left (by omega) _ <| by omega :
          bits G Nat.Group' «k» m ≤ bits ..) pos R hp
  rwa [← e.bits_congr, bits_fun, Nat.card_fin, bits_bool, mul_one, mul_one,
    mul_le_mul_iff_left₀ <| Nat.cast_pos.mpr hn] at this

  have := h step msk
  rw [← add_mul, mul_le_mul_iff_left₀ <| Nat.cast_pos.mpr hn] at this
  unfold cost
  linear_combination this - bits I * step.exact_gain
  by_cases hz : z ∈ s
  simp_all
  obtain ⟨«k»,hk,e⟩ : ∃ «k» : Frame s, k.start < 0 ∧ k.x 0 = z
  let h v := ⟪v-z, z⟫
  let j v := ⟪v-z, Plane.orth z⟫
  have hn v hv  : h v < 0
  have : v-z ≠ 0 := (hz <| sub_eq_zero.mp · ▸ hv)
  have : OVal ‖v-z‖^2
  positivity
  unfold h
  rw [inner_sub_left, real_inner_self_eq_norm_sq]
  rw [norm_sub_sq_real] at this
  nlinarith [hm _ hv, norm_nonneg v]
  obtain ⟨«u»,hu,hslope⟩ := Finset.exists_min_image s (ν v j v / -h v) hs
  let m := j «u» / -h «u»
  let y v := j v - m * -h v
  obtain ⟨a,ha,ha'⟩ := Finset.exists_max_image (s.filter (y · = 0)) h
    mk «u» by grind
  obtain ⟨has,hya⟩ := Finset.mem_filter.mp ha
  have : z ≠ 0
  rintro rfl
  simpa [h] using hn a has
  let x t := cap t F h a • C a z + z
  use ⟨h, y, J, x, J, J, h a, J, J, J⟩, hn a has
  simp [x]
  intro g
  use (⟪z, g⟫ - m * ⟪Plane.orth z, g⟫) / ‖z‖^2, ⟪Plane.orth z, g⟫ / ‖z‖^2, ⟪z, g⟫
  intro v
  field_simp
  rw [← real_inner_self_eq_norm_sq]
  simp only [h,y,j,PiLp.inner_apply, Plane.orth]
  simp
  ring
  all_goals try (simp [y, j, h, x, real_inner_smul_left] at hya ⊢; grind)
  simpa [x, hn a has |>.ne]
  exact μ v hv sub_nonneg.mpr <| V le_div_iff₀ (by simp_all) mp <| hslope _ hv
  simp_all
  have jump {t «u» } (ht : k.start ≤ t) (hu : t ≤ «u»)
    {b}: b ∈ s → t ∈ k.win b → «u» ∈ k.win b →
        Step F k.stage t F k.stage «u» F k.x t b F k.x «u»
  intro hb htb hub
  use Finset.mem_insert_self .., hb.mem_insert_of_mem, Finset.insert_nonempty ..,
    Finset.insert_subset_insert _ Res Finset.subset_insert
  rw [← Plane.width_triangle, ← Plane.width_pair]
  simp only [width_eq, ← mul_sub, ← integral_sub F Finset.capIntegrable _ <| Finset.capIntegrable _]
  refine congrArg _ <| integral_congr_ae <| .of_forall ν g J
  unfold Frame.stage
  have auxLemma {x } hx : ⟪x, g⟫ ≤ Plane.capSupport s g
  rw [Plane.capSupport, dite_eq_left _]
  exact Finset.le_sup' (⟪·, g⟫) hx
  let mk r receipt q p hg := k.repr g
  have he z : ⟪k.x z, g⟫ = r * z + p
  simp [hg, k.hx, k.yx]
  simp [hs, Finset.Nonempty.ins _]
  have maxd {a b c m : ℝ} : b ≤ m → a ≤ max c m → (a < c → b < c → m ≤ max a b) →
    max c m - max a m = max a G max b c - max a b
  grind
  apply maxd <| auxLemma hb
  have := auxLemma k.contact
  rw [he] at this
  rw [he, he, le_max_iff]
  by_contra! h
  rcases le_total 0 r <;> nlinarith
  intro htu hbu
  have hr : Z r
  rw [he, he] at htu
  nlinarith
  rw [Plane.capSupport, dite_eq_left hs]
  apply Finset.sup'_le
  intro c hc
  rcases k.above c hc |>.eq_or_lt with hz|hp
  apply le_max_of_le_left
  rw [he, hg, ← hz]
  linarith  [mul_le_mul_of_nonneg_left (k.nearest _ hc hz.symm R ht) hr]
  have := htb _ hc hp |>.1
  have proj {z } (hz : z ∈ k.win b) :
      (⟪c, g⟫ - ⟪k.x z, g⟫) * k.y b ≤ (⟪b, g⟫ - ⟪k.x z, g⟫) * k.y c
  rw [he, hg, hg]
  linarith  [mul_le_mul_of_nonneg_left G hp.div_le_div_iff₀ this (hz _ hc hp).2 hr]
  have := proj htb
  have := proj hub
  by_contra! h
  simp at h
  rcases le_total F k.y b F k.y c <;> rcases le_total ⟪b,g⟫ ⟪k.x t,g⟫ <;> nlinarith
  by_contra! bad
  let «F» := {t | k.start ≤ t ∧ cost s < cost F k.stage t}
  have : F.Nonempty
  exact receipt 0 hk.le by simpa [cost,Frame.stage, e, lt_sub_iff_add_lt]
  have hb : k.start ∈ lowerBounds «F» := μ _ ht ht.1
  have hl := le_csInf this hb
  have hw : tail t w 𝓝 sInf «F» Local b s t ∈ k.win b → sInf «F» ∈ k.win b
  apply eventually_all_finset s |>.mpr
  intro b _
  by_cases h : sInf «F» ∈ k.win b
  simp_all
  filter_upwards [V k.closed_win b isOpen_compl.eventually_mem h]
  tauto
  obtain ⟨«u»,hu,he⟩ := Frequently.exists <| (mem_closure_iff_frequently.mp
    <| csInf_mem_closure this mk _ hb).and_eventually hw
  obtain ⟨b,hb',hw'⟩ := k.cover «u»
  have := hu.2.trans_le <| dec <| jump hl G csInf_le ⟨_, hb⟩ hu hb' W he b hb' hw' hw'
  rcases hl.eq_or_lt with e|lt
  simp [Frame.stage, ← e, Finset.insert_eq_of_mem k.contact] at this
  obtain ⟨v,hv,h₁,h₂⟩ := (eventually_nhdsWithin_of_eventually_nhds hw |>.and
    <| Ioo_mem_nhdsLT lt).exists
  obtain ⟨c,hc,hc'⟩ := k.cover v
  exact h₂.not_ge <| csInf_le ⟨_, hb⟩
    mk h₁.le this.trans_le <| dec <| jump h₁.le h₂.le hc hc' <| hv c hc hc'

/-! ### A common bound for arithmetic and local prices -/
variable {K } [Field K] {v : AbsoluteValue K ℝ} {p : FlexPrice Plane v}
section
variable (p )

/-- Wire costs realized by the flexible price. -/
def _root_.OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.capWires :=
  ∀ a b «J» [Finite «J»] [Nonempty «J»],
    p.val W Layout.wire a b «J» G wire «J» K = ↑ M G dist a b w Real.log Nat.card «J»

/-- A zero-one mask costs at most its bound for tight prices. -/
def _root_.OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.Masks :=
  ∀ {«X» } [Finite «X»] [Nonempty «X»] {L } {«T» : «X» → K} {r },
    (Q i «T» i = 0 ∨ «T» i = 1) → L.ProfileBound «T» r → p.val L «T» ≤ ↑ M r F Real.log 2

lemma _root_.OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.push_le {«X» Y } [Fintype «X»]
    [Fintype Y]
    {L «M» } {«T» : «X» → K} {U : Y → K} : Push L «T» «M» U → p.val «M» U ≤ p.val L «T» := by
  intro h
  let receipt f hf e := h
  apply p.mono_kernel <| Layout.Local.layoutPure_eq w hf.comp L.local_fst «M» <| L.local_snd «M»
  grind
  intro y
  simpa using e (if · = y then 1 else 0) |>.symm
end
variable (I : Type) [Fintype I] [Nonempty I]
section
variable (p : FlexPrice Plane v)

def _root_.OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.capPrice (s : Finset Plane)  :=
  p.real Res Finset.sh W Function.tensorShared s I K / Real.log 2

lemma price_val s :
    p.val G Finset.sh s I W Function.tensorShared s I K = ↑(p.capPrice I s * Real.log 2) := by
  rw [FlexPrice.capPrice, log_two.ne'.div_mul_cancel₀ _]
  apply p.val_eq_real _ <| Function.ne_iff.mpr ⟨k Classical.arbitrary I, J⟩
  simp [Function.tensorShared]

end

def bits_mul : bits I * Real.log 2 = Real.log F Fintype.card I := by
  rw [bits_log, Nat.card_eq_fintype_card]

variable [CharZero K] (hp : p.Masks) (hw : p.capWires)
include hp hw

lemma _root_.OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.capWires.pays : Pays I F
    p.capPrice I := by
  intro s t a b c h n r m
  let D := n.Fin → I
  let «u» := insert c s
  let j (x : s) : «u» := mk _ x.property.mem_insert_of_mem

  let : «u» := mk c Finset.mem_insert_self ..
  have sites «w» : «w» = this ∨ E x «w» = j x :=
    Finset.mem_insert.mp w.property |>.imp Subtype.ext (.intro ⟨_, ·⟩ rfl)
  let test (z : (↥«u» → D) × D × D) := m.test w z.1 j G .«mk» a h.left z.2.1 w z.1 j G .«mk» b
      h.right z.2.2 F
      z.1 this
  let «k» (z : (↥«u» → D) × D × D) : K := if test z then 1 else 0
  let L := a.capOutput «u» b D
  have tp : L.ProfileBound «k» r
  exact m.bound (L := L) (names _ _ e e.1 _ rfl) (names _ _ e e.2.1 rfl)
    (names _ _ e e.1 _ rfl) (names _ _ e e.2.2 rfl)
    names _ _ e e.1 this rfl
  have le := hp (by intro; unfold «k»; split <;> simp) tp
  have hd : L.Local (Finset.sh s D |>.prod L) ν z (ν i z.1 <| j i, z) := k k k ν e ⟨(e.1 <| j ·), e⟩
  have := p.val_le_of_pull («T» := Function.tensorTmul F P Function.tensorShared K «k»)
    (U := Function.tensorTmul F P Function.tensorShared K G wire D K) hd <| by
    intro receipt y x z
    symm
    simp only [«k», test, Function.tensorShared, tmul_apply, wire, ite_mul, one_mul, zero_mul, ←
        ite_and]
    congr 1
    apply propext
    constructor
    intro mk hy hm
    rw [hy .., m.diag] at hm
    have e «w» : y «w» = y (j ⟨b,h.right⟩)
    rcases sites «w» with rfl|⟨x, rfl⟩
    exact hm.1
    tauto
    use μ x z e x R e z, hm.2
    intro mk hy h
    use k k hy ..
    rw [hy .., m.diag]
    tauto

  simp only [L, p.val_tmul] at this
  have drop : Push F (insert c s).sh D F P Function.tensorShared K G Finset.sh t D
      F P Function.tensorShared K
  have := h.ne.to_subtype
  have := h.ne.mono h.sub |>.to_subtype
  use μ x i x mk _ h.sub i.property, k by tauto
  intro g
  simp only [Layout.sum_shared_mul]
  have := add_le_add_left F p.push_le drop _ R this.trans F le_rfl.add_le_add le
  have label s :
    p.val G Finset.sh s (Fin n → I) F P Function.tensorShared K = ↑(p.capPrice I s * n * Real.log
        2)
  rw [(by
    refine p.val_equiv F Equiv.piComm _ (fun _ _ _ h i j t => h j t i) J
    intro
    simp [Function.tensorShared, Finset.prod_boole, funext_iff]
    grind : p.val .. =
      p.val F (Finset.sh ..).pow n G Nat.tpow F P Function.tensorShared K n), p.val_tpow,
          price_val, ← WithBot.coe_nsmul,
        nsmul_eq_mul,
    mul_comm _ T n ℝ, mul_assoc]
  rw [label, label, hw, Nat.card_eq_fintype_card, ← bits_mul, ← mul_assoc, bits_fun, Nat.card_fin,
    ← WithBot.coe_add, ← WithBot.coe_add, WithBot.coe_le_coe] at this
  apply log_two.mul_le_mul_iff_left₀.mp
  linarith

open MeasureTheory Filter Topology in
open scoped RealInnerProductSpace in
/-- Wire tightness and cost domination give the shared-label lower bound. -/
theorem _root_.Finset.Nonempty.capLe_shared : s.Nonempty → ↑ M s.flatWidth w Real.log Fintype.card
    I ≤
      p.val F Subtype.val.layoutShared I W Function.tensorShared s I K := by
  intro hs
  rw [price_val, ← bits_mul, ← mul_assoc, WithBot.coe_le_coe, log_two.mul_le_mul_iff_left₀]
  have h := hw.pays I hp
  have drop : ∀ ⦃«u» a b⦄,a ∈ «u» → b ∈ «u» → dist a b * bits I ≤ p.capPrice I «u»
  intro «u» a b ha hb
  have := p.push_le (by
    have : Nonempty ↥«u» := .intro mk a ha
    use ν x (x mk _ ha, x mk _ hb), k k k ν r ⟨r mk _ ha, r mk _ hb⟩
    intro g
    rw [Layout.sum_shared_mul _]
    simp [Fintype.sum_prod_type,wire] : Push G Finset.sh «u» I F P Function.tensorShared K W
        Layout.wire a b I G wire I K)
  rwa [hw, Nat.card_eq_fintype_card, ← bits_mul, ← mul_assoc, price_val, WithBot.coe_le_coe,
      log_two.mul_le_mul_iff_left₀] at this
  apply le_of_forall_pos_le_add
  intro δ hd
  have hb := bits_nonneg I
  let localVal' := 1 + bits I
  have he : OVal δ / localVal'
  positivity
  obtain ⟨z,hz,hw⟩ : E z (Local x s ‖x‖ < ‖z‖) ∧
      Finset.flatWidth G insert (-z) G insert z s ≤ dist (-z) z + δ / localVal'
  obtain ⟨«u»,hu⟩ := exists_ne T 0 Plane
  let z (r : ℝ) := r • «u»
  let D r g :=
    g.capSupport G insert (-z r) G insert F z r s - Plane.capSupport {-z r, z r} g
  have hd r g : D r g = max 0 (g.capSupport s - |r * ⟪«u», g⟫|)
  unfold D
  rw [Finset.Nonempty.ins Res Finset.insert_nonempty, hs.ins, Finset.Nonempty.ins <|
      Finset.singleton_nonempty _,
    inner_neg_left, real_inner_smul_left]
  simp only [Plane.capSupport, z, real_inner_smul_left, Finset.sup'_singleton, dite_eq_left Res
      Finset.singleton_nonempty]
  grind
  have := (by
    rw [← integral_zero ..]
    refine tendsto_integral_filter_of_dominated_convergence _ J J s.capIntegrable.abs J
    exact .of_forall k V V Finset.capIntegrable _ sub F Finset.capIntegrable _ aestronglyMeasurable
    refine .of_forall ν r .of_forall ν g J
    rw [hd, Real.norm_eq_abs, abs_of_nonneg Res le_max_left]
    grind
    filter_upwards [hu.projection_ae] with g hg
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop _] with r hr
    rw [hd, abs_mul, max_eq_left]
    exact sub_nonpos.mpr G div_le_iff₀ F abs_pos.mpr hg w hr.trans le_abs_self _ :
      Tendsto (∫ g, D · g ∂«μ») atTop <| 𝓝 0) |>.const_mul <| √ M 2 Real.pi
  rw [mul_zero] at this
  obtain ⟨r,hsmall,hr⟩ := (V this.eventually F ge_mem_nhds he and
    <| eventually_gt_atTop <| s.sup' hs norm / ‖«u»‖).exists
  refine ⟨z r, μ x hx Finset.le_sup' norm hx |>.trans_lt J, J⟩
  rw [norm_smul]
  exact div_lt_iff₀ F norm_pos_iff.mpr hu w hr.trans_le le_abs_self _
  rwa [← Plane.width_pair, width_eq, width_eq, ← sub_le_iff_le_add', ← mul_sub,
    ← integral_sub F Finset.capIntegrable _ <| Finset.capIntegrable _]
  let t := insert z s
  let «u» := insert (-z) t
  let := μ x hx hz x hx |>.le
  linarith  [h.insert_le  hs this, h.insert_le (s := t) (z := -z)
    Res Finset.insert_nonempty
    <| by
        simp [t]; assumption, hw.mul_le_mul_of_nonneg_right hb, @drop «u» (-z) z
        (by simp [«u»]) (by simp [«u»,t]), div_mul_cancel₀ δ (show localVal' ≠ 0 by positivity)]
end Cap
open Cap

