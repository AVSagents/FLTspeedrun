module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Beal.ProbeCalculus.ReadLogic
@[expose] public noncomputable section
namespace OAI.NumberTheory.Beal.ProbeCalculus
open OAI.NumberTheory.Beal.Cone Filter
variable {ι : Type}
variable {u : Ultrafilter ι} {L : Series u} {W : World L} {X Y Z : ι → Type}
variable {A : ∀ i, Env (X i)} {B : ∀ i, Env (Y i)}
variable {C : ∀ i, Env (Z i)} {I J K : Sector} {a b c : Plane}
variable {s t : ι → Plane} {D : ι → Type} [∀ i, Finite (D i)]
variable [∀ i, Nonempty (D i)] {H : ι → Type} [∀ i, Finite (H i)]
variable [∀ i, Nonempty (H i)] {Γ : Ctx L D} {Δ : Ctx L H}


abbrev grid (x : ∀ i, D i → X i) (y : ∀ i, H i → Y i) (i) (z : D i × H i) := (x i z.1, y i z.2)
theorem Ctx.Assigns.prod {x} {y}
    (hx : Γ.Assigns A x) (hy : Δ.Assigns B y) :
    (Γ.prod Δ).Assigns (fun i => (A i).prod <| B i) <| grid x y := by
  refine ⟨?_, (hx.2.ext <| Γ.prod_ext_left Δ).pair <| hy.2.ext <| Γ.prod_ext_right Δ⟩
  filter_upwards [hx.1, hy.1] with i hx hy
  exact fun _ _ _ h => ⟨hx h.1, hy h.2⟩

variable [∀ i, Finite (X i)]
variable [∀ i, Nonempty (X i)] {R S T R' S' : Read L A}
variable {d e : Asymptotic u} {x : ∀ i, D i → X i} [∀ i, Finite (Y i)]
variable [∀ i, Nonempty (Y i)] {y : ∀ i, H i → Y i}


namespace Read
abbrev left (B : ∀ i, Env (Y i)) (R : Read L A) : Read L (fun i => (A i).prod (B i)) :=
  R.comap fun _ => Prod.fst
abbrev right (A : ∀ i, Env (X i)) (S : Read L B) : Read L (fun i => (A i).prod (B i)) :=
  S.comap fun _ => Prod.snd
end Read

theorem Ctx.base_prod (L : Series u) (A : ∀ i, Env (X i)) (B : ∀ i, Env (Y i)) :
    base L (fun i => (A i).prod (B i)) = (base L A).prod (base L B) := by
  refine Ctx.ext rfl ?_
  funext i
  simp only [prod_b, base_b, Body.comap_tap, Function.id_comp, ← Body.tap_pair]
  rfl

namespace Ctx
open Read
section
variable (hx : Γ.Assigns A x) (hy : Δ.Assigns B y) (S : Read L A)
include hx hy
theorem eval_left :
    (Γ.prod Δ).eval (S.left B) (grid x y) = Γ.eval S x := by
  rw [left, eval_comap (hx.prod hy)]
  exact inc_prod_left _ _ _ (fun i z => S.rep.f i (x i z))

/-- Telescope with a reading only on the right: can evaluate it in
isolation on the right, then the main reading on the product context
with this ticket requested on the right. -/
theorem eval_sup_right T (R : Read L fun i => (A i).prod <| B i) :
    (Γ.prod Δ).eval (T.right A ⊔ R) (grid x y) =
      Δ.eval T y + (Γ.prod <| Δ.request T.rep y).eval R (grid x fun i z => y i z.1) := by
  rw [(by
    rw [← comap_mk <| Eventually.of_forall fun _ => Env.local_snd, mk_rep] : T.right A = Read.mk
      ..), eval_mk_sup <| hx.prod hy]
  let r i z := T.rep.f i <| y i z
  exact congrArg₂ _ (inc_prod_right _ _ _ r)
    <| (Γ.prod_att_right Δ _ r).eval R <| grid x fun i z => y i z.1
end
end Ctx

namespace Read
open Ctx
theorem cost_on_prod (R : Read L (fun i => (A i).prod (B i))) :
    R.cost = ((base L A).prod (base _ B)).eval R (grid (fun _ => id) (fun _ => id)) := by
  grind [cost, base_prod]

