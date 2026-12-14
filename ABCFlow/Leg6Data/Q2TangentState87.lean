/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-5562018321 : ℚ) / 1152921504606846976, (5562018281 : ℚ) / 1152921504606846976⟩, ⟨(-1411598689 : ℚ) / 288230376151711744, (5646394827 : ℚ) / 1152921504606846976⟩, ⟨(-503456911 : ℚ) / 576460752303423488, (1006913805 : ℚ) / 1152921504606846976⟩], ![⟨(-25927623601 : ℚ) / 288230376151711744, (12963811801 : ℚ) / 144115188075855872⟩, ⟨(-45108132853 : ℚ) / 576460752303423488, (90216265741 : ℚ) / 1152921504606846976⟩, ⟨(-16124014469 : ℚ) / 1152921504606846976, (8062007229 : ℚ) / 576460752303423488⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state87, box87⟩

end ABCFlow.Leg6Tangent.Q2
