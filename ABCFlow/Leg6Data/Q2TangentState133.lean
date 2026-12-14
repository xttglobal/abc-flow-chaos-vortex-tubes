/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State133
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box133 : Fin 2 → JetChecker.Box := ![![⟨(-208751663573 : ℚ) / 576460752303423488, (208751665135 : ℚ) / 576460752303423488⟩, ⟨(-68796086907 : ℚ) / 576460752303423488, (68796087059 : ℚ) / 576460752303423488⟩, ⟨(-85376039345 : ℚ) / 1152921504606846976, (42688019671 : ℚ) / 576460752303423488⟩], ![⟨(-5953865180187 : ℚ) / 1152921504606846976, (5953865182055 : ℚ) / 1152921504606846976⟩, ⟨(-550862208617 : ℚ) / 576460752303423488, (1101724417401 : ℚ) / 1152921504606846976⟩, ⟨(-16794984219 : ℚ) / 36028797018963968, (268719747503 : ℚ) / 576460752303423488⟩]]

def state133 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state133, box133⟩

end ABCFlow.Leg6Tangent.Q2
