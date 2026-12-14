/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-205191309 : ℚ) / 1152921504606846976, (102595601 : ℚ) / 576460752303423488⟩, ⟨(-5279201 : ℚ) / 144115188075855872, (42233593 : ℚ) / 1152921504606846976⟩, ⟨(-34403007 : ℚ) / 1152921504606846976, (34403007 : ℚ) / 1152921504606846976⟩], ![⟨(-1343581867 : ℚ) / 72057594037927936, (10748654975 : ℚ) / 576460752303423488⟩, ⟨(-48983075 : ℚ) / 36028797018963968, (783729199 : ℚ) / 576460752303423488⟩, ⟨(-807323101 : ℚ) / 1152921504606846976, (807323099 : ℚ) / 1152921504606846976⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state47, box47⟩

end ABCFlow.Leg2Tangent.Q0
