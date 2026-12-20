module -- Simplified for ShortFLT, adapted from OpenAI.
public import OAI.NumberTheory.Beal.Profile.ZoomScale
import OAI.NumberTheory.Beal.Profile.RasterInterpolation
import OAI.NumberTheory.Beal.Profile.ProductBinary

@[expose] public section
noncomputable section

namespace OAI.NumberTheory.Beal.ScaledModel.Zooming
open OAI.NumberTheory.Beal.LocalModel.G LocalModel Cone Profile ProbeCalculus
    MeasureTheory Filter Set
open OAI.NumberTheory.Transcendence.Arith
open scoped Topology ENNReal

variable {K : Type} [Field K] [NumberField K] {v : FinPlace K} {κ : ℝ}
variable (Z : ScaledModel v κ)
variable {I J : Sector} {S : Shape} {a b : ℝ} {f g : ℝ → ℝ}

variable {D : Cut} {h : ℝ → ℝ} {T V : Shape}
variable {X : Z.ι → Type} [∀ j, Finite (X j)] [∀ j, Nonempty (X j)]
    {A : ∀ j, Env (X j)} {x : ∀ j, X j → S.X (Z.R j)}

lemma read_win (hx : ∀ᶠ j in Z.U, (A j).Typed I (x j)) :
    ((Z.win I S a f).read x : Read Z.series A) =
      Read.pack Z.u (fun i => ((frame Z i I S a f).read (fun j => x (i, j)) :
        Read _ (fun j => A (i, j)))) := by
  rw [win, Read.pack_read _ (Z.eventually_iff.mp hx)]

lemma read_view (hx : ∀ᶠ j in Z.U, (A j).Typed D.I (x j)) :
    ((Z.view D S a f).read x : Read Z.series A) =
      Read.pack Z.u (fun i => (((Z.lab i).layer D S a (phys Z i f)).read (fun j => x (i, j)) :
        Read _ (fun j => A (i, j)))) := by
  rw [view, Read.pack_read _ (Z.eventually_iff.mp hx)]

variable [Bose]

lemma interp_view {m t : ℝ}
    (hf : Radial a f) (hg : Radial b g) (hh : Radial m h)
    (hle : ∀ r, 0 < r → h r ≤ (1 - t) * f r + t * g r)
    (hx : ∀ᶠ j in Z.U, (A j).Typed D.I (x j)) :
    Read.Interp t ((Z.view D S a f).read x : Read Z.series A)
      ((Z.view D S b g).read x) ((Z.view D S m h).read x) := by
  rw [read_view Z hx, read_view Z hx, read_view Z hx]
  exact Read.interp_pack ((Z.eventually_iff.mp hx).mono fun i hi =>
    interp_layer (radial Z hf i) (radial Z hg i) (radial Z hh i)
      (fun _ hr => hle _ (mul_pos (Z.b_pos i) hr)) hi)

/-!
To transport a rule `Has input → Has output` (or binary variant),
pack a Reading inequality, then infer the rule in the zoomed world
by assigning letters with the input sector types. To assign these
letters, first translate to make freely available floor taps on the
inputs be at nonnegative temperature.
-/

variable {W : World Z.series}

lemma assign (hf : Radial a f) (ha : 0 ≤ a) {x : W.Val (fun j => S.X (Z.R j))}
    (hx : W.Has (Z.win I S a f) x) :
    W.Assigns (fun _ => Env.atom I _) x := by
  rw [World.assigns_atom, ← World.has_tap, ← up_zero]
  exact hx.mono ((Probe.tap_mono (up_le ha)).trans (tap_le_win Z hf))

section
variable {u v' : ℝ} (hf : Radial u f) (hg : Radial v' g) (hh : Radial a h)
    (hu : a ≤ u) (hv : a ≤ v') (hI : I ≤ D.I) (hJ : J ≤ D.I) (he : EnergyLe I J D.J f g h)
    (β : Shape.Bilin S T V)
include hf hg hh hu hv hI hJ he

lemma read_bilin {y : ∀ j, X j → T.X (Z.R j)}
    (hx : ∀ᶠ j in Z.U, (A j).Typed I (x j))
    (hy : ∀ᶠ j in Z.U, (A j).Typed J (y j))
    (hz : ∀ᶠ j in Z.U, (A j).Typed D.I (fun w => β.f (x j w) (y j w))) :
    ((Z.view D V a h).read (fun j w => β.f (x j w) (y j w)) : Read Z.series A) ≤
      (Z.win I S u f).read x ⊔ (Z.win J T v' g).read y := by
  rw [read_view Z hz, read_win Z hx, read_win Z hy, ← Read.pack_sup]
  apply Read.pack_mono
  rw [Z.eventually_iff] at hx hy hz
  filter_upwards [hx, hy, hz] with i hx hy hz
  exact H.read_product_le β (radial Z hf i) (radial Z hg i) (radial Z hh i) hu hv hI hJ
    (he.dilate (Z.b_pos i)) hx hy hz

lemma has_bilin (ha : 0 ≤ a)
    {x : W.Val (fun j => S.X (Z.R j))} {y : W.Val (fun j => T.X (Z.R j))}
    (hx : W.Has (Z.win I S u f) x) (hy : W.Has (Z.win J T v' g) y) :
    W.Has (Z.view D V a h) (fun j ω => β.f (x j ω) (y j ω)) := by
  let A j := (Env.atom I (S.X (Z.R j))).prod (Env.atom J (T.X (Z.R j)))
  have h₁ : ∀ᶠ j in Z.U, (A j).Typed I Prod.fst :=
    Eventually.of_forall fun _ _ _ h => h.1 le_rfl
  have h₂ : ∀ᶠ j in Z.U, (A j).Typed J Prod.snd :=
    Eventually.of_forall fun _ _ _ h => h.2 le_rfl
  have h₃ : ∀ᶠ j in Z.U, (A j).Typed D.I (fun w => β.f w.1 w.2) :=
    Eventually.of_forall fun _ _ _ h => by dsimp only; rw [h.1 hI, h.2 hJ]
  have ht : W.Assigns A (fun j ω => (x j ω, y j ω)) :=
    World.assigns_prod.mpr ⟨assign Z hf (ha.trans hu) hx, assign Z hg (ha.trans hv) hy⟩
  have hr := Read.le_iff.mp (read_bilin Z hf hg hh hu hv hI hJ he β h₁ h₂ h₃)
    W (fun j ω => (x j ω, y j ω))
  rw [World.sees_sup, World.sees_read h₁, World.sees_read h₂, World.sees_read h₃] at hr
  exact (hr ⟨⟨ht, hx⟩, ht, hy⟩).2

lemma has_view_bilin_mixed
    {x : W.Val (fun j => S.X (Z.R j))} {y : W.Val (fun j => T.X (Z.R j))}
    (hx : W.Has (Z.win I S u f) x) (hy : W.Has (Z.win J T v' g) y) :
    W.Has (Z.view D V a h) (fun j ω => β.f (x j ω) (y j ω)) := by
  rw [← World.has_shift (a := up (-a))] at hx hy ⊢
  rw [win_shift Z hf] at hx
  rw [win_shift Z hg] at hy
  rw [view_shift Z hh]
  exact has_bilin Z (hf.shift _) (hg.shift _) (hh.shift _)
    (by gcongr) (by gcongr) hI hJ (he.add (.const _)) β (by simp) hx hy
end

end OAI.NumberTheory.Beal.ScaledModel.Zooming
