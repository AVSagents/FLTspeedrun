module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Beal.ProbeCalculus.Constructors
@[expose] public noncomputable section
namespace OAI.NumberTheory.Beal.ProbeCalculus
open OAI.NumberTheory.Beal.Cone Filter
variable {ι : Type} {u : Ultrafilter ι} {L : Series u} {X Y Z : ι → Type}
variable {C : ι → Type} [∀ i, Finite (C i)] [∀ i, Nonempty (C i)]
variable {D : ι → Type} [∀ i, Finite (D i)] [∀ i, Nonempty (D i)]
section
variable {Γ : Ctx L C} {Δ : Ctx L D} {s t : ι → Plane}
variable {f : ∀ i, D i → C i} {e : ∀ i, D i ≃ C i}
variable {x x' : ∀ i, C i → X i} {y : ∀ i, C i → Y i}
/-- Swap the last two factors. -/
def swap3 (A B C : Type) : (A × B) × C ≃ (A × C) × B where
  toFun x := ((x.1.1,x.2),x.1.2)
  invFun y := ((y.1.1,y.2),y.1.2)
  left_inv _ := rfl
  right_inv _ := rfl

variable [∀ i, Finite (X i)] [∀ i, AddCommGroup (X i)] [∀ i, Finite (Y i)]
variable [∀ i, AddCommGroup (Y i)] {P : Raw L X} {Q : Raw L Y}


theorem Raw.shift_zero (P : Raw L X) : P.shift 0 = P := by simp [shift]
section
variable (P : Raw L X) (s : ι → Plane)
theorem Raw.shift_shift s t : (P.shift s).shift t = P.shift (s+t) := by
  simp

theorem Raw.seed_shift : (P.shift s).seed = P.seed.shift s :=
  Ctx.ext rfl (funext fun _ => Body.comap_shift ..)
end

namespace Ctx
theorem att_ext (Γ : Ctx L C) (P : Raw L X) (x : ∀ i, C i → X i) :
    Γ.Ext (Γ.att P x) (fun _ => Prod.fst) :=
  ⟨Eventually.of_forall fun _ => Env.local_fst,
    Eventually.of_forall fun _ => ⟨_,rfl⟩⟩

theorem Ext.att (h : Γ.Ext Δ f) (P : Raw L X) (x : ∀ i, C i → X i) :
    (Γ.att P x).Ext (Δ.att P (fun i d => x i (f i d)))
      (fun i p => (f i p.1,p.2)) where
  local' := h.local'.mono fun _ hi _ _ _ e => ⟨hi e.1, e.2⟩
  more := by
    filter_upwards [h.more] with i hi
    obtain ⟨b,hb⟩ := hi
    refine ⟨b.comap Prod.fst, ?_⟩
    simp only [att_b,hb,Body.comap_add,Body.comap_comap]
    exact add_right_comm ..

theorem Iso.att (h : Γ.Iso Δ e) (P : Raw L X) (x : ∀ i, C i → X i) :
    (Γ.att P x).Iso (Δ.att P (fun i d => x i (e i d)))
      (fun i => (e i).prodCongr (Equiv.refl _)) where
  env := h.env.mono fun _ hi _ _ _ => and_congr (hi ..) Iff.rfl
  body := h.body.mono fun _ hi => by
    simp only [att_b,hi,Body.comap_add,Body.comap_comap]
    rfl

theorem att_swap (Γ : Ctx L C)
    (P : Raw L X) (Q : Raw L Y) (x : ∀ i, C i → X i) (y : ∀ i, C i → Y i) :
    ((Γ.att P x).att Q (fun i p => y i p.1)).Iso
      ((Γ.att Q y).att P (fun i p => x i p.1))
      (fun _ => swap3 ..) where
  env := Eventually.of_forall fun _ _ _ _ => and_right_comm
  body := Eventually.of_forall fun _ => by
    simp only [att_b,Body.comap_add,Body.comap_comap]
    exact add_right_comm ..

theorem inc_congr (Γ : Ctx ..) (P : Raw L X) (k : ∀ᶠ i in u, x i = x' i) :
    Γ.inc P x = Γ.inc P x' := by
  unfold inc
  rw [(price_congr rfl <| k.mono fun _ hi => by simp [att_b,hi] : (Γ.att P x).price = (Γ.att P
    x').price)]

theorem Supplies.inc (h : Γ.Supplies P x) : Γ.inc P x = 0 := h (ext_refl Γ)
theorem Supplies.ext (h : Γ.Supplies P x) (k : Γ.Ext Δ f) : Δ.Supplies P (fun i d => x i (f i d)) :=
  fun _ _ _ _ _ e => h (k.trans e)
theorem Supplies.congr : Γ.Supplies P x → (∀ᶠ i in u, x i = x' i) → Γ.Supplies P x' := fun h k D _
  _ Δ f he => (inc_congr _ _ <| k.mono fun _ hi => by simp [hi]).trans <| h he

theorem Occurs.ext (h : Γ.Occurs P x) (k : Γ.Ext Δ f) : Δ.Occurs P (fun i d => x i (f i d)) := by
  obtain ⟨y,hy,hf⟩ := h
  exact ⟨_,hy.ext k,by simpa only [Body.comap_comap, Function.comp_def] using hf.ext k⟩

theorem Iso.supplies (h : Γ.Iso Δ e) : Δ.Supplies P (fun i d => x i (e i d)) ↔ Γ.Supplies P x :=
    ⟨fun k => (by simpa using k.ext h.symm.ext), fun k => k.ext h.ext⟩

theorem prod_att_right (Γ : Ctx L C) (Δ : Ctx L D) (P : Raw L X) x :
    (Γ.prod (Δ.att P x)).Iso ((Γ.prod Δ).att P (fun i p => x i p.2))
      (fun _ => Equiv.prodAssoc ..) where
  env := Eventually.of_forall fun _ _ _ _ => and_assoc
  body := Eventually.of_forall fun _ => by
    simp only [att_b,prod_b,Body.comap_add,Body.comap_comap]
    exact add_assoc ..

theorem att_zero (Γ : Ctx L C) (P : Raw L X) : Γ.att P 0 = Γ.prod P.seed := by
  refine Ctx.ext rfl ?_
  funext i
  simp only [att_b,prod_b,Raw.seed_b,Body.comap_comap]
  rfl

theorem shift_att (Γ : Ctx ..) (P : Raw L X) (x : ∀ i, C i → X i) s :
    (Γ.att P x).shift s = (Γ.shift s).att (P.shift s) x := by
  refine Ctx.ext rfl ?_
  funext
  simp

theorem inc_shift (Γ : Ctx ..) (P : Raw L X) (x : ∀ i, C i → X i) s :
    (Γ.shift s).inc (P.shift s) x = Γ.inc P x := by
  simp only [inc, ← shift_att, Raw.seed_shift, price_shift, price_shift, price_shift,
      (funext fun i =>
    drift_prod (L.lab i) .. :
      (fun i => ((Γ.att ..).A i).drift _) =
      fun i => (Γ.A i).drift _ + (P.seed.A i).drift _), Asymptotic.mk_add]
  abel

theorem supplies_shift : (Γ.shift s).Supplies (P.shift s) x ↔ Γ.Supplies P x := by
  constructor
  · intro h D _ _ Δ f he
    rw [← inc_shift _ _ _ s]
    exact h (he.shift s)
  · intro h D _ _ Δ f he
    have he' : Γ.Ext (Δ.shift (-s)) f := by simpa [shift_shift] using he.shift (-s)
    rw [← inc_shift _ _ _ (-s), Raw.shift_shift, add_neg_cancel, Raw.shift_zero]
    exact h he'

theorem occurs_shift : (Γ.shift s).Occurs (P.shift s) x ↔ Γ.Occurs P x :=
    exists_congr fun y => and_congr Iff.rfl (by simp [free_shift, Raw.shift])

theorem Iso.inc (h : Γ.Iso Δ e) (P : Raw L X) (x : ∀ i, C i → X i) :
    Δ.inc P (fun i d => x i (e i d)) = Γ.inc P x := by
  simp only [Ctx.inc, (h.att P x).price,h.price]

theorem inc_prod_right (Γ : Ctx L C) Δ P
    (x : ∀ i, D i → X i) :
    (Γ.prod Δ).inc P (fun i p => x i p.2) = Δ.inc P x := by
  simp only [inc, (Γ.prod_att_right ..).price, price_prod, price_prod]
  abel

theorem inc_prod_left (Γ : Ctx ..) (Δ : Ctx L D) P (x : ∀ i, C i → X i) :
    (Γ.prod Δ).inc P (fun i p => x i p.1) = Γ.inc P x :=
  (Δ.iso_swap Γ |>.inc P fun i p => x i p.2).trans <| inc_prod_right ..

theorem inc_zero (Γ : Ctx L C) (P : Raw L X) : Γ.inc P 0 = 0 := by simp [inc, att_zero, price_prod]
theorem inc_swap (Γ : Ctx ..)
    P (Q : Raw L Y) (x : ∀ i, C i → X i) y :
    Γ.inc P x + (Γ.att P x).inc Q (fun i p => y i p.1) =
      Γ.inc Q y + (Γ.att Q y).inc P fun i p => x i p.1 := by
  simp only [inc, Γ.att_swap .. |>.price]
  abel

theorem Supplies.inc_att (h : Γ.Supplies P x) (Q : Raw L Y) (y : ∀ i, C i → Y i) :
    (Γ.att P x).inc Q (fun i p => y i p.1) = Γ.inc Q y := by
  have e := Γ.inc_swap P Q x y
  rwa [h.inc,zero_add,(h.ext (Γ.att_ext Q y)).inc,add_zero] at e

theorem Supplies.att (h : Γ.Supplies P x) :
    (Γ.att P x).Supplies Q (fun i p => y i p.1) ↔ Γ.Supplies Q y := by
  refine ⟨?_,fun k => k.ext (Γ.att_ext P x)⟩
  intro k D _ _ Δ f he
  have hh := k (he.att P x)
  exact ((h.ext he).inc_att Q (fun i d => y i (f i d))).symm.trans hh
end Ctx

/-! ### Occurrence and supply -/

def shearEquiv {U V : Type} [AddCommGroup V] (f : U → V) : U × V ≃ U × V where
  toFun p := (p.1, f p.1 - p.2)
  invFun p := (p.1, f p.1 - p.2)
  left_inv _ := Prod.ext rfl (sub_sub_cancel ..)
  right_inv _ := Prod.ext rfl (sub_sub_cancel ..)

variable {U V} [AddCommGroup V] {A : Env U} in
theorem isIso_shearEquiv {B} {f : U → V} (hB : AdditiveEnv B) (hf : A.Local B f) :
    (A.prod B).IsIso (A.prod B) <| shearEquiv f := by
  have k : (A.prod B).Local (A.prod B) (shearEquiv f) := fun _ _ _ e =>
    ⟨e.1, by simpa [shearEquiv, sub_eq_add_neg] using hB.add (hf e.1) (hB.neg e.2)⟩
  exact Env.isIso_iff.mpr ⟨k,k⟩

namespace Ctx
/-- A valid body is free once present. -/
theorem free_valid {b} : Valid L b → (∀ᶠ i in u, ∃ d, Γ.b i = d + (b i).comap (x i)) →
    Γ.Free fun i => b i |>.comap <| x i := by
  intro hv h D _ _ Δ f e
  refine le_antisymm (price_le_of_fle rfl ?_) <| price_le_more _ _
  have hid := weak hv |>.idem.comap x |>.comap f
  intro ε hε
  filter_upwards [h, e.more, hid ε hε] with i hi he hid
  rcases hi, he with ⟨⟨c,hc⟩, ⟨d,hd⟩⟩
  rw [more_b, hd, hc, Body.comap_add, add_right_comm _ _ d, add_assoc]
  simp only [Body.comap_add] at hid
  exact hid.add_left _

theorem occurs_att (Γ : Ctx L C) (P : Raw L X) (x : ∀ i, C i → X i) :
    (Γ.att P x).Occurs P (fun i p => x i p.1) := by
  exact ⟨(fun _ => Prod.snd), Eventually.of_forall fun _ => Env.local_snd, (free_valid P.valid
      (Eventually.of_forall fun _ => ⟨_, rfl⟩))⟩

theorem price_le_on {b c} (h : FLE L b c) (e : ∀ i, D i ≃ C i)
    (he : ∀ᶠ i in u, (Δ.A i).IsIso (Γ.A i) <| e i) (hb : ∀ i, (Γ.b i).comap (e i) = b i)
    (hc : ∀ i, Δ.b i = c i) : Γ.price ≤ Δ.price := by
  let Θ : Ctx .. := .mk Δ.A _ <| Γ.sep.mono fun i hi => hi.comap (e i).injective
  rw [← (⟨he, .of_forall fun i => rfl⟩ : Γ.Iso Θ e).price]
  exact price_le_of_fle rfl <| by simpa [Θ, hb, funext hc]

theorem Occurs.inc_sub_le (h : Γ.Occurs P x) x' :
    Γ.inc P (x-x') ≤ Γ.inc P x' := by
  refine sub_le_sub (sub_le_sub ?_ le_rfl) le_rfl
  obtain ⟨y, hy, hf⟩ := h
  -- Keep the occurring body on each side.
  rw [← (hf.ext (Γ.att_ext P (x-x'))).price, ← (hf.ext (Γ.att_ext P x')).price]
  let base i := (Γ.b i).comap (Prod.fst : C i × P.Y i → C i)
  let a i (p : C i × P.Y i) := (x i p.1, y i p.1)
  let b i (p : C i × P.Y i) := (x' i p.1, p.2)
  -- Reindex the seed: shear by the occurring seed.
  refine price_le_on (((weak P.valid).diff a b).add_left base)
    _ (hy.mono fun i => isIso_shearEquiv (P.addB i))
    ?_ ?_
  · intro i
    simp only [more_b, att_b, Body.comap_add, Body.comap_comap]
    rw [add_assoc, add_comm _ ((P.b i).comap _)]
    rfl
  · intro i
    simp only [more_b, att_b, Body.comap_comap]
    rw [add_assoc, add_comm _ ((P.b i).comap _)]
    rfl

theorem Occurs.inc_sub (h : Γ.Occurs P x) x' : Γ.inc P (x-x') = Γ.inc P x' :=
  le_antisymm (h.inc_sub_le x') (by simpa only [sub_sub_cancel] using h.inc_sub_le (x-x'))
theorem Occurs.supplies (h : Γ.Occurs P x) : Γ.Supplies P x := by
  intro D _ _ Δ f e
  simpa only [sub_zero,inc_zero] using (h.ext e).inc_sub 0

theorem supplies_att (Γ : Ctx L C) (P : Raw L X) (x : ∀ i, C i → X i) :
    (Γ.att P x).Supplies P (fun i p => x i p.1) := (Γ.occurs_att P x).supplies
theorem Supplies.inc_sub (h : Γ.Supplies P x) x' :
    Γ.inc P (x-x') = Γ.inc P x' := by
  rw [← h.inc_att .., ← h.inc_att ..]
  exact Γ.occurs_att .. |>.inc_sub _

theorem supplies_const (Γ : Ctx L C) (P : Raw L X) (x : ∀ i, X i) :
    Γ.Supplies P (fun i _ => x i) := by
  refine Occurs.supplies ⟨_,Γ.local_const P.B (fun _ => 0),?_⟩
  exact (free_zero Γ).congr (((weak P.valid).const (fun i => (x i,0))).mono fun _ hi => hi.symm)

theorem Supplies.inc_add (h : Γ.Supplies P x) x' :
    Γ.inc P (x+x') = Γ.inc P x' := by
  simpa using (h.inc_sub <| 0-x').trans <| (Γ.supplies_const P 0).inc_sub x'

theorem Supplies.add : Γ.Supplies P x → Γ.Supplies P x' → Γ.Supplies P (x+x') := fun h h' D _ _
  Δ f e => ((h.ext e).inc_add _).trans (h'.ext e).inc

theorem Supplies.neg (h : Γ.Supplies P x) : Γ.Supplies P (-x) := fun D _ _ Δ f e => by
  have eq := (h.ext e).inc_add (-(fun i d => x i (f i d)))
  rw [add_neg_cancel,inc_zero] at eq
  exact eq.symm
end Ctx
end

variable {Γ : Ctx L C} {s : ι → Plane}
variable {x x' : ∀ i, C i → X i} {y : ∀ i, C i → Y i}
section
variable (s : ι → ℝ) (p : ι → ℝ → Prop) (g : ℝ → ℝ)
/-- Adversarial choice along a sequence of tails. -/
private theorem ray_uniform
    (h : ∀ t : ι → ℝ, s ≤ t → ∀ᶠ i in u, p i (t i)) : ∀ᶠ i in u, ∀ t, s i ≤ t → p i t := by
  have : ∀ i, ∃ t, s i ≤ t ∧ (p i t → ∀ t, s i ≤ t → p i t) := by
    intro i
    by_cases k : ∀ t, s i ≤ t → p i t
    · exact ⟨s i, le_rfl, fun _ => k⟩
    · grind
  choose t hst ht using this
  exact (h t hst).mono ht

private theorem ray_growth (h : ∀ t, 0 ≤ t → 2 * g t ≤ g (t+t)) (hz : g 0 ≤ 0)
    {c : ℝ} (k : ∀ᶠ t in atTop, g t ≤ c) {t : ℝ} (ht : 0 ≤ t) : g t ≤ 0 := by
  rcases ht.eq_or_lt with rfl|ht
  · exact hz
  by_contra! hg
  have hp : atTop.Tendsto (fun n : ℕ => (2 : ℝ)^n * t) atTop :=
    (tendsto_pow_atTop_atTop_of_one_lt (by norm_num)).atTop_mul_const ht
  have hlim : Tendsto (fun n : ℕ => g (2^n * t)) atTop atTop :=
    tendsto_atTop_of_geom_le (by simpa using hg) (show (1:ℝ) < 2 by norm_num)
      fun n => by
        simpa only [pow_succ', mul_assoc, two_mul, add_mul] using h (2^n * t) (by positivity)
  obtain ⟨n,hn,hn'⟩ := ((hp.eventually k).and (hlim.eventually (eventually_gt_atTop c))).exists
  exact hn'.not_ge hn
end

/-- Doubling argument on rays. Uniformize the inequality and bound
for the pointwise representative (allowing ε slack), so as to use
Archimedeanity. -/
theorem ray_bound {F : (ι → ℝ) → Asymptotic u}
    (rep : ∃ f : ι → ℝ → ℝ, ∀ t, F t = Asymptotic.mk u fun i => f i (t i))
    (mid : ∀ t, 0 ≤ t → F t + F t ≤ F 0 + F (t+t)) (bd : ∃ c, ∀ᶠ t in atTop, F t ≤ c)
    {t} (ht : 0 ≤ t) : F t ≤ F 0 := by
  rcases rep, bd with ⟨⟨f,hf⟩, ⟨c,hc⟩⟩
  rcases Asymptotic.mk_surjective _ c, eventually_atTop.1 hc with ⟨⟨c,rfl⟩, ⟨s,hs⟩⟩
  simp [hf, ← Asymptotic.mk_add, Asymptotic.mk_le] at mid hs ⊢
  intro ε hε
  filter_upwards [
    ray_uniform 0 (fun i t => f i t + f i t ≤ f i 0 + f i (t+t) + ε)
      (fun t ht => mid t ht ε hε),
    ray_uniform s (fun i t => f i t ≤ c i + ε)
      (fun t ht => hs t ht ε hε)] with i h k
  rw [← sub_nonpos]
  refine ray_growth (f i · - (f i 0 + ε)) ?_ (by linarith) (c := c i - f i 0) ?_ (ht i)
  · exact fun t ht => by linarith [h t ht]
  · exact (eventually_ge_atTop (s i)).mono fun t ht => by linarith [k t ht]

variable [∀ i, Finite (X i)] [∀ i, AddCommGroup (X i)]
variable [∀ i, Finite (Y i)] [∀ i, AddCommGroup (Y i)]
theorem Ctx.price_mid (Γ₀ Γ₁ Γm : Ctx L C) (e₀ : Γ₀.A = Γm.A) (e₁ : Γ₁.A = Γm.A)
    (h : ∀ᶠ i in u, Body.Slide (1/2) (Γ₀.b i) (Γ₁.b i) (Γm.b i)) :
    Γm.price + Γm.price ≤ Γ₀.price + Γ₁.price := by
  simp only [price,e₀,e₁,← Asymptotic.mk_add]
  apply Asymptotic.mk_mono
  filter_upwards [Γ₀.sep, Γ₁.sep, Γm.sep, h] with i h₀ h₁ hm hi
  linarith [Costs.cost_slide (Γm.A i) hi ⟨by norm_num, by norm_num⟩ h₀ h₁ hm]

theorem slide_mid_shift {K : PriceModel} {X : Type} (b : Body K X) (s : Plane) :
    Body.Slide (1/2) b (b.shift (s+s)) (b.shift s) := by
  simpa [← two_smul ℝ, smul_smul] using (Body.Slide.refl (t := 1/2) b).shift 0 (s+s)

theorem Ctx.price_shift_double (Γ : Ctx L C) (s : ι → Plane) :
    (Γ.shift s).price + (Γ.shift s).price =
      Γ.price + (Γ.shift (s+s)).price := by
  simp only [← shift_shift, price_shift (Γ.shift s), price_shift, shift_A]
  abel

/-! ### Saturation high up -/

theorem exists_bound_temp (I : Sector) (S : Finset Plane) :
    ∃ t, ∀ r ∈ I, ∀ a ∈ S, temp r a ≤ t := by
  obtain ⟨t,ht⟩ := (isCompact_Icc (a := I.lo) (b := I.hi)).bddAbove_image
    (continuous_topTemp S).continuousOn
  exact ⟨t, fun r hr _ ha => (le_topTemp ha r).trans (ht ⟨r,hr,rfl⟩)⟩

theorem Raw.exists_high_var P (I : ι → Sector) :
    ∃ t : ι → ℝ, ∀ ⦃C ⦄ [∀ i, Finite <| C i] [∀ i, Nonempty <| C i]
      ⦃Γ : Ctx L C⦄ ⦃x : ∀ i, C i → X i⦄, (∀ᶠ i in u, (Γ.A i).Typed (I i) <| x i) →
      Γ.At (up <| t ·) x → Γ.Supplies P x := by
  obtain ⟨S,hS⟩ := Eventually.choice (weak P.valid).taps
  choose t ht using fun i => exists_bound_temp ..
  use t, fun _ _ _ Γ x hx ha => Ctx.Occurs.supplies ⟨_, Γ.local_const P.B fun _ => 0, ?_⟩
  apply (Ctx.free_taps_of_at ha hx
    <| Eventually.of_forall fun i => by simpa using ht i).mono
  filter_upwards [hS] with i hi
  apply (Body.comap_mono hi _).trans
  simp
  exact Body.taps_mono _ (by rfl) fun _ _ e => Prod.ext e rfl

theorem Raw.exists_high (P : Raw L X) (I : Sector) :
    ∃ t : ι → ℝ, ∀ ⦃C : ι → Type⦄ [∀ i, Finite (C i)] [∀ i, Nonempty (C i)]
      ⦃Γ : Ctx L C⦄ ⦃x : ∀ i, C i → X i⦄, Γ.Typed I x →
      Γ.At (fun i => up (t i)) x → Γ.Supplies P x := P.exists_high_var (fun _ => I)

namespace Ctx
theorem at_shift_up (Γ : Ctx L C) (s : ι → ℝ) :
    ∀ᶠ t : ι → ℝ in atTop,
      (Γ.shift (up <| t ·)).At (up <| s ·) fun _ => id := Γ.exists_at.elim fun r hr =>
          (eventually_ge_atTop _).mono fun t ht => at_shift.mpr <| hr.cool
          <| Eventually.of_forall fun i _ => by
        simpa using sub_le_comm.mp ht i

theorem supplies_shift_up (Γ : Ctx L C) (P : Raw L X) (x : ∀ i, C i → X i) :
    ∀ᶠ t : ι → ℝ in atTop, (Γ.shift (fun i => up (t i))).Supplies P x := by
  obtain ⟨I,hI⟩ := env_i_exists Γ.A
  obtain ⟨s,hs⟩ := P.exists_high_var I
  filter_upwards [Γ.at_shift_up s] with t ht
  exact hs (Eventually.of_forall fun i => (hI i).post (x i)) (ht.map x)

/-! ### Decoupling

Translate upward the second of two independent contexts. We claim that
the increment on any value, involving both assignments, cannot increase.
-/


theorem inc_prod_shift_le (Γ : Ctx ..) Δ (P : Raw L X) (z : ∀ i, C i × D i → X i)
    {t : ι → ℝ} (ht : 0 ≤ t) :
    (Γ.prod <| Δ.shift fun i => up <| t i).inc P z ≤ (Γ.prod Δ).inc P z := by
  let G (s : ι → ℝ) := Γ.prod (Δ.shift (fun i => up (s i)))
  have hz : G 0 = Γ.prod Δ := by simp [G, ← Pi.zero_def]
  rw [← hz]
  refine ray_bound (F := fun s => (G s).inc P z) ?_ ?_ (by
    obtain ⟨I,hI⟩ := env_i_exists (Γ.prod Δ).A
    obtain ⟨s,hs⟩ := P.exists_high_var I
    let Γ' := Γ.more (fun i => Body.tap (L.lab i) (up (s i)) id)
    have h' : Γ'.At (fun i => up (s i)) (fun _ => id) :=
      at_body (Eventually.of_forall fun _ => by simp [Γ', add_assoc])
    refine ⟨Γ'.price - Γ.price, ?_⟩
    filter_upwards [Δ.at_shift_up s] with t ht
    let Δ' := Δ.shift (fun i => up (t i))
    have he : (Γ'.prod Δ').Supplies P z :=
      hs (Eventually.of_forall fun i => (hI i).post (z i))
        (((h'.ext (Γ'.prod_ext_left Δ')).pair
          (ht.ext (Γ'.prod_ext_right Δ'))).map z)
    have hm : ((Γ.prod Δ').att P z).price ≤ ((Γ'.prod Δ').att P z).price :=
      price_mono rfl (Eventually.of_forall fun _ =>
        add_le_add (Body.comap_mono (add_le_add (Body.comap_mono (Body.le_add ..) _) le_rfl) _)
          le_rfl)
    refine (sub_le_sub (sub_le_sub hm le_rfl) le_rfl).trans ?_
    rw [← zero_add (Γ'.price - _), ← he.inc, inc, price_prod, price_prod]
    exact le_of_eq (by abel)) ht
  · let cost {E : ι → Type} [∀ i, Finite (E i)] [∀ i, Nonempty (E i)]
        (Θ : Ctx L E) (i) := (Θ.b i).cost (Θ.A i)
    refine ⟨fun i r => cost ((G (fun _ => r)).att P z) i -
      cost (G (fun _ => r)) i - cost P.seed i, ?_⟩
    intro s
    simp only [inc, price, ← Asymptotic.mk_sub, ← Asymptotic.mk_sub]
    rfl
  · intro s _
    simp only [hz, G, Pi.add_apply, up_add]
    exact (show (Γ.prod <| Δ.shift (fun i => up (s i))).inc P z + (Γ.prod <| Δ.shift (fun i => up
        (s i))).inc P z ≤
      (Γ.prod Δ).inc P z + (Γ.prod <| Δ.shift <| (fun i => up (s i))+(fun i => up
          (s i))).inc P z from by
      simp only [inc, price_prod, sub_add_sub_comm]
      apply sub_le_sub _ le_rfl
      apply sub_le_sub
      apply price_mid
      funext; simp
      funext; simp
      exact Eventually.of_forall fun i =>
        (((Body.Slide.refl _).add <| (slide_mid_shift ..).comap _).comap _).add
          <| Body.Slide.refl _
      simp [add_add_add_comm, price_shift_double])

theorem inc_nonneg (Γ : Ctx L C) (P : Raw L X) x : 0 ≤ Γ.inc P x := by
  obtain ⟨t,ht,k⟩ := ((eventually_ge_atTop 0).and (Γ.supplies_shift_up P x)).exists
  have h := Γ.inc_prod_shift_le Γ P (fun i p => x i p.2) ht
  rwa [inc_prod_right _ _ _ x, inc_prod_right _ _ _ x, k.inc] at h

variable (Γ : Ctx L C) (Δ : Ctx L D) (P : Raw L X) in
theorem inc_le_inc_add (x : ∀ i, C i → X i) (y : ∀ i, D i → X i) :
    Γ.inc P x ≤ (Γ.prod Δ).inc P (fun i p => x i p.1 + y i p.2) := by
  obtain ⟨t,ht,k⟩ := ((eventually_ge_atTop 0).and (Δ.supplies_shift_up P y)).exists
  refine le_trans ?_ (Γ.inc_prod_shift_le Δ P _ ht)
  rw [← inc_prod_left Γ (Δ.shift (fun i => up (t i))) P x]
  have e := (k.ext (Γ.prod_ext_right _)).inc_add (fun i p => x i p.1)
  rw [add_comm] at e
  exact le_of_eq e.symm

/-! ### Products of raw probes -/

@[simps]
def pi {κ : Type} [Fintype κ] {C : κ → ι → Type} [∀ j i, Finite (C j i)] [∀ j i, Nonempty (C j i)]
    (Γ : ∀ j, Ctx L (C j)) : Ctx L (fun i => ∀ j, C j i) where
  A i := Env.pi (fun j => (Γ j).A i)
  b i := ∑ j, ((Γ j).b i).comap (fun z => z j)
  sep := by
    have h := eventually_all.mpr fun j => (Γ j).sep
    exact h.mono fun _ h => Body.sep_pi h
end Ctx

variable {κ : Type} [Fintype κ] {C : κ → ι → Type} [∀ j i, Finite <| C j i] in
theorem Ctx.price_pi [∀ j i, Nonempty <| C j i]
    (Γ : ∀ j, Ctx L <| C j) : (Ctx.pi Γ).price = ∑ j, (Γ j).price := by
  simp only [price, ← Asymptotic.mk_sum]
  have h : ∀ᶠ i in u, ∀ j, Γ j |>.b i |>.Sep :=
    eventually_all.mpr (Γ · |>.sep)
  exact Asymptotic.mk_congr <| h.mono fun _ => Costs.cost_pi _

section
variable {b : ∀ i, Body (L.lab i) (X i)}
theorem Raw.seed_price_ofBody (h : Valid L b) : (Raw.ofBody h).seed.price = 0 := by
  rw [Ctx.price, ← map_zero (Asymptotic.mk u)]
  apply Asymptotic.mk_congr
  filter_upwards [(weak h).const (Y := fun _ => Unit) 0] with i hi
  rw [(by
    rwa [seed_b, ofBody, Body.comap_comap] : (Raw.ofBody h).seed.b i = 0), ← Body.tap_const (a :=
        0) (y := ())]
  exact Costs.cost_tap_zero _ _

theorem Ctx.inc_ofBody (Γ : Ctx L C) (h : Valid L b) (x : ∀ i, C i → X i) :
    Γ.inc (Raw.ofBody h) x =
      (Γ.more (fun i => (b i).comap (x i))).price - Γ.price := by
  have he : (Γ.more (fun i => (b i).comap (x i))).Iso (Γ.att (Raw.ofBody h) x)
      (fun _ => Equiv.prodPUnit _) :=
    ⟨Eventually.of_forall fun _ _ _ _ => ⟨And.left, fun h => ⟨h, Env.rel_refl⟩⟩,
     Eventually.of_forall fun _ => by
       simp only [att_b, more_b, Raw.ofBody, Body.comap_add, Body.comap_comap]
       rfl⟩
  rw [inc, he.price, Raw.seed_price_ofBody, sub_zero]

theorem Ctx.supplies_ofBody (h : Valid L b) :
    Γ.Supplies (Raw.ofBody h) x ↔ Γ.Free (fun i => (b i).comap (x i)) := by
  simp only [Supplies, inc_ofBody, Free, sub_eq_zero, Body.comap_comap, Function.comp_def]
end

theorem Ctx.inc_tap (Γ : Ctx L C) (s : ι → Plane) (x : ∀ i, C i → X i) :
    Γ.inc (Raw.tap s) x =
      (Γ.more (fun i => Body.tap _ (s i) (x i))).price - Γ.price := by
  simp [Raw.tap, inc_ofBody]

theorem Ctx.supplies_tap : Γ.Supplies (Raw.tap s) x ↔ Γ.At s x := by
  simp [Raw.tap, supplies_ofBody, At]

theorem Raw.seed_price_prod (P : Raw L X) (Q : Raw L Y) :
    (P.prod Q).seed.price = P.seed.price + Q.seed.price := by
  have he : (P.prod Q).seed = P.seed.prod Q.seed := by
    refine Ctx.ext rfl ?_
    funext i
    simp only [seed_b, prod, Ctx.prod_b, Body.comap_add, Body.comap_comap]
    rfl
  rw [he, Ctx.price_prod]

theorem Ctx.inc_prod (Γ : Ctx L C) (P : Raw L X) (Q : Raw L Y)
    (x : ∀ i, C i → X i) (y : ∀ i, C i → Y i) :
    Γ.inc (P.prod Q) (fun i c => (x i c,y i c)) =
      Γ.inc P x + (Γ.att P x).inc Q (fun i p => y i p.1) := by
  have he : (Γ.att (P.prod Q) (fun i c => (x i c, y i c))).Iso
      ((Γ.att P x).att Q (fun i p => y i p.1))
      (fun _ => Equiv.prodAssoc ..) :=
    ⟨Eventually.of_forall fun _ _ _ _ => and_assoc,
     Eventually.of_forall fun _ => by
       simp only [att_b, Raw.prod, Body.comap_add, Body.comap_comap]
       exact add_assoc ..⟩
  simp only [inc, he.price, Raw.seed_price_prod]
  abel

theorem Ctx.supplies_prod {P : Raw L X} {Q : Raw L Y} :
    Γ.Supplies (P.prod Q) (fun i c => (x i c,y i c)) ↔
      Γ.Supplies P x ∧ Γ.Supplies Q y := by
  have both (h : Γ.Supplies (P.prod Q) (fun i c => (x i c,y i c)))
      {D : ι → Type} [∀ i, Finite (D i)] [∀ i, Nonempty (D i)]
      {Δ : Ctx L D} {f : ∀ i, D i → C i} (e : Γ.Ext Δ f) :
      Δ.inc P (fun i d => x i (f i d)) = 0 ∧ Δ.inc Q (fun i d => y i (f i d)) = 0 := by
    have he := h e
    rw [inc_prod] at he
    refine ⟨((add_eq_zero_iff_of_nonneg (inc_nonneg ..) (inc_nonneg ..)).mp he).1, ?_⟩
    rw [inc_swap _ _ _ _ (fun i d => y i (f i d))] at he
    exact ((add_eq_zero_iff_of_nonneg (inc_nonneg ..) (inc_nonneg ..)).mp he).1
  exact ⟨fun h => ⟨fun _ _ _ _ _ e => (both h e).1, fun _ _ _ _ _ e =>
      (both h e).2⟩, fun h D _ _ Δ f e => by rw [inc_prod,
      (h.1.ext e).inc, (h.1.ext e).inc_att _ (fun i d => y i (f i d)), (h.2.ext e).inc, add_zero]⟩

section
variable {κ : Type} [Fintype κ] {X : κ → ι → Type}
variable [∀ j i, Finite (X j i)] [∀ j i, AddCommGroup (X j i)]

theorem Raw.seed_price_pi (P : ∀ j, Raw L (X j)) :
    (Raw.pi P).seed.price = ∑ j, (P j).seed.price := by
  have he : (Raw.pi P).seed = Ctx.pi (fun j => (P j).seed) := by
    refine Ctx.ext rfl ?_
    funext i
    simp only [seed_b, pi, Ctx.pi_b, Body.comap_sum, Body.comap_comap]
    rfl
  rw [he, Ctx.price_pi]

theorem Ctx.inc_pi {C : κ → ι → Type} [∀ j i, Finite <| C j i] [∀ j i, Nonempty <| C j i]
    Γ (P : ∀ j, Raw L _) (x : ∀ j i, C j i → X j i) :
    (Ctx.pi Γ).inc (Raw.pi P) (fun i z j => x j i <| z j) =
      ∑ j, (Γ j).inc (P j) (x j) := by
  have he : ((Ctx.pi Γ).att (Raw.pi P) (fun i z j => x j i (z j))).Iso
      (Ctx.pi (fun j => (Γ j).att (P j) (x j)))
      (fun _ => Equiv.arrowProdEquivProdArrow ..) :=
    ⟨Eventually.of_forall fun _ _ _ _ => forall_and,
     Eventually.of_forall fun _ => by
       simp only [pi_b, att_b, Raw.pi, Body.comap_add, Body.comap_sum,
         Body.comap_comap, Finset.sum_add_distrib]
       rfl⟩
  simp only [inc, ← he.price, price_pi, price_pi, Raw.seed_price_pi, Finset.sum_sub_distrib,
    Finset.sum_sub_distrib]
end
end OAI.NumberTheory.Beal.ProbeCalculus
