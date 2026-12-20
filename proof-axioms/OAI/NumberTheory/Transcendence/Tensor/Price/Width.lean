module -- Revised for ShortFLT6, adapted from OpenAI.

public import OAI.NumberTheory.Transcendence.Tensor.Flat.Profile

/-!
# Sharing a label at half the perimeter of a triangle

Write a label as a pair of digits. Compare the first digit on edge AB,
the second on BC, and their sum on CA. A single use of these wires
allows spurious solutions. On a block of copies we ask the three words
to have equal histograms. This costs asymptotically nothing because
there are only polynomially many histograms and each test is local once
the histogram is specified.

The wires and the histograms now force the words to coincide. Indeed, the
sum of squares of the discrepancies of the second digits is a difference
of two pairs of totals, each pair equal by the histogram condition.
This gives a direct bound for tight profiles without taking a limit of
Laurent weightings of the tensor.
-/

@[expose] public section
noncomputable section

namespace OAI.NumberTheory.Transcendence.Tensor.Flat

open scoped Classical

namespace Triangle

variable {q n : ℕ}

abbrev Label (q : ℕ) := Fin q × Fin q

def packet (x : Label q) : Fin (2*q) := ⟨x.1 + x.2, by omega⟩

private lemma tally {x y : Fin n → Label q} (h : wordType x = wordType y)
    (f : Label q → ℤ) : ∑ i, f (x i) = ∑ i, f (y i) := by
  obtain ⟨e, he⟩ := perm_of_wordType_eq h
  exact Fintype.sum_equiv e _ _ (fun i => congrArg f (he i).symm)

private lemma forced {x y z : Fin n → Label q}
    (hy : wordType y = wordType x) (hz : wordType z = wordType x)
    (ab : ∀ i, (x i).1 = (y i).1) (bc : ∀ i, (y i).2 = (z i).2)
    (ca : ∀ i, packet (z i) = packet (x i)) :
    ∀ i, x i = y i ∧ x i = z i := by
  let sq (w : Label q) : ℤ := (w.1.val : ℤ)^2
  let cross (w : Label q) : ℤ := 2 * w.1.val * w.2.val
  have e (i) : ((x i).2.val - ((y i).2.val : ℤ))^2 =
      sq (z i) - sq (x i) + (cross (y i) - cross (x i)) := by
    have h := congrArg Fin.val (ca i)
    simp only [packet] at h
    have d : ((z i).1.val : ℤ) = (x i).1.val + ((x i).2.val : ℤ) - (y i).2.val := by
      rw [← bc i] at h
      omega
    unfold sq cross
    rw [← ab i, d]
    ring
  have total : ∑ i, ((x i).2.val - ((y i).2.val : ℤ))^2 = 0 := by
    simp_rw [e]
    rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_sub_distrib,
      tally hz sq, tally hy cross, sub_self, sub_self, zero_add]
  rw [Finset.sum_eq_zero_iff_of_nonneg (fun _ _ => sq_nonneg _)] at total
  intro i
  have d := total i (Finset.mem_univ _)
  rw [sq_eq_zero_iff, sub_eq_zero] at d
  have eq : (x i).2 = (y i).2 := Fin.ext (by exact_mod_cast d)
  have h := congrArg Fin.val (ca i)
  simp only [packet, ← bc i, ← eq] at h
  exact ⟨Prod.ext (ab i) eq, Prod.ext (Fin.ext (Nat.add_right_cancel h).symm) (eq.trans (bc i))⟩


variable {s : Finset Plane} (a b c : s) [NeZero q]

private def mask (x : s → Label q) : ℂ :=
  if (x a).1 = (x b).1 ∧ (x b).2 = (x c).2 ∧ packet (x c) = packet (x a) then 1 else 0

private lemma power_shared {I X : Type} (x : Fin n → I → X) :
    tpow (shared _ _ ℂ) n x = if ∀ i j k, x i j = x i k then 1 else 0 := by
  simp [shared, Fintype.prod_boole]

