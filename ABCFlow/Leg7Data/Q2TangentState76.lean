/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-27845091307 : ℚ) / 576460752303423488, (55690183715 : ℚ) / 1152921504606846976⟩, ⟨(-26694009513 : ℚ) / 576460752303423488, (53388019041 : ℚ) / 1152921504606846976⟩, ⟨(-25488972517 : ℚ) / 576460752303423488, (50977945035 : ℚ) / 1152921504606846976⟩], ![⟨(-239579482675 : ℚ) / 576460752303423488, (239579483249 : ℚ) / 576460752303423488⟩, ⟨(-25654341529 : ℚ) / 72057594037927936, (12827170765 : ℚ) / 36028797018963968⟩, ⟨(-194884009921 : ℚ) / 576460752303423488, (389768019855 : ℚ) / 1152921504606846976⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state76, box76⟩

end ABCFlow.Leg7Tangent.Q2
