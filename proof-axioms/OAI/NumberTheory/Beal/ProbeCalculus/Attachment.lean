module -- Revised for ShortFLT6, adapted from OpenAI.
public import OAI.NumberTheory.Beal.ProbeCalculus.Constructors

@[expose] public section
noncomputable section
namespace OAI.NumberTheory.Beal.ProbeCalculus
open OAI.NumberTheory.Beal.Cone Filter

variable {ι : Type} {u : Ultrafilter ι} {L : Series u}
variable {X Y Z : ι → Type}
variable {C : ι → Type} [∀ i, Finite (C i)] [∀ i, Nonempty (C i)]
variable {D : ι → Type} [∀ i, Finite (D i)] [∀ i, Nonempty (D i)]
variable {Γ : Ctx L C} {Δ : Ctx L D}
variable {s t : ι → Plane}
variable {f : ∀ i, D i → C i} {e : ∀ i, D i ≃ C i}
variable {x x' : ∀ i, C i → X i} {y : ∀ i, C i → Y i}

/-- Swap the last two factors. -/
def swap3 (A B C : Type) : (A × B) × C ≃ (A × C) × B where
  toFun x := ((x.1.1,x.2),x.1.2)
  invFun y := ((y.1.1,y.2),y.1.2)
  left_inv _ := rfl
  right_inv _ := rfl

variable [∀ i, Finite (X i)] [∀ i, AddCommGroup (X i)]
variable [∀ i, Finite (Y i)] [∀ i, AddCommGroup (Y i)]
variable {P : Raw L X} {Q : Raw L Y}

theorem Raw.shift_zero (P : Raw L X) : P.shift 0 = P := by
  cases P
  simp [shift]

theorem Raw.shift_shift (P : Raw L X) (s t : ι → Plane) :
    (P.shift s).shift t = P.shift (s+t) := by
  simp [shift]

theorem Raw.seed_shift (P : Raw L X) (s : ι → Plane) :
    (P.shift s).seed = P.seed.shift s :=
  Ctx.ext rfl (funext fun _ => Body.comap_shift ..)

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

theorem inc_congr (Γ : Ctx L C) (P : Raw L X)
    (k : ∀ᶠ i in u, x i = x' i) :
    Γ.inc P x = Γ.inc P x' := by
  unfold inc
  have : (Γ.att P x).price = (Γ.att P x').price :=
    price_congr rfl (k.mono fun _ hi => by simp only [att_b,hi])
  rw [this]

theorem Supplies.inc (h : Γ.Supplies P x) : Γ.inc P x = 0 :=
  h (ext_refl Γ)

theorem Supplies.ext (h : Γ.Supplies P x) (k : Γ.Ext Δ f) :
    Δ.Supplies P (fun i d => x i (f i d)) :=
  fun _ _ _ _ _ e => h (k.trans e)

theorem Supplies.congr (h : Γ.Supplies P x) (k : ∀ᶠ i in u, x i = x' i) :
    Γ.Supplies P x' := by
  intro D _ _ Δ f he
  exact (inc_congr _ _ (k.mono fun _ hi => by simp only [hi])).trans (h he)

theorem Occurs.ext (h : Γ.Occurs P x) (k : Γ.Ext Δ f) :
    Δ.Occurs P (fun i d => x i (f i d)) := by
  obtain ⟨y,hy,hf⟩ := h
  refine ⟨_,hy.ext k,?_⟩
  simpa only [Body.comap_comap, Function.comp_def] using hf.ext k

theorem Iso.supplies (h : Γ.Iso Δ e) :
    Δ.Supplies P (fun i d => x i (e i d)) ↔ Γ.Supplies P x := by
  refine ⟨fun k => ?_, fun k => k.ext h.ext⟩
  simpa using k.ext h.symm.ext

theorem prod_att_left (Γ : Ctx L C) (Δ : Ctx L D) (P : Raw L X)
    (x : ∀ i, C i → X i) :
    ((Γ.att P x).prod Δ).Iso ((Γ.prod Δ).att P (fun i p => x i p.1))
      (fun _ => swap3 ..) where
  env := Eventually.of_forall fun _ _ _ _ => and_right_comm
  body := Eventually.of_forall fun _ => by
    simp only [att_b,prod_b,Body.comap_add,Body.comap_comap]
    exact add_right_comm ..

theorem prod_att_right (Γ : Ctx L C) (Δ : Ctx L D) (P : Raw L X)
    (x : ∀ i, D i → X i) :
    (Γ.prod (Δ.att P x)).Iso ((Γ.prod Δ).att P (fun i p => x i p.2))
      (fun _ => Equiv.prodAssoc ..) where
  env := Eventually.of_forall fun _ _ _ _ => and_assoc
  body := Eventually.of_forall fun _ => by
    simp only [att_b,prod_b,Body.comap_add,Body.comap_comap]
    exact add_assoc ..

theorem att_zero (Γ : Ctx L C) (P : Raw L X) :
    Γ.att P 0 = Γ.prod P.seed := by
  refine Ctx.ext rfl ?_
  funext i
  simp only [att_b,prod_b,Raw.seed_b,Body.comap_comap]
  rfl

theorem shift_att (Γ : Ctx L C) (P : Raw L X) (x : ∀ i, C i → X i) (s : ι → Plane) :
    (Γ.att P x).shift s = (Γ.shift s).att (P.shift s) x := by
  refine Ctx.ext rfl ?_
  funext i
  simp [Raw.shift]

theorem inc_shift (Γ : Ctx L C) (P : Raw L X) (x : ∀ i, C i → X i) (s : ι → Plane) :
    (Γ.shift s).inc (P.shift s) x = Γ.inc P x := by
  have h :
      (fun i => ((Γ.att P x).A i).drift (s i)) =
      fun i => (Γ.A i).drift (s i) + (P.seed.A i).drift (s i) :=
    funext fun i => drift_prod (L.lab i) _ _ _
  unfold inc
  rw [← shift_att, Raw.seed_shift, price_shift, price_shift, price_shift,
    h, Asymptotic.mk_add]
  abel

theorem supplies_shift :
    (Γ.shift s).Supplies (P.shift s) x ↔ Γ.Supplies P x := by
  constructor
  · intro h D _ _ Δ f he
    rw [← inc_shift _ _ _ s]
    exact h (he.shift s)
  · intro h D _ _ Δ f he
    have he' : Γ.Ext (Δ.shift (-s)) f := by simpa [shift_shift] using he.shift (-s)
    rw [← inc_shift _ _ _ (-s), Raw.shift_shift, add_neg_cancel, Raw.shift_zero]
    exact h he'

theorem occurs_shift :
    (Γ.shift s).Occurs (P.shift s) x ↔ Γ.Occurs P x := by
  unfold Occurs
  refine exists_congr fun y => and_congr Iff.rfl ?_
  rw [← free_shift (Γ := Γ) (s := s)]
  simp [Raw.shift]

theorem Iso.inc (h : Γ.Iso Δ e) (P : Raw L X) (x : ∀ i, C i → X i) :
    Δ.inc P (fun i d => x i (e i d)) = Γ.inc P x := by
  unfold Ctx.inc
  rw [(h.att P x).price,h.price]

theorem inc_prod_left (Γ : Ctx L C) (Δ : Ctx L D) (P : Raw L X)
    (x : ∀ i, C i → X i) :
    (Γ.prod Δ).inc P (fun i p => x i p.1) = Γ.inc P x := by
  unfold inc
  rw [(Γ.prod_att_left Δ P x).price, price_prod, price_prod]
  abel

theorem inc_prod_right (Γ : Ctx L C) (Δ : Ctx L D) (P : Raw L X)
    (x : ∀ i, D i → X i) :
    (Γ.prod Δ).inc P (fun i p => x i p.2) = Δ.inc P x := by
  unfold inc
  rw [(Γ.prod_att_right Δ P x).price, price_prod, price_prod]
  abel

theorem inc_zero (Γ : Ctx L C) (P : Raw L X) : Γ.inc P 0 = 0 := by
  rw [inc, att_zero, price_prod]
  abel

theorem inc_swap (Γ : Ctx L C)
    (P : Raw L X) (Q : Raw L Y) (x : ∀ i, C i → X i) (y : ∀ i, C i → Y i) :
    Γ.inc P x + (Γ.att P x).inc Q (fun i p => y i p.1) =
      Γ.inc Q y + (Γ.att Q y).inc P (fun i p => x i p.1) := by
  unfold inc
  rw [(Γ.att_swap P Q x y).price]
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
  toFun p := (p.1, f p.1 + p.2)
  invFun p := (p.1, -f p.1 + p.2)
  left_inv _ := Prod.ext rfl (neg_add_cancel_left ..)
  right_inv _ := Prod.ext rfl (add_neg_cancel_left ..)

theorem isIso_shearEquiv {U V : Type} [AddCommGroup V]
    {A : Env U} {B : Env V} {f : U → V} (hB : AdditiveEnv B)
    (hf : A.Local B f) :
    (A.prod B).IsIso (A.prod B) (shearEquiv f) :=
  Env.isIso_iff.mpr ⟨
    fun _ _ _ e => ⟨e.1, hB.add (hf e.1) e.2⟩,
    fun _ _ _ e => ⟨e.1, hB.add (hB.neg (hf e.1)) e.2⟩⟩

namespace Ctx

/-- A valid body is free once present. -/
theorem free_valid {b : ∀ i, Body (L.lab i) (X i)}
    (hv : Valid L b)
    (h : ∀ᶠ i in u, ∃ d, Γ.b i = d + (b i).comap (x i)) :
    Γ.Free (fun i => (b i).comap (x i)) := by
  intro D _ _ Δ f e
  refine le_antisymm (price_le_of_fle rfl ?_) (price_le_more ..)
  have hid := ((weak hv).idem.comap x).comap f
  intro ε hε
  filter_upwards [h, e.more, hid ε hε] with i hi he hid
  obtain ⟨c,hc⟩ := hi
  obtain ⟨d,hd⟩ := he
  rw [more_b, hd, hc, Body.comap_add, add_right_comm _ _ d]
  rw [add_assoc]
  simp only [Body.comap_add] at hid
  exact hid.add_left _

theorem occurs_att (Γ : Ctx L C) (P : Raw L X) (x : ∀ i, C i → X i) :
    (Γ.att P x).Occurs P (fun i p => x i p.1) := by
  refine ⟨(fun _ => Prod.snd), Eventually.of_forall fun _ => Env.local_snd, ?_⟩
  exact free_valid P.valid (Eventually.of_forall fun _ => ⟨_, rfl⟩)

theorem price_eq_on
    {b c : ∀ i, Body (L.lab i) (D i)}
    (h : FLE L b c) (k : FLE L c b)
    (e : ∀ i, D i ≃ C i)
    (he : ∀ᶠ i in u, (Δ.A i).IsIso (Γ.A i) (e i))
    (hb : ∀ i, (Γ.b i).comap (e i) = b i)
    (hc : ∀ i, Δ.b i = c i) :
    Γ.price = Δ.price := by
  obtain rfl : Δ.b = c := funext hc
  let Θ : Ctx L D := {
    A := Δ.A, b := b
    sep := Γ.sep.mono fun i hi => by
      rw [← hb]
      exact hi.comap (e i).injective }
  have iso : Γ.Iso Θ e :=
    ⟨he, Eventually.of_forall fun i => (hb i).symm⟩
  rw [← iso.price]
  exact le_antisymm (price_le_of_fle rfl h) (price_le_of_fle rfl k)

theorem Occurs.inc_add (h : Γ.Occurs P x) (x' : ∀ i, C i → X i) :
    Γ.inc P (x+x') = Γ.inc P x' := by
  suffices (Γ.att P (x+x')).price = (Γ.att P x').price by
    rw [inc,inc,this]
  obtain ⟨y, hy, hf⟩ := h
  -- Keep the occurring body on each side.
  rw [← (hf.ext (Γ.att_ext P (x+x'))).price, ← (hf.ext (Γ.att_ext P x')).price]
  let base i := (Γ.b i).comap (Prod.fst : C i × P.Y i → C i)
  let a i (p : C i × P.Y i) := (x i p.1, y i p.1)
  let b i (p : C i × P.Y i) := (x' i p.1, p.2)
  -- Reindex the seed: shear by the occurring seed.
  refine price_eq_on (((weak P.valid).shear_fst a b).add_left base)
    (((weak P.valid).shear_snd a b).add_left base)
    (fun i => shearEquiv (y i)) (hy.mono fun i hi => isIso_shearEquiv (P.addB i) hi)
    ?_ ?_
  · intro i
    simp only [more_b, att_b, Body.comap_add, Body.comap_comap]
    rw [add_assoc, add_comm _ ((P.b i).comap _)]
    rfl
  · intro i
    simp only [more_b, att_b, Body.comap_comap]
    rw [add_assoc, add_comm _ ((P.b i).comap _)]
    rfl

theorem Occurs.supplies (h : Γ.Occurs P x) : Γ.Supplies P x := by
  intro D _ _ Δ f e
  simpa only [add_zero,inc_zero] using (h.ext e).inc_add 0

theorem supplies_att (Γ : Ctx L C) (P : Raw L X) (x : ∀ i, C i → X i) :
    (Γ.att P x).Supplies P (fun i p => x i p.1) :=
  (Γ.occurs_att P x).supplies

theorem Supplies.inc_add (h : Γ.Supplies P x) (x' : ∀ i, C i → X i) :
    Γ.inc P (x+x') = Γ.inc P x' := by
  rw [← h.inc_att P (x+x'), ← h.inc_att P x']
  exact (Γ.occurs_att P x).inc_add (fun i p => x' i p.1)

theorem supplies_const (Γ : Ctx L C) (P : Raw L X) (x : ∀ i, X i) :
    Γ.Supplies P (fun i _ => x i) := by
  refine Occurs.supplies ⟨_,Γ.local_const P.B (fun _ => 0),?_⟩
  exact (free_zero Γ).congr (((weak P.valid).const (fun i => (x i,0))).mono fun _ hi => hi.symm)

theorem Supplies.add (h : Γ.Supplies P x) (h' : Γ.Supplies P x') :
    Γ.Supplies P (x+x') := by
  intro D _ _ Δ f e
  exact ((h.ext e).inc_add (fun i d => x' i (f i d))).trans (h'.ext e).inc

theorem Supplies.neg (h : Γ.Supplies P x) : Γ.Supplies P (-x) := by
  intro D _ _ Δ f e
  have eq := (h.ext e).inc_add (-(fun i d => x i (f i d)))
  rw [add_neg_cancel,inc_zero] at eq
  exact eq.symm

end Ctx

end OAI.NumberTheory.Beal.ProbeCalculus
