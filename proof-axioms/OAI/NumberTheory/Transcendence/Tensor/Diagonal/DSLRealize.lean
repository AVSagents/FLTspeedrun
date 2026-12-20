module -- Pairwise grid construction for ShortFLT4, adapted from OpenAI.

public import OAI.NumberTheory.Transcendence.Tensor.Diagonal.DSLLift

/-!
A grid can use the very same helper columns as the short-address challenge.
Both directions carry copies of one transcript. The diagonal cells equate
the two copies, and each other cell tests a two-column projection.
-/

@[expose] public section
noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal

open scoped Classical

structure RealizationLoom {α : Type} {b : ℕ} (lab : α → Fin b → Bool)
    (wt : α → ℤ) (n m : ℕ) where
  le : b ≤ m+1
  Word : Type
  [finite : Finite Word]
  ok : Fin (n+1) → Fin (m+1) → Word → Word → Prop
  bit : Word → Bool
  score : Word → ℤ
  small : ∀ v, (score v).natAbs ≤ 1
  row : α → Fin (n+1) → Word
  col : α → Fin (m+1) → Word
  inj : Function.Injective row
  valid : ∀ a i j, ok i j (row a i) (col a j)
  onto : ∀ u v, (∀ i j, ok i j (u i) (v j)) → ∃ a, row a = u ∧ col a = v
  score_col : ∀ a j, score (col a j) = wt a
  bit_col : ∀ a j, bit (col a (Fin.castLE le j)) = lab a j

attribute [instance] RealizationLoom.finite

private abbrev Cell (w : ℕ) := (Fin (max 4 w) → Bool) × Bool × Bool × Signed 0

private theorem card_cell (w : ℕ) : Nat.card (Cell w) ≤ 2^(max 4 w + 4) := by
  have h : Nat.card (Signed 0) ≤ 4 := by
    refine (Nat.card_le_card_of_injective _ (Codec.signed 0).inj).trans ?_
    change Nat.card (Fin 2 → Bool) ≤ 4
    simp [Nat.card_eq_fintype_card]
  rw [Cell, Nat.card_prod, Nat.card_prod, Nat.card_prod, Nat.card_fun, Nat.card_fin,
    show Nat.card Bool = 2 from by simp, pow_add]
  exact Nat.mul_le_mul_left _ (by omega)

