import OAI.NumberTheory.Beal.ProbeCalculus.RawProbes
-- From OAI/NumberTheory/Beal/ProbeCalculus/Constructors.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/ProbeCalculus/Decoupling.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/ProbeCalculus/SaturationWorld.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/ProbeCalculus/SaturationSupplies.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.ProbeCalculus
open OAI.NumberTheory.Beal.Cone Filter
section

variable {ι «u»} {L : Series «u»}
  {«X» Y «Z» : ι → Type}
section
variable {b c  b' c' : Q i Body F L.lab i F «X» i}

/-- Frame upper bound with vanishing error. -/
def FLE (L : Series «u») (b c : Q i Body F L.lab i <| «X» i)  :=
  Q ε OVal ε → tail i «u» V b i FrameLE F c i ε

theorem fle_eq (h : tail i «u» b i = c i) : FLE L b c := by
  exact μ ε hε h.mono μ i hi hi ▸ fun _ _ _ _ _ _ => hε.le.le_add_of_nonneg_right
section
variable (h : FLE L b c)
include h

theorem FLE.add : FLE L b' c' → FLE L (ν i b i + b' i) ν i c i + c' i := by
  intro «k» ε hε
  filter_upwards [h _ hε.half_pos, «k» _ hε.half_pos] with i hi ki
  simpa   using (hi.add_right _).trans <| ki.add_left _

theorem FLE.comap (f : Q i Y i → «X» i) :
    FLE L (ν i b i |>.comap <| f i) ν i c i |>.comap <| f i :=
  μ ε hε h ε hε |>.mono μ _ hi hi.comap _

end

theorem _root_.Eq.price_le_of_fle [Finite.Each «X»] [Nonempty.Each «X»] {Γ Δ : Ctx L «X»} : Γ.A
    = Δ.A → FLE L Γ.b Δ.b → Γ.price ≤ Δ.price :=
  by
  intro he h
  apply Asymptotic.mk_le.mpr
  intro ε hε
  filter_upwards [h ε hε, Γ.sep, Δ.sep] with i hi hg hd
  exact he ▸ hi.cost _ hg hd

/-! ### Weak validity -/

variable [Finite.Each «X»] [AddCommGroup.Each «X»]

/-- Validity sans separation. -/
structure Weak (L : Series «u») (b : Q i Body _ <| «X» i)  where
  taps : tail i «u» E s b i ≤ PriceModel.bodyTaps _ s id
  shear :
    FLE L (ν i V b i comap Prod.fst + V b i comap ν p p.1 - p.2)
      ν i V b i comap Prod.fst + V b i comap Prod.snd

theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.probeCalculusValid.weak (h :
    L.probeCalculusValid b) : Weak L b where
  taps := h 1 one_pos |>.mono μ _ hi hi.taps
  shear ε hε := h ε hε |>.mono μ _ hi hi.shear

theorem Weak.valid : Weak L b → (tail i «u» V b i Sep) → L.probeCalculusValid b := by
  intro h hs ε hε
  filter_upwards [hs, h.taps, h.shear ε hε] with i hs ht he
  use hs

theorem Weak.diff (h : Weak L b) (x y : Q i Y i → «X» i) :
    FLE L (ν i V b i comap F x i + V b i comap ν c x i c - y i c)
      ν i V b i comap F x i + V b i comap F y i := by
  simpa  [Function.comp_def] using
    h.shear.comap μ i c (x .., y ..)

section
variable (h : Weak L b)
include h

theorem Weak.const [Finite.Each Y] (x : Q i «X» i) :
    tail i «u» V b i comap (fun _ : Y i => x i) = 0 := by
  filter_upwards [h.taps] with i hi
  let mk s hs := hi
  refine le_antisymm F V hs.bodyComap_mono _ trans J F Body.nonneg _
  simp
  rw [← Body.view_bot]
  exact le_of_eq <| congrArg _ F OAI.NumberTheory.ExtendedRiemannHypothesis.View.ext k by simp

/-! ### Construction -/

theorem Weak.comap [Finite.Each Y] [AddCommGroup.Each Y]
    {f : Q i Y i → «X» i} (hf : ∀ i x y, f i B x y = f i x + f i y) :
    Weak L ν i b i |>.comap <| f i := by
  constructor
  filter_upwards [h.taps] with i hi
  let mk s hs := hi
  use s, V hs.bodyComap_mono _ trans J
  simp
  exact PriceModel.bodyView_mono _ k by tauto
  have hs i x y : f .. = f .. - f .. := map_sub G AddMonoidHom.mk' _ F hf i x y
  simpa  [Function.comp_def, hs] using P h.diff

theorem Weak.add : Weak L c → Weak L ν i b i + c i := by
  intro «k»
  constructor
  filter_upwards [h.taps, k.taps] with i hi ki
  let mk s hs := hi
  let mk t ht := ki
  use s ∪ t
  simp_all [Body.taps_union, add_le_add]
  simpa [add_add_add_comm] using h.shear.add k.shear
end

end
/-! ### Building valid probes -/
section
variable {«X» Y : Type} [AddCommGroup «X»] [AddCommGroup Y] {A : Env «X»} {«B» : Env Y}

theorem AdditiveEnv.prod (ha: AdditiveEnv A) (hb: AdditiveEnv «B») : AdditiveEnv <| A.prod «B» where
  add _ _ _ _ _ hx hy := mk G ha.add hx.1 hy.1 hb.add hx.2 hy.2
  neg _ _ _ hx := mk F ha.neg hx.1 hb.neg hx.2

theorem _root_.OAI.NumberTheory.Beal.Cone.Sector.additiveEnv_atom I : AdditiveEnv <| Env.atom I «X»
    where
  add _ _ _ _ _ hx hy h := by simp_all
  neg _ _ _ hx h := by tauto
end

variable [Finite.Each «X»] [AddCommGroup.Each «X»]
  [Finite.Each Y] [AddCommGroup.Each Y]
  [Finite.Each «Z»] [AddCommGroup.Each «Z»]
  {b : Q i Body F L.lab i F «X» i}

def _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.probeCalculusValid.valid_comap (hb :
    L.probeCalculusValid b) {f : Q i «Z» i → «X» i}
    (add : ∀ i x y, f i B x y = f i x + f i y) (inj : Q i Function.Injective <| f i) :=
  V hb.weak.comap add valid F hb.valid_sep.mono μ _ hs hs.comap <| inj _

theorem valid_tap (s : ι → Plane) :
    L.probeCalculusValid ν i PriceModel.bodyTap _ F s i (id : «X» i → «X» i) := by
  intro ε hε
  refine Eventually.of_forall ν i receipt F Transcendence.Tensor.Plane.sep_tap _ ⟨{s i}, by simp⟩ J
  simp  [ ← Body.tap_pair]
  exact (by
    apply le_antisymm <;> apply Body.tap_mono
    exact names x y (h : x = y) by simp_all
    intro x y h
    let mk h «k» := h.inj
    exact Prod.ext h (sub_right_inj.mp <| h ▸ «k»): P PriceModel.bodyTap (fun p: «X» i × «X» i =>
        (p.1,p.1 - p.2)) =
      PriceModel.bodyTap ..) ▸ fun _ _ _ _ _ _ => hε.le.le_add_of_nonneg_right

theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.probeCalculusValid.valid_shift (hb :
    L.probeCalculusValid b) (s : ι → Plane) : L.probeCalculusValid ν i b i |>.shift <| s i := by
  intro ε hε
  filter_upwards [hb ε hε] with i hi
  let mk t ht := hi.taps
  use hi.sep.shift _, .intro _ <| by simpa [Body.shift,Body.map_taps] using ht.map_mono (· + s i)
  simpa   using hi.shear.shift _

abbrev _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.probeCalculusValid.rawOfBody (hb :
    L.probeCalculusValid b) : Raw L «X» where
  Y _ := Unit
  «B» _ := Env.atom Inhabited.default Unit
  addB _ := Sector.additiveEnv_atom _
  b i := b i |>.comap Prod.fst
  valid := hb.valid_comap (by tauto) k k k ν e Prod.ext e Res Subsingleton.elim
abbrev Raw.tap (s : ι → Plane) : Raw L «X» := Series.probeCalculusValid.rawOfBody <| valid_tap s

abbrev Raw.shift («P» : Raw L «X») s   :=
  { «P» with b := ν i P.b i |>.shift _, valid := P.valid.valid_shift s }

abbrev Raw.prod («P» : Raw L «X») («Q» : Raw L Y) : Raw L ν i «X» i × Y i where
  Y i := P.Y i × Q.Y i
  «B» i := P.B i |>.prod _
  addB i := P.addB i |>.prod <| Q.addB i
  b i := V P.b i comap _ + V Q.b i comap _
  valid := by
    let f i (p : («X» i × Y i) × P.Y i × Q.Y i) := (p.1.1, p.2.1)
    let g i (p : («X» i × Y i) × P.Y i × Q.Y i) := (p.1.2, p.2.2)
    apply V (P.valid.weak.comap (f := f) k k k rfl).add (Q.valid.weak.comap (f := g) k k k rfl)
        valid
    filter_upwards [P.sep, Q.sep] with i hp hq
    apply V V V hp.encodes_comap _ add_right _ pair F V hq.encodes_comap _ add_left _ mono
    grind

abbrev Raw.pi {κ } [Fintype κ] {«X» : κ → ι → Type}
    [Q j Q i Finite <| «X» j i] [Q j Q i AddCommGroup <| «X» j i] («P» : Q j Raw L <| «X» j) :
    Raw L ν i Q j «X» j i where
  Y i := Q j «P» j |>.Y i
  «B» i := Function.Each.envPi _
  addB i := ⟨k k k k k names hx hy j «P» j |>.addB i |>.add F hx j <| hy j,
    k k k μ hx j «P» j |>.addB i |>.neg <| hx j⟩
  b i := S j V V «P» j b i comap ν p (p.1 j, p.2 j)
  valid := by
    classical
    apply Weak.valid
    generalize (Finset.univ : Finset κ) = s
    induction s using Finset.induction_on
    exact ⟨(by simp), fle_eq <| by simp⟩
    rename_i j _ hj ih
    simp_rw [hj.sum_insert]
    exact Weak.add (Series.probeCalculusValid.weak V «P» j valid |>.comap k k k rfl) ih
    filter_upwards [eventually_all.mpr («P» · |>.sep)] with i hi
    simpa  [ Function.comp_def]
      using V Body.sep_pi hi comap names x y e by
        ext j <;> have := Prod.mk.inj F e.congrFun j <;> tauto
end
section

variable {ι «u»} {L : Series «u»}
  {«X» Y : ι → Type}
  {«C» : ι → Type} [Finite.Each «C»] [Nonempty.Each «C»]
  {D : ι → Type} [Finite.Each D] [Nonempty.Each D]
section
variable {Γ : Ctx L «C»} {Δ : Ctx L D}
  {s t f e}
  {x x' : Q i «C» i → «X» i} {y}

/-- Swap the last two factors. -/
def swap3 (A «B» «C» : Type) : (A × «B») × «C» ≃ (A × «C») × «B» where
  toFun x := ((x.1.1,x.2),x.1.2)
  invFun y := ((y.1.1,y.2),y.1.2)

variable [Finite.Each «X»] [AddCommGroup.Each «X»]
  [Finite.Each Y] [AddCommGroup.Each Y]
  {«P» : Raw L «X»} {«Q» : Raw L Y}
section
variable («P» )
theorem Raw.shift_zero : P.shift 0 = «P» := by simp [shift]

theorem Raw.shift_shift s t : V P.shift s shift t = P.shift B s t := by
  simp

theorem Raw.seed_shift s : V P.shift s seed = P.seed.shift s :=
  Ctx.ext rfl <| funext k Body.comap_shift ..
end
namespace Ctx
theorem att_ext (Γ : Ctx ..) («P» : Raw L «X») (x : Q i «C» i → «X» i) :
    Γ.Ext G Γ.att «P» x k Prod.fst :=
  ⟨Eventually.of_forall k Env.local_fst,
    (by simp)⟩

theorem Iso.att (h : Γ.Iso Δ e) «P» (x : Q i «C» i → «X» i) :
    Γ.att «P» x |>.Iso (Δ.att «P» μ i d x i <| e i d)
      ν i e i |>.prodCongr <| Equiv.refl _ := ⟨h.env.mono k ν hi k k k and_congr Res hi
        Iff.rfl,
    h.body.mono μ _ hi by
        simp  [hi]
        rfl⟩

theorem att_swap (Γ : Ctx ..)
    «P» («Q» : Raw L Y) (x : Q i «C» i → «X» i) y :
    (Γ.att «P» x |>.att «Q» μ i p y i p.1).Iso
      (Γ.att «Q» y |>.att «P» μ i p x i p.1)
      k swap3 .. := ⟨Eventually.of_forall k k k k and_right_comm,
    Eventually.of_forall k by
        simp
        exact add_right_comm ..⟩

section
variable (h : Γ.Supplies «P» x)
include h
theorem Supplies.inc : Γ.inc «P» x = 0 := h Γ.ext_refl

theorem Supplies.ext : Γ.Ext Δ f → Δ.Supplies «P» μ i d x i <| f i d := ν «k» fun _ _ _ _ _ e => h
    <| k.trans e

end

theorem inc_shift (Γ : Ctx ..) («P» : Raw L «X») (x : Q i «C» i → «X» i) s :
    V Γ.shift s inc F P.shift s x = Γ.inc «P» x := by
  unfold inc
  rw [(show X Γ.att «P» x shift s = V Γ.shift s att F P.shift s x
      by ext <;> simp).symm,Raw.seed_shift,price_shift,price_shift,price_shift,(funext ν i by
        obtain ⟨«R»,h⟩ := (Γ.A i).rows_exists
        obtain ⟨«S»,e⟩ := (P.B i).rows_exists
        simp only [att, Raw.seed,h.symm,e.symm,← Rows.env_prod, Costs.drift F L.lab i]
        exact Fintype.sum_sum_type _ :
      ν i Γ.att .. |>.A i |>.drift _ =
      ν i V Γ.A i drift _ + V P.seed.A i drift _), Asymptotic.mk_add]
  abel

theorem supplies_shift : V Γ.shift s Supplies F P.shift s x ↔ Γ.Supplies «P» x := by
  constructor <;> intro h D _ _ Δ f he
  rw [← inc_shift ..]
  exact h <| he.shift s
  rw [← inc_shift .., Raw.shift_shift, add_neg_cancel, Raw.shift_zero]
  apply h
  simpa [shift_shift] using he.shift <| -s

theorem Iso.inc (h : Γ.Iso Δ e) «P» (x : Q i «C» i → «X» i) :
    Δ.inc «P» (μ i d x i <| e i d) = Γ.inc «P» x := by
  unfold Ctx.inc
  rw [h.att .. |>.price,h.price]
section
variable (Γ : Ctx L «C»)

theorem inc_prod_right Δ «P»
    (x : Q i D i → «X» i) :
    V Γ.prod Δ inc «P» (μ i p x i p.2) = Δ.inc «P» x := by
  unfold inc
  rw [(⟨Eventually.of_forall k k k k and_assoc, Eventually.of_forall k by simp; exact add_assoc ..⟩
      : (Γ.prod (Δ.att «P» x)).Iso (Γ.prod Δ |>.att «P» _) k Equiv.prodAssoc ..).price, price_prod,
      price_prod]
  abel

def inc_prod_left  (Δ : Ctx L D) «P» (x : Q i «C» i → «X» i) :=
  (V Δ.iso_swap Γ inc «P» μ i p x i p.2).trans Res inc_prod_right

theorem inc_zero («P» : Raw L «X») : Γ.inc «P» 0 = 0 := by
  have   : Γ.att «P» 0 = Γ.prod P.seed
  ext <;> simp <;> rfl
  simp [inc, this, price_prod]
end

theorem inc_swap (Γ : Ctx ..)
    «P» («Q» : Raw L Y) (x : Q i «C» i → «X» i) y :
    Γ.inc «P» x + X Γ.att «P» x inc «Q» (μ i p y i p.1) =
      Γ.inc «Q» y + X Γ.att «Q» y inc «P» μ i p x i p.1 := by
  unfold inc
  rw [Γ.att_swap .. |>.price]
  abel
variable (h : Γ.Supplies «P» x)
include h

theorem Supplies.inc_att «Q» (y : Q i «C» i → Y i) :
    X Γ.att «P» x inc «Q» (μ i p y i p.1) = Γ.inc «Q» y := by
  simpa [h.inc, V h.ext Res Γ.att_ext inc] using Γ.inc_swap «P» «Q» x y

end Ctx

/-! ### Occurrence and supply -/

def shearEquiv {U «V» : Type} [AddCommGroup «V»] (f : U → «V») : U × «V» ≃ U × «V» where
  toFun p := (p.1, f p.1 - p.2)
  invFun p := (p.1, f p.1 - p.2)
  left_inv _ := Prod.ext rfl Res sub_sub_cancel
  right_inv _ := Prod.ext rfl Res sub_sub_cancel
namespace Ctx
/-- A valid body is free once present. -/
theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.probeCalculusValid.free_valid {b } :
    L.probeCalculusValid b → (tail i «u» E d Γ.b i = d + V b i comap F x i) →
    Γ.Free ν i b i |>.comap <| x i :=
  by
  intro hv h D _ _ Δ f e
  refine le_antisymm G Eq.price_le_of_fle rfl J P price_le_more
  have aux : FLE L (ν i b i + b i) b
  intro ε hε
  filter_upwards [hv.weak.diff (k id) (k k 0) ε hε,
    hv.weak.const (Y := «X») k 0] with i hi h₀
  simpa only [sub_zero, Body.comap_id, h₀, add_zero] using hi
  have := V aux.comap x comap f
  intro ε hε
  filter_upwards [h, e.more, this ε hε] with i hi he this
  let mk c hc := hi
  let mk d hd := he
  rw [more_b, hd, hc, Body.comap_add, P add_right_comm d, add_assoc]
  simpa using this.add_left _

theorem occurs_att (Γ : Ctx ..) («P» : Raw L «X») (x : Q i «C» i → «X» i) :
    Γ.att «P» x |>.Occurs «P» μ i p x i p.1 := by
  use k Prod.snd, Eventually.of_forall k Env.local_snd
  exact P.valid.free_valid F Eventually.of_forall k .intro _ rfl

theorem price_le_on {b c } (h : FLE L b c) (e : Q i D i ≃ «C» i)
    (he : tail i «u» V Δ.A i IsIso F Γ.A i <| e i) (hb : Q i V Γ.b i comap F e i = b i)
    (hc : Q i Δ.b i = c i) : Γ.price ≤ Δ.price := by
  let : Ctx .. := .«mk» Δ.A _ <| Γ.sep.mono μ i hi hi.comap V e i injective
  exact (⟨he, .of_forall k rfl⟩ : Γ.Iso this e).price.symm.trans_le <| Eq.price_le_of_fle rfl <|
      by simpa [this,hb,funext hc]
section
variable (h : Γ.Occurs «P» x)
include h

theorem Occurs.inc_sub x' : Γ.inc «P» C x x' = Γ.inc «P» x' :=
  by
  have aux x' : Γ.inc «P» C x x' ≤ Γ.inc «P» x' := by
    refine sub_le_sub G sub_le_sub J le_rfl le_rfl
    obtain ⟨y,hy,hf⟩ := h
    -- Keep the occurring body on each side.
    rw [← V hf.ext Res Γ.att_ext price, ← V hf.ext Res Γ.att_ext price]
    let a i (p : «C» i × P.Y i) := (x i p.1, y i p.1)
    let b i (p : «C» i × P.Y i) := (x' i p.1, p.2)
    -- Reindex the seed: shear by the occurring seed.
    apply price_le_on ((fle_eq (Eventually.of_forall k rfl) (b := ν i V Γ.b i comap Prod.fst)).add
        (P.valid.weak.diff a b)) _ <|
        hy.mono μ i hf by
      have : Γ.A i |>.prod .. |>.«Local» w V Γ.A i prod P.B i <| shearEquiv <| y i
      intro _ _ _ e
      use e.1
      simpa [shearEquiv, sub_eq_add_neg] using P.addB i |>.add F hf e.1 <| P.addB i |>.neg e.2
      exact Env.isIso_iff.mpr mk this this
    all_goals
      intro i
      simp
      rw [add_assoc, add_comm _ <| P.b i |>.comap _]
      rfl
  apply le_antisymm F aux _
  simpa   using aux <| x-x'
end

theorem Occurs.supplies : Γ.Occurs «P» x → Γ.Supplies «P» x := by
  intro h D _ _ Δ f e
  have : Δ.Occurs «P» μ i d x i <| f i d
  let receipt y hy hf := h
  refine receipt _ F hy.ext e J
  simpa  [Function.comp_def] using hf.ext e
  simpa  [inc_zero] using this.inc_sub 0

theorem Supplies.inc_sub (h : Γ.Supplies «P» x) x' :
    Γ.inc «P» C x x' = Γ.inc «P» x' := by
  rw [← h.inc_att .., ← h.inc_att ..]
  exact Γ.occurs_att .. |>.inc_sub _

theorem supplies_const (Γ : Ctx L «C») «P» (x : Q i «X» i) :
    Γ.Supplies «P» μ i _ x i := by
  refine Occurs.supplies receipt _ G Γ.local_const P.B 0 J
  exact Γ.free_zero.congr F V P.valid.weak.const _ mono μ _ hi hi.symm
variable (h : Γ.Supplies «P» x)
include h

theorem Supplies.inc_add x' :
    Γ.inc «P» B x x' = Γ.inc «P» x' := by
  simpa   using h.inc_sub C 0 x' R X Γ.supplies_const «P» 0 inc_sub x'

theorem Supplies.neg : Γ.Supplies «P» <| -x := by
  intro D _ _ Δ f e
  have := h.ext e |>.inc_add <| - μ i d x i <| f i d
  rw [add_neg_cancel,inc_zero] at this
  exact this.symm
end Ctx
end

variable {Γ : Ctx L «C»}
  {s}
  {x : Q i «C» i → «X» i} {y : Q i «C» i → Y i}

/-- Doubling argument on rays. Uniformize the inequality and bound
for the pointwise representative (allowing ε slack), so as to use
Archimedeanity. -/
theorem _root_.LE.le.ray_bound {«F» : (ι → ℝ) → Asymptotic «u»}
    (rep : ∃ f : ι → ℝ → ℝ, Q t «F» t = «u».asymptoticMk ν i f i <| t i)
    (mid : Q t Z t → «F» t + «F» t ≤ «F» 0 + «F» B t t) (bd : E c tail t atTop «F» t ≤ c)
    {t} : Z t → «F» t ≤ «F» 0 := by
  have auxLemma s (p : ι → ℝ → Prop)
    (h : ∀ t : ι → ℝ, s ≤ t → tail i «u» p i <| t i) : tail i «u» Q t s i ≤ t → p ..
  choose t hst ht using (by
    intro i
    by_cases «k» : Q t s i ≤ t → p i t
    tauto
    grind : Q i E t s i ≤ t ∧ (p i t → Q t s i ≤ t → p i t))
  exact X h t hst mono ht
  intro ht
  let mk f hf := rep
  let mk c hc := bd
  obtain ⟨c,rfl⟩ := c.mk_surjective _
  let mk s hs := eventually_atTop.1 hc
  simp  [hf, ← Asymptotic.mk_add, Asymptotic.mk_le] at mid hs ⊢
  intro ε hε
  filter_upwards [
    auxLemma 0 (μ i t f i t + f i t ≤ f .. + f i B t t + ε) μ t ht mid t ht ε hε,
    auxLemma s (μ i t f i t ≤ c i + ε) (by tauto)] with i h «k»
  have ht : Z t i := ht i
  rcases ht.eq_or_lt with ht|ht
  rw [← ht]
  linarith
  let g := (f i · - B G f i 0 ε)
  by_contra! hbad
  have hb := (eventually_ge_atTop (s i)).mono «k»
  have h z (hz : Z z) : 2*g z ≤ g B z z
  unfold g
  linarith [h z hz]
  let receipt n hn hn' := (((tendsto_pow_atTop_atTop_of_one_lt <| by norm_num).atTop_mul_const ht :
    Tendsto (2^· * t i) ..).eventually hb |>.and <| (tendsto_atTop_of_geom_le (by simpa [g]) (show
      1 < 2 by norm_num)
      ν n by
        simpa  [pow_succ', two_mul, add_mul] using h _ <| by positivity : Tendsto (ν n g <|
          eK n * t i) ..).eventually <| eventually_gt_atTop (c i - f i 0)).exists
  unfold g at hn'
  linarith

variable [Finite.Each «X»] [AddCommGroup.Each «X»]
  [Finite.Each Y] [AddCommGroup.Each Y]

theorem Ctx.price_mid (Γ₀ Γ₁ Γm : Ctx L «C») : Γ₀.A = Γm.A → Γ₁.A = Γm.A → (tail i «u» Body.Slide
    cap 1 2 F Γ₀.b i F Γ₁.b i <| Γm.b i) → Γm.price + Γm.price ≤ Γ₀.price + Γ₁.price :=
  by
  intro e₀ e₁ h
  simp  [price,e₀,e₁,← Asymptotic.mk_add]
  apply Asymptotic.mk_mono
  filter_upwards [Γ₀.sep, Γ₁.sep, Γm.sep, h] with i h₀ h₁ hm hi
  linarith [Costs.cost_slide F Γm.A i hi (by norm_num) h₀ h₁ hm]

theorem slide_mid_shift {K «X» } (b : Body K «X») s :
    b.Slide cap 1 2 F b.shift B s s F b.shift s := by
  simpa [← two_smul ℝ] using Body.Slide.refl (t := 1/2) b |>.shift 0 <| s+s

theorem Ctx.price_shift_double (Γ : Ctx L «C») s :
    V Γ.shift s price + V Γ.shift s price =
      Γ.price + V Γ.shift B s s price := by
  rw [← shift_shift, price_shift <| Γ.shift s, price_shift]
  simp
  abel

/-! ### Saturation high up -/

theorem Raw.exists_high_var «P» (I : ι → Sector) :
    ∃ t : ι → ℝ, ∀ ⦃«C» ⦄ [Finite.Each «C»] [Nonempty.Each «C»]
      ⦃Γ : Ctx L «C»⦄ ⦃x : Q i «C» i → «X» i ⦄, (tail i «u» V Γ.A i Typed F I i <| x i) →
      Γ.At (Real.coneUp <| t ·) x → Γ.Supplies «P» x := by
  let mk «S» hS := P.valid.weak.taps.choice
  choose t ht using ν i isCompact_Icc (a := (I i).lo) (b := (I i).hi) |>.bddAbove_image V
      continuous_topTemp F «S» i continuousOn
  use t, fun _ _ _ Γ x hx ha => Ctx.Occurs.supplies receipt _ G Γ.local_const P.B 0 J
  apply (ha.free_taps_of_at hx F Eventually.of_forall fun i r hr a ha =>
      by simpa using r.le_topTemp ha R ht i receipt r hr rfl).mono
  filter_upwards [hS] with i hi
  apply V hi.bodyComap_mono _ trans
  simp
  exact PriceModel.bodyView_mono _ k by tauto
namespace Ctx

theorem supplies_shift_up (Γ : Ctx ..) («P» : Raw L «X») (x : Q i «C» i → «X» i) :
    ∀ᶠ t : ι → ℝ in atTop, Γ.shift (Real.coneUp <| t ·)|>.Supplies «P» x := by
  let mk I hI := env_i_exists Γ.A
  let mk s hs := P.exists_high_var I
  let mk r hr := Γ.exists_at
  filter_upwards [eventually_ge_atTop _] with t ht
  apply hs (Eventually.of_forall (by tauto))
  exact (at_shift.mpr w hr.cool Eventually.of_forall μ i _ by simpa using sub_le_comm.mp ht i).map x

/-! ### Decoupling

Translate upward the second of two independent contexts. We claim that
the increment on any value, involving both assignments, cannot increase.
-/

theorem inc_prod_shift_le (Γ : Ctx ..) Δ («P» : Raw L «X») (z : Q i «C» i × D i → «X» i)
    {t : ι → ℝ} : Z t → V Γ.prod F Δ.shift (Real.coneUp <| t ·) inc «P» z ≤ V Γ.prod Δ inc «P» z :=
        by
  intro ht
  let «G» (s : ι → ℝ) := Γ.prod <| Δ.shift (Real.coneUp <| s ·)
  have : «G» 0 = Γ.prod Δ
  simp [«G», ← Pi.zero_def]
  rw [← this]
  apply ht.ray_bound _ _ <| by
    let mk I hI := env_i_exists V Γ.prod Δ A
    let mk s hs := P.exists_high_var I
    let Γ' := Γ.more ν i PriceModel.bodyTap _ w Real.coneUp s i id
    use Γ'.price - Γ.price
    let mk r hr := Δ.exists_at
    filter_upwards [eventually_ge_atTop _] with t ht
    have ht : (Δ.shift (Real.coneUp <| t ·)).At (Real.coneUp <| s
        ·) k id := at_shift.mpr w hr.cool Eventually.of_forall μ i _ by
        simpa using sub_le_comm.mp ht i
    let := Δ.shift (Real.coneUp <| t ·)
    apply X sub_le_sub G sub_le_sub (Eq.price_mono rfl
        <| Eventually.of_forall k add_le_add G LE.le.bodyComap_mono G add_le_add G
            LE.le.bodyComap_mono Res
        Body.le_add _ le_rfl _
          le_rfl : (Γ.prod this |>.att ..).price ≤
              X V Γ'.prod this att «P» z price) le_rfl le_rfl trans
    rw [← zero_add <| Γ'.price - _, ← (hs (Eventually.of_forall (by tauto))
        <| V V (at_body <| Eventually.of_forall k by
           simp
            [Γ',add_assoc]: Γ'.At _ k id).ext F Γ'.prod_ext_left this pair w ht.ext
            Γ'.prod_ext_right this map z :
              Γ'.prod this |>.Supplies «P» z).inc, inc, price_prod,
            price_prod]
    apply le_of_eq
    abel
  let cost {«E» } [Finite.Each «E»] [Nonempty.Each «E»]
      (Θ : Ctx L «E») i := Θ.b i |>.cost <| Θ.A i
  use μ i r cost G V «G» r att «P» z i -
    cost F «G» r i - cost P.seed i
  tauto
  intro s _
  simp [← Pi.zero_def, up_add]
  simp only [inc, price_prod, sub_add_sub_comm]
  apply sub_le_sub _ le_rfl
  apply sub_le_sub
  apply price_mid
  rfl
  rfl
  exact Eventually.of_forall ν i (Body.Slide.refl _ |>.add
      <| slide_mid_shift .. |>.comap _).comap _ |>.add
      <| Body.Slide.refl _
  simp [add_add_add_comm, price_shift_double]
  exact le_rfl

theorem inc_nonneg (Γ : Ctx ..) («P» : Raw L «X») (x : Q i «C» i → «X» i) : Z Γ.inc «P» x := by
  let receipt t ht «k» := (eventually_ge_atTop 0 |>.and <| Γ.supplies_shift_up «P» x).exists
  have := Γ.inc_prod_shift_le Γ «P» (μ i p x i p.2) ht
  rwa [inc_prod_right .., inc_prod_right .., k.inc] at this

/-! ### Products of raw probes -/

@[simps]

def pi {κ} [Fintype κ] {«C»: κ → ι → Type} [Q j Q i Finite <| «C» j i] [Q j Q i Nonempty
    <| «C» j i]
    (Γ : Q j Ctx L <| «C» j) : Ctx L ν i Q j «C» j i where
  A i := Function.Each.envPi ν j Γ j |>.A i
  b i := S j V V Γ j b i comap _
  sep := (eventually_all.mpr (Γ · |>.sep)).mono k Body.sep_pi
end Ctx

theorem Ctx.price_pi {κ } [Fintype κ] {«C» : κ → ι → Type}
    [Q j Q i Finite <| «C» j i] [Q j Q i Nonempty <| «C» j i]
    (Γ : Q j Ctx L <| «C» j) : V Ctx.pi Γ price = S j V Γ j price := by
  unfold price
  rw [← Asymptotic.mk_sum]
  exact Asymptotic.mk_congr <| (eventually_all.mpr (Γ · |>.sep)).mono k Costs.cost_pi _

variable {b : Q i Body F L.lab i F «X» i}
  (h : L.probeCalculusValid b)

theorem Raw.seed_price_ofBody : h.rawOfBody.seed.price = 0 := by
  apply Asymptotic.mk_congr
  filter_upwards [h.weak.const (Y := Unit) 0] with i hi
  rw [(by
    simp
    assumption : (Series.probeCalculusValid.rawOfBody h).seed.b i = 0), ← Body.tap_const  (y := ())]
  exact Costs.cost_tap_zero ..

theorem Ctx.inc_ofBody (Γ : Ctx ..) (h : L.probeCalculusValid b) (x : Q i «C» i → «X» i) :
    Γ.inc h.rawOfBody x =
      (Γ.more ν i b i |>.comap <| x i).price - Γ.price := by
  rw [inc, (⟨Eventually.of_forall k k by simp,
     Eventually.of_forall k by
       simp
       rfl⟩ : (Γ.more ν i b i |>.comap _).Iso G Γ.att h.rawOfBody x k Equiv.prodPUnit _) |>.price,
           Raw.seed_price_ofBody, sub_zero]

theorem Ctx.supplies_tap : Γ.Supplies F Raw.tap s x ↔ Γ.At s x := by
  simp [Supplies, inc_ofBody, Free, sub_eq_zero, Body.comap_comap, Function.comp_def, At]

theorem Raw.seed_price_prod («P» : Raw L «X») («Q» : Raw L Y) :
    (P.prod «Q»).seed.price = P.seed.price + Q.seed.price := by
  rw [(by
    ext <;> simp
    rfl : V P.prod «Q» seed = P.seed.prod Q.seed), Ctx.price_prod]

theorem Ctx.inc_prod (Γ : Ctx ..) «P» («Q» : Raw L Y)
    (x : Q i «C» i → «X» i) (y : Q i «C» i → Y i) :
    Γ.inc F P.prod «Q» (μ i c (x i c,y i c)) =
      Γ.inc «P» x + X Γ.att «P» x inc «Q» μ i p y i p.1 := by
  unfold inc
  rw [(⟨Eventually.of_forall k k k k and_assoc,
     Eventually.of_forall k by
       simp
       exact add_assoc ..⟩ : (Γ.att F P.prod «Q» μ i c (x i c, y i c)).Iso
      _
      k Equiv.prodAssoc ..).price, Raw.seed_price_prod]
  abel

variable {κ} [Fintype κ] {«X» : κ → ι → Type}
    [Q j Q i Finite G «X» j i] [Q j Q i AddCommGroup G «X» j i]

theorem Raw.seed_price_pi («P» : Q j Raw L <| «X» j) :
    (Raw.pi «P»).seed.price = S j («P» j).seed.price := by
  rw [(by
    ext <;> simp
    rfl : V Raw.pi «P» seed = Ctx.pi («P» · |>.seed)), Ctx.price_pi]

end
open Classical
section

variable {ι } {«u» : Ultrafilter ι} {L : Series «u»}
  {«X» «C» : ι → Type} [Finite.Each «C»] [Nonempty.Each «C»]
namespace Saturation
variable  {Tag : Type 1}

inductive Address (Args : Tag → ι → Type)
  | root
  | fresh (r : ℕ) tag n (f : Q i (n.Fin → ℕ) → Args tag i)
      (children : Fin n → Address Args)
abbrev _root_.Function.saturationSample (Args : Tag → ι → Type) := Address Args → ℕ
variable {Args : Tag → ι → Type}

def Address.nonce : Address Args → ℕ
  | .root => 0
  | .fresh r .. => r

def Address.request : Address Args → Option (Σ tag, Q i Args.saturationSample → Args tag i)
  | .root => none
  | .fresh _ tag _ f children => some mk tag μ i ω f i <| ω ∘ children

/-- Projection of the sample space onto one chart. -/
structure Projection (Args : Tag → ι → Type) («C» : ι → Type) where
  map : Q i Args.saturationSample → «C» i
  surj : Q i Function.Surjective <| map i
  supp : Finset <| Address Args
  dep : ∀ i ⦃ω ω'⦄, Set.EqOn ω ω' supp → map i ω = map i ω'
variable {«C» : ι → Type} (p : Projection Args «C»)

variable (Y : ι → Type) [Finite.Each Y] [Nonempty.Each Y]

/-- Use an address as a variable (via a surjection from ℕ). -/
def letter a  i (ω : Args.saturationSample)  :=
  V exists_surjective_nat F Y i choose <| ω a

/-- The root projection. -/
def Projection.root : Projection Args Y where
  map := letter Y .root
  surj i y := by
    let mk r hr := exists_surjective_nat _ |>.choose_spec y
    tauto
  supp := {.root}
  dep i _ _ e := congrArg V exists_surjective_nat _ choose w e Finset.mem_singleton_self _

/-- Add a fresh variable to the chart projection. -/
def Projection.fresh a (ha : a ∉ p.supp) :
    Projection Args ν i «C» i × Y i where
  map i ω := (p.map i ω, letter ..)
  surj i z := by
    obtain ⟨ω,hω⟩ := p.surj ..
    let mk r hr := exists_surjective_nat _ |>.choose_spec z.2
    use Function.update ω a r, Prod.ext F X p.dep i J trans hω J
    intro _ hk
    apply Function.update_of_ne
    rintro rfl; contradiction
    simpa  [letter]
  supp := insert a p.supp
  dep i _ _ e := Prod.ext (p.dep i μ _ h e h.mem_insert_of_mem) G congrArg V exists_surjective_nat
      _ choose F e Res Finset.mem_insert_self
end Saturation
/-! ### Charts and one-step extensions -/
namespace Saturation
/-- Tag of a witness request: a raw probe. -/
structure Tag (L : Series «u») where
  «X» : ι → Type
  [fin : Finite.Each «X»] [grp : AddCommGroup.Each «X»]
  probe : Raw L «X»
attribute [instance] Tag.fin Tag.grp
abbrev _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.Args (L : Series «u») : Tag L → ι → Type
    := Tag.X
end Saturation
abbrev _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.Samples (L : Series «u») :=
    L.Args.saturationSample
namespace Saturation
/-- Chart: context plus projection of the samples. -/
structure Chart (L : Series «u») where
  «C» : ι → Type
  [fin : Finite.Each «C»] [ne : Nonempty.Each «C»]
  ctx : Ctx L «C»
  proj : Projection L.Args «C»
attribute [instance] Chart.fin Chart.ne

structure Edge (c : Chart L) where
  tag : Tag L
  x : Q i c.C i → tag.X i
  supplies : c.ctx.Supplies tag.probe x
  addr : Address _
  fresh : addr ∉ c.proj.supp
  request : addr.request = some mk tag μ i ω x i <| c.proj.map i ω
variable {c   : Chart L}

theorem _root_.Eq.addr_injective : Function.Injective <| Edge.addr (c := c) := by
  rintro ⟨t,x,_,a,_,hx⟩ ⟨t',x',_,a',_,hx'⟩ h
  obtain rfl : a = a' := h
  obtain ⟨rfl,hx⟩ := Sigma.mk.inj w Option.some.inj hx.symm.trans hx'

  obtain rfl : x = x' := by
    funext i b
    obtain ⟨ω,rfl⟩ := c.proj.surj i b
    exact G congrFun F eq_of_heq hx i ω
  rfl

def Edge.target (f : Edge c) : Chart L where
  «C» i := c.C i × f.tag.probe.Y i
  ctx := c.ctx.att f.tag.probe f.x
  proj := c.proj.fresh f.tag.probe.Y f.addr f.fresh

structure Iso (c d : Chart L) where
  e : Q i d.C i ≃ c.C i
  ctx : c.ctx.Iso d.ctx e
  map : Q i Q ω e i G d.proj.map i ω = c.proj.map i ω
  supp : c.proj.supp = d.proj.supp

inductive Step c : Chart L → Prop
  | iso {d : Chart L} : Iso c d → Step c d
  | edge (f : Edge c) : Step c f.target

instance : Preorder <| Chart L where
  le := Relation.ReflTransGen Step
  le_refl _ := .refl
  le_trans _ _ _ := Relation.ReflTransGen.trans
end Saturation

/-! ### Values in saturated worlds -/
open Saturation
namespace Saturation.Chart
variable (c : Chart L)
def sectionMap i (t : c.C i) : L.Samples := c.proj.surj i t |>.choose

@[simp] theorem map_sectionMap i t :
    c.proj.map i G c.sectionMap i t = t := c.proj.surj .. |>.choose_spec

/-- Evaluate a world value in chart coordinates. -/
def eval (x : Q i L.Samples → «X» i) i t   :=
  x i <| c.sectionMap i t

/-- Evaluation specializes back to the original value (eventually). -/
def Recovers (x : Q i L.Samples → «X» i)  :=
  tail i «u» Q ω c.eval x i G c.proj.map i ω = x i ω

/-- Lift a chart value to the sample space. -/
def lift (x : Q i c.C i → «X» i) i (ω : L.Samples)  := x i <| c.proj.map i ω
end Saturation.Chart

/-- A chart determines a saturated world. -/
structure World (L : Series «u») where
  root : Chart L
  offset : ι → Plane
namespace World
def _root_.OAI.NumberTheory.Beal.ProbeCalculus.Ctx.ofCtx (Γ : Ctx L «C») : World L := .«mk» ⟨«C»,
    Γ, Projection.root «C»⟩ 0
variable («W» : World L)
def shiftSeq (s : ι → Plane) : World L := mk W.root W.offset + s
def shift a   := W.shiftSeq k a
abbrev Ω (_W : World L) := L.Samples
abbrev Val («X» : ι → Type) := Q i W.Ω → «X» i
def _root_.OAI.NumberTheory.Beal.ProbeCalculus.Ctx.worldGeneric (Γ : Ctx L «C») : Γ.ofCtx.Val «C»
    := Γ.ofCtx.root.proj.map

/-- Filter of sufficiently large charts. -/
def charts := atTop.map (Subtype.val : Set.Ici W.root → _)
def ctx (c : Chart L)  := c.ctx.shift W.offset
def Adm (x : W.Val «X»)  := tail c W.charts c.Recovers x

/-- Both the sector test and the temperature test are preserved by
deterministic postprocessing and finite tupling. -/
def Known («k» : Sector ⊕ _) (x : W.Val «X»)  :=
  W.Adm x ∧ tail c W.charts k.elim
    (ν I W.ctx c |>.Typed I <| c.eval x) ν s W.ctx c |>.At s <| c.eval x
abbrev Typed I  (x : W.Val «X»)  := W.Known F .inl I x

def «Local» A (x : W.Val «X»)  :=
  W.Adm x ∧ tail c W.charts V W.ctx c «Local» A <| c.eval x
abbrev AtSeq s  (x : W.Val «X»)  := W.Known F .inr s x
abbrev At a  (x : W.Val «X»)  := W.AtSeq (k a) x

def Assigns A (x : W.Val «X»)  :=
  W.Adm x ∧ tail c W.charts V W.ctx c Assigns A <| c.eval x

def Supplies [Finite.Each «X»] [AddCommGroup.Each «X»]
    («W» : World L) («P» : Raw L «X») x   :=
  W.Adm x ∧ tail c W.charts V W.ctx c Supplies «P» <| c.eval x

/-- A body is free on a given value (occurrence). -/
def Free (b : Q i Body F L.lab i <| «X» i) x   :=
  W.Adm x ∧ tail c W.charts V W.ctx c Free ν i b i |>.comap <| c.eval x i
end World
/-! ### Confluence -/
namespace Saturation
variable {c d e : Chart L}

/-- Edge following an isomorphism. -/
def Edge.transport : Edge c → Iso c d → Edge d := by
  intro f h
  use f.tag, μ i t f.x i <| h.e i t, f.supplies.ext h.ctx.ext, f.addr, h.supp ▸ f.fresh
  simpa  [h.map] using f.request

/-- Edge following a distinct edge. -/
def Edge.after (f g: Edge c) (h: f.addr ≠ g.addr): Edge g.target:= .«mk» f.tag _ F f.supplies.ext
    Res c.ctx.att_ext f.addr (ν m f.fresh <| Finset.mem_insert.mp m |>.resolve_left h)
    f.request

instance (c : Chart L) : IsDirectedOrder <| Set.Ici c := by
  constructor
  intro ⟨d, hd⟩ mk e he
  have aux : E «k» d ≤ «k» ∧ e ≤ «k»
  apply Relation.church_rosser  _ hd he
  rintro c d e hd (h | g)
  use d, .refl, .«tail» w .single .iso ⟨_, h.ctx.symm,
    μ i ω h.e i |>.symm_apply_eq.mpr (h.map ..).symm, h.supp.symm⟩ hd
  rcases hd with h | f
  exact receipt _ w .single .edge _ .single <| .iso (⟨_, h.ctx.att ..,
      μ i ω Prod.ext Res h.map rfl,
          congrArg F insert g.addr h.supp⟩ : Iso g.target V g.transport h target)
  by_cases h : f.addr = g.addr
  obtain rfl := h.addr_injective
  tauto
  exact receipt _ w .single .edge G g.after f F Ne.symm h .«tail» w .single .edge G f.after g h
      <| .iso ⟨_,c.ctx.att_swap ..,k k rfl,
      Finset.insert_comm ..⟩
  let receipt «k» hdk hek := aux
  use mk «k» hd.le_trans hdk, hdk, hek
end Saturation
namespace World
instance («W» : World L) : W.charts.NeBot := by unfold charts; infer_instance
variable {«W» : World L}

theorem _root_.LE.le.eventually_ge {c } (hc : W.root ≤ c) : tail d W.charts c ≤ d :=
  eventually_ge_atTop (.«mk» c hc : Set.Ici W.root)
theorem eventually_root_le («W» : World L) : tail c W.charts W.root ≤ c := le_rfl.eventually_ge
end World
end

variable {ι «u»} {L : Series «u»}
  {«X» Y «Z» : ι → Type}
  {A : Env.Each «X»} {«B» : Env.Each Y}
  {«C» : ι → Type} [Finite.Each «C»] [Nonempty.Each «C»]
  {I «J»}
  {«W» : World L} {a b s t}
  {x x' : W.Val «X»} {y : W.Val Y}
open Saturation
namespace World
section
variable (hx : W.Adm x)
include hx

theorem Adm.map (f : Q i «X» i → Y i) : W.Adm μ i «w» f i <| x i «w» :=
  hx.mono μ _ hc hc.mono (by simp [Chart.eval]; grind)

theorem Adm.pair : W.Adm y → W.Adm μ i «w» (x i «w», y i «w») := ν hy hx.and hy |>.mono μ _ hc
    hc.1.and hc.2 |>.mono names _ h ω Prod.ext F h.1 ω <| h.2 ω
end

theorem adm_pi {κ : Type} [Finite κ] {«X» : κ → ι → Type} {x : W.Val ν i Q j «X» j i} :
    W.Adm x ↔ Q j W.Adm μ i «w» x i «w» j :=
  ⟨μ h j h.map μ _ x x j,
   ν h eventually_all.mpr h |>.mono μ _ hc eventually_all.mpr hc |>.mono names _ h ω funext ν j h
       ..⟩

theorem Local.map (hx : W.Local A x) {f : Q i «X» i → Y i}
    (hf : tail i «u» V A i «Local» F «B» i <| f i) : W.Local «B» μ i «w» f i <| x i «w» :=
  mk F hx.1.map _ hx.2.mono μ _ hc hc.and hf |>.mono (by tauto)

theorem local_prod {z } :
    W.Local (ν i A i |>.prod <| «B» i) z ↔
      W.Local A μ i «w» z i «w» |>.1 ∧ W.Local «B» μ i «w» z i «w» |>.2 := by
  use ν h mk (h.map <| .of_forall k Env.local_fst) h.map <| .of_forall k Env.local_snd
  intro receipt ⟨hx, hx'⟩ hy hy'
  use hx.pair hy,hx'.and hy' |>.mono μ _ hc hc.1.and hc.2 |>.mono (by tauto)

theorem local_pi {κ } [Finite κ] {«X» : κ → ι → Type}
    {A : Q j Q i Env _} {x : W.Val ν i Q j «X» ..} :
    W.Local (ν i Function.Each.envPi ν j A ..) x ↔
      Q j W.Local F A j μ i «w» x i «w» j := by
  use μ h j h.map <| .of_forall k k k k ν r r j
  intro h
  use adm_pi.mpr (h · |>.1),eventually_all.mpr
      (h · |>.2) |>.mono μ _ hc eventually_all.mpr hc |>.mono (by tauto)

theorem local_atom : W.Local (ν i Env.atom I _) x ↔ W.Typed I x := by
  simp [«Local»,  Known, Ctx.Local, Ctx.Typed]

theorem Typed.mono : W.Typed I x → I ≤ «J» → W.Typed «J» x :=
  μ hx h mk hx.1 hx.2.mono μ _ hc hc.mono μ _ hi hi.mono h

theorem typed_const («W» : World L) I (f : Q i «X» i) : W.Typed I μ i _ f i :=
  local_atom.mp mk (.of_forall k .of_forall k k rfl) .of_forall k Ctx.local_const ..
variable {«k»}
section
variable (hx : W.Known «k» x)
include hx

theorem Known.of_factors (h : tail i «u» Q «w» Q v x i «w» = x i v → y i «w» = y i v) :
    W.Known «k» y := by
  use hx.1.mono μ _ hc V hc.and h mono (by tauto), hx.2.mono μ _ hc J
  cases «k»
  exact hc.and h |>.mono (by tauto)
  exact hc.mono F h.mono μ _ h P Body.tap_mono (by tauto)

theorem Known.congr (h : tail i «u» x i = x' i) : W.Known «k» x' :=
  hx.of_factors <| h.mono (by simp_all)

theorem Known.map (f : Q i «X» i → Y i) : W.Known «k» μ i «w» f i <| x i «w» :=
  hx.of_factors <| by simp_all

theorem Known.pair : W.Known «k» y → W.Known «k» μ i «w» (x i «w», y i «w») := by
  intro hy
  use hx.1.pair hy.1, hx.2.and hy.2 |>.mono μ _ hc J
  cases «k»
  exact hc.1.and hc.2 |>.mono fun _ h _ _ r => Prod.ext F h.1 r <| h.2 r
  exact hc.1.pair hc.2

def Known.map₂ (hy : W.Known «k» y) (f : Q i «X» i → Y i → «Z» i) := hx.pair hy |>.map μ i z f i
    z.1 z.2
end
section
variable {κ : Type} [Finite κ] {«X» : κ → ι → Type} {x : W.Val ν i Q j «X» j i}

theorem known_pi :
    W.Known «k» x ↔ Q j W.Known «k» μ i «w» x i «w» j := by
  use μ h j h.map μ _ x x j
  intro h
  use adm_pi.mpr (h · |>.1), eventually_all.mpr (h · |>.2) |>.mono μ _ hc J
  cases «k»
  exact eventually_all.mpr hc |>.mono fun _ hi _ _ r => funext (by tauto)
  let := Fintype.ofFinite κ
  simp [Ctx.At, tap_pi .., Ctx.free_sum]
  exact hc
end

theorem Known.add [Add.Each «X»] : W.Known «k» x → W.Known «k» x' → W.Known «k» B x x' :=
  μ hx hx' hx.map₂ hx' _

theorem Known.sub [Sub.Each «X»] : W.Known «k» x → W.Known «k» x' → W.Known «k» C x x' :=
  μ hx hx' hx.map₂ hx' _

theorem Known.mul [Mul.Each «X»] : W.Known «k» x → W.Known «k» x' → W.Known «k» M x x' :=
  μ hx hx' hx.map₂ hx' _
section
variable («W» )
@[simp] theorem shiftSeq_zero : W.shiftSeq 0 = «W» := by simp [shiftSeq]
@[simp] theorem shift_zero : W.shift 0 = «W» := W.shiftSeq_zero

theorem shiftSeq_shiftSeq s t :
    V W.shiftSeq s shiftSeq t = W.shiftSeq B s t := by simp [shiftSeq, add_assoc]

theorem shift_shift a b :
    V W.shift a shift b = W.shift B a b := shiftSeq_shiftSeq ..
end
@[simp] theorem shiftSeq_typed : V W.shiftSeq s Typed I x ↔ W.Typed I x := Iff.rfl
@[simp] theorem shift_typed : V W.shift a Typed I x ↔ W.Typed I x := Iff.rfl

/-! ### Transport between charts -/

theorem assigns_iff : W.Assigns A x ↔ W.Local A x ∧ W.At 0 x := by
  simp only [Assigns, «Local»,  Known, Ctx.Assigns]
  rw [eventually_and, and_and_and_comm, and_self]; rfl
section
variable {c d : Chart L}

/-- For comparable charts, a supply-reflecting context map. -/
structure Transition (c d : Chart L) where
  f : Q i d.C i → c.C i
  map : Q i Q ω f i G d.proj.map i ω = c.proj.map i ω
  ext : c.ctx.Ext d.ctx f
  supplies {«X» : ι → Type} [Finite.Each «X»] [AddCommGroup.Each «X»]
    «P» (x : Q i c.C i → «X» i) :
    d.ctx.Supplies «P» (μ i t x i <| f i t) ↔ c.ctx.Supplies «P» x

theorem _root_.LE.le.transition : c ≤ d → Nonempty G Transition c d := by
  intro h
  induction h
  use k id, k k rfl, Ctx.ext_refl _, k k Iff.rfl
  rename_i h ih
  obtain ⟨g⟩ := ih
  obtain ⟨«k»⟩ := (by
    rcases h with h | f
    refine ⟨_, h.map, h.ctx.ext, k k ⟨ν «k» J, ν «k» k.ext h.ctx.ext⟩⟩
    simpa using k.ext h.ctx.symm.ext
    refine ⟨k Prod.fst, k k rfl, Ctx.att_ext .., μ _ _ J⟩
    refine mk J ν «k» k.ext Res Ctx.att_ext
    intro «k» D _ _ Δ f' he
    have := «k» (by
      use he.local'.mono fun _ hi _ _ _ e => mk F hi e.1 e.2
      filter_upwards [he.more] with i hi
      obtain ⟨b,hb⟩ := hi
      use b.comap Prod.fst
      simp [Edge.target,hb]
      exact add_right_comm .. : f.target.ctx.Ext (Δ.att f.tag.probe μ i d f.x i <| f' i d) μ i p
          (f' ..,p.2))
    exact f.supplies.ext he |>.inc_att .. |>.symm.trans this : Nonempty Res Transition)
  refine ⟨_, μ i ω J, g.ext.trans k.ext, J⟩
  rw [k.map, g.map]
  intro _ _ _ «P» x
  exact (k.supplies «P» μ i t x ..).trans Res g.supplies

theorem Transition.eval_lift (g : Transition ..) (x : Q i c.C i → «X» i) :
    d.eval F c.lift x = μ i t x i <| g.f i t := by
  funext
  rw [Chart.eval, Chart.lift, ← g.map, Chart.map_sectionMap]

theorem _root_.LE.le.lift_adm (hc : W.root ≤ c) (x : Q i c.C i → «X» i) : W.Adm <| c.lift x := by
  apply hc.eventually_ge.mono
  intro d hd
  obtain ⟨g⟩ := hd.transition
  rw [Chart.Recovers, g.eval_lift]
  exact .of_forall μ i ω congrArg _ Res g.map
variable {x : Q i c.C i → «X» i}
section
variable (hc : W.root ≤ c)
include hc

theorem _root_.LE.le.lift_local : V W.ctx c «Local» A x → W.Local A F c.lift x := by
  intro h
  use hc.lift_adm _, hc.eventually_ge.mono μ d hd J
  obtain ⟨g⟩ := hd.transition
  rw [g.eval_lift]
  exact h.ext <| g.ext.shift _

theorem _root_.LE.le.lift_at : V W.ctx c At s x → W.AtSeq s F c.lift x := by
  intro h
  use hc.lift_adm _, hc.eventually_ge.mono μ d hd J
  obtain ⟨g⟩ := hd.transition
  rw [g.eval_lift]
  exact h.ext <| g.ext.shift _
end
section
variable [Finite.Each «X»] [AddCommGroup.Each «X»] {«P»}

theorem ctx_supplies : V W.ctx c Supplies «P» x ↔ c.ctx.Supplies (P.shift <| -W.offset) x := by
  rw [← Ctx.supplies_shift , ctx, Ctx.shift_shift, add_neg_cancel, Ctx.shift_zero]

theorem _root_.LE.le.lift_supplies (hc : W.root ≤ c) : W.Supplies «P» F c.lift x ↔ V W.ctx c
    Supplies «P» x := by
  rw [Supplies, and_iff_right F hc.lift_adm x]
  apply Iff.trans _ <| eventually_const (f := W.charts)
  apply eventually_congr
  apply hc.eventually_ge.mono
  intro d hd
  obtain ⟨g⟩ := hd.transition
  rw [g.eval_lift, ctx_supplies, ctx_supplies, g.supplies]
end
theorem ctx_ofCtx (Γ : Ctx L «C») : Γ.ofCtx.ctx Γ.ofCtx.root = Γ := Γ.shift_zero
variable {Γ : Ctx L «C»} {x : Q i «C» i → «X» i}

theorem generic_supplies [Finite.Each «X»] [AddCommGroup.Each «X»] {«P» } :
    Γ.ofCtx.Supplies «P» (μ i ω x i G Γ.worldGeneric i ω) ↔ Γ.Supplies «P» x := by
  exact le_rfl.lift_supplies («W» := Γ.ofCtx) (x := x) |>.trans <| by rw [ctx_ofCtx]
end
/-! ### Assignments and temperature -/
section
variable («W» )

theorem at_const a (f : Q i «X» i) : W.At a μ i _ f i :=
  mk (.of_forall k .of_forall k k rfl) .of_forall ν c by
    change (W.ctx c).At _ (μ i _ f i)
    simpa [Ctx.At] using (W.ctx c).free_zero
end
section
variable (hx : W.Assigns A x)
include hx
theorem Assigns.zero : W.At 0 x := assigns_iff.mp hx
theorem Assigns.loc : W.Local A x := assigns_iff.mp hx

def Assigns.typed {f : Q i «X» i → Y i}
    (hf : tail i «u» V A i Typed I <| f i) :=
  local_atom.mp w hx.loc.map hf.mono k Env.local_atom.mpr
end

theorem assigns_atom : W.Assigns (ν i Env.atom I _) x ↔ W.Typed I x ∧ W.At 0 x := by
  rw [assigns_iff, local_atom]

theorem At.cool : W.At a x → (Q r r.temp b ≤ Real.temp r a) → W.At b x := μ hx h mk hx.1 hx.2.mono
    μ _ hc hc.cool F .of_forall h

theorem At.cool_on : W.At a x → W.Typed I x → (Local r I r.temp b ≤ r.temp a) → W.At b x := names
    hx hi h mk hx.1 hx.2.and hi.2 |>.mono μ _ hc hc.1.cool_typed hc.2 F .of_forall h

def Assigns.map (hx : W.Assigns A x) {f : Q i «X» i → Y i}
    (hf : tail i «u» V A i «Local» F «B» i <| f i) :=
  assigns_iff.mpr mk F hx.loc.map hf hx.zero.map _

theorem assigns_prod {z } :
    W.Assigns (ν i A i |>.prod <| «B» i) z ↔
      W.Assigns A μ i «w» z i «w» |>.1 ∧ W.Assigns «B» μ i «w» z i «w» |>.2 := by
  use ν h mk (h.map <| .of_forall k Env.local_fst) h.map <| .of_forall k Env.local_snd
  exact fun mk hx hy => assigns_iff.mpr ⟨local_prod.mpr mk hx.loc hy.loc, hx.zero.pair hy.zero⟩

theorem assigns_pi {κ } [Finite κ] {«X» : κ → ι → Type}
    {A : Q j Q i Env _} {x : W.Val ν i Q j «X» ..} :
    W.Assigns (ν i Function.Each.envPi ν j A ..) x ↔
      Q j W.Assigns F A j μ i «w» x i «w» j := by
  simp only [assigns_iff, local_pi, known_pi, forall_and]

theorem shiftSeq_atSeq : V W.shiftSeq t AtSeq s x ↔ W.AtSeq C s t x := by
  simp  [ Known]
  simp_rw [ctx, shiftSeq, ← Ctx.shift_shift, Ctx.at_shift]
  rfl
theorem shift_at : V W.shift b At a x ↔ W.At C a b x := shiftSeq_atSeq

theorem assigns_shift : V W.shiftSeq s Assigns A x ↔ W.Local A x ∧ W.AtSeq (-s) x := by
  rw [assigns_iff]
  simp [At, shiftSeq_atSeq, ← Pi.zero_def]
  exact k Iff.rfl

/-! ### Supply and witnesses -/
variable {b  : Q i Body F L.lab i F «X» i}

theorem free_comap {f : Q i Y i → «X» i} :
    W.Free (ν i b i |>.comap <| f i) y ↔
      W.Adm y ∧ W.Free b μ i «w» f i <| y i «w» := by
  simp only [Free, Body.comap_comap]
  use ν h receipt h.1 F h.1.map f h.2, by tauto

variable [Finite.Each «X»] [AddCommGroup.Each «X»]
  [Finite.Each Y] [AddCommGroup.Each Y]
  {«P» «Q»}
variable (h : W.Supplies «P» x)

def Supplies.congr (he : tail i «u» x i = x' i) : W.Supplies «P» x' :=
  ⟨h.1.mono μ _ hc V hc.and he mono (by simp [Chart.eval]; grind), h.2.mono μ _ hc fun D _ _ Δ f e
      => by
    refine Eq.trans J (hc e)
    exact congrArg₂ HSub.hSub (congrArg₂ HSub.hSub (Eq.price_congr rfl <| he.mono
        (by simp_all [Chart.eval])) rfl) rfl⟩

def Supplies.neg : W.Supplies «P» <| -x :=
  mk F h.1.map _ h.2.mono μ _ hc hc.neg

def Supplies.add (h' : W.Supplies «P» x') : W.Supplies «P» <| x+x' :=
  ⟨h.1.pair h'.1 |>.map μ _ z z.1 + z.2,
    h.2.and h'.2 |>.mono μ _ hc fun D _ _ Δ f e => V hc.1.ext e inc_add _ R V hc.2.ext e inc⟩

theorem supplies_shift : V W.shiftSeq s Supplies F P.shift s x ↔ W.Supplies «P» x := by
  unfold Supplies
  simp_rw [ctx, shiftSeq, ← Ctx.shift_shift, Ctx.supplies_shift]
  rfl

theorem supplies_tap : W.Supplies F Raw.tap s x ↔ W.AtSeq s x := by
  simp [Supplies,  Known, Ctx.supplies_tap]

theorem supplies_prod :
    W.Supplies F P.prod «Q» (μ i «w» (x i «w», y i «w»)) ↔
      W.Supplies «P» x ∧ W.Supplies «Q» y := by
  unfold Supplies
  rw [and_and_and_comm, ← eventually_and]
  refine and_congr ⟨ν h ⟨h.map k Prod.fst, h.map k Prod.snd⟩, ν h h.1.pair h.2⟩ w eventually_congr
      .of_forall ν c J
  open Ctx in
  constructor
  · intro h
    constructor <;> intro D _ _ Δ f e <;> have a := h e <;> rw [Ctx.inc_prod ..] at a
    swap
    erw [P P inc_swap μ i d c.eval y i (f i d)] at a
    all_goals exact add_eq_zero_iff_of_nonneg F P inc_nonneg _ F P inc_nonneg _ a |>.1
  intro h D _ _ Δ f e
  erw [Ctx.inc_prod ..,
      h.1.ext e |>.inc, h.1.ext e |>.inc_att _ μ i d c.eval y i (f i d), h.2.ext e |>.inc, add_zero]

def Supplies.eval {c } : W.root ≤ c → c.Recovers x → V W.ctx c Supplies «P»
    F c.eval x :=
  μ hc r hc.lift_supplies.mp w h.congr r.mono μ _ hi funext hi |>.symm

/-- Saturation: supply is equivalent to occurrence, with an actual seed value as witness. -/
theorem supplies_iff :
    W.Supplies «P» x ↔ E y W.Local P.B y ∧
      W.Free P.b μ i «w» (x i «w», y i «w») := by
  constructor
  intro h
  let receipt c hc r := W.eventually_root_le.and h.1 |>.exists
  -- Attach in the original coordinate frame.
  let := P.shift <| -W.offset
  obtain ⟨p,hp,hmap⟩ := (by
    have h := ctx_supplies.mp <| h.eval hc r
    let p := c.proj
    let mk n hn := Infinite.exists_notMem_finset <| p.supp.image Address.nonce
    let e := Fintype.equivFin p.supp |>.symm
    let g := Subtype.val ∘ e
    let t : Tag L := .«mk» «X» this
    refine receipt _ w Relation.ReflTransGen.single Step.edge ⟨t,_,h,
      Address.fresh n t _ (μ i y c.eval x i G p.map i G g.extend y 0) g, hn ∘ F
          Finset.mem_image_of_mem _,J⟩ k k rfl
    rw [Address.request]
    congr
    funext
    apply congrArg _
    apply p.dep
    intro a ha
    rw [← show g (e.symm mk a ha) = a by simp [g]]
    exact Subtype.val_injective.comp e.injective |>.extend_apply .. :
        E p c ≤ .«mk» _ G c.ctx.att this _ p ∧       Q i Q ω (p.map i ω).1 =
            c.proj.map i ω)
  let d : Chart L := .«mk» _ G c.ctx.att this F c.eval x p
  have hd : W.root ≤ d := hc.trans hp
  let : Q i d.C i → «X» i := μ i t c.eval x i t.1
  let receipt y hy hf := (by
    let receipt y hy hf := c.ctx.occurs_att (P.shift (-W.offset)) (c.eval x)
    use y, hy
    rw [← Ctx.free_shift, ctx, Ctx.shift_shift, add_neg_cancel, Ctx.shift_zero]
    simpa using hf : W.ctx d |>.Occurs «P» this)
  use d.lift y, hd.lift_local hy, h.1.pair F hd.lift_adm y, hd.eventually_ge.mono μ z hz J
  obtain ⟨g⟩ := hz.transition
  apply V hf.ext F g.ext.shift W.offset congr
  filter_upwards [r] with i hi
  have hi : d.lift this i = x i := funext (X congrArg _ Res hmap trans <| hi ·)
  simp
  apply congrArg _
  funext
  simp  [Chart.eval, ← hi, Chart.lift, ← g.map]
  intro receipt y hy hf
  use hf.1.map k Prod.fst, hy.2.and hf.2 |>.mono μ _ hc Ctx.Occurs.supplies receipt _ hc.1 hc.2

theorem supplies_pi {κ } [Fintype κ] {«X» : κ → ι → Type}
    [Q j Q i Finite <| «X» j i] [Q j Q i AddCommGroup <| «X» j i]
    {«P» } {x : W.Val ν i Q j «X» j i} :
    W.Supplies F Raw.pi «P» x ↔ Q j W.Supplies F «P» j μ i «w» x i «w» j := by
  have aux {b : κ → Q i Body ..} {x : W.Val _} :
    W.Free (S j b j ·) x ↔ W.Adm x ∧ Q j W.Free F b j x
  simp [Free, Body.comap_sum, Ctx.free_sum, eventually_all]
  simp_all
  simp_rw [supplies_iff]
  constructor
  exact μ ⟨y, hy, hf⟩ j  receipt _ G local_pi.mp hy j free_comap.mp <| aux.mp hf |>.2 j
  intro h
  choose y hy hf using h
  have had := adm_pi (x := x).mpr ν j (hf j).1.map k Prod.fst
  have  := local_pi.mpr hy
  have := had.pair this.1
  exact receipt _ (local_pi.mpr hy) aux.mpr mk this ν j free_comap.mpr mk this hf j
