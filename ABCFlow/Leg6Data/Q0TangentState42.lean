/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State42
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box42 : Fin 2 → JetChecker.Box := ![![⟨(-141304333 : ℚ) / 1152921504606846976, (141304329 : ℚ) / 1152921504606846976⟩, ⟨(-35301577 : ℚ) / 576460752303423488, (35301577 : ℚ) / 576460752303423488⟩, ⟨(-18537519 : ℚ) / 288230376151711744, (37075035 : ℚ) / 576460752303423488⟩], ![⟨(-2066682707 : ℚ) / 576460752303423488, (2066682703 : ℚ) / 576460752303423488⟩, ⟨(-2108727955 : ℚ) / 1152921504606846976, (2108727945 : ℚ) / 1152921504606846976⟩, ⟨(-2299656881 : ℚ) / 1152921504606846976, (2299656875 : ℚ) / 1152921504606846976⟩]]

def state42 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state42, box42⟩

end ABCFlow.Leg6Tangent.Q0
