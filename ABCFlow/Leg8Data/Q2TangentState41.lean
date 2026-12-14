/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-64270925 : ℚ) / 1152921504606846976, (32135413 : ℚ) / 576460752303423488⟩, ⟨(-4133623 : ℚ) / 288230376151711744, (8267239 : ℚ) / 576460752303423488⟩, ⟨(-9697623 : ℚ) / 1152921504606846976, (9697621 : ℚ) / 1152921504606846976⟩], ![⟨(-7814002391 : ℚ) / 1152921504606846976, (976750295 : ℚ) / 144115188075855872⟩, ⟨(-308371317 : ℚ) / 288230376151711744, (616742625 : ℚ) / 576460752303423488⟩, ⟨(-426015757 : ℚ) / 1152921504606846976, (426015759 : ℚ) / 1152921504606846976⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state41, box41⟩

end ABCFlow.Leg8Tangent.Q2
