/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-22173 : ℚ) / 288230376151711744, (88689 : ℚ) / 1152921504606846976⟩, ⟨(-2571 : ℚ) / 36028797018963968, (82273 : ℚ) / 1152921504606846976⟩, ⟨(-30175 : ℚ) / 576460752303423488, (943 : ℚ) / 18014398509481984⟩], ![⟨(-22184175 : ℚ) / 1152921504606846976, (22184175 : ℚ) / 1152921504606846976⟩, ⟨(-20680507 : ℚ) / 1152921504606846976, (10340253 : ℚ) / 576460752303423488⟩, ⟨(-15207153 : ℚ) / 1152921504606846976, (15207155 : ℚ) / 1152921504606846976⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state9, box9⟩

end ABCFlow.Leg2Tangent.Q2
