/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-22527 : ℚ) / 1152921504606846976, (11 : ℚ) / 562949953421312⟩, ⟨(-5129 : ℚ) / 288230376151711744, (20515 : ℚ) / 1152921504606846976⟩, ⟨(-18559 : ℚ) / 1152921504606846976, (18559 : ℚ) / 1152921504606846976⟩], ![⟨(-2458493 : ℚ) / 576460752303423488, (4916987 : ℚ) / 1152921504606846976⟩, ⟨(-4490489 : ℚ) / 1152921504606846976, (4490491 : ℚ) / 1152921504606846976⟩, ⟨(-2031519 : ℚ) / 576460752303423488, (2031519 : ℚ) / 576460752303423488⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state3, box3⟩

end ABCFlow.Leg7Tangent.Q0
