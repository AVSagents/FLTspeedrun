module -- Revised for ShortFLT6, adapted from OpenAI.
public import OAI.NumberTheory.Beal.ProbeCalculus.RawProbes

@[expose] public section
noncomputable section
namespace OAI.NumberTheory.Beal.ProbeCalculus
open OAI.NumberTheory.Beal.Cone Filter

variable {ι : Type} {u : Ultrafilter ι} {L : Series u}
variable {X Y Z : ι → Type}

section
variable {b c d b' c' : ∀ i, Body (L.lab i) (X i)}

/-- Frame upper bound with vanishing error. -/
def FLE (L : Series u) (b c : ∀ i, Body (L.lab i) (X i)) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ᶠ i in u, (b i).FrameLE (c i) ε

theorem fle_eq (h : ∀ᶠ i in u, b i = c i) : FLE L b c := by
  intro ε hε
  filter_upwards [h] with i hi
  rw [hi]
  exact fun _ _ _ _ _ _ => le_add_of_nonneg_right hε.le

theorem FLE.trans (h : FLE L b c) (k : FLE L c d) : FLE L b d := by
  intro ε hε
  filter_upwards [h _ (half_pos hε), k _ (half_pos hε)] with i hi ki
  simpa only [add_halves] using hi.trans ki

theorem FLE.add (h : FLE L b c) (k : FLE L b' c') :
    FLE L (fun i => b i + b' i) (fun i => c i + c' i) := by
  intro ε hε
  filter_upwards [h _ (half_pos hε), k _ (half_pos hε)] with i hi ki
  simpa only [add_halves] using hi.add ki

theorem FLE.comap (h : FLE L b c) (f : ∀ i, Y i → X i) :
    FLE L (fun i => (b i).comap (f i)) (fun i => (c i).comap (f i)) :=
  fun ε hε => (h ε hε).mono fun _ hi => hi.comap _

theorem FLE.add_right (h : FLE L b c) (d : ∀ i, Body (L.lab i) (X i)) :
    FLE L (fun i => b i + d i) (fun i => c i + d i) :=
  h.add (fle_eq (Eventually.of_forall fun _ => rfl))

theorem FLE.add_left (h : FLE L b c) (d : ∀ i, Body (L.lab i) (X i)) :
    FLE L (fun i => d i + b i) (fun i => d i + c i) :=
  (fle_eq (Eventually.of_forall fun _ => rfl)).add h

theorem FLE.shift (h : FLE L b c) (s : ι → Plane) :
    FLE L (fun i => (b i).shift (s i)) (fun i => (c i).shift (s i)) :=
  fun ε hε => (h ε hε).mono fun _ hi => hi.shift _

theorem Ctx.price_le_of_fle
    [∀ i, Finite (X i)] [∀ i, Nonempty (X i)] {Γ Δ : Ctx L X}
    (he : Γ.A = Δ.A) (h : FLE L Γ.b Δ.b) :
    Γ.price ≤ Δ.price := by
  apply Asymptotic.mk_le.mpr
  intro ε hε
  filter_upwards [h ε hε, Γ.sep, Δ.sep] with i hi hg hd
  rw [he]
  exact hi.cost _ hg hd

/-! ### Weak validity -/

variable [∀ i, Finite (X i)] [∀ i, AddCommGroup (X i)]

/-- Validity sans separation. -/
structure Weak (L : Series u) (b : ∀ i, Body (L.lab i) (X i)) : Prop where
  taps : ∀ᶠ i in u, ∃ s, b i ≤ Body.taps (L.lab i) s id
  neg : FLE L (fun i => (b i).comap (fun x => -x)) b
  shear :
    FLE L (fun i => (b i).comap Prod.fst + (b i).comap (fun p => p.1 + p.2))
      (fun i => (b i).comap Prod.fst + (b i).comap Prod.snd)

theorem weak (h : Valid L b) : Weak L b where
  taps := (h 1 one_pos).mono fun _ hi => hi.taps
  neg ε hε := (h ε hε).mono fun _ hi => hi.neg
  shear ε hε := (h ε hε).mono fun _ hi => hi.shear

theorem Weak.valid (h : Weak L b) (hs : ∀ᶠ i in u, (b i).Sep) : Valid L b := by
  intro ε hε
  filter_upwards [hs, h.taps, h.neg ε hε, h.shear ε hε] with i hs ht hn he
  exact ⟨hs,ht,hn,he⟩

theorem Weak.neg_fst (h : Weak L b) (x : ∀ i, Y i → X i) :
    FLE L (fun i => (b i).comap (fun c => -x i c)) (fun i => (b i).comap (x i)) := by
  simpa only [Body.comap_comap, Function.comp_def] using h.neg.comap x

