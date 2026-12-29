module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Beal.ProbeCalculus.ProbeBasic
@[expose] public noncomputable section
namespace OAI.NumberTheory.Beal.ProbeCalculus
open OAI.NumberTheory.Beal.Cone Filter
open scoped Classical
variable {ι : Type} {u : Ultrafilter ι} {L : Series u} {W : World L}
variable {X Y Z C : ι → Type} [∀ i, Finite (C i)] [∀ i, Nonempty (C i)]
variable {I J K : Sector} {a b c : Plane} {s t : ι → Plane}
variable {x x' : W.Val X} {y : W.Val Y} [∀ i, Finite (X i)]
variable [∀ i, AddCommGroup (X i)] [∀ i, Finite (Y i)] [∀ i, AddCommGroup (Y i)]


namespace Raw
/-- The context on a free sector-I port and seed, carrying the probe itself. -/
@[simps]
def port (P : Raw L X) (I : Sector) : Ctx L (fun i => X i × P.Y i) := ⟨fun i => (Env.atom I
    (X i)).prod (P.B i), P.b, P.sep⟩

def len (P : Raw L X) (I : Sector) : Asymptotic u := (P.port I).price - P.seed.price
theorem typed_port (P : Raw L X) (I : Sector) : (P.port I).Typed I (fun _ => Prod.fst) :=
  .of_forall fun _ => Env.local_atom.mp Env.local_fst
theorem supplies_port (P : Raw L X) I : (P.port I).Supplies P fun _ => Prod.fst :=
  Ctx.Occurs.supplies ⟨_, .of_forall fun _ => Env.local_snd,
    Ctx.free_valid P.valid
      <| .of_forall fun _ => by
  use 0
  simp; exact (Body.comap_id _).symm⟩
end Raw

namespace Ctx
/-- Exchange seeds and change variable in the port. -/
def portSwap {A G U V : Type} [AddCommGroup G] (x : A → G) :
    (A × (G × V)) × U ≃ (A × (G × U)) × V where
  toFun z := ((z.1.1, x z.1.1 + z.1.2.1, z.2), z.1.2.2)
  invFun z := ((z.1.1, -x z.1.1 + z.1.2.1, z.2), z.1.2.2)
  left_inv _ := by simp
  right_inv _ := by simp

theorem port_swap (P Q : Raw L X) {Γ : Ctx L C} {x} (hx : Γ.Typed I x) :
    ((Γ.prod (P.port I)).att Q (fun i z => -x i z.1 + z.2.1)).Iso
      ((Γ.prod (Q.port I)).att P (fun i z => x i z.1 + z.2.1))
      (fun i => portSwap (x i)) where
  env := by
    refine hx.mono fun i hi => Env.isIso_iff.mpr ⟨?_,?_⟩
    · rintro J _ _ ⟨⟨hc,hy,hv⟩,hu⟩
      exact ⟨⟨hc,(additiveEnv_atom I).add (Env.local_atom.mpr hi hc) hy,hu⟩,hv⟩
    · rintro J _ _ ⟨⟨hc,hy,hu⟩,hv⟩
      have ha := additiveEnv_atom (X := X i) I
      exact ⟨⟨hc,ha.add (ha.neg (Env.local_atom.mpr hi hc)) hy,hv⟩,hu⟩
  body := .of_forall fun i => by
    simpa only [prod_b, att_b, Raw.port_b, Body.comap_add, Body.comap_comap,
      Function.comp_def, portSwap, Equiv.coe_fn_mk, neg_add_cancel_left] using add_right_comm ..

variable {Γ : Ctx L C} {x : ∀ i, C i → X i}
theorem port_mixed P {Q} (hx : Γ.Typed I x) (hq : Γ.Supplies Q x) :
    (Γ.prod <| Q.port I).inc P (fun i z => x i z.1 + z.2.1) + Q.len I =
      (P.port I).inc Q (fun _ => Prod.fst) + P.len I := by
  have h : (Γ.prod <| P.port I).inc Q (fun i z => -x .. + z.2.1) =
      (P.port I).inc .. :=
    ((hq.neg.ext <| Γ.prod_ext_left <| P.port I).inc_add _).trans
      <| inc_prod_right ..
  rw [← h, inc, inc, (port_swap P Q hx).price, price_prod, price_prod]
  grind [Raw.len]

theorem port_reciprocity (P Q : Raw L X) I :
    (Q.port I).inc P (fun _ => Prod.fst) + Q.len I =
      (P.port I).inc Q (fun _ => Prod.fst) + P.len I := by
  rw [← port_mixed P (.of_forall fun _ _ _ _ => rfl : P.seed.Typed I fun i _ => (0 : X i)) <|
    supplies_const ..]
  simp [inc_prod_right]

/-- The universal increment bound. -/
theorem inc_le_port P {Q} (hx : Γ.Typed I x) (hq : Γ.Supplies Q x) :
    Γ.inc P x ≤ (Q.port I).inc P fun _ => Prod.fst := (Γ.inc_le_inc_add _ P x _).trans
    <| le_of_eq <| add_right_cancel
      <| (port_mixed P hx hq).trans (port_reciprocity ..).symm
end Ctx

namespace Probe
/-- Length, the port cost above seed cost. -/
@[no_expose] def len (P : Probe L I X) : Asymptotic u := P.rep.len I
theorem len_def (P : Probe L I X) : P.len = P.rep.len I := by rfl
theorem port_inc_eq_zero {P Q : Raw L X} :
    (Q.port I).inc P (fun _ => Prod.fst) = 0 ↔ mk I P ≤ mk I Q := by
  rw [mk_le_mk]
  constructor
  · intro h _ _ _ Γ x hx hq _ _ _ Δ f he
    exact le_antisymm ((Ctx.inc_le_port P (hx.ext he) (hq.ext he)).trans h.le) (Δ.inc_nonneg ..)
  · exact fun h => (h _ _ _ (Q.typed_port I) (Q.supplies_port I)).inc

theorem len_mk (I : Sector) (P : Raw L X) : (mk I P).len = P.len I := by
  have h := Ctx.port_reciprocity P (mk I P).rep I
  rwa [port_inc_eq_zero.mpr (mk_rep _).ge, port_inc_eq_zero.mpr (mk_rep _).le,
    zero_add, zero_add, ← len_def] at h

variable {P Q : Probe L I X}
theorem len_strictMono : StrictMono (len : Probe L I X → Asymptotic u) := fun P Q h => by
  rcases mk_surjective P, mk_surjective Q with ⟨⟨P,rfl⟩, ⟨Q,rfl⟩⟩
  have e := Ctx.port_reciprocity Q P I
  rw [port_inc_eq_zero.mpr h.le] at e
  have hpos :=
    lt_of_le_of_ne (P.port I |>.inc_nonneg _ _) <| Ne.symm <| mt port_inc_eq_zero.mp h.not_ge
  grind [len_mk, lt_add_of_pos_left]

theorem len_mono : Monotone (len : Probe L I X → Asymptotic u) := len_strictMono.monotone
theorem eq_of_len (h : P ≤ Q) (hl : P.len = Q.len) : P = Q :=
  h.eq_or_lt.resolve_right (fun k => (len_strictMono k).ne hl)
theorem eq_of_len_le (h : P ≤ Q) (hl : Q.len ≤ P.len) : P = Q :=
  eq_of_len h (le_antisymm (len_mono h) hl)
end Probe

/-! ### The modular valuation -/

namespace Raw
variable (P : Raw L X) (Q : Raw L Y) (f : ∀ i, X i →+ Y i)
theorem seed_ask : (P.ask Q f).seed = (P.prod Q).seed := Ctx.ext rfl <| funext fun i => by simp
    [seed_b, ask, Body.comap_comap, Function.comp_def, map_zero]

theorem seed_tr (I : Sector) : (P.tr I Q f).seed = (P.ask Q f).port I := Ctx.ext rfl
    (funext fun i => (by simp only
    [seed_b, port_b, tr, ask, Body.comap_comap, Function.comp_def, zero_add]))

theorem port_ask (I : Sector) :
    ((P.ask Q f).port I).Iso ((P.port I).att Q (fun i z => f i z.1))
      (fun _ => Equiv.prodAssoc ..) where
  env := .of_forall fun _ _ _ _ => and_assoc
  body := .of_forall fun i => by
    simp only [Ctx.att_b, port_b, ask, prod, Body.comap_add, Body.comap_comap]
    rfl

def trEquiv (i : ι) : Y i × X i × (P.Y i × Q.Y i) ≃ (X i × P.Y i) × (Y i × Q.Y i) where
  toFun z := ((z.2.1,z.2.2.1),(z.1 + f i z.2.1,z.2.2.2))
  invFun z := (z.2.1 - f i z.1.1,z.1.1,z.1.2,z.2.2)
  left_inv _ := by simp
  right_inv _ := by simp

theorem port_tr (h : I ≤ J) :
    ((P.port I).prod (Q.port J)).Iso ((P.tr I Q f).port J) (trEquiv P Q f) :=
        ⟨.of_forall fun i => Env.isIso_iff.mpr ⟨fun _ _ _ ⟨hy,hx,hp,hq⟩ => ⟨⟨hx,hp⟩, fun k =>
        congrArg₂ (·+·) (hy k) (congrArg (f i) (hx
        (h.trans k))), hq⟩, fun _ _ _ ⟨⟨hx,hp⟩,hy,hq⟩ => ⟨fun k => congrArg₂ (·-·) (hy k) (congrArg
        (f i) (hx (h.trans k))),hx,hp,hq⟩⟩,
      .of_forall fun i => by
        simp only [Ctx.prod_b, port_b, tr, prod, Body.comap_add, Body.comap_comap]
        rfl⟩

theorem len_ask (I : Sector) :
    (P.ask Q f).len I = P.len I + (P.port I).inc Q (fun i z => f i z.1) := by
  rw [len, len, Ctx.inc, ← (port_ask P Q f I).price, seed_ask, seed_price_prod]
  abel

theorem len_ask_add_tr (h : I ≤ J) :
    (P.ask Q f).len I + (P.tr I Q f).len J = P.len I + Q.len J := by
  simp only [len, seed_tr, (port_tr P Q f h).price, Ctx.price_prod, seed_ask, seed_price_prod]
  abel
end Raw

def Probe.cap (P : Probe L I X) (a : Plane) := P.len - (Probe.tap a : Probe L I X).len

namespace Probe
def defect (P Q : Probe L I X) : Asymptotic u := (P ⊔ Q).len - Q.len
def Close (P Q : Probe L I X) (d : Asymptotic u) := P.defect Q ≤ d ∧ Q.defect P ≤ d
theorem len_ask_add_tr (P : Probe L I X) (Q : Probe L J Y) f (h : I ≤ J) :
    (P.ask Q f).len + (P.tr Q f).len = P.len + Q.len := by
  simpa [ask, tr, len_mk, len_def P, len_def Q] using P.rep.len_ask_add_tr Q.rep f h

theorem len_sup_add_len_inf (P Q : Probe L I X) : (P ⊔ Q).len + (P ⊓ Q).len = P.len + Q.len :=
  len_ask_add_tr P Q (fun _ => .id _) le_rfl
theorem defect_mk (I : Sector) (P Q : Raw L X) :
    (mk I P).defect (mk I Q) = (Q.port I).inc P (fun _ => Prod.fst) := by
  rw [defect, sup_comm, ← ask_id, ← mk_ask _ _ _ le_rfl, len_mk, len_mk,
    Raw.len_ask, add_sub_cancel_left]
  rfl
end Probe

theorem Ctx.inc_le_defect {P Q} {Γ : Ctx L C} {x : ∀ i, C i → X i} : Γ.Typed I x →
    Γ.Supplies Q x → Γ.inc P x ≤ (Probe.mk I P).defect (Probe.mk _ Q) :=
  by simp_all [Probe.defect_mk, inc_le_port]

/-! ### Defect and approximation -/

variable {P Q R : Probe L I X}
namespace Probe
theorem defect_nonneg (P Q : Probe L I X) : 0 ≤ P.defect Q := sub_nonneg.mpr (len_mono le_sup_right)
@[simp] theorem defect_eq_zero : P.defect Q = 0 ↔ P ≤ Q := by
  simpa only [defect, sub_eq_zero, ← sup_eq_right] using ⟨fun h =>
      (eq_of_len le_sup_right h.symm).symm, congrArg len⟩

@[simp] theorem defect_le_zero : P.defect Q ≤ 0 ↔ P ≤ Q := by
  simpa [← defect_eq_zero] using ⟨(le_antisymm · (defect_nonneg ..)), Eq.le⟩

@[simp] theorem defect_self (P : Probe L I X) : P.defect P = 0 := by simp
theorem defect_of_ge (h : Q ≤ P) : P.defect Q = P.len - Q.len := by rw [defect, sup_eq_left.mpr h]
theorem defect_eq_sub_inf (P Q : Probe L I X) : P.defect Q = P.len - (P ⊓ Q).len := by
  rw [defect, sub_eq_sub_iff_add_eq_add, len_sup_add_len_inf]

theorem len_sub_le_defect (P Q : Probe L I X) : P.len - Q.len ≤ P.defect Q :=
  sub_le_sub_right (len_mono le_sup_left) _
theorem defect_mono {P' Q'} (hp : P ≤ P') (hq : Q' ≤ Q) :
    P.defect Q ≤ P'.defect Q' := by
  calc
    _ ≤ P'.defect Q := sub_le_sub_right (len_mono <| sup_le_sup_right hp _) _
    _ ≤ P'.defect Q' := by
      simpa only [defect_eq_sub_inf, defect_eq_sub_inf] using sub_le_sub_left (len_mono
          <| inf_le_inf_left _ hq) _

theorem defect_sup_right (P Q R : Probe L I X) : (P ⊔ R).defect (Q ⊔ R) ≤ P.defect Q := by
  convert defect_mono (P := P) le_rfl (show Q ≤ Q ⊔ R from le_sup_left) using 1
  rw [defect, defect, sup_assoc, sup_eq_right.mpr le_sup_right]

theorem cap_nonneg (h : tap a ≤ P) : 0 ≤ P.cap a := sub_nonneg.mpr (len_mono h)
theorem defect_tap_right (h : tap a ≤ P) : P.defect (tap a) = P.cap a := defect_of_ge h
theorem defect_triangle (P Q R : Probe L I X) : P.defect R ≤ P.defect Q + Q.defect R :=
    le_of_sub_nonpos <| by simpa only
    [sub_add_eq_sub_sub_swap, sub_nonpos, defect, defect, sub_sub_sub_cancel_right] using
  (len_sub_le_defect ..).trans (defect_sup_right ..)
end Probe

namespace World
/-- Supply of probes is closed under approximation in defect. -/
theorem has_of_approx : W.Typed I x → (∀ ε, 0 < ε → ∃ Q, W.Has Q x ∧ P.defect Q
    ≤ Asymptotic.const u ε) → W.Has P x := fun hx h => by
      rw [has_iff]
      use hx, hx.1
      filter_upwards [W.eventually_root_le, hx.1, hx.2] with c hc r ht
      intro D _ _ Δ f he
      refine le_antisymm (Asymptotic.le_of_forall_le_add_const fun ε hε => ?_) <| Δ.inc_nonneg _ _
      obtain ⟨Q,hq,hd⟩ := h ε hε
      apply (Ctx.inc_le_defect (ht.ext he) <| (has_iff.mp hq).2.eval hc r |>.ext he).trans
      rwa [Probe.mk_rep, Probe.mk_rep, zero_add]
end World

/-! ### Lengths of products -/

namespace Raw
theorem port_pi {κ : Type} [Fintype κ] {X : κ → ι → Type}
    [∀ j i, Finite (X j i)] [∀ j i, AddCommGroup (X j i)] (I : Sector) (P : ∀ j, Raw L (X j)) :
    (Ctx.pi (fun j => (P j).port I)).Iso ((pi P).port I)
      (fun _ => (Equiv.arrowProdEquivProdArrow ..).symm) := ⟨.of_forall fun i _ _ _ =>
          ⟨fun h j => ⟨fun k => congrFun (h.1 k) j, h.2 j⟩,
            fun h => ⟨fun k => funext fun j => (h j).1 k, fun j => (h j).2⟩⟩,
        .of_forall fun i => by
          simp only [port_b, Ctx.pi_b, Body.comap_sum, port_b, Body.comap_comap]
          rfl⟩
end Raw

variable {P Q R : Probe L I X}
namespace Probe
variable {κ : Type} [Fintype κ] {X : κ → ι → Type} [∀ j i, Finite (X j i)] in
theorem len_pi [∀ j i, AddCommGroup (X j i)] (P : ∀ j, Probe L I (X j)) :
    (pi P).len = ∑ j, (P j).len := by
  have he := mk_pi (I := I) (fun j => (P j).rep)
  simp only [mk_rep] at he
  rw [← he, len_mk]
  simp only [len_def, Raw.len, (Raw.port_pi ..).price, Ctx.price_pi, Raw.seed_price_pi,
      Finset.sum_sub_distrib]
end Probe
end OAI.NumberTheory.Beal.ProbeCalculus
