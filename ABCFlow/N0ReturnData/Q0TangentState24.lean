/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-1401959 : ℚ) / 1152921504606846976, (1401961 : ℚ) / 1152921504606846976⟩, ⟨(-1122789 : ℚ) / 1152921504606846976, (1122787 : ℚ) / 1152921504606846976⟩, ⟨(-106853 : ℚ) / 576460752303423488, (213705 : ℚ) / 1152921504606846976⟩], ![⟨(-78778843 : ℚ) / 288230376151711744, (157557687 : ℚ) / 576460752303423488⟩, ⟨(-126022193 : ℚ) / 576460752303423488, (252044387 : ℚ) / 1152921504606846976⟩, ⟨(-1366515 : ℚ) / 36028797018963968, (43728479 : ℚ) / 1152921504606846976⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state24, box24⟩

end ABCFlow.N0ReturnTangent.Q0
