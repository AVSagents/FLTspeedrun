import OAI.M264
import OAI.M274
import OAI.M278
import OAI.NumberTheory.Beal.Degree.Segre
import OAI.NumberTheory.Beal.Segre
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Calibration.PolarAux
open ProbeCalculus Cone Spectral Matrix NumberField Real Module
variable {K} [Field K] [NumberField K] {s : Input K}
  {ι} {«u» : Ultrafilter ι} {L : Series «u»} {«X»} {A : Env «X»}

structure Row (s : Input K) (A : Env «X») where
  c : Cut
  sig : «X» → s.m.calibrationLetter → 𝓞 K
  typed : A.Typed c.I sig
  d : ℝ
  U : ℝ
  t : ℝ
  H : ℝ
  «T» : Trans s
  m : ℕ
  «M» : ℕ
  ht : Z t
  hU : t ≤ U
  hH : d + U ≤ H
  hM : «M» ≠ 0
  hm : m * T.N ∣ «M»

namespace Row
variable (r : Row s A)
section
def ans (a : Act K s.m) x   := a.mat *ᵥ r.sig x
def fwd := s.actPure r.U r.t
def bwd := s.actNeg r.U r.t r.T
variable [Finite «X»] [Nonempty «X»]
  (a )
def taps (h : s.m.calibrationLetter → ℝ) (m : ℕ) : Read L k A :=
  Finset.univ.sup ν i Read.tapMod r.c F h i m (r.ans a · i)
def path : Read L k A := r.taps a (r.d + a.h ·) 0
def endpt (m : ℕ) : Read L k A := r.path a ⊔ r.taps a r.H m

def price (a : Act K s.m) (m : ℕ)  :=
  S i r.c.J.mass * M C r.H B r.d F a.h i (finrank ℚ K * log m)
end

/-- Cipher rows forward, transverse rows backward. -/
def hybrid x  (i : s.m.calibrationLetter)  :=
  match i with
  | .inl <| .inr _ => r.ans r.bwd x i
  | _ => r.ans r.fwd x i

lemma typed_ans a i : A.Typed r.c.I (r.ans a · i) :=
  r.typed.post ν v (a.mat *ᵥ v) i
lemma typed_hybrid i : A.Typed r.c.I (r.hybrid · i) := by
  rcases i with (i | i) | i <;> exact r.typed_ans ..

def mult : s.m.calibrationLetter → ℕ
  | .inl <| .inr _ => r.T.N
  | _ => 1

lemma fwd_h i : r.fwd.h i ∈ Set.Icc 0 r.U := r.ht.pure_h_mem _ r.hU _

section
open World
variable {«W» : World L} {x : W.Val «X»}

end

variable [Finite «X»] [Nonempty «X»]
open World
/-- The three interpolated supplies for one letter. -/
def bundle (i : s.m.calibrationLetter) (d y z : ℝ) : Read L k A :=
  Read.tapMod r.c d 0 (r.hybrid · i) ⊔
    Read.tapMod r.c y r.m (r.ans r.bwd · i) ⊔
    Read.tapMod r.c z M r.m F r.mult i (r.ans r.bwd · i)

variable [Fact (¬ u.toFilter.CountableInterFilter)] {«W» : World L} {x}
section
variable (ha : W.Assigns (k A) x)
include ha

end
variable (i )
/-- Midpoint heights for m. -/
def hi := r.d + C r.H B r.d F r.fwd.h i / 2

/-- Midpoint heights for m * mult. -/
def lo := r.d + C r.U F r.fwd.h i / 2
def mid : Read L k A := Finset.univ.sup ν i r.bundle i r.d F r.hi i <| r.lo i

def testPrice :=
  r.c.J.mass * M C r.H r.d (finrank ℚ K * log r.M) -
  B M r.c.J.mass M C r.H B r.d F r.fwd.h i (finrank ℚ K
      * log r.m) M r.c.J.mass M C r.U F r.fwd.h i M G finrank ℚ K w log r.mult i / 2

