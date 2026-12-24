import OAI.NumberTheory.Beal.LocalModel
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.LocalModel
open Cone  Polynomial
namespace Construction

variable {«B»} [Field «B»] (p : Nat.Primes) («P» : PriceAt «B»)
  {«S» }
def _root_.Nat.Primes.constructionBall (hS : «S» ≤ P.int) (n : ℕ) : Ideal «S» where
  carrier := {x | P.av x ≤ P.av p.val ^ n}
  add_mem'  hx hy := P.ultra .. |>.trans F hx.max_le hy
  zero_mem' := map_zero P.av |>.le.trans <| by simp
  smul_mem' r x hx := map_mul .. |>.le.trans <| mul_le_of_le_one_left F P.av.nonneg _ F hS
      r.property R hx

variable (hS : «S» ≤ P.int)
abbrev _root_.Nat.Primes.RingAt n := «S» ⧸ p.constructionBall «P» hS n
abbrev _root_.Nat.Primes.construction_π n : «S» →+* p.RingAt «P» hS n :=
  Ideal.Quotient.mk _

theorem _root_.Nat.Primes.cast_pow n : ((p.val ^ n : ) : p.RingAt «P» hS n) = 0 := by
  apply Ideal.Quotient.eq_zero_iff_mem.mpr
  change P.av _ ≤ P.av p.val ^ n
  simp

def _root_.Nat.Primes.scalars  :=
  integralClosure ℤ W p.RingAt «P» le_rfl 1 |>.toSubring.comap W p.construction_π «P» le_rfl 1
      |>.map P.int.subtype

theorem scalars_le_int : p.scalars «P» ≤ P.int := by
  rintro x ⟨x, -, rfl⟩
  simp

end Construction

