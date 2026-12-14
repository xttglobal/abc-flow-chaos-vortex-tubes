/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-15700717 : ℚ) / 1152921504606846976, (7850353 : ℚ) / 576460752303423488⟩, ⟨(-3791275 : ℚ) / 576460752303423488, (3791271 : ℚ) / 576460752303423488⟩, ⟨(-2638913 : ℚ) / 1152921504606846976, (2638913 : ℚ) / 1152921504606846976⟩], ![⟨(-1309202185 : ℚ) / 576460752303423488, (1309202209 : ℚ) / 576460752303423488⟩, ⟨(-1089532283 : ℚ) / 1152921504606846976, (544766149 : ℚ) / 576460752303423488⟩, ⟨(-257724447 : ℚ) / 1152921504606846976, (8053889 : ℚ) / 36028797018963968⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state35, box35⟩

end ABCFlow.Leg7Tangent.Q3
