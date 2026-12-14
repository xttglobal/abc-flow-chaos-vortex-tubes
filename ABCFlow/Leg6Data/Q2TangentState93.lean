/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-545242603 : ℚ) / 72057594037927936, (8723881621 : ℚ) / 1152921504606846976⟩, ⟨(-5509991485 : ℚ) / 576460752303423488, (11019983109 : ℚ) / 1152921504606846976⟩, ⟨(-397219985 : ℚ) / 1152921504606846976, (397219979 : ℚ) / 1152921504606846976⟩], ![⟨(-39547128701 : ℚ) / 288230376151711744, (158188514821 : ℚ) / 1152921504606846976⟩, ⟨(-176203155801 : ℚ) / 1152921504606846976, (176203155877 : ℚ) / 1152921504606846976⟩, ⟨(-3189870003 : ℚ) / 576460752303423488, (6379740003 : ℚ) / 1152921504606846976⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state93, box93⟩

end ABCFlow.Leg6Tangent.Q2