theorem cost_prod (R : Read ..) (S : Read L B) :
    (R.left B ⊔ S.right A).cost = R.cost + S.cost := by
  rcases assigns_base L A, assigns_base L B with ⟨hx, hy⟩
  rw [cost_on_prod, sup_comm, eval_sup_right hx hy,
    eval_left hx <| hy.ext <| base .. |>.request_ext .., add_comm]
  rfl

theorem cost_left (B : ∀ i, Env (Y i)) (R : Read L A) : (R.left B).cost = R.cost := by
  rw [cost_on_prod, eval_left (assigns_base ..) (assigns_base ..)]; rfl

theorem cost_right (A : ∀ i, Env (X i)) (S : Read L B) : (S.right A).cost = S.cost := by
  have h := cost_prod (⊥ : Read L A) S
  rwa [left, comap_bot (Eventually.of_forall fun _ => Env.local_fst),
    bot_sup_eq, cost_bot, zero_add] at h
end Read

section Pi
variable {κ : Type} [Fintype κ] {X : κ → ι → Type} [∀ j i, Finite (X j i)]
variable [∀ j i, Nonempty (X j i)] {A : ∀ j i, Env (X j i)}


abbrev ProbeRequest.pi (p : ∀ j, ProbeRequest L (X j)) : ProbeRequest L (∀ j, X j ·) :=
  ⟨_, Raw.pi (fun j => (p j).P), fun i x j => (p j).f i (x j)⟩
theorem Ctx.base_pi (L : Series u) (A : ∀ j i, Env <| X j i) :
    base L (fun i => Env.pi fun j => A ..) =
      pi (base L <| A ·) := by
  refine Ctx.ext rfl ?_
  funext
  simp [tap_pi]

open World
theorem Read.sup_pi (R : ∀ j, Read L (A j)) :
    (Finset.univ.sup (fun j => (R j).comap (fun _ x => x j)) :
      Read L (fun i => Env.pi (fun j => A j i))) =
      Read.mk _ (ProbeRequest.pi (fun j => (R j).rep)) := by
  refine ext fun W x hx => ?_
  simp only [sees_finset_sup, Finset.mem_univ, forall_true_left,
    sees_mk, hx, true_and, ProbeRequest.pi, supplies_pi]
  refine forall_congr' fun j => ?_
  rw [sees_comap, and_iff_right hx]
  conv_lhs => rw [← Read.mk_rep (R j)]
  rw [sees_mk, and_iff_right (assigns_pi.mp hx j)]
  exact Eventually.of_forall fun _ _ _ _ h => h j

theorem Read.cost_pi (R : ∀ j, Read L <| A j) :
    (Finset.univ.sup fun j => (R j).comap fun _ x => x j :
      Read L fun i => Env.pi fun j => A ..).cost =
        ∑ j, (R j).cost := by
  rw [sup_pi, cost, Ctx.eval_mk <| Ctx.assigns_base .., Ctx.base_pi]
  exact Ctx.inc_pi ..
end Pi

/-! ### Decoupling and fresh variables -/

