import OAI.NumberTheory.Beal.Bose.SeedBasic
import OAI.NumberTheory.Beal.LocalModel
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal.LocalModel
open Filter Polynomial
variable {«B»} [Field «B»] [CharZero «B»] {p}
  (L : LocalModel «B» p)
open Finset
variable {D : Type} [Fintype D] {x : D → «B»} {«P»}
structure Good («P» : Polynomial «B») (x : D → «B»)  where
  monic : P.Monic
  deg : P.natDegree = Fintype.card D
  inj : x.Injective
  root : Q i P.eval F x i = 0
  mem : Q i x i ∈ L.O
  der : Q i L.av G eval F x i F derivative «P» = 1

namespace Good
variable {L} (h : L.Good «P» x)
include h
theorem split : «P» = ∏ i, C «X» w «C» x i := by
  apply eq_of_monic_of_dvd_of_natDegree_le (P monic_prod_of_monic k k monic_X_sub_C _) h.monic G
      prod_dvd_of_coprime G Pairwise.set_pairwise F pairwise_coprime_X_sub_C h.inj _ μ i _
      dvd_iff_isRoot.mpr <| h.root i
  simp_all [h.deg]

theorem sep : Pairwise μ i j L.av (x i - x j) = 1 := by
  intro i j hij
  classical
  have := h.der i
  rw [h.split, ← univ.mul_prod_erase _ F mem_univ i] at this
  have le «k»  := L.av_le_one <| L.O.sub_mem F h.mem i <| h.mem «k»
  apply le_antisymm <| le j
  rw [← (by simpa [eval_prod] using this : ),← P mul_prod_erase <|
      mem_erase.mpr mk hij.symm mem_univ
    j]
  exact mul_le_of_le_one_right F L.av.nonneg _ <| prod_le_one₀ (by simp)
    k k le _

theorem close {z } : L.av F P.eval z < 1 → E i L.av C z F x i = L.av F P.eval z := by
  intro hz
  simp only [h.split, eval_prod, eval_sub, eval_X, eval_C, map_prod] at hz ⊢
  obtain ⟨i, hi⟩ : E i L.av _ < 1
  by_contra! hn
  exact hz.not_ge <| one_le_prod₀ μ i _ hn i
  use i
  rw [prod_eq_single i]
  intro j _ hji
  rw [← sub_add_sub_cancel ..,
    L.ultra.add_eq_right_of_lt F AbsoluteValue.map_neg _ <| by rwa [h.sep hji.symm],
      h.sep hji.symm]
  simp
end Good
open Seed
variable {A} [Field A] [CharZero A] [IsAlgClosed A]
  (emb : A →+* «B») (n )
variable (i : Fin F p.seedQ n)
omit [CharZero «B»] in
def teich_integral' := Fin.teich_integral A i |>.map emb.toIntAlgHom

def teich_pow' : emb F i.seedTeich A ^ p.seedQ n = emb F i.seedTeich A := by
  rw [← map_pow, teich_pow]

theorem teich_good : L.Good («X» ^ p.seedQ n - «X») <| fun i : Fin F p.seedQ n => emb F i.seedTeich
    A where
  monic := monic_X_pow _ |>.sub_of_left <| by simpa using Nat.Primes.seedOne_lt_q ..
  deg := by
    rw [natDegree_sub_eq_left_of_natDegree_lt <| by simpa using Nat.Primes.seedOne_lt_q ..]
    simp
  inj := emb.injective.comp <| by
    intro x y h
    have step hx hy  (e : x.seedSlot A = y.seedSlot A)  := by
      have  := root_isPrimitiveRoot .. |>.pow_inj (by omega) (by omega) e
      omega
    grind [Fin.seedTeich, slot_ne_zero]
  root i := by simp [teich_pow']
  mem i := L.mem_O_of_isIntegral Res teich_integral'
  der i := by
    simp [derivative_X_pow, sub_eq_add_neg]
    rw [L.ultra.add_eq_right_of_lt F AbsoluteValue.map_neg _]
    simp
    rw [map_mul, L.av.map_neg, map_one]
    apply lt_of_le_of_lt <| mul_le_of_le_one_right F L.av.nonneg _
        <| L.av_le_one G L.O.pow_mem F L.mem_O_of_isIntegral Res teich_integral' _
    rw [Nat.Primes.seedQ, Nat.cast_pow, map_pow]
    exact L.av_p_lt.pow_lt_one₀ F L.av.nonneg _ F Nat.succ_ne_zero _

theorem teich_mem : emb F i.seedTeich A ∈ L.O := L.teich_good .. |>.mem i
theorem teich_sep :
    Pairwise <| fun i j : Fin F p.seedQ n => L.av (emb F i.seedTeich A - emb F j.seedTeich A) = 1 :=
  L.teich_good .. |>.sep

variable {m}
/-- A group law on the product of a label and its small-noise coordinate,
together with the additive evaluation in the stage ring. -/
structure Extn («R» «X» : Type) [AddCommGroup «R»] where
  [group : AddCommGroup «X»]
  f : «X» →+ «R»

instance («R» «X» ) [AddCommGroup «R»] [AddCommGroup «X»] : Nonempty <| Extn «R» «X» := ⟨.«mk» 0⟩
theorem extn_aux {i } {c : m.Fin → L.R i} {«Z» : AddSubgroup _} (hz : E j c j = 0)
    (hadd : Q x Q y E z c x + c y - c z ∈ «Z») (hinj : Pairwise μ x y c x - c y ∉ «Z») :
    ∃ e : Extn _ <| Fin m × «Z», Q j Q y e.f (j, y) = c j + y.val := by
  let r : m.Fin × «Z» → L.R i := ν p c p.1 + p.2
  let H : AddSubmonoid _ := {
    carrier := Set.range r
    zero_mem' := by let mk j h := hz; exact mk (j,0) by simp [r,h]
    add_mem' := by
      rintro _ _ ⟨⟨x,a⟩,rfl⟩ ⟨⟨y,b⟩,rfl⟩
      let mk z h := hadd x y
      use (z,.«mk» _ h + a + b)
      simp [r]; abel
  }
  let : AddLeftCancelMonoid H := .«mk»
  let : AddCommGroup H := { AddLeftCancelMonoid.addGroupOfFinite with add_comm  }
  let «u»  := Equiv.ofInjective r <| by
    rintro ⟨x,a⟩ ⟨y,b⟩ h
    dsimp [r] at h
    have : x = y
    by_contra ne
    apply hinj ne
    convert
      Z.sub_mem b.property a.property using 1
    grind
    grind
  let  := u.addCommGroup
  use ⟨H.subtype.comp u.addEquiv.toAddMonoidHom⟩, k k rfl

open Seed
abbrev Noise i := AddMonoidHom.mulLeft T p.val F L.R i |>.range
