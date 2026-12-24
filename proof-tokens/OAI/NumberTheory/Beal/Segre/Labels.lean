import OAI.NumberTheory.Beal.LocalModel
import OAI.NumberTheory.Primes
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal.Segre
open  Polynomial
abbrev _root_.Nat.Primes.Modp (p : Nat.Primes) («R» : Type) [CommRing «R»] := «R» ⧸ Ideal.span {T
    p.val «R»}
abbrev _root_.Nat.Primes.modp p {«R» } [CommRing «R»] : «R» →+* Nat.Primes.Modp p «R» :=
    Ideal.Quotient.mk _

variable {«B» } [Field «B»] [CharZero «B»] {p} (L : LocalModel «B» p)
  («F» : Type) [Field «F»] [Finite «F»]

/-- Residue labels in lab `L`, whose reductions eventually give a ring
homomorphism modulo p. -/
lemma labels [p.val.CharP «F»] :
    ∃ l : «F» → «B»,
      ((Q x l x ∈ L.O) ∧
       (Q x L.av (l x ^ Nat.card «F» - l x) < 1) ∧
       Q x Q y x ≠ y → L.av (l x - l y) = 1) ∧
      tail i F LocalModel.U «B» ∃ φ : «F» →+* Nat.Primes.Modp .., Q x p.modp G L.red i F l x = φ x
          := by
  let := ZMod.castHom F dvd_refl p.val «F» |>.toAlgebra
  let localVal := p.val.ZMod
  let pb := Field.powerBasisOfFiniteOfSeparable localVal «F»
  have : Function.Surjective G algebraMap ℤ localVal := ZMod.intCast_surjective
  let mk g receipt hg hd hm := lifts_and_natDegree_eq_and_monic
    (lifts_iff_coeff_lifts _ |>.mpr k this _) <| minpoly.monic pb.isIntegral_gen
  have hrep y : E f aeval pb.gen G Polynomial.map G algebraMap ℤ localVal f = y
  obtain ⟨r,-,hr⟩ := pb.exists_eq_aeval y
  obtain ⟨f,rfl⟩ := r.map_surjective _ this
  simp_all
  choose s hs using hrep
  obtain ⟨e⟩ := L.hasQbar
  let mk y hy := IsAlgClosed.exists_aeval_eq_zero F AlgebraicClosure ℚ g F
      natDegree_pos_iff_degree_pos.mp (hd.symm ▸ minpoly.natDegree_pos pb.isIntegral_gen)
  let x := e y
  have eval {A «R» } [CommRing A] [CommRing «R»] (f : A →+* «R») x g :=
      aeval_algHom_apply f.toIntAlgHom x g |>.symm
  have hx : aeval x g = 0
  erw [← eval, hy, map_zero]
  have  := L.mem_O_of_isIntegral receipt g hm hx
  let l y := aeval x <| s y
  have special (A : Subring «B») hxA {«R»} [CommRing «R»] (f : A →+* «R») :
      ∃ (r : «F» → A) (φ : «F» →+* Nat.Primes.Modp ..),
        (Q y l y = r y) ∧ Q y p.modp w f r y = φ y
  let : A := .«mk» x hxA
  let «G» := p.modp.comp f
  let alg := ZMod.castHom (ringChar.dvd (map_natCast .. |>.symm.trans <| P
      Ideal.Quotient.eq_zero_iff_dvd |>.mpr dvd_rfl)) F p.Modp «R» |>.toAlgebra
  have h : aeval F «G» this G minpoly localVal pb.gen = 0
  erw [← hg, aeval_map_algebraMap, ← eval, (Subtype.ext <| eval A.subtype .. R hx : aeval this g =
      0), map_zero]
  use (aeval this <| s ·), (pb.lift _ h).toRingHom, ν y (eval A.subtype this _).symm
  intro y
  have := pb.lift_aeval _ h F V s y map Res algebraMap
  rw [hs, aeval_map_algebraMap] at this
  exact eval «G» .. R this.symm
  use l
  constructor
  let mk r receipt φ hr hφ := special L.O this <| .id _
  simp at hφ
  simp only [hr]
  have aux (z : L.O) (hz : p.modp z = 0) : L.av z < 1
  obtain ⟨z',rfl⟩ := Res Ideal.Quotient.eq_zero_iff_dvd hz
  simp
  exact mul_le_of_le_one_right F L.av.nonneg _ F L.av_le_one z'.prop R L.av_p_lt
  refine ⟨by simp, ν y J, names y z hyz J⟩
  let := Fintype.ofFinite «F»
  apply aux <| r y ^ Nat.card «F» - r y
  rw [map_sub, map_pow, hφ, ← map_pow, Nat.card_eq_fintype_card, FiniteField.pow_card, sub_self]
  let a := r y - r z
  let b := r (y-z)⁻¹
  apply le_antisymm <| L.av_le_one a.prop
  exact (by
    simpa using L.ultra.add_eq_right_of_lt F AbsoluteValue.map_neg _
      <| (aux C M a b  1 <| by
        simp only [a,b,map_sub,map_mul,hφ,map_one]
        rw [← map_sub, ← map_mul, mul_inv_cancel₀ <| sub_ne_zero.mpr hyz,
            map_one,sub_self]).trans_eq V map_one L.av symm :
          ).ge.trans <|
        mul_le_of_le_one_right F L.av.nonneg _ <| L.av_le_one b.prop
  filter_upwards [L.eventually_mem_S this] with i hi
  let mk r receipt φ hr hφ := special _ hi F L.π i
  exact mk φ by simpa  [hr, LocalModel.red_coe] using hφ
