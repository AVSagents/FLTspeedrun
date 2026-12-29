module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Beal.ProbeCalculus.ReadInterpolation
public import OAI.NumberTheory.Beal.ProbeCalculus.ProbeAngular
@[expose] public noncomputable section
namespace OAI.NumberTheory.Beal.ProbeCalculus
open OAI.NumberTheory.Beal.Cone Filter
section
open scoped Classical
variable {ι κ : Type} (u : Ultrafilter ι)
variable {v : Ultrafilter κ} {L : ι → Series v} {X Y : ι → κ → Type}
variable {A : ∀ i j, Env (X i j)} {B : ∀ i j, Env (Y i j)}

section
abbrev ProbeRequest.pack (p : ∀ i, ProbeRequest (L i) (X i)) :
    ProbeRequest (Series.pack u L) (fun z => X z.1 z.2) :=
  ⟨_, Raw.pack u (fun i => (p i).P), fun z => (p z.1).f z.2⟩

namespace Ctx
variable {u} {D : ι × κ → Type} [∀ z, Finite (D z)] [∀ z, Nonempty (D z)]
variable {Γ : Ctx (Series.pack u L) D} {Δ : ∀ i, Ctx (L i) (fun j => D (i,j))}
variable {x : ∀ z, D z → X z.1 z.2}
def Slices (Γ : Ctx (Series.pack u L) D) (Δ : ∀ i, Ctx _ fun j => D (i,j)) :=
  ∀ᶠ i in u, ∀ j, Γ.A _ = (Δ i).A j ∧ Γ.b (i,j) = (Δ i).b j
theorem Slices.price (h : Γ.Slices Δ) : Γ.price = Asymptotic.pack u v (fun i => (Δ i).price) := by
  simp only [Ctx.price, Asymptotic.pack_mk]
  exact Asymptotic.mk_congr ((eventually_tensor ..).mpr (h.mono fun i hi =>
    .of_forall fun j => congrArg₂ _ (hi j).2 (hi j).1))

theorem Slices.charge (h : Γ.Slices Δ) p
    (x : ∀ z, D z → X ..) :
    Γ.charge (ProbeRequest.pack u p) x =
      Asymptotic.pack u v fun i => (Δ i).charge (p i) fun j => x _ := by
  have hs : (ProbeRequest.pack u p).P.seed.Slices (fun i => (p i).P.seed) :=
    .of_forall fun _ _ => ⟨rfl,rfl⟩
  have hr : (Γ.request (ProbeRequest.pack u p) x).Slices
      (fun i => (Δ i).request (p i) (fun j => x (i,j))) := h.mono fun i hi => by simp_all
          [Ctx.request, att_A, att_b]
  simpa only [Ctx.charge, inc, Asymptotic.pack_sub] using congrArg₂ _
      (congrArg₂ _ hr.price h.price) hs.price

theorem Slices.more (h : Γ.Slices Δ) (b : ∀ z, Body ((Series.pack u L).lab z) (D z)) :
    (Γ.more b).Slices (fun i => (Δ i).more (fun j => b (i,j))) :=
        h.mono fun i hi => fun j => ⟨(hi j).1, congrArg (· + b (i,j)) (hi j).2⟩

/-- Assignments split after a free addition. -/
theorem Assigns.slices_exists (hx : Γ.Assigns (fun z => A ..) x) :
    ∃ (b : ∀ z, Body ..)
      (Δ : ∀ i, Ctx ..),
      Γ.Free b ∧ (Γ.more b).Slices Δ ∧
      ∀ᶠ i in u, (Δ i).Assigns (A i) fun j => x _ := by
  let b z := Body.tap ((Series.pack u L).lab z) 0 <| x z
  let Δ i :=
    if hs : ∀ᶠ j in v, (Γ.b (i,j)).Sep then
      ⟨fun j => Γ.A _, fun j => Γ.b _ + b _,
        hs.mono fun _ h => h.add_right _⟩
    else base _ fun j => Γ.A _
  have hs := (eventually_tensor ..).mp Γ.sep
  use b, Δ, hx.2, hs.mono fun i hi => by simp [Δ, hi]
  filter_upwards [hs, (eventually_tensor ..).mp hx.1] with i hi hx
  simp [Δ, dite_eq_left hi]
  use hx, at_body <| .of_forall fun j => by simp [b, add_assoc]
