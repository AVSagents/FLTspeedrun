import OAI.NumberTheory.Beal.Jets.StageRings
import OAI.NumberTheory.Beal.Jets.WittGerm
import OAI.NumberTheory.Beal.Jets.WittScale
-- From OAI/NumberTheory/Beal/Jets/Place.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/Jets/Main.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Jets.Build
open OAI.NumberTheory.Transcendence.Arith Filter OAI.NumberTheory.ABC.Witt
section

variable {«K»} [Field «K»] [NumberField «K»]
  {v : FinPlace «K»} {κ}
  («Z» : ScaledModel v κ) (b : Budget v.resPrime) {«P» : Prism v.resPrime «K»}
local notation "p" => v.resPrime.val
local notation "ΣK" "u" => Z.U.toFilter
local notation "K" => GermRing ΣK u
local notation "L" => Filter.germRingMk ΣK u

/-- Properties of the placement needed in building the frame. -/
structure Placed («C» : Coeff Z.U P.R F «Z».buildX b)  where
  compatibility x :
    tail j Z.U C.rep F P.of x j = «Z».buildLit b j G Nat.modO _ x
  teich {x} : P.isTeich x → x ≠ 0 → E z ‖z‖ ≤ 1 ∧ z ≠ 0 ∧
      (Q i P.w i x = p^ M 2 b.n * -Real.log ‖z‖) ∧
      tail j Z.U C.rep x j = Over.l F W.teich G Nat.redMk p W Z.sec b.n z j
  eta s τ :
    tail j Z.U «Z».buildListen b s τ j G C.rep F P.eta (s, v.jetsEmb τ) j = 0

def _root_.OAI.NumberTheory.Beal.ScaledModel.sectionRed {«k» } (hk : «k» ∣ p^b.n) : v.resPrime.OC
    →+* K (Red «k» <| Z.R ·) where
  toFun x := L («k».redMk <| Z.sec b.n x ·)
  map_one' := by simp [ScaledModel.sec]; rfl
  map_zero' := by simp; rfl
  map_add' x y := by
    rw [← map_add, GermRing.eq]
    refine eventually_tensor.mpr F Eventually.of_forall ν i J
    have h := Z.exists_spec i b.n |>.choose_spec
    filter_upwards [Z.dvd_error b.n i w (h.alg _).sub (h.alg _).add F h.alg _ P h.add,
      Z.lab i |>.eventually_mem_S <| Z.cp_mem_O i b.n x.property, Z.lab i |>.eventually_mem_S <|
          Z.cp_mem_O i b.n
        y.property,
      V Z.lab i eventually_mem_S W Z.cp_mem_O i b.n (x+y).property] with j hd h1 h2 h3
    erw [LocalModel.red_sub _ h3 <| add_mem h1 h2, LocalModel.red_add _ h1 h2] at hd
    rw [Pi.add_apply, ← map_add, ← sub_eq_zero, ← map_sub, Red.mk_eq_zero]
    apply Nat.cast_dvd_cast hk |>.trans
    rwa [Nat.cast_pow]
  map_mul' x y := by
    rw [← map_mul, GermRing.eq]
    refine eventually_tensor.mpr F Eventually.of_forall ν i J
    have h := Z.exists_spec i b.n |>.choose_spec
    filter_upwards [Z.dvd_error b.n i w (h.alg _).sub (h.alg _).mul F h.alg _ <|
        h.mul x.property y.property,
      Z.lab i |>.eventually_mem_S <| Z.cp_mem_O i b.n x.property, Z.lab i |>.eventually_mem_S <|
          Z.cp_mem_O i b.n
        y.property,
      V Z.lab i eventually_mem_S W Z.cp_mem_O i b.n (x*y).property] with j hd h1 h2 h3
    erw [LocalModel.red_sub _ h3 F h1.mul_mem h2, LocalModel.red_mul _ h1 h2] at hd
    rw [Pi.mul_apply, ← map_mul, ← sub_eq_zero, ← map_sub, Red.mk_eq_zero]
    apply Nat.cast_dvd_cast hk |>.trans
    rwa [Nat.cast_pow]

structure PlacedGerm (φ : P.R →+* K F «Z».buildX b)  where
  of x : φ F P.of x = L k Over.r x
  teich {x} : P.isTeich x → ∃ z : v.resPrime.OC, φ x = L (ν j Over.l <| W.teich
      <| Nat.redMk p <| Z.sec b.n z j) ∧
      Q σ P.ev (0, σ) x = z ^ p ^ M 2 b.n

def _root_.OAI.NumberTheory.Beal.ScaledModel.evalHom (i : v.resPrime.jetsSlot «K») : P.R →+* K F
    «Z».buildQ b :=
  X «Z».sectionRed b dvd_rfl comp G V P.ev i codRestrict _ F P.norm_ev_le_one i

lemma evalHom_def i x :
    «Z».evalHom b i x = L (Nat.redMk _ <| Z.sec b.n G P.ev i x ·) :=
 rfl

