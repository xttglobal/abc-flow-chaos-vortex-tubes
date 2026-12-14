/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-501245943 : ℚ) / 36028797018963968, (1002491919 : ℚ) / 72057594037927936⟩, ⟨(-25200050559 : ℚ) / 1152921504606846976, (25200050571 : ℚ) / 1152921504606846976⟩, ⟨(-2562982149 : ℚ) / 144115188075855872, (20503857189 : ℚ) / 1152921504606846976⟩], ![⟨(-189464213113 : ℚ) / 1152921504606846976, (94732106905 : ℚ) / 576460752303423488⟩, ⟨(-197459731879 : ℚ) / 1152921504606846976, (49364932971 : ℚ) / 288230376151711744⟩, ⟨(-159610728645 : ℚ) / 1152921504606846976, (19951341081 : ℚ) / 144115188075855872⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state70, box70⟩

end ABCFlow.N0ReturnTangent.Q1