theorem Weak.neg_snd (h : Weak L b) (x : ∀ i, Y i → X i) :
    FLE L (fun i => (b i).comap (x i)) (fun i => (b i).comap (fun c => -x i c)) := by
  simpa only [neg_neg] using h.neg_fst (fun i c => -x i c)

theorem Weak.shear_fst (h : Weak L b) (x y : ∀ i, Y i → X i) :
    FLE L (fun i => (b i).comap (x i) + (b i).comap (fun c => x i c + y i c))
      (fun i => (b i).comap (x i) + (b i).comap (y i)) := by
  simpa only [Body.comap_add, Body.comap_comap, Function.comp_def] using
    h.shear.comap (fun i c => (x i c, y i c))

theorem Weak.shear_snd (h : Weak L b) (x y : ∀ i, Y i → X i) :
    FLE L (fun i => (b i).comap (x i) + (b i).comap (y i))
      (fun i => (b i).comap (x i) + (b i).comap (fun c => x i c + y i c)) := by
  have k := h.shear_fst (fun i c => -x i c) (fun i c => x i c + y i c)
  simp only [neg_add_cancel_left] at k
  exact ((h.neg_snd x).add_right _).trans (k.trans ((h.neg_fst x).add_right _))

theorem taps_const {K : PriceModel} {X Y : Type} [Finite X]
    (s : Finset Plane) (y : Y) :
    Body.taps K s (fun _ : X => y) = 0 := by
  unfold Body.taps
  rw [← Body.view_bot]
  exact congrArg _ (OAI.NumberTheory.ExtendedRiemannHypothesis.View.ext fun _ _ _ => by simp)

theorem Weak.const (h : Weak L b) [∀ i, Finite (Y i)] (x : ∀ i, X i) :
    ∀ᶠ i in u, (b i).comap (fun _ : Y i => x i) = 0 := by
  filter_upwards [h.taps] with i hi
  obtain ⟨s,hs⟩ := hi
  refine le_antisymm ((Body.comap_mono hs _).trans ?_) (Body.nonneg _)
  rw [Body.comap_taps, Function.id_comp, taps_const]

theorem Weak.idem (h : Weak L b) : FLE L (fun i => b i + b i) b := by
  have k := h.shear_fst (fun _ => id) (fun _ _ => 0)
  simp only [add_zero, Body.comap_id] at k
  refine k.trans (fle_eq ?_)
  filter_upwards [h.const (Y := X) (fun _ => 0)] with i hi
  rw [hi, add_zero]

/-! ### Construction -/

