/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-5731359 : ℚ) / 1152921504606846976, (179105 : ℚ) / 36028797018963968⟩, ⟨(-232717 : ℚ) / 72057594037927936, (1861735 : ℚ) / 576460752303423488⟩, ⟨(-991057 : ℚ) / 1152921504606846976, (991057 : ℚ) / 1152921504606846976⟩], ![⟨(-1115013373 : ℚ) / 1152921504606846976, (557506689 : ℚ) / 576460752303423488⟩, ⟨(-674494017 : ℚ) / 1152921504606846976, (337247011 : ℚ) / 576460752303423488⟩, ⟨(-65531791 : ℚ) / 576460752303423488, (131063579 : ℚ) / 1152921504606846976⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state31, box31⟩

end ABCFlow.N0ReturnTangent.Q0
