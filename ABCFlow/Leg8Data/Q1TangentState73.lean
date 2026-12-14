/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-29106621225 : ℚ) / 1152921504606846976, (29106621295 : ℚ) / 1152921504606846976⟩, ⟨(-19727781237 : ℚ) / 576460752303423488, (19727781239 : ℚ) / 576460752303423488⟩, ⟨(-30148155295 : ℚ) / 1152921504606846976, (942129853 : ℚ) / 36028797018963968⟩], ![⟨(-259130057607 : ℚ) / 1152921504606846976, (259130058087 : ℚ) / 1152921504606846976⟩, ⟨(-143732518051 : ℚ) / 576460752303423488, (287465036103 : ℚ) / 1152921504606846976⟩, ⟨(-218291983513 : ℚ) / 1152921504606846976, (6821624485 : ℚ) / 36028797018963968⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state73, box73⟩

end ABCFlow.Leg8Tangent.Q1
