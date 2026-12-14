/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-46599 : ℚ) / 36028797018963968, (1491165 : ℚ) / 1152921504606846976⟩, ⟨(-1194759 : ℚ) / 1152921504606846976, (1194753 : ℚ) / 1152921504606846976⟩, ⟨(-227991 : ℚ) / 1152921504606846976, (227991 : ℚ) / 1152921504606846976⟩], ![⟨(-315033101 : ℚ) / 1152921504606846976, (315033119 : ℚ) / 1152921504606846976⟩, ⟨(-252113801 : ℚ) / 1152921504606846976, (126056907 : ℚ) / 576460752303423488⟩, ⟨(-21969841 : ℚ) / 576460752303423488, (10984921 : ℚ) / 288230376151711744⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state24, box24⟩

end ABCFlow.Leg8Tangent.Q0
