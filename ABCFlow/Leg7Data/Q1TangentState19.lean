/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-302765 : ℚ) / 576460752303423488, (302761 : ℚ) / 576460752303423488⟩, ⟨(-478133 : ℚ) / 1152921504606846976, (478119 : ℚ) / 1152921504606846976⟩, ⟨(-115133 : ℚ) / 1152921504606846976, (115131 : ℚ) / 1152921504606846976⟩], ![⟨(-34216759 : ℚ) / 288230376151711744, (136867037 : ℚ) / 1152921504606846976⟩, ⟨(-54051041 : ℚ) / 576460752303423488, (1689095 : ℚ) / 18014398509481984⟩, ⟨(-1588745 : ℚ) / 72057594037927936, (12709959 : ℚ) / 576460752303423488⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state19, box19⟩

end ABCFlow.Leg7Tangent.Q1
