module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Beal.LocalModel
public import OAI.NumberTheory.Beal.Bose.SeedBasic
import Mathlib.Algebra.Group.TransferInstance
open scoped Classical
noncomputable section
namespace OAI.NumberTheory.Beal.LocalModel
open Filter Polynomial
variable {B : Type} [Field B] [CharZero B] {p : Nat.Primes} (L : LocalModel B p)
section split
open Finset
variable {D : Type} [Fintype D] {x : D → B} {P : Polynomial B}
private structure Good (P : Polynomial B) (x : D → B) : Prop where
  monic : P.Monic
  deg : P.natDegree = Fintype.card D
  inj : Function.Injective x
  root : ∀ i, P.eval (x i) = 0
  mem : ∀ i, x i ∈ L.O
  der : ∀ i, L.av ((derivative P).eval (x i)) = 1

namespace Good
variable {L} (h : Good L P x)
include h
private theorem split : P = ∏ i, (X - C (x i)) := eq_of_monic_of_dvd_of_natDegree_le
    (monic_prod_of_monic _ _ fun _ _ => monic_X_sub_C _) h.monic
    (prod_dvd_of_coprime (Pairwise.set_pairwise (pairwise_coprime_X_sub_C h.inj) _)
      (fun i _ => dvd_iff_isRoot.mpr (h.root i))) (by simp_all [h.deg])

private theorem sep : Pairwise fun i j => L.av (x i - x j) = 1 := by
  intro i j hij
  have e := h.der i
  rw [h.split, ← mul_prod_erase univ _ <| mem_univ i] at e
  have le k := L.av_le_one <| L.O.sub_mem (h.mem i) <| h.mem k
  apply le_antisymm <| le j
  rw [← (by simpa [eval_prod] using e : ), ← mul_prod_erase _ _ <| mem_erase.mpr ⟨hij.symm, mem_univ
    j⟩]
  exact mul_le_of_le_one_right (L.av.nonneg _) <| prod_le_one₀ (fun _ _ => L.av.nonneg _)
    fun _ _ => le _

private theorem close {z : B} (hz : L.av (P.eval z) < 1) :
    ∃ i, L.av (z - x i) = L.av (P.eval z) := by
  have eq : L.av (P.eval z) = ∏ i, L.av (z - x i) := h.split ▸ by simp [eval_prod]
  rw [eq] at hz ⊢
  obtain ⟨i, hi⟩ : ∃ i, L.av (z - x i) < 1 := by
    grind [one_le_prod₀]
  use i
  rw [prod_eq_single i]
  · intro j _ hji
    rw [← sub_add_sub_cancel z (x i) (x j),
      L.ultra.add_eq_right_of_lt (AbsoluteValue.map_neg _) (by rwa [h.sep hji.symm]),
        h.sep hji.symm]
  · simp
end Good
end split

section Teich
open Seed
variable {A : Type} [Field A] [CharZero A] [IsAlgClosed A] (emb : A →+* B) (n : ℕ)
omit [CharZero B] in
private theorem teich_integral' (i : Fin (q p n)) : IsIntegral ℤ (emb (teich A i)) :=
  (teich_integral A i).map emb.toIntAlgHom

omit [CharZero B] in
private theorem teich_pow' (i : Fin (q p n)) : emb (teich A i) ^ q p n = emb (teich A i) := by
  rw [← map_pow, teich_pow]

