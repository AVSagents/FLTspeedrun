module -- Revised for ShortFLT6, adapted from OpenAI.
public import OAI.NumberTheory.Beal.ProbeCalculus.ReadInterpolation
public import OAI.NumberTheory.Beal.ProbeCalculus.ProbeAngular

@[expose] public section
noncomputable section
namespace OAI.NumberTheory.Beal.ProbeCalculus
open OAI.NumberTheory.Beal.Cone Filter
open scoped Classical

variable {ι κ : Type} (u : Ultrafilter ι) {v : Ultrafilter κ} {L : ι → Series v}
variable {X Y : ι → κ → Type} {A : ∀ i j, Env (X i j)} {B : ∀ i j, Env (Y i j)}

section

abbrev ProbeRequest.pack (p : ∀ i, ProbeRequest (L i) (X i)) :
    ProbeRequest (Series.pack u L) (fun z => X z.1 z.2) :=
  ⟨_, Raw.pack u (fun i => (p i).P), fun z => (p z.1).f z.2⟩

variable [∀ i j, Finite (X i j)] [∀ i j, Nonempty (X i j)]
variable [∀ i j, Finite (Y i j)] [∀ i j, Nonempty (Y i j)]

abbrev Rig.pack (r : ∀ i, Rig (L i) (X i) (B i)) :
    Rig (Series.pack u L) (fun z => X z.1 z.2) (fun z => B z.1 z.2) where
  b z := (r z.1).b z.2
  fee := Asymptotic.pack u v (fun i => (r i).fee)
  enc := (eventually_tensor ..).mpr (.of_forall fun i => (r i).enc)

namespace Ctx

variable {u}
variable {D : ι × κ → Type} [∀ z, Finite (D z)] [∀ z, Nonempty (D z)]
variable {Γ : Ctx (Series.pack u L) D} {Δ : ∀ i, Ctx (L i) (fun j => D (i,j))}
variable {x : ∀ z, D z → X z.1 z.2}

def Slices (Γ : Ctx (Series.pack u L) D) (Δ : ∀ i, Ctx (L i) (fun j => D (i,j))) : Prop :=
  ∀ᶠ i in u, ∀ j, Γ.A (i,j) = (Δ i).A j ∧ Γ.b (i,j) = (Δ i).b j

theorem slices_exists (Γ : Ctx (Series.pack u L) D) :
    ∃ Δ : ∀ i, Ctx (L i) (fun j => D (i,j)), Γ.Slices Δ := by
  classical
  let Δ i : Ctx (L i) (fun j => D (i,j)) :=
    if h : ∀ᶠ j in v, (Γ.b (i,j)).Sep then
      ⟨fun j => Γ.A (i,j), fun j => Γ.b (i,j), h⟩
    else base (L i) (fun j => Γ.A (i,j))
  refine ⟨Δ, ?_⟩
  filter_upwards [(eventually_tensor ..).mp Γ.sep] with i hi
  simp [Δ, hi]

theorem Slices.price (h : Γ.Slices Δ) :
    Γ.price = Asymptotic.pack u v (fun i => (Δ i).price) := by
  simp only [Ctx.price, Asymptotic.pack_mk]
  exact Asymptotic.mk_congr ((eventually_tensor ..).mpr (h.mono fun i hi =>
    .of_forall fun j => congrArg₂ _ (hi j).2 (hi j).1))

omit [∀ i j, Finite (X i j)] [∀ i j, Nonempty (X i j)] in
theorem Slices.request (h : Γ.Slices Δ) (p : ∀ i, ProbeRequest (L i) (X i))
    (x : ∀ z, D z → X z.1 z.2) :
    (Γ.request (ProbeRequest.pack u p) x).Slices
      (fun i => (Δ i).request (p i) (fun j => x (i,j))) := by
  filter_upwards [h] with i hi
  intro j
  simp only [Ctx.request, att_A, att_b, (hi j).1, (hi j).2]
  exact ⟨trivial,trivial⟩

omit [∀ i j, Finite (X i j)] [∀ i j, Nonempty (X i j)] in
theorem Slices.charge (h : Γ.Slices Δ) (p : ∀ i, ProbeRequest (L i) (X i))
    (x : ∀ z, D z → X z.1 z.2) :
    Γ.charge (ProbeRequest.pack u p) x =
      Asymptotic.pack u v (fun i => (Δ i).charge (p i) (fun j => x (i,j))) := by
  have hs : (ProbeRequest.pack u p).P.seed.Slices (fun i => (p i).P.seed) :=
    .of_forall fun _ _ => ⟨rfl,rfl⟩
  simp only [Ctx.charge, inc, Asymptotic.pack_sub]
  exact congrArg₂ _ (congrArg₂ _ (h.request p x).price h.price) hs.price

