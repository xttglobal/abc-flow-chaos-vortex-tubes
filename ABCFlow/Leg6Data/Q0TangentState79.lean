/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-1639354275 : ℚ) / 576460752303423488, (3278708497 : ℚ) / 1152921504606846976⟩, ⟨(-25219065 : ℚ) / 18014398509481984, (807010087 : ℚ) / 576460752303423488⟩, ⟨(-318099299 : ℚ) / 288230376151711744, (636198589 : ℚ) / 576460752303423488⟩], ![⟨(-17005625505 : ℚ) / 288230376151711744, (34011250983 : ℚ) / 576460752303423488⟩, ⟨(-25729093341 : ℚ) / 1152921504606846976, (25729093335 : ℚ) / 1152921504606846976⟩, ⟨(-20301123699 : ℚ) / 1152921504606846976, (20301123699 : ℚ) / 1152921504606846976⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state79, box79⟩

end ABCFlow.Leg6Tangent.Q0
