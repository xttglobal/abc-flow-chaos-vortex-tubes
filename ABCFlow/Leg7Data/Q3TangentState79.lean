/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-97362834491 : ℚ) / 1152921504606846976, (97362834291 : ℚ) / 1152921504606846976⟩, ⟨(-54430861303 : ℚ) / 1152921504606846976, (54430861305 : ℚ) / 1152921504606846976⟩, ⟨(-77095973801 : ℚ) / 1152921504606846976, (19273993449 : ℚ) / 288230376151711744⟩], ![⟨(-398337528291 : ℚ) / 576460752303423488, (796675057307 : ℚ) / 1152921504606846976⟩, ⟨(-209013536041 : ℚ) / 576460752303423488, (209013536043 : ℚ) / 576460752303423488⟩, ⟨(-589897599355 : ℚ) / 1152921504606846976, (589897599371 : ℚ) / 1152921504606846976⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state79, box79⟩

end ABCFlow.Leg7Tangent.Q3
