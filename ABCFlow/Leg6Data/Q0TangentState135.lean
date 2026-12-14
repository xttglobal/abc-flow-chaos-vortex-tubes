/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State135
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box135 : Fin 2 → JetChecker.Box := ![![⟨(-399868725865 : ℚ) / 1152921504606846976, (399868727803 : ℚ) / 1152921504606846976⟩, ⟨(-37018697335 : ℚ) / 288230376151711744, (148074789583 : ℚ) / 1152921504606846976⟩, ⟨(-54218190865 : ℚ) / 576460752303423488, (108436381737 : ℚ) / 1152921504606846976⟩], ![⟨(-5295490617867 : ℚ) / 1152921504606846976, (2647745308775 : ℚ) / 576460752303423488⟩, ⟨(-580297822535 : ℚ) / 576460752303423488, (580297822533 : ℚ) / 576460752303423488⟩, ⟨(-340214759895 : ℚ) / 576460752303423488, (170107379947 : ℚ) / 288230376151711744⟩]]

def state135 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state135, box135⟩

end ABCFlow.Leg6Tangent.Q0