theorem Slices.run (h : Γ.Slices Δ) (r : ∀ i, Rig (L i) (X i) (B i))
    (x : ∀ z, D z → X z.1 z.2) :
    (Γ.run (Rig.pack u r) x).Slices (fun i => (Δ i).run (r i) (fun j => x (i,j))) := by
  filter_upwards [h] with i hi
  intro j
  simp only [run_A, run_b, (hi j).1, (hi j).2]
  exact ⟨trivial,trivial⟩

omit [∀ i j, Finite (X i j)] [∀ i j, Nonempty (X i j)] in
/-- Assignments split after a free addition. -/
theorem Assigns.slices_exists
    (hx : Γ.Assigns (fun z => A z.1 z.2) x) :
    ∃ (b : ∀ z, Body ((Series.pack u L).lab z) (D z))
      (Δ : ∀ i, Ctx (L i) (fun j => D (i,j))),
      Γ.Free b ∧ (Γ.more b).Slices Δ ∧
      ∀ᶠ i in u, (Δ i).Assigns (A i) (fun j => x (i,j)) := by
  let b z := Body.tap ((Series.pack u L).lab z) 0 (x z)
  obtain ⟨Δ,h⟩ := Ctx.slices_exists (Γ.more b)
  refine ⟨b, Δ, hx.2, h, ?_⟩
  filter_upwards [h, (eventually_tensor ..).mp hx.1] with i hi hx
  refine ⟨hx.mono fun j hj => ?_, at_body (.of_forall fun j => ?_)⟩
  · rw [← (hi j).1]
    exact hj
  · rw [← (hi j).2, more_b]
    simp [b,add_assoc]

end Ctx

end

/-! ### Packing reads -/

section

namespace Read

variable [∀ i j, Finite (X i j)] [∀ i j, Nonempty (X i j)]
variable (R S : ∀ i, Read (L i) (A i))

@[no_expose] def pack (R : ∀ i, Read (L i) (A i)) :
    Read (Series.pack u L) (fun z => A z.1 z.2) :=
  mk _ (ProbeRequest.pack u (fun i => (R i).rep))

section
variable {u R S}
variable {p q : ∀ i, ProbeRequest (L i) (X i)}

theorem ub_mk_pack {d : ι → Asymptotic v}
    (h : ∀ᶠ i in u, (mk (A i) (p i)).UB (mk (A i) (q i)) (d i)) :
    (mk (fun z => A z.1 z.2) (ProbeRequest.pack u p)).UB
      (mk _ (ProbeRequest.pack u q)) (Asymptotic.pack u v d) := by
  intro D _ _ Γ x hx
  obtain ⟨b, Δ, hb, hs, hΔ⟩ := hx.slices_exists
  rw [Ctx.eval_mk hx, Ctx.eval_mk hx,
    ← hb.charge (ProbeRequest.pack u p), ← hb.charge (ProbeRequest.pack u q),
    hs.charge, hs.charge, ← Asymptotic.pack_add]
  apply Asymptotic.pack_mono
  filter_upwards [h, hΔ] with i hi hΔ
  simpa only [Ctx.eval_mk hΔ] using hi hΔ

theorem mk_pack_mono (h : ∀ᶠ i in u, mk (A i) (p i) ≤ mk (A i) (q i)) :
    mk (fun z : ι × κ => A z.1 z.2) (ProbeRequest.pack u p) ≤ mk _ (ProbeRequest.pack u q) := by
  rw [le_iff_ub_zero, ← map_zero (Asymptotic.pack u v)]
  exact ub_mk_pack (h.mono fun _ => ub_zero)

theorem ub_pack {d : ι → Asymptotic v}
    (h : ∀ᶠ i in u, (R i).UB (S i) (d i)) :
    (pack u R).UB (pack u S) (Asymptotic.pack u v d) := by
  unfold pack
  exact ub_mk_pack (by simpa)

theorem pack_mono (h : ∀ᶠ i in u, R i ≤ S i) : pack u R ≤ pack u S := by
  unfold pack
  exact mk_pack_mono (by simpa)

end

/-- Representative rule. -/
theorem pack_eq_mk {u : Ultrafilter ι} (R : ∀ i, Read (L i) (A i))
    {p : ∀ i, ProbeRequest (L i) (X i)}
    (h : ∀ᶠ i in u, R i = mk (A i) (p i)) :
    pack u R = mk _ (ProbeRequest.pack u p) := by
  unfold pack
  apply le_antisymm <;> apply mk_pack_mono
  · exact h.mono fun i hi => ((mk_rep _).trans hi).le
  · exact h.mono fun i hi => ((mk_rep _).trans hi).ge

