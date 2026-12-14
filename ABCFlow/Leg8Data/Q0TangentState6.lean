/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-52855 : ℚ) / 1152921504606846976, (26427 : ℚ) / 576460752303423488⟩, ⟨(-20771 : ℚ) / 576460752303423488, (10385 : ℚ) / 288230376151711744⟩, ⟨(-22349 : ℚ) / 576460752303423488, (22349 : ℚ) / 576460752303423488⟩], ![⟨(-177647 : ℚ) / 18014398509481984, (5684705 : ℚ) / 576460752303423488⟩, ⟨(-8986371 : ℚ) / 1152921504606846976, (8986371 : ℚ) / 1152921504606846976⟩, ⟨(-9681251 : ℚ) / 1152921504606846976, (2420313 : ℚ) / 288230376151711744⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state6, box6⟩

end ABCFlow.Leg8Tangent.Q0