private lemma sharpen (cover : ∀ i, i = a ∨ i = b ∨ i = c) (v : Profile) :
    v.ρ (sh s (Label q)) (shared _ _ ℂ) ≤ v.ρ (sh s (Label q)) (mask a b c) := by
  let L := sh s (Label q)
  let t := L.finite_supp.toFinset
  refine Profile.le_of_slow (Label q) (v.nonneg ..) (v.overhead_nn t) ?_
  intro n
  let word (x : Fin n → ↥s → Label q) (j : s) (i : Fin n) := x i j
  let F (u : Label q → Fin (n+1)) (j : s) (x : Fin n → ↥s → Label q) :=
    if wordType (word x j) = u then (1 : ℂ) else 0
  let block (u : Label q → Fin (n+1)) x :=
    tpow (mask a b c) n x * (F u a x * F u b x * F u c x)
  have split : tpow (shared s (Label q) ℂ) n = ∑ u, block u := by
    funext x
    rw [Finset.sum_apply, Finset.sum_eq_single (wordType (word x a))]
    · rw [power_shared]
      simp only [tpow_apply, block, mask, F, Finset.prod_boole, Finset.mem_univ,
        forall_const, ite_mul, one_mul, zero_mul, ← ite_and, true_and]
      congr 1
      apply propext
      constructor
      · intro h
        have eq (j : s) : word x j = word x a := funext (fun i => h i j a)
        refine ⟨fun i => ?_, congrArg wordType (eq b), congrArg wordType (eq c)⟩
        simp [h i b a, h i c a]
      · rintro ⟨g, hy, hz⟩ i j k
        have d := forced hy hz (fun i => (g i).1) (fun i => (g i).2.1) (fun i => (g i).2.2) i
        have e (l) : x i a = x i l := by
          rcases cover l with rfl|rfl|rfl
          · rfl
          · exact d.1
          · exact d.2
        exact (e j).symm.trans (e k)
    · intro u _ hu
      simp [block, F, Ne.symm hu]
    · simp
  rw [← v.pow, ← v.pow, split]
  have hL : (L.pow n).supp ⊆ t := (L.supp_pow n).trans (by simp [t])
  obtain ⟨u, hu⟩ := v.sum hL block
  have localF (j : s) : (L.pow n).At j.val (F u j) := by
    intro x y h
    have e : word x j = word y j := funext fun i => h i j rfl
    simp [F, e]
  exact hu.trans (mul_le_mul_of_nonneg_right (v.mono (Layout.res_mul _
    (((localF a).pure.mul (localF b).pure).mul (localF c).pure))) (by positivity))

private lemma charge {v : Profile} (hv : v.Tight) (cover : ∀ i, i = a ∨ i = b ∨ i = c)
    (q : ℕ) [NeZero q] :
    v.overhead s * bits (Label q) ≤ dist a.val b.val * bits (Fin q) +
      (dist b.val c.val * bits (Fin q) + dist c.val a.val * bits (Fin (2*q))) := by
  have hf : (sh s (Label q)).Local ((Layout.wire a.val b.val (Fin q)).prod
      ((Layout.wire b.val c.val (Fin q)).prod (Layout.wire c.val a.val (Fin (2*q)))))
      (fun x => (((x a).1, (x b).1), ((x b).2, (x c).2), packet (x c), packet (x a))) :=
    fun _ _ _ h => by
      refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩
      all_goals intro e; dsimp only
      · exact congrArg Prod.fst (h a e)
      · exact congrArg Prod.fst (h b e)
      · exact congrArg Prod.snd (h b e)
      · exact congrArg Prod.snd (h c e)
      · exact congrArg packet (h c e)
      · exact congrArg packet (h a e)
  have h := (sharpen (q := q) a b c cover v).trans (v.pull
    (T := tmul (wire _ ℂ) (tmul (wire _ ℂ) (wire _ ℂ))) hf (fun x => by
      simp only [tmul_apply, mask, wire, ite_mul, one_mul, zero_mul, ite_and]
      congr! 3))
  rw [v.sh_eq_exp, v.mul, v.mul, v.wire_eq, v.wire_eq, v.wire_eq, hv, hv, hv,
    ← Real.rpow_add (by norm_num : (0:ℝ) < 2),
    ← Real.rpow_add (by norm_num : (0:ℝ) < 2),
    Real.rpow_le_rpow_left_iff (by norm_num : (1:ℝ)<2)] at h
  exact h

end Triangle

/-- Comparing two k-bit digits and their sum costs one extra bit
on the final edge. That bit disappears as k tends to infinity. -/
theorem Profile.Tight.triangle {v : Profile} (hv : v.Tight) (a b c : Plane) :
    v.overhead {a,b,c} ≤ perim3 a b c := by
  let s : Finset Plane := {a,b,c}
  let i : s := ⟨a, by simp [s]⟩
  let j : s := ⟨b, by simp [s]⟩
  let l : s := ⟨c, by simp [s]⟩
  have cover (u : s) : u = i ∨ u = j ∨ u = l := by
    simp only [Subtype.ext_iff, i, j, l]
    simpa only [s, Finset.mem_insert, Finset.mem_singleton] using u.property
  change v.overhead s ≤ _
  by_contra! h
  obtain ⟨k, hk⟩ := exists_nat_gt (dist c a / (v.overhead s - perim3 a b c))
  have bq : bits (Fin (2^k)) = k := by
    simp [bits, Real.logb_pow]
  have b2 : bits (Fin (2*2^k)) = 1 + k := by
    rw [bits_congr finProdFinEquiv.symm, bits_prod, bq]
    norm_num [bits]
  have g := Triangle.charge i j l hv cover (2^k)
  rw [Triangle.Label, bits_prod, bq, b2] at g
  have d := (div_lt_iff₀ (sub_pos.mpr h)).mp hk
  dsimp [i,j,l] at g
  unfold perim3 at d
  linarith only [g, d, dist_nonneg (x:=c) (y:=a)]

end OAI.NumberTheory.Transcendence.Tensor.Flat