theorem cost_pack : (pack u R).cost = Asymptotic.pack u v (fun i => (R i).cost) := by
  rw [cost, pack, Ctx.eval_mk (Ctx.assigns_base ..)]
  have hs : (Ctx.base (Series.pack u L) (fun z => A z.1 z.2)).Slices
      (fun i => Ctx.base (L i) (A i)) :=
    .of_forall fun _ _ => ⟨rfl,rfl⟩
  rw [hs.charge]
  rfl

theorem pack_sup : pack u (fun i => R i ⊔ S i) = pack u R ⊔ pack u S := by
  rw [pack_eq_mk (p := fun i => (R i).rep.join (S i).rep)]
  · rw [pack, pack, ← mk_join]
  · exact .of_forall fun i => by rw [mk_join, mk_rep, mk_rep]

theorem pack_tap (a : Plane) (f : ∀ i j, X i j → Y i j) :
    pack u (fun i => (tap a (f i) : Read (L i) (A i))) =
      tap a (fun z : ι × κ => f z.1 z.2) :=
  pack_eq_mk (p := fun i => ProbeRequest.tap (fun _ => a) (f i)) _ (.of_forall fun _ => rfl)

variable {u}

variable {R S}

theorem models_pack [∀ i j, Finite (Y i j)] [∀ i j, Nonempty (Y i j)]
    {r : ∀ i, Rig (L i) (X i) (B i)} (h : ∀ᶠ i in u, (R i).Models (r i)) :
    (pack u R).Models (Rig.pack u r) := by
  intro D _ _ Γ x hx
  obtain ⟨b, Δ, hb, hs, hΔ⟩ := hx.slices_exists
  rw [pack, Ctx.eval_mk hx, ← hb.charge, ← hb.run, ← hb.price,
      hs.charge, (hs.run r x).price, hs.price]
  have hf : (Rig.pack u r).fee = Asymptotic.pack u v (fun i => (r i).fee) := rfl
  rw [hf, ← Asymptotic.pack_sub, ← Asymptotic.pack_sub]
  apply Asymptotic.pack_congr
  filter_upwards [h, hΔ] with i hi hΔ
  have k := hi hΔ
  exact k

theorem realizes_pack {b : ∀ i j, Body ((L i).lab j) (X i j)}
    (h : ∀ᶠ i in u, (R i).Realizes (b i)) :
    (pack u R).Realizes (fun z => b z.1 z.2) := by
  have he : Rig.pack u (fun i => Rig.basic (b i)) = Rig.basic (fun z => b z.1 z.2) := by
    simp [Rig.pack, Rig.basic, ← Pi.zero_def]
  rw [← models_basic, ← he]
  exact models_pack (h.mono fun _ => models_basic.mpr)

theorem blend_pack (u : Ultrafilter ι) {Rm : ∀ i, Read (L i) (A i)} {t : ℝ}
    (k : ∀ i, Blend t (R i) (S i) (Rm i)) :
    Nonempty (Blend t (pack u R) (pack u S) (pack u Rm)) := by
  refine ⟨⟨_, _, _, _, _,
    models_pack (r := fun i => (k i).r₀) (.of_forall fun i => (k i).h₀),
    models_pack (r := fun i => (k i).r₁) (.of_forall fun i => (k i).h₁),
    models_pack (r := fun i => (k i).rm) (.of_forall fun i => (k i).hm),
    (eventually_tensor ..).mpr (.of_forall fun i => (k i).slide), ?_⟩⟩
  simp only [← map_smul, ← map_add]
  exact Asymptotic.pack_congr (.of_forall fun i => (k i).fee)

theorem interp_pack {Rm : ∀ i, Read (L i) (A i)} {t : ℝ}
    (h : ∀ᶠ i in u, Interp t (R i) (S i) (Rm i)) :
    Interp t (pack u R) (pack u S) (pack u Rm) := by
  intro ε hε
  have pick (i : ι) :
      ∃ a b c, Nonempty (Blend t a b c) ∧ (Interp t (R i) (S i) (Rm i) →
        a.UB (R i) (Asymptotic.const v ε) ∧ b.UB (S i) (Asymptotic.const v ε) ∧
        (Rm i).UB c (Asymptotic.const v ε)) := by
    by_cases k : Interp t (R i) (S i) (Rm i)
    · obtain ⟨_,_,_,h1,h2⟩ := k ε hε
      exact ⟨_,_,_,h1,fun _ => h2⟩
    · exact ⟨_,_,_,blend_refl t (R i),fun hk => (k hk).elim⟩
  choose a b c hb hq using pick
  rw [← Asymptotic.pack_const_const u v]
  exact ⟨_,_,_, blend_pack u (fun i => (hb i).some),
    ub_pack (h.mono fun i k => (hq i k).1),
    ub_pack (h.mono fun i k => (hq i k).2.1),
    ub_pack (h.mono fun i k => (hq i k).2.2)⟩

