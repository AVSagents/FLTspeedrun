import OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Rigidity
import OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Sector
import OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Defs
-- Revised for ShortFLT9, adapted from OpenAI.

/-! # Realization in geodesic metric spaces

The comparison argument needs an embedding of each finite seed into a
metric space with intermediate points and admissible finite samples.
The compactness construction producing these embeddings is shared with
the price-space argument in Cube.Geodesic. Busemann convexity then makes
the intermediate points trace geodesics.
-/

namespace OAI.NumberTheory.Transcendence.Tensor.WireGeometry
section
open Set OAI.NumberTheory.Transcendence.Shared.SpectralBooks
variable {I «J»}
theorem IsPseudo.nonneg {d } (h : IsPseudo d) (x y : I) : Z d x y := by
  let := h.space
  exact @dist_nonneg I ..

/-- All finite samples belong to F. -/
def «Local» («F» : Family) (d : Distance I)  :=
  ∀ {«J» } [Fintype «J»] [Nonempty «J»] (p : «J» → I), F.good <| d.pull p

variable {«F»}
theorem Local.laws {d : Distance I} (h : «Local» «F» d) : WireLaws d where
  self x := (F.laws <| h ![x]).self 0
  comm x y := (F.laws <| h ![x, y]).comm 0 1
  triangle x y z := (F.laws <| h ![x, y, z]).triangle 0 1 2
  convex a b z a' b' z' :=
    (F.laws <| h ![a, b, z, a', b', z']).convex 0 1 2 3 4 5
  crossing x y z «w» t «u» δ ht hu hl hr p p' m m' :=
    (F.laws <| h ![x, y, z, «w», p, p', m, m']).crossing 0 1 2 3 t «u» δ ht hu hl hr 4 5 6 7

/-- Realization data needed for sector comparisons. -/
class Realizable «F»  where
  embed {I: Type} [Fintype I] [Nonempty I] {d }: F.good d → ∃ («X»: Type) (_ : MetricSpace «X») (f :
      I → «X»),
      «Local» «F» T dist F Distance «X» ∧ (Q x Q y dist F f x F f y = d x y) ∧
      ∀ x y : «X», Local t G Icc 0 1 E z dist.wireGeometryBetween x y z t

end

/-!
# Comparison geometry

We derive squared-distance comparison and obtain a plane from non-treeness.
We streamline the blow-up argument. Rather than classifying tangent cones,
we tighten a finite configuration (preserving specified lengths, shortening
the others). Minimality then forces radial scaling to be exact. The release's
sector geometry and norm rigidity identify sectors as Euclidean; a length
comparison glues the sectors at the comparison point.

The sector-to-linear-space argument follows in part the release's
`SectorQuadratic`; here we also track admissibility and dimension.
-/

open Set Filter Topology OAI.NumberTheory.Transcendence.Shared.SpectralBooks
variable {«F»}
def _root_.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Family.HasPlane «F»   := «Local» «F»
    T dist F Distance G EuclideanSpace ℝ F Fin 2

/-! ## Sector geometry -/
variable {«E» : Type} [NormedAddCommGroup «E»]

variable [InnerProductSpace ℝ «E»] [FiniteDimensional ℝ «E»]
theorem isometry_of_dim {E' : Type} [NormedAddCommGroup E'] [InnerProductSpace ℝ E']
    [FiniteDimensional ℝ E'] (h : Module.finrank ℝ «E» ≤ Module.finrank ℝ E') :
    Nonempty <| «E» →ₗᵢ[ℝ] E' := by
  let mk f hf := finrank_le_iff_exists_linearMap.mp h
  exact ⟨f.range.subtypeₗᵢ.comp (stdOrthonormalBasis .. |>.equiv Res stdOrthonormalBasis
    <| finCongr V LinearMap.finrank_range_of_inj hf symm).toLinearIsometry⟩

/-- Two consequences of realizing the lengths in a Euclidean sector. -/
structure SectorLaws «F» a c d (D : ℝ → ℝ)  where
  quadratic : Local t G Icc 0 1 D t ^2 = C 1 t*a^2 + t*d^2 - t*C 1 t*c^2
  acute : ¬Family.HasPlane «F» → d < a+c → d^2 < a^2+c^2

variable {«X»} [MetricSpace «X»]

/-! ## Tightening a finite configuration -/

variable {I} [Fintype I] [Nonempty I] {d : Distance I}
/-- Cannot shrink the metric preserving distances from o and the edge xy. -/
def Tight («F» : Family) (o x y : I) d   :=
  Q e F.good e → e ≤ d → e o = d o → e x y = d x y → e = d

variable {o x y }

/-! ## Gluing two sectors -/

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Family.good.comparisons
    [Realizable «F»] (hd : F.good d) {t } (ht : t ∈ Icc 0 1)
    (ho : Function.wireGeometryBetween d x y o t) z :
    d o z^2 ≤ C 1 t*d x z^2 + t*d y z^2 - t*C 1 t*d x y^2 ∧
      (¬Family.HasPlane «F» → d o x + d o z ≤ d x z ∨ d o y + d o z ≤ d y z) := by
  obtain ⟨e,⟨⟨-,hle⟩,he,hor,hxy⟩,hm⟩:= V isCompact_Icc.inter_right w V F.closed _ inter X
      isClosed_eq (by fun_prop) continuous_const inter G isClosed_eq
      (by fun_prop) continuous_const exists_isMinOn ⟨d,(⟨mk V F.laws hd nonneg le_rfl,hd,rfl,rfl⟩:
      d ∈ Icc 0 d ∩ {e | F.good e ∧ e o = d o ∧ e x y = d ..})⟩
    (f := (∑ p : I × I, · p.1 p.2)) <| by fun_prop
  have htg : Tight «F» o x y e
  intro b hb hle2 hbo hbxy
  funext i j
  by_contra hne
  apply not_lt_of_ge <| isMinOn_iff.mp hm b
    ⟨mk V F.laws hb nonneg hle2.trans hle, hb, hbo.trans hor, hbxy.trans hxy⟩
  exact Finset.sum_lt_sum (by tauto) receipt (i,j) F Finset.mem_univ _ hle2 .. |>.lt_of_ne hne
  have hx  := F.laws hd |>.comm .. |>.trans ho.1
  let receipt «X» _ mk p receipt hX hp seg := Realizable.embed he
  have hB : SectorBusemann «X» := k k k k k k P P P hX.laws.convex
  have uniq {a b z «w» : «X»} {t : ℝ} ht (hz : t.SectorFraction a b z) (hw : t.SectorFraction a b
      «w») : z = «w»
  simpa using hB a b a b z «w» t ht hz hw
  let : Nonempty «X» := ⟨p o⟩
  choose! g hg using id seg
  have hseg x y : Function.IsSegment G g x y x y
  have hf := hg x y
  refine mk (dist_eq_zero.mp <| by simpa using (hf 0 <| by simp).1).symm J
  constructor
  simpa using (hf 1 <| by simp).2
  have hh {s t } (hs : s ∈ Icc 0 1) (ht : t ∈ Icc 0 1) (hst : s < t) :
      dist W g x y s .. = C t s * dist x y
  have  := hst.lt_of_le_of_lt hs.1
  obtain ⟨z, hz, hz'⟩ := seg x W g x y t _ mk F hs.1.div_nonneg ht.1 this.div_le_one.mpr hst.le
  simp only [G hf t ht |>.1, ← mul_assoc, sub_mul, one_mul, this.ne'.div_mul_cancel₀] at hz hz'
  rwa [sub_mul, uniq hs G hf s hs mk hz by
    linarith  [hz, hz', hf t ht |>.2, dist_triangle z W g x y t y, dist_triangle x z y]]
  intro s hs t ht
  rcases lt_trichotomy s t with hst | rfl | hts
  rw [abs_sub_comm, abs_of_pos <| sub_pos.mpr hst, hh hs ht hst]
  simp
  rw [abs_of_pos <| sub_pos.mpr hts, dist_comm, hh ht hs hts]

  have sec {o x z } {a b: ℝ → «X»}: a.IsSegment o x → b.IsSegment o z → (Local t G Icc 0 1 dist F a
      t F b t
        = dist x z * t) → SectorLaws «F» G dist o x G dist o z G dist x z (dist x <| b ·)
  have sect {«E» } [NormedAddCommGroup «E»] [NormedSpace ℝ «E»]
    [FiniteDimensional ℝ «E»] (h : «Local» «F» T dist F Distance «E»)
    (x y : «E») {D } (hD : Local t G Icc 0 1 D t = ‖x - t • y‖) :
    SectorLaws «F» ‖x‖ ‖y‖ ‖x-y‖ D
  -- Use the parallelogram identity to obtain the structure extending
  -- the *given* normed space structure.
  let : InnerProductSpace ℝ «E»
  apply InnerProductSpace.ofNorm ℝ
  have : ShiftedCrossingCost «E»
  intro x y hx hy t «u» δ ht hu hl hr p m
  have ha (z : «E») : dist z _ = 2 * ‖z‖
  rw [dist_eq_norm, sub_neg_eq_add, ← two_smul ℝ, norm_smul, Real.norm_ofNat]
  have hh := h.laws.crossing x (-x) y (-y) t «u» δ ht hu hl hr p (-p) m <| -m
  simp only [ha, hx, hy, dist_neg_neg, show dist y (-m) = dist ..
      by simpa using dist_neg_neg (-y) m] at hh
  simp [dist_eq_norm] at hh
  grind
  obtain ⟨⟩ := this.innerProductSpace
  exact parallelogram_law_with_norm_mul ℝ
  refine ⟨μ t ht J, ν hn by
    intro hlt
    obtain ⟨e⟩ : Nonempty <| «E» →ₗᵢ[ℝ] ℝ
    apply isometry_of_dim
    simp
    by_contra!
    obtain ⟨e⟩ := isometry_of_dim (by
      simp; omega : Module.finrank ℝ G EuclideanSpace ℝ F Fin 2 ≤ Module.finrank ℝ «E»)
    apply hn
    intro I _ _ p
    convert h <| e ∘ p
    funext
    exact e.dist_map .. |>.symm
    rw [← e.norm_map, ← e.norm_map x, ← e.norm_map y, map_sub] at *
    simp only [Real.norm_eq_abs] at *
    have := hlt.pow_lt_pow_left₀ F abs_nonneg _ two_ne_zero
    rw [sq_abs, add_sq, sq_abs, sq_abs, mul_assoc, ← abs_mul] at this
    simp
    grind⟩
  rw [hD t ht, norm_sub_sq_real, norm_sub_sq_real,
    real_inner_smul_right, norm_smul, ht.1.norm_of_nonneg]
  ring
  have auxLemma {«E» } [AddCommGroup «E»] [Module ℝ «E»] [FiniteDimensional ℝ «E»]
    (N : Seminorm ℝ «E») (h : «Local» «F» μ x y N <| x-y)
    x y {D } (hD : Local t G Icc 0 1 D t = N (x - t • y)) :
    SectorLaws «F» F N x F N y F N C x y D
  let := N.toAddGroupSeminorm.toSeminormedAddCommGroup
  let : NormedSpace .. := ⟨μ r z map_smul_eq_mul N r z⟩
  let := SeparationQuotient.mkCLM ℝ «E» |>.toLinearMap
  have hs : Function.Surjective this := SeparationQuotient.surjective_mk
  have hn z : N z = ‖this z‖ := rfl
  rw [hn, hn y]
  refine sect J _ _ μ t ht J
  intro I _ _ p
  choose q hq using (hs <| p ·)
  convert h q
  funext
  change dist .. = N _
  rw [hn, map_sub, hq, hq, dist_eq_norm]
  tauto
  intro ha hb hs
  have hpos : V interior F Set.sectorDomain G Icc 0 1 Nonempty
  let := Ioo 0 cap T 1 ℝ 2
  refine mk (1/4,1/4) interior_maximal (by
    intro p hp
    simp [this,Set.sectorDomain] at hp ⊢
    grind : this ×ˢ this ⊆ Set.sectorDomain _) F isOpen_Ioo.prod isOpen_Ioo J
  grind
  let H (p : ℝ × ℝ) := g F a B p.1 p.2 F b B p.1 p.2 <| p.2/B p.1 p.2
  have bd {p
      } : p ∈ Set.sectorDomain G Icc 0 1 → dist F a B p.1 p.2 F H p = dist x z*p.2 ∧
          dist F H p F b B p.1 p.2 = dist x z*p.1
  intro receipt hu hv hD
  obtain ⟨ha, hb⟩ := P hg _ F hu.sectorRatio_mem hv
  change dist _ F H p = _ at ha
  change dist Res H _ = _ at hb
  rcases eq_or_lt_of_le F hu.add_nonneg hv
  have : p.1 = 0
  linarith
  grind
  grind
  have hc : Convex ℝ F Set.sectorDomain G Icc 0 1
  intro p ⟨hp,hp',hp1⟩ q ⟨hq,hq',hq1⟩ a b ha hb hab
  simp [Set.sectorDomain]
  refine receipt (by positivity) (by positivity) mk (by positivity) J
  nlinarith [ha.mul_nonneg (sub_nonneg.mpr hp1.2), hb.mul_nonneg (sub_nonneg.mpr hq1.2)]
  have hfrac {p q } (hp : p ∈ Set.sectorDomain G Icc 0 1)
      (hq : q ∈ Set.sectorDomain G Icc 0 1) {t } ht  :
      Real.SectorFraction F H p F H q (H <| C 1 t • p + t • q) t
  let localVal' := g F H p F H q t
  exact (by
    let localVal := 1-t
    let «k» := localVal • p + t • q
    have hw : P t.SectorFraction localVal' :=
      P hg _ ht
    have ht' := sub_nonneg.mpr ht.2
    have hk := hc hp hq ht' ht.1 <| by ring
    have hp' := bd hp
    have hq' := bd hq
    have hf {a : ℝ → «X»} {o x} (ha : a.IsSegment o x) :
        t.SectorFraction F a B p.1 p.2 F a B q.1 q.2 F a B «k».1 «k».2 := by
      let r := p.1+p.2
      let s := q.1+q.2
      let v := «k».1+«k».2
      erw [Real.SectorFraction, ha.2.2 _ hp.2.2 _ hk.2.2, ha.2.2 _ hk.2.2 _ hq.2.2, ha.2.2 _ hp.2.2
          _ hq.2.2, show r-v = t*C r s
          by dsimp [v,«k»]; ring, show v-s = C 1 t*C r s by
          dsimp [v,«k»]; ring, abs_mul, abs_mul, ht.1.abs_of_nonneg, ht'.abs_of_nonneg]
      constructor <;> ring
    have hleft := P P P hB t ht F hf ha hw
    have hright := P P P hB t ht hw <| hf hb
    rw [hp'.1, hq'.1] at hleft
    rw [hp'.2, hq'.2] at hright
    let localVal'' := a <| «k».1+«k».2
    have htri := dist_triangle localVal'' localVal' <| b <| «k».1+«k».2
    rw [hs _ hk.2.2] at htri
    have hbd := bd hk
    have := hg localVal'' F b B «k».1 «k».2 _ F hk.1.sectorRatio_mem hk.2.1
    apply uniq F hk.1.sectorRatio_mem hk.2.1 this
    rw [Real.SectorFraction, ←this.1, ←this.2]
    change dist .. = dist _ Res H ∧ dist .. = dist Res H _
    dsimp [«k», localVal''] at hleft hright htri hbd ⊢
    constructor <;> linarith only [hleft, hright, htri, hbd.1,
        hbd.2] : H _ =
      localVal') ▸ P hg _ ht
  let mk N hN := H.convex_seminorm_of_affine (fun _ hp _ hq _ ht ↦ hfrac hp hq ht |>.1) (by
    intro z hz p hp q hq t ht
    simpa using P hB _ _ _ _ t ht W hfrac hz hp ht W hfrac hz hq ht) hc hpos
  have haxes s (hs' : s ∈ Icc 0 1) t (ht : t ∈ Icc 0 1) :
      dist F a s F b t = N C (s,0) (0,t)
  have hA := bd (p := (s,0)) ⟨hs'.1, le_rfl, by simpa⟩
  have hB := bd (p := (0,t)) ⟨le_rfl, ht.1, by simpa⟩
  simp at hA hB
  simpa [*] using hN (s,0) ⟨hs'.1, le_rfl, by simpa⟩ (0,t) ⟨le_rfl, ht.1, by simpa⟩
  have h1 := haxes 1 (by simp)
  simp only [ha.2.1] at h1
  rw [(by
    rw [dist_comm]
    simpa [hb.1] using h1 0 <| by simp : dist .. = N _), (by
    simpa only [ha.1, hb.2.1, ← Prod.zero_eq_mk, zero_sub, map_neg_eq_map]
      using haxes 0 (by simp) 1 <| by simp : ), ← hb.2.1, h1 1 (by simp)]
  apply auxLemma N <| by
    intro I _ _ p
    obtain ⟨z,hz⟩ := hpos
    obtain ⟨r, hpos, hr⟩ := eventually_mem_nhdsWithin.and (by
      apply eventually_all.mpr
      intro i
      apply (by fun_prop : ContinuousAt (fun r : ℝ => z + r • p i) 0).continuousWithinAt
      simpa using mem_interior_iff_mem_nhds.mp hz : ∀ᶠ r in 𝓝[>] T 0 ℝ, Q i z + r • p i ∈
        _) |>.exists
    convert F.smul F hX (H <| z + r • p ·) _ F inv_pos.mpr hpos
    funext i j
    change N _ = r⁻¹ * dist ..
    rw [hN _ F hr i _ <| hr j, add_sub_add_left_eq_sub, ← smul_sub, map_smul_eq_mul,
      hpos.le.norm_of_nonneg, hpos.ne'.inv_mul_cancel_left₀]
  intro t ht
  simpa using h1 t ht
  have hlaws i : SectorLaws «F» G d o i G d o z G e i z _
  rw [← hor, ← hp, ← hp .., ← hp ..]
  apply sec Res hseg Res hseg
  intro s hs'
  rw [hp, mul_comm]
  have hs : e x y = e o x + e o y := by rw [hor, hx, ho.2, hxy]; ring
  let q i := g F p o F p i s
  have hq i : s.SectorFraction F p o F p i F q i := P hg _ hs'
  have hle a b : dist F q a .. ≤ s * e ..
  simpa [ hp] using P hB _ _ _ _ _ hs' F hq a F hq b
  rcases hs'.1.eq_or_lt with h0|ht0
  apply hle .. |>.antisymm
  simp [← h0]
  let r  := μ a b s⁻¹ * dist F q a F q b
  have  := μ a b ht0.inv_mul_le_iff₀.mpr G hle a b
  exact htg r W F.smul F hX q _ F inv_pos.mpr ht0 this (by
    funext a
    dsimp [r]
    rw [← (dist_eq_zero.mp <| by simpa using hq o |>.1 : ), hq a |>.1, hp,
        ht0.ne'.inv_mul_cancel_left₀]) (by
    refine this .. |>.antisymm F ht0.le_inv_mul_iff₀.mpr J
    have := dist_triangle4 F p x F q x F q y F p y
    rw [hp, dist_comm _ F q x, (hq x).2, (hq y).2, hp, hp] at this
    nlinarith) ▸ V ht0.ne'.mul_inv_cancel_left₀ _ symm
  have hxl := hlaws x
  have hyl := hlaws y
  rw [hx] at hxl
  rw [ho.2] at hyl
  have hL := F.laws hd |>.nonneg x y
  let D i s := dist F p i W g F p o F p z s
  have hsum s : d x y ≤ D x s + D y s
  rw [← hxy, ← hp]
  exact dist_triangle_right ..
  have h0 := ht.1
  have h1 := sub_nonneg.mpr ht.2
  have  := by
    let localVal := 1-t
    let := t*localVal*d x y^2
    simpa using le_of_tendsto ((by fun_prop : ContinuousAt ..)).continuousWithinAt (by
      filter_upwards [zero_lt_one.Ioc_mem_nhdsGT] with s hs
      have : this ≤ localVal*D x s^2 + t*D y s^2
      linear_combination t*localVal * hL.pow_le_pow_left₀ F hsum s 2
        + sq_nonneg (localVal*D x s - t*D y s)
      erw [hxl.quadratic s mk hs.1.le hs.2, hyl.quadratic s mk hs.1.le hs.2] at this
      apply hs.1.le_of_mul_le_mul_left _
      linarith : ∀ᶠ s in 𝓝[>] 0, C 1 s*d o z^2 ≤ localVal*e x z^2 + t*e y z^2 - this)
  rw [hx, ho.2]
  constructor
  apply this.trans
  gcongr <;> first | apply hle | apply (F.laws he).nonneg
  intro hn
  by_contra! hh
  have hxa := hxl.acute hn (lt_of_le_of_lt (hle x z) hh.1)
  have := hyl.acute hn (lt_of_le_of_lt (hle y z) hh.2)
  rcases h0.eq_or_lt with h | h <;> nlinarith

/-! ## Results -/

