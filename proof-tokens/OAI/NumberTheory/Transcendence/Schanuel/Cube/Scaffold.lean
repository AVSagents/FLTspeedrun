import OAI.NumberTheory.Transcendence.Schanuel.Cube.Basic
import OAI.NumberTheory.Transcendence.Schanuel.Cube.Displacement
import OAI.NumberTheory.Transcendence.Schanuel.Cube.Geodesic
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Transcendence.Schanuel.Cube
section
open Tensor TensorPrice Set Filter Topology
  Classical
variable {K «S»} [Field K]
/-- Planar and minimal among such. -/
structure Base (H : Price K Plane)  where
  dist : H.d = dist
  minimal p : p.d = Dist.dist → (Q x p x ≤ H x) → p = H

lemma minimal {D : Set <| Price K «S»} : D.IsCompact → D.Nonempty → ∃ p ∈ D, Local q D (Q x q x
    ≤ p x) → q = p :=
  by
  intro h hne
  let : PartialOrder <| Price K «S» :=
    PartialOrder.lift (OrderDual.toDual ·.1) Subtype.val_injective
  obtain ⟨p₀, hp₀⟩ := hne
  refine zorn_le_nonempty₀ D J p₀ hp₀ |>.elim <| fun p mk _ m =>
    receipt p m.prop names _ g «k» m.eq_of_le g «k»
  intro c hc hc' y hy
  have : Nonempty c := .intro mk y hy
  have := hc'.directedOn.isDirectedOrder
  let receipt p hp hp' := h.exists_mapClusterPt (f := atTop)
    <| le_principal_iff.mpr <| mem_map.mpr <| Eventually.of_forall fun x : c => hc x.2
  use p, hp
  intro z hz x
  exact X isClosed_le x.continuous_eval continuous_const mem_of_mapClusterPt hp' F V
      eventually_ge_atTop T G .«mk» z hz c mono (by tauto)

variable {p : Price K Plane}

def zoom (p : Price K Plane) {t : ℝ} (ht : OVal t) :=
  by
  apply p.pull (t • ·)|>.scale t⁻¹
  positivity
variable {p : Price K Plane}

