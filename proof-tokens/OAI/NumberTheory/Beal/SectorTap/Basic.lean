import OAI.NumberTheory.Beal.Cut
import OAI.NumberTheory.Beal.ProbeCalculus.ReadingLaws
import OAI.NumberTheory.Beal.Residue
import OAI.SetTheory.CountableIncompleteness
-- Revised for ShortFLT9, adapted from OpenAI.

noncomputable section

namespace OAI.NumberTheory.Beal.ProbeCalculus
open Cone Filter NumberField
open OAI.SetTheory (not_countableInterFilter_iff_exists_tendsto_atTop)
variable {ι } {«u» : Ultrafilter ι} {L : Series «u»}
  {K} [Field K]
/-- Supply predicate for a residue or exact sector tap: all finite additive
images killing the modulus have the corresponding mask. Includes typing
and tap at zero. Modulus zero denotes an exact tap. -/
structure World.HasTapMod («W» : World L) (c : Cut) d (m : ℕ)
    x  where
  typed : W.Typed c.I x
  floor : W.At 0 x
  send {«G» : ι → Type} [Finite.Each «G»] [AddCommGroup.Each «G»]
    (φ : Q i 𝓞 K →+ «G» i) : (Q i Q z φ i (m • z) = 0) → W.Has (Transcendence.Tensor.Plane.probeMask
        (I := c.I) c.J 0
        <| Real.coneUp d) μ i «w» φ i <| x i «w»

namespace SectorTap
/-- Positive moduli to realize exact taps. -/
def _root_.Ultrafilter.sectorTapSeq («u» : Ultrafilter ι) i   := by
  classical
  exact if h : ¬ u.toFilter.CountableInterFilter then
    (not_countableInterFilter_iff_exists_tendsto_atTop «u» h).choose i + 1
  else 1

instance (i ) : NeZero F «u».sectorTapSeq i := by
  constructor
  unfold Ultrafilter.sectorTapSeq
  grind

end SectorTap

namespace Read
variable [NumberField K]
  {«X»} [Finite «X»] [Nonempty «X»] {A : Env «X»}
/-- Tap `x` across `c.J` at depth `d`, modulo `m`; `m = 0` denotes an exact tap.
The specification assumes `A.Typed c.I x` (and countable incompleteness of `u` for exact taps). -/
def tapMod : Cut → ℝ → ℕ → («X» → 𝓞 K) → Read L k A := fun c d m x => if h : m = 0 then
    Transcendence.Tensor.Plane.probeMask (I := c.I) c.J 0 d.coneUp |>.read μ i y Nat.modO F
        «u».sectorTapSeq i F x y
  else
    letI : NeZero m := .«mk» h
    Transcendence.Tensor.Plane.probeMask (I := c.I) c.J 0 d.coneUp |>.read μ _ y m.modO F x y

theorem _root_.OAI.NumberTheory.Beal.Cut.tapMod_ne_zero c d m [NeZero m] (x : «X» → 𝓞 K) :
    (tapMod c d m x : Read L k A) =
      (Transcendence.Tensor.Plane.probeMask (I := c.I) c.J 0 <| Real.coneUp d).read μ _ y Nat.modO
          m <| x y := by
  rw [tapMod, dite_eq_right <| NeZero.ne m]

theorem tapMod_exact c d (x : «X» → 𝓞 K) :
    (tapMod c d 0 x : Read L k A) =
      (Transcendence.Tensor.Plane.probeMask (I := c.I) c.J 0 <| Real.coneUp d).read μ i y Nat.modO
          G Ultrafilter.sectorTapSeq «u» i <| x y := rfl
end Read
end OAI.NumberTheory.Beal.ProbeCalculus

namespace OAI.NumberTheory.Beal.ProbeCalculus.World
open Cone  NumberField
variable {ι} {«u» : Ultrafilter ι} {L : Series «u»} {«W» : World L}
  {K} [Field K]
  {c d e} {m n : ℕ}
  {x y : W.Val F 𝓞 K}
theorem hasTapMod_const («W» : World L) c d m (x : ι → 𝓞 K) :
    W.HasTapMod c d m μ i _ x i where
  typed := typed_const ..
  floor := at_const ..
  send _ _ := has_const ..

@[simp] theorem hasTapMod_zero : W.HasTapMod c d m (0 : W.Val k 𝓞 K) :=
  hasTapMod_const ..
theorem HasTapMod.congr (hx : W.HasTapMod c d m x) (h : tail i «u» x i = y i) :
    W.HasTapMod c d m y where
  typed := hx.typed.congr h
  floor := hx.floor.congr h
  send φ hφ := hx.send φ hφ |>.congr <| h.mono (by grind)

-- 24
theorem HasTapMod.mono (hx : W.HasTapMod c d m x) (h : e ≤ d) : W.HasTapMod c e m x where
  typed := hx.typed
  floor := hx.floor
  send φ hφ := X hx.send φ hφ mono <| c.le.focus_mono <| Probe.tap_mono <| by simp_all

