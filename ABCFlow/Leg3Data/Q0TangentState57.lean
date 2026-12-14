/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State57
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box57 : Fin 2 → JetChecker.Box := ![![⟨(-266582577 : ℚ) / 144115188075855872, (1066330099 : ℚ) / 576460752303423488⟩, ⟨(-447123371 : ℚ) / 576460752303423488, (894246737 : ℚ) / 1152921504606846976⟩, ⟨(-93532379 : ℚ) / 144115188075855872, (374129517 : ℚ) / 576460752303423488⟩], ![⟨(-27850286831 : ℚ) / 288230376151711744, (55700574379 : ℚ) / 576460752303423488⟩, ⟨(-10789606075 : ℚ) / 1152921504606846976, (5394803043 : ℚ) / 576460752303423488⟩, ⟨(-2147706273 : ℚ) / 288230376151711744, (8590825093 : ℚ) / 1152921504606846976⟩]]

def state57 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state57, box57⟩

end ABCFlow.Leg3Tangent.Q0
