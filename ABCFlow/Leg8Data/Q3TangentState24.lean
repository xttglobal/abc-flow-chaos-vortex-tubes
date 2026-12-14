/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-372737 : ℚ) / 288230376151711744, (745471 : ℚ) / 576460752303423488⟩, ⟨(-298675 : ℚ) / 288230376151711744, (1194707 : ℚ) / 1152921504606846976⟩, ⟨(-228115 : ℚ) / 1152921504606846976, (57029 : ℚ) / 288230376151711744⟩], ![⟨(-315008133 : ℚ) / 1152921504606846976, (315008131 : ℚ) / 1152921504606846976⟩, ⟨(-252126199 : ℚ) / 1152921504606846976, (252126205 : ℚ) / 1152921504606846976⟩, ⟨(-43991123 : ℚ) / 1152921504606846976, (43991123 : ℚ) / 1152921504606846976⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state24, box24⟩

end ABCFlow.Leg8Tangent.Q3
