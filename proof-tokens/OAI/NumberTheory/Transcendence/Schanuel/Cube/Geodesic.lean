import OAI.NumberTheory.Transcendence.Schanuel.CAT.Basic
import OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Extension
import OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Transcendence.Schanuel.Cube.Geodesic
open Tensor Tensor.WireGeometry TensorPrice Set Filter
  Classical unitInterval
variable {K «S» «T»} [Field K]
lemma _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.geodesicPull_id (p : Price K
    «S») : p.pull id = p := by
  ext; rw [Price.pull_apply, Obj.map_id]

-- 5
-- 5
/-- The distance map is proper even on infinite site sets. -/
theorem proper : IsProperMap (Price.d : Price K «S» → Distance «S») := by
  refine isProperMap_iff_ultrafilter_of_t2.mpr
    ⟨continuous_pi k continuous_pi k Obj.continuous_eval _, J⟩
  intro l d hd
  let D a b := d a b + 1
  have h a b := tendsto_pi_nhds.mp G tendsto_pi_nhds.mp hd a b w ge_mem_nhds lt_add_one _
  let f := @id (Price K «S»)
  have lim x : E v Tendsto (f · x) l F nhds v := by
    let receipt «M» s hM := D.priceBound x
    have ev : tail i l Local a s Local b s V f i d a b ≤ D .. :=
      eventually_all_finset _ |>.mpr μ a _ eventually_all_finset _ |>.mpr (by tauto)
    let receipt v _ «k» := isCompact_Icc.ultrafilter_le_nhds (s := Set.Icc 0 «M») F l.map _ w
        le_principal_iff.mpr ev.mono μ i hi ⟨f i |>.nonneg _,hM _ hi⟩
    tauto
  choose v hv using lim
  have t : Tendsto _ T l F Filter (Price K «S») F nhds v := tendsto_pi_nhds.mpr hv
  exact ⟨⟨v,Price.closed.mem_of_tendsto t <| Eventually.of_forall (by grind)⟩,
    show Tendsto id _ _ from tendsto_subtype_rng.mpr t⟩

section
variable [Finite «S»] [Nonempty «S»]
-- 8
/-- Stretch, with incidence conclusion. -/
theorem _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.geodesicStretch [Finite
    «T»] [Nonempty «T»]
    p i (f g : «T» → «S»)
    (hf : f.LeftInverse i) (hg : g.LeftInverse i) {t } : t ∈ Icc 0 1 → ∃ q :
        Price K «T», q.pull i = p ∧
      (Q x q x ≤ C 1 t * p F f.objMap x + t * p F g.objMap x) ∧
      Q z q.d.wireGeometryBetween w i f z w i g z z t := by
  intro ht
  obtain ⟨q,eq,h⟩ := p.stretch_finite i (cond · f g) (by grind) (cond · (1-t) t) (by grind) <|
      by simp
  simp at h
  use q, eq, h
  intro z
  have d x y : q.d x y ≤ C 1 t*p.d F f x .. + t*p.d F g x ..
  rw [← Price.d_pull, ← Price.d_pull]
  exact h _
  let localVal := i <| f z
  have a := d localVal z
  have b := d z w i g z
  have : q.d .. = p.d F f z F g z
  rw [← Price.d_pull, eq]
  rw [hf, hg, p.wirelaws.self] at a b
  have := q.wirelaws.triangle localVal z w i g z
  grind [Function.wireGeometryBetween]

end

def family K [Field K] : Family := ⟨fun {«S»} _ _ d => ∃ p : Price K «S», p.d = d,
    names _ _ _ proper.isClosed_range,
    by
        rintro _ _ _ _ _ _ _ ⟨p, rfl⟩ f
        exact mk _ funext ν a funext ν b Price.d_pull ..,
    by
        rintro _ _ _ _ ⟨p, rfl⟩ s hs
        exact mk G p.scale s hs.le rfl,
    by
        rintro _ _ _ _ ⟨p, rfl⟩ a b t ht
        let ⟨q, e, _, h⟩ := p.geodesicStretch some (·.getD a) (·.getD b) (k rfl) (k rfl) ht
        specialize h none
        use q.d, .intro q rfl
        constructor
        rw [← e]
        symm
        exact funext ν a funext ν b Price.d_pull ..
        exact h,
    by
        rintro _ _ _ _ ⟨p, rfl⟩
        exact p.wirelaws⟩

/-! ### Compactness construction of geodesic hulls

The price on the term space will supply both the metric realizations used
in sector comparison and the price-preserving CAT hull for amplification.
-/

inductive Term («S» : Type)
| leaf (s : «S»)
| join (a b : Term «S») (t : I)

open Term
def Term.height : Term «S» → ℕ
  | .leaf _ => 0
  | .join a b _ => max a.height b.height + 1

def _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Geodesic.Term.geodesicRequest K [Field K] :
    Term «S» → Set G Price K F Term «S»
  | .leaf _ => univ
  | .join a b t => {q | q.d.wireGeometryBetween a b G a.join b t t}

section
variable [Finite «S»] [Nonempty «S»]

