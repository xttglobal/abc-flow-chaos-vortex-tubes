/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-207932873317 : ℚ) / 288230376151711744, (831731492621 : ℚ) / 1152921504606846976⟩, ⟨(-806896393677 : ℚ) / 1152921504606846976, (806896393677 : ℚ) / 1152921504606846976⟩, ⟨(-461880428673 : ℚ) / 1152921504606846976, (461880428663 : ℚ) / 1152921504606846976⟩], ![⟨(-5236182831415 : ℚ) / 1152921504606846976, (5236182831175 : ℚ) / 1152921504606846976⟩, ⟨(-4830718302833 : ℚ) / 1152921504606846976, (4830718302837 : ℚ) / 1152921504606846976⟩, ⟨(-2709866914007 : ℚ) / 1152921504606846976, (677466728499 : ℚ) / 288230376151711744⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state115, box115⟩

end ABCFlow.Leg8Tangent.Q2