open Codec in
theorem Codec.Fast.loom {α : Type} {c : Codec α} {w k b m : ℕ} (h : c.Fast w k)
    {lab : α → Fin b → Bool} (hl : (word (Fin b)).Easy w c.src k lab)
    {wt : α → ℤ} (hw : Digits w c.src k wt) (hs : ∀ a, (wt a).natAbs ≤ 1)
    (hb : b ≤ m+1) (hm : k + (2+b)*k ≤ m+1) :
    ∃ L : RealizationLoom lab wt m m, Nat.card L.Word ≤ 2^(max 4 w + 4) := by
  let J := Fin (m+1)
  let e := c.intoFin (show c.len ≤ m+1 by have := h.len_le; omega)
  let f := Fin.castLEEmb hb
  let z (a : α) : Signed 0 := ⟨wt a, hs a⟩
  let out (a : α) : Fin 2 ⊕ Fin b → Bool :=
    Sum.elim ((signed 0).val (z a)) (lab a)
  have bits (i) : Bit w c.src k (out · i) := by
    cases i with
    | inl i => exact hw i.val
    | inr i => exact hl i
  obtain ⟨D,hD,sub⟩ := (Makes.range bits).extend (coords_pull_val c).symm.subset
  have hcost : k + Nat.card (Fin 2 ⊕ Fin b)*k ≤ m+1 := by simpa [Nat.card_sum] using hm
  obtain ⟨H,force⟩ := JointPairs.helpers le_rfl ((h.test.bit.union hD).mono hcost) J
  let r (a : α) (i : J) : Cell w :=
    (H (c.val a) i, c.patch e a i, (word _).patch f (lab a) i, z a)
  have input (a) (i) : (r a (e i)).2.1 = c.val a i := patch_apply ..
  refine ⟨{
    le := hb
    Word := Cell w
    ok := fun i j u v => ∃ a, r a i = u ∧ r a j = v
    bit := fun v => v.2.2.1
    score := fun v => v.2.2.2.val
    small := fun v => v.2.2.2.property
    row := r
    col := r
    inj := fun a b he => c.inj (funext fun i => by rw [← input, he, input])
    valid := fun a _ _ => ⟨a,rfl,rfl⟩
    onto := ?_
    score_col := fun _ _ => rfl
    bit_col := fun _ _ => patch_apply ..
  },card_cell _⟩
  intro u v huv
  have eq : u = v := funext fun i => by
    obtain ⟨a,h₁,h₂⟩ := huv i i
    exact h₁.symm.trans h₂
  subst v
  let E (i : J) := {x | ∃ a, c.val a = x ∧ r a i = u i}
  have inter (i j) : (E i ∩ E j).Nonempty := by
    obtain ⟨a,h₁,h₂⟩ := huv i j
    exact ⟨_, ⟨a,rfl,h₁⟩, ⟨a,rfl,h₂⟩⟩
  let x := fun i => (u (e i)).2.1
  obtain ⟨trace, determined⟩ := force E inter x (by
    rintro _ (⟨i,rfl⟩|⟨b,rfl⟩)
    · refine ⟨e i, ?_⟩
      rintro _ ⟨a,rfl,ha⟩
      exact (input a i).symm.trans (congrArg (fun t => t.2.1) ha)
    · exact ⟨0, fun _ _ => rfl⟩) (fun i => (u i).1) (by
    intro i
    refine ⟨i, ?_⟩
    rintro _ ⟨a,rfl,ha⟩
    exact congrArg Prod.fst ha)
  have valid : x ∈ Set.range c.val := by
    obtain ⟨i,hi⟩ := determined _ (.inl rfl)
    obtain ⟨_,ht,⟨a,rfl,_⟩⟩ := inter i i
    exact (decide_eq_decide.mp (hi _ ht)).mp ⟨a,rfl⟩
  obtain ⟨a,ha⟩ := valid
  have agrees (j : J) (i) : ∃ t, r t j = u j ∧ out t i = out a i := by
    obtain ⟨d,hd,he⟩ := sub (Set.mem_range_self i)
    obtain ⟨l,hl⟩ := determined _ (.inr hd)
    obtain ⟨_,ht,⟨t,rfl,ht'⟩⟩ := inter l j
    exact ⟨t, ht', (congrFun he t).symm.trans
      ((hl _ ht).trans ((congrArg d ha.symm).trans (congrFun he a)))⟩
  suffices r a = u from ⟨a,this,this⟩
  funext j
  refine Prod.ext (by change H (c.val a) j = _; rw [ha]; exact congrFun trace j)
    (Prod.ext ?_ (Prod.ext ?_ ?_))
  · by_cases hj : j ∈ Set.range e
    · obtain ⟨i,rfl⟩ := hj
      rw [input,ha]
    · obtain ⟨t,ht,_⟩ := huv j j
      rw [← ht]
      exact (patch_outside e a hj).trans (patch_outside e t hj).symm
  · by_cases hj : j ∈ Set.range f
    · obtain ⟨i,rfl⟩ := hj
      obtain ⟨t,ht,hout⟩ := agrees (f i) (.inr i)
      rw [← ht]
      exact (patch_apply (c := word _) f (lab a) i).trans
          (hout.symm.trans (patch_apply (c := word _) f (lab t) i).symm)
    · obtain ⟨t,ht,_⟩ := huv j j
      rw [← ht]
      exact (patch_outside (c := word _) f (lab a) hj).trans
          (patch_outside (c := word _) f (lab t) hj).symm
  · apply (signed 0).inj
    funext i
    obtain ⟨t,ht,hout⟩ := agrees j (.inl i)
    rw [← ht]
    exact hout.symm

end OAI.NumberTheory.Transcendence.Tensor.Diagonal
