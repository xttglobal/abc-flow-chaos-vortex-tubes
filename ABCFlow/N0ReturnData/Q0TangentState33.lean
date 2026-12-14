/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-9484215 : ℚ) / 1152921504606846976, (9484215 : ℚ) / 1152921504606846976⟩, ⟨(-2505539 : ℚ) / 576460752303423488, (5011075 : ℚ) / 1152921504606846976⟩, ⟨(-1556187 : ℚ) / 1152921504606846976, (1556187 : ℚ) / 1152921504606846976⟩], ![⟨(-430269091 : ℚ) / 288230376151711744, (1721076371 : ℚ) / 1152921504606846976⟩, ⟨(-809111757 : ℚ) / 1152921504606846976, (404555881 : ℚ) / 576460752303423488⟩, ⟨(-43054297 : ℚ) / 288230376151711744, (86108593 : ℚ) / 576460752303423488⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state33, box33⟩

end ABCFlow.N0ReturnTangent.Q0
