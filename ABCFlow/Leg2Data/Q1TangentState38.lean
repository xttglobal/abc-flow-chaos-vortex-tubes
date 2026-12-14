/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-14350997 : ℚ) / 576460752303423488, (28701947 : ℚ) / 1152921504606846976⟩, ⟨(-4617897 : ℚ) / 576460752303423488, (4617891 : ℚ) / 576460752303423488⟩, ⟨(-4322455 : ℚ) / 1152921504606846976, (4322455 : ℚ) / 1152921504606846976⟩], ![⟨(-2281066625 : ℚ) / 576460752303423488, (142566663 : ℚ) / 36028797018963968⟩, ⟨(-538694165 : ℚ) / 576460752303423488, (1077388325 : ℚ) / 1152921504606846976⟩, ⟨(-152877755 : ℚ) / 576460752303423488, (38219439 : ℚ) / 144115188075855872⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state38, box38⟩

end ABCFlow.Leg2Tangent.Q1