theorem _root_.OAI.NumberTheory.Beal.ScaledModel.buildPlace : P.Lifts → E «C» Placed («P» := «P»)
    «Z» b «C» := by
  intro h
  obtain ⟨φ,hφ⟩ : E φ PlacedGerm  «Z» b φ
  let : WittVector .. →+* K F «Z».buildX b :=
    (GermRing.map k Over.l).comp GermRing.witt
  obtain ⟨φ,ho,ht⟩ := h.lift _ F GermRing.cast_zero (by simp) G «Z».sectionRed b G dvd_pow_self _
      (by have:= b.big; omega) (L |>.comp F RingHom.pi k Over.r) this
  use φ, ho, fun {x} hx => J
  obtain ⟨z,hz,he⟩ := ht x hx
  refine receipt z J he
  simp [hz, ScaledModel.sectionRed, this, ← WittVector.map_teichmuller, GermRing.witt,
      RingHom.liftOfSurjective_comp_apply]
  exact congrArg _ <| funext ν i congrArg Over.l <| W.map_teich ..
  choose this hf using (Filter.germRingSurj _ <| φ ·)
  refine .intro ⟨this,
      GermRing.eq (y := 1) <| by simp_all,
      μ x y by
    apply GermRing.eq (y := this x + this y).mp
    simp_all,
      μ x y by
    apply GermRing.eq (y := this x * this y).mp
    simp_all⟩ receipt J J J
  intro x
  simpa [lit_modO] using GermRing.eq.mp w V hf _ trans hφ.of x
  intro x hx hne
  let receipt z hz he := hφ.teich hx
  refine ⟨z, z.property, J, J, GermRing.eq.mp <| hf _ R hz⟩
  intro h0
  apply P.teich_ne hx hne (0, v.jetsEmb 1)
  rw [he, h0, zero_pow F v.resPrime.prop.ne_zero.pow_ne_zero _]
  intro i
  rw [P.teich_w hx i (0, i.2), Prism.w, he]
  simp
  intro s τ
  have := DFunLike.congr_fun (by
    apply h.hom_ext
    use b.n
    exact_mod_cast GermRing.cast_zero k Red.cast_self
    intro
    rw [RingHom.comp_apply, hφ.of, GermRing.map_mk, evalHom_def, P.ev_of, GermRing.eq]
    apply Eventually.of_forall
    intro
    have h j x : Z.glob j x = Z.sec b.n F v.embedding x j := by simp [ScaledModel.sec]
    simp only [listen_r, ScaledModel.buildBranch, RingHom.comp_apply, h]
    rfl
    intro x hx
    let receipt z hz he := hφ.teich hx
    rw [RingHom.comp_apply, hz, GermRing.map_mk, evalHom_def, (by
      rw [pow_add, pow_mul, ← he _]
      simpa   using P.teich_consistent hx 0 s F v.jetsEmb τ _ : P.ev _ x = z ^ p ^ B M 2 b.n  s),
        GermRing.eq]
    have := map_pow G «Z».sectionRed b dvd_rfl z <| p^ B M 2 b.n  s
    simp [ScaledModel.sectionRed, ← map_pow,
        GermRing.eq] at this
    filter_upwards [this]
    simp_all [ ScaledModel.buildLate, W.late_teich] : (GermRing.map <| ScaledModel.buildListen «Z»
        b s τ).comp φ
        = ScaledModel.evalHom «Z» b (s, FinPlace.jetsEmb v τ)) F P.eta (s, v.jetsEmb τ)
  rw [RingHom.comp_apply, ← hf, GermRing.map_mk, evalHom_def, GermRing.eq] at this
  simpa
end
section
open Cone ProbeCalculus

variable {ι «u»} {«L» : Series «u»} {I p} {b : Budget p}
  { «X» Y : ι → Type}
  [Finite.Each «X»] [AddCommGroup.Each «X»]
  [Finite.Each Y] [AddCommGroup.Each Y]

structure Tracks («P» : Strip b → BProbe «L» I «X»)  where
  ceil {t g} : g.Ceil t → V «P» g Ceil t
  sup {f g h} : (Q r OVal r → h r = max F f r F g r) → «P» h = «P» f ⊔ «P» g
  cool {f g t} : Z t → (Q r OVal r → g r = max 0 C F f r t) → V «P» f cool t = «P» g
  curved : Curved «P»
variable {«P» : Strip b → BProbe «L» I Y}

lemma Tracks.pull (hp : Tracks «P») (f : Q i «X» i →+ Y i) : Tracks ν g «P» g |>.pull f where
  ceil hc := hp.ceil hc |>.pull hc.nonneg f
  sup hs := by rw [hp.sup hs, BProbe.pull_sup]
  cool ht hc := by rw [BProbe.cool_pull, hp.cool ht hc]
  curved := Curved.pull hp.curved f

lemma tracks_of_pull {f : Q i «X» i →+ Y i} (hf : Q i Function.Surjective <| f i)
    (hp : Tracks ν g «P» g |>.pull f) : Tracks «P» where
  ceil  hc := Probe.le_iff.mpr names «W» _ hy by
    simpa  [Function.surjInv_eq] using (BProbe.has_pull.mp w V hy.tap_map (Function.surjInv <| hf
        ·) mono hp.ceil hc).2
  sup hs := BProbe.pull_inj f hf <| by
    rw [BProbe.pull_sup]
    exact hp.sup hs
  cool ht hc := BProbe.pull_inj f hf <| by
    rw [← BProbe.cool_pull]
    exact hp.cool ht hc
  curved := by
    intro t g h «k» hc A _ _ x
    let z := μ i a Function.surjInv F hf i <| x i a
    have : Read.Interp t F V V «P» g pull f read z F V V «P» h pull f read z F V V «P» «k» pull f
        read z := hp.curved hc z
    simpa  [BProbe.read_pull, z, Function.surjInv_eq] using! this

