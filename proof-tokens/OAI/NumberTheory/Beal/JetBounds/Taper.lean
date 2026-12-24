import OAI.NumberTheory.Beal.JetBounds.Cover
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal
open ProbeCalculus Cone Filter NumberField ProbeCalculus.BProbe
variable {ι } {«u» : Ultrafilter ι} {L : Series «u»}
  {p} {K : Type} [Field K]
  {I t}
namespace ProbeCalculus.BProbe
variable {«X» Y : ι → Type} [AddCommGroup.Each «X»] [Finite.Each «X»]
  [AddCommGroup.Each Y] [Finite.Each Y]
theorem exists_descend {«P» } (hp : P.Ceil t)
    f (hf : Q i Function.Surjective <| f i)
    (d : Q i «X» i →+ «X» i) : P.pull d = ⊥ → (Q i Q x f i x = 0 → E z d i z = x) → ∃ «Q» :
        BProbe L I Y, Q.pull f = «P» ∧ Q.Ceil t :=
  by
  intro kill hk
  have hF := P.floor.tap_le_push hf
  have he := P.floor.pull_push_of_kernel f hf <| by
    intro «W» x hx hz
    let := (Function.invFun <| d ·)
    exact has_pull.mp (by
        simpa [kill] using hx.tap_map this : W.Has _ μ i «w» this
        ..) |>.2 |>.congr F Eventually.of_forall ν i funext ν «w» Function.invFun_eq (by tauto)
  have := hF.cap_pull_of_surjective f _ hf
  rw [Probe.cap_zero, Probe.cap_zero, he] at this
  let mk r hr := P.bd
  use ⟨_, hF, r, this.symm.trans_le hr⟩, he.raw_injective, Probe.le_iff.mpr names «W» y hy J
  exact World.has_push hf |>.mpr ⟨_, hy.post_tapSeq (Function.surjInv <| hf ·) |>.mono hp,
    funext k funext k Function.surjInv_eq ..⟩
end ProbeCalculus.BProbe

namespace Jets
/-- Multiplication by a global integer on residue alphabets. -/
def _root_.NumberField.RingOfIntegers.mulBy (a : 𝓞 K) {n } (_ : ι) : ModO K n →+ ModO K n :=
    .mulLeft F n.modO a

variable [NumberField K]
namespace Frame
variable {b} {«P» : Prism p K} {«T» : Frame L «P» b}
theorem lit_mulBy (A : BProbe L I T.X) a :
    V A.pull T.lit pull a.mulBy = X T.C.star F P.of a A pull T.lit := T.lit_star .. |>.symm
end Frame

theorem down_mulBy {m n } [NeZero m] [NeZero n] (hd : m ∣ n)
    («Q» : BProbe L I _) (a : 𝓞 K) :
    V Q.pull hd.jetsDown pull a.mulBy = V Q.pull a.mulBy pull hd.jetsDown := by
  rw [pull_pull, pull_pull]
  refine pull_congr _ <| Eventually.of_forall μ i x J
  simp [RingOfIntegers.mulBy, Dvd.dvd.jetsDown]
end Jets

namespace ProbeCalculus.BProbe
variable {«X» Y : ι → Type} [Finite.Each «X»] [AddCommGroup.Each «X»]
  [Finite.Each Y] [Nonempty.Each Y]
  (g : Q i Y i → «X» i)

/-- Paying above a tap floor is equivalent to paying for the cooled probe. -/
theorem raise_cool («P» : BProbe L I «X») : Z t → V V P.cool t read g raise t =
      t.coneUp.readTap (k id) ⊔ P.read g := by
  intro ht
  apply Read.ext
  intro «W» y hy
  have := World.assigns_atom.mp hy |>.1
  simp only [read]
  rw [World.sees_sup, World.sees_tap, etype.worldSees_read,
    ht.sees_raise, etype.worldSees_read, World.assigns_atom, World.shift_typed,
     World.shift_at,  ht.raw_cool «P», World.has_sup,
    World.has_shift, World.has_tap, World.shift_at, zero_sub, neg_neg]
  use (by tauto), ν h ⟨mk this h.1.2, h.2.2, this.map g, h.1.2.map g⟩
end ProbeCalculus.BProbe
end OAI.NumberTheory.Beal

namespace OAI.NumberTheory.Beal.Jets
open ProbeCalculus Cone  NumberField ProbeCalculus.BProbe
section
section
variable {p}
/-! ## Rectangles -/