end Ctx
end

/-! ### Packing reads -/

section
namespace Read
variable [∀ i j, Finite (X i j)] [∀ i j, Nonempty (X i j)]
variable (R S : ∀ i, Read (L i) (A i))
@[no_expose] def pack : Read (Series.pack u L) fun z => A z.1 z.2 :=
  mk _ <| ProbeRequest.pack u (R · |>.rep)

section
variable {u R S} {p q : ∀ i, ProbeRequest (L i) (X i)}
theorem ub_mk_pack {d : ι → Asymptotic v} : (∀ᶠ i in u, (mk (A i) (p i)).UB (mk _ (q i))
    (d i)) → (mk (fun z => A z.1 z.2) (ProbeRequest.pack u p)).UB
      (mk _ (ProbeRequest.pack u q)) (Asymptotic.pack u v d) := fun h D _ _ Γ x hx => by
        obtain ⟨b, Δ, hb, hs, hΔ⟩ := hx.slices_exists
        rw [Ctx.eval_mk hx, Ctx.eval_mk hx,
          ← hb.charge (ProbeRequest.pack u p), ← hb.charge (ProbeRequest.pack u q),
          hs.charge, hs.charge, ← Asymptotic.pack_add]
        apply Asymptotic.pack_mono
        filter_upwards [h, hΔ] with i hi hΔ
        simpa only [Ctx.eval_mk hΔ] using hi hΔ

theorem mk_pack_mono (h : ∀ᶠ i in u, mk _ (p i) ≤ mk (A i) (q i)) :
    mk (fun z : ι × κ => A ..) (ProbeRequest.pack u p) ≤ mk _ (ProbeRequest.pack u q) := by
  rw [le_iff_ub_zero, ← map_zero <| Asymptotic.pack ..]
  exact ub_mk_pack <| h.mono fun _ => ub_zero

theorem ub_pack {d} (h : ∀ᶠ i in u, (R i).UB (S i) <| d i) :
    pack u R |>.UB (pack u S) <| Asymptotic.pack u v d := by simp_all [pack, ub_mk_pack]
theorem pack_mono (h : ∀ᶠ i in u, R i ≤ S i) : pack u R ≤ pack u S := by
  simp_all [pack, mk_pack_mono]
end

/-- Representative rule. -/
theorem pack_eq_mk {u : Ultrafilter ι} (R : ∀ i, Read (L i) (A i))
    {p} (h : ∀ᶠ i in u, R i = mk (A i) (p i)) :
    pack u R = mk _ (ProbeRequest.pack u p) := le_antisymm (mk_pack_mono <| h.mono fun i hi =>
      mk_rep _ |>.trans hi |>.le)
    <| mk_pack_mono <| h.mono fun i hi => mk_rep _ |>.trans hi |>.ge

theorem cost_pack : (pack u R).cost = Asymptotic.pack u v (R · |>.cost) := by
  rw [cost, pack, Ctx.eval_mk <| Ctx.assigns_base ..]
  have hs : (Ctx.base (Series.pack u L) fun z => A z.1 z.2).Slices
      fun i => Ctx.base .. := .of_forall fun _ _ => .intro rfl rfl
  rw [hs.charge]
  rfl

theorem pack_sup : pack u (fun i => R i ⊔ S i) = pack u R ⊔ pack u S := by
  rw [pack_eq_mk (p := fun i => R i |>.rep.join (S i).rep), pack, pack, ← mk_join]
  exact .of_forall fun i => by rw [mk_join, mk_rep, mk_rep]

