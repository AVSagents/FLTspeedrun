module -- Revised for ShortFLT6, adapted from OpenAI.

public import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Sum

@[expose] public section
noncomputable section

namespace OAI.NumberTheory.ExtendedRiemannHypothesis.Price

open OAI.NumberTheory.Transcendence.Tensor Filter Topology

variable {A : Type} [Field A] {I : Type*} {F : I → Type} [∀ i, Field (F i)]

/-- The ring laws hold eventually for each pair of elements. -/
structure Model (l : Filter I) (φ : ∀ i, A → F i) : Prop where
  zero : ∀ᶠ i in l, φ i 0 = 0
  one : ∀ᶠ i in l, φ i 1 = 1
  add (x y : A) : ∀ᶠ i in l, φ i (x + y) = φ i x + φ i y
  mul (x y : A) : ∀ᶠ i in l, φ i (x * y) = φ i x * φ i y

variable {l : Filter I} {φ : ∀ i, A → F i}
variable {S X Y : Type} {W : Finset S → ℝ}

namespace Model

variable (m : Model l φ)
include m

lemma sum {J : Type*} (s : Finset J) (f : J → A) :
    ∀ᶠ i in l, φ i (∑ j ∈ s, f j) = ∑ j ∈ s, φ i (f j) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using m.zero
  | insert a s ha ih =>
    filter_upwards [ih, m.add (f a) (∑ j ∈ s, f j)] with i hi h
    rw [Finset.sum_insert ha, Finset.sum_insert ha, h, hi]

lemma prod {J : Type*} (s : Finset J) (f : J → A) :
    ∀ᶠ i in l, φ i (∏ j ∈ s, f j) = ∏ j ∈ s, φ i (f j) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using m.one
  | insert a s ha ih =>
    filter_upwards [ih, m.mul (f a) (∏ j ∈ s, f j)] with i hi h
    rw [Finset.prod_insert ha, Finset.prod_insert ha, h, hi]

lemma eq_zero (x : A) : ∀ᶠ i in l, φ i x = 0 ↔ x = 0 := by
  rcases eq_or_ne x 0 with rfl | hx
  · simpa using m.zero
  filter_upwards [m.mul x x⁻¹, m.one] with i h h1
  rw [mul_inv_cancel₀ hx, h1] at h
  exact iff_of_false (left_ne_zero_of_mul_eq_one h.symm) hx

lemma comp_zero : ∀ᶠ i in l, φ i ∘ (0 : X → A) = 0 :=
  m.zero.mono fun _ h => funext fun _ => h

lemma pure [Finite X] {L : Layout S X} {T : X → A} (h : L.Pure T) :
    ∀ᶠ i in l, L.Pure (φ i ∘ T) := by
  obtain ⟨s, c, f, hf, h⟩ := h
  have eqn (x : X) : ∀ᶠ i in l, φ i (T x) = φ i c * ∏ a ∈ s, φ i (f a x) := by
    filter_upwards [m.mul c (∏ a ∈ s, f a x), m.prod s (fun a => f a x)] with i h₁ h₂
    rw [h, h₁, h₂]
  filter_upwards [eventually_all.mpr eqn] with i hi
  exact ⟨s, φ i c, fun a x => φ i (f a x),
    fun a x y e => congrArg (φ i) (hf a x y e), hi⟩

lemma transfer [Fintype X] [Finite Y] {T : X → A} {U : Y → A} {f : X × Y → A}
    (h : ∀ y, U y = ∑ x, T x * f (x, y)) :
    ∀ᶠ i in l, ∀ y, φ i (U y) = ∑ x, φ i (T x) * φ i (f (x, y)) := by
  rw [eventually_all]
  intro y
  filter_upwards [m.sum Finset.univ (fun x => T x * f (x, y)),
    eventually_all.mpr fun x => m.mul (T x) (f (x, y))] with i h₁ h₂
  simp only [h, h₁, h₂]

end Model

/-- The limiting absolute value is correct eventually, on each element. -/
def Tracks (l : Filter I) (φ : ∀ i, A → F i)
    (w : ∀ i, AbsoluteValue (F i) ℝ) (v : AbsoluteValue A ℝ) : Prop :=
  ∀ x, ∀ᶠ i in l, w i (φ i x) = v x

variable {v : AbsoluteValue A ℝ} {w : ∀ i, AbsoluteValue (F i) ℝ}

lemma Tracks.all (h : Tracks l φ w v) [Finite X] (T : X → A) :
    ∀ᶠ i in l, ∀ x, w i (φ i (T x)) = v (T x) :=
  eventually_all.mpr fun x => h (T x)

