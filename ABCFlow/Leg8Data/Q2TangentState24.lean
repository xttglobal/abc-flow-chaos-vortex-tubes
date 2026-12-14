/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-745511 : ℚ) / 576460752303423488, (1491019 : ℚ) / 1152921504606846976⟩, ⟨(-1194729 : ℚ) / 1152921504606846976, (37335 : ℚ) / 36028797018963968⟩, ⟨(-228075 : ℚ) / 1152921504606846976, (57019 : ℚ) / 288230376151711744⟩], ![⟨(-78754113 : ℚ) / 288230376151711744, (315016465 : ℚ) / 1152921504606846976⟩, ⟨(-7878817 : ℚ) / 36028797018963968, (126061065 : ℚ) / 576460752303423488⟩, ⟨(-43973967 : ℚ) / 1152921504606846976, (43973969 : ℚ) / 1152921504606846976⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state24, box24⟩

end ABCFlow.Leg8Tangent.Q2
