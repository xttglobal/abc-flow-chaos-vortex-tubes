/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-436412266323 : ℚ) / 1152921504606846976, (218206133097 : ℚ) / 576460752303423488⟩, ⟨(-250830214661 : ℚ) / 1152921504606846976, (250830214671 : ℚ) / 1152921504606846976⟩, ⟨(-30499693311 : ℚ) / 288230376151711744, (60999386619 : ℚ) / 576460752303423488⟩], ![⟨(-1694439160991 : ℚ) / 576460752303423488, (3388878322509 : ℚ) / 1152921504606846976⟩, ⟨(-419512574033 : ℚ) / 288230376151711744, (1678050296133 : ℚ) / 1152921504606846976⟩, ⟨(-385237003993 : ℚ) / 576460752303423488, (770474007991 : ℚ) / 1152921504606846976⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state105, box105⟩

end ABCFlow.N0ReturnTangent.Q0