theorem Weak.comap (h : Weak L b) [∀ i, Finite (Y i)] [∀ i, AddCommGroup (Y i)]
    {f : ∀ i, Y i → X i} (hf : ∀ i x y, f i (x+y) = f i x + f i y) :
    Weak L (fun i => (b i).comap (f i)) where
  taps := by
    filter_upwards [h.taps] with i hi
    obtain ⟨s,hs⟩ := hi
    refine ⟨s, (Body.comap_mono hs _).trans ?_⟩
    rw [Body.comap_taps]
    exact Body.taps_mono _ (by rfl) (fun x y (e : x = y) => by rw [e])
  neg := by
    have neg (i) (y) : f i (-y) = - f i y :=
      map_neg (AddMonoidHom.mk' (f i) (hf i)) y
    simp only [Body.comap_comap, Function.comp_def, neg]
    exact h.neg_fst f
  shear := by
    simp only [Body.comap_comap, Function.comp_def, hf]
    exact h.shear_fst _ _

theorem Weak.add (h : Weak L b) (k : Weak L c) :
    Weak L (fun i => b i + c i) where
  taps := by
    classical
    filter_upwards [h.taps, k.taps] with i hi ki
    obtain ⟨s,hs⟩ := hi
    obtain ⟨t,ht⟩ := ki
    refine ⟨s ∪ t, ?_⟩
    rw [Body.taps_union]
    exact add_le_add hs ht
  neg := by
    simp only [Body.comap_add]
    exact h.neg.add k.neg
  shear := by
    simp only [Body.comap_add]
    convert h.shear.add k.shear using 1 <;> funext i <;> exact add_add_add_comm ..

theorem weak_zero : Weak L (fun i => (0 : Body (L.lab i) (X i))) where
  taps := Eventually.of_forall fun _ => ⟨∅, Body.nonneg _⟩
  neg := fle_eq (Eventually.of_forall fun _ => by simp)
  shear := fle_eq (Eventually.of_forall fun _ => by simp)

theorem weak_sum {κ : Type*} (p : Finset κ) {b : κ → ∀ i, Body (L.lab i) (X i)}
    (h : ∀ j, Weak L (b j)) : Weak L (fun i => ∑ j ∈ p, b j i) := by
  simp_rw [← Finset.sum_apply]
  exact Finset.sum_induction _ (Weak L) (fun _ _ => Weak.add) weak_zero fun j _ => h j

theorem Weak.shift (h : Weak L b) (s : ι → Plane) :
    Weak L (fun i => (b i).shift (s i)) where
  taps := by
    filter_upwards [h.taps] with i hi
    obtain ⟨t,ht⟩ := hi
    have k := Body.shift_mono ht (s i)
    rw [Body.shift_taps] at k
    exact ⟨_,k⟩
  neg := by simpa only [Body.comap_shift] using h.neg.shift s
  shear := by simpa only [Body.comap_shift,Body.add_shift] using h.shear.shift s

theorem weak_tap (s : ι → Plane) :
    Weak L (fun i => Body.tap (L.lab i) (s i) (id : X i → X i)) where
  taps := Eventually.of_forall fun i => ⟨{s i}, by simp⟩
  neg := by
    apply fle_eq
    apply Eventually.of_forall
    intro i
    rw [Body.comap_tap, Function.id_comp]
    apply le_antisymm <;> apply Body.tap_mono
    · exact fun _ _ h => congrArg Neg.neg h
    · exact fun _ _ h => neg_injective h
  shear := by
    apply fle_eq
    apply Eventually.of_forall
    intro i
    simp only [Body.comap_tap, Function.id_comp, ← Body.tap_pair]
    apply le_antisymm <;> apply Body.tap_mono
    · exact fun x y (h : x = y) => by rw [h]
    · intro x y h
      obtain ⟨h,k⟩ := Prod.mk.inj h
      rw [h] at k
      exact Prod.ext h (add_left_cancel k)

end

/-! ### Building valid probes -/

section
variable {X Y : Type} [AddCommGroup X] [AddCommGroup Y] {A : Env X} {B : Env Y}

theorem AdditiveEnv.prod (ha : AdditiveEnv A) (hb : AdditiveEnv B) :
    AdditiveEnv (A.prod B) where
  add _ _ _ _ _ hx hy := ⟨ha.add hx.1 hy.1, hb.add hx.2 hy.2⟩
  neg _ _ _ hx := ⟨ha.neg hx.1, hb.neg hx.2⟩

theorem additiveEnv_atom (I : Sector) : AdditiveEnv (Env.atom I X) where
  add _ _ _ _ _ hx hy h := congrArg₂ _ (hx h) (hy h)
  neg _ _ _ hx h := congrArg _ (hx h)

theorem additiveEnv_pi {κ : Type} [Finite κ] {X : κ → Type}
    [∀ j, AddCommGroup (X j)] {A : ∀ j, Env (X j)}
    (h : ∀ j, AdditiveEnv (A j)) :
    AdditiveEnv (Env.pi A) where
  add _ _ _ _ _ hx hy j := (h j).add (hx j) (hy j)
  neg _ _ _ hx j := (h j).neg (hx j)

end

variable [∀ i, Finite (X i)] [∀ i, AddCommGroup (X i)]
variable [∀ i, Finite (Y i)] [∀ i, AddCommGroup (Y i)]
variable [∀ i, Finite (Z i)] [∀ i, AddCommGroup (Z i)]
variable {b : ∀ i, Body (L.lab i) (X i)} {b' : ∀ i, Body (L.lab i) (Y i)}

theorem good_mono {K : PriceModel} {X : Type} [Finite X] [AddCommGroup X]
    {b : Body K X} {d e : ℝ} (h : Good b d) (k : d ≤ e) : Good b e :=
  ⟨h.sep,h.taps,h.neg.mono k,h.shear.mono k⟩

theorem valid_comap (hb : Valid L b) {f : ∀ i, Z i → X i}
    (add : ∀ i x y, f i (x+y) = f i x + f i y) (inj : ∀ i, Function.Injective (f i)) :
    Valid L (fun i => (b i).comap (f i)) :=
  ((weak hb).comap add).valid <| (valid_sep hb).mono fun _ hs => hs.comap (inj _)

theorem valid_pair (hb : Valid L b) (hb' : Valid L b')
    {f : ∀ i, Z i → X i} {g : ∀ i, Z i → Y i}
    (addf : ∀ i x y, f i (x+y) = f i x + f i y)
    (addg : ∀ i x y, g i (x+y) = g i x + g i y)
    (inj : ∀ i x y, f i x = f i y → g i x = g i y → x = y) :
    Valid L (fun i => (b i).comap (f i) + (b' i).comap (g i)) := by
  apply (((weak hb).comap addf).add ((weak hb').comap addg)).valid
  filter_upwards [valid_sep hb, valid_sep hb'] with i hs hs'
  exact (((hs.encodes_comap _).add_right _).pair ((hs'.encodes_comap _).add_left _)).mono
    (fun x y e => inj i x y (Prod.mk.inj e).1 (Prod.mk.inj e).2)

theorem valid_sum {κ : Type} [Fintype κ] {X : κ → ι → Type}
    [∀ j i, Finite (X j i)] [∀ j i, AddCommGroup (X j i)]
    {b : ∀ j i, Body (L.lab i) (X j i)}
    (hb : ∀ j, Valid L (b j))
    {f : ∀ j i, Z i → X j i}
    (add : ∀ j i x y, f j i (x+y) = f j i x + f j i y)
    (inj : ∀ i x y, (∀ j, f j i x = f j i y) → x = y) :
    Valid L (fun i => ∑ j, (b j i).comap (f j i)) := by
  apply (weak_sum _ fun j => (weak (hb j)).comap (add j)).valid
  have hs : ∀ᶠ i in u, ∀ j, (b j i).Sep :=
    eventually_all.mpr fun j => valid_sep (hb j)
  filter_upwards [hs] with i hi
  let g (z : Z i) (j : κ) := f j i z
  have hg : Function.Injective g := fun x y e => inj i x y (congrFun e)
  simpa only [Body.comap_sum, Body.comap_comap, Function.comp_def, g]
      using (Body.sep_pi hi).comap hg

theorem valid_tap (s : ι → Plane) :
    Valid L (fun i => Body.tap (L.lab i) (s i) (id : X i → X i)) :=
  (weak_tap s).valid <| Eventually.of_forall fun _ => Body.sep_tap _

theorem valid_shift (hb : Valid L b) (s : ι → Plane) :
    Valid L (fun i => (b i).shift (s i)) :=
  ((weak hb).shift s).valid <| (valid_sep hb).mono fun _ hs => hs.shift _

namespace Raw

abbrev ofBody (hb : Valid L b) : Raw L X where
  Y _ := Unit
  B _ := Env.atom default Unit
  addB _ := additiveEnv_atom _
  b i := (b i).comap Prod.fst
  valid := valid_comap hb (fun _ _ _ => rfl)
    (fun _ _ _ e => Prod.ext e (Subsingleton.elim ..))

abbrev tap (s : ι → Plane) : Raw L X :=
  ofBody (valid_tap s)

abbrev shift (P : Raw L X) (s : ι → Plane) : Raw L X :=
  { P with b := fun i => (P.b i).shift (s i), valid := valid_shift P.valid s }

abbrev prod (P : Raw L X) (Q : Raw L Y) :
    Raw L (fun i => X i × Y i) where
  Y i := P.Y i × Q.Y i
  B i := (P.B i).prod (Q.B i)
  addB i := (P.addB i).prod (Q.addB i)
  b i := (P.b i).comap (fun p => (p.1.1,p.2.1)) + (Q.b i).comap (fun p => (p.1.2,p.2.2))
  valid := by
    apply valid_pair P.valid Q.valid
    · intros; rfl
    · intros; rfl
    · intro i x y h k
      obtain ⟨h₁,h₂⟩ := Prod.mk.inj h
      obtain ⟨k₁,k₂⟩ := Prod.mk.inj k
      exact Prod.ext (Prod.ext h₁ k₁) (Prod.ext h₂ k₂)

abbrev pi {κ : Type} [Fintype κ] {X : κ → ι → Type}
    [∀ j i, Finite (X j i)] [∀ j i, AddCommGroup (X j i)]
    (P : ∀ j, Raw L (X j)) :
    Raw L (fun i => ∀ j, X j i) where
  Y i := ∀ j, (P j).Y i
  B i := Env.pi (fun j => (P j).B i)
  addB _ := additiveEnv_pi (fun j => (P j).addB _)
  b i := ∑ j, ((P j).b i).comap (fun p => (p.1 j, p.2 j))
  valid := by
    apply valid_sum (fun j => (P j).valid)
    · intros; rfl
    · intro i x y h
      exact Prod.ext (funext fun j => (Prod.mk.inj (h j)).1)
        (funext fun j => (Prod.mk.inj (h j)).2)

end Raw

end OAI.NumberTheory.Beal.ProbeCalculus
