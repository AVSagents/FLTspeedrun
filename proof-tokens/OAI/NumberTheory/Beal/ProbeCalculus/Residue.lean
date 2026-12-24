import OAI.NumberTheory.Beal.SectorTap.Basic
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal.ProbeCalculus
open NumberField Cone  Matrix
variable {ι} {«u» : Ultrafilter ι} {«L» : Series «u»} {«W» : World «L»}
  {I «J» K} [Field K] [NumberField K] {N : ℕ} [NeZero N]
local notation "p" I:arg => Probe «L» I (fun _ => ModO K N)
local notation "L" «W»:arg => World.Val «W» (fun _ => 𝓞 K)
def World.HasResidue «W»  («P» : p I) (x : L «W»)  :=
  W.Has «P» μ i «w» N.modO G x i «w»

def Probe.ScalarStable («P» : p I)  :=
  Q c P.pull 0 (k .mulLeft c) ≤ «P»

theorem Probe.ScalarStable.focus {«P» : p «J»} : P.ScalarStable → «J» ≤ I →
    X P.focus I 0 ScalarStable :=
  by
  intro h hle c
  rw [P pull_focus _ hle]
  exact hle.focus_mono F h c

namespace World
variable {«P» : Probe «L» I G ModO K N} {x y}
@[simp] theorem hasResidue_zero : W.HasResidue «P» 0 := by
  change W.Has «P» k k N.modO 0
  exact has_const ..

theorem HasResidue.sub : W.HasResidue «P» x → W.HasResidue «P» y → W.HasResidue «P» C x y := Has.sub

def HasResidue.smul (hx : W.HasResidue «P» x) (h : P.ScalarStable) (a : 𝓞 K) := has_pull.mp F
    hx.mono w h N.modO a |>.2

theorem hasResidue_pointwise_sum {A } {x : A → L «W»} {s }
    (h : Local a s W.HasResidue «P» <| x a) : W.HasResidue «P» μ i «w» fee a  s x a i «w» := has_sum
      h |>.congr <| .of_forall k funext k by simp

theorem hasResidue_mulVec {A «B» } [Fintype «B»] (hp : P.ScalarStable)
    «M» (z : Q _ W.Ω → «B» → 𝓞 K) (a : A)
    (hz : Q b «M» a b ≠ 0 → W.HasResidue «P» μ i «w» z i «w» b) :
    W.HasResidue «P» μ i «w» («M» *ᵥ z i «w») a := by
  apply hasResidue_pointwise_sum
  intro b _
  by_cases h : «M» a b = 0
  simp  [h]
  exact hasResidue_zero
  exact hz b h |>.smul hp _

variable {c d }
theorem HasTapMod.hasResidue {m } {«P» : p c.J} : W.HasTapMod c d m x → N ∣ m → «P» ≤
    d.coneUp.probeTap → W.HasResidue G P.focus c.I 0 x := names hx hd hp hx.dvd hd |>.send_mod.mono
    F c.le.focus_mono hp

theorem HasTapMod.hasResidue_exact {«P» : p c.J} : W.HasTapMod c d 0 x → «P» ≤ d.coneUp.probeTap →
    W.HasResidue G P.focus c.I 0 x := ν hx hx.hasResidue F dvd_zero _
