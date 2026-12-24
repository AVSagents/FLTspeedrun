import OAI.NumberTheory.Beal.Cone.Geometry
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal
open Cone
/-- A reading has input type `I`, and is asked for across `J`. -/
@[ext] structure Cut where
  I : Sector
  «J» : Sector
  le : «J» ≤ I

@[simps] def _root_.OAI.NumberTheory.Beal.Cone.Sector.cutFull (I : Sector) : Cut := .«mk» I I le_rfl
