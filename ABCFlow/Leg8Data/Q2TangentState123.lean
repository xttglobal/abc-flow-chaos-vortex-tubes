/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-1032828021675 : ℚ) / 288230376151711744, (1032828021421 : ℚ) / 288230376151711744⟩, ⟨(-532734046683 : ℚ) / 576460752303423488, (1065468093361 : ℚ) / 1152921504606846976⟩, ⟨(-21942702901 : ℚ) / 72057594037927936, (351083246409 : ℚ) / 1152921504606846976⟩], ![⟨(-12525441659787 : ℚ) / 576460752303423488, (25050883319203 : ℚ) / 1152921504606846976⟩, ⟨(-198092371707 : ℚ) / 36028797018963968, (6338955894619 : ℚ) / 1152921504606846976⟩, ⟨(-2056428345959 : ℚ) / 1152921504606846976, (2056428345951 : ℚ) / 1152921504606846976⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state123, box123⟩

end ABCFlow.Leg8Tangent.Q2
