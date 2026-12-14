/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-89423 : ℚ) / 288230376151711744, (178847 : ℚ) / 576460752303423488⟩, ⟨(-125311 : ℚ) / 576460752303423488, (125311 : ℚ) / 576460752303423488⟩, ⟨(-107127 : ℚ) / 1152921504606846976, (107127 : ℚ) / 1152921504606846976⟩], ![⟨(-83999267 : ℚ) / 1152921504606846976, (41999635 : ℚ) / 576460752303423488⟩, ⟨(-58978155 : ℚ) / 1152921504606846976, (58978153 : ℚ) / 1152921504606846976⟩, ⟨(-25221135 : ℚ) / 1152921504606846976, (25221135 : ℚ) / 1152921504606846976⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state15, box15⟩

end ABCFlow.N0ReturnTangent.Q0