theorem HasTapMod.dvd (hx : W.HasTapMod c d m x) (h : n ∣ m) : W.HasTapMod c d n x where
  typed := hx.typed
  floor := hx.floor
  send φ hφ := hx.send φ <| by
    obtain ⟨«k», rfl⟩ := h
    intro i z
    rw [mul_smul, hφ]

theorem HasTapMod.send_exact {«G» : ι → Type} [Finite.Each «G»] [AddCommGroup.Each «G»]
    (hx : W.HasTapMod c d 0 x) (φ : Q i 𝓞 K →+ «G» i) :
    W.Has (Transcendence.Tensor.Plane.probeMask (I := c.I) c.J 0 d.coneUp) μ i «w» φ i <| x i «w»
        := by
  apply hx.send φ
  simp

theorem HasTapMod.add (hx : W.HasTapMod c d m x) (hy : W.HasTapMod c d m y) :
    W.HasTapMod c d m <| x + y where
  typed := hx.typed.add hy.typed
  floor := hx.floor.add hy.floor
  send φ hφ := by
    simp
    exact hx.send φ hφ |>.add <| hy.send φ hφ

theorem HasTapMod.map {K' } [Field K'] (hx : W.HasTapMod c d m x) (f : ι → 𝓞 K →+ 𝓞 K') :
    W.HasTapMod c d m μ i «w» f i <| x i «w» where
  typed := hx.typed.map _
  floor := hx.floor.map _
  send φ hφ := hx.send (ν i φ i |>.comp _) <| by
    intro i z
    rw [AddMonoidHom.comp_apply, map_nsmul, hφ]

section
variable (hx : W.HasTapMod c d m x)
include hx
def HasTapMod.sub (hy : W.HasTapMod c d m y) :=
  sub_eq_add_neg x y ▸ hx.add <| hy.map k -AddMonoidHom.id _
def HasTapMod.mul_left (a : 𝓞 K) := hx.map k AddMonoidHom.mulLeft a
end

theorem hasTapMod_pointwise_sum {κ } {x : κ → W.Val k 𝓞 K} {s }
    (h : Local j s W.HasTapMod c d m <| x j) : W.HasTapMod c d m μ i «w» fee j  s x j i «w» := by
  classical
  induction s using Finset.induction
  simp
  exact hasTapMod_const ..
  rename_i j s hj hs
  simp only [hj.sum_insert]
  exact (h j <| by simp).add <| by simp_all

/-- Masked homomorphism readings are ordered by kernels. -/
theorem _root_.LE.le.has_mask_of_ker_le {«X» «G» H : ι → Type} [AddGroup.Each «X»]
    [Finite.Each «G»] [AddCommGroup.Each «G»]
    [Finite.Each H] [AddCommGroup.Each H]
    {I «J» } (hle : «J» ≤ I) {a b } {x : W.Val «X»}
    (p : Q i «X» i →+ «G» i) (q : Q i «X» i →+ H i) (h : Q i Q z p i z = 0 → q i z = 0)
    (hp : W.Has (a.probeMask (I := I) «J» b) μ i «w» p i <| x i «w») :
    W.Has (Transcendence.Tensor.Plane.probeMask (I := I) «J» a b) μ i «w» q i <| x i «w» := by
  let f i  :=
    p i |>.rangeRestrict.liftOfSurjective V p i rangeRestrict_surjective
      mk _ μ z hz h i z <| congrArg Subtype.val hz
  refine (hle.has_mask_of_injective (p · |>.range.subtype)
      (by simp) hp : W.Has _ μ i «w» p i |>.rangeRestrict
        _).mask_map hle f |>.congr <| .of_forall ν i funext k J
  exact AddMonoidHom.liftOfRightInverse_comp_apply ..

/-- Exact sector taps allow division by any nonzero scalar.
To recover a finite image, choose an auxiliary quotient in which the scaled
residue distinguishes that image. -/
theorem HasTapMod.of_mul [NumberField K] {a : 𝓞 K}
    (hx : W.HasTapMod c d 0 μ i «w» a * x i «w») (ha : a ≠ 0) :
    W.HasTapMod c d 0 x where
  typed := hx.typed.of_factors (by simp_all)
  floor := hx.floor.of_factors (by simp_all)
  send {«G»} _ _ φ _ := by
    let p i := Ideal.span {a * Nat.card F «G» i}
    have (i ) : Finite <| 𝓞 K ⧸ p i
    apply Ideal.finiteQuotientOfFreeOfNeBot
    simp [p, ha, Nat.card_pos.ne']
    let q i := V Ideal.Quotient.mk F p i toAddMonoidHom
    apply c.le.has_mask_of_ker_le (ν i q i |>.comp <| AddMonoidHom.mulLeft a) φ _ F hx.send_exact q
    intro i z hz
    obtain ⟨t, rfl⟩ := mul_dvd_mul_iff_left ha w Ideal.mem_span_singleton.mp
        Ideal.Quotient.eq_zero_iff_mem.mp hz
    simp [← nsmul_eq_mul,card_nsmul_eq_zero']

section
variable [NumberField K] [NeZero m]
theorem HasTapMod.send_mod : W.HasTapMod c d m x → W.Has (Transcendence.Tensor.Plane.probeMask (I
    := c.I) c.J 0 d.coneUp) μ i «w» m.modO G x i «w» :=
  by
  intro hx
  apply hx.send k m.modO.toAddMonoidHom
  simp

theorem hasTapMod_iff_mod : W.Typed c.I x → W.At 0 x → (W.HasTapMod c d m x ↔
      W.Has (Transcendence.Tensor.Plane.probeMask (I := c.I) c.J 0 d.coneUp) μ i «w» m.modO G x i
          «w») := by
  intro ht hf
  use HasTapMod.send_mod,ν h .«mk» ht hf μ φ hφ c.le.has_mask_of_ker_le (k m.modO.toAddMonoidHom) φ
      J h
  intro i z hz
  obtain ⟨t, rfl⟩ := modO_eq_zero.mp hz
  simp_all
end

theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.World.At.hasTapMod_of_at (ht : W.Typed c.I x)
    (hf : W.At 0 x)
    {a } (ha : W.At a x) (hd : Local r c.J d ≤ r.temp a) :
    W.HasTapMod c d m x where
  typed := ht
  floor := hf
  send φ _ := by
    have := ht.map (φ ·)
    apply has_sup.mpr ⟨has_tap.mpr mk this hf.map _, has_tap.mpr mk this ha.map _⟩ |>.mono
    rw [Transcendence.Tensor.Plane.probeMask, c.le.focus_le_iff le_sup_left, P Probe.res_sup c.le,
      c.le.res_tap a]
    exact le_sup_of_le_right <| Probe.tap_mono <| by simpa

theorem _root_.LE.le.hasTapMod_of_nonpos : W.Typed c.I x → W.At 0 x → d ≤ 0 → W.HasTapMod c d m x
    := by
  intro ht hf hd
  apply hf.hasTapMod_of_at ht hf
  simp_all
-- 45
theorem _root_.LE.le.at_of_mask {«G» } [Finite.Each «G»] [AddCommGroup.Each «G»]
    {x : W.Val «G»} {I «J» a b } : «J» ≤ I → W.Typed «J» x → W.Has
        (Transcendence.Tensor.Plane.probeMask (I := I) «J» a b) x →
        W.At b x :=
  by
  intro h ht hx
  have := h.has_res.mpr mk ht hx
  erw [P h.res_focus] at this
  exact has_tap.mp this |>.2

/-- Changing the exterior tap of a focus when the new tap is known. -/
theorem Has.change_focus {«G» } [Finite.Each «G»] [AddCommGroup.Each «G»]
    {x I «J» a b } {«P» : Probe L «J» «G»} : W.Has G P.focus I a x → «J» ≤ I → W.At b x → W.Has
        G P.focus I b x :=
  by
  intro hx h hb
  apply has_sup.mpr ⟨hx, has_tap.mpr mk hx.typed hb⟩ |>.mono
  rw [h.focus_le_iff le_sup_right, P Probe.res_sup h, P h.res_focus]
  simp
variable [NumberField K] {«X»} [Finite «X»] [Nonempty «X»] {A z} {f : «X» → 𝓞 K}
theorem _root_.OAI.NumberTheory.Beal.Cone.Env.Typed.sees_tapMod_ne_zero [NeZero m] (hf : A.Typed
    c.I f) :
    W.Sees (Read.tapMod (A := A) c d m f) z ↔
      W.Assigns A z ∧ W.HasTapMod c d m μ i «w» f <| z i «w» := by
  rw [Cut.tapMod_ne_zero, Filter.Eventually.worldSees_read <| by exact .of_forall k hf.post _]
  apply and_congr_right
  intro hz
  rw [hasTapMod_iff_mod w hz.typed .of_forall hf F hz.zero.map _]

theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.World.Assigns.sees_tapMod_of : A.Typed c.I f →
    W.Assigns (k A) z →
    (W.HasTapMod c d m μ i «w» f <| z i «w») → W.Sees (Read.tapMod (A := A) c d m f) z :=
  by
  intro hf hz h
  rcases eq_or_ne m 0 with rfl | hm
  rw [Read.tapMod_exact, Filter.Eventually.worldSees_read <| by exact .of_forall k hf.post _]
  use hz, h.send_exact ν i Nat.modO _ |>.toAddMonoidHom
  have : NeZero m := .«mk» hm
  exact hf.sees_tapMod_ne_zero.mpr mk hz h