theorem pack_tap (a : Plane) (f : ∀ i j, X i j → Y i j) :
    pack u (fun i => (tap a (f i) : Read (L i) (A i))) =
      tap a (fun z : ι × κ => f z.1 z.2) :=
  pack_eq_mk (p := fun i => ProbeRequest.tap (fun _ => a) (f i)) _ (.of_forall fun _ => rfl)

variable {u} {R S}
theorem realizes_pack {b : ∀ i j, Body ..}
    (h : ∀ᶠ i in u, (R i).Realizes <| b i) : pack u R |>.Realizes fun z => b .. :=
        fun D _ _ Γ x hx => by
      obtain ⟨c, Δ, hc, hs, hΔ⟩ := hx.slices_exists
      rw [pack, Ctx.eval_mk hx, ← hc.charge, ← hc.price_add, ← hc.price, ← Ctx.more_more,
        hs.charge, hs.more _ |>.price, hs.price, ← Asymptotic.pack_sub]
      exact Asymptotic.pack_congr <| by filter_upwards [h, hΔ] with i hi hΔ using hi hΔ


theorem blend_pack u {Rm t}
    (k : ∀ i, Blend t (R i) (S i) <| Rm i) :
    Nonempty <| Blend t (pack u R) (pack u S) <| pack u Rm := by
  have auxLemma (u : Ultrafilter ι) (p : ∀ i, ProbeRequest (L i) (X i)) :
    (ProbeRequest.pack u p).P.seed.price = Asymptotic.pack u v (fun i => (p i).P.seed.price) :=
        Ctx.Slices.price (.of_forall fun _ _ => ⟨rfl,rfl⟩)
  let p i := (k i).p
  let q i := (k i).p.rebody (k i).v₁
  let m i := (k i).p.rebody (k i).vm
  refine .intro ⟨ProbeRequest.pack u p, _, _, _,
    _, pack_eq_mk _ <| .of_forall fun i => (k i).e₀,
    pack_eq_mk (p := q) _ <| .of_forall fun i => (k i).e₁,
    pack_eq_mk (p := m) _ <| .of_forall fun i => (k i).em,
    (eventually_tensor ..).mpr <| .of_forall fun i => (k i).slide, ?_⟩
  rw [auxLemma u m, auxLemma .., auxLemma u q, ← map_smul, ← map_smul, ← map_add]
  exact Asymptotic.pack_congr <| .of_forall fun i => (k i).fee

theorem interp_pack {Rm t}
    (h : ∀ᶠ i in u, Interp t (R i) (S i) <| Rm i) : Interp t (pack u R) (pack u S) <| pack u Rm :=
        fun ε hε => by
          have pick (i : ι) :
              ∃ a b c, Nonempty (Blend t a b c) ∧ (Interp t (R i) (S i) (Rm i) →
                a.UB (R i) (Asymptotic.const v ε) ∧ b.UB (S i) (Asymptotic.const v ε) ∧
                (Rm i).UB c (Asymptotic.const v ε)) := by
            by_cases k : Interp t (R i) (S i) (Rm i)
            · obtain ⟨_,_,_,h1,h2⟩ := k ε hε
              exact ⟨_,_,_,h1,fun _ => h2⟩
            · exact ⟨_,_,_,blend_refl t (R i),fun hk => (k hk).elim⟩
          choose a b c hb hq using pick
          simpa only [← Asymptotic.pack_const_const u v] using ⟨_,_,_, blend_pack u (fun i =>
              (hb i).some),
            ub_pack (h.mono fun i k => (hq i k).1),
            ub_pack (h.mono fun i k => (hq i k).2.1),
            ub_pack (h.mono fun i k => (hq i k).2.2)⟩
end Read
end

/-! ### Packing probes -/
variable {L : ι → Series v} {I J : Sector}
namespace Probe
variable [∀ i j, Finite (X i j)] [∀ i j, AddCommGroup (X i j)]
variable [∀ i j, Finite (Y i j)] [∀ i j, AddCommGroup (Y i j)]
variable (P Q : ∀ i, Probe (L i) I (X i))

