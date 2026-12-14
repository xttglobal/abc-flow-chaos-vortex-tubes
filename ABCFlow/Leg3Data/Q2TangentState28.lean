/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-2691463 : ℚ) / 1152921504606846976, (2691449 : ℚ) / 1152921504606846976⟩, ⟨(-1973425 : ℚ) / 1152921504606846976, (1973407 : ℚ) / 1152921504606846976⟩, ⟨(-216061 : ℚ) / 576460752303423488, (432123 : ℚ) / 1152921504606846976⟩], ![⟨(-327704599 : ℚ) / 576460752303423488, (655409207 : ℚ) / 1152921504606846976⟩, ⟨(-468519641 : ℚ) / 1152921504606846976, (468519635 : ℚ) / 1152921504606846976⟩, ⟨(-83080429 : ℚ) / 1152921504606846976, (41540215 : ℚ) / 576460752303423488⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state28, box28⟩

end ABCFlow.Leg3Tangent.Q2
