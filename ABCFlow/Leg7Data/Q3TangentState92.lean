/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-677871983845 : ℚ) / 1152921504606846976, (677871983049 : ℚ) / 1152921504606846976⟩, ⟨(-113990131825 : ℚ) / 1152921504606846976, (113990131831 : ℚ) / 1152921504606846976⟩, ⟨(-32189368551 : ℚ) / 576460752303423488, (64378737101 : ℚ) / 1152921504606846976⟩], ![⟨(-168163583951 : ℚ) / 36028797018963968, (2690617344647 : ℚ) / 576460752303423488⟩, ⟨(-867958484139 : ℚ) / 1152921504606846976, (433979242061 : ℚ) / 576460752303423488⟩, ⟨(-488017836375 : ℚ) / 1152921504606846976, (488017836387 : ℚ) / 1152921504606846976⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state92, box92⟩

end ABCFlow.Leg7Tangent.Q3
