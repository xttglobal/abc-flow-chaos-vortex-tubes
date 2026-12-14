/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-5229200963 : ℚ) / 1152921504606846976, (2614600461 : ℚ) / 576460752303423488⟩, ⟨(-4444196417 : ℚ) / 1152921504606846976, (4444196471 : ℚ) / 1152921504606846976⟩, ⟨(-1327644181 : ℚ) / 1152921504606846976, (1327644159 : ℚ) / 1152921504606846976⟩], ![⟨(-49103510245 : ℚ) / 576460752303423488, (98207020493 : ℚ) / 1152921504606846976⟩, ⟨(-70971685937 : ℚ) / 1152921504606846976, (35485842981 : ℚ) / 576460752303423488⟩, ⟨(-10614385303 : ℚ) / 576460752303423488, (663399081 : ℚ) / 36028797018963968⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state85, box85⟩

end ABCFlow.Leg6Tangent.Q2
