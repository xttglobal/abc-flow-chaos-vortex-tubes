/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-6447 : ℚ) / 36028797018963968, (103153 : ℚ) / 576460752303423488⟩, ⟨(-76561 : ℚ) / 576460752303423488, (153123 : ℚ) / 1152921504606846976⟩, ⟨(-102041 : ℚ) / 1152921504606846976, (51023 : ℚ) / 576460752303423488⟩], ![⟨(-24191487 : ℚ) / 576460752303423488, (24191489 : ℚ) / 576460752303423488⟩, ⟨(-36036481 : ℚ) / 1152921504606846976, (36036481 : ℚ) / 1152921504606846976⟩, ⟨(-12043603 : ℚ) / 576460752303423488, (12043603 : ℚ) / 576460752303423488⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state12, box12⟩

end ABCFlow.N0ReturnTangent.Q1