def pack := mk I <| Raw.pack u (P · |>.rep)
theorem defect_pack_raw (I : Sector) (P Q : ∀ i, Raw (L i) (X i)) :
    (mk I (Raw.pack u P)).defect (mk I (Raw.pack u Q)) =
      Asymptotic.pack u v (fun i => (mk I (P i)).defect (mk I (Q i))) := by
  simp only [defect_eq_mk, Asymptotic.pack_mk]
  rfl

theorem mk_pack (I : Sector) (P : ∀ i, Raw (L i) (X i)) :
    mk I (Raw.pack u P) = pack u (fun i => mk I (P i)) := by
  unfold pack
  apply le_antisymm <;> rw [← defect_eq_zero, defect_pack_raw] <;>
    simp only [mk_rep, defect_self] <;> exact map_zero (Asymptotic.pack u v)

theorem defect_pack :
    (pack u P).defect (pack u Q) = Asymptotic.pack u v (fun i => (P i).defect (Q i)) := by
  simp only [pack, defect_pack_raw, mk_rep]

theorem pack_tap (a : Plane) : pack u (fun i => (tap a : Probe (L i) I (X i))) = tap a := by
  simp only [tap, tapSeq, ← mk_pack]

theorem len_pack : (pack u P).len = Asymptotic.pack u v (fun i => (P i).len) := by
  rw [pack, len_mk]
  simp_all [len_def, Raw.len, Ctx.price, Asymptotic.pack_sub, Asymptotic.pack_mk]

theorem pack_shift a : pack u (fun i => (P i).shift a) = (pack u P).shift a := by
  show pack u (fun i => mk ..) = (mk ..).shiftSeq _
  rw [← mk_pack, ← mk_shift]

theorem pack_ask (R : ∀ i, Probe _ I _) (f : ∀ i j, X .. →+ Y i j) :
    pack u (fun i => P i |>.ask (R i) <| f i) =
      (pack u P).ask (pack u R) fun z => f .. := by
  show pack u (fun i => mk ..) = (mk ..).ask (mk ..) _
  rw [← mk_pack, ← mk_ask _ _ _ le_rfl]

theorem pack_pull (a : Plane) (f : ∀ i j, Y i j →+ X i j) :
    pack u (fun i => (P i).pull a (f i)) = (pack u P).pull a (fun z => f z.1 z.2) := by
  simp only [pull, pack_ask, pack_tap]

theorem pack_res (h : J ≤ I) : pack u (fun i => (P i).res J) = (pack u P).res J := by
  show pack u (fun i => mk J (P i).rep) = (mk I _).res J
  rw [← mk_pack, ← mk_res _ h]

theorem pack_sup : pack u (fun i => P i ⊔ Q i) = pack u P ⊔ pack u Q :=
  pack_ask u P Q (fun _ _ => .id _)
theorem pack_focus (a : Plane) (h : I ≤ J) :
    pack u (fun i => (P i).focus J a) = (pack u P).focus J a := by
  apply eq_focus h
  · simp only [← pack_res _ _ h, res_focus _ _ h]
  · exact fun K k ha => by simp only [← pack_res _ _ k, res_focus_apart _ _ h k ha, pack_tap]

variable {u P Q}
theorem pack_mono (h : ∀ᶠ i in u, P i ≤ Q i) : pack u P ≤ pack u Q := by
  rw [← defect_eq_zero, defect_pack, ← map_zero (Asymptotic.pack u v)]
  exact Asymptotic.pack_congr (h.mono fun _ hi => defect_eq_zero.mpr hi)

theorem pack_congr (h : ∀ᶠ i in u, P i = Q i) : pack u P = pack u Q :=
  le_antisymm (pack_mono (h.mono fun _ hi => hi.le)) (pack_mono (h.mono fun _ hi => hi.ge))
end Probe
end

