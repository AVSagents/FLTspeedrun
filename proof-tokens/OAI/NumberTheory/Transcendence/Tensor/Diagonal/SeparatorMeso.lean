import OAI.NumberTheory.Transcendence.Tensor.Diagonal.DSLArithmetic
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.MesoSpec
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorConstruction
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bound
-- Revised for ShortFLT9, adapted from OpenAI.

/-! # Bit costs of reading and testing separator labels

Carry the length bound along with each encoded value. This lets the ordinary
DSL infer the total cost of a test directly from its constituents.
-/
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
namespace Graded
structure Source σ where
  scale : Scale
  inputs : Signals σ

variable {σ α β I}
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Graded.Source.gradedQuery («S» :
    Source σ) := Test S.scale.mesoWidth S.inputs
structure Access («S» : Source σ) n (c : Codec α) x  where
  len : c.len ≤ n
  easy : c.Easy S.scale.mesoWidth S.inputs n x

structure Amount («S» : Source σ) n (x : σ → ℕ)  where
  bound : Q s x s ≤ eK n
  digits : NDigits S.scale.mesoWidth S.inputs n x

variable {«S» : Source σ} {n m l : ℕ} {«P» : σ → Prop}
  {c : Codec α} {d : Codec β}
namespace Access
variable {x y}
theorem mono : Access «S» n c x → n
    ≤ m → Access «S» m c x := μ h le mk F h.len.trans le h.easy.mono le
theorem prod {z}: Access «S» n c x → Access «S» m d z → Access «S» B n m F c.prod d ν s (x s,z s) :=
  by
  intro h g
  constructor
  simp; exact Nat.add_le_add h.len g.len
  exact (h.easy.mono <| by omega).prod <| g.easy.mono <| by omega

section
variable {z } (h : Access «S» n F c.prod d z)
include h
theorem fst : Access «S» n c (z · |>.1) :=
  mk F (by simp : _ ≤ V c.prod d len).trans h.len h.easy.fst
theorem snd : Access «S» n d (z · |>.2) :=
  mk F (by simp : _ ≤ V c.prod d len).trans h.len h.easy.snd
end
theorem get [Finite I] {z } (h : Access «S» n F Function.Each.codecPi c z) (i : I) :
    Access «S» n c (z · i) := by
  use le_trans J h.len, h.easy.apply i
  exact Nat.card_le_card_of_injective (.«mk» i ·) names _ _ he congrArg (·.2) he

def eq (h : Access «S» n c x) (g : Access «S» m c y) :=
  V h.easy.eq g.easy mono F h.len.mul_le_mul_right _

-- 22
theorem val {«k»} {x } : Access «S» n F Nat.codecFin «k» x → Amount «S» n (x · |>.val) := by
  intro h
  have := h.len
  simp [Codec.len_fin, Nat.clog_le_iff_le_pow] at this
  use by omega, Codec.easy_fin_iff.mp h.easy
end Access

namespace Amount
variable {x y}
theorem mono : Amount «S» n x → n ≤ m → Amount «S» m x := μ h le ⟨ν s h.bound s R
    le.pow_le_pow_right <| by decide, h.digits.cast.mono le⟩

-- 29
theorem scale (h : Amount «S» n x) {«k» } : «k» ≤ eK m → Amount «S» M B B m n  2 B B 0 n   M 3 B B
    m n  2 («k» * x ·) := by
  intro hk
  have bd s : «k» * x s ≤ eK B m n
  simpa  [pow_add] using Nat.mul_le_mul hk <| h.bound s
  use ν s bd s R Nat.pow_le_pow_right (by decide) <| by grind, J
  simpa [NDigits] using (Int.digitsConst («k»:=0) «k»).mul h.digits.cast B m n <| by grind

variable (h : Amount «S» n x) (g : Amount «S» m y)
include h g
theorem add :
    Amount «S» M B u B n m   2 B B n m  2 ν s x s + y s := by
  have bd s : x s + y s ≤ eK u B n m
  rw [pow_succ, mul_two]
  exact Nat.add_le_add F V h.mono Res Nat.le_add_right bound s <| (g.mono Res
      Nat.le_add_left).bound s
  use ν s bd s R Nat.pow_le_pow_right (by decide) <| by grind, J
  simpa [NDigits] using h.digits.cast.add g.digits.cast u B n m <| by grind

def lt :=
  h.digits.lt g.digits B n m (h.mono <| by omega).bound (g.mono <| by omega).bound
-- 34
theorem le :
    «S».gradedQuery u M B B n m  3 B B n m  3 ν s x s ≤ y s :=
  Nat.add_comm n m ▸ g.lt h |>.not.congr k not_lt

