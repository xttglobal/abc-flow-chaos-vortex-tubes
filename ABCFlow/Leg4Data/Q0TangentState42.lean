/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-60036605 : ℚ) / 1152921504606846976, (60036485 : ℚ) / 1152921504606846976⟩, ⟨(-7042555 : ℚ) / 576460752303423488, (14085091 : ℚ) / 1152921504606846976⟩, ⟨(-8869045 : ℚ) / 1152921504606846976, (2217261 : ℚ) / 288230376151711744⟩], ![⟨(-9144905877 : ℚ) / 1152921504606846976, (4572452911 : ℚ) / 576460752303423488⟩, ⟨(-303362597 : ℚ) / 288230376151711744, (1213450381 : ℚ) / 1152921504606846976⟩, ⟨(-220919357 : ℚ) / 576460752303423488, (220919357 : ℚ) / 576460752303423488⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state42, box42⟩

end ABCFlow.Leg4Tangent.Q0