variable {ι : Type}
variable {u : Ultrafilter ι} {L : Series u} {W : World L} {X Y Z : ι → Type}
variable {A : ∀ i, Env (X i)} {B : ∀ i, Env (Y i)}
variable {C : ∀ i, Env (Z i)} {I J K : Sector} {a b c : Plane}
variable {s t : ι → Plane} {D : ι → Type} [∀ i, Finite (D i)]
variable [∀ i, Nonempty (D i)] {H : ι → Type} [∀ i, Finite (H i)]
variable [∀ i, Nonempty (H i)] {Γ : Ctx L D} {Δ : Ctx L H}


section
variable [∀ i, Finite (X i)] [∀ i, Nonempty (X i)]
variable [∀ i, Finite (Y i)] [∀ i, AddCommGroup (Y i)]
@[no_expose] def Probe.read (P : Probe L I Y) (f : ∀ i, X i → Y i) : Read L A :=
  Read.mk A ⟨_,P.rep,f⟩

namespace World
variable {x : W.Val X}
theorem sees_read {f} (hf : ∀ᶠ i in u, (A i).Typed I <| f i) {P : Probe L I Y} :
    W.Sees (P.read f : Read L A) x ↔
      W.Assigns A x ∧ W.Has P fun i w => f i <| x i w := by
  simpa only [Probe.read, sees_mk, has_iff] using and_congr_right fun hx => (and_iff_right
      (hx.typed hf)).symm
end World

theorem Probe.read_mk (p : Raw L Y) {f} (hf : ∀ᶠ i in u, (A i).Typed I <| f i) :
    (mk I p).read f = Read.mk A ⟨_,p,f⟩ := Read.ext fun _ _ hx => by
    rw [World.sees_read hf, World.has_mk, World.sees_mk, and_iff_right <| hx.typed hf]
end

namespace Probe
open World
variable [∀ i, Finite (Y i)] [∀ i, AddCommGroup (Y i)]
theorem cost_read_id (P : Probe L I Y) :
    (P.read fun _ => id : Read L fun i => Env.atom I _).cost =
      P.defect (tap 0) := by
  rw [Read.cost, read, Ctx.eval_mk <| Ctx.assigns_base ..]
  simpa using! defect_mk_tap I P.rep 0 |>.symm

variable [∀ i, Finite (X i)] [∀ i, Nonempty (X i)]
variable {f : ∀ i, X i → Y i}
    (hf : ∀ᶠ i in u, (A i).Typed I (f i))

include hf
/-- Defect bound. -/
theorem read_ub (P Q : Probe L I Y) : (P.read f : Read L A).UB (Q.read f) (P.defect Q) :=
    fun D _ _ Γ x hx => by
  rw [read, read, Ctx.eval_mk hx, Ctx.eval_mk hx]
  refine Ctx.charge_le_add hx fun D' _ _ Δ y hy hq => ?_
  simpa only [mk_rep, mk_rep] using (Ctx.inc_le_defect (P := P.rep) (Q := Q.rep) (hy.typed hf) hq)

theorem read_mono {P Q : Probe L I Y} (h : P ≤ Q) : (P.read f : Read L A) ≤ Q.read f := by
  simpa only [Read.le_iff_ub_zero, ← defect_eq_zero.mpr h] using read_ub hf ..

section
variable (P Q : Probe L I Y) (a : Plane)
theorem read_sup : ((P ⊔ Q).read f : Read L A) = P.read f ⊔ Q.read f :=
  Read.ext fun _ _ hx => by simp [sees_read hf, hx]
theorem read_tap : ((tap a : Probe L I Y).read f : Read L A) = Read.tap a f :=
  Read.ext fun _ _ hx => by simp [sees_read hf, sees_tap, has_tap, hx.typed hf]
end
theorem read_congr {g} (h : ∀ᶠ i in u, f i = g i) (P : Probe L I Y) :
    (P.read f : Read L A) = P.read g := Read.ext fun _ _ hx => by
      simp [sees_read hf, sees_read <| by filter_upwards [hf,h] with i hi ki using ki ▸ hi, hx,
        true_and]
      constructor <;> exact fun k => k.congr <| h.mono fun _ hi => by rw [hi]

