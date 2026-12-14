/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-368889315 : ℚ) / 288230376151711744, (1475557199 : ℚ) / 1152921504606846976⟩, ⟨(-71227355 : ℚ) / 1152921504606846976, (71227351 : ℚ) / 1152921504606846976⟩, ⟨(-74936947 : ℚ) / 1152921504606846976, (37468469 : ℚ) / 576460752303423488⟩], ![⟨(-22255448511 : ℚ) / 576460752303423488, (22255448505 : ℚ) / 576460752303423488⟩, ⟨(-1008415663 : ℚ) / 576460752303423488, (504207831 : ℚ) / 288230376151711744⟩, ⟨(-1081611623 : ℚ) / 576460752303423488, (1081611621 : ℚ) / 576460752303423488⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state58, box58⟩

end ABCFlow.Leg6Tangent.Q2
