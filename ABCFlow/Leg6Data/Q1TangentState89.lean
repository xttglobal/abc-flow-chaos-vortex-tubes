/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-1557706883 : ℚ) / 288230376151711744, (3115413759 : ℚ) / 576460752303423488⟩, ⟨(-7003539041 : ℚ) / 1152921504606846976, (3501769551 : ℚ) / 576460752303423488⟩, ⟨(-362958197 : ℚ) / 576460752303423488, (362958193 : ℚ) / 576460752303423488⟩], ![⟨(-115708378789 : ℚ) / 1152921504606846976, (115708378687 : ℚ) / 1152921504606846976⟩, ⟨(-111942638947 : ℚ) / 1152921504606846976, (55971319453 : ℚ) / 576460752303423488⟩, ⟨(-5823381991 : ℚ) / 576460752303423488, (11646763989 : ℚ) / 1152921504606846976⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state89, box89⟩

end ABCFlow.Leg6Tangent.Q1