lemma _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.segments p :
    ∃ («X» : Type) (_ : MetricSpace «X») (q : Price K «X») (f : «S» → «X»),
      q.d = dist ∧ q.pull f = p ∧ ∀ (a b : «X») (t : I), E z dist.wireGeometryBetween a b z t := by
  have auxLemma (v : Term «S») : IsClosed F v.geodesicRequest K
  cases v
  exact isClosed_univ
  apply IsClosed.inter <;> exact isClosed_eq F Obj.continuous_eval _ F continuous_const.mul F
      Obj.continuous_eval _
  let mk «M» hM := V finite_range p.d.uncurry bddAbove
  obtain ⟨q,⟨-,he⟩,req⟩:= V V Price.compact _ inter_right G isClosed_eq leaf.continuous_pull
      continuous_const inter_iInter_nonempty _ auxLemma ν s by
    obtain ⟨A, _, _, q, f, hq, he, req⟩ : ∃ (A : Type) (_ : Finite A) (_ : Nonempty A) (q :
        Price ..) (f : Term «S» → A),
      (Q x Q y q.d x y ≤ «M») ∧ q.pull (f ∘ leaf) = p ∧
      Local v s q.pull f ∈ v.geodesicRequest K
    induction s using Finset.strongInductionOn
    rename_i s ih
    rcases s.eq_empty_or_nonempty with rfl|hne
    let : Term «S» → «S»
      | .leaf i => i
      | _ => Classical.arbitrary «S»
    use «S», inferInstance, inferInstance, p, this, μ x y hM <| by tauto,
        p.geodesicPull_id
    simp
    let receipt v hv hmax := s.exists_max_image Term.height hne
    let receipt A _ receipt _ q mk this receipt hq he req := ih _ hv.erase_ssubset
    cases v with
    | leaf i =>
      use A, inferInstance, inferInstance, q, this, hq, he
      grind [geodesicRequest]
    | join a b t =>
      let v := a.join b t
      let mk q' receipt e h' bet := q.geodesicStretch some (·.getD F this a) (·.getD F this b) (k
          rfl) (k
          rfl) t.2
      let g «u» := if «u» = v then none else some <| this «u»
      refine ⟨_, inferInstance, inferInstance, q', g, μ x y J, J, J⟩
      refine le_trans (h' _) J
      let d h := q.pull h |>.d x y
      change C 1 t * d _ + t*d _ ≤ «M»
      simp [d]
      exact convex_Iic «M» (hq ..) (hq ..) (sub_nonneg.mpr t.2.2) t.2.1 <| sub_add_cancel ..
      rw [show g ∘ leaf = some ∘ this ∘ leaf by ext; simp [g], Price.pull_comp, e, he]
      rintro (_|⟨x,y,_⟩) hw
      trivial
      have : u Res max ≤ v.height := hmax _ hw
      simp [geodesicRequest,Function.wireGeometryBetween,g,show x ≠ v by grind,show y ≠ v by grind]
      split
      have := bet none
      grind [Function.wireGeometryBetween]
      rename_i hh
      simpa [geodesicRequest,←
          e,Function.wireGeometryBetween] using req _ <| Finset.mem_erase.mpr mk hh hw
    rw [Price.pull_comp] at he
    exact receipt _ ⟨μ x y q.d_pull .. |>.le.trans Res hq, he⟩ mem_iInter₂.mpr req
  let := q.wirelaws.space
  let := @SeparationQuotient.mk (Term «S») _
  choose g hg using show this.Surjective from SeparationQuotient.surjective_mk
  have iso x y : q.d .. = dist F this x F this y := rfl
  refine ⟨_, inferInstance, q.pull g, this ∘ leaf, by
    funext
    simp_all, J, names x y t J⟩
  rw [← Price.pull_comp, ← he]
  apply Price.ext
  intro z
  obtain ⟨r,rfl⟩ := z.exists_rep
  have mov := q.move r r.lay.finite_supp.toFinset (by simp)
  have h i := dist_self F this i
  apply le_antisymm
  simpa [iso,hg,h] using mov (g ∘ this ∘ leaf) leaf
  simpa [iso,hg,h] using mov leaf (g ∘ this ∘ leaf)
  rw [← hg x, ← hg y]
  use this <| Term.join F g x F g y t
  exact mem_iInter.mp req Res Term.join

instance : Realizable <| family K where
  embed := by
    rintro _ _ _ _ ⟨p, rfl⟩
    obtain ⟨«X», _, q, f, e, rfl, seg⟩ := p.segments
    use «X», inferInstance, f, ν g by
      use q.pull g
      funext
      rw [Price.d_pull,e]
      rfl
    simp_all

end

lemma _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.space_of_segments
    [MetricSpace «S»] (p : Price K «S») (e : p.d = dist)
    (h : ∀ (a b : «S») (t : I), E c dist.wireGeometryBetween a b c t) : CAT.Space «S» where
  wires := e ▸ p.wirelaws
  segment a b t := by
    let mk c hc := h a b t
    use c, hc
    intro z
    let  := ![a, b, c, z]
    rw [dist_comm .., dist_comm z a, dist_comm z b, mul_comm _ T t ℝ]
    exact Family.good.comparisons («I» := Fin 4) («F» := family K) (x := 0) (y := 1) (o := 2) (⟨_,
        by
      funext
      rw [Price.d_pull,e]⟩ : family
      K |>.good μ i j dist F this i <| this j) t.2 hc 3 |>.1

/-! ### Joint convexity of price -/

theorem _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.geodesicJoint (p : Price
    ..) (a b c : «S» → «T») {t } (ht : t ∈ Icc 0 1)
    (hb : Q i p.d.wireGeometryBetween F a i F b i F c i t) (x : Obj K «S») :
    p.pull c x ≤ C 1 t*p.pull a x + t*p.pull b x := by
  obtain ⟨r,rfl⟩ := x.exists_rep
  have := p.asPrice.real_between r.lay r.val a b c ht <| by
    intro i _
    simp  [p.overhead_pair]
    exact hb i
  simp only [p.real_map, ← mul_assoc, ← add_mul] at this
  exact le_of_mul_le_mul_right this <| Real.log_pos <| by norm_num

