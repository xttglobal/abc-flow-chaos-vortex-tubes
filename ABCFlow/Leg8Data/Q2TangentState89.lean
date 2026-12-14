/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-105384880805 : ℚ) / 288230376151711744, (210769760827 : ℚ) / 576460752303423488⟩, ⟨(-44606700145 : ℚ) / 576460752303423488, (44606700147 : ℚ) / 576460752303423488⟩, ⟨(-53757043973 : ℚ) / 1152921504606846976, (53757043967 : ℚ) / 1152921504606846976⟩], ![⟨(-3177702071751 : ℚ) / 1152921504606846976, (3177702071183 : ℚ) / 1152921504606846976⟩, ⟨(-644395357205 : ℚ) / 1152921504606846976, (644395357217 : ℚ) / 1152921504606846976⟩, ⟨(-387574787227 : ℚ) / 1152921504606846976, (387574787219 : ℚ) / 1152921504606846976⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state89, box89⟩

end ABCFlow.Leg8Tangent.Q2
