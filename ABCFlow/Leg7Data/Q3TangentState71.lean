/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-22878052379 : ℚ) / 1152921504606846976, (22878052037 : ℚ) / 1152921504606846976⟩, ⟨(-35779790867 : ℚ) / 1152921504606846976, (35779790869 : ℚ) / 1152921504606846976⟩, ⟨(-14638060449 : ℚ) / 576460752303423488, (29276120895 : ℚ) / 1152921504606846976⟩], ![⟨(-130195968667 : ℚ) / 576460752303423488, (260391938547 : ℚ) / 1152921504606846976⟩, ⟨(-276970317397 : ℚ) / 1152921504606846976, (276970317405 : ℚ) / 1152921504606846976⟩, ⟨(-7037185891 : ℚ) / 36028797018963968, (225189948517 : ℚ) / 1152921504606846976⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state71, box71⟩

end ABCFlow.Leg7Tangent.Q3
