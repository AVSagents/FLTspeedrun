import OAI.Stage

/-!
# Shorter proofs

Some statements of the library need much and are used little. Here they get proofs from less. The
draft step puts these in place of the old ones.
-/

namespace ShortFLT.Shorter

section
open Lean Elab Term Meta

/-- A constant of the stage, by its name with numbers. -/
def constant (s : String) : MetaM Expr :=
  mkConstWithFreshMVarLevels <| (s.splitOn ".").foldl (init := .anonymous) fun n p =>
    match p.toNat? with
    | some k => n.num k
    | none => n.str p

/-- A constant of the stage. -/
elab:max "k%" s:str : term => constant s.getString

/-- A constant of the stage with all its arguments. -/
elab:max "k%" s:str "(" as:term,* ")" : term => do
  let mut f ← constant s.getString
  let mut t ← inferType f
  for a in as.getElems do
    t ← whnfCore t
    let .forallE _ d b _ := t | throwError "too many arguments"
    let x ← elabTermEnsuringType a d
    f := .app f x
    t := b.instantiate1 x
  return f
end

abbrev F := k%"w.Finite.@.1"

/-- Numbers for the elements of a type, all below a bound. -/
def Coded (α : Type) : Prop := ∃ (c : α → Nat) (n : Nat), (∀ x y, c x = c y → x = y) ∧ ∀ x, c x < n

theorem coded_of {α : Type} (h : F α) : Coded α :=
  k%"w.Finite.@.1.rec"(α, fun _ => Coded α, @fun n e =>
    ⟨fun x => (e.1 x).val, n, fun x y h =>
      (e.3 x).symm.trans ((congrArg e.2 (Fin.ext h)).trans (e.3 y)), fun x => (e.1 x).isLt⟩, h)

/-- Digits: the larger one of two numbers with other digits before `a` is larger. -/
theorem not_lt {a x x' y y' : Nat} (hx : x < a) (e : x + a * y = x' + a * y') (h : y < y') :
    False :=
  Nat.lt_irrefl _ (Nat.lt_of_lt_of_le (e ▸ Nat.add_lt_add_right hx (a * y))
    (Nat.le_trans (Nat.add_comm a _ ▸ Nat.mul_le_mul_left a h) (Nat.le_add_left _ x')))

theorem coded_pi (n : Nat) : ∀ (β : Fin n → Type), (∀ i, Coded (β i)) → Coded (∀ i, β i) := by
  induction n with
  | zero =>
    exact fun _ _ => ⟨fun _ => 0, 1, fun _ _ _ => funext fun i => i.elim0, fun _ => Nat.one_pos⟩
  | succ n ih =>
    intro β h
    refine (h 0).elim fun c => Exists.rec fun a hc =>
      (ih (fun i => β i.succ) fun i => h i.succ).elim fun d => Exists.rec fun b hd =>
        ⟨fun f => c (f 0) + a * d fun i => f i.succ, a * b, fun f g e => ?_, fun f => ?_⟩
    · have h1 : d (fun i => f i.succ) = d (fun i => g i.succ) :=
        Nat.le_antisymm (Nat.ge_of_not_lt (not_lt (hc.2 _) e.symm))
          (Nat.ge_of_not_lt (not_lt (hc.2 _) e))
      have h0 : c (f 0) = c (g 0) :=
        Nat.add_right_cancel (e.trans (congrArg (fun x => _ + a * x) h1.symm))
      exact funext fun i => Fin.cases (hc.1 _ _ h0) (fun i => congrFun (hd.1 _ _ h1) i) i
    · exact Nat.lt_of_lt_of_le (Nat.add_lt_add_right (hc.2 _) _)
        (Nat.add_comm a _ ▸ Nat.mul_le_mul_left a (hd.2 _))

theorem of_coded {α : Type} (h : Coded α) : F α := by
  refine h.elim fun c => Exists.rec fun n hc => ?_
  have hb := hc.2
  have hc := hc.1
  have h := k%"w.Subtype.finite.@.1"(Fin n, k%"w.Finite.@.1.intro"(Fin n, n,
    k%"w.Equiv.@.1.1.mk"(Fin n, Fin n, fun x => x, fun x => x, fun _ => rfl, fun _ => rfl)),
    fun k => ∃ x, c x = k.val)
  refine k%"w.Finite.@.1.rec"(_, fun _ => F α, @fun k e => ?_, h)
  let g (j : Fin k) :=
    k%"w.Classical.indefiniteDescription.@.1"(α, fun x => c x = (e.2 j).1.val, (e.2 j).2)
  refine k%"w.Finite.@.1.intro"(α, k, k%"w.Equiv.@.1.1.mk"(α, Fin k,
    fun x => e.1 k%"w.Subtype.@.1.mk"(_, _, ⟨c x, hb x⟩, ⟨x, rfl⟩), fun j => (g j).1,
    fun x => ?_, fun j => ?_))
  · exact hc _ _ ((g _).2.trans (congrArg (fun s => s.1.val) (e.3 _)))
  · refine (congrArg e.1 ?_).trans (e.4 j)
    have : ∀ (a b : Fin n) (p : ∃ x, c x = a.val) (q : ∃ x, c x = b.val), a = b →
        k%"w.Subtype.@.1.mk"(Fin n, fun k => ∃ x, c x = k.val, a, p) =
          k%"w.Subtype.@.1.mk"(Fin n, fun k => ∃ x, c x = k.val, b, q) := by
      intro a b p q h; subst h; rfl
    exact this _ _ _ _ (Fin.ext (g j).2)

/-- `Pi.finite` -/
theorem pi_finite (α : Type) (β : α → Type) (h : F α) (k : ∀ a, F (β a)) : F (∀ a, β a) :=
  of_coded k%"w.Finite.@.1.rec"(α, fun _ => Coded (∀ a, β a), @fun n e =>
    (coded_pi n (fun i => β (e.2 i)) fun i => coded_of (k _)).elim fun c => Exists.rec fun m hc =>
      ⟨fun f => c fun i => f (e.2 i), m, fun f g h => funext fun a => by
        have := congrFun (hc.1 _ _ h) (e.1 a)
        change f (e.2 (e.1 a)) = g (e.2 (e.1 a)) at this
        rw [e.3 a] at this
        exact this, fun _ => hc.2 _⟩, h)

end ShortFLT.Shorter
