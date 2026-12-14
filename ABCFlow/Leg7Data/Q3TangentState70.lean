/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-656410937 : ℚ) / 36028797018963968, (10502574799 : ℚ) / 576460752303423488⟩, ⟨(-30310498123 : ℚ) / 1152921504606846976, (7577624531 : ℚ) / 288230376151711744⟩, ⟨(-26045465809 : ℚ) / 1152921504606846976, (26045465807 : ℚ) / 1152921504606846976⟩], ![⟨(-257283921409 : ℚ) / 1152921504606846976, (32160490347 : ℚ) / 144115188075855872⟩, ⟨(-7351900873 : ℚ) / 36028797018963968, (29407603493 : ℚ) / 144115188075855872⟩, ⟨(-200905260597 : ℚ) / 1152921504606846976, (100452630301 : ℚ) / 576460752303423488⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state70, box70⟩

end ABCFlow.Leg7Tangent.Q3