theorem eq : «S».gradedQuery M B B n m  2 B B n m  2 ν s x s = y s := by
  simpa using h.digits.cast.eq g.digits.cast B n m (by simpa using (h.mono <| by omega).bound) <|
      by simpa using (g.mono <| by omega).bound
end Amount
end Graded

/-!
## The separator tests in the DSL

They involve only bounded scans and arithmetic on unsigned quantities. We
assume (very generous) budgets; see `room` hypotheses in the final results
here.
-/

namespace Separator.Fast
open Graded
variable {«M» «Q» t σ} {«S» : Source σ}
abbrev port := Nat.codecFin 4
structure Info «S» n {α } c (e : σ → Env α)  where
  self : Access «S» n c (e · |>.self)
  nbr i : Access «S» n c ν s e s |>.nbr i |>.1
  side i : Access «S» n port ν s e s |>.nbr i |>.2

set_option exponentiation.threshold 6000
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.fastCost (s : Scale) n := s.B <|
    10^ B 24 n
local notation "K" => Scale.fastCost S.scale
section
variable («M»)
/-- Codec for sum labels. -/
abbrev _root_.Nat.fastLabel := Nat.codecFin «M» |>.prod port
abbrev _root_.Nat.sumRow : Codec V Nat.roundSums «M» alphabet :=
  let := Nat.codecFin _
  «M».fastLabel.prod F this.prod this

abbrev _root_.Nat.fastHeader : Codec <| Nat.roundHeader «M» :=
  «M».codecFin.prod F V Nat.codecFin _ prod w V Nat.codecFin _ prod Function.Each.codecPi
      «M».codecFin

abbrev _root_.Nat.fastRound : Codec <| Nat.roundLabel «M» :=
  «M».fastHeader.prod F Function.Each.codecPi «M».sumRow
abbrev _root_.Nat.roundInput := V Nat.codecFin «M» prod F «M».codecFin.prod «M».fastRound
abbrev _root_.Nat.fastAlphabet t : Codec <| Nat.separatorLabel «M» t :=
  V Function.Each.codecPi «M».codecFin prod F Function.Each.codecPi «M».fastRound

abbrev _root_.Nat.fastInput t := V Nat.codecFin «M» prod F «M».fastAlphabet t
end

abbrev addPair n := B u B n n   2*B B n n  2

/-! ## Tree checks  -/

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Port.port_const (i : Port) : Access
    «S» 2 port i := mk Codec.len_port.le .const _

/-! ## Header stats and checks  -/

/-! ## Iteration  -/