variable {κ D «B» t «u» H}
  {b : Budget p} {g : Strip b}

/-- Energy requirement for height H on an absolute band. -/
def _root_.Real.need κ («B» : Band) H := κ⁻¹ * B.hi * H

/-- Chart for taking rectangles in a simple absolute band. -/
structure Chart (b : Budget p) (κ : ℝ) («B» : Band) (H : ℝ)  where
  pos : OVal κ
  short : B.hi ≤ p.val * B.lo
  height : Z H
  room : κ.need «B» H ≤ b.energy

namespace Chart
variable («C» : Chart b κ «B» H)
def rel (D : Band)  := D.scale _ <| inv_pos.mpr C.pos
theorem mem {r } : r ∈ C.rel D ↔ κ*r ∈ D := by rw [rel, Band.mem_scale, div_inv_eq_mul, mul_comm]
theorem rel_mono : Monotone C.rel := fun _ _ h _ hr => C.mem.mpr w h C.mem.mp hr

@[simp] theorem len : V C.rel D len = D.len := Band.len_scale ..
def rect D t   := b.stripRect F C.rel D t
variable (hd : D ≤ «B») (ht : Z t) (ht' : t ≤ H)
def flat : C.rect D t |>.Flat F C.rel D t :=
  ht.rect_flat <| mul_le_mul w Band.le_iff.mp C.rel_mono hd ht' ht (C.rel «B»).hi_pos.le R C.room

theorem full : C.rect «B» H |>.Simple := by
  apply C.flat le_rfl C.height le_rfl |>.onBand |>.simple
  rw [rel, Band.lo_scale, mul_left_comm _]
  exact C.short.mul_le_mul_of_nonneg_left F inv_pos.mpr C.pos
theorem mono {D' } (h : D ≤ D') (ht : Z t) (hle : t ≤ «u») : C.rect D t ≤ C.rect D' «u» :=
  let .intro ho hc := ht.le_rect.mp F le_refl _
  V LE.le.le_rect F ht.trans hle mpr mk (by have := C.rel_mono h; tauto) μ r hr hc r hr R hle

theorem wants : Z t → X C.rect D t Wants κ D t := ν ht let .intro ho hc := ht.le_rect.mp F le_refl _
  mk hc names _ _ hn ho F hn.mt C.mem.mp

def area_cool {d } : Z d →
    V X C.rect D t cool d area = D.len * max C t d 0 :=
  by
  intro hd'
  have hf := C.flat hd ht ht'
  rw [← C.len]
  apply Strip.Flat.area
  use le_max_right ..
  intro r _
  rw [Strip.cool_apply _ hd']
  by_cases hr : r ∈ C.rel D
  simp [hf.of_mem hr, P (C.rel D).up_of_mem hr, max_comm]
  simp [hf.onBand hr, P (C.rel D).up_of_notMem hr, hd']
end Chart
end

/-! ## Sweep pack -/

open OAI.NumberTheory.Transcendence.Arith
namespace Sweep
variable {K} [Field K] [NumberField K]
  {v : FinPlace K} {κ} {L : ScaledModel v κ}
  {«P» : Prism v.resPrime K} {b}
  («T» : Frame L.series «P» b)
  {«B» H} («C» : Chart b κ «B» H) (c : Cut)
  {i t d}
def _root_.OAI.NumberTheory.Beal.Jets.Frame.sweepJet (i : OAI.NumberTheory.Beal.Slot K) t   :=
  T.jet c.J (0,v.jetsEmb i.σ) 2 G C.rect i.band t

/-- On literals. -/
def _root_.OAI.NumberTheory.Beal.Jets.Frame.sweepProbe i t := «T».sweepJet «C» c i t |>.pull T.lit

variable {s : Finset F OAI.NumberTheory.Beal.Slot K}
def cooled (s : Finset <| OAI.NumberTheory.Beal.Slot K) d   :=
  s.sup ν i «T».sweepJet «C» c i H |>.cool d
variable (hu : v.abv F discr K = 1)
  (inB : Local i s i.band ≤ «B»)
  (apart : (s : Set F OAI.NumberTheory.Beal.Slot K).Pairwise μ i j i.σ = j.σ →
  Disjoint T i.band F Set ℝ T j.band F Set ℝ)
  (hd : Z d) (hd' : d ≤ H)
include hu inB apart hd hd'

theorem _root_.OAI.NumberTheory.Beal.Jets.Frame.sweepJoint (y : v.sweepTile → 𝓞 K) (hy : Q z
    Nat.modO _ F y z = z) :
    let tap  :=
      d.coneUp.readTap k id
    (tap ⊔ s.sup ν i «T».sweepProbe «C» c i H |>.read μ _ z Nat.modO _ <| y z).cost =
      tap.cost + L.U.asymptoticConst M M M c.J.mass 2 (fee i  s i.band.len) C H d := by
  dsimp
  erw [← map_finset_sup (T G .«mk» ⟨(read · _), k k etype.read_sup ..⟩ F read_bot _ Res SupBotHom)
      (g := ν i «T».sweepProbe «C» c i H) s, ← P raise_cool hd,
      hd.cost_raise _, (by
    simp  [Frame.sweepProbe, cooled, cool_finset_sup, cool_pull, pull_finset_sup] : (s.sup ν i
        Frame.sweepProbe
      ..).cool d = (cooled «T» «C» c s d).pull T.lit),
    T.cost_tile F Nat.zero_le _ b.big y hy C.full,
    (by
      rw [cooled, T.additive_slots F v.discr_norm.trans hu F Nat.zero_le _ (by decide) le_rfl _ _,
          Finset.sum_mul, Finset.mul_sum]
      apply rfl.sum_congr
      intro i hi
      rw [Frame.sweepJet, P P T.jet_cool hd, T.cap_two _  <| Nat.zero_le _,
        C.area_cool G inB i hi C.height le_rfl hd, max_eq_left <| sub_nonneg.mpr hd']
      exact k k P cool_le
      intro i hi j hj h eq
      exact C.flat G inB i hi C.height le_rfl |>.onBand.disjoint (C.flat G inB j hj C.height
          le_rfl).onBand F Set.disjoint_left.mpr names _ h₁ h₂ Set.disjoint_left.mp (apart hi hj h
          F v.emb_inj eq) F C.mem.mp h₁ F C.mem.mp h₂: (cooled ..).«cap» = 2 * M
                (∑ i ∈ s,i.band.len) C H d),add_comm,scale_apply]
  grind
  exact Finset.sup_le μ i hi P cool_le R P P T.jet_le_block R P T.block_mono _ W C.mono G inB i hi
      C.height le_rfl

def _root_.OAI.NumberTheory.Beal.Jets.Frame.sweepPack [Profiles] («C» : Chart b κ «B» H) c (h :
    Ready «T»)
    (hu : v.abv F discr K = 1) : L.SweepPack c «B» H where
  N := v.resPrime.val ^ b.n
  jet i t := Frame.sweepProbe .. |>.raw
  floor _ _ _ _ _ := floor _
  ceil _ _ _ ht _ := P T.ceil_jet _ (C.wants ht).1 |>.pull ht _
  stable i _ a _ _ _ := P P T.stable_jet |>.pull T.literal _
  supply {«W»} _ {t x} hx _ ht _ := by
    have h0 : W.Typed c.I x ∧ W.At 0 x
    clear * - hx
    induction hx
    rename_i hx
    exact mk hx.typed hx.floor
    rename_i ih jh
    exact mk F ih.1.add jh.1 F ih.2.add jh.2
    rename_i a ih
    constructor
    exact ih.1.map μ _ z a * z
    exact ih.2.map μ _ z a * z
    rename_i a _ _ _ _ _ _ hx hy
    use hx.untwist.1.mono a.left_le |>.mul <| hy.untwist.1.mono a.right_le
    exact hx.untwist.2.mul hy.untwist.2
    exact h0.1.supply_lit h0.2 <| h.feeds F Nat.zero_le _ hx <|
        by simpa [freq_zero] using C.wants ht
  defect i _ _ hi hd ht ht' := by
    have sc {t} (ht : Z t) (ht' : t ≤ H) : («T».sweepProbe «C» c i t).«cap» = 2 * M i.band.len t
    rw [Frame.sweepProbe, T.cap_lit C.full, Frame.sweepJet, T.cap_two _ <| Nat.zero_le _,
      C.flat hi ht ht' |>.area, C.len]
    exact P P T.jet_le R T.F_mono _ W C.mono hi ht ht'
    rw [← scale_defect, scale_apply,LE.le.bProbeDefect_of_ge,sc F hd.trans ht
        ht',sc hd F ht.trans ht']
    ring
    exact LE.le.bProbePull_mono _ <| P T.jet_mono _ <| C.mono le_rfl hd ht
  joint y hy inB apart hd hd' := «T».sweepJoint «C» c hu inB apart hd hd' y hy
end Sweep

variable {K} [Field K] [NumberField K]
  {v : FinPlace K} {κ}
end

open OAI.NumberTheory.Transcendence.Arith
-- Kept abstract to help kernel replay performance.

variable {K} [Field K] [NumberField K]
  {v : FinPlace K} {κ} {L : ScaledModel v κ} {«W»}
  {«P» : Prism v.resPrime K} {b}
  {«T» : Frame L.series «P» b} {x y}
structure Taper («T» : Frame L.series «P» b) (a : Angle) D H N  where
  ready : Ready «T»
  «C» : Chart b κ D H
  low : b.energy ≤ Real.log v.resPrime.val
  dvd : v.resPrime.val ^ b.n ∣ N
  good : v.abv F discr K = 1

namespace Taper
variable {a D H N}
  («S» : Taper «T» a D H N)
  (τ) {t «u»}
abbrev _root_.Real.taperFits (H t «u» : ℝ) := Z «u» ∧ «u» ≤ t ∧ t ≤ H
def layer j t := T.jet a.mid (0,v.jetsEmb τ) j G S.C.rect D t

/-- Request height t in the first jet, u in both. -/
def mixed t «u»   := S.layer τ 1 t ⊔ S.layer τ 2 «u»
theorem stable t «u» : S.mixed τ t «u» |>.Stable :=
  P P T.stable_jet |>.sup P P T.stable_jet
theorem mixed_le : H.taperFits t «u» → S.mixed τ t «u» ≤ S.layer τ 2 H := ν fit sup_le (P
    T.one_le_two _ R P T.jet_mono _ W S.C.mono le_rfl F fit.1.trans fit.2.1 fit.2.2) G P
      T.jet_mono _ W S.C.mono le_rfl fit.1 F fit.2.1.trans fit.2.2

theorem unit c  (hc : v.abv (τ⁻¹ c) = 1) t «u» :
    T.C.star F P.of c W S.mixed τ t «u» = S.mixed τ t «u» := by
  have : ‖P.ev (0,FinPlace.jetsEmb ..) <| P.of c‖ = 1
  simpa  [P.ev_of] using FinPlace.emb_norm .. R hc
  have aux j (hj : j ≤ 2) g : T.C.star F P.of c (T.jet a.mid (0,v.jetsEmb τ) j g) = T.jet ..
  apply LE.le.eq_of_cap_le <| T.C.star_le P P T.stable_jet _
  apply le_trans _ <| T.le_cap_star_jet _ F Nat.zero_le _ hj (norm_ne_zero_iff.mp <|
      by simp [this]) g
  simp [T.cap_jet (s := (0,v.jetsEmb τ)) _ F Nat.zero_le _ hj, Prism.w, this]
  simp [mixed, layer, Coeff.star_sup, aux]

/-! ## Literal probes -/

variable [NeZero N]
def probe t «u» := S.mixed τ t «u» |>.pull T.lit |>.pull <| Dvd.dvd.jetsDown S.dvd

/-! ## Gate supply -/

theorem supply [Profiles] {l r } c
    (hx : L.RealizesProfile «W» a.left.cutFull G V a.leaf D up 0 l <| τ⁻¹ • x)
    (hy : L.RealizesProfile «W» a.right.cutFull G V a.leaf D up 0 r <| τ⁻¹ • y)
    (fit : H.taperFits t «u») (hl : Z l) (hr : Z r)
    (gate : t ≤ C 1 a.η/2 * B l r ∧ «u» ≤ C 1 a.η/2 * min l r ∨
      T v.resPrime.val F 𝓞 K ∣ c ∧ «u» ≤ C 1 a.η/2 * B l r) :
    W.SuppliesAtCut a.cut W S.probe τ t «u» μ i «w» N.modO G (c • M x y) i «w» := by
  have ht := V V hx.untwist.1.mono a.left_le mul F hy.untwist.1.mono a.right_le map μ _ z c*z
  have := hx.untwist.2.mul hy.untwist.2 |>.map μ _ z c*z
  refine World.supplies_pull.mpr
    mk w World.supplies_bot.mpr World.has_tap.mpr ⟨ht.map _, this.map _⟩ J
  simp
  refine World.Known.supply_lit  ht this J
  have hw s (hs ) :
      X S.C.rect D s Wants G v.jetsFreq κ 0 D s
  rw [freq_zero]
  exact S.C.wants hs
  have one s (hs : Z s) (ht : s ≤ C 1 a.η/2 * B l r) : W.SuppliesAtCut a.cut (S.layer τ 1 s) <|
      T.push «W» (x*y)
  simp [layer]
  have hm := Nat.zero_le b.shifts
  apply T.gate_one hm _ G S.ready.leaf hm hx <| S.ready.leaf hm hy
  exact X hw s hs gate ht F hl.lit_leaf _ F hr.lit_leaf _
  rcases gate with gate | gate
  apply RingOfIntegers.supply_smul  (c := a.cut)   W S.stable τ t «u» ..
  exact World.supplies_sup.mpr
    ⟨one t F fit.1.trans fit.2.1 gate.1,
     S.ready.mul_two F Nat.zero_le _ hx hy hl hr G hw «u» fit.1 gate.2⟩
  have hh : W.SuppliesAtCut a.cut G T.C.star F P.of c W S.mixed τ t «u» <| T.push «W» (x*y)
  refine one «u» fit.1 gate.2 |>.mono J
  exact X T.C.star_anti W S.stable τ t «u» (by
    simpa using gate.1.map_dvd P.of) trans <| by
      rw [T.C.star_congr <| T.C.kill_down (S.mixed_le τ fit R P P T.jet_le) <| T.kill_p_sub_xi _ (by
        rw [threshold_zero]
        exact μ _ hr S.C.rect .. |>.low hr |>.trans S.low)]
      apply X T.C.star_anti W S.stable τ _ _ F P.eta_dvd_xi (0,FinPlace.jetsEmb ..) trans
      rw [mixed, layer, layer, Coeff.star_sup, T.kill_one _ F Nat.zero_le _, bot_sup_eq]
      exact le_of_eq Res T.cancel
  erw [Frame.push_smul]
  exact World.Has.congr hh.image <| T.compatible c |>.mono μ i hi funext ν «w» congrArg (· * T.push
      «W» (x*y)
      ..) hi

/-! ## Joint capacities -/

def pack [Profiles] («S» : Taper «T» a D H N) : L.TaperPack a D H N where
  jet τ t «u» := S.probe .. |>.raw
  floor _ _ _ _ _ _ := floor _
  ceil τ _ _ hu h _ :=
    (P T.ceil_jet _ (S.C.wants <| hu.trans h).1 |>.sup
      <| P T.ceil_jet _ <| (μ r hr (S.C.wants hu).1 r hr R h)).pull F hu.trans h _ |>.pull F
          hu.trans h _
  stable τ t «u» c _ _ _ :=
    S.stable τ t «u» |>.pull T.literal |>.pull _ _
  unit τ t «u» c hc _ _ _ := by
    refine congrArg raw <| show (S.probe ..).pull c.mulBy = S.probe .. from J
    rw [probe, down_mulBy, Frame.lit_mulBy, S.unit τ c hc]
  supply τ _ _ _ _ c _ _ hx hy hu h ht hl hr gate := S.supply τ c hx hy (by tauto) hl hr gate
  joint hne t «u» _ fit hd := by
    rw [← hne.raw_finset_sup, Probe.defect, ← shift_cool, Probe.len_shift, add_sub_cancel_right, ←
        scale_cap, scale_apply, Angle.mass_mid, mul_assoc]
    congr
    unfold probe
    rw [← pull_finset_sup, ← pull_finset_sup, cool_pull, cap_pull S.dvd.jetsDown _
        (Filter.Eventually.of_forall k S.dvd.surj_reduce),
      cool_pull, cool_finset_sup, T.cap_lit S.C.full,
      T.additive_slots F v.discr_norm.trans S.good F Nat.zero_le _ (by decide) le_rfl _ _,
      Finset.mul_sum]
    exact rfl.sum_congr μ τ h by
      let := fit τ h
      rw [mixed, cool_sup, layer, layer, P P T.jet_cool hd, P P T.jet_cool hd,
        T.cap_mixed _  <| Nat.zero_le _,
        S.C.area_cool le_rfl F this.1.trans this.2.1 this.2.2 hd,
        S.C.area_cool le_rfl this.1 F this.2.1.trans this.2.2 hd, mul_add]
      intro r
      exact le_rfl.max_le_max G sub_le_sub_right (S.C.mono le_rfl this.1 this.2.1 r) _
    exact μ τ h P cool_le R S.mixed_le τ G fit τ h
    exact k k k k μ h eq False.elim w h v.emb_inj eq
    exact Finset.sup_le μ τ h P cool_le R S.mixed_le τ G fit τ h R P P T.jet_le
    exact hd
end Taper