namespace Ctx
variable {R : Read L (fun i => (A i).prod (B i))}
variable {S : Read L A} {T : Read L B}
section
variable (hx : Γ.Assigns A x) (hy : Δ.Assigns B y)
include hx hy
theorem eval_unlock
    (U : Read L B) (hs : S.left B ≤ R ⊔ U.right A) : Γ.eval S x ≤ (Γ.prod Δ).eval R (grid x y) := by
  -- Go high enough on the right that the advice is supplied.
  obtain ⟨t,ht,h⟩ := ((eventually_ge_atTop 0).and
    (Δ.supplies_shift_up U.rep.P (fun i z => U.rep.f ..))).exists
  let Δ' := Δ.shift (fun i => up (t i))
  have hy' : Δ'.Assigns .. :=
    ⟨hy.1, at_shift.mpr (hy.2.cool (Eventually.of_forall fun i _ => by simpa using ht i))⟩
  -- Supplied advice contributes zero, even after requesting R.
  have k := (Γ.prod Δ').request_ext R.rep (grid x y)
  rw [← eval_left hx hy' S]
  refine (eval_mono (hx.prod hy') hs).trans ?_
  rw [Read.right, eval_sup (hx.prod hy'), eval_comap ((hx.prod hy').ext k)]
  exact (add_eq_left.mpr (((h.ext (Γ.prod_ext_right Δ')).ext k).inc)).trans_le
      (inc_prod_shift_le _ _ _ _ ht)

theorem eval_decouple (ht : T.right A ≤ R) (U : Read L B) (hs : S.left B ≤ R ⊔ U.right A) :
    Γ.eval S x + Δ.eval T y ≤ (Γ.prod Δ).eval R (grid x y) := by
  -- Request T on the right before evaluating R, and unlock.
  rw [← sup_eq_right.mpr ht, eval_sup_right hx hy, add_comm]
  exact add_le_add le_rfl (eval_unlock hx (hy.ext (Δ.request_ext T.rep y)) U hs)

theorem eval_decouple' (hs : S.left B ≤ R) (U : Read ..) (ht : T.right A ≤ R ⊔ U.left B) :
    Γ.eval S x + Δ.eval T y ≤ (Γ.prod Δ).eval R (grid x y) := by
  let f i := Prod.swap (α := Y i) (β := X i)
  have hf : ∀ᶠ i in u, ((B i).prod _).Local ((A i).prod _) <| f i :=
    Eventually.of_forall fun _ _ _ _ h => ⟨h.2,h.1⟩
  rw [add_comm, ← (by
    rw [eval_comap <| hy.prod hx]
    exact (Γ.iso_swap Δ).eval R <| grid x y : (Δ.prod Γ).eval (R.comap f) _ =
      (Γ.prod Δ).eval ..)]
  refine eval_decouple hy hx ?_ U ?_
  have h := Read.comap_mono hf hs
  rwa [Read.comap_comap (Eventually.of_forall fun _ => Env.local_fst) hf] at h
  have h := Read.comap_mono hf ht
  rwa [Read.comap_sup hf, Read.comap_comap (Eventually.of_forall fun _ => Env.local_fst) hf,
    Read.comap_comap (Eventually.of_forall fun _ => Env.local_snd) hf] at h
end
end Ctx

namespace Read
open Ctx
theorem cost_decouple {S T : Read ..} {R}
    (ht : T.right A ≤ R) (D : Read L B) : S.left B ≤ R ⊔ D.right A → S.cost + T.cost ≤ R.cost :=
        fun hs => cost_on_prod R ▸ eval_decouple (assigns_base ..) (assigns_base ..) ht D hs

theorem cost_decouple' {S T : Read ..} {R}
    (hs : S.left B ≤ R) (D : Read L A) : T.right A ≤ R ⊔ D.left B → S.cost + T.cost ≤ R.cost :=
        fun ht => cost_on_prod R ▸ eval_decouple' (assigns_base ..) (assigns_base ..) hs D ht

theorem ub_fresh {D T : Read ..} {E} : E.UB ⊥ e → T.right A ≤ E ⊔ D.left B → (R.left B).UB
    (S.left B ⊔ E) d → R.UB S (d + (e - T.cost)) := fun he ht h X _ _ Γ x hx => by
      rw [← add_sub_assoc, ← add_sub_assoc, le_sub_iff_add_le]
      have hy := assigns_base L B
      have k := by
        have k := h.sup_right E
        simp at k
        simpa using k.trans (he.sup_left _) <| hx.prod hy
      rw [eval_left hx hy] at k
      exact le_trans (eval_decouple' hx hy le_sup_left D <| ht.trans
          <| sup_le_sup le_sup_right le_rfl)
        k

theorem bound_fresh {D T : Read ..} {E} : E.Bound ⊥ e → T.right A ≤ E ⊔ D.left B →
    (R.left B).Bound (S.left B ⊔ E) d → R.Bound S (d + (e - T.cost)) := fun he ht h U => by
      rw [← add_sub_assoc, ← add_sub_assoc, le_sub_iff_add_le]
      have k := by
        have k := h.sup_right E
        simp at k
        simpa only [sup_bot_eq] using k.trans (he.sup_left _) <| U.left B
      have left_sup (R U : Read L A) : (R ⊔ U).left B = R.left B ⊔ U.left B :=
        comap_sup (Eventually.of_forall fun _ => Env.local_fst) ..
      rw [sup_right_comm, ← left_sup, ← left_sup, cost_left] at k
      exact le_trans (cost_decouple' le_sup_left D <| ht.trans <| sup_le_sup le_sup_right le_rfl) k
end Read
end OAI.NumberTheory.Beal.ProbeCalculus
