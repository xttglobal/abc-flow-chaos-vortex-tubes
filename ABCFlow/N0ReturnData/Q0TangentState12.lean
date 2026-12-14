/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-6447 : ℚ) / 36028797018963968, (206305 : ℚ) / 1152921504606846976⟩, ⟨(-153129 : ℚ) / 1152921504606846976, (153127 : ℚ) / 1152921504606846976⟩, ⟨(-102051 : ℚ) / 1152921504606846976, (102051 : ℚ) / 1152921504606846976⟩], ![⟨(-24191839 : ℚ) / 576460752303423488, (755995 : ℚ) / 18014398509481984⟩, ⟨(-18019863 : ℚ) / 576460752303423488, (9009931 : ℚ) / 288230376151711744⟩, ⟨(-12044361 : ℚ) / 576460752303423488, (12044361 : ℚ) / 576460752303423488⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state12, box12⟩

end ABCFlow.N0ReturnTangent.Q0
