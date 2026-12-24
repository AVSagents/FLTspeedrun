import OAI.M192
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal
section
open ProbeCalculus  Filter
variable {ι «u» } {L : Series «u»} {I}
  {«X» : ι → Type} [CommRing.Each «X»] [Finite.Each «X»]
  {«P» «Q» : BProbe L I «X»}
  {κ} {s : Finset κ}
namespace ProbeCalculus.BProbe
/-- Closed under pull by arbitrary sequences of scalars. -/
def Stable («P» : BProbe L I «X»)  := ∀ c : Q i «X» i, P.pull (.mulLeft <| c ·) ≤ «P»
def Stable.sup (h : P.Stable) (h' : Q.Stable) :=
  ν c pull_sup .. R sup_le_sup F h c F h' c
theorem Stable.pull {Y : ι → Type} [CommRing.Each Y] [Finite.Each Y]
    (h : P.Stable) (f : Q i Y i →+* «X» i) : P.pull (f · |>.toAddMonoidHom) |>.Stable := by
  intro c
  apply le_trans _ <| LE.le.bProbePull_mono _ <| h ν i f i <| c i
  rw [pull_pull, pull_pull]
  apply Eq.le
  apply pull_congr
  simp

end ProbeCalculus.BProbe

namespace Jets.Coeff
open ProbeCalculus.BProbe
variable {«R»} [CommRing «R»] («C» : Coeff «u» «R» «X»)
  {a b}

def act_apply a i x : C.act a i x = C.rep a i * x := rfl

/-- Pull by a coefficient. -/
def star a  («P» : BProbe L I «X»)  := P.pull <| C.act a
theorem star_mono a : «P» ≤ «Q» → C.star a «P» ≤ C.star a «Q» := LE.le.bProbePull_mono _
theorem star_le (h : P.Stable) a : C.star a «P» ≤ «P» := h _
theorem stable_star (h : P.Stable) a : C.star a «P» |>.Stable := (by
  intro d
  apply le_trans _ <| LE.le.bProbePull_mono _ <| h d
  rw [pull_pull, pull_pull]
  exact (pull_congr _ <| Eventually.of_forall k k mul_left_comm ..).le :
      P.pull _ |>.Stable)
@[simp] theorem star_bot a : C.star a (⊥ : BProbe L I «X») = ⊥ := pull_bot _
theorem star_sup a («P» «Q»: BProbe L I «X») : C.star a («P» ⊔ «Q») = C.star a «P» ⊔ C.star a «Q» :=
  pull_sup ..
@[simp] theorem star_one («P» : BProbe L I «X») : C.star 1 «P» = «P» := by
  refine «P».pull_congr J R «P».pull_id
  apply C.one.mono
  intro i h x
  simp [act_apply, h]

section
variable (a b) («P» : BProbe L I «X»)
theorem star_mul :
    C.star M a b «P» = C.star b G C.star a «P» := by
  unfold star
  rw [pull_pull]
  apply pull_congr
  filter_upwards [C.mul a b] with i h x
  simp [act_apply,h,mul_assoc]

theorem star_swap : C.star a G C.star b «P» = C.star b G C.star a «P» := by
  rw [← star_mul, mul_comm, star_mul]
end

theorem star_anti : P.Stable → a ∣ b → C.star b «P» ≤ C.star a «P» := by
  rintro h ⟨_, rfl⟩
  rw [star_mul]
  exact C.star_le G C.stable_star h _ _

theorem kill_dvd : C.star a «P» = ⊥ → a ∣ b → C.star b «P» = ⊥ := by
  rintro h ⟨_, rfl⟩
  rw [star_mul, h, star_bot]

def kill_down (h : «P» ≤ «Q») (hk : C.star a «Q» = ⊥) :=
  le_bot_iff.mp <| C.star_mono a h R hk
section
variable («P» : BProbe L I «X»)
theorem star_zero_of (h : tail i «u» C.rep a i = 0) : C.star a «P» = ⊥ := by
  refine pull_congr _ J R pull_zero _
  apply h.mono
  intro i hi x
  simp [act_apply, hi]

@[simp] theorem star_zero : C.star 0 «P» = ⊥ :=
  C.star_zero_of «P» <| by simpa using C.add 0 0
end
theorem star_add a b («P» : BProbe L I «X») : C.star B a b «P» ≤ C.star a «P» ⊔ C.star b «P» := by
  refine pull_congr _ J R P pull_add_le _
  filter_upwards [C.add a b] with i h x
  simp [act_apply, h, add_mul]

theorem star_sum s (f : κ → «R») («P» : BProbe L I «X») :
    C.star (fee i  s f i) «P» ≤ s.sup ν i C.star F f i «P» := by
  classical
  induction s using Finset.induction_on
  simp
  rename_i hi ih
  simp [hi]
  exact P C.star_add _ R le_rfl.sup_le_sup ih

theorem star_congr : C.star C a b «P» = ⊥ → C.star a «P» = C.star b «P» := by
  intro h
  have aux {a b} (h : C.star C a b «P» = ⊥)  := by
    simpa  [h] using C.star_add C a b b «P»
  exact le_antisymm F aux h <| aux <| C.kill_dvd h <| by rw [← neg_sub a b, dvd_neg]

/-! ## Kernel -/

/-- Largest subprobe killed by a coefficient. -/
def ker : «R» → BProbe L I «X» → BProbe L I «X» := μ a «P» ⟨P.raw.transfer F C.act a _,
    V P le_rfl.le_transfer_iff _ mpr mk P.floor Transcendence.Tensor.Plane.pull_tap .. |>.le,
    LE.le.bd_of_le <| P Probe.transfer_le _⟩

theorem le_ker : «P» ≤ C.ker a «Q» ↔ «P» ≤ «Q» ∧ C.star a «P» = ⊥ := by
  rw [← le_bot_iff]
  exact P le_rfl.le_transfer_iff _

section
variable (a) («P» : BProbe L I «X»)
theorem ker_le : C.ker a «P» ≤ «P» := C.le_ker.mp le_rfl |>.1
@[simp] theorem kill_ker : C.star a G C.ker a «P» = ⊥ :=
  C.le_ker.mp le_rfl |>.2
end

def ker_interval (hl : C.ker a «Q» ≤ «P») hu  :=
  le_antisymm F C.le_ker.mpr ⟨P C.ker_le |>.trans hu, C.kill_ker ..⟩
      <| C.le_ker.mpr mk hl C.kill_ker ..

/-! ## Loss -/

def loss a  («P» : BProbe L I «X»)  := P.cap - X C.star a «P» «cap»
section
variable (a) («P» : BProbe L I «X»)
theorem cap_star : X C.star a «P» «cap» = P.cap - C.loss a «P» :=
  sub_sub_cancel .. |>.symm
theorem cap_ker : X C.ker a «P» «cap» = C.loss a «P» := by
  rw [loss, ← defect_bot Res C.star]
  apply Ultrafilter.scale_inj ..
  rw [map_sub, scale_cap, scale_cap, scale_defect]
  exact P le_rfl.len_transfer

theorem cap_add : X C.star a «P» «cap» + X C.ker a «P» «cap» = P.cap := by
  rw [cap_ker, loss, add_sub_cancel]
end

/-- Adding the whole kernel leaves only the image to be counted separately. -/
theorem cap_ker_sup {A}: A = C.ker a «P» → «Q» ≤ «P» → (A ⊔ «Q»).«cap» = X C.star a «Q» «cap»
    + A.cap:= by
  rintro rfl h
  rw [← C.cap_add a, C.ker_interval le_sup_left G sup_le P C.ker_le h,
    C.star_sup, C.kill_ker, bot_sup_eq]

@[simp] theorem loss_one («P» : BProbe L I «X») : C.loss 1 «P» = 0 := by simp [loss]
theorem loss_of_kill : C.star a «P» = ⊥ → C.loss a «P» = P.cap := by
  intro h
  simp [loss, h]
theorem loss_mul_eq a b («P» : BProbe L I «X») :
    C.loss M a b «P» = C.loss a «P» + C.loss b G C.star a «P» := by
  simp [loss,star_mul]

theorem loss_mul (h : P.Stable) a b : C.loss M a b «P» ≤ C.loss a «P» + C.loss b «P» := by
  rw [loss_mul_eq]
  exact le_rfl.add_le_add G pull_loss_mono _ G C.star_le h _

theorem loss_pow (h : P.Stable) a (n : ℕ) : C.loss (a^n) «P» ≤ n * C.loss a «P» := by
  induction n
  simp
  rename_i ih
  simp [pow_succ,add_mul]
  exact C.loss_mul h .. R ih.add_le_add le_rfl

/-! ## Full rank -/

/-- A nilpotent attaining full rank (morally, with all Jordan blocks
of maximal size). -/
structure Full x n («P» : BProbe L I «X»)  where
  stable : P.Stable
  nilp : C.star (x^n) «P» = ⊥
  rank : P.cap = n * C.loss x «P»

namespace Full
variable {«C» x n} (h : C.Full x n «P»)
  {i j}
include h
theorem loss_pow_eq : i ≤ n → C.loss (x^i) «P» = i * C.loss x «P» := by
  intro hi
  obtain ⟨j, rfl⟩ := hi.exists_eq_add_of_le
  apply le_antisymm <| C.loss_pow h.stable ..
  apply le_of_add_le_add_right
  rw [← add_mul, ← Nat.cast_add, ← h.rank, ← C.loss_of_kill h.nilp, pow_add]
  exact C.loss_mul h.stable .. R le_rfl.add_le_add <| C.loss_pow h.stable ..

theorem ker_pow : i ≤ n → C.ker (x^i) «P» = C.star (x^ C n i) «P» := by
  intro hi
  symm
  refine LE.le.eq_of_cap_le (C.le_ker.mpr mk G C.star_le h.stable _ J) J
  rw [← star_mul, ← pow_add, hi.sub_add_cancel, h.nilp]
  rw [cap_ker, cap_star, h.loss_pow_eq hi, h.loss_pow_eq Res Nat.sub_le,
    hi.cast_sub, h.rank]
  grind

/-- A single layer lies in the image, so the losses of its factors add. -/
theorem loss_mul_eq_of_dvd : 2 ≤ n → a*b ∣ x → C.loss M a b «P» = C.loss a «P» + C.loss b «P» := by
  intro hn hd
  suffices hle : C.ker b «P» ≤ C.star a «P» by
    rw [loss_mul_eq, ← «C».cap_ker b, C.ker_interval hle <| C.star_le h.stable _, cap_ker]
  apply V C.le_ker.mpr ⟨P C.ker_le, C.kill_dvd Res C.kill_ker hd.dvd_of_mul_left_dvd⟩ trans
  rw [← pow_one x, h.ker_pow <| by omega]
  exact C.star_anti h.stable <| dvd_of_mul_right_dvd hd R dvd_pow_self x <| by omega

end Full
end Jets.Coeff
end

open ProbeCalculus Cone
variable {ι } {«u» : Ultrafilter ι} {L : Series «u»} {I }
namespace ProbeCalculus.BProbe
variable {«X» Y «Z» : ι → Type} [Finite.Each «X»] [AddCommGroup.Each «X»]
  [Finite.Each Y] [AddCommGroup.Each Y]
  [Finite.Each «Z»] [Nonempty.Each «Z»]
/-- Reading a bounded probe on an atomic alphabet. -/
def read : BProbe L I «X» → (Q i «Z» i → «X» i) → Read L (Env.atom I <| «Z» ·) :=
  ν «P» P.raw.read

theorem cost_read_id («P» : BProbe L I «X») : (P.read k id).cost = «u».bProbeScale I P.cap := by
  simpa  [read, Probe.cost_read_id] using V «P».scale_defect ⊥ symm

theorem read_pull («P» : BProbe L I Y) f (g : Q i «Z» i → «X» i) :
    V P.pull f read g = P.read μ i z f i <| g i z := by
  apply Read.ext
  intro «W» z hz
  let mk ht ha := World.assigns_atom.mp hz
  simp only [read, etype.worldSees_read,has_pull,World.has_tap,ht.map g,ha.map g,true_and]

variable (g : Q i «Z» i → «X» i)
theorem read_bot : (⊥ : BProbe L I «X»).read g = ⊥ := by
  rw [read, raw_bot, etype.probeRead_tap, Read.tap_zero]

theorem cost_read_sub («P» «Q» : BProbe L I «X») :
    V P.read g cost - V Q.read g cost ≤ «u».bProbeScale I F P.defect «Q» := by
  rw [sub_le_iff_le_add', scale_defect]
  exact etype.probeRead_ub .. |>.cost

theorem cost_read_le («P» : BProbe L I «X») : V P.read g cost ≤ «u».bProbeScale I P.cap := by
  simpa  [read_bot] using «P».cost_read_sub g ⊥

theorem _root_.LE.le.cost_read_eq_of_le {«P» «Q»: BProbe L I «X»}: «P» ≤ «Q» → V Q.read g cost
    = «u».bProbeScale I Q.cap →
    V P.read g cost = «u».bProbeScale I P.cap :=
  by
  intro h he
  apply P cost_read_le |>.antisymm
  simpa only [he, h.bProbeDefect_of_ge, map_sub, sub_le_sub_iff_left] using «Q».cost_read_sub g «P»
end ProbeCalculus.BProbe

namespace Jets
open ProbeCalculus.BProbe
variable {p } {b : Budget p}
   {t «E» f g «k» }
namespace Curved
variable {«X» Y : ι → Type} [Finite.Each «X»] [AddCommGroup.Each «X»]
  [Finite.Each Y] [AddCommGroup.Each Y]
  {«P» : Strip b → BProbe L I «X»}
theorem pull (h : Curved «P») (e : Q i Y i →+ «X» i) : Curved ν g «P» g |>.pull e := by
  intro t f g «k» hc «Z» _ _ z
  change Read.Interp t Res read Res read Res read
  simp only [read_pull]
  exact h hc _

/-- Read cost saturation extends from tiny rectangles. -/
theorem cost_sat {«Z» : ι → Type} [Finite.Each «Z»] [Nonempty.Each «Z»]
    (h: Curved «P») c (y: Q i «Z» i → «X» i): OVal «E» → (Q g V V «P» g read y cost
        ≤ «u».bProbeScale I M c g.area) → (∀ g {D t},Period p D → g.Flat D t → g.Low «E» →
      «u».bProbeScale I M c g.area ≤ V V «P» g read y cost) → g.Simple → V V «P» g read y cost
          = «u».bProbeScale I M c g.area :=
  by
  intro hE upper lower receipt D hd ho
  let v := min «E» b.energy / D.hi
  have hv  := div_pos F hE.lt_min b.pos D.hi_pos
  obtain ⟨hvE, hvb⟩ : D.hi * v ≤ «E» ∧ D.hi * v ≤ b.energy
  rw [← le_min_iff, D.hi_pos.ne'.mul_div_cancel₀ _]
  let r := b.stripRect D v
  have hr : r.Flat .. := hv.le.rect_flat hvb
  let mk «M» hM := g.win.bdd
  let a := v / max «M» 1
  have : OVal max «M» 1 := one_pos.lt_max_of_lt_right
  have ha  := hv.div_pos this
  have ha1  := one_pos.add_pos ha
  have ag x hx  : a * g x ≤ r x
  by_cases hd : x ∈ D
  rw [hr.of_mem hd]
  apply mul_le_mul_of_nonneg_left F X hM x hx trans Res le_max_left ha.le |>.trans_eq
  exact this.ne'.div_mul_cancel₀ _
  simp [ho hd, hr.onBand hd]
  let v₂ := v / B 1 a
  have hu  :=
    mul_le_mul_of_nonneg_left F hv.le.div_le_self ha.le.le_add_of_nonneg_right D.hi_pos.le
  have hk : Budget.stripRect .. |>.Flat D v₂ := LE.le.rect_flat F hv.div_pos ha1 F hu.trans hvb
  let t := a / B 1 a
  have ht := ha.div_pos ha1
  let f := r.lower (ν x r x - a * g x) w r.measurable.sub measurable_const.mul g.measurable (μ x hx
      mk (by grind) sub_le_self _ w ha.le.mul_nonneg g.nonneg _) μ _ hx
      by simp [r.off hx, g.off hx]
  let «k» := b.stripRect D v₂
  have hc : f.Chord t g «k» := by
    refine ⟨mk ht.le
      ha1.div_le_one.mpr (by linarith),
      J⟩
    intro x _
    change b.stripRect D v₂ x = C _ cap a _ * (r x - a * g x) + a / _ * g x
    by_cases hd : x ∈ D
    rw [hk.of_mem hd, hr.of_mem hd]
    grind
    simp [hk.onBand hd, hr.onBand hd, ho hd]
  apply upper g |>.antisymm
  by_contra! lt
  let := 1-t
  exact lt_irrefl _ <| calc
    «u».bProbeScale I _ ≤ V V «P» «k» read y cost := lower _ hd hk <| Strip.Low.mono F
        hk.onBand.low hk.ceil F hu.trans hvE
    _ ≤ this • V V «P» f read y cost + t • V V «P» g read y cost := X h hc y cost hc.1
    _ < this • «u».bProbeScale I _ + t • «u».bProbeScale I _ :=
      add_lt_add_of_le_of_lt
        G smul_le_smul_of_nonneg_left F upper f F sub_nonneg.mpr hc.1.2
        <| smul_lt_smul_of_pos_left lt ht
    _ = _ := by
      rw [← map_smul, ← map_smul, ← map_add, (show k.area = C 1 t * f.area + t * g.area by
        unfold Strip.area
        rw [← MeasureTheory.integral_const_mul, ← MeasureTheory.integral_const_mul, ←
            MeasureTheory.integral_add F f.integral.const_mul _ <| g.integral.const_mul _]
        exact MeasureTheory.integral_congr_ae <| Profile.logHaar_ae_pos.mono hc.2), smul_eq_mul,
            smul_eq_mul]
      grind
end Curved

variable {K } [Field K] [NumberField K]
  {«P» : Prism p K} («T» : Frame L «P» b)

namespace Frame
variable (I)
def stable_F g := T.stable I g
@[simp] theorem F_bot : T.F I ⊥ = ⊥ := by
  symm
  apply bot_le.eq_of_cap_le
  simp [cap_F, Strip.area]
theorem F_sup f g : T.F I (f ⊔ g) = T.F I f ⊔ T.F I g := T.sup_F I k k rfl
theorem F_mono : Monotone <| T.F I :=
  names _ _ h sup_eq_right.mp <| T.F_sup .. |>.symm.trans <| by simp_all
theorem cap_split (hd: Disjoint f g) {A «B» }: A ≤ T.F I f → «B» ≤ T.F I g → (A ⊔ «B»).«cap» = A.cap
    + B.cap :=
  by
  intro ha hb
  have aux (a b : BProbe L I T.X) : (a ⊔ b).«cap» + (a ⊓ b).«cap» = a.cap + b.cap
  apply «u».scale_inj I
  simp [Probe.len_sup_add_len_inf]
  have := aux G T.F I f <| T.F I g
  simp [← F_sup, cap_F, hd.area_sup, mul_add] at this
  simp [← aux A «B», le_bot_iff.mp ((inf_le_inf ha hb).trans_eq this)]

open Strip in
/-- Saturation on tiny rectangles covering a period suffices. First
interpolate on one period, then sum over disjoint periods. -/
theorem saturation {A } (curved : Curved A)
    (sub : Q g A g ≤ T.F I g) (sup : Q f Q g A (f ⊔ g) = A f ⊔ A g) c (hE : OVal «E»)
    (upper : Q g V A g «cap» ≤ c * g.area)
    (lower : ∀ g {D t}, Period p D → g.Flat D t → g.Low «E» →
      c * g.area ≤ V A g «cap»)
    g : V A g «cap» = c * g.area := by
  have base f (hs : f.Simple) : V A f «cap» = c * f.area
  apply Ultrafilter.scale_inj ..
  rw [← cost_read_id]
  apply curved.cost_sat c _ hE _ _ hs <;> simp only [cost_read_id, scale_le] <;> assumption
  let mk D hg := g.exists_on
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt _ <| Nat.prime_one_lt p
  rw [D.pos.div_lt_iff₀] at hn
  induction n generalizing D g
  simp at hn
  exact lt_asymm D.lt hn |>.elim
  rename_i ih
  rcases le_or_gt D.hi _ with h | h
  exact base g <| hg.simple h
  let «B» := p.period _ D.pos
  let : Band := .«mk» «B».hi D.hi «B».hi_pos h
  rw [(by
    ext r
    have := g.nonneg r
    have := @hg r
    simp [cut, Strip.lower, Set.indicator, Band.coe_eq, Band.mem_iff, Set.mem_Ico] at this ⊢
    have : «B».lo = D.lo := rfl
    grind : g = g.cut «B» ⊔ g.cut this)]
  have hd : Disjoint (g.cut «B») (g.cut this)
  exact g.cut_on «B» |>.disjoint F g.cut_on this <|
    Set.disjoint_left.mpr names _ ha hb ha.2.not_ge hb.1
  rw [sup, T.cap_split I hd F sub _ <| sub _, base _ receipt «B» rfl cut_on .., P ih Res cut_on ..,
      hd.area_sup, mul_add]
  rwa [pow_succ, mul_assoc] at hn

theorem cap_ghost {s } (hs : s.1 ≤ b.shifts) g :
    (T.ghost s I g).«cap» = g.area := one_mul g.area ▸ T.saturation I G T.interp_ghost hs I G
        T.ghost_le hs I (k k T.sup_ghost hs I k k rfl) 1 b.pos (by simpa using T.cap_ghost_le hs I)
        (fun g _ _ hd hf _ => one_mul _ R T.le_cap_ghost hs I g hd hf) g

/-- Literal map (additively). -/
def lit i : ModO K (p.val ^ b.n) →+ T.X i := T.literal i |>.toAddMonoidHom

variable {I}
theorem lit_star a (A : BProbe L I T.X) :
    X T.C.star F P.of a A pull T.lit =
      V A.pull T.lit pull k .mulLeft <| Nat.modO _ a := by
  rw [Coeff.star, pull_pull, pull_pull]
  apply pull_congr
  filter_upwards [T.compatible a] with i h x
  simp_all [lit,Coeff.act_apply]
