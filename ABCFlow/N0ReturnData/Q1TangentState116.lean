/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-482800401193 : ℚ) / 576460752303423488, (965600802807 : ℚ) / 1152921504606846976⟩, ⟨(-45329996359 : ℚ) / 72057594037927936, (725279941731 : ℚ) / 1152921504606846976⟩, ⟨(-174560350613 : ℚ) / 576460752303423488, (349120701203 : ℚ) / 1152921504606846976⟩], ![⟨(-6416180044971 : ℚ) / 1152921504606846976, (3208090022755 : ℚ) / 576460752303423488⟩, ⟨(-4636437664863 : ℚ) / 1152921504606846976, (4636437664879 : ℚ) / 1152921504606846976⟩, ⟨(-1095330684141 : ℚ) / 576460752303423488, (1095330684153 : ℚ) / 576460752303423488⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state116, box116⟩

end ABCFlow.N0ReturnTangent.Q1
