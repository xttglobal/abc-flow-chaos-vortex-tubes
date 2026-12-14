/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State34
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box34 : Fin 2 → JetChecker.Box := ![![⟨(-2462443 : ℚ) / 288230376151711744, (4924887 : ℚ) / 576460752303423488⟩, ⟨(-2339407 : ℚ) / 576460752303423488, (2339405 : ℚ) / 576460752303423488⟩, ⟨(-1572693 : ℚ) / 1152921504606846976, (786345 : ℚ) / 576460752303423488⟩], ![⟨(-32967991 : ℚ) / 18014398509481984, (1054975715 : ℚ) / 576460752303423488⟩, ⟨(-867352087 : ℚ) / 1152921504606846976, (433676041 : ℚ) / 576460752303423488⟩, ⟨(-194070329 : ℚ) / 1152921504606846976, (194070327 : ℚ) / 1152921504606846976⟩]]

def state34 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state34, box34⟩

end ABCFlow.Leg4Tangent.Q2
