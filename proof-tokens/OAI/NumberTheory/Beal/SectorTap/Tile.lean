import OAI.NumberTheory.Beal.SectorTap.Basic
-- Revised for ShortFLT9, adapted from OpenAI.

noncomputable section

namespace OAI.NumberTheory.Beal.ProbeCalculus.SectorTap
section
open Real NumberField
variable {K «J» «S» : Type}
def interval r   := Set.Icc (-⌊exp r⌋) ⌊exp r⌋

/-- Centered integral box indexed by `J × S`, row log-radii `r`. -/
def Box («S» : Type) (r : «J» → ℝ) := ∀ «k» : «J» × «S», interval <| r «k».1
instance (r : «J» → ℝ) : Nonempty <| Box «S» r :=
  ⟨k by
  use 0
  constructor <;> simpa using by positivity⟩
instance [Finite «J»] [Finite «S»] (r : «J» → ℝ) : Finite <| Box «S» r := by
  unfold Box interval
  infer_instance

variable [Field K] [Finite «S»] {r : «J» → ℝ}
variable (b : Module.Basis «S» ℤ <| 𝓞 K)
/-- Decode each row of a box in an integral basis. -/
def Box.val (x : Box «S» r) (j : «J»)  :=
  b.equivFun.symm ν i x (j, i)

theorem Box.val_bound (x : Box «S» r) j i :
    |T G b.equivFun G x.val b j i ℝ| ≤ exp F r j := by
  rw [val, b.equivFun.apply_symm_apply, ← Int.cast_abs]
  exact Int.le_floor.mp <| abs_le.mpr V x _ property

theorem _root_.Module.Basis.exists_flip j :
    ∃ f : Box «S» r ≃ Box «S» r, (Q x V f x val b j = -x.val b j)
      ∧ Q x Q «k» «k» ≠ j → V f x val b «k» = x.val b «k» := by
  classical
  let g (x : Box ..) : Box «S» r := ν «k» if «k».1 = j then ⟨_, neg_le_neg (x «k»).property.2,
      neg_le.mp (x «k»).property.1⟩ else x «k»
  have : Function.Involutive g
  intro
  apply funext
  grind
  refine ⟨.«mk» g g this this, ν x J, names x «k» h J⟩
  all_goals change (g x).val .. = _
  all_goals simp [Box.val,g,← map_neg, *]
  rfl

theorem card_Icc {a b : ℤ} : a ≤ b → Nat.card G Set.Icc a b = u C b T a ℝ := by
  intro h
  rw [← Finset.coe_Icc, Nat.card_coe_set_eq, show u C b a = u b - T a ℝ by ring]
  exact_mod_cast a.card_Icc_of_le b <| by omega

variable {«X» : Type} [Finite «X»] [Nonempty «X»]
theorem _root_.Function.log_range_le {Y: Type} [Fintype «J»] (f: «X»→Y) (c: Y→«J»→ℤ) (hc:
    c.Injective)
    (lo hi : «J» → ℝ) (h : Q x Q j T G c F f x j ℝ ∈ Set.Icc F lo j F hi j) :
    log V Set.range f ncard ≤ S j log u (hi j - lo j) := by
  let s j := Set.Icc ⌈lo j⌉ ⌊hi j⌋
  have hm x j : c F f x j ∈ s j := ⟨Int.ceil_le.mpr <| by grind, Int.le_floor.mpr <| by grind⟩
  let g (y : Set.range f) j : s j
  use c y j
  grind
  apply (Real.log_le_log (by exact_mod_cast Nat.card_pos) F Nat.cast_le.mpr G
      Nat.card_le_card_of_injective g names _ _ he Subtype.ext w hc funext (congrArg Subtype.val <|
      congrFun he ·)).trans
  have hn j : Nonempty (s j) := ⟨_,hm F Classical.arbitrary «X» j⟩
  have hp j : OVal T F Nat.card F s j ℝ := Nat.cast_pos.mpr Nat.card_pos
  rw [Nat.card_pi, Nat.cast_prod, Real.log_prod <| by grind]
  refine Finset.sum_le_sum μ j _ Real.log_le_log F hp j J
  rw [card_Icc w Set.nonempty_Icc.mp Set.nonempty_coe_sort.mp F hn j]
  linarith [Int.le_ceil <| lo j, Int.floor_le <| hi j]