theorem test {e} : Info «S» F K 9 G Nat.fastInput «M» t e → 1024*«Q» ≤ 2 ^ K 0 → t ≤ K 0 →
    «S».gradedQuery F K 34 ν «u» Separator.Test «Q» <| e «u» :=
  by
  intro h room time
  have zero : Amount «S» 1 k 0 := mk (by tauto) Int.digitsConst _
  have one : Amount «S» 1 k 1 := mk (by tauto) Int.digitsConst _
  have pick {n m x «P»} [DecidablePred
      «P»] : «S».gradedQuery n «P» → Amount «S» m x → Amount «S» u B B n m 1 ν s if «P» s then x s
          else 0
  intro h g
  constructor
  intro s
  split
  exact (g.mono <| by omega).bound s
  simp
  apply X h.digitsIte g.digits.cast zero.digits.cast congr
  simp
  have ad {n} {x : Port → σ → ℕ} (h : Q i Amount «S» n <| x i) :
    Amount «S» w addPair addPair n (S i x i ·)
  simpa [Fin.sum_univ_four,add_assoc <| x .. + x ..] using V V h 0 add F h 1 add w V h 2 add h 3
  have aux {e } (h : Info «S» F K 14 «M».sumRow e)
    {r : σ → Bool} (hr : «S».gradedQuery F K 14 (r · = true)) {«w»} : Amount «S» F K 24 «w» →
        «S».gradedQuery F K 28 ν s Nat.roundSums «M» |>.test F e s F r s <| «w» s
  have auxLemma : «S».gradedQuery F K 23 _

  have up i := h.nbr i |>.fst.fst.val.add <| one

  have:= Diagonal.Test.all ν i V V h.self.fst.snd.easy.eq_const i mono F
      h.self.fst.snd.len.mul_le_mul_right _ imp w h.self.fst.fst.val.eq up i
  have chosen': «S».gradedQuery F K 18 ν s (e s).self.1.1.val = ((e s).nbr (e
      s).self.1.2).1.1.1.val + 1 := by
    refine this.mono (by simp ; diag_bound S.scale) |>.congr J
    grind
  have := Diagonal.Test.all ν i V h.self.fst.fst.val.eq F up i imp F h.self.fst.snd.val.le
      i.port_const.val
  exact V (Diagonal.Test.all ν i h.self.fst.fst.val.le F up
      i).and F V hr.imp F V h.self.fst.fst.val.eq zero and w V h.self.fst.snd.easy.eq_const 0 mono
          h.self.fst.snd.len.mul_le_mul_right _ and w ((hr.not.congr <| by
            simp : «S».gradedQuery _ (r · = false))).imp chosen'.and this mono <| by
    simp
    diag_bound S.scale
  intro hw
  have read i : Amount «S» F K 18 ..
  have := h.nbr i |>.fst
  apply pick w (this.fst.val.eq zero).not.and V h.side i eq this.snd (h.nbr
      i).snd.fst.val |>.mono
  diag_bound S.scale
  apply (V auxLemma.and F h.self.snd.fst.val.eq w
      hw.add ad read and w V hr.imp F h.self.snd.snd.val.eq h.self.snd.fst.val and
      Diagonal.Test.all ν i h.self.snd.snd.eq (h.nbr i).snd.snd).mono
  simp
  diag_bound S.scale

  have load {a} (h : Access «S» F K 12 F Nat.fastHeader «M» a) : Amount «S» F K 14 ..
  apply h.snd.snd.fst.val.scale (by omega : «Q» ≤ 2 ^ K 0) |>.add h.snd.fst.val |>.mono
  diag_bound S.scale

  have auxLemma {e} (h : Info «S» F K 11 «M».roundInput
      e) : «S».gradedQuery F K 31 ν «u» Round.Test «Q» <| e «u»
  let e₁ := ν «u» e «u» |>.map ν r (r.2.1,r.2.2.1)
  have info : Info «S» F K 12 _ e₁ :=
    ⟨h.self.snd.fst.prod h.self.snd.snd.fst |>.mono <| by diag_bound S.scale,
      ν t by
    apply h.nbr t |>.snd.fst.prod V h.nbr t snd.snd.fst |>.mono
    diag_bound S.scale,
      ν t by
    apply h.side t |>.mono
    diag_bound S.scale⟩
  have weight s : Amount «S» F K 24 ν «u» Round.Stat.roundWeight «Q» F e₁ «u» s
  have h := info
  cases s
  apply one |>.mono
  diag_bound S.scale
  rename_i s
  have j t := h.nbr t |>.fst
  have chosen t := h.self.fst.eq F j t |>.not.and (by
    rcases s with _| («k»|(«k»|«k»))
    exact Diagonal.Test.const True
    apply j t |>.val.lt V h.self.snd.snd.snd.snd.get «k» val |>.mono
    diag_bound S.scale
    apply V V j t eq F h.self.snd.snd.snd.snd.get «k» mono
    diag_bound S.scale
    have la := load h.self.snd
    have := load V h.nbr t snd
    apply V V V j t eq F h.self.snd.snd.snd.snd.get «k» and F V V la.lt this or w V this.eq la
        and (j t).val.lt h.self.fst.val and w (V h.nbr t snd).fst.eq j t mono
    diag_bound S.scale : Source.gradedQuery «S» F K 19 ν «u» Fin.counts «Q» (e₁ «u»).self.1 (e₁
        «u»).self.2 ((e₁ «u»).nbr t).1.1 ((e₁ «u»).nbr t).1.2 s)
  apply (ad ν t pick F chosen t one).mono
  diag_bound S.scale

  have rows s : Info «S» F K 12 _
      ν «u» e «u» |>.map ν r (r.2.1, r.2.2.2 s) :=
    ⟨V h.self.snd.fst.prod F h.self.snd.snd.snd.get s mono <| by diag_bound S.scale,
      ν t by
    apply V V h.nbr t snd.fst.prod F V h.nbr t snd.snd.snd.get s mono
    diag_bound S.scale,
      info.side⟩
  have check : «S».gradedQuery F K 24 _

  have hz s := (rows s).self.snd.snd.snd.val
  have ok «k» := V load info.self.snd lt F V hz w some Round.eligible «k» scale room
  apply (V info.self.snd.snd.fst.val.eq F hz none and w V info.self.snd.snd.snd.fst.val.eq F hz F
      some none and
      (Diagonal.Test.all
      fun («k» : Trial) => (by
      have room : 1024 ≤ 2 ^ K 0
      diag_bound S.scale
      have idx := info.self.snd.snd.snd.fst.val.scale <| k.isLt.le.trans room
      have := info.self.snd.snd.snd.fst.val.eq <| zero
      apply V V this.imp F V info.self.snd.snd.snd.snd.get «k» eq info.self.fst and w this.not.imp
          V V V hz F some
          «k».less scale room
          le idx and w idx.lt V V hz F some «k».less add F hz F some «k».roundMass scale room mono
      diag_bound S.scale : Source.gradedQuery «S» F K 18 _)).and
          w V V Diagonal.Test.all (ok · |>.not) and F
              info.self.snd.fst.eq info.self.fst or Diagonal.Test.ex ν «k» V ok «k» and w V
                  info.self.snd.fst.eq F
              info.self.snd.snd.snd.snd.get «k» and Diagonal.Test.all ν l ok l |>.imp <|
                  Diagonal.Test.const
              («k»:=0) («k» ≤ l)).mono
  simp
  diag_bound S.scale
  apply V (Diagonal.Test.all ν t info.nbr t |>.fst.eq info.self.fst |>.imp <|
      info.self.snd.eq V info.nbr t snd).and F (Diagonal.Test.all ν s aux (by
        let := rows s
        have next i : Access «S» F K 14 .. :=
          let g := (this.nbr i).snd.prod <| this.side i
          let d := (this.nbr i).fst.eq info.self.fst
          ⟨g.len.trans <| by diag_bound S.scale,
            (g.easy.ite d (this.self.snd.prod i.port_const).easy).mono <| by diag_bound S.scale⟩
        use this.self.snd.mono <| by diag_bound S.scale,ν i V next i fst,ν i V next i snd) ((V
            h.self.fst.eq h.self.snd.fst mono <| by diag_bound S.scale).congr
        <| by simp : «S».gradedQuery _ ν «u» decide ((e «u»).self.1 = (e «u»).self.2.1) = true) F
            weight s).and check mono
  simp
  diag_bound S.scale
  have rd i : Info «S» F K 11 _
      ν «u» V e «u» map ν r (r.1, r.2.1 i.castSucc, r.2.2 i) :=
    ⟨V h.self.fst.prod w V h.self.snd.fst.get i.castSucc prod h.self.snd.snd.get i mono
      <| by diag_bound S.scale,
      ν j by
    apply h.nbr j |>.fst.prod w V (h.nbr j).snd.fst.get i.castSucc prod (h.nbr
        j).snd.snd.get i |>.mono
    diag_bound S.scale,
      ν j by
    apply V h.side j mono
    diag_bound S.scale⟩
  apply (V V h.self.snd.fst.get 0 eq h.self.fst and <| Diagonal.Test.all
    ν i V auxLemma F rd i and
      <| V h.self.snd.fst.get i.succ eq (h.self.snd.snd.get i).fst.fst).mono
  simp
  diag_bound S.scale [time]

