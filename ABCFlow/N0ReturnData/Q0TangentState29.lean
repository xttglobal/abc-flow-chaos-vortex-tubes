/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-119187 : ℚ) / 36028797018963968, (3813985 : ℚ) / 1152921504606846976⟩, ⟨(-675777 : ℚ) / 288230376151711744, (1351553 : ℚ) / 576460752303423488⟩, ⟨(-156987 : ℚ) / 288230376151711744, (627947 : ℚ) / 1152921504606846976⟩], ![⟨(-785787825 : ℚ) / 1152921504606846976, (785787829 : ℚ) / 1152921504606846976⟩, ⟨(-535930551 : ℚ) / 1152921504606846976, (267965277 : ℚ) / 576460752303423488⟩, ⟨(-48645625 : ℚ) / 576460752303423488, (97291249 : ℚ) / 1152921504606846976⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state29, box29⟩

end ABCFlow.N0ReturnTangent.Q0
