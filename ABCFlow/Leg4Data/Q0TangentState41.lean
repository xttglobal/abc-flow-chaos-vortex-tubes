/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-48376451 : ℚ) / 1152921504606846976, (48376349 : ℚ) / 1152921504606846976⟩, ⟨(-3035821 : ℚ) / 288230376151711744, (379477 : ℚ) / 36028797018963968⟩, ⟨(-3564241 : ℚ) / 576460752303423488, (7128481 : ℚ) / 1152921504606846976⟩], ![⟨(-7701747397 : ℚ) / 1152921504606846976, (3850873675 : ℚ) / 576460752303423488⟩, ⟨(-589503165 : ℚ) / 576460752303423488, (589503161 : ℚ) / 576460752303423488⟩, ⟨(-402057151 : ℚ) / 1152921504606846976, (402057151 : ℚ) / 1152921504606846976⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state41, box41⟩

end ABCFlow.Leg4Tangent.Q0
