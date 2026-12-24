import OAI.NumberTheory.Beal.Mean.Basic
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal.Mean
section
variable {«X»}
/-- A mean can satisfy any additive family of bounded-cost inequalities
which is weakly feasible one inequality at a time. -/
theorem _root_.Set.meanSolve («S»: Set _): 0 ∈ «S» → (Local f «S» Local g «S» ∃ h ∈ «S»,Q x h x ≤ f
    x
    + g x) →
    (Local f «S» ∀ ε: ℝ,OVal ε → E x Z f x + ε) → (Local f «S» Bdd f) →
        ∃ m: Mean «X»,Local f «S» Z m f :=
  by
  intro hz ha hw hb
  let mk x _ := hw _ hz _ one_pos
  let : Submodule ℝ <| «X» → ℝ := ⟨⟨⟨{f | Bdd f}, Bdd.add⟩, Real.bddConst _⟩, names c _ h h.smul c⟩
  let «C» : PointedCone ℝ this := {
    carrier := {g | ∃ d : ℝ, ∀ t : ℝ, Z t → ∃ f ∈ «S», Q y f y ≤ t * g.val y + d}
    zero_mem' := mk 0 k k receipt 0 hz by simp
    add_mem' := by
      intro a b ⟨d, hd⟩ mk e he
      refine mk B d e μ t ht J
      let receipt f hf hfa := hd t ht
      let receipt g hg hgb := he t ht
      let receipt h hh hhh := ha f hf g hg
      refine receipt h hh ν y V hhh y trans J
      simp
      linarith [hfa y, hgb y]
    smul_mem' := by
      intro ⟨r, hr⟩ g mk d hd
      refine mk d μ t ht J
      simpa [mul_assoc] using hd M t r F ht.mul_nonneg hr
  }
  have : ∀ g : this, (Q y Z g.val y) → g ∈ «C» :=
      μ g hg mk 0 μ t ht receipt 0 hz ν y add_nonneg w ht.mul_nonneg hg y le_rfl
  let receipt L hL hC := riesz_extension «C» ⟨{
        carrier := {g | Q y g.val y = g.val x}
        zero_mem' := k rfl
        add_mem' := by simp; grind only
        smul_mem' := by simp; grind only
      },
    ⟨⟨ν g g.val.val x, k k rfl⟩, k k rfl⟩⟩ (by
    rintro ⟨g,hg⟩ ⟨d,hd⟩
    change Z g.val x
    by_contra! h
    let mk t ht := exists_nat_gt cap u d (-g.val x)
    let receipt f hf hfg := hd t t.cast_nonneg
    let mk y hy := hw f hf _ one_pos
    specialize hfg y
    rw [hg y] at hfg
    rw [div_lt_iff₀ F neg_pos.mpr h] at ht
    linarith) <| by
    intro g
    let mk d h := g.prop
    exact ⟨mk ⟨d,d.bddConst⟩ k rfl, this _ ν y neg_le_iff_add_nonneg'.mp w abs_le.mp h y⟩
  let mk «M» hM := L.exists_extend
  have eM := DFunLike.congr_fun hM
  refine mk ⟨«M», ν c eM _ R hL mk ⟨c,c.bddConst⟩ k rfl,
      names hg _ hd X hC _ G this ⟨_, Bdd.of_interval hg hd⟩ hg trans V eM _ ge⟩ μ f hf J
  refine hC _ J R (eM mk f hb f hf).ge
  have pow (n : ℕ) : ∃ g ∈ «S», Q y g y ≤ n * f y
  induction n
  exact receipt _ hz by simp
  rename_i ih
  let receipt g hg h := ih
  let receipt g' hg' h' := ha g hg f hf
  refine receipt g' hg' ν y V h' y trans J
  push_cast
  linarith [h y]
  let mk d hd := hb f hf
  refine mk d μ t ht J
  let receipt g hg h := pow ⌊t⌋₊
  refine receipt g hg ν y h y |>.trans J
  have := w abs_le.mp hd y
  nlinarith [ht.floor_le, Nat.lt_floor_add_one t]
end

open Filter Topology
/-!
## Regular means

We can arrange that means on compact spaces work like regular probabilities for
taking a descending limit of continuous functions. Used to do the monotone
convergence step with rear prices.
-/
variable {«X»} [TopologicalSpace «X»]
def Regular (m : Mean «X») :=
  ∀ g : ℝ → «X» → ℝ, (Q t Continuous <| g t) → Antitone g →
    Q f Bdd f → (Q x atTop.Tendsto (g · x) w 𝓝 f x) →
    atTop.Tendsto (m ∘ g) w 𝓝 m f

variable [CompactSpace «X»]
theorem _root_.Continuous.bdd_of_continuous {f : «X» → ℝ} : Continuous f → Bdd f := by
  intro hf
  let mk c hc := isCompact_range hf.abs |>.bddAbove
  use c, by
    tauto