namespace Model

lemma tracks_triv (m : Model l φ) :
    Tracks l φ (fun _ => trivAV _) (trivAV A) := by
  intro x
  filter_upwards [m.eq_zero x] with i h
  rw [trivAV_apply, trivAV_apply]
  classical
  exact if_congr h rfl rfl

/-- Pointwise convergence of the absolute values suffices to pass all
absolute value laws to the limit. Nonvanishing uses the inverse in the model. -/
lemma av_of_tendsto [l.NeBot] (m : Model l φ) {f : A → ℝ}
    (hf : ∀ x, Tendsto (fun i => w i (φ i x)) l (𝓝 (f x))) :
    ∃ v : AbsoluteValue A ℝ, ∀ x, v x = f x := by
  have fm (x y) : f (x*y) = f x * f y :=
    tendsto_nhds_unique_of_eventuallyEq (hf _) ((hf x).mul (hf y))
      ((m.mul x y).mono fun i hi => by simp only [hi,map_mul])
  have f1 : f 1 = 1 :=
    tendsto_nhds_unique_of_eventuallyEq (hf _) tendsto_const_nhds
      (m.one.mono fun i hi => by simp only [hi,map_one])
  refine ⟨⟨⟨f,fm⟩,fun x => ge_of_tendsto' (hf x) (fun i => (w i).nonneg _),?_,?_⟩,fun _ => rfl⟩
  · intro x
    change f x = 0 ↔ _
    constructor
    · intro hz
      by_contra h
      rw [← mul_inv_cancel₀ h, fm, hz, zero_mul] at f1
      exact zero_ne_one f1
    · rintro rfl
      exact tendsto_nhds_unique_of_eventuallyEq (hf _) tendsto_const_nhds
        (m.zero.mono fun i hi => by simp only [hi,map_zero])
  · intro x y
    apply le_of_tendsto_of_tendsto (hf _) ((hf x).add (hf y))
    filter_upwards [m.add x y] with i hi
    rw [hi]
    exact (w i).add_le _ _