lemma tracks_finset_sup {D } (s : Finset D) {«F» : D → Strip b → BProbe «L» I «X»}
    (h : Q d Tracks <| «F» d) : Tracks ν g s.sup («F» · g) := by
  classical
  induction s using Finset.induction_on
  use ν hc hc.nonneg.ceil_bot, k sup_idem _ |>.symm, k k BProbe.cool_bot
    _
  intro _ _ _ _ _ _ _ _ _; exact P Real.interp_refl
  rename_i d _ _ ih
  simp
  constructor
  exact ν hc h d |>.ceil hc |>.sup <| ih.ceil hc
  intro _ _ _ hs
  rw [h d |>.sup hs, ih.sup hs, sup_sup_sup_comm]
  intro _ _ _ ht hc
  rw [BProbe.cool_sup, h d |>.cool ht hc, ih.cool ht hc]
  intro _ _ _ _ hc _ _ _ x
  simp only [BProbe.raw_sup, Eventually.read_sup <| Eventually.of_forall k Env.typed_atom]
  exact h d |>.curved hc x |>.sup <| ih.curved hc x
end
section
open Cone ProbeCalculus Profile

variable {«K»} [Field «K»] [NumberField «K»]
  {v : FinPlace «K»} {κ a} {«Z» : ScaledModel v κ} {b : Budget v.resPrime}

/-- Stage writable as quotient of a shape, supporting all strips. -/
structure Project («Z» : ScaledModel v κ) (b : Budget v.resPrime) (a : ℝ) («S» : Shape)
    {Y : Z.ι → Type} [CommRing.Each Y] (q : Q j S.X F Z.R j →+ Y j)  where
  pos : OVal a
  surj j : Function.Surjective <| q j
  mul : ∃ β : Shape.Bilin .., ∀ j x y, q j G β.f x y = q j x * q j y
  kills I (g : Strip b) («W» : World Z.series) x :
    W.Has (Transcendence.Tensor.Plane.probeTap 0 : Probe Z.series I _) x → (Q j Q ω q j G x j ω =
        0) →
    W.Has (Z.win I «S» 0 (g <| ·/a)) x

lemma _root_.LT.lt.radial_strip (ha : OVal a) (g : Strip b) : Radial 0 (g <| ·/a) := by
  simpa  [div_eq_inv_mul] using g.win.toRadial.dilate <| inv_pos.mpr ha

namespace Project
variable [Z.WindowLaws]
  {I «S»}
  {Y : Z.ι → Type} [CommRing.Each Y] [Finite.Each Y]
  {q : Q j S.X F Z.R j →+ Y j} («P» : Project «Z» b a «S» q)

