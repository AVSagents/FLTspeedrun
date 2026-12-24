import OAI.NumberTheory.Beal.Segre.Thermal
import OAI.NumberTheory.Beal.WindowPrice.Recession
import OAI.NumberTheory.Transcendence.Arith.Place.Below
-- Revised for ShortFLT9, adapted from OpenAI.
/-
Compare Mathlib.FieldTheory.Finite.Trace.
The Fact instance.

Copyright (c) 2022 Michael Stoll. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Michael Stoll
-/

namespace OAI.NumberTheory.Beal.Segre
open  OAI.NumberTheory.Transcendence.Arith Cone ProbeCalculus Degree WindowPrice
variable (K) [Field K] [NumberField K]
variable («F») [Field «F»] [Finite «F»]

