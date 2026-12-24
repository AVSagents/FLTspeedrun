import OAI.M41
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Initial polygon

A patch gives a polygon, with strands imposing edge matches and
leg signals. Vertex sites may overlap terminal sites; this only helps
locality. We use s ≤ 4K and a polygon of 4K sites.
-/

noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
namespace Patch
section
variable {N «w» «X»}
def _root_.Nat.patchHit (i p : ℕ)  := if i = p then 1 else 0

variable {I : Type}

variable {«V»} [Finite «V»] {s K}

end

/-!
## From bounded integer tests to an exact patch

Average products of Fejér kernels over a complete period to find
simultaneous modular approximations. Round the coefficients only once,
after all crossings have been resolved. Both the error and the modular
carry have bounded height and can be decoded at the two edges.
-/
open Finset
  ComplexConjugate Real Classical
variable {«X» I «G» : Type} [Fintype «X»] [Fintype I] [Fintype «G»]
def _root_.Real.patchPhase (t : ℝ) := Complex.exp <| t * (2 * ↑π * Complex.I)

/-- Unnormalized Fejér kernel for a phase measured in turns. -/
def _root_.Nat.patchKer «T» t   := ‖∑ i ∈ range «T», Real.patchPhase t ^ i‖^2

variable {K «M» L H «w» s «B»}
theorem Polygon.Spans.digits {«P»: Polygon M 4 K ..}: P.Spans B B M 8 K M 2 B L H 3 cap «w» 2
    «B»→P.Small K →
    s≤4*K → OVal «w» → u B «B» M 2 K*«w»+2≤«M»*«w» → ∃ (I: Type) (_: Fintype I) (v: I → Nat.Bdy ..
        → ℤ)
    (y z : «w».Bdy s → ℤ),
      Fintype.card I ≤ eK  cap «w» 2 ∧
      (Q i Thin F v i M 100 «w» <| List.ofFn id) ∧
      (Q i Q x |v i x| ≤ eK  M B B L H  «M» «w») ∧
      (Q x |y x| ≤ eK  M «M» «w») ∧ (Q x |z x| ≤ eK  M «M» «w») ∧
      Q x eK  M L «w» * P.eval x = S i v i x + y x + eK  M B L H «w» * z x := by
  have pa x y : Real.patchPhase B x y = x.patchPhase * y.patchPhase
  simp [Real.patchPhase, add_mul, Complex.exp_add]
  have pn x (n : ℕ) : Real.patchPhase M n x = x.patchPhase ^ n
  simp [Real.patchPhase,mul_assoc,Complex.exp_nat_mul]
  have near (x : ℝ) : |x - round x| ≤ ‖x.patchPhase - 1‖
  rw [(by
    let := 2 * ↑π * Complex.I
    rw [show Complex.I * (2 * π * C x F round x : ) =
        x * this - round x * this by push_cast; ring,
      Complex.exp_sub,Complex.exp_int_mul_two_pi_mul_I,div_one]
    rfl : Real.patchPhase x = Complex.exp M Complex.I _),
      Complex.norm_exp_I_mul_ofReal_sub_one, Real.norm_eq_abs, abs_mul]
  refine le_trans J <| mul_le_mul_of_nonneg_left F Real.mul_abs_le_abs_sin J F abs_nonneg _
  rw [abs_div, abs_mul, abs_of_pos (by positivity : OVal T 2 ℝ * π)]
  field_simp
  linarith [abs_nonneg <| x - round x]
  rw [abs_div, abs_mul, abs_of_pos <| by positivity]
  nlinarith [abs_sub_round x, Real.pi_pos]
  rintro ⟨I,_,t,hc,ht,hb,test⟩ hp hs _ _
  let localVal' := L+H
  let q := localVal'*«w»
  let m := u B «B»  M 2 K*«w»
  let «Q» := eK q
  let «T» := eK  M B B M 8 K   M 2 localVal'   3 «w»
  have size x : S i |T G t i x ℝ| ≤ eK m
  norm_cast
  apply (Finset.sum_le_sum μ i _ hb ..).trans
  simp
  exact_mod_cast hc.mul_le_mul_right _ R by
    rw [← pow_add]
    apply Nat.pow_le_pow_right <| by decide
    grind
  have target x : |T F P.eval x ℝ| ≤ eK m
  exact_mod_cast hp.sum_bound _ x R pow_le_pow_right₀ (by decide) <| by
      grind
  have four : T 4 ℝ = eK 2 := by norm_num
  let r := eK M L «w»
  have hr : r ≤ «Q»
  apply Nat.pow_le_pow_right
  decide
  grind
  have hm : 1 ≤ T 2 ℝ ^m := one_le_pow₀ <| by norm_num
  have weight : 4 * Fintype.card (Nat.Bdy «w» s) * T «Q» ℝ ^2 < «T» := by
    unfold «T»  «Q»
    rw [card_bdy]
    push_cast
    rw [four, ← pow_mul, ← pow_add, ← pow_add]
    apply pow_lt_pow_right₀ <| by norm_num
    unfold q
    nlinarith [hs.mul_le_mul_right «w»]
  have auxLemma (f : I → ℝ) :
    Real.patchPhase (S x f x) = ∏ x, Real.patchPhase F f x
  simp [Real.patchPhase,Complex.exp_sum,Finset.sum_mul]
  let «F» := (Nat.Bdy «w» s) → Set.Icc (- T «T» ℤ) «T»
  let freq (p : I × «F») := (S x F p.2 x * t p.1 x).natAbs
  let N := univ.sup freq + 1
  let L (c : I → N.Fin) x := r * P.eval x / «Q» - S i T F c i ℝ / N * t i x
  have hp : OVal N := Nat.succ_pos _
  have corr (f : Nat.Bdy «w» s → ℤ) (hf : Q x |f x| ≤ «T») : Z S c (Real.patchPhase S x f x * L c
      x).re := by
    let a i := S x f x * t i x
    let := S x f x * P.eval x
    have expand c : S x f x * L c x =
        r * this/«Q» + S i F c i * (- T F a i ℝ / N)
    simp [L,a,this,Finset.sum_div,mul_sum,
      neg_div,← Finset.sum_neg_distrib,mul_sub,sum_sub_distrib, mul_div_assoc]
    rw [Finset.sum_comm ..]
    simp
    grind
    simp only [← Complex.re_sum,expand, pa,auxLemma ,pn,
      ← mul_sum, ← Fintype.prod_sum fun i T j F Fin N =>
        Real.patchPhase (-a i / N) ^ j.val]
    by_cases h : Q i a i = 0
    have : this = 0 := test f hf h
    simp [this,h,Real.patchPhase]
    norm_cast
    simp
    push Not at h
    let mk i hi := h
    have ha : V a i natAbs<N:= Nat.lt_succ_of_le <| le_sup (f:=freq) <| mem_univ
        (i,(ν x ⟨_,abs_le.mp <| hf x⟩: «F»))
    rw [prod_eq_zero F mem_univ i J]
    simp
    generalize a i = a at ha hi ⊢
    let := - T a ℝ / N
    rw [Fin.sum_univ_eq_sum_range _]
    apply mul_eq_zero.mp .. |>.resolve_right (by
      intro h
      have hn := near this
      rw [h,norm_zero,abs_nonpos_iff] at hn
      have ne : this ≠ 0 := by simp [this,hi,hp.ne']
      have : |this| < 1
      simpa [this, abs_div, div_lt_one (by positivity : OVal T N ℝ)] using Nat.cast_lt (α:=ℝ).mpr ha
      rw [sub_eq_zero.mp hn] at this ne
      have  := by exact_mod_cast this
      apply ne
      simp_all : Real.patchPhase this - 1 ≠ 0)
    rw [geom_sum_mul, ← pn, show N * this = -a by grind, sub_eq_zero]
    simpa [Real.patchPhase] using Complex.exp_int_mul_two_pi_mul_I <| -a
  obtain ⟨c,hclose⟩ : E c Q x ‖Real.patchPhase G L c x - 1‖ ≤ («Q»:ℝ)⁻¹ := by
    let «X» := Nat.Bdy «w» s
    have auxLemma' «T» t : Nat.patchKer «T» t * ‖t.patchPhase - 1‖ ^ 2 ≤ 4
    rw [Nat.patchKer, ← mul_pow, ← norm_mul, geom_sum_mul]
    refine le_trans (pow_le_pow_left₀ (norm_nonneg _) (norm_sub_le ..) _) J
    norm_num [norm_pow, Real.patchPhase, Complex.norm_exp]
    have auxLemma «T» t «u» :
      «T».patchKer t * «u».patchPhase.re =
      ∑ i ∈ «T».range, ∑ j ∈ range «T», V Real.patchPhase B «u» M C i j t re
    have auxLemma x : Real.patchPhase (-x) = conj x.patchPhase
    simp [Real.patchPhase, ← Complex.exp_conj,map_ofNat]
    rw [Nat.patchKer, Complex.sq_norm]
    simp  [← Complex.re_sum, sub_mul]
    simp only [sub_eq_add_neg, pa, auxLemma, pn, ← Finset.mul_sum, ← Finset.sum_mul, ←
      map_sum, Complex.mul_conj]
    simp [ mul_comm]
    let p s c := ∏ x ∈ s, «T».patchKer G L c x
    let m s (f : «X» → ℤ) := S c p s c * (Real.patchPhase S x f x * L c x).re
    let ok s := Q f (Q x |f x| ≤ T «T» ℤ) → (Local x s f x = 0) → Z m s f
    have step s (hs : ok s) x (hx )
        f (hf : Q x |f x| ≤ T «T» ℤ) (hz : Local y G insert x s f y = 0) :
        «T» * m s f ≤ m G insert x s f
    let g i j y := f y + if y=x then i-j else 0
    rw [(by
      conv_rhs =>
        enter [2, i]; rw [Finset.sum_comm]
      rw [Finset.sum_comm ]
      apply rfl.sum_congr
      intro c _
      unfold p
      rw [prod_insert hx, mul_comm Res Nat.patchKer _, mul_assoc,auxLemma]
      simp [«X»,mul_sum,g,add_mul,sum_add_distrib,ite_mul] : m
          Res insert f = ∑ i ∈ range «T»,∑ j ∈ range «T»,m s G g i j),← nsmul_eq_mul,← card_range
              «T»,
            ← sum_const, card_range]
    apply sum_le_sum
    intro i hi
    exact le_trans (by simp [g]) <| hi.single_le_sum <| by
      refine μ j hj hs _ (ν y J) μ y hy J
      grind
      grind
    have good s : ok s
    induction s using Finset.induction_on
    intro f hf _
    simpa [m,p] using corr f hf
    rename_i x s hx ih
    intro f hf hz
    exact le_trans G mul_nonneg F Nat.cast_nonneg _ (ih f hf μ y hy hz _
        hy.mem_insert_of_mem) <| step s ih x hx f hf hz
    have growth s x (hx )  := by
      simpa [m,Real.patchPhase] using step s F good s x hx 0  <| by simp
    have  := weight.lt_of_le_of_lt <| by positivity
    have pos s : OVal S c p s c
    induction s using Finset.induction_on
    simp [p] <;> positivity
    rename_i x s hx ih
    exact this.mul_pos ih R growth s x hx
    by_contra! bad
    have h c : p univ c ≤ 4 * «Q»^2 * S x p F univ.erase x c
    let mk x hx := bad c
    have pw x : Z p F univ.erase x c := prod_nonneg k k sq_nonneg _
    apply le_trans _ <| mul_le_mul_of_nonneg_left
      G single_le_sum (by tauto) F mem_univ x <| by positivity
    exact P mul_prod_erase F mem_univ _ |>.symm.trans_le G mul_le_mul_of_nonneg_right (by
      have := mul_le_mul_of_nonneg_left W pow_le_pow_left₀ (by positivity) hx.le 2 (show Z
          «T».patchKer _ from sq_nonneg _) R auxLemma' ..
      rwa [inv_pow, mul_inv_le_iff₀ <| by positivity] at this) F pw x
    have := mul_le_mul_of_nonneg_left (sum_le_sum (s:=univ) μ c _ h c) this.le
    rw [← mul_sum, sum_comm ..,
      mul_left_comm, mul_sum (s := T univ F Finset «X») ] at this
    refine not_le.mpr G mul_lt_mul_of_pos_right weight F pos univ <| this.trans J
    apply (mul_le_mul_of_nonneg_left (sum_le_sum μ x _ by
      simpa using growth _ x <| by simp) <| by positivity).trans_eq
    simp [«X»]
    ring
  have hQ : OVal T «Q» ℝ := by positivity
  let d i  := T F c i ℝ / N
  have sm x (f : I → ℝ) (h : Q i Z f i) (g : Q i f i ≤ 1) : |S i f i * t i x| ≤ eK m
  refine abs_sum_le_sum_abs .. R sum_le_sum (μ i _ J) R size x
  rw [abs_mul,abs_of_nonneg F h i]
  exact mul_le_of_le_one_left F abs_nonneg _ F g i
  have hd i : Z d i
  positivity
  have hu i : d i ≤ 1 := by
    apply (div_le_one <| by positivity).mpr
    simp
  let b i := ⌊«Q» * d i⌋
  let z x := round G L c x
  have hbi i : |b i| ≤ T «Q» ℤ
  unfold b
  rw [abs_of_nonneg <| Int.floor_nonneg.mpr <| by positivity]
  simpa using Int.floor_le_floor <| mul_le_of_le_one_right hQ.le F hu i
  have hz x : |T F z x ℝ| ≤ 4*eK m
  have hL : |L ..| ≤ eK m + eK m := abs_sub .. R add_le_add (by
    rw [abs_div, abs_of_pos hQ, div_le_iff₀ hQ,
      mul_comm eK m, abs_mul]
    gcongr
    all_goals simp_all) (sm x d hd hu)
  have := abs_sub_round G L c x
  grind
  have hy x : |T r ℝ * P.eval x - S i T F b i ℝ * t i x - «Q» * z x| ≤ 4*eK m := by
    have h := mul_le_mul_of_nonneg_left w V near _ trans hclose x hQ.le
    have := hQ.ne'
    rw [mul_inv_cancel₀ this] at h
    refine le_trans J <| h.add_le_add (sm x (ν i Int.fract M «Q» F d i) (k Int.fract_nonneg _) k V
        Int.fract_lt_one _ le) R show 1+eK m ≤ 4*eK m by linarith
    rw [← abs_of_pos <| hQ, ← abs_mul]
    refine le_trans F le_of_eq J Res abs_add_le
    congr 1
    simp only [L,Int.fract,sub_mul,sum_sub_distrib,mul_assoc,← mul_sum,mul_sub,
      mul_div_cancel₀ _ <| this, abs_of_pos <| hQ]
    ring
  let y x := r * P.eval x - S i b i * t i x - eK q * z x
  have : 4 * T 2 ℝ ^m ≤ eK  M «M» «w»
  rw [four,←pow_add]
  apply pow_le_pow_right₀ <| by norm_num
  omega
  refine ⟨I, inferInstance, μ i x b i * t i x, y, z, hc, J, J,
    ν x by exact_mod_cast hy x R this,
    ν x by exact_mod_cast hz x R this, J⟩
  intro i
  let mk a receipt D hD e := ht i
  use a, D, hD
  intro x «u»
  dsimp
  rw [e,Finset.mul_sum]
  simp [mul_assoc]
  intro i x
  rw [abs_mul,add_mul,pow_add]
  gcongr
  exact hbi i
  exact (hb ..).trans <| pow_le_pow_right₀ (by decide) <| by grind
  grind

end Patch

open Patch Filter
-- 29
-- 29
-- 29
open Finset in
theorem CrossingImpliesPatch.assemblyStep : CrossingImpliesPatch := by
  classical
  intro cross K
  obtain ⟨«B»,span⟩ := cross.straighten ..
  let := u B «B»  M 2 K
  let «M» := this+2
  use «M»
  constructor
  omega
  intro L H _ _
  filter_upwards [span _, eventually_ge_atTop 1,
    LT.lt.eventually_exp B B L H «M» 1 2 <|
        by decide, LT.lt.eventually_exp M 2 «M» 2 1 <| by decide]
    with «w» straighten hw hsize grow
  intro «V» _ hK «G» r hr s hs leg hinj _
  have hsK : s ≤ 4*K
  have := hinj.card_le_card_of_injective _
  grind [Nat.card_prod, Nat.card_fin]
  obtain ⟨«P»,hp,pe⟩ : ∃ «P» : Patch.Polygon M 4 K «w» s, P.Small K ∧
    Q x P.eval x = G.partition r leg x.patchEncode
  let := Fintype.ofFinite «V»
  let := Fintype.ofFinite Q v r v |>.state
  let pos v := Fintype.equivFin «V» v |>.val
  have posN v : pos v < 4*K
  apply Fintype.equivFin «V» v |>.isLt.trans_le
  rw [Fintype.card_eq_nat_card]
  omega
  let place := pos.onDart
  have place_inj : place.Injective :=
    Fin.val_injective.comp V Fintype.equivFin «V» injective |>.prodMap Function.injective_id
  let Ω := pos.spaceFamily (r · |>.state)
  let := «w».patchJoint s Ω
  have local_state v : «Local» _ fun z : this.el => z.2 v := k k k rfl
  let msg (d : Dart «V») a : «w».Msg :=
    (mk _ hr d.1 |>.fst a d.2, mk _ hr d.1 |>.snd a d.2)
  have hm d := local_state d.1 |>.post <| msg d
  have ht i : «Local» i.val fun z : this.el => z.1 i := k k k rfl
  let W₀ : Web M 4 K this := ⟨k ⟨0,k default,k default, k by simp, k by simp⟩⟩
  have ok₀ x : W₀.Ok x := k rfl
  have cost₀ f : W₀.cost f = 0
  simp [W₀,Web.cost,Web.d]
  let N := 4*K
  have aux {I : Type} («W» : Web N this) (s : Finset I)
    (f g : I → Dart ℕ) (hf : f.Injective) (hg : g.Injective)
    (hfN : Q i (f i).1 < N) (hgN : Q i (g i).1 < N)
    {a b : I → this.el → «w».Msg} (ha : Q i «Local» (f i).1 <| a i) (hb : Q i «Local» (g i).1 <| b
        i) :
    ∃ «V» : Web N this,
      (Q z V.Ok z ↔ W.Ok z ∧ Local i s Nat.Msg.patchSend G a i z = Nat.Msg.patchSend G b i z) ∧
      Q p V.cost F inc p ≤ W.cost F inc p + 16*«w»
  have auxLemma {f : I → Dart ℕ} (hf : f.Injective) s p :
    fee i  s Nat.patchHit p (f i).1 ≤ 4
  unfold Nat.patchHit
  simpa  using Fintype.card_le_of_injective _ (names i j e Subtype.ext <| hf <| Prod.ext
      F (Finset.mem_filter.mp i.property).2.symm.trans (Finset.mem_filter.mp j.property).2 e :
        Function.Injective fun i : s.filter _ => f i |>.2)
  let := «w»+«w»
  suffices ∃ «V» : Web ..,
      (Q z V.Ok z ↔ W.Ok z ∧ Local i s Nat.Msg.patchSend _ = Nat.Msg.patchSend _) ∧
      Q p V.cost _ =
        W.cost _ + this * fee i  s B Res Nat.patchHit Res Nat.patchHit by
    obtain ⟨«V»,ok,cost⟩ := this
    use «V», ok
    intro p
    rw [cost,Finset.sum_add_distrib, show 16*«w» = this*B 4 4 by omega]
    gcongr
    exact auxLemma hf s p
    exact auxLemma hg s p
  induction s using Finset.induction_on
  use «W»
  simp
  simp
  rename_i i _ hi ih
  · let receipt U ok cost := ih
    have aa := ha i |>.post Res pack
    have bb := hb i |>.post Res pack
    rcases le_total (f i).1 (g i).1 with h|h
    all_goals
      first
      | obtain ⟨D,q,c⟩ := U.add (e := .«mk» _ _ h F hgN i) ⟨_,_,_,aa,bb⟩
      | obtain ⟨D,q,c⟩ := U.add (e := .«mk» _ _ h F hfN i) ⟨_,_,_,bb,aa⟩
      refine ⟨D,ν z J,ν p J⟩
      simp [q,ok,Strand.Ok,send_inj.eq_iff,and_assoc,and_comm,and_left_comm,eq_comm]
      rw [c,cost,sum_insert hi]
      simp [inc,Nat.patchHit,this]
      ring
  let receipt W₁ ok₁ cost₁ := aux W₀ (Finset.univ.filter ν d d ∉ Set.range leg)
    _ place F place_inj.comp G.involutive.injective place_inj
    (by tauto) (k posN _)
    (ν d hm _) ν d hm d |>.post Prod.swap
  let receipt «W» ok cost := aux W₁ Finset.univ _ (·.val,0) F place_inj.comp hinj (names _ _ e
      Fin.ext <| congrArg Prod.fst e) (by tauto) (·.isLt.trans_le <| hsK) (ν i hm _)
      ht
  have matched (x : Nat.Bdy ..) y :
      W.Ok (x,y) ↔ G.Matched leg x.patchEncode F r.messages y
  let  := (x,y)
  change W.Ok this ↔ _
  simp [ok this,ok₁ this,ok₀ this,-Prod.forall,-Set.mem_range]
  use (by tauto), ν h .intro h.flip h.leg
  let g (this : this.el) := ∏ v, V r v wt F this.2 v
  refine ⟨.«mk» Ω «W» g <| by
    intro «S» this «u»
    rw [← Finset.prod_mul_distrib, ← Finset.prod_mul_distrib]
    exact rfl.prod_congr μ v _ local_state v |>.post _ |>.separable .., receipt J J J,
        ν x J⟩
  rw [Fintype.card_eq_nat_card]
  refine LocalRule.card_states hr R Nat.pow_le_pow_right (by decide) J
  simpa [mul_comm K] using hK.mul_le_mul_left _
  exact ν this LocalRule.abs_prod_wt hr this.2 R one_le_pow₀ <| by decide
  grind
  change (S y if W.Ok _ then g _ else 0) = _
  simp  [matched]
  exact G.partition_eq .. |>.symm
  obtain ⟨I,_,v,y,this,hc,ht,hv,hy,hz,dec⟩ :=
    straighten s hs hsK «P» hp |>.digits   hp hsK hw (by grind : this*«w»+2 ≤ «M»*«w»)
  have thin (τ : Nat.Bdy «w» s → ℤ) : Thin τ M M 2 «w» s <| List.ofFn id := by
    refine hs.thin_noncrossing (chord := False) (by simp [Function.Noncrossing]) le_rfl (by simp) k
        k k J
    apply card_bdy.le.spanned_of_small_family id
    intro x
    use (if · = x then 1 else 0)
    constructor
    grind
    simp
  let mk a receipt ha ea ey := thin y |>.expand (-(L*«w» : )) _ hy
  let mk b receipt hb eb ez := thin this |>.expand (H*«w» : ) _ hz
  choose t tw te et using ν i ht i |>.expand (-(L*«w» : )) _ <| hv i
  let «J» := I × Fin u M B B L H  «M» «w» ⊕ Fin u M «M» «w» ⊕ Fin u M «M» «w»
  let «u» : «J» → Piece s := Sum.elim (ν i t i.1 i.2) <| Sum.elim a b
  have hu j : V «u» j Bounds K «M» L H «w» ∧ V «u» j supported «w»
  · rcases j with ⟨i,d⟩|j|l
    all_goals
      simp only [«u»,Sum.elim_inl,Sum.elim_inr]
      first | have h := tw i d | have h := ha j | have h := hb l
      use ⟨J,J,(ν v h.1 v |>.mono <| by nlinarith),J⟩, h.2
      all_goals first | grind | exact k k ν v h.1 v |>.mono <| by omega
  let σ := Fintype.equivFin «J» |>.symm
  refine ⟨_, ν i «u» <| σ i, J, ν i hu _ |>.1, ν x J⟩
  simp [«J»]
  rw [Nat.div_one, mul_assoc] at grow
  have := Nat.mul_le_mul hc hsize
  rw [← pow_add] at this
  calc
    _ ≤ eK «w» + eK «w» := add_le_add (this.trans
      <| Nat.pow_le_pow_right (by decide) <| by omega) <| by omega
    _ = eK  u «w» := by omega
    _ ≤ _ := Nat.pow_le_pow_right (by decide) <| by omega
  by_cases hx : Q i Fits «w» <| x i
  let : Nat.Bdy .. := ν i (mk _ hx i |>.1, mk _ hx i |>.2)
  change T W G.partition r leg this.patchEncode ℝ = _
  rw [← pe]
  apply Eq.trans _ (σ.sum_comp ν i «u» i |>.term this).symm
  simp only [«J»,«u»,Fintype.sum_sum_type,Fintype.sum_prod_type,Sum.elim_inl,Sum.elim_inr,
    ← et,← ey,← ez,← Finset.mul_sum, zpow_neg,zpow_natCast]
  have := congrArg (Int.cast : ℤ → ℝ) <| dec this
  rw [add_mul L,pow_add] at this
  push_cast at this
  field_simp
  linarith
  have : G.partition r leg x = 0
  refine finsum_eq_zero_of_forall_eq_zero ν a ite_eq_right ν this hx ν i J
  rw [← this.leg]
  use hr _ |>.fst .., hr _ |>.snd ..
  simp [this, ν i hu i |>.2 x hx]
