/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-39975751 : ℚ) / 36028797018963968, (319806065 : ℚ) / 288230376151711744⟩, ⟨(-412094787 : ℚ) / 1152921504606846976, (206047397 : ℚ) / 576460752303423488⟩, ⟨(-5435321 : ℚ) / 18014398509481984, (173930271 : ℚ) / 576460752303423488⟩], ![⟨(-71157153147 : ℚ) / 1152921504606846976, (71157153505 : ℚ) / 1152921504606846976⟩, ⟨(-5064664493 : ℚ) / 1152921504606846976, (1266166125 : ℚ) / 288230376151711744⟩, ⟨(-939215643 : ℚ) / 288230376151711744, (3756862573 : ℚ) / 1152921504606846976⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state54, box54⟩

end ABCFlow.Leg8Tangent.Q3