def Base.homog (h : Base p) :=
  (by
    have small t (ht : OVal t) hle  x : p.pull _ x = t * p x
    rw [← ht.ne'.inv_mul_eq_iff_eq_mul₀]
    exact congrArg (· x) <| h.minimal _ (by
          funext
          rw [zoom]
          change t⁻¹ * (p.pull (t • ·)).d .. = _
          rw [Price.d_pull,h.dist,dist_smul₀,ht.le.norm_of_nonneg,ht.ne'.inv_mul_cancel_left₀] : X
              zoom p ht d = Dist.dist) <| by
          intro x
          rw [zoom, Price.scale_apply, ht.inv_mul_le_iff₀]
          have := p.geodesicJoint (k 0) id (ν i C 1 t • (0 : Plane) + t • i) ⟨ht.le, hle⟩ (by
            intro
            rw [h.dist, ← AffineMap.lineMap_apply_module]
            constructor <;> simp_all [ht.le]) x
          rw [Price.geodesicPull_id, show p.pull _ x = 0 from Price.colocate ..] at this
          simp_all
    intro t ht x
    rcases ht.eq_or_lt with rfl|ht
    simp; exact Price.colocate ..
    rcases le_total t 1 with le|le
    tauto
    have := small _ (by positivity) le.inv_le_one_of_one_le₀ G Function.objMap (t • ·) x
    rw [Price.pull_apply, Function.objMap_map, show _ ∘ (t • ·) = id from
      funext k ht.ne'.inv_smul_smul₀ _, Obj.map_id] at this
    exact ht.ne'.inv_mul_eq_iff_eq_mul₀.mp this.symm : Homog p)

/-! ### Finite test for minimality -/

/-- Placement already large enough to certify the needed lower bound,
using a finite test list. -/
def _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.cubeCertified (H : Price K
    Plane) v «T»
    (L : Finset <| Obj K «S») η   :=
  ∀ q : Price ..,
    (Q i Q j |q.d i j - dist F v i F v j| ≤ η) →
    (Local x L q x ≤ H.pull v x + η) →
    H.pull v «T» - 1/8 ≤ q «T»

/-! ### Reduction to certified placement -/

variable {ι «B»}
variable (d : Device K ι «B») («k» : «S» → ι)
abbrev Device.reindex :=
  { d with tile := (d.tile · ∘ «k») }

/-- Data after enlarging placement. -/
structure Challenge K ι [Field K] where
  H : Price K Plane
  base : Base H
  v : ι → Plane
  «T» : Obj K ι
  L : Finset _
  target : «T» ∈ L
  η : ℝ
  pos : OVal η
  le : η ≤ 1/4
  cert : H.cubeCertified v «T» L η

def Challenge.Won (c : Challenge K ι)  :=
  ∃ «w» : Outline c.H, Q t E d t ≤ d.N ∧ Good «w» c.v c.T c.L d
lemma _root_.Function.cubeReduction (win : ∀ {ι } [Fintype ι] [Nonempty ι] (c : Challenge K ι),
    c.Won)
    {H : Price K Plane} : Base H → H.Square := by
  intro h «S» _ _ s «T» L
  obtain ⟨A, «B», η, hη, le, g⟩ : ∃ (A : Finset Plane) («B» : Finset _) (η : ℝ), OVal η ∧ η ≤ 1/4 ∧
      ∀ p : Price K Plane,
        (Local a A Local b A |p.d a b - dist a b| ≤ η) →
        (Local x «B» p x ≤ H x + η) → H F s.objMap «T» - 1/8 ≤ p F s.objMap «T»
  by_contra! bad
  -- Take a sufficiently fine net of counterexamples.
  let := Finset Plane × Finset G Obj K Plane × ℕ
  let «F» : Ultrafilter this := Ultrafilter.of <| atTop ×ˢ atTop ×ˢ atTop
  have f : T «F» F Filter this ≤ atTop ×ˢ atTop ×ˢ atTop := Ultrafilter.of_le _
  have ta  := tendsto_fst.mono_left f
  have tb := tendsto_snd.mono_left f
  choose p hd hb hlo using fun i : this => bad i.1 i.2.1 G min cap 1 T u i.2.2 ℝ (1/4)
      (by positivity) Res min_le_right
  have  := by
    have := V tendsto_one_div_add_atTop_nhds_zero_nat.comp F V tendsto_snd.comp tendsto_snd
        mono_left f min <| tendsto_const_nhds (x := T 1 ℝ /4)
    rwa [min_eq_left <| by norm_num] at this
  -- Compactness via distance projection being proper.
  obtain ⟨q,hq,lq⟩ := Geodesic.proper.ultrafilter_le_nhds_of_tendsto (by
    refine tendsto_map'_iff.mpr F tendsto_pi_nhds.mpr ν a tendsto_pi_nhds.mpr ν b
        tendsto_iff_dist_tendsto_zero.mpr G this.squeeze_zero' (by simp)
            J
    filter_upwards [ta.eventually <| eventually_finset_mem_atTop a,
      ta.eventually <| eventually_finset_mem_atTop b] with i ha hb'
    tauto : Tendsto Price.d (F.map p : Filter <| Price K Plane) <| 𝓝 dist)
  have l x := V V Obj.continuous_eval x tendsto q comp lq
  have := h.minimal q hq <| by
    intro x

    simpa using le_of_tendsto_of_tendsto F l x F tendsto_const_nhds.add this (by
      filter_upwards [tendsto_fst.comp tb |>.eventually <|
      eventually_finset_mem_atTop x] with i hi
      tauto)
  have := le_of_tendsto' F l F s.objMap «T» (hlo · |>.le)
  grind
  let D := insert 0 <| range s ∪ A ∪ ⋃ x ∈ «B», x.supp
  let v : D → Plane := Subtype.val
  let f := v.invFun
  have e {a} ha : v _ = a := Function.invFun_eq mk G .«mk» _ ha rfl
  have : v ∘ f ∘ s = s := funext (e <| .inr <| .inl <| .inl <| mem_range_self ·)
  let ft : Fintype D := (finite_range s |>.union A.finite_toSet |>.union <| B.finite_toSet.biUnion
      μ x _ x.finite_supp).insert _ |>.fintype
  have cert : H.cubeCertified v ((f ∘ s).objMap «T») (B.image f.objMap) η
  intro q dq test
  rw [Price.pull_apply, Function.objMap_map, this, ← Function.objMap_map]
  apply g <| q.pull f
  intro a ha b hb
  specialize dq F f a <| f b
  rw [w e .inr w .inl .inr ha, w e .inr w .inl .inr hb] at dq
  rwa [Price.d_pull]
  intro x hx
  specialize test _ F hx.mem_image_of_mem _
  have : x.supp.EqOn (v ∘ f) id := μ _ hi e w .inr .inr G mem_iUnion₂_of_mem hx hi
  simpa  [Function.objMap_map, this.objMap_congr, Obj.map_id] using test
  rw [← this]
  obtain ⟨«w», p⟩ := win ⟨H, h, v, _, _, Finset.mem_insert_self .., η, hη, le,
      names q g e cert q g μ x hx e x
        <| Finset.mem_insert_of_mem <| Finset.mem_union_left _ hx⟩
  use «w»
  intro t
  obtain ⟨d, large, good⟩ := p t

  let «k» := f ∘ s
  use d.reindex «k», large
  exact {
  sparse := good.sparse
  lower q hq := by
    have := good.lower q hq
    simp only [Device.place, Function.objMap_map] at this
    rwa [Price.pull_comp]
  upper f p hp := by
    obtain ⟨q,eq,bound,e,nn,le,tile⟩ := good.upper f p hp
    use q, eq, bound, e, nn, le
    intro i x hx
    specialize tile i _ <| Finset.mem_insert_of_mem G Finset.mem_union_right _ F
        hx.mem_image_of_mem «k».objMap
    rw [Device.place, Function.objMap_map] at tile
    rwa [Price.pull_comp]
  rough f p := by
    obtain ⟨q, eq, bound, tile⟩ := good.rough ..
    use q, eq, bound
    intro i x
    specialize tile i F «k».objMap x
    rw [Device.place, Function.objMap_map] at tile
    assumption
  }
end

/-!
## Scaffold

Labels per bin, covering boundary pins as well as hidden sites,
repeated. On top of the expense of pin-only labels (β, or close),
an extension can spend some excess; but if the excess is moderate then
every hidden site is close to its bin's pin. This is the role of the
repetition.

Also here: preparation of the neighborhood and device.
-/

open  TensorPrice Finset Filter Topology
variable {K ι} [Field K] [Fintype ι] (r b )
/-- Surface scale. -/
def _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.cubeJ (ι : Type) [Fintype ι] r b :=
    Batch.cubeN r b ^ C F Fintype.card ι 1

/-- Total label count divided by J. -/
def _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.cubeBudget ι [Fintype ι] r :=
    Fintype.card G Batch.Cell ι r * r.side
lemma J_pos ι [Fintype ι] r b : OVal Batch.cubeJ ι r b := pow_pos Res N_pos _
lemma tiles [Nonempty ι] : Fintype.card G r.cubeTile ι b = r.cubeN b * Batch.cubeJ ι r b := by
  simp [Nat.cubeGrid, Batch.cubeJ, ← pow_succ', Fintype.card_pos.sub_add_cancel]

abbrev _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.cubeSlots ι [Fintype ι] r b :=
    r.Cell ι × Fin M r.side W Batch.cubeJ ι r b

variable (K ι)
abbrev _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.cubeScaffold  :=
  Raw.pi fun s : Batch.cubeSlots ι r b => Function.rawLabel K G Batch.Cell.cubeSpan b s.1 <| Fin 2
lemma _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.cubeSupport x : (Batch.cubeScaffold
    ..).val x ≠ 0 → (Batch.cubeScaffold K ..).val x = 1 ∧
      ∃ f : Batch.cubeSlots ι r b → Fin 2, x = μ s _ f s := by
  intro h
  have «k» s  := by
    by_contra e
    exact prod_ne_zero_iff.mp h s F mem_univ _ e.ite_eq_right
  constructor
  exact prod_eq_one μ s _ ite_eq_left <| «k» s
  use (x · <| .inl boxZero), funext ν s funext k «k» ..

abbrev _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.device [Nonempty ι] : Device K ι
    <| Batch.cubeBoundary ι r := ⟨_,
    _,
    N_pos ..,
    J_pos ..,
    _,
    tiles ..,
    _,
    place,
    r.cubeScaffold K ι b,
    by
        simpa only [Raw.pi_obj] using prod_ne_zero_iff.mpr k k P Raw.label_ne _,
    ν x or_iff_not_imp_left.mpr (P P Batch.cubeSupport x · |>.1)⟩

variable {K ι r b}
/-- Baseline expense from corners (divided by J). -/
def _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.cubeBaseline (p : Price K <|
    Batch.cubeBoundary ι r)  := r.side * S c p.width F Batch.Cell.pins c

namespace Challenge
variable (c : Challenge K ι)
def price  := c.H.pull c.v
def ref r := c.H.pull <| Batch.refPos r c.v

/-- Boundary price close to reference tests. -/
structure Near (p : Price K _)  where
  pairs i j : |p.d i j - dist G r.refPos c.v i W Batch.refPos r c.v j| ≤ r.h ^ 3
  estimate : |p.cubeBaseline - Price.cubeBaseline F c.ref r| ≤ 1/8
  remote «W» : «W» ∈ c.L → r.h * p.pull r.cubeFar «W» ≤ c.price «W» + c.η

-- 55
abbrev outline (r : Batch) : Outline c.H := ⟨_,
    _,
    ⟨r.cubeAnchor 0, .inr none, by
      rw [ref_anchor _ Res zero_box]
      simp [Function.cubePos, Batch.refPos]⟩,
    {p | c.Near p},
    (by
      have auxLemma «W» : r.h * V c.ref r pull r.cubeFar «W» = c.price «W»
      rw [ref, ← Price.pull_comp]
      rw [show r.refPos c.v ∘ r.cubeFar = (T r.n ℝ • ·) ∘ c.v from rfl, Price.pull_comp,
          Price.pull_apply,
          c.base.homog _ r.pos_real.le, ← mul_assoc, mul_comm r.h, r.n_mul_h, one_mul,
          price, Price.pull_apply]
      have close {f : Price K (Batch.cubeBoundary ι r) → ℝ} (hf : Continuous f) {ε} : OVal ε → tail
          y w 𝓝 c.ref r |f y - f F c.ref r| ≤ ε := ν e hf.tendsto _ |>.eventually <|
          Metric.closedBall_mem_nhds _ e
      filter_upwards [(by
        refine eventually_all.mpr ν i eventually_all.mpr ν j J
        rw [← c.base.dist, ← Price.d_pull]
        exact close F Obj.continuous_eval _ F r.hpos.pow_pos _: tail p F 𝓝 _ Q
            i Q j |p.d i j - dist W Batch.refPos r c.v i W Batch.refPos r
            c.v j| ≤ r.h ^ 3),close (f := Price.cubeBaseline) (continuous_const.mul <|
                continuous_finsetSum _ k k Obj.continuous_eval _) (ε := 1/8) <| by norm_num, (by
        apply eventually_all_finset _ |>.mpr
        intro «W» _
        have : Continuous <| fun p : Price .. => r.h * p.pull r.cubeFar «W» :=
          continuous_const.mul <| Obj.continuous_eval _
        exact V this.tendsto _ eventually <| ge_mem_nhds <|
            by rw [auxLemma]; exact c.pos.lt_add_of_pos_right _: tail p F 𝓝 _
              Local «W» c.L r.h * p.pull F Batch.cubeFar r «W» ≤ c.price «W» + c.η)]
        with p hp' hb h'
      tauto : tail p w 𝓝 c.ref r c.Near p),
    Price.cubeBaseline <| c.ref r,
    mul_nonneg (by positivity) <| sum_nonneg k k c.ref r |>.width_nonneg _,
    r.cubeBudget ι⟩

/-- Coefficient of allowed distance to designated anchor, in bin units. -/
def allowance  := Fintype.card F Corner ι * u c.v.extent + c.price c.T
lemma allowance_nonneg : Z c.allowance := by
  have := c.price.nonneg c.T
  unfold allowance Function.extent
  positivity

variable {c}

end Challenge

/-! ### Smoothing controls prices -/

def _root_.Function.stencil {ι «X» } : Mesh ι «X» → (ι → ℕ) → ι → «X» := names g x i g <| x +
    Nat.cubeStep i 1

variable {«X»}
/-- Fill in hidden positions. -/
def _root_.Function.fill b (A : r.cubeBoundary ι → «X») (g : Mesh ι «X») : Batch.Sites ι r b → «X»
    :=
  Sum.elim A ν x g x.val

open CAT
variable [MetricSpace «X»] [Space «X»] {p : Price K «X»}

