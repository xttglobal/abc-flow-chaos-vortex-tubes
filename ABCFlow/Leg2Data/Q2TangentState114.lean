/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-500292304457 : ℚ) / 1152921504606846976, (250146152641 : ℚ) / 576460752303423488⟩, ⟨(-285744080095 : ℚ) / 576460752303423488, (571488160193 : ℚ) / 1152921504606846976⟩, ⟨(-362747368769 : ℚ) / 1152921504606846976, (90686842197 : ℚ) / 288230376151711744⟩], ![⟨(-1860378862437 : ℚ) / 576460752303423488, (3720757724823 : ℚ) / 1152921504606846976⟩, ⟨(-3982040744263 : ℚ) / 1152921504606846976, (1991020372139 : ℚ) / 576460752303423488⟩, ⟨(-77209763801 : ℚ) / 36028797018963968, (2470712441637 : ℚ) / 1152921504606846976⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state114, box114⟩

end ABCFlow.Leg2Tangent.Q2