theorem read_ub_bot (P : Probe L I Y) : (P.read f : Read _ A).UB ⊥ (P.defect (tap 0)) := by
  simpa [read_tap hf] using read_ub hf P (tap 0)
end Probe

namespace Read
variable [∀ i, Finite (X i)] [∀ i, Nonempty (X i)] {t : ℝ}
theorem interp_read_shift [∀ i, Finite <| Y i] [∀ i, AddCommGroup <| Y i]
    {f} (hf : ∀ᶠ i in u, (A i).Typed I <| f i)
    (P : Probe L I Y) (h : c = (1 - t) • a + t • b) :
    Interp t (P.shift a |>.read f : Read L A)
      (P.shift b |>.read f) <| P.shift c |>.read f := by
  simpa [Probe.shift, Probe.shiftSeq, Probe.read_mk _ hf] using by
    refine Blend.interp ⟨_, _, _, _,
      _, rfl, rfl, rfl, ?_, ?_⟩
    subst c
    exact .of_forall fun i => Body.Slide.refl _ |>.shift ..
    simpa [Raw.seed_shift] using Ctx.price_shift_mix _ h

variable [∀ i, Finite (Y i)]
variable [∀ i, Nonempty (Y i)] {f : ∀ i, Y i → X i}
variable (hf : ∀ᶠ i in u, (B i).Local (A i) (f i))

include hf
theorem comap_read [∀ i, Finite <| Z i] [∀ i, AddCommGroup <| Z i]
    {g} (hg : ∀ᶠ i in u, (A i).Typed I <| g i) (P : Probe L I Z) :
    ((P.read g : Read L A).comap f : Read L B) =
      P.read fun i y => g i <| f i y := by
  have h : ∀ᶠ i in u, (B i).Typed I (fun y => g i (f i y)) := by
    filter_upwards [hg,hf] with i hi ki using hi.comp ki
  exact ext fun _ _ hx => by
    simp [World.sees_comap hf, World.sees_read hg, World.sees_read h, hx, hx.map hf]
end Read

namespace Probe
variable [∀ i, Finite (X i)]
variable [∀ i, AddCommGroup (X i)] {b : ∀ i, Body (L.lab i) (X i)}

variable [∀ i, Finite (Y i)] [∀ i, Nonempty (Y i)] in
theorem realizes_read_ofBody (h : Valid _ b)
    {f} (hf : ∀ᶠ i in u, (B i).Typed I (f i)) :
    ((ofBody L I b).read f : Read L B).Realizes (fun i => (b i).comap (f i)) := by
  simpa only [← mk_ofBody h, read_mk _ hf] using Read.realizes_mk_ofBody ..
end Probe

namespace Read
variable {κ : Type} {v : Ultrafilter κ} {L : ι → Series v}
variable {X Y : ι → κ → Type} {A : ∀ i j, Env (X i j)}
variable [∀ i j, Finite (X i j)] [∀ i j, Nonempty (X i j)]

theorem pack_read [∀ i j, Finite (Y i j)] [∀ i j, AddCommGroup (Y i j)]
    (P : ∀ i, Probe (L i) I (Y i)) {f : ∀ i j, X i j → Y i j}
    (hf : ∀ᶠ i in u, ∀ᶠ j in v, (A i j).Typed I (f i j)) :
    pack u (fun i => ((P i).read (f i) : Read (L i) (A i))) =
      (Probe.pack u P).read (fun z => f z.1 z.2) := by
  rw [Probe.pack, Probe.read_mk _ ((eventually_tensor ..).mpr hf)]
  exact pack_eq_mk (p := fun i => ⟨_,(P i).rep,f i⟩) _ (.of_forall fun _ => rfl)
end Read
end OAI.NumberTheory.Beal.ProbeCalculus