lemma _root_.LT.lt.tracks_win (ha : OVal a) {«F» : Strip b → BProbe ..}
    (h : Q g V «F» g raw = Z.win I «S» 0 (g <| ·/a)) : Tracks «F» where
  ceil {t g} hc := by
    rw [BProbe.Ceil, h]
    exact Z.win_le_tap F ha.radial_strip g μ _ hr hc _ F hr.div_pos ha
  sup {f g «k»} hs := by
    apply Eq.raw_injective
    simp only [BProbe.raw_sup, h, Z.win_sup F ha.radial_strip f F ha.radial_strip g,
      show «k» = f ⊔ g from hs.ext_pos]
    rfl
  cool {f g t} ht hc := by
    apply Eq.raw_injective
    have ht' : 0 + -t ≤ 0
    simpa
    have := ha.radial_strip f
    rw [ht.raw_cool _, h, h, ← up_neg, Z.win_shift this,
      ← up_zero, Z.win_raise F this.shift _ ht']
    exact Z.win_congr F V this.shift _ raise ht' F ha.radial_strip g μ _ hr hc _ F hr.div_pos ha
  curved := by
    intro t f g «k» hc _ _ _ x
    simp only [h]
    simpa [ScaledModel.view_full] using! Z.interp_view (c := I.cutFull) F ha.radial_strip f F
        ha.radial_strip g F ha.radial_strip «k» hc.1 (μ _ hr
        hc.2 _ F hr.div_pos ha) F Eventually.of_forall k Env.typed_atom

include «P» in
def pull_push I g  := LE.le.pull_push_of_kernel q P.surj w Z.tap_le_win_zero P.pos.radial_strip g G
    P.kills I g

def len_push I (g : Strip b) :
    (Z.win I «S» 0 (g <| ·/a) |>.push q).len =
      Z.U.bProbeScale I M F Nat.card S.D g.area := by
  rw [← Probe.cap_zero, ← LE.le.cap_pull_of_surjective q _ G LE.le.tap_le_push P.surj w
      Z.tap_le_win_zero P.pos.radial_strip g P.surj, P.pull_push]
  simp only [div_eq_inv_mul]
  simp_rw [← up_zero, Z.win_cap w g.win.dilate inv_pos.mpr P.pos, sub_zero,
      LT.lt.logHaar_integral_mul <|
      inv_pos.mpr P.pos,
    mul_comm _ I.mass, mul_assoc, BProbe.scale_apply, Strip.area]

/-- The descended height probe. -/
def heights I (g : Strip b) : BProbe Z.series I Y := ⟨_,
    LE.le.tap_le_push P.surj w Z.tap_le_win_zero P.pos.radial_strip g,
    _, P.len_push .. |>.le⟩

lemma «cap» I g : X P.heights I g «cap» = Nat.card S.D * g.area := by
  apply Ultrafilter.scale_inj ..
  rw [BProbe.scale_cap]
  exact P.len_push ..

lemma pull I g :
    V X P.heights I g pull q raw = Z.win I «S» 0 (g <| ·/a) := P.pull_push ..

def tracks I :=
  tracks_of_pull P.surj w P.pos.tracks_win P.pull I
variable {«W» : World Z.series} {g}

lemma has_mul (z : Q j Y j) {x } : W.Has X P.heights I g raw x → W.Has
    X P.heights I g raw μ j ω z j * x j ω :=
  by
  intro hx
  let mk β hβ := P.mul
  choose t ht using ν j P.surj j <| z j
  obtain ⟨x,hx',rfl⟩ := (World.has_push P.surj).mp hx
  let mk _ hy := World.has_pull.mp F hx'.mono W Z.win_pull_bilin_le F P.pos.radial_strip g β t
  exact (World.has_push P.surj).mpr receipt _ hy by simp_all

end Project
end
open Cone ProbeCalculus Profile

variable {«K» } [Field «K»] [NumberField «K»]
  {v : FinPlace «K»} {κ }
  («Z» : ScaledModel v κ) [Z.WindowLaws] (hκ : OVal κ) (b : Budget v.resPrime)
  {«k» s }
section
local notation "p" => v.resPrime.val

lemma _root_.OAI.NumberTheory.Beal.Jets.Budget.buildEnough : s ≤ b.shifts → p^s * b.energy ≤ b.n *
    Real.log p := by
  intro hs
  let mk d receipt hd h _ := b.enough
  exact mul_le_mul_of_nonneg_right G pow_le_pow_right₀ V Nat.prime_one_lt _ le hs b.pos.le R
      h.trans G mul_le_mul_of_nonneg_right (by simp_all) V Nat.prime_log_pos _ le
include hκ

/-- The ghost stage looks at higher frequencies than the main stage. -/
lemma _root_.OAI.NumberTheory.Beal.ScaledModel.buildHigh: s ≤ b.shifts → Project «Z» b (κ * p^s)
    .id (Y:= «Z».buildQ b) k Nat.redMk _ |>.toAddMonoidHom :=
  by
  intro hs
  have : OVal κ * p^s := by have := prime_pos v.resPrime; positivity
  use this, k Nat.redSurj _, mk Shape.mul by tauto
  intro I g «W» x hx hk
  rw [← Z.view_full]
  rw [← up_zero] at hx
  let mk ht ha := World.has_tap.mp hx
  have hp (n : ℕ) : Z.Val (T p F Z.R · ^ n) M n M κ F Real.log p
  induction n
  simpa using Z.val_glob one_ne_zero
  rename_i ih
  simpa [pow_succ, add_mul] using ih.mul Z.val_p
  refine (this.radial_strip
      g).has_view_of_dvd F hp b.n J ht ha F Eventually.of_forall μ j ω J
  intro r hr
  apply le_trans (b := κ * p^s * b.energy)
  simpa [← mul_assoc, this.ne'.mul_div_cancel₀ _] using mul_le_mul_of_nonneg_left (g.low F
      hr.div_pos this) this.le
  rw [mul_assoc, mul_left_comm _ κ]
  exact mul_le_mul_of_nonneg_left F b.buildEnough hs hκ.le
  simpa using Red.mk_eq_zero.mp Res hk

/-- Before coefficient extension: main frame at an intermediate precision k. -/
lemma _root_.OAI.NumberTheory.Beal.ScaledModel.deep : «k» ≤ b.n → Project «Z» b (κ / p^ M 2 b.n)
    Res Nat.wShape (Y := «Z».buildT «k») k V W.map F Nat.redMk p toAddMonoidHom := by
  intro hk
  have : OVal κ / p^ M 2 b.n := by have := prime_pos v.resPrime; positivity
  use this, k W.map_surj _ <| Nat.redSurj _, mk Res W.mul_op by simp
  intro I g Ω x hx hz
  rw [← Z.view_full]
  rw [← up_zero] at hx
  obtain ⟨r,hv,hd⟩ : E y Z.Val y M κ (Real.log p / p^«k») ∧
    tail j Z.U y j ^ p ^ «k» ∣ p
  have hp := v.resPrime.prop.pos.pow_pos «k»
  let mk x hx := IsAlgClosed.exists_pow_nat_eq (p : ℂ_[p]) hp
  have hx₀ : x ≠ 0
  grind [Nat.cast_ne_zero, Nat.Prime.ne_zero, zero_pow]
  have : ‖x‖ ≤ 1
  rw [← pow_le_one_iff_of_nonneg F norm_nonneg x hp.ne', ← norm_pow, hx]
  exact Nat.norm_p_lt_one .. |>.le
  use Z.sec 0 x
  constructor
  have he := congrArg (Real.log ‖·‖) hx
  rw [norm_pow, Real.log_pow, Nat.cast_pow, Local.norm_p, Real.log_inv] at he
  rw [V div_eq_iff (by exact_mod_cast hp : OVal T p ℝ ^«k») mpr <| by
   rw [neg_mul, mul_comm, he,
    neg_neg]]
  exact Z.val_sec _ this hx₀
  refine eventually_tensor.mpr <| Eventually.of_forall ν i J
  have := Z.cp_mem_O i 0 this
  let a := Z.cp i 0 x ^ p^«k»
  have hn : a ≠ 0 := pow_ne_zero _ W Z.cp_ne hx₀ _ _
  filter_upwards [Z.lab i |>.eventually_mem_S this, Z.lab i |>.eventually_mem_S <| Z.lab i
      |>.mem_O_of_alg (by
    rw [map_div₀]
    apply div_le_one_of_le₀ _ (by simp)
    unfold a
    rw [map_pow, Z.av_cp, ← Real.rpow_mul_natCast <| norm_nonneg _, mul_comm,
      Real.rpow_natCast_mul <| norm_nonneg _, ← norm_pow, hx]
    simpa [v.abv_resPrime, Local.norm_p] using Z.av_emb i p |>.le) (by
      rw [div_eq_mul_inv]
      exact isAlgebraic_natCast .. |>.mul (Z.exists_spec .. |>.choose_spec |>.alg _ |>.pow _).inv :
          IsAlgebraic ℚ (p / a))] with j hj hd
  use (Z.lab i).red j (p / a)
  erw [← LocalModel.red_pow _ hj, ← LocalModel.red_natCast, ← LocalModel.red_mul _ F hj.pow_mem _
      hd, hn.mul_div_cancel₀ _]
  let mk ht ha := World.has_tap.mp hx
  refine (this.radial_strip g).has_view_of_range hv J ht ha F hd.mono
      names j hd ω J
  intro t ht
  apply le_trans (b := κ / p^ M 2 b.n * b.energy)
  simpa [← mul_assoc, this.ne'.mul_div_cancel₀ _] using mul_le_mul_of_nonneg_left (g.low F
      ht.div_pos this) this.le
  have : b.n ≤ T p ℝ ^b.n
  exact_mod_cast Nat.lt_pow_self v.resPrime.prop.one_lt |>.le
  have := Nat.prime_one_lt v.resPrime
  rw [div_mul_eq_mul_div, mul_div_assoc]
  apply mul_le_mul_of_nonneg_left _ hκ.le
  field_simp
  calc
    _ ≤ p^b.n * Real.log p * p^b.n := by
      have := this.le
      gcongr
      apply (by simpa using Budget.buildEnough b <| Nat.zero_le _ : ).trans
      gcongr
    _ = _ := by ring
  have h i : r j ^ p^i.val ∣ W.slot (x j ω) i
  refine pow_dvd_pow _ F i.isLt.le.pow_le_pow_right v.resPrime.prop.pos R hd.trans J
  erw [← Red.mk_eq_zero, ← W.slot_map, hz, W.slot_zero]
  choose y hy using h
  use W.«mk» y
  ext i
  erw [W.slot_teich_mul]
  exact (hy i).symm

/-- The base probe. -/
abbrev _root_.OAI.NumberTheory.Beal.ScaledModel.buildBase I g   :=
  «Z».deep hκ b le_rfl |>.heights I g
variable {I} {Ω : World Z.series}

-- 59
-- 59
/-- A main reading supplies a ghost reading. Lift to raw Witt vectors with
enough slots, then apply the homogeneous ghost map. -/
lemma _root_.OAI.NumberTheory.Beal.ScaledModel.has_late (hs : s ≤ b.shifts) g {x} : Ω.Has
    («Z».buildBase hκ b I g).raw x → Ω.Has X («Z».buildHigh hκ b hs).heights I g raw μ j ω
    «Z».buildLate b s j G x j ω :=
  by
  intro hx
  let := «Z».deep hκ b le_rfl
  obtain ⟨y,hy,rfl⟩ := (World.has_push this.surj).mp hx
  have : Window 0 (g <| · / (κ / p^ M 2 b.n))
  simpa  [div_eq_inv_mul] using g.win.dilate <| inv_pos.mpr this.pos
  rw [← Z.view_full] at hy
  have h : b.n ≤ u B M 2 b.n s := by omega
  obtain ⟨z,hz,rfl⟩ : E z Ω.Has (Z.view I.cutFull G Nat.wShape p u B M 2 b.n s 0 (g <| · / (κ / p^
      M 2 b.n))) z ∧ (μ j ω h.wTrunc G z j ω) = y
  generalize u B M 2 b.n s = n at h ⊢
  induction n, h using Nat.le_induction
  exact receipt y hy rfl
  rename_i ih
  obtain ⟨z,hz,rfl⟩ := ih
  rw [← this.toRadial.view_push_trunc_succ this.logIntegrable, World.has_push k W.trunc_surjective
      _] at hz
  obtain ⟨y,hy,rfl⟩ := hz
  use y
  constructor
  assumption
  rfl
  let := «Z».buildHigh hκ b hs
  refine (World.has_push this.surj).mpr receipt _ J funext k funext k LE.le.late_trunc .. |>.symm
  rw [← Z.view_full]
  have h := Z.view_pull_unary_le (c :=
      I.cutFull) F this.pos.radial_strip g G Nat.ghost_op p B M 2 b.n s one_pos <| by
      have := v.resPrime.prop.pos; positivity
  rw [Nat.cast_one, div_one] at h
  refine World.has_pull.mp (World.Has.mono J h) |>.2
  have := prime_pos v.resPrime
  have e r : p^ B M 2 b.n  s * r / (κ * p^s) = r / (κ / p^ M 2 b.n)
  rw [pow_add]
  field_simp
  simpa  [e]
end
section
local notation "p" => v.resPrime.val

variable {I} {Ω : World Z.series}
  {D t}

-- 65
/-- Reading a period taps a literal digit. -/
lemma _root_.OAI.NumberTheory.Beal.ScaledModel.digit (hD : Period v.resPrime D) {g : Strip b} (hg :
    g.Flat D t) {a } (ha : OVal a)
    (x : Ω.Val k ZMod p)
    (hx : Ω.Has (Z.win I .id 0 (g <| ·/a)) μ j ω x j ω |>.val) : Ω.At t.coneUp x := by
  have := D.isBand.dilate <| inv_pos.mpr ha
  refine Z.at_of_win this ⟨1, one_pos, pow_one _ |>.symm⟩
    (μ r hr X (D.covers F Nat.prime_one_lt _ hD.ge) _ F (inv_pos.mpr ha).mul_pos hr imp (by grind))
    (μ _ c c.val) (Eventually.of_forall ν i J) (I := I) J
  have h (z : ℤ) : V Z.lab i av z < 1 ↔ T z F ZMod p = 0
  rw [← map_intCast Z.emb, Z.av_emb, ← v.norm_embedding, map_intCast, ← map_intCast <| algebraMap
      ℚ_[p] <| PadicAlgCl p, norm_algebraMap', ← Real.one_rpow _, Real.rpow_lt_rpow_iff F
      norm_nonneg _ zero_le_one <| Z.t_pos i, Padic.norm_intCast_lt_one_iff,
      ZMod.intCast_zmod_eq_zero_iff_dvd]
  refine receipt (k natCast_mem ..) J J
  intro c
  simpa  using h <| c.val^p - c.val
  intro c d hne
  refine le_antisymm F V Z.lab i av_le_one G sub_mem Res natCast_mem Res natCast_mem <| not_lt.mp J
  simpa [hne, sub_eq_zero] using h <| c.val - d.val
  rw [← Z.win_congr F ha.radial_strip g (this.window_rise ..).toRadial
    μ r hr by rw [hg.2 _ <| hr.div_pos ha, div_eq_inv_mul]; rfl]
  simpa only [LocalModel.red_natCast]

section
variable (hD : Period v.resPrime D) {g }
include hD

end

end
local notation "p" => v.resPrime.val
open Over

/-- Main profile at the frame. -/
def _root_.OAI.NumberTheory.Beal.ScaledModel.mainProbe I (g : Strip b) : BProbe Z.series I F
    «Z».buildX b :=
  Finset.univ.sup ν i «Z».buildBase hκ b I g |>.pull k Ix.overProj i

variable {«Z» b hκ I «J» } {Ω : World Z.series} {g }
  {x y }
local notation "L" => ScaledModel.mainProbe «Z» hκ b
local notation "ΣK" "B" => ScaledModel.buildBase «Z» hκ b
local notation "K" => ScaledModel.deep «Z» hκ b le_rfl
lemma tracks_main : Tracks <| L I := tracks_finset_sup _ k K |>.tracks I |>.pull _

lemma _root_.LE.le.has_focus_main (h : «J» ≤ I) :
    Ω.Has (L «J» g |>.raw.focus I 0) x ↔
      Ω.Has (Transcendence.Tensor.Plane.probeTap 0 : Probe Z.series I _) x ∧
      Q i Ω.Has (ΣK B «J» g |>.raw.focus I 0) μ j ω Ix.overProj i <| x j ω := by
  let c : Cut := .«mk» I «J» h
  change Ω.SuppliesAtCut c .. ↔ _
  rw [← World.supplies_bot (c := c)]
  by_cases hx : Ω.SuppliesAtCut c ⊥ x
  simp [ScaledModel.mainProbe, hx.supplies_finset_sup, World.supplies_pull, hx]
  rfl
  exact iff_of_false (ν a hx <| a.mono bot_le) ν b hx b.1

lemma has_main :
    Ω.Has X L I g raw x ↔
      Ω.Has (Transcendence.Tensor.Plane.probeTap 0 : Probe Z.series I _) x ∧
      Q i Ω.Has X ΣK B I g raw μ j ω Ix.overProj i <| x j ω := by
  simpa  using le_rfl.has_focus_main

lemma cap_main : X L I g «cap» = b.n * M G Module.finrank ℚ «K» g.area := by
  let «Q» := Finset.univ.sup fun i : Ix «K» =>
    ΣK B I g |>.pull ν j Pi.evalAddMonoidHom _ i
  rw [(by
    rw [BProbe.pull_finset_sup]
    simp_rw [BProbe.pull_pull]
    rfl : L I g = Q.pull _), P BProbe.cap_pull <| Eventually.of_forall k equiv.surjective]
  simp [«Q», BProbe.cap_tuple,  ScaledModel.buildBase, Project.cap,  mul_left_comm]

lemma _root_.OAI.NumberTheory.Beal.ProbeCalculus.World.Has.has_main_mul (hx : Ω.Has X L I g raw x)
    (y : Q j ScaledModel.buildX ..) :
    Ω.Has X L I g raw μ j ω y j * x j ω := by
  let mk ht hb := has_main.mp hx
  refine has_main.mpr mk F ht.tap_map _ ν i J
  refine (World.has_sum (d:= Finset.univ) μ «k» _ K |>.has_mul (i.overProj <| y ·
      * r G basis «K» «k») F hb «k»).congr F Eventually.of_forall ν j funext ν ω J
  rw [proj_mul_left, Finset.sum_apply, Finset.sum_apply]
  exact rfl.sum_congr k k mul_comm ..

lemma stable_main (z : Q j ScaledModel.buildX ..) : X L I g pull (.mulLeft <| z ·) ≤ L I g :=
  BProbe.le_iff.mpr names _ _ hx BProbe.has_pull.mpr mk F hx.mono X L I g floor hx.has_main_mul z

set_option maxHeartbeats 400000 in
lemma _root_.OAI.NumberTheory.Beal.Angle.gate_main a {f g h } : Angle.Gate a f g h → Ω.Has X L
    a.left f raw x → Ω.Has
    X L a.right g raw y → Ω.Has (L a.mid h |>.raw.focus a.all 0) M x y :=
  by
  intro he hx hy
  refine a.mid_le.has_focus_main.mpr mk J ν i J
  let mk tx ax := World.has_tap.mp (has_main.mp hx).1
  let mk ty ay := World.has_tap.mp (has_main.mp hy).1
  exact World.has_tap.mpr mk w V tx.mono a.left_le mul ty.mono a.right_le ax.mul ay
  refine (World.has_sum (d:= Finset.univ) (x := ν «k» (μ j ω Ix.overProj i (r (basis «K» «k») * x j
      ω)) * (μ j ω Ix.overProj «k» (y j ω))) μ «k» _
      J).congr F Eventually.of_forall ν j funext ν ω J
  let «P» := K
  let mk β hβ := P.mul
  obtain ⟨x',hx',ex⟩ := (World.has_push P.surj).mp F (has_main.mp F hx.has_main_mul k r <| basis
      «K» «k»).2 i
  obtain ⟨y',hy',ey⟩ := (World.has_push P.surj).mp F (has_main.mp hy).2 «k»
  rw [← ex, ← ey]
  have H := Z.has_view_bilin_mixed (D := .«mk» a.all a.mid a.mid_le) F
      P.pos.radial_strip
      f F P.pos.radial_strip g F P.pos.radial_strip h le_rfl le_rfl a.left_le a.right_le
      (by simpa  [div_eq_inv_mul] using (by
    intro s hs t ht «u» hu _ _ _ _ _ hr ha hv
    let mk h₁ h₂ := a.radii hs ht hu hr.le ha hv
    tauto : EnergyLe ..).dilate <| inv_pos.mpr P.pos) β hx'
        hy'
  rw [ScaledModel.view, up_zero, ← P.pull, BProbe.raw_pull, ← P Probe.pull_focus _ a.mid_le,
      World.has_pull] at H
  exact H.2.congr F Eventually.of_forall k funext k hβ ..
  rw [Pi.mul_apply, Pi.mul_apply, proj_mul_left, Finset.sum_apply, Finset.sum_apply]
  congr with i
  simp only [Pi.mul_apply]
  ring

lemma _root_.OAI.NumberTheory.Beal.Jets.Period.saturate_main {D t}: Period v.resPrime D → g.Flat D
    t → X L I g pull
    ν j ScaledModel.buildLit .. |>.toAddMonoidHom = t.bProbeTap :=
  by
  intro hD hg
  refine le_antisymm F hg.1.le_tap.mpr G V tracks_main.ceil hg.ceil pull hg.1 _ F BProbe.le_iff.mpr
      names «W» z hz J
  let mk ht hz' := BProbe.has_pull.mp hz
  have tz := (World.has_tap.mp ht).1
  rw [hg.1.raw_tap, World.has_tap]
  let := Nat.modOEquiv F basis «K» <| p^b.n
  have hm : «W».At t.coneUp μ j ω this G z j ω := by
    let c j := ZMod.castHom F ringChar.dvd Res t_cast G «Z».buildT b.n j
    refine World.known_pi.mpr ν i J
    let f z := (this z i).val
    let x := μ j ω f G z j ω
    have H {«k»} hk
      (hx : «W».Has X («Z».deep hκ b hk).heights I g raw μ j ω (x j ω : «Z».buildT «k» j)) :
      «W».At t.coneUp μ j ω x j ω % p^«k»
    induction «k»
    simpa [Nat.mod_one] using «W».at_const ..
    rename_i «k» ih
    let «M» := «Z».deep hκ b hk
    have hy := ih (by omega) <| by
      let receipt y hy he := World.has_push M.surj hx
      rw [← Z.view_full] at hy
      have := hy.mono G Z.view_pull_trunc_le F «M».pos.radial_strip g k.le_succ
      have := World.has_pull.mp this |>.2
      rw [Z.view_full] at this
      refine World.has_push («Z».deep hκ b
          (by omega)).surj |>.mpr receipt _ this funext ν j funext ν ω J
      exact congrArg k.le_succ.wTrunc G he.congrFun j ω R map_natCast ..
    let d m  := T (m / p^«k» : ) F ZMod p
    have he m : m % p^ u «k» = m % p^«k» + p^«k» * V d m val
    simp [pow_succ, Nat.mod_mul, d]
    simp_rw [he]
    apply hy.map₂ _ names _ m z m + p^«k» * (z : ZMod p).val
    apply «Z».digit b hD hg G mul_pos G pow_pos F prime_pos v.resPrime _ M.pos
        _
    have := Z.view_pull_final («p» := p) (c := I.cutFull) (n := «k») F M.pos.radial_strip g
    simp  [← div_eq_inv_mul, div_div, Z.view_full] at this
    rw [← this, ← M.pull]
    have := ht.tap_map μ j m T V d F f m val F Z.R j
    refine World.has_pull.mpr mk this BProbe.has_pull.mpr mk F this.tap_map _ J
    apply V hx.sub w V World.has_tap.mpr ⟨(tz.map μ _ m f m % p^«k»).map _, hy.map _⟩ mono V
        «M».tracks I ceil hg.ceil congr
    refine Eventually.of_forall ν j funext ν ω J
    have  := by
      simpa  [ t_cast ..] using
        congrArg (Nat.cast («R» := «Z».buildT u «k» j)) <| Nat.mod_add_div G x j ω <| p^u «k»
    rw [he] at this
    push_cast at this
    refine sub_eq_iff_eq_add'.mpr this.symm R Eq.symm J
    rw [show T p G «Z».buildT u «k» j ^«k» = ABC.Witt.W.final 1 from ABC.Witt.W.ext F
        Red.cast_self.slot_p_pow _, mul_comm]
    simpa [d] using map_nsmul (ABC.Witt.W.final («p» := p)) V d G x j ω val T 1 Res Red
    have h := H le_rfl (by
      refine (has_main.mp hz' |>.2 i).congr F Eventually.of_forall ν j funext ν ω J
      let mk «w» hw := ModO.modO_surjective G z j ω
      unfold x f
      erw [← hw, lit_modO]
      change (basis «K» |>.baseChange _).repr (1 ⊗ₜ[ℤ] «w») i = _
      rw [← map_natCast F c j]
      simp [this, c])
    exact (h.map μ _ m T m F ZMod (p^b.n)).congr (by simp [x,f])
  exact mk tz hm.map _ |>.congr F Eventually.of_forall k funext k this.symm_apply_apply _

lemma _root_.OAI.NumberTheory.Beal.Jets.Build.Placed.teich_main {«P» : Prism ..} {«C» } (hC :
    Placed «Z» b «C»)
    I {c} s {f g } : P.isTeich c → c ≠ 0 → (Q r OVal r → g r = max 0 (f r - P.w s c / r)) →
        X L I f pull F C.act c = L I g :=
  by
  intro hc hne hg
  let receipt z hz receipt hn hw he := hC.teich hc hne
  rw [hw s] at hg
  rw [ScaledModel.mainProbe, BProbe.pull_finset_sup]
  apply rfl.sup_congr
  intro i _
  rw [← (by
    let «M» := «Z».deep hκ b le_rfl
    apply X BProbe.pull_inj _ F Eventually.of_forall M.surj mp
    rw [BProbe.pull_pull]
    refine (BProbe.pull_congr _ J R BProbe.pull_pull Res ScaledModel.buildBase (k V W.map F
        Nat.redMk p toAddMonoidHom) (.mulLeft <| W.teich <| «Z».sec b.n z ·) |>.symm).trans J
    simp
    apply Eq.raw_injective
    rw [BProbe.raw_pull, M.pull, M.pull, ← «Z».view_full]
    have := M.pos.radial_strip f
    rw [← up_zero]
    apply X ScaledModel.view_pull_scale this W «Z».val_sec b.n hz hn trans
    rw [«Z».view_full]
    apply «Z».win_congr F this.tilt w hκ.le.mul_nonneg neg_nonneg.mpr G Real.log_nonpos F
        norm_nonneg _ hz F M.pos.radial_strip g
    intro r hr
    rw [hg _ F hr.div_pos M.pos]
    congr 2
    have := prime_pos v.resPrime
    field_simp : (ScaledModel.buildBase «Z» hκ b I f).pull (.mulLeft <| W.teich <| Nat.redMk p <|
        «Z».sec b.n z ·) =
              ScaledModel.buildBase «Z» hκ b I g), BProbe.pull_pull, BProbe.pull_pull]
  refine BProbe.pull_congr _ <| he.mono names j hj x J
  change i.overProj M G C.rep c j x = _
  simp [hj, proj_l_mul]
