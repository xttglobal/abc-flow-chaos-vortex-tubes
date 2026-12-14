/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-4675991 : ℚ) / 1152921504606846976, (4675999 : ℚ) / 1152921504606846976⟩, ⟨(-1591797 : ℚ) / 576460752303423488, (1591803 : ℚ) / 576460752303423488⟩, ⟨(-789409 : ℚ) / 1152921504606846976, (394705 : ℚ) / 576460752303423488⟩], ![⟨(-468935637 : ℚ) / 576460752303423488, (468935643 : ℚ) / 576460752303423488⟩, ⟨(-605286693 : ℚ) / 1152921504606846976, (605286705 : ℚ) / 1152921504606846976⟩, ⟨(-113347249 : ℚ) / 1152921504606846976, (56673625 : ℚ) / 576460752303423488⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state30, box30⟩

end ABCFlow.N0ReturnTangent.Q1
