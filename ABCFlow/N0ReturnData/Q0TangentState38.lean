/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-30923033 : ℚ) / 1152921504606846976, (30923031 : ℚ) / 1152921504606846976⟩, ⟨(-311199 : ℚ) / 36028797018963968, (9958367 : ℚ) / 1152921504606846976⟩, ⟨(-1166867 : ℚ) / 288230376151711744, (4667469 : ℚ) / 1152921504606846976⟩], ![⟨(-142783697 : ℚ) / 36028797018963968, (4569078325 : ℚ) / 1152921504606846976⟩, ⟨(-539745289 : ℚ) / 576460752303423488, (1079490583 : ℚ) / 1152921504606846976⟩, ⟨(-76750157 : ℚ) / 288230376151711744, (307000627 : ℚ) / 1152921504606846976⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state38, box38⟩

end ABCFlow.N0ReturnTangent.Q0
