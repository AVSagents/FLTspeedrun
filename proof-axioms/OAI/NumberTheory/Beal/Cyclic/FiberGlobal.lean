module -- Square frame for ShortFLT, adapted from OpenAI.

public import OAI.NumberTheory.Beal.Cyclic.FiberLocal
import OAI.NumberTheory.Beal.Cyclic.Shape

@[expose] public section
noncomputable section
set_option autoImplicit false

namespace OAI.NumberTheory.Beal.Cyclic.Fiber

open Real Shape

variable {M j : ℝ}

def expense : ℝ := square.delta + max 0 (log 4.001 + budget q) + log 2

def arch (x y : ℂ) : ℝ := log (√‖x‖ + √‖y‖)

private lemma arch_pow (z : ℂ) : ‖z‖ ^ ((2:ℝ)/square.n) = √‖z ^ 2‖ := by
  rw [norm_pow, sqrt_sq (norm_nonneg _)]
  norm_num [n]

private structure Roots (X Y : Qbar) where
  a : Bool → Qbar
  b : Bool → Qbar
  ha : ∀ i, (a i)^2 = X
  hb : ∀ i, (b i)^2 = Y
  mate : a false / b false = -(a true / b true)

private lemma roots (X Y : Qbar) : Nonempty (Roots X Y) := by
  obtain ⟨a,ha⟩ := IsAlgClosed.exists_pow_nat_eq X (by decide : 0 < 2)
  obtain ⟨b,hb⟩ := IsAlgClosed.exists_pow_nat_eq Y (by decide : 0 < 2)
  refine ⟨⟨fun i => bif i then a else -a, fun _ => b, ?_, fun _ => hb, ?_⟩⟩
  · rintro (_|_) <;> simp [ha]
  · simp [neg_div]

private lemma localPair (h : Valid M j) (p : Nat.Primes)
    (σ : Qbar →+* PadicAlgCl p.val) {X Y : Qbar} (rt : Roots X Y) {g : ℝ}
    (inp : Input M j (σ X) (σ Y) g) :
    ∃ f : Bool → ℝ,
      (∀ i, square.Local p q (σ (rt.a i) / σ (rt.b i)) (f i) ∧
        square.padMin (σ (rt.a i)) (σ (rt.b i)) = 0) ∧
      2 * (g - square.vd p.val) ≤ ∑ i, f i := by
  have xa i : (σ (rt.a i))^2 = σ X := by rw [← map_pow, rt.ha]
  have xb i : (σ (rt.b i))^2 = σ Y := by rw [← map_pow, rt.hb]
  obtain ⟨a,b,ha,hb,ge⟩ :=
    inp.gain h (show (σ (rt.a true) / σ (rt.b true))^2 = σ X / σ Y
      from by rw [div_pow, xa, xb])
  refine ⟨fun i => bif i then a else b, fun i => ⟨?_, inp.padMin (xa i) (xb i)⟩, ?_⟩
  · cases i
    · rw [← map_div₀, rt.mate, map_neg, map_div₀]
      exact hb
    · exact ha
  · rw [Fintype.sum_bool]
    exact ge

/-- The two square roots have the same rational square. -/
theorem bound (global : Global Shape.Local) (h : Valid M j)
    {X Y : ℤ} (hx : (X : Qbar) ≠ 0) (hy : (Y : Qbar) ≠ 0) (hne : (X : Qbar) ≠ Y)
    {A G : ℝ} {g : Nat.Primes → ℝ} (sum : HasPrimeSum g G)
    (big : 9 ≤ A) (atInfinity : ∀ σ : Qbar →+* ℂ, arch (σ X) (σ Y) ≤ A)
    (atFinite : ∀ (p : Nat.Primes) (σ : Qbar →+* PadicAlgCl p.val),
      Input M j (σ X) (σ Y) (g p)) :
    G ≤ A + expense := by
  obtain ⟨t⟩ := roots X Y
  obtain ⟨w,hw⟩ := square.exists_root Qbar
  have eq (i) : (t.a i / t.b i)^2 = (X:Qbar) / Y := by
    rw [div_pow]; exact congrArg₂ (· / ·) (t.ha i) (t.hb i)
  have ok (i) : t.a i / t.b i ≠ 0 ∧ t.a i / t.b i ≠ 1 ∧ t.a i / t.b i ≠ -1 := by
    have bad := eq i
    refine ⟨?_, ?_, ?_⟩ <;> intro e <;> rw [e] at bad
    · exact div_ne_zero hx hy (by simpa using bad.symm)
    all_goals exact hne ((div_eq_one_iff_eq hy).mp (by simpa using bad.symm))
  have loss : HasPrimeSum (fun p => square.vd p.val) (log 2) := by
    exact HasPrimeSum.two
  have net := sum.sub loss
  rw [expense, ← add_assoc, ← add_assoc, ← sub_le_iff_le_add, ← net.eq]
  refine global w t.a t.b q A _ _ hw ok (fun i => ⟨X,Y,eq i⟩) one_lt_q
    net.fin HasPrimeSum.zero.fin ?_ ?_ (by rwa [HasPrimeSum.zero.eq, add_zero])
  · intro i σ
    rw [arch_pow, arch_pow, ← map_pow, ← map_pow, Roots.ha, Roots.hb]
    exact atInfinity σ
  · intro p σ
    obtain ⟨f,loc,total⟩ := localPair h p σ t (atFinite p σ)
    refine ⟨f, fun i => ⟨(loc i).1, (loc i).2.le⟩, ?_⟩
    have e (i) : square.padMin (σ (t.a i)) (σ (t.b i)) = 0 := (loc i).2
    simpa only [e, add_zero, Fintype.card_bool, Nat.cast_ofNat] using total

end OAI.NumberTheory.Beal.Cyclic.Fiber