end Read

end

/-! ### Packing probes -/
variable {L : ι → Series v}
variable {I J : Sector}

namespace Probe

variable [∀ i j, Finite (X i j)] [∀ i j, AddCommGroup (X i j)]
    [∀ i j, Finite (Y i j)] [∀ i j, AddCommGroup (Y i j)]
variable (P Q : ∀ i, Probe (L i) I (X i))

def pack (P : ∀ i, Probe (L i) I (X i)) :
    Probe (Series.pack u L) I (fun z => X z.1 z.2) :=
  mk I (Raw.pack u (fun i => (P i).rep))

theorem defect_pack_raw (I : Sector) (P Q : ∀ i, Raw (L i) (X i)) :
    (mk I (Raw.pack u P)).defect (mk I (Raw.pack u Q)) =
      Asymptotic.pack u v (fun i => (mk I (P i)).defect (mk I (Q i))) := by
  simp only [defect_eq_mk, Asymptotic.pack_mk]
  refine congrArg _ (funext fun z => ?_)
  unfold Raw.defectAt
  rfl

theorem mk_pack (I : Sector) (P : ∀ i, Raw (L i) (X i)) :
    mk I (Raw.pack u P) = pack u (fun i => mk I (P i)) := by
  unfold pack
  apply le_antisymm <;> rw [← defect_eq_zero, defect_pack_raw] <;>
    simp only [mk_rep, defect_self] <;> exact map_zero (Asymptotic.pack u v)

theorem defect_pack :
    (pack u P).defect (pack u Q) = Asymptotic.pack u v (fun i => (P i).defect (Q i)) := by
  simp only [pack, defect_pack_raw, mk_rep]

theorem pack_tap (a : Plane) :
    pack u (fun i => (tap a : Probe (L i) I (X i))) = tap a := by
  simp only [tap, tapSeq, ← mk_pack]

theorem len_pack : (pack u P).len = Asymptotic.pack u v (fun i => (P i).len) := by
  unfold pack
  rw [len_mk]
  have he i : (P i).len = (P i).rep.len I := len_def _
  simp only [he, Raw.len, Ctx.price, Asymptotic.pack_sub, Asymptotic.pack_mk]
  rfl

theorem pack_shift (a : Plane) :
    pack u (fun i => (P i).shift a) = (pack u P).shift a := by
  show pack u (fun i => mk I ((P i).rep.shift (fun _ => a))) = (mk I _).shiftSeq _
  rw [← mk_pack, ← mk_shift]

theorem pack_ask (R : ∀ i, Probe (L i) I (Y i)) (f : ∀ i j, X i j →+ Y i j) :
    pack u (fun i => (P i).ask (R i) (f i)) =
      (pack u P).ask (pack u R) (fun z => f z.1 z.2) := by
  show pack u (fun i => mk I ((P i).rep.ask (R i).rep (f i))) =
    (mk I _).ask (mk I _) _
  rw [← mk_pack, ← mk_ask _ _ _ le_rfl]

theorem pack_pull (a : Plane) (f : ∀ i j, Y i j →+ X i j) :
    pack u (fun i => (P i).pull a (f i)) = (pack u P).pull a (fun z => f z.1 z.2) := by
  simp_rw [pull]
  rw [pack_ask, pack_tap]

theorem pack_res (h : J ≤ I) :
    pack u (fun i => (P i).res J) = (pack u P).res J := by
  show pack u (fun i => mk J (P i).rep) = (mk I _).res J
  rw [← mk_pack, ← mk_res _ h]

theorem pack_sup : pack u (fun i => P i ⊔ Q i) = pack u P ⊔ pack u Q :=
  pack_ask u P Q (fun _ _ => .id _)

theorem pack_focus (a : Plane) (h : I ≤ J) :
    pack u (fun i => (P i).focus J a) = (pack u P).focus J a := by
  apply eq_focus h
  · rw [← pack_res _ _ h]
    simp only [res_focus _ _ h]
  · intro K k ha
    rw [← pack_res _ _ k]
    simp only [res_focus_apart _ _ h k ha, pack_tap]

variable {u P Q}

theorem pack_mono (h : ∀ᶠ i in u, P i ≤ Q i) : pack u P ≤ pack u Q := by
  rw [← defect_eq_zero, defect_pack, ← map_zero (Asymptotic.pack u v)]
  exact Asymptotic.pack_congr (h.mono fun _ hi => defect_eq_zero.mpr hi)

theorem pack_congr (h : ∀ᶠ i in u, P i = Q i) : pack u P = pack u Q :=
  le_antisymm (pack_mono (h.mono fun _ hi => hi.le)) (pack_mono (h.mono fun _ hi => hi.ge))

end Probe

end OAI.NumberTheory.Beal.ProbeCalculus
