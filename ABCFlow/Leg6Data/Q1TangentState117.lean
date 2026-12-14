/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-497806529967 : ℚ) / 1152921504606846976, (248903266749 : ℚ) / 576460752303423488⟩, ⟨(-12143102679 : ℚ) / 576460752303423488, (12143102765 : ℚ) / 576460752303423488⟩, ⟨(-3741824589 : ℚ) / 1152921504606846976, (935456147 : ℚ) / 288230376151711744⟩], ![⟨(-8042634537453 : ℚ) / 1152921504606846976, (1005329316745 : ℚ) / 144115188075855872⟩, ⟨(-173648064695 : ℚ) / 576460752303423488, (347296129275 : ℚ) / 1152921504606846976⟩, ⟨(-26406549125 : ℚ) / 1152921504606846976, (26406549123 : ℚ) / 1152921504606846976⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state117, box117⟩

end ABCFlow.Leg6Tangent.Q1
