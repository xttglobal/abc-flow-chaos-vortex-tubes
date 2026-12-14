/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-74526215 : ℚ) / 1152921504606846976, (74525971 : ℚ) / 1152921504606846976⟩, ⟨(-16502973 : ℚ) / 1152921504606846976, (16502943 : ℚ) / 1152921504606846976⟩, ⟨(-5547253 : ℚ) / 576460752303423488, (5547253 : ℚ) / 576460752303423488⟩], ![⟨(-10857861055 : ℚ) / 1152921504606846976, (10857861215 : ℚ) / 1152921504606846976⟩, ⟨(-627607727 : ℚ) / 576460752303423488, (313803865 : ℚ) / 288230376151711744⟩, ⟨(-15269185 : ℚ) / 36028797018963968, (15269185 : ℚ) / 36028797018963968⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state43, box43⟩

end ABCFlow.Leg4Tangent.Q3
