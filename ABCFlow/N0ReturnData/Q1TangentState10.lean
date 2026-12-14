/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-126125 : ℚ) / 1152921504606846976, (63063 : ℚ) / 576460752303423488⟩, ⟨(-107813 : ℚ) / 1152921504606846976, (107813 : ℚ) / 1152921504606846976⟩, ⟨(-40193 : ℚ) / 576460752303423488, (80389 : ℚ) / 1152921504606846976⟩], ![⟨(-14726047 : ℚ) / 576460752303423488, (460189 : ℚ) / 18014398509481984⟩, ⟨(-25286967 : ℚ) / 1152921504606846976, (12643483 : ℚ) / 576460752303423488⟩, ⟨(-9454081 : ℚ) / 576460752303423488, (9454081 : ℚ) / 576460752303423488⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state10, box10⟩

end ABCFlow.N0ReturnTangent.Q1
