module -- Revised for ShortFLT4, adapted from OpenAI.
public import OAI.NumberTheory.Transcendence.Tensor.Diagonal.DSLArithmetic
public import OAI.NumberTheory.Transcendence.Tensor.Diagonal.MesoSpec

/-! # Bit costs of reading and testing separator labels

Carry the length bound along with each encoded value. This lets the ordinary
DSL infer the total cost of a test directly from its constituents.
-/

@[expose] public section
noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal.Graded

structure Source (σ : Type) where
  scale : Scale
  inputs : Signals σ

variable {σ α β I : Type}

abbrev Query (S : Source σ) := Test S.scale.mesoWidth S.inputs

structure Access (S : Source σ) (n : ℕ) (c : Codec α) (x : σ → α) : Prop where
  len : c.len ≤ n
  easy : c.Easy S.scale.mesoWidth S.inputs n x

structure Amount (S : Source σ) (n : ℕ) (x : σ → ℕ) : Prop where
  bound : ∀ s, x s ≤ 2 ^ n
  digits : NDigits S.scale.mesoWidth S.inputs n x

variable {S : Source σ} {n m l : ℕ} {P : σ → Prop}
variable {c : Codec α} {d : Codec β}

namespace Access
variable {x y : σ → α}

theorem mono (h : Access S n c x) (le : n ≤ m) : Access S m c x :=
  ⟨h.len.trans le, h.easy.mono le⟩

theorem prod {z : σ → β} (h : Access S n c x) (g : Access S m d z) :
    Access S (n+m) (c.prod d) (fun s => (x s, z s)) :=
  ⟨by rw [Codec.len_prod]; exact Nat.add_le_add h.len g.len,
    (h.easy.mono (by omega)).prod (g.easy.mono (by omega))⟩

theorem fst {z : σ → α × β} (h : Access S n (c.prod d) z) :
    Access S n c (fun s => (z s).1) :=
  ⟨(by rw [Codec.len_prod]; omega : _ ≤ (c.prod d).len).trans h.len, h.easy.fst⟩

theorem snd {z : σ → α × β} (h : Access S n (c.prod d) z) :
    Access S n d (fun s => (z s).2) :=
  ⟨(by rw [Codec.len_prod]; omega : _ ≤ (c.prod d).len).trans h.len, h.easy.snd⟩

theorem get [Finite I] {z : σ → I → α}
    (h : Access S n (Codec.pi fun _ : I => c) z) (i : I) :
    Access S n c (fun s => z s i) := by
  refine ⟨le_trans ?_ h.len, h.easy.apply i⟩
  exact Nat.card_le_card_of_injective (fun j => ⟨i, j⟩) (fun _ _ he => congrArg (fun z => z.2) he)

theorem eq (h : Access S n c x) (g : Access S m c y) :
    Query S (n*(n+m+2)) (fun s => x s = y s) :=
  (h.easy.eq g.easy).mono (Nat.mul_le_mul_right _ h.len)

theorem eq_const (h : Access S n c x) (a : α) :
    Query S (n*(n+2)) (fun s => x s = a) :=
  (h.easy.eq_const a).mono (Nat.mul_le_mul_right _ h.len)

theorem ite [DecidablePred P] (h : Query S n P) (g : Access S m c x) (f : Access S l c y) :
    Access S (n+m+l+1) c (fun s => if P s then x s else y s) :=
  ⟨g.len.trans (by omega), Codec.Easy.ite h g.easy f.easy⟩

theorem val {k} {x : σ → Fin k} (h : Access S n (Codec.fin k) x) :
    Amount S n (fun s => (x s).val) := by
  have len := h.len
  rw [Codec.len_fin, Nat.clog_le_iff_le_pow (by decide)] at len
  exact ⟨fun s => (x s).isLt.le.trans len, h.easy.fin_val⟩

end Access

namespace Amount
variable {x y : σ → ℕ}

theorem tiny (k : ℕ) (hk : k ≤ 2 := by decide) : Amount S 1 (fun _ => k) :=
  ⟨fun _ => by simpa, .const _⟩

theorem mono (h : Amount S n x) (le : n ≤ m) : Amount S m x :=
  ⟨fun s => (h.bound s).trans (Nat.pow_le_pow_right (by decide) le), h.digits.mono le⟩

theorem ite [DecidablePred P] (h : Query S n P) (g : Amount S m x) (f : Amount S l y) :
    Amount S (n+m+l+1) (fun s => if P s then x s else y s) := by
  refine ⟨fun s => ?_, ?_⟩
  · split
    · exact (g.mono (by omega)).bound s
    · exact (f.mono (by omega)).bound s
  · unfold NDigits
    exact (Digits.ite h g.digits.cast f.digits.cast).congr
      (fun s => by cases Decidable.em (P s) <;> simp [*])

theorem scale (h : Amount S n x) {k : ℕ} (hk : k ≤ 2 ^ m) :
    Amount S ((m+n+2)*(0+n+3*(m+n+2))) (fun s => k * x s) := by
  have bd (s) : k * x s ≤ 2 ^ (m+n) := by
    rw [pow_add]
    exact Nat.mul_le_mul hk (h.bound s)
  exact ⟨fun s => (bd s).trans (Nat.pow_le_pow_right (by decide)
    (le_trans (by omega : m+n ≤ m+n+2) (Nat.le_mul_of_pos_right _ (by omega)))),
    (NDigits.const (k := 0) k).mul h.digits _ bd⟩

theorem add (h : Amount S n x) (g : Amount S m y) :
    Amount S ((n+m+1+2)*(n+m+2)) (fun s => x s + y s) := by
  have bd (s) : x s + y s ≤ 2 ^ (n+m+1) := by
    rw [pow_succ, mul_two]
    exact Nat.add_le_add ((h.mono (by omega)).bound s) ((g.mono (by omega)).bound s)
  exact ⟨fun s => (bd s).trans (Nat.pow_le_pow_right (by decide)
    (le_trans (by omega : n+m+1 ≤ n+m+1+2) (Nat.le_mul_of_pos_right _ (by omega)))),
    h.digits.add g.digits _ bd⟩

theorem lt (h : Amount S n x) (g : Amount S m y) :
    Query S ((n+m+3)*(n+m+3)) (fun s => x s < y s) :=
  h.digits.lt g.digits (n+m) (h.mono (by omega)).bound (g.mono (by omega)).bound

theorem le (h : Amount S n x) (g : Amount S m y) :
    Query S ((n+m+3)*(n+m+3)+1) (fun s => x s ≤ y s) :=
  h.digits.le g.digits (n+m) (h.mono (by omega)).bound (g.mono (by omega)).bound

theorem eq (h : Amount S n x) (g : Amount S m y) :
    Query S ((n+m+2)*(n+m+2)) (fun s => x s = y s) :=
  h.digits.eq g.digits (n+m) (h.mono (by omega)).bound (g.mono (by omega)).bound

end Amount
end OAI.NumberTheory.Transcendence.Tensor.Diagonal.Graded