private theorem teich_good : Good L (X ^ q p n - X) (fun i : Fin (q p n) => emb (teich A i)) where
  monic := (monic_X_pow _).sub_of_left (by simpa using one_lt_q p n)
  deg := by
    simp [natDegree_sub_eq_left_of_natDegree_lt, one_lt_q]
  inj := emb.injective.comp (teich_injective A)
  root i := by simp [teich_pow']
  mem i := L.mem_O_of_isIntegral (teich_integral' emb n i)
  der i := by
    have hq : L.av (q p n : B) < 1 := by
      simp [q, Nat.cast_pow, map_pow, pow_lt_one₀, L.av_p_lt, Nat.succ_ne_zero]
    have h := L.av_le_one (L.O.pow_mem
      (L.mem_O_of_isIntegral (teich_integral' emb n i)) (q p n - 1))
    rw [map_sub, derivative_X_pow, derivative_X, eval_sub, eval_one, eval_mul, eval_pow, eval_X,
      eval_C, sub_eq_add_neg, L.ultra.add_eq_right_of_lt (AbsoluteValue.map_neg _)]
    · simp
    · simpa only [map_mul, L.av.map_neg, map_one] using lt_of_le_of_lt (mul_le_of_le_one_right
        (L.av.nonneg _) h) hq

public theorem teich_mem (i : Fin (q p n)) : emb (teich A i) ∈ L.O := (L.teich_good emb n).mem i
public theorem teich_sep :
    Pairwise fun i j : Fin (q p n) => L.av (emb (teich A i) - emb (teich A j)) = 1 :=
  (L.teich_good emb n).sep

private theorem teich_add_aux (i j : Fin (q p n)) :
    let z := emb (teich A i) + emb (teich A j)
    L.av (eval z (X ^ q p n - X)) ≤ L.av p.val := by
  let x : L.O := ⟨_, L.teich_mem emb n i⟩
  let y : L.O := ⟨_, L.teich_mem emb n j⟩
  have hx : x ^ q p n = x := Subtype.ext (teich_pow' emb n i)
  have hy : y ^ q p n = y := Subtype.ext (teich_pow' emb n j)
  obtain ⟨r, hr⟩ := exists_add_pow_prime_pow_eq p.property x y (n+1)
  have h : (x + y) ^ q p n - (x + y) = p.val * (x * y * r) := by
    unfold q at *
    grind
  dsimp only
  rw [eval_sub, eval_pow, eval_X]
  change L.av ((((x + y) ^ q p n - (x + y)) : L.O) : B) ≤ _
  simpa only [h, Subring.coe_mul, Subring.coe_natCast, map_mul] using mul_le_of_le_one_right
      (L.av.nonneg _) (L.av_le_one (x*y*r).property)

public theorem teich_add (i j : Fin <| q p n) :
    ∃ k : Fin <| q p n, ∃ y ∈ L.O,
      emb (teich A i) + emb (teich A j) = emb (teich A k) + p.val * y := by
  let c (i : Fin <| q p n) := emb <| teich A i
  obtain ⟨k, hk⟩ := (L.teich_good emb n).close
    <| lt_of_le_of_lt (L.teich_add_aux emb ..) L.av_p_lt
  have ha i : IsAlgebraic ℚ <| c i := (teich_integral' ..).tower_top.isAlgebraic
  refine ⟨k, (c i + c j - c k) / p.val, L.mem_O_of_alg ?_ ?_, ?_⟩
  simpa using (div_le_one L.av_p_pos).mpr <| hk.trans_le <| L.teich_add_aux ..
  simpa only [div_eq_mul_inv] using (((ha i).add <| ha j).sub <| ha k).mul
      (isIntegral_natCast ..).isAlgebraic.inv
  exact mul_div_cancel₀ _ (L.av.pos_iff.mp L.av_p_pos) ▸ (add_sub_cancel ..).symm
end Teich

/-- Residue-separated roots for the power-root branching argument. -/
public theorem branches {m : ℕ} (hm : 0 < m) (h : L.av m = 1) :
    ∃ x : Fin m → B, (∀ i, x i ∈ L.O) ∧ (∀ i, x i ^ m = 1) ∧
      Pairwise (fun i j => L.av (x i - x j) = 1) := by
  obtain ⟨emb⟩ := L.hasQbar
  have : NeZero m := ⟨hm.ne'⟩
  obtain ⟨ζ, hζ⟩ := HasEnoughRootsOfUnity.exists_primitiveRoot (AlgebraicClosure ℚ) m
  let x (i : Fin m) := emb (ζ ^ i.val)
  have hx (i : Fin m) : x i ^ m = 1 := by
    rw [← map_pow, pow_right_comm, hζ.pow_eq_one, one_pow, map_one]
  have hx' (i : Fin m) : L.av (x i) = 1 := (pow_left_inj₀ (L.av.nonneg _) zero_le_one hm.ne').mp
      <| by rw [← map_pow, hx, map_one, one_pow]
  have g : Good L (X ^ m - C 1) x := ⟨monic_X_pow_sub_C _ hm.ne',
    by rw [natDegree_X_pow_sub_C, Fintype.card_fin],
    fun i j e => Fin.ext (hζ.pow_inj i.isLt j.isLt (emb.injective e)),
    fun i => by simp [hx],
    fun i => L.mem_O_of_isIntegral <| IsIntegral.of_pow hm (by simp [hx, isIntegral_one]),
    fun i => by simp [derivative_X_pow, h, hx']⟩
  exact ⟨x, g.mem, hx, g.sep⟩

public section
variable {m : ℕ}
/-- A group law on the product of a label and its small-noise coordinate,
together with the additive evaluation in the stage ring. -/
structure Extn (R X : Type) [AddCommGroup R] where
  [group : AddCommGroup X]
  f : X →+ R

instance (R X : Type) [AddCommGroup R] [AddCommGroup X] : Nonempty (Extn R X) := ⟨{ f := 0 }⟩
private theorem extn_aux {i} {c : Fin m → L.R i} {Z : AddSubgroup _} (hz : ∃ j, c j = 0)
    (hadd : ∀ x y, ∃ z, c x + c y - c z ∈ Z) (hinj : Pairwise fun x y => c x - c y ∉ Z) :
    ∃ e : Extn _ <| Fin m × Z, ∀ j y, e.f (j, y) = c j + y.val := by
  let r : Fin m × Z → L.R i := fun p => c p.1 + p.2
  have hr : Function.Injective r := fun ⟨x,a⟩ ⟨y,b⟩ h => by
    change c x + a = c y + b at h
    have : x = y := by
      by_contra ne
      apply hinj ne
      rw [show c x - c y = b.val - a.val by grind]
      exact Z.sub_mem b.property a.property
    grind
  let H : AddSubmonoid (L.R i) := {
    carrier := Set.range r
    zero_mem' := hz.elim fun j h => ⟨(j,0), by simp [r,h]⟩
    add_mem' := by
      rintro _ _ ⟨⟨x,a⟩,rfl⟩ ⟨⟨y,b⟩,rfl⟩
      exact (hadd x y).elim fun z h => ⟨(z,(⟨_,h⟩ : Z) + a + b), by simp [r]; abel⟩
  }
  let : AddLeftCancelMonoid H := { (inferInstance : AddMonoid H) with
    add_left_cancel := fun a => add_right_injective a }
  let : AddCommGroup H := { AddLeftCancelMonoid.addGroupOfFinite with add_comm := add_comm }
  let u : Fin m × Z ≃ H := Equiv.ofInjective r hr
  let : AddCommGroup (Fin m × Z) := u.addCommGroup
  exact ⟨{ f := H.subtype.comp u.addEquiv.toAddMonoidHom }, fun _ _ => rfl⟩

/-- Distinct residues in the stage subring remain distinct modulo p times the lab. -/
theorem not_red_sub_mem_p {i : ι B} {x y} : x ∈ L.S i → y ∈ L.S i → L.av (x - y) = 1 →
    L.red i x - L.red i y ∉ (AddMonoidHom.mulLeft (p.val : L.R i)).range :=
  by
  rintro hx hy h ⟨z,hz⟩
  have eq := (L.red_eq_iff ((L.S i).sub_mem hx hy)
    ((L.S i).mul_mem (natCast_mem (L.S i) p.val) (L.lift_mem z))).mp
      (by simp [L.red_sub hx hy, L.red_mul (natCast_mem (L.S i) p.val) (L.lift_mem z), hz.symm])
  have lt : L.av (-(p.val * L.lift i z)) < L.av (x-y) := by
    simpa only [L.av.map_neg, map_mul, h] using (mul_le_of_le_one_right (L.av.nonneg _)
        (L.lift_av z)).trans_lt L.av_p_lt
  rw [sub_eq_add_neg _ (p.val * L.lift i z),
    L.ultra.add_eq_left_of_lt (AbsoluteValue.map_neg _) lt, h] at eq
  exact (L.threshold_lt i).not_ge eq

theorem sep_lift_red {i x y} : x ∈ L.S i → y ∈ L.S i → L.av (x - y) = 1 → L.av (L.lift i
    (L.red i x) - L.lift i (L.red i y)) = 1 := by
  intro hx hy h
  let a := L.lift i <| L.red i x
  let b := L.lift i <| L.red i y
  rw [show a-b = x-y + (a-x - (b-y)) by ring,
    L.ultra.add_eq_left_of_lt (AbsoluteValue.map_neg _) <| by
    rw [h, sub_eq_add_neg _]
    apply L.ultra .. |>.trans_lt
    simpa only [L.av.map_neg] using lt_of_le_of_lt (max_le (L.lift_red_sub hx)
        <| L.lift_red_sub hy) <| L.threshold_lt i, h]

open Seed
abbrev Noise (i : ι B) := (AddMonoidHom.mulLeft (p.val : L.R i)).range

/-- Extend Teichmüller labels by a small noise coordinate. -/
theorem teich_extn {A} [Field A] [CharZero A] [IsAlgClosed A] (emb : A →+* B) n :
    ∃ e : ∀ i, Extn _ <| Fin (q p n) × L.Noise i, ∀ᶠ i in U B,
      ∀ j y, (e i).f (j, y) = L.red i (emb <| teich A j) + y.val := by
  let c (j : Fin <| q p n) := emb <| teich A j
  let P i (e : Extn _ <| Fin _ × L.Noise i) := ∀ j y, e.f (j, y) = L.red i (c j) + y.val
  use fun i => Classical.epsilon <| P i
  choose k z hzo hz using L.teich_add emb n
  filter_upwards [eventually_all.mpr fun j => L.eventually_mem_S <| L.teich_mem emb n j,
    eventually_all.mpr fun j => eventually_all.mpr fun l => L.eventually_mem_S <| hzo j l] with i hc
      he
  apply Classical.epsilon_spec (p := P i)
  apply L.extn_aux ⟨0, by simp [c]⟩
  intro j l
  use k j l, L.red i <| z j l
  rw [← L.red_add (hc _) <| hc _, hz ..,
    L.red_add (hc _) <| (L.S i).mul_mem (natCast_mem ..) <| he .., add_sub_cancel_left,
    L.red_mul (natCast_mem ..) <| he .., red_natCast]
  rfl
  exact fun j l h => L.not_red_sub_mem_p (hc j) (hc l) <| L.teich_sep emb n h
end
end OAI.NumberTheory.Beal.LocalModel
