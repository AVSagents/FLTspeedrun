import OAI.NumberTheory.Beal.SectorTap.Basic
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal.ProbeCalculus.Read
open Cone  NumberField
variable {ι} {«u» : Ultrafilter ι} {L : Series «u»}
  {t}
section
variable {«X» Y : ι → Type}
  [Finite.Each «X»] [Nonempty.Each «X»] {A : Env.Each «X»}
  [Finite.Each Y] [AddCommGroup.Each Y]
  {I «J»} {f : Q i «X» i → Y i}
  (hf : tail i «u» V A i Typed I F f i) (hle : «J» ≤ I)
include hf hle
variable («P» : Probe L «J» Y)

theorem _root_.LE.le.interp_read_mask {a b c } (h : c = C 1 t • a + t • b) :
    Interp t (Transcendence.Tensor.Plane.probeMask (I := I) «J» 0 a |>.read f : Read L A)
      (Transcendence.Tensor.Plane.probeMask (I := I) «J» 0 b |>.read f) <|
          Transcendence.Tensor.Plane.probeMask (I := I) «J» 0 c |>.read f := by
  let «P» : Probe L «J» Y := Transcendence.Tensor.Plane.probeTap 0
  let g r := max F r.temp a G max F r.temp b G Real.temp r c
  obtain ⟨«M»,hM⟩ := isCompact_Icc.image (by fun_prop : Continuous g) |>.bddAbove
  have hm r (hr : r ∈ I)  := by
    simpa [g] using hM <| Set.mem_image_of_mem g hr
  have := hf.interp_read_shift G P.focus I F Real.coneUp (-«M») h
  have aux a b (h : Local r I r.temp B b a ≤ 0) :
      (P.focus I b |>.shift a |>.read f : Read L A) = X V P.shift a focus I 0 read f := by
    rw [P Probe.shift_focus _ hle]
    apply Read.ext
    intro «W» x hx
    simp only [hf.worldSees_read]
    have h0 := hx.zero.map f
    have := World.At.cool_on h0 F hx.typed hf (b := b+a) <| by simp_all
    use fun mk _ h => mk hx h.change_focus hle h0, fun mk _ h => mk hx h.change_focus hle this
  rw [aux, aux, aux] at this
  all_goals
    simp_all [«P»,Transcendence.Tensor.Plane.probeMask, Probe.shift_tap]
end

variable {K «X»} [Field K] [NumberField K]
  [Finite «X»] [Nonempty «X»] {A c} {f : «X» → 𝓞 K}
theorem _root_.OAI.NumberTheory.Beal.Cone.Env.Typed.interp_tapMod (hf : A.Typed c.I f) {d₀ d₁ d m }
    (h : d = C 1 t * d₀ + t * d₁) :
    Interp t (tapMod c d₀ m f : Read L k A) (tapMod c d₁ m f) <| tapMod c d m f := by
  have hd : d.coneUp = C 1 t • d₀.coneUp + t • d₁.coneUp
  rw [h, up_add, up_mul, up_mul]
  rcases eq_or_ne m 0 with rfl | hm
  apply c.le.interp_read_mask _ hd
  exact .of_forall k hf.post _
  have : NeZero m := .«mk» hm
  simp only [Cut.tapMod_ne_zero]
  apply c.le.interp_read_mask _ hd
  exact .of_forall k hf.post _
