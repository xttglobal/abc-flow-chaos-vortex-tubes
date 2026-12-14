/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-585202457201 : ℚ) / 1152921504606846976, (585202458727 : ℚ) / 1152921504606846976⟩, ⟨(-78705550139 : ℚ) / 1152921504606846976, (78705550155 : ℚ) / 1152921504606846976⟩, ⟨(-1572813359 : ℚ) / 36028797018963968, (50330027479 : ℚ) / 1152921504606846976⟩], ![⟨(-4715579061549 : ℚ) / 1152921504606846976, (2357789531813 : ℚ) / 576460752303423488⟩, ⟨(-603060054703 : ℚ) / 1152921504606846976, (603060054689 : ℚ) / 1152921504606846976⟩, ⟨(-382542398497 : ℚ) / 1152921504606846976, (191271199253 : ℚ) / 576460752303423488⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state93, box93⟩

end ABCFlow.N0ReturnTangent.Q1
