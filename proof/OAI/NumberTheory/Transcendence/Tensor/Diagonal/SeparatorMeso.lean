module -- Revised for ShortFLT4, adapted from OpenAI.
public import OAI.NumberTheory.Transcendence.Tensor.Diagonal.MesoSpec
public import OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorGraded
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorFast
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bound

/-!
# Mesoscopic separator

Apply the local separator scheme at an intermediate scale, with a cheap
test. Combined with the bounded-scale scheme this supports two-stage
diagonalization.
-/

noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal

open Graded

set_option exponentiation.threshold 6000

namespace Separator.Fast

theorem meso (s : Scale) : Nonempty (MesoScheme s) := by
  let M := s.mesoNames
  let Q := s.B (10^902)
  let d := (10^905) * s.T
  let t := 4096 * d
  have ha : 2*s.mesoShrink ≤ Q := by diag_bound s
  have hb : 4 * Q ≤ 2 ^ d := by diag_bound s
  have hK : 1025 ^ t * (Q * 4 + 1) ≤ s.mesoSize := by diag_bound s
  have room : 4*M+1 ≤ 2 ^ cost s 0 := by diag_bound s
  have room' : 1024*Q ≤ 2 ^ cost s 0 := by diag_bound s
  have time : t+1 ≤ cost s 0 := by diag_bound s
  have abc := recognize room time
  refine ⟨⟨scheme M _ _ ha hb hK, alphabet M t, abc.mono (by diag_bound s), ?_, ?_⟩⟩
  · exact (Codec.Easy.id (alphabet M t)).fst.apply (Fin.last t)
  · let src := (input M t).env.src
    have easy : (input M t).env.Easy s.mesoWidth src (cost s 9) id := .id _
    have h := (Nat.clog_le_iff_le_pow (by decide)).mpr (show M ≤ 2 ^ cost s 0 by omega)
    have len := (((Codec.fast_fin M).prod abc).mono (k' := cost s 9)
      (by diag_bound s [h])).len_le
    have short : port.len ≤ cost s 9 := Codec.len_port.le.trans (by diag_bound s)
    have info : Info ⟨s, src⟩ (cost s 9) (input M t) id :=
      ⟨⟨len, easy.self⟩, fun i => ⟨len, (easy.nbr i).fst⟩, fun i => ⟨short, (easy.nbr i).snd⟩⟩
    exact (test info room' (Nat.le_of_lt time)).mono (by diag_bound s)

end Separator.Fast

public theorem HasMeso.assemblyStep : HasMeso := ⟨Separator.Fast.meso⟩
end OAI.NumberTheory.Transcendence.Tensor.Diagonal
