/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-49563 : ℚ) / 1152921504606846976, (12391 : ℚ) / 288230376151711744⟩, ⟨(-24001 : ℚ) / 576460752303423488, (48003 : ℚ) / 1152921504606846976⟩, ⟨(-15097 : ℚ) / 576460752303423488, (30195 : ℚ) / 1152921504606846976⟩], ![⟨(-230187 : ℚ) / 576460752303423488, (460373 : ℚ) / 1152921504606846976⟩, ⟨(-111643 : ℚ) / 288230376151711744, (223285 : ℚ) / 576460752303423488⟩, ⟨(-142801 : ℚ) / 576460752303423488, (285599 : ℚ) / 1152921504606846976⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state6, box6⟩

end ABCFlow.Leg6Tangent.Q0