lemma track_of_stable [l.NeBot] (m : Model l φ)
    (h : ∀ x, ∃ a, ∀ᶠ i in l, w i (φ i x) = a) :
    ∃ v, Tracks l φ w v := by
  choose f hf using h
  obtain ⟨v, hv⟩ := m.av_of_tendsto (w := w) (f := f)
    (fun x => tendsto_const_nhds.congr' (EventuallyEq.symm (hf x)))
  exact ⟨v, fun x => by rw [hv]; exact hf x⟩

/-- The pure-kernel bound allows passage to a limit even when the absolute
values of the kernel entries only approach the unit ball. -/
lemma kernel [Fintype X] [Fintype Y] (P : FlexPrice S v)
    {L : Layout S X} {M : Layout S Y} {T : X → A} {U : Y → A}
    {f : X × Y → A} (hf : (L.prod M).Pure f)
    (h : ∀ y, U y = ∑ x, T x * f (x,y)) :
    P.val M U ≤ P.val L T + soft 0 (fun z => logBot (v (f z))) := by
  have hf' : P.val (L.prod M) f ≤ soft 0 (fun z => logBot (v (f z))) := by
    cases isEmpty_or_nonempty (X × Y) with
    | inl _ =>
      rw [P.val_eq_bot.mpr (Subsingleton.elim f 0)]
      exact bot_le
    | inr _ =>
      obtain ⟨z,hz⟩ := Finite.exists_max (fun z => v (f z))
      rw [P.val_pure hf z hz]
      exact le_soft le_rfl (fun z => logBot (v (f z))) z
  refine le_trans ?_ (add_le_add le_rfl hf')
  rw [← P.val_tmul, funext h]
  exact (P.val_contract_le M L (fun z => T z.2 * f (z.2,z.1))).trans <|
    P.val_le_of_pull ((M.local_snd L).prod ((M.local_snd L).prod (M.local_fst L))) (fun _ => rfl)

/-- Flex prices are closed under pointwise limits along a model. -/
def flexPriceOfTendsto [l.NeBot] (m : Model l φ)
    (tr : ∀ x, Tendsto (fun i => w i (φ i x)) l (𝓝 (v x)))
    (P : ∀ i, FlexPrice S (w i))
    (p : ∀ {X : Type} [Finite X], Layout S X → (X → A) → WithBot ℝ)
    (hp : ∀ {X : Type} [Finite X] (L : Layout S X) (T : X → A),
      Tendsto (fun i => (P i).val L (φ i ∘ T)) l (𝓝 (p L T))) :
    FlexPrice S v where
  val := p
  ultra x y := by
    apply le_of_tendsto_of_tendsto (tr (x+y)) ((tr x).max (tr y))
    filter_upwards [m.add x y] with i hi
    rw [hi]
    exact (P i).ultra _ _
  val_eq_bot := by
    intro X _ L T
    constructor
    · intro hb
      funext x
      have h : logBot (v (T x)) ≤ p L T := by
        apply le_of_tendsto_of_tendsto' ((continuous_logBot.tendsto _).comp (tr (T x))) (hp L T)
        intro i
        exact (P i).entry_le_val L (φ i ∘ T) x
      simpa [hb, logBot] using h
    · rintro rfl
      exact tendsto_nhds_unique_of_eventuallyEq (hp L 0) tendsto_const_nhds
        (m.comp_zero.mono fun i hi => (P i).val_eq_bot.mpr hi)
  val_tmul := by
    intro X Y _ _ L M T U
    refine tendsto_nhds_unique_of_eventuallyEq (hp _ _) ((hp L T).add (hp M U)) ?_
    filter_upwards [eventually_all.mpr fun z : X × Y => m.mul (T z.1) (U z.2)] with i hi
    have he : φ i ∘ tmul T U = tmul (φ i ∘ T) (φ i ∘ U) := funext hi
    rw [he, (P i).val_tmul]
  val_smul L c T := by
    refine tendsto_nhds_unique_of_eventuallyEq (hp _ _)
      (((continuous_logBot.tendsto _).comp (tr c)).add (hp L T)) ?_
    filter_upwards [eventually_all.mpr fun x => m.mul c (T x)] with i h
    have he : φ i ∘ (c • T) = φ i c • (φ i ∘ T) := funext h
    rw [he, (P i).val_smul, Function.comp_apply]
  mono_kernel := by
    intro X Y _ _ L M T U f hf hv h
    let := Fintype.ofFinite Y
    have h0 : soft 0 (fun z => logBot (v (f z))) ≤ 0 := by
      rw [soft_zero]
      apply Finset.sup_le
      intro z _
      exact (logBot_mono (v.nonneg _) (hv z)).trans logBot_one.le
    refine le_trans ?_ (add_le_of_nonpos_right h0)
    refine le_of_tendsto_of_tendsto (hp M U) ((hp L T).add
      (((continuous_soft le_rfl).tendsto _).comp (tendsto_pi_nhds.mpr
        (fun z => (continuous_logBot.tendsto _).comp (tr (f z)))))) ?_
    filter_upwards [m.pure hf, m.transfer h] with i hi h'
    exact kernel (P i) hi h'

def flexPrice [l.NeBot] (m : Model l φ) (tr : Tracks l φ w v)
    (P : ∀ i, FlexPrice S (w i))
    (p : ∀ {X : Type} [Finite X], Layout S X → (X → A) → WithBot ℝ)
    (hp : ∀ {X : Type} [Finite X] (L : Layout S X) (T : X → A),
      Tendsto (fun i => (P i).val L (φ i ∘ T)) l (𝓝 (p L T))) :
    FlexPrice S v :=
  m.flexPriceOfTendsto (fun x => tendsto_const_nhds.congr' (EventuallyEq.symm (tr x))) P p hp

end Model

/-- Pointwise convergence of prices, via a family of coefficient maps. -/
def Converges (l : Filter I) (φ : ∀ i, A → F i)
    (P : ∀ i, FlexPrice S (w i)) (Q : FlexPrice S v) : Prop :=
  ∀ {X : Type} [Finite X] (L : Layout S X) (T : X → A),
    Tendsto (fun i => (P i).val L (φ i ∘ T)) l (𝓝 (Q.val L T))

lemma Converges.real {P : ∀ i, FlexPrice S (w i)} {Q : FlexPrice S v}
    (h : Converges l φ P Q) (m : Model l φ)
    [Finite X] (L : Layout S X) (T : X → A) :
    Tendsto (fun i => (P i).real L (φ i ∘ T)) l (𝓝 (Q.real L T)) := by
  rcases eq_or_ne T 0 with rfl | hn
  · refine tendsto_const_nhds.congr' ((m.comp_zero (X := X)).mono fun i hi => ?_)
    simp [hi]
  rw [WithBot.isEmbedding_coe.tendsto_nhds_iff, ← Q.val_eq_real _ hn]
  obtain ⟨x, hx⟩ := Function.ne_iff.mp hn
  refine (h L T).congr' ((m.eq_zero (T x)).mono fun i hi => (P i).val_eq_real _ ?_)
  exact Function.ne_iff.mpr ⟨x, hi.not.mpr hx⟩

namespace Model

/-- Pointwise compactness (for nonempty site space) when absolute values converge. -/
theorem price_limit_of_tendsto [Nonempty S] {u : Ultrafilter I} (m : Model u φ)
    (tr : ∀ x, Tendsto (fun i => w i (φ i x)) u (𝓝 (v x))) (P : ∀ i, Price W (w i)) :
    ∃ Q : Price W v, Converges u φ (fun i => (P i).toFlexPrice) Q.toFlexPrice := by
  classical
  have hd (x : A) : ∀ᶠ i in u, w i (φ i x) ≤ v x + 1 :=
    (tr x).eventually (ge_mem_nhds (lt_add_one _))
  let p {X : Type} [Finite X] (L : Layout S X) (T : X → A) :=
    limUnder u fun i => (P i).val L (φ i ∘ T)
  have hp {X : Type} [Finite X] (L : Layout S X) (T : X → A) :
      Tendsto (fun i => (P i).val L (φ i ∘ T)) u (𝓝 (p L T)) := by
    apply tendsto_nhds_limUnder
    let s := insert (Classical.arbitrary S) L.finite_supp.toFinset
    have hs : s.Nonempty := Finset.insert_nonempty ..
    have hL : L.supp ⊆ s := by simp [s]
    obtain ⟨b, hb⟩ := (Set.finite_range (fun x => logBot (v (T x) + 1))).bddAbove
    let B := b + ↑(W s * Real.log (Nat.card X))
    let g i := (P i).val L (φ i ∘ T)
    have he : ∀ᶠ i in u, g i ∈ Set.Icc ⊥ B := by
      filter_upwards [eventually_all.mpr fun x => hd (T x)] with i hi
      exact ⟨bot_le, (P i).val_le_of_entry_le hs hL (fun x =>
        (logBot_mono ((w i).nonneg _) (hi x)).trans (hb ⟨x,rfl⟩))⟩
    obtain ⟨a, _, ha⟩ := isCompact_Icc.ultrafilter_le_nhds (u.map g)
      (le_principal_iff.mpr he)
    exact ⟨a, ha⟩
  obtain ⟨i₀, _⟩ := (u : Filter I).eventually_true.exists
  refine ⟨{
    toFlexPrice := m.flexPriceOfTendsto tr (fun i => (P i).toFlexPrice) p hp
    width_nonneg := (P i₀).width_nonneg
    width_singleton := (P i₀).width_singleton
    direct := ?_
  }, hp⟩
  intro X J _ _ s L T hs hL hT
  have hc := continuous_soft (I := J) ((P i₀).width_nonneg _ hs)
  refine tendsto_nhds_unique_of_eventuallyEq (hp L (∑ j, T j))
    ((hc.tendsto _).comp (tendsto_pi_nhds.mpr fun j => hp L (T j))) ?_
  filter_upwards [m.zero, eventually_all.mpr fun x => m.sum Finset.univ (fun j => T j x)]
    with i hi hsum
  have he : φ i ∘ (∑ j, T j) = ∑ j, φ i ∘ T j := funext fun x => by simp [hsum]
  rw [he]
  exact (P i).direct hs hL (fun a ha j k x y h hx hy =>
    hT a ha j k x y h (fun e => hx (by simp [e, hi])) (fun e => hy (by simp [e, hi])))

/-- Pointwise compactness (for nonempty site space). -/
theorem price_limit [Nonempty S] {u : Ultrafilter I} (m : Model u φ)
    (tr : Tracks u φ w v) (P : ∀ i, Price W (w i)) :
    ∃ Q : Price W v, Converges u φ (fun i => (P i).toFlexPrice) Q.toFlexPrice := by
  exact m.price_limit_of_tendsto (fun x => tendsto_const_nhds.congr' (EventuallyEq.symm (tr x))) P

theorem cold_limit {u : Ultrafilter I} (m : Model u φ) (P : ∀ i, ColdPrice (F i)) :
    ∃ Q : ColdPrice A, Converges u φ (fun i => (P i).toFlexPrice) Q.toFlexPrice := by
  obtain ⟨Q, hQ⟩ := m.price_limit m.tracks_triv fun i => (P i).toPrice
  refine ⟨⟨Q, ?_⟩, hQ⟩
  intro X _ L T a ha
  exact tendsto_nhds_unique_of_eventuallyEq (hQ _ T)
    (((continuous_scaleBot ha).tendsto _).comp (hQ L T))
    (.of_forall fun i => (P i).hom _ _ ha)

end Model
end OAI.NumberTheory.ExtendedRiemannHypothesis.Price
