/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-20581819 : ℚ) / 144115188075855872, (164654461 : ℚ) / 1152921504606846976⟩, ⟨(-33752623 : ℚ) / 1152921504606846976, (1054769 : ℚ) / 36028797018963968⟩, ⟨(-13313411 : ℚ) / 576460752303423488, (13313411 : ℚ) / 576460752303423488⟩], ![⟨(-18153457765 : ℚ) / 1152921504606846976, (18153457831 : ℚ) / 1152921504606846976⟩, ⟨(-1460081339 : ℚ) / 1152921504606846976, (730040669 : ℚ) / 576460752303423488⟩, ⟨(-11041589 : ℚ) / 18014398509481984, (706661695 : ℚ) / 1152921504606846976⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state46, box46⟩

end ABCFlow.Leg2Tangent.Q0
