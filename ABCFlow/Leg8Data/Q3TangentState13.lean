/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State13
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box13 : Fin 2 → JetChecker.Box := ![![⟨(-271523 : ℚ) / 1152921504606846976, (135759 : ℚ) / 576460752303423488⟩, ⟨(-192855 : ℚ) / 1152921504606846976, (192859 : ℚ) / 1152921504606846976⟩, ⟨(-113843 : ℚ) / 1152921504606846976, (113843 : ℚ) / 1152921504606846976⟩], ![⟨(-59862973 : ℚ) / 1152921504606846976, (14965743 : ℚ) / 288230376151711744⟩, ⟨(-10662261 : ℚ) / 288230376151711744, (21324523 : ℚ) / 576460752303423488⟩, ⟨(-25244825 : ℚ) / 1152921504606846976, (25244823 : ℚ) / 1152921504606846976⟩]]

def state13 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state13, box13⟩

end ABCFlow.Leg8Tangent.Q3