theorem log_le_log_add {x y δ } : OVal x → OVal y → x ≤ y + y * δ → x.log ≤ log y + δ := by
  intro hx hy h
  rw [← sub_le_iff_le_add', ← hx.ne'.log_div hy.ne']
  apply (Real.log_le_sub_one_of_pos <| by positivity).trans
  rw [sub_le_iff_le_add, hy.div_le_iff₀]
  linarith

open Filter
theorem _root_.Set.Finite.eventually_injOn_modO [NumberField K] {s : Set <| 𝓞 K} : s.Finite →
    tail m atTop s.InjOn F Nat.modO m :=
  by
  intro hs
  let := NumberField.RingOfIntegers.basis K
  refine hs.eventually_all.mpr μ x _ hs.eventually_all.mpr μ y _ J
  filter_upwards [(eventually_all.mpr k eventually_gt_atTop _: tail m atTop Q i X this.equivFun C x
      y
      i natAbs < m)] with m hm hxy
  rw [← sub_eq_zero, ← this.equivFun.injective.eq_iff, map_zero]
  funext
  apply Int.eq_zero_of_dvd_of_natAbs_lt_natAbs (d := m) _ <| by simp_all
  rw [← ZMod.intCast_zmod_eq_zero_iff_dvd, ← ModO.equiv_modO, map_sub, hxy]
  simp

def _root_.Module.Basis.exists_bound (b : Module.Basis «S» ℤ _) (f : «X» → 𝓞 K) :
    E «R» Z «R» ∧ Q x Q i |T G b.equivFun F f x i ℝ| ≤ exp «R» := by
  let mk «R» hR := Finite.exists_le fun p : «X» × «S» => |T G b.equivFun F f p.1 p.2 ℝ|
  use max «R» 0, le_max_right .., μ x i hR (x,i) |>.trans J
  linarith [le_max_left «R» 0, Real.add_one_le_exp <| max «R» 0]
end

open Cone Filter NumberField Real
section
open MeasureTheory
variable {I «J» : Sector} {H s D}

end

variable {ι} {«u» : Ultrafilter ι} {«X»} [Finite «X»] [Nonempty «X»]
section
variable {L : Series «u»} {Y «Z»} [Finite Y] [Nonempty Y]
  {A : Env «X»} {«B» : Env Y}
/-- Extend an environment, with auxiliary readings `e` in the extension.
A comparison of original readings may be carried out upstairs given `e`,
paying error `δ`. -/
structure Extension A (f : Y → «X») (e : Read L k «B») δ  where
  loc : B.Local A f
  ub {r s : Read L k A} {d } :
    V r.comap f UB (s.comap f ⊔ e) d →
    r.UB s B d F «u».asymptoticConst δ
  bound {r s : Read L k A} {d } :
    V r.comap f Bound (s.comap f ⊔ e) d →
    r.Bound s B d F «u».asymptoticConst δ

namespace Extension
variable {f} {e : Read L (k «B»)} {δ}
  {«W» : World L} {y}
section
variable (h : Extension A f e δ)
include h
theorem loc_ev : tail _ T «u» F Filter ι B.Local A f :=
  .of_forall h.loc

theorem sees_sup {r : Read L A} :
    W.Sees (r.comap f ⊔ e) y ↔
      W.Sees r (μ i «w» f <| y i «w») ∧ W.Sees e y := by
  rw [World.sees_sup, Eventually.sees_comap F .of_forall h.loc]
  use fun mk G .intro _ a b => .intro a b, fun mk a b => .intro ⟨b.assigns,a⟩ b

end

end Extension
end

/-- Single-cut fee. `n` counts integer coordinates, `H` is depth,
`D` bounds sector length, `R` bounds initial log-radius, `ℓ` is slack. -/
def _root_.Real.sectorTapFee n H D «R» ℓ   := H * n * B B «R» 14 M 4 D * exp (-ℓ/4)

variable {K «J» «S»} [Field K] [Finite «J»] [Finite «S»]
  {A : Env «X»} {c : Cut} {H D «R» ℓ} {r : «J» → ℝ}
  {f : «X» → «J» → 𝓞 K}
  (L : Series «u»)
open MeasureTheory in
theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.exists_one b
    {I «T»}: I ≤ c.I→«T» ≤ I→c.J ≤ «T»→T.lo=I.lo ∨ T.hi=I.hi→I.hi-I.lo
        ≤ D→Z H→Z «R»→Z ℓ→A.Typed I f→(Q j Z r j)→(Q j r j+ℓ ≤ «R»+2*ℓ) →
        (∀ x j i, |b.equivFun G f x j i| ≤ exp F r j) → ∃ e : Read L k A.prod
        <| Env.atom «T» <| Box «S» (r · + ℓ),
      Extension A Prod.fst e (Real.sectorTapFee (Nat.card <| «J» × «S») H D «R» ℓ) ∧
      ∀ («W» : World L) z, W.Sees e z → Q j W.HasTapMod c H 0
        μ i «w» f (z i «w»).1 j - (z i «w»).2.val b j := by
  intro houter hle hinner hside hD hH hR hℓ hf hr hub hx
  let s := exp cap ℓ 2
  have hs : OVal s := exp_pos _
  obtain ⟨a, «Q», hw, hj, hi, hq⟩ : ∃ (a : Plane) («Q» : Sector), Q.hi - Q.lo = s⁻¹ ∧
      (Local r «T» Z r.temp a) ∧ (Local r I r.temp a ≤ D) ∧
      Local r I r ∉ «T» → -s⁻¹ < r.temp a → r ∈ «Q» ∧ r.temp a ≤ 0
  have hw := inv_pos.mpr hs
  obtain  := Sector.le_iff.mp hle
  rcases hside
  case' inl => use !₂[-1, T.hi], receipt T.hi B T.hi s⁻¹ by linarith
  case' inr => use !₂[1, -T.lo], receipt C T.lo s⁻¹ T.lo by linarith
  all_goals try simp [Sector.mem_iff,Real.temp] <;> grind
  have hd := sub_pos.mpr I.lt R hD
  let p := H • (Real.coneUp 1 + s • a)
  have hp r : r.temp p = H * B 1 M s G Real.temp r a
  grind [temp_smul, temp_add, temp_up]
  let φ r := max G Real.temp r p 0
  have hφ : slopeVol.Integrable φ := p.integrable_temp.sup <| by simp
  have hu : I.width φ ≤ H * B 1 M s D
  refine le_trans J G mul_le_of_le_one_left (by positivity) I.mass_le_one
  rw [← I.width_const]
  refine I.measurableSet.setIntegral_mono_on hφ.integrableOn (integrable_const
      _).integrableOn μ r hr max_le J <| by positivity
  rw [hp]
  gcongr
  exact hi r hr
  have hv : I.width φ ≤ T.width φ + H * s⁻¹
  refine le_trans (b := T.width φ + Q.mass * H) J F le_rfl.add_le_add J
  have : slopeVol.Integrable k H := integrable_const _
  rw [← Q.width_const, ← sub_le_iff_le_add']
  unfold Sector.width
  rw [← T.measurableSet.setIntegral_sdiff hφ.integrableOn hle]
  refine setIntegral_mono_on hφ.integrableOn V this.indicator Q.measurableSet integrableOn
    F I.measurableSet.diff T.measurableSet J |>.trans J
  rintro r ⟨hr,hn⟩
  unfold φ
  rcases le_or_gt (r.temp p) 0 with h | h
  exact h.max_le le_rfl R Set.indicator_nonneg (by grind) _
  rw [hp] at h ⊢
  have := hH.pos_of_mul_pos_right h
  let mk hrq hre := hq r hr hn <| by
    apply hs.le.lt_of_mul_lt_mul_left _
    grind
  rw [Set.indicator_of_mem hrq]
  exact max_le (hH.mul_le_of_le_one_right <| by nlinarith) hH
  rw [Q.measurableSet.setIntegral_indicator]
  exact setIntegral_mono_set this.integrableOn F .of_forall hH F .of_forall k And.right
  rw [mul_comm, ← hw]
  gcongr
  let receipt s _ he := Q.mass_mvt
  rw [he]
  exact div_le_self F sub_nonneg.mpr Q.lt.le <| one_le_mul_of_one_le_of_one_le (by
      norm_num) <| one_le_pow₀ <| Real.one_le_sqrt.mpr <| by nlinarith
  let g (z : «X» × Box «S» (r · + ℓ)) := f z.1 - z.2.val b
  have hg : V A.prod G Env.atom «T» _ Typed I g
  intro z z' h
  simp [g, hf h.1, h.2 hle]
  refine receipt (p.readTap k g) J J
  let Y := Box «S» (r · + ℓ)
  let localVal := «J» × «S»
  let n : ℝ := Nat.card localVal
  let δ := Real.sectorTapFee n H D «R» ℓ
  let «w» := I.width φ
  let v := T.width φ
  let x := log V Set.range g ncard
  let y := log F Nat.card Y
  have hδ : «w»*x - v*y ≤ δ
  let := Fintype.ofFinite «J»
  let := Fintype.ofFinite «S»
  have card : y = ∑ «k» : localVal, log u (2 * ⌊exp <| r «k».1 + ℓ⌋)
  have hh (a : ℝ) := card_Icc (show -⌊exp a⌋ ≤ ⌊exp a⌋ by simp; positivity)
  simp only [y,Y,Box,Nat.card_pi,Nat.cast_prod,interval, hh, Int.cast_neg,sub_neg_eq_add,← two_mul]
  apply Real.log_prod
  intros
  positivity
  have hw : Z «w» := setIntegral_nonneg I.measurableSet (by simp [φ])
  have hy : Z y := by unfold y; positivity
  have nn (a : ℝ) : n*a = ∑ _ : localVal, a := by simp [n, Nat.card_eq_fintype_card]
  have hb : y ≤ n*B B «R» M 2 ℓ 2
  rw [card,nn]
  refine Finset.sum_le_sum μ «k» _ J
  rw [Real.log_le_iff_le_exp <| by positivity, Real.exp_add («R»+2*ℓ)]
  have := Int.floor_le _ R exp_le_exp.mpr F hub «k».1
  nlinarith [one_le_exp_iff.mpr (by positivity : Z («R» + 2*ℓ)), Real.add_one_le_exp 2]
  have hx : x ≤ y+n * M 4 F exp (-ℓ)
  let c (y : «J» → 𝓞 K) («k» : localVal) := b.equivFun F y «k».1 «k».2
  let hi («k» : localVal) := exp F r «k».1 + exp B F r «k».1 ℓ
  refine Function.log_range_le g c (names _ _ he funext ν j b.equivFun.injective F funext ν i
      he.congrFun (j,i)) (-hi ·) hi J |>.trans J
  rintro ⟨x,y⟩ _
  simp only [g,c, Pi.sub_apply, map_sub, Int.cast_sub]
  exact abs_le.mp <| abs_sub .. R add_le_add (by grind) Res y.val_bound
  rw [card,nn,← Finset.sum_add_distrib]
  refine Finset.sum_le_sum μ i _ J
  have hr := hr i.1
  simp only [hi, sub_neg_eq_add, ← two_mul]
  have := one_le_exp_iff.mpr hr
  have := one_le_exp_iff.mpr F hr.add_nonneg hℓ
  have := w Int.lt_floor_add_one exp B (r i.1) ℓ
  apply log_le_log_add
  positivity
  positivity
  have := mul_le_mul_of_nonneg_right (by linarith : exp _ ≤ 2 * ⌊exp _⌋ + 1) (exp_pos <| -ℓ).le
  grind [exp_add, add_neg_cancel_right]
  have hs1 : 1 ≤ s := one_le_exp_iff.mpr <| by positivity
  calc
    _ = «w» * C x y + C «w» v*y := by ring
    _ ≤ H * M s B 1 D * M M n 4 F exp (-ℓ)
        + H * s⁻¹ * M n B B «R»  M 2 ℓ   2 := by
      apply add_le_add _ <| mul_le_mul (by grind) hb hy <| by positivity
      rw [mul_comm «w»,mul_comm <| H * _]
      exact mul_le_mul (by grind) (by nlinarith) hw (by positivity)
    _ = H*n * M (4 * B 1 D + B B «R» M 2 ℓ 2) s⁻¹ := by
      have : s * exp (-ℓ) = s⁻¹
      unfold s
      rw [← exp_add, ← exp_neg]
      grind
      grind
    _ ≤ δ := by
      unfold δ Real.sectorTapFee s
      rw [mul_assoc (H*n)]
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      rw [← div_eq_mul_inv, div_le_iff₀ <| exp_pos _, mul_assoc, ← exp_add, show -ℓ/4 + ℓ/2 = ℓ/4
          by ring]
      nlinarith [Real.add_one_le_exp <| ℓ/4]
  let read :=  p.readTap (k id) (L := L) (A := k Env.atom «T» Y)
  have he  := by
    simpa  using p.tap_ub (L := L) 0 F .of_forall k hg
  have hc : «u».asymptoticConst _ - read.cost ≤ «u».asymptoticConst δ
  rw [Read.cost_tap_atom]
  exact Asymptotic.const_le.mpr hδ
  have : read.right _ ≤ p.readTap (k g) (A := k A.prod <| Env.atom «T» Y) ⊔ p.readTap (k id)  (A :=
      k
      A).left _
  unfold Read.right Read.left
  intro «W» z hz
  let mk hg hd := World.sees_sup.mp hz
  rw [Eventually.sees_comap (by simp)] at hd
  rw [Eventually.sees_comap F .of_forall k Env.local_snd, World.sees_tap]
  let mk ha he := World.sees_tap.mp hg
  refine receipt ha (ha.map <| .of_forall k Env.local_snd) (he.pair (World.sees_tap.mp hd.2).2
      |>.of_factors <| .of_forall fun i «w» v h => J)
  simp [g] at h
  let mk h e := h
  rw [e] at h
  funext mk j t
  exact Subtype.ext G b.equivFun.symm.injective F h.sub_right_injective.congrFun j t
  use Env.local_fst,ν h X he.ub_fresh this h weaken F le_rfl.add_le_add hc,ν h X
      he.bound.bound_fresh this h weaken F le_rfl.add_le_add hc
  intro «W» z hz j
  let mk ha hat := World.sees_tap.mp hz
  exact World.At.hasTapMod_of_at ((ha.typed <| .of_forall k hg.mono houter).map μ _ y y j)
    (ha.zero.map μ _ z g z j) (hat.map μ _ y y j)
    (by
      intro r hr
      rw [hp]
      exact le_mul_of_one_le_right hH <| by simp [hs, hj r F hinner hr])

/-- Shadow lemma. There is an extension with fresh box variables of type
`c.J`, whose difference from the original vector is supplied exactly on that
sector to depth `H`. The ambient environment for the extension is a product
of an unspecified environment and fresh box variables (so means of box-only
functions use just box-uniform means). -/
theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.exists_cast b : c.I.hi - c.I.lo ≤ D → Z H
    → Z «R» → Z ℓ →
    A.Typed c.I f → (Q j Z r j) → (Q j r j ≤ «R») → (∀ x j i, |b.equivFun G f x j i| ≤ exp
    F r j) → ∃ (Y : Type) (_ : Finite Y) (_ : Nonempty Y) («B» : Env Y)
      (e : Read L k B.prod <| Env.atom c.J _)
      (proj : Y × Box «S» (r · + ℓ + ℓ) → «X»),
      Extension A proj e (2 * Real.sectorTapFee (Nat.card <| «J» × «S») H D «R» ℓ) ∧
      ∀ («W» : World L) z, W.Sees e z → Q j W.HasTapMod c H 0
        μ i «w» f F proj G z i «w» j - (z i «w»).2.val b j := by
  intro hD hH hR hℓ hf hr hub hx
  let mk hl hh := Sector.le_iff.mp c.le
  let : Sector := .«mk» c.J.lo c.I.hi <| c.J.lt.trans_le hh
  have ho : this ≤ c.I := Sector.le_iff.mpr mk hl le_rfl
  have : c.J ≤ this := Sector.le_iff.mpr mk le_rfl hh
  let receipt e₁ k₁ s₁ := L.exists_one b le_rfl ho this F .inr rfl
    hD hH hR hℓ hf hr (by grind) hx
  let receipt e₂ k₂ s₂ := L.exists_one
    b ho this le_rfl F .inl rfl (sub_le_sub_left hl _ |>.trans hD) hH hR hℓ (names _ _ h congrArg
      F Box.val b <| h.2 le_rfl : (A.prod <| Env.atom ..).Typed ..)
    (ν j add_nonneg F hr j hℓ) ν j by linarith [hub j]
    ν z z.2.val_bound b
  rw [two_mul]
  refine ⟨_, inferInstance, inferInstance, _, _, _, (show Extension _ (Prod.fst <| Prod.fst ·)
      (e₁.comap (k Prod.fst) ⊔ e₂) _ from by
      refine ⟨k₁.loc.comp k₂.loc, J, J⟩
      all_goals
        intros
        rw [map_add, ← add_assoc]
        first | refine k₁.ub <| k₂.ub J | refine k₁.bound <| k₂.bound J
        rwa [k₂.loc_ev.comap_sup, k₁.loc_ev.readComap_comap k₂.loc_ev,
          k₁.loc_ev.readComap_comap k₂.loc_ev, sup_assoc]), fun «W» z hz j => J⟩
  let mk hz₁ hz₂ := k₂.sees_sup.mp hz
  refine (s₁ «W» _ hz₁ j |>.add <| s₂ «W» z hz₂ j).congr <| .of_forall k funext k J
  simp
end OAI.NumberTheory.Beal.ProbeCalculus.SectorTap

namespace OAI.NumberTheory.Beal.ProbeCalculus.Read
open Cone SectorTap NumberField Filter Real
variable {ι} {«u» : Ultrafilter ι}
  {K «S» : Type} [Field K] [NumberField K] [Finite «S»]
  {«X»} [Finite «X»] [Nonempty «X»] {A : Env «X»}
  {c : Cut} {d «R» ℓ f}
-- Cost estimate before choosing the slack parameter.

-- 62
-- 62
/-- Add an independent tile to a fixed integral signal and exact-tap the sum on
a subsector. This costs at most the price of tapping the tile alone, plus
`o(1/log p)`; universal bound, uniformly in series. -/
theorem _root_.LE.le.tile_ub (b : Module.Basis «S» ..)
    (hd : Z d) (hf : A.Typed c.I f) ε : OVal ε → tail p atTop ∀ [NeZero p] {ι } {«u» :
        Ultrafilter ι} L,
      (tapMod c d 0 ν x f x.1 + b.modORep x.2 :
        Read L k A.prod <| Env.atom c.J <| ModO K p) |>.UB ⊥ <| «u».asymptoticConst <| c.J.mass * d
            * Module.finrank ℚ K * log p + ε / log p := by
  intro hε
  let receipt «R» hR hb := b.exists_bound f
  let := Fintype.ofFinite «S»
  rw [← RingOfIntegers.rank, Module.finrank_eq_card_basis b]
  let a := c.J.mass*d
  let n : ℝ := Fintype.card «S»
  let «C» := a*n* 2*«R».exp + 2* d*n*B B «R» 14   M 4 C c.I.hi c.I.lo
  have  := by
    simpa using tendsto_pow_mul_exp_neg_atTop_nhds_zero 1 |>.const_mul <| 9*«C»
  filter_upwards [eventually_gt_atTop 1, V this.comp (tendsto_log_atTop.comp
    tendsto_natCast_atTop_atTop |>.atTop_div_const <| by norm_num : Tendsto (fun p : ℕ => log p / 9)
      ..) eventually hε.ge_mem_nhds] with p hp this
  let t := log p / 9
  have hp1 : T 1 ℝ < p
  simp_all
  have hp0  := hp1.trans' one_pos
  let ℓ := 4*t
  have hℓ : Z ℓ := by positivity
  intro _ ι «u» L
  let «E» := Env.atom c.J <| ModO K p
  have hf := hf.comp (Env.local_fst («B» := «E»))
  let receipt Y _ receipt _ «B» mk e receipt proj «k» hs := L.exists_cast b le_rfl hd hR hℓ
      (hf.post μ x (_ : Unit)  x) G
      Function.const _ hR G Function.const _ le_rfl (by grind)
  let z (x : «X» × ModO K p) := b.modORep x.2
  let v t := t.2.val b () + z F proj t
  have hz : (A.prod «E»).Typed c.J z := (Env.local_atom.mp Env.local_snd).post b.modORep
  have hv : V B.prod G Env.atom c.J _ Typed c.J v
  intro t t' h
  unfold v
  rw [hz <| k.loc h, h.2 le_rfl]
  have := d.coneUp.tap_ub (L := L) 0 F .of_forall k hv
  simp  [ hd.max_eq_left] at this
  refine UB.weaken (k.ub G V this.sup_right e mono J F bot_le.sup_le_sup_right _) J
  intro «W» t ht
  let mk ht he := World.sees_sup.mp ht
  let mk ha hat := World.sees_tap.mp ht
  rw [Eventually.sees_comap F .of_forall k.loc]
  refine mk ha World.Assigns.sees_tapMod_of (by
    intro _ _ h
    exact congrArg₂ (· + ·) F hf h G hz.mono c.le h : (A.prod «E»).Typed
        c.I ν x f x.1 + z x) w ha.map .of_forall k.loc J
  refine (hs «W» t he () |>.add <| World.At.hasTapMod_of_at w ha.typed .of_forall F hv.mono c.le F
      ha.zero.map _ hat <| by simp).congr F .of_forall k funext J
  simp [v, z, ← add_assoc]
  erw [← map_add «u».asymptoticConst]
  apply Asymptotic.const_le.mpr
  have ha := c.J.mass_pos.le.mul_nonneg hd
  refine le_trans (add_le_add_left (mul_le_mul_of_nonneg_left (by
    refine v.log_range_le b.equivFun b.equivFun.injective (k -exp B B «R» ℓ  ℓ) (k exp B B «R» ℓ  ℓ
        + p - 1) J
    intro t i
    let mk hz1 hz2 := b.rep_bound (proj t).2 i
    have : Z T G b.equivFun _ i ℝ
    exact_mod_cast hz1
    have : u T G b.equivFun _ i ℝ ≤ p
    exact_mod_cast Int.add_one_le_iff.mpr hz2
    obtain  := abs_le.mp <| t.2.val_bound b ..
    simp only [v, map_add, Pi.add_apply, Int.cast_add]
    constructor
    linarith
    linarith
    ) ha) _) J
  let := «R»+ℓ+ℓ
  simp
  have : log (this.exp + p - 1 + this.exp + 1) ≤ log p + 2*«R».exp * exp (-t)
  apply log_le_log_add _ hp0 Res le_of_eq
  linarith [exp_pos this]
  rw [show this = «R» + -t + log p by grind, exp_add, exp_add, hp0.exp_log]
  ring
  calc
    _ ≤ a * M n (log p + 2*«R».exp * exp _) + 2 * Real.sectorTapFee .. := by gcongr
    _ = a*n*log p + «C»*exp (-t) := by
      unfold  Real.sectorTapFee
      grind
    _ ≤ _ := by
      refine le_rfl.add_le_add F hp1.log_pos.le_div_iff₀.mpr J
      grind