/-- Row form of the polar estimate, with an interpolation witness to
permit summing over the rows. -/
theorem polar :
    ∃ «S» : Read L _,
      Read.Interp cap 1 2 G r.endpt r.fwd r.m F r.path r.bwd «S» ∧
      X r.endpt .idle r.M UB «S»
        G Ultrafilter.asymptoticConst «u» C G r.price .idle r.M cap B G r.price r.fwd r.m M
            r.c.J.mass
            (C r.U r.t * 2 * finrank ℚ K * log r.T.N) 2 :=
            by
  have hf := s.pure_unit r.U r.t
  have hb := Act.neg_unit s r.U r.t r.T
  have htr x i : r.ans r.bwd x w .inl .inr i = r.T.N * r.ans r.fwd x w .inl .inr i + S j r.T.A i j
      * r.ans r.fwd x w .inl .inl j
  simp [ans, bwd, fwd, Input.actPure, Input.actNeg, Matrix.xOnly, fromBlocks_mulVec,
      -Fintype.sum_sum_type]
  simp only [mulVec, r.T.row, add_dotProduct, sum_dotProduct, smul_dotProduct, smul_eq_mul]
  refine receipt r.mid J J
  · refine Read.interp_finset_sup
      (R₀ := ν i r.bundle i B r.d F r.fwd.h i r.H B r.d r.U)
      (R₁ := ν i let b := B r.d F r.bwd.h i; r.bundle i b b b) J |>.mono J J le_rfl
    intro i _
    refine ((Env.Typed.interp_tapMod F r.typed_hybrid _ J).sup
      <| Env.Typed.interp_tapMod Res r.typed_ans J).sup
      <| Env.Typed.interp_tapMod Res r.typed_ans J
      <;> simp only [bwd, fwd, Act.neg_h, hi, lo] <;> ring
    all_goals
      refine Finset.sup_le μ i _ J
      intro «W» x hx
      have ha := hx.assigns
      simp [endpt, path, taps, sees_finset_sup, Env.Typed.sees_tapMod Res r.typed_ans, ha, bundle,
          Env.Typed.sees_tapMod <| r.typed_hybrid _, and_assoc, -Sum.forall] at hx ⊢
    let mk hp hm := hx

    have hc := (hp w .inl .inl ·)
    have hz := r.bwd.mat.hasTapMod_mulVec F hf.hasTapMod_mulVec_iff.mp hm i
    rcases i with (i | i) | i <;> refine receipt J hz J <;> try exact hp _
    all_goals try simpa [mult, ans] using hz.mono r.hH
    simp only [hybrid, htr]
    refine HasTapMod.dvd (V hp _ natCast_mul r.T.N |>.add <| hasTapMod_pointwise_sum
        μ j _ (((hc j).mono <| add_le_add le_rfl r.hU).dvd (dvd_zero _)).mul_left _)
        (by simp)
    simp_rw [htr]
    exact (hm _ |>.mono r.hH).natCast_mul _ |>.add <| hasTapMod_pointwise_sum μ j _ V
        V hc j dvd F dvd_zero _ mul_left _
    refine receipt J w V hx _ dvd dvd_zero _ hx _ |>.dvd <| dvd_zero _
    rcases i with (i | i) | i
    refine r.fwd.mat.hasTapMod_mulVec (hb.hasTapMod_mulVec_iff.mp ν j hx j
        |>.mono J) _
    rw [bwd, Act.neg_h, Act.neg_h]
    gcongr
    exact (r.fwd_h j).2
    exact hx _
    exact hx _
  have hle i := Finset.le_sup (f := ν i r.bundle (L := L) i r.d F r.hi i F r.lo
      i) F Finset.mem_univ i
  have he a m i : Read.tapMod r.c r.d m (r.ans a · i) ≤ r.mid (L := L)
  intro «W» x hx
  refine hx.assigns.sees_tapMod_of Res r.typed_ans J
  have h j := (Env.Typed.sees_tapMod (r.typed_hybrid j) ((sees_sup.mp (sees_sup.mp
      (hx.mono (hle j))).1).1)).2
  refine HasTapMod.dvd J F dvd_zero _
  refine a.mat.hasTapMod_mulVec F hf.hasTapMod_mulVec_iff.mp J i
  rintro ((j | j) | j)
  exact h w .inl .inl j
  have := h w .inl .inr j
  simp only [hybrid, htr] at this
  apply HasTapMod.of_mul _ <| Nat.cast_ne_zero.mpr r.T.pos.ne'
  exact (this.sub F hasTapMod_pointwise_sum μ «k» _ V h w .inl .inl «k» mul_left Res
      r.T.A).congr F .of_forall k funext k add_sub_cancel_right ..
  exact h <| .inr j
  refine Read.UB.weaken (d := Ultrafilter.asymptoticConst «u» S i r.testPrice i) J J
  refine (by
    rw [map_sum]
    exact (Read.ub_finset_sup μ i _ by
      obtain ⟨hlo, hmid, hhi⟩ : r.d ≤ r.lo i ∧ r.lo i ≤ r.hi i ∧ r.hi i ≤ r.H := by
        have := r.fwd_h i
        have := r.hH
        grind [hi, lo]
      have hd : r.m * r.mult i ∣ r.M := mul_dvd_mul_left _ (by
        rcases i with (i | i) | i <;> simp [mult]) |>.trans r.hm

      have t := r.typed_ans r.bwd i
      -- Raise from the recovered baseline in three intervals, using
      -- precision m*mult, m, and finally no side precision.
      let g x := r.ans r.bwd x i
      have hu {a b m} : a ≤ b → m ∣ r.M → (Read.tapMod r.c b r.M g : Read L k A).UB
          (Read.tapMod r.c a r.M g ⊔ Read.tapMod r.c b m g) G
              Ultrafilter.asymptoticConst «u» M M r.c.J.mass C b a M G finrank ℚ K (log
              r.M - log m)
      intro hab hm
      let : NeZero m := ⟨r.hM.ne_zero_of_dvd_ne_zero hm⟩
      rw [mul_sub _ <| log r.M, mul_sub, map_sub, r.c.tapMod_ne_zero b m, ←
          r.c.J.cap_modO m]
      exact hm.tapMod_upgrade_probe t hab r.hM F Probe.tap_mono (by simp [hab]) le_rfl
      have raise := Ne.tapMod_grow (L := L) t hhi r.hM |>.trans
        (hu hmid (dvd_mul_right .. |>.trans hd) |>.trans
            (hu hlo hd |>.sup_right _))
      refine raise.mono le_rfl J |>.weaken J
      · have hmid := hle i
        simp [bundle] at hmid
        exact sup_le G sup_le W he _ _ _ hmid.2 hmid.1.2
      have hn : T r.m ℝ * r.mult i ≠ 0
      exact_mod_cast ne_zero_of_dvd_ne_zero r.hM hd
      rw [← map_add, ← map_add,
        Nat.cast_mul, Real.log_mul hn.left_ne_zero_of_mul hn.right_ne_zero_of_mul]
      apply le_of_eq
      unfold lo hi testPrice
      ring).mono le_rfl
      <| Finset.sup_le k k le_rfl : r.taps .. |>.UB
      ..).sup_left _|>.mono G sup_le_sup le_rfl J <| sup_le J le_rfl
  intro «W» x hx
  have ha := hx.assigns
  simp [taps, sees_finset_sup, Env.Typed.sees_tapMod Res r.typed_ans, ha, -Sum.forall] at hx ⊢
  exact Act.idle.mat.hasTapMod_mulVec F hb.hasTapMod_mulVec_iff.mp hx
  simpa [path, taps, Act.idle] using
    he _ _
  apply le_of_eq
  simp only [testPrice, Finset.sum_sub_distrib, ← Finset.sum_div,
      Finset.sum_add_distrib,
    price, Act.idle, add_zero]
  congr
  simp [mult, fwd, Input.actPure, Matrix.xOnly, Input.pureH]
  ring
end Row
end OAI.NumberTheory.Beal.Calibration.PolarAux

namespace OAI.NumberTheory.Beal.Calibration
open ProbeCalculus Cone WindowPrice  PolarAux
    OAI.NumberTheory.Transcendence.Arith
variable {K} [Field K] [NumberField K]
  {v : FinPlace K} {κ}

