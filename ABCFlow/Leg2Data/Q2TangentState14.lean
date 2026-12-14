/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-142385 : ℚ) / 576460752303423488, (142385 : ℚ) / 576460752303423488⟩, ⟨(-24813 : ℚ) / 144115188075855872, (198509 : ℚ) / 1152921504606846976⟩, ⟨(-100425 : ℚ) / 1152921504606846976, (50213 : ℚ) / 576460752303423488⟩], ![⟨(-2247071 : ℚ) / 36028797018963968, (35953137 : ℚ) / 576460752303423488⟩, ⟨(-50258115 : ℚ) / 1152921504606846976, (50258113 : ℚ) / 1152921504606846976⟩, ⟨(-25479749 : ℚ) / 1152921504606846976, (25479751 : ℚ) / 1152921504606846976⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state14, box14⟩

end ABCFlow.Leg2Tangent.Q2