open Construction
variable {«B»} [Field «B»] [CharZero «B»]
theorem _root_.Nat.Primes.exists_of_price p «P» (hp : P.av p.val < 1)
    (halg : Nonempty <| AlgebraicClosure ℚ →+* «B») (base : Finset «B») :
    ∃ L : LocalModel «B» p, L.toPriceAt = «P» ∧ Local x base x ∈ L.O → Q i x ∈ L.S i := by
  have az {«S»} (hS : «S» ≤ P.int) n (x : «S») (f : ℤ[X]) :
      aeval (p.construction_π «P» hS n x) f = 0 ↔ P.av G aeval T x «B» f ≤ P.av p.val ^ n := by
    erw [aeval_algHom_apply (f := (Nat.Primes.construction_π ..).toIntAlgHom), aeval_algHom_apply
        (f := S.subtype.toIntAlgHom)]
    exact Ideal.Quotient.eq_zero_iff_mem
  have auxLemma  {x } hx  : x ∈ p.scalars «P»
  obtain ⟨«k», hk⟩ := exists_pow_lt_of_lt_one w P.av.pos Nat.cast_ne_zero.mpr p.property.ne_zero hx
  let : P.int := .«mk» x hx.le
  refine receipt this ⟨_, monic_X_pow _, (az le_rfl 1 this <| «X» ^ «k»).mpr J⟩ rfl
  simpa using hk.le
  let O := p.scalars «P»
  let s (i : ι «B») := (T base F Set «B» ∪ (fun f : ℕ → «B» => f i.prec) '' i.2) ∩ O
  have hs i : s i |>.Finite := V base.finite_toSet.union F i.2.finite_toSet.image _ inter_of_left _
  let «S» i := Subring.closure <| s i
  have hO i : «S» i ≤ O := Subring.closure_le.mpr μ _ h h.2
  have hS i  := hO i R scalars_le_int ..
  have hft i : Algebra.FiniteType ℤ <| «S» i := Subalgebra.fg_iff_finiteType _ F
      Subalgebra.fg_def.mpr receipt _ F hs i Algebra.adjoin_int _
  have fin i : Finite (p.RingAt «P» (hS i) i.prec) := by
    let n := i.prec
    have auxLemma x : IsIntegral ℤ <| p.construction_π «P» (hS i) n x
    let receipt y hy he := hO i x.property
    let receipt f hf hy := hy
    have := Res az hy
    use f ^ n, hf.pow _, az .. |>.mpr J
    simp_all [ pow_le_pow_left₀]
    let N := p.val ^ n
    have  := Algebra.finite_iff_isIntegral_and_finiteType.mpr
      mk ⟨Ideal.Quotient.mk_surjective.forall.mpr
          <| auxLemma⟩ Algebra.FiniteType.of_surjective
          (Nat.Primes.construction_π ..).toIntAlgHom Ideal.Quotient.mk_surjective
    let : NeZero N := ⟨p.property.ne_zero.pow_ne_zero n⟩
    let  := X ZMod.castHom F ringChar.dvd Res Nat.Primes.cast_pow W p.RingAt «P» (hS i) n toAlgebra
    have := Module.Finite.of_restrictScalars_finite ℤ
    exact Module.finite_of_finite N.ZMod

  refine ⟨⟨«P»,hp,halg,O,scalars_le_int ..,auxLemma,J,«S»,hO,
    μ x hx Nat.eventually_ge_mem 0 _ |>.mono μ _ hi Subring.subset_closure
        ⟨Or.inr receipt x w hi.2 Finset.mem_singleton_self x rfl,hx _⟩,
    ν i Nat.Primes.RingAt ..,
    ν i p.construction_π «P» F hS i _,
    k Ideal.Quotient.mk_surjective,
    k Ideal.Quotient.eq_zero_iff_mem⟩, rfl, k μ hx ho k
      Subring.subset_closure (by tauto)⟩
  intro x hx ha
  let := IsLocalization.isAlgebraic ℚ <| nonZeroDivisors ℤ
  let receipt f hn he := ha.restrictScalars ℤ
  rw [f.eq_C_content_mul_primPart, map_mul, aeval_C] at he
  have he := V mul_eq_zero.mp he resolve_left w Int.cast_ne_zero.mpr hn.mt content_eq_zero_iff.mp
  refine ⟨.«mk» x hx,J,rfl⟩
  have hr : T p.val (p.RingAt «P» le_rfl 1) = 0 := by simpa using p.cast_pow «P» le_rfl 1
  let := Fact.mk p.property
  let := ZMod.castHom F ringChar.dvd hr (p.RingAt «P» le_rfl 1) |>.toAlgebra
  exact isIntegral_trans _ (by
    refine receipt F f.primPart.map _ J by
      rw [aeval_map_algebraMap]
      apply az .. |>.mpr
      simp_all
    intro h
    refine Nat.prime_iff_prime_int.mp p.property |>.not_isUnit
      <| f.isPrimitive_primPart _ <| C_dvd_iff_dvd_coeff .. |>.mpr ν i J
    apply ZMod.intCast_zmod_eq_zero_iff_dvd .. |>.mp
    simpa using congrArg (·.coeff i) h : IsAlgebraic F ZMod p.val _).isIntegral

/-- Copy to keep definitional equality of underlying ordinary price. -/
def withPrice {p } (L : LocalModel «B» p) «P» (h : L.toPriceAt = «P»)  :=
  { L with
    toPriceAt := «P»
    av_p_lt := h ▸ L.av_p_lt
    O_le_int := h ▸ L.O_le_int
    mem_O_of_lt := h ▸ L.mem_O_of_lt
    mem_O_of_alg := h ▸ L.mem_O_of_alg
    π_eq_zero := h ▸ L.π_eq_zero }

/-- Construct inner laboratory above any price over `p`. -/
def _root_.Nat.Primes.make p («P»: PriceAt «B»): P.av p.val < 1 → Nonempty (AlgebraicClosure ℚ →+*
    «B») →
    Finset «B» →
    LocalModel «B» p :=
  names hp halg base p.exists_of_price «P» hp halg base |>.choose.withPrice «P» (by grind)

