/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-634807799769 : ℚ) / 1152921504606846976, (317403899777 : ℚ) / 576460752303423488⟩, ⟨(-38380845803 : ℚ) / 576460752303423488, (19190422903 : ℚ) / 288230376151711744⟩, ⟨(-53910615415 : ℚ) / 1152921504606846976, (53910615409 : ℚ) / 1152921504606846976⟩], ![⟨(-2552453469311 : ℚ) / 576460752303423488, (5104906939503 : ℚ) / 1152921504606846976⟩, ⟨(-584089405971 : ℚ) / 1152921504606846976, (146022351493 : ℚ) / 288230376151711744⟩, ⟨(-405900086557 : ℚ) / 1152921504606846976, (12684377705 : ℚ) / 36028797018963968⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state94, box94⟩

end ABCFlow.N0ReturnTangent.Q0
