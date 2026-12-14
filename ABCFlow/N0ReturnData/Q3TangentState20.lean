/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-347661 : ℚ) / 576460752303423488, (695311 : ℚ) / 1152921504606846976⟩, ⟨(-281893 : ℚ) / 576460752303423488, (563793 : ℚ) / 1152921504606846976⟩, ⟨(-123161 : ℚ) / 1152921504606846976, (123161 : ℚ) / 1152921504606846976⟩], ![⟨(-160630033 : ℚ) / 1152921504606846976, (80315015 : ℚ) / 576460752303423488⟩, ⟨(-130340303 : ℚ) / 1152921504606846976, (16292537 : ℚ) / 144115188075855872⟩, ⟨(-27323509 : ℚ) / 1152921504606846976, (6830877 : ℚ) / 288230376151711744⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state20, box20⟩

end ABCFlow.N0ReturnTangent.Q3