/-!
## Mesoscopic separator

Apply the local separator scheme at an intermediate scale, with a cheap
test. Combined with the bounded-scale scheme this supports two-stage
diagonalization.
-/

theorem meso s : Nonempty <| MesoScheme s := by
  let «M» := s.mesoNames
  let t := 4096 * (10^905 * s.T)
  let localVal := 2 ^ s.fastCost 0
  have room : u M 4 «M»  ≤ localVal
  diag_bound s
  have time : u t ≤ s.fastCost 0
  diag_bound s
  have fin m (hk : m ≤ localVal) : m.codecFin.Fast s.mesoWidth F s.fastCost 1
  apply Codec.fast_fin m |>.mono
  diag_bound s [(Nat.clog_le_iff_le_pow <| by decide).mpr hk]
  have name := fin «M» <| by omega
  have : V «M».fastAlphabet t Fast s.mesoWidth F s.fastCost 8
  have := fin u M «M» 4 <| by omega
  apply ((Codec.Fast.pi k name).prod <| Codec.Fast.pi k V name.prod w (fin _ <| by
    omega).prod X fin _ room prod (Codec.Fast.pi k name) prod <| Codec.Fast.pi k name.prod
      Codec.fast_port |>.prod <| this.prod this).mono
  simp
  diag_bound s
  refine .intro ⟨LE.le.separatorScheme «M» _ _ (by diag_bound s) (by diag_bound s)
      (by diag_bound s : 1025 ^ t *
    u M (s.B <| 10^902) 4 ≤ s.mesoSize), _, this.mono <| by diag_bound s, J, J⟩
  exact Codec.easyId Res Nat.fastAlphabet |>.fst.apply _
  let src := «M».fastInput t |>.env.src
  have easy : Nat.fastInput .. |>.env.Easy s.mesoWidth src F s.fastCost 9 id := Codec.easyId _
  have := (name.prod this |>.mono (k' := Scale.fastCost s 9) <| by diag_bound s).len_le
  apply test (⟨.«mk» this easy.self,ν i mk this easy.nbr i |>.fst,ν i ⟨Codec.len_port.le.trans
      <| by diag_bound s,easy.nbr i |>.snd⟩⟩: Info ⟨s,src⟩ ..) (by
      diag_bound s) F Nat.le_of_lt time |>.mono
  diag_bound s
end Separator.Fast

