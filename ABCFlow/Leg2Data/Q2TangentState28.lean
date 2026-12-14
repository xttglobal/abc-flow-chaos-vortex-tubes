/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-2894653 : ℚ) / 1152921504606846976, (723667 : ℚ) / 288230376151711744⟩, ⟨(-2122275 : ℚ) / 1152921504606846976, (1061143 : ℚ) / 576460752303423488⟩, ⟨(-232367 : ℚ) / 576460752303423488, (464735 : ℚ) / 1152921504606846976⟩], ![⟨(-656215033 : ℚ) / 1152921504606846976, (328107517 : ℚ) / 576460752303423488⟩, ⟨(-469054605 : ℚ) / 1152921504606846976, (469054603 : ℚ) / 1152921504606846976⟩, ⟨(-83157079 : ℚ) / 1152921504606846976, (41578539 : ℚ) / 576460752303423488⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state28, box28⟩

end ABCFlow.Leg2Tangent.Q2
