/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-407683 : ℚ) / 1152921504606846976, (203837 : ℚ) / 576460752303423488⟩, ⟨(-9175 : ℚ) / 36028797018963968, (146803 : ℚ) / 576460752303423488⟩, ⟨(-26453 : ℚ) / 288230376151711744, (26453 : ℚ) / 288230376151711744⟩], ![⟨(-95613661 : ℚ) / 1152921504606846976, (95613659 : ℚ) / 1152921504606846976⟩, ⟨(-68955073 : ℚ) / 1152921504606846976, (68955069 : ℚ) / 1152921504606846976⟩, ⟨(-24772587 : ℚ) / 1152921504606846976, (24772585 : ℚ) / 1152921504606846976⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state16, box16⟩

end ABCFlow.N0ReturnTangent.Q3
