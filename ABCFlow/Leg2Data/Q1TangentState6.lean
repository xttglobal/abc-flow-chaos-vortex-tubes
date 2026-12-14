/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-46205 : ℚ) / 1152921504606846976, (46203 : ℚ) / 1152921504606846976⟩, ⟨(-36257 : ℚ) / 1152921504606846976, (36257 : ℚ) / 1152921504606846976⟩, ⟨(-39043 : ℚ) / 1152921504606846976, (39043 : ℚ) / 1152921504606846976⟩], ![⟨(-2842595 : ℚ) / 288230376151711744, (5685189 : ℚ) / 576460752303423488⟩, ⟨(-2243403 : ℚ) / 288230376151711744, (8973611 : ℚ) / 1152921504606846976⟩, ⟨(-9675965 : ℚ) / 1152921504606846976, (9675965 : ℚ) / 1152921504606846976⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state6, box6⟩

end ABCFlow.Leg2Tangent.Q1
