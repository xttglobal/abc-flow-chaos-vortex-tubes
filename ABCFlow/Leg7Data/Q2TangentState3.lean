/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-11263 : ℚ) / 576460752303423488, (22527 : ℚ) / 1152921504606846976⟩, ⟨(-20515 : ℚ) / 1152921504606846976, (20515 : ℚ) / 1152921504606846976⟩, ⟨(-18559 : ℚ) / 1152921504606846976, (9279 : ℚ) / 576460752303423488⟩], ![⟨(-4916493 : ℚ) / 1152921504606846976, (4916493 : ℚ) / 1152921504606846976⟩, ⟨(-140327 : ℚ) / 36028797018963968, (2245233 : ℚ) / 576460752303423488⟩, ⟨(-2031547 : ℚ) / 576460752303423488, (507887 : ℚ) / 144115188075855872⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state3, box3⟩

end ABCFlow.Leg7Tangent.Q2