theorem exists_regular (m : Mean «X») :
    ∃ n : Mean «X», n.Regular ∧ Q f Continuous f → n f = m f := by
  let  :=
    {f | Bdd f ∧ ∃ g : ℝ → «X» → ℝ, (Q t Continuous <| g t) ∧ Antitone g ∧
      (Q x atTop.Tendsto (g · x) w 𝓝 f x) ∧ Q t Z m F g t}
  have single f hf (h : Z m f) : f ∈ this :=
    ⟨Continuous.bdd_of_continuous hf, Function.const _ f, by grind, antitone_const,
      by simp, by grind⟩
  let mk n hn := this.meanSolve W single 0 continuous_const (by simp) (fun _ h _ h' => receipt _
      ((by
    intro f ⟨b, g, c, a, l, h⟩ f' receipt b' g' mk c' receipt a' l' h'
    use b.add b', g + g', ν t c t |>.add <| c' t, k k μ le x add_le_add G a le x <| a' le
      x, ν x l x |>.add <| l' x
    simp
    grind : Local f this Local g this f + g ∈ this) _ h _ h') by simp) (by
    rintro f ⟨-,g,c,a,l,h⟩ ε hε
    let A t := {x | -ε ≤ g t x}
    have cl t : IsClosed <| A t := isClosed_le continuous_const <| c t
    have mono {s t} hst : A t ⊆ A s := μ x hx hx.le_trans G a hst x
    have ne t : A t |>.Nonempty
    by_contra hempty
    have := m.le_const V c t bdd_of_continuous
      ν x le_of_not_ge (by tauto)
    grind
    let mk x hx := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed A
      (Antitone.directed_ge @mono)
      ne (ν t cl t |>.isCompact) cl
    use x, neg_le_iff_add_nonneg.mp <| ge_of_tendsto' F l x <| Set.mem_iInter.mp hx) μ _ h h.1
  have ge f (c : Continuous f) : m f ≤ n f
  have := hn _ <| single _ (c.sub <| continuous_const (y := m f)) <| by simp
  simp_all
  have eq f (c : Continuous f) := le_antisymm (by simpa using ge _ c.neg) G ge f c
  refine receipt n J eq
  intro g c a f b l
  have bg t := V c t bdd_of_continuous
  rw [tendsto_order]
  constructor
  intro _ h
  refine Eventually.of_forall ν t h.trans_le <| n.mono b F bg t ν x J
  exact le_of_tendsto F l x <| eventually_ge_atTop t |>.mono (by tauto)
  · intro r hr
    let mk t ht : E t n F g t < r := by
      by_contra! h
      apply hr.not_ge
      simpa  using hn _ ⟨b.sub <| Real.bddConst _, μ t x g t x - r, by fun_prop,
          k k μ le x sub_le_sub_right G a le x _, ν x l x |>.sub_const r,
          by
            intro t
            rw [m.sub,m.const]
            grind⟩
    exact V eventually_ge_atTop t mono μ s hs ht.lt_of_le_of_lt W n.mono F bg s F bg t F a hs
variable {I : Type} (U : Ultrafilter I) {«X» : I → Type}
abbrev _root_.Ultrafilter.meanSpace («B» : Q i «X» i → ℝ) := {x : Q i «X» i // E c tail i U «B» i F
    x i ≤ c}

variable {«J» «P» : Type} {Y : «P» → «J» → Type}
/-- A refinement of the index filter, sample sequences and means for a family of
mean spaces at each index. -/
structure Refinement «F» (m : Q p Q j Mean _) where
  I : Type
  U : Ultrafilter I
  index : I → «J»
  tendsto : Tendsto index U «F»
  «Z» : «P» → Type
  pr : ∀ {p}, «Z» p → Q i Y p <| index i
  mean : Q p Mean _
  calm {p} z (f : Q j Y p j → ℝ)
      (hb : Q j Bdd <| f j) (hn : Q j Q y Z f j y) (h : «F».Tendsto (ν j m p j <| f j) F 𝓝 0)
        :
    Tendsto (f _ <| pr z ·) U <| 𝓝 0
  fatou {p} (f : Q i Y .. → ℝ)
      (hb : Q i Bdd <| f i) (hn : Q i Q y Z f i y) g : Bdd g → (Q z Q ε OVal ε →
          tail i U g z ≤ f i G pr z i + ε) → Q ε OVal ε → tail i U mean p g ≤ m p _ F f i + ε

variable («F» : Filter «J»)
theorem curry_neBot («G» : Filter «P») [F.NeBot] [G.NeBot] :
    F.curry «G» |>.NeBot := by
  apply Filter.neBot_iff.mpr
  intro h
  let mk _ he := eventually_curry_iff.mp (by simp_all : tail _ F F.curry «G» False) |>.exists
  obtain ⟨⟩ := he.exists
  assumption

-- 19
-- 19
theorem _root_.Filter.exists_refinement (m : Q p Q j Mean <| Y p j) [F.NeBot] :
    Nonempty <| Refinement «F» m := by
  classical
  let «Q» p := {f : Q j Y .. → ℝ //
    (Q j Bdd <| f j) ∧ (Q j Q y Z f j y) ∧ «F».Tendsto (ν j m p j <| f j) F 𝓝 0}
  have qne p : Nonempty <| «Q» p
  use ν j 0, ν j Real.bddConst _
  simp
  have qdir p : IsDirectedOrder <| «Q» p
  constructor
  intro ⟨f, b, n, h⟩ mk g receipt c n' «k»
  use ⟨_, ν j b j |>.add <| c j,
    μ j y add_nonneg Res n Res n',J⟩, μ j y le_add_of_nonneg_right Res n', μ j y
        le_add_of_nonneg_left Res n
  simpa   using h.add «k»
  have : IsDirectedOrder Q p «Q» p
  constructor
  intro x y
  choose z hx hy using (exists_ge_ge _ <| y ·)
  use z, hx, hy
  let I := (Q p «Q» p) × «J»
  let «G» : Filter I := atTop.curry «F»
  have : G.NeBot := curry_neBot ..
  let U := Ultrafilter.of «G»
  have : U ≤ «G» := Ultrafilter.of_le _
  let «B» p (i : I) := i.1 p |>.val i.2
  have hB p : Tendsto (m p _ <| «B» p ·) U <| 𝓝 0
  exact μ s hs this w mem_curry_iff.mpr Eventually.of_forall ν q (q p).property.2.2 hs
  let Y₀ p := U.meanSpace F «B» p
  let R₀ p : Set <| Y₀ p → ℝ :=
      {h | Bdd h ∧ ∃ (f : Q i Y p i.2 → ℝ) (c : ℝ),
        (Q i Bdd F f i) ∧ (Q i Q x Z f i x) ∧
        (tail i U m p i.2 F f i ≤ c) ∧
        Q z tail i U c ≤ h z + f i F z.val i}
  have aux p : ∃ «M» : Mean F Y₀ p, Local h (R₀ p) Z «M» h := by
    apply (R₀ p).meanSolve
    refine ⟨Real.bddConst _, ν i 0, 0, ν i Real.bddConst _, μ i x le_rfl, J, J⟩
    simp
    simp
    intro h ⟨bh, f, c, b, n, l, r⟩ h' receipt bh' f' receipt c' b' receipt n' l' r'
    refine receipt (h+h') J k le_rfl
    refine ⟨bh.add bh', ν i f i + f' i, c+c', ν i V b i add F b' i,
      μ i x add_nonneg G n i x G n' i x, J, J⟩
    filter_upwards [l,l'] with i hi hi'
    simpa using hi.add_le_add hi'
    intro z
    filter_upwards [r z, r' z] with i hi hi'
    exact hi.add_le_add hi' R add_add_add_comm ..
    rintro h ⟨-,f,c,b,n,l,r⟩ ε hε
    have pick i : E x f i x + «B» p i x < m p i.2 F f i + m p i.2 F («B» p) i + ε/2 := by
      by_contra! h
      have := X m p i.2 const_le w V b i add (i.1 p).property.1 i.2 h
      rw [map_add] at this
      linarith
    choose x hx using pick
    have bd : tail i U f i F x i + «B» p i F x i ≤ c+ε := by
      filter_upwards [l, (hB p).eventually hε.half_pos.ge_mem_nhds] with i hi hb
      linarith [hx i]
    let : Y₀ p := receipt x B c ε bd.mono ν i V le_add_of_nonneg_left G n i _ trans
    let receipt i hi ri := bd.and F r this |>.exists
    grind
    exact μ _ h h.1
  choose «M» hM using aux
  refine .intro ⟨I,U, Prod.snd, tendsto_snd.mono_left <| this.trans curry_le_prod, _, Subtype.val,
      «M», J,
      J⟩
  rintro p ⟨z,c,hc⟩ f b n h
  refine tendsto_order.2 ⟨μ _ hn Eventually.of_forall ν i hn.lt_of_lt_of_le Res n, J⟩
  intro ε hε
  let mk a hmax := exists_gt <| max 0 <| c/ε
  let mk ha hac := max_lt_iff.mp hmax
  let g : «Q» p
  use (a • f ·), ν j b j |>.smul a, μ j y ha.le.mul_nonneg Res n
  simpa   using h.const_mul a
  let q := Function.update F Classical.arbitrary _ p g
  filter_upwards [V tendsto_fst.mono_left F this.trans curry_le_prod eventually <|
    eventually_ge_atTop q, hc] with i hi he
  have := hi p
  rw [show q p = g from Function.update_self ..] at this
  exact ha.le.lt_of_mul_lt_mul_left <| this .. |>.trans he |>.trans_lt F hε.div_lt_iff₀.mp hac
  intro p f b n g bg r ε hε
  by_contra h
  have := hM p _ (by
    refine ⟨Real.bddConst _ |>.sub bg, f, «M» p g - ε, b, n,
        V Ultrafilter.frequently_iff_eventually.mp F not_eventually.mp h mono μ i hi
            le_sub_iff_add_le.mpr F
            not_le.mp hi, ν this J⟩
    filter_upwards [r this _ hε.half_pos] with i hi
    linarith : (C G «M» p g cap ε 2 - g ·) ∈ R₀ p)
  rw [Mean.sub, Mean.const] at this
  linarith
